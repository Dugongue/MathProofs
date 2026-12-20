# Formal and finite checks

The Lean lemma verifies scalar identities used to simplify one component of the binary chart and the sign argument for the regularized radius. Here j is inverse radius, u squared speed, s the radial dot product and d the tidal dot product. The continuation, numerical analysis and complexity arguments are informal.

```lean
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

theorem binaryChart (r g h u v s x f d j : ℝ)
    (energy : u = 2*h + 2*g*j) (inv : r*j = 1) :
    (s*v - g*j*x + r^2*f =
      2*h*x - (u*x - s*v - g*j*x) + r^2*f) ∧
    (r^2*u = 2*h*r^2 + 2*g*r) ∧
    (r*u - g + r*d = 2*h*r + g + r*d) ∧
    (∀ P : ℝ, P = 2*h*r^2 + 2*g*r → 0 ≤ P → 0 < g + h*r → 0 ≤ r) := by
  rw [energy]
  refine ⟨by ring, ?_, ?_, ?_⟩
  · linear_combination 2*g*r*inv
  · linear_combination 2*g*inv
  · intro P hp hP hpos
    by_contra! hn
    nlinarith [mul_neg_of_neg_of_pos hn hpos]
```

## Reproducible finite checks

The first test compares direct quantified clause evaluation with affine packing on 750 games. The second checks three differentiation identities on 1,200 rational examples, including the eccentricity vector equation. These tests do not integrate the trajectories.

```python
from itertools import product
from math import prod
import random
rng=random.Random(27)
def packed(clauses):
    # literal +/- i uses variable i (indexed from one)
    W=[0]*max(abs(lit) for row in clauses for lit in row)
    c=0
    for j,row in enumerate(clauses):
        a=8**j
        c-=a
        for lit in row:
            if lit<0:c+=a
            W[abs(lit)-1]+=a if lit>0 else -a
        W.extend([-a,-2*a])
    return c,W

def game(c,W,Q):
    # E = existential, U = universal
    if not W:return c==0
    step=any if Q[0]=='E' else all
    return step(game(c+b*W[0],W[1:],Q[1:]) for b in (0,1))

def logical(clauses,Q,x=()):
    if not Q:
        return all(any(x[abs(i)-1]==(i>0) for i in row) for row in clauses)
    step=any if Q[0]=='E' else all
    return step(logical(clauses,Q[1:],x+(b,)) for b in (0,1))

count=0
for k in range(1,5):
 for _ in range(25):
    C=[[rng.choice([-1,1])*rng.randint(1,k) for i in range(3)] for j in range(3)]
    C[0][0]=k
    c,W=packed(C)
    for Q in product('EU',repeat=k):
        assert game(c,W,Q+('E',)*6)==logical(C,Q)
        count+=1
print(count,'games')

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))
def add(*terms):
    return tuple(map(sum,zip(*terms)))
def mul(a,x):
    return tuple(a*i for i in x)
from fractions import Fraction as F
for _ in range(1200):
    vec=lambda:tuple(rng.randint(-4,4) for _ in range(3))
    q=rng.choice([(1,2,2),(0,3,4),(2,3,6)])
    r=int(dot(q,q)**.5)
    v,Fo=vec(),vec()
    g=F(rng.randint(1,5),7)
    u=dot(v,v)
    h=F(u,2)-g/r
    P=mul(r,v)
    s=dot(q,v)
    e=add(mul(u-g/r,q),mul(-s,v))
    dv=add(mul(-g/r**2,q),mul(r,Fo))
    ds=dot(P,v)+dot(q,dv)
    assert ds==2*h*r+g+r*dot(q,Fo)
    assert add(mul(s,v),mul(r,dv))==add(mul(2*h,q),mul(-1,e),mul(r*r,Fo))
    de=add(mul(2*dot(v,dv)+g*s/r**2,q),mul(u-g/r,P),mul(-ds,v),mul(-s,dv))
    assert de==add(mul(2*dot(P,Fo),q),mul(-dot(q,Fo),P),mul(-r*s,Fo))
print('1200 chart derivative checks')
```
