# The Hasse defect of rational tensor rank is undecidable in a fixed format

## Headline

**Theorem A.** There are a fixed format n₁×n₂×n₃, an integer r and integer tensors T(c), c ∈ N, with entries polynomial in c, such that for every c:
- the rank of T(c) is exactly r over R, over every Q_p, over every Z_p, over the adele ring A_Q, over Q(√2) and over the Laurent series field Q((ε));
- the border rank of T(c) over Q is at most r.

The rank over Q equals r exactly when c lies in a fixed Σ⁰₁-complete set 𝒦; otherwise it is at least r+1.

So the set of c where the Hasse principle holds for rank is Σ⁰₁-complete, and the set where it fails is Π⁰₁-complete. Rational rank cannot be decided even when every local rank, the adelic rank and an upper bound for the rational border rank are known. The obstruction is therefore not purely local–global. Two further versions hold:
- **Integral rank.** Here the result is unconditional: R_Z(T_Z(c)) = r exactly when c ∈ 𝒦, while R_R = R_{Z_p} = r for every p.
- **Waring rank of cubic forms** in a fixed number of variables.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | Lemma (or-gadget). The fixed family G⁰ ∪ {y − c} has a zero in a domain S iff the original system does, or the Lind–Reichardt affine curve has an S-point, or E: w₂² = w₁³ − w₁ has an S-point with w₂ invertible | PROVED |
| 2 | Lemma (gadget points). The Lind–Reichardt curve 2u₁² = u₂⁴ − 17 has points over R, every Z_p and Q(√2), and none over Q. The curve w₂² = w₁³ − w₁ with w₂ ≠ 0 has a Q((ε))-point and no Q-point | PROVED (classical inputs: Lind–Reichardt, Fermat, Weil) |
| 3 | **Theorem A.** In a fixed format: rank r over R, every Q_p, every Z_p, A_Q, Q(√2) and Q((ε)), and B_Q ≤ r, for all c. Over Q the rank is r iff c ∈ 𝒦, and ≥ r+1 otherwise. The Hasse locus is Σ⁰₁-complete and the failure locus Π⁰₁-complete | PROVED (uses Z Diophantine in Q, Bhargava–Burungale, treated as established) |
| 4 | **Theorem A_Z.** The same statement for rank over Z against rank over R and every Z_p | PROVED, unconditional |
| 5 | Corollary. Waring rank (with coefficients) of cubic forms f_c in a fixed number of variables: equal to r′ over R, every Q_p, Q(√2) and Q((ε)); equal to r′ over Q iff c ∈ 𝒦 | PROVED (as 3) |
| 6 | Proposition. Asymptotically the Hasse principle always holds: R̃_Q(X) = R̃_{Q_v}(X) = R̃_C(X) for every rational tensor X. On the family of Theorem A, R̃_Q(T(c)) ≤ B_Q(T(c)) ≤ r for all c | PROVED |
| 7 | Proposition. 3×3×6 dictionary. Take a rational 3×3×3 cube whose curve D ⊂ P²×P² is a smooth transversal linear section. Its 3×3×6 complement tensor has rank and border rank 6 over every field over which D has infinitely many points, and border rank ≥ 7 over every field over which D has none. So an everywhere locally soluble D with D(Q) = ∅ gives a Hasse failure in format 3×3×6. Pencils (2×b×c) cannot fail | PROVED (dictionary, plus an explicit integer cube for 3x³+5y³+22z³, which is everywhere locally soluble); the Hasse failure is CONDITIONAL on that curve having no rational point, which needs a 3-descent on x³+y³=330 |
| 8 | Fixed-format border rank over Q: decidable or not | OPEN. Item 3 shows that Shitov-type families do not see it |

---

## Conventions and inputs

Tensors are of order three. **Rank.** R_S(T) over a commutative ring S is the least s with T = Σ_{j≤s} a_j⊗b_j⊗c_j and all factors in free S-modules.

**Border rank.** B_k(T) over a field k uses the algebraic definition: B_k(T) ≤ s iff there are a_j(ε), b_j(ε), c_j(ε) with entries in k[ε] and h ≥ 0 such that Σ_{j≤s} a_j⊗b_j⊗c_j = ε^h T + ε^{h+1}T′(ε). (This is the definition of the repository note TensorLocalGlobalAndPadicClosures, LocalGlobalFailureForTensorRankAndBorderRank, Conventions.)

**The Hasse principle for rank** holds for a rational tensor T if R_Q(T) = max_v R_{Q_v}(T), with v running over all places.

