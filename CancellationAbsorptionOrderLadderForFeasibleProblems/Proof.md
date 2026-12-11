# Proofs for the feasible ladder

Informal, not independently audited.

## 0. Conventions and the two cited dichotomies

A **template** is a finite domain D with a finite set Γ of relations. CSP(Γ) asks whether a conjunction of atoms from Γ (variables may be reused freely) is satisfiable; #CSP(Γ) asks for the number of satisfying assignments. A **format** over an infinite structure has, for each box size N, a box template Γ_N (the atomic relations restricted to the box); "boxed decision / counting" means CSP(Γ_N) / #CSP(Γ_N).

A binary relation B ⊆ X × Y is **rectangular** if (a, c), (a, d), (b, d) ∈ B imply (b, c) ∈ B. Γ is **strongly rectangular** if every pp-definable relation of arity r, viewed as a binary relation on D^k × D^{r−k} for any 1 ≤ k < r, is rectangular.

**Cited (opened).** Dyer–Richerby, arXiv 1003.3879:
- Lemma 5: Γ is strongly rectangular iff it has a Mal'tsev polymorphism.
- Lemma 24 (Bulatov–Dalmau): if Γ is not strongly rectangular then #CSP(Γ) is #P-complete. The proof uses a relation B ∈ Γ that is not rectangular on D^k × D^{r−k}, and for a connected bipartite graph G = (V₁ ∪ V₂, E) the two instances "B(x_i, x_j) for ij ∈ E, i ∈ V₁" and the same with the roles of V₁, V₂ swapped; the sum of their counts is the number of homomorphisms G → G_B, which is #P-complete by Dyer–Greenhill because G_B has a component that is not a complete bipartite graph.
- Theorem 28: #CSP(Γ) is in FP if Γ is strongly balanced and #P-complete otherwise.

**Cited (by name).** Bulatov; Zhuk (arXiv 1703.03021, 1704.01914): CSP(Γ) is in P if Γ has a Taylor (equivalently, weak near-unanimity / Siggers) polymorphism, and NP-complete otherwise. Schaefer: a set S of Boolean relations gives a polynomial CSP iff S is 0-valid, 1-valid, Horn, dual Horn, bijunctive or affine; otherwise NP-complete. Creignou–Hermann: Boolean #CSP is in FP iff every relation is affine; otherwise #P-complete.

**Lemma 0.1.** If one relation R ∈ Γ is not rectangular on D^k × D^{r−k}, then #CSP({R}) is #P-complete, already on instances of the form "R(x̄_i, x̄_j) for the edges ij of a bipartite graph", where the x̄_i are disjoint k-tuples of variables on one side and (r − k)-tuples on the other.

*Proof.* This is the proof of Lemma 24 with Γ = {R}. ∎

## 1. The counting Clifford law

Let M be a finite commutative monoid written additively with identity 0. LIN(M) and LIN₀₁(M) are as in CliffordLawForLinearMonoidEquations (two-sided systems Σ a_ij x_j + c_i = Σ b_ij x_j + d_i, coefficients in ℕ in binary, constants in M; one-sided 0/1 systems Σ_{j∈S_i} x_j = d_i). #LIN(M) counts solutions in M^n.

**Lemma 1.1.** If M is not a group, M has an idempotent e ≠ 0.

*Proof.* Take a non-invertible a. In the finite cyclic subsemigroup {a, 2a, …} some ka (k ≥ 1) is idempotent. If ka had an inverse b, then a + ((k − 1)a + b) = 0 and a would be invertible. So e = ka is idempotent and not invertible, in particular e ≠ 0. ∎

**Theorem 1.**
(a) If M is a (finite abelian) group, #LIN(M) is in FP.
(b) If M is not a group, #LIN₀₁(M) is #P-complete, already for systems whose equations all have the form x_i + x_j = e with e a fixed nonzero idempotent and the pattern a bipartite graph.
(c) If M is not a group, there is a parsimonious reduction from counting independent sets in graphs to #LIN(M).
(d) (Klíma–Tesson–Thérien; CliffordLawForLinearMonoidEquations.) LIN(M) is in P if M is Clifford and NP-complete otherwise.
Hence the Clifford monoids that are not groups have decision in P and counting #P-complete.

