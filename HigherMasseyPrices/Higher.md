# Higher Massey products, their first obstruction and observation price

This adapter decides membership in cohomological Massey products of arbitrary finite arity on finite ordered simplicial complexes, with alternating quantifiers over cohomology classes. It distinguishes a product that is undefined from one that is defined and omits zero. Coefficient choices include the reals, specified finite fields and the complete spectrum over algebraically closed fields. The construction uses one cohomology variable per internal defining entry. An exact change-of-representatives argument below explains why that suffices.

The second interface evaluates such sentences on the finite face-chain models of **Arrangement.md**. It computes the minimum worst-case cost of identifying the answers from observations of the hidden real parameters. For all algebraically closed characteristics it gives both a common strategy for the entire profile and the separate optima by characteristic.

## Defining systems

Use the ordered cochains, differential, cup product, section $\sigma$, cohomology projection $\pi$ and primitive map $h$ from **Cohomology.md**. Let the $n\ge2$ inputs have positive degrees $d_0,\ldots,d_{n-1}$. For $0\le i<j\le n$ put
$$
e_{ij}=1+\sum_{i\le k<j}(d_k-1),\qquad
\varepsilon_{ij}=(-1)^{e_{ij}+1}.
$$
A defining system consists of cochains $A_{ij}$ of degree $e_{ij}$ except for $(0,n)$. Consecutive entries represent the prescribed classes. For longer intervals require
$$
d A_{ij}=W_{ij}=\sum_{i<k<j}\varepsilon_{ik} A_{ik} A_{kj}.
$$
Every $W_{ij}$ is closed when shorter entries satisfy their equations. In $dW_{ij}$ the two contributions for $i<l<k<j$ to the triple product $A_{il}A_{lk}A_{kj}$ have signs $\varepsilon_{ik}\varepsilon_{il}=\varepsilon_{lk}$ and $\varepsilon_{il}(-1)^{e_{il}}\varepsilon_{lk}=-\varepsilon_{lk}$. Here $\varepsilon_{ik}=\varepsilon_{il}\varepsilon_{lk}$. Thus they cancel.

The product consists of the classes of $W_{0n}$, with fixed output sign $\varepsilon_{01}$ at arity two, $\varepsilon_{12}$ at arity three and $+1$ otherwise. These choices agree with the ordinary cup and the triple convention in **Cohomology.md**. All outputs have degree $e_{0n}+1$. Undefined means no defining system. Equivalently, no output class belongs to the product. Zero membership alone is equivalent to being able to fill the last entry as well.

## Why exact changes can be discarded

Suppose $A_{rs}$ is changed by $dH$, where $H$ has degree $e_{rs}-1$. Simultaneously make the following adjustments wherever the indicated entries occur.
$$
A_{is}\longmapsto A_{is}-A_{ir}H\quad(i<r),
\qquad
A_{rj}\longmapsto A_{rj}+\varepsilon_{rs}H A_{sj}\quad(j>s).
$$

The Leibniz rule gives the change in $dA_{is}$ as $-dA_{ir}H+\varepsilon_{ir}A_{ir}dH$, exactly the change in $W_{is}$. For $dA_{rj}$ the change is $\varepsilon_{rs}dH A_{sj}+H dA_{sj}$, matching $W_{rj}$. In an interval $i<r<s<j$ the two changes on the right cancel since $\varepsilon_{ir}\varepsilon_{rs}=\varepsilon_{is}$. All other identities are unaffected. When one adjusted entry would be the omitted last one, the same calculation says precisely that the output changes by an exact cochain.

Process entries in order of increasing interval length. First fix consecutive representatives to $\sigma(x_i)$. At a longer proper interval require $\pi(W_{ij})=0$. Then every primitive has the form
$$
h(W_{ij})+\sigma(y_{ij})+dH
$$
for some class $y_{ij}\in H^{e_{ij}}$. The adjustment removes $dH$ and changes only strictly longer entries besides that one. Induction proves that every possible output can be obtained with the normalized entries $h(W_{ij})+\sigma(y_{ij})$. Conversely each surviving assignment of these cohomology variables gives a genuine defining system. In particular, solving the different shorter equations independently without preserving their shared entries would be insufficient.

