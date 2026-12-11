# ThreeFourFiveProductsComputeMordellWeilGroups: proofs

Status: written proof, not independently audited. No computation is used.

## 0. Hypotheses, stated exactly

- **H_n.** Instance: an integer matrix A, an integer vector b, and n index triples; question: is there x ∈ Z^N with Ax = b and x_{i_t}x_{j_t} = x_{k_t} for t = 1..n? Equivalently (introduce one unknown per affine form) a linear system plus n constraints λ_t(x)·μ_t(x) = ν_t(x) with integer affine forms. Congruence conditions x ≡ ρ (mod M) are linear (x = ρ + My) and cost no products. Uniform decidability is meant: one algorithm for all instances.
- **m\*** = least n with H_n undecidable. Known: H_1, H_2 decidable and H_n undecidable for n ≥ 109 (D. Ganz, Hexagon 2612.00860, Theorems on two products and on the product threshold), so 3 ≤ m\* ≤ 109.
- **U_k.** Uniform decidability of solvability over Z of single polynomial equations with integer coefficients in k unknowns. k\* = least k with U_k false. U_1 is decidable (integer roots divide the constant term after removing powers of x), and U_11 is false (Z.-W. Sun, Sci. China Math. 64 (2021)), so 2 ≤ k\* ≤ 11.
- **RANK.** There is an algorithm that, given a Weierstrass equation of an elliptic curve E over Q, outputs rank E(Q). **RANK₂**, **RANK₁**: the same restricted to curves with full rational 2-torsion, resp. at least one rational 2-torsion point.
- **QS(4), (Γ), (Δ).** As in QuadraticSystemsInFourUnknownsThreeHardCores: QS(4) is solvability over Z of finitely many polynomials of degree ≤ 2 in 4 unknowns; (Δ) is the subproblem with two quadrics whose projective closure is a normal non-conical complete intersection; (Γ) asks for a primitive w with [w] on a smooth genus-one intersection E_0 of two quadrics in P³ and p ∈ Zw + DZ⁴.

## 1. Rules used, with sources

- (R1) Kummer map. For E: y² = f(x), f monic cubic over Z with nonzero discriminant, and the étale algebra L = Q[T]/(f), there is an injective homomorphism δ: E(Q)/2E(Q) → L^×/L^{×2}, given by P ↦ x(P) − T away from 2-torsion, with image in the finite computable group L(S,2) of classes with even valuation at all primes of L outside S = {primes dividing 2·disc(f)}. The same formula defines injective local maps δ_p: E(Q_p)/2E(Q_p) → (L⊗Q_p)^×/squares, compatible with δ. Proved: Silverman, AEC, Ch. X §1; Schaefer–Stoll (Trans. AMS 2004), §2–3.
- (R2) Local–global for squares. In a number field, an element that is a square in all but finitely many completions is a square. Moreover, a non-square is a non-square at a set of primes of positive density (Chebotarev in the quadratic extension). Proved: classical (e.g. Neukirch, ANT, Ch. VI; or Chebotarev directly).
- (R3) Decidability of the first-order theory of Q_p (Ax–Kochen, Ershov). The group law on E is given piecewise by polynomial maps over Q, so "P ∈ Q + 2E(Q_p)" is first-order over Q_p.
- (R4) E(Q_p)/2E(Q_p) is finite, and 2E(Q_p) is open in the compact group E(Q_p). Proved: standard (Silverman, AEC, Ch. VII).
- (R5) The 2-Selmer group Sel²(E/Q) is computable unconditionally, and 0 → E(Q)/2E(Q) → Sel² → Ш(E/Q)[2] → 0 is exact. Proved: Silverman, AEC, Ch. X §4.
- (R6) Saturation. Given points of E(Q) generating a subgroup G of finite index, a basis of E(Q) is computable (index bound from the regulator of G and a computable lower bound for canonical heights of non-torsion points; then finitely many divisibility tests). Proved: S. Siksek, Rocky Mountain J. Math. 25 (1995); J. Cremona, Algorithms for Modular Elliptic Curves.
- (R7) For distinct nonzero integers A, B, the curve D: u² − v² = At², u² − w² = Bt² in P³ is isomorphic over Q to E_{A,B}: y² = x(x − A)(x − B), by a computable isomorphism (the trivial 2-covering). Proved: Hexagon 2612.00860, Section on three and four products; Cassels, Lectures on Elliptic Curves.
- (R8) (Γ) ≤_T an oracle that returns Mordell–Weil generators of Jac(E_0). Proved: package GammaCoreCongruenceFilterIsEffective (repository Dugongue/MathProofs).
- (R9) (Γ) and (Δ) are subproblems of QS(4) (Γ by a truth-table reduction). Proved: QuadraticSystemsInFourUnknownsThreeHardCores.

