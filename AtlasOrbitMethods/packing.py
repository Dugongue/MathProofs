"""Spectral block peeling for packing two graphs. See Packing.md."""
from math import isqrt
import graphs


def check(ok):
    if not ok:
        raise ValueError("Invalid packing data")


def adjacency(n, edges):
    check(type(edges) is list)
    a = [set() for _ in range(n)]
    for edge in edges:
        check(type(edge) is list and len(edge) == 2 and
              all(type(x) is int and 0 <= x < n for x in edge))
        i, j = edge
        check(i != j and j not in a[i])
        a[i].add(j)
        a[j].add(i)
    return a


def positive(a):
    # Leading principal minors by exact Bareiss elimination.
    last = 1
    for k in range(len(a)):
        p = a[k][k]
        if p <= 0:
            return False
        for i in range(k+1, len(a)):
            for j in range(i, len(a)):
                a[i][j] = a[j][i] = (p*a[i][j]-a[i][k]*a[k][j])//last
        last = p
    return True


def norm(rows, d, m, trial):
    # m times centered Gram matrix.
    g = [[m*len(a & b)-d*d for b in rows] for a in rows]
    cap = min(m*d*d, max(sum(map(abs, r)) for r in g))
    if trial is not None and trial*m < cap:
        if positive([[(trial*m if i == j else 0)-v for j,v in enumerate(r)]
                     for i,r in enumerate(g)]):
            cap = trial*m
    return cap


def match(allowed):
    owner = {}
    result = {}
    for x in allowed:
        queue = [x]
        seen = {}
        for a in queue:
            for b in allowed[a]:
                if b in seen:
                    continue
                seen[b] = a
                if b not in owner:
                    while True:
                        a = seen[b]
                        owner[b] = a
                        old = result.get(a)
                        result[a] = b
                        if old is None:
                            break
                        b = old
                    break
                queue.append(owner[b])
            else:
                continue
            break
        else:
            raise ArithmeticError("Hall invariant failed")
    return result


def solve(spec):
    check(type(spec) is dict and spec.get("kind","packing") == "packing")
    check(set(spec) <= {"kind","width","blocks","red","blue","trial","exact","copies"})
    m, k = spec.get("width"), spec.get("blocks")
    check(all(type(v) is int and v > 0 for v in (m,k)))
    trial = spec.get("trial")
    check(trial is None or type(trial) is int and trial > 0)
    check(type(spec.get("exact",False)) is bool)
    copies = spec.get("copies",1)
    check(type(copies) is int and 1 <= copies <= m)
    check(copies == 1 or not spec.get("exact"))
    n = m*k
    a, b = adjacency(n, spec.get("red")), adjacency(n, spec.get("blue"))
    groups = [set(range(i*m,(i+1)*m)) for i in range(k)]
    cost = [[0]*k for _ in groups]
    for i in range(k):
        for j in range(i,k):
            sides = [[[g[x] & groups[t] for x in sorted(groups[s])]
                      for s,t in [(i,j),(j,i)]] for g in [a,b]]
            if any(not any(rows[0]) for rows in sides):
                continue
            check(i != j)
            ds = [len(z[0][0]) for z in sides]
            for z, d in zip(sides,ds):
                check(all(len(row) == d for side in z for row in side))
            h, l = [norm(z[0],d,m,trial) for z,d in zip(sides,ds)]
            bound = isqrt(h*l)
            bound += int(bound*bound != h*l)
            cost[i][j] = cost[j][i] = ds[0]*ds[1]*m*(m+1) + (m-1)*bound
    threshold = m*m*(m+1)-2*m*m*(copies-1)
    live, order = set(range(k)), []
    while live:
        load,i = min((sum(cost[u][v] for v in live),u) for u in live)
        if load >= threshold:
            break
        live.remove(i)
        order.append(i)
    result = dict(answer=not live, core=sorted(live), order=order[::-1],
                  costs=cost, threshold=threshold)
    f = {}
    if live:
        if not spec.get("exact"):
            return result
        verts = sorted(x for i in live for x in groups[i])
        rules = []
        for u,x in enumerate(verts):
            for v in range(u):
                y = verts[v]
                if y not in a[x] and x//m != y//m:
                    continue
                choices = [[i%m,j%m] for i in sorted(groups[x//m])
                           for j in sorted(groups[y//m])
                           if i != j and (y not in a[x] or j not in b[i])]
                rules.append(dict(scope=[u,v],allowed=choices))
        model = dict(kind="graphs",domains=[m]*len(verts),constraints=rules)
        ans = graphs.solve(model)
        if not graphs.verify(model,ans):
            raise ArithmeticError("Core verification failed")
        result["core_count"] = ans["certificate"]["count"]
        if not result["core_count"]:
            return result
        result["answer"] = True
        f = {x:x//m*m+r for x,r in zip(verts,ans["certificate"]["witness"])}
    packings = []
    used = [set() for _ in range(n)]
    for rep in range(copies):
        if rep:
            f = {}
        for i in reversed(order):
            allowed = {}
            for x in sorted(groups[i]):
                avoid = set()
                for y in a[x]:
                    if y in f:
                        avoid.update(b[f[y]])
                allowed[x] = sorted(groups[i]-avoid-used[x])
            f.update(match(allowed))
        perm = [f[x] for x in range(n)]
        if sorted(perm) != list(range(n)) or any(f[y] in b[f[x]] for x in f for y in a[x]):
            raise ArithmeticError("Packing verification failed")
        packings.append(perm)
        for x,y in enumerate(perm):
            used[x].add(y)
    result["permutation"] = packings[0]
    if copies > 1:
        result["packings"] = packings
    return result

