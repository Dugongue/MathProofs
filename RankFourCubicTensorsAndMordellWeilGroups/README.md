# Rank Four on 3×3×3 Tensors Is a Mordell–Weil Condition: an Audit of the Order Law and an Exact Criterion for the First Arithmetic Cell

Status: Informal, for review.

## Summary

We audit the package RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams line by line and then settle, for smooth determinantal cubics, the cell it left as a conjecture. The order law (matrix-rank charts are the ℤ-algebraic sets, 3-tensor rank charts are the ℤ-Diophantine sets, border-rank charts stay algebraic) survives. Two small statements need repair: the separation of orders 2 and 3 by {0, 1} fails over 𝔽₂, and the number-field case of the universal chart tensor cites the wrong theorem. The decidability of rank ≤ 3 over ℚ had already been proved in two earlier repository packages, so it does not settle an open cell. Theorem 6.3 (σ₄ is the 2-torsion locus) is correct, but its equality part leaned on a recalled monodromy argument and never checked that σ₄ meets the smooth locus. It also follows from Bhargava–Ho's orbit classification of 3×3×3 cubes combined with Strassen's degree-9 equation. **Conjecture 6.6 is false.** Main new result: for a K-rational 3×3×3 tensor T whose determinantal cubic C_T is smooth, **rank_K T ≤ 4 holds exactly when the Jacobian class L_T is 2-torsion, C_T has a K-point, and the Mordell–Weil group E(K) of E = Jac(C_T) has at least 8 elements.** There is one boundary case, E(K) ≅ ℤ/6, where an explicit class condition decides. Consequences: (i) the integer tensor T₁ with seven entries ±1 and C_T: y² = x³ − x has rank 5 over ℚ but rank 4 over ℝ, every ℚ_p, ℚ(i) and ℂ. This is a failure of the local–global principle for tensor rank in the smallest format where one can occur, and it answers the package's open question 2 even with C_T(ℚ) ≠ ∅. (ii) For every elliptic curve y² = x³ + ax + b over ℚ with a rational 2-torsion point there is an explicit integer 3×3×3 tensor whose rational rank is ≤ 4 iff |E(ℚ)| ≥ 6. So deciding rank_ℚ ≤ 4 is at least as hard as deciding positivity of Mordell–Weil ranks for such curves, and on smooth 3×3×3 tensors it is Turing-reducible to computing Mordell–Weil ranks. (iii) On the smooth locus, border rank 4 and rank 4 coincide over every algebraically closed field of characteristic ≠ 2.

## Accuracy audit of RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams

