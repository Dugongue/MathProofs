# Audit of S3: Theorem 1 (T1) and Theorem 4 (T4), line by line

Audit of [S3](PrecisionDepthIO.md), carried out with [M4](LiteratureAndBounds.md). Sources:
- [S3](PrecisionDepthIO.md) §1 and §3;
- Shitov arXiv 1611.01559: Thm 2, Obs 8, §4 (Σ(p), Σ(f), H, U, W, Def 10, Lemma 11, Cor 12), §5 (T(B), Lemmas 13-16). All read in source.
- Håstad 1990 and Hillar–Lim 2013, read for the novelty check.

## Summary

| Result | Mathematical verdict | Novelty verdict |
|---|---|---|
| T1 items 1, 3, 4 (hardness, RE-completeness, ∃R / HN / H10(Q)) | **Correct.** | Not new. Item 1 holds already with **B = 1** from Håstad's tensor (Håstad 1990, Lemma 2; Hillar–Lim Thm 8.2). Items 3 and 4 are Shitov Thm 2/3 + MRDP and the compendium. |
| T1 item 2 (NP membership, B in binary) | **Gap.** "r ≤ n₁n₂ without loss of generality, since the rank never exceeds that" is false for bounded-coefficient rank. **Repairable** (§1.5). | — |
| T1 constant 192 | **Correct**: U(ξ) entries ≤ 8 (in fact ≤ 3); W(ξ) entries ≤ 3·8² = 192. Superseded by B = 1 via Håstad. | — |
| T4 trichotomy (i)/(ii)/(iii), κ rational | **Correct**, modulo two conventions (§2.6). The Puiseux step is standard. | Plausibly unpublished as stated; an elementary o-minimality corollary. Keep as "PROVED, modest". |
| T4 bound κ ≤ h/(3g) | **Conclusion correct; the written step 5 has a slip.** With ε = 2^{-(p+c)} it gives only κ ≤ h/3. The stated bound needs ε = 2^{-(p+c)/g} (§2.5). Tight for W (h=1, g=2, κ=1/6). | New as a general bound, as far as checked. |
| κ(W,2) = 1/6 lower bound (not in audit scope; checked anyway) | **Correct.** | Prior art (Hackbusch 2022), as [S3](PrecisionDepthIO.md) says. |

Recommended ledger change: **T1 → "PROVED, prior art (Håstad 1990 + Hillar–Lim 2013, B = 1); membership needs the Eisenbrand–Shmonin repair". T4 → "PROVED (fix step 5 exponent)".**

---

## 1. Theorem 1, step by step

**1.1 Statement.** BRank_S(B): given (T, r), are there a_i, b_i, c_i ∈ S^n with entries of absolute value ≤ B and Σ_{i≤r} a_i⊗b_i⊗c_i = T? Here Z ⊆ S ⊆ C.
- Note: item 2 applies it to S = 2^{-β}Z, which is not a ring. The proof never uses ring structure, only Z ⊆ S ⊆ C, so state it for subsets.

**1.2 Step 1 (Obs 8 system).** Checked against Shitov p. 5-6.
- Variable equations y_i² − y_i = 0.
- 3-clause equation y_i + y_j + y_k − y_iy_j − y_iy_k − y_jy_k + y_iy_jy_k = 1, and the 2-clause equation y_u + y_v = 1.
- Coefficients lie in {0, ±1}. Over any integral domain, y² = y forces y ∈ {0,1}.
- So F_φ is solvable in C iff φ is satisfiable. **Correct.**
- Remark: Shitov's literals are positive in this display (his 3-SAT variant allows "x_u = ¬x_v" clauses). Not an issue.

**1.3 Step 2, no-instances.**
- Thm 2 with R = Z and S = C gives rank_C T > r = ℓ+3.
- Any length-r decomposition over S ⊆ C is one over C. So none exists, bounded or not.
- T and r are independent of S (Thm 2, "Moreover"; §5 last paragraph). **Correct.**

