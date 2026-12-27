"""Finite identities for the signed separator algorithm. Python 3.10+."""
from itertools import permutations, product
from collections import Counter
from random import Random


def separator(A, R):
    d = len(next(iter(A)))
    scale = 2 * 4**d
    base = (0,)*d
    queries = 0

    def distance(x):
        return max(max(a-b-R+1, b-a, 0) for a,b in zip(x,base))

    while R > 1:
        half = R//2
        tally = Counter(tuple((a-b)//half for a,b in zip(x,base)) for x in A)
        options = list(product(range(-1,3), repeat=d))
        queries += len(options)
        block = next((u for u in options if scale*tally[u] >= len(A)), None)
        if block is None:
            break
        base = tuple(b+half*u for b,u in zip(base, block))
        R = half
    if R == 1:
        assert base in A and len(A) <= scale
        return set(), {base}, A-{base}, queries
    scores = Counter(distance(x) for x in A)
    assert scores[0]*scale >= len(A)
    assert 2*sum(scores[i] for i in range(half+1)) < len(A)
    lo,hi = 1,half
    while lo < hi:
        mid = (lo+hi)//2
        queries += 2
        if sum(scores[i] for i in range(lo,mid+1)) <= sum(scores[i] for i in range(mid+1,hi+1)):
            hi = mid
        else:
            lo = mid+1
    inside = {x for x in A if distance(x) < lo}
    shell = {x for x in A if distance(x) == lo}
    outside = A-inside-shell
    assert max(len(inside), len(outside))*scale <= (scale-1)*len(A)
    assert len(shell)*R <= 2*len(A)
    return inside,shell,outside,queries


def sign(word):
    return (-1)**sum(a>b for i,a in enumerate(word) for b in word[i+1:])


def split_sign(rows,cols,perm,parts):
    if not rows:
        return 1
    inside,shell,outside = parts[0]
    fixed = [u for u in rows if u in shell or perm[u] in shell]
    images = [perm[u] for u in fixed]
    row_order = fixed[:]
    col_order = images[:]
    s = 1
    for side in (inside,outside):
        r = [u for u in rows if u in side and u not in fixed]
        c = [v for v in cols if v in side and v not in images]
        assert sorted(perm[u] for u in r) == c
        row_order.extend(r)
        col_order.extend(c)
        s *= split_sign(r,c,perm,parts[1:]) if len(parts)>1 else sign([perm[u] for u in r])
    return sign(row_order)*sign(col_order)*s


def check_box(lengths):
    V = list(product(*(range(l) for l in lengths)))
    sites = list(range(len(V)))
    neighbors = [[j for j,b in enumerate(V) if sum(abs(x-y) for x,y in zip(a,b))==1] for a in V]
    plain,signed = Counter(),Counter()
    parts = []
    for axis,l in enumerate(lengths):
        level = l//2
        parts.append(tuple({i for i,a in enumerate(V) if (a[axis]>level)-(a[axis]<level)==k}
                           for k in (-1,0,1)))
    total = 0
    for perm in permutations(sites):
        if any(j!=i and j not in neighbors[i] for i,j in enumerate(perm)):
            continue
        assert sign(perm) == split_sign(sites,sites,perm,parts)
        # Closing a directed simple path with an artificial edge gives a
        # permutation. Here we treat the path separately and permute only
        # disjoint sites, leaving path sites fixed.
        moved = {i for i,j in enumerate(perm) if i!=j}
        if 0 in moved:
            continue
        # Each cycle is either present and marked, or absent. For an
        # unmarked cycle cover below, sum over all subsets to mark.
        todo = set(moved)
        cycles = []
        while todo:
            u = min(todo)
            cycle = set()
            while u in todo:
                todo.remove(u)
                cycle.add(u)
                u = perm[u]
            cycles.append(cycle)
        weight = 0
        for mask in product((0,1),repeat=len(cycles)):
            marked = set().union(*(c for c,bit in zip(cycles,mask) if bit))
            pi = [perm[u] if u in marked else u for u in sites]
            weight += (-1)**len(marked)*split_sign(sites,sites,pi,parts)
        assert weight == int(not moved)
        def visit(u,path):
            nonlocal total
            if len(path)>1:
                total += 1
                signed[len(path)+len(moved)-1] += weight
                if not moved:
                    plain[len(path)-1] += 1
            for j in neighbors[u]:
                if j not in path and j not in moved:
                    visit(j,path|{j})
        visit(0,{0})
    assert plain == signed and total > sum(plain.values())
    print(lengths, total, "path and cycle configurations", dict(plain))


if __name__ == "__main__":
    rng = Random(37)
    for d,r in ((2,64),(3,16)):
        v = list(product(range(r),repeat=d))
        for m in (1,7,180,1000,2048,4096):
            for _ in range(5):
                a = set(rng.sample(v,m))
                i,s,o,q = separator(a,r)
                assert i|s|o == a
                assert q <= (4**d+2)*r.bit_length()
        print("Separator checks in dimension",d,"passed")
    check_box((3,3))
    check_box((2,2,2))
