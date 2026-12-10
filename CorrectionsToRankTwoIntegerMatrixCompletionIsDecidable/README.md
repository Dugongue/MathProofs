# Corrections to RankTwoIntegerMatrixCompletionIsDecidable, and the ℤ-versus-field conflict

Status: informal, not independently audited. This is a line-by-line audit of the package RankTwoIntegerMatrixCompletionIsDecidable (Theorem A: integer completion of rank ≤ 2 is decidable). It also settles an apparent conflict with a field reduction. Full arguments are in `Proof.md`.

## Verdict

1. **Theorem A is correct**, modulo Diekert–Elder, arXiv 1701.03297, Theorem 14.2 (opened). Every step was checked. Zero vectors, contents of non-primitive vectors, signs, the double-coset description of {X ∈ SL_2(ℤ) : X_21 = d} for d = 0 and d ≠ 0, and the use of rational constraints are all right. One description in Lemma 2.2 is redundant: the residue of e mod d is determined by the residue of a. There are φ(|d|) double cosets, not one for each residue pair.
2. **Theorem A is not new.** The public package ManinAIFrontiers/completion proves the same decidability by the same method: contents, the stabiliser ⟨T⟩, the double cosets ⟨T⟩A⟨T⟩, and Diekert–Elder. It also proves that the problem is **NP-complete**. It is NP-hard already for {0,1} entries with an identity anchor and a planar observation graph, and lies in NP by Lohrey–Zetzsche, arXiv 1509.05957, Theorem 18 (opened). Open question 2 of the audited package is therefore already answered, and the "(new)" label on Theorem A must be dropped.
3. **The complexity correction in its `Verification.md` §3 is wrong.** It says binary entries need EXPSPACE "because L(d) has about |d| double cosets". There is no need to list them. Guess one representative A (an extended-Euclid matrix with polynomially many bits) and impose X = YAZ with Y, Z in ⟨T⟩, which is a constant-size rational constraint. With binary constants this gives PSPACE by Diekert–Elder Corollary 15.1, and NP by the public argument above.
4. **The conflict with the field reduction is only apparent.** The field reduction (every field with ≥ 8 elements, {0,1} entries, a pinned 2×2 identity) is correct over fields. It divides in exactly one place: the scalar gadget. A row (x, 1) and a column (u, 0) with prescribed pairing 1 force xu = 1. Every coordinate copy and the addition gadget go through such inverses. Over ℤ this forces every label into {±1}, so the gadget system becomes a finite search, as it must. Both results stand, and **rank 2 is decidable (NP-complete) over ℤ and undecidable over ℚ**. That contrast is already public in RankTwoRationalMatrixCompletionIsUndecidable (and RankTwoGeometricUniversality), so it is not claimed as new here.
5. **Corollary 3.1 extends** (new, small). For every integral bilinear form B on ℤ² of rank 2, unimodular or not, one-term cross-Gram systems B(x_i, y_j) = c_ij are decidable. The extra congruence condition is a finite-index, hence rational, constraint. Same-set Gram systems B(x_i, x_k) = c_ik are decidable for unimodular B. For non-unimodular B they are **open**: the reduction then needs an HNN extension of SL_2(ℤ) over a congruence subgroup, which is the group shape of SL_2(ℤ[1/n]).

## Corrects

| Item in the audited package | Correction |
|---|---|
| README table "2: decidable (new)" | Decidable and NP-complete; prior art: public package ManinAIFrontiers/completion |
| README open question 2 (NP-complete?) | Answered yes by the same public package |
| Verification.md §3 "EXPSPACE for binary entries" | PSPACE by Diekert–Elder Cor 15.1 with a guessed representative; NP by Lohrey–Zetzsche Thm 18 |
| Proof.md Lemma 2.2 "residue pairs (a_0, e_0)" | Indexed by a mod \|d\| with gcd(a, d) = 1 (e is determined); statement otherwise correct |
| Proof.md §4 "why the threshold is at three" (point/line heuristic) | The decisive difference is the scale group. Over a field, nonzero scales are units and give dilations, hence multiplication. Over ℤ the scales are bounded divisors. See RankTwoCompletionAndTheUnitsOfTheRing |
| RankTwoGeometricUniversality §7 "undecidability conditional on H10(ℚ)" | Unconditional: ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130) |

## Theorems stated here

- **Theorem 1 (audit).** Theorem A holds as stated, with the corrections above.
- **Theorem 2 (location of the division).** Over a commutative ring R, the scalar gadget of the field reduction has a solution with label x iff x ∈ R^×. Over ℤ every instance produced by the reduction is equivalent to a finite system over {±1}.
- **Theorem 3 (all binary forms).** For every B ∈ M_2(ℤ) with det B ≠ 0, solvability of B(x_i, y_j) = c_ij over ℤ² is decidable. The same holds for every integral bilinear map ℤ^p × ℤ^q → ℤ of rank 2, after factoring through ℤ².
- **Theorem 4 (same-set Gram, unimodular).** For B ∈ GL_2(ℤ), solvability of x_iᵀ B x_k = c_ik (on any graph, loops allowed) is decidable.

Theorems 3 and 4, and the open non-unimodular same-set case, were obtained independently in the companion package RankLawForIntegralBilinearForms (its 1.1, 1.2 and "Open"). The two proofs agree.

## Open questions

1. Same-set Gram realisation for a non-unimodular binary form, e.g. x_iᵀ diag(1, 2) x_k = c_ik on a graph without loops. This includes symmetric rank-2 integer completion with no anchor, where the form itself is unknown.
2. A polynomial bound for the double-coset guesses when the matrix is given in binary and the form B is part of the input.

## Credits

Diekert–Elder (arXiv 1701.03297); Lohrey–Zetzsche (arXiv 1509.05957); Lohrey–Sénizergues; Dahmani–Guirardel; Shitov (arXiv 1611.01559); Bhargava–Burungale (arXiv 2611.16130). Prior art in this collection: ManinAIFrontiers/completion, RankTwoRationalMatrixCompletionIsUndecidable, RankTwoGeometricUniversality.