**1.4 Step 2, yes-instances: the 192 arithmetic.**
- (a) Σ(p) for p = αx_{i1}…x_{ik} is {±1, ±α, ±αx_{i1}, …, ±p}.
- (b) Σ(f) adds 0, ±(partial sums p₁+…+p_j) and ±x_i.
- (c) Every polynomial of F_φ has at most 8 monomials, each with coefficient ±1.
- At a Boolean ξ, every partial monomial has value in {0, ±1}. Every partial sum has absolute value ≤ the number of monomials ≤ 8 (the true maximum is 3).
- So |U(ξ)| ≤ 8 entrywise. **Correct.**
- W = UᵀU (|H|×|H|, W(u|v) = u·v; Def 10) gives |W(ξ)| ≤ 3·8·8 = 192. **Correct.**
- B₀ = W(ξ)⊗e₀ = Σ_{j=1}^{3} u_j⊗u_j⊗e₀, with u_j row j of U(ξ), because UᵀU = Σ_j row_jᵀ row_j.
  - W(ξ) is a completion of B: at non-* entries, ω(u,v) is either a constant equal to W(ξ)(u|v), or a polynomial f ∈ F with f(ξ) = 0.
  - Factor entries ≤ 8. **Correct.**
- S_t = e_{i_t}⊗e_{j_t}⊗(e_t − W(ξ)(i_t|j_t)e₀). This matches Lemma 15's S_t, which has entries −B(i_t|j_t) at t = 0 and 1 at t, with B = W(ξ) the completion.
  - Factor entries ≤ 192.
  - Count: 3 + ℓ = r terms. **Correct.**
- All factors are integers, since ξ ∈ {0,1}ⁿ and F_φ has integer coefficients. So the witness lies in every S ⊇ Z. **Correct.**

**1.5 Membership (item 2): GAP.**
- [S3](PrecisionDepthIO.md) claims r ≤ n₁n₂ "without loss of generality, since the rank never exceeds that". That holds for unrestricted rank. It fails under the entry bound B: the slice decomposition e_i⊗e_j⊗T(i,j,·) needs |T| ≤ B.
- Each bounded rank-one term contributes at most B³ to any entry. So a bounded decomposition needs ≥ ‖T‖_∞/B³ terms, which is exponential in the input size when T has large binary entries.
- A naive witness is therefore not polynomial.
- **Repair (SKETCH; the cited theorem is [mem], not read):**
  - Write T = Σ_g m_g g with m_g ∈ N, where g ranges over the finitely many bounded rank-one tensors, |g| ≤ B³ entrywise, in dimension N = n₁n₂n₃. Add the row Σ m_g ≤ r.
  - Eisenbrand–Shmonin (Oper. Res. Lett. 34, 2006): a feasible integer conic combination can be chosen with support ≤ 2(N+1)·log₂(4(N+1)B³).
  - A witness of (term, multiplicity) pairs then has polynomial size when B is in binary.
  - The same works for 2^{-β}Z after scaling each factor by 2^β.
- **Alternative repair:** restrict the theorem to inputs with ‖T‖_∞ ≤ poly·B³, which covers all hardness instances.
- **Hardness is unaffected.**

**1.6 Novelty check: KILLED as new (prior art).**
- Håstad's tensor (Lemma 2, format (2+n+2m)×3n×(3n+m)) has the yes-witness of his proof, read in the source:
  - V_i^(1): first row x_i or x̄_i, a 0/1 vector.
  - V_i^(2) = V_i − V_i^(1): equal to e₂e_{2i}ᵀ or (e₂ − e₁)e_{2i}ᵀ.
  - S_i.
  - M_i^(1): equal to e_{2+i}(e_{2i} + e_{2n+i})ᵀ or (e_{2+i} − e₁)(e_{2i} + e_{2n+i})ᵀ.
  - Two rank-one pieces of C_l − V^(1): equal to e_a(u₁−u₂)ᵀ + e_b(u₁−u₃)ᵀ, or (e₁+e_a)(u₁−u₂)ᵀ + e_b(u₁−u₃)ᵀ.
- Every slice is a 0/1 combination of these, so **every factor entry lies in {0, ±1}**.
- Hillar–Lim Thm 8.2 (read): Håstad's lower bound holds over every field F ⊇ Q, hence over C.
- So BRank_S(1) is NP-hard for every Z ⊆ S ⊆ C, with Håstad's 1990 family.
- T1 item 1 is a direct reading of prior art. The "precision never moves the boundary" reading in [S3](PrecisionDepthIO.md) stays true, with threshold b ≥ 1 instead of b ≥ 8.

**1.7 Items 3 and 4.**
- Item 3: c.e. by enumeration. For RE-hardness: MRDP gives a many-one reduction from K to H10; compose it with Thm 2 (R = S = Z), a polynomial-time many-one reduction. **Correct.**
- Item 4: Thm 3 with S = R, C, Q. ∃R-completeness for integer or rational tensors (scale to integers). "ETh(C)" is equivalent to HN, since ≠ is handled by yz = 1. **Correct.**

---

## 2. Theorem 4, step by step

