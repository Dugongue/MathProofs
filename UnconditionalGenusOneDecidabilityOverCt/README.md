# Unconditional genus-one decidability over ℂ(t)

This package settles, without conjectures, as much as possible of the genus-one curve problem over K = ℂ(t) with constant t: given a genus-one curve C, does it have a K-point?

When the Jacobian elliptic surface J has χ(𝒪_J) ≤ 1, the Hasse principle holds, so the question is a finite local test. It holds for every torsor of J exactly when χ ≤ 1.

When χ = 2 (J is K3), the problem is decidable by the Néron–Severi algorithm of Poonen–Testa–van Luijk, which is unconditional for K3 surfaces.

For larger χ, one algorithm is always correct. It halts on every positive instance, and on every negative instance whose surface satisfies the ℓ-adic Tate conjecture for divisors. This covers isotrivial, Delsarte and Berger-type families of unbounded χ, as well as surfaces of maximal Picard number.

In general the problem is Turing-equivalent to the c.e. set {(S, m) : ρ(S) ≥ m}. It is decidable exactly when upper bounds for Picard numbers of elliptic surfaces over P¹_ℚ̄ are c.e. Membership in Δ⁰₂ is automatic, since the problem is Σ⁰₁.

Status: **written proof, not independently audited.**

## Results

| Statement | Status |
|---|---|
| C(K) ≠ ∅ ⟺ gcd{D·F : D ∈ NS(X)} = 1 | PROVED |
| ρ(X) = ρ(J) = 2 + Σ(m_v − 1) + rank E(K) for the genus-one fibration X and its Jacobian | PROVED (fibre-type input cited) |
| A: χ(J) ≤ 1 ⇒ Hasse principle; decidable by a finite local test | PROVED |
| A′: the Hasse principle holds for all torsors of J ⟺ χ(J) ≤ 1 (Ш ≅ (ℚ/ℤ)^{b₂−ρ}, b₂ − ρ ≥ 2(χ−1)) | PROVED (Grothendieck cited) |
| B: χ(J) = 2 decidable | PROVED (PTvL + Tate for K3 cited) |
| C: one sound algorithm; halts on all YES instances and on NO instances with T¹(X) or T¹(J), ρ = h^{1,1}, or a local obstruction | PROVED |
| D: isotrivial, Berger-type f₁(x)g₂(y) = t^d f₂(x)g₁(y), Delsarte, product-dominated, maximal-ρ instances decidable (χ unbounded) | PROVED |
| Affine opens decidable on the same locus | PROVED (given the curve-layer reduction) |
| E: G1 ≡_T {ρ ≥ m} (c.e.); ρ limit computable with ≤ h^{1,1} − 1 mind changes; G1 decidable ⟺ ρ upper bounds c.e. | PROVED |
| "G1 ∈ Δ⁰₂" as a headline | KILLED (automatic: G1 is Σ⁰₁) |
| Charles 2014 K3 algorithm is unconditional | KILLED (conditional on Hodge for X × X; PTvL is the unconditional one) |
| deg a ≤ 4k and deg b ≤ 6k ⇒ χ = k | corrected: only χ ≤ k |
| ρ computable for general elliptic surfaces with χ ≥ 3 | OPEN (follows from T¹) |

## Open questions

1. Is G1(ℂ(t)) decidable without the Tate conjecture? Equivalently, are Picard-number upper bounds c.e.?
2. Can {ρ ≥ m} be Turing-complete?
3. Does T¹ transfer between a genus-one fibration and its Jacobian over number fields?
4. T¹ for elliptic surfaces with p_g = 2 that are not dominated by products of curves.

## Credits

Poonen–Testa–van Luijk (arXiv:1210.3720); Charles (arXiv:1111.4117); Madapusi Pera; Tankeev; André; Faltings; Grothendieck (Brauer III); Shioda; Shioda–Katsura; Berger; Kodaira; Cossec–Dolgachev; Liu–Lorenzini–Raynaud; Cossart–Jannsen–Saito (arXiv:0905.2191); Hassett–Kresch–Tschinkel; Costa–Elsenhans–Jahnel; Lairez–Sertöz.