*Proof.* (a) In a group every equation can be rewritten as Σ_j (a_ij − b_ij) x_j = d_i − c_i. Fix a decomposition M ≅ ⊕_k ℤ/m_k (M is fixed, so this is a constant). Coordinates separate, and the count is the product of the counts of the systems A x ≡ t (mod m) for m = m_k, with A the integer matrix (a_ij − b_ij). Compute a Smith form A = U D V with U, V unimodular (Kannan–Bachem, polynomial time). Since V permutes (ℤ/m)^n, the count equals the number of y with D y ≡ s := U^{−1} t (mod m). With diagonal entries d_1, …, d_r ≠ 0, this is

  m^{n − r} · Π_{i ≤ r} [gcd(d_i, m) | s_i] · gcd(d_i, m) · Π_{i > r} [m | s_i],

computable in polynomial time.

(b) By Lemma 1.1 fix a nonzero idempotent e. R_e = {(x, y) ∈ M² : x + y = e} is not rectangular: (e, 0), (e, e), (0, e) ∈ R_e (since e + e = e), while (0, 0) ∉ R_e. Lemma 0.1 applies, and its instances are LIN₀₁ systems with equations x_i + x_j = e.

(c) Order the idempotents by f ≤ g iff f + g = f; this is a finite semilattice with top 0. Choose e maximal among the nonzero idempotents. Then D := {x : x + x = x, x + e = e} = {0, e}: such an x is an idempotent with e ≤ x, so x = e or x = 0 by maximality. On D, x + y = e fails exactly at (0, 0). For a graph G = (V, E) take the two-sided system

  x_v + x_v = x_v, x_v + e = e (v ∈ V); x_u + x_v = e (uv ∈ E).

Its solutions correspond bijectively to the independent sets {v : x_v = 0} of G. Counting independent sets is #P-complete (Provan–Ball; Valiant).

(d) Cited. ∎

**Examples.** Finite semilattices; groups with a zero adjoined; the multiplicative monoid (ℤ/n, ·) for squarefree n ≥ 2 (Clifford by CliffordLawForLinearMonoidEquations, never a group since 0 is not invertible); the multiplicative monoid of any finite field.

## 2. Ring shadows

**Theorem 2.**
(a) For every finite ring R with 1 ≠ 0, counting solutions of systems x_i y_j = 0 (one product per equation, homogeneous, bipartite pattern) is #P-complete; every such system is solvable.
(b) For a fixed finite field F_q, systems of one-product equations x_i x_j = c_ij (any pattern, i = j allowed) are decided in polynomial time.
(c) Over F₂, systems of two-product equations x y + z w = c are NP-complete.

*Proof.* (a) P₀ = {(x, y) : xy = 0} is not rectangular: (0, 1), (0, 0), (1, 0) ∈ P₀ and (1, 1) ∉ P₀. Apply Lemma 0.1. The all-zero assignment solves every instance.

(b) Let E≠ be the equations with c ≠ 0 and E₀ those with c = 0. In a field, every variable of an E≠ equation is nonzero; let F be the set of these variables. An equation x_i x_i = 0 forces x_i = 0. The system is unsolvable if some E₀ equation has all its variables in F. Otherwise set every variable outside F to 0; this satisfies all of E₀. On each connected component of the graph of E≠, try each of the q − 1 nonzero values for a root, propagate x_j = c_ij / x_i along a spanning tree and check every equation of the component. Each step is polynomial and q is fixed. Correctness: E≠ only involves F, and a solution restricted to a component is determined by its root value.