No conjecture is used. In particular finiteness of Ш is never assumed.

## 2. The general reduction

**Setting.** Let E/Q be an elliptic curve and X ⊂ P^N a projective model of E over Z (a smooth curve with a computable isomorphism X ≅ E over Q). A rational point P of X has a primitive integer representative x ∈ Z^{N+1}, unique up to sign. For a prime p and k ≥ 1, a residue ρ_p ∈ (Z/p^k)^{N+1} is *p-primitive* if some coordinate is a unit mod p. Put

  Δ(ρ_p) = { P ∈ X(Q_p) : P has a p-primitive representative in Z_p^{N+1} congruent to ρ_p mod p^k }.

For a modulus M and ρ ∈ (Z/M)^{N+1} let I_X(ρ) be the question: is there x ∈ Z^{N+1} with x ≡ ρ (mod M) and x satisfying the equations of X?

**Lemma 2.1 (auxiliary primes).** Given E, one computes a finite set S' of primes such that the map c: E(Q)/2E(Q) → Π := ∏_{p∈S'} E(Q_p)/2E(Q_p) is injective.

*Proof.* By (R1), δ embeds E(Q)/2E(Q) into the finite computable group L(S,2). Enumerate its nonzero elements α_1, ..., α_m. For each α_i, L(√α_i) is a nontrivial extension of at least one factor field of L, so by (R2) there is a prime w_i of L, not above S, at which α_i is a non-square; such a w_i is found by searching primes and testing whether α_i is a square in the residue field (it is a unit there). Let S' be the set of rational primes below w_1, ..., w_m. If P ∈ E(Q) has c(P) = 0, then P ∈ 2E(Q_p) for every p ∈ S', so δ_p(P) is a square in (L⊗Q_p)^×, in particular at each w_i. Then δ(P) ≠ α_i for every i, so δ(P) = 1 and P ∈ 2E(Q) by injectivity of δ. ∎

**Lemma 2.2 (local classes are residue classes).** For each p ∈ S' one computes k_p ≥ 1 and the partition of the set of p-primitive residues ρ_p mod p^{k_p} with Δ(ρ_p) ≠ ∅ into the classes "Δ(ρ_p) lies in the same coset of 2E(Q_p)". Every nonempty Δ(ρ_p) lies in a single coset.

*Proof.* The cosets of 2E(Q_p) form a finite open cover of the compact space X(Q_p) (R4). The sets Δ(ρ_p) cover X(Q_p) and their diameters tend to 0 uniformly as k → ∞, so for large k each nonempty Δ(ρ_p) lies in one coset (Lebesgue number). The statements "Δ(ρ_p) ≠ ∅", "Δ(ρ_p) lies in one coset" and "Δ(ρ_p) and Δ(ρ'_p) lie in the same coset" are first-order sentences over Q_p with rational parameters (via the isomorphism X ≅ E and R3), hence decidable; test k = 1, 2, ... until all nonempty residues pass. This is Lemma 4.1 of CongruentNumbersInsideThreeProductSystems, with S' in place of S. ∎

