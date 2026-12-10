# Prescribed commutators in class-two groups: proofs

Status: informal, not independently audited.

Notation. [x, y] = x^{−1}y^{−1}xy. (W_e) is a standard numbering of the c.e. subsets of ℕ. For G of class ≤ 2 put Ḡ = G/Z(G) (written additively). The map β(x̄, ȳ) = [x, y] ∈ γ_2(G) ≤ Z(G) is well defined, ℤ-bilinear and alternating, by the identities [xx′, y] = [x, y]^{x′}[x′, y] and [x, yy′] = [x, y′][x, y]^{y′}, in which the conjugations act trivially on central elements. T = Γ(M) denotes the principal congruence subgroup of level M in SL_2(ℤ), and e_1 = (1, 0)ᵀ.

**Lemma 0 (CV-systems are β-systems).** A CV-system over G has a solution iff the system obtained by replacing every unknown U by an unknown Ū ∈ Ḡ, every constant g by ḡ, and every equation [U, V] = c by β(Ū, V̄) = c (with c ∈ γ_2(G); if some c ∉ γ_2(G) the system is unsolvable) has a solution.

*Proof.* [U, V] depends only on Ū, V̄, and every element of Ḡ lifts to G. ∎

## 1. Determinant systems in the plane

**Theorem 1.** Given finitely many conditions of the forms (a) det(u_i, u_j) = c_ij, (b) det(u_i, g) = c with fixed g ∈ ℤ², and (c) u_i ≡ r_i (mod M), on unknowns u_1, …, u_m ∈ ℤ², it is decidable whether a solution exists.

*Proof.* We may take a single modulus M ≥ 1 for all congruences (use the lcm, and replace each congruence by the finite disjunction of residues mod lcm). We may also assume all fixed vectors g in (b) are nonzero: if g = 0, the condition reads c = 0.

*Guess 1 (zeros).* Guess the set Z of unknowns that equal 0. Check that each congruence for i ∈ Z reads 0 ≡ r_i. Check that each condition of type (a) or (b) involving some i ∈ Z has c = 0, and delete those conditions. The remaining unknowns are nonzero.

*Guess 2 (contents).* Write each remaining u_i = g_i·ũ_i with g_i ≥ 1 and ũ_i primitive. If u_i occurs in a condition with c ≠ 0, then g_i divides that c, so guess g_i among the divisors. Otherwise u_i occurs only in conditions with c = 0 (which do not depend on g_i) and in congruences (which depend only on g_i mod M), so guess g_i ∈ {1, …, M}. In every case g_i ranges over a finite computable set. A solution with arbitrary contents can be modified to one with the guessed representative without breaking any condition.

*Matrix form.* Write ũ_i = A_i e_1 with A_i ∈ SL_2(ℤ), and write every fixed g = h·B e_1 with h ≥ 1 and a fixed B ∈ SL_2(ℤ). By Lemma 2.1 of RankTwoIntegerMatrixCompletionIsDecidable, det(Ae_1, Be_1) = (A^{−1}B)_{21}. So:
- (a) becomes X_ij := A_i^{−1}A_j ∈ L(c_ij/(g_i g_j)) (reject the guess if the quotient is not an integer);
- (b) becomes Y_i := A_i^{−1}B ∈ L(c/(g_i h)), with the constant B;
- (c) becomes g_i A_i e_1 ≡ r_i (mod M). This depends only on A_i mod M, so it says that A_i lies in a finite union of cosets of Γ(M).

Here L(d) = {X ∈ SL_2(ℤ) : X_21 = d} is a finite union of double cosets ⟨T⟩X⟨T⟩, T = (1 1; 0 1), computable from d (op. cit. Lemma 2.2). A coset of the finite-index subgroup Γ(M) is a rational subset, since a finite-index subgroup of a finitely generated group is finitely generated. For each guess we therefore get a conjunction of equations X_ij = A_i^{−1}A_j and Y_i = A_i^{−1}B (with constants B) and rational constraints, over the finitely generated virtually free group SL_2(ℤ). By Diekert–Elder, arXiv 1701.03297, Theorem 14.2, such a formula can be decided. Conversely, a solution of the group formula gives the vectors g_i A_i e_1, which satisfy (a)–(c). There are finitely many guesses. ∎

