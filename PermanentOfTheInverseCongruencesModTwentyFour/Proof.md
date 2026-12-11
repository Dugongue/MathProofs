# Congruences for the permanent of the inverse of a graph matrix

**Setting.** A *graph matrix* is a symmetric 0/1 integer matrix M with zero diagonal (the adjacency matrix of a simple graph). MathOverflow 513259 (asked by joro) conjectures the following.

* **Conjecture 1.** If M is invertible mod 8 (that is, det M is odd), then per(M⁻¹) ≡ 1 (mod 8).
* **Conjecture 2.** If M is invertible mod 24, then 2·per(M) + per(M⁻¹) − 3 ≡ 0 (mod 24).

Here M⁻¹ is the inverse in the matrix ring over ℤ/8 (respectively ℤ/24). Throughout, "det odd" means det M is a unit mod 2.

We prove:

* Theorem 1, the mod-3 invariance of the permanent under inversion (classical; we include a short proof);
* Theorem 2, the mod-4 congruence per(B) ≡ 1 for every symmetric integer matrix with even diagonal and odd determinant (a full proof);
* Proposition 3, the reduction of Conjecture 2 to Conjecture 1 plus Theorems 1 and 2.

Conjecture 1 itself (Theorem 4) is used as a named input: the Lean proof in lefttosolve2/open-math-agents PR #16854 is sorry-free. We give its face-expansion skeleton (Lemma 5), and we do not re-derive by hand its final mod-8 evaluation. Section 5 records computations supporting a generalization of Conjecture 1.

## 1. Mod 3: invariance under inversion

**Theorem 1.** For every A ∈ GL_n(𝔽₃), per(A⁻¹) = per(A).

This is the characteristic-3 identity per(A) = det(A)² · per(A⁻¹), recalled in arXiv 1710.01783. Over 𝔽₃, det² = 1.

*Proof (moment method, as in the Lean file).* Over 𝔽₃, Σ_{t∈𝔽₃} t^k equals 0 if k = 0 or k is odd, and equals −1 if k ≥ 2 is even. Put μ(A) = Σ_{x∈𝔽₃ⁿ} Π_i x_i · Π_i (Ax)_i. Expand Π_i (Ax)_i = Σ_{f:[n]→[n]} Π_i A_{i,f(i)} Π_i x_{f(i)}, and let m_j = |f⁻¹(j)|. Then

  Σ_x Π_j x_j^{1+m_j} = Π_j Σ_t t^{1+m_j}.

This is nonzero only when every m_j is odd. Since Σ m_j = n, that forces every m_j = 1, so f is a bijection, and then the value is (−1)ⁿ. Hence μ(A) = (−1)ⁿ per(A). The substitution y = Ax is a bijection of 𝔽₃ⁿ, so μ(A) = Σ_y Π_i (A⁻¹y)_i Π_i y_i = μ(A⁻¹) = (−1)ⁿ per(A⁻¹). ∎

## 2. Mod 4: symmetric matrices with even diagonal

**Theorem 2.** Let B ∈ M_n(ℤ) be symmetric, with every diagonal entry even and det B odd. Then per(B) ≡ 1 (mod 4).

The Lean file proves this for zero diagonal over ℤ/4 (`permanent_eq_one`). The even-diagonal version is no harder. It is also consistent with joro's MathOverflow 513095, per ≡ (−1)^{n/2} det (mod 4) for even n, combined with the classical fact that det ≡ (−1)^{n/2} (mod 4) for an even symmetric form of odd determinant.

*Proof.* We go through five steps.

**Step 0: n is even.** B̄ = B mod 2 is symmetric with zero diagonal, so it is alternating over 𝔽₂. It is nonsingular, and nonsingular alternating matrices have even size.

**Step 1: Ryser with signs.** Since n is even, Ryser's formula reads

  per(B) = Σ_{x∈{0,1}ⁿ} (−1)^{|x|} Π_i (Bx)_i.

