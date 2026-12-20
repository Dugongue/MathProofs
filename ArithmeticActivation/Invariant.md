# Three finite tests for arithmetic in coupled systems

## The language

Fix a finite signature. Scalars range over $\mathbb N$ with constants, addition, order and a fixed finite list of polynomial maps with nonnegative integer coefficients. An affine equation with signed coefficients can be written by moving terms across equality.

There are also finitely many vector types with finite index sets. A vector variable has an arbitrary finite subset of $\mathbb N$ at each index. A fixed Boolean tensor specifies a relation $R$ on its typed slots. Each evaluation takes the union over supported index tuples of the sumsets of their entries. Even when a variable is repeated, choices of exponents in different slots are independent. Vectors of the same type may be reused across different tensors. A pin has the same integer interval $[a,b]$ on a chosen subset of indices and empty entries elsewhere, with scalar endpoints and $a\le b$. Singletons are allowed.

Compare outputs by inclusion or equality. Read their minimum, maximum and nonempty flag as scalars, taking zero extrema on empty sets. Include the one-index two-slot relation with one supported pair on a private type. This simply supplies scalar finite-set variables, sumsets and interval pins. There is no free binary union of unknown sets.

Optionally include a finite list of local integer readings. For a width $w\ge1$ table $f$ on binary words, $f(0^w)=0$, write

$$
L_f(A)=\sum_{i\in\mathbb Z} f(1_A(i),\ldots,1_A(i+w-1)).
$$

Only finitely many summands are nonzero. A reading on an output $S$ takes $L_f(dS+C)$, where $dS=\{ds:s\in S\}$ and the calibration consists of a positive **constant** spacing $d$ and a **constant** finite mask $C\subseteq\mathbb N$. The calibrated set is private to the reading and cannot enter other operations. Signed readings may be used in linear constraints, or returned as positive and negative parts. We give finite sufficient calibration ranges below. An empty list of tables is allowed.

The input is an existential conjunction in this language. We also consider prenex conjunctions with arbitrary blocks of scalar and vector moves.

## The invariant

Take the disjunction of the following three finite obstructions. Call its value $a$.

1. **Scalar.** A polynomial has nonzero additive defect $p(x+y)-p(x)-p(y)+p(0)$.
2. **Interaction.** A tensor has a disconnected nonempty restriction to a product of index subsets, using one-coordinate adjacency, or some shared type fails the neighborhood refinement test below.
3. **Measurement.** Some table has a nonzero cycle sum on its binary shift graph.

For an index $i$ of a type, let $N(i)$ be its set of contexts. A context names a tensor, a particular occurrence of the type and a tuple of indices in every other slot giving a supported completion with $i$. Refinement requires that for every $c\in N(i)\cap N(j)$ some index $k$ satisfies

$$
c\in N(k)\subseteq N(i)\cap N(j).
$$

The test uses the union of **tagged** contexts across the entire signature.

**Theorem.** The following statements are equivalent for every signature above.

* $a=1$.
* The graph of natural multiplication is definable on the actual scalar sort by an existential conjunction, without disjunction or negation.
* Every computably enumerable relation on natural tuples is definable by such a conjunction.
* Existential feasibility is undecidable.

In this case existential feasibility is computably enumerable complete. For each $k$ alternating blocks ending existentially it is complete at the corresponding arithmetical level, with unrestricted block sizes. General prefix truth has the degree of true arithmetic. When $a=0$, existential formulas with free **scalar** parameters translate effectively to Presburger arithmetic.

Thus the bit is unchanged under mutual existential-conjunctive translations preserving the scalar sort. Its three tests depend on the presentation. The theorem is a classification of this language, with no claim that all conceivable computational models admit a computable test.

## The zero case