The graph of the pairs (i, j) in (a) is arbitrary. Nothing in the argument uses bipartiteness.

## 2. Rank two is decidable

**Theorem 2.** Let G be finitely generated of class ≤ 2 with h(Ḡ) ≤ 2. Then CV(G) is decidable.

*Proof.* By Lemma 0 we work with β on Ḡ. The group Ḡ is finitely generated abelian. Write Ḡ = L ⊕ F with F finite and L ≅ ℤ^h, h ∈ {0, 1, 2}.

First, h ≠ 1. Over ℚ, β is nondegenerate on L ⊗ ℚ. Indeed, if β(x̄, ·) takes only torsion values, say of order dividing m, then [x^m, g] = [x, g]^m = 1 for all g, so x^m ∈ Z(G) and x̄ has finite order. Hence the image of β ⊗ ℚ is nonzero on L ⊗ ℚ unless L = 0, and an alternating form with zero left radical on L ⊗ ℚ forces even rank. So h ∈ {0, 2}.

Let T_2 be the torsion subgroup of γ_2(G) and e its exponent. Fix a splitting γ_2(G) = ⟨ŵ⟩ ⊕ T_2 when γ_2(G) is infinite. If γ_2(G) is finite, put ŵ = 1. Every value then decomposes uniquely as β = β_ℤ·ŵ + τ, with β_ℤ ∈ ℤ and τ ∈ T_2. Both parts are bilinear.

- *h = 0.* Ḡ is finite and β takes finitely many values. Try all assignments of the unknowns in Ḡ.
- *h = 2.* Let p, q be a basis of L. Then β_ℤ(ap + bq + f, a′p + b′q + f′) = δ·(ab′ − ba′) with δ = β_ℤ(p, q) ≠ 0, because β_ℤ is trivial on F (torsion maps to torsion). The torsion part τ(ξ, η) is bilinear with values in T_2, so it depends only on the residues of the L-coordinates mod e and on the F-components. Guess, for each unknown, its F-component and its L-coordinates mod e. There are finitely many guesses. For each guess, evaluate every τ-part, and check that it equals the T_2-component of the right side. Each remaining condition is β_ℤ = (ℤ-component of the right side), i.e. δ·det(u_i, u_j) = c_ij or δ·det(u_i, ḡ_L) = c. Divide by δ, or reject the guess if δ does not divide. Add the congruences u_i ≡ (guessed residue) (mod e). This is an instance of Theorem 1. ∎

## 3. Rank four is universal

**Theorem 3.** Let G be finitely generated of class 2 with γ_2(G) = ⟨w⟩ ≅ ℤ and h(Ḡ) ≥ 4. There is a fixed CV-system S(e, n) over G, all of whose right sides are fixed powers of w except two right sides w^{d_1 e} and w^{d_1 n}, such that S(e, n) is solvable iff n ∈ W_e.

*Proof.* Identify w^k with k, so β : Ḡ × Ḡ → ℤ. Torsion elements of Ḡ pair to 0, since the values are torsion-free. So β factors through Λ = Ḡ/tors ≅ ℤ^{2n}, n ≥ 2, where it is alternating and nondegenerate (proof of Theorem 2). By the Frobenius normal form of integral alternating matrices, Λ has a basis p_1, q_1, …, p_n, q_n with β(p_i, q_j) = d_i δ_ij, β(p_i, p_j) = β(q_i, q_j) = 0, and 1 ≤ d_1 | d_2 | ⋯. Fix lifts P_i, Q_i ∈ G. These are the constants. Put k = d_2/d_1 ∈ ℤ_{≥1}.