**Inputs.**
- **(M) Matiyasevich.** There is P ∈ Z[c, x₁, …, x_m] with 𝒦 = {c ∈ N : ∃x ∈ N^m, P(c, x) = 0} Σ⁰₁-complete.
- **(BB) Bhargava–Burungale**, arXiv 2611.16130 (treated as established). There is D ∈ Z[t, w₁, …, w_k] with t ∈ Z ⟺ ∃w ∈ Q^k D(t, w) = 0, for t ∈ Q.
- **(Sh) Shitov**, *How hard is the tensor rank?*, arXiv 1611.01559:
  - Definition 10 (the incomplete matrix B(F), with row and column set H, the triples over the label set σ(F) having a coordinate ±1).
  - Lemma 11 and Corollary 12: B(F) has a rank-three completion over a commutative ring S ⊇ R iff F has a zero in S. If ξ is a zero, U(ξ)ᵀU(ξ) is such a completion.
  - The tensor T(B) ∈ R^{H×H×{0,…,τ}}: slice 0 is B with each ∗ replaced by 0, and slice t is the matrix unit at the t-th ∗.
  - Lemma 14 (Derksen): R_S T(B) ≥ τ+3 for every integral domain S.
  - Lemma 15: if B has a rank-three completion over a domain S, then R_S T(B) ≤ τ+3. The decomposition is explicit: the completion placed in slice 0, plus τ rank-one tensors with entries 1 and −B(i_t, j_t).
  - Lemma 16: R_S T(B) ≤ τ+3 implies a rank-three completion over S, for domains S.
  - Section 6, equation (3): srank_F 𝒯(S(T)) = rank_F T + 4.5(n²+n) for every field with |F| ≥ 9.
  - (Numbering as in the arXiv version; the same numbers are used in FixedFormatRationalTensorRankIsUndecidable.)
- **(FF)** The repository note FixedFormatRationalTensorRankIsUndecidable:
  - Theorem 1, Step 1: a fixed family F⁰_Q ⊂ Z[y, z₁, …, z_N] with F⁰_Q ∪ {y − c} having a rational zero iff c ∈ 𝒦. It uses (M), Lagrange's four squares and (BB). Likewise F⁰_Z, without (BB), for zeros in Z.
  - Lemma A (shape stabilisation).
- **(LR) Lind 1940, Reichardt 1942.** 2y² = x⁴ − 17z⁴ has no rational point with (x, z) ≠ (0, 0). The proof is reproduced in the repository note TensorLocalGlobalAndPadicClosures, LocalGlobalFailureForTensorRankAndBorderRank, Theorem 3.
- **(Fe) Fermat's right-triangle theorem.** 1 is not a congruent number. Equivalently, the only rational points of w₂² = w₁³ − w₁ have w₂ = 0. See e.g. Koblitz, *Introduction to Elliptic Curves and Modular Forms*, Ch. I.
- **(We) Weil's bound for character sums.** For an odd prime p, the quadratic character χ, and h ∈ F_p[v] of degree d that is not a constant times a square, |Σ_{v∈F_p} χ(h(v))| ≤ (d−1)√p.

---

## 1. Lemma (the or-gadget)

**Definitions.** Put
- g(u₁, u₂) = 2u₁² − u₂⁴ + 17 (the affine Lind–Reichardt curve);
- h₁(w) = w₂² − w₁³ + w₁ and h₂(w) = w₂w₃ − 1 (the congruent-number curve with w₂ ≠ 0).

For a fixed finite family F⁰ ⊂ Z[y, z] define

  G⁰ = { f·g·h_j : f ∈ F⁰, j = 1, 2 } ⊂ Z[y, z, u, w],  F_c = G⁰ ∪ {y − c}.

**Statement.** Let S be an integral domain containing Z. Then F_c has a zero in S iff one of the following holds:
- (a) F⁰ ∪ {y − c} has a zero in S;
- (b) g has a zero in S²;
- (c) h₁ = h₂ = 0 has a zero in S³.

**Proof.**
- (⇐) In case (a), take that (y, z) with u = w = 0. In case (b), take y = c, z = 0, the zero u and w = 0. In case (c), take y = c, z = 0, u = 0 and the zero w. In each case every element of G⁰ has a vanishing factor, and y − c = 0.
- (⇒) Let (y, z, u, w) be a zero. Then y = c. Suppose (b) and (c) fail at this point, so g(u) ≠ 0 and h_j(w) ≠ 0 for some j. For each f ∈ F⁰ we have f(y, z)·g(u)·h_j(w) = 0. S has no zero divisors, so f(y, z) = 0. Hence (y, z) witnesses (a). ∎

