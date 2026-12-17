"""Quantified linear integer arithmetic with exact, replayable elimination.

The external language and the proof of the finite projection rules are in
Arithmetic.md. Only Python 3.9+ standard library modules are required.
"""
from hashlib import sha256
from itertools import combinations
from math import gcd, lcm
from fractions import Fraction

_TRUE, _FALSE = ((),), ()
_CMP = {"<", "<=", "=", "!=", ">", ">="}
_MOD = {"mod", "nmod"}


def _require(ok):
    if not ok:
        raise ValueError("invalid arithmetic syntax or certificate")


def _parse(problem):
    """Return prefix and a flat, fully checked postfix program."""
    _require(type(problem) is dict and set(problem) == {"kind", "prefix", "formula"})
    _require(type(problem["kind"]) is str and problem["kind"] == "arithmetic")
    prefix = problem["prefix"]
    _require(type(prefix) is list)
    names = {}
    for entry in prefix:
        _require(type(entry) is list and len(entry) == 2)
        q, name = entry
        _require(type(q) is str and q in ("exists", "forall"))
        _require(type(name) is str and name and name not in names)
        names[name] = len(names)
    todo = [(problem["formula"], False)]
    opened, code = set(), []
    while todo:
        node, closing = todo.pop()
        if closing:
            opened.remove(id(node))
            code.append((node[0], len(node) - 1))
        elif type(node) is bool:
            code.append(("constant", node))
        else:
            _require(type(node) is list and node and type(node[0]) is str)
            op = node[0]
            if op in ("and", "or", "not"):
                _require(id(node) not in opened and (op != "not" or len(node) == 2))
                opened.add(id(node))
                todo.append((node, True))
                todo.extend((part, False) for part in reversed(node[1:]))
                continue
            _require(op in _CMP | _MOD and len(node) == (4 if op in _MOD else 3))
            terms, b = node[1:3]
            _require(type(terms) is dict and type(b) is int)
            m = node[3] if op in _MOD else 0
            _require(type(m) is int and (op not in _MOD or m > 0))
            a = [0] * len(names)
            for key, value in terms.items():
                _require(type(key) is str and key in names and type(value) is int)
                a[names[key]] = value
            code.append((op, tuple(a), b, m))
    return prefix, code


def recognizes(problem):
    try:
        _parse(problem)
        return True
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return False


def _digest(rows):
    """Bounded-depth encoding, with no decimal conversion of large integers."""
    h = sha256()
    for row in rows:
        h.update(repr(row).encode("ascii", "backslashreplace"))
        h.update(b"\n")
    return h.hexdigest()


def _input_id(prefix, code):
    def rows():
        for q, var in prefix:
            yield q, ascii(var)
        for item in code:
            if len(item) == 2:
                yield item
            else:
                op, a, b, m = item
                yield op, tuple(map(hex, a)), hex(b), hex(m)
    return _digest(rows())


def _stage_id(dnf):
    return _digest(tuple((op, tuple(map(hex, a)), hex(b), hex(m))
                         for op, a, b, m in clause) for clause in dnf)


def _neg(a):
    return tuple(-v for v in a)


