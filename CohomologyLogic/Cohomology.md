# Quantified cohomology, restriction maps and triple Massey products

This solver accepts a finite family of simplicial complexes and a first-order sentence. Variables range over elements of specified cohomology groups or arbitrary linear maps between two specified groups. Terms include addition, subtraction, zero, the unit, evaluation of a linear map, restriction to a subcomplex, and cup products. Atoms compare two terms or test membership in a triple Massey product, including its indeterminacy. Quantifiers may alternate.

Coefficient options are the real numbers, finite fields of any specified prime-power size, and algebraically closed fields. A single run in the last setting can give the complete characteristic profile, meaning the result in characteristic zero and every prime where the result changes. The field and quantifier choices matter. Already in the degree-zero ring of a point, a square root of minus the unit exists over an algebraically closed field and fails over the reals.

One may express a graded algebra isomorphism problem by quantifying one linear map per degree and its inverse, then universally testing the two inverse identities, the unit and the finitely many relevant cup-product identities. Restrictions allow compatibility with specified inclusions. The procedure also handles questions that go beyond the ordinary cohomology ring.

## Cochains and exact linear splittings

Order vertices by their integer labels. Use ordinary simplicial cochains with the alternating coboundary $d$ dual to the face boundary of **Integral.md**. The identity $d^2=0$ follows from cancellation of the two deletion orders for each pair of vertices. Over the current coefficient field choose independent coboundaries first, retaining a primitive for each. Extend this basis of $B^i$ using reduced vectors from a basis of $Z^i=\ker d$. The added cocycles give both coordinates on $H^i=Z^i/B^i$ and a linear section $\sigma_i$ into cocycles.

The split function gives a linear coordinate map $\pi_i$ and a linear primitive map $h_i$. For a cocycle $w$ it has
$$
w=\sigma_i\pi_i(w)+d h_i(w).
$$
Indeed the elimination first builds a triangular basis for boundaries, carrying the preimages through column operations. It then adds independent cocycles as the chosen representatives. Reading off all leading coordinates in increasing pivot order yields the identity. The same formulas define linear maps on all cochains by ignoring unrepresented residual coordinates. We use the identity only on cocycles. Restriction drops simplices outside a subcomplex and commutes with coboundary. The unit is represented by the constant one on vertices.

## Products and the higher operation

For cochains of degrees $i,j$ use
$$
(a\smile b)[v_0,\ldots,v_{i+j}]
=a[v_0,\ldots,v_i]b[v_i,\ldots,v_{i+j}].
$$
Associativity follows by splitting at both indices. In the coboundary expansion, deletions up to the split and after the split give $da\smile b+(-1)^ia\smile db$. The extra endpoints in these two sums cancel. This proves the Leibniz rule and shows that taking the product on representatives then projecting computes the well-defined cohomology product.

Let $A,B,C$ represent classes of positive degrees $i,j,k$. Require $[AB]=[BC]=0$, writing juxtaposition for cup product. The membership atom is false if either test fails. Otherwise take
$$
U=h(AB)+\sigma(u),\qquad V=h(BC)+\sigma(v),
$$
where $u,v$ range over $H^{i+j-1},H^{j+k-1}$. Then $dU=AB,dV=BC$. The expression
$$
UC+(-1)^{i+1}AV
$$
is a cocycle by the Leibniz rule. Its class can be compared with the requested term of degree $i+j+k-1$. Any other primitive differs by a cocycle. Varying $u,v$ covers every cohomology class of those differences, and exact changes contribute only boundaries. This gives the full triple product with the displayed sign convention.

For independence of representatives, change $A$ to $A+da$ and $U$ to $U+aB$. The cocycle changes by $(-1)^{i+1}d(aV)$. Changing $B$ to $B+db$ allows $U$ to change by $(-1)^i Ab$ and $V$ by $bC$, giving cancellation. Changing $C$ to $C+dc$ allows $V$ to change by $(-1)^j Bc$, giving change $(-1)^{i+j-1}d(Uc)$. All choices remain available by reversing these changes.

## Turning topology into field sentences

