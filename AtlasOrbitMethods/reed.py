"""Reed bound on clique substitutions with exact stable-set peeling."""
from itertools import combinations
from fractions import Fraction
from functools import lru_cache
from math import comb
import graphs


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask -= bit


def maxima(adj):
    @lru_cache(None)
    def visit(mask):
        if not mask:
            return (0,)
        v = max(indices(mask), key=lambda i: (mask & adj[i]).bit_count())
        rest = mask ^ (1<<v)
        yes = tuple(s | (1<<v) for s in visit(rest & ~adj[v]))
        no = visit(rest)
        a,b = yes[0].bit_count(), no[0].bit_count()
        return yes if a>b else no if a<b else yes+no
    return visit


def layers(adj, weights):
    """Uniform maximum stable sets on the current positive support."""
    residual = list(map(Fraction,weights))
    rows = []
    visit = maxima(adj)
    while any(residual):
        active = sum(1<<i for i,w in enumerate(residual) if w)
        sets = visit(active)
        freq = [sum(1 for s in sets if s>>i&1) for i in range(len(adj))]
        unit = min(w/f for w,f in zip(residual,freq) if f)
        defect = {}
        for i in indices(active):
            hits = [(adj[i]&s).bit_count() for s in sets if not s>>i&1]
            private = sum(r==1 for r in hits)
            excess = sum(max(0,r-2) for r in hits)
            defect[i] = [freq[i]-private,excess]
        rows.append((sets,unit,defect))
        residual = [w-f*unit for w,f in zip(residual,freq)]
    return rows


def bounded(adj,w,k):
    """Small conflict CSP, then complete search modulo color symmetry."""
    if max(w,default=0) > k:
        return None
    n = len(w)
    if k<=10 and sum(comb(k,t) for t in w)<=100:
        options = [list(combinations(range(k),t)) for t in w]
        p = {"kind":"graphs","domains":list(map(len,options)),"constraints":[]}
        for i in range(n):
            for j in indices(adj[i] & ((1<<i)-1)):
                allowed = [[a,b] for a,x in enumerate(options[i])
                           for b,y in enumerate(options[j]) if set(x).isdisjoint(y)]
                p["constraints"].append({"scope":[i,j],"allowed":allowed})
        if graphs.bound(p) <= 200000:
            out = graphs.solve(p)
            if not graphs.verify(p,out):
                raise ArithmeticError("Invalid coloring certificate")
            ids = out["certificate"]["witness"]
            if ids is None:
                return None
            return [list(opt[i]) for opt,i in zip(options,ids)]
    assigned = [None]*n
    def go(left,used):
        if not left:
            return True
        def banned(i):
            return {c for j in indices(adj[i]) for c in assigned[j] or []}
        i = max(left,key=lambda j:(len(banned(j))+w[j],adj[j].bit_count(),-j))
        avail = sorted(set(range(used))-banned(i))
        for r in range(min(w[i],len(avail)),max(-1,w[i]+used-k-1),-1):
            for old in combinations(avail,r):
                new = used+w[i]-r
                assigned[i] = list(old)+list(range(used,new))
                if go(left-{i},new):
                    return True
            assigned[i] = None
        return False
    return assigned if go(set(range(n)),0) else None


def solve(spec):
    w = spec["weights"]
    if type(w) is not list or not w or any(type(t) is not int or t<1 for t in w):
        raise ValueError("Supply positive integer clique sizes")
    n = len(w)
    adj = [0]*n
    for i,j in spec["edges"]:
        if (any(type(v) is not int or not 0<=v<n for v in (i,j))
                or i==j or adj[i]>>j&1):
            raise ValueError("Invalid simple edge")
        adj[i] |= 1<<j
        adj[j] |= 1<<i
    @lru_cache(None)
    def clique(mask):
        if not mask:
            return 0
        i = next(indices(mask))
        return max(w[i]+clique(mask & adj[i]),clique(mask ^ (1<<i)))
    omega = clique((1<<n)-1)
    closed = max(w[i]+sum(w[j] for j in indices(a)) for i,a in enumerate(adj))
    k = (closed+omega+1)//2
    tri_free = all(not(a & adj[j]) for a in adj for j in indices(a))
    rows = layers(adj,w)
    cost = sum(len(s)*u for s,u,_ in rows)
    detail = [{"support_sets":len(s),"alpha":s[0].bit_count(),"per_set":str(u),
               "private_loss":sum(d[0] for d in defects.values()),
               "excess":sum(d[1] for d in defects.values())}
              for s,u,defects in rows] if tri_free else []
    record = {"omega":omega,"delta":closed-1,"bound":k,
              "fractional_cost":str(cost),"triangle_free_layers":detail}
    bulk = [ (s,int(u)) for sets,u,_ in rows for s in sets if u>=1 ]
    remain = w.copy()
    for s,t in bulk:
        for i in indices(s):
            remain[i] -= t
    left = k-sum(t for _,t in bulk)
    palettes = bounded(adj,remain,left)
    if palettes is None and bulk:
        bulk = []
        palettes = bounded(adj,w,k)
    if palettes is None:
        return dict(record,answer=False)
    for c in sorted({c for p in palettes for c in p}):
        bulk.append((sum(1<<i for i,p in enumerate(palettes) if c in p),1))
    counts = [0]*n
    for s,t in bulk:
        for i in indices(s):
            if adj[i]&s:
                raise ArithmeticError("Color overlap")
            counts[i] += t
    if counts != w or sum(t for _,t in bulk)>k:
        raise ArithmeticError("Invalid multiplicity")
    return dict(record,answer=True,classes=[[list(indices(s)),t] for s,t in bulk])