| Item | Verdict | Correction / comment |
|---|---|---|
| 1.1 Order 2: matrix-rank charts = ℤ-algebraic sets | CORRECT | Known in substance (Valiant's branching-program form of the determinant). The Cramer/ABP argument checks over every field. |
| 1.2 Single occurrence: {0,1} is never an order-2 chart "over any field" | OVERSTATED | Over 𝔽₂, {0,1} = K is the chart of a constant family. Correct statement: over every field with at least 3 elements. The multi-affine description and the trichotomy ∅ / prime-field point / K are correct. |
| 1.3 Order 3 with one pin row per parameter | CORRECT (modulo Ganz, as stated) | Checked against D. Ganz, Hexagon 2612.03193, Theorem "Four entries per slice", its gate table and its closing proof. The pin (A₀ + A_θ, θA₀ + U_θ) is Ganz's unit test (A₀ + A_u, A₀ + U_u) with θ in place of 1. Facts used: forcing at affine dimension b; survival of the fallback quotient that keeps the anchors other than A₀ (it kills A₀ and every U, hence the pin output); and the projective optimum b (extra pairs only add constraints, and the spare quotient kills the pin's g and h). All three hold. Slice support ≤ 4. |
| 1.4 Saturation; orders ≥ 4 add nothing; border-rank charts algebraic | CORRECT | Here "border rank" means Zariski border rank over K̄. Euclidean border rank over ℝ gives semialgebraic charts instead. |
| 1.5 Ring version | Not re-derived | Status unchanged (modulo Ganz's retraction theorem). |
| 2.1 Universal chart tensor over ℚ, number fields, ℤ, O_K | CORRECT WITH GAP (citation) | Over a number field K the proof needs ℤ Diophantine in K. That is Bhargava–Burungale (arXiv 2612.08971, Cor. 1.4) together with the statements of Alpöge et al., not Koymans–Pagano or Alpöge–Bhargava–Ho–Shnidman, whose theorem concerns O_K. Over ℚ (Bhargava–Burungale, arXiv 2611.16130) and over O_K the citations are right. |
| 2.2, 2.3 Vacuity and invisibility | CORRECT | Soft statements, proofs as given. |
| 3.1 Converse by field type | CORRECT | |
| 3.2 "Only universal laws" | CORRECT as an informal summary | "Nothing else holds over ℚ" is a slogan, not a theorem. |
| 4.1–4.7 Array rank | CORRECT | The Dilworth example (widths 3 against level counts 2, 2) and the 2-parameter field-rank argument check. |
| 5.1 H10 chart bound | CORRECT | Exact value open, as stated. |
| 5.3 Incidence chart | CORRECT modulo the cited pairs | Ganz 2612.00860 Question 8.5 lists exactly (4,5), (5,4), (3,7), (5,3), (3,5). |
| 6.1 rank_K ≤ 3 decidable | CORRECT; ALREADY IN THE REPOSITORY | TensorRankOverFunctionFieldsOfPositiveCharacteristic, Theorem 4(a) (ℚ, number fields, 𝔽_q(t)), and RationalRankSmallFormats (rank ≤ 4 decidable outside 3×3×3), both published earlier. So the "Correction to a companion package" settles nothing new. The proof here differs (root-finding only, no isotropy test) and is fine, with two slips. In case (2,2,2) the sub-case "regular pencil with no invertible member" is empty over every field, because a nonzero binary quadratic has at most 2 zeros on P¹(K). In case (3,3,3) the 4×4×4 grid needs \|K\| ≥ 4, and 𝔽₂, 𝔽₃ are handled by enumeration. |
| 6.2 Point obstruction | CORRECT | Known in substance (nonsingular bilinear maps). |
| 6.3(a) rank_K̄ ≤ 4 ⇒ 2L_T = 0 | CORRECT WITH GAP | "deg A = deg B = 3" and the non-vanishing of the section b₁·κ are asserted without proof. Repaired in Lemma 1 below. |
| 6.3(b) σ₄ ∩ smooth = Z₂ | CORRECT WITH GAP; ALREADY KNOWN in substance | The proof never shows σ₄ ∩ {smooth} ≠ ∅, and the irreducibility of Z₂ (monodromy) is only recalled. Theorem 3 below proves the equality, and more, with neither. It also follows from Bhargava–Ho (arXiv 1306.4424, §3.3, the point P = (d₆, ±d₉)) together with Strassen's degree-9 equation and Vinberg's invariant ring (char ∤ 6); see Remark 3.2. |
| 6.4 Two arithmetic conditions | CORRECT | Both conditions are necessary. They are not sufficient (Theorem 4). |
| 6.5 ℚ₅ example | CORRECT | All steps check: 5-adic insolubility, the 2-torsion point (X/Z)³ = −375 with −3 a cube in ℤ₅, Br(C/K) killed by 3, Ishitsuka Thm 5.2 (this is also his Cor. 7.4). The "modulo 6.3(b)" is removed by Theorem 3. |
| 6.6 Conjecture: rank_K ≤ 4 ⟺ σ₄ and C_T(K) ≠ ∅ | **FALSE** | Counterexample T₁ over ℚ (Theorem 4). Correct statement: Theorem 2. |

### On a published summary of these results

| Claim of the summary (paraphrased) | Rating | Correct version |
|---|---|---|
| Matrices ↔ algebraic sets, 3-tensors ↔ Diophantine sets; one extra ∃ "is the exact threshold where computability breaks down" | OVERSTATED | The dictionary is right (1.1, 1.3). But over ℂ, ℝ and 𝔽_q both kinds of chart are decidable. Undecidability appears only over fields whose existential theory is undecidable, such as ℚ and number fields. |
| "Over ℂ geometry dictates complexity; over ℚ arithmetic completely overrides geometry; identical asymptotic spectral data at opposite extremes" | OVERSTATED | What is proved: over ℚ, rank charts are exactly the c.e. sets, while the border-rank skeleton is the same algebraic set. No asymptotic-spectrum statement about ℂ versus ℚ rank is made. Theorem 4 sharpens the point: T₁ has identical rank over every completion of ℚ and still a different rank over ℚ. |
| Rank ≤ 3 decidable over ℚ; "pinning the first possible undecidable rank at 4 isolates the exact minimal complexity required for universal computation" | OVERSTATED | Only r*(ℚ) ≥ 4 is known, and it was known before the package. The rank-4 cell of 3×3×3 is now shown to be a Mordell–Weil question (Theorems 2, 5). It is not known to be undecidable, and it is decidable if Mordell–Weil ranks are computable. So the least undecidable rank may well be larger than 4. |
| The 3×3×3 rank-4 cell ties tensor decomposition to elliptic curves "and Selmer groups" | OVERSTATED | The package ties it to rational points of genus-one curves and to rational 2-torsion. Theorem 2 makes the tie exact through the order of the Mordell–Weil group. Selmer groups enter only through descent algorithms. |
| "Hilbert's tenth problem over ℚ (one of the biggest open problems)" placed on an affine line | WRONG | H10 over ℚ is settled: ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130). The package uses this as an input, and the affine-line result is unconditional because of it. |
| A "periodic table and impossibility boundary"; foundational if the cited preprints hold | OVERSTATED | The package itself proves that the universal-section form of the thesis is vacuous (2.2) and that "tensor geometry locates arithmetic boundaries" is false (3.2). The forward half of the order law depends on Ganz 2612.03193. The rest is elementary or classical. |

