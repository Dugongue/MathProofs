# Addition and squares form a fixed universal constraint template

Status: informal, not independently audited. CONDITIONAL on Büchi's problem B₂ (for some length M), which follows from the Bombieri–Lang non-density statement for surfaces by Vojta's theorem. In this repository that statement is treated as proved, as Alpöge's announced statement 25. Over ℤ the conditional is also removed by Xiao's preprint arXiv 2412.16740 if that preprint is correct. Proofs in `Proof.md`.

## Summary

Consider the infinite constraint template Γ_Sq = (ℤ; x + y = z, Sq, constants), where Sq = {t² : t ∈ ℤ} is the unary relation "is a square". A CSP instance over Γ_Sq is a finite system of linear equations together with conditions "this unknown is a square". These are exactly the systems of diagonal quadratic equations of Büchi. Assuming B₂:

**Theorem.** There is one fixed CSP instance Φ(E, N) over Γ_Sq whose only non-fixed data are two constants E = e, N = n, such that Φ(e, n) is solvable iff n ∈ W_e. The same holds over ℚ for Γ_Sq(ℚ) = (ℚ; +, Sq, constants), using also that ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130).

So the fixed object here is a fixed intersection of diagonal quadrics with linear terms. Two constant terms enter linearly, and the answer sets are all c.e. sets, with the index-set complexities of FixedObjectUniversalityForDecisionProblems, Cor 2.2.

## The dividing line among templates (ℤ; +, one extra relation)

| template | existential theory / CSP with constants | fixed-object universal? |
|---|---|---|
| (ℤ; +) | semilinear (Presburger) | no: Theorem C of FixedObjectUniversality (affine ceiling) |
| (ℤ; +, <) | Presburger | no |
| (ℤ; +, \|) divisibility | decidable (Lipshitz 1978; Bel'tyukov 1976), KNOWN | no |
| (ℤ; +, 2^ℕ) powers of 2 | decidable (Semenov 1980), KNOWN | no |
| **(ℤ; +, Sq)** | undecidable under B₂ (Büchi), KNOWN conditional | **yes, one fixed instance (under B₂)** |
| (ℤ; +, ×) | undecidable (DPRM) | yes (Jones's universal equation), KNOWN |

Divisibility is a product with the second factor projected away (y = xz, z existential), and it stays decidable. "Is a square" is the diagonal of a product, x·x, and it already reaches the ring. So within the bilinear world the line falls between a projected product and a diagonal product.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | B₂(R) ⇒ the graph of squaring is pp-definable in (R; +, Sq, 1), R ∈ {ℤ, ℚ} | PROVED (Büchi's argument, written out) |
| 2 | B₂(ℤ) ⇒ one fixed Γ_Sq instance realises every c.e. set (Theorem) | CONDITIONAL on B₂(ℤ) |
| 3 | B₂(ℚ) ⇒ the same over ℚ | CONDITIONAL on B₂(ℚ), with Bhargava–Burungale |
| 4 | B₂(ℚ) for some M holds, given Bombieri–Lang non-density for surfaces | KNOWN: Vojta, Contemp. Math. 270 (2000). The hypothesis is Alpöge's statement 25 |
| 5 | B₂(ℤ) with M = 5, unconditionally | claimed in Xiao, arXiv 2412.16740 (preprint, not checked) |
| 6 | Undecidability of systems of diagonal quadratic forms over ℤ under B₂ | KNOWN (Büchi; see the survey of Pasten, Pheidas and Vidaux, Zap. Nauchn. Sem. POMI 377 (2010)) |

What is added here: the fixed-instance form with linear markings (Results 2–3), the version over ℚ, and the comparison table, which places Büchi's template against Theorem C and the decidable expansions of Presburger arithmetic.

## Open questions

1. k-th powers: is (ℤ; +, P_k) fixed-object universal for k ≥ 3, where P_k is the set of k-th powers? The Büchi-type statement for k-th powers with constant k-th differences is open over ℤ (Pheidas–Vidaux). It is known over function fields of characteristic 0 (Pasten).
2. (ℤ; +, |, Sq) restricted to positive instances: what is the least template, in the sense of pp-interpretation, that reaches the ring?
3. Over a number field K: does Bombieri–Lang give B₂(K), and hence a universal fixed template (K; +, Sq) through the Diophantine definition of ℤ in K?

## Credits

J. R. Büchi; P. Vojta; L. Lipshitz; A. P. Bel'tyukov; A. L. Semenov; H. Pasten, T. Pheidas, X. Vidaux; S. Y. Xiao; M. Bhargava and A. Burungale; Y. Matiyasevich and J. P. Jones; L. Alpöge (announced statements).