**Remark.** The parameter c still occurs only as the constant term of the single polynomial y − c. Hence (FF) Lemma A applies to F_c without change: its proof uses only that property, together with the fact that the remaining family is fixed and has integer coefficients. So there is a computable c₀ such that, for c ≥ c₀, the matrices B(F_c) have one fixed shape, and their specified entries are fixed integer polynomials evaluated at c.

---

## 2. Lemma (gadget points)

**Statement.**
1. g has no zero in Q².
2. g has a zero in R², in Q(√2)², and in Z_p² for every prime p (hence in Q_p²).
3. h₁ = h₂ = 0 has no zero in Q³.
4. h₁ = h₂ = 0 has a zero in Q((ε))³.

**Proof.**

1. A zero (u₁, u₂) ∈ Q² gives (x, z, y) = (u₂, 1, u₁) with 2y² = x⁴ − 17z⁴ and z ≠ 0, contradicting (LR).

2. Each zero is given explicitly or by Hensel's lemma.
   - **R, Q(√2), and Z_p for p ≡ ±1 (mod 8) (this includes p = 7, 17).** In these p, 2 is a square mod p, so √2 ∈ Z_p by Hensel (p odd). Take (u₁, u₂) = (4√2, 3): 2·32 = 64 = 81 − 17.
   - **Z₂.** 17 ≡ 1 (mod 16), so 17 = ω⁴ with ω ∈ Z₂. (The fourth-power map sends 1+4Z₂ onto 1+16Z₂, as the composite of the two squaring bijections 1+4Z₂ → 1+8Z₂ → 1+16Z₂.) Take (0, ω).
   - **Z₃.** (1, 1): 2 ≡ 1 − 17 = −16 (mod 3). ∂g/∂u₁ = 4 ≢ 0, so Hensel lifts it.
   - **Z₅.** (2, 0): 8 ≡ −17 (mod 5). ∂g/∂u₁ = 8 ≢ 0, so Hensel lifts it.
   - **Odd p ≥ 11, p ≠ 17.**
     - The number of (u₁, u₂) ∈ F_p² with 2u₁² = u₂⁴ − 17 is N = Σ_{u₂}(1 + χ((u₂⁴ − 17)/2)) = p + χ(2)Σ_{u₂}χ(u₂⁴ − 17).
     - The polynomial u₂⁴ − 17 is squarefree mod p (its discriminant is 256·(−17)³), so it is not a constant times a square, and (We) gives N ≥ p − 3√p > 0 for p ≥ 11.
     - Every F_p-point is smooth. A singular point needs 4u₁ = 0 and 4u₂³ = 0, hence u₁ = u₂ = 0, but g(0, 0) = 17 ≢ 0.
     - Hensel lifts any F_p-point to Z_p².

3. A zero has w₂ ≠ 0 (since w₂w₃ = 1) and w₂² = w₁³ − w₁, contradicting (Fe).

4. Put w₂ = ε and w₃ = ε⁻¹.
   - We need w₁ ∈ Q[[ε]] with w₁³ − w₁ − ε² = 0.
   - The polynomial φ(X) = X³ − X − ε² over Q[[ε]] has φ(0) ≡ 0 (mod ε) and φ′(0) = −1, a unit. So Hensel's lemma in the complete ring Q[[ε]] gives a root w₁ with w₁(0) = 0. ∎

**Remark.** Item 4 is the point where Q is "not large" in Pop's sense: the curve E \ {w₂ = 0} has a Q((ε))-point and no Q-point. The Lind–Reichardt gadget alone would not do here. It is affine-integral in the sense that a Q((ε))-point would reduce to a Q-point: if u₂ has negative valuation, the leading terms force 2 to be a rational square, and otherwise u₁, u₂ ∈ Q[[ε]].

---

## 3. Theorem A (undecidable Hasse defect over Q in a fixed format)

**Construction.**
- Take F⁰ = F⁰_Q from (FF), and form G⁰ and F_c as in Section 1.
- Let c₀ be the computable bound of (FF) Lemma A for this family. Write τ for the (constant) number of ∗ entries and H for the (constant) index set.
- Put r = τ + 3, T(c) = T(B(F_{c+c₀})) ∈ Z^{H×H×{0,…,τ}}, and 𝒦* = {c ∈ N : c + c₀ ∈ 𝒦}.
- The entries of T(c) are integer polynomials in c, and 𝒦* is Σ⁰₁-complete. (Finitely many values are hard-coded and the shift is a computable bijection; (FF), Theorem 1, Step 3.)

