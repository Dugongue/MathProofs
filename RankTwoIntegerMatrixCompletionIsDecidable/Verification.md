# Verification of the cited theorem (update, 2026-12-10)

Verdict: **confirmed, and the citation is stronger than needed.** The single external input of Theorem A is a theorem about *Boolean combinations* of equations and rational constraints, not only single equations. Below are the exact statement, how it applies, two strengthenings it gives for free, and one correction about complexity.

## 1. What the cited paper proves

V. Diekert and M. Elder, *Solutions to twisted word equations and equations in virtually free groups*, arXiv 1701.03297 (v6, 2022).

- **§13** opens: "It was shown in [7, 35] that the existential theory with rational constraints in f.g. virtually free groups is decidable." Here [35] is Lohrey–Sénizergues (ICALP 2006) and [7] is Dahmani–Guirardel (J. Topology 2010).
- **§13.3** defines the input. It is a Boolean formula φ whose atoms are equations E = E′ between words (or exponential expressions) in variables and constants of G, and constraints X ∈ L(A), where A is an NFA defining a rational subset of G. Negation is allowed, so inequations and constraints X ∉ L(A) are allowed too.
- **Theorem 14.2.** Let G be a finitely generated virtually free group. There is an algorithm, in NSPACE(|φ|_eq² (|φ|_rat² + log |φ|_eq)) ⊆ PSPACE, that does the following on input φ. It outputs an EDT0L description of the *full* set of satisfying assignments, written in standard normal forms over a fixed generating set. It also decides whether that set is empty, finite or infinite. This is non-uniform: G is fixed and is not part of the input.
- **Corollary 15.1** specialises to SL(2, ℤ). It uses an explicit generating set of 21 letters and allows matrix constants given in binary.

Our input is a system, that is, a conjunction of equations A_i X_ij B_j^{-1} = 1 together with constraints X_ij ∈ L(d_ij). That is a special case of a Boolean formula, so Theorem 14.2 (or Corollary 15.1) applies directly. **No reduction from systems to single equations is needed.** Each constraint set L(d) is a finite union of double cosets ⟨T⟩X⟨T⟩ (Lemma 2.2), and an NFA for it can be computed from d. The proof of Theorem A therefore stands as written. It is now proved modulo only the published Theorem 14.2 of 1701.03297, which itself credits the decidability statement to Lohrey–Sénizergues and Dahmani–Guirardel.

## 2. Two strengthenings for free

Theorem 14.2 allows negated constraints. The complement of L(0) is rational, and DE also treat X ∉ L(A) directly in Phase 1 of their proof.

**Corollary V.1 (exact rank two).** It is decidable whether a partial integer matrix has an integer completion of rank *exactly* 2.

*Proof.* Write the completion as N = UWᵀ with U, W of size m × 2 and n × 2. Then rank N = 2 iff rank U = rank W = 2, iff there are rows with det(u_i, u_k) ≠ 0 and det(w_j, w_l) ≠ 0. Guess the two pairs; there are finitely many choices. For nonzero vectors u_i = g_i A_i e_1 and u_k = g_k A_k e_1 we have det(u_i, u_k) = g_i g_k (A_i^{-1}A_k)_{21}. So the condition is a new variable Y = A_i^{-1}A_k with the negated rational constraint Y ∉ L(0), and similarly for the w's. If a guessed vector is zero, the guess is rejected. Then apply Theorem 14.2. ∎

**Corollary V.2 (sign-free nonvanishing).** It is decidable whether a partial integer matrix has an integer completion of rank ≤ 2 (or exactly 2) in which every unspecified entry is nonzero. More generally, each unspecified entry may be required to be nonzero, or to differ from a prescribed integer.

*Proof.* Nonvanishing of the entry in position (i, j) is X_ij ∉ L(0) after the guesses of §2 of `Proof.md`. Here the unknowns in an unspecified position must be guessed nonzero, and nonvanishing does not depend on the contents. For "≠ c" with c ≠ 0, the condition is a finite conjunction over the divisor guesses g_i h_j | c: either g_i h_j ∤ c, or X_ij ∉ L(c/(g_i h_j)). The content of an unknown that occurs only in such conditions is a priori unbounded. But only finitely many contents interact with c, and all larger contents make the condition automatic. So one more finite guess (content larger than |c|, or equal to one of its divisors) suffices. ∎

DE also give an EDT0L description of *all* solutions. Composing with the computable maps of Proposition 2.3 gives an effective parametrisation of all integer rank-≤ 2 completions of a given partial matrix. This is a finite union, over guesses, of images of EDT0L languages.

## 3. Correction: complexity

The open question in README.md said that "the cited theorem gives PSPACE per guess". That needs a qualification. The NFA for L(d) has about |d| double cosets, one for each residue pair (a_0, e_0) with a_0 e_0 ≡ 1 (mod |d|). This is exponential in the binary length of d. So:
- with entries written in **unary**, every guess is in PSPACE, and the whole procedure is in PSPACE (the guesses can be cycled through in polynomial space);
- with entries in **binary**, the bound from this route is EXPSPACE.
Whether binary rank-2 integer completion is in PSPACE or even in NP is open.

## 4. Contrast with the rational case (new)

Remark 3.3 of `Proof.md` left rank-2 completion over ℚ open. It is **undecidable**: package RankTwoRationalMatrixCompletionIsUndecidable, pushed after this update. Over ℚ, a rank-2 completion is a configuration of points on ℙ¹(ℚ) with prescribed multi-ratios along the cycles of the bipartite pattern graph. With a vertex at infinity, these constraints define dilations and multiplication, so H10(ℚ) reduces to the problem. Over ℤ the contents are bounded divisors and the point configuration lives on the virtually free group SL_2(ℤ), which is why the problem is decidable there. The exact picture is: over ℤ, ranks 1 and 2 are decidable and rank 3 is undecidable; over ℚ, rank 1 is decidable and rank 2 is already undecidable.
