# Counting p-adic tubes at every precision

A single computation gives the counts for all $n\ge0$, a rational generating function, and the exact leading exponential and polynomial orders on arithmetic progressions. The input can mix field and integer quantifiers. For example, the number of pairs in $(\mathbb Z/p^n\mathbb Z)^2$ satisfying $xy=0$ is
$$
p^n\left(1+(1-1/p)n\right).
$$
The polynomial factor matters. For $v(x)=i<n$ there are $p^{n-i}(1-1/p)$ choices of $x$ and $p^i$ choices of $y$. The remaining case $x=0$ gives $p^n$ pairs. The tests recover this expression and the fractional growth exponent $(k-1)/k$ for $x^k=0$.

## Five sequences

Fix a prime $p$. Let $\Phi(n,x)$ use the language of **Valuations.md**, with precision $n$ a free integer and $x\in\mathbb Z_p^d$. The following sequences start at precision zero.

* **mass** gives the normalized Haar measure of $\Phi(n,\cdot)$.
* **any** counts residue classes modulo $p^n$ containing a solution.
* **every** counts classes all of whose representatives are solutions.
* **cover** gives the number of occupied balls for a fixed set. Here $\Phi$ is independent of $n$.
* **residue** counts solutions of quantified formulas directly over $\mathbb Z/p^n\mathbb Z$. Atoms assert that a product of positive powers of integer affine forms vanishes in the ring.

For **any**, thicken the predicate by existentially quantifying $x$ in the residue class of a new point $y$. Each congruence is a disjunction of exact equality with the finite valuation bound $v(x_i-y_i)\ge n$. For **every**, quantify universally with this congruence as antecedent. The new predicate is constant on classes, each of measure $p^{-dn}$. In **residue** mode, divisibility is the disjunction of a zero factor with a lower bound on the weighted sum of finite valuations. All atoms factor through reduction. Surjectivity implies by induction that quantification over integral representatives agrees with ring quantification. Thus these four counts all equal $p^{dn}$ times a mass.

The order of operations preserves exceptional sets. A single point has mass zero but occupies one residue class at every level. The thickening uses exact quantification, including exact centers, before the measure computation can discard null fibers.

## Extracting one coordinate from a signed cone expansion

Use the disjoint balls of **Haar.md** with common unit precision $m$. Keep the integer $n$ as the first free coordinate while projecting quantified variables by the Universal Engine integer solver. A branch of multiplicity $b$ contributes $b p^{An-md-\sum_i\lambda_i}$ for each allowed scale tuple $(n,\lambda)$ in a Presburger subset of $\mathbb N^{1+d}$. Here $A=0$ for mass and $A=d$ for counts.

Use **LatticeSeries.md** to write the joint series, with multiplicities, as signed terms
$$
c\,Z^a\prod_{v\in D}(1-Z^v)^{-1}.
$$
The algorithm eliminates the last coordinate first. At any earlier elimination the first coordinate is only rescaled by positive residue strides and translated by nonnegative residues. The last remaining column therefore has positive first entry, and every previously extracted column has first entry zero. The final lower and upper-plus-one endpoints are nonnegative on nonempty fibers. Hence $a=(r,a')$ with $r\ge0$, and there is exactly one $w=(h,w')\in D$ with $h>0$.

