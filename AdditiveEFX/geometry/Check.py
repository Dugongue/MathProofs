"""Deterministic exact tests of the mixed support construction. Type 0 is the coin."""
from fractions import Fraction as F
from math import ceil, floor
from random import Random
from collections import Counter

stats = Counter()

def solve(rows, regime, rng):
    v = [[F(x, max(r)) for x in r] for r in rows]
    n, t = len(v), len(v[0])
    I, T = range(n), range(t)
    P = [i for i in I if v[i][0]]
    Z = [i for i in I if not v[i][0]]
    assert P and Z
    q = len(Z)
    B = ceil(1 / min(x for r in v for x in r if x))
    K = t*B+6*t+2
    V = K+n+t*B+6*t+2
    R, Y = t*V+2*B+4, n+2*B+2
    L = B*R
    Q = B*(L+R)
    H = 64*t*(n*t+1)
    D = 2*H*(B*R+1)
    W = t*Q+2*n*t*D
    A = n*(2*W+2*B+V+Y+2)+n
    F0 = B*t*A
    X = t*(A+n)+n*F0
    G = X+F0+t*A+n
    M = A+2*n*B*G
    stock = [M+rng.randrange(n)] + [A+rng.randrange(n)+q*F0*(regime == 1)
                                     for z in range(1, t-2)] + [rng.randrange(1,8), rng.randrange(1,7)]
    J = [z for z in T if stock[z] >= A]
    quota = [(stock[z]-A)//q if z in J and z else 0 for z in T]
    a = [[0]*t for i in I]
    def value(i, x):
        return sum(v[i][z]*x[z] for z in T)
    def remaining(z):
        return stock[z]-sum(row[z] for row in a)
    def rotate(ids):
        while True:
            pred = {}
            for j in ids:
                for i in ids:
                    if value(i, a[j]) > value(i, a[i]):
                        pred[j] = i
                        break
                if j not in pred:
                    return j
            path = []
            while j not in path:
                path.append(j)
                j = pred[j]
            cyc = path[path.index(j):]
            old = [a[i] for i in cyc]
            for k, i in enumerate(cyc):
                a[i] = old[k-1]
    failed = [i for i in Z if sum(quota[z] for z in J if v[i][z]) < F0]
    assert bool(failed) == (regime == 2)
    if failed:
        J = [z for z in J if not v[failed[0]][z]]
    else:
        for i in Z:
            need = F0
            for z in sorted(J, key=lambda z: -v[i][z]):
                a[i][z] = min(need, quota[z])
                need -= a[i][z]
            assert need == 0
    S = [tuple(z for z in J if v[i][z]) for i in I]
    active = [i for i in Z if S[i]]
    idle = [i for i in Z if not S[i]]
    b = {i:min(S[i], key=v[i].__getitem__) for i in I if S[i]}
    h = {i:v[i][b[i]] for i in b}
    pool = [z for z in T if z not in J for _ in range(stock[z])]
    def pay(i, k):
        assert 0 <= k <= B
        for z in S[i]:
            a[i][z] += k if z == b[i] else B
    if failed:
        tok = [int(bool(S[i])) for i in I]
        def witness(items, ids):
            for i in ids:
                price = h.get(i, 0)
                if sum(price if z == -1 else v[i][z] for z in items) > value(i, a[i])+tok[i]*price:
                    return i
        def minimal(items, ids):
            items = items[:]
            for z in items[:]:
                rem = items[:]
                rem.remove(z)
                if witness(rem, ids) is not None:
                    items = rem
            return items
        while witness(pool, Z) is not None:
            items = minimal(pool, Z)
            i = witness(items, idle)
            if i is None:
                i = witness(items, active)
                ids = [j for j in active if S[j] == S[i]]
                items = minimal(items[1:]+[-1]*B, ids)
                i = witness(items, ids)
                assert -1 in items
                stats['token replacement'] += 1
            else:
                stats['inactive award'] += 1
            tok[i] = items.count(-1)
            for z in T:
                pool.extend([z]*a[i][z])
                a[i][z] = items.count(z)
                for _ in range(a[i][z]):
                    pool.remove(z)
        for i in active:
            pay(i, tok[i])
    f = [pool.count(z) for z in T]
    assert all(value(i,a[i]) >= value(i,f) for i in Z)
    d = floor(max(value(i,f)/v[i][0] for i in P))
    r = {i:(value(i,f)-d*v[i][0])/h[i] for i in P}
    w = max(P, key=r.get)
    a[w] = f
    for i in P:
        if i != w:
            a[i][0] = d
        pay(i, 0 if i == w else ceil(r[w]))

    def menus(ids, cheap):
        for z in J:
            for i in ids:
                if v[i][z]:
                    a[i][z] += Q
                else:
                    a[i][max(J,key=v[i].__getitem__)] += L
        if not cheap:
            return
        upper = 1+F(1,64*t)
        cuts = sorted([F(1),upper]+[v[i][z]/h[i] for i in ids for z in S[i]
                                   if v[i][z]/h[i] <= upper])
        _, theta = max((y-x, (y+x)/2) for x,y in zip(cuts,cuts[1:]))
        E = ceil(D*theta)
        for support in sorted(set(S[i] for i in ids)):
            for z in support:
                for i in ids:
                    y = min(support, key=v[i].__getitem__)
                    for j in S[i]:
                        a[i][j] += 2*D
                    j, amount = (z,D) if D*v[i][z] < E*v[i][y] else (y,E)
                    if j in S[i]:
                        a[i][j] -= amount
        return {i:tuple(z for z in S[i] if v[i][z]/h[i] < theta) for i in ids}
    menus(P, False)
    for i in active:
        for z in S[i]:
            a[i][z] += max(a[j][z] for j in P)
    near = menus(active, not failed)
    tail = [0]*t
    if failed:
        j = rotate(idle)
    extras = [[0]*t for i in I]
    for z in J[1:]:
        dz = sum(bool(v[i][z]) for i in I)
        if not dz:
            continue
        val = [i for i in active if v[i][z]]
        if failed:
            for i in val:
                a[i][z] += Y
            a[j][z] += remaining(z)%dz
        elif val:
            extras[val[0]][z] = (remaining(z)-K*len(val))%dz
        else:
            tail[z] = remaining(z)%dz
    if not failed:
        for support, cheap in sorted(set((S[i],near[i]) for i in active)):
            ids = [i for i in active if (S[i],near[i]) == (support,cheap)]
            s, unit = len(ids), cheap[0]
            p = {i:[x/v[i][unit] for x in v[i]] for i in ids}
            qty = lambda z: s*K+sum(extras[i][z] for i in ids)
            counts = {i:[0]*t for i in ids}
            score = {i:0 for i in ids}
            for z in support:
                if z == unit:
                    continue
                base, rem = divmod(qty(z),s)
                order = sorted(ids,key=lambda i:-p[i][z])
                price = p[order[rem]][z]
                for rank,i in enumerate(order):
                    counts[i][z] = base+int(rank<rem)
                    score[i] += price*int(rank<rem)
            for _ in range(qty(unit)):
                i = min(ids,key=score.get)
                counts[i][unit] += 1
                score[i] += 1
            low = min(score.values())+F(1,4)
            for z in cheap[1:]:
                sign = [2*((p[i][z]>1)-(p[i][z]<1)) if score[i]<=low else 0 for i in ids]
                shift = ceil(F(sum(sign),s))
                residue = s*shift-sum(sign)
                for k,i in enumerate(ids):
                    move = sign[k]-shift+int(k<residue)
                    counts[i][z] += move
                    counts[i][unit] -= move
                    stats['nonzero trades'] += int(move != 0)
            for i in ids:
                assert min(counts[i]) >= 0 and max(counts[i]) <= V
                assert all(value(i,counts[j])-value(i,counts[i]) <= h[i] for j in ids)
                for z in support:
                    a[i][z] += counts[i][z]
    for i in P:
        a[i][0] += B*G
    tail[0] = remaining(0)%len(P)
    for z in J:
        ids = [i for i in I if v[i][z]]
        if ids:
            gain,rem = divmod(remaining(z)-tail[z],len(ids))
            assert gain >= 0 and not rem
            for i in ids:
                a[i][z] += gain
    j = rotate(Z)
    for z in T:
        a[j][z] += tail[z]
    j = rotate(I)
    for z in T:
        if remaining(z):
            assert not any(v[i][z] for i in I)
            a[j][z] += remaining(z)
        assert remaining(z) == 0 and min(row[z] for row in a) >= 0
    for i in I:
        for j in I:
            gap = value(i,a[j])-value(i,a[i])
            assert all(gap <= v[i][z] for z in T if a[j][z])
    stats['regime '+str(regime)] += 1

rng = Random(390)
for rep in range(300):
    n, t = rng.randint(4,9), rng.randint(5,8)
    p = rng.randint(1,n-2)
    rows = [[rng.randint(1,6) if i<p else 0]+[rng.randrange(6) for z in range(t-1)]
            for i in range(n)]
    for i in range(p,n):
        rows[i][1] = rng.randint(1,5)
        if rep%3 == 0:
            rows[i][1:-2] = [1000000+rng.randrange(10) for _ in range(t-3)]
            rows[i][-2:] = [0,1000000]
    solve(rows,1,rng)
    rows[p] = [0]*(t-2)+[rng.randrange(4),2]
    solve(rows,2,rng)
assert min(stats.values()) > 0 and len(stats) == 5
print(dict(stats))
print("All stock and deletion checks passed.")
