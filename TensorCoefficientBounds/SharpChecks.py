"""Independent local arithmetic check for the sharp common-row packet bound."""
from itertools import combinations_with_replacement, permutations, product

ROWS = (0, 1, 2)
PERMS = list(permutations(ROWS))


def check(n):
    def kind(d, e, row):
        i = 3-row
        if e[row] == -1 and e[0] > d[0] and e[i] > d[i]:
            return "M" if d[row] >= e[i] else "I"
        if 0 <= 2*e[row] < d[row] and max(e[0]+d[i],e[i]+d[0]) > n:
            return "O"
        return "-"

    def success(t):
        count = 0
        for i,j,k in PERMS:
            a,b,c = t[0][i],t[1][j],t[2][k]
            count += min(a,b,c) >= 0 and a+b+c < n
        return count

    fulls = [(i,j,n-i-j) for i in range(n+1) for j in range(n+1-i)]
    pairs = [p for e in range(n//2+1) for p in [(n-e,e,-1),(n-e,-1,e)]]
    kinds = {(d,e,k):kind(d,e,k) for d,e,k in product(fulls,fulls+pairs,(1,2))}
    excluded = 0
    tested = 0
    for m in range(1,4):
        for d in combinations_with_replacement(fulls,m):
            for e in product(pairs,repeat=3-m):
                if m == 1 and max(e[0][1:]) > max(e[1][1:]):
                    continue
                t = d+e
                upper = 2**(m-1)
                actual = success(t)
                for i in range(m):
                    p,q = t[(i+1)%3], t[(i+2)%3]
                    for k in (1,2):
                        u,v = kinds[d[i],p,k],kinds[d[i],q,k]
                        upper += {u,v} == {"I","O"}
                        upper -= u == v and u in ("I","O")
                if m == 2:
                    k = e[0].index(-1)
                    active = sum(kinds[f,e[0],k]=="M" for f in d)
                    if actual > 2 and active:
                        assert d[0] != d[1]
                        assert any(max(f[1:]) > 2*min(f[1:]) for f in d)
                        excluded += 1
                        continue
                    upper -= active == 2
                if m == 1:
                    k = e[1].index(-1)
                    if kinds[d[0],e[1],k] == "M":
                        upper += -1 if e[0][k] == -1 else 1
                assert actual <= upper, (t,actual,upper)
                tested += 1
    print(n,tested,excluded)


if __name__ == "__main__":
    for denominator in range(1,15):
        check(denominator)