*Rows and columns.* Every unknown of S is declared a row or a column. For ξ = Σ(a_i p_i + b_i q_i) ∈ Λ we have β(ξ, q_j) = d_j a_j and β(ξ, p_j) = −d_j b_j.
- A *row* X has the confinement equations [X, P_2] = 1 (so b_2 = 0) and [X, P_i] = [X, Q_i] = 1 for i ≥ 3. Its slots are s = (s_1, s_2, s_3) = (a_1, b_1, a_2). The slot s_1 is pinned to α by [X, Q_1] = w^{d_1α}, s_2 by [X, P_1] = w^{−d_1α}, and s_3 by [X, Q_2] = w^{d_2α}.
- A *column* Y has the confinement equations [Q_2, Y] = 1 (so a′_2 = 0) and [P_i, Y] = [Q_i, Y] = 1 for i ≥ 3. Its slots are t = (b′_1, −a′_1, b′_2). The slot t_1 is pinned to α by [P_1, Y] = w^{d_1α}, t_2 by [Q_1, Y] = w^{d_1α}, and t_3 by [P_2, Y] = w^{d_2α}.

For a row X and a column Y,
  β(X̄, Ȳ) = d_1(a_1 b′_1 − b_1 a′_1) + d_2 a_2 b′_2 = d_1·N(s, t),  N(s, t) := s_1t_1 + s_2t_2 + k·s_3t_3.
So the equation [X, Y] = w^{d_1 c} says exactly N(s, t) = c. Each row's image in Λ is exactly s_1p_1 + s_2q_1 + s_3p_2. Each column's image is −t_2p_1 + t_1q_1 + t_3q_2. Any slot values are realised, by X = P_1^{s_1}Q_1^{s_2}P_2^{s_3} and similarly for columns.

*Carrier types* (pinned slots are numbers, free slots are letters):
- rows R(x) = (x, 1, 1), A(s) = (k, 0, s), A′(s) = (0, k, s), S(s) = (k, k, s), and the fixed row K = (k, k, 0);
- columns D(y, v) = (y, v, 1), D(1, v), D(y, 0).

*Basic relations.* Each relation below is a single equation [X, Y] = w^{d_1 c} with c ∈ {0, k}:
- (KD) N(K, D(y, v)) = k(y + v) = 0 forces v = −y.
- (AD) N(A(s), D(y, v)) = k(y + s) = 0 forces y = −s.
- (A′D) N(A′(s), D(y, v)) = k(v + s) = 0 forces v = −s.
- (RD) N(R(x), D(y, v)) = xy + v + k = k forces v = −xy. With y pinned to 1 it forces v = −x.
- (SD) N(S(s), D(a, b)) = k(a + b + s) = 0 forces s = −(a + b).
- (SD₀) N(S(s), D(y, 0)) = k(y + s) = 0 forces y = −s.

*Encoding.* Take the system 𝒮 of FixedObjectUniversalityForDecisionProblems, Lemma 1.1, in integer unknowns with relations z = x + y, z = x·y, z = 1, z = E, z = N. Rewrite each addition z = x + y as u = zero − y, z = x − u (with the unknown zero, zero = 0 being forced in 𝒮). Then every relation has the form z = x − y, z = xy, or a pin. For each unknown z of 𝒮 introduce a canonical column D_z = D(z, v_z), with (KD) against K, so that v_z = −z. Using fresh auxiliary carriers:
- A_z := A(s) with (AD) against D_z gives s = −z. A′_z := A′(s) with (A′D) against D_z gives s = z. R_z := R(x) with (RD) against a column D(1, v), where (A′D) of A′_z against D(1, v) gives v = −z, and so x = z.
- *Copy into D_z.* If some column D(y, ·) has slot y = ζ, then a fresh A(s) with (AD) against both D(y, ·) and D_z gives s = −ζ and z = −s = ζ.
- *Product z = xy.* Take a fresh column M = D(y′, v′). (AD) of A_y against M gives y′ = y. (RD) of R_x against M gives v′ = −xy. (A′D) of A′_z against M gives v′ = −z. Hence z = xy.
- *Difference z = x − y.* Take a fresh column D(a, b). (AD) of A_x against it gives a = x. (A′D) of A′_y against it gives b = −y. Then a fresh S(s) with (SD) gives s = y − x, and with (SD₀) against a fresh D(y_2, 0) gives y_2 = x − y. Copy y_2 into D_z.
- *Pins.* z = α is the equation [P_1, D_z] = w^{d_1α}. This is used with α = 1, and with the two parameter pins z_E = e and z_N = n, whose right sides are w^{d_1 e} and w^{d_1 n}.

