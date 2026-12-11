# Proofs

[G] = D. Goel, Hexagon 2612.00955. Put Y := (Y_1, Y_2, Y_3) := (log 2, log 3, log 5) and |Y|² := Σ_p log² p. The only arithmetic input about Y is that log 2, log 3, log 5 are Q-linearly independent (unique factorisation). Everything below is unconditional.

## 1. The Koszul pencil

Let V be the 3×4 matrix with rows

  w_1 = (Y_1, Y_2, Y_3, 0),  w_2 = (Y_2, −Y_1, 0, Y_3),  w_3 = (Y_3, 0, −Y_1, −Y_2).

Its columns are col_1 = Y and the three Koszul syzygies of Y:

  col_2 = (Y_2, −Y_1, 0),  col_3 = (Y_3, 0, −Y_1),  col_4 = (0, Y_3, −Y_2),

which satisfy

  Y_3·col_2 − Y_2·col_3 + Y_1·col_4 = 0.  (1.1)

The entries lie in Λ := Z log 2 + Z log 3 + Z log 5, and V/log 2 has entries in Z + Zκ_1 + Zκ_2 with κ_1 = log 3/log 2 and κ_2 = log 5/log 2. This is the rank-three analogue of the matrices A + κB in [G, Lemma 6.1]. For a ∈ Z^4, the vector Va is the vector of logarithms of the three monomials

  z(a) := (2^{a_1}3^{a_2}5^{a_3}, 3^{a_1}2^{−a_2}5^{a_4}, 5^{a_1}2^{−a_3}3^{−a_4}).

**Proposition 1.1.**
(i) V has rank 3.
(ii) Γ := {y ∈ R^3 : y^T V ∈ Z^4} = Z·Y/|Y|².
(iii) U := span_R Γ = R·Y is not a rational subspace of R^3.
(iv) The closure of VZ^4 in R^3 is ⋃_{ν ∈ Z} P_ν with P_ν := {ℓ : Y·ℓ = ν|Y|²}. Moreover Y·(Va) = a_1|Y|².
(v) Let V′ be the 3×3 matrix with columns col_2, col_3, col_4. Its kernel is R·(Y_3, −Y_2, Y_1). The map V′ : Z^3 → Y^⊥ is injective and has dense image in the plane Y^⊥.

*Proof.* (i) The minor on columns 1, 2, 3 is Y_1(Y_1² + Y_2² + Y_3²) ≠ 0.

(ii) Let y^T V = (α, β, γ, δ) ∈ Z^4. Dotting y with (1.1) gives Y_3β − Y_2γ + Y_1δ = 0. By Q-linear independence of the logarithms, β = γ = δ = 0. Now col_2 and col_3 are independent and orthogonal to Y, so they span Y^⊥ together with col_4. Hence y ∈ RY, and y·Y = α forces y = αY/|Y|². Conversely Y^T V = (|Y|², 0, 0, 0), because the syzygies are orthogonal to Y.

(iii) A nonzero rational vector in RY would make the coordinates of Y proportional over Q.

(iv) By Pontryagin duality for closed subgroups of R^3, the closure of the subgroup VZ^4 is {ℓ : y·ℓ ∈ Z for all y ∈ Γ} = {ℓ : Y·ℓ/|Y|² ∈ Z}. The identity Y·(Va) = (Y^T V)·a = a_1|Y|² was shown in (ii).

(v) By (1.1) the vector (Y_3, −Y_2, Y_1) lies in the kernel, and the kernel is one-dimensional because col_2 and col_3 are independent. A nonzero integer vector proportional to (log 5, −log 3, log 2) would contradict Q-linear independence, so V′ is injective on Z^3. For density, a character of Y^⊥ is ℓ ↦ y·ℓ with y ∈ R^3. It is trivial on V′Z^3 iff y·col_i ∈ Z for i = 2, 3, 4. By (1.1) and the argument in (ii) all three values vanish, so y ⊥ Y^⊥ and the character is trivial on Y^⊥. ∎

**Proposition 1.2.** The surfaces

  Σ_ν := exp(P_ν) = {z ∈ R^3_{>0} : z_1^{log 2} z_2^{log 3} z_3^{log 5} = 2^{ν log 2} 3^{ν log 3} 5^{ν log 5}}

are not semialgebraic. The closure of {z(a) : a ∈ Z^4} in R^3_{>0} is ⋃_ν Σ_ν.

*Proof.* On Σ_0 ∩ {z_2 = 1} we have z_3 = z_1^{−log 2/log 5}. A power function t ↦ t^ρ on (0, ∞) is semialgebraic only for rational ρ, because semialgebraic functions of one variable have Puiseux expansions at infinity with rational exponents. Here log 2/log 5 ∉ Q. The same argument applies to every Σ_ν. The closure statement is Proposition 1.1(iv) after exponentiating. ∎