The classes of Lemma 2.2 at level k_p are in bijection with the cosets meeting X(Q_p), i.e. with E(Q_p)/2E(Q_p). Let M = ∏_{p∈S'} p^{k_p}. For π = (π_p) ∈ Π let R(π) be the finite set of ρ ∈ (Z/M)^{N+1} whose p-component ρ_p is p-primitive, has Δ(ρ_p) ≠ ∅, and lies in the class π_p, for every p ∈ S'.

**Lemma 2.3.** π ∈ c(E(Q)) if and only if I_X(ρ) has a solution for some ρ ∈ R(π).

*Proof.* (⇒) Let P ∈ E(Q) with c(P) = π, and let x be a primitive integer representative of the corresponding point of X. Then x is p-primitive for every p, and with ρ := x mod M we have P ∈ Δ(ρ_p) and the class of ρ_p is π_p. So ρ ∈ R(π) and x solves I_X(ρ).
(⇐) Let x solve I_X(ρ) with ρ ∈ R(π). Each ρ_p is p-primitive, so x ≠ 0 and [x] ∈ X(Q). The vector x itself is a p-primitive representative congruent to ρ_p, so [x] ∈ Δ(ρ_p), whose coset is π_p. Hence c([x]) = π. ∎

**Theorem 2.4.** Given E, one computes a model X, a modulus M and finitely many residues such that |E(Q)/2E(Q)|, and hence rank E(Q), is a computable function of the answers to the finitely many questions I_X(ρ). (A truth-table reduction.) With one further unbounded search, a Mordell–Weil basis of E(Q) and dim_{F_2} Ш(E/Q)[2] are computable from the same answers.

*Proof.* By Lemma 2.3 the answers determine the subset c(E(Q)) ⊆ Π, and by Lemma 2.1, |E(Q)/2E(Q)| = |c(E(Q))|. Writing E(Q) ≅ Z^r ⊕ T with T finite, |E(Q)/2E(Q)| = 2^r·|T[2]| and |T[2]| = |E(Q)[2]| is computable from the rational roots of f. So r is computed. For generators: enumerate E(Q) by height, keeping the points found, until their images under c generate c(E(Q)) (which is now known); this search terminates because every element of c(E(Q)) is the class of some rational point. Let G be the subgroup generated by the points found and by T. Then G + 2E(Q) = E(Q), so E(Q)/G is a finitely generated abelian group equal to twice itself, hence finite (of odd order), and (R6) computes a basis of E(Q). Finally dim Ш[2] = dim Sel² − dim E(Q)/2E(Q) by (R5). ∎

## 3. Counting products: Theorems 1–4

The point of Theorem 2.4 is that only the single curve X (the trivial 2-covering) is ever queried, with congruences. The cost of I_X(ρ) is the cost of presenting X.

**Model A (full rational 2-torsion, three products).** Every E/Q with full rational 2-torsion is isomorphic, computably, to E_{A,B}: y² = x(x − A)(x − B) with A ≠ B nonzero integers (translate a 2-torsion point to 0 and scale). Take X = D from (R7). I_D(ρ) is the system in unknowns (u, v, w, t, s):

  (u − v)·(u + v) = A s,  (u − w)·(u + w) = B s,  t·t = s,  (u, v, w, t) ≡ ρ (mod M).

These are three product constraints with affine arguments plus linear conditions: an H_3 instance. (Eliminating s recovers D.) This is the instance family I(A,B;M,ρ) of Hexagon 2612.00860; the new point is that we query it for every π ∈ Π, with S' from Lemma 2.1 (for E_{A,B} one may take S' = S, by Lemma 3.1 of CongruentNumbersInsideThreeProductSystems).

**Theorem 1.** If H_3 is decidable, then for every E/Q with full rational 2-torsion, E(Q)/2E(Q), the rank, a basis of E(Q) and dim Ш(E/Q)[2] are computable. The rank is truth-table reducible to H_3. *Proof:* Theorem 2.4 with Model A. ∎