Expand its geometric factor in $Z_0$. The term contributes only at $n=r+hj$ for $j\ge0$. Perturb the other weights together, putting $Z_i=p^{-1}(1+s)^{u_i}$ with $u=(1,M,\ldots,M^{d-1})$ for $d>0$. Choose a positive integer $M$ for which $u\cdot v'\ne0$ for every column $(0,v')$. Each excluded equality is a nonzero polynomial condition and there are finitely many. In dimension zero use the empty vector. The contribution is the constant Laurent coefficient in $s$ of
$$
c p^{Ar-md-\sum a'}\,p^{ej}
\frac{(1+s)^{u\cdot(a'+jw')}}
{\displaystyle\prod_{(0,v')\in D}\left(1-p^{-\sum v'}(1+s)^{u\cdot v'}\right)},
\qquad e=Ah-\sum w'.
$$

For small nonzero real $s$, the perturbed weights stay inside $(0,1)$ and avoid the vanishing denominators. Use $Z_0$ sufficiently small to expand all factors with $h>0$. The lattice identity thus holds coefficient by coefficient near $Z_0=0$. For fixed $n$, the original scale sum is dominated by a finite multiple of a convergent product of geometric series uniformly near $s=0$. The negative Laurent powers cancel in the sum, so the constant coefficient gives the required specialization.

If $k$ denominators vanish at zero, each has a simple zero. Removing one $s$ from each, we need Taylor coefficient $k$ of the regular quotient. After extracting $p^{ej}$ it is polynomial in $j$ of degree at most $k$, since each binomial coefficient of affine argument and order at most $k$ is such a polynomial. Evaluate at $0,\ldots,k$ and take forward differences. This gives rows
$$
[r,h,e,(b_i)]\qquad\longmapsto\qquad
p^{ej}\sum_i b_i\binom ji\ \text{ at }\ n=r+hj.
$$
Each row has ordinary generating function
$$
T^r\sum_i b_i\frac{(p^eT^h)^i}{(1-p^eT^h)^{i+1}},
$$
by differentiating the geometric series. Rows add, including signs.

## Growth and box dimension

Take the least common multiple $L$ of the row strides, or 1 for no rows. On each residue class take $n_0$ beyond or at all starts. At $n=n_0+Lt$ combine equal powers $p^{at}$ by adding and interpolating their coefficient polynomials. Remove zero polynomials. If none remain, this class eventually vanishes. Otherwise the largest $a$ dominates, and its polynomial of degree $k$ must have positive leading coefficient by nonnegativity. The exact order on that class is
$$
\Theta\left(p^{(a/L)n}n^k\right).
$$
The output gives the rational exponent and degree for each residue in order, with null for eventual zero.

For a fixed nonempty set, the occupied counts are positive and nondecreasing. The counts on any two residue classes sandwich each other after bounded shifts. Thus every class has the same leading exponent and degree. In the maximum p-adic metric the occupied classes are precisely a minimum cover by closed balls of radius $p^{-n}$, since these balls are disjoint or equal. Between these radii the count changes only at the discrete distance levels. Consequently the common rational exponent is the box dimension. This calculation concerns box dimension alone.

## Running the code

Place the Python listings beside the modules from **Valuations.md**, **Haar.md**, **LatticeSeries.md**, and the Universal Engine modules engine.py and arithmetic.py. Run test_tubes.py with assertions enabled. Call tubes.install() to register the adapter. A task supplies the mode, prime, coordinate names, precision name, prefix and formula, one nonnegative index, and a rational lower threshold. The answer compares the sequence at that index with the threshold. The series and growth data cover every index. In residue mode use only Boolean operations, constants and divisible atoms with factors given as exponent and affine-form pairs. All quantified variables then have domain Zp.

Verification replays the exact computation. Projection, residue branching, common periods and output integers can all be large. In particular the procedure makes no uniform efficiency claim in $p$, dimension or precision.

## tubes.py

```python
"""All precisions of mixed p-adic formulas by rational progressions."""
from collections import Counter
from functools import lru_cache
from fractions import Fraction as F
from math import comb,lcm
import engine
import haar
import lattice_series as s
import valuations as v

need = v.need


def layout(p):
    need(type(p) is dict and set(p)=={"kind","mode","prime","coordinates","scale",
         "prefix","formula","index","at_least"} and p["kind"]=="tubes")
    scale,z,mode = p["scale"],p["coordinates"],p["mode"]
    need(type(scale) is str and scale and type(z) is list and type(p["prefix"]) is list)
    need(type(p["index"]) is int and p["index"]>=0)
    need(mode in ("mass","any","every","cover","residue"))
    prefix,f = p["prefix"],p["formula"]
    field = [["exists","Zp",x] for x in z]
    def at_precision(factors):
        return ["or"]+[["zero",a] for k,a in factors]+[["lin",">=",{scale:-1},factors,0]]
    def modular(t):
        if type(t) is bool:
            return t
        need(type(t) is list and t)
        if t[0] in ("and","or","not"):
            return [t[0]]+[modular(h) for h in t[1:]]
        need(len(t)==2 and t[0]=="divisible" and type(t[1]) is list)
        for term in t[1]:
            need(type(term) is list and len(term)==2 and type(term[0]) is int and term[0]>0)
            g = term[1]
            need(type(g) is list and len(g)==2 and type(g[0]) is int and type(g[1]) is dict
                 and all(type(a) is int for a in g[1].values()))
        return at_precision(t[1])
    if mode=="residue":
        need(all(type(t) is list and len(t)==3 and t[1]=="Zp" for t in prefix))
        f = modular(f)
    if mode in ("any","every","cover"):
        raw = dict(kind="valuations",prime=p["prime"],prefix=field+prefix,formula=f)
        v.parse(raw,[] if mode=="cover" else [scale])
        taken = {scale,*z,*(x for _,d,x in prefix)}
        new = []
        for i in range(len(z)):
            name = "@"+str(i)
            while name in taken:
                name += "_"
            new.append(name)
            taken.add(name)
        close = ["and"]+[at_precision([[1,[0,{x:1,y:-1}]]]) for x,y in zip(z,new)]
        if mode=="every":
            f = ["or",["not",close],f]
            prefix = [["forall","Zp",x] for x in z]+prefix
        else:
            f = ["and",close,f]
            prefix = field+prefix
        field = [["exists","Zp",x] for x in new]
    problem = dict(kind="valuations",prime=p["prime"],prefix=field+prefix,formula=f)
    parsed = v.parse(problem,[scale])
    return parsed,problem["prefix"],s.number(p["at_least"])


def recognizes(p):
    try:
        layout(p)
        return True
    except (TypeError,ValueError,KeyError,IndexError,ArithmeticError,RecursionError):
        return False


def bounds(p):
    data,_,_ = layout(p)
    return dict(law="prime-power series",dimension=len(p["coordinates"]),
                forms=len(data[4]),unit_precision=data[-1])


def terms(p):
    (q,order,fields,zero,forms,evaluate,m),prefix,_ = layout(p)
    n = len(p["coordinates"])
    initial,stages = v.backward(prefix,fields,zero,forms)
    @lru_cache(None)
    def tail(i,state):
        if i==len(prefix):
            return evaluate(dict(state))
        mode,domain,x = prefix[i]
        invert = mode=="forall"
        f = ["or"]
        for guard,next_ in v.branches(q,domain,x,dict(state),stages[i],m):
            body = tail(i+1,next_)
            f.append(["and",guard,["not",body] if invert else body])
        dnf = s.project(order[:i+1],[["exists",x]],f)
        h = v.render(dnf,order[:i+1])
        return ["not",h] if invert else h
    out = Counter()
    def visit(i,state,guards,w):
        if i<n:
            for test,next_,mult in haar.cells(q,order[i+1],dict(state),stages[i],m):
                visit(i+1,next_,guards+test,w*mult)
            return
        f = ["and",*guards,tail(n,state)]
        dnf = s.project(order[:n+1],[],f)
        for k,a,ds in s.cones(n+1,dnf):
            out[a,ds] += k*w
    visit(0,tuple((f,v.point(f[0],q,m)) for f in initial),[],1)
    return n,m,[(w,a,d) for (a,d),w in out.items() if w]


def differences(values):
    row,out = values,[]
    while row:
        out.append(row[0])
        row = [b-a for a,b in zip(row,row[1:])]
    while out and not out[-1]:
        out.pop()
    return out


def progressions(p):
    d,m,items = terms(p)
    prime = F(p["prime"])
    adjust = 0 if p["mode"]=="mass" else d
    # Use one perturbation direction for every term of every coefficient.
    base = 1
    while True:
        h = [base**j for j in range(d)]
        if all(s.dot(h,u[1:]) for w,a,ds in items for u in ds if not u[0]):
            break
        base += 1
    rows = Counter()
    for w,a,ds in items:
        first, = [u for u in ds if u[0]]
        need(a[0]>=0 and first[0]>0)
        start,step = a[0],first[0]
        power = adjust*step-sum(first[1:])
        mult = w*prime**(adjust*start-m*d-sum(a[1:]))
        factors = [(prime**(-sum(u[1:])),s.dot(u[1:],h)) for u in ds if not u[0]]
        order = sum(q==1 for q,k in factors)
        def at(j):
            u = s.dot(h,a[1:])+j*s.dot(h,first[1:])
            vals = s.binomials(u,order)
            for q,k in factors:
                den = [-q*c for c in s.binomials(k,order+1)]
                den[0] += 1
                if not den[0]:
                    den = den[1:]
                for i in range(order+1):
                    vals[i] = (vals[i]-sum(den[t]*vals[i-t] for t in range(1,i+1)))/den[0]
            return mult*vals[order]
        coeffs = differences([at(j) for j in range(order+1)])
        for i,c in enumerate(coeffs):
            rows[start,step,power,i] += c
    result = {}
    for (a,b,e,j),c in sorted(rows.items()):
        if not c:
            continue
        z = result.setdefault((a,b,e),[])
        z.extend(["0"]*(j+1-len(z)))
        z[j] = str(c)
    return [[a,b,e,c] for (a,b,e),c in result.items()]


def polynomial(c,j):
    return sum((F(v)*comb(j,i) for i,v in enumerate(c)),F(0))


def coefficient(prime,series,index):
    need(type(index) is int and index>=0)
    value = F(0)
    for a,b,e,c in series:
        j,r = divmod(index-a,b)
        if j>=0 and r==0:
            value += F(prime)**(e*j)*polynomial(c,j)
    return value


def rates(prime,series):
    period = lcm(*(b for a,b,e,c in series))
    start = max((a for a,b,e,c in series),default=0)
    size = max((len(c) for a,b,e,c in series),default=0)
    out = []
    for r in range(period):
        n = start+(r-start)%period
        group = {}
        for a,b,e,c in series:
            k,z = divmod(n-a,b)
            if z:
                continue
            step = period//b
            row = group.setdefault(e*step,[F(0)]*size)
            for j in range(size):
                row[j] += F(prime)**(e*k)*polynomial(c,k+step*j)
        for power,row in sorted(group.items(),reverse=True):
            coeffs = differences(row)
            if coeffs:
                need(coeffs[-1]>0)
                out.append([str(F(power,period)),len(coeffs)-1])
                break
        else:
            out.append(None)
    return out


def solve(p):
    if not recognizes(p):
        return None
    q = p["prime"]
    series = progressions(p)
    value = coefficient(q,series,p["index"])
    growth = rates(q,series)
    if p["mode"]!="mass":
        need(value.denominator==1)
    if p["mode"]=="cover":
        need(all(a==growth[0] for a in growth))
    return dict(answer=value>=s.number(p["at_least"]),value=str(value),series=series,rates=growth)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(z)==engine.canonical(solve(p))
    except (TypeError,ValueError,IndexError,KeyError,ArithmeticError,RecursionError):
        return False


def install():
    import sys
    engine.MODULES["tubes"] = sys.modules[__name__]
```

## test_tubes.py

```python
from fractions import Fraction as F
from random import Random
from itertools import product
import engine
import tubes as t


x,y = [0,{"x":1}],[0,{"y":1}]
div = lambda factors:["divisible",factors]


def task(p,names,formula,mode="residue",prefix=None):
    return dict(kind="tubes",prime=p,coordinates=list(names),scale="n",mode=mode,prefix=prefix or [],
                formula=formula,index=8,at_least=0)


def check(p,function,count=26):
    z = t.solve(p)
    assert z["answer"] and F(z["value"])==function(p["index"]),(p,z)
    for n in range(count):
        assert t.coefficient(p["prime"],z["series"],n)==function(n),(p,z,n)
    return z["rates"]


def examples():
    for q in (2,3,5):
        assert check(task(q,"xy",div([[1,x],[1,y]])),
                     lambda n:q**n*(1+n*(1-F(1,q))))==[["1",1]]
        for k in range(1,7):
            h = check(task(q,"x",div([[k,x]])),lambda n:q**(n-(n+k-1)//k))
            assert all(a==[str(F(k-1,k)),0] for a in h)
        assert check(task(q,"x",["lin","=",{"n":-1},[[1,x]],0],"mass"),
                     lambda n:F(q-1,q**(n+1)))==[["-1",0]]
        check(task(q,"x",["zero",x],"any"),lambda n:1)
        check(task(q,"x",["zero",x],"every"),lambda n:0)
        check(task(q,"x",["not",["zero",x]],"every"),lambda n:q**n-1)
        assert check(task(q,"x",["not",["zero",x]],"cover"),lambda n:q**n)==[["1",0]]
        if q==2:
            assert check(task(q,"xy",["zero",[0,{"x":1,"y":-1}]],"cover"),
                         lambda n:q**n)==[["1",0]]
        check(task(q,"x",div([[1,[0,{"x":1,"y":-q}]]]),prefix=[["exists","Zp","y"]]),
              lambda n:q**max(0,n-1))
        check(task(q,"x",div([[1,x],[1,y]]),prefix=[["forall","Zp","y"]]),lambda n:1)
    assert check(task(2,"",["lin","mod",{"n":1},[],0,2],"mass"),
                 lambda n:1-n%2)==[["0",0],None]
    assert check(task(2,"",["lin","=",{"n":1},[],4],"mass"),
                 lambda n:int(n==4))==[None]
    check(task(2,"",True),lambda n:1)
    assert not t.recognizes(task(2,"x",["lin","=",{"n":1},[],2],"cover"))
    assert not t.recognizes(task(2,"x",div([[1,["1/2",{"x":1}]]])))
    t.install()
    p = task(2,"xy",div([[1,x],[1,y]]))
    z = engine.solve(p)
    assert engine.verify(p,z)
    z["value"] = "0"
    assert not engine.verify(p,z)


def brute():
    rng = Random(303)
    for _ in range(36):
        q = rng.choice([2,3])
        h = [[rng.randrange(-2,3) for j in range(3)] for i in range(3)]
        a,b,c = [[u,{"x":v,"y":w}] for u,v,w in h]
        tsk = task(q,"xy",["and",div([[1,a],[1,b]]),["not",div([[1,c]])]])
        series = t.progressions(tsk)
        for n in range(5):
            m = q**n
            def accept(i,j):
                r,s,u = (a+b*i+c*j for a,b,c in h)
                return r*s%m==0 and u%m!=0
            assert t.coefficient(q,series,n)==sum(accept(i,j) for i,j in product(range(m),repeat=2))
    return 180


if __name__=="__main__":
    examples()
    print("Growth and residue tests passed")
    print(brute(),"finite-ring comparisons")
```