**Corollary 1.3 (no rank-three transcendental-slope lemma).**
- [G, Lemma 6.1(1)] says: for V = A + κB with one transcendental κ, the space U is spanned by rational vectors. The same statement for V = A + κ_1B + κ_2C fails for the matrix above. The failure uses only that 1, κ_1, κ_2 are Q-linearly independent, so no transcendence hypothesis can restore it: not four exponentials, not Schanuel.
- The near monomials of this pencil do not collapse to algebraic curves, as they do in [G, Example 6.3]. Their closure is a union of non-semialgebraic surfaces.
- Hence Step 5 of [G, Proposition 6.2], which eliminates the dense real coordinates by Tarski–Seidenberg, has no rank-three counterpart.

## 2. A reachability instance carrying the pencil

The idea of storing visited points in coordinates with eigenvalue 1 is the one used, for general M, in the companion package MultipleReachabilityIsTheExistentialTheoryOfAnOrbit (Theorem 1). Here is the diagonal special case, written out.

Let M′ := diag(2, 3, 5) ⊕ I_15 ∈ Q^{18×18}. Coordinates are (u, ζ_0, …, ζ_4), with u ∈ R^3 evolving by diag(2, 3, 5) and ζ_j ∈ R^3 fixed. Write ζ_{j,p} for the p-coordinate of ζ_j (p ∈ {2, 3, 5}). Define rational functions

  Z_1(ζ) := (ζ_{1,2}/ζ_{0,2})(ζ_{2,3}/ζ_{0,3})(ζ_{3,5}/ζ_{0,5}),
  Z_2(ζ) := (ζ_{1,3}/ζ_{0,3})(ζ_{0,2}/ζ_{2,2})(ζ_{4,5}/ζ_{0,5}),
  Z_3(ζ) := (ζ_{1,5}/ζ_{0,5})(ζ_{0,2}/ζ_{3,2})(ζ_{0,3}/ζ_{4,3}).

For a box Ω = Π_p (b_p^−, b_p^+) with rational 0 < b_p^− < b_p^+ define:

  S_Ω := {(u, ζ) : u = (1, 1, 1), all ζ_{j,p} > 0, the ζ_j pairwise distinct, Z(ζ) ∈ Ω},
  T_j := {(u, ζ) : u = ζ_j}  (j = 0, …, 4).

- I_OMR(Ω): the OMR_5 instance (M′, S_Ω; T_3, T_0, T_1, T_4, T_2), targets visited in this order.
- I_MR(Ω): the MR_5 instance (M′, S_Ω, T_0 ∪ ⋯ ∪ T_4).

At time n the point is (u, ζ) with u = (2^n, 3^n, 5^n). It lies in T_j iff ζ_j = (2^n, 3^n, 5^n).

**Proposition 2.1.** Put F^± := Σ_p log p·log b_p^±. Then:

  I_OMR(Ω) is positive ⇔ ∃ν ∈ Z, ν ≥ 1: F^− < ν|Y|² < F^+;
  I_MR(Ω) is positive ⇔ ∃ν ∈ Z \ {0}: F^− < ν|Y|² < F^+.

*Proof.* (⇒) Let a start point and times n_3 < n_0 < n_1 < n_4 < n_2 witness I_OMR(Ω). Then ζ_j = (2^{n_j}, 3^{n_j}, 5^{n_j}), and with a_i := n_i − n_0 (i = 1, …, 4) we get Z(ζ) = z(a) by direct substitution. So V a = log z(a) lies in the open box log Ω. By Proposition 1.1(iv), Y·(Va) = a_1|Y|² with a_1 = n_1 − n_0 ≥ 1. Since all Y_p > 0, the linear form Y·ℓ maps the box log Ω onto (F^−, F^+). For I_MR the times are distinct but unordered, so a_1 ≠ 0.

(⇐) Let ν ≥ 1 with ν|Y|² ∈ (F^−, F^+). Then P_ν ∩ log Ω is a nonempty relatively open subset of the plane P_ν = νY + Y^⊥. The open cone C := {(a_2, a_3, a_4) : a_3 < 0 < a_4 < a_2} contains the kernel ray R_{>0}(log 5, −log 3, log 2) of V′. Proposition 1.1(v) and the cone-density argument (Lemma 3.2 of the companion package ComplexRankTwoBoxInstancesEncodeFourExponentials, verbatim with Z^3 → Y^⊥ in place of Z^2 → R × T) show that V′(C ∩ Z^3) is dense in Y^⊥, using points deep along the ray. Pick such a point (a_2, a_3, a_4), deep enough that a_4 > ν, with νY + V′(a_2, a_3, a_4) ∈ log Ω. Set

  n_3 := 0, n_0 := −a_3, n_1 := n_0 + ν, n_4 := n_0 + a_4, n_2 := n_0 + a_2.

Then n_3 < n_0 < n_1 < n_4 < n_2. Let ζ_j := (2^{n_j}, 3^{n_j}, 5^{n_j}) (pairwise distinct) and u := (1, 1, 1). Then Z(ζ) = z(ν, a_2, a_3, a_4) ∈ Ω, so the point lies in S_Ω and visits T_3, T_0, T_1, T_4, T_2 at the times n_3 < n_0 < n_1 < n_4 < n_2.

