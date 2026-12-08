# Feasible Manin bilinear systems: NP-completeness in a constant box, and exact counts

Written proof, not independently audited.

## 0. Setting

Fix a nonzero bilinear map B: Z^m × Z^n → Z^p. A *B-system* S consists of r left unknowns u_1, …, u_r ∈ Z^m, r right unknowns v_1, …, v_r ∈ Z^n, and rows

  Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q   (1 ≤ q ≤ s),

with integer coefficients and right sides c_q ∈ Z^p, all written in binary. This is exactly the input language of Manin's Conjecture 7.2 (no named vectors inside the pairings). QBLIN(B) is the set of B-systems with an integer solution; it is Σ⁰₁-complete for every nonzero B (BilinearDiophantineUndecidability; ManinBilinearManuscript, Theorem A).

Feasible versions studied here.
- BQBLIN(B): pairs (S, N), N in unary or binary, such that S has a solution with every coordinate in [−N, N].
- BQBLIN_N(B) for a fixed N: systems S with a solution in the box [−N, N].
- #BQBLIN_N(B): the number of solutions of S in the box [−N, N]; #BQBLIN⁺_N(B): the same in [0, N].

Notation, as in the source proof. U = Z^m/rad_L, V = Z^n/rad_R, β: U × V → W = Z^p the induced map, which has zero radicals; U, V are free of ranks m', n' ≥ 1. Fix bases (e_i) of U, (f_j) of V and lifts ẽ_i ∈ Z^m, f̃_j ∈ Z^n. Aut(β) is the group of pairs (A, D) ∈ GL(U) × GL(V) with β(Au, Dv) = β(u, v). The adjoint ring is 𝒜 = {(L, R) : β(Lu, v) = β(u, Rv)} and C = Z(𝒜) is its centre, a commutative ring, free of finite rank over Z, with 1 ≠ 0.

Two facts from the source proof are used without change.
- (Frame lemma.) If a_i ∈ U, b_j ∈ V satisfy β(a_i, b_j) = β(e_i, f_j) for all i, j, then a_i = Ae_i, b_j = Df_j for a unique (A, D) ∈ Aut(β). (Unimodularity of A and D is the |det| argument of the source.)
- (Centre compiler.) A ring variable X is carried by m' left unknowns x^X_i and n' right unknowns y^X_j. The rows (adj) β(x^X_i, b_j) = β(a_i, y^X_j), and for each element E = (L_E, R_E) of a fixed additive basis of 𝒜 the rows (comm) β(x^X_i, R_E b_j) = β(L_E a_i, y^X_j) (where R_E b_j, L_E a_i denote the fixed integer combinations of frame unknowns), say, after normalising the frame, that (L_X, R_X) with L_X e_i = x^X_i, R_X f_j = y^X_j lies in C. Gates: X + Y = Z is β(x^X_i + x^Y_i − x^Z_i, b_j) = 0; XY = Z is β(x^Y_i, y^X_j) = β(x^Z_i, b_j); X = K for a fixed K ∈ C is β(x^X_i, b_j) = β(L_K a_i, b_j), the right side a fixed combination of frame unknowns. All of these are rows of a B-system once each β-pairing is replaced by B on the lifts; their truth depends only on the classes in U, V.

## 1. A rigid Boolean encoding

**Lemma 1.1.** C has a primitive idempotent e ≠ 0: an idempotent such that every idempotent X ∈ C with Xe = X is 0 or e.

*Proof.* C embeds in C ⊗ Q, a finite-dimensional commutative Q-algebra, which has finitely many idempotents. So C has a finite nonempty set of nonzero idempotents; take one that is minimal for the order X ≤ Y ⟺ XY = X. ∎