**Statement.** For every c ∈ N:
- (i) R_S(T(c)) ≥ r for every integral domain S ⊇ Z, in particular for every field of characteristic 0.
- (ii) R_S(T(c)) = r for S = R, Q(√2), Q((ε)), every Q_p and every Z_p.
- (iii) R_{A_Q}(T(c)) = r.
- (iv) B_Q(T(c)) ≤ r.
- (v) R_Q(T(c)) = r if c ∈ 𝒦*, and R_Q(T(c)) ≥ r+1 if c ∉ 𝒦*.

Consequently:
- (vi) {c : R_Q(T(c)) = max_v R_{Q_v}(T(c))} = 𝒦* is Σ⁰₁-complete. The Hasse-failure set is its complement, which is Π⁰₁-complete.
- (vii) No algorithm decides "R_Q(T) ≤ r" on the integer tensors of format |H|×|H|×(τ+1), even under the promise that R_{Q_v}(T) = R_{Z_p}(T) = R_{A_Q}(T) = r for all v and p and that B_Q(T) ≤ r.
- (viii) The Hasse defect δ(T) = R_Q(T) − max_v R_{Q_v}(T) is not a computable function on this format.

**Proof.**
- (i) This is (Sh) Lemma 14, applied to B(F_{c+c₀}).
- (ii)
  - Each listed S is an integral domain containing Z.
  - By Lemma 2, part 2 (for R, Q(√2), Q_p, Z_p) or part 4 (for Q((ε))), case (b) or (c) of Lemma 1 holds over S. So F_{c+c₀} has a zero in S.
  - By (Sh) Corollary 12 the matrix B has a rank-three completion over S, and by (Sh) Lemma 15 R_S(T(c)) ≤ r. With (i), equality holds.
- (iii)
  - Choose for each prime p a decomposition of length r over Z_p, and one over R; these exist by (ii).
  - The tuple of factors lies in R × ∏_p Z_p ⊂ A_Q, because every component is integral at every finite place. So it is a decomposition of length r over A_Q.
  - For the lower bound, the projection A_Q → R is a ring homomorphism. It carries any decomposition over A_Q to one over R of the same length, so (ii) gives ≥ r.
- (iv)
  - By (ii) there is a decomposition T(c) = Σ_{j≤r} a_j⊗b_j⊗c_j with factors in Q((ε)).
  - Choose N with ε^N a_j, ε^N b_j, ε^N c_j ∈ Q[[ε]] for all j. Then Σ_j (ε^N a_j)⊗(ε^N b_j)⊗(ε^N c_j) = ε^{3N} T(c).
  - Truncate each factor to a polynomial of degree ≤ 3N. The sum changes only in degrees ≥ 3N+1, so it equals ε^{3N}T(c) + ε^{3N+1}T′(ε) with T′ polynomial. Hence B_Q(T(c)) ≤ r.
- (v)
  - Over S = Q, cases (b) and (c) of Lemma 1 fail by Lemma 2, parts 1 and 3. So F_{c+c₀} has a rational zero iff F⁰_Q ∪ {y − c − c₀} does, iff c + c₀ ∈ 𝒦 (by (FF), Step 1), iff c ∈ 𝒦*.
  - By (Sh) Corollary 12 and Lemmas 15–16 (with S = Q), R_Q(T(c)) ≤ r iff c ∈ 𝒦*. With (i), this gives (v).
- (vi)
  - By (ii) and (i), max_v R_{Q_v}(T(c)) = r. So the Hasse principle holds iff R_Q(T(c)) = r, iff c ∈ 𝒦* by (v).
  - 𝒦* is Σ⁰₁-complete, so its complement is Π⁰₁-complete.
- (vii) A decision procedure on the promise class would decide 𝒦*, since every T(c) satisfies the promise by (ii)–(iv).
- (viii) On the family, δ(T(c)) = 0 iff c ∈ 𝒦*. ∎

**Remarks.**
1. Format and threshold are explicit but large. They are those of (FF) Theorem 1 with the gadget monomials added to the label set; this enlarges σ(F) by a bounded amount.
2. The witness-height statement of (FF) Theorem 4(c) survives under the promise. For every computable f, the minimal height of a rational rank-r decomposition of T(c), c ∈ 𝒦*, exceeds f(size) infinitely often. Otherwise (v) would be decidable. Meanwhile, local decompositions of length r exist at every place, and at every p they can be taken p-integral.
3. The construction is uniform in the gadget. Any finite system that has a point over every completion, over Q((ε)) and over every Z_p, and no rational point, can replace g and h. For a number field K, the same proof runs as soon as Z is Diophantine in K (treated as established for every number field) and a curve violating the Hasse principle over K is supplied. Every number field has genus-one curves violating it (P. L. Clark, *There are genus one curves of every index over every number field*, J. reine angew. Math. 594 (2006)). We did not write out the integrality at finite places for general K.