Vanishing scalar defect makes $p-p(0)$ additive on the free natural monoid, hence linear by evaluation on generators. For the measurement test use the graph of binary words of length $w-1$. Each $w$-bit word is an edge from its prefix to its suffix with weight $f$ of that word. Reading a finite support from sufficiently far before to sufficiently far after it gives a closed walk at the zero state. If every cycle sum vanishes all measurements are zero.

For vectors, fix a satisfying assignment. In each variable fill the integer interval hull of every nonempty coordinate. For every pair of originally nonempty indices $i,j$ and each shared context, add the interval hull of the union of the two original entries to one refining index $k$. Make all choices from the original data. This produces a bounded number of intervals per coordinate fixed by the signature. Leave pins unchanged.

Every evaluated set becomes exactly its interval hull, with the hull of the empty set empty. Indeed each new summand can be bounded below and above by old summands at indices replacing it in any context, by neighborhood inclusion. Make the replacements one at a time to realize bounding old sums. Conversely restrict to the box of originally nonempty coordinates. Connect tuples realizing the two extreme sums by a supported path, changing one coordinate at a time. Move individual exponents within their entries as needed. Each change is spanned by an interval at a refining index in that context. For a pin the same interval is already available at every active index. Thus all intervening sums occur. This proof is simultaneous even under reuse of a variable.

The replacement preserves inclusions, endpoints and emptiness. Conversely any bounded interval solution is a finite-set solution. Name interval endpoints and flags. Sumsets of intervals add endpoints, and membership and inclusion of finite unions are Presburger formulas. This proves the uniform translation. Multiplication is impossible in this branch, for example since its diagonal would define the squares, which are not ultimately periodic.

## Scalar activation

A nonlinear polynomial with nonnegative coefficients has a diagonal $q(t)=p(t,\ldots,t)$ of degree $r\ge2$. Its $(r-2)$nd unit difference is a quadratic $Q$. The expression $Q(x+y)-Q(x)-Q(y)+Q(0)$ is $cxy$ with $c$ a positive integer. Equate it to $cz$, expanding differences and moving negative terms across equality. Every evaluation is permitted.

## Interaction activation

A probe at context $w$ reads $V_w=\bigcup_{i:w\in N(i)}X_i$ of a fresh vector by pinning complementary basis indices to $\{0\}$. We realize $H\subseteq F\cup G$ for arbitrary scalar sets, which also defines union by adding the reverse inclusions.

In a disconnected box take a closest pair of tuples from different components. The spanned box contains only those two supported tuples, since a proper hybrid would be closer to an endpoint in another component. Distance is at least two. Pick one differing slot with endpoint indices $i,j$ and complementary tuples $u,v$. Require the probes at $u,v$ equal to $F,G$ and the other probes in the complementary box empty. Pinning that whole complementary box reads their union. Conversely place $F,G$ at $i,j$ and nothing elsewhere.

If refinement fails at $i,j,c$, force probes outside $N(i)\cup N(j)$ empty, probes exclusive to $i$ contained in $F$, and probes exclusive to $j$ contained in $G$. Require $H\subseteq V_c$. Each nonempty coordinate seen at $c$ contributes to an exclusive probe, since its neighborhood lies inside the union and cannot refine the intersection. Thus $V_c\subseteq F\cup G$. Conversely placing $F,G$ at $i,j$ works. Different probes may come from different tensors.

