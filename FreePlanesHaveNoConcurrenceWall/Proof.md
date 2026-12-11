# Free planes have no concurrence wall — proofs

Status: informal, not independently audited.

## 0. Setting

A projective plane Π is an incidence structure. A line-scheme S is **faithfully realisable in Π** if there is an injective map from the points and lines of S to those of Π under which a point lies on a declared line exactly when the incidence is declared. Real_Δ(Π) denotes this problem restricted to point-degree ≤ Δ.

Th_∃(Π) is the existential theory of Π in the two-sorted language with equality on each sort and the incidence relation I.

A *partial plane* is an incidence structure in which two distinct points lie on at most one common line. Equivalently, two distinct lines share at most one point.

Definition 2.9 of Hyttinen–Paolini (arXiv 1811.03351, opened): a partial plane is **open** if no nonempty finite subconfiguration A has every element incident with at least three elements of A. A subconfiguration carries the induced incidences. A finite S is open iff repeatedly deleting elements incident with at most two remaining elements deletes everything. That deletion computes the 3-core of the Levi graph, so openness is decidable in linear time.

The free projective planes π_n (4 ≤ n ≤ ω) and the free projective extension F(P) of a partial plane P are as in Hall, recalled in Hyttinen–Paolini Def. 2.6 and Notation 2.7. At odd steps, F(P) adds a new line through each pair of unjoined points, incident with those two points only. At even steps, it adds a new point on each pair of non-meeting lines, incident with those two lines only.

**Facts used (all from Hyttinen–Paolini, arXiv 1811.03351, opened).**
- Fact 2.8(2) (Hall): for 4 ≤ n < m ≤ ω, π_n contains a copy of π_m.
- Fact 2.10(2): a countable free plane is open.
- Fact 2.13: a finite open partial plane is HF-constructible from ∅. That is, it is built by one-element extensions, each new element incident with at most two earlier elements.
- Fact 2.14: a countable projective plane is free iff it is HF-constructible from ∅.
- Corollary 1.4: the free planes form an elementary chain under the natural embeddings π_n → π_m (4 ≤ n ≤ m ≤ ω), and their common theory is decidable.

## 1. Realisability in a free plane

**Lemma 1.1 (old points stay in general position).** Let P be a partial plane. In F(P), every line containing at least three points of P is a line of P, and every point lying on at least three lines of P is a point of P.

*Proof.* A line created at an odd step is incident at creation with exactly two points. Points added later are new points, not points of P. If both creating points were points of P, the line contains exactly those two points of P. Otherwise it contains at most one. The second statement is dual. ∎

**Theorem 1.2.** Let Π be a free projective plane π_n, 4 ≤ n ≤ ω. A finite line-scheme S is faithfully realisable in Π iff:
- (a) no two distinct points of S lie on two common declared lines; and
- (b) S is open.

Both conditions are decidable in linear time, whatever the degrees.

*Proof.* (⇒)
- A faithful realisation is an isomorphism of S onto a finite subconfiguration of Π.
- Π is a partial plane, which gives (a).
- Π is open by Fact 2.10(2), and openness passes to subconfigurations by its definition, which gives (b).

(⇐)
- Let S′ be S together with four new points that are incident with nothing. Then S′ is still a finite open partial plane.
- By Fact 2.13, S′ is HF-constructible from ∅.
- Every element added in forming F(S′) is incident with exactly two earlier elements. So F(S′) is HF-constructible from ∅ by a countable sequence.
- F(S′) is a projective plane. It is non-degenerate: by Lemma 1.1, no line of F(S′) contains three of the four new points, since S′ has no such line.
- By Fact 2.14, F(S′) is free, say F(S′) ≅ π_r. Since S′ is finite, r is finite.
- S′ is a subconfiguration of F(S′), because the free extension never adds an incidence between old elements.
- If r ≤ n, compose with the natural embedding π_r → π_n of Corollary 1.4. If r > n, use the copy of π_r inside π_n given by Fact 2.8(2). Either way, an embedding of planes is injective and preserves incidence and non-incidence.
- Restricting the composite to S gives a faithful realisation. ∎

**Corollary 1.3 (no forcing).** If S is realisable in a free plane Π, then it has a realisation in which:
- every line of Π containing three points of S is a declared line; and
- every point of Π on three declared lines is a declared point.

So no configuration forces an undeclared collinearity or concurrence in a free plane. In particular:
- The Desargues gadget D(X, Y, Z) of the source package, together with any realisable scheme in which X, Y, Z lie on no common declared line, is realised with X, Y, Z not collinear.
- The gadget itself is open. Peel X, Y, Z (degree 2), then the six side lines, then the rest.

*Proof.* Use the realisation built in Theorem 1.2 and apply Lemma 1.1 inside F(S′). Embeddings of planes preserve collinearity and non-collinearity. ∎

**Corollary 1.4 (no wall).** For a free plane Π, Real_Δ(Π) is decidable in linear time for every Δ, and with no degree bound at all. The least hard degree d* does not exist.

## 2. The existential theory is NP-complete

**Theorem 2.1.** For every free plane Π, Th_∃(Π) is NP-complete. All free planes have the same existential theory.

*Proof.*

*In NP.* Let ∃x̄ φ be given, with φ quantifier-free.
1. Guess an equivalence relation on the point variables and one on the line variables, and an incidence relation between the classes.
2. Check that φ is true in this finite diagram.
3. Check that the diagram is a partial plane and is open.

All three steps take polynomial time.
- If such a diagram exists, Theorem 1.2 embeds it in Π, so the sentence holds.
- Conversely, if the sentence holds in Π, the diagram of a witness tuple is a finite subconfiguration of Π. It is therefore a partial plane, and it is open by Fact 2.10(2).

