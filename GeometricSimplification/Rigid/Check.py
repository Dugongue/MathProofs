"""Exact finite checks of limiting spans. Python 3, standard library."""
from fractions import Fraction as F
from itertools import combinations

def det(rows):
    m = [list(map(F, r)) for r in rows]
    n = len(m)
    val = 1
    for j in range(n):
        i = next((i for i in range(j, n) if m[i][j]), None)
        if i is None:
            return 0
        if i != j:
            m[i], m[j] = m[j], m[i]
            val = -val
        val *= m[j][j]
        for k in range(j+1, n):
            c = m[k][j]/m[j][j]
            m[k] = [a-c*b for a, b in zip(m[k],m[j])]
    return val

def add(*vs):
    return tuple(map(sum, zip(*vs)))

def scale(c, v):
    return tuple(c*x for x in v)

def outer(u, v):
    return tuple(x*y for x in u for y in v)

def simple(M):
    return all(M[i*4+j]*M[k*4+l] == M[i*4+l]*M[k*4+j]
               for i,k in combinations(range(4),2)
               for j,l in combinations(range(4),2))

def top(M):
    return tuple(M[4*i+j] for i in range(3) for j in range(3))

def check():
    G = ((1,1,1,0), (1,2,3,0), (1,3,6,0))
    assert det([[F(1,x) for x in v[:3]] for v in G]) == -F(1,36)
    assert det([row[:3] for row in G]) == 1
    b = (1,2,4,0)
    E = [tuple(int(i==j) for j in range(4)) for i in range(4)]
    rows = [outer(e,g) for e,g in zip(E,G)]
    cols = [outer(g,e) for e,g in zip(E,G)]
    assert add(*rows) == add(*cols)
    D = outer(E[0], E[0])
    assert det([top(v) for v in rows+cols[:2]+[outer(e,b) for e in E[:3]]+[D]]) == -24
    for v in [b,E[3]]:
        assert all(not simple(add(outer(E[0],v),outer(E[1],w))) for w in [*G,*E[:3]])
    Yp = add(D, outer(E[3], b))
    Ym = add(D, outer(E[3], E[3]))
    assert not simple(Yp) and not simple(Ym)
    assert (Yp[-1],Ym[-1]) == (0,1)

    for t in map(F,(-17,-4,-1,1,3,5,11)):
        row1 = outer(E[0], add(G[0],scale(t,E[0])))
        columns = [outer(add(g,scale(-t*bi,E[3])),e)
                   for g,bi,e in zip(G,b,E)]
        assert all(simple(x) and any(x) for x in [row1,*columns])
        assert scale(1/t,add(row1,*rows[1:],scale(-1,add(*columns)))) == Yp

        # For the enlarged list the first quotient kills the spectator,
        # while the second quotient kills the whole fourth row.
        row1 = outer(E[0],add(G[0],scale(t**4,E[0])))
        col1 = outer(add(G[0],scale(t*t,E[3])),E[0])
        spectator = outer(E[3],add(E[0],scale(t*t,E[3])))
        assert all(simple(x) and any(x) for x in [row1,col1,spectator])
        rel = add(row1,*rows[1:],scale(-1,add(col1,*cols[1:])))
        assert add(scale(t**-4,rel),scale(t**-2,spectator)) == Ym

    checked = 0
    for sign in (1,-1):
        for n in range(1,13):
            T = [(i*n+i*i-2*i+3) % 11 - 5 for i in range(16)]
            R = [[F(T[4*i+j]+sign*T[4*j+i],2)
                  for j in range(4)] for i in range(4)]
            X = [[F(i==j) for j in range(2)] +
                 [sign*R[i][j]/(2 if i<2 else 1) for j in range(2)]
                 for i in range(4)]
            for i,j in ((i,j) for i in range(4) for j in range(4)):
                val = sum(X[i][k]*X[j][k+2]+sign*X[i][k+2]*X[j][k] for k in range(2))
                assert val == (R[i][j] if min(i,j)<2 else 0)
                checked += 1
    print("Six-point determinants verified. Seven exact samples each of one- and two-layer lifts passed.")
    print(checked,"symmetric and alternating frame entries checked.")

def check_greedy():
    """Exhaust all multisets of four prescribed factor pairs in F_2^2."""
    from itertools import combinations_with_replacement, product
    from functools import lru_cache
    def subsets(s):
        a = s
        while a:
            yield a
            a = (a - 1) & s
        yield 0

    def span(s, x):
        # 0 for the zero space, 4 for the plane, 1..3 for the lines.
        if not s:
            return x
        return s if x in (0, s) else 4

    dim = (0, 1, 1, 1, 2)
    dual = ((1, 2), (2,), (1,), (3,), ())

    def atom(u, v):
        # Two bits per matrix row.
        return v * ((u & 1) + 4 * (u >> 1))

    @lru_cache(None)
    def rank(a, b, m):
        if a == b == 0:
            x, y = m & 3, m >> 2
            return int(bool(x)) + int(bool(y) and x != y)
        return int(any(bin(m & atom(u, v)).count('1') % 2
                       for u in dual[a] for v in dual[b]))

    @lru_cache(None)
    def targets(a, b, d, x):
        return sum(1 << m for m in range(16) if rank(a, b, m ^ x) <= d)

    count = 0
    for pairs in combinations_with_replacement(product(range(4), repeat=2), 4):
        A, B, X = [[0]*16 for _ in range(3)]
        for s in range(1, 16):
            t = s & (s-1)
            u, v = pairs[(s ^ t).bit_length()-1]
            A[s], B[s] = span(A[t], u), span(B[t], v)
            X[s] = X[t] ^ atom(u, v)
        solved, terminal = {}, {}
        for s in reversed(range(16)):
            a, b = A[s], B[s]
            d = bin(s).count('1') - dim[a] - dim[b]
            if d < 0:
                continue
            solved[s] = 0
            greedy = []
            for l in subsets(15 ^ s):
                solved[s] |= targets(a, b, d, X[l])
                r = rank(a, b, X[l])
                if l and r <= d:
                    solved[s] |= solved[s | l]
                    if not r:
                        greedy.append(s | l)
            terminal[s] = terminal[greedy[0]] if greedy else s
            for step in greedy:
                assert terminal[step] == terminal[s]
                assert solved[step] == solved[s]
        count += 1
    assert count == 3876
    print(count, "four-pair multisets over F_2 checked against all 16 targets.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    check()
    check_greedy()
