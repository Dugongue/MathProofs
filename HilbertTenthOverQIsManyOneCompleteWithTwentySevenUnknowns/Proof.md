# Proof: Hilbert's tenth problem over ℚ is Σ⁰₁-complete with 27 unknowns

## 0. Conventions and named input

HTP_n(ℚ) is the set of G ∈ ℤ[x_1, …, x_n] with a zero in ℚ^n. It is c.e. A set S is Σ⁰₁-complete if it is c.e. and every c.e. set many-one reduces to it; for c.e. S this is equivalent to creativity and, by Myhill, to S ≡ K (computable isomorphism with the halting set). A many-one reduction is a computable function f with x ∈ A ⇔ f(x) ∈ S. Only its existence matters. Nobody has to be able to name f.

**Named input [S27].** Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691v5. This builds on Sun–Xie (Hexagon 2612.00568), Bhargava–Burungale (arXiv:2611.16130) and the other inputs listed in that paper; we use it as a black box apart from the specific statements quoted below, each of which we read.

What [S27] provides, for a c.e. set A ⊆ ℕ, with Q ∈ ℤ[a, Z_1, …, Z_5] the Sun–Xie polynomial of A (so a ∈ A ⇔ ∃ n ∈ ℤ⁵ Q(a, n) = 0), d = max(1, deg_Z Q), k = 24d:

- **(S1) Queries.** A computable map (a, T) ↦ q(a, T) ∈ ℤ[x_1, …, x_27] for a ∈ ℕ and T ≥ 1 (the "guarded certificate with cutoff T", compiled in [S27] §19–20). The polynomials and fixed arithmetic data are finite and are built into the algorithm. The ineffective height bound is not used to construct q.
- **(S2) Completeness, [S27] Prop. 18.1.** If a ∈ A then q(a, T) ∈ HTP_27(ℚ) for every T ≥ 1. (This uses [S27] Lemma 2.1: affirmative zeros of Q(a, ·) are unbounded.)
- **(S3) Exclusion, [S27] (17.2).** q(a, T) contains the exclusions (P_1, …, P_5) ≠ ([b_1]P, …, [b_5]P) for every b ∈ [−T, T]⁵ ∩ ℤ⁵, where P_i = [n_i]P are the root points that carry the integer indices n_i of a certificate.
- **(S4) Soundness chain, [S27] §3–5, §16–17.** For every rational realization of q(a, T), with δ = Q(a, n) ≠ 0 and B_0 = max(1, |n_1|, …, |n_5|):
  - (3.6): B_0² ≤ c_1 (1 + h(R_I)),
  - (5.7): 4 h(R_I) ≤ h(A) + 14 h(ξ) + c_2 with ξ fixed independently of the input and of the root tuple,
  - h(A) ≤ h(t_0) + h(t_1), since A = t_1 / t_0,
  - (16.1) with Lemma 4.1: M(t_j)^k divides |δ| and h(t_j) ≤ c_3 M(t_j)^{24}, so h(t_j) ≤ c_3 |δ|^{24/k} = c_3 |δ|^{1/d}.

  The constants c_1, c_2, c_3 depend only on Q and on fixed arithmetic data (the curve, the contact sets, the fixed exceptional prime sets). They are independent of a, of T and of all certificate choices ([S27] Prop. 17.1: "The bound is independent of the cutoff and of all certificate choices"). c_1 contains the constant M_{r,0} of (3.4), which [S27] explicitly does not make effective, and c_3 contains the constant of the height theorem. Both are fixed real numbers.
- **(S5) Sun's conclusion, [S27] Prop. 18.2 and §20.** If a ∉ A, then q(a, T) ∉ HTP_27(ℚ) for every T at least the (ineffective) bound on B_0. Sun derives undecidability of HTP_27(ℚ) by running the queries T = 1, 2, 3, … in parallel with an enumeration of A. That is a Turing reduction with no computable bound on the number of queries, so it gives neither Σ⁰₁-completeness nor creativity.

## 1. The cutoff lemma

**Lemma 1.1.** Let S be a set, A ⊆ ℕ, and q : ℕ × ℕ_{≥1} → (instances) computable, with

- a ∈ A ⇒ q(a, T) ∈ S for all T,
- a ∉ A ⇒ q(a, T) ∉ S for all T ≥ τ(a),

for some function τ : ℕ ∖ A → ℕ. If some computable g : ℕ → ℕ satisfies g(a) ≥ τ(a) for all a ∉ A, then A ≤_m S via a ↦ q(a, g(a)).

*Proof.* The function a ↦ q(a, g(a)) is computable. If a ∈ A it lands in S by the first clause. If a ∉ A then g(a) ≥ τ(a), so it lands outside S. ∎