(c) S = {(x, y, z, w) ∈ F₂⁴ : xy + zw = 1} is not 0-valid (0000 ∉ S), not 1-valid (1111 ∉ S), not Horn ((1100) ∧ (0011) = 0000 ∉ S), not dual Horn ((1100) ∨ (0011) = 1111 ∉ S), not affine ((1100) ⊕ (0011) ⊕ (1011) = (0100) ∉ S, while (1011) ∈ S), and not bijunctive (the coordinatewise majority of (1100), (0111), (1011), all in S, is 1111 ∉ S). By Schaefer, CSP({S}) is NP-complete; membership in NP is clear. ∎

So in every ring shadow the one-product (two-port) gate is decision-tame but counting-hard, and one more product per row (an additive three-port gate) is decision-hard.

## 3. A box creates order

**Theorem 3.** Let a format pp-define the graph of + on a read-out containing ℤ·1 inside a torsion-free cancellative monoid, with constants 0, 1 and N available. Then for every N ≥ 1 the box templates on [0, N] and on [−N, N] pp-define the 1-in-3 relation on {0, 1}, with all auxiliary variables determined by the main ones. Boxed decision is NP-complete and boxed counting is #P-complete under parsimonious reductions.

*Proof.* Box [0, N]: x ∈ {0, 1} iff ∃ y ∈ [0, N] with x + y = 1, and then y = 1 − x is determined. 1-in-3(x, y, z) iff ∃ s: x + y = s, s + z = 1, with x, y, z ∈ {0, 1}; s is determined. Box [−N, N]: first x ∈ [0, N] iff ∃ z ∈ [−N, N] with x + z = N (z = N − x is determined, and N − x ∈ [−N, N] forces x ∈ [0, 2N]); then proceed as before. 1-in-3 SAT is NP-complete (Schaefer) and #1-in-3 SAT is #P-complete (Creignou–Hermann: the relation is not affine). Every reduction above is parsimonious. ∎

Remark. Unboxed, linear systems over ℤ are in P (Kannan–Bachem). So the box alone, by adding O, moves the problem from the C rung to the NP rung; no interaction is needed. This is the exact reason why the box threshold of the feasible shadow sits strictly below the undecidability threshold (FeasibleShadowOfUndecidabilityThresholds, Theorem 5).

## 4. Absorption plus cancellation on a discrete chain creates order

**Theorem 4.** In (ℤ; +, max, 0, 1) the set ℕ and the set {0, 1} are pp-definable without auxiliary variables, and so is 1-in-3 with determined auxiliaries. Hence the ∃-problem is NP-hard and its bounded counting #P-hard.

*Proof.* x ≥ 0 iff max(x, 0) = x. x ∈ {0, 1} iff max(x, 0) = x and max(x, 1) = 1. 1-in-3 as in Theorem 3. ∎

NP membership and the comparison with (ℤ; +) ∈ P and (ℤ; max, x ↦ x + c) ≡_p MPG are Theorem 3 of MeanPayoffGamesAndTheOperationLaws. The law's reading: A (max) and C (translations, +) are each tame; on an infinite discrete chain their combination pp-defines the positive cone, which is O.

## 5. The descent and the separation table

Ingredients act on the rungs as follows.

| Ingredient | counting | boxed decision | unboxed decision |
|---|---|---|---|
| C only (abelian cosets) | FP (Theorem 1(a); Dyer–Richerby Thm 28 in general) | P | P / decidable (Smith form) |
| A only (semilattice polymorphism) | #P-complete possible (Theorem 1(b) for ({0, e}, +)) | P (Jeavons–Cohen–Gyssens; Taylor) | decidable on finite shadows |
| C glued to A (Clifford) | #P-complete unless A trivial (Theorem 1) | P (Theorem 1(d)) | P for f.g. Clifford (CliffordLawForLinearMonoidEquations) |
| O (weight one, box, definite place) | #P-complete | NP-complete (Theorem 3) | NP-complete or harder |
| C + I on an infinite f.g. read-out | #P-complete in boxes | NP-complete in boxes | Σ⁰₁-complete (Manin 7.2; InterfaceDegreeLawForCombinedOperationTheories) |