---

## 4. Theorem A_Z (integral rank, unconditional)

**Construction.** As in Section 3 with F⁰ = F⁰_Z, built from (M) and Lagrange's four squares only, without (BB). Write T_Z(c) and r_Z = τ_Z + 3.

**Statement.** For every c:
- R_R(T_Z(c)) = R_{Z_p}(T_Z(c)) = r_Z for every prime p;
- R_Z(T_Z(c)) = r_Z iff c ∈ 𝒦*, and otherwise R_Z(T_Z(c)) ≥ r_Z + 1.

So the integral local–global principle for rank, R_Z(T) = max(R_R(T), max_p R_{Z_p}(T)), holds exactly on a Σ⁰₁-complete set of a fixed-format family.

**Proof.**
- Z, Z_p and R are integral domains, so (Sh) Lemma 14 gives ≥ r_Z everywhere.
- Lemma 2, part 2 gives local zeros, so the upper bound holds locally as in Theorem A (ii).
- Over Z, cases (b) and (c) of Lemma 1 fail, since a zero in Z would be a zero in Q (Lemma 2, parts 1 and 3). So F_c has a zero in Z iff c + c₀ ∈ 𝒦.
- Finish with (Sh) Lemmas 15–16 over S = Z.
- The inputs are (M), Lagrange, (LR), (Fe), (We) and Shitov. All are unconditional. ∎

---

## 5. Corollary (Waring rank of cubic forms)

**Construction.** Pad T(c) of Theorem A with zero slices to an n×n×n tensor; this does not change rank over any domain. Let f_c ∈ Z[c][X₁, …, X_M] be the cubic form of the symmetric tensor 𝒯(S(T(c))) of (Sh) Section 6. M = 3n + 3n(n+1)/2 is fixed. Put r′ = r + 4.5(n² + n).

For a field F of characteristic 0, the Waring rank with coefficients wr_F(f) is the least s such that f = Σ_{i≤s} λ_iℓ_i³ with λ_i ∈ F and ℓ_i linear over F. This equals srank_F of the symmetric tensor.

**Statement.** For every c:
- wr_F(f_c) = r′ for F = R, Q(√2), Q((ε)) and every Q_p;
- wr_Q(f_c) = r′ iff c ∈ 𝒦*, and otherwise wr_Q(f_c) ≥ r′ + 1.

**Proof.** (Sh) equation (3) holds for every field with |F| ≥ 9, so wr_F(f_c) = R_F(T(c)) + 4.5(n²+n). Apply Theorem A (i), (ii) and (v). ∎

---

## 6. Proposition (the Hasse defect vanishes asymptotically)

**Definition.** R̃_k(X) = lim_n R_k(X^{⊗n})^{1/n}, the asymptotic rank (textbook *Arithmetic Tensor Geometry Done Right*, Ch. 5; spectral points are Definition 5.1).

**Statement.**
- (a) For every tensor X over Q and every place v: R̃_Q(X) = R̃_{Q_v}(X) = R̃_C(X).
- (b) On the family of Theorem A: R̃_Q(T(c)) ≤ B_Q(T(c)) ≤ r for all c. Also every spectral point φ over Q satisfies φ(T(c)) ≤ r.

**Proof.**

(a)
- The repository note TensorLocalGlobalAndPadicClosures, LocalGlobalFailureForTensorRankAndBorderRank, Proposition 6(a), proves R̃_k(X) = R̃_{k̄}(X) for every field k. Its proof uses only a finite extension K/k and the trace tensor τ_λ. Apply it to k = Q and k = Q_v.
- For each n and s, "R(X^{⊗n}) ≤ s" is an existential sentence with parameters in Q.
- Q̄ is an elementary substructure of the algebraically closed fields Q̄_v and C, by model completeness of ACF₀. So R_{Q̄}(X^{⊗n}) = R_{Q̄_v}(X^{⊗n}) = R_C(X^{⊗n}) for all n.

(b)
- B_Q(T) ≤ s gives a polynomial family F(t) = t^h T + … with F(t) restricting from the unit tensor ⟨s⟩ for every t ≠ 0. Textbook Theorem 5.5 (interpolation over an infinite field) then gives T ≲ ⟨s⟩, so R̃_Q(T) ≤ s.
- Spectral points are bounded by asymptotic rank.
- Use Theorem A (iv). ∎