def _atom(op, a, b, m=0):
    """Normalized literal a dot x <= b, = b, or (not) congruent b mod m."""
    g = gcd(m, *a)
    if not g:
        return b >= 0 if op == "le" else b == 0
    if op != "le" and b % g:
        return op == "nmod"
    a, b, m = tuple(v // g for v in a), b // g, m // g
    if m:
        if m == 1:
            return op == "mod"
        a = tuple(v % m for v in a)
        b %= m
        a, b = min((a, b), (tuple(-v % m for v in a), -b % m))
    elif op == "eq" and a < _neg(a):
        a, b = _neg(a), -b
    return op, a, b, m


def _clause(items):
    constraints, bounds = set(), {}
    for literal in items:
        if literal is False:
            return None
        if literal is True:
            continue
        op, a, b, m = literal
        if op == "le":
            bounds[a] = min(bounds.get(a, b), b)
        else:
            if m and ("nmod" if op == "mod" else "mod", a, b, m) in constraints:
                return None
            constraints.add(literal)
    for a, b in bounds.items():
        other = bounds.get(_neg(a))
        if other is not None:
            if b + other < 0:
                return None
            if b + other == 0:
                constraints.add(_atom("eq", a, b))
                continue
        constraints.add(("le", a, b, 0))
    return tuple(sorted(constraints))


def _dnf(clauses):
    values = set()
    for clause in clauses:
        if clause == ():
            return _TRUE
        if clause is not None:
            values.add(clause)
    return tuple(sorted(values))


def _product(left, right):
    if not left or not right:
        return _FALSE
    return _dnf(_clause(x + y) for x in left for y in right)


def _single(op, a, b, m=0):
    return _dnf([_clause([_atom(op, a, b, m)])])


def _opposite(literal):
    op, a, b, m = literal
    if op == "le":
        return _single("le", _neg(a), -b - 1)
    if op == "eq":
        return _dnf(_single("le", a, b - 1) + _single("le", _neg(a), -b - 1))
    return _single("mod" if op == "nmod" else "nmod", a, b, m)


def _complement(dnf):
    out = _TRUE
    for clause in dnf:
        out = _product(out, _dnf(piece for atom in clause for piece in _opposite(atom)))
    return out


def _start(code, invert):
    # Mark polarity in a backwards pass. Only needed disjunctive forms are built.
    signs, todo = [], [invert]
    for item in reversed(code):
        sign = todo.pop()
        signs.append(sign)
        if item[0] in ("and", "or", "not"):
            todo.extend([sign ^ (item[0] == "not")] * item[1])
    stack = []
    for item, sign in zip(code, reversed(signs)):
        op = item[0]
        if op == "constant":
            stack.append(_TRUE if sign ^ item[1] else _FALSE)
        elif op == "not":
            pass
        elif op in ("and", "or"):
            count = item[1]
            pieces = [stack.pop() for _ in range(count)]
            if (op == "and") ^ sign:
                combined = _TRUE
                for piece in pieces:
                    combined = _product(combined, piece)
            else:
                combined = _dnf(c for piece in pieces for c in piece)
            stack.append(combined)
        else:
            op, a, b, m = item
            if op in (">", ">="):
                a, b = _neg(a), -b
            if op in ("<", ">"):
                b -= 1
            if op == "!=":
                sign = not sign
            kind = op if m else "eq" if op in ("=", "!=") else "le"
            stack.append(_opposite((kind, a, b, m)) if sign else _single(kind, a, b, m))
    return stack[0]


def _without(a, j):
    return a[:j] + (0,) + a[j+1:]


def _plan(c, j):
    indices = [i for i, (_, a, _, _) in enumerate(c) if a[j]]
    eqs = [i for i in indices if c[i][0] == "eq"]
    if not indices:
        return "skip", [], 1, 1
    if eqs:
        return "pivot", [min(eqs, key=lambda i: abs(c[i][1][j]))], 1, 1
    low = [i for i in indices if c[i][0] == "le" and c[i][1][j] < 0]
    high = [i for i in indices if c[i][0] == "le" and c[i][1][j] > 0]
    mods = [i for i in indices if c[i][3]]
    banned = sum(c[i][0] == "nmod" for i in mods)
    period = lcm(*(c[i][3] // gcd(c[i][3], c[i][1][j]) for i in mods))
    if not low or not high:
        if not banned:
            return "compatibility", mods, period, 1 + len(mods)*(len(mods)+1)//2
        choice = ("residues", mods, period, period)
    else:
        side = min((low, high), key=lambda rows: sum(abs(c[i][1][j]) for i in rows))
        choice = ("boundary", side, period, period*sum(abs(c[i][1][j]) for i in side))
        # A narrow strip can be enumerated even when the period is enormous.
        for i in low:
            for k in high:
                if c[k][1] == _neg(c[i][1]):
                    width = c[i][2] + c[k][2] + 1
                    if width < choice[3]:
                        choice = ("strip", [i, k], period, width)
    if (1 << banned) < choice[3] and all(not any(_without(c[i][1], j)) for i in indices):
        return "interval", indices, period, 1 << banned
    return choice


def _join(left, right):
    if left is None or right is None:
        return None
    x, m = left
    y, n = right
    g = gcd(m, n)
    if (y-x) % g:
        return None
    step = (y-x)//g * pow(m//g, -1, n//g) % (n//g)
    return x + m*step, m*(n//g)


def _count_interval(active, j, period):
    lo = hi = None
    base, forbidden = (0, 1), []
    for op, a, b, m in active:
        u = a[j]
        if not m:
            if u > 0:
                hi = b//u if hi is None else min(hi, b//u)
            else:
                lo = -((-b)//u) if lo is None else max(lo, -((-b)//u))
        else:
            # A primitive unary modular literal has invertible coefficient.
            pair = (b * pow(u, -1, m) % m, m)
            if op == "mod":
                base = _join(base, pair)
            else:
                forbidden.append(pair)
    if lo is None:
        lo = 0 if hi is None else hi - period + 1
    hi = lo + period - 1 if hi is None else min(hi, lo + period - 1)
    if hi < lo or base is None:
        return 0
    total = 0
    for size in range(len(forbidden)+1):
        for subset in combinations(forbidden, size):
            group = base
            for pair in subset:
                group = _join(group, pair)
            if group is not None:
                x, m = group
                total += (-1)**size * ((hi-x)//m - (lo-1-x)//m)
    return total


def _solve_clause(c, j, plan):
    mode, rows, period, cost = plan
    if mode == "skip":
        return [c], None
    fixed = [atom for atom in c if not atom[1][j]]
    active = [atom for atom in c if atom[1][j]]
    if mode == "interval":
        count = _count_interval(active, j, period)
        return ([tuple(fixed)] if count else []), hex(count)
    if mode == "compatibility":
        out = list(fixed)
        for i in rows:
            _, a, b, m = c[i]
            out.append(_atom("mod", _without(a, j), b, gcd(a[j], m)))
        for i, k in combinations(rows, 2):
            _, a, b, m = c[i]
            _, z, d, n = c[k]
            div = gcd(m*n, m*z[j], n*a[j])
            out.append(_atom("mod", tuple(z[j]*v-a[j]*w for v,w in zip(a,z)),
                             z[j]*b-a[j]*d, div))
        return [_clause(out)], None
    if mode == "residues":
        return [_clause(fixed + [_atom(op, _without(a,j), b-a[j]*r, m)
                                  for op,a,b,m in (c[i] for i in rows)])
                for r in range(period)], None
    out = []
    for i in rows[:1] if mode == "strip" else rows:
        _, a, b, _ = c[i]
        den, sign = abs(a[j]), (1 if a[j] > 0 else -1)
        linear = tuple(-sign*v for v in _without(a,j))
        for slack in range(cost if mode != "boundary" else den*period):
            const = sign*(b-slack)
            branch = fixed + [_atom("mod", linear, -const, den)]
            for op,z,d,n in active:
                v = tuple(den*r+z[j]*s for r,s in zip(_without(z,j),linear))
                branch.append(_atom(op, v, den*d-z[j]*const, den*n))
            out.append(_clause(branch))
    return out, None


def solve(problem):
    """Return a truth value and a compressed trace. No artificial variable box."""
    try:
        prefix, code = _parse(problem)
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return None
    inverted = bool(prefix) and prefix[-1][0] == "forall"
    dnf = _start(code, inverted)
    stages = []
    work = len(code)
    for j in reversed(range(len(prefix))):
        if (prefix[j][0] == "forall") != inverted:
            dnf = _complement(dnf)
            inverted = not inverted
        outputs, rules = [], []
        for clause in dnf:
            plan = _plan(clause,j)
            mode, rows, period, cost = plan
            branches, detail = _solve_clause(clause, j, plan)
            work += cost
            outputs.extend(branches)
            rules.append([mode, rows, hex(period), hex(cost), detail])
        dnf = _dnf(outputs)
        stages.append([rules, _stage_id(dnf)])
    _require(dnf in (_TRUE, _FALSE))
    return {"answer": bool(dnf) ^ inverted,
            "certificate": {"input": _input_id(prefix, code), "stages": stages},
            "work": work}


# The checker has its own Boolean compiler, interval counter and projection
# engine. It shares syntax checking and canonical literal/set arithmetic.
def _audit_formula(node, prefix, negated):
    flips = {"<":">=", "<=":">", ">":"<=", ">=":"<", "=":"!=", "!=":"=",
             "mod":"nmod", "nmod":"mod"}
    queue, results = [(node, negated, False)], []
    while queue:
        f, inv, reduce = queue.pop()
        if type(f) is bool:
            results.append(_TRUE if f != inv else _FALSE)
        elif reduce:
            out = _TRUE if (f[0] == "and") != inv else _FALSE
            for _ in f[1:]:
                part = results.pop()
                if (f[0] == "and") != inv:
                    out = _product(part,out)
                else:
                    out = _dnf(part+out)
            results.append(out)
        elif f[0] == "not":
            queue.append((f[1], not inv, False))
        elif f[0] in ("and","or"):
            queue.append((f,inv,True))
            # Reproduce the right-to-left fold. Joining adjacent opposite
            # inequalities into an equation can depend on grouping.
            queue.extend((sub,inv,False) for sub in reversed(f[1:]))
        else:
            rel = flips[f[0]] if inv else f[0]
            row = tuple(f[1].get(name,0) for _,name in prefix)
            rhs = f[2]
            if rel in _MOD:
                out = _single(rel,row,rhs,f[3])
            elif rel == "=":
                out = _single("eq",row,rhs)
            else:
                out = _FALSE
                if rel in ("<", "<=", "!="):
                    out += _single("le",row,rhs-int(rel!="<="))
                if rel in (">", ">=", "!="):
                    out += _single("le",_neg(row),-rhs-int(rel!=">="))
                out = _dnf(out)
            results.append(out)
    return results[0]


def _audit_count(c, j, period):
    # A signed collection of progressions, intersected one literal at a time.
    lower, upper = [], []
    weights = {(0,1): 1}
    for op,a,b,n in c:
        v = a[j]
        if not v:
            continue
        if op == "le":
            bound = Fraction(b,v)
            if v < 0:
                lower.append(bound.__ceil__())
            else:
                upper.append(bound.__floor__())
            continue
        next_weights = dict(weights) if op == "nmod" else {}
        for (x,d),w in weights.items():
            common = gcd(v*d,n)
            offset = b - v*x
            if offset % common:
                continue
            size = n // common
            k = (offset//common * pow(v*d//common, -1, size)) % size
            key = (x+d*k, d*size)
            next_weights[key] = next_weights.get(key,0) + (w if op=="mod" else -w)
        weights = {key:w for key,w in next_weights.items() if w}
    start = max(lower) if lower else min(upper)-period+1 if upper else 0
    stop = min(upper+[start+period-1])
    total = 0
    for (x,d),w in weights.items():
        first = start + (x-start)%d
        if first <= stop:
            total += w*(1 + (stop-first)//d)
    return total


def _audit_rule(c, j, rule):
    _require(type(rule) is list and len(rule)==5)
    mode, rows, tag, budget, detail = rule
    _require(type(mode) is str and type(rows) is list and all(type(i) is int for i in rows))
    _require(type(tag) is str and type(budget) is str)
    # Reject noncanonical, potentially expensive substitutions before replay.
    policy = _plan(c, j)
    _require((mode, rows, tag, budget) == (*policy[:2], hex(policy[2]), hex(policy[3])))
    _require(detail is None or (mode=="interval" and type(detail) is str))
    used = [i for i,(_,a,_,_) in enumerate(c) if a[j]]
    _require(all(i in used for i in rows))
    fixed = tuple(t for t in c if not t[1][j])
    low, high, tests, equal = [], [], [], []
    period = 1
    for i in used:
        op,a,b,m = c[i]
        if m:
            tests.append(i)
            period = lcm(period, m//gcd(a[j],m))
        elif op=="eq":
            equal.append(i)
        elif a[j]>0:
            high.append(i)
        else:
            low.append(i)
    if mode == "skip":
        _require(not used and rows == [] and tag == "0x1" and budget == "0x1")
        return [c],1
    _require(used)
    if mode == "pivot":
        _require(len(rows)==1 and rows[0] in equal and tag=="0x1")
        cost = 1
    else:
        _require(not equal and tag == hex(period))
        if mode == "compatibility":
            _require(rows==tests and (not low or not high))
            _require(all(c[i][0]=="mod" for i in tests))
            cost = 1 + len(rows)*(len(rows)+1)//2
        elif mode == "residues":
            _require(rows==tests and (not low or not high))
            cost = period
        elif mode == "interval":
            _require(rows==used and all(not any(_without(c[i][1],j)) for i in used))
            cost = 2**sum(c[i][0]=="nmod" for i in tests)
        elif mode == "boundary":
            _require(rows and (rows==low or rows==high))
            cost = sum(abs(c[i][1][j])*period for i in rows)
        else:
            _require(mode=="strip" and len(rows)==2 and rows[0] in low and rows[1] in high)
            p,q = (c[i] for i in rows)
            _require(p[1] == _neg(q[1]))
            cost = p[2]+q[2]+1
    _require(cost>0 and budget == hex(cost))
    if mode=="interval":
        count = _audit_count(c,j,period)
        _require(detail==hex(count))
        return ([fixed] if count else []), cost
    if mode=="compatibility":
        passed = list(fixed)
        for idx,i in enumerate(tests):
            _,a,b,m = c[i]
            ga = gcd(a[j],m)
            passed.append(_atom("mod",_without(a,j),b,ga))
            for k in tests[:idx]:
                _,v,d,n = c[k]
                gv = gcd(v[j],n)
                divisor = ga*gv*gcd(m//ga,n//gv)
                diff = tuple(a[j]*w-v[j]*u for u,w in zip(a,v))
                passed.append(_atom("mod",diff,a[j]*d-v[j]*b,divisor))
        return [_clause(passed)],cost
    if mode=="residues":
        outputs = []
        for residue in range(period):
            implications = list(fixed)
            for idx in tests:
                op,a,b,m = c[idx]
                implications.append(_atom(op,_without(a,j),b-a[j]*residue,m))
            outputs.append(_clause(implications))
        return outputs,cost

    # Project using integer cross-products with the tested boundary row.
    outputs = []
    for idx in rows if mode=="boundary" else rows[:1]:
        _,p,q,_ = c[idx]
        u = p[j]
        for offset in range(abs(u)*period if mode=="boundary" else cost):
            atoms = [_atom("mod",_without(p,j),q-offset,abs(u))]
            for op,a,b,m in c:
                if not a[j]:
                    atoms.append((op,a,b,m))
                    continue
                other = tuple(u*y - a[j]*x for x,y in zip(p,a))
                rhs = u*b - a[j]*(q-offset)
                if u < 0:
                    other, rhs = _neg(other), -rhs
                atoms.append(_atom(op,other,rhs,abs(u)*m))
            outputs.append(_clause(atoms))
    return outputs,cost


def verify(problem, result):
    """Replay the certificate with checked coverage and independent projections."""
    try:
        prefix, code = _parse(problem)
        _require(type(result) is dict and set(result)=={"answer","certificate","work"})
        _require(type(result["answer"]) is bool and type(result["work"]) is int)
        proof = result["certificate"]
        _require(type(proof) is dict and set(proof)=={"input","stages"})
        _require(type(proof["input"]) is str and proof["input"]==_input_id(prefix,code))
        stages = proof["stages"]
        _require(type(stages) is list and len(stages)==len(prefix))
        polarity = bool(prefix) and prefix[-1][0]=="forall"
        formula = _audit_formula(problem["formula"],prefix,polarity)
        units = len(code)
        for j, stage in zip(reversed(range(len(prefix))),stages):
            _require(type(stage) is list and len(stage)==2)
            negative = prefix[j][0]=="forall"
            if negative != polarity:
                formula = _complement(formula)
                polarity = negative
            rules, end_id = stage
            _require(type(rules) is list and len(rules)==len(formula))
            _require(type(end_id) is str)
            residual = []
            for clause, rule in zip(formula,rules):
                branch, amount = _audit_rule(clause,j,rule)
                units += amount
                residual.extend(branch)
            formula = _dnf(residual)
            _require(end_id==_stage_id(formula))
        _require(formula in (_TRUE,_FALSE))
        return (units == result["work"] and result["answer"] == ((formula==_TRUE) != polarity))
    except (ValueError, TypeError, IndexError, KeyError, RecursionError, ArithmeticError):
        return False


def _choose(clause):
    """A concrete integer in a satisfiable normalized one-variable clause."""
    if clause is None:
        return None
    eq = next((b for op,a,b,m in clause if op == "eq"), None)
    if eq is not None:
        # Normalization gives the primitive equation x = eq.
        return eq if all(_atom(op, (), b-a[0]*eq, m) is True
                         for op,a,b,m in clause) else None
    lo = next((-b for op,a,b,m in clause if op=="le" and a[0]<0), None)
    hi = next((b for op,a,b,m in clause if op=="le" and a[0]>0), None)
    modular = [row for row in clause if row[3]]
    period = lcm(*(row[3] for row in modular))
    if lo is None:
        lo = 0 if hi is None else hi-period+1
    hi = min(hi,lo+period-1) if hi is not None else lo+period-1
    if period <= (1 << sum(row[0]=="nmod" for row in modular)):
        return next((x for x in range(lo,hi+1) if
                     all((((a[0]*x-b) % m)==0) == (op=="mod")
                         for op,a,b,m in modular)),None)

    def count(start,stop):
        return _count_interval(modular+[("le",(-1,),-start,0),("le",(1,),stop,0)],0,period)
    if not count(lo,hi):
        return None
    while lo < hi:
        mid = (lo+hi)//2
        if count(lo,mid):
            hi = mid
        else:
            lo = mid+1
    return lo


def move(problem, history):
    """Return an integer winning next move or None if no such move exists.

    History assigns an initial segment of the quantified variables. Existential
    turns aim to make the matrix true, universal turns to make it false.
    A malformed or complete history raises ValueError.
    """
    prefix, code = _parse(problem)
    _require(type(history) is list and len(history)<len(prefix)
             and all(type(n) is int for n in history))
    index = len(history)
    inv = prefix[-1][0]=="forall"
    dnf = _start(code,inv)
    for j in reversed(range(index,len(prefix))):
        if (prefix[j][0]=="forall") != inv:
            dnf = _complement(dnf)
            inv = not inv
        if j == index:
            break
        dnf = _dnf(branch for c in dnf for branch in _solve_clause(c,j,_plan(c,j))[0])
    for c in dnf:
        unary = _clause(_atom(op,(a[index],),b-sum(u*v for u,v in zip(a,history)),m)
                        for op,a,b,m in c)
        value = _choose(unary)
        if value is not None:
            return value
    return None


def examples():
    """Representative sentences, including unbounded alternating quantifiers."""
    def sentence(prefix,formula):
        return {"kind":"arithmetic","prefix":prefix,"formula":formula}
    xy = [["forall","x"],["exists","y"]]
    return [
        (sentence(xy,["and",["<=",{"y":7,"x":-1},0],["<",{"x":1,"y":-7},7]]), True),
        (sentence(xy,["=",{"y":2,"x":-1},0]), False),
        (sentence([["exists","x"],["forall","y"]],[">=",{"x":1,"y":-1},0]), False),
        (sentence(xy,["and",["mod",{"y":1,"x":-1},0,12],
                            ["mod",{"y":1,"x":-1},6,18],[">",{"y":1,"x":-3},4]]), True),
        (sentence([["exists","n"]],["and",["mod",{"n":1},7,10**60+7],
                                          ["nmod",{"n":1},7,19],[">",{"n":1},10**100]]),True),
        (sentence([["exists","n"]],["and",["nmod",{"n":1},0,2],
                                          ["nmod",{"n":1},1,2]]),False),
        (sentence([],["not",["or"]]), True)
    ]