**Separation of adjacent rungs.**
- FP vs P: Clifford non-groups (Theorem 1), ring one-product systems (Theorem 2(a)(b)).
- P vs NP-complete: boxed linear systems over ℤ (Theorem 3 vs Kannan–Bachem); one- vs two-product systems over F₂ (Theorem 2(b)(c)).
- decidable vs Σ⁰₁: unboxed degree 1 vs degree 2 (interface degree law), with both boxed versions NP-complete.

**Why the boxed rungs cannot see I.** In any box, a pp-definable + together with 0, 1 already gives O (Theorem 3); with O present the boxed problem is NP-complete whether or not a product gate exists. Conversely a product gate without + is only A-type in a box (xy = 0 is the zero absorbing everything), giving P decision (Theorem 2(b)) and #P counting (Theorem 2(a)). So I contributes to the unboxed rung only, and the boxed rungs are determined by the clone (Taylor, Mal'tsev). This is the precise form of "polymorphisms see complexity, not decidability".

## 6. The average rung (conjecture with evidence)

**Conjecture AC.** For natural samplable distributions on the formats of this programme, average-case hardness occurs only where C and O meet (short solutions of coset conditions: SIS, LWE, knapsack); families whose worst-case hardness is due to I or to O alone are generically easy.

Evidence, all from the cited packages:
- C + O hard: the B-hash is exactly Ajtai's SIS function for V-surjective B, and collision resistant under worst-case lattice assumptions for every B with zero left radical (SISHashesFromFixedBilinearMaps); planted bilinear maps are one-way only through a reduction to binary knapsack / LWE (PlantedBilinearMapOneWayness).
- I generically easy: integral Hasse principle on a density-one set at wide shapes (GenericDecidabilityOfManinSystemsAtFixedShape); zero–one laws over ℂ (RandomNullstellensatzInstancesAndSmalesSeventeenthProblem).
- O alone generically easy: the definite quadric family is strongly coarsely easy ("always no") although NP-complete (DefiniteQuadricFamiliesOnAverage); Pell families are generically decided by small-prime obstructions (RandomPellTypeEquationsOnAverage).
- Barrier consistent with AC: the NP-hard layer cannot be reduced non-adaptively to the lattice distributions unless coNP ⊆ NP/poly (WorstToAverageBarriersForBoundedBilinearSystems).

What would refute AC: a natural distribution on an O-only family (no coset structure) that is provably as hard as a worst-case problem not known to be in NP ∩ coNP.

## 7. Consequences in other fields

**Corollary 7.1 (binomial schemes over a fixed F_q).** For systems of binomial equations c·x^a = d·x^b over F_q (c, d ∈ F_q, exponent vectors in binary):
(i) existence of an F_q-point is decidable in polynomial time;
(ii) the number of points in the torus (F_q^×)^n is computable in polynomial time;
(iii) the number of F_q-points is #P-complete to compute, already for the monomial equations x_i x_j = 0.

*Proof.* The multiplicative monoid (F_q, ·) is F_q^× with a zero adjoined: a Clifford monoid, and a binomial system is exactly a two-sided linear system over it written multiplicatively. (i) is Theorem 1(d). (ii): on the torus, equations with exactly one of c, d zero have no solution, equations with c = d = 0 are void, and the others become linear congruences modulo q − 1 in discrete logarithms (a fixed table, since q is fixed); count by Theorem 1(a) for the group ℤ/(q − 1). (iii) is Theorem 2(a) with R = F_q. ∎

The points of x_i x_j = 0 are counted by the independence polynomial of the graph at q − 1, so (iii) is folklore in substance; the content of the corollary is the split: decision and torus counting are easy, and the zero pattern carries all the counting difficulty.

**Corollary 7.2 (ground states of monoid-valued constraint models).** Let M be a finite commutative monoid and consider models whose configurations are assignments of elements of M to sites, with hard local constraints that are linear equations over M. On arbitrary interaction graphs, the ground-state degeneracy (number of satisfying configurations) is computable in polynomial time if M is a group and #P-complete otherwise; for Clifford M, existence of a ground state with prescribed boundary values is decidable in polynomial time.

*Proof.* Theorem 1 with boundary values as constants. ∎
