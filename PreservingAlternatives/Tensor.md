# When a tensor can preserve independent alternatives

Fix a Boolean tensor of order $r\ge2$ with finite support $R\subseteq I_1\times\cdots\times I_r$. Each slot takes a vector of finite subsets of $\mathbb N$. Its output is

$$
T(X^1,\ldots,X^r)=\bigcup_{i\in R}(X^1_{i_1}+\cdots+X^r_{i_r})
$$

with sumset addition. A vector variable belongs to one slot and may be used repeatedly across tests. A pin in a slot equals a common singleton $\{n\}$ on a specified subset of its indices and the empty set elsewhere. Instances are existential conjunctions comparing two outputs by inclusion, with equality as two inclusions. No union outside the tensor is supplied.

Only empty and single-index pins are essential. To simulate a pin with several active indices, give it a fresh vector. For every complementary basis tuple prescribe its output against the vector as the empty set or the common singleton according to the desired mask. Such constants are available using a supported tuple, or the tensor is zero. Agreement on all probes implies agreement against all other arguments by distributivity. For several simulated pins substitute them one at a time.

## Classification

Join two supported tuples if they differ in just one coordinate. For a slot and an index $i$ let $N(i)$ be the set of tuples of the other indices completing $i$ to a supported tuple. Apply these finite tests.

1. Inside every product of subsets of the index sets, the supported tuples are connected whenever nonempty.
2. In every slot, for every $i,j$ and $c\in N(i)\cap N(j)$, there is an index $k$ with
   $$c\in N(k)\subseteq N(i)\cap N(j).$$

**Theorem.** If both tests pass, feasibility is decidable by Presburger arithmetic. If either fails, feasibility is computably enumerable complete, already with pins using just exponents zero and one. In the latter case arbitrary alternating blocks of vector moves ending existentially attain the matching arithmetical levels, and unrestricted prefixes have the degree of true arithmetic. The positive decision result concerns existential instances.

The first test only needs subboxes with at most two indices in each slot, by the minimal-pair argument below. The second can equally be checked by intersecting all neighborhoods containing each fixed context. Pairwise refinement on a finite family produces a least one.

### Why both tests matter

The matrices with rows $11,10$ and $10,01$ both have rational rank two, hence identical two-site logarithmic cut price. The first passes both tests. The second fails connectivity. For matrices the criterion is precisely nesting of row neighborhoods, equivalently absence of an induced matching of size two. Indeed nested rows stay nested under restriction and connect all nonempty rows through a largest one. Two incomparable rows exhibit the forbidden matching, and column nesting follows by the same forbidden pattern.

The binary cube with $000,111$ removed passes the first test. Its full graph is a six-cycle, its square faces are three-vertex paths and smaller boxes are immediate. In the first slot the two neighborhoods overlap at $01,10$ but neither refines the intersection. It fails the second test.

## Why intervals suffice

Write $[A]$ for the integer interval from the minimum to the maximum of a finite nonempty set, with $[\varnothing]=\varnothing$. Start from a solution. In each variable vector retain every original set, filling its own interval. For every pair $i,j$ of nonempty coordinates and every shared context $c$, choose a witness $k$ from test 2 and add $[X_i\cup X_j]$ to coordinate $k$. Use the original vector throughout and leave pins unchanged. The number of intervals per coordinate is bounded in terms of the fixed tensor alone.

Each output becomes exactly its old interval hull. For the upper inclusion, take a contributing tuple in the new evaluation. Each new summand lies between old extrema from one or two indices. At a changed index $k$ either source index can replace it in any supported context since $N(k)$ is contained in both source neighborhoods. Make replacements one slot at a time to realize an old sum below the chosen sum and one above it. This also rules out new contributions to empty outputs.

For the reverse inclusion, restrict to the box of originally nonempty coordinates in the arguments. Connect choices realizing the minimum and maximum by changing one slot at a time. Test 1 supplies a path of index tuples and the exponents can be changed individually at fixed indices. When one slot changes, test 2 fills every intervening sum in the same context. A pin changing index keeps its exponent unchanged. The union along the path contains the full interval. This works simultaneously in all tests, so each inclusion still holds.

Conversely any solution by bounded unions of intervals is an actual finite-set solution. Guess empty flags and endpoint variables. Sums of integer intervals are intervals with summed endpoints, and inclusion of finite unions is a Presburger formula, for example by quantifying a test integer. This proves decidability and covers the zero tensor.

## Scalar variables and products

Suppose $R$ is nonempty. Pin all but two slots to basis vectors along a supported tuple, obtaining a nonzero Boolean matrix. In this slice pick a row of minimum positive neighborhood size with neighborhood $J$. In a variable left vector $X$ force the output at every column outside $J$ empty by basis probes. Every contributing nonempty row now has neighborhood exactly $J$ by minimality. Thus the output against a right vector $Y$ is $U+V$, where $U$ is the union of contributing row sets and $V$ the union of the sets in $J$ on the right. Read $U$ by any column in $J$ and $V$ by the chosen row. Both range freely and independently. Equality to these reads allows arbitrary scalar copies and product equations. Empty and singleton constants are outputs of pins. A scalar variable used elsewhere can always be represented by an unconstrained vector probed at a fixed complementary basis tuple with at least one supported completion.

