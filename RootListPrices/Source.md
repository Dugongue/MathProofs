# Implementation

Use [closed_fields.py](../CharacteristicProfiles/ClosedFields.md) and the Engine dependencies. Import root_price to register the solver. Run test_root_price.py for the examples and exhaustive comparisons. The [proof](README.md) gives the pricing formulas.

Provide kind root_price, a dictionary atoms of univariate integer coefficient lists from constant term upward, legal in Engine Boolean syntax, positive degree and list bounds, nonnegative budget, mode fixed or adaptive, and characteristic a prime, zero or "all". A name in legal tests vanishing of its polynomial. The answer for "all" requires the budget to suffice in every characteristic. All outputs include the profile of both prices. Call design(n,d,l) for a list of the columns selected by each of n labeled points in an optimal fixed menu.

Save this page as Source.md in a fresh folder. Extract the files there with this Python snippet.

~~~python
from pathlib import Path
text = Path("Source.md").read_text(encoding="utf8")
for name in ['root_price.py', 'test_root_price.py']:
    body = text.split("## " + name + "\n\n~~~python\n", 1)[1].split("\n~~~\n", 1)[0]
    with open(name,"x",encoding="utf8",newline="\n") as out:
        out.write(body+"\n")
~~~

## root_price.py

~~~python
"""List identification by degree-limited zero tests in every characteristic."""
from fractions import Fraction as Q
from math import comb
import sys
import engine
import closed_fields as cf
from closed_fields import need


class Ring:
    def __init__(self,p):
        self.p = p
        self.bad = set()

    def norm(self,A):
        p = self.p
        B = [x%p if p else Q(x) for x in A]
        while B and not B[-1]:
            B.pop()
        if B and not p:
            self.bad.update(cf.factors(B[-1].numerator))
            self.bad.update(cf.factors(B[-1].denominator))
        return B

    def divide(self,A,B):
        need(bool(B))
        p = self.p
        inv = pow(B[-1],-1,p) if p else 1/B[-1]
        q = [0]*max(0,len(A)-len(B)+1)
        while len(A)>=len(B):
            j = len(A)-len(B)
            b = q[j] = A[-1]*inv
            A = self.norm(A[:j]+[x-b*y for x,y in zip(A[j:],B)])
        return self.norm(q),A

    def gcd(self,A,B):
        while B:
            A,B = B,self.divide(A,B)[1]
        return A

    def product(self,A,B):
        C = [0]*(len(A)+len(B)-1)
        for i,a in enumerate(A):
            for j,b in enumerate(B):
                C[i+j] += a*b
        return self.norm(C)

    def split(self,A,B):
        # First part has all common roots. Strip every multiplicity from the second.
        H = g = self.gcd(A,B)
        while len(g)>1:
            A = self.divide(A,g)[0]
            g = self.gcd(A,H)
        return H,A

    def count(self,A):
        if len(A)<=1:
            return 0
        derivative = self.norm([i*A[i] for i in range(1,len(A))])
        if not derivative:
            need(self.p>0)
            return self.count(A[::self.p])
        H = self.gcd(A,derivative)
        simple = self.divide(A,H)[0]
        if not self.p:
            return len(simple)-1
        return len(simple)-1+self.count(self.split(H,simple)[1])

    def cardinality(self,p):
        atoms = [(k,self.norm(B)) for k,B in sorted(p["atoms"].items())]
        outside = {k:not B for k,B in atoms}
        if engine.truth(p["legal"],outside):
            return "infinite"
        product = self.norm([1])
        for k,B in atoms:
            if len(B)>1:
                product = self.product(product,B)
        def visit(A,i,bits):
            if len(A)<=1:
                return 0
            if i==len(atoms):
                return self.count(A) if engine.truth(p["legal"],bits) else 0
            k,B = atoms[i]
            if not B:
                return visit(A,i+1,{**bits,k:True})
            yes,no = self.split(A,B)
            return visit(yes,i+1,{**bits,k:True})+visit(no,i+1,{**bits,k:False})
        return visit(product,0,{})


def weight(n,h,l):
    total = 0
    for i in range(h+1):
        take = min(n,l*comb(h,i))
        total += take*i
        n -= take
        if not n:
            return total
    return None


def prices(n,d,l):
    if n in (0,"infinite"):
        return dict(size=n,adaptive=None,fixed=None)
    a,b = l,0
    while a<n:
        a += min(a,d)
        b += 1
    lo,hi = -1,n
    while hi-lo>1:
        h = (lo+hi)//2
        w = weight(n,h,l)
        if w is None or w>h*d:
            lo = h
        else:
            hi = h
    return dict(size=n,adaptive=b,fixed=hi)


