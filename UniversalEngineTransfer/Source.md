# Python implementation and regression tests

Use Python 3.11 or later. Save this Markdown file as `Source.md` in a
fresh directory and run the following Python snippet there. The snippet
creates each module once. Run `python -m unittest discover` for the
standalone suite. The optional `route_engine`, `transfer_engine` and
`check_engine` modules use the existing EngineArithmetic modules.
See [the examples and commands](README.md).

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['arithmetic.py', 'boolean.py', 'check_engine.py', 'color.py', 'cones.py', 'efx.py', 'exchange.py', 'export.py', 'finite.py', 'learn.py', 'lift.py', 'market.py', 'packing.py', 'policy.py', 'population.py', 'route_engine.py', 'routes.py', 'solvers.py', 'test_cones.py', 'test_efx.py', 'test_export.py', 'test_market.py', 'test_population.py', 'test_transfer.py', 'transfer.py', 'transfer_engine.py']:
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

## boolean.py

~~~python
"""Functional, bit-size reductions to signed, one-based CNF."""
from collections import Counter
from dataclasses import dataclass
from itertools import combinations, product

KINDS = ("boolean", "subset_sum", "cardinality", "parity", "circuit")
_ARITY = {"not": 1, "and": 2, "or": 2, "xor": 2, "maj": 3, "xor3": 3}
# Clause width multiplicities for a single defining equation.
_SHAPE = {
    "not": {2: 2}, "and": {2: 2, 3: 1}, "or": {2: 2, 3: 1},
    "xor": {3: 4}, "maj": {3: 6}, "xor3": {4: 8},
}


def _check(p, msg):
    if not p:
        raise ValueError(msg)


def _seq(x):
    _check(isinstance(x, (tuple, list)), "expected array")
    return x


def _nat(n):
    _check(type(n) is int and n >= 0, "expected nonnegative integer")
    return n


def _literal(lit, n):
    _check(type(lit) is int and 1 <= abs(lit) <= n, "invalid literal")
    return lit


def _normalize(p):
    _check(isinstance(p, dict), "expected object")
    k = p.get("kind")
    _check(k in KINDS, "unknown Boolean problem")
    fields = {
        "boolean": {"n", "constraints"}, "subset_sum": {"weights", "target"},
        "cardinality": {"n", "op", "bound"}, "parity": {"n", "rows"},
        "circuit": {"n", "gates", "outputs"},
    }
    _check(set(p) == fields[k] | {"kind"}, "missing or unexpected problem field")
    n = len(_seq(p["weights"])) if k == "subset_sum" else _nat(p["n"])
    gates = []
    if k == "circuit":
        for i, gate in enumerate(_seq(p["gates"])):
            _check(_seq(gate) and isinstance(gate[0], str) and
                   _ARITY.get(gate[0]) == len(gate) - 1, "invalid circuit gate")
            gates.append((gate[0], tuple(_literal(a, n + i) for a in gate[1:])))
        constraints = tuple(("clause", (_literal(a, n + len(gates)),))
                            for a in _seq(p["outputs"]))
        return n, tuple(gates), constraints
    if k == "cardinality":
        _check(p["op"] in ("<=", ">=", "=") and type(p["bound"]) is int,
               "invalid comparison")
        return n, (), (("card", range(1, n + 1), p["op"], p["bound"]),)
    if k == "subset_sum":
        _check(type(p["target"]) is int, "invalid target")
        weights = tuple(_nat(w) for w in p["weights"])
        return n, (), (("pb", weights, range(1, n + 1), "=", p["target"]),)
    if k == "parity":
        raw = (("xor", *_seq(r)) for r in _seq(p["rows"]))
    else:
        raw = _seq(p["constraints"])
    rows = []
    for row in raw:
        _check(_seq(row) and isinstance(row[0], str) and
               {"pb": 5, "card": 4, "xor": 3, "clause": 2}.get(row[0]) == len(row),
               "invalid constraint")
        tag = row[0]
        lits = tuple(_literal(a, n) for a in _seq(row[2 if tag == "pb" else 1]))
        if tag == "clause":
            rows.append((tag, lits))
        elif tag == "xor":
            _check(_nat(row[2]) <= 1, "invalid parity")
            rows.append((tag, lits, row[2]))
        else:
            op, bound = row[-2:]
            _check(op in ("<=", ">=", "=") and type(bound) is int, "invalid comparison")
            if tag == "pb":
                weights = tuple(_nat(w) for w in _seq(row[1]))
                _check(len(weights) == len(lits), "weight/literal length mismatch")
                rows.append((tag, weights, lits, op, bound))
            else:
                rows.append((tag, lits, op, bound))
    return n, (), tuple(rows)


def size(problem):
    return _normalize(problem)[0]


def _bits(xs, n):
    _check(len(_seq(xs)) == n and all(type(x) in (int, bool) and x in (0, 1) for x in xs),
           "invalid bit vector")
    return tuple(map(bool, xs))


def _read(bits, a):
    return bits[a - 1] if a > 0 else not bits[-a - 1]


def _extend(xs, gates):
    bits = list(xs)
    for op, args in gates:
        values = tuple(_read(bits, a) for a in args)
        if op == "not":
            out = not values[0]
        elif op == "and":
            out = all(values)
        elif op == "or":
            out = any(values)
        elif op == "maj":
            out = sum(values) >= 2
        else:
            out = bool(sum(values) % 2)
        bits.append(out)
    return tuple(bits)


def _satisfies(source, xs):
    _, gates, constraints = source
    bits = _extend(xs, gates)
    for row in constraints:
        tag = row[0]
        vals = (_read(bits, a) for a in row[2 if tag == "pb" else 1])
        if tag == "clause":
            ok = any(vals)
        elif tag == "xor":
            ok = sum(vals) % 2 == row[2]
        else:
            s = sum(w * v for w, v in zip(row[1], vals)) if tag == "pb" else sum(vals)
            op, k = row[-2:]
            ok = s <= k if op == "<=" else s >= k if op == ">=" else s == k
        if not ok:
            return False
    return True


def valid(problem, bits):
    """A malformed problem raises ValueError. A bad witness returns False."""
    source = _normalize(problem)
    try:
        xs = _bits(bits, source[0])
    except ValueError:
        return False
    return _satisfies(source, xs)


def _equation(op, args, z):
    a = args[0]
    if op == "not":
        return ((a, z), (-a, -z))
    if op == "and":
        return ((-z, a), (-z, args[1]), (z, -a, -args[1]))
    if op == "or":
        return ((z, -a), (z, -args[1]), (-z, a, args[1]))
    if op == "maj":
        a, b, c = args
        return ((-a, -b, z), (-a, -c, z), (-b, -c, z),
                (a, b, -z), (a, c, -z), (b, c, -z))
    # Block one incorrect output on each possible input pattern.
    return [tuple(-a if b else a for a, b in zip(args, pattern)) +
            ((z if sum(pattern) % 2 else -z),)
            for pattern in product((0, 1), repeat=len(args))]