**Step 2: change of variables.** Let T̄ = B̄⁻¹. It is again alternating, and we let W ∈ {0,1}^{n×n} be its 0/1 lift, which is symmetric with zero diagonal. For y ∈ 𝔽₂ⁿ, let x(y) ∈ {0,1}ⁿ be the lift of T̄y. Then y ↦ x(y) is a bijection, and F(y) := B·x(y) satisfies F_i(y) ≡ y_i (mod 2).

**Step 3: only faces of dimension ≤ 1 survive.** If y has two zero coordinates, then Π_i F_i(y) has two even factors and is ≡ 0 (mod 4). So the sum reduces to y = 𝟙 and y = 𝟙 − e_i. For y = 𝟙 − e_i, the factor F_i is even and the others are odd. An even number 2a times an odd number is ≡ 2a (mod 4), and −2a ≡ 2a, so the term is ≡ F_i(𝟙 − e_i) (mod 4). With d := x(𝟙),

  per(B) ≡ (−1)^{|d|} Π_i F_i(𝟙) + Σ_i F_i(𝟙 − e_i)  (mod 4).

**Step 4: the face values.** We have x(𝟙 − e_i) = d ⊕ W e_i, coordinatewise x_j = d_j + W_{ji} − 2 d_j W_{ji}. Hence

  F_i(𝟙 − e_i) = F_i(𝟙) + (BW)_{ii} − 2 Σ_j d_j B_{ij} W_{ji}.

**Step 5: mod-4 bookkeeping.**

* (a) For odd F_i, Π F_i ≡ 1 + Σ(F_i − 1), and (−1)^{|d|} ≡ 1 − 2|d|. So the first term is ≡ 1 − 2|d| + Σ_i (F_i(𝟙) − 1).
* (b) Σ_i Σ_j d_j B_{ij} W_{ji} = Σ_j d_j (WB)_{jj}. Each (WB)_{jj} is odd because W̄B̄ = I. So twice this sum is ≡ 2|d|.
* (c) tr(BW) ≡ n. Let V be the inverse of B mod 4. V is symmetric, and E := W − V is symmetric with even entries. Then tr(BV) ≡ n, and tr(BE) = Σ_i B_{ii}E_{ii} + 2Σ_{i<j} B_{ij}E_{ij} ≡ 0 (mod 4), because B_{ii} and E_{ii} are even and E_{ij} is even.

Adding up:

  per(B) ≡ 1 − 2|d| + Σ(F_i − 1) + Σ F_i + n − 2|d| ≡ 1 + Σ_i (2F_i − 1) + n ≡ 1 + n + n ≡ 1  (mod 4),

using 2F_i ≡ 2 for odd F_i and n even. ∎

**Corollary 2′.** For a simple graph G whose adjacency matrix has odd determinant, the number of cycle covers of G (directed cycles of length ≥ 2, with 2-cycles being edges) is ≡ 1 (mod 4).

## 3. Reduction of Conjecture 2

**Proposition 3.** Conjecture 1, together with Theorems 1 and 2, implies Conjecture 2. More precisely, it suffices to know the three facts per(M⁻¹ mod 8) ≡ 1 (mod 8), per(M) ≡ 1 (mod 4), and per(M⁻¹ mod 3) ≡ per(M) (mod 3).

*Proof.* Reduction ℤ/24 → ℤ/8 and ℤ/24 → ℤ/3 commutes with inversion and with the permanent.

* Mod 8: 2per(M) + per(M⁻¹) − 3 ≡ 2per(M) − 2 = 2(per(M) − 1) ≡ 0, since per(M) ≡ 1 (mod 4).
* Mod 3: 2per(M) + per(M⁻¹) − 3 ≡ 3per(M) ≡ 0.

By the Chinese remainder theorem the expression is ≡ 0 (mod 24). ∎

The factor 2 in Conjecture 2 is needed: per(M) mod 8 is not always 1. Take two triangles joined by a bridge (n = 6, edges 01, 05, 15, 02, 23, 24, 34). Its cycle covers are the 2·2 orientations of the two triangles, plus the perfect matching {02, 15, 34}, so per(M) = 5. Its determinant is odd. An exhaustive count over all 2¹⁵ labelled graphs on 6 vertices finds 13888 with odd determinant, of which 1740 have per ≡ 5 (mod 8).