Setting: K_B = {Σ_{i≤r} a_i⊗b_i⊗c_i : real entries, |·| ≤ B}, f(B) = dist(T, K_B) in the max norm, A(T,r,b,p) ⇔ f(2^b) ≤ 2^{-p}.

**2.1 Step 1.**
- K_B is the continuous image of a compact box, so it is compact. K_B grows with B, so f is nonincreasing.
- f is definable in (R, +, ·, <) with the rational entries of T as parameters, so it is semialgebraic. **Correct.**

**2.2 Step 2.**
- Compactness gives f(B₀) = 0 ⇔ T ∈ K_{B₀}. Then ∪_B K_B = {rank ≤ r}.
- So (∃B₀) f(B₀) = 0 ⇔ R(T) ≤ r, and b_min is bounded. **Correct.**

**2.3 Step 3.**
- f > 0 everywhere and f → 0 ⇔ T ∈ cl{rank ≤ r} \ {rank ≤ r} ⇔ R̲(T) ≤ r < R(T). Here R and R̲ must be taken in the same setting (§2.6).
- A one-variable semialgebraic function that is positive near +∞ satisfies f(B) = cB^{q}(1+o(1)) with c > 0 and q ∈ Q (Puiseux at infinity; equivalently, the o-minimal growth dichotomy over R_alg).
  - f → 0 forces q = −α < 0. α is finite because f is not flat.
  - Not read in source in this audit either; standard (Bochnak–Coste–Roy, ch. 2, Puiseux; van den Dries, *Tame topology*). **Accept.**
- Solving c2^{-αb}(1+o(1)) ≤ 2^{-p} gives b_min = p/α + O(1), with integer b adding O(1). So κ = 1/α ∈ Q_{>0}. **Correct.**

**2.4 Step 4.**
- If f does not tend to 0, its limit L > 0 (monotone and bounded below). Then A fails for every b once 2^{-p} < L. This is case (iii), R̲ > r.
- Exhaustive and exclusive. **Correct.**

**2.5 Step 5 (κ ≤ h/(3g)): SLIP, conclusion correct.**
- Given Σ a_i(ε)⊗b_i(ε)⊗c_i(ε) = ε^hT + ε^{h+g}E(ε) with E(0) ≠ 0, scale every factor by ε^{-h/3}. The entries are ≤ Mε^{-h/3} and the error ‖ε^gE(ε)‖ is ≤ M'ε^g, for 0 < ε ≤ 1.
- [S3](PrecisionDepthIO.md) takes ε = 2^{-(p+c)}. That gives entries ≤ M2^{(h/3)(p+c)}, i.e. b ≤ (h/3)p + O(1), which is only κ ≤ h/3.
- **Correct choice:** ε = 2^{-(p+c)/g} with c ≥ log₂M'. Then the error is ≤ 2^{-p} and the entries are ≤ M·2^{h(p+c)/(3g)}, so b ≤ (h/(3g))p + O(1).
- Hence κ ≤ h/(3g), for every APA. So κ ≤ inf over APAs of h/(3g).
- Tightness on W: (e₁+te₂)^{⊗3} − (e₁−te₂)^{⊗3} = 2tW + 2t³e₂^{⊗3}, so h = 1, g = 2 and h/(3g) = 1/6 = κ(W,2). **Correct after the fix.**

**2.6 Conventions to state explicitly (minor).**
- (a) R and R̲ in (i)-(iii) are both real (Euclidean closure) for real K_B. Equivalently, both are complex if factors are complex with real and imaginary parts bounded by B. Mixing real K_B with complex R would break (i).
- (b) b_min(p) is an integer minimum. Only O(1) terms change.

**2.7 κ(W,2) lower bound (extra check).**
- Slices: X = [[0,1],[1,0]] for c = 1 and E₁₁ for c = 2.
- M = S₁^{-1}S₂ ≈ X·E₁₁ = [[0,0],[1,0]]. Its eigenvalues λ_i = w_{i2}/w_{i1} are O(√δ).
- λ₁ ≠ λ₂, since otherwise M would be scalar while having an entry ≈ 1.
- The identity λ₂S₁ − S₂ = w₁₁(λ₂−λ₁)u₁v₁ᵀ gives a term of norm ≳ δ^{-1/2}. Hence B ≳ δ^{-1/6}, f(B) ≳ B^{-6}, α = 6 and κ = 1/6.
- **Correct.**

---

## 3. Weakest steps remaining

- T1: Eisenbrand–Shmonin cited from memory (only for membership).
- T4: Puiseux-at-infinity cited from memory (standard).
- No mathematical error in either theorem survives the two repairs above.
