# Joint isomorphism of persistence diagrams in every field characteristic

Individual ranks do not determine how several maps fit together. This adapter compares two finite diagrams of vector spaces and linear maps, requiring **one change of basis at each vertex** to intertwine every arrow. Loops and parallel arrows are allowed. For two diagrams specified by integer matrices, the output gives the characteristic-zero result and exactly the primes where the result reverses. It applies to all fields of each characteristic, including finite fields.

A second interface starts with the moving real arrangements of **Arrangement.md**. For each legal parameter case it forms the requested homology diagrams and prices the information needed to identify their simultaneous isomorphism class over a chosen characteristic or over all fields. Separate degrees are treated as separate diagrams.

## A price separation of arbitrary size

Let the center be $C=\{0,1\}\subset\mathbb R$. Use a fixed singleton $A_0=\{0\}$ and moving singletons $A_i=\{t_i\}$ with independent $t_i\in\{0,1\}$. Request only the inclusions $A_i\to C$, including the fixed one. Each individual degree-zero map has identical abstract group and field data for every setting. Identifying the entire list of those individual answers costs zero.

In the joint diagram the image line of $A_i$ coincides with that of $A_0$ exactly when $t_i=0$. This relation is invariant under one common change of basis at the center, in every characteristic. Hence all bit settings give distinct joint diagrams. With the individual bit queries at positive prices $w_i$, every path must query every moving bit, since changing an unqueried bit changes the diagram. The optimum is $\sum_i w_i$. The tests include the one-bit instance at price seven.

## Linear equations and determinant polynomials

For vertices of equal respective dimensions and corresponding arrows $U_e,V_e$ from $i$ to $j$, solve the linear equations
$$
X_j U_e=V_e X_i
$$
in all entries of the unknown square matrices $X_i$. Unequal vertex dimensions immediately forbid an isomorphism. Column elimination gives a basis of the solution space. Introduce one indeterminate per basis vector, making every matrix entry a linear form.

An isomorphism exists over a sufficiently large field exactly when each vertex determinant is a nonzero polynomial. Indeed the product is then nonzero since the polynomial ring over a field is an integral domain. Over a field larger than the individual variable degrees, a nonzero polynomial is nonzero somewhere, by induction on variables using the univariate root bound. The implementation first tries a few specializations at each vertex and otherwise expands the determinant as a polynomial by signed minors. Different vertices can use different successful specializations because the required test is nonvanishing as a polynomial. A single simultaneous point is justified by the product argument.

### Why this decides the original field, even when it is small

A finite field admits finite extensions of arbitrarily large cardinality. Otherwise the degrees of monic irreducibles would be bounded, so there would be finitely many. A nonconstant product of them plus one has an irreducible factor outside the list. Taking the quotient by a large-degree irreducible gives the desired extension. Thus some finite extension suffices for the determinant test. The linear solution basis extends by the same elimination pivots.

Here is a descent proof. Every nonzero finite diagram decomposes into indecomposable diagrams by splitting direct sums while total dimension decreases. For an endomorphism of an indecomposable diagram, kernels and images of sufficiently large powers stabilize at all vertices. They are subdiagrams and are complementary, by the usual stable kernel and image argument at each vertex. The endomorphism is therefore invertible or nilpotent. Two nonunits in its endomorphism ring cannot have invertible sum $u$. Multiplying on the right by $u^{-1}$ would express the identity as the sum of two nonunits, one nilpotent and the other consequently invertible by a finite geometric series.

For two decompositions of the same diagram, include the first summand $A$ of one decomposition and project back onto it through each summand $B_j$ of the other. The composite endomorphisms of $A$ sum to its identity. Some composite is invertible by the preceding nonunit property. Thus $A\to B_j$ has a retraction and is an isomorphism by indecomposability of $B_j$. The projection of $A$ onto $B_j$ being invertible means $A$ can replace $B_j$ while keeping the other summands. Quotient by $A$ and induct. This proves uniqueness of the multiset of indecomposables.