## New results

| # | Result | Status |
|---|---|---|
| L1 | For smooth C_T and any rank-4 decomposition, the six edge points are distinct K-points, the lines {c_i = 0} form an inscribed complete quadrilateral of C_T, and L_T = [p₁₂ − p₃₄] is the difference of opposite vertices | PROVED |
| T2 | **Exact criterion.** K any field, T ∈ K³⊗K³⊗K³ with C_T smooth, E = Jac(C_T). rank_K T ≤ 4 ⟺ (i) 2L_T = 0, (ii) C_T(K) ≠ ∅, (iii) \|E(K)\| ≥ 8, or E(K) ≅ ℤ/6 and h̄ = 0 (defined in §2) | ⇒ PROVED; ⇐ PROVED MODULO Ishitsuka 1512.05167 Thm 5.2 |
| T3 | Over every algebraically closed field of characteristic ≠ 2, on the smooth locus: border rank ≤ 4 ⟺ rank = 4 ⟺ 2L_T = 0. Hence σ₄ ∩ {smooth} = Z₂, with no monodromy input | PROVED MODULO Ishitsuka Thm 5.2 (classical over K̄: Beauville) |
| T4 | Conjecture 6.6 is false: T₁ (seven entries ±1, C: y²z = x³ − xz²) has C(ℚ) ≠ ∅, T₁ ∈ σ₄, rank_ℚ T₁ = 5. rank_K T₁ = 4 for K = ℝ, every ℚ_p, ℚ(i), ℂ: a local–global failure for tensor rank in format 3×3×3, the smallest possible | rank_ℚ = 5 PROVED; local ranks PROVED MODULO Ishitsuka Thm 5.2; minimality of format PROVED MODULO the repository's Hasse principle for pencils |
| T4′ | A ℚ-rational 3×3×3 tensor with C_T(ℚ) = ∅, T ∈ σ₄ and rank_ℚ ≥ 5 (C: 5x³ + y³ − 50z³ = 0) | PROVED MODULO Ishitsuka Thm 5.2, Cor. 7.4 and the classical Jacobian of a diagonal cubic |
| T5 | For E: y² = x³ + ax + b over ℤ with a rational root λ of x³ + ax + b, the explicit integer tensor T_{a,λ} satisfies rank_ℚ T_{a,λ} ≤ 4 ⟺ \|E(ℚ)\| ≥ 6 ⟺ rank E(ℚ) ≥ 1 or \|E(ℚ)_tors\| ≥ 6 | PROVED MODULO Ishitsuka Thm 5.2 |
| C6 | Deciding rank_ℚ ≤ 4 is at least as hard as deciding rank E(ℚ) ≥ 1 for curves with E(ℚ)_tors ∈ {ℤ/2, ℤ/4, (ℤ/2)²}. Conversely, on smooth 3×3×3 tensors it is Turing-reducible to computing Mordell–Weil ranks. So mixing in Mordell–Weil positivity first happens at r = 4, the least rank where it can | PROVED MODULO Ishitsuka Thm 5.2 and Ganz 2612.00860 Thm 3.3 |
| Q | rank_ℚ ≤ 4 for concise 3×3×3 tensors with singular C_T is decidable | CONJECTURE |

---

## 1. Rank-4 decompositions and inscribed quadrilaterals

