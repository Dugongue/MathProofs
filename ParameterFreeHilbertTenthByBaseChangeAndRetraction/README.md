# Parameter-free Hilbert's tenth problem by base change and retraction

**Status: written proof, not independently audited.** Informal mathematics. Full text: [Proof.md](Proof.md).

H10_ℤ(A) asks whether a polynomial system with **integer** coefficients (no parameters from A) has a solution in A. With parameters, H10 is 1-complete for every infinite finitely generated ring (Koymans–Pagano and others). Without parameters the answer can change. For example, H10_ℤ(𝔽_p[t]) = H10(𝔽_p) is decidable. One open test case was ℤ[x, y]/(x² + y² + 1), which has no homomorphism to ℤ and contains no copy of ℤ[i].

## Results

| # | Statement | Status |
|---|---|---|
| 2.1 | If a commutative ring A has a ring homomorphism to some O_F (for finitely generated A: Spec A has a point in the ring of all algebraic integers), then H10_ℤ(O_F) ≤_m H10_ℤ(A). For finitely generated A, H10_ℤ(A) is 1-complete | Proved. Base change B = A ⊗ O_F retracts onto O_F, and B is free over A |
| 2.2 | H10_ℤ(ℤ[x, y]/(x² + y² + 1)) is 1-complete (via x ↦ i, y ↦ 0) | Proved |
| 2.3 | The same holds with O_F[1/N] when 1/N ∈ A, e.g. ℤ[1/2][x, y]/(x² + y² + 1) | Proved, using integrality-at-a-prime definitions as cited |
| 3.1 | Characteristic p: the method yields only H10(𝔽_q), which is decidable. For the coordinate ring A of a geometrically integral affine curve U over 𝔽_p, G ∈ H10_ℤ(A) iff V_G has an 𝔽_p-point or there is a non-constant map U → V_G. Decidability when U has no 𝔽_p-points | Reformulation proved; **OPEN** |
| 4 | ℚ(C), C of genus ≥ 2 without rational points: hardness reduces to H10 of number fields F′ ≠ ℚ with C(F′) ≠ ∅, which is open even assuming Bhargava–Burungale | **OPEN** (no new information) |

## Known versus new

Known: undecidability with parameters for all infinite finitely generated rings (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman; Eisenträger's reduction). Weil restriction and retraction arguments are standard tools. The parameter-free 1-completeness for rings with a point in the ring of all algebraic integers, including ℤ[x, y]/(x² + y² + 1), was not found stated. It may be folklore.

## Open questions

1. Parameter-free H10 for characteristic-0 finitely generated rings with no point over any ring O_F[1/N] with 1/N in the ring.
2. Parameter-free H10 of the coordinate ring of an affine curve over 𝔽_p without 𝔽_p-points: decide existence of non-constant maps from a fixed pointless curve.
3. H10 of ℚ(C), for C of genus ≥ 2 with no rational point.

## Credits

P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; K. Eisenträger; R. Rumely; J. Myhill; M. Bhargava and A. Burungale.
