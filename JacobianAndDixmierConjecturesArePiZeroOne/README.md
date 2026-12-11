# The Jacobian and Dixmier conjectures are Π⁰₁, and a kernel equation for Drużkowski maps

**Status: informal, not independently audited. The Jacobian Conjecture and the Dixmier Conjecture remain open.** Full proofs in [Proof.md](Proof.md).

JC(n, d): every Keller map ℂ^n → ℂ^n (det JF a nonzero constant) of degree ≤ d is a polynomial automorphism. DC(n, d): every endomorphism of the Weyl algebra A_n(ℂ) of degree ≤ d is an automorphism. This package fixes the exact logical position of both conjectures, with and without explicit inverse-degree bounds. It explains why the Σ¹₁ compiler has nothing to compile here, records the characteristic-p picture, and proves a kernel equation that isolates what the Keller condition fails to control for Drużkowski's cubic-linear maps.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | JC(n, d) is a first-order sentence θ_{n,d} of ACF₀ (via Gabber's bound d^{n−1}). It is decidable for each (n, d); JC is a Π⁰₁ sentence; its truth value is absolute (no forcing independence) | PROVED (Gabber's bound as quoted in Bavula, arXiv math/0512215, Thm 1.1) |
| Lem 2.1 | Constructible exhaustion: an increasing countable union of constructible sets covering a constructible set over ℂ stabilises | PROVED |
| Thm 2(a) | Without any explicit bound: DC(n, d) ⇔ there is a uniform inverse-degree bound D(n, d). So DC(n, d) is Σ⁰₁ and DC_n is Π⁰₂ | PROVED |
| Thm 2(b) | With Bavula's bound deg φ⁻¹ ≤ (deg φ)^{2n−1}: DC(n, d) is decidable, and DC_n and DC are Π⁰₁ | PROVED (Bavula, arXiv math/0512215, Thm 1.2) |
| Thm 2(c) | Stable DC ⇔ stable JC | KNOWN (Belov-Kanel–Kontsevich, arXiv math/0512171, Thm 1; classical converse) |
| Thm 3 | JC ⇔ for all (n, d) there is a computable p₀ such that for p > p₀ every Keller map of degree ≤ d over F_{p^k} permutes F_{p^k}^n | PROVED (Lefschetz principle; a finite-field formulation of this kind is due to Maubach) |
| Prop 3.2 | In characteristic p, x − x^p (Keller, not injective) and x ↦ x + x^p, ∂ ↦ ∂ (non-surjective endomorphism of A_1, detected on the p-centre) are counterexamples. Both have degree p, consistent with Thm 3 | PROVED (elementary, known in substance) |
| Thm 4 | The infinite-witness form ("there is a polynomial formal inverse") collapses: the formal inverse is unique and computable, and invertibility of a given Keller map over ℚ̄ is a finite check | PROVED |
| Prop 5.1 | Keller maps of degree ≤ 2 are automorphisms, by the identity F(b) − F(a) = JF((a+b)/2)(b − a) | PROVED (Wang's theorem; midpoint proof standard) |
| Thm 6 | Kernel equation: x + (Ax)^{∘3} is non-injective ⇔ there are γ ∈ Im A and s ≠ 0 with s + A((3γ^{∘2} + s^{∘2})∘s) = 0. The Keller condition is the same statement without the term s^{∘3} | PROVED |
| Cor 6.2 | Square-cone criterion: if the cone Q_A = {v^{∘2} : v ∈ Im A} satisfies Q_A + Q_A ⊆ Q_A, every Keller x + (Ax)^{∘3} is an automorphism | PROVED |
| Cor 6.3 | This covers Im A spanned by vectors with disjoint supports (rank 1, coordinate images) | PROVED (elementary, probably folklore) |

## Corrections and confirmations for the pasted list

* Confirmed with proof: JC for fixed (n, d) is decidable by quantifier elimination in ACF₀, and JC is Π⁰₁ (Theorem 1).
* Refined: for Dixmier, "decidable for fixed n and degree" needs an inverse-degree bound. Without one, the honest position is Σ⁰₁ per instance and Π⁰₂ overall (Theorem 2(a)). With Bavula's 2005 bound it is decidable and Π⁰₁ (Theorem 2(b)).
* Neither conjecture has Σ¹₁/Π¹₁ content. The apparent infinite witness, the formal inverse, is unique and computable (Theorem 4).

## What the Σ¹₁ method did and did not give

* Steps 1–2: the position is Π⁰₁. No compiled analytic system is needed, and none would carry information, because the witness is determined.
* Step 3 and the Frobenius hook: the p-adic and Frobenius side is real but works through reduction mod p (Theorem 3, Prop 3.2, and the Tsuchimoto / Belov-Kanel–Kontsevich p-centre argument), not through the Σ¹₁ compiler. All characteristic-p counterexamples we know have degree ≥ p, so they disappear in the Lefschetz limit.
* The attack on the problem itself is Theorem 6. JC for Drużkowski maps, hence JC by Drużkowski's reduction, is exactly the statement that the nilpotency given by the Keller condition on the square cone Q_A extends to the vectors 3γ^{∘2} + s^{∘2}, read along s itself. Where Q_A is additively closed this is automatic (Cor 6.2).

## Prior art

Keller; Wang (degree 2); Bass–Connell–Wright (cubic reduction; Gabber's bound); Drużkowski (cubic-linear reduction); Moh (n = 2, degree ≤ 100); Hubbers; de Bondt–van den Essen; Dixmier; Tsuchimoto; Belov-Kanel–Kontsevich (JC_{2n} ⇒ DC_n); Bavula (inverse-degree bound for Weyl algebras); Maubach (finite fields); van den Essen's monograph. Repository search found no earlier package on JC or DC. The Weyl-algebra packages there concern Hilbert's tenth problem, not Dixmier.

## Open questions

1. Is there a Keller A for which Q_A is not additively closed but the conclusion of Corollary 6.2 still follows from a finite closure process (iterating γ′ ↦ γ′^{∘2} + s^{∘2}/3 inside Im A)?
2. Can Lemma 2.1 plus the p-centre restriction give a uniform bound on the degree of the p-centre map, independent of p, for reductions of a fixed characteristic-0 endomorphism?
3. Is DC(n, d) Σ⁰₁-hard as a family in (n, d)? If DC is true the family is trivial, so this asks for a refutation.

## Credits

O.-H. Keller, S. S.-S. Wang, H. Bass, E. Connell, D. Wright, O. Gabber, L. M. Drużkowski, T.-T. Moh, E. Hubbers, M. de Bondt, A. van den Essen, J. Dixmier, Y. Tsuchimoto, A. Belov-Kanel, M. Kontsevich, V. V. Bavula, S. Maubach.
