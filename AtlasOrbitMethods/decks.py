"""Edge reconstruction by multiplicity spectra."""
from collections import Counter, defaultdict
from math import comb, factorial, prod


def spectrum(h):
    if any(a < b for a,b in zip(h,h[1:])):
        return 0
    return prod(1+j*((1<<t)-1) for j,t in enumerate(h) if j)


def solve(spec):
    n, edges = spec["vertices"], spec["edges"]
    if (set(spec) != {"vertices","edges"} or type(n) is not int or n < 1
            or type(edges) is not list or len(edges) < 4):
        raise ValueError("expected at least four edges")
    adj = [set() for _ in range(n)]
    for e in edges:
        if (type(e) is not list or len(e) != 2 or
                not all(type(i) is int and 0 <= i < n for i in e)):
            raise ValueError("invalid pair")
        i,j = e
        if i == j or j in adj[i]:
            raise ValueError("expected simple graph")
        adj[i].add(j)
        adj[j].add(i)
    live = {i for i in range(n) if adj[i]}
    d = min(len(adj[i]) for i in live)
    low = {i for i in live if len(adj[i]) == d}
    core = live - low
    if any(adj[i] & low for i in low) or any(len(adj[i] & core) < d for i in core):
        return dict(answer=True, rule="minimum layer")
    high = {i for i in core if len(adj[i] & core) > d}
    rows = Counter(tuple(sorted(adj[i])) for i in low if adj[i] & high)
    p = sum(rows.values())
    if p < 3:
        return dict(answer=False, rule="outside range", rows=p)
    col = {i:len(adj[i] & core) for i in core}
    while True:
        keys = {i:(col[i],tuple(sorted(col[j] for j in adj[i] & core))) for i in core}
        index = {k:t for t,k in enumerate(sorted(set(keys.values())))}
        old,col = col,{i:index[k] for i,k in keys.items()}
        if len(index) == len(set(old.values())):
            break
    groups = defaultdict(Counter)
    for row,mult in rows.items():
        groups[tuple(sorted(col[i] for i in row))][mult] += 1
    sizes = Counter(col.values())
    bound = prod(factorial(t) for t in sizes.values())
    need,data = 1,[]
    for key,counts in sorted(groups.items()):
        total = prod(comb(sizes[c],t) for c,t in Counter(key).items())
        counts[0] = total - sum(counts.values())
        hist = [counts[i] for i in range(max(counts)+1)]
        need *= spectrum(hist)
        data.append([list(key), hist])
    if need and need <= 2*bound:
        # Test exchanges of two occupied levels. Ignore zero for efficiency.
        inactive = Counter(tuple(sorted(adj[i])) for i in low if not adj[i] & high)
        def symmetric(x,y):
            if len(set(x)-set(y)) != 1:
                return False
            a,b = next(iter(set(x)-set(y))), next(iter(set(y)-set(x)))
            if (adj[a]&core)-{b} != (adj[b]&core)-{a}:
                return False
            def swap(z):
                return tuple(sorted(b if v == a else a if v == b else v for v in z))
            if any(inactive[swap(z)] != t for z,t in inactive.items()):
                return False
            return all(rows[swap(z)] == t for z,t in rows.items() if z != x and z != y)
        labels = {x:tuple(sorted(col[i] for i in x)) for x in rows}
        for x,k in rows.items():
            for j in range(1,k):
                if all(symmetric(x,y) for y,t in rows.items()
                       if t == j and labels[x] == labels[y]):
                    return dict(answer=True,rule="exchange",row=list(x),level=j)
    return dict(answer=need == 0 or need > 2*bound, rows=p, spectra=data,
                group_upper=bound, support=need,
                rule="staircase" if not need else "support")