The lemma needs a computable function that dominates τ, not a computable τ. An ineffective constant multiplying an explicit function of a is always dominated: if τ(a) ≤ C·L(a) with L computable and C a fixed (unknown) real, then g(a) = ⌈C′⌉·L(a) works for any integer C′ ≥ C. One such g exists. Which one is unknown, and the definition of ≤_m does not ask for it.

## 2. The bound in Sun's soundness argument is linear in an explicit function of a

**Proposition 2.1.** In the setting of (S4) there are a constant c ≥ 1, depending only on Q and the fixed arithmetic data of [S27], and the explicit computable function

S_Q(a) = Σ_μ |coeff_μ(Q)| · (1 + a)^{deg_a Q}  (sum over the monomials of Q)

such that every rational realization of q(a, T) with δ = Q(a, n) ≠ 0 has B_0 ≤ c · S_Q(a).

*Proof.* For n ∈ ℤ⁵ with max |n_i| ≤ B_0, every monomial of Q has absolute value at most (1 + a)^{deg_a Q} (1 + B_0)^d, so

|δ| ≤ S_Q(a) (1 + B_0)^d, hence |δ|^{1/d} ≤ s (1 + B_0) with s := S_Q(a)^{1/d}.

Chaining (S4):

B_0² ≤ c_1 (1 + h(R_I)) ≤ c_1 (1 + (h(t_0) + h(t_1) + 14 h(ξ) + c_2)/4) ≤ c_4 (1 + |δ|^{1/d}) ≤ c_4 (1 + s(1 + B_0)),

with c_4 = c_1 · max(1 + (14 h(ξ) + c_2)/4, c_3/2) fixed. (If the support I is empty then every n_i = 0 and B_0 = 1, so the bound below holds trivially.) Since s ≥ 1 and B_0 ≥ 1, the right side is at most 3 c_4 s B_0. Dividing by B_0 gives B_0 ≤ 3 c_4 s ≤ 3 c_4 S_Q(a). Take c = max(1, 3 c_4). ∎

The ineffective inputs of [S27] enter only through the single constant c. The dependence on the input a is through S_Q(a), which is computable from a.

## 3. Main theorem

**Theorem 3.1.** For every c.e. set A ⊆ ℕ, A ≤_m HTP_27(ℚ). Consequently HTP_n(ℚ) is Σ⁰₁-complete, creative, 1-complete and computably isomorphic to the halting set, for every n ≥ 27.

*Proof.* Fix A and let q be Sun's query map for A (S1). Put τ(a) = c S_Q(a) for a ∉ A, with c from Proposition 2.1. Let a ∉ A and T ≥ τ(a). Every rational realization of q(a, T) would be a certificate with δ = Q(a, n) ≠ 0 (there are no integer zeros of Q(a, ·)), so B_0 ≤ c S_Q(a) ≤ T by Proposition 2.1. Hence its index tuple lies in [−T, T]⁵, and the exclusion (S3) for b = n is violated. Equality of points (P_1, …, P_5) = ([n_1]P, …, [n_5]P) holds by definition of the indices. So q(a, T) ∉ HTP_27(ℚ). With (S2), the hypotheses of Lemma 1.1 hold. g(a) = ⌈c⌉ · S_Q(a) is computable for the fixed integer ⌈c⌉, so A ≤_m HTP_27(ℚ) via a ↦ q(a, ⌈c⌉ S_Q(a)).

Take A = K. HTP_27(ℚ) is c.e., so it is Σ⁰₁-complete. For n ≥ 27, G ↦ G (the extra variables as dummies) is a 1-reduction HTP_27(ℚ) ≤_1 HTP_n(ℚ). Creative ⇔ Σ⁰₁-complete for c.e. sets, and Myhill gives 1-completeness and the isomorphism with K. ∎

**Remark 3.2 (what is and is not uniform).** The proof gives a computable sequence of computable maps f_C(a) = q(a, C · S_Q(a)), C = 1, 2, …, and shows that f_C is a many-one reduction of A to HTP_27(ℚ) for every C ≥ c. A value of c is not known, because c contains the ineffective constants of [S27] (3.4) and of the height theorem. Since f_C(a) ∈ HTP_27(ℚ) is decreasing in C, f_C is a reduction for every C ≥ c. Sun's Turing reduction searches over T for each input separately. The point here is that one search over a single constant C is enough for all inputs, and the definition of many-one reducibility absorbs it.

**Remark 3.3 (monotonicity).** Larger cutoffs only add exclusions to the same certificate system, so q(a, T′) ∈ HTP_27(ℚ) ⇒ q(a, T) ∈ HTP_27(ℚ) for T ≤ T′. This is not needed for Theorem 3.1 but explains Remark 3.2.