**Construction 1.2 (the system S_φ).** Let φ be a 3-CNF formula with variables z_1, …, z_n and clauses κ_1, …, κ_k. Use ring variables
- E and O, with gates E = e and O = 0;
- for each variable z_t: Z_t and Z̄_t, with gates Z_t·Z_t = Z_t, Z_t·E = Z_t, Z_t + Z̄_t = E;
- for each clause κ = (ℓ_1 ∨ ℓ_2 ∨ ℓ_3): P_κ, P̄_κ, Q_κ, with gates P_κ = λ̄_1·λ̄_2, P_κ + P̄_κ = E, Q_κ = P_κ·λ̄_3, Q_κ = 0, where λ̄ denotes the ring variable of the complementary literal (Z̄_t for the literal z_t, Z_t for ¬z_t).

Compile with one frame (a_i), (b_j) and the frame rows B(a_i, b_j) = B(ẽ_i, f̃_j). If m' ≠ n', equalise the numbers of left and right unknowns with dummy unknowns d constrained by B(d, b_j) = 0 for all j (respectively B(a_i, d) = 0); in U (respectively V) these force d = 0. The output S_φ has O(n + k) rows and unknowns with coefficients bounded by a constant depending only on B, and it is computed in polynomial time (in fact by a uniform AC⁰ map: every row depends on one clause or one variable).

**Lemma 1.3 (bijection).** Normalised solutions of S_φ (frame equal to the standard frame, values in U and V) correspond bijectively to satisfying assignments of φ, and in each of them the ring values are: Z_t, Z̄_t ∈ {0, e} complementary; P_κ, P̄_κ ∈ {0, e} complementary; Q_κ = O = 0; E = e.

*Proof.* Z_t is an idempotent with Z_te = Z_t, so Z_t ∈ {0, e} by Lemma 1.1; Z̄_t = e − Z_t. Read Z_t = e as "z_t true". For every literal, its complement variable λ̄ equals e iff the literal is false. Then P_κ = e iff ℓ_1, ℓ_2 are both false, and Q_κ = e iff all three are false; Q_κ = 0 is exactly the clause. Conversely every satisfying assignment determines all ring values. Columns are determined by ring values, frames are standard, dummies are 0. ∎

**Proposition 1.4 (all solutions).** The integer solutions of S_φ correspond bijectively to triples (g, σ, λ) with g ∈ Aut(β), σ a satisfying assignment of φ, and λ a choice of lift in Z^m or Z^n of each unknown's class, where the classes are g applied to the normalised solution of σ.

*Proof.* Given a solution, its frame classes determine g by the frame lemma; applying g^{-1} to every left class (by A^{-1}) and right class (by D^{-1}) preserves every row, because each row is a sum of terms β(u, v) and (A, D) preserves β. The normalised classes are a solution of Lemma 1.3. Conversely, apply g to a normalised solution and lift arbitrarily. ∎

## 2. NP-completeness with a constant box

Let N_B be the largest absolute value of a coordinate of the chosen lifts of the finitely many classes that occur in normalised solutions: e_i, f_j, the columns L_e e_i and R_e f_j, and 0. It depends only on B and the chosen lifts.

**Theorem 2.1 (PROVED).** For every nonzero B and every N ≥ N_B:
(a) φ is satisfiable ⟺ S_φ has an integer solution ⟺ S_φ has a solution with all coordinates in [−N_B, N_B].
(b) BQBLIN_N(B) is NP-complete under deterministic polynomial-time (indeed AC⁰) many-one reductions, and so is BQBLIN(B) with N in unary or in binary.

*Proof.* (a) Satisfiable ⟹ the normalised solution with the chosen lifts has coordinates ≤ N_B. An integer solution of any size ⟹ satisfiable by Proposition 1.4. (b) Membership: guess coordinates (polynomially many bits even for binary N) and check the rows. Hardness: φ ↦ S_φ, and φ ↦ (S_φ, N_B). ∎

