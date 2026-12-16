# Source and checks

Use Python 3.11 or later with the standard library and the Python modules from [EngineArithmetic](../EngineArithmetic/Source.md). Keep those files together with the following modules. Save this page as Source.md in a fresh directory and run the snippet to extract the listings.

~~~python
from pathlib import Path
import re
s = Path('Source.md').read_text(encoding='utf8')
for name,code in re.findall(r'^## (\w+\.py)\n\n```python\n(.*?)^```',s,re.M|re.S):
    with open(name,'x',encoding='utf8') as f:
        f.write(code)
~~~

## instruments.py

```python
"""Minimax policies against a hidden real parameter and matrix state."""
from fractions import Fraction as F
from functools import lru_cache
import engine
from markov import need,rat,poly,ONE,at,plus,times,scale,decompose
from moments import matrix,polynomial,coefficients,psum

def tableau(A):
    """Positive matrix game by Bland's pivot rule on packing constraints."""
    m,n = len(A),len(A[0])
    shift = 1-min(map(min,A))
    T = [[x+shift for x in row]+[F(i==j) for j in range(m)]+[F(1)]
         for i,row in enumerate(A)]
    T.append([-F(1)]*n+[F(0)]*(m+1))
    basis = list(range(n,n+m))
    while True:
        j = next((j for j,v in enumerate(T[-1][:-1]) if v<0),None)
        if j is None:
            break
        _,_,i = min((r[-1]/r[j],basis[k],k)
                    for k,r in enumerate(T[:-1]) if r[j]>0)
        T[i] = [v/T[i][j] for v in T[i]]
        for k in range(m+1):
            if k != i:
                T[k] = [v-T[k][j]*w for v,w in zip(T[k],T[i])]
        basis[i] = j
    z = T[-1][-1]
    x = [F(0)]*n
    for k,j in enumerate(basis):
        if j<n:
            x[j] = T[k][-1]/z
    y = [a/z for a in T[-1][n:n+m]]
    value = 1/z-shift
    need(min(x+y)>=0 and sum(x)==sum(y)==1)
    need(all(sum(a*w for a,w in zip(r,x))<=value for r in A))
    need(all(sum(a*w for a,w in zip(c,y))>=value for c in zip(*A)))
    return x,y,value

def smap(A,f):
    return tuple(tuple(f(a) for a in r) for r in A)

def tr(A):
    return tuple(zip(*A))

def mm(A,B):
    return tuple(tuple(psum(times(a,b) for a,b in zip(r,c))
                       for c in zip(*B)) for r in A)

def addm(L,n):
    L = list(L)
    return tuple(tuple(psum(times(w,A[i][j]) for w,A in L)
                       for j in range(n)) for i in range(n))

def power(h,k):
    p = ONE
    for _ in range(k):
        p = times(p,h)
    return p

def folds(polys):
    p = ONE
    for h in polys:
        p = times(p,h)
    return p

def psd_failure(A):
    """Return a rational parameter with failure, else None."""
    H = coefficients(A)
    for t in (F(0),F(1),F(1,2)):
        if any(at(h,t)<0 for h in H):
            return t
    for desc,S in decompose(H):
        if "sample" in desc and min(S)<0:
            return F(desc["sample"])
    return None

def negative(A):
    """Rational direction with negative quadratic form."""
    n = len(A)
    def unit(i):
        return tuple(F(i==j) for j in range(n))
    i = next((i for i in range(n) if A[i][i]<0),None)
    if i is not None:
        return unit(i)
    i = next((i for i in range(n) if A[i][i]>0),None)
    if i is None:
        a,b = next((j,k) for j in range(n) for k in range(j) if A[j][k])
        return tuple(x-y*(1 if A[a][b]>0 else -1) for x,y in zip(unit(a),unit(b)))
    R = [j for j in range(n) if j!=i]
    S = [[A[j][k]-A[j][i]*A[i][k]/A[i][i] for k in R] for j in R]
    v = list(negative(S))
    v.insert(i,-sum(A[i][j]*x for j,x in zip(R,v))/A[i][i])
    return tuple(v)

class Model:
    def __init__(self,p):
        need(type(p) is dict and set(p)=={"kind","loss","tests","budget","epsilon","target"})
        need(p["kind"]=="instrument_game")
        self.eps,self.target = rat(p["epsilon"]),rat(p["target"])
        self.budget = p["budget"]
        need(type(self.budget) is int and self.budget>=0 and self.eps>0)
        L = p["loss"]
        need(type(L) is list and L and type(L[0]) is list and L[0])
        n = self.n = len(L[0])
        self.loss = [matrix(A,n) for A in L]
        need(type(p["tests"]) is list)
        self.tests,self.den = [],[]
        for test in p["tests"]:
            need(type(test) is list and len(test)==2)
            c,rows = test
            need(type(c) is int and c>0 and type(rows) is list and rows)
            outcomes,terms = [],[]
            for row in rows:
                need(type(row) is list and row)
                ops = []
                for term in row:
                    need(type(term) is list and len(term)==2)
                    w,K = term
                    h = polynomial(w)
                    need(psd_failure([[h]]) is None)
                    need(type(K) is list and len(K)==n and
                         all(type(r) is list and len(r)==n for r in K))
                    V = smap(K,polynomial)
                    ops.append((h,V))
                    terms.append((h,mm(tr(V),V)))
                outcomes.append(ops)
            D = addm(terms,n)
            d = D[0][0]
            need(all(D[i][j]==(d if i==j else ()) for i in range(n) for j in range(n)))
            need(at(d,0)>0 and at(d,1)>0 and
                 all(s[0]>0 for _,s in decompose([d])))
            self.tests.append((c,outcomes))
            self.den.append(d)
        self.total = folds(self.den)
        self.factor = [times(power(self.total,c-1),folds(self.den[:j]+self.den[j+1:]))
                       if c<=self.budget else None
                       for j,(c,_) in enumerate(self.tests)]
        self.base = power(self.total,self.budget)

    def effect(self,T,b):
        if type(T) is int:
            need(0<=T<len(self.loss))
            return addm([(power(self.total,b),self.loss[T])],self.n)
        need(type(T) is list and len(T)==2)
        j,kids = T
        need(type(j) is int and 0<=j<len(self.tests))
        cost,rows = self.tests[j]
        need(cost<=b and type(kids) is list and len(kids)==len(rows))
        pieces = []
        for row,sub in zip(rows,kids):
            E = self.effect(sub,b-cost)
            for w,V in row:
                pieces.append((times(self.factor[j],w),mm(mm(tr(V),E),V)))
        return addm(pieces,self.n)

    def value(self,E,row):
        t,v = row
        return sum(a*b*at(h,t) for a,r in zip(v,E) for b,h in zip(v,r))/(
               at(self.base,t)*sum(x*x for x in v))

    def separate(self,E,u):
        gap = [[plus(scale(self.base,u) if i==j else (),scale(h,-1))
                for j,h in enumerate(r)] for i,r in enumerate(E)]
        t = psd_failure(gap)
        if t is None:
            return None
        v = negative(smap(gap,lambda h: at(h,t)))
        need(self.value(E,(t,v))>u)
        return (t,v)

    def response(self,prior):
        """Exact Bayes decision tree. The state tuple includes prior masses."""
        n = self.n
        prior = [(p,r) for p,r in prior if p]
        init = tuple(tuple(tuple(p*a*b/sum(x*x for x in v) for b in v) for a in v)
                     for p,(t,v) in prior)
        loss = [[smap(A,lambda h: at(h,t)) for _,(t,_) in prior] for A in self.loss]
        def transform(row,t,j):
            return [(at(w,t)/at(self.den[j],t),smap(K,lambda h: at(h,t)))
                    for w,K in row]
        channels = [[[transform(row,t,j) for _,(t,_) in prior] for row in rows]
                    for j,(_,rows) in enumerate(self.tests)]
        def move(S,ops):
            return tuple(tuple(sum(w*sum(K[i][a]*S[a][b]*K[j][b]
                                   for a in range(n) for b in range(n)) for w,K in ops)
                               for j in range(n)) for i in range(n))
        @lru_cache(None)
        def visit(state,b):
            best,tree = min((sum(a*x for A,S in zip(L,state)
                                  for r,s in zip(A,S) for a,x in zip(r,s)),i)
                            for i,L in enumerate(loss))
            if not any(x for S in state for r in S for x in r):
                return best,tree
            for j,(c,_) in enumerate(self.tests):
                if c>b:
                    continue
                kids = [visit(tuple(move(S,ops) for S,ops in zip(state,row)),b-c)
                        for row in channels[j]]
                val = sum(x for x,_ in kids)
                if val<best:
                    best,tree = val,[j,[t for _,t in kids]]
            return best,tree
        return visit(init,self.budget)

def solve(p):
    g = Model(p)
    rows = [(F(0),tuple(F(i==0) for i in range(g.n)))]
    trees = [0]
    effects = [g.effect(0,g.budget)]
    while True:
        x,y,v = tableau([[g.value(E,r) for E in effects] for r in rows])
        prior = [(a,r) for a,r in zip(y,rows) if a]
        lower,T = g.response(prior)
        if lower<v:
            E = g.effect(T,g.budget)
            need(sum(a*g.value(E,r) for a,r in prior)==lower)
            trees.append(T)
            effects.append(E)
            continue
        need(lower==v)
        M = addm([(poly([a]),E) for a,E in zip(x,effects) if a],g.n)
        upper = v+g.eps
        witness = g.separate(M,upper)
        if witness is not None:
            rows.append(witness)
            continue
        if g.separate(M,v) is None:
            upper = v
        elif v<=g.target<upper and g.separate(M,g.target) is None:
            upper = g.target
        return dict(lower=str(v),upper=str(upper),answer=upper<=g.target,
                    trees=[[str(a),T] for a,T in zip(x,trees) if a],
                    prior=[[str(a),str(t),list(map(str,w))] for a,(t,w) in prior])

def verify(p,r):
    try:
        g = Model(p)
        need(type(r) is dict and set(r)=={"lower","upper","answer","trees","prior"})
        a,b = rat(r["lower"]),rat(r["upper"])
        need(a<=b<=a+g.eps and r["answer"] is (b<=g.target))
        need(type(r["trees"]) is list and type(r["prior"]) is list)
        prior,mix = [],[]
        for row in r["prior"]:
            need(type(row) is list and len(row)==3 and type(row[2]) is list)
            q,t,w = rat(row[0]),rat(row[1]),tuple(map(rat,row[2]))
            need(q>0 and 0<=t<=1 and len(w)==g.n and any(w))
            prior.append((q,(t,w)))
        for row in r["trees"]:
            need(type(row) is list and len(row)==2)
            q = rat(row[0])
            need(q>0)
            mix.append((poly([q]),g.effect(row[1],g.budget)))
        need(sum(u[0] for u,_ in mix)==sum(q for q,_ in prior)==1)
        return g.response(prior)[0]>=a and g.separate(addm(mix,g.n),b) is None
    except (TypeError,IndexError,KeyError,ValueError,ArithmeticError,AttributeError):
        return False

def recognizes(p):
    try:
        Model(p)
        return True
    except (TypeError,IndexError,KeyError,ValueError,ArithmeticError,AttributeError):
        return False

def bounds(p):
    g = Model(p)
    return dict(law="minimax bracket",side=g.n,budget=g.budget,
                epsilon=str(g.eps),target=str(g.target))

def register():
    import sys
    module = sys.modules[__name__]
    need(engine.MODULES.get("instrument_game",module) is module)
    engine.MODULES["instrument_game"] = module

if __name__ == "__main__":
    import json,sys
    p = json.load(sys.stdin)
    r = solve(p)
    need(verify(p,r))
    print(engine.canonical(r))
```