## A family with the first obstruction at a prescribed prime power

Start with a triangular circle. Map a cycle of $3m$ edges around it $m$ times, join corresponding paths by a triangulated strip, then cap the long cycle by a cone. The test function power lists the simplices explicitly. In characteristic $p$ dividing $m$, let $q=p^{v_p(m)}$. For every nonzero degree-one class $a$ the repeated product of $n$ copies of $a$ has the following behavior.

| Arity | Result |
|---|---|
| $2\le n<q$ | Contains zero |
| $n=q$ | Defined and omits zero |
| $n>q$ | Undefined |

In characteristic zero and characteristics not dividing $m$ there is no nonzero degree-one class.

To prove the claim, all defining cochains now have degree one and all inner signs are positive. For each oriented edge with increasing endpoints form an upper unitriangular matrix $P=I-A$ of size $n+1$, with entries $A_{ij}$ evaluated on the edge. Use the inverse for the opposite orientation. A full system, including the last entry, is precisely the triangle rule $P_{02}=P_{01}P_{12}$ on each ordered triangle, by expanding the product. A proper system is the same rule modulo the central subgroup supported off the diagonal only at $(0,n)$. Indeed this quotient ignores exactly that equation and the final coordinate.

For either group, the product $P$ around the small triangle boundary must satisfy $P^m=I$ in that group. The strip triangles identify the long path product with the $m$th power up to conjugation by a joining edge, and the cone triangles force the long product to be the identity. Conversely, given such a matrix, take identity transport on two short circle edges and the specified matrix on the last, in cyclic orientation. Copy these values to the long cycle, put identities on the joining edges and use the triangle rule to fill the diagonals. The cone edge transports can be assigned by successive partial products, consistently because the total is the identity.

For the additive group this calculation identifies $H^1$ with the scalars $a$ satisfying $ma=0$. In detail, the period around the small circle determines the cocycle modulo coboundaries. When the period vanishes choose vertex potentials by summing along the circle, extend them along the joining edges, and then to the cone apex. The triangle rules guarantee all differences match. For matrices, each first-superdiagonal coordinate adds under multiplication. Thus prescribing every consecutive class as the same nonzero $a$ means every first-superdiagonal entry of the period matrix is $-a$ under this scalar identification.

Write $P=I+N$ and $m=qb$ with $p\nmid b$. In characteristic $p$,
$$
P^m-I=(I+N^q)^b-I=b N^q+\text{higher powers of }N^q.
$$
For $q>n$ this vanishes. For $q\le n$ the $q$th superdiagonal has entries $b(-a)^q\ne0$. At $q=n$ only the ignored corner is affected, while at $q<n$ the violation persists even in the quotient. This proves the table. It explains how arbitrarily high defining arities can distinguish examples invisible to all shorter repeated zero-membership tests.

## Computation and interface

After normalization, split each $W_{ij}$ by finite linear operations and impose polynomial equations on its cohomology coordinates. Use existential variables for the internal entries, made universal when the membership test lies under an odd number of negations. All shorter equations and their shared entries are retained. The linear extension of the split map off cocycles is harmless because every accepted assignment satisfies the shorter equations first. Field elimination and prime specialization follow **Cohomology.md**. Within algebraically closed field elimination the listing keeps a common Boolean polarity over each block of equal quantifiers. A single monomial vanishes exactly when its coefficient or one supported variable vanishes, so positive exponents can be reduced to one for such a test.

A higher task supplies facets, a field as in **Cohomology.md**, a prefix and a formula. Each prefix entry gives exists or forall, a name and a nonnegative degree. Terms are names, zero with a degree, or binary sums and differences of terms of the same degree. Formulas use equality, Boolean operations and a product atom with an input list and a candidate output. Product inputs have positive degrees. Negating membership of zero includes undefined products. To express definedness, existentially quantify an output and ask for membership.