Each vector variable is a tuple of scalar coordinates and each linear map is a matrix of such variables. All operations above are polynomial in the entries. Zero-dimensional spaces require no scalar coordinates. Equalities become conjunctions of scalar polynomial equations. Each Massey membership atom introduces fresh existential variables for its two primitive choices. Move them to the prefix behind the original quantifiers, switching to universal under an odd number of negations. Freshness and nonempty coordinate spaces justify this passage through the other Boolean operations.

Run **RealCharts.md** on the corresponding real sentence for real coefficients. For algebraically closed fields use the division-free eliminator of **ClosedFields.md**. Over the finite field of size $q=p^h$ guard each scalar quantifier in characteristic $p$ by $x^q=x$. The roots in the algebraic closure are a field by the Frobenius identities and closure under inverses. There are exactly $q$ roots since the polynomial splits and its derivative is minus one. Thus the guards implement the specified finite field.

For the profile across algebraically closed fields, construct the linear splittings first over the rationals. Track numerator and denominator primes of all nonzero pivots as in **Quivers.md**. All coefficients obtained by the construction have denominators supported on these primes. Clear denominators in each final equation. Away from the tracked primes elimination specializes correctly by the pivot argument, so the resulting integer sentence has exactly the desired truth value. Take the union of the tracked primes and the exceptions computed for that integer sentence. At every prime in the union recompute the cohomology bases, operations and field sentence in the actual characteristic. Retain exactly the reversals. In particular changes of cohomology dimension are included.

## Examples and interface

The tests use a triangulated real projective plane, a loop inside it, and a pair of two-dimensional examples formed from words in triangular loops. For the latter, the function cone joins the source cyclic edge path to its image by a triangulated strip and caps the source cycle with a new vertex. Lowercase letters traverse a triangular loop forward and uppercase letters backward. On the complex constructed from the commutator of the first two letters, some pair of degree-one classes has nonzero cup product. For the iterated commutator with a third letter, the solver finds that all degree-one cup products vanish but some defined triple product omits zero. These computations concern the displayed finite complexes. They use no classification of the spaces.

Save the listings with the Universal Engine modules, **Quivers.md** and dependencies, and closed_fields.py from **ClosedFields.md**. Run test_cohomology.py with assertions enabled and call cohomology.install() for registration.

* A complex is given by its facets as lists of integer vertex labels. A sort is a pair of complex name and nonnegative degree.
* A prefix entry gives exists or forall, a fresh name and one sort for a vector, or two sorts for a linear map from the first to the second.
* The zero tag takes a sort, the unit tag a complex name. The binary tags +, - and cup take terms. The apply tag takes a map name and a term. The restrict tag takes a subcomplex name and a term on its ambient complex.
* Use equality, Boolean operations and the massey atom with three input terms and one candidate output term.
* The field is real, the list containing finite, a prime and a positive extension degree, the string all for all algebraically closed characteristics, or a single characteristic for its algebraically closed case.

Verification repeats the computation. Elimination complexity, intermediate polynomial degrees and simplex counts can be large, especially with high finite-field exponents. The procedure is for the specified first-order operations and does not test homotopy equivalence of arbitrary complexes.

## cohomology.py