Notation. T ∈ X⊗Y⊗Z with dim = 3, viewed as a linear map ξ ↦ T(ξ) from Z* to 3×3 matrices, with image W. C_T = {det T(ξ) = 0} ⊂ P(Z*) ≅ P², with hyperplane class H. Assume C_T is smooth. Then T is concise: a common kernel would make det ≡ 0, and dim W < 3 would make C_T a cone. Every T(ξ) with ξ ∈ C_T has rank exactly 2, because rank ≤ 1 points are singular points of C_T. Let κ(ξ), λ(ξ) be the right and left kernels, A = κ*O(1), B = λ*O(1). Writing adj T(ξ) = u(ξ)v(ξ)ᵀ on C_T gives A ⊗ B ≅ O_C(2). Following the audited package, L_T := A(−1) ∈ Pic⁰(C_T).

Rank ≤ 4 means: W lies in the span of four rank-one K-matrices. Write T(ξ) = Σ_{i≤4} c_i(ξ) E_i with E_i = a_i b_iᵀ, all defined over K. As in the audited proof, the E_i are independent (else rank ≤ 3 and C_T is three lines), and P(W) meets each edge line P⟨E_k, E_l⟩ in exactly one point p_kl = tE_k + t′E_l with tt′ ≠ 0. That point is K-rational, since P(W) and the edge line are. Also a_k ∦ a_l and b_k ∦ b_l, since otherwise T(p_kl) would have rank one. The six points are distinct.

**Lemma 1.** (a) The four linear forms c_i are pairwise independent and no three vanish at a common point. So the lines ℓ_i = {c_i = 0} ⊂ P(Z*) form a complete quadrilateral defined over K. Its six vertices are the p_kl: ℓ_i ∩ ℓ_j = p_kl with {i,j,k,l} = {1,2,3,4}. (b) Each ℓ_i meets C_T in exactly its three vertices, so H ~ p_kl + p_km + p_lm for {k,l,m} = {1,2,3,4} ∖ {i}. (c) deg A = deg B = 3, and A ~ p₁₂ + p₁₃ + p₁₄. (d) L_T ~ p₁₂ − p₃₄ ~ p₁₃ − p₂₄ ~ p₁₄ − p₂₃, and this class is nonzero and 2-torsion.

*Proof.* (a) At ξ with c_k(ξ) = c_l(ξ) = 0, T(ξ) lies in the span of the other two E's. If c_k ∥ c_l, a whole line of P(W) would lie on an edge line, contradicting uniqueness of p. If three c's vanish at ξ, then T(ξ) is a multiple of one E, a rank-one point, which is impossible on smooth C_T. (b) The three vertices on ℓ_i are distinct points of C_T, and a line meets a cubic in three points.
(c) κ(p_kl) = [b_k × b_l]. The b's span (conciseness), so some b₁, b_j, b_k are independent, and then (b_j × b_k)·b₁ ≠ 0. Hence the section b₁·κ of A does not vanish identically. Its divisor is effective and contains p₁₂ + p₁₃ + p₁₄, so deg A ≥ 3. Likewise deg B ≥ 3 (left kernels a_k × a_l). Since deg A + deg B = 6, both degrees are 3 and A ~ p₁₂ + p₁₃ + p₁₄.
(d) By (b), H ~ p₁₃ + p₁₄ + p₃₄. Subtracting from (c) gives A − H ~ p₁₂ − p₃₄. The other two expressions follow the same way, using A ~ p₁₂ + p₂₃ + p₂₄ etc. by symmetry. Adding the relations for ℓ₃, ℓ₄ and for ℓ₁, ℓ₂ gives 2p₁₂ ~ 2p₃₄. The class is nonzero because distinct points on a genus-one curve are not linearly equivalent. ∎

This reproves 6.3(a) and closes its gap. It also identifies L_T concretely: L_T is translation from a vertex to the opposite vertex.

**Lemma 2 (cubics through a quadrilateral).** Let ℓ₁, …, ℓ₄ be K-lines with no three concurrent, and c_i their equations. The cubic forms vanishing at the six vertices form the 4-dimensional K-space spanned by the products Π_{j≠i} c_j.
*Proof.* Change coordinates over K so that c₁, c₂, c₃, c₄ ∝ X, Y, Z, X+Y+Z. A cubic through the coordinate points has no X³, Y³, Z³ terms. Through [0:1:−1], [1:0:−1], [1:−1:0] the coefficients of Y²Z and YZ² agree, and so do those of X²Z, XZ² and of X²Y, XY². The remaining four coefficients are free, and the four products are independent members. ∎

## 2. The exact criterion

Let C = C_T be smooth with C(K) ≠ ∅. Fix O ∈ C(K), so that C(K) ≅ E(K) via P ↦ [P − O]. Let h = [H − 3O] ∈ E(K), d = L_T, and Ḡ = E(K)/⟨d⟩. If |Ḡ| = 3, the image h̄ of h in Ḡ does not depend on O, because changing O moves h by an element of 3E(K).

