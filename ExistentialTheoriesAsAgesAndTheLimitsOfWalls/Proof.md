# Existential theories as ages, and the limits of walls: proofs

Status: informal, not independently audited.

## 1. Faithful realisability is membership in an age

Let N be a structure in a finite relational language, possibly many-sorted. Its **age** Age(N) is the class of finite structures that embed into N as induced substructures, with equality respected.

**Proposition 1.1.** For an incidence geometry G = (points, lines, I), a scheme is faithfully realisable in G iff it lies in Age(G).

*Proof.* A faithful realisation is injective on each sort. It satisfies x_p I y_ℓ ⟺ (p, ℓ) ∈ I, so it preserves both incidence and non-incidence. That is exactly an embedding of the scheme as an induced substructure. ∎

So the conjecture "Real_{≤d}(G(M)) ≡ Th_∃(M)" is a statement about bounded-degree ages.

Let Th_∃^∧(N) be the set of true sentences ∃x̄ φ in which φ is a *conjunction* of literals (atoms, negated atoms, equalities, inequalities). Let Th_∃(N) allow arbitrary quantifier-free φ.

**Proposition 1.2 (age versus conjunctive theory).**
- (a) Age(N) ≤_m^p Th_∃^∧(N).
- (b) Th_∃^∧(N) ∈ NP^{Age(N)}, by a single query after a guess. In particular Age(N) and Th_∃^∧(N) have the same Turing degree, and they are m-equivalent whenever Age(N) is Σ⁰₁-complete.

*Proof.*
- (a) Send a finite A to ∃ā diag(ā), where diag(ā) is its complete atomic diagram including the inequalities.
- (b) A conjunction of literals is satisfiable in N iff some completion lies in Age(N). A completion is a choice of equality type on the variables, consistent with the literals, together with the truth values of all remaining atoms. Guess it and make one query. Conversely, a disjunction of Σ⁰₁ queries is Σ⁰₁. ∎

**Proposition 1.3 (the conjunctive barrier).**
- (a) If N has at least 2 elements, Th_∃(N) is NP-hard.
- (b) If G is quantifier-free interpretable in M (domain, equality, incidence and their complements quantifier-free definable), then Age(G) ≤_m^p Th_∃^∧(M).
- (c) For a field K, Th_∃⁰(K) ≡_m^p its conjunctive fragment.

*Proof.*
- (a) Reduce from CNF-SAT. Map a formula in Boolean variables b_i to ∃a ∃x̄ φ′, where φ′ replaces b_i by x_i = a and ¬b_i by x_i ≠ a. With two elements available, satisfying assignments correspond.
- (b) Apply Prop. 1.2(a) and translate the diagram through the interpretation. A conjunction translates to a conjunction.
- (c) Put the formula in negation normal form and replace each f ≠ 0 by ∃z (fz = 1). Now every subformula is built from equations by ∧ and ∨. Eliminate disjunctions from the inside out with a selector. If A and B are conjunctions of equations, then

  A ∨ B ⟺ ∃s (s² = s ∧ ⋀_{f∈A} s·f = 0 ∧ ⋀_{g∈B} (1−s)·g = 0).

  Each step adds one variable and keeps the size linear. ∎

So faithful realisability can only ever capture the conjunctive fragment. For an infinite pure set, Th_∃^∧ is decided by union–find, while Th_∃ is NP-complete. Therefore no conjunctive problem is poly-time m-equivalent to Th_∃ there unless P = NP. Fields escape this because xy = 0 is a disjunction gadget. The correct target of the conjecture is Th_∃^∧(M).

## 2. Two universal facts about degree

Let A be a finite structure. The **degree** of an element is the number of positive atoms R(ā) of A, other than equalities, in whose tuple it occurs.

**Theorem 2.1 (degree one is always decidable).** For every N in a finite relational language, Age_{≤1}(N), the members of the age of degree ≤ 1, is decidable. More precisely, it is decidable in linear time from finite data depending on N.

*Proof.*
- A structure of degree ≤ 1 is a disjoint union of components. Each component is an isolated element or a single atom R(ā) on its own elements, with every other atom false. There are finitely many component types τ_1, …, τ_t, because the language is finite and arities are bounded.
- Such a structure is determined up to isomorphism by its multiplicity vector v ∈ ℕ^t.
- The set D = {v : A_v ∈ Age(N)} is downward closed, since deleting components gives an induced substructure.
- By Dickson's lemma, ℕ^t ∖ D is a finite union of cones v_j + ℕ^t. Membership is then a comparison with finitely many vectors. ∎