*Remark 2.2.* The soundness direction uses no box. So the instances S_φ form a family of unrestricted Manin systems on which solvability is NP-complete and every solvable instance has a solution of constant size. Unrestricted QBLIN(B) is undecidable, so no computable witness bound exists on all systems (see the companion package on polynomial isomorphism for the growth rate); Theorem 2.1 locates NP-completeness on the bounded layer, for every B, with no Las Vegas step and no NP = D input.

*Remark 2.3 (relation to the finite-module trichotomy).* For bilinear maps of finite modules the same Boolean encoding (x² = x, then reduction modulo a maximal ideal) gives NP-completeness of the unbounded problem (Top10CrossoverProofs/BilinearComplexityTrichotomy). Over Z the unbounded problem is Σ⁰₁-complete; Theorem 2.1 is the bounded analogue. The primitive idempotent replaces the reduction modulo a maximal ideal so that the encoding is bijective, which the counting results below need.

## 3. Counting

For a class w ∈ U and N ≥ 0 let λ_N(w) = #{ũ ∈ [−N, N]^m : ũ ↦ w}, and similarly on V; λ_N ≡ 1 on the image of the box when B is nondegenerate (m = m', n = n').

**Theorem 3.1 (PROVED).** Fix N ≥ N_B. There is a function κ = κ_{B,N}(n, k) ≥ 1, computable in time polynomial in n + k, such that for every 3-CNF φ with n variables and k clauses

  #{solutions of S_φ in [−N, N]} = κ_{B,N}(n, k) · #SAT(φ).

So #BQBLIN_N(B) is #P-complete under polynomial-time reductions that multiply the count by a known factor (one query, one division). The same holds for the box [0, N] with a factor κ⁺_{B,N}(n, k) ≥ 1, provided the chosen lifts are nonnegative (shift N_B accordingly).

*Proof.* By Proposition 1.4 the box solutions are the triples (g, σ, λ) with every lift in the box. The multiset of classes carried by the unknowns of g·(normalised solution of σ) does not depend on σ: by Lemma 1.3 every variable pair and every clause pair carries one 0 and one e, Q_κ and O carry 0, E carries e, dummies carry 0. Hence the number of admissible lift choices is a product Π_g = Π λ_N(g·w)^{μ_w} over the fixed multiset {w^{μ_w}}, with exponents μ_w linear in n + k. So the count is Σ_g Π_g · #SAT(φ) =: κ · #SAT(φ). Only finitely many g have all frame lifts in the box, and they form a set G_N that depends only on B and N; it is found by enumerating the (2N+1)^{m m'} candidate frames. Each Π_g is a product of constants to powers linear in n + k, so κ is computed in polynomial time. κ ≥ Π_identity ≥ 1. Membership of the counting problem in #P is clear. ∎

**Theorem 3.2 (no parsimonious reduction for symmetric boxes; PROVED).** For every B-system S and every N, #{solutions in [−N, N]} ≡ [all c_q = 0] (mod 2). Consequently, if some polynomial-time map f satisfied #{solutions of f(φ) in [−N, N]} = #SAT(φ) for all φ (N fixed or computed from φ), then ⊕SAT ∈ P and hence NP ⊆ RP.

*Proof.* The involution (u_i, v_j) ↦ (−u_i, −v_j) preserves every term B(u_i, v_j), hence every row, and preserves the box. Its only fixed point is the all-zero assignment, which is a solution iff all c_q = 0. Given f, the parity of #SAT(φ) is read from the right sides of f(φ). Valiant–Vazirani: there is a randomized polynomial-time map φ ↦ φ' with φ unsatisfiable ⟹ #SAT(φ') = 0 and φ satisfiable ⟹ Pr[#SAT(φ') = 1] ≥ 1/(8n); a polynomial-time parity test then decides SAT in RP. ∎

The same argument applies to any finite subgroup of Aut(β) that preserves the box and acts freely on nonzero assignments: the count is congruent to [all c_q = 0] modulo its order. The obstruction is the symmetry of the box, not the bilinear language:

