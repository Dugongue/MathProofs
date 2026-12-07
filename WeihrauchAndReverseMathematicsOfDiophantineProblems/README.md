# WeihrauchAndReverseMathematicsOfDiophantineProblems

**Status: written proof, not independently audited.**

This completes the Weihrauch table of the earlier package WeihrauchDegreesOfDiophantineDecisionAndSearch and adds the reverse-mathematics side. Deciding one Diophantine system is a *discrete* Weihrauch degree, governed exactly by one-query truth-table reducibility. Real coefficients lift the problem to LPO (one integer unknown) or LPO′ (one rational unknown, or four integer unknowns), and LPO′ bounds every shape. Over the two-variable entire ring with z₁, z₂, e^{2πiz₁}, e^{2πiz₂}, the solution-existence principle has strength Σ¹₁-AC₀, the decision principle Π¹₁-CA₀, and the separation principle ATR₀. The collapse theorems themselves (Myhill) need only RCA₀.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | On discrete problems, ≤_W is one-query truth-table reducibility; ≤_sW is m-reducibility to the set or its complement | PROVED (folklore-level) |
| 1.2 | Dec_R ≡_W χ_K for every ring with 1-tt-complete c.e. H10, and ≡_sW χ_K for m-complete H10 (all of the Σ₁-complete stock; Q assuming Bhargava–Burungale, arXiv 2611.16130) | PROVED |
| 1.3 | χ_K <_W LPO, χ_K <_W C_N, χ_K incomparable with C_2 | PROVED |
| 1.4 | Infinitude over N: χ_{Inf} ≡_sW χ_{Tot} | CONDITIONAL on the announced single-fold representation over N |
| 2.1 | Real coefficients: every shape ≤_W LPO′; "y = a" with y ∈ Z ≡_W LPO; "y = a" with y ∈ Q ≡_W LPO′; four integer unknowns ≡_W LPO′ | PROVED |
| 3.1 | RCA₀ ⊢ (the set of solvable integer systems exists ⟺ ∅′ exists); strictly between RCA₀ and ACA₀ | PROVED |
| 3.2 | ACA₀ proves the correctness of the tree-to-system reduction over O(C²) | ARGUED (not written out) |
| 3.3 | Over ACA₀: sequence-solution principle ⟺ Σ¹₁-AC₀; solvable-set comprehension ⟺ Π¹₁-CA₀; separation ⟺ ATR₀; parameter-free solvable set exists ⟺ hyperjump of ∅ exists | PROVED given 3.2 |
| 3.4 | Myhill's isomorphism theorem is provable in RCA₀; "m-complete c.e. ⇒ 1-complete" in IΣ₁ | PROVED / ARGUED |

## Known versus new

Known and cited: the Weihrauch facts (Brattka–Gherardi–Pauly), the subsystem equivalences (Simpson: Σ¹₁-AC₀, Π¹₁-CA₀ via trees, ATR₀ ⟺ Σ¹₁-separation, Π¹₂-conservativity of Σ¹₁-AC₀ over ACA₀), Gaifman–Dimitracopoulos (MRDP in EA), Denef's Diophantine definition of y ≠ 0, and Myhill. The transfers to Diophantine problems are new as far as we found ("not found in the literature"). These are the discrete-degree identification, the incomparability with C_2, the real-coefficient levels, and the reverse-mathematics table through the analytic-completeness reduction. Each is short given the cited inputs.

## Weakest step

Lemma 3.2. The provability in ACA₀ of the analytic facts behind the tree-to-system reduction (interpolation, division by e^{2πiz} − 1, little Picard for coded entire functions) is argued, not written out. Theorem 3.3 depends on it. If RCA₀ or WKL₀ suffices, the equivalences hold over that base.

## Open questions

- The discrete degree of χ_{Inf_Z} unconditionally, and the Weihrauch degree of counting solutions.
- Which real-coefficient shapes lie strictly between LPO and LPO′, and the least number of integer unknowns reaching LPO′ (four suffice).
- The exact base theory of Lemma 3.2.

## Credits

V. Brattka, G. Gherardi, A. Pauly; S. G. Simpson; H. Gaifman, C. Dimitracopoulos; J. Denef; J. Myhill; S. C. Kleene; Yu. Matiyasevich (single-fold announcement, used conditionally).

Files: Proof.md.
