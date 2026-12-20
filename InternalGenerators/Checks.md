# Reproducible discrete checks

## Grade and minimal inventory engine

The input graph is finite. Supply reusable lists of edges, accepting vertices and preservation sets. The graph loop searches backwards from a repeatable existential edge. After more marked positions than vertices, repetition forces a mixed component. A common operation returns grade zero, meaning the P upper bound. Infinity denotes the unrestricted compiler. These routines analyze a program library. They do not simulate Newtonian motion.

```python
from itertools import product, combinations

def preservation(r, mask):
    # Integer bit i says tuple i belongs to the table.
    A=[i for i in range(1<<r) if mask>>i&1]
    S=set(A)
    keep=set()
    for tag,f in [('M',lambda a,b:a&b),('J',lambda a,b:a|b)]:
        if all(f(a,b) in S for a,b in product(A,repeat=2)):
            keep.add(tag)
    for tag,f in [('T',lambda a,b,c:(a&b)|(a&c)|(b&c)),
                  ('X',lambda a,b,c:a^b^c)]:
        if all(f(a,b,c) in S for a,b,c in product(A,repeat=3)):
            keep.add(tag)
    return frozenset(keep)

def grade(n,start,final,edges,sets):
    # vertices 0,...,n-1; edge labels 'E','U',''
    if set('MJTX').intersection(*sets):
        return 0
    R=[{v} for v in range(n)]
    for u,a,v in edges:
        R[u].add(v)
    for k in range(n):
        for u in range(n):
            if k in R[u]:
                R[u].update(R[k])
    marks=[set() for _ in R]
    for u,a,v in edges:
        if a and u in R[v]:
            marks[u].add(a)
    # positions having repeatable excursions; count backwards from E
    live={v for v in R[start] if R[v]&set(final)}
    tails=live
    for j in range(n+1):
        hits={v for v in tails if 'EU'[j%2] in marks[v]}
        if not hits:
            return j
        tails={v for v in live if R[v]&hits}
    return float('inf')

def frontier(resources, ok):
    keys=list(resources)
    out=[]
    for k in range(len(keys)+1):
        for group in combinations(keys,k):
            s=frozenset(group)
            if not any(a<=s for a in out) and ok(s):
                out.append(s)
    return out

def square(stock):
    edges=[(0,'',1),(2,'',1),(2,'U',2),(2,'E',3),(3,'E',3)]
    if 'A' in stock: edges.append((1,'E',0))
    if 'B' in stock: edges.append((0,'U',2))
    sets=[preservation(3,m) for name,m in [('R',127),('S',254)]
          if name in stock]
    return grade(4,0,{0,2,3},edges,sets)
```

For the four generators A, B, R and S, the positive-grade minimal supports are ARS and BRS. The second grade requires BRS. Every higher grade requires ABRS. Here R and S are the two complementary clause tables of [Tables](Tables.md).

## Finite comparisons

Run after the preceding Python block. The independent graph check asks for alternating subsequences with long runs of each letter, with arbitrary connectors. The word check compares the full length-62 factor histograms of the two pre-substitution gadgets at padding depth one. The symbols u and l denote the upper and lower shears, uppercase denotes inverse and 1 is the identity.

```python
P={preservation(3,i) for i in range(256)}
print('ternary',len(P))
for A,B,C in product(P,repeat=3):
    if A&B and B&C and A&C: assert A&B&C
for d in (1,2,3,float('inf')):
    print(d,frontier("ABRS",lambda s:square(s)>=d))
assert [square(s+'RS') for s in ('','A','B','AB')]==[0,1,2,float('inf')]
def brute(n,edges):
    # longest realizable alternating subsequence with 2n copies per block
    # reach without consuming chosen positions by arbitrary connecting edges
    def close(X):
        for _ in range(n):
            X=X|{v for u,a,v in edges if u in X}
        return X
    for d in range(n+1,0,-1):
        X=close({0})
        for j in reversed(range(d)):
            for _ in range(2*n):
                X=close({v for u,a,v in edges if u in X and a=='EU'[j%2]})
        if n-1 in X:
            return d if d<=n else float('inf')
    return 0
opts=list(product(range(2),('','U','E'), range(2)))
for k in range(1<<len(opts)):
    edges=[e for i,e in enumerate(opts) if k>>i&1]
    assert grade(2,0,{1},edges,[set()])==brute(2,edges)
print('4096 graphs')
from collections import Counter
def inv(x):return x[::-1].swapcase()
def c(x,y):
    a="L"+inv(x)*8+"lll"+x*3
    b="LL"+inv(y)*3+"llllll"+y
    return a+"LL"+b+"LL"+inv(a)+"llll"+inv(b)
T=c("u","u")
def z(x):return c(c(x,T),T)
def g(a,b):return c("u"+inv(c("u",z(a))),c(z(b),"u"))
a,b=g("1","u"),g("u","1")
L=len(T)
assert a!=b and a[:L]==b[:L] and a[-L:]==b[-L:]
def spectrum(x):return Counter(x[i:i+L] for i in range(len(x)-L+1))
assert spectrum(a)==spectrum(b)
print(len(a),'symbols',L,'window')
```

## Formal core

The Lean lemma proves the pairwise-to-global intersection step assuming the three pointwise implications established by the explicit Boolean compositions. It allows repeated indices, hence detects singleton obstructions. All other arguments are informal.

```lean
import Mathlib.Logic.Basic

theorem generatorLaw {ι : Type} (M J T X : ι → Prop)
    (mj : ∀ i, M i → J i → T i)
    (mx : ∀ i, M i → X i → T i)
    (jx : ∀ i, J i → X i → T i) :
    ((∀ i, M i) ∨ (∀ i, J i) ∨ (∀ i, T i) ∨ (∀ i, X i)) ↔
    (∀ i j, (M i ∧ M j) ∨ (J i ∧ J j) ∨ (T i ∧ T j) ∨ (X i ∧ X j)) := by
  classical
  constructor
  · intro h i j
    rcases h with h | h | h | h
    · exact Or.inl ⟨h i,h j⟩
    · exact Or.inr (Or.inl ⟨h i,h j⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨h i,h j⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h i,h j⟩))
  · intro h
    by_cases ht : ∀ i, T i
    · exact Or.inr (Or.inr (Or.inl ht))
    obtain ⟨i,hi⟩ := not_forall.mp ht
    by_cases hm : M i
    · left
      intro j
      rcases h i j with a | a | a | a
      · exact a.2
      · exact (hi (mj i hm a.1)).elim
      · exact (hi a.1).elim
      · exact (hi (mx i hm a.1)).elim
    by_cases hj : J i
    · right; left
      intro j
      rcases h i j with a | a | a | a
      · exact (hm a.1).elim
      · exact a.2
      · exact (hi a.1).elim
      · exact (hi (jx i hj a.1)).elim
    right; right; right
    intro j
    rcases h i j with a | a | a | a
    · exact (hm a.1).elim
    · exact (hj a.1).elim
    · exact (hi a.1).elim
    · exact a.2
```