**Theorem 3.3 (exact parsimony for rank-one forms; PROVED).** Let B(u, v) = d·uv on Z × Z with d ≠ 0. Then for every φ:
- #{solutions of S_φ in [0, 1]} = #SAT(φ);
- #{solutions of S_φ in [−1, 1]} = #{all integer solutions of S_φ} = 2·#SAT(φ).
So the counting problem for B-systems in the box [0, 1] is #P-complete under parsimonious reductions, and the number of all integer solutions of a B-system, on the instances S_φ, is twice #SAT.

*Proof.* Here U = V = W = Z, rad = 0, 𝒜 = C = Z (adjoint pairs are (λ, λ)), e = 1, and Aut(β) = {±(1, 1)} since β(a, b) = β(1, 1) means ab = 1. Normalised solutions have frame 1 and every class in {0, 1}. In [0, 1] only g = (1, 1) survives; in [−1, 1] and in all of Z exactly the two elements of Aut(β) occur, each with unique lifts. ∎

**Proposition 3.4 (orbit counts for every B; PROVED).** For every nonzero B, the solutions of S_φ form exactly #SAT(φ) orbits of Aut(β) ⋉ (lifts), and Aut(β) acts freely on the solution classes. If B is nondegenerate and Aut(β) is finite, S_φ has exactly |Aut(β)| · #SAT(φ) integer solutions; if B is degenerate or Aut(β) is infinite, S_φ has infinitely many solutions whenever φ is satisfiable.

*Proof.* Proposition 1.4: the stabiliser of a solution class contains no g ≠ 1 because the frame classes form bases. The finite-group count is the product of |Aut(β)| with the number of normalised solutions. The infinite cases: an infinite orbit, or a free radical direction in some lift. ∎

The counting identity "|Aut(B)| times the number of ring solutions" for nondegenerate B with finite Aut(B) and a ring homomorphism C → Z is ManinThresholdCompanions/HomogeneousBilinear, Theorem 5(b) (KNOWN in this repository); Proposition 3.4 removes the homomorphism hypothesis on the instances S_φ by using the primitive idempotent.

## 4. Self-check

- Lemma 1.1 uses only that C is a subring of a finite-dimensional Q-algebra; minimality is with respect to X ≤ Y ⟺ XY = X, and an idempotent X ≤ e is itself below e, so it equals 0 or e.
- The constraints Z_tE = Z_t and Z_t² = Z_t are gates of the source compiler (a product gate whose output variable is one of its inputs is allowed: the row is β(x^E_i, y^{Z}_j) = β(x^Z_i, b_j)).
- Box independence of σ (Theorem 3.1) needs every ring variable to sit in a complementary pair or be constant; Q_κ is constant 0 on solutions, and the dummy unknowns are constant 0 in U, V. Without the dual rails the count would weight assignments by λ_N to the number of true variables.
- Theorem 3.2 needs the right sides c_q of S_φ to be nonzero; this is automatic (frame rows have right sides B(ẽ_i, f̃_j), not all zero), consistent with κ even.
- Theorem 3.3: the frame row is d·a·b = d, so ab = 1.
- Weakest step: none beyond the frame lemma and the centre compiler of the source proof, which are used verbatim. The polynomial-time computability of κ uses N fixed; for N in unary it remains polynomial (G_N has (2N+1)^{O(1)} candidates); for N in binary it is not claimed.

## References

F. Manin, Rational homotopy type and computability, arXiv:2007.10632 (Conjecture 7.2). L. G. Valiant, V. V. Vazirani, NP is as easy as detecting unique solutions, Theoret. Comput. Sci. 47 (1986). S. A. Cook (NP-completeness of SAT); L. G. Valiant (#P). Repository packages: BilinearDiophantineUndecidability, ManinBilinearManuscript, ManinThresholdCompanions (HomogeneousBilinear), Top10CrossoverProofs (BilinearComplexityTrichotomy).
