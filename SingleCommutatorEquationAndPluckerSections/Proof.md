# One commutator equation, two unknowns: proofs

Status: informal, not independently audited.

Notation. (W_e) is a standard numbering of the c.e. subsets of ℕ. For a, a′ ∈ ℤ^N, a∧a′ ∈ Λ²ℤ^N has Plücker coordinates π_ij = a_i a′_j − a_j a′_i (i < j), with respect to the basis e_i∧e_j. Indices of ℤ^N will be taken from a finite totally ordered set I, and π_ij for i > j means −π_ji.

## 1. The groups G_λ

### Lemma 1.1
Let λ : Λ²ℤ^N → ℤ^k be ℤ-linear and β(a, a′) = λ(Σ_{i<j} a_i a′_j e_i∧e_j). Then β is ℤ-bilinear, the product (a, c)(a′, c′) = (a + a′, c + c′ + β(a, a′)) makes G_λ = ℤ^N × ℤ^k a group, G_λ is torsion-free nilpotent of class ≤ 2, finitely generated, and

  [(a, c), (a′, c′)] = (0, λ(a∧a′)).

*Proof.* A bilinear β is a 2-cocycle (β(a, a′) + β(a + a′, a″) = β(a, a′ + a″) + β(a′, a″) by bilinearity), so this is a central extension of ℤ^N by ℤ^k; identity (0, 0), inverse (−a, −c + β(a, a)). The subgroup {0} × ℤ^k is central and the quotient is abelian, so the class is ≤ 2. If (a, c)^m = (ma, mc + (m choose 2)β(a, a)) = 0 with m ≥ 1 then a = 0 and then c = 0: torsion-free. Generators: (ε_i, 0) and (0, ε_l). For the commutator, with x = (a, c), y = (a′, c′): xy = (a + a′, c + c′ + β(a, a′)) and yx = (a + a′, c + c′ + β(a′, a)); since x^{−1}y^{−1}xy = (yx)^{−1}(xy) and the second coordinates differ by a central element, [x, y] = (0, β(a, a′) − β(a′, a)) = (0, λ(Σ_{i<j}(a_i a′_j − a′_i a_j) e_i∧e_j)) = (0, λ(a∧a′)). ∎

### Lemma 1.2 (reduction)
For c ∈ ℤ^k, the equation [X, Y] = (0, c) has a solution in G_λ iff there are a, a′ ∈ ℤ^N with λ(a∧a′) = c. More generally, if G is any group of class ≤ 2 with G/Z(G) ≅ ℤ^N, the commutator map induces a homomorphism Λ²(G/Z(G)) → γ_2(G), and [X, Y] = g is solvable iff g lies in the image of the set of decomposable vectors.

*Proof.* The commutator depends only on the classes modulo the centre and is bilinear alternating there (identities [xx′, y] = [x, y][x′, y] in class 2); every class lifts. ∎

## 2. Universality (Theorem 1)

We use Lemma 1.1 of FixedObjectUniversalityForDecisionProblems: there is a finite system 𝒮 in integer unknowns z ∈ Z, each equation of one of the forms z = x + y, z = x·y, z = 1, z = E, z = N, with E and N occurring once each, such that 𝒮 with E := e, N := n is solvable iff n ∈ W_e. (It is DPRM applied to the universal relation, with ℕ-unknowns replaced by sums of four squares and the polynomial written as a straight-line program.)

**Index set.** I = {0, 1} ∪ {σ(z) : z ∈ Z} ∪ {τ(z) : z ∈ Z}, ordered 0 < 1 < all σ's < all τ's. N = |I|.

**Functionals.** Each line below is one coordinate of λ (a ℤ-linear functional on Λ²ℤ^N) together with its prescribed value:

- (P) π_01 = 1;
- (S) π_{0σ(z)} = 0 for every z;
- (T) π_{1τ(z)} = 0 for every z;
- (C) −π_{1σ(z)} − π_{0τ(z)} = 0 for every z;
- (+) for z = x + y in 𝒮: −π_{1σ(x)} − π_{1σ(y)} + π_{1σ(z)} = 0;
- (×) for z = x·y in 𝒮: π_{σ(x)τ(y)} + π_{1σ(z)} = 0;
- (1) for z = 1: −π_{1σ(z)} = 1; (E) for z = E: −π_{1σ(z)} = e; (N) for z = N: −π_{1σ(z)} = n.

Let k be the number of lines and λ the resulting map; the right side is c^0 + e ε_E + n ε_N with c^0 ∈ {0, 1}^k fixed. All coefficients lie in {0, ±1}, with at most three nonzero terms.

**Claim.** λ(a∧a′) = c^0 + e ε_E + n ε_N has an integral solution iff 𝒮(e, n) is solvable.

