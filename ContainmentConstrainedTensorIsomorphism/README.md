# Containment-constrained tensor isomorphism: NP-complete in general, equal to search on rigid tensors

Status: informal, not independently audited. **Polynomial-time search-to-decision for tensor isomorphism (TI) over finite fields remains open. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135, TI_SL versus TI) remains open.**

## The problem

Over F_q, TI search reduces to TI decision in time q^{O(n₁+n₂+n₃)}. This is Grochow–Qiao, arXiv 2306.16317 (Part IV), §7.3, Lemma 7.7 and Proposition 7.8. Each stage of their reduction enumerates a vector r ∈ F_q^n. Whether search reduces to decision in polynomial time is open. On strongly rigid tensors a polynomial reduction would also give TI_SL ≤ TI, by our package ChargePseudorandomnessForSpecialLinearTI (Proposition 5).

A natural way to beat enumeration is to ask **subspace-constrained** questions: "is there an isomorphism g: T → T′ whose first component maps U *into* W?". With such questions one could locate the image of a line by hyperplane descent instead of by enumeration. Exact marks, "g maps U *onto* W", are known to cost nothing inside TI. This package determines the status of containment marks.

## Results

TI_⊆ is the problem: given (T, U) and (T′, W), decide whether some isomorphism (A,B,C) with (A,B,C)·T = T′ satisfies A(U) ⊆ W.

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | The mode-1 projection of Aut(⟨m⟩), for the unit tensor ⟨m⟩, is the full monomial group | proved (classical; also eq. (20) of 2306.16317) |
| Theorem 1 | TI_⊆ is NP-complete over every F_q. It stays NP-hard for T = T′ = ⟨m⟩ and dim U = 1. The reduction is exact weight in a linear code via 3DM; for q ≥ 3 there is also a q-colouring variant with U = ⟨𝟙⟩ | proved |
| Corollary 1.2 | If TI_⊆ ≤_T^p TI then PH = Σ₂^p. So containment marks, unlike exact marks, are not free inside TI | proved (uses TI ∈ NP ∩ coAM and Schöning's lowness theorem) |
| Theorem 2(a,b) | On strongly rigid tensors TI_⊆ is equivalent to search. One search call decides TI_⊆. Conversely, hyperplane descent recovers the transporter with ≤ 3q(n+1)(n−1) containment queries and one TI query | proved |
| Theorem 2(c) | Any algorithm that uses only containment queries on the pair needs ≥ q(p − 1/m_n) of them to find one image line with probability p. So the descent is pseudo-polynomial, and polynomial exactly when q ≤ poly(n) | proved |
| Corollary 2.1 | For q ≤ poly(n): polynomial S2D for TI on strongly rigid tensors ⟺ TI_⊆ on rigid pairs ≤_T^p TI | proved |
| Corollary 2.2 | On strongly rigid instances, TI_⊆|rigid ≤ TI ⟹ TI_SL ≤ TI (promise version). The determinant test needs no factoring | proved |
| Theorem 3 | Structure queries (model S of TensorStructureQueriesSeeOnlyDeterminants) cannot express containment. Deciding [g₀v ∈ W] for a hyperplane W, with error 1/3, needs ≥ q^{n−1}/(9(q+1)·gcd(n,q−1)) queries on strongly rigid tensors. In general Q ≥ p(1−p)/(3ε) with p = (q^k−1)/(q^n−1). The upper bound is O(n q^{n−1}) | proved (informal; rests on Theorem A there) |

## Reading

The candidate route was: build a constraint gadget, show it is TI-equivalent by pinning, then descend through hyperplanes. It breaks at the first link.

- **In general,** containment is NP-complete, and the hardness sits entirely in the automorphism group. A unit tensor turns "∃ automorphism mapping u into W" into "W has a word of weight wt(u)".
- **On rigid tensors,** containment is literally search: the descent and the search reduction are inverse to each other up to poly(n, q). So the route is circular on its own ground.
- **In the query model,** each hyperplane question has answer probability ≈ 1/q. The dichotomy for structure queries (constant or below ε ≈ q^{−(n−1)}) forbids exactly such probabilities, and Theorem 3 makes this quantitative for adaptive algorithms.

The halving step is therefore the missing ingredient itself. Any polynomial search-to-decision has to produce it by reading coordinates of T′. The companion package CovariantMarkQueriesForTensorSearch analyses that extension.

## Prior art

- Grochow–Qiao, arXiv 2306.16317, §7.3: q^{O(n)} search-to-decision (opened; Lemma 7.7, Proposition 7.8). Grochow–Qiao, CCC 2021: p-group search-to-decision.
- Berlekamp–McEliece–van Tilborg (1978): exact-weight codewords are NP-complete for binary codes. We reprove the F_q version through 3DM. The observation that a containment constraint makes equivalence NP-hard is in the spirit of the subcode-equivalence remark of Petrank–Roth (1997), which we did not re-open. We have not found TI_⊆ itself stated in the literature.
- Model S, Proposition 3 and Theorem A: our package TensorStructureQueriesSeeOnlyDeterminants.
- Exact marks are free: Futorny–Grochow–Sergeichuk (2019); our package PinnedSystemEquivalenceIsTensorIsomorphism.

## Open questions

1. Is TI_⊆ restricted to strongly rigid pairs ≤ TI? By Corollary 2.1 this is the same as polynomial S2D on rigid tensors (q ≤ poly).
2. Close the factor O(nqγ) between the bounds of Theorem 3.
3. Which automorphism-group classes keep TI_⊆ inside TI? Small Aut gives search-equivalence; monomial Aut gives NP-hardness.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9); J. A. Grochow and Y. Qiao (search-to-decision in q^{O(n)}, the unit-tensor gadget); E. R. Berlekamp, R. J. McEliece, H. C. A. van Tilborg (exact weight); R. M. Karp (3DM); O. Goldreich, S. Micali, A. Wigderson; S. Goldwasser, M. Sipser; U. Schöning (lowness); E. Petrank, R. M. Roth; V. Futorny, J. A. Grochow, V. V. Sergeichuk.

Proofs: [Proof.md](Proof.md).
