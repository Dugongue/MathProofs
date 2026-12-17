"""Exact sign intervals, arithmetic progressions and finite difference certificates."""
from math import comb, isqrt, gcd
import arithmetic
import polynomial
import rational


def need(ok):
    if not ok:
        raise ValueError("unsupported sequence or incomplete zero certificate")


def sign(x):
    return (x > 0) - (x < 0)


def add(f, b, j, v):
    a = f.setdefault(b, [])
    a.extend([0] * (j + 1 - len(a)))
    a[j] += v


def clean(f):
    for a in f.values():
        while a and not a[-1]:
            a.pop()
    return {b: a for b, a in f.items() if a}


def shift(f, c):
    g = {}
    for b, a in f.items():
        for j, v in enumerate(a):
            add(g, b, j, (b-c)*v)
            for i in range(j):
                add(g, b, i, b*comb(j, i)*v)
    return clean(g)


def evaluate(f, k):
    return sum(pow(b, k)*sum(v*pow(k, j) for j, v in enumerate(a))
               for b, a in f.items())


def signs(f):
    """Maximal half-open sign intervals, None as right endpoint at infinity."""
    stack = []
    while f:
        stack.append(f)
        f = shift(f, min(f))
    runs = [(0, None, 0)]
    for f in reversed(stack):
        out = []
        def emit(l, u, s):
            if l == u:
                return
            if out and out[-1][2] == s:
                l = out.pop()[0]
            out.append((l, u, s))
        for l, u, step in runs:
            if not step:
                emit(l, u, sign(evaluate(f, l)))
                continue
            def test(k):
                return step * sign(evaluate(f, k))
            end = step*sign(f[max(f)][-1]) if u is None else test(u-1)
            if end < 0:
                emit(l, u, -step)
                continue
            lo, hi = l, u
            if hi is None:
                hi = l+1
                while test(hi) < 0:
                    hi = l + 2*(hi-l)
            else:
                hi -= 1
            while lo < hi:
                mid = (lo+hi)//2
                if test(mid) >= 0:
                    hi = mid
                else:
                    lo = mid+1
            emit(l, lo, -step)
            if test(lo) == 0:
                emit(lo, lo+1, 0)
                lo += 1
            emit(lo, u, step)
        runs = out
    return runs


def intervals(terms):
    need(type(terms) is list)
    f = {}
    for t in terms:
        need(type(t) is list and len(t)==2)
        b, a = t
        need(type(b) is int and type(a) is list and all(type(v) is int for v in a))
        for j, v in enumerate(a):
            add(f, b, j, v)
    yield 0, 1, 1, sign(evaluate(f, 0))
    for r in (1, 2):
        g = {}
        for b, a in f.items():
            if b:
                for j, v in enumerate(a):
                    for i in range(j+1):
                        add(g, b*b, i, v*b**r*comb(j, i)*2**i*r**(j-i))
        for l, u, s in signs(clean(g)):
            yield 2*l+r, None if u is None else 2*u+r, 2, s


def advance(c, v):
    return v[1:] + (sum(a*b for a, b in zip(c, reversed(v))),)


def modular(c, v, m, r):
    need(type(m) is int and m>0 and type(r) is int)
    seen = {}
    v = tuple(x % m for x in v)
    while v not in seen:
        seen[v] = len(seen)
        v = tuple(x % m for x in advance(c, v))
    for w, i in seen.items():
        if w[0] == r % m:
            yield i, 0 if i < seen[v] else len(seen)-seen[v]


def val(x, p):
    need(x != 0)
    k = 0
    while x % p == 0:
        x //= p
        k += 1
    return k


def isolated(c, v, p, t, scan):
    """Count distinct zeros by divided differences on each residue."""
    need(all(type(x) is int for x in (p, t, scan)) and t>0 and scan>=0)
    need(p>=3 and all(p%i for i in range(2, isqrt(p)+1)))
    def jump(w):
        for _ in range(t):
            w = advance(c, w)
        return w
    for i in range(len(c)):
        e = tuple(int(j==i) for j in range(len(c)))
        need(all((x-y)%p==0 for x,y in zip(jump(e), e)))
    for r in range(t):
        w = v
        best = None
        j = fact = 0
        while best is None or j <= 2*best:
            if w[0]:
                score = val(w[0], p) - fact
                if best is None or score <= best:
                    best, d = score, j
            j += 1
            if j >= len(c) and best is None:
                break
            fact += val(j, p)
            w = tuple(x-y for x,y in zip(jump(w), w))
        if best is None:
            yield r, t
        elif d:
            w = v
            hits = []
            for i in range(scan):
                if not w[0]:
                    hits.append(r+t*i)
                if len(hits) == d:
                    break
                w = jump(w)
            need(len(hits)==d)
            for h in hits:
                yield h, 0
        v = advance(c, v)


