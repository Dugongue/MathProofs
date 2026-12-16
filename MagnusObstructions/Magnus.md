# Finding the first nonzero higher product without an arity cutoff

Start with a bouquet of triangular circles labeled by generators. Attach a disk along each of finitely many balanced words in these generators and their inverses. Balanced means that the total signed exponent of each generator is zero in each word. Permit a relator to be specified as $w^h$ with a signed integer $h\ne0$ without expanding the power. A finite simplicial model uses a separate edge cycle tracing each word, a triangulated strip joining it to its image and a cone filling the cycle. Freely reduce words first and omit empty relators.

For each field characteristic the solver finds the least $n\ge2$ at which **some tuple of degree-one classes has a defined $n$-fold product omitting zero**. At every smaller arity all tuples have products containing zero. A result of null means there is no obstruction at any arity. A single computation gives the generic answer and exactly the exceptional primes. It includes basis-word witnesses and ranks of all consecutive tensor cuts for the leading obstruction of each relator. There is no search parameter for the maximum arity.

For example the word $[a,b]=aba^{-1}b^{-1}$ has first obstruction two. For its $2^{200}3^{101}$th power the first obstruction is $2^{201}$ in characteristic two, $2\cdot 3^{101}$ in characteristic three and two otherwise. The ordinary input word still has length four.

## From higher products to relations

Use the sign convention of **Higher.md**. For degree-one inputs all defining cochains have degree one, and the equations are
$$
dA_{ij}=\sum_{i<k<j}A_{ik}A_{kj}.
$$
On increasing oriented edges assign upper unitriangular matrices $P=I-A$ of size $n+1$, and on reversed edges use inverses. On an ordered triangle, expanding $P_{02}=P_{01}P_{12}$ gives the displayed equation by the alternating coboundary and the front-face, back-face cup product. Ignoring only the top right corner amounts to taking the quotient by the central subgroup supported off the diagonal at that corner. Hence a defining system is a flat assignment in this quotient, and a full assignment in the original group is equivalent to membership of zero. In fact the last equation is exactly the requirement that the output cocycle be a coboundary.

The period matrices around the generator circles must satisfy the relators in the chosen group. The strip triangles identify a cycle product with the corresponding word in the periods up to conjugation, and cone triangles require the cycle product to be identity. Conversely, choose identity transports on two edges of each triangular circle, placing the prescribed generator period on the last edge in cyclic orientation. Copy these transports along the word cycles, take identities on the joining edges, fill the strip diagonals by composition and use successive partial products from the cone apex. The relation is precisely the closing condition.

For the additive group, periods identify degree-one cohomology with arbitrary generator values since the words are balanced. Zero generator periods imply the cochain is exact by choosing potentials first on the circles, extending across the joining edges and then to the apex of each cone. Thus prescribing the $n$ classes amounts to prescribing the negatives of their generator periods on the first superdiagonal of every matrix. Other superdiagonals are free to vary.

## The first homogeneous part

Substitute $g_i\mapsto1+X_i$ and $g_i^{-1}\mapsto 1-X_i+X_i^2-\cdots$ in the noncommutative formal series ring. For each nonempty reduced relation let $D$ be the least positive degree with a nonzero coefficient in the given field. Balance gives $D\ge2$. Finiteness will follow below.

Take the minimum $d$ of these degrees over the relations. If there are no relations any periods work. Otherwise substitute strictly upper triangular matrices $N_i$ for the $X_i$, so the generator matrices are $I+N_i$. Products of length $k$ vanish below the $k$th superdiagonal. In size $n+1$ for $n<d$ all relations therefore hold automatically. At $n=d$ they hold automatically modulo the corner. The only potentially nonzero entries of a relation minus identity are then its corner values
$$
\sum_{i_1,\ldots,i_d}
c_{i_1\cdots i_d}(N_{i_1})_{01}(N_{i_2})_{12}\cdots(N_{i_d})_{d-1,d}
$$
with the degree-$d$ coefficients of that relation. These do not depend on any choices above the first superdiagonal. Pick a nonzero coefficient and choose each successive superdiagonal slot to be one for the corresponding generator and zero for the others. This prescribes legitimate classes and forces that relation to fail in the full group. Thus $d$ is exactly the first obstruction and the coefficient word is a witness over every field of that characteristic.

