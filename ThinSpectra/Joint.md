# Which distinctions survive approximation?

## 1. Two encodings of exactly the same classification

Suppose $T$ is a complete first-order theory with infinite models in a countable relational language. Write $\mathcal I(T)$ for its countable models up to isomorphism and $D=\{0,1,\ldots,\aleph_0\}$. Assume

* for each finite sublanguage, all countable models of $T$ have isomorphic reducts to that sublanguage.

The bijections may depend on the sublanguage. This hypothesis concerns the entire countable domain in finitely many relations.

**Theorem.** For each sufficiently small $\epsilon>0$ there are two complete theories of real Banach spaces in the pure language, and likewise two complete theories in the language of metric spaces alone, with the following properties.

1. In each theory the separable models up to isometry are indexed exactly by $\mathcal I(T)\times D$. There are Borel maps on presentations in both directions between any two of the four classifications inducing inverse maps on classes. The index is $([M],h)$, with $h$ a residual Hilbert dimension. The existence of elementary embeddings from one entry to another is the same in all four classifications.
2. The spaces are renormings of a separable Hilbert space with norms between the Hilbert norm and $(1+\epsilon)^{1/8}$ times that norm. Their eighth powers are polynomials. The metric models are the closed unit balls with their native distances. These are complete, bounded and uniquely geodesic.
3. Take as pseudodistance $\rho$ either the logarithm of multiplicative Banach–Mazur distance on spaces or the Gromov–Hausdorff correspondence pseudodistance on the balls. In the first encoding $\rho$ vanishes identically. In the second, with absolute constants $0<c<C$,
$$
 c\epsilon\,\mathbf{1}_{M\not\cong N}
 \ \le\ \rho\big(([M],h),([N],k)\big)\
 \le\ C\epsilon\,\mathbf{1}_{M\not\cong N}.
$$

In particular on the Borel stratum $h=0$ in the second encoding every two distinct isometry classes are separated by at least $c\epsilon$. On the entire model class the zero-distance quotient forgets exactly $h$. In both encodings all the spaces are linearly isomorphic and all the balls are bi-Lipschitz equivalent. Exact isometry distinguishes strictly more than these relations.

**Proof.** Apply [the Banach transfer](Metric/Proof.md) and [the metric transfer](Metric/Balls.md) directly to $T$. Their finite-reduct pseudometric vanishes by hypothesis. Then apply the same transfers to the [graph theory](Graphs.md) of $T$, listing its single adjacency relation first, followed by empty unary predicates. The finite-reduct pseudometric is now exactly $\frac12\mathbf{1}_{M\not\cong N}$. The linear bounds in both transfers prove the estimates. This second construction works for **any** $T$ without the finite-reduct hypothesis. Arbitrary countable finitary languages can first be written relationally.

The two-way Borel maps use reconstruction, retain $h$, and re-encode. By §4 of the Banach transfer the existence of an elementary embedding is equivalent to an elementary embedding of the input models together with $h\le k$. The graph construction preserves and reflects existence of such embeddings, by lifting and by interpretation. The ball reconstruction translates formulas in both directions, including on parameters, so the same criterion holds there. The radial maps in the metric transfer give the bi-Lipschitz assertion. No identification of the four automorphism groups is implied. $\square$

### The conditional application