If diagrams become isomorphic over an extension of degree $h$, restrict scalars and use a field basis. The two direct sums of $h$ copies are isomorphic over the original field. Uniqueness just proved cancels the common multiplicity $h$. Thus the polynomial criterion works over the original field. It depends only on the characteristic when the original data come from the prime field.

## Finding exactly the exceptional characteristics

Run the construction over the rationals, recording prime divisors of the numerator and denominator of every nonzero pivot used in a division. Also protect one nonzero determinant coefficient if symbolic expansion proved a vertex feasible. Successful concrete determinant tests already protect their pivots. Outside these primes all normalized matrices, kernels, chosen homology bases and polynomial calculations reduce to the same calculations in the prime field.

For clarity, in column reduction a canceled entry that vanishes earlier modulo a prime requires only a zero subtraction. The next new leading position that was used as a rational pivot survives by construction. A column reducing to zero over the rationals also reduces to zero modulo every unexcluded prime. Consequently rank and basis decisions agree. A zero determinant polynomial remains zero, while a protected nonzero coefficient stays nonzero. An early rejection only needs the calculations leading up to that rejection. Finally recompute at each candidate prime and retain precisely the actual reversals.

For example four labeled lines into a two-dimensional center may be generated by $(1,0),(0,1),(1,1),(1,a)$. The first three force an intertwining automorphism at the center to be scalar. Thus $a=3$ and $a=8$ give isomorphic diagrams exactly in characteristic five.

## From regions to joint diagrams

Use the simultaneous finite order complexes from **Arrangement.md**. The vertex ordering is shared, so an inclusion sends an oriented simplex to the identically ordered simplex in the larger complex. In each degree first reduce the outgoing boundary matrix to obtain a cycle basis. Insert incoming boundaries into an elimination basis, then extend it with reduced cycles. The added vectors represent a homology basis. To find an arrow matrix, carry each representative into the larger complex and reduce it there, recording only its homology coordinates. Since the representative is a cycle the remainder is zero. The same rational pivot protection applies to these steps. The method thus computes homology **over** the selected field, including characteristic-dependent cycles.

For each degree use the named sets appearing in the map requests as vertices. An invalid inclusion is flagged and its arrow omitted. Two cases can match only if the flags agree. Simultaneous isomorphism in all requested degrees is an equivalence relation at each characteristic. Its intersection over every characteristic is also an equivalence relation. Compare each legal case with existing representatives until a match occurs or a new class is established. The finite observation solver then identifies this class at minimum worst-case price, or gives conflicting cases with identical replies.

## Running the code

Save the listings beside the modules of **Arrangement.md**, **Integral.md**, **RealCharts.md** and the Universal Engine. Run test_quivers.py with assertions enabled. Register with quivers.install().

* A quiver task gives a common list of vertex dimensions and arrows. Each arrow contains the source and target indices followed by the two matrices as lists of columns.
* A diagram task wraps an arrangement task. Its map requests determine the diagrams described above.
* The characteristic is zero, a prime, or the string all. In every comparison, the generic flag applies outside the listed exception primes. The all option requires isomorphism at every characteristic.

Verification reruns the exact computation. The tests include 112 direct comparisons with exhaustive simultaneous conjugacy over small finite fields, characteristic-dependent lines, a zero-versus-positive observation price and a nonzero determinant polynomial that vanishes at every base-field point. Polynomial expansion, integer factorization and diagram sizes can be expensive. The procedure classifies over fields and makes no integral diagram classification claim.

## quivers.py