The tensor computed for each relator is its own first homogeneous part. When that degree exceeds the minimum, the algorithm makes no claim that all products at that later degree are defined in the simultaneous presentation.

## Finite linear computation on an unpowered word

Write a nonempty reduced word as consecutive runs $g_{i_1}^{a_1}\cdots g_{i_s}^{a_s}$ of distinct neighboring generators with nonzero exponents. In characteristic zero put $q_j=1$. In characteristic $p$ put $q_j=p^{v_p(a_j)}$. The first positive degree of the $j$th run is $q_j$, with coefficient $a_j/q_j$. Indeed $(1+X)^{a_j}=(1+X^{q_j})^{a_j/q_j}$ in positive characteristic, also for negative exponents by inversion. The coefficient word $X_{i_1}^{q_1}\cdots X_{i_s}^{q_s}$ is nonzero since producing its $s$ runs requires using all $s$ input runs, hence fixes all exponents. Its total degree is at most the expanded letter length $m$ of this base word.

To avoid enumerating exponentially many coefficient words use states $0,\ldots,m$. Start at state zero and accept with weight one at every state. For a requested symbol $i$, move from the last used position $a$ to an occurrence $b$ of generator $i$ later in the word, with weight $+1$ for a positive letter and $-1$ for an inverse. An inverse also permits $b=a$ with weight $-1$. Each path chooses the contributing letters in order. Positive letters contribute at most one symbol and inverse letters contribute arbitrary repetitions with alternating sign. This is exactly the series expansion.

With transition matrices $M_i$ a coefficient is $\alpha M_{i_1}\cdots M_{i_k}\beta$. At each exact length keep a basis of reachable row vectors, retaining an actual word for each. Applying every transition to the preceding basis spans the next level. The first positive length for which some basis row pairs nontrivially with $\beta$ is therefore $D$. The run argument guarantees termination by $m$.

For a cut after $k$ letters also compute a basis of column vectors reachable backwards from $\beta$ in exactly $D-k$ steps. The rank of the pairing of these two bases equals the rank of the full matrix with rows all prefixes and columns all suffixes. Expanding in bases gives one rank inequality, and the basis rows and columns come from actual words, giving the reverse inequality. This determines every consecutive flattening rank.

## Powers and exceptions

Write a base series as $1+R$ with first part $T$ at degree $D$. In characteristic $p$ let $q=p^{v_p(h)}$, and take $q=1$ in characteristic zero. Since powers of $R$ commute with each other,
$$
(1+R)^h=(1+R^q)^{h/q}
$$
in the respective field. The new first part is $(h/q)T^{\otimes q}$ at degree $qD$. It is nonzero by repeating any nonzero coefficient word. For a base witness coefficient $c$ the powered coefficient is $(h/q)c^q=(h/q)c$ in the prime field. A cut between whole blocks has rank one. A cut inside a block has the base cut rank at that offset, since full blocks on either side are fixed nonzero tensor factors. Thus the power and all cut ranks are represented compactly.

Compute first over the rationals, protecting pivot primes by the elimination rule of **Quivers.md**, and include prime divisors of the chosen coefficients and powers. Outside these finitely many primes, reductions preserve all basis, rank and witness decisions. In particular earlier zero coefficients stay zero and the selected nonzero one survives. Recompute in every candidate characteristic and report exactly the changes of the simultaneous first degree. The generic witness outside the candidates is read with coefficient reduced in the chosen characteristic.

## Interface and prices

Save the files with **Quivers.md** and its dependencies and call magnus.install(). A relator is a pair of a signed letter list and a nonzero power. Positive integer labels are generators and negative labels their inverses. The first_product task tests whether the first obstruction is at least the given minimum, taking no obstruction as infinity. Characteristic zero, a prime and all are supported. For each relation the witness word repeats the stated number of times. Its base cut-rank list includes both endpoints.

A product_price task treats the characteristic as hidden. A question gives a positive integer and a positive price. It asks whether that integer vanishes in the field. Add the prime divisors of the question integers to the computation candidates. One generic row handles characteristic zero and every unlisted prime. The finite profile solver then identifies the first obstruction at minimum worst-case price or returns conflicting rows. For example the two relators $[a,b]^6$ and $[[a,b],c]$ give degree three precisely in characteristics two and three. Queries for two and three separately at prices one and two beat a direct query for six at price five.

