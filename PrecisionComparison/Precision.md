# Comparing counts and masses at every precision

Consider $S(n)$, the number of roots of $x^2=0$ modulo $2^n$, and $C(n)$, the number of roots of $x^3=0$ modulo $3^n$. One can ask for every precision at which $S(n)^2>C(n)$, whether equality happens unboundedly often, or whether each interval of some prescribed length contains a strict increase of $S$. This adapter turns comparisons into integer arithmetic, including the finite exceptions. The tests include these two ring counts and an alternating integer game.

The input language combines the tube sequences of **Tubes.md** at possibly different primes, rational constants and explicitly supplied rational progression rows. It permits addition, pointwise multiplication, affine resampling with nonnegative slope, and Cauchy convolution. Thus it also supports prefix sums, finite differences and counts obtained by splitting a total precision between independent tasks. For each expression the algorithm returns the entire sign partition, the **least eventual sign period**, and the **earliest index from which that period holds**. A quantified integer sentence can use the sign at an affine combination of its integer variables.

## Algebra of progression rows

A row $(r,h,q,c)$ is supported at $n=r+hj$, $j\ge0$, for $r\ge0$, $h\ge1$, with value
$$
q^j\sum_{i=0}^{m-1}c_i\binom ji.
$$
The base $q$ is positive rational, coefficients rational, and rows add. Tube rows use $q=p^e$. Values at negative indices are zero when resampling. Linear combinations are immediate. On replacing $j$ by $a+bt$ with nonnegative integers $a,b$, pull out $q^a$, use the new base $q^b$, and interpolate the remaining polynomial from $m$ values by forward differences.

For affine resampling solve $An+B=r+hj$ with $n,j\ge0$. At $A=0$ one evaluation suffices. Otherwise solve the congruence by dividing by $\gcd(A,h)$, skip inconsistent rows, and advance to the first nonnegative solution with $j\ge0$. Subsequent solutions increase $n$ by $h/\gcd(A,h)$ and $j$ by $A/\gcd(A,h)$. The same congruence intersection rule aligns two rows for pointwise products. Multiply the new bases and interpolate in the sum of the degrees.

For convolution, refine each row into subrows with stride the least common multiple of both strides. For a pair of aligned strides add the starts and convolve the two local sequences. In the local generating variable $T$ a row has generating function
$$
\sum_{i=0}^{m-1} c_i\frac{(qT)^i}{(1-qT)^{i+1}}.
$$
This is strictly proper over denominator $(1-qT)^m$. For rows of lengths $m,k$ and bases $q,p$, the product has numerator of degree less than $m+k$ over the product denominator. For distinct bases the displayed basis functions of both bases together are linearly independent. Indeed the highest remaining pole order at each reciprocal base forces its coefficient to vanish, and descending gives the rest. For equal bases take one basis of length $m+k$. Both cases give a basis by dimension. The first $m+k$ coefficients determine such a rational function, since the denominator has constant coefficient one and the numerator has degree less than $m+k$. Hence the square rational linear system in the listing is invertible. It recovers the entire convolution from those initial coefficients.

## Exact signs without scanning a prescribed horizon

Refine all rows of an expression to common stride $L$. On each residue $i$ write $n=i+Lt$, and split $t\ge0$ at row activation times. Translate each resulting interval to start at zero. Its formula is
$$
f(k)=\sum_{q>0} q^k P_q(k)
$$
with ordinary rational polynomials and finitely many positive rational bases. Combine equal bases and drop zero polynomials. Scaling all bases by the same positive factor leaves signs unchanged.

The Universal Engine sequences module supplies the sign intervals. Here is why its internal positive-base algorithm also works for these rational inputs. Choose the smallest remaining base $b$ and form $g(k)=f(k+1)-bf(k)$. At $b$ the polynomial degree falls by one, including deletion of a constant. At every other base it cannot increase. The sum of one plus degree over surviving bases therefore strictly decreases. Starting from the zero expression we can reconstruct sign intervals in reverse. On every constant-sign interval for $g$ the sequence $f(k)/b^k$ is increasing, decreasing or constant since its forward difference is $g(k)/b^{k+1}$. For a strict monotonicity interval there is at most one zero and one crossing. Use binary search, doubling the search length when necessary on an infinite interval. The eventual sign of a nonzero expression is the leading coefficient sign of the polynomial at its largest base, by exponential dominance. This determines whether an unbounded search needs a crossing and ensures termination. All comparisons are exact. Clip to the activation interval and merge adjacent equal signs.