For I_MR: each T_j is visited at most once, since n ↦ (2^n, 3^n, 5^n) is injective, and the ζ_j are distinct. So five visits means five distinct times, one per T_j, in some order. The witness above also works for MR. Conversely an MR witness gives a ∈ Z^4 with a_1 = n_1 − n_0 ≠ 0. ∎

So the answer to every box instance is the truth value of strict inequalities between sums of three products of logarithms:

  Σ_p log p·log(b_p^−/p^ν) < 0 < Σ_p log p·log(b_p^+/p^ν).

## 3. The zero test

For β = (β_2, β_3, β_5) ∈ Q_{>0}^3 put

  F(β) := log 2·log β_2 + log 3·log β_3 + log 5·log β_5,  𝒵 := {β ∈ Q_{>0}^3 : F(β) = 0}.

**Theorem 3.1.** If OMR_5 (or MR_5) is decidable for M′ = diag(2, 3, 5) ⊕ I_15, then 𝒵 is decidable. The reduction is explicit.

*Proof.* Let β be given. All logarithms of rationals are computable reals. Compute F(β) to within |Y|²/8. If the approximation exceeds |Y|²/8 in absolute value, then F(β) ≠ 0. Otherwise |F(β)| < |Y|²/4.

Fix a rational ε > 0 with η′ := log(1 + ε)·log 30 < |Y|²/4. Consider two instances:
- Ω^−: b_p^− := pβ_p and b_p^+ := (1 + ε)pβ_p. Then F^− = |Y|² + F(β) and F^+ = F^− + η′.
- Ω^+: b_p^+ := pβ_p and b_p^− := pβ_p/(1 + ε). Then F^+ = |Y|² + F(β) and F^− = F^+ − η′.

In both cases the interval (F^−, F^+) lies in (|Y|²/2, 3|Y|²/2), so only ν = 1 can occur in Proposition 2.1. Hence

  I(Ω^−) is positive ⇔ −η′ < F(β) < 0,  I(Ω^+) is positive ⇔ 0 < F(β) < η′.

Ask the decision procedure both questions. If either answer is yes, F(β) ≠ 0. If both are no, then F(β) = 0 or |F(β)| ≥ η′. Compute F(β) to within η′/3: it is 0 iff the approximation is smaller than η′/2. ∎

**Proposition 3.2.**
(a) Schanuel's conjecture implies that 𝒵 is decidable. Indeed, F(β) = Σ_{p ∈ {2,3,5}} Σ_q e_q(β_p) log p·log q, where e_q is the q-adic valuation, is a quadratic form with integer coefficients in the logarithms of finitely many primes. Under Schanuel those logarithms are algebraically independent, so F(β) = 0 iff the form vanishes identically. That condition is decidable: e_p(β_p) = 0, e_q(β_p) + e_p(β_q) = 0 for p ≠ q in {2, 3, 5}, and e_q(β_p) = 0 for q ∉ {2, 3, 5}.
(b) The slice β_5 = 1 of 𝒵 is the vanishing of the 2×2 determinant of logarithms [[log 2, −log β_3], [log 3, log β_2]]. The four exponentials conjecture decides this slice: a vanishing determinant forces a Q-dependence of rows or columns, which is checkable by factorisation. For the full three-term 𝒵 we know no reduction to the four exponentials conjecture.

*Proof.* (a) is as stated. (b) The four exponentials conjecture says a 2×2 matrix of logarithms of algebraic numbers with rank 1 has Q-dependent rows or Q-dependent columns, and both conditions are finite checks on prime factorisations. ∎

## 4. What this means for Question 8.1(1)

- Goel suggests that rank three would need "information … of the kind addressed by the Four Exponentials Conjecture". Proposition 1.1 shows that the obstruction is not only a transcendence obstruction. Near clusters at rank three can have an irrational annihilator span U, unconditionally, and then the dense part of the near monomials lives on non-semialgebraic surfaces.
- Theorem 3.1 and Proposition 3.2(b) show that the transcendence input needed, at least for real-spectrum rank-three maps in dimension 18 and m = 5, includes zero recognition for sums of three products of logarithms. This contains the four exponentials slice and is not known to follow from it. In the opposite direction, Schanuel's conjecture gives that zero recognition, but we do not claim that Schanuel's conjecture yields decidability of rank-three multiple reachability. The recursion of [G, Proposition 6.2] would have to run on surfaces like Σ_ν, and its frozen integer coordinates may acquire non-algebraic bases. We have not resolved this.
- For non-box targets the critical values of Σ_p log p·log z_p on a semialgebraic set involve logarithms of numbers algebraic over Q(log 2, log 3, log 5). An example is the maximum over a ball, attained where z_p(z_p − z°_p) is proportional to log p. Zero recognition for these is a question about the real exponential field, decidable under Schanuel by Macintyre–Wilkie (cited by name, not opened). This is a remark, not a theorem.
- Whether Koszul-type clusters occur for M = diag(2, 3, 5) itself (d = 3) is open. In d = 3 the coupling between visits runs through the three coordinates of the start point only.
