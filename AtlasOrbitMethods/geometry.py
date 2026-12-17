"""Exact threshold tests for independent symmetric slice spaces. See Geometry.md."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement as multisets
from math import comb, gcd

__all__ = ["solve", "recognizes", "verify", "examples"]


def _scalar(x):
    if type(x) not in (int, str):
        raise ValueError
    return Q(x)


def _echelon(rows):
    """Sparse row echelon basis with normalized leading coefficients."""
    E = {}
    for row in rows:
        p = dict(row)
        while p:
            k = min(p)
            a = p[k]
            if k not in E:
                E[k] = {j: Q(b, a) for j, b in p.items() if b}
                break
            for j, b in E[k].items():
                v = p.get(j, 0) - a*b
                if v:
                    p[j] = v
                else:
                    p.pop(j, None)
    return E


def _parse(problem):
    if not isinstance(problem, dict) or problem.get("kind") != "geometry":
        raise ValueError
    if set(problem) - {"kind", "slices", "field", "power"}:
        raise ValueError
    field = problem.get("field", "complex")
    power = problem.get("power", 1)
    if field not in ("real", "complex") or type(power) is not int or power < 1:
        raise ValueError
    S = problem["slices"]
    if not isinstance(S, list) or not S or not isinstance(S[0], list):
        raise ValueError
    n, r = len(S[0]), len(S)
    if not n or r > n*(n+1)//2:
        raise ValueError
    rows = []
    for M in S:
        if not isinstance(M, list) or len(M) != n or any(
                not isinstance(row, list) or len(row) != n for row in M):
            raise ValueError
        a = [[_scalar(x) for x in row] for row in M]
        if any(a[i][j] != a[j][i] for i, j in combinations(range(n), 2)):
            raise ValueError
        rows.append({(i,j): a[i][j] for i,j in multisets(range(n),2) if a[i][j]})
    if len(_echelon(rows)) != r:
        raise ValueError
    return n, r, rows, field


def _coordinates(rows):
    support = set().union(*rows)
    return len(support) == len(rows) and all(
        (i,i) in support and (j,j) in support for i,j in support)


def _minors(n, rows):
    cells = {}
    for s, M in enumerate(rows):
        for (i,j), v in M.items():
            cells.setdefault((i,j), []).append((s, v))
            if i != j:
                cells.setdefault((j,i), []).append((s, v))
    pairs = list(combinations(range(n), 2))
    for p, (i,j) in enumerate(pairs):
        for a,b in pairs[p:]:
            row = {}
            for k,l,sign in ((a,b,1),(b,a,-1)):
                for s,x in cells.get((i,k), ()):
                    for t,y in cells.get((j,l), ()):
                        h = (s,t) if s <= t else (t,s)
                        row[h] = row.get(h, 0) + sign*x*y
            yield {h: v for h,v in row.items() if v}


def _next(E, r):
    return _echelon({tuple(sorted(k+(i,))): v for k,v in p.items()}
                    for p in E.values() for i in range(r))


def _quotient(E, r):
    forms = list(multisets(range(r), 2))
    free = [k for k in forms if k not in E]
    d = len(free)
    coords = {k: [int(i == j) for i in range(d)] for j,k in enumerate(free)}
    for k in sorted(E, reverse=True):
        row = [0]*d
        for m,b in E[k].items():
            if m != k:
                _add(row, coords[m], -b)
        coords[k] = row
    return [[coords[min(i,j),max(i,j)] for j in range(r)] for i in range(r)]


def _add(a, b, c):
    if c:
        for i,x in enumerate(b):
            if x:
                a[i] += c*x


def _combination(v, rows):
    a = [0]*len(rows[0])
    for x,row in zip(v,rows):
        _add(a, row, x)
    return a


def _invert(rows):
    n = len(rows)
    a = [list(row)+[int(i==j) for j in range(n)] for i,row in enumerate(rows)]
    for k in range(n):
        p = next((i for i in range(k,n) if a[i][k]), None)
        if p is None:
            return None
        a[k], a[p] = a[p], a[k]
        a[k] = [Q(v,a[k][k]) if v else 0 for v in a[k]]
        for i in range(n):
            if i != k:
                _add(a[i],a[k],-a[i][k])
    return [row[n:] for row in a]


def _chart(B, h):
    # All coefficient vectors are rows. Invert multiplication by h.
    inv = _invert([_combination(h,row) for row in B])
    if inv is None:
        return None
    return [[_combination(b,inv) for b in row] for row in B]


def _mul(A, x, y):
    a = [0]*len(A)
    for i,v in enumerate(x):
        if v:
            _add(a, _combination(y,A[i]),v)
    return a


def _associative(A):
    # Clearing one common denominator preserves the associativity equations.
    scale = 1
    for M in A:
        for row in M:
            for a in row:
                scale = (scale // gcd(scale, a.denominator))*a.denominator
    A = [[[a.numerator*(scale//a.denominator) for a in row] for row in M] for M in A]
    r = len(A)
    for i,j in combinations(range(r),2):
        for k in range(r):
            if _combination(A[j][k], A[i]) != _combination(A[i][k], A[j]):
                return False
    return True


def _trace(A):
    t = [sum(row[j] for j,row in enumerate(M)) for M in A]
    return [[sum(a*b for a,b in zip(t,row) if a and b) for row in M] for M in A]


def _psd(B):
    a = [row[:] for row in B]
    for i in range(len(a)):
        p = a[i][i]
        if p < 0 or not p and any(a[i][i+1:]):
            return False
        if p:
            for j in range(i+1,len(a)):
                if a[j][i]:
                    _add(a[j],a[i],-Q(a[j][i],p))
    return True


def _kernel(B):
    n = len(B)
    E = _echelon({i:x for i,x in enumerate(row) if x} for row in B)
    for j in range(n):
        if j not in E:
            v = [0]*n
            v[j] = 1
            for i in sorted(E,reverse=True):
                v[i] = -sum(v[k]*x for k,x in E[i].items() if i != k and v[k])
            yield v


def _cyclic(A, h, g):
    v = h
    rows = []
    for _ in range(len(A)):
        rows.append({i:x for i,x in enumerate(v) if x})
        v = _mul(A,v,g)
    return len(_echelon(rows)) == len(A)


def _moment(r, t):
    return [t**i for i in range(r)]


def _result(route, yes, cost, exact=False, **data):
    return {"answer":yes,"work":cost,
            "certificate":{"route":route, "exact_at_threshold":exact, **data}}


def _shape(A, h, B):
    """Recognize a local algebra with a standard monomial basis."""
    n = len(A)
    if len(list(_kernel(B))) != n-1:
        return None
    gens = []
    for i in range(n):
        v = [int(j==i) for j in range(n)]
        _add(v, h, -Q(sum(B[i][j]*h[j] for j in range(n)), n))
        gens.append(v)
    # Keep a coordinate basis modulo the square of the maximal ideal.
    def row(v):
        return {i:x for i,x in enumerate(v) if x}
    basis = list(_echelon(row(_mul(A,x,y)) for x,y in multisets(gens,2)).values())
    selected = []
    for i,v in enumerate(gens):
        if len(_echelon(basis+[row(v)])) > len(basis):
            selected.append(i)
            basis.append(row(v))
    # Each nonzero product in sorted order must add a dimension.
    seen = [row(h)]
    todo = [(0,h)]
    while todo:
        j,v = todo.pop()
        for k in range(j,len(selected)):
            p = _mul(A,v,gens[selected[k]])
            if any(p):
                seen.append(row(p))
                if len(seen) > n or len(_echelon(seen)) < len(seen):
                    return None
                todo.append((k,p))
    return selected if len(seen) == n else None


def _algebra(A, h, field, work, planning):
    """At planning time stop at structural coverage, without trying generators."""
    if not _associative(A):
        return _result("nonassociative",False,work,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return _result("trace", False, work, chart=h)
    rad = list(_kernel(B))
    if all(not any(_mul(A,x,y)) for x,y in multisets(rad,2)):
        return _result("square_zero",True,work,not rad,chart=h)
    shape = _shape(A,h,B)
    if shape is not None:
        return _result("monomial",True,work,False,chart=h,generators=shape)
    r = len(A)
    # Try the individual coordinates, then a finite moment curve.
    for i in range(r+1+(r-1)*(comb(r,2)+r)):
        g = ([int(j==i) for j in range(r)] if i < r else _moment(r,i-r+1))
        if _cyclic(A,h,g):
            return _result("cyclic",True,work,False,chart=h,generator=g)
    return None


def _run(problem, planning):
    n,r,rows,field = _parse(problem)
    if _coordinates(rows):
        return _result("coordinates",True,n*n*r,True)
    if planning and r <= 2:
        return True
    # Units of work are source entries and generated coefficient rows.
    w = n*n*r
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    s = comb(r+1,2)-len(E)
    if s < r:
        return _result("deficit",False,w,degree=2,dimension=s)
    if s == r:
        B = _quotient(E,r)
        for t in range(1+r*(r-1)):
            h = _moment(r,t)
            A = _chart(B,h)
            if A is not None:
                ans = _algebra(A,h,field,w,planning)
                if ans is not None or planning:
                    return ans
                break
    if planning:
        return None
    for j in range(3,7):
        count = comb(r+j-1,j)
        if count > 600:
            break
        w += len(E)*r
        E = _next(E,r)
        s = count-len(E)
        if s < r:
            return _result("deficit",False,w,degree=j,dimension=s)
    return None


def recognizes(problem_dict):
    """Guaranteed coverage. False allows further optional searches."""
    try:
        return _run(problem_dict,True) is not None
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return False


def solve(problem_dict):
    """Return a certificate at every positive grouped power, or None."""
    try:
        return _run(problem_dict,False)
    except (KeyError,TypeError,ValueError,ZeroDivisionError):
        return None

def _check(problem, result):
    """Check one submitted witness directly, without a chart or generator search."""
    if type(result) is not dict or set(result) != {"work","certificate","answer"}:
        return False
    if type(result["answer"]) is not bool or type(result["work"]) is not int:
        return False
    c = result["certificate"]
    if type(c) is not dict or type(c["exact_at_threshold"]) is not bool:
        return False
    tag = c["route"]
    n,r,rows,field = _parse(problem)
    w = n*n*r
    if tag == "coordinates":
        return _coordinates(rows) and result == _result(tag,True,w,True)
    p = comb(n,2)
    w += p*(p+1)//2
    E = _echelon(_minors(n,rows))
    if tag == "deficit":
        j = c["degree"]
        if type(j) is not int or not 2 <= j <= 6 or type(c["dimension"]) is not int:
            return False
        for _ in range(3,j+1):
            w += len(E)*r
            E = _next(E,r)
        s = comb(r+j-1,j)-len(E)
        return s < r and result == _result(tag,False,w,degree=j,dimension=s)
    if comb(r+1,2)-len(E) != r:
        return False
    h = c["chart"]
    if type(h) is not list or len(h) != r or any(type(x) is not int for x in h):
        return False
    A = _chart(_quotient(E,r),h)
    if A is None:
        return False
    if not _associative(A):
        return result == _result("nonassociative",False,w,chart=h)
    B = _trace(A)
    if field == "real" and not _psd(B):
        return result == _result("trace",False,w,chart=h)
    rad = list(_kernel(B))
    data = {"chart":h}
    if tag == "square_zero":
        if any(any(_mul(A,x,y)) for x,y in multisets(rad,2)):
            return False
    elif tag == "cyclic":
        g = c["generator"]
        if type(g) is not list or len(g) != r or any(type(x) is not int for x in g):
            return False
        if not _cyclic(A,h,g):
            return False
        data["generator"] = g
    elif tag == "monomial":
        chosen = c["generators"]
        if type(chosen) is not list or any(type(x) is not int for x in chosen):
            return False
        if _shape(A,h,B) != chosen:
            return False
        data["generators"] = chosen
    else:
        return False
    return result == _result(tag,True,w,not rad,**data)


def verify(problem_dict, result_dict):
    try:
        return _check(problem_dict,result_dict)
    except (KeyError,TypeError,ValueError,ZeroDivisionError,IndexError,OverflowError):
        return False


def _staircase(words):
    return [[[int(tuple(a+b for a,b in zip(x,y)) == z)
              for x in words] for y in words] for z in words]


def examples():
    """Inputs are dense arrays of slices. Answers concern border rank."""
    def case(S, yes, **kw):
        return (dict(kind="geometry",slices=S,**kw),yes)
    pencil = [[[1,0],[0,-1]],[[0,1],[1,0]]]
    tangent = _staircase([(0,),(1,)])
    return [
        case([[[1,0],[0,1]]],False),
        case(tangent,True,field="real",power=7),
        case(pencil,False,field="real"),
        case(pencil,True,field="complex"),
        case(_staircase([(i,) for i in range(4)]),True),
        case(_staircase([(0,0),(1,0),(0,1),(1,1)]),True,field="real"),
        case([[[1,0,0],[0,1,0],[0,0,0]],[[0,0,0],[0,1,0],[0,0,1]]],False),
        case([[[1,0],[0,0]],[[0,1],[1,0]],[[0,0],[0,1]]],True)
    ]