Now implement the progression method of [Ganz, Lemma 12.6](https://hexagonmath.org/pdf/2612.00860v1#page=166). A positive step $s$ and endpoint $b$ give the exact progression $P$ by

$$
\{0\}\subseteq P,\quad P+\{s\}\subseteq P\cup\{b+s\},\quad P\subseteq\{0\}\cup(P+\{s\}).
$$

The maximum is $b$ and each positive entry descends to zero. Choose $a\ge x,y,z,1$ and $m>2a$. Take a progression $Q$ of step $m$ ending at a free scalar $b$. Require progressions of steps $m+1,m+y$ ending at $b+x,b+z$ respectively, both contained in $Q+[0,a]$. For step $m+d$, the $j$th residue is $jd\le a$ by induction. Before reduction the next residue is at most $2a<m$, and membership bounds it by $a$. The endpoint quotients thus give $b=xm$ and $z=xy$. Conversely choose $b=xm$ when $z=xy$. No product is used in the constraints.

## Measurement activation

The shift graph is strongly connected. If some cycle has nonzero weight there is a nonzero closed walk at the zero state. Join zero to a simple nonzero cycle and back by shortest paths, trying the detour both with and without that cycle. At least one weight is nonzero. Reading the appended bits followed by zeros gives a finite mask $C$ with $L_f(C)=c\ne0$. A walk of length at most $3\cdot 2^{w-1}$ suffices. Equivalently the zero case consists exactly of edge weights equal to differences of a vertex potential, by path independence from zero.

Choose $d>\max C+w$. No window meets two translated copies of $C$, so

$$
L_f(dS+C)=c|S|.
$$

This is an exact cardinality readout by a linear equation with fixed coefficient. It suffices to allow masks in $[0,3\cdot2^{w-1}]$ and the single spacing $3\cdot2^{w-1}+w+1$. The test says nothing about restricting the instrument to a different, uncalibrated mask.

There is also an intrinsic additive-defect test on the original uncalibrated functional. If $L_f(A+B)=L_f(A)+L_f(B)$ for all nonempty supports, its singleton value is zero by taking $A=B=\{0\}$ and using translation invariance. For any nonempty $C$ take $A=\{0,d\}$ with $d$ large. Then $L_f(A)=0$ while $L_f(A+C)=2L_f(C)$ by separation, forcing $L_f(C)=0$. Thus measurement activation is exactly a nonzero Minkowski additive defect for this class of functionals.

To impose $z=xy$, set $t=x+2$. Choose a finite set $S$ of size $y+1$ with minimum zero and maximum $b=z+2y$. Require

$$
|S+[0,t-1]|=b+t,\qquad |S+[0,t-2]|+y+1=b+t.
$$

For the $y$ consecutive gaps $g_i$ of $S$, the coverage of width $u\ge1$ is $u+\sum_i\min(g_i,u)$, by adding the translated intervals from left to right. The first equation forces every gap at most $t$. Subtraction of the second coverage from the first gives one plus the number of gaps at least $t$, so every gap is exactly $t$. Hence $b=yt$, giving $z=xy$. Conversely use the progression of step $t$ with $y$ gaps. This includes $y=0$.

## Consequences and verification

With multiplication available, the Davis–Putnam–Robinson–Matiyasevich theorem supplies every computably enumerable relation. For quantified hardness take a complete predicate with the indicated prefix and recursive terminal relation. Keep its scalar moves, folding terminal witnesses into the last existential block. Effective coding of all finite sets gives the matching upper bounds. Prenex arithmetic sentences can be given a final existential block, proving the unrestricted degree.

The Lean theorem below checks the natural-number implication for the list of gaps after using the coverage formula. It does not formalize the passage from sets to gaps or the full classification.

```lean
import Std

theorem tileProduct (g : List Nat) (t : Nat) (ht : 0 < t)
    (full : (g.map (fun n => min n t)).sum = g.sum)
    (drop : (g.map (fun n => min n (t-1))).sum + g.length = g.sum) :
    g.sum = g.length * t := by
  have eqs : ∀ l : List Nat,
      (l.map (fun n => min n t)).sum ≤ l.sum ∧
      (l.map (fun n => min n t)).sum ≤
      (l.map (fun n => min n (t-1))).sum + l.length := by
    intro l
    induction l with
    | nil => simp
    | cons a l ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega
  induction g with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons] at full drop ⊢
    have hs := eqs l
    have ha : a = t := by omega
    have h := ih (by omega) (by omega)
    rw [Nat.add_mul, Nat.one_mul]
    omega
```
