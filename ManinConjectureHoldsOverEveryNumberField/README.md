# Manin's bilinear conjecture holds over every number field

Status: written proof, not independently audited.

## Summary

Manin's Conjecture 7.2 (arXiv:2007.10632) asks that, for every fixed nonzero bilinear map B, no algorithm decides solvability of systems Σ a_{ij} B(u_i, v_j) = c with coefficient-only syntax. Over ℤ it is a theorem (BilinearDiophantineUndecidability, via Koymans–Pagano). Over a number field K it was known to be *equivalent* to undecidability of Hilbert's tenth problem over every residue field of the centre of B's adjoint algebra (HexagonManinCrossovers, Part I), and so was open outside fields reached by Bhargava–Burungale.

ℤ is now Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971). We prove the field form for every number field and every nonzero B, already with integer coefficients and integer right sides, and propagate it to the rational-target extension problem, homogeneous bilinear systems and rational lines.

## Main theorems

1. **(Theorem 2.1)** For every number field K and every nonzero K-bilinear map B of finite-dimensional K-spaces, RAW_K(B) is Σ⁰₁-complete.
2. **(Theorem 2.2, literal form)** For every nonzero integral B: ℤ^m × ℤ^n → ℤ^p and every number field K, systems with integer coefficients and integer right sides, solved in K-vectors, are Σ⁰₁-complete.
3. **(Theorem 1.2)** Mechanism: every ℚ-algebra C with a ring map to a number field M has Σ⁰₁-hard H10 with integer coefficients, by a reduction depending only on M. The key is a definition of ℤ in M with integer coefficients and *rational* witnesses for integers (Lemma 1.1), so no section M → C and no residue-field lifting are needed.
4. **(Theorem 3.1, master theorem over number fields)** Over K and over every O_{K,S} with S finite, a fixed integral B has decidable problem iff B = 0; otherwise it is Σ⁰₁-complete.
5. **(Theorem 3.2)** For every simply connected finite Y that is not a rational H-space, deciding whether ι∘f: A → Y_(0) extends over X is Σ⁰₁-hard, already at relative dimension d + 1. Rational H-spaces are decidable. The rational and integral extension problems now share Manin's dichotomy unconditionally, including ℤ[i]-centred targets.
6. **(Theorem 3.3)** Homogeneous versions HB(B_K), PB(B_K) are Σ⁰₁-complete for every K, and HB(B_𝒪) for orders in every division algebra over ℚ, whatever its centre.
7. **(Theorem 3.4)** Deciding whether a smooth hypersurface over K contains a K-line is Σ⁰₁-complete for every number field K.
8. **(Theorem 3.5)** Over every finitely generated field of characteristic 0, the field form is undecidable for every nonzero B (positive transcendence degree via Eisenträger).

## What changed versus earlier packages

| Earlier package | Before | Now |
|---|---|---|
| ManinBilinearBaseRingTable, rows ℚ and K | undecidable when H10 is undecidable over a residue field of the centre; general implication a sketch | Σ⁰₁-complete for every B ≠ 0, literal reading included |
| HexagonManinCrossovers, Part I (Cor. 2–3, Thms 4, 5, 7) | conditional on H10 over residue fields; totally real or ℚ only | unconditional over every number field |
| ManinThresholdCompanions, HomogeneousBilinear.md | hypothesis (H_K) open | holds for every K |

## Open questions

1. **Uniform compilers.** Is M ↦ (a Diophantine definition of ℤ in M) computable? If so, the rational-target extension compiler becomes uniform in Y, like the integral one (UniformTargetCompilerNumberFields). Bhargava–Burungale's Remark 4.4 rules out a single formula, not a computable family.
2. **Upper bound for the rational extension problem** in higher relative dimension (we prove hardness and the H-space decidability).
3. **Infinite algebraic fields.** The field form over ℚ^ab, ℚ^tr, ℚ^sol is untouched.
4. Σ⁰₁-completeness (rather than undecidability) over function fields of positive transcendence degree.

## Credits

F. Manin (Conjecture 7.2, frame normalization, Theorem 8.1 construction). L. Alpöge et al. (the 41 statements, Dec 2026, confirmed: abc over every number field). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971: Theorem B, Corollary 1.4, Proposition 4.3). P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (rings of integers). B. Poonen (projective reduction over totally imaginary fields). K. Eisenträger (function fields). J. Denef and L. Lipshitz (the conjectural framework). Andrews–Arkowitz (Whitehead product formula, via Manin).