So d* ≥ 2 for every structure whose age is not decidable. The bound is not uniform: the finite data depend on N.

**Proposition 2.2 (three suffices once a copy gadget exists).** Suppose M has a conjunctive formula κ(x, y) = ∃w̄ ψ(x, y, w̄) that defines equality. Suppose x and y each occur in exactly one atom of ψ, and the witnesses w̄ occur in at most c atoms each. Then Th_∃^∧(M) reduces in polynomial time to its fragment in which every variable occurs in at most max(3, c) atoms. Literals may be counted or not.

*Proof.* Let x occur in m atoms. Replace its occurrences by fresh variables x_1, …, x_m and add κ(x_i, x_{i+1}) for i < m, each with fresh witnesses. Then x_i occurs in its original atom and in at most two gadget atoms. Satisfiability is unchanged, because κ forces x_i = x_{i+1}. ∎

This is the constraint-satisfaction form of degree reduction, in the spirit of Feder (fanout limitations) and Dalmau–Ford (limited occurrences); we cite these by name, not by theorem. It explains the ubiquity of 3: any copy gadget gives 3, and the Desargues package's point-degree 3 is the incidence-geometric copy (relay). Degree 2 (the "edge" or Holant layer) is where structures genuinely differ, as §3 shows.

## 3. A trivial structure with a Σ⁰₁-complete age and wall 2

Let S ⊆ {3, 4, 5, …} be infinite. Let N_S be the graph that is a disjoint union of one cycle C_n for each n ∈ S.

**Theorem 3.1.**
- (a) A finite graph A lies in Age(N_S) iff:
  - A has maximum degree ≤ 2 and no loops;
  - every cycle component of A is some C_n with n ∈ S;
  - distinct cycle components have distinct lengths.
- (b) Consequently S ≤_m Age(N_S) via n ↦ C_n, and Age(N_S) ≤_{ctt}^p S. If S is Σ⁰₁-complete, Age(N_S) ≡_m S is Σ⁰₁-complete.
- (c) Every member of the age has degree ≤ 2, and Age_{≤1}(N_S) is decidable (Thm 2.1; here it is trivial). So d*(N_S) = 2.
- (d) Th(N_S) is strongly minimal and its algebraic closure is trivial: acl(A) = ⋃_{a∈A} acl(a).

*Proof.*
- (a) A cycle of A must be mapped onto a whole cycle of N_S, since it is an induced 2-regular finite subgraph. Path components embed into unused cycles longer than them. There are infinitely many such cycles because S is infinite.
- (b) Read off from (a). The conjunction of finitely many Σ⁰₁ queries is one Σ⁰₁ query, so it m-reduces to a complete S.
- (c) Immediate from (a).
- (d) *Sketch, via Gaifman locality.* Every formula φ(x, ā) is equivalent in N_S, and in every model of Th(N_S), to a Boolean combination of local formulas about the radius-ρ neighbourhoods of x and ā, plus sentences. Models of Th(N_S) are N_S together with copies of the two-way infinite path. Outside a finite set, every element x far from ā has the same radius-ρ neighbourhood type, a path of length 2ρ, because only finitely many elements lie on cycles of length ≤ 2ρ + 1. So φ(x, ā) defines a finite or cofinite set. In every model, acl(a) is the connected component of a: each sphere around a is finite and definable over a. So acl(A) is the union of the components meeting A. ∎

**Consequences.**
1. *Walls below 3 occur.* N_S has wall 2, with Σ⁰₁-complete hardness, and no algebra at all.
2. *The converse fails.* One may ask whether a geometry whose bounded-degree realisability is ∃-complete must interpret a structure. It need not. N_S is a 1-dimensional incidence structure: points and edges, all of degree ≤ 2. Its age is Σ⁰₁-complete. By the standard fact that a trivial strongly minimal theory interprets no infinite group (Zilber; see Pillay, *Geometric Stability Theory*, Ch. 2, cited by name and not by theorem number), it interprets neither an infinite group nor a field.
3. *Uniformity does not rescue the converse.* The reduction n ↦ C_n is correct in every model of Th(N_S), and simultaneously for all S. The hardness is *oracle hardness*: the closure configurations (cycles) are arbitrary, rather than forced by an operation.

