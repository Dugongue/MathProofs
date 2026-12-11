# Fidelity audit: algebraic complexity, tensors and permanents on Left to Solve (December 2026)

Each item below records:

* the Lean statement as merged in lefttosolve2/open-math-agents;
* the source question;
* the verdict:
  * **faithful**: says what the source asks;
  * **weakened**: a special case or a known sub-claim;
  * **vacuous**: does not address the question;
  * **mistranslated**: says something different.

Two further items have their own packages: WaringRankOfTheThreeByThreeDeterminantIsEighteen (faithful, and a real result) and PermanentOfTheInverseCongruencesModTwentyFour (faithful, and a real result).

## A1. Border rank of 3×3 matrix multiplication (aist-border-rank-3x3-matrix-multiplication, PR #217860)

**Statement.** `HasBorderRankLE 20 ∧ ¬ HasBorderRankLE 16`. Here `HasBorderRankLE r` says that ⟨3,3,3⟩ lies in the Euclidean closure of the tensors of rank ≤ r in ℂ⁹⊗ℂ⁹⊗ℂ⁹.

**Checks.**

* The tensor is `matMul p q s = [p.2 = q.1 ∧ q.2 = s.1 ∧ s.2 = p.1]`. This is Σ e_{ij}⊗e_{jk}⊗e_{ki}, the standard cyclic ⟨3,3,3⟩.
* The rank-≤r set is constructible, so its Euclidean and Zariski closures agree. The definition is therefore the usual border rank.

**Verdict: weakened to known results.** The source problem is "determine R̲(⟨3,3,3⟩)". The statement file itself says that no conjectured value exists, so it records the two known bounds 17 ≤ R̲ ≤ 20. These are Smirnov (2013) and Conner–Harper–Landsberg (arXiv 1911.07981, Forum Math. Pi 2023). The 4948-line proof formalizes Smirnov's 20-term degeneration and the border-apolarity argument of Buczyńska–Buczyński and CHL. As a formalization this is substantial: it appears to be the first machine-checked border-rank lower bound of this strength. Mathematically it proves nothing new. Listing it as a "proof accepted" of an open problem with difficulty 100 overstates it. **The border rank of ⟨3,3,3⟩ is still open in {17, 18, 19, 20}.**

## A2. Permanent of the symmetric group (mo-279754, PR #203203)

**Source.** MathOverflow 279754 observes the following, for the representation-finite Schur-algebra block A with n simple modules and its Schur–Weyl partner B = eAe:

* per(Cartan(A)) gives A001333 (1, 3, 7, 17, 41, …);
* per(Cartan(B)) gives the Pell numbers.

It asks for an explanation and for generalizations.

**Statement.** Both identities for 2 ≤ n ≤ 6, proved by `decide +kernel`.

**Verdict: weakened** to five finite cases. We give the general proof and the explanation.

**Theorem A2.**

1. Let K_m(d₁, …, d_m) be the permanent of the m×m tridiagonal matrix with diagonal d and with all off-diagonal entries equal to 1. Then K_m = d_m K_{m−1} + K_{m−2}, with K₀ = 1 and K₋₁ = 0. Hence K_m is the continuant: the numerator of d₁ + 1/(d₂ + 1/(⋯ + 1/d_m)).
2. For every m ≥ 0, per(cartanB(m)) = Pell(m+1), and for every n ≥ 1, per(cartanA(n)) = Pell(n) + Pell(n−1) = A001333(n).

*Proof.* (1) In a permutation σ with nonzero weight, σ(m) ∈ {m−1, m}. If σ(m) = m, the rest is a permutation of [m−1], with weight d_m K_{m−1}. If σ(m) = m−1, the only index that can map to m is m−1, so σ swaps m−1 and m, and the rest gives K_{m−2}. All signs are +, which is the permanent analogue of the continuant recurrence.

(2) cartanB(m) has every d_i = 2, so the sequence satisfies P_m = 2P_{m−1} + P_{m−2} with P₀ = 1 and P₁ = 2. That is Pell(m+1). cartanA(n) has d = (2, …, 2, 1). Expanding at the last row gives per = 1·P_{n−1} + P_{n−2} = Pell(n) + Pell(n−1). The sequences Pell(n) + Pell(n−1) and A001333(n) satisfy the same recurrence u_{m+2} = 2u_{m+1} + u_m and agree at n = 1, 2 (values 1 and 3). ∎