*(⇐)* Given a solution (z ↦ ζ_z) of 𝒮(e, n), put a = ε_0 + Σ_z ζ_z ε_{σ(z)} and a′ = ε_1 + Σ_z ζ_z ε_{τ(z)}. Write s_i = a_i, t_i = a′_i. Then s_0 = 1, t_0 = 0, s_1 = 0, t_1 = 1, t_{σ(z)} = 0, s_{τ(z)} = 0, s_{σ(z)} = t_{τ(z)} = ζ_z. Compute π_01 = 1; π_{0j} = s_0 t_j − s_j t_0 = t_j; π_{1j} = s_1 t_j − s_j t_1 = −s_j; π_{σ(x)τ(y)} = s_{σ(x)} t_{τ(y)} − s_{τ(y)} t_{σ(x)} = ζ_x ζ_y. Substituting: (S) t_{σ(z)} = 0 ✓; (T) −s_{τ(z)} = 0 ✓; (C) s_{σ(z)} − t_{τ(z)} = 0 ✓; (+) ζ_x + ζ_y − ζ_z = 0 ✓; (×) ζ_x ζ_y − ζ_z = 0 ✓; (1), (E), (N) ✓.

*(⇒)* Let a, a′ satisfy the equations. By (P), the 2 × 2 matrix M = (a_0 a_1; a′_0 a′_1) has determinant 1. Replace the pair (a; a′) (a 2 × N matrix) by M^{−1}(a; a′). This preserves a∧a′ (left multiplication by a matrix of determinant one multiplies all 2 × 2 minors by 1), so the new pair still satisfies every equation, and now (a_0, a_1; a′_0, a′_1) = I. Hence with s = a, t = a′ the formulas π_{0j} = t_j, π_{1j} = −s_j hold, and (S), (T) give t_{σ(z)} = 0, s_{τ(z)} = 0. Then π_{σ(x)τ(y)} = s_{σ(x)} t_{τ(y)}. Put ζ_z = s_{σ(z)}. By (C), t_{τ(z)} = ζ_z. Then (+), (×), (1), (E), (N) say exactly that ζ satisfies 𝒮(e, n). ∎

**Proof of Theorem 1.** Take G_λ (Lemma 1.1) with this λ, g_0 = (0, c^0), h_1 = (0, ε_E), h_2 = (0, ε_N). These are central, and g_0 h_1^e h_2^n = (0, c^0 + e ε_E + n ε_N). By Lemma 1.2 and the Claim, [X, Y] = g_0 h_1^e h_2^n is solvable iff 𝒮(e, n) is, iff n ∈ W_e. The index-set statements are the classical ones for (W_e) (Soare, *Recursively enumerable sets and degrees*, Ch. IV), transported along R_e = W_e, exactly as in Corollary 2.2 of FixedObjectUniversalityForDecisionProblems. ∎

*Remark.* The group is explicit: N = 2 + 2|Z| generators of ℤ^N, k = 1 + 3|Z| + (number of equations of 𝒮), with |Z| the number of unknowns of a straight-line form of a universal Diophantine polynomial. The commutator subgroup λ(Λ²ℤ^N) may be a proper sublattice of ℤ^k; right sides outside it simply have no solution.

## 3. Coordinate sections are decidable (Theorem 2)

Let E be a set of pairs i < j and λ(e_i∧e_j) = ε_{ij} for ij ∈ E, 0 otherwise. The question is: given c ∈ ℤ^E, are there a, a′ ∈ ℤ^N with π_ij(a, a′) = c_ij for all ij ∈ E?

Put w_i = (a_i, a′_i) ∈ ℤ² (the i-th column of the 2 × N matrix). Then π_ij = det(w_i, w_j), and (a, a′) ↦ (w_i)_i is a bijection ℤ^N × ℤ^N → (ℤ²)^N. So the question is: is there an assignment of vectors w_i ∈ ℤ² to the vertices of the graph ([N], E) with det(w_i, w_j) = c_ij on every edge?

