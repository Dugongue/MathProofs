# Rank-one surfaces over polynomial rings

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over C[z] (coefficients in Q̄[z]) is decidable in generic fibre dimension ≤ 1. In fibre dimension 2, two Pell tori T × T already encode P(x, y) = 0 over Z (open). Which other fibre-dimension-2 components are decidable? In particular: T × G_m (one free integer, one free constant), rank-one two-dimensional tori, and products of two curves.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.2 / Cor 1.3 | For algebraic λ, μ and any polynomial F, the integers n with F(n, λⁿ, μⁿ) = 0 are computable (finite set plus residue classes on which F vanishes identically). Hence the Bi-Skolem problem (zeros n ∈ Z) is decidable for bi-sequences, simple or not, whose roots generate a group of rank ≤ 2 | proved (classical Baker method; not found stated in this form) |
| Lemma 2.1 | One integer, one constant on a curve, conditions at finitely many points: ∃ n, γ with (n, λ_βⁿ, γ) ∈ W_β for all β is decidable | proved |
| **Thm 2.2** | **T × G_m is decidable** (fibre dimension 2); also T × A¹, T × constant curves, T × curves with finitely many points | proved |
| Thm 2.3 | Every two-dimensional torus whose polynomial points have rank ≤ 1 is decidable | proved (sketch for non-split r = s = 1) |
| **Thm 3.1** | Products C₁ × C₂ of affine curves (fibre dimension 2): decidable unless both are rank-one tori; that case contains two-variable H10 over Z | proved |
| Prop 4.1 | T × G_m contains every rank-2 Bi-Skolem instance (plus polynomial-in-n conditions), so Lemma 1.2 is exactly the strength required | proved |
| Prop 4.2 | T × G_m² (fibre dimension 3) contains every rank-3 Bi-Skolem instance, including the order-5 configuration (two conjugate pairs of equal modulus) singled out as the current frontier of the Skolem problem | proved embedding; status of those instances open |

Summary: in fibre dimension 2, among tori and products of curves, undecidability can only come from two free integers; a free constant next to one free integer is harmless. One more constant (fibre dimension 3) reaches the open part of the Skolem problem.

## Known vs new

Known and used: Denef's Pell encoding; Baker–Wüstholz and Yu lower bounds; Masser's computation of multiplicative relations; the decidability of Skolem up to order 4 (Mignotte–Shorey–Tijdeman, Vereshchagin, Bacik); the 2026 survey's account of the Bi-Skolem problem and of the order-5 hard configuration. Repository packages listed in Proof.md §0.
New here (not found in the literature, light search): Theorem 2.2, 2.3, 3.1 and Propositions 4.1–4.2. Lemma 1.2 uses only the classical method; we did not find it stated, and do not claim it as a new number-theoretic result.

## Open questions

1. T × T' (two rank-one tori): contains P(x, y) = 0 over Z; upper bound two-variable exponential-polynomial equations.
2. T × G_m²: decidability is at least as hard as the rank-3 Bi-Skolem problem; is it equivalent to it?
3. Surfaces that are not products or tori: A¹- and G_m-fibrations over T, elliptic fibrations (see the companion package on elliptic cones).

## Credits

J. Denef; A. Baker, G. Wüstholz; K. Yu; D. Masser; M. Mignotte, T. N. Shorey, R. Tijdeman; N. K. Vereshchagin; P. Bacik; Y. Bilu, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser, J. Worrell; T. Karimov; B. Bartolomé.

Proofs: [Proof.md](Proof.md).
