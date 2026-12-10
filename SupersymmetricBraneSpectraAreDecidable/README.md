# Supersymmetric brane spectra are decidable

On the type IIA orientifold T⁶/(ℤ₂×ℤ₂) with factorizable D6-branes, the supersymmetric tadpole solutions are finite [Douglas–Taylor]. We make this effective with a short proof. A pairwise identity t_I + t_J = ρ·cos² or ρ·sin² of a torus angle bounds every wrapping number, rank and tadpole charge by 326592·T_max⁷, for every orientifold charge vector T.

The existence of common moduli turns out to be a linear program. The SUSY spectrum problem is therefore decidable by an explicit algorithm: on a fixed orientifold it is a finite language, and it is in NP when T is given in unary. On T⁶/ΩR supersymmetry forces every brane onto the O6-plane, so only the zero chiral spectrum occurs.

Without supersymmetry, bounded wrapping numbers (even the box {−1,0,1}) with ranks in binary and anti-branes allowed give an NP-complete problem on T⁶/ΩR. The hardness sits in the tadpole, not in the intersection pattern. The package ends with a regime table.

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Pairwise lemma: for a SUSY brane, t_I + t_J ≥ 0 (= ρ cos²θ_i or ρ sin²θ_i); at most one negative tadpole charge | PROVED |
| 3 | Common moduli exist iff an LP in v = 1/u is feasible; sign patterns are moduli-independent | PROVED |
| 4 | T⁶/ΩR, SUSY, factorizable: every brane lies on the O6 cycle; the chiral spectrum is zero | PROVED (also via calibrations, for all SUSY cycles) |
| 5 | T⁶/(ℤ₂×ℤ₂), SUSY: \|n\|, \|m\|, N_a, \|X^I\| ≤ 326592·T_max⁷; Σ N_a ≤ 4× that | PROVED (untilted; tilted up to an untracked constant) |
| 6 | SUSY spectrum realisability is decidable by an explicit algorithm (hidden sector, K-theory, massless U(1)s allowed) | PROVED |
| 7a | Fixed orientifold: SUSY problem is a finite language (AC⁰) | PROVED |
| 7b | T in unary as input: in NP | PROVED |
| 7c | T in unary: NP-hard | OPEN |
| 8 | T⁶/ΩR, non-SUSY, box [−1,1] or box in input, binary ranks, anti-branes allowed: NP-complete (already with zero prescribed spectrum) | PROVED |
| 8′ | Same with unary ranks (strong NP-hardness); T⁶/(ℤ₂×ℤ₂) box hardness | OPEN |
| 8″ | Box with a fixed number of stacks: P | PROVED |
| 9 | One stack, non-SUSY: decidable | PROVED |
| 10 | Tachyon-free: in Σ⁰₁; box version in NP, and NP-hard on T⁶/ΩR | PROVED |
| 11 | Tachyon-free unbounded hardness; anti-branes forbidden without SUSY; least undecidable number of stacks k\* | OPEN |

## Regime table

| Regime | Status |
|---|---|
| SUSY, T⁶/ΩR | zero spectrum only; linear time |
| SUSY, T⁶/(ℤ₂×ℤ₂) | decidable; finite language; explicit degree-7 bound |
| non-SUSY, box, binary ranks, anti-branes (T⁶/ΩR) | NP-complete |
| non-SUSY, box, fixed number of stacks | P |
| non-SUSY, one stack | decidable |
| tachyon-free, box, binary ranks (T⁶/ΩR) | NP-complete |
| tachyon-free, unbounded | Σ⁰₁ upper bound; hardness open |
| non-SUSY, factorizable, unbounded | Σ⁰₁ upper bound; hardness open here |

## Open questions

1. NP-hardness of the SUSY problem when the orientifold charge T is part of the input.
2. Strong NP-hardness of bounded-wrapping realisability (unary ranks); hardness on T⁶/(ℤ₂×ℤ₂).
3. The least number of stacks k\* at which non-SUSY factorizable realisability becomes undecidable (k = 1 is decidable).
4. Hardness, or a finiteness theorem, for tachyon-free non-SUSY configurations with continuous moduli.
5. The non-SUSY regime with anti-branes forbidden (quasi-calibrated stacks).

## Credits

M. R. Douglas and W. Taylor (hep-th/0606109), finiteness. G. J. Loges and G. Shiu (2206.03506), bootstrapped bounds and exact counts. R. Blumenhagen, B. Körs, D. Lüst (hep-th/0012156). G. Aldazabal, S. Franco, L. E. Ibáñez, R. Rabadán, A. M. Uranga (hep-th/0011073). M. Cvetič, G. Shiu, A. M. Uranga (hep-th/0107143, hep-th/0107166). R. Blumenhagen, M. Cvetič, P. Langacker, G. Shiu (hep-th/0502005). A. M. Uranga (hep-th/0011048), K-theory. V. Kumar and J. D. Wells (hep-th/0604203). F. Denef and M. R. Douglas (hep-th/0602072). A. Rej (1212.3912). R. M. Karp; L. G. Khachiyan; A. Tarski; S. Basu, R. Pollack, M.-F. Roy. Yu. Matiyasevich, J. Robinson; J. P. Jones; Z.-W. Sun.