## 4. Locally modular structures: nothing to locate

**Theorem 4.1.** Th_∃^∧(ℤ, +, 0, 1) is in P. The same holds for (ℚ, +, (q·)_{q∈ℚ}) and for every finite-dimensional ℚ-vector-space structure. Th_∃ of each of them is NP-complete (Prop. 1.3(a)).

*Proof (ℤ).* A conjunction consists of integer linear equations E and inequations c_i·x ≠ d_i.

- Solve E by Hermite normal form in polynomial time. Either there is no solution, or the solution set is x_0 + Mℤ^r.
- Substituting, each inequation becomes f_i(y) ≠ 0 with f_i affine on ℤ^r. If some f_i is the zero polynomial, the conjunction is unsatisfiable.
- Otherwise ∏ f_i is a nonzero polynomial, so it does not vanish on all of ℤ^r. Hence the conjunction is satisfiable.

The ℚ case is the same with Gaussian elimination. ∎

So in the locally modular case of Zilber's trichotomy, the conjunctive existential theory is polynomial: no realisation problem that reduces to it is hard, and there is no wall. Non-abelian groups behave differently: finite non-abelian groups have NP-complete systems of equations (Goldmann–Russell, cited by name), and free groups have decidable but nontrivial existential theory (Makanin; Razborov). This lies outside the locally modular abelian setting treated here.

## 5. Finite structures: the hardness is in the counting

**Proposition 5.1.**
- (a) For a finite incidence structure G, Age(G) is a finite set. Faithful realisability is decidable in constant time, and no degree is hard.
- (b) For every finite M with |M| ≥ 3, Th_∃^∧(M) is NP-complete, whatever the relations of M are.

*Proof.*
- (a) Faithful realisations are injective, so schemes larger than G are rejected.
- (b) Membership in NP is clear. For hardness, reduce |M|-colourability: send a graph to ⋀_{uv ∈ E} x_u ≠ x_v. ∎

So for finite M the faithful analogue of the Desargues theorem fails outright. The appropriate analogue is homomorphic realisation, i.e. constraint satisfaction, which is classified by the Bulatov–Zhuk dichotomy (cited by name). Even the pure 3-element set has a wall, measured in occurrences of ≠:

**Proposition 5.2 (wall of the pure 3-set).** Consider conjunctions of inequalities x ≠ y over a 3-element set, in which every variable occurs in ≤ Δ inequalities.

- For Δ ≤ 3 they are decidable in polynomial time.
- For Δ ≤ 5 they are NP-complete.

The literature value is that Δ = 4 is already NP-complete (Garey–Johnson–Stockmeyer 1976, cited by name, not re-proved). So the wall is 4.

*Proof.*
- *Δ ≤ 3.* By Brooks' theorem, a connected graph of maximum degree ≤ 3 is 3-colourable unless it is K₄. Degree ≤ 2 is trivial.
- *Δ ≤ 5.* Reduce general 3-colourability. Replace a vertex v of degree d by copies v_1, …, v_d, and attach one original edge to each copy. Join v_i and v_{i+1} by an *equality gadget*: a fresh adjacent pair a, b with v_i and v_{i+1} both adjacent to a and to b.
  - In every 3-colouring, a and b get two distinct colours, so v_i and v_{i+1} both get the third.
  - Conversely, every colouring of the original graph extends.
  - Degrees: copies have 1 + 2 + 2 ≤ 5, and gadget vertices have 3. ∎

For the pure k-set, the same gadget with a (k−1)-clique gives NP-completeness at Δ = 2k − 1, and Brooks gives polynomial time at Δ ≤ k. The exact threshold, near k + √k, is in the colouring literature (Emden-Weinert–Hougardy–Kreuter; Molloy–Reed), not opened. So **the wall grows with |M|**, even though the structure is trivial.

## 6. Zilber's trichotomy as a classifier