**Reading.** Item 3 shows that the per-copy defect is undecidable. Item 6 shows that the amortised defect is identically zero, and that Strassen's spectrum over Q is blind to the arithmetic. This extends the single-tensor observation of the repository note (Proposition 6(b) there) to a theorem about all tensors. Measured place by place in the spirit of textbook Ch. 13 (13.1–13.2: one global object seen at every place), local data determine asymptotic rank, but not rank.

---

## 7. Proposition (a 3×3×6 dictionary)

**Setup.**
- A₁, A₂, A₃ ∈ Mat₃(Q) are linearly independent.
- W = {M ∈ Mat₃(Q) : tr(A_iᵀM) = 0, i = 1, 2, 3}, of dimension 6.
- T_W = Σ_{l≤6} M_l ⊗ e_l ∈ Q³⊗Q³⊗Q⁶, for a basis M_l of W.
- Σ ⊂ P⁸ is the Segre fourfold P²×P².
- D = Σ ∩ P(W) = {([u], [v]) : uᵀA_iv = 0, i = 1, 2, 3}. This uses tr(A_iᵀuvᵀ) = uᵀA_iv.

**Hypothesis (N).** D is smooth of pure dimension 1. Equivalently, the three hyperplane sections cut Σ transversally.

**Statement.** Assume (N). Then D is a geometrically connected curve of genus one and degree 6 that spans P(W). For every field L ⊇ Q:
- (a) the rank-one matrices of W⊗L are exactly λuvᵀ with ([u], [v]) ∈ D(L);
- (b) if D(L) is infinite, then R_L(T_W) = B_L(T_W) = 6;
- (c) if D(L) = ∅, then B_L(T_W) ≥ 7.

Hence, if D(Q_v) ≠ ∅ for every place v and D(Q) = ∅, then R_{Q_v} = B_{Q_v} = 6 at every place while R_Q, B_Q ≥ 7: a Hasse failure for rank and border rank in format 3×3×6. By Theorem 5 of the repository note TensorLocalGlobalAndPadicClosures (Hasse principle for pencils), no format with a factor of dimension 2 has a Hasse failure. So 3×3 is the smallest possible pair of small dimensions.

**Proof.**
- (a) A rank-one matrix over L is uvᵀ with u, v ∈ L³. Use the identity tr(A_iᵀuvᵀ) = uᵀA_iv.
- *Geometry of D.*
  - Σ is smooth and arithmetically Cohen–Macaulay: its homogeneous coordinate ring is the ring of a generic 3×3 matrix modulo its 2×2 minors, which is Cohen–Macaulay by Hochster–Eagon.
  - A transversal section by three hyperplanes is cut out by a regular sequence. So D is arithmetically Cohen–Macaulay of degree deg Σ = 6. ACM of positive dimension gives H⁰(O_D) = Q, so D is connected; being smooth, it is irreducible.
  - Adjunction gives K_D = (K_Σ + 3H)|_D = (−3H + 3H)|_D = 0, so D has genus one.
  - ACM gives H¹(I_D(1)) = 0, so H⁰(P(W), O(1)) → H⁰(D, O_D(1)) is surjective. Both sides have dimension 6: by Riemann–Roch on a genus-one curve, h⁰ of a degree-6 bundle is 6. Hence the map is injective, and no hyperplane of P(W) contains D.
- (b)
  - D(L) is infinite and D is an irreducible curve, so D(L) is Zariski dense in D.
  - A linear functional on W⊗L vanishing on the rank-one points of D(L) vanishes on D, hence is 0, because D spans P(W).
  - So the rank-one points span W⊗L. A rank-one basis gives R_L ≤ 6, and flattening gives B_L ≥ 6.
- (c) By (a), W⊗L contains no rank-one matrix. Apply Lemma 1 of the repository note TensorLocalGlobalAndPadicClosures, LocalGlobalFailureForTensorRankAndBorderRank. That lemma holds over every field.
- *Local statement.* D(Q_v) ≠ ∅ and D smooth imply D(Q_v) is infinite (implicit function theorem over the complete field Q_v). Then (b) gives rank 6 at v, and (c) gives the global lower bound. ∎

**Existence (CONDITIONAL).** An instance needs a genus-one curve C/Q that is everywhere locally soluble, has C(Q) = ∅, and is the curve of a cube.