def meet(x, y):
    l,u,t = x
    a,b,s = y
    g = gcd(s,t)
    if (a-l)%g:
        return None
    d = t*(s//g)
    h = l+t*((a-l)//g*pow(t//g,-1,s//g) % (s//g))
    h += ((max(l,a)-h+d-1)//d)*d
    end = b if u is None else u if b is None else min(u,b)
    return (h,end,d) if end is None or h<end else None


def residues(terms, m, r):
    if m==1:
        yield (0,None,1)
        return
    powers = (1,)*len(terms)
    n, seen, hits = 0, {}, []
    while (n%m, powers) not in seen:
        seen[n%m,powers] = n
        v = sum(h*sum(x*pow(n,j,m) for j,x in enumerate(a))
                for h,(_,a) in zip(powers,terms))
        if (v-r)%m==0:
            hits.append(n)
        powers = tuple(h*b%m for h,(b,_) in zip(powers,terms))
        n += 1
    start = seen[n%m,powers]
    for i in hits:
        yield (i,i+1,1) if i<start else (i,None,n-start)


def pull(terms, parts):
    """Inverse image of a union of truncated progressions under |F|."""
    out = set()
    for l,u,t in parts:
        for direction in (1,-1):
            f = [[b,[direction*x for x in a]] for b,a in terms]
            current = [(a,b,c) for a,b,c,s in intervals(f+[[1,[-l]]]) if s>=0]
            if u is not None:
                upper = [(a,b,c) for a,b,c,s in intervals(f+[[1,[-u]]]) if s<0]
                current = [z for x in current for y in upper if (z:=meet(x,y))]
            for y in residues(f,t,l):
                out.update(z for x in current if (z:=meet(x,y)))
    return sorted(out,key=lambda row:(row[0],row[2],-1 if row[1] is None else row[1]))


def compile_formula(node, prefix):
    def rec(x):
        if type(x) is bool:
            return x
        need(type(x) is list and x and type(x[0]) is str)
        op = x[0]
        if op in ("and", "or", "not"):
            return [op, *(rec(z) for z in x[1:])]
        if op == "power_sum":
            _, a, b, terms = x
            need(type(terms) is list)
            for t in terms:
                need(type(t) is list and len(t)==2)
                rational._affine(t[1], {v for _, v in prefix})
            return rational.compile_power_sum(a,b,terms)
        if op not in ("sign", "orbit", "zeros", "depth"):
            return x
        _, index, *data = x
        layers = []
        while type(index) is list and len(index)==3 and index[0]=="abs":
            _, terms, index = index
            next(intervals(terms))
            layers.append(terms)
        need(type(index) is list and len(index)==2)
        k, a = index
        need(type(k) is int and arithmetic.recognizes(
            dict(kind="arithmetic", prefix=prefix, formula=["=", a, 0])))
        def block(l, u, step):
            if step==0 or u==l+step:
                return ["=", a, l-k]
            atoms = [[">=", a, l-k]]
            if u is not None:
                atoms.append(["<", a, u-k])
            if step>1:
                atoms.append(["mod", a, l-k, step])
            return ["and", *atoms]
        def translate(parts):
            for f in layers:
                parts = pull(f,parts)
            return ["or", *(block(*part) for part in parts)]
        if op=="sign":
            terms, keep = data
            need(type(keep) is list and all(type(s) is int and -1<=s<=1 for s in keep))
            return translate([(l,u,t) for l,u,t,s in intervals(terms) if s in keep])
        if op=="depth":
            eq, = data
            need(polynomial.recognizes(eq) and "ask" not in eq)
            rows = polynomial.solve(eq)["certificate"]
            parts = (row["depths"] for row in rows if int(row["count_per_depth"],16))
        else:
            c, v, *args = data
            need(type(c) is list and type(v) is list and len(c)==len(v)>0
                 and all(type(z) is int for z in c+v))
            need(len(args)==(2 if op=="orbit" else 3))
            parts = (modular if op=="orbit" else isolated)(c, tuple(v), *args)
        return translate([(l,None,t) if t else (l,l+1,1) for l,t in parts])
    converted = rec(node)
    return rational.compile_problem(dict(kind="rational", prefix=prefix, formula=converted))["formula"]


def compile_problem(p):
    need(type(p) is dict and set(p)=={"kind","prefix","formula"} and p["kind"]=="sequences")
    return dict(kind="arithmetic", prefix=p["prefix"], formula=compile_formula(p["formula"],p["prefix"]))


def recognizes(p):
    try:
        compile_problem(p)
        return True
    except (TypeError, ValueError, KeyError, IndexError, RecursionError):
        return False


def bounds(p):
    q = compile_problem(p)
    return dict(law="exact integer index sets", variables=len(q["prefix"]),
                program_size=len(arithmetic._parse(q)[1]))


def solve(p):
    return arithmetic.solve(compile_problem(p)) if recognizes(p) else None


def verify(p, result):
    return recognizes(p) and arithmetic.verify(compile_problem(p), result)


def move(p, history):
    return arithmetic.move(compile_problem(p), history)


def examples():
    zero = ["zeros",[0,{"n":1}],[3,-5],[0,1],3,2,1]
    return [(dict(kind="sequences",prefix=[["exists","n"]],
                  formula=["and",zero,[">",{"n":1},0]]),False)]
