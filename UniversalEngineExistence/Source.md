# Python implementation and regression tests

Use Python 3.11 or later. Save this Markdown file as `Source.md` in a
fresh directory and run the following Python snippet there. The snippet
creates each module once. Run `python -m unittest discover` for the
standalone suite. The optional `existence_engine` and
`check_existence` modules use EngineArithmetic. The latter also uses UniversalEngineTransfer.
See [the examples and commands](README.md).

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['arithmetic.py', 'check_existence.py', 'cones.py', 'core.py', 'descent.py', 'efx.py', 'existence.py', 'existence_engine.py', 'induction.py', 'structure.py', 'test_existence.py', 'test_induction.py', 'test_structure.py', 'test_topology.py', 'topology.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n",1)[0]
    with Path(name).open("x", encoding="utf8", newline="\n") as f:
        f.write(body + "\n")
~~~

## arithmetic.py

~~~python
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
~~~

## check_existence.py

~~~python
"""Optional integration tests with EngineArithmetic and UniversalEngineTransfer."""
import unittest
import engine
import existence_engine as adapter


class Integration(unittest.TestCase):
    def test_shared(self):
        adapter._ready.clear()
        p = dict(kind='efx_theorem',extra=4)
        q = dict(kind='portfolio',atoms={'x':p,'y':p},goal=['and','x','y'])
        self.assertFalse(adapter.recognizes(p))
        self.assertTrue(adapter.prepare(p))
        r = engine.solve(q)
        self.assertEqual(r['paid'],1)
        adapter._ready.clear()
        self.assertTrue(r['answer'] and engine.verify(q,r))
        r['evidence']['x']['evidence']['rank'] = []
        self.assertFalse(engine.verify(q,r))
        self.assertEqual(engine.probe(dict(kind='efx_theorem'))['rating'],'unresolved')

    def test_mixed(self):
        import transfer_engine
        a = dict(kind='efx_all',n=2,supply=[2,1])
        b = dict(kind='efx_theorem',n=2)
        p = dict(kind='portfolio',atoms={'x':a,'y':b},goal=['and','x','y'])
        r = engine.probe(p)
        self.assertEqual(r['rating'],'resolved')
        self.assertTrue(r['proof']['answer'] and engine.verify(p,r['proof']))


if __name__=='__main__':
    unittest.main()
~~~

## cones.py

~~~python
"""Exact positive solutions of strict homogeneous integer inequalities."""

from math import gcd


def _validate(rows, dim):
    if type(dim) is not int or dim < 0:
        raise ValueError("dim must be a nonnegative integer")
    if type(rows) not in (list, tuple):
        raise ValueError("rows must be a list or tuple")
    for row in rows:
        if type(row) not in (list, tuple) or len(row) != dim:
            raise ValueError("each row must have dim entries")
        if any(type(x) is not int for x in row):
            raise ValueError("all coefficients must be integers")


def verify(rows, dim, result):
    """Check a complete certificate directly, without solving a system."""
    try:
        _validate(rows, dim)
    except ValueError:
        return False
    if type(result) is not dict or type(result.get("status")) is not str:
        return False
    if result["status"] == "sat" and result.keys() == {"status", "point"}:
        x = result["point"]
        return (type(x) is list and len(x) == dim
                and all(type(v) is int and v > 0 for v in x)
                and all(sum(a * v for a, v in zip(row, x)) > 0 for row in rows))
    if result["status"] == "unsat" and result.keys() == {"status", "weights"}:
        w = result["weights"]
        n = len(rows)
        if type(w) is not list or len(w) != n + dim:
            return False
        if not all(type(v) is int and v >= 0 for v in w) or not any(w):
            return False
        # The last dim entries are coefficients of the coordinate rows.
        return all(w[n + j] + sum(w[k] * row[j] for k, row in enumerate(rows)) == 0
                   for j in range(dim))
    return False


def solve(rows, dim, *, limit=100000):
    """Solve a.x > 0 for all rows and x > 0, or return unknown on budget exhaustion.

    Charge dim**2 to initialize the basis, len(rows)+dim per scan and
    dim**2 per elimination attempt. Input validation is outside this budget.
    """
    _validate(rows, dim)
    if type(limit) is not int or limit < 0:
        raise ValueError("limit must be a nonnegative integer")
    n = len(rows)
    square = dim * dim
    used = 0

    def exhausted():
        return {"status": "unknown", "reason": "limit", "limit": limit, "used": used}

    if square > limit:
        return exhausted()
    used += square
    indices = range(dim)
    # B is the matrix of current tight rows in basis order. The vectors
    # stored below are columns of D * B^{-1}, with D = |det B|.
    basis = list(range(n, n + dim))
    columns = [tuple(int(j == k) for j in indices) for k in indices]
    D = 1
    while True:
        if n + dim > limit - used:
            return exhausted()
        used += n + dim
        # A point solving Bx = 1 has numerator equal to the column sum.
        point = [sum(row) for row in zip(*columns)]
        worst = D
        entering = None
        for j, value in enumerate(point):
            if value < worst:
                worst, entering = value, n + j
        for k, row in enumerate(rows):
            value = sum(a * x for a, x in zip(row, point))
            if value < worst:
                worst, entering = value, k
        if entering is None:
            divisor = gcd(*point) or 1
            return {"status": "sat", "point": [x // divisor for x in point]}

        if square > limit - used:
            return exhausted()
        used += square
        # Express D times the violated row in the current basis.
        if entering >= n:
            coeff = [v[entering - n] for v in columns]
        else:
            row = rows[entering]
            coeff = [sum(a * z for a, z in zip(row, v)) for v in columns]

        # Lexicographically smallest column / positive coefficient.
        leave = None
        for k, c in enumerate(coeff):
            if c <= 0:
                continue
            if leave is None or (
                tuple(z * coeff[leave] for z in columns[k])
                < tuple(z * c for z in columns[leave])
            ):
                leave = k
        if leave is None:
            divisor = gcd(D, *coeff)
            w = [0] * (n + dim)
            w[entering] = D // divisor
            for k, label in enumerate(basis):
                w[label] = -coeff[k] // divisor
            return {"status": "unsat", "weights": w}

        # Fraction-free inverse update for a single replaced row.
        pivot = coeff[leave]
        direction = columns[leave]
        for k in indices:
            if k != leave:
                c = coeff[k]
                columns[k] = tuple((pivot * x - c * y) // D
                                   for x, y in zip(columns[k], direction))
        D = pivot
        basis[leave] = entering
~~~

## core.py

~~~python
"""Existence by local completion, active-set growth and matching."""
from itertools import combinations
import arithmetic
import descent
from descent import nat,need,Limit
import efx


def schema(extra=None,seven=True):
    need((extra is None or nat(extra)) and type(seven) is bool)
    fields = ['inside','spare','surplus']
    i,u,h = [{x:1} for x in fields]
    domain = ['and',['>=',u,1],['or',['>',i,0],['=',h,0]]]
    if extra is not None:
        domain.append(['<=',dict.fromkeys(fields,1),extra])
    growth = {'inside_next':1,'inside':-1}
    remaining = {'spare_next':1,'surplus_next':1,'spare':-1,'surplus':-1}
    moves = ['or',['and',['=',growth,1],['=',remaining,-1]],
                  ['and',['=',growth,0],['=',remaining,0],['<',{'spare_next':1,'spare':-1},0]]]
    rules = {'paths':['<=',i,2], 'distinct_spares':['>=',{'spare':1,'inside':-1},0]}
    if seven:
        rules['seven_goods'] = ['and',['=',i,3],['=',h,0]]
    return dict(kind='descent',variables=fields,domain=domain,moves=moves,rules=rules)


def residual(extra,seven=True):
    """All uncovered abstract states at this exact excess."""
    need(nat(extra))
    model = descent.Problem(schema(extra,seven))
    f = model.missing(model.rules)['formula']
    for i in range(extra):
        for u in range(1,extra-i+1):
            x = dict(zip(model.xs,[i,u,extra-i-u]))
            if descent.holds(f,x):
                yield x


def frontier(limit=100000,seven=True):
    """Find the least uncovered excess by exact projection and replay."""
    model = descent.Problem(schema(None,seven))
    q = model.missing(model.rules)
    w = descent.witness(q)
    if w is None:
        return None
    lo,hi = 0,sum(w)
    while lo<hi:
        mid = (lo+hi)//2
        q2 = descent.Problem(schema(mid,seven))
        if descent.witness(q2.missing(q2.rules)) is None:
            lo = mid+1
        else:
            hi = mid
    if lo>limit:
        raise Limit
    return dict(extra=lo,states=list(residual(lo,seven)),
                below=descent.solve(schema(lo-1,seven),limit))


def validate(v):
    need(type(v) is list and v and type(v[0]) is list)
    n,m = len(v),len(v[0])
    need(all(type(row) is list and len(row)==m and all(map(nat,row)) for row in v))
    return n,m


def valid(v,b):
    """Original goods, exact partition, all deletions, including zeros."""
    try:
        n,m = validate(v)
        need(type(b) is list and len(b)==n and all(type(row) is list for row in b))
        goods = [g for row in b for g in row]
        need(all(map(nat,goods)) and sorted(goods)==list(range(m)))
        return all(sum(row[x] for x in own)>=sum(row[x] for x in other)
                   -min((row[x] for x in other),default=0)
                   for row,own in zip(v,b) for other in b)
    except (TypeError,ValueError,IndexError):
        return False


def parts(s,t,low):
    if t==0:
        if not s:
            yield []
        return
    if t==1:
        if len(s)>=low:
            yield [s]
        return
    for size in range(low,len(s)-(t-1)*low+1):
        for tail in combinations(s[1:],size-1):
            b = (s[0],)+tail
            for rest in parts(tuple(g for g in s if g not in b),t-1,low):
                yield [b]+rest


def construct(values,limit=100000):
    """Keep outside singleton slots. Search for a complete or smaller state."""
    n,m = validate(values)
    need(nat(limit))
    k = m-n
    trace = []
    used = 0

    def done(b):
        need(valid(values,b))
        return dict(status='sat',bundles=b,states=trace,patterns=used)

    if k<=0:
        return done([[i] if i<m else [] for i in range(n)])
    if n==1:
        return done([list(range(m))])
    if k>limit:
        return dict(status='unknown',reason='active size')
    unit = 1<<m
    v = [[(m+2)*unit*x+unit+(1<<j) for j,x in enumerate(row)] for row in values]
    goods = set(range(m))
    active = set(goods)
    b = []
    for row in v:
        g = max(active,key=row.__getitem__)
        active.remove(g)
        b.append([g])
    free = k

    def match(pool,inside):
        nonlocal used
        if used>=limit:
            raise Limit
        used += 1
        slots = [list(t) for t in inside]+[[g] for g in sorted(goods-pool)]
        need(len(slots)==n)
        adj = []
        for row in v:
            floor = max(row[g] for g in pool)
            scores = [sum(row[g] for g in slot) for slot in slots]
            for j,t in enumerate(inside):
                floor = max(floor,scores[j]-min(row[g] for g in t))
            choices = [j for j,x in enumerate(scores) if x>=floor]
            if not choices:
                return None
            adj.append(choices)
        hit = efx.match(adj)
        if 'assignment' in hit:
            return [slots[j] for j in hit['assignment']]

    def options():
        for g in sorted(goods-active):
            pool = active|{g}
            t = len(pool)-k
            for r in range(k-t,-1,-1):
                yield pool,t,r
        t = len(active)-k
        for r in range(free):
            yield active,t,r

    try:
        while free:
            i = len(active)-k
            trace.append([i,free,k-i-free])
            for pool,t,r in options():
                answer = None
                for assigned in combinations(sorted(pool),len(pool)-r):
                    for blocks in parts(assigned,t,2 if r else 1):
                        answer = match(pool,blocks)
                        if answer is not None:
                            break
                    if answer is not None:
                        break
                if answer is not None:
                    active,free,b = pool,r,answer
                    break
            else:
                return dict(status='unknown',reason='no local progress',states=trace,
                            active=sorted(active),partial=b,patterns=used)
        return done(b)
    except (Limit,RecursionError):
        return dict(status='unknown',reason='pattern limit or depth',states=trace,patterns=used)


def seven(values,pairs):
    """Three pair holders, columns restricted to the current active set."""
    n,m = validate(values)
    need(n==3 and m>=7 and type(pairs) is list and len(pairs)==3
         and all(type(x) is list and len(x)==2 and all(nat(g) and g<m for g in x)
                 for x in pairs))
    assigned = {g for x in pairs for g in x}
    need(len(assigned)==6 and all(sum(v[g] for g in x)>=max(v) for v,x in zip(values,pairs)))
    pairs = [b.copy() for b in pairs]
    fav = [max(range(m),key=v.__getitem__) for v in values]
    while len(set(fav)-assigned)>1:
        i = next(i for i,g in enumerate(fav) if g not in assigned)
        x = next(g for g in pairs[i] if g not in fav)
        pairs[i][pairs[i].index(x)] = fav[i]
        assigned.remove(x)
        assigned.add(fav[i])
    chosen = min((set(fav)-assigned) or (set(range(m))-assigned))
    need(set(fav)<=assigned|{chosen})
    return dict(pairs=pairs,spare=chosen,omitted=sorted(set(range(m))-assigned-{chosen}))
~~~

## descent.py

~~~python
"""Discover conserved forms and lexicographic descent for integer relations."""
from fractions import Fraction
from itertools import combinations
from math import lcm
import arithmetic


class Limit(Exception):
    pass


def need(x):
    if not x:
        raise ValueError('invalid theorem problem or evidence')


def nat(x):
    return type(x) is int and x>=0


def vec(a,d):
    return type(a) is list and len(a)==d and all(type(x) is int for x in a)


def kernel(rows,d):
    """Integer basis over Q by elimination."""
    pivots = {}
    for row in rows:
        v = list(map(Fraction,row))
        for j,b in pivots.items():
            v = [x-v[j]*y for x,y in zip(v,b)]
        if not any(v):
            continue
        j = next(i for i,x in enumerate(v) if x)
        v = [x/v[j] for x in v]
        for i,b in pivots.items():
            pivots[i] = [x-b[j]*y for x,y in zip(b,v)]
        pivots[j] = v
    basis = []
    for i in range(d):
        if i in pivots:
            continue
        v = [Fraction(int(t==i)) for t in range(d)]
        for j,b in pivots.items():
            v[j] = -b[i]
        scale = lcm(*(x.denominator for x in v))
        basis.append([int(scale*x) for x in v])
    return basis


def rename(f):
    if type(f) is bool:
        return f
    if f[0] in ('and','or','not'):
        return [f[0],*map(rename,f[1:])]
    return [f[0],{x+'_next':v for x,v in f[1].items()},*f[2:]]


def query(names,expr):
    return dict(kind='arithmetic',prefix=[['exists',x] for x in names],formula=expr)


def holds(f,point):
    if type(f) is bool:
        return f
    op = f[0]
    if op=='and':
        return all(holds(a,point) for a in f[1:])
    if op=='or':
        return any(holds(a,point) for a in f[1:])
    if op=='not':
        return not holds(f[1],point)
    a = sum(point[k]*v for k,v in f[1].items())
    b = f[2]
    if op in ('mod','nmod'):
        return ((a-b)%f[3]==0)==(op=='mod')
    return {'=':a==b,'!=':a!=b,'<':a<b,'>':a>b,'<=':a<=b,'>=':a>=b}[op]


class Problem:
    def __init__(self,p):
        need(type(p) is dict and set(p)=={'kind','variables','domain','moves','rules'}
             and p['kind']=='descent')
        xs = self.xs = p['variables']
        need(type(xs) is list and xs and all(type(x) is str and x and not x.endswith('_next')
             for x in xs) and len(set(xs))==len(xs))
        self.d = len(xs)
        self.all = xs+[x+'_next' for x in xs]
        self.domain = ['and',p['domain'],*([">=",{x:1},0] for x in xs)]
        need(arithmetic.recognizes(query(xs,self.domain)))
        self.rel = ['and',self.domain,rename(self.domain),p['moves']]
        need(arithmetic.recognizes(query(self.all,self.rel)))
        self.rules = p['rules']
        need(type(self.rules) is dict and all(type(k) is str and k and
             arithmetic.recognizes(query(xs,v)) for k,v in self.rules.items()))

    def delta(self,a,op):
        pairs = zip(self.xs,a)
        expr = {s:b for x,w in pairs for s,b in [(x,-w),(x+'_next',w)] if w}
        return [op,expr,0]

    def missing(self,selected):
        return query(self.xs,['and',self.domain,['not',['or',*(self.rules[k] for k in selected)]]])

    def not_descending(self,ranks):
        bad = True
        for v in reversed(ranks):
            bad = ['or',self.delta(v,'>'),['and',self.delta(v,'='),bad]]
        return query(self.all,['and',self.rel,bad])

    def violation(self,basis):
        return query(self.all,['and',self.rel,['or',*(self.delta(v,'!=') for v in basis)]])


def witness(q):
    out = []
    for _ in q['prefix']:
        v = arithmetic.move(q,out)
        if v is None:
            return None
        out.append(v)
    need(holds(q['formula'],dict(zip((x for _,x in q['prefix']),out))))
    return out


def solve(p,limit=100000):
    m = Problem(p)
    need(nat(limit))
    budget = limit

    def decide(q):
        nonlocal budget
        if not budget:
            raise Limit
        budget -= 1
        a = arithmetic.solve(q)
        need(a is not None)
        return a

    try:
        steps,span = [],[]
        while True:
            basis = kernel(span,m.d)
            q = m.violation(basis)
            conserved = decide(q)
            if not conserved['answer']:
                break
            w = witness(q)
            need(w is not None)
            steps.append(w)
            span.append([b-a for a,b in zip(w,w[m.d:])])
        ranks,equal = [],[]
        while True:
            down = decide(m.not_descending(ranks))
            if not down['answer']:
                break
            left = ['and',m.rel,*equal]
            def find():
                for size in range(1,m.d+1):
                    for indices in combinations(range(m.d),size):
                        v = [int(i in indices) for i in range(m.d)]
                        if decide(query(m.all,['and',left,m.delta(v,'>')]))['answer']:
                            continue
                        if decide(query(m.all,['and',left,m.delta(v,'<')]))['answer']:
                            return v
            v = find()
            if v is None:
                return dict(status='unknown',reason='no further subset sum rank',
                            partial=ranks,invariants=basis)
            ranks.append(v)
            equal.append(m.delta(v,'='))
        chosen = sorted(m.rules)
        cover = decide(m.missing(chosen))
        hole = None
        if cover['answer']:
            hole = witness(m.missing(chosen))
            need(hole is not None)
        else:
            for name in list(chosen):
                trial = [k for k in chosen if k!=name]
                a = decide(m.missing(trial))
                if not a['answer']:
                    chosen,cover = trial,a
        return dict(answer=hole is None,invariants=basis,samples=steps,
                    invariance=conserved,rank=ranks,descent=down,
                    selected=chosen,coverage=cover,hole=hole)
    except (Limit,RecursionError):
        return dict(status='unknown',reason='projection query limit or recursion depth')


def verify(p,r):
    try:
        m = Problem(p)
        need(type(r) is dict and set(r)=={'answer','invariants','samples','invariance',
             'rank','descent','selected','coverage','hole'} and type(r['answer']) is bool)
        steps = r['samples']
        need(type(steps) is list and len(steps)<=m.d)
        span = []
        for w in steps:
            need(vec(w,2*m.d) and holds(m.rel,dict(zip(m.all,w))))
            span.append([b-a for a,b in zip(w,w[m.d:])])
        basis = r['invariants']
        need(type(basis) is list and all(vec(v,m.d) for v in basis) and basis==kernel(span,m.d))
        need(arithmetic.verify(m.violation(basis),r['invariance'])
             and r['invariance']['answer'] is False)
        ranks = r['rank']
        need(type(ranks) is list and all(vec(v,m.d) and min(v)>=0 for v in ranks))
        need(arithmetic.verify(m.not_descending(ranks),r['descent'])
             and r['descent']['answer'] is False)
        chosen = r['selected']
        need(type(chosen) is list and chosen==sorted(set(chosen)) and set(chosen)<=set(m.rules))
        q = m.missing(chosen)
        need(arithmetic.verify(q,r['coverage']) and r['coverage']['answer'] is not r['answer'])
        if r['answer']:
            return r['hole'] is None
        w = r['hole']
        return (chosen==sorted(m.rules) and vec(w,m.d)
                and holds(q['formula'],dict(zip(m.xs,w))))
    except (ValueError,KeyError,TypeError,IndexError,AttributeError,ArithmeticError,RecursionError):
        return False
~~~

## efx.py

~~~python
"""Typed additive EFX via unordered partitions and bipartite matching."""

from collections import deque
from math import gcd


def _valid_shape(n, supply):
    return (type(n) is int and n > 0 and type(supply) is list
            and all(type(c) is int and c > 0 for c in supply))


def _matrix(rows, n, width):
    return (type(rows) is list and len(rows) == n
            and all(type(row) is list and len(row) == width
                    and all(type(c) is int and c >= 0 for c in row)
                    for row in rows))


def verify(n, supply, values, bundles):
    """Check an allocation in agent order using the original EFX comparisons."""
    if not _valid_shape(n, supply):
        return False
    if not (_matrix(values, n, len(supply)) and _matrix(bundles, n, len(supply))):
        return False
    if [sum(column) for column in zip(*bundles)] != supply:
        return False
    for v, own in zip(values, bundles):
        score = sum(x * y for x, y in zip(v, own))
        for other in bundles:
            total = sum(x * y for x, y in zip(v, other))
            if any(c and score < total - x for c, x in zip(other, v)):
                return False
    return True


def match(adj):
    """Cover every left vertex by distinct slots or give a Hall deficit."""
    if type(adj) is not list or any(
        type(row) is not list or any(type(j) is not int or j < 0 for j in row)
        for row in adj
    ):
        raise ValueError("expected lists of nonnegative integer slot indices")
    assignment = [None] * len(adj)
    owner = {}
    for root in range(len(adj)):
        # An alternating tree has one entering edge for each discovered slot.
        queue = deque([root])
        parent = {}
        while queue:
            i = queue.popleft()
            for j in adj[i]:
                if j in parent:
                    continue
                parent[j] = i
                if j in owner:
                    queue.append(owner[j])
                    continue
                # Reverse the augmenting path from this free slot.
                while j is not None:
                    i = parent[j]
                    owner[j] = i
                    assignment[i], j = j, assignment[i]
                break
            else:
                continue
            break
        else:
            return {"hall": sorted([root] + [owner[j] for j in parent])}
    return {"assignment": assignment}


def _least_rows(rem, slots, floor):
    """Generate possible lexicographically least rows at least floor."""
    if slots == 1:
        if rem >= floor:
            yield rem
        return
    width = len(rem)
    row = [0] * width
    # tight is the fewest rows still tied with row on the chosen prefix.
    # A surplus unit can release at most one such row from the tie.
    stack = [(slots, True, iter(range(floor[0], rem[0] // slots + 1)))]
    while stack:
        j = len(stack) - 1
        tight, equal, choices = stack[-1]
        c = next(choices, None)
        if c is None:
            stack.pop()
            continue
        row[j] = c
        if j + 1 == width:
            yield tuple(row)
            continue
        tight = max(1, tight - (rem[j] - tight * c))
        equal = equal and c == floor[j]
        lo = floor[j + 1] if equal else 0
        stack.append((tight, equal, iter(range(lo, rem[j + 1] // tight + 1))))


def _partitions(n, supply):
    width = len(supply)
    m = sum(supply)
    if m <= n:
        out = [(0,) * width] * (n - m)
        for t in reversed(range(width)):
            out.extend([(0,) * t + (1,) + (0,) * (width - t - 1)] * supply[t])
        yield out
        return
    floor = (0,) * (width - 1) + (1,)
    rem = tuple(supply)
    stack = [(rem, _least_rows(rem, n, floor))]
    prefix = []
    while stack:
        rem, choices = stack[-1]
        row = next(choices, None)
        if row is None:
            stack.pop()
            if prefix:
                prefix.pop()
        elif len(stack) == n:
            yield prefix + [row]
        else:
            prefix.append(row)
            rest = tuple(x - y for x, y in zip(rem, row))
            stack.append((rest, _least_rows(rest, n - len(prefix), row)))


def build(n, supply, *, limit=100000):
    """Compile exact universality patterns. Return unknown on budget exhaustion."""
    if not _valid_shape(n, supply):
        raise ValueError("expected positive agent count and list of positive counts")
    if type(limit) is not int or limit < 0:
        raise ValueError("limit must be a nonnegative integer")
    used = 0
    width = len(supply)
    size = n * max(1, width)

    def exhausted():
        return {"status": "unknown", "reason": "limit", "limit": limit, "used": used}

    if size > limit:
        return exhausted()
    patterns = []
    for rows in _partitions(n, supply):
        if size > limit - used:
            return exhausted()
        used += size
        tests = {}
        distinct = list(dict.fromkeys(rows))
        targets = [row for row in distinct if sum(row) > 1]
        for own in distinct:
            directions = set()
            for other in targets:
                if own == other:
                    continue
                for t, count in enumerate(other):
                    if not count:
                        continue
                    if width > limit - used:
                        return exhausted()
                    used += width
                    d = tuple(x - y + (s == t)
                              for s, (x, y) in enumerate(zip(own, other)))
                    if min(d) < 0:
                        divisor = gcd(*d)
                        directions.add(tuple(c // divisor for c in d))
            tests[own] = [list(d) for d in sorted(directions)]
        patterns.append({"bundles": [list(row) for row in rows],
                         "tests": [tests[row] for row in rows]})
    return {"status": "ok", "patterns": patterns}
~~~

## existence.py

~~~python
"""Theorem-driven reductions with checked source hypotheses and witness lifting."""
import argparse
import hashlib
import json
from pathlib import Path
import core
import descent
import induction
import structure
import topology
from descent import nat,need,Limit

CAP = 100000
TOPO = ('efx_crossing','efx_exception','efx_sperner')
TAIL = ('efx_order','efx_conic','efx_signed')
KINDS = (*TOPO,*TAIL,'efx_theorem','efx_instance','descent')


def digest(p):
    return hashlib.sha256(json.dumps(p,sort_keys=True,separators=(',',':'),
                                     allow_nan=False).encode()).hexdigest()


def bound(p):
    need(set(p)-{'seven'} in ({'kind'},{'kind','extra'},{'kind','n'},{'kind','n','m'}))
    need(type(p.get('seven',True)) is bool)
    if 'n' in p:
        need(nat(p['n']) and p['n']>0)
    if 'm' in p:
        need(nat(p['m']))
        return max(0,p['m']-p['n'])
    if 'extra' in p:
        need(nat(p['extra']))
        return p['extra']


def subgoal(p,tail):
    if p['kind']=='efx_order':
        n = p['n']
    elif p['kind']=='efx_conic':
        n = len(p['rays'])
    else:
        n = len(p['values'])
    return dict(kind='efx_theorem',n=n,m=len(tail['core']))


def plan(p):
    need(type(p) is dict and p.get('kind') in KINDS)
    k = p['kind']
    if k=='descent':
        model = descent.Problem(p)
        return dict(law='integer descent',dimension=model.d,guards=sorted(model.rules))
    if k=='efx_theorem':
        max_extra = bound(p)
        if p.get('n') in (1,2):
            return dict(law='single' if p['n']==1 else 'crossing')
        schema = core.schema(max_extra,p.get('seven',True))
        return dict(law='active set descent',max_extra=max_extra,
                    active_bound=None if max_extra is None else 2*max_extra,
                    guards=schema['rules'])
    if k in TAIL:
        return dict(law='insertion',reduction='unrestricted EFX on remaining goods')
    if k=='efx_instance':
        need(set(p)=={'kind','values'})
        n,m = core.validate(p['values'])
        return dict(law='construct',n=n,m=m,attempts=['signed','designation','peel','matching'])
    return dict(law={'efx_exception':'adjacent thresholds','efx_crossing':'load crossing',
                     'efx_sperner':'parity and robust matching'}[k])


def theorem(p,limit):
    strategy = plan(p)
    law = strategy['law']
    if law=='single':
        return 'single',{}
    if law=='crossing':
        return 'crossing',topology.solve(dict(kind='efx_crossing',n=2),limit)
    schema = core.schema(bound(p),p.get('seven',True))
    r = descent.solve(schema,limit)
    if r.get('answer') is False:
        need(descent.verify(schema,r))
        return None,dict(status='unknown',reason='uncovered progress hypothesis',
                         obligation=r)
    if 'answer' not in r:
        return None,r
    return 'progress',r


def prove(p,limit):
    k = p['kind']
    if k=='descent':
        r = descent.solve(p,limit)
        return ('descent' if 'answer' in r else None),r
    if k=='efx_theorem':
        return theorem(p,limit)
    if k in TOPO:
        r = topology.solve(p,limit)
        return ('topology' if r.get('answer') else None),r
    if k in TAIL:
        r = structure.solve(p,limit)
        if r.get('answer'):
            return 'insertion',r
        if 'core' not in r:
            return None,r
        small = solve(subgoal(p,r),limit)
        if small.get('answer'):
            return 'extension',dict(tail=r,base=small)
        return None,dict(status='unknown',reason='residual core',tail=r,base=small)
    v = p['values']
    r = structure.discover(v,limit)
    if r.get('answer'):
        return 'signed',r
    if len(v[0])>=len(v)>=2:
        static = induction.designate(v,limit)
        if static['status']=='sat':
            return 'peel',static
    z = induction.solve(v,limit)
    if z['status']=='sat':
        return 'peel',z
    ids = r['core'] if 'core' in r else list(range(len(v[0])))
    x = [[row[g] for g in ids] for row in v]
    local = core.construct(x,limit)
    if local['status']=='sat':
        if 'core' in r:
            b = [[ids[g] for g in row] for row in local['bundles']]
            return 'local extension',dict(tail=r,allocation=b)
        return 'matching',local['bundles']
    if x!=v:
        full = core.construct(v,limit)
        if full['status']=='sat':
            return 'matching',full['bundles']
    return None,dict(status='unknown',reason='no completed construction',
                     residual=local,columns=ids,induction=z.get('reason'))


def solve(p,limit=CAP):
    need(nat(limit))
    plan(p)
    try:
        rule,ev = prove(p,limit)
        if rule is None:
            return ev
        result = dict(answer=ev['answer'] if rule=='descent' else True,
                      problem=digest(p),rule=rule,evidence=ev)
        if not verify(p,result,limit):
            raise ArithmeticError('internal proof replay failed')
        return result
    except (RecursionError,Limit):
        return dict(status='unknown',reason='search or depth limit')


def verify(p,r,limit=CAP):
    try:
        info = plan(p)
        need(nat(limit) and type(r) is dict and set(r)=={'problem','answer','rule','evidence'}
             and r['problem']==digest(p) and type(r['answer']) is bool)
        k,rule,ev = p['kind'],r['rule'],r['evidence']
        if k=='descent':
            return rule=='descent' and descent.verify(p,ev) and ev['answer'] is r['answer']
        need(r['answer'])
        if k=='efx_theorem':
            if rule=='single':
                return info['law']=='single' and ev=={}
            if rule=='crossing':
                return info['law']=='crossing' and topology.verify(
                    dict(kind='efx_crossing',n=2),ev,limit)
            return (rule=='progress' and ev['answer'] is True
                    and descent.verify(core.schema(bound(p),p.get('seven',True)),ev))
        if k in TOPO:
            return rule=='topology' and topology.verify(p,ev,limit)
        if k in TAIL:
            if rule=='insertion':
                return structure.verify(p,ev,limit)
            return (rule=='extension' and set(ev)=={'tail','base'}
                    and structure.obstruction(p,ev['tail'],limit)
                    and verify(subgoal(p,ev['tail']),ev['base'],limit))
        v = p['values']
        if rule=='matching':
            return core.valid(v,ev)
        if rule=='peel':
            return induction.verify(v,ev)
        a = dict(kind='efx_signed',values=v)
        if rule=='signed':
            return structure.verify(a,ev,limit)
        if rule=='local extension' and set(ev)=={'tail','allocation'}:
            need(structure.obstruction(a,ev['tail'],limit))
            return core.valid(v,structure.extend(a,ev['tail'],v,ev['allocation'],limit))
        return False
    except (AttributeError,ValueError,TypeError,KeyError,IndexError,ArithmeticError,
            RecursionError,Limit):
        return False


def check_gap(p,r,limit=CAP):
    """Check a failure of the proposed method, separately from a solution."""
    try:
        info = plan(p)
        need(nat(limit) and type(r) is dict and r.get('status')=='unknown')
        if info['law']=='active set descent':
            a = core.schema(bound(p),p.get('seven',True))
            return (set(r)=={'status','reason','obligation'}
                    and r['reason']=='uncovered progress hypothesis'
                    and descent.verify(a,r['obligation']) and not r['obligation']['answer'])
        if p['kind']=='efx_sperner':
            return topology.verify_obstruction(p,r,limit)
        if p['kind'] in TAIL:
            return (set(r)=={'status','reason','tail','base'} and r['reason']=='residual core'
                    and structure.obstruction(p,r['tail'],limit)
                    and check_gap(subgoal(p,r['tail']),r['base'],limit))
        return False
    except (TypeError,KeyError,IndexError,ValueError,ArithmeticError,RecursionError,Limit):
        return False


def apply(p,r,values=None,limit=CAP):
    need(verify(p,r,limit) and r['answer'] and p['kind']!='descent')
    rule,ev,k = r['rule'],r['evidence'],p['kind']
    if k in ('efx_signed','efx_instance'):
        need(values is None or values==p['values'])
        values = p['values']
    n,m = core.validate(values)
    if k=='efx_theorem':
        max_extra = bound(p)
        need(n==p.get('n',n) and m==p.get('m',m) and
             (max_extra is None or m-n<=max_extra))
    if rule=='single':
        b = [list(range(m))]
    elif rule=='crossing':
        b = topology.apply(dict(kind='efx_crossing',n=2),ev,values,limit)['bundles']
    elif rule=='topology':
        return topology.apply(p,ev,values,limit)
    elif rule=='progress':
        z = core.construct(values,limit)
        if z['status']!='sat':
            return z
        b = z['bundles']
    elif rule=='extension':
        tail = ev['tail']
        ids = tail['core']
        sub = [[row[g] for g in ids] for row in values]
        z = apply(subgoal(p,tail),ev['base'],sub,limit)
        if 'bundles' not in z:
            return z
        initial = [[ids[g] for g in slot] for slot in z['bundles']]
        b = structure.extend(p,tail,values,initial,limit)
    elif rule=='insertion':
        b = structure.apply(p,ev,values,limit)
    elif rule=='signed':
        b = structure.apply(dict(kind='efx_signed',values=values),ev,values,limit)
    elif rule=='local extension':
        b = structure.extend(dict(kind='efx_signed',values=values),ev['tail'],
                             values,ev['allocation'],limit)
    elif rule=='peel':
        b = ev['bundles']
    else:
        b = ev
    need(core.valid(values,b))
    return dict(bundles=b)


def load(path):
    def unique(pairs):
        d = dict(pairs)
        need(len(pairs)==len(d))
        return d
    return json.loads(Path(path).read_bytes(),object_pairs_hook=unique)


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('action',choices=['plan','solve','verify','apply','schema','frontier','gap'])
    cli.add_argument('files',nargs='*')
    cli.add_argument('--limit',type=int,default=CAP)
    cli.add_argument('--without-seven',action='store_true')
    a = cli.parse_args()
    try:
        cap = a.limit
        need(nat(cap))
        args = list(map(load,a.files))
        need(len(args) in dict(frontier=[0],schema=[1],solve=[1],plan=[1],
                               apply=[2,3],verify=[2],gap=[2])[a.action])
        if a.action=='frontier':
            result = core.frontier(cap,not a.without_seven)
        else:
            need(not a.without_seven)
            p = args[0]
            if a.action=='schema':
                need(p['kind']=='efx_theorem')
                result = core.schema(bound(p),p.get('seven',True))
            elif a.action=='solve':
                result = solve(p,cap)
            elif a.action=='plan':
                result = plan(p)
            elif a.action=='apply':
                result = apply(*args,limit=cap)
            elif a.action=='gap':
                result = check_gap(*args,limit=cap)
            else:
                result = verify(*args,limit=cap)
        print(json.dumps(result))
    except (Limit,RecursionError):
        print(json.dumps(dict(status='unknown',reason='limit')))
    except (KeyError,TypeError,ValueError,OSError,IndexError) as err:
        cli.error(str(err))


if __name__=='__main__':
    main()
~~~

## existence_engine.py

~~~python
"""Register checked existence proofs in the Universal Engine. Preparation is opt-in."""
import sys
from copy import deepcopy
import engine
import existence

_ready = {}


def prepare(atom, result=None):
    """Search once or import a certificate. Never promise an unchecked decision."""
    if result is None:
        result = existence.solve(atom)
    if not existence.verify(atom,result):
        return False
    _ready[engine.identity(atom)] = deepcopy(result)
    return True


def recognizes(atom):
    return engine.identity(atom) in _ready


def bounds(atom):
    return existence.plan(atom)


def solve(atom):
    if recognizes(atom):
        return deepcopy(_ready[engine.identity(atom)])
    try:
        r = existence.solve(atom)
        return r if 'answer' in r else None
    except (TypeError,KeyError,IndexError,ValueError):
        return None


def verify(atom,result):
    return existence.verify(atom,result)


def register():
    module = sys.modules[__name__]
    if any(engine.MODULES.get(k,module) is not module for k in existence.KINDS):
        raise ValueError('existence kind already registered')
    for k in existence.KINDS:
        engine.MODULES[k] = module


register()
if __name__=='__main__':
    raise SystemExit(engine.main())
~~~

## induction.py

~~~python
"""Learn strict potentials to certify a reduction against every continuation."""
from fractions import Fraction
from math import gcd

import cones
import efx


def _require(test):
    if not test:
        raise ValueError("invalid induction input or proof")


def _nat(x):
    return type(x) is int and x >= 0


class _Limit(Exception):
    pass


class _Meter:
    def __init__(self, limit):
        _require(_nat(limit))
        self.left = self.cap = limit

    def pay(self, amount):
        if amount > self.left:
            raise _Limit
        self.left -= amount


def _fit(d, separate, meter):
    rows, labels = [], []
    while True:
        meter.pay(d*d + len(rows))
        r = cones.solve(rows, d, limit=meter.cap)
        if r['status'] == 'unknown':
            raise _Limit
        _require(cones.verify(rows, d, r))
        if r['status'] == 'unsat':
            w = r['weights']
            support = [j for j in range(len(rows)) if w[j]]
            return dict(status='barrier', labels=[labels[j] for j in support],
                        weights=[w[j] for j in support] + w[len(rows):])
        hit = separate(r['point'])
        if hit is None:
            return dict(status='safe', point=r['point'])
        row, label = hit
        _require(len(row) == d and all(type(x) is int for x in row)
                 and sum(a*b for a,b in zip(row,r['point'])) <= 0)
        rows.append(tuple(row))
        labels.append(label)


def fit(d, separate, limit=100000):
    """Find x>0 with a.x>0 for a finite row family accessed by separation.

    separate(x) returns None on success, otherwise a violated (row, label).
    Call check_fit with a trusted separator and independent row decoder.
    """
    _require(_nat(d) and d)
    try:
        return _fit(d, separate, _Meter(limit))
    except _Limit:
        return dict(status='unknown', reason='potential limit')


def check_fit(d, separate, decode, result):
    """Check the candidate globally or a finite obstruction locally."""
    try:
        _require(_nat(d) and d and type(result) is dict)
        if result['status'] == 'safe':
            x = result['point']
            return (set(result) == {'status','point'} and type(x) is list
                    and len(x) == d and all(_nat(a) and a for a in x)
                    and separate(x) is None)
        _require(set(result) == {'status','labels','weights'}
                 and result['status'] == 'barrier' and type(result['labels']) is list)
        rows = [decode(label) for label in result['labels']]
        return cones.verify(rows, d, dict(status='unsat', weights=result['weights']))
    except (KeyError, ValueError, TypeError, IndexError, ArithmeticError):
        return False


def _shape(values):
    _require(type(values) is list and values and type(values[0]) is list)
    m = len(values[0])
    _require(all(type(v) is list and len(v) == m and all(map(_nat,v)) for v in values))
    return len(values), m


def _sum(row, b):
    return sum(row[g] for g in b)


def _valid(values, bundles):
    n,m = _shape(values)
    if not (type(bundles) is list and len(bundles) == n
            and all(type(b) is list and all(map(_nat,b)) for b in bundles)
            and sorted(g for b in bundles for g in b) == list(range(m))
            and (m < n or all(bundles))):
        return False
    for v,b in zip(values,bundles):
        own = _sum(v,b)
        if any(own < _sum(v,t) - min(v[g] for g in t) for t in bundles if t):
            return False
    return True


class _Step:
    """Numbering in the current subproblem, with positive bundle sizes."""
    def __init__(self, values, i, b):
        n,m = _shape(values)
        _require(n >= 2 and _nat(i) and i < n and type(b) is list and b
                 and len(b) <= m-n+1 and all(_nat(g) and g < m for g in b)
                 and b == sorted(set(b)))
        self.values, self.i, self.b = values,i,b
        self.v = values[i]
        self.others = [j for j in range(n) if j != i]
        chosen = set(b)
        self.goods = [g for g in range(m) if g not in chosen]
        self.sub = [[v[g] for g in self.goods] for j,v in enumerate(values) if j != i]
        self.k = len(self.goods) - len(self.others)
        self.own = _sum(self.v,b)
        unit = gcd(*(self.v[g] for g in self.goods)) or 1
        self.next = (self.own // unit + 1) * unit
        self.floor = {}
        self.incoming = True
        for j in self.others:
            v = values[j]
            q = len(self.others)
            r = sorted(v[g] for g in self.goods)
            unit = gcd(*r) or 1
            # The other q-1 bundles lose one good each. Sum what remains.
            a = sum(r[:len(r)-q+1])
            self.floor[j] = max(r[0], ((a+q*unit-1)//(q*unit))*unit)
            if _sum(v,b) - min(v[g] for g in b) > self.floor[j]:
                self.incoming = False

    def contrasts(self):
        contrast = {}
        for j in self.others:
            w = self.values[j]
            if any(w[g] and not self.v[g] for g in self.goods):
                contrast[j] = 0
                continue
            ratios = [Fraction(w[g],self.v[g]) for g in self.goods if self.v[g]]
            high = max(ratios, default=0)
            contrast[j] = min(ratios)/high if high else 0
        return contrast

    def quick(self):
        scores = sorted((self.v[g] for g in self.goods), reverse=True)
        if sum(scores[:self.k]) <= self.own:
            return 'cardinality'
        contrast = self.contrasts().values()
        if sum(scores)-scores[-1] < self.next*(1+sum(contrast)-max(contrast)):
            return 'contrast'
        return None

    def expand(self, child):
        result = [None]*len(self.values)
        result[self.i] = list(self.b)
        for j,a in zip(self.others,child):
            result[j] = [self.goods[g] for g in a]
        return result


class _Contest:
    """Roles for residual goods: discarded, remainder, or a rival's bundle."""
    def __init__(self, step, h, meter=None):
        _require(_nat(h) and h in step.others)
        self.s = step
        self.rivals = [j for j in step.others if j != h]
        self.d = 3*len(self.rivals) + 1
        self.meter = meter

    def row(self, roles):
        s = self.s
        _require(type(roles) is list and len(roles) == len(s.goods)
                 and all(_nat(t) and t <= len(self.rivals)+1 for t in roles)
                 and roles.count(0) == 1 and roles.count(1) <= s.k)
        z = [g for g,t in zip(s.goods,roles) if t == 1]
        out = []
        for a,j in enumerate(self.rivals,2):
            v = s.values[j]
            own = sum(v[g] for g,t in zip(s.goods,roles) if t == a)
            out.extend((_sum(v,z)-own, s.floor[j]-own, 1-roles.count(a)))
        return out + [s.next-_sum(s.v,z)]

    def separate(self, x):
        s = self.s
        if self.meter:
            self.meter.pay(len(s.goods) * self.d)
        if not self.rivals:
            roles = [1]*len(s.goods)
            roles[min(range(len(roles)), key=lambda a:s.v[s.goods[a]])] = 0
        else:
            base, gain, roles = [], [], []
            for g in s.goods:
                price,a = max(((x[3*k]+x[3*k+1])*s.values[j][g] + x[3*k+2], k+2)
                              for k,j in enumerate(self.rivals))
                z = x[-1]*s.v[g] - sum(x[3*k]*s.values[j][g]
                                        for k,j in enumerate(self.rivals))
                base.append(price)
                roles.append(a)
                gain.append(z-price)
            order = sorted((a for a,v in enumerate(gain) if v>0),key=gain.__getitem__,
                           reverse=True)
            chosen = set(order[:s.k])
            replacement = gain[order[s.k]] if len(order)>s.k else 0
            def loss(a):
                return base[a] + (gain[a]-replacement if a in chosen else 0)
            discard = min(range(len(roles)),key=loss)
            roles[discard] = 0
            for a in [k for k in order if k != discard][:s.k]:
                roles[a] = 1
        row = self.row(roles)
        return (row,roles) if sum(a*b for a,b in zip(x,row)) <= 0 else None


def _peel(s, meter):
    meter.pay(len(s.goods)*len(s.others))
    if not s.incoming:
        return dict(status='unknown', reason='incoming bound')
    rule = s.quick()
    if rule:
        return dict(status='safe', rule=rule)
    points = []
    for h in s.others:
        c = _Contest(s,h,meter)
        z = _fit(c.d, c.separate, meter)
        if z['status'] == 'barrier':
            return dict(status='barrier', owner=h, evidence=z)
        points.append(z['point'])
    return dict(status='safe', rule='prices', points=points)


def peel(values, agent, bundle, limit=100000):
    """Prove a deletion safe, or report an obstruction to the price ansatz."""
    try:
        return _peel(_Step(values,agent,bundle), _Meter(limit))
    except _Limit:
        return dict(status='unknown', reason='potential limit')


def _check(s,r):
    _require(type(r) is dict and s.incoming)
    if r['status'] == 'barrier':
        _require(set(r) == {'status','owner','evidence'}
                 and r['evidence']['status'] == 'barrier')
        c = _Contest(s,r['owner'])
        return check_fit(c.d,c.separate,c.row,r['evidence'])
    _require(r['status'] == 'safe')
    if r['rule'] in ('cardinality','contrast'):
        return set(r) == {'status','rule'} and s.quick() == r['rule']
    _require(r['rule'] == 'prices' and set(r) == {'status','rule','points'}
             and type(r['points']) is list and len(r['points']) == len(s.others))
    for h,x in zip(s.others,r['points']):
        c = _Contest(s,h)
        if not check_fit(c.d,c.separate,c.row,dict(status='safe',point=x)):
            return False
    return True


def check_peel(values, agent, bundle, certificate):
    """True means the stated status (safe or barrier) was proved."""
    try:
        return _check(_Step(values,agent,bundle),certificate)
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError):
        return False


def _base(values):
    n,m = _shape(values)
    if n == 1:
        return [list(range(m))]
    if m <= n:
        return [[g] if g<m else [] for g in range(n)]
    if n == 2:
        a = [[],[]]
        totals = [0,0]
        for g in sorted(range(m), key=values[0].__getitem__, reverse=True):
            j = min(range(2),key=lambda k:(totals[k],len(a[k])))
            a[j].append(g)
            totals[j] += values[0][g]
        if _sum(values[1],a[0]) > _sum(values[1],a[1]):
            a.reverse()
        return a
    return None


class _Batch:
    """Several singletons whose owners value no surviving good."""
    def __init__(self, values, pairs):
        n,m = _shape(values)
        _require(type(pairs) is list and 2 <= len(pairs) < n and m >= n
                 and all(type(p) is list and len(p)==2 and _nat(p[0]) and p[0]<n
                         and _nat(p[1]) and p[1]<m for p in pairs))
        self.chosen = dict(pairs)
        removed = set(self.chosen.values())
        _require(len(removed)==len(pairs))
        self.goods = [g for g in range(m) if g not in removed]
        _require(all(values[i][g]==0 for i in self.chosen for g in self.goods))
        self.sub = [[v[g] for g in self.goods] for j,v in enumerate(values)
                    if j not in self.chosen]

    def expand(self, child):
        bundles = iter(child)
        return [[self.chosen[i]] if i in self.chosen else [self.goods[g] for g in next(bundles)]
                for i in range(len(self.chosen)+len(self.sub))]


def _passes(s):
    c = s.contrasts()
    beta = 1 + sum(c.values()) - max(c.values())
    target = _sum(s.v,s.goods) - min(s.v[y] for y in s.goods)
    return c if beta*s.own >= target else None


def _adj(values):
    n,m = _shape(values)
    _require(m >= n >= 2)
    return [[m,m+1] + [g for g in range(m) if _passes(_Step(values,i,[g])) is not None]
            for i in range(n)]


def designate(values,limit=100000):
    """Find designations via two dummy slots, or a Hall barrier to this rule."""
    n,m = _shape(values)
    _require(m >= n >= 2 and _nat(limit))
    if n*n*m*(m+1) > limit:
        return dict(status='unknown',reason='designation limit')
    r = efx.match(_adj(values))
    if 'hall' in r:
        return dict(status='barrier',hall=r['hall'])
    return ordered(values,[g if g<m else None for g in r['assignment']],limit)


def check_designation(values,result):
    """Verify the claimed allocation or the Hall barrier to this criterion."""
    try:
        _require(type(result) is dict)
        if result['status']=='sat':
            return verify(values,result)
        _require(set(result)=={'status','hall'} and result['status']=='barrier')
        rows = result['hall']
        _require(type(rows) is list and all(_nat(i) and i<len(values) for i in rows)
                 and len(set(rows))==len(rows))
        adj = _adj(values)
        return len({j for i in rows for j in adj[i]}) < len(rows)
    except (TypeError,KeyError,IndexError,ValueError,ArithmeticError):
        return False


def ordered(values, designated, limit=100000):
    """Derive a withdrawal order from contrasts, merging any directed cycles."""
    n,m = _shape(values)
    _require(n >= 2 and m >= n and type(designated) is list and len(designated)==n)
    chosen = {i:g for i,g in enumerate(designated) if g is not None}
    _require(len(chosen)==n-2 and all(_nat(g) and g<m for g in chosen.values())
             and len(set(chosen.values()))==len(chosen))
    _require(_nat(limit))
    if n*n*m > limit:
        return dict(status='unknown',reason='order limit')
    before = {i:set() for i in chosen}
    for i,g in chosen.items():
        s = _Step(values,i,[g])
        c = _passes(s)
        if c is None:
            return dict(status='unknown',reason='contrast condition')
        for j,y in chosen.items():
            if j != i and s.v[y] < c[j]*s.own:
                before[j].add(i)
    # Transitive closure, including self precisely at vertices on cycles.
    for j in chosen:
        for deps in before.values():
            if j in deps:
                deps.update(before[j])
    steps, trace = [], []
    agents, goods = list(range(n)),list(range(m))
    current = values
    while before:
        i = min(before,key=lambda j:len(before[j] | {j}))
        group = sorted(before[i] | {i})
        if len(group) > 1:
            pairs = [[agents.index(j),goods.index(chosen[j])] for j in group]
            s = _Batch(current,pairs)
            trace.append(dict(batch=pairs))
        else:
            s = _Step(current,agents.index(i),[goods.index(chosen[i])])
            certificate = dict(status='safe',rule=s.quick())
            _require(_check(s,certificate))
            trace.append(dict(agent=s.i,bundle=s.b,certificate=certificate))
        steps.append(s)
        current = s.sub
        for j in group:
            agents.remove(j)
            goods.remove(chosen[j])
            del before[j]
            for deps in before.values():
                deps.discard(j)
    bundles = _base(current)
    for s in reversed(steps):
        bundles = s.expand(bundles)
    _require(_valid(values,bundles))
    return dict(status='sat',bundles=bundles,proof=trace)


def solve(values, limit=100000):
    """Search top prefixes, preserving a nonempty residual whenever possible."""
    meter = _Meter(limit)
    steps, trace = [], []
    current = values
    try:
        while (bundles := _base(current)) is None:
            n,m = _shape(current)
            order = [sorted(range(m),key=v.__getitem__,reverse=True) for v in current]
            chosen = None
            # Try inexpensive universal arguments before learning prices.
            for learn in (False,True):
                for size in range(1,m-n+2):
                    for i in range(n):
                        meter.pay(n*m)
                        b = sorted(order[i][:size])
                        s = _Step(current,i,b)
                        if not s.incoming or (not learn and not s.quick()):
                            continue
                        r = _peel(s,meter)
                        if r['status'] == 'safe':
                            chosen = s,r
                            break
                    if chosen:
                        break
                if chosen:
                    break
            if not chosen:
                return dict(status='unknown', reason='no certified prefix')
            s,r = chosen
            trace.append(dict(agent=s.i,bundle=s.b,certificate=r))
            steps.append(s)
            current = s.sub
    except _Limit:
        return dict(status='unknown', reason='induction limit')
    for s in reversed(steps):
        bundles = s.expand(bundles)
    _require(_valid(values,bundles))
    return dict(status='sat',bundles=bundles,proof=trace)


def verify(values,result):
    """Replay every universal step without fitting prices, then check the source."""
    try:
        _require(type(result) is dict and set(result)=={'status','bundles','proof'}
                 and result['status']=='sat' and type(result['proof']) is list)
        current,steps = values,[]
        for step in result['proof']:
            _require(type(step) is dict)
            if set(step)=={'batch'}:
                s = _Batch(current,step['batch'])
            else:
                _require(set(step)=={'agent','bundle','certificate'})
                s = _Step(current,step['agent'],step['bundle'])
                r = step['certificate']
                _require(r['status']=='safe' and _check(s,r))
            current = s.sub
            steps.append(s)
        bundles = _base(current)
        _require(bundles is not None)
        for s in reversed(steps):
            bundles = s.expand(bundles)
        return _valid(values,result['bundles']) and bundles == result['bundles']
    except (ValueError, TypeError, KeyError, IndexError, ArithmeticError):
        return False
~~~

## structure.py

~~~python
"""Find and replay EFX extension invariants over weak orders or additive rows."""
from itertools import combinations
from math import gcd


class _Limit(Exception):
    pass


class _Budget:
    def __init__(self, limit):
        _require(_nat(limit))
        self.left = limit

    def use(self, n):
        if n > self.left:
            raise _Limit
        self.left -= n


def _require(x):
    if not x:
        raise ValueError("invalid extension input or evidence")


def _nat(x):
    return type(x) is int and x >= 0


def _shape(values):
    _require(type(values) is list and values and type(values[0]) is list)
    m = len(values[0])
    _require(all(type(row) is list and len(row) == m and all(map(_nat, row))
                 for row in values))
    return len(values), m


def _unpack(p, budget):
    _require(type(p) is dict)
    if p.get("kind") == "efx_conic":
        _require(set(p) == {"kind","rays"})
        rays = p["rays"]
        _require(type(rays) is list and rays)
        m = _shape(rays[0])[1]
        for basis in rays:
            _require(_shape(basis)[1] == m)
            budget.use((m+1) * len(basis))
        return len(rays),m,rays
    if p.get("kind") == "efx_signed":
        _require(set(p) == {"kind", "values"})
        v = p["values"]
        n, m = _shape(v)
        budget.use(n * (m + 1))
        rows = []
        for row in v:
            scale = gcd(*row) or 1
            rows.append([x // scale for x in row])
        return n, m, rows
    _require(p.get("kind") == "efx_order" and set(p) == {"kind", "n", "m", "orders"})
    n, m, orders = p["n"], p["m"], p["orders"]
    _require(_nat(n) and n > 0 and _nat(m) and type(orders) is list and len(orders) == n)
    budget.use(n * (1 + m * m))
    closure = []
    for rules in orders:
        _require(type(rules) is list)
        budget.use(len(rules))
        above = [1 << j for j in range(m)]
        for pair in rules:
            _require(type(pair) is list and len(pair) == 2
                     and all(_nat(j) and j < m for j in pair))
            a, b = pair
            above[a] |= 1 << b
        for k in range(m):
            for j in range(m):
                if above[j] >> k & 1:
                    above[j] |= above[k]
        closure.append(above)
    return n, m, closure


def _avoids(weights, intervals, budget):
    """Are all half-open intervals free of signed subset sums?"""
    total = sum(weights)
    windows = [(max(a,-total), min(b,total+1)) for a,b in intervals
               if a < b and b > -total and a <= total]
    if not windows:
        return True
    if any(a <= 0 < b for a,b in windows):
        return False
    if total <= 65536:
        bits = 1
        for w in weights:
            budget.use(1 + (bits.bit_length() + 2*w)//64)
            bits |= (bits << w) | (bits << (2*w))
        return all(not ((bits >> (a+total)) & ((1 << (b-a)) - 1))
                   for a,b in windows)
    sums = {0}
    for w in weights:
        budget.use(3*len(sums))
        sums = sums | {t+w for t in sums} | {t-w for t in sums}
    return all(not any(a <= t < b for a,b in windows) for t in sums)


def _signed_ok(v, old, block, budget):
    a = v[block[0]]
    b = v[block[1]] if len(block) == 2 else None
    for x in old:
        q = v[x]
        windows = [(q,a)]
        if b is not None:
            windows.extend([(q,b), (q-b,a-b), (q-a,b-a), (q+max(a,b),a+b)])
        if any(left < right for left,right in windows):
            if not _avoids([v[j] for j in old if j != x], windows, budget):
                return False
    return True


def _clip(rows,k,equality,budget):
    """Intersect the generated cone with coordinate k nonnegative (or zero)."""
    plus,minus,out = [],[],set()
    for v in rows:
        if v[k] > 0:
            plus.append(v)
        if v[k] < 0:
            minus.append(v)
        if not v[k] or (not equality and v[k] > 0):
            out.add(v)
    for p in plus:
        budget.use(len(minus)*len(p))
        for q in minus:
            t = tuple(p[k]*y-q[k]*x for x,y in zip(p,q))
            c = gcd(*t)
            if c:
                out.add(tuple(x//c for x in t))
    return out


def _in_cone(basis,row,budget):
    # A zero combination of (r,0) and (-row,1) in the first m
    # coordinates gives membership iff its last coordinate is positive.
    rays = {tuple(r)+(0,) for r in basis}
    rays.add(tuple(-x for x in row)+(1,))
    for j in range(len(row)):
        rays = _clip(rays,j,True,budget)
        if not any(t[-1] for t in rays):
            return False
    return True


def _hazard(vectors,budget):
    # Simultaneously impose all weak lower bounds, then test strict gain.
    rays = set(vectors)
    if not any(v[-1] > 0 for v in rays):
        return False
    for j in range(len(next(iter(rays)))-1):
        rays = _clip(rays,j,False,budget)
        if not any(v[-1] > 0 for v in rays):
            return False
    return True


def _grid(basis,old,x,g):
    # All signed sums excluding x are integer multiples of the new value.
    row = next(r for r in basis if r[g])
    if any(r[g] and not r[x] for r in basis):
        return False
    for j in old:
        if x != j:
            q,rem = divmod(row[j],row[g])
            if rem or any(r[j] != q*r[g] for r in basis):
                return False
    return True


def _conic_ok(basis,old,block,budget):
    h = len(basis)
    for x in old:
        if all(row[g] <= row[x] for row in basis for g in block):
            continue
        budget.use(1 + len(old)*h*len(block))
        if any((r[x] == 0 or any(r[x] <= r[j] < r[g] for j in old if j != x))
               for r in basis for g in block if r[g] > r[x]):
            return False
        if len(block) == 1 and _grid(basis,old,x,block[0]):
            continue
        sums = {(0,)*h}
        for j in old:
            if j != x:
                budget.use(3*h*len(sums))
                sums = {tuple(y+s*r[j] for y,r in zip(t,basis))
                        for t in sums for s in (-1,0,1)}
        budget.use(len(sums)*h*len(block)**2)
        for t in sorted(sums):
            for g in block:
                if _hazard([(y-r[x],r[g]-y) for y,r in zip(t,basis)],budget):
                    return False
            if len(block)==2:
                a,b = block
                for g,c in ((a,b),(b,a)):
                    if _hazard([(y+r[c]-r[x],r[g]-y-r[c]) for y,r in zip(t,basis)],budget):
                        return False
                if _hazard([(y-r[x]-r[a],y-r[x]-r[b],r[a]+r[b]-y)
                            for y,r in zip(t,basis)],budget):
                    return False
    return True


def _exceptions(kind, rows, pool, block, budget):
    old = sorted(pool.difference(block))
    bad = []
    for i, row in enumerate(rows):
        budget.use(1 + len(old)*len(block))
        if kind == "efx_order":
            ok = all(row[x] >> a & 1 for x in old for a in block)
        elif kind == "efx_conic":
            ok = _conic_ok(row,old,block,budget)
        else:
            ok = _signed_ok(row,old,block,budget)
        if not ok:
            bad.append(i)
            if len(bad) == 2:
                break
    return bad


def _candidates(pool):
    for size in (1,2):
        for group in combinations(sorted(pool),size):
            yield list(group)


def solve(p, limit=100000):
    """A checked proof schema, a residual core, or a resource failure."""
    try:
        budget = _Budget(limit)
        n,m,rows = _unpack(p,budget)
        pool = set(range(m))
        tail = []
        while n > 1 and len(pool) > n+1:
            obstructions = []
            for block in _candidates(pool):
                bad = _exceptions(p["kind"],rows,pool,block,budget)
                if len(bad) < 2:
                    tail.append([block,bad[0] if bad else 0])
                    pool.difference_update(block)
                    break
                obstructions.append([block,bad])
            else:
                return dict(status="unknown", core=sorted(pool), blocks=tail[::-1],
                            obstructions=obstructions)
        return dict(answer=True,core=sorted(pool),blocks=tail[::-1])
    except _Limit:
        return dict(status="unknown",reason="limit")


def discover(values, limit=100000):
    return solve(dict(kind="efx_signed",values=values),limit)


def _replay(p,r,limit,stuck):
    budget = _Budget(limit)
    n,m,rows = _unpack(p,budget)
    _require(type(r) is dict)
    if stuck:
        _require(set(r) == {"status","core","blocks","obstructions"}
                 and r["status"] == "unknown" and type(r["obstructions"]) is list)
    else:
        _require(set(r) == {"answer","core","blocks"} and r["answer"] is True)
    core = r["core"]
    _require(type(core) is list and all(_nat(x) and x < m for x in core)
             and core == sorted(set(core)) and type(r["blocks"]) is list)
    pool = set(core)
    if stuck:
        _require(n > 1 and len(core) > n+1)
        defects = iter(r["obstructions"])
        for block in _candidates(pool):
            pair = next(defects,None)
            _require(type(pair) is list and len(pair) == 2
                     and all(type(v) is list and all(map(_nat,v)) for v in pair)
                     and pair[0] == block and len(pair[1]) == 2
                     and pair[1] == _exceptions(p["kind"],rows,pool,block,budget))
        _require(next(defects,False) is False and len(r["obstructions"]) ==
                 len(core)*(len(core)+1)//2)
    else:
        _require(n == 1 or len(core) <= n+1)
    for step in r["blocks"]:
        _require(type(step) is list and len(step) == 2)
        block,d = step
        _require(_nat(d) and d < n and type(block) is list and 1 <= len(block) <= 2
                 and all(_nat(j) and j < m and j not in pool for j in block)
                 and len(set(block)) == len(block))
        pool.update(block)
        _require(set(_exceptions(p["kind"],rows,pool,block,budget)) <= {d})
    _require(len(pool) == m)


def _valid(p,r,limit,stuck):
    try:
        _replay(p,r,limit,stuck)
        return True
    except (ValueError, TypeError, IndexError, KeyError, _Limit):
        return False


def verify(p,r,limit=100000):
    return _valid(p,r,limit,False)


def obstruction(p,r,limit=100000):
    """Checks failure of this schema, never a nonexistence certificate."""
    return _valid(p,r,limit,True)


def _value(v,b):
    return sum(v[g] for g in b)


def _check(v,b,pool):
    _require(type(b) is list and len(b) == len(v)
             and all(type(t) is list and all(map(_nat,t)) for t in b)
             and sorted(x for t in b for x in t) == sorted(pool))
    for i,row in enumerate(v):
        own = _value(row,b[i])
        for t in b:
            _require(not t or own >= _value(row,t) - min(row[g] for g in t))


def _shift(b,path,new):
    for i,j in zip(path,path[1:]):
        b[i] = b[j]
    b[path[-1]] = new


def _reach(v,b,source):
    paths = {source:[source]}
    queue = [source]
    for i in queue:
        for j,t in enumerate(b):
            if j not in paths and _value(v[i],t) > _value(v[i],b[i]):
                queue.append(j)
                paths[j] = paths[i]+[j]
    return paths


def _insert(v,b,d,path,g):
    new = b[path[0]] + [g]
    if _value(v[d],new) > _value(v[d],b[d]):
        _shift(b,path,new)
    else:
        b[path[0]] = new


def _block(v,b,d,items):
    if len(items) == 1:
        _insert(v,b,d,_acyclic_paths(v,b)[d],items[0])
        return
    g,h = sorted(items,key=v[d].__getitem__,reverse=True)
    _insert(v,b,d,_acyclic_paths(v,b)[d],g)
    # Both source paths must refer to the same configuration.
    paths = _acyclic_paths(v,b)
    path = paths[d]
    s = path[0]
    if g not in b[s]:
        _insert(v,b,d,path,h)
        return
    swap = [x for x in b[s] if x != g] + [h]
    want = [j for j,row in enumerate(v) if j != d and _value(row,swap) > _value(row,b[j])]
    if not want:
        _insert(v,b,d,path,h)
        return
    reachable = _reach(v,b,s)
    j = next((i for i in want if i in reachable),None)
    if j is not None:
        _shift(b,reachable[j],swap)
        _insert(v,b,d,_acyclic_paths(v,b)[d],g)
        return
    other = paths[want[0]]
    t = other[0]
    if _value(v[d],b[t]+[h]) <= _value(v[d],b[d]):
        b[t] = b[t]+[h]
        return
    _require(not set(path).intersection(other))
    _shift(b,path,b[t]+[g])
    _shift(b,other,swap)


def _acyclic_paths(v,b):
    # Acyclicity of one chosen incoming arrow per nonsource suffices.
    while True:
        paths = {}
        pred = [next((i for i,row in enumerate(v)
                      if _value(row,t) > _value(row,b[i])),None) for t in b]
        for d in range(len(v)):
            chain = [d]
            while True:
                t = chain[-1]
                i = pred[t]
                if i is None:
                    paths[d] = chain[::-1]
                    break
                if i in chain:
                    cycle = chain[chain.index(i):][::-1]
                    _shift(b,cycle,b[cycle[0]])
                    break
                chain.append(i)
            if d not in paths:
                break
        else:
            return paths


def _input(p,v,limit):
    n,m = _shape(v)
    if p["kind"] == "efx_order":
        _require((n,m) == (p["n"],p["m"]))
        _require(all(v[i][a] >= v[i][b] for i,row in enumerate(p["orders"])
                     for a,b in row))
    elif p["kind"] == "efx_conic":
        _require(n == len(p["rays"]) and m == len(p["rays"][0][0]))
        budget = _Budget(limit)
        try:
            _require(all(_in_cone(gens,row,budget) for gens,row in zip(p["rays"],v)))
        except _Limit as exc:
            raise ValueError("cone membership limit") from exc
    else:
        _require(v == p["values"])
    return n,m


def _extend(r,v,b):
    pool = set(r["core"])
    _check(v,b,pool)
    b = [t.copy() for t in b]
    for items,d in r["blocks"]:
        before = [_value(row,t) for row,t in zip(v,b)]
        _block(v,b,d,items)
        pool.update(items)
        _check(v,b,pool)
        _require(all(_value(row,t) >= w for row,t,w in zip(v,b,before)))
    return b


def extend(p,r,values,allocation,limit=100000):
    """Lift a checked allocation of the residual core, retaining original IDs."""
    _require(obstruction(p,r,limit) or verify(p,r,limit))
    _input(p,values,limit)
    return _extend(r,values,allocation)


def apply(p,r,values,limit=100000):
    _require(verify(p,r,limit))
    n,m = _input(p,values,limit)
    core = set(r["core"])
    b = [[] for _ in range(n)]
    for i in range(n-1):
        if not core:
            break
        g = max(core,key=lambda j:(values[i][j],-j))
        b[i] = [g]
        core.remove(g)
    b[-1] = sorted(core)
    return _extend(r,values,b)
~~~

## test_existence.py

~~~python
"""End-to-end tests and adversarial replay checks."""
from copy import deepcopy
import json
import random
import unittest
from unittest.mock import patch
import core
import descent
import existence as e


class Engine(unittest.TestCase):
    def proof(self,p):
        r = json.loads(json.dumps(e.solve(p)))
        self.assertTrue(r.get('answer') and e.verify(p,r))
        self.assertFalse(e.verify(p,dict(r,answer=1)))
        self.assertFalse(e.verify(p,dict(r,problem='')))
        return r

    def test_synthesis(self):
        p = core.schema()
        r = descent.solve(p)
        self.assertFalse(r['answer'])
        self.assertTrue(descent.verify(p,r))
        self.assertEqual(r['invariants'],[[1,1,1]])
        self.assertEqual(r['rank'],[[0,1,1],[0,1,0]])
        for key,replacement in [('rank',[[0,1,0]]),('samples',[]),('hole',[1,1,0]),
                                ('selected',[]),('invariants',[])]:
            self.assertFalse(descent.verify(p,dict(r,**{key:replacement})))
        with patch('arithmetic.solve',side_effect=AssertionError),patch('arithmetic.move',side_effect=AssertionError):
            self.assertTrue(descent.verify(p,r))

    def test_general_relation(self):
        # Split one queued job into two leaves, or consume one leaf.
        p = dict(kind='descent',variables=['queue','leaves'],
                 domain=['>',{'queue':1,'leaves':1},0],
                 moves=['or',['and',['=',{'queue_next':1,'queue':-1},-1],
                                    ['=',{'leaves_next':1,'leaves':-1},2]],
                             ['and',['=',{'queue_next':1,'queue':-1},0],
                                    ['=',{'leaves_next':1,'leaves':-1},-1]]],
                 rules={'split':['>',{'queue':1},0],
                        'consume':['>',{'leaves':1},0],'dead':False})
        r = self.proof(p)
        self.assertEqual(r['evidence']['selected'],['consume','split'])
        self.assertEqual(r['evidence']['rank'],[[1,0],[0,1]])
        a = e.solve(dict(p,rules={'split':p['rules']['split']}))
        self.assertFalse(a['answer'])
        self.assertTrue(e.verify(dict(p,rules={'split':p['rules']['split']}),a))
        self.assertEqual(e.solve(dict(p,moves=True))['status'],'unknown')

    def test_frontier(self):
        for seven,k,shapes in [(False,4,[(3,1,0)]),(True,5,[(3,1,1),(4,1,0)])]:
            z = core.frontier(seven=seven)
            self.assertEqual(z['extra'],k)
            self.assertEqual([tuple(a.values()) for a in z['states']],shapes)
            self.assertTrue(z['below']['answer'] and descent.verify(core.schema(k-1,seven),z['below']))
            a = dict(kind='efx_theorem',extra=k,seven=seven)
            gap = e.solve(a)
            self.assertNotIn('answer',gap)
            self.assertTrue(descent.verify(core.schema(k,seven),gap['obligation']))
            self.assertFalse(e.verify(a,gap))
            self.assertTrue(e.check_gap(a,gap))
            gap['obligation']['hole']=[0,1,0]
            self.assertFalse(e.check_gap(a,gap))
        self.assertEqual(e.solve(dict(kind='efx_theorem'))['status'],'unknown')

    def test_progress(self):
        p = dict(kind='efx_theorem',extra=4)
        z = self.proof(p)
        self.assertIn('seven_goods',z['evidence']['selected'])
        r = deepcopy(z)
        r['evidence']['selected'].remove('seven_goods')
        self.assertFalse(e.verify(p,r))
        self.assertFalse(e.verify(dict(p,seven=False),dict(z,problem=e.digest(dict(p,seven=False)))))
        rng = random.Random(201)
        for k in range(1,5):
            for _ in range(10):
                n = rng.randrange(2,9)
                v = [[rng.randrange(10) for g in range(n+k)] for i in range(n)]
                self.assertTrue(core.valid(v,e.apply(p,z,v)['bundles']))
        with self.assertRaises(ValueError):
            e.apply(p,z,[[1]*8]*3)
        self.assertEqual(core.construct([[1]*5]*3,0)['status'],'unknown')

    def test_multiple_spares(self):
        for f in [(6,7,0),(6,7,8),(7,7,7)]:
            v = [[5 if j==g else 3 for j in range(9)] for g in f]
            z = core.seven(v,[[0,1],[2,3],[4,5]])
            self.assertFalse(set(f)&set(z['omitted']))
            ids = z['omitted']+[z['spare']]+sum(z['pairs'],[])
            self.assertEqual(sorted(ids),list(range(9)))
            for row,pair in zip(v,z['pairs']):
                self.assertGreaterEqual(sum(row[g] for g in pair),max(row))

    def test_sizes(self):
        for n in (1,2):
            p = dict(kind='efx_theorem',n=n)
            r = self.proof(p)
            for row in [[],[0]*50,list(range(19))]:
                self.assertTrue(core.valid([row]*n,e.apply(p,r,[row]*n)['bundles']))
        for m in (0,1,3,5):
            p = dict(kind='efx_theorem',n=3,m=m)
            self.assertTrue(core.valid([[0]*m]*3,e.apply(p,self.proof(p),[[0]*m]*3)['bundles']))

    def test_theorem_composition(self):
        p = dict(kind='efx_order',n=3,m=8,orders=[[[j,7] for j in range(7)]]*3)
        z = self.proof(p)
        self.assertEqual(z['rule'],'extension')
        self.assertEqual(z['evidence']['base']['rule'],'progress')
        v = [[3,7,2,3,0,2,4,0],[2]*8,[0]*8]
        self.assertTrue(core.valid(v,e.apply(p,z,v)['bundles']))
        with self.assertRaises(ValueError):
            e.apply(p,z,[[0]*7+[1]]*3)
        z['evidence']['tail']['core'].pop()
        self.assertFalse(e.verify(p,z))

    def test_route_checks(self):
        p = dict(kind='efx_sperner',n=3,supply=[3,1])
        self.assertEqual(self.proof(p)['evidence']['rule'],'mean')
        self.assertNotIn('answer',e.solve(dict(p,n=2,supply=[1,1,1])))
        for bad in [dict(p,n=2,supply=[1,1,1]),dict(kind='efx_order',n=4,m=9,orders=[[]]*4)]:
            r = e.solve(bad)
            self.assertTrue(e.check_gap(bad,r))
            self.assertFalse(e.verify(bad,r))
        a = dict(kind='efx_exception',ordinary=550)
        y = e.apply(a,self.proof(a),[[0,0],[2,3],[8,1]])['bundles']
        self.assertEqual(list(map(sum,zip(*y))),[550,1])
        for v in [[[2,5,1,3,1,1],[2,3,5,4,2,5],[1,3,2,4,5,3]],
                  [[3,4,6,6,6],[2,3,3,0,2],[5,2,4,5,1]],[[],[]]]:
            p = dict(kind='efx_instance',values=v)
            self.assertTrue(core.valid(v,e.apply(p,self.proof(p))['bundles']))

    def test_bad_input(self):
        for p in [dict(kind='efx_theorem',n=True),dict(kind='efx_theorem',extra=-1),
                  dict(kind='efx_theorem',n=2,extra=1),dict(kind='efx_instance',values=[])]:
            with self.assertRaises(ValueError):
                e.solve(p)
        self.assertNotIn('answer',e.solve(dict(kind='efx_theorem'),0))


if __name__=='__main__':
    unittest.main()
~~~

## test_induction.py

~~~python
"""Independent small checks for safe removal and learned potentials."""
import itertools
import json
import random
import unittest
from unittest.mock import patch

import induction as ind


def efx(v,b):
    for row,own in zip(v,b):
        for a in b:
            for g in a:
                if sum(row[x] for x in own) < sum(row[x] for x in a if x != g):
                    return False
    return True


def models(n,m):
    for word in itertools.product(range(n),repeat=m):
        if len(set(word)) == n:
            yield [[g for g,t in enumerate(word) if t == i] for i in range(n)]


class Induction(unittest.TestCase):
    def test_abstract_fit(self):
        for rows,status in [([[1,-2],[-1,3]],'safe'),([[1,-2],[-1,2]],'barrier')]:
            def sep(x):
                return next(((a,k) for k,a in enumerate(rows)
                             if sum(u*v for u,v in zip(x,a)) <= 0),None)
            r = ind.fit(2,sep)
            self.assertEqual(r['status'],status)
            self.assertTrue(ind.check_fit(2,sep,rows.__getitem__,r))
            if status == 'safe':
                r['point'] = [1,1]
            else:
                r['weights'] = [0]*len(r['weights'])
            self.assertFalse(ind.check_fit(2,sep,rows.__getitem__,r))
            self.assertEqual(ind.fit(2,sep,0)['status'],'unknown')

    def test_oracle_against_all_roles(self):
        rng = random.Random(33)
        for n,m in [(2,5),(3,6),(4,6),(4,4)]:
            for _ in range(10):
                v = [[rng.randrange(6) for g in range(m)] for j in range(n)]
                s = ind._Step(v,0,[0])
                c = ind._Contest(s,1)
                rows = [c.row(list(w)) for w in itertools.product(range(n),repeat=m-1)
                        if w.count(0) == 1 and w.count(1) <= s.k]
                for _ in range(5):
                    x = [rng.randrange(1,20) for _ in range(c.d)]
                    def cost(row):
                        return sum(a*b for a,b in zip(x,row))
                    best = min(map(cost,rows))
                    hit = c.separate(x)
                    if best > 0:
                        self.assertIsNone(hit)
                    else:
                        self.assertEqual(cost(hit[0]),best)

    def test_every_continuation(self):
        rng = random.Random(54)
        checked = 0
        for _ in range(24):
            v = [[rng.randrange(6) for g in range(6)] for j in range(4)]
            for b in [[0],[1],[2,3],[3,4,5]]:
                cert = ind.peel(v,0,b)
                if cert['status'] == 'unknown':
                    continue
                self.assertTrue(ind.check_peel(v,0,b,cert))
                if cert['status'] == 'safe':
                    s = ind._Step(v,0,b)
                    for a in models(3,len(s.goods)):
                        if efx(s.sub,a):
                            self.assertTrue(efx(v,s.expand(a)))
                            checked += 1
        self.assertGreater(checked,0)

    def test_weighted_peel(self):
        v = [[2,5,1,3,1,1],[2,3,5,4,2,5],[1,3,2,4,5,3]]
        r = ind.peel(v,0,[1])
        self.assertEqual(r['rule'],'prices')
        self.assertTrue(ind.check_peel(v,0,[1],r))
        r['points'][0] = [1,1,1,1]
        self.assertFalse(ind.check_peel(v,0,[1],r))
        self.assertEqual(ind.peel([[1]*6+[2]]*3,0,[6])['rule'],'contrast')

    def test_barrier(self):
        v = [[1]*6]*3
        r = ind.peel(v,0,[0])
        self.assertEqual(r['status'],'barrier')
        self.assertTrue(ind.check_peel(v,0,[0],r))
        r['evidence']['labels'][0] = [0]*5
        self.assertFalse(ind.check_peel(v,0,[0],r))
        self.assertTrue(ind.verify(v,ind.solve(v)))

    def test_proof_replay(self):
        v = [[4,8,8,1,1,8,1,0,1,4],[7,7,4,4,9,3,4,3,9,3],
             [3,4,3,0,8,7,2,3,1,4],[6,0,4,8,1,2,6,3,7,6]]
        r = json.loads(json.dumps(ind.solve(v)))
        self.assertEqual(r['proof'][0]['certificate']['rule'],'prices')
        with patch('cones.solve',side_effect=AssertionError):
            self.assertTrue(ind.verify(v,r))
        self.assertTrue(efx(v,r['bundles']))
        r['proof'][0]['certificate']['points'].pop()
        self.assertFalse(ind.verify(v,r))

    def test_order(self):
        v = [[14,17]+[1]*12,[14,19]+[1]*12]+[[14,17]+[1]*12]*2
        d = [0,1,None,None]
        r = ind.ordered(v,d)
        self.assertTrue(ind.verify(v,r))
        self.assertEqual(r['proof'][0]['agent'],1)
        self.assertEqual(r['bundles'][:2],[[0],[1]])
        self.assertEqual(ind.ordered([[1]*12]*4,d)['status'],'unknown')
        self.assertEqual(ind.ordered(v,d,0)['status'],'unknown')
        with self.assertRaises(ValueError):
            ind.ordered(v,[0,0,None,None])

    def test_order_cycle(self):
        v = [[2,1,0,0,0],[1,2,0,0,0],[1,1,2,3,4],[3,2,4,4,9]]
        r = ind.ordered(v,[0,1,None,None])
        self.assertTrue(ind.verify(v,r))
        self.assertTrue(efx(v,r['bundles']))
        self.assertEqual(r['proof'],[dict(batch=[[0,0],[1,1]])])
        r['proof'][0]['batch'][0][1] = 2
        self.assertFalse(ind.verify(v,r))

    def test_designations(self):
        v = [[14,17]+[1]*12,[14,19]+[1]*12]+[[14,17]+[1]*12]*2
        r = ind.designate(v)
        self.assertEqual(r['status'],'sat')
        self.assertTrue(ind.check_designation(v,r))
        v = [[1]*12]*4
        r = ind.designate(v)
        self.assertEqual(r['status'],'barrier')
        self.assertTrue(ind.check_designation(v,r))
        r['hall'] = [0,1]
        self.assertFalse(ind.check_designation(v,r))

    def test_base_and_limits(self):
        for v in [[[],[]],[[0,0,0]],[[0]*8,[2]*8],[[1]]*6,[[0]*6]*4]:
            r = ind.solve(v)
            self.assertTrue(ind.verify(v,r))
            self.assertTrue(efx(v,r['bundles']))
            r['bundles'][0].append(0)
            self.assertFalse(ind.verify(v,r))
        self.assertEqual(ind.solve([[1]*6]*3,0)['status'],'unknown')
        self.assertEqual(ind.peel([[1]*6]*3,0,[0],0)['status'],'unknown')
        with self.assertRaises(ValueError):
            ind.peel([[False]]*2,0,[0])


if __name__ == '__main__':
    unittest.main()
~~~

## test_structure.py

~~~python
"""Regression and independent tests of extension certificates."""
from copy import deepcopy
from itertools import product
import json
import random
import unittest
import structure as s


def ordered(v):
    m = len(v[0])
    return dict(kind="efx_order",n=len(v),m=m,
                orders=[[[a,b] for a,b in product(range(m),repeat=2) if r[a]>=r[b]] for r in v])


def dyadic(n,k):
    return dict(kind="efx_conic",rays=[
        [[c if i==j else 2**(k+2) for j in range(n+1)]
         + [2**t for t in range(k+1,1,-1)] for c in (1,2)] for i in range(n)])


class ExtensionTests(unittest.TestCase):
    def valid(self,v,b):
        self.assertEqual(len(b),len(v))
        self.assertEqual(sorted(g for t in b for g in t),list(range(len(v[0]))))
        for row,own in zip(v,b):
            for t in b:
                for g in t:
                    self.assertGreaterEqual(sum(row[j] for j in own),
                                            sum(row[j] for j in t if j != g))

    def test_orders(self):
        p = dict(kind="efx_order",n=3,m=8,orders=[[],[[i,i+1] for i in range(7)],
                                                   [[i,i+1] for i in range(7)]])
        r = json.loads(json.dumps(s.solve(p)))
        self.assertTrue(s.verify(p,r))
        v = [[i*i for i in range(8)], [0]*8, list(range(8,0,-1))]
        self.valid(v,s.apply(p,r,v))
        bad = deepcopy(r)
        bad["blocks"][0][1] = 1
        self.assertFalse(s.verify(p,bad))
        with self.assertRaises(ValueError):
            s.apply(p,r,v[::-1])
        self.assertFalse(s.verify(p,dict(r,answer=1)))
        self.assertFalse(s.verify(p,dict(r,core=[False])))
        self.assertFalse(s.verify(p,dict(r,blocks=r["blocks"][:-1])))

    def test_dyadic(self):
        for n,k in [(3,1),(4,4),(12,8)]:
            p = dyadic(n,k)
            r = s.solve(p)
            self.assertTrue(s.verify(p,r))
            self.assertEqual(len(r["blocks"]),k)
            v = [[i*x+y for x,y in zip(a,b)] for i,(a,b) in enumerate(p["rays"])]
            self.valid(v,s.apply(p,r,v))
            if n<10:
                q = ordered(v)
                self.assertTrue(s.obstruction(q,s.solve(q)))
            v[0][0]+=1
            with self.assertRaises(ValueError):
                s.apply(p,r,v)

    def test_reachable_and_obstructed(self):
        v = [[3,4,6,6,6],[2,3,3,0,2],[5,2,4,5,1]]
        r = s.discover(v)
        self.assertEqual(r["blocks"],[[[0,3],2]])
        self.valid(v,s.apply(dict(kind="efx_signed",values=v),r,v))
        q = ordered(v)
        f = s.solve(q)
        self.assertTrue(s.obstruction(q,f))
        self.assertFalse(s.verify(q,f))
        f["obstructions"].pop()
        self.assertFalse(s.obstruction(q,f))

    def test_lift_chosen_core(self):
        p = dict(kind="efx_order",n=3,m=6,
                 orders=[[[j,5] for j in range(5)]]*3)
        r = s.solve(p)
        self.assertTrue(s.obstruction(p,r))
        v = [[1]*6]*3
        a = [[0,1],[2,3],[4]]
        self.valid(v,s.extend(p,r,v,a))
        self.assertEqual(a,[[0,1],[2,3],[4]])
        with self.assertRaises(ValueError):
            s.extend(p,r,v,[[0,1,2],[3],[4]])

    def test_extreme_rays_alone_insufficient(self):
        # d>=0 and f>0 are impossible separately on either ray.
        self.assertTrue(s._hazard([(-1,2),(1,-1)],s._Budget(100)))
        self.assertFalse(s._hazard([(-1,1),(1,-1)],s._Budget(100)))
        self.assertTrue(s._in_cone([[3,0],[0,3]],[1,2],s._Budget(100)))
        self.assertFalse(s._in_cone([[0,0],[1,1]],[1,2],s._Budget(100)))

    def test_signed_intervals(self):
        rng = random.Random(71)
        for _ in range(120):
            w = [rng.randrange(8) for _ in range(6)]
            a = rng.randrange(-12,12)
            b = a+rng.randrange(8)
            expected = not any(a<=sum(i*j for i,j in zip(sign,w))<b
                               for sign in product([-1,0,1],repeat=6))
            for d in (1,1000000):
                self.assertIs(s._avoids([d*t for t in w],[(a*d,b*d)],s._Budget(10000)),expected)

    def test_independent_specializations(self):
        rng = random.Random(31)
        for _ in range(120):
            v = [[rng.randrange(8) for _ in range(6)] for _ in range(3)]
            p = dict(kind="efx_conic",rays=[[row] for row in v])
            r = s.discover(v)
            self.assertEqual(r,s.solve(p))
            if r.get("answer"):
                self.valid(v,s.apply(p,r,v))
            else:
                self.assertTrue(s.obstruction(p,r))

    def test_pair_and_cycles(self):
        rng = random.Random(93)
        for _ in range(90):
            v = [[rng.randrange(9) for _ in range(5)] for _ in range(3)]
            for i in (0,1):
                v[i][3:] = [rng.randint(0,min(v[i][:3])) for _ in range(2)]
            p = dict(kind="efx_signed",values=v)
            r = dict(answer=True,core=[0,1,2],blocks=[[[3,4],2]])
            self.valid(v,s.extend(p,r,v,[[0],[1],[2]]))

    def test_budget_and_empty(self):
        for v in [[[]],[[],[]],[[7,8,9,4]],[[],[],[]]]:
            p = dict(kind="efx_signed",values=v)
            self.valid(v,s.apply(p,s.solve(p),v))
            self.assertEqual(s.solve(p,0),dict(status="unknown",reason="limit"))
        for invalid in [dict(kind="efx_signed",values=[[True]]),
                        dict(kind="efx_conic",rays=[[]]),
                        dict(kind="efx_order",n=1,m=1,orders=[[[0,1]]])]:
            with self.assertRaises(ValueError):
                s.solve(invalid)


if __name__ == "__main__":
    unittest.main()
~~~

## test_topology.py

~~~python
"""Parity traversal, universal replay, obstruction certificates and crossings."""
from copy import deepcopy
from itertools import product
import json
import unittest
from unittest.mock import patch

import efx
import topology as t


class TopologyTests(unittest.TestCase):
    def test_colored_simplex(self):
        cells = list(t._cells(3,3))
        self.assertEqual(len(cells),9)
        for cell in cells:
            self.assertEqual(sorted(sum(x)%3 for x in cell),[0,1,2])
        vertices = sorted(set().union(*cells))
        domains = []
        for a,b in vertices:
            domains.append([i for i,y in enumerate((a,b-a,3-b)) if y])
        for profile in product(*domains):
            labels = dict(zip(vertices,profile))
            z = t.parity(cells,labels)
            self.assertEqual(z["ports"]%2,1)
            self.assertEqual(z["cell"],z["path"][-1])
            self.assertEqual(sorted(labels[x] for x in cells[z["cell"]]),[0,1,2])

    def test_parity_alone(self):
        self.assertEqual(t.parity([(0,1),(1,2)],[0,1,0])["status"],"unknown")
        self.assertEqual(t.parity([(0,)],[0])["cell"],0)
        paths = [(0,1),(0,2),(0,3)]
        z = t.parity(paths,[0,0,0,1])
        self.assertEqual(z["cell"],2)
        with self.assertRaises(ValueError):
            t.parity([(0,0)],[0])

    def test_rule_discovery(self):
        p = dict(kind="efx_sperner",n=3,supply=[3,1])
        z = json.loads(json.dumps(t.solve(p)))
        self.assertTrue(z["answer"])
        self.assertEqual(z["rule"],"mean")
        self.assertEqual(len(z["leaves"]),21)
        with patch("cones.solve",side_effect=AssertionError), patch("efx.match",side_effect=AssertionError):
            self.assertTrue(t.verify(p,z))
            for values in product([[0,0],[1,1],[0,1],[2,1]], repeat=3):
                r = t.apply(p,z,list(values))
                self.assertTrue(efx.verify(3,[3,1],list(values),r["bundles"]))
        self.assertFalse(t.verify(p,dict(z,leaves=z["leaves"][:-1])))
        z["leaves"][0]["assignment"] = [0,0,0]
        self.assertFalse(t.verify(p,z))

    def test_replay_weights(self):
        p = dict(kind="efx_sperner",n=3,supply=[4,1])
        z = t.solve(p)
        self.assertTrue(t.verify(p,z))
        leaf = next(a for a in z["leaves"] if "void" in a)
        leaf["weights"] = []
        self.assertFalse(t.verify(p,z))

    def test_certificate_of_local_failure(self):
        p = dict(kind="efx_sperner",n=2,supply=[1,1,1])
        z = json.loads(json.dumps(t.solve(p)))
        self.assertEqual(z["status"],"unknown")
        self.assertFalse(t.verify(p,z))
        with patch("cones.solve",side_effect=AssertionError), patch("efx.match",side_effect=AssertionError):
            self.assertTrue(t.verify_obstruction(p,z))
        broken = deepcopy(z)
        broken["obstructions"][0]["proof"]["defeats"][0]["failures"][0] = [0,0,0]
        self.assertFalse(t.verify_obstruction(p,broken))
        z["obstructions"].pop()
        self.assertFalse(t.verify_obstruction(p,z))

    def test_controls(self):
        p = dict(kind="efx_sperner",n=2,supply=[2,1],order=[0,0,1])
        z = t.solve(p,1)
        self.assertEqual(z["status"],"unknown")
        self.assertFalse(t.verify_obstruction(p,z))
        self.assertFalse(t.verify(p,z))
        for bad in [dict(p,rule="unsupported"),dict(p,order=[0,1,1]),dict(p,n=True)]:
            with self.assertRaises(ValueError):
                t.solve(bad)
        single = dict(kind="efx_sperner",n=1,supply=[2,1])
        self.assertEqual(t.apply(single,t.solve(single),[[3,2]])["bundles"],[[2,1]])

    def test_sorted_load_crossings(self):
        p = dict(kind="efx_crossing",n=2)
        z = t.solve(p)
        self.assertTrue(t.verify(p,z))
        self.assertFalse(t.verify(dict(p,n=3),z))
        self.assertFalse(t.verify(p,dict(z,answer=1)))
        for m in range(5):
            for row in product(range(3), repeat=m):
                v = [list(row),list(reversed(row))]
                a,b = t.apply(p,z,v)["bundles"]
                self.assertEqual(sorted(a+b),list(range(m)))
                for r,own,other in ((v[0],a,b),(v[1],b,a)):
                    for g in other:
                        self.assertGreaterEqual(sum(r[h] for h in own),sum(r[h] for h in other if h!=g))

    def test_exceptional_good(self):
        for m in [0,1,2,4,7,20,10**40]:
            p = dict(kind="efx_exception",ordinary=m)
            z = t.solve(p)
            self.assertTrue(t.verify(p,z))
            for n in [1,2,3]:
                for rows in product([[0,0],[0,2],[1,1],[2,1],[1,4],[3,0]],repeat=n):
                    out = t.apply(p,z,list(rows))["bundles"]
                    self.assertEqual([sum(c) for c in zip(*out)],[m,1])
                    if m:
                        self.assertTrue(efx.verify(n,[m,1],list(rows),out))
        self.assertFalse(t.verify(dict(p,ordinary=-1),z))
        self.assertFalse(t.verify(dict(kind="efx_crossing",n=2),z))


if __name__=="__main__":
    unittest.main()
~~~

## topology.py

~~~python
"""Parity, colorful interval labels, and exact EFX descent certificates."""
from itertools import product, permutations
from fractions import Fraction
from math import gcd

import cones
import efx


class _Stop(Exception):
    pass


def _need(test):
    if not test:
        raise ValueError("invalid topology input or evidence")


def _nat(x):
    return type(x) is int and x >= 0


def _vec(v, d):
    return type(v) is list and len(v) == d and all(map(_nat, v))


def _dot(v, a):
    return sum(x*y for x, y in zip(v, a))


def parity(cells, labels):
    """Find a full cell in an odd labeled chain via a path of paired facets."""
    _need(type(cells) in (list, tuple) and cells and cells[0])
    n = len(cells[0])
    ends = {}
    incidence = []
    for k, cell in enumerate(cells):
        _need(len(cell) == n and len(set(cell)) == n)
        color = [labels[v] for v in cell]
        _need(all(_nat(x) and x < n for x in color))
        doors = []
        if set(range(n-1)) <= set(color):
            for j, c in enumerate(color):
                if c == n-1 or color.count(c) > 1:
                    face = frozenset(v for i, v in enumerate(cell) if i != j)
                    doors.append(face)
                    ends.setdefault(face, []).append(k)
        incidence.append(doors)
    # At each facet pair incident copies, leaving one port for odd incidence.
    links = {}
    ports = []
    for face, copies in ends.items():
        for a, b in zip(copies[::2], copies[1::2]):
            links[a,face], links[b,face] = b, a
        if len(copies) % 2:
            ports.append((copies[-1], face))
    if len(ports) % 2 == 0:
        return dict(status="unknown", ports=len(ports))
    # Join all but one external port in pairs. Start at the free port.
    external = {}
    for a, b in zip(ports[1::2], ports[2::2]):
        external[a], external[b] = b, a
    k, incoming = ports[0]
    path = []
    while True:
        path.append(k)
        doors = incidence[k]
        if len(doors) == 1:
            return dict(status="full", ports=len(ports), cell=k, path=path)
        outgoing = doors[1] if incoming == doors[0] else doors[0]
        if (k, outgoing) in links:
            k, incoming = links[k,outgoing], outgoing
        else:
            k, incoming = external[k,outgoing]


_RULES = ("total", "mean", "first", "last")
_CROSSING = dict(answer=True, theorem="sorted load crossings")
_EXCEPTION = dict(answer=True, theorem="adjacent threshold identity")


def _shape(p, limit):
    if type(p) is dict and p.get("kind") == "efx_exception":
        _need(_nat(limit) and set(p) == {"kind","ordinary"} and _nat(p["ordinary"]))
        return None
    _need(_nat(limit) and type(p) is dict and _nat(p.get("n")) and p["n"])
    if p.get("kind") == "efx_crossing":
        _need(set(p) == {"kind", "n"} and p["n"] == 2)
        return None
    _need(p.get("kind") == "efx_sperner" and
          set(p) <= {"kind", "n", "supply", "order", "rule"})
    n, s = p["n"], p["supply"]
    _need(type(s) is list and s and all(_nat(x) and x for x in s))
    _need(p.get("rule", "auto") in ("auto", *_RULES))
    d, m = len(s), sum(s)
    if n*n*d + m > limit:
        raise _Stop("dimensions")
    line = [t for t, c in enumerate(s) for _ in range(c)]
    order = p.get("order", line)
    _need(_vec(order, m) and sorted(order) == line)
    return n, d, m, order


def _cross(values):
    _need(type(values) is list and len(values) == 2 and type(values[0]) is list)
    m = len(values[0])
    _need(all(_vec(v,m) for v in values))
    v, w = values
    order = sorted(range(m), key=lambda g:-v[g])
    imbalance = 0
    pieces = [[], []]
    for g in order:
        i = int(imbalance > 0)
        pieces[i].append(g)
        imbalance += (-v[g] if i else v[g])
    if sum(w[g] for g in pieces[0]) > sum(w[g] for g in pieces[1]):
        pieces.reverse()
    _need(sorted(pieces[0]+pieces[1]) == list(range(m)))
    for i, row in enumerate(values):
        a, b = pieces[i], pieces[1-i]
        _need(sum(row[g] for g in a) >= sum(row[g] for g in b)
              - min((row[g] for g in b), default=0))
    return dict(bundles=pieces)


def _exception(m, values):
    _need(type(values) is list and values and all(_vec(row,2) for row in values))
    n = len(values)
    if n == 1:
        return dict(bundles=[[m,1]])
    def ratio(i):
        a,b = values[i]
        return (a==0 and b>0, Fraction(b,a) if a else 0)
    owner = max(range(n), key=ratio)
    a,b = values[owner]
    # Find the first acceptable number of ordinary goods for this owner.
    low,high = -1,m//n
    while high-low > 1:
        mid = (low+high)//2
        threshold = (m-mid+n-2)//(n-1)-1-mid
        if threshold*a <= b:
            high = mid
        else:
            low = mid
    q,r = divmod(m-high,n-1)
    out = [[q+(j<r),0] for j in range(n-1)]
    out.insert(owner,[high,1])
    if m:
        _need(efx.verify(n,[m,1],values,out))
    else:
        _need(efx.verify(n,[1],[[v[1]] for v in values],[[x[1]] for x in out]))
    return dict(bundles=out)


def _cells(n, m):
    for word in product(range(m), repeat=n-1):
        indices = sorted(range(n-1), key=lambda j:(word[j], -j))
        rank = [0]*(n-1)
        for j, step in enumerate(indices):
            rank[step] = j
        base = sorted(word)
        cell = [tuple(base)]
        for i in rank:
            base[i] += 1
            cell.append(tuple(base))
        yield tuple(cell)


def _normal(x, y):
    a, b = x
    c, d = y
    row = tuple(u*d-v*b for u,v in zip(a,c))
    g = gcd(*row) or 1
    return tuple(x//g for x in row)


def _labels(x, order, d, rule):
    bounds = (0, *x, len(order))
    scores = {}
    for i,(l,r) in enumerate(zip(bounds,bounds[1:])):
        if l == r:
            continue
        segment = order[l:r]
        if rule in ("first", "last"):
            segment = [segment[0 if rule == "first" else -1]]
        scores[i] = ([segment.count(t) for t in range(d)],
                     len(segment) if rule == "mean" else 1)
    options = {}
    for i,a in scores.items():
        if any(j<i and not any(_normal(a,b)) for j,b in scores.items()):
            continue
        options[i] = tuple(sorted({z for b in scores.values()
                                   if any(z := _normal(a,b))}))
    return options


class _Game:
    def __init__(self, p, rule, limit):
        n, d, m, order = _shape(p,limit)
        self.n, self.d, self.limit = n,d,limit
        self.fuel = limit
        count = 1
        for _ in range(n-1):
            count *= m
            if count*n*n > limit:
                raise _Stop("triangulation limit")
        self.charge(count*n*n)
        self.cells = list(_cells(n,m))
        self.options = {}
        for cell in self.cells:
            for x in cell:
                if x not in self.options:
                    self.charge(n*n*d)
                    self.options[x] = _labels(x,order,d,rule)
        model = efx.build(n,p["supply"],limit=limit)
        if model["status"] != "ok":
            raise _Stop("pattern limit")
        self.patterns = model["patterns"]
        self.cache = {}

    def charge(self, amount=1):
        self.fuel -= amount
        if self.fuel < 0:
            raise _Stop("event limit")

    def events(self):
        for k,cell in enumerate(self.cells):
            for colors in permutations(range(self.n)):
                self.charge()
                if all(j in self.options[x] for x,j in zip(cell,colors)):
                    rows = [None]*self.n
                    for x,j in zip(cell,colors):
                        rows[sum(x)%self.n] = self.options[x][j]
                    yield k, colors, rows

    def cone(self, rows):
        if rows not in self.cache:
            self.charge()
            r = cones.solve(rows,self.d,limit=self.limit)
            if r["status"] == "unknown":
                raise _Stop("cone limit")
            _need(cones.verify(rows,self.d,r))
            self.cache[rows] = r
        return self.cache[rows]

    @staticmethod
    def obligations(rows, slot):
        for a in slot:
            if tuple(a) not in rows:
                yield rows + (tuple(-x for x in a),)

    def edge(self, rows, slot):
        proofs = []
        for test in self.obligations(rows,slot):
            z = self.cone(test)
            if "point" in z:
                return z["point"], None
            proofs.append(z["weights"])
        return None, proofs

    def resolve(self, rows):
        points = []
        for i,row in enumerate(rows):
            z = self.cone(row)
            if "weights" in z:
                return {"void":i, "weights":z["weights"]}
            points.append(z["point"])
        defeats = []
        for k,pattern in enumerate(self.patterns):
            self.charge(self.n*self.n)
            table = [[self.edge(row,slot) for slot in pattern["tests"]] for row in rows]
            adj = [[j for j,(fail,_) in enumerate(line) if fail is None] for line in table]
            match = efx.match(adj)
            if "assignment" in match:
                perm = match["assignment"]
                return dict(pattern=k, assignment=perm,
                            proofs=[w for i,j in enumerate(perm) for w in table[i][j][1]])
            h = match["hall"]
            slots = sorted({j for i in h for j in adj[i]})
            failures = [table[i][j][0] for i in h for j in range(self.n) if j not in slots]
            defeats.append(dict(hall=h, slots=slots, failures=failures))
        return dict(points=points, defeats=defeats)

    def check(self, rows, leaf):
        _need(type(leaf) is dict)
        if "void" in leaf:
            i = leaf["void"]
            _need(set(leaf) == {"void","weights"} and _nat(i) and i < self.n)
            _need(cones.verify(rows[i],self.d,dict(status="unsat",weights=leaf["weights"])))
            return
        _need(set(leaf) == {"assignment","pattern","proofs"})
        k,perm = leaf["pattern"],leaf["assignment"]
        _need(_nat(k) and k < len(self.patterns) and _vec(perm,self.n)
              and sorted(perm) == list(range(self.n)) and type(leaf["proofs"]) is list)
        proofs = iter(leaf["proofs"])
        for row,j in zip(rows,perm):
            for test in self.obligations(row,self.patterns[k]["tests"][j]):
                z = dict(status="unsat",weights=next(proofs,None))
                _need(cones.verify(test,self.d,z))
        _need(not list(proofs))

    def obstructed(self, rows, leaf):
        _need(type(leaf) is dict and set(leaf) == {"points","defeats"})
        def point(v, row):
            return cones.verify(row,self.d,dict(status="sat",point=v))
        _need(type(leaf["points"]) is list and len(leaf["points"]) == self.n)
        _need(all(point(v,row) for v,row in zip(leaf["points"],rows)))
        _need(type(leaf["defeats"]) is list and len(leaf["defeats"]) == len(self.patterns))
        for pattern,bad in zip(self.patterns,leaf["defeats"]):
            _need(type(bad) is dict and set(bad) == {"hall","slots","failures"})
            h,s = bad["hall"], bad["slots"]
            for xs in (h,s):
                _need(type(xs) is list and all(_nat(i) and i < self.n for i in xs)
                      and len(set(xs)) == len(xs))
            _need(len(h) > len(s) and type(bad["failures"]) is list)
            failed = iter(bad["failures"])
            for i in h:
                for j in range(self.n):
                    if j in s:
                        continue
                    v = next(failed,None)
                    _need(point(v,rows[i]) and
                          any(_dot(v,a)<0 for a in pattern["tests"][j]))
            _need(not list(failed))


def _rules(p):
    r = p.get("rule","auto")
    return _RULES if r == "auto" else (r,)


def solve(p, limit=100000):
    """Synthesize a universal rounding for every realizable colorful event."""
    try:
        if _shape(p,limit) is None:
            return dict(_EXCEPTION if p["kind"] == "efx_exception" else _CROSSING)
        failures = []
        for rule in _rules(p):
            game = _Game(p,rule,limit)
            leaves = []
            for k, colors, rows in game.events():
                z = game.resolve(rows)
                if "defeats" in z:
                    failures.append(dict(rule=rule, cell=k, labels=list(colors), proof=z))
                    break
                leaves.append(z)
            else:
                return dict(answer=True, rule=rule, leaves=leaves)
        return dict(status="unknown", obstructions=failures)
    except _Stop as exc:
        return dict(status="unknown", reason=str(exc))


def _replay(p, r, limit):
    _need(type(r) is dict and r.get("answer") is True)
    if _shape(p,limit) is None:
        _need(r == (_EXCEPTION if p["kind"] == "efx_exception" else _CROSSING))
        return None
    _need(set(r) == {"answer","rule","leaves"} and r["rule"] in _rules(p)
          and type(r["leaves"]) is list)
    game = _Game(p,r["rule"],limit)
    leaves = iter(r["leaves"])
    entries = {}
    for k,colors,rows in game.events():
        leaf = next(leaves,None)
        game.check(rows,leaf)
        entries[k,colors] = leaf
    _need(not list(leaves))
    return game,entries


def verify(p, r, limit=100000):
    try:
        _replay(p,r,limit)
        return True
    except (_Stop,TypeError,KeyError,ValueError,IndexError,AttributeError):
        return False


def verify_obstruction(p, r, limit=100000):
    """Check failure of each requested local proof rule, never EFX failure."""
    try:
        _need(_shape(p,limit) is not None and type(r) is dict
              and set(r)=={"status","obstructions"} and r["status"]=="unknown")
        bad = r["obstructions"]
        _need(type(bad) is list and len(bad) == len(_rules(p)))
        for rule,b in zip(_rules(p),bad):
            _need(type(b) is dict and set(b)=={"rule","cell","labels","proof"}
                  and rule==b["rule"] and _nat(b["cell"]) and _vec(b["labels"],p["n"]))
            game = _Game(p,rule,limit)
            for k,colors,rows in game.events():
                if k == b["cell"] and list(colors) == b["labels"]:
                    game.obstructed(rows,b["proof"])
                    break
            else:
                return False
        return True
    except (_Stop,TypeError,KeyError,ValueError,IndexError,AttributeError):
        return False


def apply(p, r, values, limit=100000):
    replay = _replay(p,r,limit)
    if replay is None:
        if p["kind"] == "efx_exception":
            return _exception(p["ordinary"],values)
        return _cross(values)
    game,entries = replay
    _need(type(values) is list and len(values)==game.n
          and all(_vec(v,game.d) for v in values))
    labels = {}
    for x,options in game.options.items():
        v = values[sum(x)%game.n]
        def positive(a):
            return (_dot(v,a) or next(t for t in a if t)) > 0
        labels[x] = next(j for j,rows in options.items() if all(map(positive,rows)))
    k = parity(game.cells,labels)["cell"]
    colors = tuple(labels[x] for x in game.cells[k])
    leaf = entries[k,colors]
    b = game.patterns[leaf["pattern"]]["bundles"]
    bundles = [b[j] for j in leaf["assignment"]]
    _need(efx.verify(game.n,p["supply"],values,bundles))
    return dict(bundles=bundles, simplex=k, labels=list(colors))
~~~