*Correctness.* If S(e, n) has a solution, read off the slot values. The equations force exactly the relations listed, so the values t_1(D_z) satisfy 𝒮 with E = e, N = n, and n ∈ W_e. Conversely, given a solution of 𝒮, assign each canonical column its values (z, −z, 1), and assign each fresh auxiliary carrier the slot value forced by its defining relations. Every auxiliary carrier is used in one gadget only, so the values are consistent and every equation holds. Then realise the rows and columns by products of the P_i, Q_i. All right sides other than the two parameter pins are among 1, w^{±d_1}, w^{d_2}, w^{d_1k} = w^{d_2}. ∎

The index-set consequences are those of FixedObjectUniversalityForDecisionProblems, Corollary 2.2, transported along R_e = W_e.

**Corollary 3.1.** CV(H_{2n+1}(ℤ)) is decidable for n = 1 (Theorem 2) and fixed-system universal for n ≥ 2 (Theorem 3, with d_1 = d_2 = 1). CV(H_3(ℤ) × H_3(ℤ)) is decidable: a CV-system over a direct product splits into its two coordinate systems, and Theorem 2 applies to each. If CV(G) is fixed-system universal, so is CV(G × K) for every K (put all K-coordinates of the right sides equal to 1, and constants (g, 1)).

## 4. One commutator per equation is not an invariant

**Theorem 4.** In H = H_3(ℤ) = ⟨a, b | z = [a, b] central⟩ there is a fixed system, universal in the sense of Theorem 3 with right sides z^{e}, z^{n}, all of whose equations are of two kinds: [U, V] = z^c with U an unknown and V an unknown or one of the constants a, b, ab; or P = Q·R^{±1} with Q, R unknowns or constants, where the unknown P is the left side of no other product equation.

*Proof.* H̄ = ℤ² with ā = (1, 0), b̄ = (0, 1), and β = det, so [a^p b^q, a^r b^s] = z^{ps − qr}.
- *Horizontal carrier* X_x: [X, a] = 1 forces X̄ = (x, 0). *Vertical carrier* V_y: [V, b] = 1 forces V̄ = (0, y).
- *Pins.* [X, b] = z^{c} forces x = c.
- *Transfer.* C = X_t·V_s (fresh C) together with [C, ab] = 1 gives det((t, s), (1, 1)) = t − s = 0, i.e. t = s. This copies between horizontal and vertical carriers in both directions.
- *Equality of horizontals.* F = X·X′^{−1} (fresh F) together with [F, b] = 1 gives x = x′.
- *Product z = xy.* A = X_x·V_s and B = V_y·a (fresh A, B) together with [A, B] = 1 give det((x, s), (1, y)) = xy − s = 0. So s = xy, and the transfer copies s to X_z.
- *Sum z = x + y.* S = X_x·X_y (fresh S) has S̄ = (x + y, 0); equality of horizontals with X_z.

Apply this to 𝒮. *Central coordinates.* Commutator equations do not see central coordinates. Each product equation P = Q R^{±1} determines the central coordinate of its left side P from those of Q and R, and P is the left side of no other product equation. So, given the images in H̄, the central coordinates can always be chosen: take the non-left-side unknowns arbitrary, then each left side is determined. Hence a solution of 𝒮 lifts to the group system, and conversely the images in H̄ of any group solution satisfy 𝒮. ∎

## 5. Free nilpotent groups of class two

**Theorem 5.** For every r ≥ 2, CV(N_{r,2}) is decidable.