The final sign on each residue gives a cyclic word of length $L$. Its least repeating block length $d$ is the least eventual period. In fact any eventual period acts as a shift preserving this cyclic word, so the greatest common divisor of that period with $L$ is also a cyclic period. The least such positive shift divides $L$. On each residue the final run gives the last disagreement with this limiting word, if one exists. One beyond the last disagreement overall, or zero if there is none, is the earliest possible onset. Any earlier periodic tail would agree with the limiting word by shifting each index far enough.

## Integer games and interface

Replace a sign atom at integer argument $a$ by the union of the matching runs. The run $[\ell,u)$ on residue $i$ means
$$
a\equiv i\bmod L,\qquad i+L\ell\le a<i+Lu,
$$
omitting the upper bound for an infinite run. A sign test at a negative argument is false. This leaves a Presburger formula, so arbitrary alternating integer quantifiers and Boolean combinations are allowed. The returned integer problem also supports the arithmetic module's move function for a given history.

Save the listings with **Tubes.md** and its dependencies and the Universal Engine modules engine.py, arithmetic.py and sequences.py. Run test_precision.py with assertions enabled. Call precision.install() for registration. Sources are complete tube tasks or lists of rows with an explicit positive base $q$ (use $p^e$ for a tube exponent $e$). An expression is a source name, an integer constant stream, a constant tag with a rational, a binary +, * or convolve tag, or a sample tag with expression, nonnegative integer slope and signed offset. In a sign atom supply the expression name, relation to zero, integer coefficient dictionary and offset, in that order.

The solver returns full half-open sign intervals in local residue coordinates, a tail indexed by the original index modulo the minimal period, the integer problem and its audited trace. Verification recomputes the result. The method allows one shared index inside each expression. It makes no decision claim for arbitrary nonlinear combinations of independently variable indices. Common strides, exact powers, formula size and intermediate coefficients can be large. The tests include a polynomial crossing at $10^{70}$ and 2,080 direct index comparisons for each of resampling, multiplication, convolution and signs.

## precision.py

