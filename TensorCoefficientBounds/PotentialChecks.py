"""Exact finite tests for the local inequalities in Potential.md. Run without -O."""
from itertools import combinations_with_replacement, permutations, product

ROWS = (0, 1, 2)
ORDERS = tuple(permutations(ROWS))


def local_check(n):
    # The second component gives the chosen minor row, or -1 on full packets.
    fulls = [((i, j, n-i-j), -1) for i in range(n+1) for j in range(n-i+1)]
    pairs = []
    for a,b,c in ORDERS:
        for e in range(n//2+1):
            p = [-1]*3
            p[a], p[b] = n-e, e
            pairs.append((tuple(p), b))

    def classify(d, p, c):
        a,b = (i for i in ROWS if i != c)
        if p[c] == -1 and d[a] < p[a] and d[b] < p[b]:
            if d[c] <= min(p[a], p[b]):
                return "I"
            if d[c] > max(p[a], p[b]):
                return "L"
            return "M"
        if 0 <= 2*p[c] < d[c] and max(p[a]+d[b], p[b]+d[a]) > n:
            return "O"
        return "-"

    classes = {(d,p,c):classify(d,p,c)
               for (d,_),(p,_),c in product(fulls,fulls+pairs,ROWS)}
    count = [0, 0, 0]
    for m in (1, 2, 3):
        for fs in combinations_with_replacement(fulls,m):
            for ps in product(pairs, repeat=3-m):
                if m == 1 and ps[0][0][ps[0][1]] > ps[1][0][ps[1][1]]:
                    continue
                t = tuple(p for p,_ in fs+ps)
                success = sum(min(t[0][i],t[1][j],t[2][k]) >= 0 and
                              t[0][i]+t[1][j]+t[2][k] < n for i,j,k in ORDERS)
                bound = 2**(m-1)
                error = 0
                for i in range(m):
                    d,f,p = t[i],t[(i+1)%3],t[(i+2)%3]
                    for k in ROWS:
                        s,r = classes[d,f,k],classes[d,p,k]
                        bound += {s,r} == {"I","O"}
                        bound -= s == r and s in ("I","O")
                if m == 2:
                    d,q,e = t
                    k = e.index(-1)
                    r,s = classes[d,e,k],classes[q,e,k]
                    if r in ("L","M") and s in ("L","M"):
                        bound -= sum(e[i] < min(d[k],q[k]) for i in ROWS if i != k)
                    if success > 2:
                        error = int(r == "M")+int(s == "M")
                if m == 1:
                    d,f,e = t
                    c,b = e.index(-1),ps[1][1]
                    a = 3-b-c
                    g = ps[0][1]
                    kind = classes[d,e,c]
                    if kind == "L":
                        bound += 1 if g == c else -1
                    if kind == "M":
                        bound += int(g == c and f[b] < 0)-int(g == b)
                        if f[a] < 0 and 0 <= f[c] < e[b] and success > 1:
                            error = 1
                assert success <= bound+error, (t,ps,success,bound,error)
                count[0 if not error else m] += 1
    print("Grid",n,"tests without error term, and each exceptional type",*count)


def compositions(total, size):
    if size == 1:
        yield (total,)
    else:
        for x in range(total+1):
            for tail in compositions(total-x,size-1):
                yield (x,)+tail


def gradient_check(total):
    count = 0
    for state in compositions(total,9):
        x = {p[:2]:v for p,v in zip(ORDERS,state[:6])}
        r = [sum(x[j,i] for j in ROWS if i != j) for i in ROWS]
        h = state[6:]
        # Differentiate each cubic term independently in the x[0,1] direction.
        derivative = 0
        for i,j,k in ORDERS:
            t = max(x[i,j]-r[k]-h[j], 0)
            u = max(x[i,j]-r[k]-r[i]-2*h[j], 0)
            assert 0 <= u <= t
            dx = int((i,j)==(0,1)) - int(k==1)
            derivative += -2*dx*t*t + (dx-int(i==1))*u*u
        q = r[2]-r[1]-r[0]
        expected = 2*max(x[0,2]-r[1]-h[2],0)**2-(q-2*h[2])**2
        assert derivative >= expected, (state,derivative,expected)
        count += 1
    print("Potential tests on the integer simplex of total",total,count)


if __name__ == "__main__":
    for n in range(1,11):
        local_check(n)
    gradient_check(12)