```python
"""First-order questions about graded cohomology spaces, maps and products."""
from collections import Counter
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import lcm
import engine
import integral
import quivers
import closed_fields as ac
import real_charts as real

need = integral.need


def add(a,b,t=1):
    out = a.copy()
    for i,v in b.items():
        y = out.get(i,0)+t*v
        if y:
            out[i] = y
        else:
            out.pop(i,None)
    return out


def times(a,b):
    out = {}
    for i,x in a.items():
        for j,y in b.items():
            k = tuple(sorted(i+j))
            out[k] = out.get(k,0)+x*y
    return {k:v for k,v in out.items() if v}


def plus(a,b,t=1):
    out = a.copy()
    for i,v in b.items():
        x = add(out.get(i,{}),v,t)
        if x:
            out[i] = x
        else:
            out.pop(i,None)
    return out


def zero(a):
    tests = ["and"]
    for x in a.values():
        d = lcm(*(Q(v).denominator for v in x.values()))
        tests.append(["zero",[[int(d*v),dict(Counter(e))] for e,v in sorted(x.items())]])
    return tests if len(tests)>1 else True


def cup(K,i,j,a,b):
    out = {}
    for face in K.get(i+j,[]):
        x = times(a.get(face[:i+1],{}),b.get(face[i:],{}))
        if x:
            out[face] = x
    return out


def coboundary(K,d):
    if d<0:
        return []
    src = K.get(d,[])
    cols = [{} for _ in src]
    for i,col in enumerate(integral.boundary(K.get(d+1,[]),src)):
        for j,v in col.items():
            cols[j][i] = v
    return cols


class Space:
    def __init__(self,F,K,d):
        self.F,self.K,self.d = F,K,d
        basis,self.reps = {},[]
        self.simplices = K.get(d,[])
        for i,v in enumerate(coboundary(K,d-1)):
            t = {("b",i):1}
            u = F.reduce(basis,v,t)
            if u:
                F.insert(basis,u,t)
        for v in F.null(coboundary(K,d)):
            u = F.reduce(basis,v)
            if u:
                F.insert(basis,u,{})
                x,t = basis[min(u)]
                t["h",len(self.reps)] = 1
                self.reps.append({self.simplices[i]:v for i,v in x.items()})
        self.basis = basis
        self.positions = {x:i for i,x in enumerate(self.simplices)}

    def lift(self,a):
        z = {}
        for j,b in a.items():
            for f,x in self.reps[j].items():
                z[f] = add(z.get(f,{}),b,x)
        return z

    def split(self,w):
        # Extend the coordinate and primitive maps linearly off the cocycles.
        a = {self.positions[f]:p for f,p in w.items()}
        z,b = {},{}
        for i in sorted(self.basis):
            p = a.get(i)
            if not p:
                continue
            x,t = self.basis[i]
            for j,v in x.items():
                a[j] = add(a.get(j,{}),p,-v)
            for (tag,j),v in t.items():
                if tag=="h":
                    z[j] = add(z.get(j,{}),p,v)
                else:
                    f = self.K[self.d-1][j]
                    b[f] = add(b.get(f,{}),p,v)
        return {i:v for i,v in z.items() if v},{i:v for i,v in b.items() if v}


def make_complex(facets):
    need(type(facets) is list)
    for x in facets:
        need(type(x) is list and x and all(type(i) is int for i in x) and len(set(x))==len(x))
    return {j:sorted({t for x in facets for t in combinations(sorted(x),j+1)})
            for j in range(max(map(len,facets),default=0))}


def compile_formula(p,complexes,F):
    @lru_cache(None)
    def space(s):
        return Space(F,complexes[s[0]],s[1])
    def sort(x):
        need(type(x) is list and len(x)==2 and x[0] in complexes and type(x[1]) is int and x[1]>=0)
        return tuple(x)
    prefix,env = [],{}
    def variable(mode):
        name = "z"+str(len(prefix))
        prefix.append([mode,name])
        return {(name,):1}
    def vector(s,mode):
        return {i:variable(mode) for i in range(len(space(s).reps))}
    need(type(p["prefix"]) is list)
    for t in p["prefix"]:
        need(type(t) is list and len(t) in (3,4) and t[0] in ("exists","forall")
             and ac.name(t[1]) and t[1] not in env)
        a = sort(t[2])
        if len(t)==3:
            env[t[1]] = (a,vector(a,t[0]))
        else:
            b = sort(t[3])
            env[t[1]] = (a,b,[vector(b,t[0]) for i in range(len(space(a).reps))])

    def multiply(a,b):
        (x,i),u = a
        (y,j),v = b
        need(x==y)
        h = cup(complexes[x],i,j,space((x,i)).lift(u),space((x,j)).lift(v))
        return (x,i+j),space((x,i+j)).split(h)[0]

    def term(t):
        if type(t) is str:
            need(t in env and len(env[t])==2)
            return env[t]
        need(type(t) is list and t)
        op = t[0]
        if op=="zero":
            need(len(t)==2)
            return sort(t[1]),{}
        if op=="unit":
            need(len(t)==2 and t[1] in complexes)
            a = t[1],0
            return a,space(a).split({f:{():1} for f in complexes[t[1]].get(0,[])})[0]
        need(len(t)==3)
        b,v = term(t[2])
        if op=="apply":
            need(t[1] in env and len(env[t[1]])==3)
            a,c,cols = env[t[1]]
            need(a==b)
            out = {}
            for j,x in v.items():
                out = plus(out,{i:times(y,x) for i,y in cols[j].items()})
            return c,out
        if op=="restrict":
            need(t[1] in complexes)
            K,L = complexes[t[1]],complexes[b[0]]
            need(all(set(f)<=set(L.get(j,[])) for j,f in K.items()))
            a = t[1],b[1]
            z = space(b).lift(v)
            return a,space(a).split({f:z[f] for f in K.get(b[1],[]) if f in z})[0]
        a,u = term(t[1])
        if op=="cup":
            return multiply((a,u),(b,v))
        need(op in ("+","-") and a==b)
        return a,plus(u,v,1 if op=="+" else -1)

    def massey(t,negated):
        need(len(t)==5)
        ((x,i),u),((y,j),v),((z,k),w),(g,h) = map(term,t[1:])
        need(x==y==z and min(i,j,k)>0 and g==(x,i+j+k-1))
        K = complexes[x]
        A,B,C = [space((x,r)).lift(s) for r,s in ((i,u),(j,v),(k,w))]
        ab,U = space((x,i+j)).split(cup(K,i,j,A,B))
        bc,V = space((x,j+k)).split(cup(K,j,k,B,C))
        mode = "forall" if negated else "exists"
        a,b = (x,i+j-1),(x,j+k-1)
        U = plus(U,space(a).lift(vector(a,mode)))
        V = plus(V,space(b).lift(vector(b,mode)))
        cochain = plus(cup(K,i+j-1,k,U,C),cup(K,i,j+k-1,A,V),(-1)**(i+1))
        value = space(g).split(cochain)[0]
        return ["and",zero(ab),zero(bc),zero(plus(value,h,-1))]

    def formula(t,neg=False):
        if type(t) is bool:
            return t
        need(type(t) is list and t)
        if t[0] in ("and","or","not"):
            need(t[0]!="not" or len(t)==2)
            return [t[0]]+[formula(x,neg!=(t[0]=="not")) for x in t[1:]]
        if t[0]=="massey":
            return massey(t,neg)
        need(t[0]=="=" and len(t)==3)
        a,u = term(t[1])
        b,v = term(t[2])
        need(a==b)
        return zero(plus(u,v,-1))
    f = formula(p["formula"])
    return prefix,f


def real_formula(f):
    if type(f) is bool:
        return f
    if f[0]=="zero":
        a = ["+",0]+[["*",c,*[["pow",x,k] for x,k in u.items()]] for c,u in f[1]]
        return ["=",a,0]
    return [f[0]]+list(map(real_formula,f[1:]))


def run(p,complexes,F):
    prefix,f = compile_formula(p,complexes,F)
    field = p["field"]
    if field=="real":
        return real.solve(dict(kind="reals",prefix=prefix,formula=real_formula(f)))["answer"]
    def reduce_coefficients(z):
        if type(z) is bool:
            return z
        if z[0]=="zero":
            return ["zero",[[a%F.p,e] for a,e in z[1] if a%F.p]]
        return [z[0]]+[reduce_coefficients(x) for x in z[1:]]
    if F.p:
        f = reduce_coefficients(f)
    q = dict(kind="closed_fields",characteristic=F.p,prefix=prefix,formula=f)
    D = ac.parse(q)
    if type(field) is list:
        _,prime,k = field
        for mode,x in reversed(prefix):
            guard = ac.parse_formula(["zero",[[1,{x:prime**k}],[-1,{x:1}]]],{x})
            D = (ac.exists(ac.both(guard,D),x) if mode=="exists" else
                 ac.neg(ac.exists(ac.both(guard,ac.neg(D)),x)))
    else:
        D = ac.eliminate(D,prefix)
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


def layout(p):
    need(type(p) is dict and set(p)=={"kind","complexes","field","prefix","formula"}
         and p["kind"]=="cohomology" and type(p["complexes"]) is dict)
    field = p["field"]
    need(ac.valid_characteristic(field) or field=="real" or
         (type(field) is list and len(field)==3 and field[0]=="finite" and field[1]!=0
          and type(field[1]) is int and ac.valid_characteristic(field[1])
          and type(field[2]) is int and field[2]>=1))
    need(all(ac.name(x) for x in p["complexes"]))
    return {x:make_complex(f) for x,f in p["complexes"].items()}


def recognizes(p):
    try:
        compile_formula(p,layout(p),quivers.Field())
        return True
    except (ValueError,TypeError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    return dict(law="cohomology and field elimination",spaces=len(p["complexes"]),
                quantifiers=len(p["prefix"]))


def solve(p):
    if not recognizes(p):
        return None
    result = evaluate(p,layout(p))
    if p["field"]=="all":
        return dict(answer=result["generic"] and not result["exceptions"],fields=result)
    return dict(answer=result)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["cohomology"] = sys.modules[__name__]
```

