# History: Lemma 7.2 in the first version of Manin's paper, and why the present proof avoids its flaw

**Status.** Version history read from the arXiv source files of v1, v2 and v3 of [arXiv:2007.10632](https://arxiv.org/abs/2007.10632). The analysis of the flaw is a written argument, independently re-derived once, not peer reviewed. The published version (Found. Comput. Math. 23 (2023) 1817–1849) is v3 by its journal reference; differences between v3 and the journal copy were not checked.

The proof of Conjecture 7.2 itself is in [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md) and [TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md); it is not repeated here.

## 1. Versions

| Version | Date | Author's comment | Status of §7 |
|---|---|---|---|
| v1 | 2020-07 | "comments welcome" | Lemma 7.2 asserts that Q-DIFF and Q-BLIN of every nonzero family are undecidable. Proof: replace B by a square invertible B′ (Lemma 7.3), add frames ZᵀBW = B (eq. 7.4), then embed Q-DIFF. |
| v2 | 2021-12 | referee edits, "no change to overall mathematical content" | Same argument; "invertible" becomes "full-rank"; the family converse is said to follow by pushing it through Lemma 7.3. |
| v3 | 2022-03 | major revision: the former Lemma 7.2 "had been proven incorrectly" and is now a conjecture | Conjecture 7.2. Added Prop. 7.3, Lemma 7.4, Prop. 7.5 (Q-BLIN(B_R) ⇔ H10(R)), Prop. 7.7, Theorem 7.9 (p = 1), Remarks 7.10–7.11. Lemma 7.3 is replaced by a Smith-normal-form reduction (Lemma 7.12); the frame system survives as (7.15). |

## 2. Where the v1 argument fails

**The frame step is correct.** For square nonsingular B, ZᵀBW = B gives det Z·det W = 1, so Z, W ∈ GL_n(Z), and substituting u′ = Z⁻¹u, v′ = W⁻¹v preserves every B-value and the side conditions.

**The line embedding of Q-DIFF is the failing step.** v1 asserts that (x,y) solves Q-DIFF iff Z = W = I, u_i = x_i e₁, v_j = y_j e₁ solves (7.4). With W = I the side conditions require x_i b_{1ℓ} = 0 for ℓ ≥ 2, and symmetrically b_{k1} = 0 for k ≥ 2: the first row and column of B must vanish off the corner, which Lemma 7.3 does not provide. In general, after normalisation u′ᵀBv′ = κ(B)·xy with κ(B) = δ′δ·(B⁻¹)₁₁ (δ′, δ the denominators of the first row and column of B⁻¹), so the reduction is correct iff κ(B) = b₁₁, which holds for diagonal B.

- **p = 1 counterexample.** B = [[1,1],[−1,1]] and the solvable instance x₁y₁ = 1. The side conditions give u = (s,−s) and v = (t,t), so uᵀBv = 2st, never 1. v3 repairs p = 1 by Smith normal form (Theorem 7.9).
- **Families (p > 1).** The forward direction needs one e₁ that is a corner for every B_p at once, which is the hypothesis of v3's Remark 7.10(2). It fails for B = multiplication on Z[i] in the basis {1, i}: the rows B_p(u₁, w₂) = 0 give u₁w₂ = 0 in Z[i], the frame rows force w₂ ≠ 0, so u₁ = 0, contradicting B₁(u₁,v₁) = 1. Here B(ℓ,·) is injective for every ℓ ≠ 0, so no rank-one corner exists and no line embedding can work.
- **Secondary gap (family converse).** If B₁ is not square, ZᵀB₁W = B₁ need not force invertibility: for B₁(u,v) = u v₁ on Z × Z² the frame b₂ can be 0.

The statement of v1's Lemma 7.2 for B = B_{O_K} implies H10(O_K) undecidable (v3 Prop. 7.5), i.e. the Denef–Lipshitz conjecture, open in 2020. Any proof must contain it; the v1 argument used only Q-DIFF.

## 3. Why the present proof does not have this flaw

- **No line embedding.** The proof interprets the whole centre 𝒵(B) of the adjoint ring as pairs (L,R) acting on all frame vectors, and applies Garreta–Miasnikov–Ovchinnikov and Koymans–Pagano to 𝒵(B). Given a solution over 𝒵(B), put a_i = e_i, b_j = f_j, l_i = Le_i, r_j = Rf_j: every row (frame, linear, adjointness, two-term centrality, product) is an identity in B. No condition on rows or columns of B appears.
- **Invertibility.** Frames are normalised by a determinant-free Noetherian-chain lemma (D = (·)∘Q injective on Hom(V,W), J ⊆ DJ ⊆ D²J ⊆ ⋯ stabilises, so J = DJ and PU = U). It needs zero radicals: on Z × Z² with B(u,v) = uv₁ the frame b₂ = 0 is allowed. Passing to the radical quotients first is therefore essential, and valid (the quotients are free and solutions project and lift).
- Checked against non-square B, p > 1, degenerate image, non-surjective P, torsion in W (harmless when U, V are free) and normalisation of all rows: no break.

## 4. Summary

The statement of Conjecture 7.2 appeared as Lemma 7.2 in v1, with a proof that normalises unknown frames Z, W satisfying ZᵀBW = B and then embeds Q-DIFF along a fixed basis line. The line embedding needs a common rank-one corner for all coordinates of B and fails in general (for instance for multiplication in Z[i]). In v3 the lemma became a conjecture, with Manin's comment that it "had been proven incorrectly"; the frame device was kept for p = 1. The present proof keeps Manin's frame idea, extends the normalisation to every B, and replaces the line embedding by an interpretation of 𝒵(B). The input from Koymans–Pagano (J. Amer. Math. Soc. 40 (2027)) or, for rings of integers, Alpöge–Bhargava–Ho–Shnidman (Invent. Math. 243 (2026)) enters there; it cannot be avoided, because Conjecture 7.2 is equivalent to the Denef–Lipshitz conjecture.