**Model B (one rational 2-torsion point, four products).** Such E has a model y² = x³ + ax² + bx with a, b ∈ Z. Embed E in P³ by the basis 1, x, y, x² of L(4O): (x, y) ↦ (1 : x : y : x²), O ↦ (0 : 0 : 0 : 1). The image is

  X_B: x_0x_3 = x_1²,  x_2² = x_1(x_3 + bx_0) + a·x_0x_3.

Check: on x_0 = 1 this is x_3 = x_1², y² = x³ + bx + ax². On x_0 = 0 the equations force x_1 = 0, then x_2 = 0, so the only point at infinity is (0:0:0:1). In the chart x_3 = 1 the gradients at the origin of x_0 − x_1² and x_2² − x_1(1 + bx_0) − ax_0 are (1, 0, 0) and (−a, −1, 0), which are independent, so the complete intersection is smooth at O; at affine points it is the smooth curve E. A smooth complete intersection of two quadrics containing the degree-4 curve E and equal to it as a set is E. With unknowns q_1..q_4 and z:

  x_0·x_3 = q_1, x_1·x_1 = q_2, x_2·x_2 = q_3, x_1·z = q_4, z = x_3 + bx_0, q_1 = q_2, q_3 = q_4 + a q_1,

plus x ≡ ρ (mod M): an H_4 instance.

**Theorem 2.** If H_4 is decidable, the conclusions of Theorem 1 hold for every E/Q with a rational 2-torsion point. *Proof:* Theorem 2.4 with Model B. ∎

**Model C (general, five products).** Every E/Q has a model y² = x³ + ax² + bx + c with a, b, c ∈ Z. The same embedding gives

  X_C: x_0x_3 = x_1²,  x_2² = x_1(x_3 + bx_0) + x_0(ax_3 + cx_0).

On x_0 = 1: y² = x(x² + b) + ax² + c ✓. At infinity only (0:0:0:1), and the gradients there are (1,0,0) and (−a,−1,0) as before. The products are x_0·x_3, x_1·x_1, x_2·x_2, x_1·z, x_0·z' with z = x_3 + bx_0, z' = ax_3 + cx_0, and the relations q_1 = q_2, q_3 = q_4 + q_5 are linear: an H_5 instance.

**Theorem 3.** If H_5 is decidable, the conclusions of Theorem 1 hold for every E/Q. *Proof:* Theorem 2.4 with Model C. ∎

**Model D (plane cubic, three unknowns).** X = the Weierstrass cubic F(X,Y,Z) = Y²Z − X³ − aX²Z − bXZ² − cZ³ in P². Then I_X(ρ) is the single equation F(ρ + My) = 0 in the three integer unknowns y, of degree 3.

**Theorem 4.** If single cubic equations in three integer unknowns are uniformly decidable, the conclusions of Theorem 1 hold for every E/Q. *Proof:* Theorem 2.4 with Model D. ∎

*Remark (prior art).* That deciding rational points on genus-one curves would compute ranks is classical (via n-descent: E(Q)/nE(Q) is the set of Selmer elements whose covering has a rational point), and so Theorem 4 is folklore in spirit; the present route needs no covering other than E itself. Theorem 1 improves Cor. 1.3 of TwoCoveringsAndRanksInsideFourProductSystems from H_4 to H_3 and answers its open question 3 (curves without full 2-torsion) with Theorems 2–3. It answers open question 2 of CongruentNumbersInsideThreeProductSystems ("rank ≥ 2 in H_3?") in the truth-table sense; a many-one embedding of "rank ≥ 2" into H_3 is not claimed. The obstruction of Rem. 1.4 there (a non-trivial 2-covering without points has no three-product presentation) does not apply, because only the trivial covering, which always has points, is used.

## 4. Pair worlds and thresholds: Theorems 5–8

