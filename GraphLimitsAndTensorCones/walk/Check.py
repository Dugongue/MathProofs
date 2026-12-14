"""Diagnostic runs. The rational prefix calculation is also a finite proof certificate."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations

def ladder():
    # 2j+a is rail a at level j. Used edge set as unordered pairs.
    live = {(2, frozenset([(0,2)])): 1}
    success = failure = 0
    for t in range(1, 15):
        following = defaultdict(int)
        success *= 6
        failure *= 6
        for (x,used),weight in live.items():
            adj = {y:tuple(sorted((x,y))) for y in (x-2,x+2,x^1)}
            options = [y for y in adj if adj[y] not in used] or list(adj)
            for y in options:
                w = weight*(6//len(options))
                if y == 1:
                    success += w
                elif y == 0:
                    failure += w
                else:
                    following[y,used.union([adj[y]])] += w
        live = following
        assert success+failure+sum(live.values()) == 6**t
        if t%2==0:
            print(t,success,6**t,F(success,6**t))
    assert 500*success > 251*6**14
ladder()


def solve(a):
    b = [[F(x) for x in row] for row in a]
    for i in range(len(a)):
        j = next(j for j in range(i,len(a)) if b[j][i])
        b[i],b[j] = b[j],b[i]
        b[i] = [x/b[i][i] for x in b[i]]
        for j in range(len(a)):
            if i!=j:
                b[j] = [x-b[j][i]*y for x,y in zip(b[j],b[i])]
    return [row[-1] for row in b]

def check(n,edges):
    d = [[] for _ in range(n)]
    for i,(x,y) in enumerate(edges):
        d[x].append((y,i))
        d[y].append((x,i))
    ct = {}
    for mask in range((1<<len(edges))-1,-1,-1):
        a = []
        for x in range(n):
            nxt = [(y,i) for y,i in d[x] if not (mask>>i & 1)]
            row = [0]*(n+1)
            if nxt:
                row[x] = len(nxt)
                row[-1] = sum(1+ct[mask|1<<i][y] for y,i in nxt)
            elif mask == (1<<len(edges))-1:
                row[x] = 1
            else:
                row[x] = row[-1] = len(d[x])
                for y,i in d[x]:
                    row[y] -= 1
            a.append(row)
        ct[mask] = solve(a)
    m = len(edges)
    assert max(ct[0]) <= m+4*m*(n-1)
    return max(ct[0])

count = 0
for n in range(2,5):
    all_edges = list(combinations(range(n),2))
    for mask in range(1,1<<len(all_edges)):
        edges = [e for i,e in enumerate(all_edges) if mask>>i & 1]
        reached = {0}
        for _ in range(n):
            for x,y in edges:
                if x in reached or y in reached:
                    reached.update((x,y))
        if len(reached)==n:
            check(n,edges)
            count += 1
assert count == 43
print("Exact greedy edge cover bound on connected labeled graphs:",count)

for r in range(1,20):
    n = 1+2*r
    a = [list(range(1,n))]+[[0,1+((v-1)^1)] for v in range(1,n)]
    assert all(sum(F(1,len(a[x])*len(a[y])) for y in a[x] if 0 in a[y])>=F(1,4)
               for x in range(n))
    assert F(len(a[0]),sum(map(len,a))) == F(1,3)
print("Hub graph minorization and stationary masses: 19 cases")