By the Bhargava–Ho parametrisation of 3×3×3 cubes, nondegenerate cubes over Q correspond to triples (C, L, P). Here C is a genus-one curve, L is a rational line bundle of degree 3, and P ≠ 0 is a rational point of Jac(C) (M. Bhargava, W. Ho, *Coregular spaces and genus one curves*, Camb. J. Math. 4 (2016), §3.1; cited, not re-checked). So an instance exists as soon as some elliptic curve E/Q has the following:
- a rational point P ≠ 0;
- a nonzero class in Sha(E/Q)[3]. Such a class is everywhere locally soluble, so its rational line-bundle classes of degree 3 are represented by line bundles.

This is widely expected, and the literature contains examples, but we did not certify one.

**Explicit cubes for diagonal cubics (PROVED identity).**
- For rationals p, q, s and a_i, b_i, c_i with a₁b₂c₃ = p, a₃b₁c₂ = q and a₂b₃c₁ = s, the matrix
  M(x, y, z) = [[a₁x, b₁y, c₁z], [c₂z, a₂x, b₂y], [b₃y, c₃z, a₃x]]
  has determinant
  det M = a₁a₂a₃x³ + b₁b₂b₃y³ + c₁c₂c₃z³ − (p + q + s)xyz.
  This is a direct cofactor expansion.
- So a diagonal cubic ax³ + by³ + cz³ is the determinant of a rational circulant cube once rational p, q, s are found with p + q + s = 0 and pqs = abc.
- The identity pq(p+q) = −abc describes a curve whose rational points (other than the trivial ones) are exactly what the Jacobian x³ + y³ = abc·z³ must supply.

**Example.** Take C: 3x³ + 5y³ + 22z³ = 0, with abc = 330, and (p, q, s) = (−6, −5, 11). This gives the integer cube

  M = [[5x, 5y, 11z], [−5z, 3x, 3y], [5y, −6z, 3x]],  det M = 15(3x³ + 5y³ + 22z³).

Check by the formula: 5·3·3 = 45, 5·3·5 = 75, 11·(−5)·(−6) = 330, and the xyz coefficient is −(5·3·(−6) + 3·5·(−5) + 3·5·11) = −(−90 − 75 + 165) = 0.

Its slice space A^⊥ gives an explicit integer 3×3×6 tensor. C is everywhere locally soluble:
- p ∤ 3·330: always (the plane cubic is smooth; Weil and Hensel);
- p = 2: −5/3 is a cube mod 2;
- p = 5, 11: cubing is bijective mod p, since p ≡ 2 (mod 3);
- p = 3: a Hensel-liftable solution exists mod 27 (enumeration).

So Proposition 7 gives a 3×3×6 Hasse failure for rank and border rank **if and only if** 3x³ + 5y³ + 22z³ has no rational point. There is none with |x|, |y| ≤ 1500.

**Why item 7 is still not PROVED.** The cube needs a nonzero point on the Jacobian E: x³ + y³ = 330z³, and E has one, so E has positive rank (torsion is trivial for cube-free abc ∉ {1, 2}). Proving C(Q) = ∅ then requires showing that the class of C in Sel³(E) is not in the image of E(Q)/3E(Q). That means determining E(Q)/3E(Q), with a full 3-descent and a rank certificate. This is a machine computation, not a hand argument, and we know no classical citation for this curve.

Selmer's proven examples have the opposite defect. For 3x³ + 4y³ + 5z³ (Selmer 1951), the circulant condition pq(p+q) = −60 has no solution of height ≤ 3000, and the Jacobian x³ + y³ = 60z³ is believed to have rank 0. Then no cube exists at all, circulant or not, because Bhargava–Ho needs P ≠ 0.

The explicit unconditional 3×3×6 counterexample therefore remains OPEN, now reduced to the single Diophantine statement "3x³ + 5y³ + 22z³ = 0 has no nontrivial rational solution" (or the same for any listed candidate).

---

## 8. Fixed-format border rank over Q (OPEN), and what the above shows

Fixed-format "B_Q(T) ≤ s" is Σ⁰₁: enumerate degenerations. Theorem A (iv) shows that Shitov-type families cannot prove it undecidable once the system acquires Q((ε))-points. On the family of Theorem A, rational rank is undecidable while B_Q ≤ r holds uniformly. Proving undecidability of fixed-format border rank therefore needs no-instances whose slice spaces carry no rational rank-one points (so that Lemma 1 of LocalGlobalFailureForTensorRankAndBorderRank applies), uniformly in a Diophantine parameter. Our constructions do not supply that. Proving decidability would need a bound on the degeneration order h over Q in fixed format, which we also do not have.

---

