# Fixed-form bilinear systems never have a unique solution unless the form is rigid

Written proof, not independently audited.

This settles the parsimony question left open in the package FiniteFieldBilinearSystemCounts ("exactly which B over F_2 admit parsimonious #SAT reductions"), and strengthens its Corollary 1.2 from a congruence-based NP ⊆ RP barrier to an exact structural fact.

## 0. Setting

Let F be any field and B: F^m × F^n → F^p a bilinear map. A *B-system* S has left unknowns u_1, …, u_r ∈ F^m, right unknowns v_1, …, v_r ∈ F^n and rows

  Σ_{i,j} a^{(s)}_{ij} B(u_i, v_j) = c_s  (a^{(s)}_{ij} ∈ F, c_s ∈ F^p).

Let G_B = {(A, D) ∈ GL_m(F) × GL_n(F) : B(Au, Dv) = B(u, v) for all u, v}, acting on tuples diagonally: (u_i, v_j) ↦ (Au_i, Dv_j). Every row is a combination of terms B(u_i, v_j), so G_B maps Sol(S) bijectively onto itself. Write rad_L = {u : B(u, ·) = 0}.

## 1. The main lemma

**Theorem 1 (PROVED).** Suppose G_B ≠ 1. Then no B-system with r ≥ 1 has exactly one solution. More precisely, if S has a solution fixed by some g = (A, D) ∈ G_B with g ≠ 1, then S has at least |F| solutions (infinitely many if F is infinite).

*Proof.* Let s = (u_i, v_j) be a solution fixed by g, so Au_i = u_i for every i.

Case D ≠ 1. For every i, every v and every w: B(u_i, Dw) = B(Au_i, Dw) = B(u_i, w), so B(u_i, (D − 1)w) = 0. Pick τ = (D − 1)w ≠ 0. For λ ∈ F, replace v_1 by v_1 + λτ and keep everything else. Each term B(u_i, v_1 + λτ) = B(u_i, v_1), so every row still holds. This gives |F| distinct solutions.

Case D = 1. Then A ≠ 1, and for all u, v: B(Au, v) = B(Au, Dv) = B(u, v), so (A − 1)u ∈ rad_L. Pick ρ = (A − 1)u ≠ 0 and replace u_1 by u_1 + λρ: every term B(u_1 + λρ, v_j) = B(u_1, v_j). Again |F| solutions.

If S had exactly one solution, it would be fixed by all of G_B, in particular by some g ≠ 1, and then S would have at least |F| ≥ 2 solutions. ∎

**Remarks.**
- The argument uses one group element, no prime order, no congruence and no finiteness. It does not apply to box-restricted systems over Z, where translations leave the box.
- If |F| ≥ 3 the scalars (λ, λ^{−1}), λ ≠ 1, lie in G_B, so G_B ≠ 1 for every B. If B is degenerate, the unipotent maps (1 + N, 1) with N: F^m → rad_L, N(rad_L) = 0, lie in G_B (similarly on the right), so G_B ≠ 1. Hence G_B = 1 forces F = F_2 and B nondegenerate.
- Over Z without a box, G_B(Z) contains (−1, −1), so no integral B-system with r ≥ 1 has exactly one integer solution. (A unique solution would be fixed by (−1, −1), so it would be all zero, and then (0, any v) are all solutions.)

## 2. The parsimony criterion

Fix F = F_q. #BSys(B) is the function S ↦ #Sol(S). A *parsimonious reduction* is a polynomial-time map f from CNF formulas to B-systems with #Sol(f(φ)) = #SAT(φ) for every φ.

**Theorem 2 (PROVED, the "if" direction inherited).** For every bilinear B over F_q:
- (a) If G_B(F_q) = 1, a parsimonious reduction from #3SAT to #BSys(B) exists.
- (b) If G_B(F_q) ≠ 1 and a parsimonious reduction exists, then P = NP.
- (c) If G_B(F_q) ≠ 1 and some polynomial-time f satisfies #Sol(f(φ)) = #SAT(φ) only whenever #SAT(φ) ≤ 1, then NP ⊆ RP.

So, assuming P ≠ NP, #BSys(B) admits parsimonious reductions from #SAT exactly when G_B(F_q) = 1, which happens only over F_2 and only for nondegenerate B.

*Proof.* (a) is Theorem 2.2 of FiniteFieldBilinearSystemCounts: when G_B = 1 the compiled system S_φ has #Sol(S_φ) = |Aut(β)(F_2)| · 2^0 · #SAT(φ) = #SAT(φ).