It remains to define $H\subseteq F\cup G$ on scalar outputs. The reverse inclusions needed for equality are already available.

## Failure of connectivity

Inside a disconnected box choose two supported tuples in different components minimizing their Hamming distance. This distance is at least two. In the smaller box spanned by them no other supported tuple exists. A proper hybrid in the first component would be closer to the second endpoint, and any other hybrid would be closer to the first.

Choose a differing slot with endpoint indices $i,j$ and complementary endpoint tuples $u,v$. Let $B$ be the complementary box. For a fresh vector $X$ in that slot, a probe at $w$ gives $V_w=\bigcup_{k:w\in N(k)}X_k$. Require $V_u=F$, $V_v=G$ and all other probes in $B$ empty. The pin for the entire complementary box reads exactly the union. Conversely put $F,G$ in rows $i,j$ and leave the others empty. The absence of hybrids guarantees the required probes.

## Failure of neighborhood refinement

Take the failing $i,j,c$. Require $V_w$ empty outside $N(i)\cup N(j)$, contained in $F$ on $N(i)\setminus N(j)$ and contained in $G$ on $N(j)\setminus N(i)$. Require $H\subseteq V_c$. Every nonempty coordinate contributing to $V_c$ has its neighborhood inside the union, yet cannot lie entirely in the intersection by failure of test 2. Hence it contributes to an exclusive probe and is contained in $F$ or $G$. Conversely putting $F,G$ in rows $i,j$ realizes $V_c=F\cup G$ and all these restrictions.

## Complexity transfer

These constructions implement equations on finite subsets with union and sumset, by introducing scalar outputs for individual operations. [Arithmetic on supports](Arithmetic.md) gives hardness. For quantified inputs use the unconstrained scalar probe described above, surjective on all finite sets. Put all copy variables and witnesses in the last existential block. The upper bounds follow from effective coding of finite sets. This differs from prescribing isolated constant values of the tensor, where arbitrary comparisons of outputs are unavailable.

## The first hard grouped power

A positive power takes independent copies of the support and groups all indices in the same slot. The new vector at each slot can depend on its whole tuple of indices. The least positive power with enumerable completeness is

| Support | First hard power |
|---|---|
| Fails either test | 1 |
| Passes both and is nonrectangular | 2 |
| Cartesian product of its coordinate projections, including the empty case | Never |

Indeed rectangularity persists under powers and gives both tests. A connected nonrectangular support contains three corners of a two-coordinate square with the fourth absent. Otherwise every successive pair of changes in different slots on a supported path can be interchanged by filling the fourth corner. Reordering any path from one tuple to another puts changes of a chosen subset of slots first. This realizes every hybrid, giving rectangularity by repeated mixing. Thus a nonrectangular support passing both tests has a two-slot restriction equal to a triangle.

Label the triangle by bits so only $11$ is missing. In its grouped square allow each active slot the two joint indices $01,10$, freezing the other slots at the corresponding context. Only opposite choices survive. They differ at two sites, so connectivity fails. In contrast, taking a product on disjoint slots preserves the two tests: box restrictions are Cartesian products of graphs with one-factor moves, and neighborhoods just acquire a common extra factor.

## An exact cycle criterion for networks of pairings

Take any finite loopless multigraph with at least one edge. Put a nonempty Boolean matrix on each edge, with a separate index at each endpoint. At a vertex group all incident indices, including parallel edges. The network tensor supports a tuple precisely when every edge accepts its two indices. Vertex vectors may use arbitrary joint indices. Delete rectangular edges for purposes of the cycle test, retaining their coordinates in the model.

**Network theorem.** The existential problem is decidable exactly when every matrix has nested row neighborhoods and the remaining multigraph is a forest. Otherwise it is computably enumerable complete, with the hierarchy transfer above. Empty edge support makes the entire tensor zero.

An edge with incomparable rows already contains a disconnected matching. Freeze every other edge at any allowed pair. If all matrices have nested rows, every nonrectangular one contains a triangle: take two nonempty distinct nested rows, a common column and a column belonging only to the larger. On a cycle orient the edges consistently, label each chosen triangle by its forbidden pair $11$, and at each vertex restrict the two incident cycle bits to $(1,0)$ or $(0,1)$ in incoming, outgoing order. Each vertex points one 1 at an edge. No edge can receive two, so every edge receives exactly one. There are precisely two consistent orientations, differing at every vertex. This includes the length-two cycle of parallel edges. All unused indices can be fixed independently. Thus test 1 fails.

For the converse, test 2 holds even with cycles. In a shared context, at each incident edge choose the narrower of the two endpoint neighborhoods and take these indices jointly. Nesting holds on both sides because a failure on either side gives an induced matching. The assembled index still accepts the context and refines both neighborhoods.