A higher_price task supplies an arrangement with an empty map list and an observables list. Each observable names a region and gives a prefix and formula on its finite ordered face-chain model. Take one finite observation world per legal parameter row. In the all setting the goal is the vector of full field profiles. Specializing these vectors at every prime in their combined exception lists gives the separate planning tasks. Zero represents the generic case and includes every unlisted prime. The common strategy need only return a profile once, after which any characteristic can be read from it.

Save the listings beside the modules of **Cohomology.md** and dependencies, including closed_fields.py. Register with higher.install(). Run test_higher.py with assertions enabled. The tests compare 78 complete profiles from the family above, exercise arities eight and nine, and verify a hidden choice between a point and a projective-plane model whose observation price is nine in characteristic two and zero generically. The method is exact but the number and degrees of symbolic terms can grow rapidly with arity.

## higher.py

```python
"""Higher operations using normalized defining systems and real arrangement pricing."""
from functools import lru_cache
import engine
import arrangement as arr
import quivers
import cohomology as h
import closed_fields as ac

need = h.need


def compile_formula(p,K,F):
    @lru_cache(None)
    def space(d):
        return h.Space(F,K,d)
    prefix,env = [],{}
    def vector(d,mode):
        v = {}
        for i in range(len(space(d).reps)):
            name = "y"+str(len(prefix))
            prefix.append([mode,name])
            v[i] = {(name,):1}
        return v

    need(type(p["prefix"]) is list)
    for a in p["prefix"]:
        need(type(a) is list and len(a)==3 and a[0] in ("exists","forall") and ac.name(a[1])
             and a[1] not in env and type(a[2]) is int and a[2]>=0)
        env[a[1]] = a[2],vector(a[2],a[0])

    def term(t):
        if type(t) is str:
            return env[t]
        need(type(t) is list and t)
        if t[0]=="zero":
            need(len(t)==2 and type(t[1]) is int and t[1]>=0)
            return t[1],{}
        need(len(t)==3 and t[0] in ("+","-"))
        i,u = term(t[1])
        j,v = term(t[2])
        need(i==j)
        return i,h.plus(u,v,1 if t[0]=="+" else -1)

    def bracket(inputs,output,neg):
        need(type(inputs) is list and len(inputs)>=2)
        n = len(inputs)
        A,degs,tests = {},{},["and"]
        for i,t in enumerate(inputs):
            d,x = term(t)
            need(d>=1)
            A[i,i+1] = space(d).lift(x)
            degs[i,i+1] = d
        for length in range(2,n+1):
            for i in range(n+1-length):
                j = i+length
                d = degs[i,i+1]+degs[i+1,j]-1
                degs[i,j] = d
                w = {}
                for k in range(i+1,j):
                    a,b = degs[i,k],degs[k,j]
                    w = h.plus(w,h.cup(K,a,b,A[i,k],A[k,j]),(-1)**(a+1))
                z,U = space(d+1).split(w)
                if length==n:
                    e,v = term(output)
                    need(e==d+1)
                    sign = (-1)**(degs[0,1]+1) if n==2 else (
                            (-1)**(degs[1,2]+1) if n==3 else 1)
                    tests.append(h.zero(h.plus(z,v,-sign)))
                else:
                    tests.append(h.zero(z))
                    y = vector(d,"forall" if neg else "exists")
                    A[i,j] = h.plus(U,space(d).lift(y))
        return tests

    def test(t,neg=False):
        if type(t) is bool:
            return t
        need(type(t) is list and t)
        if t[0] in ("and","or","not"):
            need(t[0]!="not" or len(t)==2)
            return [t[0]]+[test(a,neg!=(t[0]=="not")) for a in t[1:]]
        need(len(t)==3)
        if t[0]=="product":
            return bracket(t[1],t[2],neg)
        need(t[0]=="=")
        i,u = term(t[1])
        j,v = term(t[2])
        need(i==j)
        return h.zero(h.plus(u,v,-1))
    f = test(p["formula"])
    return prefix,f


def run(p,complexes,F):
    prefix,f = compile_formula(p,complexes,F)
    field = p["field"]
    if field=="real":
        return h.real.solve(dict(kind="reals",prefix=prefix,formula=h.real_formula(f)))["answer"]
    def reduce_coefficients(z):
        if type(z) is bool:
            return z
        if z[0]=="zero":
            return ["zero",[[a%F.p,e] for a,e in z[1] if a%F.p]]
        return [z[0]]+[reduce_coefficients(x) for x in z[1:]]
    if F.p:
        f = reduce_coefficients(f)
    def nnf(f,neg):
        if type(f) is bool:
            return f!=neg
        if f[0]=="not":
            return nnf(f[1],not neg)
        if f[0]=="zero":
            if len(f[1])==1:
                a,e = f[1][0]
                f = ["zero",[[1 if F.p else a,dict.fromkeys(e,1)]]]
            return ["not",f] if neg else f
        op = ("or" if f[0]=="and" else "and") if neg else f[0]
        return [op]+[nnf(x,neg) for x in f[1:]]
    negative = bool(prefix and prefix[-1][0]=="forall")
    D = ac.parse(dict(kind="closed_fields",characteristic=F.p,prefix=prefix,formula=nnf(f,negative)))
    for mode,x in reversed(prefix):
        if (mode=="forall")!=negative:
            D = ac.neg(D)
            negative = not negative
        if type(field) is list:
            _,prime,k = field
            guard = ac.parse_formula(["zero",[[1,{x:prime**k}],[-1,{x:1}]]],{x})
            D = ac.both(guard,D)
        D = ac.exists(D,x)
    if negative:
        D = ac.neg(D)
    return ac.profile(D) if field=="all" else ac.truth(D,F.p)


def evaluate(p,complexes):
    field = p["field"]
    if field=="all":
        F = quivers.Field()
        data = run(p,complexes,F)
        generic = data["generic"]
        flipped = sorted(set(data["exceptions"])|F.bad)
        return dict(generic=generic,exceptions=[q for q in flipped
                    if ac_profile_at(p,complexes,q)!=generic])
    F = quivers.Field(field[1] if type(field) is list else 0 if field=="real" else field)
    return run(p,complexes,F)


def ac_profile_at(p,complexes,q):
    return run(dict(p,field=q),complexes,quivers.Field(q))



def parse(p):
    need(type(p) is dict)
    h.layout(dict(kind="cohomology",complexes={},field=p["field"],prefix=[],formula=True))
    if p["kind"]=="higher":
        need(set(p)=={"kind","facets","prefix","field","formula"})
        compile_formula(p,{},quivers.Field())
        return h.make_complex(p["facets"])
    need(p["kind"]=="higher_price" and set(p)=={"kind","field","arrangement","observables"})
    q = p["arrangement"]
    *_,regions = arr.parse(q)
    need(q["maps"]==[] and type(p["observables"]) is list and p["observables"])
    for t in p["observables"]:
        need(type(t) is dict and set(t)=={"region","prefix","formula"} and t["region"] in regions)
        compile_formula(t,{},quivers.Field())
    return q,regions


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    return dict(law="normalized higher products",mode=p["kind"])


def price(p):
    q,regions = parse(p)
    names,costs,chart,rows = arr.cases(q)
    cache = {}
    primes = set()
    for row in rows:
        points,above = arr.poset(list(map(tuple,row["cells"])))
        answers = []
        for j,t in enumerate(p["observables"]):
            S = {i for i,v in enumerate(points) if regions[t["region"]](v)}
            key = j,tuple((i,tuple(x for x in above[i] if x in S)) for i in sorted(S))
            if key not in cache:
                d = len(q["forms"])
                K = dict(enumerate(arr.chains(above,S,d)))
                cache[key] = evaluate(dict(t,field=p["field"]),K)
            z = cache[key]
            answers.append(z)
            if p["field"]=="all":
                primes.update(z["exceptions"])
        row["answer"] = answers
    out = arr.plan(names,costs,rows,q["budget"])
    if p["field"]=="all":
        def at(k):
            data = [dict(row,answer=[z["generic"]!=(k in z["exceptions"])
                                    for z in row["answer"]]) for row in rows]
            return arr.plan(names,costs,data,q["budget"])
        out["per_characteristic"] = [[k,at(k)] for k in [0]+sorted(primes)]
    return dict(out,rows=rows,chart=chart)


def solve(p):
    if not recognizes(p):
        return None
    if p["kind"]=="higher_price":
        return price(p)
    z = evaluate(p,parse(p))
    if p["field"]=="all":
        return dict(answer=z["generic"] and not z["exceptions"],fields=z)
    return dict(answer=z)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(z)==engine.canonical(solve(p))
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    for key in ("higher","higher_price"):
        engine.MODULES[key] = sys.modules[__name__]
```