(b) By Theorem 1, a B-system with r ≥ 1 never has exactly one solution, while a system with r = 0 has #Sol = [c = 0], computable at once. So, for parsimonious f,

  #SAT(φ) = 1 ⟺ f(φ) has r = 0 and all right sides zero,

which puts USAT = {φ : #SAT(φ) = 1} in P. USAT is coNP-hard under deterministic reductions: for a CNF φ(x_1, …, x_k) let ψ(x, y) be the CNF with clauses (y ∨ C) for each clause C of φ and (¬y ∨ ¬x_i) for each i. Assignments with y = 1 must have x = 0 and satisfy every (y ∨ C): exactly one. Assignments with y = 0 are the satisfying assignments of φ. So #SAT(ψ) = 1 + #SAT(φ), and φ is unsatisfiable iff ψ ∈ USAT. (If 3-CNF inputs are required, cut the 4-clauses with definitional variables z ↔ (ℓ_3 ∨ ℓ_4); this preserves counts.) Hence coNP ⊆ P and P = NP.

(c) The same equivalence holds on inputs with #SAT ≤ 1, so the promise problem Unique-SAT is in P, and NP ⊆ RP by Valiant–Vazirani. ∎

**Corollary 3 (the F_2 question).** Over F_2 the exact criterion is G_B(F_2) = 1. Every form with a nontrivial automorphism (A, D), of any order, is excluded, including forms of odd-order group that escape every congruence of the earlier package. Example: the F_4-multiplication F_2^2 × F_2^2 → F_2^2 has G_B ≅ F_4^× ≅ C_3; its systems never have a unique solution. The dot product on F_2^2 and every form β_1 ⊕ β_2 with a nontrivial factor group are excluded at once. The form uv on F_2 has G_B = 1 and is parsimonious.

**Corollary 4 (q ≥ 3).** Over F_q with q ≥ 3, every B-system with r ≥ 1 has 0 or at least q − 1 ≥ 2 solutions: a solution fixed by a nontrivial element gives at least q by Theorem 1, and otherwise the scalar group F_q^× acts freely on it. The bound q − 1 is attained (uv = 1 over F_q has the q − 1 solutions (λ, λ^{−1})).

## 3. How this sits with the earlier congruences

- The earlier Theorem 1.1(d) needed a prime-order element whose fixed-space restriction B_g is zero or degenerate. In fact every element g = (A, D) of order p = char F has B_g degenerate: with N = D − 1 nilpotent and nonzero, pick τ ∈ im N ∩ ker N ≠ 0; then τ ∈ V^g and B(U^g, τ) = 0 by the computation in Theorem 1, so τ lies in the right radical of B_g (and if D = 1 then B itself is degenerate). So p | |G_B| alone gives #Sol ≡ 0 (mod p) for every system with r ≥ 1.
- Theorem 1 is a different mechanism from the congruences. Congruences constrain #Sol modulo a prime and say nothing about odd-order groups over F_2. Theorem 1 only excludes the single value #Sol = 1, but it does so for every nontrivial group. That one value is exactly what parsimony and Valiant–Vazirani need.
- Orbit counting remains parsimoniously #P-complete for every B and q (earlier Theorem 2.4); nothing here changes that.

## 4. Self-check and weakest step

- A unique solution is fixed by every element of G_B, because G_B permutes Sol(S). Checked.
- Case D ≠ 1 uses only that every left unknown of s is A-fixed; the right unknowns are arbitrary. Case D = 1 uses no fixed-point property at all (im(A − 1) ⊆ rad_L).
- The padded-unknown convention (r left, r right, unused unknowns allowed) is harmless: unused unknowns only multiply counts, and Theorem 1 holds with them.
- Theorem 2(b) needs the reduction to be parsimonious on all inputs; Theorem 2(c) needs it only on #SAT ≤ 1.
- **Weakest step:** direction (a) is inherited from the earlier package (the transplant of the feasible Manin compiler to F_2). Directions (b), (c) and Theorem 1 are self-contained.

## References

L. G. Valiant, V. V. Vazirani, NP is as easy as detecting unique solutions, TCS 47 (1986). A. Blass, Y. Gurevich, On the unique satisfiability problem, Information and Control 55 (1982). F. Manin, Rational homotopy type and computability, arXiv:2007.10632 (Conjecture 7.2). Repository packages: FiniteFieldBilinearSystemCounts, FeasibleManinBilinearSystems.
