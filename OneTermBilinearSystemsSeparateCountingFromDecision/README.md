# One-term bilinear systems separate counting from decision, and free symmetries kill modular counts

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md). Uses the Bulatov–Dalmau counting criterion in the form of Dyer–Richerby (arXiv 1003.3879, Lemmas 5 and 24, opened) and Schaefer's theorem (cited by name).

## The question

Manin's bilinear systems Σ a_ij B(u_i, v_j) = c with a fixed nonzero integral bilinear map B: ℤ^m × ℤ^n → ℤ^p are Σ⁰₁-complete unboxed, NP-complete in a constant box, and their box counts are κ·#SAT (FeasibleManinBilinearSystems). The rank law (RankLawForIntegralBilinearForms) treats **one-term** systems, where every equation is a single value B(u_i, v_j) = c_ij (a partial table of values): decidable for rank B ≤ 2, universal for rank B ≥ 3. What happens to one-term systems on the feasible side, and which data decide the modular counts? The companion ladder law (CancellationAbsorptionOrderLadderForFeasibleProblems) predicts that one term (a two-port gate) is enough for #P-hardness but not for NP-hardness, and that the cancellation ingredient (units, isometries) acts on the order ingredient (the box). This package proves both predictions for bilinear systems.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Counting.** For every nonzero B and every box [−N, N] or [0, N] (N ≥ 1), counting box solutions of homogeneous one-term systems B(u_i, v_j) = 0 is #P-complete, although every such system is solvable | proved |
| 2 | **Decision, rank one.** If B has rank 1 (B(u, v) = λ(u)μ(v)·w), one-term systems in a value box (N in unary) are decided in polynomial time, for every right side | proved |
| 3 | **Two terms suffice for NP.** For B = d·uv and the box [0, 1], systems whose rows have at most two terms, all coefficients 1, are NP-complete, by a parsimonious reduction | proved |
| 4 | **Free symmetries kill modular counts.** Let U be a finite group of pairs (g, g*) with B(gu, g*v) = B(u, v), preserving the regions X ⊆ ℤ^m, Y ⊆ ℤ^n, and acting without nonzero fixed vectors. Then for every B-system (any number of terms), #{solutions in X, Y} ≡ [all right sides are 0] (mod \|U\|) | proved (elementary) |
| 5 | Instances of 4: any B with a symmetric box, mod 2 (this recovers FeasibleManinBilinearSystems Thm 3.2); O-bilinear maps over ℤ[i] with square boxes, mod 4; over ℤ[ω] with disc regions, mod 6; over ℤ[ζ_n], mod \|μ(ℤ[ζ_n])\|; the dot product on ℤ^{2k} with cube boxes, mod 4; the E₈ form with ball regions, mod 120 (unit icosians) | proved |
| 6 | Without symmetry the modular counts are hard: for B = d·uv on [0, 1] counting is parsimoniously #P-complete, so counting mod p is Mod_pP-hard for every prime p | proved from FeasibleManinBilinearSystems Thm 3.3 |

## The one-term column of the ladder

| B | unboxed (rank law) | value box, decision | bit box, decision | box counting |
|---|---|---|---|---|
| rank 1 | decidable | **P** (Thm 2) | ≡ divisor in an interval (FeasibleShadowOfUndecidabilityThresholds, Thm 5) | **#P-complete** (Thm 1) |
| rank 2 | decidable (NP-complete for the standard pairing) | open | open | **#P-complete** |
| rank ≥ 3 | Σ⁰₁-complete, one fixed table | open | open | **#P-complete** |
| any B, ≥ 2 terms per row | Σ⁰₁-complete (Manin 7.2) | NP-complete (Thm 3 for d·uv; FeasibleManin for all B) | NP-complete | #P-complete; mod \|U\| trivial (Thm 4) |

Reading: dropping the sum (from a three-port additive gate to a two-port value gate) takes rank-one systems from NP-complete to P while counting stays #P-complete: **the counting threshold is one port lower**. The unboxed threshold moves the other way (one-term systems need rank 3 to become universal), so the boxed rungs are not a shadow of the unboxed one.

## Consequence outside complexity: congruences for realisations of intersection tables

Take B = the intersection form Q_X of a closed oriented 4-manifold (or of any lattice). A B-system asks for homology classes with prescribed linear combinations of intersection numbers. Theorem 4 gives congruences for the number of realisations in symmetric regions:
- for every X with b₂ ≥ 1 and every symmetric box: number of realisations ≡ [table homogeneous] (mod 2);
- for #2ℂP² (form ⟨1⟩ ⊕ ⟨1⟩, rotation by a right angle) and square boxes: mod 4;
- for a manifold with intersection form E₈ (Freedman) and classes in balls {Q(x) ≤ R}: mod 120, because the 120 unit icosians act on E₈ by isometries without nonzero fixed vectors; the Coxeter element alone gives mod 30.
These are elementary orbit-counting statements, but they are not complexity statements, and none of the source packages states them.

## Recovery table

| Earlier result | How it appears |
|---|---|
| FeasibleManinBilinearSystems Thm 3.2 (symmetric-box counts ≡ [c = 0] mod 2; no parsimony unless NP ⊆ RP) | Theorem 4 with U = {±1} |
| FeasibleManinBilinearSystems Thm 3.3 (exact parsimony for d·uv on [0, 1]) | the box without symmetry: Theorem 6 |
| RankLawForIntegralBilinearForms | unboxed column of the table |
| FeasibleShadowOfUndecidabilityThresholds Thm 5 (rank-1 bit box = divisor in an interval) | bit-box column; Theorem 2 shows the value-box version is in P |
| Ladder law (CancellationAbsorptionOrderLadderForFeasibleProblems) | one-term = two-port A-type gate (the zero of B absorbs); sums supply the three-port gate that, with the box, gives O |

## Prior art

Bulatov–Dalmau, via Dyer–Richerby arXiv 1003.3879 (Lemma 5: rectangular ⇔ Mal'tsev; Lemma 24: non-rectangular ⇒ #P-complete); Dyer–Greenhill (graph homomorphism counting); Schaefer (Boolean dichotomy); Freedman (E₈ manifold); Conway–Sloane (icosians, E₈); Kannan–Bachem. The orbit-counting congruence is a standard argument; its use as the "units rung" of modular counting for Manin systems, and Theorems 1–3, were not found in the literature checked.

## Open questions

1. Rank ≥ 2 one-term systems in a constant box: P or NP-complete? (By the Bulatov–Zhuk theorem the answer is one of the two for each fixed (B, N), and it is decidable which.)
2. Modular counting: is counting mod p hard exactly when no order-p element of Aut(B) ∩ Aut(box) acts freely? Theorem 6 gives the hard side only for d·uv on [0, 1].
3. The minimal number of terms per row for NP-completeness for general B (two for d·uv).

## Credits

A. Bulatov, V. Dalmau, M. Dyer, D. Richerby, C. Greenhill, T. J. Schaefer, M. Freedman, J. H. Conway, N. J. A. Sloane, R. Kannan, A. Bachem; source packages named above; Manin 7.2 and D. Ganz, Hexagon 2611.00954 for the programme.
