# Pheidas predicates from the restricted square-denominator criterion

**Status: written proof, not independently audited.** Informal mathematics. Full text: [Proof.md](Proof.md).

Pasten–Vidaux (arXiv 2611.24748v1) prove that abc over a number field K, plus an elliptic curve E/ℚ with 0 < rank E(ℚ) = rank E(K), makes ℤ Diophantine in K. Their Pheidas predicate cites a proposition of the first version of Bhargava–Burungale (arXiv 2611.16130). The second version, the published form of the ℤ-in-ℚ theorem, keeps only a restricted converse: c satisfies the square-denominator equation when c has a square denominator, 0 < c < 1, v₂(c) ≥ 3 and sqf(c) ≡ 7 (mod 8). This package shows that the restricted converse is enough, and that for totally real fields the abc-type input is needed only for the finite part of the height.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | A 16-fold twist Φ′(c) = ⋁_μ Ψ(μc) of the v2 equation keeps (Ph2) outside the primes above 2, 3, 5, 7 | PROVED |
| 2 | Elliptic approximation with a real condition: α ∈ A with α ≡ k mod M p-adically and \|α − k\| < ε (multiples of a non-torsion point are dense in E(ℝ)⁰) | PROVED |
| 3 | The two families of rationals that Pasten–Vidaux's predicate needs land in the v2 converse class after twisting and approximation. So their Theorem 1.1 and the quadratic-field corollary hold with Bhargava–Burungale v2 as published | PROVED (conditional exactly as Pasten–Vidaux: abc over K, rank-stable E) |
| 4 | Totally real K: adding "1 − (β − t)² is a sum of four squares" turns the bound N_odd(G(b)) ≤ 2h(b) into N_odd(G(b)) ≤ 2h_fin(b) + O(1). Hence ℤ is Diophantine in K if N_odd(G(b)) ≥ (2 + δ)h_fin(b) − C for irrational b (finite height only), with a scaling trick replacing Northcott on b. Irrational algebraic integers need nothing | PROVED (conditional on that inequality, BB and a rank-stable E) |
| 5 | Barrier: that finite-height inequality, restricted to b = θ/z, already forces rad F(z) ≫ z^{2+δ} for a fixed integer polynomial F of degree ≥ 2[K:ℚ]. This follows from abc, and we know of no unconditional bound of this kind | PROVED (barrier) |
| 6 | Controlling poles of b by a third twisted membership with a rational square factor | KILLED (the square moves an odd pole to an odd zero) |
| 7 | A Diophantine subset of some K ≠ ℚ between ℤ and ℚ, from BB alone | OPEN |

## What is new

Items 1–3 close the version gap noted in the earlier package *HilbertTenthOverNumberFieldsFromZDiophantineInQ*. Pasten–Vidaux's predicate needs (Ph1) only at two explicit families of rationals. Those can be steered into the restricted converse class by approximation. A Pheidas predicate with (Ph1) for every square-denominator rational is still not obtained from v2. Items 4–5 are new as far as we found. They move the conditional input from h to h_fin on totally real fields, and they show the remaining input is still of abc type.

## Open questions

1. A full Pheidas predicate over K from Bhargava–Burungale v2, with (Ph1) for every square-denominator rational.
2. The inequality N_odd(G(b)) ≥ (2 + δ)h_fin(b) − C for irrational b in one real quadratic field, unconditionally. By item 5 this needs a power-type radical bound for polynomial values, or a predicate that also restricts the denominators of b.
3. An archimedean replacement for item 4 at complex places, where positivity is not available.

## Credits

M. Bhargava and A. Burungale (ℤ Diophantine in ℚ; square-denominator criterion). H. Pasten and X. Vidaux (the abc route, the predicate Θ, elliptic approximation). T. Pheidas (even-pole predicates). C. L. Siegel (sums of four squares in number fields). M. Langevin (abc for polynomial values). C. L. Stewart and K. Yu (unconditional abc bounds). D. Zywina (rank stability for quadratic fields).