**Theorem 2.** Let K be any field and T ∈ K³⊗K³⊗K³ with C_T smooth. Then rank_K T ≤ 4 if and only if
(i) 2L_T = 0, (ii) C_T(K) ≠ ∅, and (iii) |E(K)| ≥ 8 (possibly infinite), or E(K) ≅ ℤ/6 and h̄ = 0.

*Proof of ⇒.* Lemma 1 gives (i) and six distinct points of C(K), so (ii). Put u = p₁₂, v = p₁₃, w = p₁₄ in E(K). By Lemma 1(d) the opposite vertices are u + d, v + d, w + d. The line ℓ₄ ∋ p₁₂, p₁₃, p₂₃ gives u + v + (w + d) = h. The six points are distinct, so ū, v̄, w̄ ∈ Ḡ are pairwise distinct with ū + v̄ + w̄ = h̄. This needs |Ḡ| ≥ 3. If |Ḡ| = 3, they are all of Ḡ and sum to 0, so h̄ = 0. Since d has order 2, |E(K)| = 2|Ḡ|. A group of order 6 with an element of order 2 and a quotient of order 3 is ℤ/6.

*Proof of ⇐.* Let d = L_T.
Step 1 (group lemma): every g ∈ Ḡ is a sum of three distinct elements when |Ḡ| ≥ 4. Infinite Ḡ is allowed, because Ḡ[2] is finite (it lies in the image of E[4]). Fix a with a ≠ g if Ḡ is an elementary 2-group, and a arbitrary otherwise. Then t is bad iff t = a, t = g − 2a, or 2t = g − a. There are at most 2 + |Ḡ[2]| bad t. The count is 2 for an elementary 2-group, and at most 2 + |Ḡ|/2 < |Ḡ| otherwise when |Ḡ| ≥ 5. For Ḡ ≅ ℤ/4 the complements of singletons give every sum. When |Ḡ| = 3 the only triple sums to 0. So (iii) gives ū, v̄, w̄ distinct with sum h̄. Lift to u, v and put w = h + d − u − v, a lift of w̄.
Step 2 (the quadrilateral): u, v, w, u+d, v+d, w+d are six distinct points of C(K). Using "three points are collinear iff their sum is h" and 2d = 0, the lines through {u, v, w+d}, {u, w, v+d}, {v, w, u+d} and {u+d, v+d, w+d} are four K-lines. Their pairwise intersections are the six points, and no three of them are concurrent. Call this quadrilateral Q. Its opposite vertices differ by d.
Step 3 (a rank-4 tensor on Q): by Lemma 2, the equation of C is F = Σ ν_i Π_{j≠i} c_j with ν_i ∈ K. All ν_i ≠ 0, since otherwise F has a linear factor. Put
  T′ = Σ_{i≤3} ν_i^{-1} e_i⊗e_i⊗c_i + ν₄^{-1} j⊗j⊗c₄,  j = e₁+e₂+e₃.