```python
"""Simultaneous isomorphism of diagrams over every field characteristic."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import isqrt
import engine
import integral
import arrangement as arr

need = integral.need


class Field:
    def __init__(self,p=0):
        self.p,self.bad = p,set()

    def norm(self,a):
        return a%self.p if self.p else Q(a)

    def protect(self,x):
        if not self.p:
            x = Q(x)
            need(x)
            self.bad.update(arr.primes(abs(x.numerator)))
            self.bad.update(arr.primes(x.denominator))

    def scale(self,v,k):
        return {i:t for i,x in v.items() if (t:=self.norm(k*x))}

    def add(self,v,i,a):
        x = self.norm(v.get(i,0)+a)
        if x:
            v[i] = x
        else:
            v.pop(i,None)

    def reduce(self,basis,v,t=None):
        v = self.scale(v,1)
        while v and (i:=min(v)) in basis:
            a = -v[i]
            w,z = basis[i]
            for j,x in w.items():
                self.add(v,j,a*x)
            if t is not None:
                for j,x in z.items():
                    self.add(t,j,a*x)
        return v

    def insert(self,basis,v,t):
        i = min(v)
        self.protect(v[i])
        k = pow(v[i],-1,self.p) if self.p else 1/Q(v[i])
        basis[i] = self.scale(v,k),self.scale(t,k)

    def null(self,cols):
        basis,out = {},[]
        for j,col in enumerate(cols):
            t = {j:1}
            v = self.reduce(basis,col,t)
            if not v:
                out.append(t)
            else:
                self.insert(basis,v,t)
        return out

    def homology(self,K,d):
        cycles = self.null(integral.boundary(K[d],K[d-1] if d else []))
        basis,reps = {},[]
        for w in integral.boundary(K[d+1],K[d]):
            v = self.reduce(basis,w)
            if v:
                self.insert(basis,v,{})
        for w in cycles:
            v = self.reduce(basis,w)
            if v:
                self.insert(basis,v,{})
                x,t = basis[min(v)]
                t[len(reps)] = 1
                reps.append({K[d][i]:a for i,a in x.items()})
        return basis,reps,{x:i for i,x in enumerate(K[d])}

    def diagram(self,complexes,edges,d):
        info = [self.homology(K,d) for K in complexes]
        dims = [len(x[1]) for x in info]
        maps = []
        for i,j in edges:
            source = info[i][1]
            basis,_,index = info[j]
            cols = []
            for w in source:
                c = {index[x]:v for x,v in w.items()}
                t = {}
                need(not self.reduce(basis,c,t))
                cols.append(self.scale(t,-1))
            maps.append(cols)
        return dims,maps

    def determinant(self,n,entries):
        # A monomial is a sorted tuple of variable indices, with repetitions.
        @lru_cache(None)
        def det(cols):
            if not cols:
                return {():1}
            out = {}
            row = n-len(cols)
            for i,col in enumerate(cols):
                terms = entries.get((row,col))
                if not terms:
                    continue
                sub = det(cols[:i]+cols[i+1:])
                for a,x in terms.items():
                    for b,y in sub.items():
                        self.add(out,tuple(sorted((a,)+b)),(-1)**i*x*y)
            return out
        return det(tuple(range(n)))

    def iso(self,edges,X,Y):
        dims,U = X
        if dims!=Y[0]:
            return False
        V = Y[1]
        cols = {(v,a,b):{} for v,n in enumerate(dims) for a in range(n) for b in range(n)}
        for k,(i,j) in enumerate(edges):
            # Unknown X_j on the left of U, unknown X_i on the right of V.
            for b,col in enumerate(U[k]):
                for h,x in col.items():
                    for a in range(dims[j]):
                        self.add(cols[j,a,h],(k,a,b),x)
            for h,col in enumerate(V[k]):
                for a,x in col.items():
                    for b in range(dims[i]):
                        self.add(cols[i,h,b],(k,a,b),-x)
        keys = list(cols)
        entries = [{} for n in dims]
        for r,vector in enumerate(self.null(list(cols.values()))):
            for k,x in vector.items():
                v,a,b = keys[k]
                entries[v].setdefault((a,b),{})[r] = x
        for n,t in zip(dims,entries):
            # A quick witness often avoids an expensive symbolic determinant.
            for pattern in (lambda i:1,lambda i:i+1,lambda i:(i+1)**2+1):
                M = [{} for i in range(n)]
                for (a,b),v in t.items():
                    self.add(M[b],a,sum(x*pattern(i) for i,x in v.items()))
                if not self.null(M):
                    break
            else:
                h = self.determinant(n,t)
                if not h:
                    return False
                self.protect(next(iter(h.values())))
        return True


def compare(decide):
    F = Field()
    generic = decide(F)
    return dict(generic=generic,exceptions=[p for p in sorted(F.bad) if decide(Field(p))!=generic])


def truth(data,p):
    if p=="all":
        return data["generic"] and not data["exceptions"]
    return data["generic"]!=(p in data["exceptions"])


def setup(p):
    need(type(p) is dict)
    char = p["characteristic"]
    need(char=="all" or (type(char) is int and
          (char==0 or (char>=2 and all(char%k for k in range(2,isqrt(char)+1))))))
    if p["kind"]=="quiver":
        need(set(p)=={"kind","characteristic","vertices","arrows"})
        dims = p["vertices"]
        need(type(dims) is list and all(type(n) is int and n>=0 for n in dims))
        need(type(p["arrows"]) is list)
        edges,matrices = [],[[],[]]
        for t in p["arrows"]:
            need(type(t) is list and len(t)==4)
            i,j = t[:2]
            need(all(type(k) is int and 0<=k<len(dims) for k in (i,j)))
            edges.append((i,j))
            for h,M in enumerate(t[2:]):
                need(type(M) is list and len(M)==dims[i])
                for col in M:
                    need(type(col) is list and len(col)==dims[j] and all(type(x) is int for x in col))
                matrices[h].append([{a:x for a,x in enumerate(col) if x} for col in M])
        return edges,(dims,matrices[0]),(dims,matrices[1])
    need(p["kind"]=="diagram" and set(p)=={"kind","characteristic","arrangement"})
    q = p["arrangement"]
    *_,regions = arr.parse(q)
    return q,regions


def recognizes(p):
    try:
        setup(p)
        return True
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    return dict(law="isomorphism in every characteristic",mode=p["kind"])


def diagrams(points,regions,requests):
    points,above = arr.poset(points)
    output = []
    for d in sorted({k for a,b,k in requests}):
        named = sorted({x for a,b,k in requests if k==d for x in (a,b)})
        masks = [{i for i,v in enumerate(points) if regions[x](v)} for x in named]
        edges = [(named.index(a),named.index(b)) for a,b,k in requests if k==d]
        mask = [masks[i]<=masks[j] for i,j in edges]
        output.append((d,mask,[edge for ok,edge in zip(mask,edges) if ok],
                       [arr.chains(above,m,d) for m in masks]))
    return output


def match(F,X,Y):
    for (d,mask,edges,K),(_,other,_,L) in zip(X,Y):
        if mask!=other or not F.iso(edges,F.diagram(K,edges,d),F.diagram(L,edges,d)):
            return False
    return True


def solve(p):
    if not recognizes(p):
        return None
    if p["kind"]=="quiver":
        edge,A,B = setup(p)
        data = compare(lambda F:F.iso(edge,A,B))
        return dict(answer=truth(data,p["characteristic"]),fields=data)
    q,regions = setup(p)
    names,costs,chart,rows = arr.cases(dict(q,maps=[]))
    classes,details,comparisons = [],[],[]
    memo = {}
    for row in rows:
        key = tuple(map(tuple,row["cells"]))
        if key not in memo:
            memo[key] = diagrams(key,regions,q["maps"])
        D = memo[key]
        tag = len(classes)
        for i,ref in enumerate(classes):
            data = compare(lambda F:match(F,D,ref))
            comparisons.append([len(details),i,data])
            if truth(data,p["characteristic"]):
                tag = i
                break
        if tag==len(classes):
            classes.append(D)
        details.append(dict(row=row["row"],bits=row["bits"],answer=tag))
    return dict(chart=chart,rows=details,comparisons=comparisons,
                **arr.plan(names,costs,details,q["budget"]))


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    for key in ("quiver","diagram"):
        engine.MODULES[key] = sys.modules[__name__]
```