def design(n,d,l):
    """Return incidence rows of a minimum fixed menu, one row per world."""
    from itertools import combinations
    from collections import Counter
    need(n>=1 and d>=1 and l>=1)
    h = prices(n,d,l)["fixed"]
    rows = []
    for i in range(h+1):
        for bits in combinations(range(h),i):
            rows += [frozenset(bits)]*min(l,n-len(rows))
            if len(rows)==n:
                break
        if len(rows)==n:
            break
    freq = Counter(rows)
    while h:
        w = [sum(i in r for r in rows) for i in range(h)]
        a,b = w.index(max(w)),w.index(min(w))
        if w[a]-w[b]<=1:
            break
        for j,r in enumerate(rows):
            if a in r and b not in r:
                s = (r-{a})|{b}
                if freq[s]<l:
                    rows[j] = s
                    freq[r] -= 1
                    freq[s] += 1
                    break
        else:
            raise ArithmeticError("exchange failed")
    return [sorted(r) for r in rows]


def recognizes(p):
    try:
        need(set(p)=={"kind","atoms","legal","degree","list","budget","mode","characteristic"}
             and p["kind"]=="root_price" and p["mode"] in ("adaptive","fixed"))
        need(cf.valid_characteristic(p["characteristic"]))
        need(all(type(p[k]) is int and p[k]>=int(k!="budget") for k in ("degree","list","budget")))
        need(type(p["atoms"]) is dict and all(cf.name(k) and type(v) is list and
             all(type(a) is int for a in v) for k,v in p["atoms"].items()))
        engine.truth(p["legal"],{k:False for k in p["atoms"]})
        return True
    except (ValueError,KeyError,TypeError,IndexError,AttributeError,RecursionError):
        return False


def bounds(p):
    return dict(law="root lists",degree_sum=sum(max(0,len(a)-1) for a in p["atoms"].values()))


def solve(p):
    need(recognizes(p))
    def run(r):
        return prices(r.cardinality(p),p["degree"],p["list"])
    r = Ring(0)
    default = run(r)
    for k in range(2,bounds(p)["degree_sum"]+1):
        if cf.valid_characteristic(k):
            r.bad.add(k)
    exceptions = [[k,x] for k in sorted(r.bad) if (x:=run(Ring(k)))!=default]
    def good(row):
        v = row[p["mode"]]
        return v is not None and v<=p["budget"]
    char = p["characteristic"]
    answer = (good(default) and all(good(x) for k,x in exceptions)
              if char=="all" else good(dict(exceptions).get(char,default)))
    return dict(answer=answer,generic=default,exceptions=exceptions)


def verify(p,z):
    try:
        return engine.canonical(solve(p))==engine.canonical(z)
    except (ValueError,KeyError,TypeError,IndexError,AttributeError,ArithmeticError,RecursionError):
        return False


engine.MODULES["root_price"] = sys.modules[__name__]
~~~

## test_root_price.py

~~~python
from collections import Counter
from random import Random
from itertools import product,combinations_with_replacement
import root_price as r
import engine


def base(n):
    return dict(kind="root_price",atoms={"root":[-1]+[0]*(n-1)+[1]},legal="root",
                mode="adaptive",degree=1,list=1,budget=n-1,characteristic="all")


def run():
    for n in (2,3,4,6,12,30,60,120):
        p = base(n)
        z = r.solve(p)
        assert z["generic"]["adaptive"]==n-1 and engine.verify(p,engine.solve(p))
        assert [q for q,x in z["exceptions"]]==list(r.cf.factors(n))
        for q,x in z["exceptions"]:
            m = n
            while m%q==0:
                m //= q
            assert x["size"]==m and x["fixed"]==m-1
    print("roots of unity through degree 120")
    rng = Random(61)
    for _ in range(60):
        p = base(1)
        polynomials = {}
        for k in "ab":
            coeff = [rng.randint(1,4)]
            for i in range(3):
                x = rng.randint(-2,2)
                coeff = [a-x*b for a,b in zip([0]+coeff,coeff+[0])]
            polynomials[k] = coeff
        p.update(atoms=polynomials,legal=[rng.choice(["xor","or","and"]),"a","b"])
        z = r.solve(p)
        for q in (2,3,5,7,11):
            def legal(x):
                return engine.truth(p["legal"],{k:sum(a*x**j for j,a in enumerate(A))%q==0
                                               for k,A in polynomials.items()})
            outside = {k:all(a%q==0 for a in A) for k,A in polynomials.items()}
            n = ("infinite" if engine.truth(p["legal"],outside) else
                 sum(legal(x) for x in range(q)))
            assert dict(z["exceptions"]).get(q,z["generic"])["size"]==n
    print("300 split-polynomial comparisons")
    for n,d,l in product(range(1,36),range(1,8),range(1,5)):
        h = r.prices(n,d,l)["fixed"]
        rows = r.design(n,d,l)
        assert len(rows)==n and max(Counter(map(tuple,rows)).values())<=l
        assert all(0<=j<h for a in rows for j in a)
        assert all(sum(j in a for a in rows)<=d for j in range(h))
    print("980 fixed constructions")
    for h,d,l in product(range(4),range(1,4),range(1,3)):
        for n in range(1,7):
            def ok(rows):
                return (max(Counter(rows).values())<=l and
                        all(sum(col)<=d for col in zip(*rows)))
            brute = any(ok(rows) for rows in combinations_with_replacement(
                         product(range(2),repeat=h),n))
            assert (r.prices(n,d,l)["fixed"]<=h)==brute
    print("144 exhaustive comparisons")


if __name__=="__main__":
    run()
~~~