Run test_magnus.py with assertions enabled. It checks compressed powers, adaptive prices, and 180 comparisons against direct truncated expansions including their cut ranks. Verification reruns the computation. Arithmetic growth and integer factorization can be expensive. Compression is for the outer powers, with linear state count in each supplied base word.

## magnus.py

```python
"""First nonzero higher obstruction from balanced words, in all characteristics."""
from math import isqrt
import engine
import arrangement as arr
import quivers

need = arr.need


def parse(p):
    need(type(p) is dict and type(p["relators"]) is list)
    data = []
    for i,t in enumerate(p["relators"]):
        need(type(t) is list and len(t)==2 and type(t[0]) is list
             and type(t[1]) is int and t[1]!=0)
        w = []
        for x in t[0]:
            need(type(x) is int and x!=0)
            if w and w[-1]==-x:
                w.pop()
            else:
                w.append(x)
        need(all(w.count(j)==w.count(-j) for j in set(w)))
        if w:
            data.append((i,w,t[1]))
    if p["kind"]=="first_product":
        need(set(p)=={"kind","relators","minimum","characteristic"})
        need(type(p["minimum"]) is int and p["minimum"]>=2)
        c = p["characteristic"]
        need(c=="all" or type(c) is int and (c==0 or (c>=2 and all(c%i for i in range(2,isqrt(c)+1)))))
    else:
        need(p["kind"]=="product_price" and set(p)=={"kind","relators","questions","budget"})
        need(type(p["budget"]) is int and p["budget"]>=0 and type(p["questions"]) is dict)
        for name,v in p["questions"].items():
            need(type(name) is str and name and type(v) is list and len(v)==2
                 and all(type(k) is int and k>0 for k in v))
    return data


def recognizes(p):
    try:
        parse(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,RecursionError,ArithmeticError):
        return False


def bounds(p):
    return dict(law="first higher obstruction",length=sum(len(w) for i,w,e in parse(p)))


def transfer(w):
    letters = sorted(set(map(abs,w)))
    M = {x:[] for x in letters}
    for j,x in enumerate(w,1):
        for i in range(j+int(x<0)):
            M[abs(x)].append((i,j,1 if x>0 else -1))
    return M


def step(F,M,layer,reverse=False):
    basis,out = {},[]
    for old,u in layer:
        for x,edges in M.items():
            v = {}
            for i,j,a in edges:
                if reverse:
                    i,j = j,i
                if i in u:
                    F.add(v,j,a*u[i])
            t = F.reduce(basis,v)
            if t:
                F.insert(basis,t,{})
                out.append(((x,)+old if reverse else old+(x,),v))
    return out


def initial(F,w):
    M = transfer(w)
    left = [[((),{0:1})]]
    for d in range(1,len(w)+1):
        layer = step(F,M,left[-1])
        left.append(layer)
        hit = next(((u,F.norm(sum(v.values()))) for u,v in layer
                    if F.norm(sum(v.values()))),None)
        if hit is not None:
            break
    need(hit is not None)
    F.protect(hit[1])
    right = [((),dict.fromkeys(range(len(w)+1),1))]
    ranks = []
    for a in range(d,-1,-1):
        mat = []
        for _,v in right:
            col = {}
            for i,(_,u) in enumerate(left[a]):
                z = F.norm(sum(x*v.get(j,0) for j,x in u.items()))
                if z:
                    col[i] = z
            mat.append(col)
        ranks.append(len(mat)-len(F.null(mat)))
        if a:
            right = step(F,M,right,True)
    return d,list(hit[0]),int(hit[1]),ranks[::-1]


def analyze(F,data):
    rows = []
    for i,w,e in data:
        d,word,c,ranks = initial(F,w)
        rep = 1
        if F.p:
            while e%F.p==0:
                rep *= F.p
                e //= F.p
            coefficient = e*c%F.p
        else:
            coefficient = e*c
            F.protect(e)
        need(coefficient)
        rows.append(dict(index=i,arity=d*rep,word=word,repetitions=rep,
                         coefficient=coefficient,cut_ranks=ranks))
    return dict(first=min((a["arity"] for a in rows),default=None),relations=rows)


def spectrum(data):
    F = quivers.Field()
    generic = analyze(F,data)
    entries = [[p,analyze(quivers.Field(p),data)] for p in sorted(F.bad)]
    return dict(generic=generic,candidates=entries,
                changes=[p for p,z in entries if z["first"]!=generic["first"]])


def solve(p):
    if not recognizes(p):
        return None
    data = parse(p)
    if p["kind"]=="first_product":
        char = p["characteristic"]
        def test(z):
            return z["first"] is None or z["first"]>=p["minimum"]
        if char!="all":
            z = analyze(quivers.Field(char),data)
            return dict(answer=test(z),result=z)
        s = spectrum(data)
        return dict(answer=test(s["generic"]) and all(test(z) for q,z in s["candidates"]),spectrum=s)
    s = spectrum(data)
    candidates = dict(s["candidates"])
    names = sorted(p["questions"])
    values = [p["questions"][x][0] for x in names]
    costs = [p["questions"][x][1] for x in names]
    primes = set(candidates)|{q for x in values for q in arr.primes(x)}
    cases = [dict(characteristic=q,bits=[bool(q and x%q==0) for x in values],
                  answer=candidates.get(q,s["generic"])["first"]) for q in [0]+sorted(primes)]
    return dict(rows=cases,spectrum=s,**arr.plan(names,costs,cases,p["budget"]))


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    for kind in ("first_product","product_price"):
        engine.MODULES[kind] = sys.modules[__name__]
```