For test 1 allow any lists of joint indices at the vertices and assume a solution exists. Rectangular edges impose only unary filters on these lists. In the remaining forest remove a leaf, filtering its neighbor's list to indices admitting at least one leaf extension. Inductively the projected solutions are connected by single-vertex changes. Lift any such path. Before a change of the neighbor, the old and new sets of compatible leaf choices are nonempty and nested, even after restricting to the leaf list. Change the leaf to a common choice first and then change the neighbor. At the end set the leaf to its desired value. Isolated vertices are free after filtering. This proves connectivity for every box.

For example a path of any length made of copies of the same three-entry triangle is decidable. Closing the path into a cycle makes it universal. The transition depends on grouping at vertices and on the observation language.

### How many interactions must be removed?

Delete whole edge factors and their index coordinates, leaving vertices in place. Let $b$ count the edges with incomparable rows. Let $G$ consist of just the nonrectangular edges with nested rows, on the original vertex set. The minimum number of deletions restoring decidability is

$$
b+|E(G)|-|V(G)|+\#\text{components}(G).
$$

Every bad edge must disappear, since the other factors can be frozen. Of the remaining interacting edges exactly a maximum spanning forest can be retained, and all rectangular factors can stay. In particular for a fixed nonrectangular nested matrix on every edge, the minimum is the ordinary cycle rank. A single cycle of arbitrarily large length already suffices for universality, with maximum degree two.

### Observation threshold and Manin systems

Keep the same tensor but compare outputs only against explicit finite constants, in either direction. Existential feasibility is now decidable for every support. Truncate all variable entries to the interval from zero through the largest target exponent, using zero as cutoff if all targets are empty. Outputs can only shrink, and no required target value is lost because all exponents are nonnegative. Finite exhaustive search suffices. This is a different operation from retaining the largest $k$ values.

Hence on each hard support there is an exact threshold between one evaluated cell versus a constant and allowing comparisons of two evaluated cells in addition. For the latter, constants needed in the reduction are just pinned outputs. This parallels the change from one pairing to two terms in [Ganz's result on Manin systems](https://hexagonmath.org/pdf/2612.00484v2#page=2). Here the relation is inclusion on finite supports, without subtraction of pairing values.

## Checked fragment

The following Lean theorem proves the disconnected-box union construction for arbitrary predicates. The index type of the complementary tuple is $J$, the box predicate is $B$ and $D$ is the type of alternatives. The proof uses only the indicated restrictions on the two endpoint rows. For finite input supports its displayed witness has finite coordinates. The combinatorial and complexity results above are informal.

```lean
import Std

theorem tensorExtraction {I J D : Type} (T : I → J → Prop) (B : J → Prop)
    (i j : I) (u v : J) (hu : B u) (hv : B v) (ne : u ≠ v)
    (hi : ∀ w, B w → (T i w ↔ w = u))
    (hj : ∀ w, B w → (T j w ↔ w = v))
    (F G H : D → Prop) :
    (∀ d, H d ↔ F d ∨ G d) ↔
    ∃ X : I → D → Prop,
      (∀ d, (∃ k, T k u ∧ X k d) ↔ F d) ∧
      (∀ d, (∃ k, T k v ∧ X k d) ↔ G d) ∧
      (∀ w, B w → w ≠ u → w ≠ v → ∀ d k, T k w → ¬ X k d) ∧
      (∀ d, (∃ w k, B w ∧ T k w ∧ X k d) ↔ H d) := by
  have a := (hi u hu).mpr rfl
  have b := (hj v hv).mpr rfl
  constructor
  · intro eq
    refine ⟨fun k d => (k = i ∧ F d) ∨ (k = j ∧ G d), ?_, ?_, ?_, ?_⟩
    · intro d
      constructor
      · rintro ⟨k,hk,h⟩
        grind
      · exact fun h => ⟨i,a,Or.inl ⟨rfl,h⟩⟩
    · intro d
      constructor
      · rintro ⟨k,hk,h⟩
        grind
      · exact fun h => ⟨j,b,Or.inr ⟨rfl,h⟩⟩
    · grind
    · intro d
      constructor
      · rintro ⟨w,k,_,_,h⟩
        exact (eq d).mpr (h.imp And.right And.right)
      · intro h
        rcases (eq d).mp h with f | g
        · exact ⟨u,i,hu,a,Or.inl ⟨rfl,f⟩⟩
        · exact ⟨v,j,hv,b,Or.inr ⟨rfl,g⟩⟩
  · rintro ⟨X,f,g,z,h⟩ d
    constructor
    · intro hd
      obtain ⟨w,k,hw,t,x⟩ := (h d).mpr hd
      by_cases l : w = u
      · subst w
        exact Or.inl ((f d).mp ⟨k,t,x⟩)
      by_cases r : w = v
      · subst w
        exact Or.inr ((g d).mp ⟨k,t,x⟩)
      exact False.elim (z w hw l r d k t x)
    · rintro (a' | b')
      · obtain ⟨k,t,x⟩ := (f d).mpr a'
        exact (h d).mp ⟨u,k,hu,t,x⟩
      · obtain ⟨k,t,x⟩ := (g d).mpr b'
        exact (h d).mp ⟨v,k,hv,t,x⟩
```