## test_cohomology.py

```python
import cohomology as c
import engine


def ask(K,prefix,f,field="all"):
    return dict(kind="cohomology",complexes={"X":K},field=field,prefix=prefix,formula=f)


def ex(x,d=1):
    return ["exists",x,["X",d]]


def zero(d):
    return ["zero",["X",d]]


def nonzero(t,d):
    return ["not",["=",t,zero(d)]]


def cone(word):
    # Map an edge loop to the bouquet of three triangular circles.
    v = []
    for letter in word:
        i = 1+2*"abc".index(letter.lower())
        v.extend([0,i,i+1] if letter.islower() else [0,i+1,i])
    faces = []
    for i,x in enumerate(v):
        j = (i+1)%len(v)
        y = v[j]
        s,t = i+10,j+10
        faces.extend([[s,t,x],[x,y,t],[7,s,t]])
    return faces


def examples():
    rp = [list(map(int,w)) for w in ("123","124","135","146","156","236","245","256",
                                     "345","346")]
    t = ask(rp,[ex("a")],nonzero(["cup","a","a"],2))
    z = c.solve(t)
    assert z["fields"]==dict(generic=False,exceptions=[2])
    assert c.solve(dict(t,field=["finite",2,1]))["answer"]
    assert not c.solve(dict(t,field="real"))["answer"]
    # Identity on H^1 is the unique map fixing every vector, including dimension zero.
    t = ask(rp,[["exists","F",["X",1],["X",1]],["forall","u",["X",1]]],
            ["=",["apply","F","u"],"u"])
    assert c.solve(t)["answer"]
    loop = [[1,2],[2,5],[5,1]]
    t = ask(rp,[ex("a")],["not",["=",["restrict","L","a"],["zero",["L",1]]]])
    t["complexes"]["L"] = loop
    assert c.solve(t)["fields"]==dict(generic=False,exceptions=[2])
    unit = ["unit","X"]
    t = ask([[1]],[ex("u",0)],["=",["+",["cup","u","u"],unit],zero(0)])
    assert not c.solve(dict(t,field="real"))["answer"]
    assert c.solve(t)["answer"]
    t["formula"] = ["=",["+",["+",["cup","u","u"],unit],"u"],zero(0)]
    for p,k in ((2,1),(2,2),(2,3),(2,4),(3,1),(5,1),(7,1)):
        assert c.solve(dict(t,field=["finite",p,k]))["answer"]==((p**k)%3!=2)
    c.install()
    z = engine.solve(t)
    assert z["answer"] and engine.verify(t,z)
    z["evidence"]["test"]["fields"]["generic"] = False
    assert not engine.verify(t,z)


def triple():
    # The words are [a,b] and [[a,b],c].
    torus = cone("abAB")
    high = cone("abABcbaBAC")
    pairs = [ex("a"),ex("b")]
    test = nonzero(["cup","a","b"],2)
    assert c.solve(ask(torus,pairs,test))["answer"]
    assert c.solve(ask(high,pairs,test))["fields"]==dict(generic=False,exceptions=[])
    defined = ["and",["=",["cup","a","b"],zero(2)],["=",["cup","b","d"],zero(2)]]
    f = ["and",defined,["not",["massey","a","b","d",zero(2)]]]
    t = ask(high,pairs+[ex("d")],f)
    assert c.solve(t)["answer"]
    for p in (2,3,5):
        assert c.solve(dict(t,field=p))["answer"]
    print("Ordinary products and triple products separated")
    f = ["massey","a","b","d",zero(2)]
    assert c.solve(ask(high,pairs+[ex("d")],f))["answer"]
    assert not c.solve(ask(high,[["forall",x,["X",1]] for x in "abd"],f))["answer"]


if __name__=="__main__":
    examples()
    print("Field, restriction and linear-map checks passed")
    triple()
```