**Theorem 5 (B).** H_3 decidable and ¬RANK₂ are incompatible. Equivalently: if there is no algorithm computing ranks of elliptic curves over Q with full rational 2-torsion, then m\* = 3.
*Proof.* Theorem 1 gives the incompatibility. Under ¬RANK₂, H_3 is undecidable, so m\* ≤ 3; and m\* ≥ 3 because H_2 is decidable. ∎

**Theorem 6 (B).** H_5 decidable and ¬RANK are incompatible; U_3 decidable and ¬RANK are incompatible. Hence in the ¬RANK world m\* ∈ {3, 4, 5} and k\* ∈ {2, 3}; in the ¬RANK₁ world m\* ∈ {3, 4}.
*Proof.* Theorems 2, 3, 4, with m\* ≥ 3 and k\* ≥ 2 from Section 0. ∎

*Reading.* Finiteness of Ш(E/Q)[2^∞] for all E implies RANK (2^k-descent terminates), so the ¬RANK world lies inside the world where some Ш[2^∞] is infinite. Theorems 5–6 say that that world is also one where Hilbert's tenth problem breaks with three products and three unknowns. Conversely, anyone proving m\* ≥ 4 unconditionally computes ranks of all full-2-torsion curves (and decides the congruent-number problem, Hexagon 2612.00860).

**Theorem 7 (D).** QS(4) ≤_m H_10 and (Δ) ≤_m H_8; also the homogeneous instances behind (Γ) are H_8 instances. Hence m\* ≥ 11 implies QS(4) decidable, and m\* ≥ 9 implies (Δ) decidable. Also QS(4) ≤_m U_4, so k\* ≥ 5 implies QS(4) decidable.
*Proof.* For QS(4): introduce w_{ij} = x_i·x_j for 1 ≤ i ≤ j ≤ 4 (ten products); each polynomial of degree ≤ 2 becomes linear in (x, w). For (Δ): by Lagrange's reduction over Q, each quadratic part Q_k (k = 1, 2) is Σ_{i≤4} λ_{ki} ℓ_{ki}² with rational λ_{ki} and rational linear forms ℓ_{ki}; clearing denominators, D_kQ_k = Σ c_{ki} m_{ki}·m_{ki} with integral linear forms m_{ki} and integers c_{ki}. Introduce unknowns for the m_{ki} (linear) and for the eight products; each equation becomes linear. For (Γ) the same applies to the two homogeneous quadrics, and the congruence p ∈ Zw + DZ⁴ is a finite disjunction of linear conditions. For U_4: q_1 = ... = q_s = 0 iff Σ q_k² = 0. ∎

**Theorem 8 (D).** If H_5 is decidable, then (Γ) is decidable. If H_3 (resp. H_4) is decidable, (Γ) is decidable on the instances whose Jacobian Jac(E_0) has full (resp. at least one) rational 2-torsion.
*Proof.* Jac(E_0) is computable from the pencil (classical invariant theory of a pair of quaternary quadratic forms). Theorems 1–3 and (R6) give Mordell–Weil generators of Jac(E_0) in the respective classes; (R8) finishes. ∎

## 5. What was killed, and what is open

- *Rank positivity for full-2-torsion curves in H_3*: prior art (CongruentNumbersInsideThreeProductSystems, Thm 5.1; Hexagon 2612.00860).
- *H_4 computes ranks with full 2-torsion*: prior art (TwoCoveringsAndRanksInsideFourProductSystems, Cor 1.3); improved here.
- *Deciding genus-one rational points computes ranks*: classical; only the unknown count of Theorem 4 is stated here.
- *Attempted: four products for every E/Q.* For Model C one needs a pencil member, other than the rank-3 cone x_0x_3 − x_1², whose quadratic part lies in the span of the cone's two products plus two further rational products. Writing the second quadric modulo the cone as x_2² − T(x_0, x_1, x_3) with a ternary form T, this asks for rational γ, β with T − γx_0x_3 − βx_1² a split binary product, i.e. a rational point with square discriminant on a plane cubic in (γ, β). This exists when c = 0 (Model B) but no general argument was found. OPEN.