## test_magnus.py

```python
from collections import Counter
from random import Random
import engine
import magnus as m


def task(w,e=1,p="all"):
    return dict(kind="first_product",relators=[[w,e]],minimum=2,characteristic=p)


def inverse(w):
    return [-i for i in w[::-1]]


def comm(a,b):
    return a+b+inverse(a)+inverse(b)


def examples():
    u = comm([1],[2])
    v = comm(u,[3])
    assert m.solve(task(v))["spectrum"]["generic"]["first"]==3
    base = m.solve(task(u,2**200*3**101))["spectrum"]
    assert base["generic"]["relations"][0]["cut_ranks"]==[1,2,1]
    assert base["changes"]==[2,3]
    assert dict(base["candidates"])[2]["first"]==2**201
    assert dict(base["candidates"])[3]["first"]==2*3**101
    d = m.solve(task(u*2))["spectrum"]
    assert d["changes"]==[2] and dict(d["candidates"])[2]["first"]==4
    assert m.solve(task([1,-1]))["spectrum"]["generic"]["first"] is None
    assert not m.recognizes(task([1,-2]))
    q = dict(kind="product_price",relators=[[u,6],[v,1]],
             questions={"two":[2,1],"three":[3,2],"both":[6,5]},budget=3)
    m.install()
    z = engine.solve(q)
    assert z["answer"] and z["evidence"]["test"]["price"]==3 and engine.verify(q,z)
    assert not m.solve(dict(q,questions={"two":[2,1]}))["answer"]


def direct(w,p,limit):
    v = {():1}
    for x in w:
        out = Counter()
        for a,c in v.items():
            for j in range(1+(limit-len(a) if x<0 else min(1,limit-len(a)))):
                out[a+(abs(x),)*j] += c*((-1)**j if x<0 else 1)
        v = {a:c%p for a,c in out.items() if c%p} if p else dict(out)
    return {a:c for a,c in v.items() if c and a}


def brute():
    rng = Random(711)
    for i in range(45):
        def word():
            return [rng.choice([-2,-1,1,2]) for j in range(rng.randrange(1,5))]
        w = comm(word(),word())
        if i%4==0:
            w = w*2
        if i%7==0:
            w = comm(w,[2])
        for p in (0,2,3,5):
            z = m.solve(task(w,p=p))["result"]
            v = direct(w,p,6)
            d = min(map(len,v),default=None)
            if d is None:
                assert z["first"] is None or z["first"]>6
                continue
            assert z["first"]==d
            row = z["relations"][0]
            assert v[tuple(row["word"])]==row["coefficient"]
            for k in range(d+1):
                cols = {}
                for a,x in v.items():
                    if len(a)==d:
                        cols.setdefault(a[:k],{})[a[k:]] = x
                rank = len(cols)-len(m.quivers.Field(p).null(list(cols.values())))
                assert row["cut_ranks"][k]==rank
    return 180


if __name__=="__main__":
    examples()
    print("Powers, commutators and adaptive prices passed")
    print(brute(),"direct truncated series checks")
```
