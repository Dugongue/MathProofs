# Covariant-mark queries and tensor search: what coordinate-derived marks add to a TI oracle

Status: informal, not independently audited. **Polynomial-time search-to-decision for tensor isomorphism over finite fields remains open. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.**

## The problem

On strongly rigid tensors, polynomial search-to-decision for TI would give TI_SL ≤ TI (ChargePseudorandomnessForSpecialLinearTI). Two earlier results constrain how it could be done:
- In the structure-query model S, search needs about q^{n−1} queries (TensorStructureQueriesSeeOnlyDeterminants, Corollary C).
- Subspace-containment questions, which would allow halving by hyperplane descent, are NP-complete in general, equivalent to search on rigid tensors, and inexpressible in model S (ContainmentConstrainedTensorIsomorphism).

So any polynomial method must use data computed from the coordinates of T′. This package fixes a model for such data and shows exactly what a TI oracle adds to it.

**Model C.** Model S, plus *construction queries* [X ≅ Φ(T′, Z)]. Here Z is explicit data (points, subspaces, flags, ...), and Φ is any construction whose isomorphism class is G-invariant. Examples:
- slices, kernels and restrictions at marked data;
- rank loci, derivation and adjoint algebras;
- canonical decompositions, with or without the marks.

Φ may have any complexity.

## Results

T is strongly rigid, g₀ is uniform, T′ = g₀T, n ≥ 3, q ≥ 3, γ = gcd(n, q−1), m_n = (q^n−1)/(q−1).

| # | Statement | Status |
|---|---|---|
| Lemma 1 | Every construction query asks whether the hidden point g₀^{−1}Z lies in a covariant fibre of a pointed invariant. Covariant marks of T′ alone give constant answers. Covariant enrichments (T′, Ψ(T′)) combined with individualisation keep the q^{n−1}/(5γ) search bound | proved |
| Proposition 2 | For constructions that retain T, every query is one of three kinds. (a) Rare. (b) A pointed invariant that is readable without the oracle. (c) A matching question between two covariant lists 𝓛(T) and 𝓛(T′) = g₀𝓛(T) of size ≤ 1/δ, which are computable from T and from T′ without any oracle. So every dense bit the oracle contributes is a list-matching bit | proved |
| Theorem 3 | Hyperplane descent is all-or-nothing. Suppose one construction query decides [g₀v ∈ W] exactly. Then the same query, with the hyperplane varied, finds the matched line g₀⟨v⟩ with ≤ n(q+1) more queries. In the inert case it needs no oracle at all. In model S such a query does not exist | proved |
| Theorem 4 | Generic pointed-invariant model: complete pointed invariants idealised as random labels, plus unlimited structure queries. Search succeeds with probability ≤ MK/m_n + Qε + |Z_T|/|Σ|, where M and K count label evaluations on the two sides and Q counts structure queries. Birthday collision matches this, so the TI oracle adds nothing beyond q^{(n−1)/2} label work | proved (generic model) |

## Reading

The halving route breaks at a precise place.
- A dense question that genuinely needs the TI oracle is a covariant list of polynomial size, and the list can be computed without the oracle (Proposition 2).
- Without such lists, the oracle sees only rare events and pointed invariants.
- A descent step cannot shrink the candidate set gradually: it either yields the matched point at once or does not exist (Theorem 3).
- Pointed invariants with no algebraic structure give only the square-root bound (Theorem 4).

A polynomial search-to-decision on rigid tensors must therefore do one of the following:
- (a) compute polynomial-size active covariant lists and complete from their matching. The two-mode version gives TI_SL ≤ TI directly by TensorSignSearchSpace (ProjectiveLists);
- (b) exploit algebraic structure of pointed invariants, such as the slice-determinant form x ↦ det T(x). This turns search into an equivalence problem for derived forms, which is again of TI type;
- (c) use queries outside model C: construction outputs mixed with two-sided copies of T′.

No unconditional exclusion of (a)–(c) is possible without proving P ≠ NP (ChargePseudorandomnessForSpecialLinearTI, Proposition 5).

## Prior art

- Grochow–Qiao, arXiv 2306.16317, §7.3: search-to-decision in q^{O(n)}. Our model C contains its stages.
- Model S, Proposition 3, Theorem A, Corollary C: TensorStructureQueriesSeeOnlyDeterminants.
- Polynomial-size covariant lists give determinant profiles and TI_SL ≤ TI: TensorSignSearchSpace (ProjectiveLists).
- Collision (birthday) search on pointed invariants, followed by completion, is the standard attack on MEDS/ALTEQ-type schemes (Chou–Niederhagen–Persichetti et al.; Beullens et al.). Theorem 4 shows it is optimal among structure-blind methods even with a TI oracle.
- Generic-model lower bounds in the style of Shoup's generic group model.

## Open questions

1. Mixed queries: construction outputs together with copies of T′ on both sides.
2. Is there a natural T-retaining construction with nontrivial heavy active classes on a dense set of rigid tensors? By Proposition 2 this is the only way a dense oracle bit can arise in model C.
3. Algebraic pointed invariants: does black-box access to x ↦ det T′(x) = c·det T(A₀^{−T}x) give anything beyond form equivalence?

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9); J. A. Grochow and Y. Qiao (TI-completeness, search-to-decision); W. H. Patton and B. N. Cooperstein (minimal index of PSL_n(q)); É. Goursat; V. Shoup (generic models); T. Chou, R. Niederhagen, E. Persichetti et al. (MEDS); W. Beullens et al. (ALTEQ).

Proofs: [Proof.md](Proof.md).