*Explanation asked for.* Both Cartan matrices are tridiagonal with unit off-diagonal entries, because both quivers are linear. Their permanents are therefore continuants of [2; 2, 2, …] (respectively with a final 1). Those continuants are the convergents of 1 + √2 = [2; 2, 2, …]. Nothing beyond the linear shape of the quiver and the diagonal entries (the composition lengths of the projectives) is involved. Any Brauer-line or linear-quiver algebra with diagonal entries 2 gives Pell numbers.

## A3. Tensor decomposition over 𝔽_q or ℤ (mo-282000, PR #210390)

**Source.** MathOverflow 282000 asks for a polynomial-time algorithm (in n^k log B) that, given T ∈ 𝕂^{n^k×m} and v, finds u₁, …, u_k with v = (u₁⊗⋯⊗u_k)T, or reports that none exist.

**Statement.** For a field K and a, b, c, d ∈ K: ad = bc ⇔ ∃ p, q, r, s with (a, b, c, d) = (pr, ps, qr, qs).

**Verdict: vacuous / mistranslated.** This is the 2×2 rank-one criterion, the special case k = n = 2 with T = I. That case is linear algebra and says nothing about the complexity question. The statement file itself says "It makes no complexity claim". Novelty: trivial.

## A4. How many cap sets are there? (mo-469167, PR #123609)

**Source.** MathOverflow 469167 asks for bounds on the number of maximum cap sets in 𝔽₃ⁿ, recalling Knuth's count 682344 for n = 4.

**Statement.** In 𝔽₃², caps have size ≤ 4, and there are exactly 54 caps of size 4. Proved by `decide +kernel`.

**Verdict: weakened** to n = 2, a finite enumeration. Novelty: trivial. The 54 four-caps of AG(2,3) are classical: complements of the 54 = 9·12/2 point-line flags' … equivalently 9·6 = 54. The asked bounds for general n are untouched.

## A5. The state of the art of the sunflower lemma (mo-115069, PR #205878)

**Statement.** The Erdős–Rado sunflower lemma: an s-uniform family with more than s!(k−1)^s sets contains k sets with pairwise intersections all equal.

**Verdict: faithful** to the lemma the post recalls, but **already known** (Erdős–Rado 1960). The post's actual question asks for the state of the art and a bounded-universe variant, and that is not formalized. The edge cases k = 0 and 1 are harmless with ℕ-subtraction.

## A6. A generalization of Boolean matrix multiplication to order-3 tensors (mo-12775, PR #221886)

**Statement.** For a 3-uniform hypergraph, "∃ i, j, k with T(i,j,k) ∧ A(i,j,k)" ⇔ "H has a K₄^{(3)}". Here T(i,j,k) = ∃ℓ A(i,j,ℓ) ∧ A(j,ℓ,k) ∧ A(ℓ,k,i).

**Verdict: vacuous.** The post states this equivalence as an evident fact and asks for the *name* of the ternary operation T(i,j,k) = Σ_ℓ A(i,j,ℓ)B(j,ℓ,k)C(ℓ,k,i) in the literature. The Lean statement proves the evident fact. Novelty: trivial. The answer to the question as asked is that this operation is, up to index conventions, the ternary product of Mesner and Bhattacharya, "Association schemes on triples and a ternary algebra" (J. Combin. Theory Ser. A, 1990). It is now usually called the Bhattacharya–Mesner (BM) product of 3-tensors.

## Summary

| item | verdict | new mathematics |
|---|---|---|
| A1 border rank ⟨3,3,3⟩ | weakened (known bounds) | none; a large formalization |
| A2 mo-279754 | weakened (n ≤ 6) | general continuant proof (easy) |
| A3 mo-282000 | vacuous | none |
| A4 mo-469167 | weakened (n = 2) | none |
| A5 mo-115069 | faithful to a known lemma | none |
| A6 mo-12775 | vacuous | identification of the operation (BM product) |
| opg-waring-rank-of-determinant | faithful (d = 3) | see the Waring package: WR(det₃) = 18 |
| mo-513259 | faithful | see the permanent-inverse package |