Use the one-sorted theory of [Conant, Freitag, Harrison-Trainor and Terry, §§1 and 7](https://hexagonmath.org/pdf/2612.01919v1), or the variant of [Graphs, §6](Graphs.md). Here and below this application assumes that transfer and the [infinitary example of Ackerman, Freer and Knight](https://arxiv.org/abs/2610.15217). The finite-level matches in the proof of completeness supply the finite-reduct hypothesis. There are exactly $\aleph_1$ countable isomorphism types with no perfect set of pairwise nonisomorphic presentations. We call this last property *thinness*. Exact isometry in all four theories therefore has $\aleph_1$ classes and is thin. For the extra coordinate $h$ simply restrict a hypothetical Cantor antichain to a Cantor subset where $h$ is constant, then take a Cantor subset of continuity of the Borel decoding. The decoded images would give a Cantor antichain.

In the first encoding one can make the bi-Lipschitz constants arbitrarily close to one on every pair of balls, while exact isometry is analytic non-Borel. In the second encoding even the test $\rho<c\epsilon$ is an analytic non-Borel equivalence relation with $\aleph_1$ classes and no perfect antichain. Indeed it is exactly isomorphism of the Borel-decoded $M$'s. Analyticity follows by quantifying over a permutation. Borelness would contradict [Silver's dichotomy](https://pma.caltech.edu/documents/5616/combinatorics20book.pdf#page=43). The same reasoning applies to exact isometry by adding $h$. In particular no Borel measurement separates the zero pairs from the uniformly positive pairs, even with a fixed margin smaller than the gap. The descriptive complexity concerns spaces of presentations. It is compatible with the second zero-distance quotient having a discrete metric topology.

## 2. Any finite number of independently visible scales

**Theorem.** Take $s\ge1$ complete countable theories $T_i$ with infinite models. Add an optional theory $T_*$ with the finite-reduct hypothesis of §1. There are complete Banach and pure metric theories with exact separable isometry parameters
$$
 ([M_1],\ldots,[M_s],[M_*],h)
 \ \in\ \prod_{i=1}^s\mathcal I(T_i)\times\mathcal I(T_*)\times D
$$
with the starred factor omitted if absent. Choose any strictly increasing integers $j_1,\ldots,j_s$ larger than the number of structure sorts. For either pseudodistance of §1 there are absolute $c_0,C_0>0$ such that
$$
 c_0\epsilon d\le\rho\le C_0\epsilon d,\qquad
 d=\max\big(\{2^{-j_i}:M_i\not\cong N_i\}\cup\{0\}\big).
$$
In particular, with $C_0 2^{-j_{i+1}}<c_0 2^{-j_i}$ the test $\rho<c_0\epsilon 2^{-j_i}$ expresses precisely agreement of the first $i$ classes.

**Proof.** Use a disjoint union with unary predicates for the finitely many parts, and no mixed relations. On part $i$ put the graph theory for $T_i$. On the optional last part put $T_*$ directly. This gives a complete theory since every formula splits into a Boolean combination of formulas within individual parts, by distributing quantifiers over the finite partition. Countable presentations can be joined and split Borelly. List the part predicates first, then the separate adjacency predicates at the indicated positions, filling gaps with empty predicates. After the last such position put the starred relations, padding as needed. Each finite reduct of the starred part matches. A graph part left unseen up to a given level is just a countably infinite set in that reduct. After its adjacency appears it matches exactly when the original input models match. Apply both transfers. $\square$

**Thinness of the entire construction.** Finite products of thin isomorphism problems on Borel classes are thin. Indeed suppose a Cantor set of presentations were pairwise inequivalent in the product. Pull back the first isomorphism relation to the Cantor set. It is analytic with the Baire property. If meager, Mycielski's theorem would give a Cantor antichain, impossible after restriction to a Cantor subset of continuity of the first map. Otherwise Kuratowski–Ulam gives a nonmeager section. This section is a single class and is Borel by Scott's theorem and Borel decoding. Restrict to a Cantor subset of it and repeat for the remaining finitely many factors, including $D$. This contradicts pairwise inequivalence. See [Kechris](https://doi.org/10.1007/978-1-4612-4190-4) for the descriptive set theory used here. Countably many independent nontrivial factors would instead admit a Cantor antichain by taking two fixed choices per coordinate.

Consequently, conditionally taking every input to be the cited example, one obtains as many distinct nested non-Borel equivalence relations at separated positive thresholds as desired in **one** theory. Each has $\aleph_1$ classes, by freely varying the prefix, and is thin. With the starred part present, each zero-distance class itself contains $\aleph_1$ exact types and no perfect antichain. The exact relation on any one such fibre is again non-Borel by varying only the starred coordinate. Each fibre is a Borel set, since it fixes finitely many individual isomorphism classes. These conclusions require no continuum hypothesis.

## 3. The same test on surfaces and in arithmetic

Fix the separated levels of §2. Given any two metric presentations and a prefix length $i$, perform the Borel recovery and take the structure consisting of the first $i$ disjoint named graph parts. For the exact isometry test take all parts and record $h$, for instance by an additional disjoint named set of that cardinality. This is a countable structure in a fixed language for each test. Write $A,B$ for the resulting pair.

The following conditions are equivalent, unconditionally for the constructions just given.

* The chosen distance threshold holds, or exact isometry holds if using the exact test.
* $A$ and $B$ are isomorphic.
* The two [surface algebras](Surface/Proof.md) of $A,B$ are isomorphic as ordinary rings. Equivalently their complexifications are isomorphic as complex algebras. Equivalently the associated affine schemes have isomorphic opens containing every point of componentwise codimension at most one.
* For **any fixed** nonzero integral bilinear map on finite free lattices the countable system constructed from this pair by [the arithmetic transfer, §§7–8](Algebra/Proof.md) has an integral solution. All its finite subsystems have integral solutions and the entire system always has a simultaneous profinite solution.
* The compatible space of normalized tensor choices of [§9](Algebra/Proof.md), taking the increasing union over finite cutoffs before the inverse limit over levels, is nonempty.

Indeed, the surface assertion uses full isomorphism recovery and extension across the indicated deletions. For arithmetic, form the closed space of mutually inverse maps preserving the countable diagrams. A countable enumeration of the tests gives the tree of approximations in §8. Pad by finite dead ends and use its closed path space. The arithmetic normalization and the compatible tensor charts both recover that space homeomorphically. The surface ring isomorphisms also recover the same space with pointwise convergence, by the topological automorphism assertion and translation by any one isomorphism when it exists. This describes witnesses between **decoded structures**. General metric isometries may also involve independent signs and orthogonal maps. A positive distance threshold need not single out a particular near-isometry.

Thus even a fixed positive gap in the metric question can coexist with failure of every finite and simultaneous congruence test for detecting a negative answer in the translated system. This uses countably many constraints and infinite-type surfaces. There is no claim of a finite Diophantine decision result or a finite-type moduli realization.

## 4. One ambient space and commuting projections

**Theorem.** If the first-order input to the Banach transfer is thin, there is one separable model $X_0$ in which **every** separable model is an elementary coordinate subspace up to isometry. More precisely, there is a Borel family of commuting norm-one projections $P$ on $X_0$ such that

* every range is an elementary substructure and every separable isometry type occurs,
* every range is also the fixed space of the surjective linear isometry $2P-1$,
* the restrictions to the ambient unit ball are nonexpansive retractions onto elementary metric substructures,
* a projection realizing a given separable presentation can be found Borelly, without requiring invariance under a change of presentation.

Consequently in each of the conditional examples of §§1–2 the full behavior proved there already occurs among fixed spaces of commuting isometric involutions on **one** arbitrarily small renorming of separable Hilbert space. In the separated example there is no Borel test even on the coordinate masks for distinguishing zero from positive distance. This concerns intrinsic isometry of ranges. We make no identification with conjugacy of projections in the ambient group.

**Proof.** The countability argument in [Lemma 1.2 of the Hexagon preprint](https://hexagonmath.org/pdf/2612.01919v1) applies after adding all formula predicates, so there are countably many complete finite-tuple types over the empty set. Here is the argument in this setting. Every such type is realized in a countable model by compactness and downward Löwenheim–Skolem. If there are uncountably many in one arity, the compact metrizable type space contains a Cantor set. Choose a countable realizing model with a marked tuple Borelly for each type, by completing its diagram by Henkin choices. Consistency of each proposed finite addition is a Borel test since a contradiction would have a finite proof from the theory and the type. Restrict to a Cantor subset of continuity. The relation that the first selected model realizes the second type is Borel with countable sections, hence meager by Kuratowski–Ulam. Mycielski's theorem gives a Cantor subset on which distinct parameters are unrelated. Isomorphic models would realize the same types, contradicting thinness. This proof of the countability assertion does not assume the preprints' counterexamples.

It follows that there is a countable model $U$ realizing every type over every finite tuple of its elements. Indeed, over any fixed finite tuple these types inject into the types over the empty set in the corresponding enlarged arity. Realize the countably many requests over each countable stage in a countable elementary extension by compactness with its elementary diagram and downward Löwenheim–Skolem. Take the union of an elementary chain of length $\omega$. Every countable model embeds elementarily in $U$ by matching successively the complete types of initial tuples. Taking the least possible next image gives a Borel embedding procedure, since formula satisfaction on countable structures is Borel and agreement uses only countably many tests.

Use $X_0=X(U,\aleph_0)$ with a fixed orthonormal basis in the complementary Hilbert summand. Range over all $A\preceq U$ and $h\in D$. Keep the root, the element coordinates from $A$, every path over tuples in $A$ and the first $h$ complementary basis vectors, using all of them for $h=\aleph_0$. Let $P$ delete every other coordinate. All such projections commute and have norm one since deleting coordinates only decreases the nonnegative terms of the norm polynomial and the root is retained. All diagonal sign changes preserve the norm. The range is exactly $X(A,h)$ and its inclusion is elementary by [the embedding criterion](Metric/Proof.md). The ball assertion follows by restriction. Conversely every separable model has a decoded $M,h$, and the preceding embedding supplies $A$ Borelly.

The subsets $A$ are a Borel family in $2^U$ by the elementary substructure test with parameters. The map from $(A,h)$ to the coordinate mask is Borel and injective since element and complementary coordinates recover the indices. Thus the image is Borel by Lusin–Souslin, also for projections in the strong operator topology since mask evaluation is continuous there on individual basis vectors and finite sums are dense. In the reverse direction projecting a fixed dense sequence gives a Borel presentation of each range. This proves the assertions about tests on masks by two-way Borel reduction. For §2 the input is the disjoint union theory, thin by the finite product proof. $\square$

The same countability argument for the graph and matroid theories gives, separately, one countable ambient graph and one countable ambient rank-three matroid containing elementary copies of all their countable models. Drawing the latter once over $\mathbf Q$ gives one countable set of rational points whose subconfigurations already realize the full spectrum. Selecting a subconfiguration Borelly from a presentation still does not make the drawing invariant up to projectivity.