| type | example | Th_∃^∧ | wall (age or occurrence degree) |
|---|---|---|---|
| trivial | infinite pure set | P | none |
| trivial | N_S, S Σ⁰₁-complete | Σ⁰₁-complete | 2 |
| trivial | pure 3-set (homomorphic) | NP-complete | 4 |
| locally modular | (ℤ,+), ℚ-vector spaces | P | none |
| field-like | infinite field K, geometry G | ≡ Th_∃⁰(K) | r or r + 1 (rank–excess law; 3 for lines, 4 for circles, 6 for conics, k+1 for k-flats) |

Verdict:
- The trichotomy does **not** predict the value of the wall.
- It does predict the *mechanism*:
  - field-like structures have forcing gadgets (closure theorems), and the wall is set by the geometry chosen;
  - modular abelian structures have no conjunctive hardness at all;
  - trivial structures have only oracle hardness or counting hardness, which can sit below or above 3.

## 7. Higher quantifier levels

**Theorem 7.1.** For every field K and every n ≥ 1:

  Th_{Σn}(P²(K)) ≡_m Th_{Σn}(K)  and  Th_{Πn}(P²(K)) ≡_m Th_{Πn}(K),

where Th_{Σn} denotes the true prenex sentences with n alternating blocks, the first existential. Both reductions are polynomial and uniform in K, with the incidence language (points, lines, I) on one side and the ring language without parameters on the other.

*Proof.*

(≤) Interpret P²(K) in K: points and lines are nonzero triples, equality is the vanishing of the cross product, and incidence is the dot product. ∃p becomes ∃x̄ (x̄ ≠ 0 ∧ …), and ∀p becomes ∀x̄ (x̄ = 0 ∨ …). All the added conditions are quantifier-free, so the block structure is unchanged.

(≥) Hilbert–von Staudt coordinatisation.
- A *frame* is four points o, e, x_∞, y_∞ with no three collinear. Given the six joining lines, this is a conjunction of incidences and non-incidences, so it is existential.
- Over a frame, K is the set of points of the line o x_∞ other than x_∞. The graphs of + and · are defined by constructions that use only joins of distinct points and meets of non-parallel lines, relative to the line at infinity x_∞ y_∞. Each construction is total and unique. So the graph of each operation, and its complement, is both Σ₁ and Π₁ over the frame. The Σ₁ form is ∃ auxiliary objects (construction ∧ result = z). The Π₁ form is ∀ auxiliary objects (construction → result = z).
- Translate a Σ_n sentence σ of K as ∃ frame ∃ axis (frame ∧ σ*). σ* relativises the quantifiers to the axis minus x_∞, which is a quantifier-free condition. It replaces each literal by its Σ₁ form if the innermost block is existential, and by its Π₁ form otherwise. Both blocks absorb the new quantifiers.
- For Π_n, use ∀ frame (¬frame ∨ σ*). The negated frame condition is Π₁, and it is absorbed by the leading universal block.
- All frames give isomorphic coordinate fields, so the translation is correct. ∎

**Corollary 7.2.** For each n ≥ 1, the Σ_n incidence sentences true in P²(ℚ) form a Σ⁰_n-complete set.

*Proof.* Th_{Σn}(ℚ) ∈ Σ⁰_n, because ℚ is computable. For hardness:
- ℕ is ∃-definable in ℤ (Lagrange), and ℤ is ∃-definable in ℚ (Bhargava–Burungale, arXiv 2611.16130).
- Relativise: ∃x ∈ ℕ becomes ∃x ∃w (ψ ∧ …), and ∀x ∈ ℕ becomes ∀x ∀w (¬ψ ∨ …), with ψ quantifier-free. This preserves Σ_n.
- True Σ_n arithmetic is Σ⁰_n-complete.
- Now apply Theorem 7.1. ∎

So at the level of full first-order sentences the conjecture holds, level by level, for every coordinatised geometry, and there is no degree notion to have a wall. The bounded-degree content lives at the ∃ level.

**Conjecture 7.3 (Σ₂ faithful analogue).** Call a pair of schemes S ⊆ S′ *non-extendable* if some faithful realisation of S extends to no faithful realisation of S′. Conjecture: for every infinite field K, non-extendability of pairs with point-degree ≤ 3 is equivalent to Th_{∃∀}⁰(K), uniformly.

*Obstacle.* A universally quantified port value ranges over the realisable values only. These form a Zariski-open subset determined by the faithfulness conditions of the gadgets, not all of K. Exceptional values must be handled by substitution, which costs a truth-table rather than a many-one reduction. This is why we only state the conjecture.