def _digits(value):
    for byte in value.to_bytes((value.bit_length() + 7) // 8, "little"):
        for j in range(8):
            yield (byte >> j) & 1
    while True:
        yield 0


class _Builder:
    def __init__(self, n, emit):
        self.n = n
        self.emit = emit
        self.gates = []
        self.clauses = []
        self.counts = Counter()

    def clause(self, row):
        self.counts[len(row)] += 1
        if self.emit:
            self.clauses.append(row)

    def batch(self, op, count):
        if count:
            self.n += count
            for width, mult in _SHAPE[op].items():
                self.counts[width] += mult * count

    def gate(self, op, *args):
        self.batch(op, 1)
        if self.emit:
            self.gates.append((op, args))
            self.clauses.extend(_equation(op, args, self.n))
        return self.n

    def impose(self, lit):
        if lit is not True:
            self.clause(() if lit is False else (lit,))

    def add_column(self, col):
        # Preflight holds only counts. Each group of three wires leaves
        # one at this position, and each carry goes to the next position.
        if not self.emit:
            pairs = col // 2
            half = int(col > 0 and col % 2 == 0)
            self.batch("xor3", pairs - half)
            self.batch("maj", pairs - half)
            self.batch("xor", half)
            self.batch("and", half)
            return (1 if col else False), pairs
        carries = []
        while len(col) >= 3:
            args = (col.pop(), col.pop(), col.pop())
            carries.append(self.gate("maj", *args))
            col.append(self.gate("xor3", *args))
        if len(col) == 2:
            carries.append(self.gate("and", *col))
            return self.gate("xor", *col), carries
        return (col[0] if col else False), carries

    def one(self, lits, n, flip, exact):
        if n <= 6:
            wires = tuple(-a if flip else a for a in lits)
            for a, b in combinations(wires, 2):
                self.clause((-a, -b))
            if exact:
                self.clause(wires)
            return
        if not self.emit:
            self.batch("or", n - 2)
            self.counts[2] += n - 1 + int(exact)
            return
        wires = iter(-a if flip else a for a in lits)
        prefix = next(wires)
        for i, wire in enumerate(wires, 2):
            self.clause((-prefix, -wire))
            if i < n:
                prefix = self.gate("or", prefix, wire)
            elif exact:
                self.clause((prefix, wire))

    def compare(self, row):
        op, k = row[-2:]
        weighted = row[0] == "pb"
        lits = row[2] if weighted else row[1]
        if weighted:
            total = sum(row[1])
        else:
            total = lits.stop - 1 if isinstance(lits, range) else len(lits)
        if op == ">=":
            k = total - k
        if k < 0 or (op == "=" and k > total):
            self.impose(False)
            return
        if total == 0 or (op != "=" and k >= total):
            return
        # Extreme comparisons require only pins on nonzero terms.
        if k == 0 or k == total:
            positive = (op == ">=") != (k == total)
            if self.emit:
                for i, a in enumerate(lits):
                    if not weighted or row[1][i]:
                        self.impose(a if positive else -a)
            else:
                self.counts[1] += sum(w > 0 for w in row[1]) if weighted else total
            return
        if not weighted:
            if k == 1 or (op == "=" and k == total - 1):
                self.one(lits, total, op == ">=" or k != 1, op == "=")
                return
            if k == total - 1:
                # Upper bound n-1 forbids the all-true vector.
                if self.emit:
                    self.clause(tuple(a if op == ">=" else -a for a in lits))
                else:
                    self.counts[total] += 1
                return
        cols = [[] if self.emit else 0 for _ in range(total.bit_length())]
        if not weighted:
            cols[0] = [(-a if op == ">=" else a) for a in lits] if self.emit else total
        else:
            for w, a in zip(row[1], lits):
                for j, bit in zip(range(w.bit_length()), _digits(w)):
                    if bit:
                        if self.emit:
                            cols[j].append(-a if op == ">=" else a)
                        else:
                            cols[j] += 1
        carry = [] if self.emit else 0
        le = True
        for col, target in zip(cols, _digits(k)):
            col += carry
            bit, carry = self.add_column(col)
            if op == "=":
                if bit is False:
                    if target:
                        self.impose(False)
                else:
                    self.impose(bit if target else -bit)
            elif bit is False:
                if target:
                    le = True
            elif target:
                if le is not True:
                    le = self.gate("or", -bit, le)
            else:
                le = -bit if le is True else self.gate("and", -bit, le)
        if op != "=":
            self.impose(le)


def _build(source, emit):
    n, gates, constraints = source
    b = _Builder(n, emit)
    for op, args in gates:
        b.gate(op, *args)
    for row in constraints:
        if row[0] == "clause":
            b.clause(row[1])
        elif row[0] == "xor":
            _, lits, rhs = row
            if not lits:
                b.impose(rhs == 0)
            else:
                wire = lits[0]
                for a in lits[1:]:
                    wire = b.gate("xor", wire, a)
                b.impose(wire if rhs else -wire)
        else:
            b.compare(row)
    return b


def widths(problem):
    return dict(_build(_normalize(problem), False).counts)


def estimate(problem):
    b = _build(_normalize(problem), False)
    return b.n, sum(b.counts.values()), sum(w * c for w, c in b.counts.items())


@dataclass(frozen=True)
class Reduction:
    cnf: tuple
    _source: tuple
    _gates: tuple

    def encode(self, bits):
        xs = _bits(bits, self._source[0])
        _check(_satisfies(self._source, xs), "source witness fails")
        return _extend(xs, self._gates)

    def decode(self, bits):
        n, clauses = self.cnf
        xs = _bits(bits, n)
        _check(all(any(_read(xs, a) for a in c) for c in clauses), "CNF witness fails")
        result = xs[:self._source[0]]
        _check(_satisfies(self._source, result), "source witness fails")
        return result


def compile_problem(problem):
    source = _normalize(problem)
    b = _build(source, True)
    return Reduction((b.n, tuple(b.clauses)), source, tuple(b.gates))
~~~

## check_engine.py

~~~python
"""Additional tests with EngineArithmetic on the import path."""
import unittest
import engine
import route_engine
import transfer_engine as plugin


class Integration(unittest.TestCase):
    def test_mixed_portfolio(self):
        a = dict(kind='efx_all',n=2,supply=[2,1])
        b = dict(kind='cnf',n=1,clauses=[[-1]])
        p = dict(kind='portfolio',atoms={'a':a,'alias':a,'b':b},
                 goal=['and','a','alias','b'])
        plugin._ready.clear()
        self.assertFalse(plugin.recognizes(a))
        probe = engine.probe(p)
        self.assertEqual(probe['rating'],'resolved')
        self.assertTrue(engine.verify(p,probe['proof']))
        self.assertTrue(plugin.prepare(a))
        r = engine.solve(p)
        self.assertTrue(r['answer'] and engine.verify(p,r))
        self.assertEqual(r['paid'],2)
        plugin._ready.clear()
        self.assertTrue(engine.verify(p,r))
        r['evidence']['a']['answer'] = False
        self.assertFalse(engine.verify(p,r))
        self.assertFalse(plugin.prepare(a,r['evidence']['a']))

    def test_limits(self):
        a = dict(kind='efx_all',n=500,supply=[500])
        self.assertFalse(plugin.prepare(a))
        self.assertEqual(engine.probe(a)['rating'],'unresolved')
        b = dict(kind='envy_all',n=2,supply=[3])
        r = engine.probe(b)['proof']
        self.assertFalse(r['answer'])
        self.assertTrue(engine.verify(b,r))


if __name__=='__main__':
    unittest.main()
~~~

## color.py

~~~python
"""Linear-size, witness-preserving CNF to simple graph 3-coloring."""

from collections import Counter
from dataclasses import dataclass


F, T, BASE = 0, 1, 2


def _natural(x):
    return type(x) is int and x >= 0


def _read(cnf):
    if not isinstance(cnf, (tuple, list)) or len(cnf) != 2 or not _natural(cnf[0]):
        raise ValueError("expected (nonnegative variable count, clauses)")
    n, rows = cnf
    if not isinstance(rows, (tuple, list)):
        raise ValueError("expected a list or tuple of clauses")
    clauses = []
    for row in rows:
        if not isinstance(row, (tuple, list)) or any(
            type(x) is not int or not 1 <= abs(x) <= n for x in row
        ):
            raise ValueError("expected a clause of signed one-based variable indices")
        clauses.append(tuple(row))
    return n, tuple(clauses)


def _units(clauses):
    return {row[0] for row in clauses if len(row) == 1}


def estimate_widths(n, widths):
    """Return (vertices, upper bound on edges) from a width histogram."""
    if not _natural(n) or not isinstance(widths, dict):
        raise ValueError("invalid variable count or width histogram")
    vertices, edges = 3 + 2 * n, 3 + 3 * n
    for k, count in widths.items():
        if not _natural(k) or not _natural(count):
            raise ValueError("width and multiplicity must be nonnegative integers")
        if k == 0 and count:
            vertices += 1
            edges += 3
        elif k == 1:
            edges += min(count, 2 * n)
        elif k >= 2:
            vertices += (3 * k - 4) * count
            edges += 5 * (k - 1) * count
    return vertices, edges


def estimate(cnf):
    """Return the exact counts, without allocating any graph vertices."""
    n, clauses = _read(cnf)
    widths = Counter(map(len, clauses))
    widths[1] = len(_units(clauses))
    return estimate_widths(n, widths)


def counted_size(n, widths):
    """With fixed palette, each OR gate has a unique extension."""
    v, e = estimate_widths(n, {k:c for k,c in widths.items() if k < 2})
    gates = sum((k-1)*c for k,c in widths.items() if k >= 2)
    pins = sum(c for k,c in widths.items() if k >= 2)
    return v + 4*gates, e + 10*gates + pins


def _vertex(literal):
    return 2 * abs(literal) + 1 + (literal < 0)


def _gates(clauses, start):
    """Yield (left, right, output, first auxiliary) in vertex creation order."""
    for row in clauses:
        if len(row) < 2:
            continue
        x = _vertex(row[0])
        for i in range(1, len(row)):
            z = T if i == len(row) - 1 else start
            a = start if z == T else start + 1
            yield x, _vertex(row[i]), z, a
            x, start = z, a + 2


@dataclass(frozen=True, slots=True)
class Coloring:
    cnf: tuple
    graph: tuple
    counted: bool = False

    def encode(self, bits):
        """Extend a satisfying assignment to a coloring with palette (0,1,2)."""
        n, clauses = self.cnf
        if not isinstance(bits, (tuple, list)) or len(bits) != n or any(
            type(x) not in (bool, int) or x not in (0, 1) for x in bits
        ):
            raise ValueError("expected one bit per variable")
        colors = [F, T, BASE]
        for bit in bits:
            colors.extend((int(bit), 1 - bit))
        if any(not any(colors[_vertex(x)] == T for x in row) for row in clauses):
            raise ValueError("assignment violates a clause")
        if self.counted:
            for row in clauses:
                if len(row) < 2:
                    continue
                x = colors[_vertex(row[0])]
                for lit in row[1:]:
                    y = colors[_vertex(lit)]
                    colors.extend((BASE,F,BASE,T) if x else (T,BASE,1-y,y))
                    x |= y
            return tuple(colors)
        for x, y, z, _ in _gates(clauses, len(colors)):
            value = colors[x] | colors[y]
            if z != T:
                colors.append(value)
            # Color the other triangle vertices while avoiding x and y.
            colors.extend((F, BASE) if colors[x] == T else (BASE, 1 - value))
        return tuple(colors)

    def decode(self, colors):
        """Validate any 3-coloring and read the bits relative to its palette."""
        order, edges = self.graph
        if not isinstance(colors, (tuple, list)) or len(colors) != order or any(
            type(c) is not int or not 0 <= c <= 2 for c in colors
        ):
            raise ValueError("expected one color in {0,1,2} per vertex")
        if any(colors[u] == colors[v] for u, v in edges):
            raise ValueError("monochromatic edge")
        return tuple(colors[_vertex(i)] == colors[T] for i in range(1, self.cnf[0] + 1))


def compile_cnf(cnf):
    """Build an undirected graph with lexicographically ordered zero-based edges."""
    n, clauses = _read(cnf)
    units = _units(clauses)
    # Store each edge at its lower endpoint, appending neighbors in order.
    forward = [[T, BASE], [BASE], []]
    for i in range(1, n + 1):
        p, q = _vertex(i), _vertex(-i)
        forward.extend(([q], []))
        forward[BASE].extend((p, q))
        if i in units:
            forward[F].append(p)
        if -i in units:
            forward[F].append(q)
    if () in clauses:
        for v in (F, T, BASE):
            forward[v].append(len(forward))
        forward.append([])
    for x, y, z, a in _gates(clauses, len(forward)):
        if z != T:
            forward.append([])
        b = a + 1
        forward.extend(([b], []))
        forward[x].append(a)
        forward[y].append(b)
        forward[z].extend((a, b))
    edges = tuple((u, v) for u, row in enumerate(forward) for v in row)
    return Coloring((n, clauses), (len(forward), edges))


def compile_counted(cnf):
    """A simple graph with six labeled colorings per satisfying assignment."""
    n, rows = _read(cnf)
    start, initial = compile_cnf((n, tuple(r for r in rows if len(r)<2))).graph
    edges = list(initial)
    for row in rows:
        if len(row) < 2:
            continue
        x = _vertex(row[0])
        for lit in row[1:]:
            y = _vertex(lit)
            a, b, c, z = range(start, start+4)
            edges.extend(((x,a), (x,b), (a,b), (F,a), (T,b),
                          (b,c), (b,z), (c,z), (y,c), (BASE,z)))
            x = z
            start += 4
        edges.append((F,x))
    return Coloring((n, rows), (start, tuple(edges)), counted=True)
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

## exchange.py

~~~python
"""Weighted eligibility and exchanges for concrete additive goods."""
from market import _shape, verify
from policy import nat, require, Exhausted


def marks(v):
    # Least number of top entries to remove for the two-smallest test.
    goods = sorted(range(len(v)),key=lambda x:(-v[x],x))
    if len(goods)<3:
        return set()
    cap = v[goods[-1]]+v[goods[-2]]
    return {g for g in goods if v[g]>cap}


def solve(values,limit=100000):
    n,m = _shape(values)
    require(nat(limit))
    k = m-n
    if not 1<=k<=2*n:
        return {'status':'unknown','reason':'outside excess range'}
    fuel = limit

    def charge(t):
        nonlocal fuel
        fuel -= t
        if fuel<0:
            raise Exhausted('exchange limit')

    charge(n*m)
    marked = [marks(row) for row in values]
    eligible = set(range(n))
    outside = {}
    inside = set(eligible)
    pool = set(range(m))

    def best(i,goods):
        charge(len(goods))
        return max(goods,key=lambda g:(values[i][g],-g))

    def claims():
        return {i:best(i,marked[i]&pool) for i in sorted(inside) if marked[i]&pool}

    def remove(i,g):
        outside[i]=(g,)
        inside.remove(i)
        pool.remove(g)
        eligible.discard(i)

    while True:
        wanted = claims()
        seen = {}
        for i,g in wanted.items():
            if g not in seen:
                seen[g]=i
                continue
            # Compare base-two exponents instead of forming large weights.
            leave,stay = sorted((i,seen[g]),
                key=lambda j:(int(j in eligible)-len(marked[j]&pool),j))
            remove(leave,g)
            eligible.difference_update({j for j in eligible if j!=stay and g in marked[j]})
            break
        else:
            break
    while len(inside)>k:
        if wanted:
            i = min(wanted)
            remove(i,wanted.pop(i))
        else:
            i=min(inside)
            remove(i,best(i,pool))
    available = sorted(eligible-set(wanted))
    if len(inside)+len(available)<k:
        return {'status':'unknown','reason':'too few eligible survivors'}
    triples = set(available[:k-len(inside)])

    def free():
        return pool-set(wanted.values())

    def top_pair(i,goods):
        g=best(i,goods)
        return g,best(i,goods-{g})

    def value(i,pair):
        return sum(values[i][g] for g in pair)

    while triples:
        options = free()
        for i in sorted(outside):
            pair=top_pair(i,options)
            if value(i,pair)>value(i,outside[i]):
                break
        else:
            break
        pool.difference_update(pair)
        old,outside[i]=outside[i],pair
        while len(old)==1:
            h=old[0]
            charge(n)
            claimant=next((j for j in sorted(outside)
                           if values[j][h]>value(j,outside[j])),None)
            if claimant is None:
                break
            old,outside[claimant]=outside[claimant],old
        if len(old)==2:
            pool.update(old)
            continue
        h=old[0]
        j=next((j for j in sorted(inside-triples) if h in marked[j]
                and (j not in wanted or values[j][h]>values[j][wanted[j]])),None)
        if j is not None:
            wanted.pop(j,None)
            inside.remove(j)
            outside[j]=(h,)
            continue
        pool.add(h)
        j=next((j for j in sorted(triples) if h in marked[j]),None)
        if j is not None:
            wanted[j]=h
        triples.remove(j if j is not None else min(triples))

    for i in sorted(wanted):
        g=wanted[i]
        outside[i]=(g,best(i,free()))
        pool.difference_update(outside[i])
    for i in sorted(inside-triples-set(wanted)):
        outside[i]=top_pair(i,pool)
        pool.difference_update(outside[i])
    for i in sorted(triples):
        g=best(i,pool)
        pool.remove(g)
        outside[i]=(g,)
    rest=iter(sorted(pool))
    for i in sorted(triples):
        outside[i]+=(next(rest),next(rest))
    result={'status':'sat','bundles':[list(outside[i]) for i in range(n)]}
    require(verify(values,result))
    return result
~~~

## export.py

~~~python
"""Decide whether every pattern can be defeated by one common profile."""

from itertools import combinations

import cones
import policy
from policy import Exhausted, nat, require, seq


def _point(rows, d, limit):
    answer = cones.solve(rows, d, limit=limit)
    if answer["status"] == "unknown":
        raise Exhausted("cone limit")
    if not cones.verify(rows, d, answer):
        raise ArithmeticError("invalid cone certificate")
    return answer.get("point")


class _Formula:
    def __init__(self, limit):
        self.n = 0
        self.clauses = []
        self.remaining = limit

    def charge(self, count):
        if count > self.remaining:
            raise Exhausted("CNF limit")
        self.remaining -= count

    def new(self):
        self.charge(1)
        self.n += 1
        return self.n

    def add(self, *lits):
        self.charge(1 + len(lits))
        self.clauses.append(list(lits))

    def threshold(self, xs, goal):
        # A claimed count j either held already or needs the new bit
        # and a previous count of at least j-1. Only reachable states matter.
        prev = {}
        for i, x in enumerate(xs, 1):
            cur = {}
            for j in range(max(1, goal - len(xs) + i), min(i, goal) + 1):
                if i == 1:
                    cur[j] = x
                    continue
                cur[j] = self.new()
                prefix = [-cur[j]]
                if j < i:
                    prefix.append(prev[j])
                self.add(*prefix, x)
                if j > 1:
                    self.add(*prefix, prev[j - 1])
            prev = cur
        self.add(prev[goal])


def _circuits(rows, d, limit, charge):
    """Yield all inclusion-minimal infeasible subsets in increasing size."""
    if not rows or _point(rows, d, limit) is not None:
        return
    previous = {()}
    for size in range(1, min(d + 1, len(rows)) + 1):
        current = set()
        for indices in combinations(range(len(rows)), size):
            charge(size)
            if any(indices[:j] + indices[j+1:] not in previous for j in range(size)):
                continue
            if _point([rows[i] for i in indices], d, limit) is None:
                yield indices
            else:
                current.add(indices)
        if not current:
            break
        previous = current


def _compile(model, limit):
    require(nat(limit) and seq(model) and len(model) == 4)
    n, d, groups, patterns = model
    require(nat(n) and n and nat(d) and d and seq(groups) and len(groups) == n)
    require(seq(patterns) and all(nat(g) and g < n for g in groups))
    count = max(groups) + 1
    require(set(groups) == set(range(count)))
    fuel = limit

    def charge(amount):
        nonlocal fuel
        if amount > fuel:
            raise Exhausted("comparison or circuit limit")
        fuel -= amount

    charge(n * d + len(patterns) * n * n)
    f = _Formula(limit)
    # A bit is a request for strict negativity. False imposes no condition.
    requests = [{} for _ in range(count)]
    defects = []
    for pattern in patterns:
        require(seq(pattern) and len(pattern) == 2)
        table = pattern[1]
        require(seq(table) and len(table) == n)
        agents = [f.new() for _ in range(n)]
        slots = [f.new() for _ in range(n)]
        defects.append(agents)
        f.threshold(agents + slots, n + 1)
        for i, line in enumerate(table):
            require(seq(line) and len(line) == n)
            labels = requests[groups[i]]
            for j, cell in enumerate(line):
                require(seq(cell))
                charge(d * len(cell))
                tests = set()
                for row in cell:
                    require(policy.vector(row, d))
                    if min(row) < 0:
                        tests.add(policy.neg(policy.normalized(row)))
                if any(min(a) >= 0 for a in tests):
                    continue  # A strict violation holds at every positive point.
                choices = []
                for a in sorted(tests):
                    if a not in labels:
                        labels[a] = f.new()
                    choices.append(labels[a])
                f.add(-agents[i], -slots[j], *choices)

    cache = {}
    for labels in requests:
        rows = tuple(sorted(labels))
        if rows not in cache:
            cache[rows] = list(_circuits(rows, d, limit, charge))
        for circuit in cache[rows]:
            f.add(*(-labels[rows[i]] for i in circuit))
    return {"kind": "cnf", "n": f.n, "clauses": f.clauses}, requests, defects


def compile_cnf(model, limit=100000):
    """Return a signed one-based CNF. SAT means a counterexample exists."""
    return _compile(model, limit)[0]


def _bits(formula, bits):
    require(seq(bits) and len(bits) == formula["n"])
    require(all(type(b) in (bool, int) and b in (0, 1) for b in bits))
    require(all(any(bits[abs(x) - 1] == (x > 0) for x in clause)
                for clause in formula["clauses"]))


def decode(model, bits, limit=100000):
    """Lift a satisfying assignment to integer parameters and Hall witnesses."""
    formula, requests, defects = _compile(model, limit)
    _bits(formula, bits)
    points = []
    for labels in requests:
        rows = [a for a, lit in labels.items() if bits[lit - 1]]
        point = _point(rows, model[1], limit)
        if point is None:
            raise ArithmeticError("inconsistent selected directions")
        points.append(point)
    halls = [[i for i, lit in enumerate(xs) if bits[lit - 1]] for xs in defects]
    result = {"points": points, "hall": halls}
    if not policy.counter_ok(model, result):
        raise ArithmeticError("invalid lifted counterexample")
    return result


def _route(formula, target, limit):
    require(target in ("3sat", "3color", "3color_count", "independent_set",
                       "vertex_cover", "border_rank"))
    try:
        import routes
    except ImportError as exc:
        raise ValueError("this target needs the optional finite routes modules") from exc
    name = "vertex_cover" if target == "border_rank" else target
    quote = routes.plan(formula)[name]["size"]
    if sum(quote.values()) > limit:
        raise Exhausted("target record limit")
    if target == "border_rank" and 3 * quote["edges"] > limit:
        raise Exhausted("tensor support limit")
    return routes.compile_problem(formula, name, limit=limit)


def _tensor(graph):
    m = len(graph["edges"])
    ones = []
    for i, (a, b) in enumerate(graph["edges"]):
        ones.extend(([a, i, i], [b, i, i], [b, m, i]))
    shape = [graph["n"], m + 1, m] if m else [1, 1, 1]
    return {"kind": "border_rank", "shape": shape, "ones": ones, "k": m + graph["k"]}


def compile_target(model, target, limit=100000):
    """Emit the requested target instance as a JSON-compatible dictionary."""
    formula = compile_cnf(model, limit)
    if target in ("cnf", "sat"):
        return formula
    graph = _route(formula, target, limit).instance
    return _tensor(graph) if target == "border_rank" else graph


def _decomposition(graph, cover):
    # Each factor is a list of [coordinate, signed coefficient] pairs.
    chosen = set(cover)
    m = len(graph["edges"])
    terms, corrections = [], {}
    for i, (a, b) in enumerate(graph["edges"]):
        second = [[i, 1]]
        if b in chosen:
            v, sign = b, 1
        else:
            require(a in chosen)
            second.append([m, 1])
            v, sign = a, -1
        terms.append([[[a, 1], [b, 1]], second, [[i, 1]]])
        corrections.setdefault(v, []).append([i, sign])
    for v, third in corrections.items():
        terms.append([[[v, 1]], [[m, 1]], third])
    return terms


def encode_target(model, bits, target, limit=100000):
    """Map a satisfying CNF assignment to a target witness."""
    formula = compile_cnf(model, limit)
    _bits(formula, bits)
    if target in ("cnf", "sat"):
        return list(map(bool, bits))
    reduction = _route(formula, target, limit)
    witness = reduction.encode(bits)
    if target != "border_rank":
        return list(witness)
    covered = set(witness)
    if sum(3 if b in covered else 5 for _, b in reduction.instance["edges"]) > limit:
        raise Exhausted("tensor expansion limit")
    return _decomposition(reduction.instance, witness)


def verify_decomposition(tensor, terms, limit=100000):
    """Check a sparse integer decomposition by expansion, within a product cap."""
    if (not nat(limit) or type(tensor) is not dict
            or set(tensor) != {"kind", "shape", "ones", "k"}
            or tensor["kind"] != "border_rank" or not nat(tensor["k"])
            or not seq(terms) or len(terms) > min(tensor["k"], limit)):
        return False
    shape, ones = tensor["shape"], tensor["ones"]
    if (not seq(shape) or len(shape) != 3 or not all(nat(n) and n for n in shape)
            or not seq(ones) or len(ones) > limit):
        return False
    residual = {}
    for triple in ones:
        if (not seq(triple) or len(triple) != 3
                or any(not nat(i) or i >= n for i, n in zip(triple, shape))
                or tuple(triple) in residual):
            return False
        residual[tuple(triple)] = -1
    for term in terms:
        if not seq(term) or len(term) != 3:
            return False
        size = 1
        for factor, n in zip(term, shape):
            if not seq(factor) or not factor:
                return False
            size *= len(factor)
            if size > limit:
                return False
            for pair in factor:
                if (not seq(pair) or len(pair) != 2 or not nat(pair[0])
                        or pair[0] >= n or type(pair[1]) is not int):
                    return False
        limit -= size
        for i, x in term[0]:
            for j, y in term[1]:
                for k, z in term[2]:
                    key = (i, j, k)
                    residual[key] = residual.get(key, 0) + x * y * z
    return not any(residual.values())
~~~

## finite.py

~~~python
"""Parsimonious finite-domain reductions. See Finite.md for sizes and schemas."""

from bisect import bisect_left
from collections import Counter
from dataclasses import dataclass

KINDS = ("csp", "list_coloring", "scheduling", "homomorphism", "graphs")


def _check(ok, message="invalid finite-domain problem"):
    if not ok:
        raise ValueError(message)


def _fields(obj, required, optional=()):
    _check(isinstance(obj, dict) and set(required) <= obj.keys()
           and obj.keys() <= set(required).union(optional), "missing or unexpected field")


def _nat(x):
    _check(type(x) is int and x >= 0, "expected a nonnegative integer")
    return x


def _array(xs):
    _check(isinstance(xs, (list, tuple)), "expected an array")
    return xs


def _indices(xs, n, size=None):
    xs = tuple(_array(xs))
    _check((size is None or len(xs) == size) and all(_nat(x) < n for x in xs),
           "invalid scope or edge")
    return xs


def _contains(domain, x):
    if isinstance(domain, range):
        return x in domain
    j = bisect_left(domain, x)
    return j < len(domain) and domain[j] == x


def _table(scope, rows, domains):
    unique = {}
    for raw in _array(rows):
        row = tuple(_array(raw))
        _check(len(row) == len(scope) and
               all(_contains(domains[i], _nat(a)) for i, a in zip(scope, row)),
               "row outside scoped domains")
        unique[row] = None
    return tuple(unique)


def _domain(xs):
    domain = tuple(sorted(map(_nat, _array(xs))))
    _check(len(domain) == len(set(domain)), "duplicate domain element")
    return domain


@dataclass(frozen=True)
class _Plan:
    domains: tuple
    rules: tuple
    copies: int = 1

    def accepts(self, values):
        if not isinstance(values, (list, tuple)) or len(values) != len(self.domains) * self.copies:
            return False
        for i, x in enumerate(values):
            if type(x) is not int or not _contains(self.domains[i % len(self.domains)], x):
                return False
        for op, scope, rows in self.rules:
            row = tuple(values[i] for i in scope)
            if op == "allow" and row not in rows or op == "forbid" and row in rows:
                return False
            if op == "eq" and row[0] != row[1] or op == "ne" and row[0] == row[1]:
                return False
            if op == "before" and row[0] >= row[1]:
                return False
        return True


def _parse(p):
    _check(isinstance(p, dict) and p.get("kind") in KINDS)
    kind = p["kind"]
    rules = []
    if kind == "homomorphism":
        _fields(p, ("kind", "n", "edges", "target_n", "target_edges"), ("directed",))
        n, m = _nat(p["n"]), _nat(p["target_n"])
        directed = p.get("directed", False)
        _check(type(directed) is bool)
        target = {}
        for edge in _array(p["target_edges"]):
            a, b = _indices(edge, m, 2)
            target[a, b] = None
            if not directed:
                target[b, a] = None
        rows = tuple(target)
        for edge in _array(p["edges"]):
            rules.append(("allow", _indices(edge, n, 2), rows))
        return _Plan((range(m),), tuple(rules), n)

    if kind == "graphs":
        _fields(p, ("kind", "domains", "constraints"), ("task", "order"))
        _check(p.get("task", "csp") == "csp", "requires a feasibility CSP")
        domains = tuple(range(_nat(d)) for d in _array(p["domains"]))
        _check(all(domains))
        n = len(domains)
        if "order" in p:
            _check(len(set(_indices(p["order"], n, n))) == n)
        for spec in _array(p["constraints"]):
            _fields(spec, ("scope", "allowed"))
            scope = _indices(spec["scope"], n)
            _check(len(set(scope)) == len(scope))
            rules.append(("allow", scope, _table(scope, spec["allowed"], domains)))
    elif kind == "csp":
        _fields(p, ("kind", "domains", "constraints"))
        domains = tuple(map(_domain, _array(p["domains"])))
        for spec in _array(p["constraints"]):
            _fields(spec, ("scope", "op"), ("rows",))
            op = spec["op"]
            if op in ("eq", "ne", "before"):
                _check("rows" not in spec)
                rules.append((op, _indices(spec["scope"], len(domains), 2), ()))
            else:
                _check(op in ("allow", "forbid") and "rows" in spec)
                scope = _indices(spec["scope"], len(domains))
                rules.append((op, scope, _table(scope, spec["rows"], domains)))
    else:
        if kind == "list_coloring":
            _fields(p, ("kind", "lists", "edges"))
            slots, conflicts = p["lists"], p["edges"]
        else:
            _fields(p, ("kind", "slots"), ("conflicts", "before"))
            slots, conflicts = p["slots"], p.get("conflicts", ())
        domains = tuple(map(_domain, _array(slots)))
        for op, pairs in (("ne", conflicts), ("before", p.get("before", ()))):
            rules.extend((op, _indices(edge, len(domains), 2), ()) for edge in _array(pairs))
    return _Plan(domains, tuple(rules))


def valid(problem, values):
    """Check a source witness. Malformed problems raise ValueError."""
    return _parse(problem).accepts(values)


def _pairs(op, a, b):
    """Domain indices for each implication, or None for a unit clause."""
    if op == "before":
        k = 0
        for j, x in enumerate(b):
            while k < len(a) and a[k] < x:
                k += 1
            if k < len(a):
                yield j, k - 1 if k else None
    else:
        for i, x in enumerate(a):
            j = bisect_left(b, x)
            if j < len(b) and b[j] == x:
                yield i, j
            elif op == "eq":
                yield i, None


def _stats(plan):
    hist = Counter()
    variables = 0
    for domain in plan.domains:
        d = domain.stop if isinstance(domain, range) else len(domain)
        extra = max(0, d - 2)
        variables += (d + extra) * plan.copies
        hist[d] += plan.copies
        hist[2] += (3 * extra + int(d >= 2)) * plan.copies
        hist[3] += extra * plan.copies
    for op, scope, rows in plan.rules:
        if op == "allow":
            variables += len(rows)
            hist[len(rows)] += 1
            hist[2] += len(rows) * len(scope)
        elif op == "forbid":
            hist[len(scope)] += len(rows)
        else:
            for _, j in _pairs(op, *(plan.domains[i] for i in scope)):
                hist[1 if j is None else 2] += 1
    return variables, dict(+hist)


def widths(problem):
    """Return the exact clause-width histogram before construction."""
    return _stats(_parse(problem))[1]


def estimate(problem):
    """Return variables, clauses and literal occurrences."""
    n, hist = _stats(_parse(problem))
    return n, sum(hist.values()), sum(k * v for k, v in hist.items())


@dataclass(frozen=True)
class _Encoding:
    cnf: tuple
    plan: _Plan

    def encode(self, values):
        _check(self.plan.accepts(values), "invalid finite-domain witness")
        bits = []
        for x, domain in zip(values, self.plan.domains * self.plan.copies):
            bits.extend(x == a for a in domain)
            bits.extend(x <= domain[i] for i in range(1, len(domain) - 1))
        for op, scope, rows in self.plan.rules:
            if op == "allow":
                actual = tuple(values[i] for i in scope)
                bits.extend(actual == row for row in rows)
        return tuple(bits)

    def decode(self, bits):
        n, clauses = self.cnf
        _check(isinstance(bits, (tuple, list)) and len(bits) == n
               and all(type(x) in (int, bool) and x in (0, 1) for x in bits)
               and all(any(bits[abs(t) - 1] == (t > 0) for t in c) for c in clauses),
               "invalid Boolean witness")
        values = []
        start = 0
        for domain in self.plan.domains * self.plan.copies:
            values.append(domain[bits.index(True, start, start + len(domain)) - start])
            start += len(domain) + max(0, len(domain) - 2)
        return tuple(values)


def compile_problem(problem):
    plan = _parse(problem)
    domains = plan.domains * plan.copies
    n = 0
    clauses, choices, prefixes = [], [], []
    for domain in domains:
        d = len(domain)
        xs = tuple(range(n + 1, n + d + 1))
        n += d
        choices.append(xs)
        clauses.append(xs)
        prefix = list(xs[:1])
        for x in xs[1:-1]:
            previous = prefix[-1]
            n += 1
            clauses.extend(((-previous, -x), (-previous, n), (-x, n), (previous, x, -n)))
            prefix.append(n)
        if d >= 2:
            clauses.append((-prefix[-1], -xs[-1]))
        prefixes.append(prefix)
    for op, scope, rows in plan.rules:
        if op in ("allow", "forbid"):
            if op == "allow":
                clauses.append(tuple(range(n + 1, n + len(rows) + 1)))
            for row in rows:
                xs = tuple(choices[i][bisect_left(domains[i], a)] for i, a in zip(scope, row))
                if op == "allow":
                    n += 1
                    clauses.extend((-n, x) for x in xs)
                else:
                    clauses.append(tuple(-x for x in xs))
        else:
            a, b = scope
            source, target = (choices[b], prefixes[a]) if op == "before" else (choices[a], choices[b])
            for i, j in _pairs(op, domains[a], domains[b]):
                first = -source[i]
                if j is None:
                    clauses.append((first,))
                else:
                    clauses.append((first, -target[j] if op == "ne" else target[j]))
    return _Encoding((n, tuple(clauses)), plan)
~~~

## learn.py

~~~python
"""Lazy separation of matchings and infeasible sets of strict failures."""
import cones
import efx
import policy
import solvers
from policy import Exhausted, require, nat


class Ledger:
    def __init__(self,model,limit):
        self.n,self.d,self.groups,self.patterns = model
        self.labels = {}
        self.rows = [None]
        self.clauses = []
        self.remaining = limit
        self.scans = 64*limit

    def charge(self,n):
        self.remaining -= n
        if self.remaining<0:
            raise Exhausted('learning limit')

    def matching(self,k,perm):
        require(nat(k) and k<len(self.patterns) and type(perm) is list
                and all(nat(x) for x in perm) and sorted(perm)==list(range(self.n)))
        tests = policy.obligations(self.patterns[k][1],self.groups,perm)
        self.charge(1+self.n+len(tests))
        clause = []
        for i,a in tests:
            key = i,policy.neg(a)
            if key not in self.labels:
                self.labels[key] = len(self.rows)
                self.rows.append(key)
            clause.append(self.labels[key])
        self.clauses.append(clause)

    def conflict(self,ids,w):
        require(type(ids) is list and ids and all(nat(i) and 0<i<len(self.rows) for i in ids)
                and ids==sorted(set(ids)) and len({self.rows[i][0] for i in ids})==1)
        self.charge(1+len(ids)+self.d)
        require(cones.verify([self.rows[i][1] for i in ids],self.d,dict(status='unsat',weights=w)))
        self.clauses.append([-i for i in ids])

    def candidate(self):
        def scan(count):
            self.scans -= count
            if self.scans<0:
                raise Exhausted('Boolean scan limit')
        return solvers._dpll(len(self.labels),self.clauses,scan)


def solve(model,limit):
    log = Ledger(model,limit)
    matches,conflicts = [],[]
    while True:
        bits = log.candidate()
        if bits is None:
            ev = dict(answer=True,matches=matches,conflicts=conflicts)
            # Replay groups clauses by proof type, which can change search cost.
            require(check(model,ev,limit))
            return ev
        points = []
        bygroup = [[] for _ in range(max(log.groups)+1)]
        for j,bit in enumerate(bits,1):
            if bit:
                bygroup[log.rows[j][0]].append(j)
        for ids in bygroup:
            log.charge(len(ids)+1)
            rows = [log.rows[i][1] for i in ids]
            z = cones.solve(rows,log.d,limit=limit)
            if z['status']=='unknown':
                raise Exhausted('learning cone limit')
            require(cones.verify(rows,log.d,z))
            if z['status']=='unsat':
                w = z['weights']
                support = [j for j in range(len(ids)) if w[j]]
                bad = [ids[j] for j in support]
                weights = [w[j] for j in support]+w[len(ids):]
                log.conflict(bad,weights)
                conflicts.append([bad,weights])
                break
            points.append(z['point'])
        else:
            hall = []
            for k,(_,table) in enumerate(log.patterns):
                log.charge(1)
                hit = efx.match(policy.allowed(table,log.groups,points))
                if 'assignment' in hit:
                    perm = hit['assignment']
                    log.matching(k,perm)
                    matches.append([k,perm])
                    break
                hall.append(hit['hall'])
            else:
                return dict(answer=False,proof=dict(points=points,hall=hall))


def check(model,ev,limit):
    require(type(ev) is dict and set(ev)=={'answer','matches','conflicts'}
            and ev['answer'] is True and type(ev['matches']) is list
            and type(ev['conflicts']) is list)
    log = Ledger(model,limit)
    for pair in ev['matches']:
        require(type(pair) is list and len(pair)==2)
        log.matching(*pair)
    for pair in ev['conflicts']:
        require(type(pair) is list and len(pair)==2)
        log.conflict(*pair)
    return log.candidate() is None


def select(model,ev,points):
    n,d,groups,patterns = model
    require(len(points)==max(groups)+1 and all(policy.vector(v,d) and min(v)>=0 for v in points))
    for k,perm in ev['matches']:
        b,table = patterns[k]
        if all(policy.dot(points[i],a)>=0 for i,a in policy.obligations(table,groups,perm)):
            out = dict(pattern=k,assignment=perm)
            if b is not None:
                out['bundles'] = [b[j] for j in perm]
            return out
    raise ArithmeticError('incomplete matching cover')
~~~

## lift.py

~~~python
"""Prove EFX for every population at a fixed excess and fixed number of types."""
from math import comb
from itertools import combinations_with_replacement
import efx
import policy
from policy import nat, require, Exhausted


def cutoff(p):
    require(type(p) is dict and set(p)=={'kind','types','extra'}
            and p['kind']=='efx_excess')
    d,k = p['types'],p['extra']
    require(nat(k) and nat(d) and d)
    if k<2 or d==1:
        return 0
    # Avoid an excessive binomial calculation for symbolic dimensions.
    if min(d-2,k)>10000:
        raise Exhausted('cutoff dimension')
    return max(d*k,k*comb(k+d-2,d-2))


def stocks(n,k,d):
    def parts(total,qty,upper):
        if qty==1:
            yield [total]
        else:
            for a in range((total+qty-1)//qty,min(upper,total-qty+1)+1):
                for rest in parts(total-a,qty-1,a):
                    yield [a,*rest]
    m=n+k
    # Split identical types until all available type positions have been used.
    yield from parts(m,min(m,d),m)


def cases(p,limit):
    top = cutoff(p)
    if top>limit:
        raise Exhausted('population cutoff')
    for n in range(2,top+1):
        for s in stocks(n,p['extra'],p['types']):
            yield {'kind':'efx_all','n':n,'supply':s}


def solve(p,limit):
    entries = []
    for a in cases(p,limit):
        if len(entries)>=limit:
            raise Exhausted('family case limit')
        r = policy.search(policy.data(a,limit),limit)
        if not r['answer']:
            return dict(answer=False,case=a,evidence=r)
        entries.append(r)
    return dict(answer=True,evidence=entries)


def verify(p,r,limit):
    cutoff(p)
    require(type(r) is dict and type(r.get('answer')) is bool)
    if not r['answer']:
        require(set(r)=={'answer','case','evidence'})
        a = r['case']
        require(a['kind']=='efx_all' and len(a['supply'])<=p['types']
                and sum(a['supply'])==a['n']+p['extra'])
        return (r['evidence']['answer'] is False
                and policy.check(policy.data(a,limit),r['evidence'],limit))
    require(set(r)=={'answer','evidence'} and type(r['evidence']) is list
            and len(r['evidence'])<=limit)
    entries = iter(r['evidence'])
    for a in cases(p,limit):
        e = next(entries,None)
        require(e and e['answer'] is True and policy.check(policy.data(a,limit),e,limit))
    return not list(entries)


def apply(p,r,values,supply,limit):
    """Construct a count allocation from the family proof, lifting the small policy."""
    require(verify(p,r,limit) and r['answer'])
    n = len(values)
    d = len(supply)
    k = p['extra']
    require(n and d and d<=p['types'] and all(nat(x) and x for x in supply)
            and sum(supply)==n+k and all(policy.vector(v,d) and min(v)>=0 for v in values))
    s = supply.copy()
    out = [[0]*d for _ in range(n)]
    live = list(range(n))
    m = sum(s)
    rows = [[(m+1)*x+1 for x in v] for v in values]
    if d==1:
        for j in range(m):
            out[j%n][0]+=1
        live.clear()
    top = max(1,cutoff(p))
    while len(live)>top:
        fav = {i:max((j for j in range(d) if s[j]),key=rows[i].__getitem__)
               for i in live}
        blocked = set()
        for size in range(2,k+1):
            for js in combinations_with_replacement([j for j in range(d) if s[j]],size):
                if any(js.count(j)>s[j] for j in set(js)):
                    continue
                users = [i for i in live if sum(rows[i][j] for j in js)>rows[i][fav[i]]]
                if len(users)<=k-size+2:
                    blocked.update(users)
        i = next(i for i in live if i not in blocked)
        live.remove(i)
        out[i][fav[i]] = 1
        s[fav[i]]-=1
    if len(live)==1:
        out[live[0]]=s
    elif live:
        types = [(x,j) for j,x in enumerate(s) if x]
        while len(types)<min(sum(s),p['types']):
            count,j = max(types)
            types.remove((count,j))
            types.extend([(1,j),(count-1,j)])
        types.sort(reverse=True)
        v = [[rows[i][j] for _,j in types] for i in live]
        for a,e in zip(cases(p,limit),r['evidence']):
            if a['n']==len(live) and a['supply']==[x for x,_ in types]:
                small = policy.apply(policy.data(a,limit),e,v,limit)['bundles']
                for i,b in zip(live,small):
                    for x,(_,j) in zip(b,types):
                        out[i][j]+=x
                break
    require(efx.verify(n,supply,values,out))
    return out
~~~

## market.py

~~~python
"""Exact additive EFX via assignment prices, ordinary quotas and replacements."""

from fractions import Fraction


class _Exhausted(Exception):
    pass


class _Budget:
    def __init__(self, limit):
        if type(limit) is not int or limit < 0:
            raise ValueError("limit must be a nonnegative integer")
        self.limit = limit
        self.used = 0

    def charge(self, amount):
        if amount > self.limit - self.used:
            raise _Exhausted
        self.used += amount


def _shape(values):
    if type(values) not in (list, tuple) or not values:
        raise ValueError("expected at least one agent")
    m = None
    for row in values:
        if type(row) not in (list, tuple) or (m is not None and len(row) != m):
            raise ValueError("expected a rectangular array")
        if any(type(v) is not int or v < 0 for v in row):
            raise ValueError("values must be nonnegative integers")
        m = len(row)
    return len(values), m


def _indices(goods, m):
    if type(goods) not in (list, tuple) or any(
            type(g) is not int or not 0 <= g < m for g in goods):
        raise ValueError("expected zero-based good indices")


def verify(values, result):
    """Verify partition and every deletion against the original input."""
    try:
        n, m = _shape(values)
        if type(result) is not dict or result.get("status") != "sat":
            return False
        bundles = result.get("bundles")
        if type(bundles) is not list or len(bundles) != n:
            return False
        seen = set()
        for bundle in bundles:
            _indices(bundle, m)
            for g in bundle:
                if g in seen:
                    return False
                seen.add(g)
        if len(seen) != m:
            return False
    except ValueError:
        return False
    for i, row in enumerate(values):
        own = sum(row[g] for g in bundles[i])
        for bundle in bundles:
            if bundle and sum(row[g] for g in bundle) - min(row[g] for g in bundle) > own:
                return False
    return True


def assignment_prices(bids):
    """Match h <= n nonnegative rational columns, padding with zero lots to n.

    Return the lot index per agent and exact prices per lot, normalized to
    minimum zero. A rectangular Hungarian search avoids processing dummy lots.
    """
    n = len(bids)
    if not n:
        raise ValueError("expected at least one agent")
    h = len(bids[0])
    if h > n or any(len(row) != h or any(
            type(v) not in (int, Fraction) or v < 0 for v in row) for row in bids):
        raise ValueError("expected n by h nonnegative rational bids with h <= n")
    # Minimize negative bids. Index zero is the augmenting search root.
    u, v = [0] * (h + 1), [0] * (n + 1)
    lot = [0] * (n + 1)
    for j in range(1, h + 1):
        lot[0] = j
        i = 0
        pred, slack, used = [0] * (n + 1), [None] * (n + 1), [False] * (n + 1)
        while lot[i]:
            used[i] = True
            a = lot[i]
            best = None
            for k in range(1, n + 1):
                if used[k]:
                    continue
                d = -bids[k - 1][a - 1] - u[a] - v[k]
                if slack[k] is None or d < slack[k]:
                    pred[k], slack[k] = i, d
                if best is None or slack[k] < slack[best]:
                    best = k
            step = slack[best]
            for k in range(n + 1):
                if used[k]:
                    u[lot[k]] += step
                    v[k] -= step
                else:
                    slack[k] -= step
            i = best
        while i:
            lot[i] = lot[pred[i]]
            i = pred[i]
    dummy = iter(range(h, n))
    match = [a - 1 if a else next(dummy) for a in lot[1:]]
    prices = [-x for x in u[1:]] + [0] * (n - h)
    shift = min(prices)
    return match, [p - shift for p in prices]


def integer_quotas(prices, supply):
    """Return a rational level, integer quotas and eligible lot indices."""
    n = len(prices)
    if (not n or any(type(p) not in (int, Fraction) or p < 0 for p in prices)
            or min(prices) or type(supply) is not int or supply < 0):
        raise ValueError("expected normalized rational prices and integer supply")
    residues = sorted((-p) % 1 for p in prices)
    offset = 0
    if n * residues[-1] > n - 1:
        # The wraparound gap is too small. Rotate after a large internal gap.
        offset = next((-b) % 1 for a, b in zip(residues, residues[1:])
                      if n * (b - a) >= 1)

    def quotas(k):
        return [max(0, (k + offset - p) // 1) for p in prices]

    lo, hi = 0, supply + 1
    while hi - lo > 1:
        mid = (hi + lo) // 2
        if sum(quotas(mid)) <= supply:
            lo = mid
        else:
            hi = mid
    level = lo + offset
    return level, quotas(lo), [j for j, p in enumerate(prices) if p <= level]


def _add_scaled(dst, src, factor):
    for k, v in src.items():
        value = dst.get(k, 0) + factor * v
        if value:
            dst[k] = value
        else:
            dst.pop(k, None)


def _direction(values, fractions, active, budget):
    # Eliminate each column-sum equation by pairing its first variable
    # with each other variable in that column. Directions are sparse.
    basis = {}
    first = {}
    for j, g in fractions:
        a = first.setdefault(g, j)
        if a == j:
            continue
        col = {(j, -1): 1, (a, -1): -1}
        move = {(j, g): 1, (a, g): -1}
        for k, sign in ((j, 1), (a, -1)):
            if k in active:
                budget.charge(len(values))
                for i, row in enumerate(values):
                    if row[g]:
                        col[k, i] = sign * row[g]
        while col:
            pivot = min(col)
            if pivot not in basis:
                basis[pivot] = col, move
                break
            prev, change = basis[pivot]
            budget.charge(len(prev) + len(change))
            factor = -Fraction(col[pivot], prev[pivot])
            _add_scaled(col, prev, factor)
            _add_scaled(move, change, factor)
        else:
            return move
    raise AssertionError("fractional constraints have no free direction")


def _round(values, goods, quotas, budget):
    n, size = len(values), len(goods)
    bins = [set() for _ in quotas]
    active = {j for j, q in enumerate(quotas) if q}
    if len(active) <= 1:
        if active:
            bins[active.pop()].update(goods)
        return bins
    budget.charge(len(active) * size)
    x = {(j, g): Fraction(quotas[j], size) for j in sorted(active) for g in goods}
    degree = [size if q else 0 for q in quotas]
    while x:
        budget.charge(len(x))
        active = {j for j in active if degree[j] > 2 * n + 1}
        move = _direction(values, x, active, budget)
        step = min(((1 if d > 0 else 0) - x[k]) / d for k, d in move.items())
        for (j, g), d in move.items():
            x[j, g] += step * d
            if x[j, g] in (0, 1):
                if x.pop((j, g)):
                    bins[j].add(g)
                degree[j] -= 1
    return bins


def _balanced(values, goods, quotas, budget):
    # Try consecutive blocks, then interleaved quotas for ordered inputs.
    # Both shortcuts must pass the exact simultaneous discrepancy bound.
    size, n = len(goods), len(values)
    budget.charge(n * (size + len(quotas)))
    bins, start = [], 0
    for q in quotas:
        bins.append(set(goods[start:start + q]))
        start += q
    if not size:
        return bins

    def certified():
        for row in values:
            vals = [row[g] for g in goods]
            total = sum(vals)
            error = size * n * (max(vals) - min(vals))
            if any(abs(size * sum(row[g] for g in part) - len(part) * total) > error
                   for part in bins):
                return False
        return True

    if certified():
        return bins
    budget.charge(n * (size + len(quotas)))
    sequence = sorted((Fraction(2 * k + 1, q), j)
                      for j, q in enumerate(quotas) for k in range(q))
    bins = [set() for _ in quotas]
    for (_, j), g in zip(sequence, goods):
        bins[j].add(g)
    return bins if certified() else _round(values, goods, quotas, budget)


def balanced_partition(values, goods, quotas):
    """Partition distinct goods into quota sizes with per-row error <= n times range."""
    n, m = _shape(values)
    _indices(goods, m)
    if (len(set(goods)) != len(goods) or len(quotas) != n
            or any(type(q) is not int or q < 0 for q in quotas)
            or sum(quotas) != len(goods)):
        raise ValueError("expected distinct goods and n quotas summing to their count")
    return [sorted(b) for b in _balanced(values, goods, quotas, _Unmetered())]


class _Unmetered:
    def charge(self, amount):
        pass


def _draft(values, order, forced=None, turn=None):
    n, m = len(order), len(values[0])
    full, extra = divmod(m, n)
    queue = order * full + order[n - extra:]
    # Sorted lists with lazy deletion give O(n m log m) comparisons overall.
    choices = [sorted(range(m), key=row.__getitem__) for row in values]
    bundles, taken = [[] for _ in order], set()
    for pos, i in enumerate(queue):
        if pos == turn and forced not in taken:
            g = forced
        else:
            while choices[i][-1] in taken:
                choices[i].pop()
            g = choices[i].pop()
        bundles[i].append(g)
        taken.add(g)
    return bundles


def _favorite(row, remaining, bases, lots, pool, allowance):
    """Find a best attainable base and the exchanges realizing its value."""
    by_value = row.__getitem__
    best = -1
    incoming = sorted(pool, key=by_value, reverse=True) if allowance else []
    for owner, j in remaining.items():
        part = bases[j]
        utility = sum(row[g] for g in lots[j]) + sum(row[g] for g in part)
        changes = []
        if allowance and part:
            outside = (g for g in incoming if g not in part)
            for old, new in zip(sorted(part, key=by_value), outside):
                if row[old] >= row[new]:
                    break
                changes.append((old, new))
                utility += row[new] - row[old]
                if len(changes) == allowance:
                    break
        if utility > best:
            best, choice, swaps = utility, owner, changes
    return choice, swaps


def _commit(values, match, lots, eligible, bases, reserve, common, budget):
    """Rotate provisional ownership. Only the leaving participant swaps goods."""
    labels = match.copy()
    available = set(eligible)
    remaining = {i: j for i, j in enumerate(labels) if j in available}
    origin = {g: part for part in bases + [reserve] for g in part}
    spare, changes = len(reserve), 0
    steps = len(remaining) - spare if spare else 0
    # The pool is fixed throughout one walk. Only a committed bundle leaves.
    for u in range(steps, 0, -1):
        budget.charge(len(origin) + len(remaining))
        cap = 0 if common else 1 << min(u - 1, len(origin).bit_length())
        path, arrows, exchanges = [], {}, {}
        i = next(iter(remaining))
        while i not in arrows:
            budget.charge(len(origin) + sum(1 + len(lots[j]) for j in remaining.values()))
            path.append(i)
            arrows[i], exchanges[i] = _favorite(
                values[i], remaining, bases, lots, origin, cap)
            i = arrows[i]
        cycle = path[path.index(i):]
        remaining.update({a: remaining[arrows[a]] for a in cycle})
        j = labels[i] = remaining.pop(i)
        committed = bases[j]
        for old, new in exchanges[i]:
            other = origin[new]
            other.remove(new)
            other.add(old)
            committed.remove(old)
            committed.add(new)
            origin[old] = other
            # new leaves the pool with this base just below.
            changes += 1
        for g in committed:
            del origin[g]
    for i, j in remaining.items():
        labels[i] = j
    for j, g in zip(remaining.values(), sorted(reserve)):
        bases[j].add(g)
    bundles = [sorted(lots[j] + list(bases[j])) for j in labels]
    return bundles, changes


def _market(values, goods, lots, totals, budget):
    n, r, h = len(values), len(goods), len(lots)
    budget.charge(n * h * h)
    bids = [[Fraction(r * sum(row[g] for g in lot), total) for lot in lots]
            for row, total in zip(values, totals)]
    match, prices = assignment_prices(bids)
    _, quotas, eligible = integer_quotas(prices, r)
    lots = lots + [[] for _ in range(n - h)]
    t = r - sum(quotas)
    common = False
    reserve = set()
    if t:
        # A common bottom t-set, if one exists, minimizes the sum of values
        # over all rows. Ties across the boundary then agree in every row.
        ordered = sorted(goods, key=lambda g: sum(row[g] for row in values))
        reserve = set(ordered[:t])
        outside = ordered[t:] + [g for lot in lots for g in lot]
        common = all(max(row[g] for g in reserve) <= min(row[g] for g in outside)
                     for row in values)
    pool = [g for g in goods if g not in reserve]
    bases = _balanced(values, pool, quotas, budget)
    bundles, changes = _commit(values, match, lots, eligible, bases, reserve, common, budget)
    return {
        "status": "sat", "bundles": bundles,
        "route": "quotas" if not t else ("bottom" if common else "replacements"),
        "matching": match, "quotas": quotas, "eligible": eligible,
        "reserve": t, "swaps": changes,
    }


def _attempt(values, special, lots, budget):
    n, m = len(values), len(values[0])
    budget.charge(n * (m + 1))
    order = list(range(n))
    if n == 1:
        return {"status": "sat", "bundles": [list(range(m))], "route": "single"}
    if m <= n:
        return {"status": "sat", "bundles": [[i] if i < m else [] for i in order],
                "route": "singletons"}
    chosen = set(special)
    goods = [g for g in range(m) if g not in chosen]
    if not special:
        return {"status": "sat", "route": "draft", "bundles": _draft(values, order)}
    if not goods:
        return None
    if len(special) == 1:
        x = special[0]
        if all(row[x] <= 2 * min(row[g] for g in goods) for row in values):
            first = next((i for i, row in enumerate(values)
                          if row[x] >= max(row[g] for g in goods)), None)
            if first is not None:
                order.remove(first)
                order.insert(0, first)
                turn = 0
            else:
                turn = m - (m % n or n)
            return {"status": "sat", "route": "draft",
                    "bundles": _draft(values, order, x, turn)}
    if lots is None:
        lots = [[g] for g in special[:n - 1]]
        if len(special) >= n:
            lots.append(list(special[n - 1:]))
    totals = [sum(row[g] for g in goods) for row in values]
    if not min(totals):
        return None
    # Try the common-bottom theorem on unmodified rows when exceptional goods
    # are at least as valuable as each ordinary minimum.
    raised = [list(row) for row in values]
    above_min = True
    for row in raised:
        maximum = max(row[g] for g in goods)
        above_min &= min(row[g] for g in special) >= min(row[g] for g in goods)
        for g in special:
            row[g] = max(maximum, row[g])
    if above_min:
        result = _market(values, goods, lots, totals, budget)
        if all(a == list(b) for a, b in zip(raised, values)) or verify(values, result):
            return result
    # The working profile may raise an agent's low bids. The final verifier
    # always uses her original values, including zero-valued deletions.
    return _market(raised, goods, lots, totals, budget)


def _solve(values, special, lots, limit):
    budget = _Budget(limit)
    try:
        result = _attempt(values, special, lots, budget)
    except _Exhausted:
        return {"status": "unknown", "reason": "limit", "limit": limit, "used": budget.used}
    if result is None:
        return {"status": "unknown", "reason": "no positive ordinary mean in some row"}
    if not verify(values, result):
        return {"status": "unknown", "reason": "candidate failed EFX verification"}
    return result


def solve(values, special, *, limit=100000):
    """Try a complete EFX allocation for a sorted list of exceptional goods."""
    _, m = _shape(values)
    _indices(special, m)
    if list(special) != sorted(set(special)):
        raise ValueError("special must be sorted without duplicates")
    return _solve(values, special, None, limit)


def solve_lots(values, lots, *, limit=100000):
    """Specify at most n disjoint exceptional lots. Empty lots may be omitted."""
    n, m = _shape(values)
    if type(lots) not in (list, tuple) or len(lots) > n:
        raise ValueError("expected at most n lots")
    for lot in lots:
        _indices(lot, m)
    special = [g for lot in lots for g in lot]
    if len(set(special)) != len(special):
        raise ValueError("lots must contain distinct goods")
    return _solve(values, special, [list(lot) for lot in lots if lot], limit)
~~~

## packing.py

~~~python
"""Count-preserving reductions from CNF to sparse graph thresholds."""
from collections import Counter
from itertools import combinations


def require(condition):
    if not condition:
        raise ValueError("invalid instance or witness")


def check(cnf, bits):
    n, clauses = cnf
    require(isinstance(bits, (list, tuple)) and len(bits) == n)
    require(all(type(b) in (bool, int) and b in (0, 1) for b in bits))
    out = tuple(map(bool, bits))
    require(all(any(out[abs(x)-1] == (x > 0) for x in row) for row in clauses))
    return out


def narrow_size(n, widths):
    hist = Counter()
    for w, count in widths.items():
        extra = max(0, w-3) * count
        n += extra
        hist[2] += 2 * extra
        hist[3] += extra
        hist[min(3, w)] += count
    return n, hist


class Narrow:
    """Introduce only functional OR gates. Clauses have width at most three."""
    def __init__(self, cnf):
        self.source = cnf
        n, rows = cnf
        self.gates = []
        result = []
        for row in rows:
            if len(row) <= 3:
                result.append(row)
                continue
            x = row[0]
            for y in row[1:-2]:
                n += 1
                self.gates.append((x, y))
                result.extend(((-x, n), (-y, n), (x, y, -n)))
                x = n
            result.append((x, *row[-2:]))
        self.cnf = n, tuple(result)

    def encode(self, bits):
        out = list(check(self.source, bits))
        for gate in self.gates:
            out.append(any(out[abs(x)-1] == (x > 0) for x in gate))
        return tuple(out)

    def decode(self, bits):
        return check(self.source, check(self.cnf, bits)[:self.source[0]])


def size(n, widths):
    if widths.get(0, 0):
        return 3, 3, 2
    n, hist = narrow_size(n, widths)
    length = sum(w*c for w, c in hist.items())
    pairs = 2*n + length
    internal = sum(c*w*(w-1)//2 for w, c in hist.items())
    return 2*pairs + length, 2*pairs + 2*internal + length, pairs + sum(hist.values())


class Packing:
    """Each clause chooses its first true position in a maximum-size packing."""
    def __init__(self, cnf):
        if any(not row for row in cnf[1]):
            self.graph = (3, ((0,1), (0,2), (1,2)))
            self.threshold = 2
            self.narrow = None
            return
        self.narrow = Narrow(cnf)
        n, rows = self.narrow.cnf
        # Each Boolean pair is (false, true). Two base pairs ensure simple cycles.
        edges = []
        last = [4*i + 2 for i in range(n)]
        for i in range(n):
            a = 4*i
            edges.extend(((a,a+1), (a+1,a+2), (a+2,a+3)))
        offset = 4*n
        for row in rows:
            choices = range(offset, offset+len(row))
            edges.extend(combinations(choices, 2))
            offset += len(row)
            for j, x in enumerate(row):
                i = abs(x)-1
                edges.extend(((last[i]+1, offset), (offset, offset+1)))
                last[i] = offset
                # Choosing j requires this literal true. Any later choice requires false.
                edges.append((choices[j], offset + int(x < 0)))
                edges.extend((later, offset + int(x > 0)) for later in choices[j+1:])
                offset += 2
        edges.extend((4*i, end+1) for i, end in enumerate(last))
        self.graph = offset, tuple(edges)
        self.threshold = (offset-4*n)//3 + 2*n + len(rows)

    def encode(self, bits):
        require(self.narrow is not None)
        bits = self.narrow.encode(bits)
        chosen = []
        for i, b in enumerate(bits):
            chosen.extend((4*i+b, 4*i+2+b))
        offset = 4*len(bits)
        for row in self.narrow.cnf[1]:
            j = next(i for i,x in enumerate(row) if bits[abs(x)-1] == (x>0))
            chosen.append(offset+j)
            offset += len(row)
            for x in row:
                chosen.append(offset+bits[abs(x)-1])
                offset += 2
        return tuple(chosen)

    def decode(self, vertices):
        order, edges = self.graph
        require(isinstance(vertices, (tuple, list)) and
                all(type(i) is int and 0 <= i < order for i in vertices))
        chosen = set(vertices)
        require(len(chosen) == len(vertices) == self.threshold)
        require(all(u not in chosen or v not in chosen for u,v in edges))
        return self.narrow.decode(tuple(4*i+1 in chosen for i in range(self.narrow.cnf[0])))
~~~

## policy.py

~~~python
"""Universal matching with shared or independent linear parameters."""
from math import gcd
import cones
import efx


class Exhausted(Exception):
    pass


def require(b):
    if not b:
        raise ValueError("invalid problem or certificate")


def nat(x):
    return type(x) is int and x >= 0


def seq(x):
    return type(x) in (tuple, list)


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def neg(row):
    return tuple(-x for x in row)


def normalized(row):
    g = gcd(*row) or 1
    return tuple(v//g for v in row)


def vector(a,d):
    return seq(a) and len(a)==d and all(type(x) is int for x in a)


def data(p,limit=100000):
    """Build (n, dimension, parameter indices, patterns) from a public problem."""
    require(type(p) is dict and nat(limit))
    kind = p.get('kind')
    n = p.get('n')
    require(nat(n) and n)
    if kind in ('efx_all','chores_all','envy_all'):
        require(set(p) == {'kind','n','supply'})
        s = p['supply']
        require(type(s) is list and s and all(nat(x) and x for x in s))
        d = len(s)
        if n*n*d > limit:
            raise Exhausted('dimensions')
        z = efx.build(n,s,limit=limit)
        if z['status']!='ok':
            raise Exhausted('pattern limit')
        patterns = []
        for e in z['patterns']:
            tests = tuple(tuple(map(tuple,j)) for j in e['tests'])
            if kind!='efx_all':
                bundles = e['bundles']
                def comparisons(own):
                    for other in bundles:
                        if kind=='envy_all':
                            yield tuple(x-y for x,y in zip(own,other))
                        else:
                            for t,c in enumerate(own):
                                if c:
                                    yield tuple(y-x+(h==t) for h,(x,y)
                                                in enumerate(zip(own,other)))
                tests = tuple(tuple(sorted({normalized(a) for a in comparisons(row)
                                            if min(a)<0})) for row in bundles)
            patterns.append((e['bundles'],(tests,)*n))
        return n,d,tuple(range(n)),patterns
    require(kind=='linear_menu' and set(p)=={'kind','n','dim','groups','patterns'})
    d = p['dim']
    groups = p['groups']
    require(nat(d) and d and type(groups) is list and len(groups)==n
            and all(nat(x) and x<n for x in groups)
            and set(groups)==set(range(max(groups)+1)))
    require(type(p['patterns']) is list)
    size = n*d + n*n*len(p['patterns'])
    if size > limit:
        raise Exhausted('dimensions')
    patterns = []
    for table in p['patterns']:
        require(type(table) is list and len(table)==n)
        matrix = []
        for row in table:
            require(type(row) is list and len(row)==n)
            slots = []
            for slot in row:
                require(type(slot) is list)
                size += d*len(slot)
                if size>limit:
                    raise Exhausted('comparisons')
                require(all(vector(a,d) for a in slot))
                slots.append(tuple(sorted({normalized(a) for a in slot if min(a)<0})))
            matrix.append(tuple(slots))
        patterns.append((None,tuple(matrix)))
    return n,d,tuple(groups),patterns


def allowed(table,groups,points):
    return [[j for j,slot in enumerate(row)
             if all(dot(points[groups[i]],a)>=0 for a in slot)]
            for i,row in enumerate(table)]


def obligations(table,groups,perm):
    return sorted({(groups[i],a) for i,j in enumerate(perm)
                   for a in table[i][j] if min(a)<0})


def hall_ok(adj, agents):
    return (type(agents) is list and all(nat(i) and i<len(adj) for i in agents)
            and len(set(agents))==len(agents)
            and len({j for i in agents for j in adj[i]}) < len(agents))


def counter_ok(model,c):
    n,d,groups,patterns = model
    require(type(c) is dict and set(c)=={'points','hall'})
    x = c['points']
    require(type(x) is list and len(x)==max(groups)+1 and
            all(vector(v,d) and min(v)>0 for v in x))
    require(type(c['hall']) is list and len(c['hall'])==len(patterns))
    return all(hall_ok(allowed(table,groups,x),h)
               for (_,table),h in zip(patterns,c['hall']))


def exchangeable(model):
    n,_,groups,patterns = model
    return (groups==tuple(range(n)) and
            all(all(row==table[0] for row in table) for _,table in patterns))


def search(model,limit=100000):
    """Split only on unresolved tests of a matching at the current sample."""
    n,d,groups,patterns = model
    states = [() for _ in range(max(groups)+1)]
    memo = {}
    fuel = limit
    symmetric = exchangeable(model)

    def charge():
        nonlocal fuel
        if fuel<=0:
            raise Exhausted('search limit')
        fuel -= 1

    def oracle(rows):
        if rows not in memo:
            charge()
            res = cones.solve(rows,d,limit=limit)
            if res['status']=='unknown':
                raise Exhausted('cone limit')
            if not cones.verify(rows,d,res):
                raise ArithmeticError('invalid cone proof')
            memo[rows] = res
        return memo[rows]

    class Lost(Exception):
        pass

    def visit():
        charge()
        samples = [oracle(rows)['point'] for rows in states]
        blockers, best = [], None
        for k,(_,table) in enumerate(patterns):
            charge()
            options = allowed(table,groups,samples)
            hit = efx.match(options)
            if 'assignment' not in hit:
                blockers.append(hit['hall'])
                continue
            sure = [[j for j in choices if all(
                a in states[groups[i]] or
                oracle(states[groups[i]]+(neg(a),))['status']=='unsat'
                for a in table[i][j])] for i,choices in enumerate(options)]
            robust = efx.match(sure)
            perm = robust.get('assignment',hit['assignment'])
            tests = [(i,a) for i,a in obligations(table,groups,perm)
                     if a not in states[i]]
            if 'assignment' in robust:
                best = tests,k,perm
                break
            if best is None or len(tests) < len(best[0]):
                best = tests,k,perm
            if not tests:
                break
        if best is None:
            raise Lost(dict(points=samples,hall=blockers))
        tests,k,perm = best
        proofs = []
        for i,a in tests:
            m = states[i]
            contra = oracle(m+(neg(a),))
            if contra['status']=='unsat':
                proofs.append(contra['weights'])
                continue
            # The sample can be exactly on a cut in an open cone.
            if oracle(m+(a,))['status']=='unsat':
                raise ArithmeticError('impossible split')
            block = [j for j,s in enumerate(states) if s==m] if symmetric else [i]
            children = []
            for count in range(len(block)+1):
                for pos,j in enumerate(block):
                    states[j] = m+((a if pos<count else neg(a)),)
                children.append(visit())
            for j in block:
                states[j] = m
            return dict(block=block,cut=list(a),children=children)
        return dict(pattern=k,assignment=perm,proofs=proofs)

    try:
        return {'answer':True,'proof':visit()}
    except Lost as bad:
        return {'answer':False,'proof':bad.args[0]}


def check(model,result,limit=100000):
    """Replay uses dot products and permutations, no matching or LP search."""
    n,d,groups,patterns = model
    require(type(result) is dict and set(result)=={'answer','proof'})
    if result['answer'] is False:
        return counter_ok(model,result['proof'])
    require(result['answer'] is True)
    states = [() for _ in range(max(groups)+1)]
    fuel = limit
    symmetric = exchangeable(model)

    def visit(t):
        nonlocal fuel
        require(fuel>0 and type(t) is dict)
        fuel -= 1
        if 'cut' in t:
            require(set(t)=={'block','cut','children'})
            block,a,ch = t['block'],t['cut'],t['children']
            require(type(block) is list and block and vector(a,d) and any(a)
                    and all(nat(i) and i<len(states) for i in block)
                    and len(set(block))==len(block) and (len(block)==1 or symmetric)
                    and type(ch) is list and len(ch)==len(block)+1)
            m = states[block[0]]
            require(all(states[i]==m for i in block))
            for count,child in enumerate(ch):
                for pos,j in enumerate(block):
                    states[j] = m+((tuple(a) if pos<count else neg(a)),)
                visit(child)
            for j in block:
                states[j] = m
            return
        require(set(t)=={'pattern','assignment','proofs'})
        k,perm = t['pattern'],t['assignment']
        require(nat(k) and k<len(patterns) and type(perm) is list
                and all(nat(j) for j in perm) and sorted(perm)==list(range(n)))
        tests = [(i,a) for i,a in obligations(patterns[k][1],groups,perm)
                 if a not in states[i]]
        require(type(t['proofs']) is list and len(t['proofs'])==len(tests))
        for (i,a),w in zip(tests,t['proofs']):
            require(cones.verify(states[i]+(neg(a),),d,dict(status='unsat',weights=w)))
    visit(result['proof'])
    return True


def apply(model,result,points,limit=100000):
    """Select a verified witness even at a tie or a zero parameter."""
    require(check(model,result,limit) and result['answer'])
    n,d,groups,patterns = model
    require(seq(points) and len(points)==max(groups)+1
            and all(vector(v,d) and min(v)>=0 for v in points))
    t = result['proof']
    order = list(range(len(points)))
    while 'cut' in t:
        a,block = t['cut'],t['block']
        tie = next(x for x in a if x)
        signs = [(dot(a,points[order[i]]) or tie)>0 for i in block]
        items = [order[j] for flag in (True,False)
                 for j,sign in zip(block,signs) if sign==flag]
        for j,original in zip(block,items):
            order[j]=original
        t = t['children'][sum(signs)]
    k,perm = t['pattern'],t['assignment']
    if order!=list(range(len(points))):
        perm = [j for _,j in sorted(zip(order,perm))]
    bundles,table = patterns[k]
    adj = allowed(table,groups,points)
    require(all(j in adj[i] for i,j in enumerate(perm)))
    out = {'pattern':k,'assignment':perm}
    if bundles is not None:
        out['bundles'] = [bundles[j] for j in perm]
    return out
~~~

## population.py

~~~python
"""Unbounded typed EFX with a finite catalog, via quantified arithmetic."""

from math import gcd

import cones
import efx
import policy


def _require(ok):
    if not ok:
        raise ValueError("invalid population input or play")


def shape(p):
    """Validate an EFX population problem and return catalog size and dimension."""
    _require(type(p) is dict and set(p) == {"kind", "catalog", "rules"}
             and type(p["kind"]) is str and p["kind"] == "efx_population")
    rows = p["catalog"]
    _require(type(rows) is list and rows and type(rows[0]) is list and rows[0])
    d = len(rows[0])
    _require(all(type(row) is list and len(row) == d and all(map(policy.nat, row))
                 for row in rows))
    _require(len(set(map(tuple, rows))) == len(rows))
    _require(type(p["rules"]) is list)
    for rule in p["rules"]:
        _require(type(rule) is list and len(rule) == 3)
        coeff, op, rhs = rule
        _require(type(coeff) is list and policy.vector(coeff, d+1)
                 and type(op) is str and op in ("<=", "=", ">=") and type(rhs) is int)
    return len(rows), d


def _cuts(rows, charge):
    cuts = set()
    for own in rows:
        for other in rows:
            charge(len(own))
            for t, count in enumerate(other):
                if not count:
                    continue
                charge(len(own))
                a = tuple(x-y+(s == t) for s, (x, y) in enumerate(zip(own, other)))
                if min(a) < 0 < max(a):
                    a = policy.normalized(a)
                    cuts.add(max(a, policy.neg(a)))
    return [list(a) for a in sorted(cuts)]


def _cells(cuts, d, charge, limit):
    cells = [((), [1]*d)]
    for a in cuts:
        children = []
        for rows, _ in cells:
            for direction in (tuple(a), policy.neg(a)):
                trial = rows + (direction,)
                charge(d*len(trial))
                result = cones.solve(trial, d, limit=limit)
                if result["status"] == "unknown":
                    raise policy.Exhausted("population cone")
                if not cones.verify(trial, d, result):
                    raise ArithmeticError("invalid population cone result")
                if result["status"] == "sat":
                    children.append((trial, result["point"]))
        cells = children
    return [point for _, point in cells]


def _edge(v, own, other):
    score = policy.dot(v, own)
    total = policy.dot(v, other)
    return all(not c or score >= total-x for c, x in zip(other, v))


def _possible(indices, constraints):
    # Substitute y_j = 1 + z_j on the proposed support, with z_j >= 0.
    for coeff, op, rhs in constraints:
        a = [coeff[j] for j in indices]
        b = rhs - sum(a)
        if ((op != ">=" and b < 0 and min(a) >= 0) or
                (op != "<=" and b > 0 and max(a) <= 0)):
            return False
        if op == "=" and any(a) and b % gcd(*a):
            return False
    return True


def compile_game(p, limit=100000):
    """Return an arithmetic sentence and the cell data for lifting strategies."""
    k, d = shape(p)
    _require(policy.nat(limit))
    left = limit

    def charge(n):
        nonlocal left
        left -= n
        if left < 0:
            raise policy.Exhausted("population compilation")

    charge(k*d + len(p["rules"])*(k+1)*(d+1))
    if k > limit.bit_length():
        raise policy.Exhausted("population supports")
    charge((1 << k)-1)
    catalog = p["catalog"]
    cuts = _cuts(catalog, charge)
    points = _cells(cuts, d, charge, limit)
    charge(len(points)*len(p["rules"]))
    charge(len(points)*k*k*d)
    # blockers[j][t] is a bit mask of rows that prevent type t owning j.
    blockers = [[sum(1 << h for h, other in enumerate(catalog)
                     if not _edge(v, own, other)) for v in points]
                for own in catalog]
    cells = [f"c{i}" for i in range(len(points))]
    stock = [f"s{i}" for i in range(d)]
    y = [f"y{j}" for j in range(k)]
    prefix = ([["forall", x] for x in cells + stock]
              + [["exists", x] for x in y])
    domain = ["and", [">=", dict.fromkeys(cells, 1), 1]]
    domain.extend([">=", {x: 1}, 0] for x in cells + stock)
    constraints = []
    for coeff, op, rhs in p["rules"]:
        a = dict.fromkeys(cells, coeff[0]) | dict(zip(stock, coeff[1:]))
        domain.append([op, {x: v for x, v in a.items() if v}, rhs])
        b = [coeff[0]+policy.dot(coeff[1:], row) for row in catalog]
        constraints.append((b, op, rhs))
    balance = ["and", ["=", dict.fromkeys(cells, -1) | dict.fromkeys(y, 1), 0]]
    for t, s in enumerate(stock):
        balance.append(["=", {s: -1} | {y[j]: row[t] for j, row in enumerate(catalog)
                                         if row[t]}, 0])

    branches = []
    all_cells = (1 << len(points))-1
    for mask in range(1, 1 << k):
        charge(k*(1+len(constraints)))
        indices = [j for j in range(k) if mask >> j & 1]
        if not _possible(indices, constraints):
            continue
        charge(len(indices)*len(points))
        neighbors = {j: sum(1 << t for t, bad in enumerate(blockers[j])
                            if not bad & mask) for j in indices}
        if not all(neighbors.values()):
            continue
        branch = ["and"]
        for j, var in enumerate(y):
            branch.append([">=", {var: 1}, 1] if mask >> j & 1 else ["=", {var: 1}, 0])
        # Enumerate all nonempty slot-type subsets. Equal neighborhoods
        # only need the inequality for the union of the corresponding sets.
        widest = {}
        subset = mask
        while subset:
            charge(len(indices))
            agents = 0
            for j in indices:
                if subset >> j & 1:
                    agents |= neighbors[j]
            if agents != all_cells:
                widest[agents] = widest.get(agents, 0) | subset
            subset = (subset-1) & mask
        for agents, subset in widest.items():
            charge(k+len(points))
            a = {var: 1 for j, var in enumerate(y) if subset >> j & 1}
            a.update({var: -1 for t, var in enumerate(cells) if agents >> t & 1})
            branch.append(["<=", a, 0])
        branches.append(branch)

    formula = ["or", ["not", domain], ["and", balance, ["or", *branches]]]
    sentence = dict(kind="arithmetic", prefix=prefix, formula=formula)
    return dict(sentence=sentence, points=points, cuts=cuts, supports=len(branches))


def _extend(sentence, history, count):
    import arithmetic
    for _ in range(count):
        x = arithmetic.move(sentence, history)
        _require(policy.nat(x))
        history.append(x)


def _signs(v, cuts):
    return tuple((policy.dot(v, a) or next(x for x in a if x)) > 0 for a in cuts)


def recover(p, game, values, supply):
    """Lift a winning existential play to checked bundles in original agent order."""
    k, d = shape(p)
    _require(type(supply) is list and len(supply) == d and all(map(policy.nat, supply)))
    _require(type(values) is list and values and all(
        type(v) is list and len(v) == d and all(map(policy.nat, v)) for v in values))
    n = len(values)
    for coeff, op, rhs in p["rules"]:
        lhs = policy.dot(coeff, [n]+supply)
        _require({"<=": lhs <= rhs, "=": lhs == rhs, ">=": lhs >= rhs}[op])
    signs = {_signs(v, game["cuts"]): i for i, v in enumerate(game["points"])}
    counts = [0]*len(game["points"])
    for v in values:
        counts[signs[_signs(v, game["cuts"])]] += 1
    play = counts + supply
    _extend(game["sentence"], play, k)
    multiplicities = play[-k:]
    _require(sum(multiplicities) == n)
    active = [b for b, m in zip(p["catalog"], multiplicities) if m]
    slots = [b for b, m in zip(p["catalog"], multiplicities) for _ in range(m)]
    adj = [[j for j, b in enumerate(slots) if all(_edge(v, b, z) for z in active)]
           for v in values]
    result = efx.match(adj)
    _require("assignment" in result)
    out = [slots[j].copy() for j in result["assignment"]]
    used = [i for i, x in enumerate(supply) if x]
    _require([sum(c) for c in zip(*out)] == supply)
    # The stand-alone checker assumes strictly positive stocks. Remove
    # absent types only after confirming that no copy was allocated.
    def project(rows):
        return [[r[i] for i in used] for r in rows]
    _require(efx.verify(n, [supply[i] for i in used], project(values), project(out)))
    return out


def refutation(game):
    """Recover a losing population as cell counts, representatives and stocks."""
    import arithmetic
    points = game["points"]
    sentence = game["sentence"]
    history = []
    _extend(sentence, history, len(points)+len(points[0]))
    # Independently check that this particular play defeats all responses.
    names = [x for _, x in sentence["prefix"]]
    fixed = [["=", {x: 1}, b] for x, b in zip(names, history)]
    replay = dict(kind="arithmetic", prefix=[["exists", x] for x in names],
                  formula=["and", *fixed, sentence["formula"]])
    answer = arithmetic.solve(replay)
    if not arithmetic.verify(replay, answer) or answer["answer"]:
        raise ArithmeticError("invalid population refutation")
    counts = history[:len(points)]
    return dict(n=sum(counts), counts=counts, points=points, supply=history[len(points):])
~~~

## route_engine.py

~~~python
"""Install finite reductions in an existing Universal Engine process."""
import sys

import engine
import routes


def unpack(atom):
    if atom["kind"] != "reduction":
        return atom, None
    routes.require(set(atom) <= {"kind","problem","limit"})
    routes.require("limit" not in atom or routes.natural(atom["limit"]))
    return atom["problem"], atom.get("limit")


def bounds(atom):
    p, limit = unpack(atom)
    quotes = routes.plan(p)
    selected = "gf2" if "gf2" in quotes else "sat"
    routes.require(limit is None or quotes[selected]["records"] <= limit)
    return dict(law="finite reduction", selected=selected, routes=quotes)


def recognizes(atom):
    try:
        bounds(atom)
        return True
    except (ValueError, KeyError, TypeError, IndexError, ArithmeticError, AttributeError):
        return False


def solve(atom):
    if not recognizes(atom):
        return None
    return routes.solve(*unpack(atom))


def verify(atom, result):
    if not recognizes(atom):
        return False
    p, limit = unpack(atom)
    return routes.verify(p, result, limit)


def register():
    module = sys.modules[__name__]
    kinds = ("reduction","cnf","exact_cover","set_cover","set_packing",
             *routes.boolean.KINDS, *routes.finite.KINDS)
    for kind in kinds:
        if kind != "graphs":
            if kind == "reduction" and engine.MODULES.get(kind, module) is not module:
                raise ValueError("the reduction adapter is already registered")
            engine.MODULES.setdefault(kind, module)


register()
if __name__ == "__main__":
    raise SystemExit(engine.main())
~~~

## routes.py

~~~python
"""Plan, build and check reductions for finite feasibility problems."""
import argparse
import json
from dataclasses import dataclass
from pathlib import Path

import boolean
import color
import finite
import packing
import solvers
from packing import require


def natural(n):
    return type(n) is int and n >= 0


def catalyst(p):
    require(set(p) <= {"kind", "task", "vertices", "budget", "edges", "inverted", "order"})
    n, b = p["vertices"], p["budget"]
    require(natural(n) and natural(b) and b > 0 and type(p["edges"]) is list)

    def indices(row):
        require(type(row) is list and all(natural(i) and i < n for i in row))
        require(len(row) == len(set(row)))
        return row

    if "order" in p:
        require(len(indices(p["order"])) == n)
    constraints = []
    for edge in p["edges"]:
        require(indices(edge))
        constraints.append(["clause", [i+1 for i in edge]])
    if "inverted" in p:
        allowed = set(indices(p["inverted"]))
        constraints.extend(["clause", [-i-1]] for i in range(n) if i not in allowed)
    constraints.append(["card", list(range(1,n+1)), "<=", b.bit_length()-1])
    return dict(kind="boolean", n=n, constraints=constraints)


def normalize(p):
    require(type(p) is dict)
    kind = p["kind"]
    if kind == "graphs" and p.get("task") == "catalyst":
        p = catalyst(p)
    elif kind == "cnf":
        require(set(p) == {"kind", "n", "clauses"} and type(p["clauses"]) in (list, tuple))
        p = dict(kind="boolean", n=p["n"], constraints=[["clause", c] for c in p["clauses"]])
    elif kind in ("exact_cover", "set_cover", "set_packing"):
        extra = set() if kind == "exact_cover" else {"k"}
        require(set(p) == {"kind", "n", "sets"} | extra and natural(p["n"]))
        require(type(p["sets"]) is list)
        incidences = [[] for _ in range(p["n"])]
        for j, row in enumerate(p["sets"], 1):
            require(type(row) is list and all(natural(i) and i < p["n"] for i in row))
            require(len(set(row)) == len(row))
            for i in row:
                incidences[i].append(j)
        n = len(p["sets"])
        op = {"exact_cover":"=", "set_cover":">=", "set_packing":"<="}[kind]
        constraints = [["card", row, op, 1] for row in incidences]
        if extra:
            require(natural(p["k"]))
            constraints.append(["card", list(range(1,n+1)),
                                "<=" if kind == "set_cover" else ">=", p["k"]])
        p = dict(kind="boolean", n=n, constraints=constraints)
    mod = boolean if p["kind"] in boolean.KINDS else finite
    require(p["kind"] in mod.KINDS)
    return mod, p


def dimensions(n, widths):
    return dict(variables=n, clauses=sum(widths.values()),
                literals=sum(w*c for w,c in widths.items()))


def palette(p):
    """Direct route for lists over the three labeled colors."""
    if p["kind"] != "list_coloring" or any(x > 2 for row in p["lists"] for x in row):
        return None
    pairs = {tuple(sorted(e)) for e in p["edges"]}
    if any(i == j for i,j in pairs):
        return 4, 6
    return 3+len(p["lists"]), 3+len(pairs)+sum(3-len(row) for row in p["lists"])


def direct_color(p):
    lists = tuple(frozenset(row) for row in p["lists"])
    edges = {(0,1),(1,2),(0,2)}
    for i,j in p["edges"]:
        if i == j:
            def impossible(_):
                raise ValueError("self-loop")
            return Reduction(dict(kind="3color", n=4,
                                  edges=tuple((u,v) for v in range(4) for u in range(v))),
                             impossible, impossible)
        edges.add((3+min(i,j),3+max(i,j)))
    for i,row in enumerate(lists):
        edges.update((x,3+i) for x in range(3) if x not in row)
    order = 3+len(lists)

    def decode(colors):
        require(type(colors) in (tuple,list) and len(colors)==order)
        require(all(natural(c) and c<3 for c in colors))
        require(all(colors[u]!=colors[v] for u,v in edges))
        return tuple(colors[:3].index(c) for c in colors[3:])

    def encode(values):
        require(type(values) in (tuple,list))
        colors = (0,1,2,*values)
        decode(colors)
        return colors
    return Reduction(dict(kind="3color", n=order, edges=tuple(sorted(edges))), encode, decode)


def plan(problem):
    mod, p = normalize(problem)
    n, clauses, literals = mod.estimate(p)
    hist = mod.widths(p)
    require(dimensions(n, hist) == dict(variables=n, clauses=clauses, literals=literals))
    v, e = color.estimate_widths(n, hist)
    a, b, k = packing.size(n, hist)
    options = {}

    def add(name, data, **notes):
        options[name] = dict(records=sum(data.values()), size=data, **notes)

    add("sat", dimensions(n, hist), algorithm="2sat" if not any(
        w > 2 and count for w,count in hist.items()) else "dpll")
    add("3sat", dimensions(*packing.narrow_size(n, hist)))
    add("3color", dict(vertices=v, edges=e), edge_upper_bound=True, count_factor=None)
    v, e = color.counted_size(n, hist)
    add("3color_count", dict(vertices=v, edges=e), edge_upper_bound=True, count_factor=6)
    direct = palette(p)
    if direct is not None:
        for name in ("3color","3color_count"):
            add(name, dict(vertices=direct[0], edges=direct[1]), count_factor=6, direct=True)
    add("independent_set", dict(vertices=a, edges=b), minimum=k)
    add("vertex_cover", dict(vertices=a, edges=b), maximum=a-k)
    if p["kind"] == "parity":
        _, rows = solvers.linear_system(p)
        add("gf2", dict(variables=p["n"], equations=len(rows),
                        coefficients=sum(len(xs) for xs,_ in rows)))
    return options


def choose(problem, prices, limit=None, preserve_count=False):
    """Cheapest eligible target given (setup cost, price per record) pairs."""
    options = plan(problem)
    require(type(prices) is dict and prices and (limit is None or natural(limit)))
    require(type(preserve_count) is bool)
    offers = []
    for name, price in prices.items():
        require(name in {"gf2","sat","3sat","3color","3color_count","independent_set","vertex_cover"})
        require(type(price) in (tuple,list) and len(price)==2 and all(map(natural,price)))
        if name not in options or (preserve_count and options[name].get("count_factor",1) is None):
            continue
        size = options[name]["records"]
        if limit is None or size <= limit:
            offers.append((price[0] + price[1]*size, name))
    if not offers:
        raise ValueError("no eligible route within the record limit")
    cost, name = min(offers)
    return dict(target=name, price=cost, **options[name])


def complement(order, vertices):
    require(type(vertices) in (tuple,list) and all(natural(i) and i<order for i in vertices))
    selected = set(vertices)
    require(len(selected) == len(vertices))
    return tuple(i for i in range(order) if i not in selected)


@dataclass(frozen=True)
class Reduction:
    instance: dict
    encode: object
    decode: object


def compile_problem(problem, target="sat", limit=None):
    quotes = plan(problem)
    require(target in quotes)
    if limit is not None and (not natural(limit) or quotes[target]["records"] > limit):
        raise ValueError("target exceeds record limit")
    mod, p = normalize(problem)
    if quotes[target].get("direct"):
        return direct_color(p)
    if target == "gf2":
        n, rows = solvers.linear_system(p)

        def validate(bits):
            require(type(bits) in (tuple,list) and len(bits)==n)
            require(all(type(b) in (bool,int) and b in (0,1) for b in bits))
            require(all(sum(bits[i] for i in indices)%2 == rhs for indices,rhs in rows))
            return tuple(map(bool, bits))
        return Reduction(dict(kind=target, n=n, rows=rows), validate, validate)

    base = mod.compile_problem(p)
    if target in ("sat", "3sat"):
        narrow = packing.Narrow(base.cnf) if target == "3sat" else None
        n, rows = narrow.cnf if narrow else base.cnf
        instance = dict(kind="cnf", n=n, clauses=rows)
        if not narrow:
            return Reduction(instance, base.encode, base.decode)
        layer = narrow
    elif target in ("3color","3color_count"):
        layer = (color.compile_counted if target == "3color_count" else color.compile_cnf)(base.cnf)
        v, edges = layer.graph
        instance = dict(kind="3color", n=v, edges=edges)
    else:
        layer = packing.Packing(base.cnf)
        v, edges = layer.graph
        k = layer.threshold if target == "independent_set" else v-layer.threshold
        instance = dict(kind=target, n=v, edges=edges, k=k)

    def encode(values):
        result = layer.encode(base.encode(values))
        return complement(v,result) if target == "vertex_cover" else result

    def decode(witness):
        if target == "vertex_cover":
            witness = complement(v,witness)
        return base.decode(layer.decode(witness))

    return Reduction(instance, encode, decode)


def solve(problem, limit=None):
    target = "gf2" if problem["kind"] == "parity" else "sat"
    reduction = compile_problem(problem, target, limit)
    q = reduction.instance
    bits = (solvers.eliminate((q["n"],q["rows"])) if target == "gf2"
            else solvers.sat((q["n"],q["clauses"])))
    return dict(answer=bits is not None, witness=None if bits is None else list(reduction.decode(bits)))


def verify(problem, result, limit=None):
    try:
        require(type(result) is dict and set(result) == {"answer","witness"})
        require(type(result["answer"]) is bool)
        if not result["answer"]:
            return result["witness"] is None and not solve(problem, limit)["answer"]
        mod, p = normalize(problem)
        if limit is not None:
            require(natural(limit) and plan(problem)["gf2" if p["kind"]=="parity" else "sat"]["records"] <= limit)
        return mod.valid(p, result["witness"])
    except (ValueError, KeyError, TypeError, IndexError, ArithmeticError, AttributeError):
        return False


def load(path):
    def unique(pairs):
        result = dict(pairs)
        require(len(result) == len(pairs))
        return result
    return json.loads(Path(path).read_bytes(), object_pairs_hook=unique)


def dimacs(q):
    """Yield a DIMACS formula or a one-based simple graph."""
    if q["kind"] == "cnf":
        yield f'p cnf {q["n"]} {len(q["clauses"])}'
        for row in q["clauses"]:
            yield " ".join(map(str, (*row,0)))
    elif "edges" in q:
        if "k" in q:
            yield f'c {q["kind"]} {q["k"]}'
        yield f'p edge {q["n"]} {len(q["edges"])}'
        for u,v in q["edges"]:
            yield f'e {u+1} {v+1}'
    else:
        raise ValueError("binary linear systems use JSON")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["plan","choose","build","dimacs","encode","decode","solve","verify"])
    parser.add_argument("problem")
    parser.add_argument("data", nargs="?")
    parser.add_argument("--target")
    parser.add_argument("--limit", type=int)
    parser.add_argument("--preserve-count", action="store_true")
    args = parser.parse_args()
    try:
        action, p = args.action, load(args.problem)
        require(args.target is None or action in ("build","dimacs","encode","decode"))
        require(not args.preserve_count or action == "choose")
        require(args.limit is None or action != "plan")
        require((args.data is not None) == (action in ("choose","encode","decode","verify")))
        data = load(args.data) if args.data else None
        if action == "plan":
            result = plan(p)
        elif action == "choose":
            result = choose(p, data, args.limit, args.preserve_count)
        elif action == "solve":
            result = solve(p, args.limit)
        elif action == "verify":
            result = verify(p, data, args.limit)
        else:
            route = compile_problem(p, args.target or "sat", args.limit)
            if action == "dimacs":
                for line in dimacs(route.instance):
                    print(line)
                return 0
            result = route.instance if action == "build" else getattr(route, action)(data)
        print(json.dumps(result, allow_nan=False))
        return int(action == "verify" and not result)
    except (ValueError, KeyError, TypeError, IndexError, ArithmeticError, OSError, AttributeError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    raise SystemExit(main())
~~~

## solvers.py

~~~python
"""Deterministic reference solvers for signed CNF and binary linear systems."""

import boolean


def _two_sat(n, clauses):
    # Consecutive vertices represent a variable and its negation.
    graph = [[] for _ in range(2 * n)]
    reverse = [[] for _ in graph]
    for row in clauses:
        if not row:
            return None
        a, b = (2 * (abs(x) - 1) + (x < 0) for x in (row[0], row[-1]))
        for u, v in ((a ^ 1, b), (b ^ 1, a)):
            graph[u].append(v)
            reverse[v].append(u)

    seen = bytearray(2 * n)
    order = []
    for root in range(2 * n):
        if seen[root]:
            continue
        stack = [root]
        while stack:
            v = stack.pop()
            if v < 0:  # Exit marker after visiting all successors.
                order.append(~v)
            elif not seen[v]:
                seen[v] = 1
                stack.append(~v)
                stack.extend(graph[v])

    component = [-1] * (2 * n)
    for rank, root in enumerate(reversed(order)):
        if component[root] != -1:
            continue
        stack = [root]
        while stack:
            v = stack.pop()
            if component[v] == -1:
                component[v] = rank
                stack.extend(reverse[v])
    bits = []
    for i in range(0, 2 * n, 2):
        if component[i] == component[i + 1]:
            return None
        # The later component in topological order is true.
        bits.append(component[i] > component[i + 1])
    return tuple(bits)


def _dpll(n, clauses, charge=None):
    # A trail records assignments for rollback. Branch on the first literal
    # of a shortest unresolved clause, propagating unit clauses first.
    values = [None] * (n + 1)
    trail = []
    choices = []
    while True:
        best = None
        for row in clauses:
            if charge is not None:
                charge(1)
            width = 0
            for x in row:
                value = values[abs(x)]
                if value is None:
                    if not width:
                        first = x
                    width += 1
                elif value == (x > 0):
                    break
            else:
                if width == 0:
                    if not choices:
                        return None
                    checkpoint, literal = choices.pop()
                    while len(trail) > checkpoint:
                        values[trail.pop()] = None
                    break
                if width == 1:
                    literal = first
                    break
                if best is None or width < best[0]:
                    best = (width, first)
        else:
            if best is None:
                return tuple(bool(v) for v in values[1:])
            literal = best[1]
            choices.append((len(trail), -literal))
        trail.append(abs(literal))
        values[abs(literal)] = literal > 0


def sat(cnf):
    """Return one Boolean tuple, or None for unsatisfiable CNF."""
    n, clauses = cnf
    if type(n) is not int or n < 0 or not isinstance(clauses, (list, tuple)):
        raise ValueError("invalid CNF")
    for row in clauses:
        if not isinstance(row, (list, tuple)) or any(
            type(x) is not int or not 1 <= abs(x) <= n for x in row
        ):
            raise ValueError("invalid CNF clause")
    if all(len(row) <= 2 for row in clauses):
        return _two_sat(n, clauses)
    return _dpll(n, [tuple(dict.fromkeys(row)) for row in clauses])


def linear_system(p):
    """Normalize signed parity constraints into sparse zero-based rows."""
    n = boolean.size(p)
    if p["kind"] != "parity":
        raise ValueError("expected a parity problem")
    rows = []
    for literals, rhs in p["rows"]:
        indices = set()
        for x in literals:
            rhs ^= int(x < 0)
            i = abs(x) - 1
            if i in indices:
                indices.remove(i)
            else:
                indices.add(i)
        rows.append((tuple(sorted(indices)), rhs))
    return n, tuple(rows)


def eliminate(system):
    """Solve over GF(2) by packed row elimination, setting free bits to zero."""
    n, rows = system
    if type(n) is not int or n < 0:
        raise ValueError("invalid dimension")
    pivots = {}
    for indices, rhs in rows:
        if type(rhs) not in (int, bool) or rhs not in (0, 1):
            raise ValueError("invalid right-hand side")
        mask = 0
        for i in indices:
            if type(i) is not int or not 0 <= i < n:
                raise ValueError("invalid column")
            mask ^= 1 << i
        while mask:
            i = mask.bit_length() - 1
            if i not in pivots:
                pivots[i] = (mask, rhs)
                break
            other, value = pivots[i]
            mask ^= other
            rhs ^= value
        else:
            if rhs:
                return None
    solution = 0
    for i in sorted(pivots):
        mask, rhs = pivots[i]
        if (mask & solution).bit_count() % 2 != rhs:
            solution |= 1 << i
    data = solution.to_bytes((n + 7) // 8, "little")
    return tuple(bool(data[i // 8] & (1 << (i % 8))) for i in range(n))
~~~

## test_cones.py

~~~python
"""Certificate, budget and independent small-system tests for cones."""

import itertools
import json
import random
import unittest

if __package__:
    from . import cones
else:
    import cones


def determinant(matrix):
    """Laplace expansion, used only by the low-dimensional test oracle."""
    if not matrix:
        return 1
    return sum((-1)**j * a * determinant([v[:j] + v[j + 1:] for v in matrix[1:]])
               for j, a in enumerate(matrix[0]) if a)


def vertex_exists(rows, dim):
    """Inspect all candidate vertices using Cramer's rule instead of pivots."""
    all_rows = list(map(tuple, rows)) + [
        tuple(int(j == k) for k in range(dim)) for j in range(dim)
    ]
    for basis in itertools.combinations(all_rows, dim):
        D = determinant(basis)
        if D:
            point = [determinant([v[:j] + (1,) + v[j + 1:] for v in basis])
                     for j in range(dim)]
            if all(sum(a * x for a, x in zip(row, point)) * D >= D * D
                   for row in all_rows):
                return True
    return False


class ConeTests(unittest.TestCase):
    def check(self, rows, dim, expected, **options):
        answer = cones.solve(rows, dim, **options)
        self.assertEqual(answer["status"], "sat" if expected else "unsat", rows)
        self.assertIs(cones.verify(rows, dim, answer), True)
        self.assertEqual(json.loads(json.dumps(answer)), answer)
        if not expected:
            self.assertLessEqual(sum(x > 0 for x in answer["weights"]), dim + 1)
        return answer

    def test_empty_and_degenerate(self):
        self.check([], 0, True)
        self.check([[]], 0, False)
        self.check([], 4, True)
        self.check([(1,), (2,)], 1, True)
        self.check([(0, 0)], 2, False)
        self.check([[-2, -3, 0]], 3, False)
        self.check([(1, -1), (1, -1), (-1, 1)], 2, False)
        self.check([(1, -1, 0), (0, 1, -1), (-1, 0, 1)], 3, False)

    def test_only_positive_orthant_is_infeasible(self):
        rows = [(1, -3), (-2, 5)]
        answer = self.check(rows, 2, False)
        self.assertTrue(any(answer["weights"][2:]))
        self.assertIs(cones.verify(rows, 2, {"status": "unsat", "weights": [2, 1, 0, 1]}),
                      True)

    def test_large_narrow_interval(self):
        # Consecutive fractions too close to distinguish using binary64.
        n = 10**90
        rows = [(n + 1, -n), (-n - 2, n + 1)]
        self.check(rows, 2, True)
        self.check(rows + [(-n - 1, n)], 2, False)
        self.check([(1, -n, 0, 0), (0, 1, -n, 0), (0, 0, 1, -n)], 4, True)

    def test_all_short_two_coordinate_systems(self):
        pool = list(itertools.product(range(-1, 2), repeat=2))
        for size in range(4):
            for rows in itertools.product(pool, repeat=size):
                self.check(rows, 2, vertex_exists(rows, 2))

    def test_random_systems_against_vertices(self):
        rng = random.Random(4401)
        for dim in (3, 4):
            for _ in range(48):
                rows = [[rng.randint(-5, 5) for _ in range(dim)]
                        for _ in range(rng.randrange(1, 6))]
                self.check(rows, dim, vertex_exists(rows, dim))

    def test_no_enumeration_of_all_pairs(self):
        self.check([(1, -j, 0, 0) for j in range(1, 10001)], 4, True)

    def test_limit_is_checked_before_allocating_or_pivoting(self):
        for rows, dim, limit in [([], 10**12, 100000), ([(1, -1)], 2, 0),
                                 ([(1, -1)], 2, 7), ([(1, -1)], 2, 13)]:
            result = cones.solve(rows, dim, limit=limit)
            self.assertEqual(result["status"], "unknown")
            self.assertLessEqual(result["used"], limit)
            self.assertIs(cones.verify(rows, dim, result), False)
        self.check([(1, -1)], 2, True, limit=14)

    def test_bad_inputs(self):
        for rows, dim in [(None, 1), ([None], 1), ([], -1), ([], True), ([1], 1),
                          ([[1.0]], 1), ([[True]], 1), ([(1, 2)], 1), (["1"], 1)]:
            with self.assertRaises(ValueError):
                cones.solve(rows, dim)
            self.assertIs(cones.verify(rows, dim, {"status": "sat", "point": [1]}),
                          False)
        for bad in (-1, None, True, 0.1):
            with self.assertRaises(ValueError):
                cones.solve([], 1, limit=bad)

    def test_forged_certificates(self):
        rows = [(1, -1)]
        for result in [None, True, [], {}, {"status": []}, {"status": "unknown"},
                       {"status": "sat", "point": [2, 1], "weights": []},
                       {"status": "sat", "point": (2, 1)},
                       {"status": "sat", "point": [2, True]},
                       {"status": "sat", "point": [2, 1.0]},
                       {"status": "sat", "point": [2]},
                       {"status": "sat", "point": [1, 1]},
                       {"status": "sat", "point": [2, 0]},
                       {"status": "unsat", "weights": [0, 0, 0]},
                       {"status": "unsat", "weights": [1, -1, 1]},
                       {"status": "unsat", "weights": [1, 0, 1]},
                       {"status": "unsat", "weights": [1]}]:
            self.assertIs(cones.verify(rows, 2, result), False, result)
        for weights in [[True, 1], [1, 1.0], [1, 1, 1], (1, 1)]:
            result = {"status": "unsat", "weights": weights}
            self.assertIs(cones.verify([[-1]], 1, result), False)


if __name__ == "__main__":
    unittest.main()
~~~

## test_efx.py

~~~python
"""Independent small-instance checks for the typed EFX reduction."""

import unittest
from itertools import permutations, product
from math import gcd

if __package__:
    from .efx import build, match, verify
else:
    from efx import build, match, verify


def _labeled(n, supply):
    goods = [t for t, count in enumerate(supply) for _ in range(count)]
    for owners in product(range(n), repeat=len(goods)):
        rows = [[0] * len(supply) for _ in range(n)]
        for t, i in zip(goods, owners):
            rows[i][t] += 1
        yield rows


def _allows(v, own, bundles):
    # Expand each copy and delete it by index, even when its value is zero.
    def expand(row):
        return [x for c, x in zip(row, v) for _ in range(c)]
    score = sum(expand(own))
    for row in bundles:
        goods = expand(row)
        for i in range(len(goods)):
            if score < sum(goods[:i] + goods[i + 1:]):
                return False
    return True


def _passes(v, tests):
    return all(sum(x * a for x, a in zip(v, d)) >= 0 for d in tests)


class MatchingTests(unittest.TestCase):
    def test_all_graphs(self):
        for n in range(4):
            for bits in product((0, 1), repeat=n*n):
                adj = [[j for j in range(n) if bits[i*n+j]] for i in range(n)]
                possible = [list(p) for p in permutations(range(n))
                            if all(j in adj[i] for i, j in enumerate(p))]
                result = match(adj)
                if possible:
                    self.assertIn(result["assignment"], possible)
                else:
                    hall = result["hall"]
                    neighbors = {j for i in hall for j in adj[i]}
                    self.assertLess(len(neighbors), len(set(hall)))

    def test_sparse_and_long(self):
        self.assertEqual(match([[7, 7], [7, 11]]), {"assignment": [7, 11]})
        n = 1200
        adj = [[i, i+1] for i in range(n)] + [[0]]
        self.assertEqual(match(adj)["assignment"], list(range(1, n+1)) + [0])
        for bad in (None, [1], [[-1]], [[True]], [["0"]]):
            with self.assertRaises(ValueError):
                match(bad)


class ReductionTests(unittest.TestCase):
    def test_unordered_coverage_and_every_edge(self):
        for n in range(1, 5):
            for supply in ([], [1], [6], [2, 3], [1, 1, 1], [1, 3, 2], [2, 1, 1, 1]):
                expected = {
                    tuple(sorted(map(tuple, rows)))
                    for rows in _labeled(n, supply)
                    if sum(bool(sum(r)) for r in rows) == min(n, sum(supply))
                }
                patterns = build(n, supply)["patterns"]
                got = [tuple(map(tuple, p["bundles"])) for p in patterns]
                self.assertEqual(set(got), expected, (n, supply))
                self.assertEqual(len(got), len(expected))
                for p in patterns:
                    self.assertEqual(len(p["tests"]), n)
                    for own, tests in zip(p["bundles"], p["tests"]):
                        self.assertEqual(len(set(map(tuple, tests))), len(tests))
                        for d in tests:
                            self.assertEqual(len(d), len(supply))
                            self.assertEqual(gcd(*d), 1)
                            self.assertLess(min(d), 0)
                        for v in product(range(3), repeat=len(supply)):
                            self.assertEqual(_passes(v, tests), _allows(v, own, p["bundles"]))

    def test_lift_assignment_and_verify(self):
        supply = [2, 2]
        n = 3
        patterns = build(n, supply)["patterns"]
        valuations = list(map(list, product(range(3), repeat=2)))
        for profile in product(valuations, repeat=n):
            values = list(profile)
            for p in patterns:
                rows = p["bundles"]
                adj = [[j for j, ts in enumerate(p["tests"]) if _passes(v, ts)]
                       for v in values]
                result = match(adj)
                exists = any(verify(n, supply, values, list(perm))
                             for perm in permutations(rows))
                self.assertEqual("assignment" in result, exists)
                if exists:
                    lift = [rows[j] for j in result["assignment"]]
                    self.assertIs(verify(n, supply, values, lift), True)

    def test_witness_validity(self):
        self.assertIs(verify(2, [2], [[0], [1]], [[0], [2]]), True)
        self.assertIs(verify(2, [2], [[1], [1]], [[0], [2]]), False)
        self.assertIs(verify(2, [1, 2], [[1, 0], [1, 0]], [[0, 1], [1, 1]]), False)
        self.assertIs(verify(2, [3], [[4], [2]], [[1], [2]]), True)
        for bad in (None, [[0]], [[], []], [[0], [True]], [[3], [-1]], [[1.0], [1]]):
            self.assertIs(verify(2, [2], bad, [[1], [1]]), False)
            self.assertIs(verify(2, [2], [[1], [1]], bad), False)
        self.assertIs(verify(2, [2], [[1], [1]], [[1], [2]]), False)
        self.assertIs(verify(False, [], [], []), False)

    def test_input_and_budget(self):
        for n, supply in ((True, [1]), (0, []), (3, [0]), (2, [1.0]), (2, [True])):
            with self.assertRaises(ValueError):
                build(n, supply)
        for limit in (True, -1, None):
            with self.assertRaises(ValueError):
                build(1, [1], limit=limit)
        for n, supply, limit in ((1, [1], 0), (10**30, [], 3),
                                 (2, [10**40], 10), (2, [2, 1], 4)):
            result = build(n, supply, limit=limit)
            self.assertEqual(result["status"], "unknown")
            self.assertNotIn("patterns", result)
            self.assertLessEqual(result["used"], limit)
        self.assertEqual(build(1, [10**40], limit=1)["status"], "ok")
        self.assertEqual(build(1200, [1201])["status"], "ok")


if __name__ == "__main__":
    unittest.main()
~~~

## test_export.py

~~~python
"""Cross-check matching, Gordan circuits, finite targets and tensor lifts."""
from copy import deepcopy
from importlib.util import find_spec
from itertools import product
import json
import random
import unittest

import export
import policy


def satisfying(formula):
    """Tiny backtracking oracle so the CNF tests work without finite routes."""
    def visit(chosen):
        best = None
        for clause in formula["clauses"]:
            if any(lit in chosen for lit in clause):
                continue
            left = [lit for lit in clause if -lit not in chosen]
            if not left:
                return None
            if best is None or len(left) < len(best):
                best = left
        if best is None:
            return [i in chosen for i in range(1, formula["n"] + 1)]
        for lit in best:
            result = visit(chosen | {lit})
            if result is not None:
                return result
        return None
    return visit(set())


def pair(groups):
    # Slot one is always allowed. Killing slot zero requires opposite signs.
    table = [[[(1, -1)], []], [[(-1, 1)], []]]
    return 2, 2, groups, [(None, table)]


class ExportTests(unittest.TestCase):
    def check(self, model, expected):
        formula = export.compile_cnf(model)
        self.assertEqual(formula, json.loads(json.dumps(formula)))
        self.assertEqual(formula, export.compile_target(model, "sat"))
        bits = satisfying(formula)
        self.assertEqual(bits is not None, expected)
        self.assertEqual(policy.search(model)["answer"], not expected)
        if expected:
            result = export.decode(model, bits)
            self.assertTrue(policy.counter_ok(model, result))
            return result

    def test_shared_parameters(self):
        self.check(pair((0, 0)), False)
        c = self.check(pair((0, 1)), True)
        self.assertEqual(c["hall"], [[0, 1]])
        a, b = c["points"]
        self.assertLess(a[0], a[1])
        self.assertGreater(b[0], b[1])

    def test_contradiction_across_patterns(self):
        tests = [(1, -1, 0), (0, 1, -1), (-1, 0, 1)]
        patterns = [(None, [[[row]]]) for row in tests]
        self.check((1, 3, [0], patterns), False)
        for i in range(3):
            self.check((1, 3, [0], patterns[:i] + patterns[i+1:]), True)
        # Positivity is essential. Negating these two rows forces y < 0.
        self.check((1, 2, [0], [(None, [[[(-1, 3)]]]), (None, [[[(2, -5)]]])]), False)

    def test_constants_and_empty_patterns(self):
        self.check((1, 1, [0], []), True)
        self.check((1, 1, [0], [(None, [[[]]])]), False)
        self.check((1, 1, [0], [(None, [[[[0], [2]]]])]), False)
        self.check((1, 1, [0], [(None, [[[[-1], [2]]]])]), True)
        self.check(policy.data({"kind": "efx_all", "n": 2, "supply": [2, 2]}), False)

    def test_three_by_three_constant_graphs(self):
        for edges in product((0, 1), repeat=9):
            table = [[[] if edges[3*i + j] else [[-1]] for j in range(3)]
                     for i in range(3)]
            model = 3, 1, [0] * 3, [(None, table)]
            expected = not any(edges[a] and edges[3+b] and edges[6+c]
                               for a, b, c in ((0, 1, 2), (0, 2, 1), (1, 0, 2),
                                               (1, 2, 0), (2, 0, 1), (2, 1, 0)))
            self.check(model, expected)

    def test_small_menus_against_direct_signs(self):
        rng = random.Random(53)
        rows = [(0, 0), (1, -1), (-1, 1), (-1, 0)]
        for _ in range(32):
            tables = [[[[rng.choice(rows)] for _ in range(2)] for _ in range(2)]
                      for _ in range(2)]
            model = 2, 2, (0, 1), [(None, table) for table in tables]
            def counter(points):
                for table in tables:
                    def allowed(i, j):
                        a, b = table[i][j][0]
                        return a * points[i][0] + b * points[i][1] >= 0
                    if any(allowed(0, k) and allowed(1, 1-k) for k in range(2)):
                        return False
                return True
            self.check(model, any(counter(p) for p in product([(1, 1), (1, 2), (2, 1)],
                                                               repeat=2)))

    def test_limits_and_malformed(self):
        model = pair((0, 1))
        for limit in (0, 5, 10):
            with self.assertRaises(policy.Exhausted):
                export.compile_cnf(model, limit)
        with self.assertRaises(policy.Exhausted):
            export.compile_cnf((1, 10, [0], [(None, [[[[1, -1] + [0]*8]]])]), 80)
        formula = export.compile_cnf(model)
        for bits in [None, [], [0] * formula["n"], [1.0] * formula["n"]]:
            with self.assertRaises(ValueError):
                export.decode(model, bits)
        for m in [None, pair((1, 1)), (1, 1, [0], [(None, [[[True]]])])]:
            with self.assertRaises(ValueError):
                export.compile_cnf(m)
        with self.assertRaises(ValueError):
            export.compile_target(model, "bad")

    def test_tensor_signs_and_thresholds(self):
        graph = dict(n=3, edges=[(0, 1), (1, 2), (0, 2)], k=2)
        tensor = export._tensor(graph)
        terms = export._decomposition(graph, [0, 1])
        self.assertEqual(len(terms), tensor["k"])
        self.assertEqual(tensor["k"], 5)
        self.assertEqual(len(tensor["ones"]), 9)
        self.assertTrue(export.verify_decomposition(tensor, terms))
        self.assertFalse(export.verify_decomposition(tensor, terms, 10))
        self.assertFalse(export.verify_decomposition(dict(tensor, k=4), terms))
        bad = deepcopy(terms)
        bad[0][0][0][1] = True
        self.assertFalse(export.verify_decomposition(tensor, bad))
        bad[0][0][0][1] = -1
        self.assertFalse(export.verify_decomposition(tensor, bad))
        self.assertFalse(export.verify_decomposition(tensor, terms[:-1]))
        self.assertFalse(export.verify_decomposition(dict(tensor, ones=[[0,0,0]]*2), []))

    @unittest.skipUnless(find_spec("routes") is not None, "optional finite routes")
    def test_graph_and_tensor_targets(self):
        import routes
        model = pair((0, 1))
        formula = export.compile_cnf(model)
        bits = satisfying(formula)
        for target in ["3sat", "3color", "3color_count", "vertex_cover", "independent_set"]:
            layer = routes.compile_problem(formula, target)
            self.assertEqual(export.compile_target(model, target), layer.instance)
            witness = export.encode_target(model, bits, target)
            self.assertEqual(list(layer.decode(witness)), bits)
        tensor = export.compile_target(model, "border_rank")
        terms = export.encode_target(model, bits, "border_rank")
        self.assertTrue(export.verify_decomposition(tensor, terms))
        empty = (1, 1, [0], [])
        zero = export.compile_target(empty, "border_rank")
        self.assertTrue(export.verify_decomposition(zero, []))
        with self.assertRaises(policy.Exhausted):
            export.compile_target(model, "border_rank", limit=100)


if __name__ == "__main__":
    unittest.main()
~~~

## test_market.py

~~~python
"""Independent optimality, discrepancy and source-witness checks."""

import itertools
import json
import random
import unittest
from fractions import Fraction

if __package__:
    from . import market
else:
    import market


class MarketTests(unittest.TestCase):
    def check(self, values, special, **kwargs):
        result = market.solve(values, special, **kwargs)
        self.assertEqual(json.loads(json.dumps(result)), result)
        self.assertEqual(result["status"], "sat", (values, result))
        self.assertTrue(market.verify(values, result))
        bundles = result["bundles"]
        self.assertEqual(len(bundles), len(values))
        self.assertEqual(sorted(itertools.chain(*bundles)), list(range(len(values[0]))))
        for row, own in zip(values, bundles):
            for other in bundles:
                for g in other:
                    self.assertGreaterEqual(sum(row[k] for k in own),
                                            sum(row[k] for k in other if k != g))
        return result

    def test_duality(self):
        rng = random.Random(12)
        for n in range(1, 6):
            for h in range(n + 1):
                for _ in range(6):
                    bids = [[Fraction(rng.randrange(6), rng.randrange(1, 10))
                             for _ in range(h)] for _ in range(n)]
                    a, p = market.assignment_prices(bids)
                    self.assertEqual(sorted(a), list(range(n)))
                    self.assertEqual(min(p), 0)
                    self.assertEqual(p[h:], [0] * (n - h))
                    rows = [row + [0] * (n - h) for row in bids]
                    for row, j in zip(rows, a):
                        self.assertEqual(row[j] - p[j], max(x - y for x, y in zip(row, p)))

                    def weight(assignment):
                        return sum(row[j] for row, j in zip(rows, assignment))

                    self.assertEqual(weight(a), max(map(weight, itertools.permutations(range(n)))))
        huge = 2**80
        self.assertEqual(market.assignment_prices([[huge], [huge + 1]]),
                         ([1, 0], [huge + 1, 0]))

    def test_quotas(self):
        for n in range(2, 5):
            for points in itertools.product(range(5), repeat=n - 1):
                prices = [0] + [Fraction(k, 5) for k in points]
                for r in (0, 2, 11):
                    level, q, eligible = market.integer_quotas(prices, r)
                    self.assertTrue(0 <= r - sum(q) < len(eligible))
                    self.assertEqual(eligible, [i for i, p in enumerate(prices) if p <= level])
                    for quota, p in zip(q, prices):
                        self.assertLessEqual((level - p) % 1, Fraction(n - 1, n))
                        self.assertEqual(quota, max(0, (level - p) // 1))
        _, q, eligible = market.integer_quotas([0, 0, 10**100], 1)
        self.assertEqual((q, eligible), ([0, 0, 0], [0, 1]))

    def test_balancing_requires_fractional_moves(self):
        # The first row defeats consecutive blocks and the second defeats
        # cyclic interleaving. Each misses by 60 > 3 * 10 on the first bin.
        rows = [[0] * 9 + [10] * 18, [0, 10, 10] * 9,
                [2**65 + g**2 for g in range(27)]]
        q = [9, 9, 9]
        parts = market.balanced_partition(rows, list(range(27)), q)
        self.assertEqual(sorted(itertools.chain(*parts)), list(range(27)))
        self.assertEqual(list(map(len, parts)), q)
        for row in rows:
            for part in parts:
                gap = sum(row[g] for g in part) - Fraction(len(part) * sum(row), 27)
                self.assertLessEqual(abs(gap), len(rows) * (max(row) - min(row)))
        self.assertEqual(market.balanced_partition([[], []], [], [0, 0]), [[], []])

    def test_replacement_from_other_base(self):
        v = [[1002, 1001, 1002, 1001, 1001, 12790],
             [1001, 1002, 1001, 1001, 1000, 2910],
             [1001, 1001, 1001, 1000, 1002, 13770]]
        result = self.check(v, [5])
        self.assertEqual(result["route"], "replacements")
        self.assertEqual(result["swaps"], 1)

    def test_all_supply_regimes(self):
        self.check([[], []], [])
        self.check([[0, 0, 1]], [0, 1, 2])
        self.check([[0, 7]] * 3, [0, 1])
        self.check([[1, 1, 2, 2, 1]] * 3, [])
        self.assertEqual(self.check([[1] * 9 + [5]] * 3, [9])["route"], "bottom")
        self.assertEqual(self.check([[1] * 10 + [5]] * 3, [10])["route"], "quotas")
        for r in range(3, 14):
            for bids in ([0, 1, 0], [0, 1001, 0], [0, 2001, 0], [0, 10**120, 0]):
                self.check([[1000, 1001] + [1000] * (r - 2) + [x] for x in bids], [r])
        # Highest normalized bid lies strictly between 3/2 and 2.
        self.check([[1000] + [1001] * 8 + [x] for x in [0, 2001, 0]], [9])

    def test_many_agents_without_enumerating_allocations(self):
        rows = [[10**10 + (i + j) % 3 for j in range(999)] +
                [10**15 if i < 3 else 0] for i in range(20)]
        result = market.solve(rows, [999])
        self.assertTrue(market.verify(rows, result))

    def test_contested_and_full_lots(self):
        rng = random.Random(382)
        for n in range(2, 9):
            for h in range(1, n + 1):
                for contested in (False, True):
                    r = rng.randrange(n, n * 5)
                    rows = [[100000 + rng.randrange(3) for _ in range(r)]
                            for _ in range(n)]
                    for _ in range(h):
                        winners = rng.sample(range(n), min(h + 1, n))
                        for i, row in enumerate(rows):
                            row.append(0 if contested and i not in winners
                                       else rng.randrange(200004, 800000))
                    self.check(rows, list(range(r, r + h)))
        v = [[7] * 24 + [10**50, 9, 12, 7, 7]] * 3
        self.check(v, [24, 25, 26, 27, 28])
        self.assertTrue(market.verify(v, market.solve_lots(v, [[24], [25, 28], [26, 27]])))

    def test_validation_limits_and_failed_candidates(self):
        for values, special in (([], []), ([[0], []], []), ([[True]], []),
                                ([[-1]], []), ([[0]], [True]), ([[0]], [1]),
                                ([[0]], [0, 0]), ([[0, 1]], [1, 0])):
            with self.assertRaises(ValueError):
                market.solve(values, special)
        with self.assertRaises(ValueError):
            market.solve_lots([[0, 1], [0, 1]], [[0], [0]])
        with self.assertRaises(ValueError):
            market.solve([[0]], [], limit=True)
        self.assertEqual(market.solve([[0]], [], limit=0)["reason"], "limit")
        self.assertEqual(market.solve([[0] * 4] * 2, [0, 1])["status"], "unknown")
        # Under raised bids a certificate is possible, but its owner really
        # values the assigned exceptional good at zero. Reject that allocation.
        self.assertEqual(market.solve([[9, 9, 9, 0, 0]] * 3, [3, 4])["status"], "unknown")
        for bundles in ([[0], [1, 1]], [[True], [0]], [[0, 1], []], [[0], []]):
            self.assertFalse(market.verify([[0, 3], [0, 3]],
                                           {"status": "sat", "bundles": bundles}))


if __name__ == "__main__":
    unittest.main()
~~~

## test_population.py

~~~python
"""End-to-end arithmetic and independent bounded checks for population EFX."""

from itertools import product
import unittest

import arithmetic
import policy
import population


def _example(k=4):
    return dict(kind="efx_population", catalog=[[1, 0], [1, 1], [0, 1], [2, 0]][:k],
                rules=[[[1, -1, 0], "=", 0], [[0, 0, 1], "=", 1]])


def _holds(expr, play):
    op = expr[0]
    if op == "and":
        return all(_holds(a, play) for a in expr[1:])
    if op == "or":
        return any(_holds(a, play) for a in expr[1:])
    if op == "not":
        return not _holds(expr[1], play)
    lhs = sum(c*play[x] for x, c in expr[1].items())
    b = expr[2]
    return {"=": lhs == b, ">=": lhs >= b, "<=": lhs <= b}[op]


def _efx(values, rows):
    def copies(v, row):
        return [x for x, count in zip(v, row) for _ in range(count)]
    for v, own in zip(values, rows):
        score = sum(copies(v, own))
        for other in rows:
            goods = copies(v, other)
            if any(sum(goods)-x > score for x in goods):
                return False
    return True


class PopulationTests(unittest.TestCase):
    def solve(self, p, expected):
        game = population.compile_game(p)
        sentence = game["sentence"]
        self.assertTrue(arithmetic.recognizes(sentence))
        answer = arithmetic.solve(sentence)
        self.assertIs(answer["answer"], expected)
        self.assertTrue(arithmetic.verify(sentence, answer))
        return game

    def test_unbounded_and_lift(self):
        p = _example()
        game = self.solve(p, True)
        self.assertEqual(len(game["points"]), 3)
        for values in ([[1, 2]], [[1, 3], [1, 4], [1, 5]],
                       [[0, 0], [1, 1], [1, 2], [0, 5], [1, 0]],
                       [[1, 10**50]] * 12):
            supply = [len(values), 1]
            rows = population.recover(p, game, values, supply)
            self.assertEqual(len(rows), len(values))
            self.assertTrue(all(x in p["catalog"] for x in rows))
            self.assertEqual(list(map(sum, zip(*rows))), supply)
            self.assertTrue(_efx(values, rows))
        with self.assertRaises(ValueError):
            population.recover(p, game, [[1, 0]], [2, 1])
        with self.assertRaises(ValueError):
            population.refutation(game)

    def test_refutation(self):
        p = _example(3)
        game = self.solve(p, False)
        bad = population.refutation(game)
        self.assertEqual(bad["supply"], [bad["n"], 1])
        values = [v for v, c in zip(bad["points"], bad["counts"]) for _ in range(c)]
        self.assertEqual(len(values), bad["n"])
        for rows in product(p["catalog"], repeat=bad["n"]):
            if list(map(sum, zip(*rows))) == bad["supply"]:
                self.assertFalse(_efx(values, rows))
        with self.assertRaises(ValueError):
            population.recover(p, game, values, bad["supply"])

    def test_empty_and_vacuous(self):
        p = dict(kind="efx_population", catalog=[[0], [1]],
                 rules=[[[1, -1], ">=", 0]])
        game = self.solve(p, True)
        self.assertEqual(population.recover(p, game, [[1], [0]], [0]), [[0], [0]])
        p["rules"] = [[[1, 0], "<=", 0]]
        self.assertEqual(self.solve(p, True)["supports"], 0)
        p["rules"] = []
        bad = population.refutation(self.solve(p, False))
        self.assertGreater(bad["supply"][0], bad["n"])

    def test_support_constraints_against_all_assignments(self):
        # Hold the universal history and slot multiplicities fixed. Compare
        # the arithmetic matrix to a brute-force search over labeled slots.
        p = dict(kind="efx_population", catalog=[[0, 0], [1, 0], [0, 1], [2, 0], [1, 2]],
                 rules=[])
        g = population.compile_game(p)
        points, catalog = g["points"], p["catalog"]
        sentence = g["sentence"]
        names = [x for _, x in sentence["prefix"]]
        for n in range(1, 4):
            for values in product(points, repeat=n):
                counts = [values.count(v) for v in points]
                feasible = {}
                for rows in product(catalog, repeat=n):
                    y = tuple(rows.count(b) for b in catalog)
                    feasible[y] = feasible.get(y, False) or _efx(values, rows)
                for y, expected in feasible.items():
                    stock = [sum(c*x for c, x in zip(y, column)) for column in zip(*catalog)]
                    play = dict(zip(names, counts + stock + list(y)))
                    self.assertEqual(_holds(sentence["formula"], play), expected)
                    play["s0"] += 1
                    self.assertFalse(_holds(sentence["formula"], play))

    def test_syntax_and_limits(self):
        self.assertEqual(population.shape(_example()), (4, 2))
        for rows in ([], [[]], [[True]], [[-1]], [[1], [0, 1]], [[0], [0]]):
            with self.assertRaises(ValueError):
                population.shape(dict(kind="efx_population", catalog=rows, rules=[]))
        for rule in ([[1], "=", 0], [[1, 2, 3], "<", 1], [[1, 0, 0], "=", True]):
            with self.assertRaises(ValueError):
                population.shape(dict(_example(), rules=[rule]))
        with self.assertRaises(ValueError):
            population.compile_game(_example(), limit=True)
        for limit in (0, 100):
            with self.assertRaises(policy.Exhausted):
                population.compile_game(_example(), limit)


if __name__ == "__main__":
    unittest.main()
~~~

## test_transfer.py

~~~python
"""Public-interface checks, including negative controls and witness lifting."""
from itertools import permutations, product
import json
import random
import unittest
from unittest.mock import patch
import efx
import exchange
import export
import market
import policy
import routes
import transfer as t


class Transfer(unittest.TestCase):
    def checked(self,p,answer=True,via='auto'):
        z = json.loads(json.dumps(t.solve(p,via=via)))
        self.assertTrue(t.verify(p,z))
        self.assertIs(z['answer'],answer)
        self.assertFalse(t.verify(p,dict(z,answer=not answer)))
        self.assertFalse(t.verify(p,dict(z,answer=int(answer))))
        self.assertFalse(t.verify(p,dict(z,problem='')))
        return z

    def test_polarity(self):
        for kind,answer in [('envy_all',False),('efx_all',True),('chores_all',True)]:
            p = dict(kind=kind,n=2,supply=[2,1])
            for via in ('policy','sat','learn'):
                z = self.checked(p,answer,via)
                if not answer:
                    self.assertTrue(policy.counter_ok(policy.data(p),t.apply(p,z)))
                    continue
                for v in [[[0,0],[0,0]],[[1,1],[4,0]],[[2,1],[1,2]]]:
                    b = t.apply(p,z,dict(values=v))['bundles']
                    for i,a in enumerate(b):
                        for c in b:
                            left,right = (a,c) if kind=='efx_all' else (c,a)
                            for j,h in enumerate(right):
                                if h:
                                    self.assertGreaterEqual(policy.dot(v[i],left)+v[i][j],
                                                            policy.dot(v[i],right))

    def test_dependence(self):
        a = dict(kind='linear_menu',n=2,dim=2,groups=[0,0],
                 patterns=[[[[[1,-1]],[]],[[[-1,1]],[]]]])
        b = dict(a,groups=[0,1])
        for via in ('auto','sat','learn'):
            z = self.checked(a,via=via)
            self.assertFalse(t.verify(b,z))
            self.checked(b,False,via)
        bad = self.checked(b,False)
        bad['evidence']['proof']['hall'][0] = []
        self.assertFalse(t.verify(b,bad))
        self.checked(dict(a,patterns=[]),False)

    def test_learning(self):
        p = dict(kind='efx_all',n=3,supply=[2,2,1])
        z = self.checked(p,via='learn')
        self.assertEqual(z['route'],'learn')
        v = [[0,0,0],[3,1,2],[0,4,2]]
        with patch('cones.solve',side_effect=AssertionError), patch('efx.match',side_effect=AssertionError):
            b = t.apply(p,z,dict(values=v))['bundles']
            self.assertTrue(efx.verify(3,p['supply'],v,b))
        z['evidence']['conflicts'][0][1] = []
        self.assertFalse(t.verify(p,z))

    def test_no_search_replay(self):
        a = dict(kind='efx_all',n=3,supply=[2,2,1])
        z = self.checked(a)
        with patch('cones.solve',side_effect=AssertionError), patch('efx.match',side_effect=AssertionError):
            self.assertTrue(t.verify(a,z))
            for rows in permutations([[0,0,0],[1,2,0],[3,1,2]]):
                b = t.apply(a,z,dict(values=list(rows)))['bundles']
                self.assertTrue(efx.verify(3,a['supply'],list(rows),b))
        root = z['evidence']['proof']
        self.assertGreater(len(root['block']),1)
        root['children'].pop()
        self.assertFalse(t.verify(a,z))

    def test_quotes(self):
        a = dict(kind='envy_all',n=2,supply=[3])
        q = t.plan(a,quotes=True)['targets']['border_rank']
        b = t.build(a,'border_rank')
        self.assertEqual(q,dict(shape=b['shape'],ones=len(b['ones']),threshold=b['k']))
        cnf = t.build(a,'cnf')
        bits = routes.solve(cnf)['witness']
        model = policy.data(a)
        self.assertTrue(policy.counter_ok(model,export.decode(model,bits)))
        terms = export.encode_target(model,bits,'border_rank')
        self.assertTrue(export.verify_decomposition(b,terms))

    def test_uniform(self):
        for d,k in [(1,8),(2,0),(3,1),(2,3),(3,2)]:
            a = dict(kind='efx_excess',types=d,extra=k)
            z = self.checked(a)
            for n in [1,2,17]:
                for h in range(1,min(d,n+k)+1):
                    s = [1]*(h-1)+[n+k-h+1]
                    v = [[(j*i)%4 for j in range(1,h+1)] for i in range(n)]
                    b = t.apply(a,z,dict(values=v,supply=s))['bundles']
                    self.assertTrue(efx.verify(n,s,v,b))
            if k>=2 and d>1:
                z['evidence']['evidence'].pop()
                self.assertFalse(t.verify(a,z))
        a = dict(kind='efx_excess',types=2,extra=2)
        rows = t.build(a,'catalog')['catalog']
        self.assertEqual(sorted(rows),[list(b) for b in product(range(4),repeat=2)
                                       if 0<sum(b)<=3])
        a = dict(kind='efx_excess',types=1,extra=0)
        z = self.checked(a,via='arithmetic')
        self.assertEqual(t.apply(a,z,dict(values=[[0],[4]],supply=[2]))['bundles'],[[1],[1]])

    def test_population(self):
        p = dict(kind='efx_population',catalog=[[1,0],[1,1],[0,1],[2,0]],
                 rules=[[[1,-1,0],'=',0],[[0,0,1],'=',1]])
        z = self.checked(p)
        x = dict(values=[[0,0],[1,2],[0,1]],supply=[3,1])
        b = t.apply(p,z,x)['bundles']
        self.assertTrue(efx.verify(3,x['supply'],x['values'],b))
        p['catalog'].pop()
        self.assertFalse(t.verify(p,z))
        bad = t.apply(p,self.checked(p,False))
        self.assertEqual(sum(bad['counts']),bad['n'])

    def test_concrete(self):
        rng = random.Random(21)
        for n in range(1,6):
            for m in range(n+1,3*n+1):
                for _ in range(8):
                    v = [[rng.randrange(1,3) for _ in range(m)] for _ in range(n)]
                    self.assertTrue(market.verify(v,exchange.solve(v)))
                    for row in v:
                        row[rng.randrange(m)]=20
                    if m<=2*n:
                        self.assertTrue(market.verify(v,exchange.solve(v)))
        for v in [[[1,1,1],[1,2,1]],[[0,0,4,3],[7,2,0,0]],[[],[]]]:
            p = dict(kind='efx_profile',values=v)
            z = self.checked(p)
            z['evidence']['bundles'][0].append(0)
            self.assertFalse(t.verify(p,z))

    def test_explicit_fallback(self):
        v = [[3,1,3,1],[0,2,0,2]]
        p = dict(kind='efx_profile',values=v)
        with patch('market.solve',return_value={}),patch('exchange.solve',return_value={}):
            z = self.checked(p)
        self.assertEqual(z['route'],'compressed matching')
        self.assertEqual(t.plan(p)['types'],2)

    def test_refusals(self):
        for p in [dict(kind='efx_profile',values=[[1]]),
                  dict(kind='efx_all',n=2,supply=[1]),
                  dict(kind='efx_excess',types=3,extra=4)]:
            z = t.solve(p,0)
            self.assertEqual(z['status'],'unknown')
            self.assertFalse(t.verify(p,z))
        with self.assertRaises(ValueError):
            t.solve(dict(kind='efx_all',n=True,supply=[2]))


if __name__=='__main__':
    unittest.main()
~~~

## transfer.py

~~~python
"""Costed transfers for universal linear menus and fair division."""
import argparse
import hashlib
import json
from itertools import combinations
from math import comb

import arithmetic
import efx
import exchange
import export
import learn
import lift
import market
import policy
import population
import routes
from policy import Exhausted, require, nat

FIXED = ('linear_menu','efx_all','envy_all','chores_all')
KINDS = (*FIXED,'efx_excess','efx_population','efx_profile')
CAP = 100000


def digest(p):
    return hashlib.sha256(json.dumps(p,sort_keys=True,separators=(',',':'),
                                     allow_nan=False).encode()).hexdigest()


def catalog(p,limit=CAP):
    """Compile fixed excess to all nonempty bundles of size at most k+1."""
    lift.cutoff(p)
    d,k = p['types'],p['extra']
    if (d+k+1>limit or d*(comb(d+k+1,d)-1)>limit):
        raise Exhausted('catalog size')
    rows = []
    for size in range(1,k+2):
        for bars in combinations(range(size+d-1),d-1):
            ends = (-1,*bars,size+d-1)
            rows.append([y-x-1 for x,y in zip(ends,ends[1:])])
    return dict(kind='efx_population',catalog=rows,rules=[[[-1]+[1]*d,'=',k]])


def game(p,limit):
    if p['kind']=='efx_excess':
        p = catalog(p,limit)
    return p,population.compile_game(p,limit)


def columns(p):
    require(set(p) in ({'kind','values'},{'kind','values','special'}))
    v = p['values']
    n,m = market._shape(v)
    if 'special' in p:
        market._indices(p['special'],m)
        require(p['special']==sorted(set(p['special'])))
    classes = {}
    for g,col in enumerate(zip(*v)):
        classes.setdefault(col,[]).append(g)
    return n,m,list(classes.values())


def plan(p,limit=CAP,quotes=False):
    require(nat(limit) and type(p) is dict and p.get('kind') in KINDS)
    kind = p['kind']
    if kind=='efx_profile':
        n,m,cols = columns(p)
        return dict(law='construct and check',n=n,m=m,types=len(cols),
                    routes=['draft','exchange','prices','compressed matching'])
    if kind=='efx_excess':
        return dict(law='favorite removal',cutoff=lift.cutoff(p),
                    alternatives=['finite policies','population arithmetic'])
    if kind=='efx_population':
        k,d = population.shape(p)
        return dict(law='integer elimination',types=d,templates=k,
                    support_subset_bound='3^'+str(k),polarity='same')
    n,d,groups,patterns = model = policy.data(p,limit)
    cuts = {min(a,policy.neg(a)) for _,table in patterns for row in table
            for slot in row for a in slot if max(a)>0}
    g = max(groups)+1
    info = dict(law='universal matching',groups=g,dimension=d,patterns=len(patterns),
                cuts=len(cuts),sign_bound='2^'+str(g*len(cuts)),
                interchangeable=policy.exchangeable(model),export_yes='counterexample')
    if quotes:
        try:
            opts = routes.plan(export.compile_cnf(model,limit))
            q = opts['vertex_cover']
            m = q['size']['edges']
            opts['border_rank'] = dict(shape=[q['size']['vertices'],m+1,m] if m else [1,1,1],
                                       ones=3*m,threshold=m+q['maximum'])
            info['targets'] = opts
        except Exhausted as err:
            info['quote_unavailable'] = str(err)
    return info


def pick(model,rows):
    n,d,groups,patterns = model
    require(len(rows)==max(groups)+1 and all(policy.vector(v,d) and min(v)>=0 for v in rows))
    for k,(bundles,table) in enumerate(patterns):
        adj = policy.allowed(table,groups,rows)
        hit = efx.match(adj)
        if 'assignment' in hit:
            perm = hit['assignment']
            require(sorted(perm)==list(range(n)) and all(j in adj[i] for i,j in enumerate(perm)))
            out = dict(pattern=k,assignment=perm)
            if bundles is not None:
                out['bundles'] = [bundles[j] for j in perm]
            return out
    raise Exhausted('no matching found')


def profile(p,limit):
    n,m,cols = columns(p)
    v = p['values']
    if n*(m+1)>limit:
        raise Exhausted('profile size')
    draft = market.solve(v,[],limit=limit)
    if market.verify(v,draft):
        return 'draft',draft['bundles']
    try:
        z = exchange.solve(v,limit)
        if market.verify(v,z):
            return 'exchange',z['bundles']
    except Exhausted:
        pass
    special = p.get('special')
    if special is None:
        special = sorted(set().union(*(exchange.marks(row) for row in v)))
    if special:
        z = market.solve(v,special,limit=limit)
        if market.verify(v,z):
            return 'prices',z['bundles']
    model = policy.data(dict(kind='efx_all',n=n,supply=list(map(len,cols))),limit)
    rows = [[row[c[0]] for c in cols] for row in v]
    counts = pick(model,rows)['bundles']
    return 'compressed matching',[[c.pop() for c,t in zip(cols,b) for _ in range(t)]
                                  for b in counts]


def solve(p,limit=CAP,via='auto'):
    require(nat(limit) and type(p) is dict and p.get('kind') in KINDS)
    kind = p['kind']
    try:
        if kind in FIXED:
            require(via in ('auto','policy','sat','learn'))
            model = policy.data(p,limit)
            if via=='learn':
                ev = learn.solve(model,limit)
                route = 'learn' if ev['answer'] else 'policy'
            elif via=='sat':
                cnf = export.compile_cnf(model,limit)
                z = routes.solve(cnf,limit)
                if z['answer']:
                    ev = dict(answer=False,proof=export.decode(model,z['witness'],limit))
                    route = 'policy'
                else:
                    route,ev = 'unsat',z
            else:
                route,ev = 'policy',policy.search(model,limit)
        elif kind=='efx_profile':
            require(via=='auto')
            route,b = profile(p,limit)
            ev = dict(answer=True,bundles=b)
        elif kind=='efx_excess' and via=='auto':
            route,ev = 'cutoff',lift.solve(p,limit)
        else:
            require(via in ('auto','arithmetic'))
            _,g = game(p,limit)
            route,ev = 'arithmetic',arithmetic.solve(g['sentence'])
            if ev is None:
                raise Exhausted('arithmetic unavailable')
        r = dict(problem=digest(p),answer=True if route=='unsat' else ev['answer'],
                 route=route,evidence=ev)
        if not verify(p,r,limit):
            raise ArithmeticError('failed source verification')
        return r
    except (Exhausted,RecursionError) as err:
        return dict(status='unknown',reason=str(err))


def verify(p,r,limit=CAP):
    try:
        require(nat(limit) and type(p) is dict and p.get('kind') in KINDS)
        require(type(r) is dict and set(r)=={'answer','problem','route','evidence'}
                and type(r['answer']) is bool and r['problem']==digest(p))
        kind,route,ev = p['kind'],r['route'],r['evidence']
        if route=='unsat':
            require(kind in FIXED and r['answer'] and ev['answer'] is False)
            return routes.verify(export.compile_cnf(policy.data(p,limit),limit),ev,limit)
        require(r['answer'] is ev['answer'])
        if kind in FIXED:
            if route=='learn':
                return learn.check(policy.data(p,limit),ev,limit)
            return route=='policy' and policy.check(policy.data(p,limit),ev,limit)
        if kind=='efx_profile':
            columns(p)
            return (route in ('draft','exchange','prices','compressed matching')
                    and set(ev)=={'answer','bundles'} and ev['answer']
                    and market.verify(p['values'],dict(status='sat',bundles=ev['bundles'])))
        if route=='cutoff':
            return kind=='efx_excess' and lift.verify(p,ev,limit)
        return route=='arithmetic' and arithmetic.verify(game(p,limit)[1]['sentence'],ev)
    except (Exhausted,ValueError,TypeError,KeyError,IndexError,ArithmeticError,
            AttributeError,RecursionError):
        return False


def apply(p,r,x=None,limit=CAP):
    require(verify(p,r,limit))
    kind,ev = p['kind'],r['evidence']
    if not r['answer']:
        if r['route']=='arithmetic':
            return population.refutation(game(p,limit)[1])
        if kind=='efx_excess':
            return dict(case=ev['case'],**ev['evidence']['proof'])
        return ev['proof']
    if kind=='efx_profile':
        return dict(bundles=ev['bundles'])
    if kind in FIXED:
        model = policy.data(p,limit)
        require(type(x) is dict and set(x)=={'values'})
        if r['route']=='unsat':
            return pick(model,x['values'])
        if r['route']=='learn':
            return learn.select(model,ev,x['values'])
        return policy.apply(model,ev,x['values'],limit)
    require(type(x) is dict and set(x)=={'values','supply'})
    if r['route']=='cutoff':
        b = lift.apply(p,ev,x['values'],x['supply'],limit)
    else:
        a,g = game(p,limit)
        b = population.recover(a,g,x['values'],x['supply'])
    return dict(bundles=b)


def build(p,target,limit=CAP):
    require(nat(limit))
    if target=='arithmetic':
        return game(p,limit)[1]['sentence']
    if target=='catalog':
        return catalog(p,limit)
    return export.compile_target(policy.data(p,limit),target,limit)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action',choices=['plan','solve','verify','apply','build','decode'])
    parser.add_argument('problem')
    parser.add_argument('files',nargs='*')
    parser.add_argument('--limit',type=int,default=CAP)
    parser.add_argument('--via',default='auto')
    parser.add_argument('--target',default='cnf')
    parser.add_argument('--quotes',action='store_true')
    a = parser.parse_args()
    try:
        p = routes.load(a.problem)
        xs = list(map(routes.load,a.files))
        cap = a.limit
        require(nat(cap) and len(xs) in dict(plan=[0],solve=[0],verify=[1],
                apply=[1,2],build=[0],decode=[1])[a.action])
        if a.action=='plan':
            z = plan(p,cap,a.quotes)
        elif a.action=='solve':
            z = solve(p,cap,a.via)
        elif a.action=='verify':
            z = verify(p,xs[0],cap)
        elif a.action=='apply':
            z = apply(p,*xs,limit=cap)
        elif a.action=='decode':
            z = export.decode(policy.data(p,cap),xs[0],cap)
        else:
            z = build(p,a.target,cap)
        print(json.dumps(z))
    except (Exhausted,RecursionError) as err:
        print(json.dumps(dict(status='unknown',reason=str(err))))
    except (ValueError,TypeError,KeyError,IndexError,OSError) as err:
        parser.error(str(err))


if __name__=='__main__':
    main()
~~~

## transfer_engine.py

~~~python
"""Register checked transfers in the Universal Engine. Preparation is opt-in."""
import sys
from copy import deepcopy
import engine
import transfer

_ready = {}


def prepare(atom, result=None):
    """Search once or import a certificate. Never promise an unchecked decision."""
    if result is None:
        result = transfer.solve(atom)
    if not transfer.verify(atom,result):
        return False
    _ready[engine.identity(atom)] = deepcopy(result)
    return True


def recognizes(atom):
    return engine.identity(atom) in _ready


def bounds(atom):
    return transfer.plan(atom)


def solve(atom):
    if recognizes(atom):
        return deepcopy(_ready[engine.identity(atom)])
    try:
        r = transfer.solve(atom)
        return r if 'answer' in r else None
    except (TypeError,KeyError,IndexError,ValueError):
        return None


def verify(atom,result):
    return transfer.verify(atom,result)


def register():
    module = sys.modules[__name__]
    if any(engine.MODULES.get(k,module) is not module for k in transfer.KINDS):
        raise ValueError('transfer kind already registered')
    for k in transfer.KINDS:
        engine.MODULES[k] = module


register()
if __name__=='__main__':
    raise SystemExit(engine.main())
~~~
