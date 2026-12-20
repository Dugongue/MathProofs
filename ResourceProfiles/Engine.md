# Finite algorithms and a formal selection lemma

The Python functions take finite reusable collections of nonnegative integer tuples of a common dimension. The conversion search is exhaustive and intended for small examples. For constant regions the stage evaluator uses an empty series for success and an empty sum for failure, replaceable by fixed diagonals. The feedback function assumes a monotone step on upward sets. It computes finite frontiers, not oracle answers.

```python
from itertools import product

def le(x,y):
    return all(a<=b for a,b in zip(x,y,strict=True))

def minimal(xs):
    s=set(xs)
    return frozenset(x for x in s if not any(y!=x and le(y,x) for y in s))

def on(F,x):
    return any(le(f,x) for f in F)

def both(F,G,split=False):
    return minimal(tuple(a+b if split else max(a,b)
                         for a,b in zip(f,g,strict=True))
                   for f in F for g in G)

def reserve(A,B,d):
    # matched lists of ports, A replaces B
    out={(0,)*d}
    for F,G in zip(A,B,strict=True):
        for g in G:
            out=both(out,[tuple(max(a-b,0) for a,b in zip(f,g,strict=True))
                          for f in F])
    return out

def least(n,step):
    old=(frozenset(),)*n
    while True:
        new=tuple(minimal(v) for v in step(old))
        if new==old:
            return new
        old=new

def stages(F,d):
    # returns common demand exponent and lists of (coordinate,offset,M)
    # empty series always succeeds, empty sum always fails
    boxes=set()
    for choice in product(*[[(i,a-1) for i,a in enumerate(f) if a] for f in F]):
        b={}
        for i,a in choice:
            b[i]=min(a,b.get(i,a))
        boxes.add(tuple(sorted(b.items())))
    L=max((a for b in boxes for _,a in b),default=0)
    M=d.bit_length()
    return M*(L+1),[[(i,L-a,M) for i,a in b] for b in boxes]

def delivers(plan,x):
    h,rows=plan
    return all(sum(1 << (M*(x[i]+a)) for i,a,M in row) >= 1 << h
               for row in rows)

def convert(R,S,X,Y):
    # lists of sets of tuples, site sizes X and Y
    assert len(R)==len(S) and len(X)==len(Y)
    def maps(m,n):
        choices=[tuple(i for i in range(n) if k>>i&1) for k in range(1<<n)]
        return product(choices,repeat=m)
    for A in product(*(maps(m,n) for m,n in zip(X,Y))):
        def image(E):
            return {y for x in E for y in product(*(a[t] for a,t in zip(A,x)))}
        if all(image(E)==D for E,D in zip(R,S)):
            return A
    return None

def core(R,X):
    R=tuple(map(set,R))
    letters=[list(range(m)) for m in X]
    while True:
        for i,L in enumerate(letters):
            slices={a:{(p,x[:i]+x[i+1:]) for p,E in enumerate(R)
                       for x in E if x[i]==a} for a in L}
            kill=next((a for a in L if slices[a]==set().union(
                *(slices[b] for b in L if a!=b and slices[b]<=slices[a]))),None)
            if kill is not None:
                L.remove(kill)
                R=tuple({x for x in E if x[i]!=kill} for E in R)
                break
        else:
            return tuple({tuple(L.index(a) for L,a in zip(letters,x))
                          for x in E} for E in R),tuple(map(len,letters))

assert reserve([{(2,0),(0,2)}, {(2,2)}], [{(1,0)}, {(1,1)}], 2) == {(1,1)}
I = {(0,0),(1,1)}
assert convert([I,I],[{(0,0)},I],(2,2),(2,2)) is None
```

## Lean

Here L encodes the slices, padding their remaining coordinates into a common domain if needed. A and B are indexed by the input letter first and the intermediate letter second, B describing the return. The fixed-slice hypothesis follows from powering the return as proved in [Cores](Cores.md). The formal statement isolates the selection step and its induced-support equivalence.

```lean
import Mathlib.Logic.Function.Basic

theorem transportIff {I C D : Type} {X Y : I → Type}
    (R : C → ((i : I) → X i) → Prop) (S : C → ((i : I) → Y i) → Prop)
    (A B : (i : I) → X i → Y i → Prop)
    (L : (i : I) → X i → D → Prop)
    (sep : ∀ i x z, (∀ c, L i x c ↔ L i z c) → x = z)
    (irr : ∀ i x (U : X i → Prop),
      (∀ c, L i x c ↔ ∃ z, U z ∧ L i z c) → U x)
    (fixed : ∀ i x c, L i x c ↔ ∃ z, (∃ y, B i x y ∧ A i z y) ∧ L i z c)
    (fwd : ∀ c x y, R c x → (∀ i, A i (x i) (y i)) → S c y)
    (bwd : ∀ c x y, S c y → (∀ i, B i (x i) (y i)) → R c x) :
    ∃ f : (i : I) → X i → Y i, (∀ i, Function.Injective (f i)) ∧
      ∀ c x, R c x ↔ S c (fun i => f i (x i)) := by
  have diag (i : I) (x : X i) : ∃ y, B i x y ∧ A i x y :=
    irr i x (fun z => ∃ y, B i x y ∧ A i z y) (fixed i x)
  let f := fun i x => Classical.choose (diag i x)
  have h (i : I) (x : X i) : B i x (f i x) ∧ A i x (f i x) :=
    Classical.choose_spec (diag i x)
  refine ⟨f, ?_, fun c x => ⟨fun a => fwd c x _ a (fun i => (h i _).2),
    fun a => bwd c x _ a (fun i => (h i _).1)⟩⟩
  intro i x z e
  apply sep
  intro c
  constructor
  · intro a
    exact (fixed i z c).2 ⟨x, ⟨f i z, (h i z).1, e ▸ (h i x).2⟩, a⟩
  · intro a
    exact (fixed i x c).2 ⟨z, ⟨f i x, (h i x).1, e.symm ▸ (h i z).2⟩, a⟩
```
