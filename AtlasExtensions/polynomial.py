"""Primitive diagonal equations over prime polynomial rings."""
from fractions import Fraction
from itertools import combinations, product
from math import comb, gcd, isqrt, prod
import json


ONE = (1,)


def _trim(a):
    while a and not a[-1]:
        a.pop()
    return tuple(a)


def _plus(a, b, p, sign=1):
    c = list(a) + [0] * max(0, len(b) - len(a))
    for j, x in enumerate(b):
        c[j] = (c[j] + sign*x) % p
    return _trim(c)


def _times(a, b, p):
    if not a or not b:
        return ()
    c = [0] * (len(a) + len(b) - 1)
    for j, x in enumerate(a):
        if x:
            for k, y in enumerate(b):
                c[j+k] = (c[j+k] + x*y) % p
    return _trim(c)


def _power(a, n, p):
    b = ONE
    while n:
        if n & 1:
            b = _times(b, a, p)
        n //= 2
        if n:
            a = _times(a, a, p)
    return b


def _divide(a, b, p):
    r = list(a)
    q = [0] * max(0, len(a)-len(b)+1)
    inv = pow(b[-1], -1, p)
    while len(r) >= len(b):
        j = len(r) - len(b)
        q[j] = t = r[-1]*inv % p
        for k, x in enumerate(b):
            r[j+k] = (r[j+k] - t*x) % p
        while r and not r[-1]:
            r.pop()
    return tuple(q), tuple(r)


def _monic(a, p):
    return _times(a, (pow(a[-1], -1, p),), p)


def _gcd(a, b, p):
    while b:
        a, b = b, _divide(a, b, p)[1]
    return _monic(a, p)


def _jet(a, j, p):
    return _trim([comb(k, j)*a[k] % p for k in range(j, len(a))])


def _layers(f, p):
    """Disjoint squarefree blocks, each tagged by its multiplicity."""
    f, scale = _monic(f, p), 1
    while f != ONE:
        g = _gcd(f, _jet(f, 1, p), p)
        w = _divide(f, g, p)[0]
        i = 1
        while w != ONE:
            v = _gcd(w, g, p)
            block = _divide(w, v, p)[0]
            if block != ONE:
                yield block, scale*i
            w, g = v, _divide(g, v, p)[0]
            i += 1
        f, scale = g[::p], scale*p


