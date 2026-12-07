# Polynomial sections of curve families without a standing hypothesis

Status: **written proof, not independently audited.**

Question. Two packages in this repository, `PolynomialSectionsOfHyperbolicCurveFamilies` and `PolynomialPointsOnTwistedTori`, prove that Hilbert's tenth problem over C[z] and over the ring O(C) of entire functions (coefficients in Q̄[z]) is decidable for systems whose generic fibre has dimension ≤ 1, "conditional on effective Mordell". Which statement is actually needed, and is it still open?

Answer. The only conditional input is effective Mordell **over complex function fields** (explicit height bounds for sections of non-isotrivial families of curves of genus ≥ 2). That is a theorem with explicit constants (Esnault–Viehweg 1990; earlier Parshin, Szpiro). Number-field Mordell is never used: in the isotrivial case the points are maps into a fixed curve over an algebraically closed field, handled by Riemann–Hurwitz and the Nullstellensatz. With one comparison lemma added, the conditional results become unconditional.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1.1 | h(σ) ≤ 2(2g−1)²(2q−2+2s) for sections of a relatively minimal non-isotrivial genus-g fibration over a genus-q curve with s singular fibres | KNOWN (Esnault–Viehweg 1990, Thm 1) |
| Lemma 2.1–2.2 | Computable m, c and finite exceptional set with A·σ ≤ m·h(σ) + c; hence computable bounds for the degrees of polynomial coordinates | proved |
| Thm 3.1 | Polynomial points on hyperbolic components have computably bounded degree, unconditionally | proved (cited inputs) |
| Cor 3.2 | **H10 over C[z] and over O(C), coefficients in Q̄[z], is decidable in generic fibre dimension ≤ 1, unconditionally** | proved (cited theorems; the earlier packages' proofs taken as written) |
| §4 | The isotrivial case needs no arithmetic of number fields; the problems that do (Z[z], Q[z], or constants restricted to Z) are different problems | proved / remark |
| §5 | Same for coefficients in F[z], F a finitely generated subfield of C | proof sketch |

So the least undecidable generic fibre dimension μ for C[z] satisfies 2 ≤ μ, now without hypothesis (upper bounds as in `PellExponentialLinksOverPolynomialRings`).

## Known vs new

Known: the function-field height bound (Theorem 1.1) and all other cited inputs. New here: the observation that this is the only conditional input of the earlier packages, the comparison lemma converting the canonical height bound into coordinate-degree bounds, and the resulting unconditional statements. No statement of Corollary 3.2 was found in the literature (light search); Hilbert's tenth problem for C(z) and for O(C) in general remain open.

## Open questions

- Fibre dimension 2 over C[z]: see the companion package `SurfaceFibresOverPolynomialRings`.
- A full line-by-line re-check of the torus and entire-function companion packages for finitely generated coefficient fields.

## Credits

H. Esnault and E. Viehweg (Compositio Math. 76, 1990); A. N. Parshin (1968); L. Szpiro (Astérisque 86, 1981); P. Vojta (1991); S.-L. Tan (1995); A. Moriwaki; M. Kim (1997); Y. Manin and H. Grauert (Mordell over function fields). J. Denef (1978) for polynomial rings.

Proofs: [Proof.md](Proof.md).