By the matrix determinant lemma, det T′(ξ) = (Π_i ν_i^{-1})·F(ξ). So C_{T′} = C, rank_K T′ ≤ 4, and the decomposition's quadrilateral is Q. By Lemma 1(d), L_{T′} = [vertex − opposite vertex] = d = L_T.
Step 4 (descent): by Ishitsuka (arXiv 1512.05167, Thm 5.2; over K̄ this is Beauville's theorem), linear determinantal representations of C over K are classified up to M ↦ PMQ with P, Q ∈ GL₃(K) by K-isomorphism classes of non-effective degree-0 line bundles. The bundle attached by Ishitsuka is the cokernel bundle twisted by O(−1). It equals B(−1) = −L_T, because A + B = 2H. Since C(K) ≠ ∅, isomorphism classes are just points of E(K). So T and T′ are GL₃(K)²-equivalent, and rank_K T = rank_K T′ ≤ 4. ∎

**Corollary 2.1.** If C_T(K) ≠ ∅ and L_T ∈ E[2], the only further information that rank_K ≤ 4 sees is the size of E(K) (plus one class in the ℤ/6 case). Over ℚ, by Mazur's torsion theorem: if 2L_T = 0 and C_T(ℚ) ≠ ∅, then rank_ℚ T ≤ 4 holds automatically unless E(ℚ)_tors ∈ {ℤ/2, ℤ/4, (ℤ/2)², ℤ/6}. In those four cases it holds iff rank E(ℚ) ≥ 1 (or, for ℤ/6, iff rank ≥ 1 or h̄ = 0).

## 3. The geometric case: border rank and rank agree on the smooth locus

**Theorem 3.** Let K be algebraically closed of characteristic ≠ 2 (the restriction only serves to have the smooth example T₁) and T ∈ K³⊗K³⊗K³ with C_T smooth. Then brank T ≤ 4 ⟺ rank T = 4 ⟺ 2L_T = 0. Hence σ₄ ∩ {C_T smooth} = Z₂ = {2L_T = 0}.
*Proof.* E(K) is infinite and C(K) ≠ ∅, so Theorem 2 gives rank ≤ 4 ⟺ 2L_T = 0. Rank ≤ 3 is impossible, because C_T would be three lines; so the rank is 4. If brank T ≤ 4: σ₄ is irreducible, being a secant variety of an irreducible variety. Its rank-≤4 points contain a dense open subset. The smooth locus is open, and nonempty on σ₄: T₁ of Theorem 4 has smooth C_T and rank 4 over K by the first sentence of this proof. So rank-4 smooth points are dense in σ₄ ∩ {smooth}. On the smooth locus, T ↦ L_T is a morphism to the relative Jacobian, so {2L_T = 0} is closed there, and it contains that dense set by Lemma 1. Conversely, 2L_T = 0 gives rank 4. ∎

**Remark 3.1.** This removes from 6.3(b) the recalled facts (dim σ₄ = 26, irreducibility of Z₂ by monodromy) and the unproved nonemptiness of σ₄ ∩ {smooth}. It also shows more than the audited statement: smooth tensors of border rank 4 have rank 4.

**Remark 3.2 (prior work).** In characteristic ∤ 6, Bhargava and Ho (arXiv 1306.4424, Thm 3.1 and §3.3) classify nondegenerate GL₃³-orbits of 3×3×3 cubes by (C, degree-3 bundle, P, P′ = −P). They write the SL₃³-invariants as d₆, d₉, d₁₂, with P = (d₆, ±d₉) on y² = x³ + d₁₂x + d₁₈. So {d₉ = 0} ∩ {nondegenerate} = {P ∈ E[2]}. Strassen's σ₄ is an SL₃³-stable irreducible hypersurface of degree 9 (recall), and d₉ spans the degree-9 invariants (Vinberg, recall). So σ₄ = {d₉ = 0}. For rank-4 tensors the translation P is vertex-to-opposite-vertex: start at p₁₂, go to κ(p₁₂) = b₁×b₂, to the left kernel a₃×a₄ = λ(p₃₄), and land at p₃₄. So P = ±L_T. This gives a second proof of Theorem 3 in characteristic ∤ 6. The arithmetic statements of §2 and §4 go beyond the orbit classification.

## 4. Explicit examples over ℚ

**Theorem 4 (counterexample to Conjecture 6.6; Hasse failure for rank).** Let T₁ ∈ ℤ³⊗ℤ³⊗ℤ³ be given by
  T₁(ξ) = [[X₀, −X₁, 0], [0, X₀, X₂], [−X₁, −X₂, −X₀]],  ξ = (X₀, X₁, X₂),
that is, seven entries ±1. Then:
1. det T₁(ξ) = X₁²X₂ − X₀³ + X₀X₂², so C = C_{T₁} is the smooth Weierstrass cubic y² = x³ − x, with O = [0:1:0] ∈ C(ℚ).
2. L_{T₁} = [P − O] with P = (0, 0), a nonzero 2-torsion class. So T₁ ∈ σ₄ and T₁ has border rank 4.
3. rank_ℚ T₁ = 5.
4. rank_K T₁ = 4 for K = ℝ, every ℚ_p, ℚ(i) and ℂ.

*Proof.* (1) Expand along the first row. Smoothness: x³ − x has distinct roots.
(2) The right kernel of T₁(ξ) is r₁ × r₂ = (−X₁X₂, −X₀X₂, X₀²). On C: div(X₂) = 3O, div(X₁) = P + (1,0) + (−1,0), and div(X₀) = 2P + O (the line x = 0 is tangent at the 2-torsion point P). So the three coordinate sections have divisors P + (±1,0) + 3O, 2P + 4O and 4P + 2O. Their common part is P + 2O, so A ~ 2H − P − 2O ~ 4O − P, and L_T = A − H ~ O − P ~ P − O.
(3) Lower bound: E(ℚ) = {O, (0,0), (±1,0)} has order 4. This is Fermat's theorem that 1 is not a congruent number, which gives rank 0, together with the torsion (ℤ/2)². So (iii) fails, and Theorem 2 (⇒, which does not use Ishitsuka) gives rank_ℚ T₁ ≥ 5. Upper bound: on the line X₁ = 0 the cubic restricts to −X₀(X₀ − X₂)(X₀ + X₂), with three distinct rational roots, and T₁(1,0,0) = diag(1,1,−1) is invertible. So the pencil {T₁(ξ) : X₁ = 0} is simultaneously diagonalisable over ℚ and lies in the span of three rational rank-one matrices. Adding T₁(0,1,0) = −E₁₂ − E₃₁ (rank 2) gives the whole slice space inside a span of five rational rank-one matrices.
(4) C(K) ∋ O. E(ℝ) and E(ℚ_p) are infinite. E(ℚ(i)) contains O, (0,0), (±1,0), (i, ±(1−i)), (−i, ±(1+i)), which is 8 points. Apply Theorem 2 (⇐). ∎

*Why 3×3×3 is the smallest format for this.* A format with a side 1 is a matrix format, where rank does not depend on the field. In a format with a side 2 (pencils), the Grigoriev–Ja'Ja' rank formula makes rank depend only on whether invariant polynomials split into distinct linear factors. A polynomial that splits completely over every ℚ_p splits over ℚ (Chebotarev), so the local–global principle holds there (as recorded in the repository package TensorLocalGlobalAndPadicClosures). So every Hasse failure for rank needs all sides ≥ 3, and T₁ realises one in 3×3×3. The previously known example had format 4×4×8.

**Theorem 4′ (pointless curve over ℚ).** Let C: 5x³ + y³ − 50z³ = 0. (a) C(ℚ₅) = ∅: for a primitive solution, reduction mod 5 gives 5 | y; then mod 25, 5 | x; then mod 125, 5 | z. (b) Jac(C) ≅ X³ + Y³ − 250Z³ (the Jacobian of a diagonal cubic, Selmer/Cassels, recall). It has the rational point [5:5:1], which is 2-torsion because the tangent there passes through the flex [1:−1:0] (the polar condition X² = Y²). (c) For a 2-torsion L, δ(L) = δ(3L) = 3δ(L) = 0 in Br(C/ℚ), which is killed by 3. So Ishitsuka's Cor. 7.4 gives T ∈ ℚ³⊗ℚ³⊗ℚ³ with C_T = C and L_T 2-torsion. Then T ∈ σ₄ (Theorem 3), rank_ℚ T ≥ 5 and rank_{ℚ₅} T ≥ 5 (Prop. 6.2 of the audited package), and rank_ℝ T = 4. This is the tensor asked for in the audited package's open question 2. Theorem 4 shows the phenomenon even when C(ℚ) ≠ ∅.

**Theorem 5 (an explicit Mordell–Weil family).** Let a, b, λ ∈ ℤ with λ³ + aλ + b = 0 and 4a³ + 27b² ≠ 0, and let E: y² = x³ + ax + b. Put
  T_{a,λ}(ξ) = [[X₀ − λX₂, −X₁, 0], [0, X₀ + λX₂, X₂], [−X₁, (a+λ²)X₂, −X₀]].
Then det T_{a,λ} = X₁²X₂ − X₀³ − aX₀X₂² − bX₂³, and L_T = [(λ,0) − O]. Moreover
  rank_ℚ T_{a,λ} ≤ 4 ⟺ |E(ℚ)| ≥ 6 ⟺ rank E(ℚ) ≥ 1 or |E(ℚ)_tors| ≥ 6.
*Proof.* The determinant follows by expanding along the first row and using λ³ + aλ = −b. This is Galinat's representation as quoted by Ishitsuka, §7, with μ = 0. The kernel computation of Theorem 4(2) goes through verbatim: the sections are −X₁X₂, −(X₀ − λX₂)X₂ and (X₀ − λX₂)(X₀ + λX₂), with common part P + 2O. So L_T = [P − O]. In the Weierstrass embedding O is a flex, so h = [H − 3O] = 0 and the ℤ/6 clause of Theorem 2 always holds. So (iii) reads |E(ℚ)| ≥ 6. By Mazur, |E(ℚ)_tors| ≥ 6 or rank ≥ 1 is the same condition. ∎

**Corollary 6 (the rank-4 cell over ℚ).**
(a) Deciding rank_ℚ ≤ 4 for integer 3×3×3 tensors is at least as hard as deciding whether rank E(ℚ) ≥ 1 for elliptic curves over ℚ with E(ℚ)_tors ∈ {ℤ/2, ℤ/4, (ℤ/2)²}, by the many-one reduction E ↦ T_{a,λ}. Torsion is computable, so this is a reduction of a problem not known to be decidable.
(b) On tensors with smooth C_T, rank_ℚ ≤ 4 is Turing-reducible to computing Mordell–Weil ranks. Test (i) by computing L_T. Decide C_T(ℚ) ≠ ∅, which is Turing-equivalent to RANK (Ganz, Hexagon 2612.00860, Thm 3.3, folklore). If a point exists, find one by search, compute E, its torsion, its rank (oracle) and h̄.
(c) With the repository result that rank ≤ 4 is decidable over number fields for every concise format other than 3×3×3 (RationalRankSmallFormats): if Mordell–Weil ranks are computable (for example if Tate–Shafarevich groups are finite, a conjecture) and the singular 3×3×3 cell is decidable, then rank_ℚ ≤ 4 is decidable and r*(ℚ) ≥ 5. In the earlier repository map, Mordell–Weil positivity first appeared at r = 7 (format 7×3×4). Theorem 5 moves it to r = 4, the least rank where it can appear, since r ≤ 3 is decidable.

*Status of each step.* The ⇒ half of Theorem 2, rank_ℚ T₁ = 5 and the lower bounds are self-contained. Every "≤ 4" conclusion uses Ishitsuka Thm 5.2 (descent from K̄ to K of the Beauville correspondence) and nothing else.

## 5. Formats 2×n×n and 3×3×n at rank 4

Pencils (2×b×c) have rank given by the Grigoriev–Ja'Ja' formula, decidable over ℚ for every r. For 3×3×4, 3×4×4 and 4×4×4 at r = 4 the repository package RationalRankSmallFormats gives decidability. The 3×4×4 and 4×4×4 cases also follow from the simultaneous-diagonalisation argument of 6.1: an invertible M in the slice space, and M⁻¹W commuting and K-diagonalisable. So, at r = 4 over ℚ, everything outside concise 3×3×3 is decidable. On concise 3×3×3 the smooth part is exactly Theorems 2 and 5, and only the singular part remains.

## Open questions

1. (Conjecture Q) Decidability of rank_ℚ ≤ 4 for concise 3×3×3 tensors with singular or vanishing determinantal cubic: nodal and cuspidal cubics, reducible cubics, and det ≡ 0 (compression spaces and the 3×3 skew-symmetric space). The generalized Jacobian is ℚ-rational (𝔾_m, a norm torus or 𝔾_a), so we expect decidability.
2. Is rank_ℚ ≤ 4 Turing-equivalent to RANK, rather than merely at least as hard as rank positivity on curves with rational 2-torsion?
3. An explicit numerical upper bound for r*(ℚ) from the fixed-format constructions.
4. What does rank ≤ 5 on 3×3×3 over ℚ see? The argument of Theorem 4(3) gives rank_ℚ T ≤ 5 whenever some rational line meets C_T in three distinct rational points and C_T has a fourth rational point off that line. Is rank_ℚ ≤ 6 for every 3×3×3 tensor over ℚ?
5. The analogue of Theorem 2 for n×n×3 with smooth determinantal curves of genus (n−1)(n−2)/2: rank n+1 decompositions and inscribed configurations.

## Credits

- D. Ganz, *Changing the Domain of a Mathematical Problem*, Hexagon 2612.03193 (gadget "Four entries per slice", checked against the source); *The decidability frontier of Diophantine problems*, Hexagon 2612.00860 (Thm 3.3, Question 8.5).
- Y. Ishitsuka, arXiv 1512.05167 (Thm 5.2, Lemma 4.2, Prop. 7.1, Cor. 7.4, and Galinat's representations in §7); A. Beauville, *Determinantal hypersurfaces* (the algebraically closed case).
- M. Bhargava and W. Ho, *Coregular spaces and genus one curves*, arXiv 1306.4424 (Thm 3.1, §3.3); E. B. Vinberg (invariants of 3×3×3); V. Strassen (degree-9 equation of σ₄, recall).
- B. Mazur (torsion theorem); Fermat (1 is not congruent); E. S. Selmer and J. W. S. Cassels (Jacobians of diagonal cubics, recall); D. Grigoriev and J. Ja'Ja' (pencil rank).
- M. Bhargava and A. Burungale, arXiv 2611.16130 and 2612.08971; P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman; L. G. Valiant.
- Repository packages: RankChartsAreDiophantineChartsAndTheArrayRankOfPhaseDiagrams (audited), TensorRankOverFunctionFieldsOfPositiveCharacteristic, UniversalEngineTopFiftyCrossingsII / RationalRankSmallFormats, TensorLocalGlobalAndPadicClosures, FixedFormatRationalTensorRankIsUndecidable.