def _next(state, p):
    out = []
    for n, unit, layers in state:
        d = gcd(n, p)
        after = []
        for u, e in layers:
            if e % d:
                return None
            j = 0 if d == p else -e*pow(n, -1, p) % p
            after.append((u, (e+n*j)//p))
        out.append((n//d, unit, tuple(after)))
    return tuple(out)


def _parse(a):
    def need(b):
        if not b:
            raise ValueError("unsupported polynomial equation")
    need(type(a) is dict and set(a) <= {"kind", "p", "coeff", "exp",
                                        "ask", "zeros", "residue"})
    need(a.get("kind") == "polynomial")
    p, cs, ns = a.get("p"), a.get("coeff"), a.get("exp")
    need(type(p) is int and p >= 2 and all(p % j for j in range(2, isqrt(p)+1)))
    need(type(cs) is list and type(ns) is list and len(cs) == len(ns) >= 3)
    need(all(type(c) is list and c and c[-1] and
             all(type(x) is int and 0 <= x < p for x in c) for c in cs))
    need(all(type(n) is int and n > 0 for n in ns))
    need(a.get("ask", "exists") in ("exists", "infinite"))
    z = a.get("zeros", 0)
    need(type(z) is int and 0 <= z <= len(cs)-3)
    r = a.get("residue", [0, 1])
    need(type(r) is list and len(r) == 2 and all(type(x) is int for x in r)
         and 0 <= r[0] < r[1])
    slope = Fraction(0)
    for n in ns:
        while n % p == 0:
            n //= p
        slope += Fraction(len(ns)-2, n)
    need(slope < 1)
    return p, cs, ns, z, r


def recognizes(a):
    try:
        _parse(a)
        return True
    except (TypeError, ValueError):
        return False


def _cut(state):
    w = len(state)-2
    c = [sum((len(u)-1)*e for u, e in layers) for _, _, layers in state]
    r = sum((len(u)-1)*min(w, e) for _, _, layers in state for u, e in layers)
    slope = sum(Fraction(w, n) for n, _, _ in state)
    offset = sum(Fraction(w*x, row[0]) for x, row in zip(c, state))
    d = (r - w*(w+1)//2 - offset) // (1-slope)
    return d, [(d-x)//row[0] for x, row in zip(c, state)]


def _depth(h, period, residue):
    a, b = residue
    if not period:
        return [h, 0] if h % b == a else None
    g = gcd(period, b)
    if (a-h) % g:
        return None
    k = (a-h)//g * pow(period//g, -1, b//g) % (b//g)
    return [h + period*k, period*(b//g)]


def _states(a):
    p, cs, ns, z, residue = _parse(a)
    initial = [(n, c[-1], tuple(_layers(tuple(c), p))) for c, n in zip(cs, ns)]
    for m in range(len(cs)-z, len(cs)+1):
        for support in combinations(range(len(cs)), m):
            row = tuple(initial[i] for i in support)
            seen = {}
            while row is not None and row not in seen:
                seen[row] = len(seen)
                row = _next(row, p)
            first = seen.get(row, len(seen))
            for state, h in seen.items():
                period = 0 if h < first else len(seen)-first
                depths = _depth(h, period, residue)
                if depths is not None:
                    d, caps = _cut(state)
                    yield state, dict(support=list(support), depths=depths,
                                      degree_bound=d, variable_bounds=caps)


def bounds(a):
    p = _parse(a)[0]
    cases = 0
    estimates = 0
    for _, row in _states(a):
        cases += 1
        estimates += prod(p**(max(-1, b)+1)-1 for b in row["variable_bounds"])
    return dict(law="Frobenius descent and Hasse determinants",
                depth_classes=cases, seed_box_bound=hex(estimates))


def _minor(terms, p):
    """Alternating expansion indexed by the set of used columns."""
    n = len(terms)-1
    sums = {0: ONE}
    for j in range(n):
        nxt = {}
        jets = [_jet(a, j, p) for a in terms[:-1]]
        for mask, v in sums.items():
            for k, jet in enumerate(jets):
                if mask >> k & 1:
                    continue
                dest = mask | (1 << k)
                sign = (-1)**((mask >> k).bit_count())
                nxt[dest] = _plus(nxt.get(dest, ()), _times(v, jet, p), p, sign)
        sums = nxt
    return sums[(1 << n)-1]


def _terms(row, b, p):
    n, unit, layers = row
    c = (unit,)
    for f, e in layers:
        c = _times(c, _power(f, e, p), p)
    out = {}
    for low in product(range(p), repeat=b+1):
        y = _trim(list(low))
        if y:
            term = _times(c, _power(y, n, p), p)
            out.setdefault(term, y)
    return out


def _partials(tables, p):
    for terms in product(*tables):
        total = ()
        for f in terms:
            total = _plus(total, f, p)
        yield total, terms


def _join(tables, p):
    split = len(tables)//2
    index = {}
    for total, left in _partials(tables[:split], p):
        index.setdefault(total, []).append(left)
    for total, right in _partials(tables[split:], p):
        for left in index.get(_plus((), total, p, -1), ()):
            yield left + right


def _count(state, caps, p):
    if min(caps) < 0:
        return 0, None
    tables = [_terms(row, b, p) for row, b in zip(state, caps)]
    found, sample = 0, None
    for terms in _join(tables, p):
        g = terms[0]
        for f in terms[1:]:
            g = _gcd(g, f, p)
        if g == ONE and _minor(terms, p):
            found += 1
            if sample is None:
                sample = [list(f) for f in terms]
    return found * prod(gcd(n, p-1) for n, _, _ in state), sample


def solve(a):
    if not recognizes(a):
        return None
    p = a["p"]
    trace, finite, infinite = [], 0, False
    for state, record in _states(a):
        count, sample = _count(state, record["variable_bounds"], p)
        record.update(count_per_depth=hex(count), reduced_terms=sample)
        if record["depths"][1]:
            infinite |= count > 0
        else:
            finite += count
        trace.append(record)
    yes = infinite if a.get("ask") == "infinite" else infinite or finite > 0
    return dict(answer=yes, total="infinite" if infinite else hex(finite),
                certificate=trace)


def verify(a, result):
    """Full deterministic replay, including negative and infinite claims."""
    if not recognizes(a) or type(result) is not dict:
        return False
    def canonical(data):
        return json.dumps(data, sort_keys=True, allow_nan=False, separators=(",", ":"))
    try:
        return canonical(result) == canonical(solve(a))
    except (ValueError, TypeError, RecursionError):
        return False


def examples():
    p = dict(kind="polynomial",p=2,coeff=[[1],[0,1],[1,1]],exp=[5]*3,ask="infinite")
    return [(p,True),(dict(p,exp=[10]*3),False)]