*Proof.* Here Ḡ = ℤ^r, γ_2 = Z(N_{r,2}) = Λ²ℤ^r (for r ≥ 2), and β(x, y) = x ∧ y. The equations are x_i ∧ x_j = c and x_i ∧ g = c with c ∈ Λ²ℤ^r.

(i) If c ≠ 0 is not decomposable (c ∧ c ≠ 0 in Λ⁴, or more generally c not of the form x ∧ y over ℚ), the equation is unsolvable. For decomposable c ≠ 0 let L_c = {v ∈ ℤ^r : v ∧ c = 0} be the saturated rank-2 lattice of its plane, and fix a generator ω_c of Λ²L_c ≅ ℤ. Then x ∧ y = c with c ≠ 0 holds iff x, y ∈ L_c and det_{L_c}(x, y)·ω_c = c, where det_{L_c} is computed in a basis of L_c. Indeed, x and y span the plane of c over ℚ, so they lie in ℚ-span ∩ ℤ^r = L_c.

(ii) Call an unknown *active* if it occurs in an equation with c ≠ 0. Set every inactive unknown to 0. This satisfies all of its equations, which have c = 0. An active unknown must be nonzero, and must lie in D_i := ∩ L_c over its equations with c ≠ 0 (with L_c computed from the right side; for x_i ∧ g = c, also check g ∈ L_c). For an equation x_i ∧ g = 0 with g ≠ 0, intersect D_i with ℚg. For equations x_i ∧ x_j = 0 between active unknowns, both are nonzero and so parallel. Parallelism is transitive on nonzero vectors, so each connected component K of these zero-equations lies on one rational line inside D_K := ∩_{i∈K} D_i.

(iii) If some D_K has rank 0, reject. If D_K has rank 1, say D_K = ℤp with p primitive, then every x_i (i ∈ K) is t_i p with t_i ≠ 0. Since x_i is active, t_i(p ∧ y) = c ≠ 0 for some equation. Because p ∧ ℤ^r is a direct summand of Λ²ℤ^r, t_i divides the content of c. Guess the finitely many t_i; the x_i become constants. If |K| ≥ 2 and D_K has rank 2, then all D_i (i ∈ K) are planes containing D_K, so they equal it. Iterate (ii)–(iii) until every remaining unknown has a plane domain D_i, and every zero-equation between unknowns joins unknowns with the same domain.

(iv) An equation x_i ∧ x_j = c ≠ 0 forces D_i = D_j = L_c. So the remaining system splits into independent subsystems, one for each plane L. In a basis of L each subsystem is a system of determinant conditions det(x_i, x_j) = c′, det(x_i, g′) = c′ (constants g′ ∈ L coming from the original constants and from guessed line unknowns), and det(x_i, x_j) = 0. Each subsystem is decided by Theorem 1. There are finitely many guesses. ∎

## 6. Heisenberg groups over rings

**Proposition 6.** Let O be a commutative ring whose additive group is finitely generated, and let H_3(O) be the group of upper unitriangular 3 × 3 matrices over O. Then H_3(O)/Z = O², γ_2 = O, and β(x, y) = x_1y_2 − x_2y_1. So CV(H_3(O)) is the problem of determinant conditions over O². Its bipartite part, after y ↦ Jy, is the problem of completing a partial matrix over O to one of the form U Wᵀ with U, W having two columns over O. For a PID, by the saturation argument of RankTwoIntegerMatrixCompletionIsDecidable Lemma 1.1, this is exactly rank-≤ 2 completion with a prescribed 2 × 2 identity block allowed.

*Proof.* Direct computation, plus Lemma 0. The constants can be used to pin an identity block. ∎

So whatever the ring threshold for rank-two completion turns out to be (decidable over ℤ; undecidable over ℚ, per the rank-two field reduction), it is also the threshold for prescribed commutators in Heisenberg groups over that ring. H_3(ℚ) is not finitely generated, so for finitely generated groups the relevant rings are orders.