```python
"""Quantified integer arithmetic with signs of tube series expressions."""
from fractions import Fraction as Q
from math import lcm,comb,gcd
import engine
import arithmetic as ar
import sequences as seq
import tubes

need = ar._require
number = tubes.s.number


def trim(a):
    while a and not a[-1]:
        a.pop()
    return tuple(a)


def merge(rows):
    out = {}
    for r,h,q,c in rows:
        a = out.setdefault((r,h,q),[])
        a.extend([Q(0)]*(len(c)-len(a)))
        for i,v in enumerate(c):
            a[i] += v
    return tuple((r,h,q,trim(a)) for (r,h,q),a in sorted(out.items()) if trim(a))


def ev(rows,n):
    ans = Q(0)
    for r,h,q,c in rows:
        j,z = divmod(n-r,h)
        if j>=0 and z==0:
            ans += q**j*tubes.polynomial(c,j)
    return ans


def sample(c,start,step):
    return tubes.differences([tubes.polynomial(c,start+step*j) for j in range(len(c))])


def affine(rows,a,b):
    if a==0:
        return merge([(0,1,Q(1),[ev(rows,b)])])
    out = []
    for r,h,q,c in rows:
        # a*n + b = r + h*j.
        g = gcd(a,h)
        if (r-b)%g:
            continue
        stride = h//g
        delta = a//g
        n = ((r-b)//g*pow(delta,-1,stride))%stride
        n += stride*max(0,-((a*n+b-r)//(a*stride)))
        j = (a*n+b-r)//h
        out.append((n,stride,q**delta,[q**j*x for x in sample(c,j,delta)]))
    return merge(out)


def multiply(left,right):
    for r,h,q,c in left:
        for u,k,p,d in right:
            m = seq.meet((r,None,h),(u,None,k))
            if m is None:
                continue
            n,_,step = m
            i,j = (n-r)//h,(n-u)//k
            a,b = step//h,step//k
            vals = [q**i*p**j*tubes.polynomial(c,i+a*t)*tubes.polynomial(d,j+b*t)
                    for t in range(len(c)+len(d)-1)]
            yield n,step,q**a*p**b,tubes.differences(vals)


def split(row,step):
    r,h,q,c = row
    a = step//h
    for j in range(a):
        yield r+h*j,q**a,[q**j*v for v in sample(c,j,a)]


def gauss(a):
    for j in range(len(a)):
        k = next(i for i in range(j,len(a)) if a[i][j])
        a[j],a[k] = a[k],a[j]
        a[j] = [v/a[j][j] for v in a[j]]
        for i in range(len(a)):
            if i!=j and a[i][j]:
                a[i] = [x-a[i][j]*y for x,y in zip(a[i],a[j])]
    return [row[-1] for row in a]


def convolve(left,right):
    for x in left:
        for y in right:
            h = lcm(x[1],y[1])
            for r,q,c in split(x,h):
                for u,p,d in split(y,h):
                    m = len(c)+len(d)
                    basis = [(q,m)] if q==p else [(q,len(c)),(p,len(d))]
                    a = []
                    for n in range(m):
                        val = sum(q**j*p**(n-j)*tubes.polynomial(c,j)*tubes.polynomial(d,n-j)
                                  for j in range(n+1))
                        a.append([b**n*comb(n,i) for b,k in basis for i in range(k)]+[val])
                    coeffs = gauss(a)
                    for b,k in basis:
                        yield r+u,h,b,coeffs[:k]
                        coeffs = coeffs[k:]


def monomials(c):
    # Convert the binomial basis to ordinary powers.
    a,b = [Q(0)]*len(c),[Q(1)]
    for j,v in enumerate(c):
        for i,t in enumerate(b):
            a[i] += v*t
        b = [(x-j*y)/(j+1) for x,y in zip([Q(0)]+b,b+[Q(0)])]
    return a


def sign_data(rows):
    stride = lcm(*(h for r,h,q,c in rows))
    groups = [[] for i in range(stride)]
    for row in rows:
        for r,q,c in split(row,stride):
            groups[r%stride].append((r//stride,q,c))
    table,tail,cut = [],[],0
    for i,g in enumerate(groups):
        starts = sorted({0,*(r for r,q,c in g)})
        runs = []
        for lo,hi in zip(starts,starts[1:]+[None]):
            f = {}
            for r,q,c in g:
                if r<=lo:
                    for j,v in enumerate(monomials(sample(c,lo-r,1))):
                        seq.add(f,q,j,q**(lo-r)*v)
            f = seq.clean(f)
            if f:
                scale = max(f)
                f = {q/scale:c for q,c in f.items()}
            for l,u,s in seq.signs(f):
                l = lo+l
                if hi is not None and hi<=l:
                    break
                u = hi if u is None else lo+u if hi is None else min(lo+u,hi)
                if runs and runs[-1][2]==s:
                    l = runs.pop()[0]
                runs.append([l,u,s])
        tail.append(runs[-1][2])
        if len(runs)>1:
            cut = max(cut,i+stride*(runs[-1][0]-1)+1)
        table.append(runs)
    period = next(k for k in range(1,stride+1) if stride%k==0
                  and all(tail[i%k]==s for i,s in enumerate(tail)))
    return dict(stride=stride,runs=table,period=period,start=cut,tail=tail[:period])


def predicate(data,op,terms,b):
    h = data["stride"]
    sat = {"=":{0},"!=":{-1,1},">":{1},"<":{-1},">=":{0,1},"<=":{-1,0}}[op]
    out = ["or"]
    for i,runs in enumerate(data["runs"]):
        for l,u,s in runs:
            if s in sat:
                row = ["and",[">=",terms,i+h*l-b]]
                if h!=1:
                    row.append(["mod",terms,i-b,h])
                if u is not None:
                    row.append(["<",terms,i+h*u-b])
                out.append(row)
    return out


def translate(p,run):
    need(type(p) is dict and set(p)=={"kind","sources","expressions","prefix","formula"}
         and p["kind"]=="precision" and type(p["sources"]) is dict
         and type(p["expressions"]) is dict)
    src = {}
    for name,x in p["sources"].items():
        need(type(name) is str and name)
        if type(x) is list:
            rows = []
            for t in x:
                need(type(t) is list and len(t)==4)
                r,h,q,c = t
                need(type(r) is int and r>=0 and type(h) is int and h>0
                     and number(q)>0 and type(c) is list)
                rows.append((r,h,number(q),tuple(map(number,c))))
            src[name] = merge(rows)
        else:
            need(tubes.recognizes(x))
            if run:
                src[name] = merge((r,h,Q(x["prime"])**e,tuple(map(Q,c)))
                                  for r,h,e,c in tubes.progressions(x))
            else:
                src[name] = ()
    def expr(x):
        if type(x) is str:
            return src[x]
        if type(x) is int:
            return merge([(0,1,Q(1),[Q(x)])])
        need(type(x) is list and x and type(x[0]) is str)
        op = x[0]
        if op=="constant":
            need(len(x)==2)
            return merge([(0,1,Q(1),[number(x[1])])])
        if op=="sample":
            need(len(x)==4 and type(x[2]) is int and x[2]>=0 and type(x[3]) is int)
            a = expr(x[1])
            return affine(a,x[2],x[3]) if run else ()
        need(op in ("+","*","convolve") and len(x)==3)
        a,b = expr(x[1]),expr(x[2])
        if not run:
            return ()
        if op=="+":
            return merge(a+b)
        return merge((multiply if op=="*" else convolve)(a,b))
    results = {}
    for name,e in p["expressions"].items():
        need(type(name) is str and name)
        rows = expr(e)
        results[name] = sign_data(rows) if run else None
    def rewrite(f):
        if type(f) is bool:
            return f
        need(type(f) is list and f)
        if f[0]=="sign":
            need(len(f)==5 and type(f[1]) is str and f[1] in results and f[2] in ar._CMP
                 and type(f[4]) is int)
            ar._parse(dict(kind="arithmetic",prefix=p["prefix"],formula=["=",f[3],0]))
            return predicate(results[f[1]],f[2],f[3],f[4]) if run else True
        if f[0] in ("and","or","not"):
            return [f[0]]+[rewrite(x) for x in f[1:]]
        return f
    task = dict(kind="arithmetic",prefix=p["prefix"],formula=rewrite(p["formula"]))
    ar._parse(task)
    return results,task


def recognizes(p):
    try:
        translate(p,False)
        return True
    except (ValueError,TypeError,KeyError,IndexError,RecursionError,ArithmeticError):
        return False


def bounds(p):
    return dict(law="precision sign intervals",sources=len(p["sources"]),
                expressions=len(p["expressions"]),quantifiers=len(p["prefix"]))


def solve(p):
    if not recognizes(p):
        return None
    signs,q = translate(p,True)
    z = ar.solve(q)
    need(ar.verify(q,z))
    return dict(answer=z["answer"],signs=signs,integer=q,trace=z)


def verify(p,z):
    try:
        return recognizes(p) and engine.canonical(solve(p))==engine.canonical(z)
    except (ValueError,TypeError,KeyError,IndexError,RecursionError,ArithmeticError):
        return False


def install():
    import sys
    engine.MODULES["precision"] = sys.modules[__name__]
```