*NP-hard.* Map a CNF formula in Boolean variables v₁, …, v_k to

  ∃ℓ ∃p₁ … ∃p_k (⋀_{i<j} p_i ≠ p_j ∧ CNF[v_i := (p_i I ℓ)]).

Every subset of {p_i} can be the set of points on ℓ. The resulting configuration consists of one line and some points, which is an open partial plane. So the sentence holds iff the CNF is satisfiable.

The existential theories of different free planes coincide by Theorem 1.2. They also coincide by Corollary 1.4 of Hyttinen–Paolini. ∎

**Corollary 2.2 (the analogue fails for free planes).**
- Real_{Δ}(Π) ∈ linear time for every Δ, while Th_∃(Π) is NP-complete.
- A polynomial-time many-one equivalence between Th_∃(Π) and Real_Δ(Π), for any Δ, would give P = NP.
- Compare a Desarguesian plane P²(D) over an infinite division ring D. There, Th_∃(P²(D)) in the incidence language is equivalent to Th_∃⁰(D): interpret the plane in D for the upper bound, and note that Real_{Δ=3} is already ≥ Th_∃⁰(D) by DivisionRingConcurrenceWallAtThree. So realisability at degree 3 captures the whole existential theory of the plane.

*Remark (conjunctive theory).* Let Th_∃^∧(Π) be the existential theory restricted to conjunctions of literals. It lies in NP by the same argument.
- For a fixed equality pattern, the least incidence relation is optimal, because openness and (a) are preserved by deleting incidences.
- So the only choices are merges: two points on two common lines force p = q or ℓ = m, and merges can also break confined subconfigurations.

Whether Th_∃^∧(Π) is in P is open. Either way it contains Real(Π) as the case of complete diagrams.

## 3. Moufang planes: the octonion plane

Let 𝕆 be the real octonions and P²(𝕆) the Cayley plane. Use the affine model: points (x, y) ∈ 𝕆², points (m) at infinity, and the point (∞); lines y = xm + b, x = c, and ℓ_∞. This is the standard coordinatisation of the Moufang plane over an alternative division ring, by Moufang and Bruck–Kleinfeld.

**Proposition 3.1.**
- (i) Th_∃⁰(𝕆) is polynomial-time equivalent to the existential theory of the reals.
- (ii) Real(P²(𝕆)) is in ∃ℝ, for every degree bound.
- (iii) The Desargues gadget is not sound in P²(𝕆). There are faithful realisations of the nine declared lines with X, Y, Z not collinear.

*Proof.* (i) Upper bound: 𝕆 = ℝ⁸ with bilinear multiplication and integer structure constants.

Lower bound: take x ∈ 𝕆 and write x = r + y with y imaginary.
- For imaginary y and I, yI − Iy = 2(y × I), and y × I = 0 iff y and I are dependent.
- I² = −1 iff I is an imaginary unit. If also J² = −1 and IJ + JI = 0, then I and J are orthogonal imaginary units.
- So x commutes with I and J iff y = 0.
- Hence a real system F(x) = 0 is solvable iff ∃I, J, x (I² = −1 ∧ J² = −1 ∧ IJ + JI = 0 ∧ ⋀ (x_i I = I x_i ∧ x_i J = J x_i) ∧ F(x) = 0) holds in 𝕆.

(ii) In the affine model, incidence is a polynomial condition in real coordinates once each point and line has chosen its chart type. A realisation is therefore an existential real sentence with a finite disjunction over chart types.

(iii) Sketch.
- Let M be the set of tuples (O, P, Q, R, P′, Q′, R′) with O, P, Q, R a quadrangle and P′ ∈ OP ∖ {O, P}, and so on.
- M is a smooth connected real-algebraic manifold, because it is a tower of bundles over an open part of (𝕆P²)⁴ with fibres 8-spheres minus points. Use the Albert-algebra model of 𝕆P² for algebraicity. So M is irreducible.
- Inside M, two sets are Zariski-open: the faithful configurations, and the configurations with X, Y, Z non-collinear.
- The first is nonempty: take a real configuration inside the real subplane P²(ℝ).
- The second is nonempty because P²(𝕆) is not Desarguesian.
- So the two meet. ∎

*Remark.* Affine ratios are not available here. The coordinate maps induced by parallel projections include s ↦ (s k)c, and in 𝕆 this differs from s ↦ s(kc). So the value-transport of DivisionRingConcurrenceWallAtThree does not apply. Whether Real_{Δ=3}(P²(𝕆)) is ∃ℝ-hard is open.

## 4. Finite planes and finite rings

**Proposition 4.1.** Let Π be any finite incidence structure, for example P²(R) or a projective Hjelmslev plane over a finite ring R. Then faithful realisability in Π is decidable in constant time after reading the input. A scheme with more points or lines than Π is not realisable, and there are only finitely many smaller inputs.

Let R be a finite commutative ring with 1 ≠ 0. Then Th_∃⁰(R) is NP-complete, and so is its conjunctive part.

*Proof.* NP: guess values. NP-hard: send a 3-CNF to the conjunction of x² = x for each variable and (1 − x)(1 − y)(1 − z) = 0 for a clause x ∨ y ∨ z (literals ¬x as 1 − x). Write R = ∏ R_i with each R_i local, which is possible because R is Artinian. Projecting a solution to R₁ is a ring homomorphism. Idempotents of a local ring are 0 and 1, so the projection is a Boolean satisfying assignment. Conversely, a Boolean assignment solves the system in R. ∎

So for every finite ring the equivalence "realisability ≡ existential theory" fails unless P = NP. The obstruction is injectivity, not algebra. For non-injective (weak) realisations the question becomes a constraint satisfaction problem, which is not treated here.