## test_instruments.py

```python
import random
from fractions import Fraction as F
import engine
import instruments as u

def decision(loss,tests,b,target):
    return dict(kind="instrument_game",loss=loss,tests=tests,budget=b,
                epsilon="1/100",target=target)

def scalar():
    H = [[["1/16","-1/2",1]]]
    J = [[["9/16","-3/2",1]]]
    test = [1,[[[[1,-1],[[1]]]], [[[0,1],[[1]]]]]]
    p = decision([H,J],[test],1,"1/16")
    r = u.solve(p)
    assert u.verify(p,r) and r["answer"] and r["lower"]==r["upper"]=="1/16"
    print("quadratic risk",r)
    p["budget"] = 0
    r = u.solve(p)
    assert u.verify(p,r) and r["lower"]==r["upper"]=="5/16"
    # Interior worst case 2/(3*sqrt(3)).
    p = decision([[[[0,1,0,-1]]]],[],0,"2/5")
    r = u.solve(p)
    a,b = F(r["lower"]),F(r["upper"])
    assert u.verify(p,r) and a*a <= F(4,27) <= b*b and a>0
    print("irrational worst case",a,b)

def noisy():
    A,B = [[1,0],[0,0]],[[0,0],[0,1]]
    tests = [[1,[[[3,A],[1,B]],[[1,A],[3,B]]]]]
    p = decision([A,B],tests,3,"5/32")
    r = u.solve(p)
    assert u.verify(p,r) and r["lower"]==r["upper"]=="5/32"
    print("majority",r)
    for k,v in [("answer",False),("lower","1"),("prior",[]),("upper",0),
                ("trees",[["1",0]])]:
        assert not u.verify(p,dict(r,**{k:v}))
    assert not u.verify(dict(p,budget=0),r)
    u.register()
    check = engine.solve(p)
    assert check["answer"] and engine.verify(p,check)
    p["budget"] = 0
    r = u.solve(p)
    assert r["lower"]==r["upper"]=="1/2"
    # Projective test in a rotated basis with varying normalization.
    H = [[1,1],[1,1]]
    K = [[1,-1],[-1,1]]
    test = [1,[[[[1,0,1],H]],[[[1,0,1],K]]]]
    p = decision([H,K],[test],1,0)
    r = u.solve(p)
    assert u.verify(p,r) and r["lower"]==r["upper"]=="0"
    assert not u.recognizes(dict(p,tests=[[1,[[[1,H]]]]]))
    assert not u.recognizes(dict(p,tests=[[1,[[[[1,-4,4],H]],[[[1,-4,4],K]]]]]))
    # Parameter-dependent basis followed by re-preparation in the first state.
    K = [[1,[0,1]],[0,0]]
    L = [[[0,-1],1],[0,0]]
    p = decision([A,B],[[1,[[[1,K]],[[1,L]]]]],2,0)
    r = u.solve(p)
    assert u.verify(p,r) and r["lower"]==r["upper"]=="0"
    # Matrix with a negative eigenvalue and nonnegative diagonal.
    p = decision([[[1,2],[2,1]]],[],0,3)
    r = u.solve(p)
    assert u.verify(p,r) and F(r["lower"])<=3<=F(r["upper"])

def randomized():
    rng = random.Random(91)
    for _ in range(150):
        a,b = rng.randint(1,7),rng.randint(1,8)
        u.tableau([[F(rng.randrange(-5,6)) for _ in range(b)] for _ in range(a)])
    for _ in range(20):
        A = [[rng.randint(-3,3) for _ in range(2)] for _ in range(2)]
        A[0][1] = A[1][0]
        p = decision([A],[],0,4)
        r = u.solve(p)
        assert u.verify(p,r)
        t = F(A[0][0]+A[1][1],2)
        d = t*t-A[0][0]*A[1][1]+A[0][1]**2
        assert max(0,F(r["lower"])-t)**2 <= d <= (F(r["upper"])-t)**2
        assert F(r["upper"])>=t

if __name__ == "__main__":
    scalar()
    noisy()
    randomized()
    print("ok")
```