## test_precision.py

```python
from fractions import Fraction as Q
from random import Random
from math import comb
import engine
import precision as p


def task(src,expr,formula=True,prefix=None):
    return dict(kind="precision",sources=src,expressions=expr,formula=formula,prefix=prefix or [])


def sign(x):
    return int(x>0)-int(x<0)


def get(z,n):
    j,r = divmod(n,z["stride"])
    return next(s for l,u,s in z["runs"][r] if l<=j and (u is None or j<u))


def examples():
    def count(q,k):
        return dict(kind="tubes",prime=q,coordinates=["x"],scale="n",mode="residue",
                    formula=["divisible",[[k,[0,{"x":1}]]]],prefix=[],index=0,at_least=0)
    minus = lambda a,b:["+",a,["*",-1,b]]
    expr = {"parity":minus(["*","squares","squares"],"two"),
            "partial":minus(["convolve","two",1],minus(["sample","two",1,1],1)),
            "cross":minus(["*","squares","squares"],"cubes"),
            "next":minus(["sample","squares",1,1],"squares")}
    src = {"squares":count(2,2),"cubes":count(3,3),"two":[[0,1,2,[1]]]}
    def ss(x,op,n="n"):
        return ["sign",x,op,{n:1},0]
    f = ["or",["<",{"n":1},0],["and",ss("partial","="),
          ["or",ss("parity","="),["mod",{"n":1},1,2]],
          ["or",ss("parity","<"),["mod",{"n":1},0,2]],
          [">=",{"m":1,"n":-1},0],ss("next",">","m")]]
    problem = task(src,expr,f,[["forall","n"],["exists","m"]])
    p.install()
    result = engine.solve(problem)
    assert result["answer"] and engine.verify(problem,result)
    z = result["evidence"]["test"]
    assert z["signs"]["parity"]["tail"]==[0,-1]
    assert z["signs"]["next"]["tail"]==[0,1]
    assert z["signs"]["cross"]["tail"]==[-1]
    for n in range(150):
        assert get(z["signs"]["cross"],n)==sign(4**(n//2)-3**(2*n//3))
    z["signs"]["cross"]["period"] += 1
    assert not engine.verify(problem,result)
    m = 10**70
    src = {"index":[[0,1,1,[0,1]]]}
    z = p.solve(task(src,{"large":minus("index",m)}))
    assert z["signs"]["large"]["start"]==m+1
    src = {"delayed":[[3,6,1,[1]],[6,6,1,[1]]]}
    z = p.solve(task(src,{"s":"delayed"}))
    assert z["signs"]["s"]["period"]==3 and z["signs"]["s"]["start"]==1
    assert not p.solve(task(src,{"s":"delayed"},["sign","s","=",{},-1]))["answer"]
    assert not p.recognizes(task({"bad":[[0,1,0,[0]]]},{}))


def randomized():
    rng = Random(419)
    for _ in range(65):
        def source():
            return p.merge((rng.randrange(5),rng.randrange(1,4),Q(rng.randrange(1,5),rng.randrange(1,5)),
                            [Q(rng.randint(-3,3)) for i in range(rng.randrange(1,4))])
                           for j in range(2))
        a,b = source(),source()
        k,c = rng.randrange(5),rng.randrange(-6,5)
        sub = p.affine(a,k,c)
        mul = p.merge(p.multiply(a,b))
        conv = p.merge(p.convolve(a,b))
        add = p.merge(a+b)
        signs = p.sign_data(add)
        def brute(rows,n):
            return sum(q**((n-r)//h)*sum(v*comb((n-r)//h,i) for i,v in enumerate(d))
                       for r,h,q,d in rows if n>=r and (n-r)%h==0)
        u,v = [[brute(x,n) for n in range(32)] for x in (a,b)]
        for n in range(32):
            assert p.ev(sub,n)==brute(a,k*n+c)
            assert p.ev(mul,n)==u[n]*v[n]
            assert p.ev(conv,n)==sum(u[i]*v[n-i] for i in range(n+1))
            assert get(signs,n)==sign(u[n]+v[n])
            if n>=signs["start"]:
                assert get(signs,n)==signs["tail"][n%signs["period"]]
        if signs["start"]:
            t = signs["start"]-1
            assert get(signs,t)!=signs["tail"][t%signs["period"]]
    return 65*32


if __name__=="__main__":
    examples()
    print("Quantified precision and growth tests passed")
    print(randomized(),"indices checked for four operations")
```
