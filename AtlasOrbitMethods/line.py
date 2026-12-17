"""Dominating cycles through pentagons. See Line.md."""
from math import comb
from trees import _det


def check(ok):
    if not ok:
        raise ValueError("Invalid pentagon data")


def components(n, edges):
    parent = list(range(n))
    def root(x):
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    for x,y in edges:
        parent[root(x)] = root(y)
    labels = {}
    return [labels.setdefault(root(x),len(labels)) for x in range(n)]


def rainbow(n, edges):
    """Element i is a triple of ends and color. Return forest and obstruction."""
    chosen = set()
    while len(chosen) < n-1:
        rest = sorted(set(range(len(edges)))-chosen)
        by_color = {edges[i][2]: i for i in chosen}
        comp = components(n,[edges[i][:2] for i in chosen])
        queue = [i for i in rest if comp[edges[i][0]] != comp[edges[i][1]]]
        prev = dict.fromkeys(queue)
        for i in queue:
            if i not in chosen:
                j = by_color.get(edges[i][2])
                if j is None:
                    while i is not None:
                        chosen.symmetric_difference_update([i])
                        i = prev[i]
                    break
                if j not in prev:
                    prev[j] = i
                    queue.append(j)
            else:
                part = components(n,[edges[j][:2] for j in chosen if j != i])
                for j in rest:
                    x,y,_ = edges[j]
                    if j not in prev and part[x] != part[y]:
                        prev[j] = i
                        queue.append(j)
        else:
            cut = components(n,[edges[i][:2] for i in chosen if i not in prev])
            return sorted(chosen), cut
    return sorted(chosen), None


def count_trees(n, edges):
    if n == 1:
        return 1
    colors = sorted({c for x,y,c in edges if x != y})
    k = len(colors)
    if k < n-1:
        return 0
    total = 0
    for mask in range(1 << k):
        s = mask.bit_count()
        if s >= n:
            continue
        subset = {c for j,c in enumerate(colors) if mask >> j & 1}
        lap = [[0]*n for _ in range(n)]
        for x,y,c in edges:
            if c in subset:
                lap[x][x] += 1
                lap[y][y] += 1
                lap[x][y] -= 1
                lap[y][x] -= 1
        total += (-1)**(n-1-s)*comb(k-s,n-1-s)*_det([r[:-1] for r in lap[:-1]])
    return total


def witness(n, match, used):
    adj = [[] for _ in range(n)]
    for x,y in used:
        adj[x].append(y)
        adj[y].append(x)
    path = []
    x = next(i for i in range(n) if adj[i])
    seen = set()
    while x not in seen:
        seen.add(x)
        path.append(x)
        x = next(y for y in adj[x] if len(path)==1 or path[-2] != y)
    if x != path[0] or len(path) != len(used):
        raise ArithmeticError("Circuit error")
    extra = [[] for _ in range(n)]
    full = match + [(i,i//5*5+(i+1)%5) for i in range(n)]
    covered = {tuple(sorted(e)) for e in used}
    for a,b in full:
        if tuple(sorted((a,b))) not in covered:
            if a not in seen and b not in seen:
                raise ArithmeticError("Uncovered edge")
            extra[a if a in seen else b].append([a,b])
    line = []
    for i,v in enumerate(path):
        line.append([path[i-1],v])
        line.extend(extra[v])
    return dict(cycle=path,line_cycle=line)


def fixed(n, match, index, active, count):
    forced, switches = set(), []
    base = [match[i] for i in sorted(active)]
    for v in range(0,n,5):
        live = [j for j in range(5) if index[v+j] in active]
        check(len(live) in (2,4))
        def p(j):
            return v+j%5
        if len(live) == 2:
            x,y = live
            if (y-x)%5 > 2:
                x,y = y,x
            if (y-x)%5 == 2:
                forced.add(p(x+1))
            for j in range((x-y)%5):
                base.append((p(y+j),p(y+j+1)))
        else:
            z = next(j for j in range(5) if j not in live)
            old = [(p(z-1),p(z)),(p(z),p(z+1)),(p(z+2),p(z+3))]
            new = [(p(z+1),p(z+2)),(p(z+3),p(z+4))]
            base.extend(old)
            switches.append((p(z),old,new))
    if len({index[x] for x in forced}) != len(forced):
        return dict(answer=False,conflict=sorted(forced))
    labels = components(n,base)
    ids = sorted({labels[x] for x in range(n) if x not in forced})
    rename = {v:i for i,v in enumerate(ids)}
    blocked = {index[x] for x in forced}
    opts = [s for s in switches if index[s[0]] not in blocked]
    edges = [(rename[labels[z]],rename[labels[old[-1][0]]],index[z])
             for z,old,new in opts]
    k = len(ids)
    selected, cut = rainbow(k,edges)
    out = dict(answer=cut is None,circuits=k,auxiliary=[list(e) for e in edges],
               candidates=[z for z,_,_ in opts])
    if cut is not None:
        out["partition"] = cut
        return out
    if count:
        out["count"] = count_trees(k,edges)
    for i in selected:
        _,old,new = opts[i]
        for e in old:
            base.remove(e)
        base.extend(new)
    out.update(witness(n,match,base))
    out["active"] = sorted(active)
    return out


def profiles(match, n):
    degree = [0]*(n//5)
    left = [5]*(n//5)
    chosen = set()
    def visit(i):
        if i == len(match):
            yield chosen.copy()
            return
        blocks = [x//5 for x in match[i]]
        for b in blocks:
            left[b] -= 1
        for a in (1,0):
            if all(any(degree[b]+a <= target <= degree[b]+a+left[b]
                       for target in (2,4)) for b in blocks):
                if a:
                    chosen.add(i)
                for b in blocks:
                    degree[b] += a
                yield from visit(i+1)
                for b in blocks:
                    degree[b] -= a
                chosen.discard(i)
        for b in blocks:
            left[b] += 1
    yield from visit(0)


def solve(spec):
    check(type(spec) is dict and spec.get("kind","line") == "line")
    check(set(spec) <= {"kind","matching","active","count"})
    raw = spec.get("matching")
    check(type(raw) is list and raw and len(raw)%5 == 0)
    n = len(raw)*2
    match, index = [], {}
    for i,e in enumerate(raw):
        check(type(e) is list and len(e)==2 and
              all(type(x) is int and 0<=x<n and x not in index for x in e)
              and e[0]//5 != e[1]//5)
        match.append(tuple(e))
        for x in e:
            index[x] = i
    count = spec.get("count",False)
    check(type(count) is bool)
    if "active" in spec:
        active = spec["active"]
        check(type(active) is list and all(type(i) is int and 0<=i<len(raw)
                                           for i in active) and len(set(active))==len(active))
        return fixed(n,match,index,set(active),count)
    best = dict(answer=False,cycle=[],count=0)
    for active in profiles(match,n):
        out = fixed(n,match,index,active,count)
        if not out["answer"]:
            continue
        if not count:
            return out
        if len(out["cycle"]) > len(best["cycle"]):
            best = out
        elif len(out["cycle"]) == len(best["cycle"]):
            best["count"] += out["count"]
    return best