## 4. Consequences

**Corollary 4.1 (bilinear systems).** BLIN_r(ℚ) (decide ∃ x ∈ ℚ^r ∃ y : (Σ x_i A_i) y = c) is Σ⁰₁-complete for every r ≥ 28.

*Proof.* HTP_n(ℚ) ≤_1 BLIN_{n+1}(ℚ) (ManyOneHilbertTenthOverQWithEightyThreeUnknowns, Lemma 4.1) and Theorem 3.1 with n = 27. BLIN_r(ℚ) is c.e. ∎

**Corollary 4.2 (supersedes the 83-unknown count).** The many-one threshold for HTP over ℚ coincides with the best known undecidability threshold, 27. The two gaps left by the earlier package (27 ≤ n ≤ 82 for HTP, 28 ≤ r ≤ 83 for BLIN) are closed.

**Corollary 4.3.** Any further improvement of the undecidability threshold that has the same structure (a computable query family, completeness at every cutoff, and soundness bounded by a fixed constant times a computable function of the input) automatically gives Σ⁰₁-completeness at the same threshold.

## 5. What this does not settle

**5.1. Fewer unknowns: the BLIN sandwich.**

**Proposition 5.1.** For every r ≥ 1, HTP_{r−1}(ℚ) ≤_1 BLIN_r(ℚ) ≤_m HTP_r(ℚ).

*Proof.* The left reduction is Lemma 4.1 of the 83-unknown package. For the right one, let (A_1, …, A_r, c) be an instance and M(x) = Σ x_i A_i. If c = 0 the instance is a yes-instance (x = 0, y = 0); map it to a fixed yes-instance. Let c ≠ 0. Then x = 0 is not a solution, and the solution set in x is invariant under x ↦ λx for λ ∈ ℚ^×. So the instance is solvable iff for some chart index j and some ρ ≥ 0 there is x with x_j = 1, rank M(x) ≥ ρ and rank [M(x) | c] ≤ ρ. (Solvability is rank M(x) = rank [M(x) | c], and rank M ≤ rank [M | c] always.) rank M(x) ≥ ρ holds iff some ρ × ρ minor m of M(x) is nonzero, iff ∃ t ∈ ℚ with t·m(x) = 1. rank [M(x) | c] ≤ ρ holds iff all (ρ+1)-minors h of [M(x) | c] vanish. Each branch (j, ρ, m) is therefore a system in the r − 1 free chart coordinates and t: r unknowns. Over ℚ a system E_1 = … = E_s = 0 is the single equation Σ E_i² = 0. A finite disjunction of single equations in the same unknowns u is the product equation, since ∃u Π P_k(u) = 0 ⇔ ∃k ∃u P_k(u) = 0. The branches are computable from the instance. ∎

So a new decidable value of BLIN_r(ℚ) for 4 ≤ r ≤ 27 would decide HTP_{r−1}(ℚ). A new undecidable value for r ≤ 26 would make HTP_r(ℚ) undecidable for some r ≤ 26 and lower 27. No value of BLIN_r(ℚ) for 3 ≤ r ≤ 27 can be settled without moving the unknown-count frontier over ℚ. At r = 3 the lower end is HTP_2(ℚ), rational points on affine plane curves. Deciding it would need an effective Mordell for curves of genus ≥ 2 and control of Sha for genus 1.

**5.2. Replacing the ℤ⁵ source by ℤ³ × ℕ.** Using Sun–Xie Prop. 9.3 (four integer indices, one of them natural) would save 4 unknowns in Sun's count (one root point and one shared local point, 2 + 2), provided the sign condition z ≥ 0 can be imposed on an index. It cannot be imposed in the obvious ways. The index z is not a coordinate, so the three-square gadget 4z + 1 = r_1² + r_2² + r_3² has nothing to act on. The sign of the ordinate of [z]P at a real place is not monotone in z, since E(ℝ)⁰ is a circle and the multiples of P are dense in it. Writing z as a sum of four squared indices costs four root points. This route is closed unless a new sign gadget for indices is found.

**5.3. The shared carrier as a compression of integrality tests.** Sun's count 2(5 + 5 + 1) + 5 costs 4 rational unknowns per additional integer index, against k + 1 = 20 per integer with a stand-alone definition of ℤ. It is not a Diophantine definition of ℤ⁵ in ℚ⁵: soundness only places the false certificates in a box, and the cutoff exclusions remove them. Lemma 1.1 shows that this weaker property is enough for many-one completeness. It is not enough for a definition of ℤ⁵ with fewer than 5 · 20 unknowns, which stays open.