## test_higher.py

```python
import higher as h
import engine


def power(m):
    v = [0,1,2]*m
    k = len(v)
    return [t for i in range(k) for t in [
        [i+10,(i+1)%k+10,v[i]],[v[i],v[(i+1)%k],(i+1)%k+10],[7,i+10,(i+1)%k+10]]]


def test(m,n,mode,field="all"):
    inputs = ["a"]*n
    prefix = [["exists","a",1]]
    f = ["not",["product",inputs,["zero",2]]]
    if mode=="defined":
        prefix.append(["exists","v",2])
        f = ["product",inputs,"v"]
    return dict(kind="higher",facets=power(m),field=field,prefix=prefix,
                formula=["and",["not",["=","a",["zero",1]]],f])


def spectra():
    count = 0
    for m in (2,3,4,5,6,8,9,10,12):
        for n in range(2,min(m+2,7)):
            for mode in ("missing","defined"):
                z = h.solve(test(m,n,mode))
                want = []
                for p in (2,3,5):
                    k = 1
                    while m%(k*p)==0:
                        k *= p
                    if k>1 and (n>=k if mode=="missing" else n<=k):
                        want.append(p)
                assert z["fields"]==dict(generic=False,exceptions=want),(m,n,mode,z,want)
                count += 1
    for m in (8,9):
        assert h.solve(test(m,m,"missing",2 if m==8 else 3))["answer"]
        assert h.solve(test(m,m,"defined",2 if m==8 else 3))["answer"]
    assert not h.solve(test(4,3,"missing",["finite",2,1]))["answer"]
    assert h.solve(test(4,4,"missing",["finite",2,1]))["answer"]
    return count


def hidden():
    # Select either a projective plane cone without apex or the apex alone.
    facets = [set(x) for x in ("012","013","024","035","045","125","134","145","234","235")]
    forms = {str(i):[0]+[int(i==j) for j in range(6)] for i in range(6)}
    base = ["and",["or",*[[">",x] for x in forms]],*[[">=",x] for x in forms],
            ["or",*[["and",*[["=",x] for x in forms if x not in f]] for f in facets]]]
    apex = ["and",*[["=",x] for x in forms]]
    forms["switch"] = ["t"]+[0]*6
    sets = {"a":["or",["and",["=","switch"],apex],["and",["!=","switch"],base]]}
    q = dict(kind="arrangement",free=["t"],prefix=[],legal=True,
             questions={"zero":[["=","t",0],9]},budget=8,forms=forms,sets=sets,maps=[])
    z = test(2,2,"missing")
    obs = dict(region="a",prefix=z["prefix"],formula=z["formula"])
    p = dict(kind="higher_price",arrangement=q,field="all",observables=[obs])
    r = h.solve(p)
    assert not r["answer"] and r["price"]==9
    assert [(k,d["price"]) for k,d in r["per_characteristic"]]==[(0,0),(2,9)]
    h.install()
    t = test(4,4,"missing",2)
    r = engine.solve(t)
    assert r["answer"] and engine.verify(t,r)


if __name__=="__main__":
    print(spectra(),"complete profiles checked")
    hidden()
    print("Field-dependent prices and engine verification passed")
```
