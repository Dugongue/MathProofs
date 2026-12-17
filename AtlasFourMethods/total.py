"""Total coloring for clique blocks and arbitrary crossing edges."""
from itertools import combinations
import graphs


def coloring(adj, d):
    """Exact conflict coloring with first-use symmetry breaking."""
    n = len(adj)
    if n <= 6 and d**n <= 100000:
        allowed = [[a,b] for a in range(d) for b in range(d) if a != b]
        p = {"kind": "graphs", "domains": [d]*n,
             "constraints": [{"scope": [i,j], "allowed": allowed}
                             for i in range(n) for j in adj[i] if i < j]}
        result = graphs.solve(p)
        if not graphs.verify(p, result):
            raise ArithmeticError("Invalid conflict certificate")
        return result["certificate"]["witness"]
    labels = [-1]*n
    def visit(left, used):
        if not left:
            return True
        i = max((j for j in range(n) if labels[j] < 0),
                key=lambda j: (len({labels[t] for t in adj[j]} - {-1}), len(adj[j])))
        blocked = {labels[t] for t in adj[i]}
        for a in range(min(d, used+1)):
            if a not in blocked:
                labels[i] = a
                if visit(left-1, max(used,a+1)):
                    return True
        labels[i] = -1
        return False
    return labels if visit(n,0) else None


def edge_colors(n, edges, d):
    row = [set() for _ in range(n)]
    for i,(u,v) in enumerate(edges):
        row[u].add(i)
        row[v].add(i)
    return coloring([(row[u] | row[v]) - {i} for i,(u,v) in enumerate(edges)], d)


def involutions(b, k, cross, holes):
    # Choose disjoint pairs of ports. The other port's hole is the vertex color.
    adj = [[] for _ in range(b*k)]
    for u,v in cross:
        adj[u].append(v)
        adj[v].append(u)
    mate = [-1]*(b*k)
    def ok(u,v):
        return all(mate[w] < 0 or holes[mate[w]] != holes[v] for w in adj[u])
    def visit(start):
        while start < len(mate) and mate[start] >= 0:
            start += 1
        if start == len(mate):
            return True
        for j in range(start+1, (start//k+1)*k):
            if mate[j] < 0 and ok(start,j) and ok(j,start):
                mate[start], mate[j] = j, start
                if visit(start+1):
                    return True
                mate[start] = mate[j] = -1
        return False
    return mate if visit(0) else None


def balance(b,k,cross,base,d):
    """Reduce squared block incidences by alternating paths."""
    from collections import defaultdict
    while True:
        counts = [[0]*d for _ in range(b)]
        for (u,v),c in zip(cross,base):
            counts[u//k][c] += 1
            counts[v//k][c] += 1
        issue = next(((j,a,z) for j,row in enumerate(counts)
                      for a in range(d) for z in range(d) if row[a]-row[z] >= 3), None)
        if issue is None:
            return base
        j,a,z = issue
        ports = defaultdict(list)
        for i,(u,v) in enumerate(cross):
            if base[i] in (a,z):
                ports[u].append(i)
                ports[v].append(i)
        links = {}
        ends = defaultdict(list)
        for u,ids in ports.items():
            if len(ids) == 2:
                i,h = ids
                links[u,i],links[u,h] = (u,h),(u,i)
            else:
                i = ids[0]
                ends[u//k,base[i]].append((u,i))
        for t in range(b):
            while ends[t,a] and ends[t,z]:
                x,y = ends[t,a].pop(),ends[t,z].pop()
                links[x],links[y] = y,x
        u,i = ends[j,a].pop()
        while True:
            base[i] = z if base[i] == a else a
            x,y = cross[i]
            v = x+y-u
            if (v,i) not in links:
                break
            u,i = links[v,i]


def lift(b,k,cross,q):
    if k % 4 != 2:
        return None
    n = b*k
    base = edge_colors(n,cross,q+1)
    if base is None:
        return None
    balance(b,k,cross,base,q+1)
    for a in sorted(range(q+1), key=base.count):
        special = [i for i,x in enumerate(base) if x == a]
        contracted = [(cross[i][0]//k,cross[i][1]//k) for i in special]
        h = edge_colors(b,contracted,k)
        if h is None:
            continue
        holes = [-1]*n
        ext = [k+1+x-(x>a) for x in base]
        for i,c in zip(special,h):
            u,v = cross[i]
            holes[u] = holes[v] = ext[i] = c
        for j in range(b):
            ports = range(j*k,j*k+k)
            left = iter(sorted(set(range(k)) - {holes[i] for i in ports}))
            for i in ports:
                if holes[i] == -1:
                    holes[i] = next(left)
        mate = involutions(b,k,cross,holes)
        if mate is None:
            continue
        labels = [holes[j] for j in mate]
        inside = []
        m = k//2
        for j in range(b):
            ports = range(j*k,j*k+k)
            pairs = [(i,mate[i]) for i in ports if i < mate[i]]
            idx = {v:(s,r) for s,p in enumerate(pairs) for r,v in enumerate(p)}
            for u,v in combinations(ports,2):
                x,r = idx[u]
                y,t = idx[v]
                if x == y:
                    inside.append(k)
                else:
                    z = ((x+y)*((m+1)//2)) % m
                    inside.append(holes[pairs[z][r^t]])
        return labels, inside+ext
    return None


def verify(n, edges, palette, vertices, colors):
    if len(vertices) != n or len(colors) != len(edges):
        return False
    if any(type(x) is not int or not 0 <= x < palette for x in vertices+colors):
        return False
    seen = [{v} for v in vertices]
    for (u,v),c in zip(edges,colors):
        if vertices[u] == vertices[v] or c in seen[u] or c in seen[v]:
            return False
        seen[u].add(c)
        seen[v].add(c)
    return True


def solve(spec):
    b,k,cross = spec["blocks"], spec["size"], spec["cross"]
    if any(type(x) is not int or x < 1 for x in (b,k)) or type(cross) is not list:
        raise ValueError("Expected positive dimensions and crossing edges")
    n = b*k
    adj = [set() for _ in range(n)]
    for u,v in cross:
        if (any(type(x) is not int or not 0 <= x < n for x in (u,v))
                or u//k == v//k or v in adj[u]):
            raise ValueError("Invalid crossing edge")
        adj[u].add(v)
        adj[v].add(u)
    q = max(map(len,adj))
    palette = k+1+q
    edges = [[u,v] for j in range(b) for u,v in combinations(range(j*k,j*k+k),2)] + cross
    out = lift(b,k,cross,q)
    if out is None:
        inc = [{i} for i in range(n)]
        for i,(u,v) in enumerate(edges,n):
            inc[u].add(i)
            inc[v].add(i)
            adj[u].add(v)
            adj[v].add(u)
        conflict = [adj[i] | (inc[i] - {i}) for i in range(n)]
        conflict += [(inc[u] | inc[v]) - {i} for i,(u,v) in enumerate(edges,n)]
        labels = coloring(conflict,palette)
        if labels is None:
            return {"answer": False}
        vertices, colors = labels[:n], labels[n:]
        method = "total graph"
    else:
        vertices, colors = out
        method = "paired holes"
    if not verify(n,edges,palette,vertices,colors):
        raise ArithmeticError("Invalid coloring")
    return {"answer": True, "palette": palette, "vertices": vertices,
            "edges": edges, "colors": colors, "method": method}