*Algorithm.* (1) Guess the set Z of vertices with w_i = 0; reject if an edge with c_ij ≠ 0 meets Z; delete edges meeting Z (they read 0 = 0). (2) For each remaining vertex guess a content g_i ≥ 1: a divisor of every nonzero incident c_ij; if all incident values are 0 put g_i = 1 (scaling does not affect a zero determinant). Reject if some d_ij = c_ij/(g_i g_j) is not an integer. Now the w̃_i = w_i/g_i are primitive. (3) Write w̃_i = A_i e_1 with unknown A_i ∈ SL_2(ℤ) (every primitive vector is the first column of a matrix of determinant 1). By det(A e_1, B e_1) = (A^{−1}B)_{21}, the edge conditions become A_i^{−1}A_j ∈ L(d_ij), where L(d) = {X ∈ SL_2(ℤ) : X_21 = d}. (4) L(d) is a finite union of double cosets ⟨T⟩X⟨T⟩, T = (1 1; 0 1) (L(0) = ±⟨T⟩; for d ≠ 0 one double coset for each residue a mod |d| prime to d), hence a rational subset of SL_2(ℤ), computable from d. (This is Lemma 2.2 of RankTwoIntegerMatrixCompletionIsDecidable and §2 of ManinAIFrontiers/completion.) (5) For each guess, the system A_i X_ij A_j^{−1} = 1, X_ij ∈ L(d_ij) is a system of equations with rational constraints over SL_2(ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6, a finitely generated virtually free group; it is decidable by Diekert–Elder, arXiv 1701.03297, Theorem 14.2.

*Correctness.* A solution of the original problem determines Z, contents and matrices realising some guess; conversely a solution for some guess gives w_i = g_i A_i e_1 (and w_i = 0 on Z) with the required determinants. There are finitely many guesses. ∎

**Graph groups.** N_Γ = ⟨x_1, …, x_N | all commutators of weight 3 trivial, [x_i, x_j] = 1 for ij ∉ E⟩ has N_Γ/γ_2 ≅ ℤ^N and γ_2(N_Γ) ≅ Λ²ℤ^N / ⟨e_i∧e_j : ij ∉ E⟩ ≅ ℤ^E, free on the classes of [x_i, x_j], ij ∈ E (this is the free class-two nilpotent group divided by a direct summand of its centre spanned by basis commutators). We do not need the centre: by the class-two identities [X, Y] depends only on X̄, Ȳ ∈ N_Γ/γ_2 ≅ ℤ^N and equals the image of X̄∧Ȳ, i.e. the coordinate projection of the Plücker vector to E. So [X, Y] = g with g ∈ γ_2 is the coordinate-section problem above; for g ∉ γ_2 there is no solution (decidable by the word problem). ∎

## 4. Theorem 3

Part 1: Duchin–Liang–Shapiro (arXiv 1401.2471, abstract and §1: single equations decidable in two-step nilpotent groups with rank-one commutator subgroup) and Theorem 2. Part 2: Theorem 1. The comparison: in Theorem 2 the defining relations of γ_2 as a quotient of Λ²ℤ^N are "kill a Plücker coordinate" (one-term); in Theorem 1 the conditions λ_l are linear combinations of up to three Plücker coordinates. In the language of bilinear systems (FixedObjectUniversalityForDecisionProblems), the single equation [X, Y] = c for G_λ is the system "λ_l(a∧a′) = c_l, l = 1, …, k" in ONE pair of unknowns for the alternating pairing ℤ^N × ℤ^N → Λ²ℤ^N; one-term conditions give the rank-two completion world (decidable), multi-term conditions the universal world, exactly as in Theorem B of RankTwoIntegerMatrixCompletionIsDecidable. ∎

## 5. Remarks

**5.1 Rational case.** Over ℚ the coordinate-section problem is already undecidable: bipartite rank-two completion over ℚ with entries in {0, 1} (rows u_i, columns v_j ∈ ℚ², u_i·v_j prescribed, equivalently det(u_i, Rv_j) prescribed) is a coordinate-section instance, and the inverse-based field reduction (packages RankTwoRationalMatrixCompletionIsUndecidable and RankTwoGeometricUniversality; valid over every field with at least eight elements) reduces the existential theory of ℚ to it; ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130). So Theorem 2 is a statement about ℤ: it uses that SL_2(ℤ) is virtually free and that contents are bounded by the data, and both fail over ℚ (GL_2(ℚ) is not virtually free; the scale of a rational vector is unbounded). *Status: proved modulo those packages.*

**5.2 Sharpness in the number of unknowns.** One-unknown equations are decidable in every finitely generated class-two nilpotent group (Repin, Izv. Akad. Nauk SSSR 48 (1984); we rely on the statements in the introductions of arXiv 1401.2471 and 2009.10651, not on the paper itself). So in class two, "one equation, two unknowns" (Theorem 1) is the smallest possible universal fixed equation shape.

**5.3 Why the pin and the SL_2(ℤ) normalisation matter.** Without (P) the 2-plane spanned by a, a′ has no preferred basis and the Plücker coordinates alone do not give linear access to coordinates of a or a′. The pin π_01 = 1 makes the plane contain a unimodular 2 × 2 block, and the SL_2(ℤ)-invariance of a∧a′ lets us normalise it to the identity: this is the same frame mechanism as in the rank-three completion construction, compressed into a single bivector.