## 4. Mod 8: Conjecture 1

**Theorem 4 (Lean-certified named input).** Conjecture 1 holds. This is lefttosolve2/open-math-agents PR #16854, theorem `Mo513259Faces.permanent_eight_of_parity` together with `Mo513259TraceParity.upper_P_zero`. The file is sorry-free and uses no custom axioms.

**Lemma 5 (the face expansion; proved by hand).** Let A be a graph matrix with det A odd, and let B ∈ M_n(ℤ) be symmetric with AB ≡ BA ≡ I (mod 8). Write c(y) = ⌊Ay/2⌋ coordinatewise for y ∈ {0,1}ⁿ, and δ_j = deg(j) mod 2. Then

  per(B) ≡ Σ_{y∈{0,1}ⁿ, |{i : y_i = 0}| ≤ 2} (−1)^{δ·y} Π_i (y_i − 2(Bc(y))_i)  (mod 8).

*Proof.* As in Theorem 2, n is even and Ryser gives per(B) = Σ_x (−1)^{|x|} Π_i (Bx)_i. Now B̄⁻¹ = Ā, so put x(y) := Ay mod 2, a bijection {0,1}ⁿ → {0,1}ⁿ. Since x(y) = Ay − 2c(y), we get B x(y) = BAy − 2Bc(y) ≡ y − 2Bc(y) (mod 8). The sign is (−1)^{|x(y)|} = (−1)^{Σ_i (Ay)_i} = (−1)^{δ·y}. If y has three zero coordinates, the product has three even factors and vanishes mod 8. ∎

The Lean proof evaluates the 1 + n + C(n,2) surviving face terms. It uses AB = BA = I, the 0/1 structure of A, the vanishing of Σ_i δ_i (a graph has an even number of odd-degree vertices), and an 𝔽₂ parity identity: Σ_{i<j} P_{ij} P_{ji} = 0, where P = (Ā∘B̄)·Ā and ∘ is the Hadamard product. The value comes out as 1 (`final_arithmetic`). **We have not re-derived this last evaluation by hand. It is the one step of this package that rests on the Lean certificate alone.**

## 5. A generalization supported by computation (conjecture)

**Conjecture E.** Let A ∈ M_n(ℤ) be symmetric with every diagonal entry ≡ 0 (mod 4) and det A odd. The off-diagonal entries are arbitrary. Then per(A⁻¹) ≡ 1 (mod 8).

Evidence (tiny C++ checks, exact arithmetic mod 8):

* n = 2: proved by hand. For A = [[4a, b], [b, 4c]] with b odd, A⁻¹ = det⁻¹ · [[4c, −b], [−b, 4a]], and per(A⁻¹) = (16ac + b²)/det² ≡ 1 (mod 8).
* n = 4: exhaustive over all symmetric matrices mod 8 with diagonal in {0, 4}: 1 835 008 have odd determinant, and none fails.
* Graph matrices: exhaustive for n ≤ 6 (13888 with odd determinant at n = 6), none fails.
* Random samples (3000 each) at n = 6 and 8, for arbitrary off-diagonal entries mod 8 and for 0/1 off-diagonal entries, with diagonal in {0, 4}: none fails.

The hypothesis "diagonal ≡ 0 mod 4" cannot be weakened to "diagonal even": A = [[2, 1], [1, 2]] gives per(A⁻¹) ≡ 5 (mod 8). In random samples with even diagonal, both residues 1 and 5 occur with comparable frequency.

The Lean argument uses the 0/1 structure of A when it identifies the lift of Āy with Ay − 2c(y), so it does not prove Conjecture E. Lemma 5 extends verbatim with c(y) := (Ay − x(y))/2, where x(y) is the 0/1 lift of Ay mod 2. The open part is the evaluation step.