## What is new relative to the sources

1. Lemma 1: the or-gadget that adds local and formal points to a Shitov system without touching the parameter. New in this use.
2. Lemma 2: assembling local points at every Z_p, and a Q((ε))-point on the congruent-number curve minus its 2-torsion; elementary from classical inputs.
3. Theorem A is new. It is the first undecidability result for the Hasse defect of tensor rank, and the first fixed-format family with known rank r at every completion, over Z_p, over A_Q and over Q((ε)), and with B_Q ≤ r, where rational rank is undecidable. Earlier work gave single Hasse failures (repository notes TensorLocalGlobalAndPadicClosures, GeometryReturn) and fixed-format undecidability without local control (FixedFormatRationalTensorRankIsUndecidable).
4. Theorem A_Z is new and unconditional: an undecidable failure of the integral local–global principle for rank.
5. Corollary 5 is new: the Hasse defect for rational Waring rank of cubic forms is undecidable.
6. Proposition 6 upgrades the single-tensor observation of TensorLocalGlobalAndPadicClosures (Proposition 6) to all tensors, and pairs it with Theorem A.
7. Proposition 7, the dictionary between 3×3×6 tensors and genus-one curves of cubes, is new as stated. The existence of an instance is left conditional.

## Enumeration-only data

Programs are beside this report: gadget.cpp, pqsearch.cpp, selmer2.cpp, ptsearch.cpp. They are compiled with g++ -O2 -std=c++17, and each run takes under two minutes.

- gadget.cpp: for all 301 odd primes p < 2000 with p ≠ 17, the curve 2u₁² = u₂⁴ − 17 has a smooth F_p-point. This is consistent with Lemma 2, part 2.
- pqsearch.cpp: the circulant cube [[a₁x, b₁y, c₁z], [c₂z, a₂x, b₂y], [b₃y, c₃z, a₃x]] has determinant a₁a₂a₃x³ + b₁b₂b₃y³ + c₁c₂c₃z³ − (a₁b₂c₃ + a₃b₁c₂ + a₂b₃c₁)xyz. Making this proportional to 3x³ + 4y³ + 5z³ requires rational p, q with pq(p+q) = −60. There are no integer solutions PQ(P+Q) = −60R³ with |P|, |Q| ≤ 3000 and gcd(P, Q, R) = 1.

## Open questions

1. **Fixed-format border rank over Q.** Is "B_Q(T) ≤ s" decidable on Z^{n₁}⊗Z^{n₂}⊗Z^{n₃} for every fixed format? Is the degeneration order h bounded by a computable function of the format over Q?
2. **Whole-format complexity.** For a fixed format, is T ↦ max_v R_{Q_v}(T) computable? If so, "the Hasse principle holds for T" is Σ⁰₁ on the whole format, and Theorem A makes it Σ⁰₁-complete there.
3. **Size of the defect.** On the family of Theorem A, is R_Q(T(c)) ≤ r + 1 for c ∉ 𝒦*? Is there a fixed format whose Hasse defect is unbounded? It is bounded by the generic rank, so the question is whether it reaches that bound.
4. **Smallest Hasse failure.** Give an explicit nondegenerate rational 3×3×3 cube whose curve is everywhere locally soluble with no rational point (Proposition 7). Equivalently, certify an elliptic curve over Q with E(Q) ≠ 0 and Sha[3] ≠ 0 together with the cube. Are there Hasse failures in format 3×3×c for c ≤ 5? There the rank-one locus of a 3×3×c slice space is finite or empty.
5. **Number fields.** Write out Theorem A over every number field K, with O_K-integrality at all finite places, using a Hasse-principle-violating genus-one curve over K (Clark 2006).

Addendum to the enumeration data:
- selmer2.cpp lists pairwise-coprime, cube-free diagonal cubics with abc ≤ 2000 that pass the following tests:
  - a correct local-solubility test: for p ≠ 3, −b/a is a cube mod p at the prime dividing c; at p = 3, a solution mod 27 that Hensel lifts;
  - a solution of PQ(P+Q) = −abc·R³ with |P|, |Q| ≤ 400 (a circulant cube exists);
  - no point with |x|, |y| ≤ 1500.
  Examples: (3,5,22), (2,3,55), (1,6,55), (2,5,33) (all abc = 330), and (3,5,34), (1,2,255) (abc = 510).
- ptsearch.cpp: no point of 3x³+4y³+13z³ and similar curves with |x|, |y| ≤ 3000. This is irrelevant: 3x³+4y³+13z³ is not soluble at 13, since 3 is not a cube mod 13.