## test_quivers.py

```python
from itertools import product
from random import Random
import engine
import quivers as q


def task(m,arrows,c="all"):
    return dict(kind="quiver",characteristic=c,vertices=m,arrows=arrows)


def examples():
    leaves = [[1,0],[0,1],[1,1]]
    p = task([1,1,1,1,2],[[i,4,[x],[y]] for i,(x,y) in enumerate(
             zip(leaves+[[1,3]],leaves+[[1,8]]))])
    z = q.solve(p)
    assert not z["answer"] and z["fields"]==dict(generic=False,exceptions=[5])
    p = task([1,1],[[0,1,[[1]],[[42]]]])
    assert q.solve(p)["fields"]==dict(generic=True,exceptions=[2,3,7])
    assert q.solve(dict(p,characteristic=5))["answer"]
    # A nonzero determinant polynomial can vanish on every point of the base field.
    F = q.Field(2)
    D = F.determinant(3,{(0,0):{0:1},(1,1):{1:1},(2,2):{0:1,1:1}})
    assert D=={(0,0,1):1,(0,1,1):1}
    p = task([3],[[0,0,[[0,0,0],[1,0,0],[0,1,0]],[[0,1,0],[0,0,1],[0,0,0]]]])
    assert q.solve(p)["answer"]
    t = dict(kind="arrangement",free=["t"],prefix=[],
             legal=["or",["=","t",0],["=","t",1]],
             questions={"coincidence":[["=","t",0],7]},budget=7,
             forms=dict(x=[0,1],b=[["*",-1,"t"],1],y=[-1,1]),
             sets=dict(A=["=","x"],B=["=","b"],C=["or",["=","x"],["=","y"]]),
             maps=[["A","C",0],["B","C",0]])
    assert q.arr.solve(t)["price"]==0
    u = dict(kind="diagram",arrangement=t,characteristic="all")
    q.install()
    z = engine.solve(u)
    assert z["answer"] and z["evidence"]["test"]["price"]==7 and engine.verify(u,z)
    z["evidence"]["test"]["rows"][0]["answer"] += 1
    assert not engine.verify(u,z)
    assert not q.solve(dict(u,arrangement=dict(t,questions={})))["answer"]


def brute():
    rng = Random(912)
    count = 0
    for p in (2,3,5,7):
        def mul(A,B):
            return tuple(sum(A[2*i+k]*B[2*k+j] for k in range(2))%p
                         for i,j in product(range(2),repeat=2))
        def mat(A):
            return [list(A[::2]),list(A[1::2])]
        def det(A):
            return (A[0]*A[3]-A[1]*A[2])%p
        def inv(A):
            a,b,c,d = A
            return tuple(x*pow(det(A),-1,p)%p for x in (d,-b,-c,a))
        group = [A for A in product(range(p),repeat=4) if det(A)]
        for _ in range(28):
            random = lambda:tuple(rng.randrange(p) for j in range(4))
            U = [random() for i in range(rng.randrange(1,4))]
            X = rng.choice(group)
            V = ([mul(mul(X,A),inv(X)) for A in U] if rng.randrange(2)
                 else [random() for A in U])
            want = any(all(mul(W,A)==mul(B,W) for A,B in zip(U,V)) for W in group)
            t = task([2],[[0,0,mat(A),mat(B)] for A,B in zip(U,V)],p)
            assert q.solve(t)["answer"]==want,(t,want)
            count += 1
    return count


if __name__=="__main__":
    examples()
    print("Exceptional characteristics and joint pricing passed")
    print(brute(),"simultaneous conjugacy comparisons")
```
