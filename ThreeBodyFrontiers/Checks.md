# Discrete checks

The Python routines implement two discrete steps of the inverse proof. The weights routine expects the ordered prime powers and the dimensions already recovered. Here A denotes a universal symbol in the word, separate from the name of a permission in the classification. These routines are not a numerical orbit integrator or an end-to-end recognizer.

```python
def prefix(m):
    s,r=divmod(m,64)
    if r or s<=0:
        raise ValueError()
    word=[]
    while s%2==0:
        Q,c=('A',30) if s%4==2 else ('E',32)
        s,r=divmod(s-32-63*c,22*c)
        if r or s<=0:
            raise ValueError()
        word.append(Q)
    s,r=divmod(s-63,22)
    if r or s<=0:
        raise ValueError()
    return ''.join(word),s

def weights(alpha,beta,Q,p,g):
    from math import isqrt,prod
    if prod(Q)!=alpha or beta<2*alpha:
        raise ValueError()
    z=isqrt(beta-2*alpha)
    if z*z!=beta-2*alpha:
        raise ValueError()
    C=2**(p+1)
    D=C*(4**(g+1)-1)
    w=[]
    missing=[]
    for j,q in enumerate(Q):
        r=(z*pow(alpha//q,-1,q))%q
        if q<=6*D:
            missing.append(j)
            w.append(0)
        else:
            w.append((2*D*min(r,q-r)+q)//(2*q))
    if len(missing)>1:
        raise ValueError()
    if missing:
        w[missing[0]]=D-1-C-sum(w)
    if min(w)<0 or sum(w)!=D-1-C:
        raise ValueError()
    v=len(Q)-g-1
    return [a if j<v else -a for j,a in enumerate(w)]
```

## Lean arithmetic lemma

The three conjuncts check the integer momentum gap for the factor four, disjoint lengths of the two quantified wrappers, and the last simplification of the weight budget with F equal to four to the gate count. The dynamics, syntax inversion and complexity classifications are informal proofs.

```lean
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

theorem orbitTransfer (a y z : ℤ) (s t : ℕ) (C F : ℤ) :
    ((-(2 : ℤ) < 1 - 4*(z+a) - a*(-4*(y+1)) ∧
       1 - 4*(z+a) - a*(-4*(y+1)) < 2) ↔ a*y = z) ∧
    (30*(22*s+63)+32 ≠ 32*(22*t+63)+32) ∧
    (1+C+(C*(2*F+2*(F-1))-1) = C*(4*F-1)) := by
  constructor
  · have h : 1 - 4*(z+a) - a*(-4*(y+1)) = 1 + 4*(a*y-z) := by ring
    rw [h]
    omega
  · exact ⟨by omega, by ring⟩
```