# Part R. Hilbert's tenth problem across rings and fields: the fixed-bilinear form, the local/global line, tensor rank

Informal, unaudited. Every repository ingredient is itself an informal unaudited proof, and its conditions carry over.

## 0. Notation

- k is a prime field (Q or F_p). B: U × V → W is a fixed nonzero k-bilinear map of finite-dimensional k-spaces. For Q we may take B integral, as in Manin's Conjecture 7.2.
- β is B on the radical quotients U' × V'. 𝒜_k(B) ⊂ End(U') × End(V')^op is the adjoint algebra and Z_k(B) its centre, a nonzero finite-dimensional commutative k-algebra. Write Z_k(B)^red = ∏ K_i, where the K_i are finite field extensions of k ("residue fields of the centre").
- R is a commutative k-algebra. S is a computable ring with a fixed ring map S → R, the coefficient ring. Examples: S = Z[z_1,…,z_n] → O(Cⁿ), and S = Z[x_1,…,x_n] → C^∞(Rⁿ).
- HTP_S(T), for an R-algebra T: given a finite polynomial system with coefficients in S, read in T through S → R → T, decide whether it has a solution in T. We also allow constants from Z_k(B) when T is a Z_k(B)-algebra.
- RAW_{R,S}(B): given a finite system Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q with a^{(q)}_{ij} ∈ S and c_q ∈ W ⊗ S (W ⊗ Z for integral B), decide whether there are u_i ∈ U ⊗_k R and v_j ∈ V ⊗_k R solving it. For R = S = Z this is Manin's raw problem. Coefficients from S are unavoidable over function rings: with integer data only, a solution over O(C²) evaluates to one over C, and constants are solutions, so the problem collapses to HN.

---

## Theorem R.A (the compiler works over every algebra; exchange rate)

**Statement.** Let k, B, R, S be as in §0.
(a) HTP_S(Z_k(B) ⊗_k R) ≤_m RAW_{R,S}(B) ≤_m HTP_S(R). Consequently HTP_S(K_i ⊗_k R) ≤_m RAW_{R,S}(B) for every residue field K_i.
(b) If there is a k-algebra homomorphism Z_k(B) → R, then RAW_{R,S}(B) ≡_m HTP_S(R). Equivalently, some K_i embeds in R when R is a domain.
(c) In particular RAW_{R,S}(B) ≡_m HTP_S(R) for every nonzero B in two cases:
  - R contains an algebraic closure of k, for example every C-algebra when k = Q;
  - R is an ℝ-algebra and some K_i has a real place. This includes every B having Q as a residue field: nondegenerate scalar forms, dot products, matrix multiplication, and Manin's p = 1 targets.
(d) Let L/k be finite separable and B_L: L × L → L its multiplication, read as a k-bilinear map. Then RAW_{R,S}(B_L) ≡_m HTP_S(L ⊗_k R). Example: RAW_{ℝ(t),Z[t]}(Gaussian multiplication on Z[i]) ≡_m HTP_{Z[i][t]}(C(t)).

All reductions are polynomial-time many-one.

**Why it matters outside the project.** Manin's conjecture asks whether one fixed bilinear map already carries all of Hilbert's tenth problem. Part (c) says that over every ring containing Q̄ the fixed bilinear problem is a complete invariant of H10: it carries exactly the same information for every nonzero B. Every H10 theorem over such a ring, past or future, becomes a fixed-format theorem, and every open H10 question (O(C), C(t)) becomes equivalent to its fixed-format version. Part (d) gives one fixed bilinear problem over ℝ(t) that is literally the famous open C(t) problem.

**Ingredients.** The core frame and adjoint-centre compiler (BilinearDiophantineUndecidability §1; field form HexagonManinCrossovers Thm 1). Nothing else: no number theory.

**Proof of the new step.** The novelty is replacing "Z or a field" by an arbitrary k-algebra R. Three points need checking: frames, the adjoint centre and radicals, and the reduction to S-coefficients.

1. *Radicals.* U → U' is a split surjection of k-spaces, so U_R → U'_R is a split surjection. A raw system for β lifts to one for B with the same rows. Solutions project, and solutions downstairs lift.

2. *Frames over R.* Fix bases e_i of U' and f_j of V'. Add frame unknowns a_i, b_j and rows β(a_i, b_j) = β(e_i, f_j). Define A, D ∈ M(R) by A e_i = a_i and D f_j = b_j. By R-bilinearity, β(Au, Dv) = β(u, v) on U'_R × V'_R.
   - Let Φ: U' → Hom_k(V', W), Φ(u)(v) = β(u, v). It is injective because the left radical is zero. Choose a k-linear left inverse Λ, so ΛΦ = id. Base change to R preserves ΛΦ = id.
   - The identity reads Φ_R(u) = Φ_R(Au) ∘ D. Hence u = Λ_R(Φ_R(Au) ∘ D) = A'(Au), with A'(w) := Λ_R(Φ_R(w) ∘ D), which is R-linear.
   - So A'A = 1 on the free module U'_R. Then det A' · det A = 1 and A is invertible. Symmetrically D is invertible.
   - (A^{-1}, D^{-1}) preserves β. Applying it to every unknown preserves every row, because each row is a linear combination of values β(u_i, v_j), and it sends the frames to (e, f).
   - This replaces the unimodularity argument over Z (which used N A^{-k} integral) and the injectivity argument over a field.

3. *Adjoint algebra and centre.*
   - 𝒜_R := {(L, R') : β_R(Lu, v) = β_R(u, R'v)} is the kernel of a k-linear map on matrix entries tensored with R. Since R is flat over the field k, 𝒜_R = 𝒜_k ⊗_k R.
   - A k-basis E_1, …, E_t of 𝒜_k generates 𝒜_R over R. So commuting with every E_s means being central, and Z(𝒜_R) = Z_k(B) ⊗_k R (flatness again, applied to the commutation map).
   - The left projection 𝒜_R → End(U'_R) is injective. If L = 0, then R'v lies in the right radical of β_R, which is (right radical of β) ⊗ R = 0.
   - The membership rows β(x^X_i, b_j) = β(a_i, y^X_j), the commutation rows β(x^X_i, R_E f_j) = β(L_E e_i, y^X_j), and the gate rows for X+Y=Z and XY=Z are those of the core proof, word for word. They are now read over R, and every fixed column is a k-combination of frame unknowns.

4. *S-constants.* A gate X = s with s ∈ S is the row β(x^X_i, b_j) − s·β(a_i, b_j) = 0, whose coefficient s lies in S. In the normalised frame, the zero left radical gives L_X e_i = s e_i, so L_X = s·1. Constants κ ∈ Z_k(B) are handled by fixed columns, as in the core proof.
   - A system over S solvable in Z_R gives a raw solution with standard frames.
   - Conversely, normalise the frames and read the centre elements. This proves HTP_S(Z_R) ≤ RAW.
   - The upper bound is "write coordinates": each row is a polynomial identity of degree ≤ 2 with coefficients in S.
   - For a residue field, the kernel of Z_k(B) → K_i is a finitely generated ideal (g_1, …, g_m), and the kernel of Z_R → K_i ⊗ R is generated by the same g_l. Replace each equation f = 0 over K_i ⊗ R by f̃ = Σ_l Z_l g_l, as in HexagonManinCrossovers Thm 1(a). This proves (a).

5. *Proof of (b).* Let φ: Z_k(B) → R be a k-algebra homomorphism. Then Z_R → R, z ⊗ r ↦ φ(z) r, and R → Z_R, r ↦ 1 ⊗ r, are ring maps fixing the image of S. A solution in either ring maps to a solution in the other, so HTP_S(R) ≡ HTP_S(Z_R). Now apply (a).

6. *Proof of (c).* If R ⊇ k̄, then Z_k(B) → K_i ↪ k̄ ⊂ R. If R ⊇ ℝ and K_i ⊂ ℝ, then Z_k(B) → K_i ↪ ℝ ⊂ R.

7. *Proof of (d).* The adjoint pairs of B_L are (λ, λ), λ ∈ L, so Z = L (HexagonManinCrossovers Thm 1(c)). A raw system for B_L over R is a bilinear system over L ⊗_k R with data in O_L ⊗ S, which gives ≤. The bound ≥ is (a) with Z = L. For L = Q(i) and R = ℝ(t): L ⊗_Q ℝ(t) = C(t). ∎

**Status.** PROVED-informal. It is elementary and depends only on the core compiler.

**Prior-art check.**
- HexagonManinCrossovers proves (a)–(c) only for R a number field, C or ℝ (Thm 1, X3), and the core proves the case R = Z.
- Garreta–Miasnikov–Ovchinnikov (arXiv 1805.02573) interpret the ring of scalars of a bilinear map in its Diophantine theory. That is the same idea in a different format (equations in an algebra, not Manin's raw format with B fixed), and only over Z and number rings.
- No ring-general statement was found in the repository. No web search found the exchange rate for function rings.
- Novelty is modest: it is a routine transcription. Its value is in the corollaries.

---

## Theorem R.B (fixed bilinear H10 across function rings: a uniform list)

**Statement.** Fix any nonzero integral bilinear map B. The raw problem RAW_{R,S}(B), with coefficients in S and integral right sides plus S-multiples, is undecidable in each of the following cases.

(i) **Every B**, over each of:
  - O(Cⁿ), O(Bⁿ) (open unit ball) and O(Δⁿ) (open unit polydisc), for n ≥ 2, with S = Z[z];
  - O(X) for every complex manifold X with a polynomial map p: X → C² that has a holomorphic section. Examples: X = C² × Z, SL_m(C) and GL_m(C) for m ≥ 2, and the affine quadrics {z_1² + … + z_k² = 1} with k ≥ 4;
  - C[t_1, …, t_n] for n ≥ 1;
  - C(t_1, …, t_n) for n ≥ 2.

(ii) **Every B whose centre has a real place**, in particular every B having Q as a residue field. The rings are C⁰(Rⁿ), C^k(Rⁿ), C^∞(Rⁿ), C^ω(Rⁿ) and N(Rⁿ) (Nash) for n ≥ 2, with S = Z[x]; and ℝ[t], ℝ(t).

(iii) **Every B**, over Q[t] and Q(t), and over K[t] and K(t) for every number field K. Here S = Z[t].

Over the rings in (ii), a B whose centre is totally imaginary only gets the lower bound RAW_{R,S}(B) ≥_m HTP(R ⊗_ℝ C).
- For R = ℝ[t] this is undecidable (Denef, applied to C[t]).
- For R = ℝ(t) it is the open C(t) problem. For Gaussian multiplication it is an exact equivalence (R.A(d)).
- For the five function rings it is open (target O1).

**Why it matters.** Before today, Manin's fixed-B undecidability was known over Z (Koymans–Pagano) and conditionally over number fields. (i)–(iii) give it unconditionally, modulo the cited H10 theorems, over the classical analytic and geometric rings: entire functions in two variables, real-analytic and smooth functions on the plane, and Q(t). All of these hold for every nonzero B, or for every B with a real place over the real rings. It is a uniform theorem over a long list of rings, which the brief asks for.

**Ingredients and conditions.**
- R.A.
- HilbertTenthEntireTwoVariables T2–T4. These are conditional on the Oka principle with interpolation as cited, NS(E^m) for non-CM E, and effective Bertini.
- RealFunctionRingsHilbertTenth Thm 1. This is conditional on Novikov–Boone and on the Whitney and Efroymson approximation theorems.
- Denef 1978: H10 for D[t], D a char-0 domain, with Z[t] coefficients; and for K(t), K formally real.
- Kim–Roush 1992 (C(t_1, t_2)); Eisenträger (C-function fields of transcendence degree ≥ 2, from memory); Kim–Roush 1995 and Degroote–Demeyer (K(t) for K inside a p-adic field). All of these are quoted from memory, as in UncomputableMultiplicationCounts §5.

**Proof of the combination step.**

(i)
- O(Cⁿ), O(Bⁿ), O(Δⁿ), O(X), C[t], C(t_1, …) all contain C ⊇ Q̄. By R.A(c), RAW ≡ HTP_S(R), and HTP_S(R) is undecidable by HTE2V T2/T3/T4, Denef and Kim–Roush/Eisenträger.
- *The new examples for T4.*
  - SL_m: p(A) = (A_{12}, A_{21}) with section (b, c) ↦ [[1+bc, b], [c, 1]] ⊕ I_{m−2}, which has determinant 1.
  - GL_m: the same section.
  - Quadric with k ≥ 4: p = (z_1, z_2) with section (a, b) ↦ (a, b, (u+1)/2, (u−1)/(2i), 0, …), where u = 1 − a² − b². This works because ((u+1)/2)² + ((u−1)/(2i))² = u.
  - For a surface X, T4 covers only X ≅ C². A section s of p: X → C² is an injective immersion between manifolds of equal dimension with closed image (p∘s = id makes s proper), so it is onto.

(ii) The rings are ℝ-algebras. If K_i ↪ ℝ, then R.A(c) gives RAW ≡ HTP_S(R), which is undecidable by RealFunctionRingsHilbertTenth Thm 1 (n ≥ 2) and Denef (ℝ[t], ℝ(t)).

(iii) Here R = Q[t] or Q(t), and K_i ⊗_Q R = K_i[t] or K_i(t) is a single domain. R.A(a) gives HTP(K_i[t]) ≤ RAW (Denef), and likewise for K_i(t). For K_i(t): K_i embeds in Q_p for every prime p that splits completely in K_i, so HTP(K_i(t)) is undecidable by Kim–Roush/Degroote–Demeyer. Constants from K_i are allowed, because constants from Z_Q(B) are available in the compiler. For a number field K in place of Q, K_i ⊗_Q K is a product of number fields L_j. Run (a) with k = Q, and use that a residue field of Z_K(B_K) = Z_Q(B) ⊗ K is some L_j, then the same argument with the single field L_j(t). ∎

**Status.** PROVED-informal, conditional on the H10 ingredients listed. Case (i) for O(Cⁿ) carries all the conditions of HTE2V (weakest: the Oka principle with interpolation, cited through surveys).

**Prior-art check.**
- Fixed-B statements over these rings: none in the repository (grep of HexagonManinCrossovers and ResolutionFallout).
- UncomputableMultiplicationCounts §7 lists Q(t), ℝ(t), F_q(t) and C(t_1, t_2) for tensor rank, not for fixed B.
- The H10 inputs themselves have only light priority searches in their folders.

---

## Theorem R.C (the local/global dividing line; germs are decidable)

**Statement.**
(a) For every n ≥ 1, H10 with Z[z]-coefficients is decidable over C[[z_1, …, z_n]], over the ring of germs O_{Cⁿ,0} = C{z_1, …, z_n}, over ℝ[[x_1, …, x_n]] and over ℝ{x_1, …, x_n} (real-analytic germs). Hence RAW is decidable over them for every B.
(b) Combined with R.B, ResolutionFallout Thm 6 and classical results, the fixed bilinear problem, for every nonzero B in the "every B" rows, is classified as follows.

| decidable for every B | undecidable for every B (real-place B in the ℝ-rows) | open, and equivalent for all B where R.A(b) applies |
|---|---|---|
| C, ℝ, Q̄, real closed fields, finite fields, Q_p and its finite extensions | O(Cⁿ), O(Bⁿ), O(Δⁿ), n ≥ 2 | O(C) (one variable; Rubel-type) |
| C[[z]], C{z}, ℝ[[x]], ℝ{x}, any n (this theorem) | C⁰, C^k, C^∞, C^ω, N on Rⁿ, n ≥ 2 | C⁰, C^∞, C^ω on R¹ |
| F_q[[x_1..x_n]], F_q[x]^h (ResolutionFallout Thm 6) | C[t_1..t_n] (n ≥ 1), Q[t], K[t] | C(t); and ℝ(t) for totally imaginary B |
| F_q((t)) at BLIN_r with r ≤ 4 (ResolutionFallout Thm 7.2) | C(t_1..t_n) (n ≥ 2), Q(t), K(t), ℝ(t) | Q and number fields (HexagonManin Cor 2) |
| | Z, O_K, F_p[t] (core; Koymans–Pagano; Demeyer) | complex-valued C^∞(R², C) etc. (O1) |

**Why it matters.** It locates the boundary of Hilbert's tenth problem along one axis that analysts recognise, local versus global.
- Germs, formal and convergent power series, and complete local rings are decidable in every dimension.
- Global rings of dimension ≥ 2 are undecidable: entire functions on C², functions on a ball, real-analytic functions on R².
- The only open cells are dimension one (O(C), C(t), functions on R) and Q.
- The ball result (HTE2V T3) next to (a) shows something sharp. "Solvable on the ball of radius 1" is undecidable, while "solvable on some ball around 0" is decidable.

**Ingredients.** Artin approximation (Artin 1968 for C{z}; Artin 1969 for the henselization), strong approximation for complete local rings (Pfister–Popescu 1975), Tarski–Seidenberg and the Nullstellensatz. For (b): R.A, R.B and ResolutionFallout Thm 6–7.

**Proof of (a).** Let Σ be a system over Z[z] in m unknowns. Write C⟨z⟩ for the algebraic power series, i.e. the henselization of C[z] at 0.
1. *Equivalences of solvability.*
   - Solvable in C{z} ⟺ solvable in C[[z]], by Artin 1968 (convergent solutions approximate formal ones; the converse is trivial).
   - Solvable in C[[z]] ⟺ solvable in C⟨z⟩, by Artin's approximation theorem for the henselization of a finite-type C-algebra at a point.
2. *Semi-decidability of "yes".*
   - A solution in C⟨z⟩ is given by finite data: an affine scheme V = Spec C[y]/(h) with a point v ↦ 0, étale at v with trivial residue extension, and regular functions on V that satisfy Σ.
   - For fixed degree bounds, the existence of such data is an existential statement over C with coefficients in Q. It consists of polynomial identities, made into ideal membership with bounded-degree certificates, and of "Jacobian ≠ 0 at v".
   - By the Nullstellensatz (or Lefschetz), it holds over C iff it holds over Q̄.
   - Enumerating Q̄-data therefore semi-decides solvability. Q̄⟨z⟩ ⊂ C⟨z⟩, so any Q̄-solution found is a genuine solution.
3. *Semi-decidability of "no".*
   - By strong Artin approximation for the complete local ring C[[z]] (Pfister–Popescu), Σ is solvable in C[[z]] iff it is solvable modulo (z)^N for every N.
   - C[z]/(z)^N is a finite-dimensional C-algebra with a monomial basis. Solvability modulo (z)^N is therefore an HN instance with integer coefficients, decidable by elimination.
   - Searching for an N with no solution semi-decides unsolvability.
   - (Over uncountable C, the "for every N ⇒ solvable" direction also follows from a countable-intersection argument on constructible images. It needs no computable approximation function.)
4. *The real case.* Replace C by ℝ, Q̄ by the real algebraic numbers (real closed, so Tarski transfer applies) and HN by ETR. ∎

(b) The table merges R.B, the cited theorems and (a). Its upper rows use RAW ≤ HTP.

**Status.** (a) PROVED-informal, from classical theorems quoted from memory. It closes the item N4 that HilbertTenthEntireTwoVariables leaves open ("the decidability of H10 over C{z} is not addressed") with a positive answer. (b) is a compilation and carries the conditions of R.B.

**Prior-art check.** (a) is almost certainly folklore in the Denef–Lipshitz / Becker–Denef–Lipshitz–van den Dries circle ("Ultraproducts and approximation in local rings", 1979–84), but a web search did not locate an explicit statement. Label it **probably classical, no priority claimed**. The table itself appears nowhere.

---

## Theorem R.D (tensor rank and matrix completion over rings of entire and real functions)

**Statement.** For n ≥ 2:
- deciding R_{O(Cⁿ)}(T) ≤ r for order-three tensors T with entries in Z[z] is undecidable;
- the same holds over O(Bⁿ), O(Δⁿ), C^ω(Rⁿ) and N(Rⁿ) (entries in Z[x]);
- deciding whether a partial matrix with entries in Z[x] (or Z[z]) has a rank-three completion is undecidable over all of these rings and also over C⁰(Rⁿ), C^k(Rⁿ) and C^∞(Rⁿ).

**Why it matters.** Gonzalez–Ja'Ja' asked whether bilinear complexity (tensor rank) is computable, and Shitov settled it over Z. This extends uncomputability to the rings in which the coefficients of analytic families of tensors live. It holds already in two variables, in the plain ring language. Over C itself rank is decidable.

**Ingredients.**
- Shitov, arXiv 1611.01559, Thm 2 (for integral domains R ⊂ S, explicit T, r with R_S(T) ≤ r ⟺ the system is solvable in S) and Cor. 12 (rank-three completion; his text says that version allows zero divisors).
- HTE2V T2/T3, and RealFunctionRingsHilbertTenth Thm 1.

**Proof.**
- O(Cⁿ), O(Bⁿ) and O(Δⁿ) are integral domains (identity theorem on a connected domain). So are C^ω(Rⁿ) and N(Rⁿ) ⊂ C^ω(Rⁿ).
- Take R = Z[z] (respectively Z[x]), a computable domain contained in S. Shitov's T and r are computed from the system and do not depend on S, so undecidability of HTP_R(S) transfers.
- The completion statement uses Cor. 12, which does not need S to be a domain. ∎

**Status.** PROVED-informal. It is a one-line combination, conditional on the H10 inputs. Symmetric rank and multi-output L_S are not claimed: Shitov's symmetric version and Lemma 5.1 of UncomputableMultiplicationCounts are stated over fields. A fixed threshold and format, as in UMC Thm 1, is not claimed (LOG C12).

---

## Three most valuable open combined targets

**O1. Every B over real function rings, i.e. H10 for complex-valued smooth (or continuous, analytic) functions on R².**
- By R.A(d), RAW_{C^∞(R²)}(Gaussian multiplication) ≡ HTP_{Z[i][x]}(C^∞(R², C)), and the same holds for C⁰, C^ω and Nash. This is exactly the totally imaginary cell of HexagonManin X3(ii), lifted to function rings.
- The real-ring proof fails because positivity (g(F)H² = 1) has no complex analogue. Complex equations give only quasi-affine complex targets, and a source R² is contractible. So solvability reduces to null-homotopy of prescribed loops in Y(C).
- **Missing lemma:** a quasi-affine variety Y over Q(i) with unsolvable word problem in π₁(Y(C)), together with a computable map w ↦ P_w ∈ Q(i)[x_1, x_2]^m such that P_w maps the real unit circle into Y(C) and represents w.
- Partial supply: every finitely presented group is π₁ of a complex projective variety (Simpson; Kapovich–Kollár, from memory), and Jouanolou's device makes it affine. Algebraic maps C* → Y give polynomial loops via t = x_1 + ix_2, t^{-1} = x_1 − ix_2 on the circle. What is missing is representing *products* (concatenation) by polynomial loops. A planar-graph face construction (data on a real algebraic graph whose face boundaries spell w) looks feasible but was not completed.

**O2. One variable: O(C), C(t), C^∞(R).**
- R.A makes all fixed formats equivalent to plain H10 there (for every B over O(C) and C(t); for real-place B over C^∞(R)). So no format change helps.
- Both repository methods are provably blind in one variable (HTE2V N1; RealFunctionRings §5).
- **Missing lemma:** a positive-existential definition, in the ring language with z only, of Z in O(C), or of a winding-number or residue map. This is Pheidas–Vidaux Question 1, and Rubel's problem for the constant field.
- R.C shows that the local rings in one variable are decidable. So any proof must use global information, such as growth or value distribution.

**O3. O(X) for every Stein manifold, or smooth affine variety, X of dimension ≥ 2.**
- T4 gives products, SL_m, GL_m and quadrics in dimension ≥ 3. For surfaces it gives only C².
- **Missing lemma:** for each smooth affine X/Q̄ of dimension ≥ 2, a computable family of Stein spaces S_G, finite over X, with pairs (S_G, A_G) homotopy equivalent to HTE2V's (W_G, A). For example, fibre products W_G ×_{C²} X along a finite map X → C² whose fibres have no H¹, with a Lefschetz-type control of H¹ and H². With that, the cup-product criterion (Lemma 2.1) and the Oka principle run unchanged, and R.A then gives every B.

---

## Ranked list and honest assessment

1. **R.B (fixed-B H10 over O(C^{≥2}), the real function rings of dimension ≥ 2, Q(t), C(t_1,t_2), C[t])**, with **R.A** as its engine.
   - This is the most significant output. It turns Manin's fixed-bilinear phenomenon into a uniform theorem over the classical rings of analysis, unconditional on the arithmetic of Q.
   - Weight: the new combination step (R.A) is elementary and I am confident in it: flatness plus a left inverse. All the depth, and all the risk, sits in the H10 inputs, above all HTE2V's use of the Oka principle with interpolation and the real-ring use of Whitney/Efroymson. Both are informal, checked once, and have only light priority searches. R.B is exactly as strong as those.
2. **R.C (germs and complete local rings decidable; the local/global table).**
   - The individual decidability results are almost surely classical. What is new is the table and the observation that the open cells are exactly dimension one plus Q.
   - Weight: high confidence in (a), modulo correct recall of Artin and Pfister–Popescu.
3. **R.D (tensor rank over entire and real-analytic functions).**
   - A correct, low-effort corollary of Shitov plus the H10 inputs. Useful as ammunition, not a headline.
4. **R.A(d) curiosity:** RAW_{ℝ(t)}(Gaussian multiplication) ≡ HTP(C(t)).
   - A clean equivalence, but it only repackages an open problem.

Overall: nothing here settles a named open problem. The genuine gain is a uniform, B-independent formulation of H10 over every ring containing Q̄ (and over ℝ-rings for real-place B), which makes each H10 theorem for function rings automatically a fixed-format theorem. The sharpest remaining cell, O1, is a concrete topology question: polynomial loops in a complex affine variety with unsolvable word problem.


# Part T. Topology: Mapping degree sets, domination, extension

Informal written proofs, checked once by the author, not audited. No Lean, no computation.

References used:
[I] [PolynomialMappingDegreeSets/Proof.md](../PolynomialMappingDegreeSets/Proof.md) (Theorem A, Lemmas 3.1–3.3); [II] [UnconditionalAndChiralDegreeSets/Proof.md](../UnconditionalAndChiralDegreeSets/Proof.md) (Theorem A\*, Lemma 1.4, Lemma 3.1, Theorem D); [III] [SymmetricComputablyEnumerableDegreeSets/Proof.md](../SymmetricComputablyEnumerableDegreeSets/Proof.md) (Theorems F and G, Corollary H); [HD] [HomotopyDominationAndDegreeOne/MappingDegreeSets.md](../HomotopyDominationAndDegreeOne/MappingDegreeSets.md) (exact degree sets, C1 and C2); [MCT] [MultiplicativeComplexityThresholds/README.md](../MultiplicativeComplexityThresholds/README.md); [OBS] [MappingDegreeSetObstructions/README.md](../MappingDegreeSetObstructions/README.md).

Notation: D(M,N) is the set of degrees of maps between closed, oriented, connected manifolds of the same dimension. W_e is the e-th c.e. subset of N in the standard numbering.

---

## Theorem 1 (one universal target for symmetric c.e. sets)

**Statement.** There is one closed, oriented, aspherical 8-manifold N, and a computable sequence of closed oriented 8-manifolds M_e (e ∈ N), such that:
1. D(M_e, N) = {0} ∪ ±(1 + W_e) for every e;
2. for every closed oriented 8-manifold M, D(M,N) is symmetric, computably enumerable and contains 0;
3. hence {D(M,N) : M a closed oriented 8-manifold} is exactly the family of symmetric c.e. subsets of Z containing 0.

Moreover the M_e are principal T²-bundles over one fixed base P × Y and differ only in their second Euler class, which is b_2 + η_{2,0} + e·η_{2,1}, an affine function of e.

**Why it matters.** Corollary H of [III] gives one pair (M,N) per set, with the target depending on the set through the volume condition vol(P) > v_3‖Y‖. Here a single aspherical target has degree sets exactly the symmetric c.e. sets, so N's degree-set spectrum is classified completely. As far as we know this is the first manifold whose family {D(·,N)} is known exactly and is infinite and non-trivial. It is also what makes the uniform index-set results of Theorem 2 possible.

**Ingredients.** [III] Theorems F and G (the algebra, PROVED-informal). [II] Theorem A\* and Lemma 1.4 (Belolipetsky–Lubotzky, Mostow, Gromov's inequality). [I] Lemma 3.3 (D(N,N) = {0, ±1}). Sullivan's realisation theorem with torsion-free H_1 (cited from memory in [I]–[III]). Löh–Uschold, Prop. A.1 (degree sets are c.e.). A universal Diophantine representation of W_e (Matiyasevich; Davis, "Hilbert's tenth problem is unsolvable", 1973; Jones 1982).

**Proof of the new combination step.**

*Step 1 (universal polynomial).* Let U(t, e, w_1..w_ν) be a universal Diophantine polynomial: t ∈ W_e ⇔ ∃w ∈ N^ν U(t,e,w) = 0, uniformly in the standard index e. Put

P(y_1, y_2, u, v) = U(y_1 − 1, y_2, v_{1,1}² + … + v_{1,4}², …, v_{ν,1}² + … + v_{ν,4}²)² + (y_1 − 1 − u_1² − u_2² − u_3² − u_4²)²,

with y_2 standing for e, the v's encoding w ∈ N^ν and the u's forcing y_1 ≥ 1 (Lagrange). Rename the variables (u, v) as y_3..y_n. Then for every e:

{y_1 : ∃ y_3..y_n P(y_1, e, y_3..y_n) = 0} = 1 + W_e ⊆ Z_{>0}.

*Step 2 (the pin row moves e from μ into γ).* Build the data of [III] §3 for P in the variables y_1..y_n, with output a = e^*_{v_{e_1}}. Add one new row r_* to B with a single nonzero entry: 1 at (r_*, v_{e_2}) in A_0. Put g = e_{r_0} + e·e_{r_*}. Then apply Theorem F of [III] (frame block and D-gadget unchanged). Write μ for the resulting alternating trilinear form, α for its first functional (both independent of e), and γ_e = γ_0 + e·γ_1 for the second.

Check against [III]:
* The frame hypothesis is untouched. Row r_* meets only the chain column v_{e_2}, not the frame rows f', h' or the frame columns f, h. So Lemma 2.1 (y_0 = ±1), Lemma 2.2 (D-gadget) and Proposition 2.3 hold as written. They use no property of A_k, a, g beyond the frame.
* z-system M(1,y')w = g. As in Theorem G, the chain rows force w_ν = y'^ν, and the P-row forces P(y') = 0. Row r_* reads w_{e_2} = e, and the chain row for ν = e_2 reads w_{e_2} = y'_2. So y'_2 = e.
* x-system M(1,y')ᵀξ = a. The new unknown ξ_{r_*} appears only in the equation of column v_{e_2}. Set it to 0 and solve the rest exactly as in Theorem G. So the x-system is always solvable.
* By Theorem F, S(μ; α, γ_e) = {y_0·y'_1 : y_0 = ±1, P(y'_1, e, y'_3..) = 0} = ±(1 + W_e).

*Step 3 (topology, all choices made once).* Sullivan gives one closed oriented 3-manifold Y with H_1 torsion-free and triple form μ. Let η_1, η_{2,0}, η_{2,1} ∈ H²(Y;Z) be the Poincaré duals of α, γ_0, γ_1. Lemma 1.4 of [II] gives one hyperbolic P with Isom(P) = 1, b_1(P) ≥ 2 and vol(P) > v_3‖Y‖. Fix rationally independent b_1, b_2 ∈ H²(P;Z).
* N is the principal T²-bundle over P × T³ with Euler classes b_1 + t_1t_2 and b_2 + t_2t_3. Its definition ([I] §3) involves only P and b_1, b_2, not Y or η.
* M_e is the principal T²-bundle over P × Y with Euler classes b_1 + η_1 and b_2 + η_{2,0} + e·η_{2,1}.

Theorem A\* of [II] applies to each pair (Y, η_1, η_{2,e}) with the same P, because the volume condition involves only Y. It gives D(M_e, N) = {0} ∪ S(μ; α, γ_e) = {0} ∪ ±(1 + W_e). The global orientation sign in Theorem A is irrelevant because the set is symmetric. Computability of e ↦ M_e: the bundle over a fixed triangulated base is determined by its Euler classes, and a triangulation can be written down uniformly in e, for example by clutching over the 2-skeleton.

*Step 4 (the converse inclusion).* Let M be any closed oriented 8-manifold.
* 0 ∈ D(M,N) (constant map).
* D(M,N) is c.e. (Löh–Uschold).
* D(M,N) is symmetric: by [I] Lemma 3.3 there is a self-map ρ of N with deg ρ = −1, and deg(ρ∘f) = −deg f.

Every symmetric c.e. set A ∋ 0 equals {0} ∪ ±(1 + W_e) for the e with W_e = (A ∩ Z_{>0}) − 1. ∎

**Status.** PROVED-informal, conditional on exactly the inputs of Corollary H of [III]: Sullivan's theorem with torsion-free H_1, Theorem A\* of [II] (the Belolipetsky–Lubotzky reading of b_1 ≥ 2), and Löh–Uschold for item 2. The only new mathematics is Step 2 (pin row) and the observation in Step 3 that the target is independent of Y.

**Prior art.** Not in [I]–[III] or [OBS]; [III] §7.3 mentions uniformity in the coefficients but keeps μ dependent on them. A web search ("mapping degree sets computably enumerable undecidable fixed target") found only Löh–Uschold (arXiv 2202.03159, App. A), Neofytidis–Wang–Wang, Neofytidis–Sun–Tian–Wang–Wang (arXiv 2303.11922) and Costoya–Muñoz–Viruel (arXiv 2301.13719). None has a fixed-target classification or a c.e.-complete degree set.

---

## Theorem 2 (where natural questions about degree sets sit in the arithmetical hierarchy)

**Statement.** With N and M_e as in Theorem 1, each of the following sets of indices e (or pairs (e,f)) is complete for the stated class:

| question about D(M_e, N) | complexity |
|---|---|
| d ∈ D(M_e,N), for any fixed d ≠ 0 | Σ⁰₁-complete |
| D(M_e,N) ≠ {0} (M_e dominates N) | Σ⁰₁-complete |
| D(M_e,N) = {0} | Π⁰₁-complete |
| D(M_e,N) finite | Σ⁰₂-complete |
| D(M_e,N) infinite | Π⁰₂-complete |
| D(M_e,N) = Z | Π⁰₂-complete |
| D(M_e,N) cofinite | Σ⁰₃-complete |
| D(M_e,N) decidable | Σ⁰₃-complete |
| D(M_e,N) many-one complete (equivalently creative) | Σ⁰₃-complete |
| D(M_e,N) Turing-equivalent to the halting set | Σ⁰₄-complete |
| D(M_e,N) = D(M_f,N); and D(M_e,N) ⊆ D(M_f,N) | Π⁰₂-complete |

The upper bounds also hold with arbitrary closed oriented 8-manifolds M as input, given as triangulations, as promise problems; the lower bounds are realised on the family M_e. Every c.e. Turing degree and every c.e. m-degree is the degree of some D(M,N). Rice's theorem holds: no non-trivial property of degree sets onto N is decidable from M_e.

**Why it matters.** Questions that the realisation literature asks one set at a time (finite? contains an infinite progression? equal to Z?) are pinned down exactly in the arithmetical hierarchy. For example, deciding whether a degree set is cofinite, or decidable, is strictly harder than the halting problem, twice over (Σ⁰₃). Equality of degree sets is Π⁰₂-complete. To our knowledge, the first non-trivial lower bounds of this kind for degree sets.

**Ingredients.** Theorem 1; Löh–Uschold, whose proof is uniform; the classical index-set theorems (Rogers, *Theory of recursive functions*, §14; Soare, *Recursively enumerable sets and degrees*, IV.3: Fin Σ₂, Inf and Tot Π₂, Cof and Rec Σ₃, Cpl Σ₃, Turing-complete Σ₄, equality Π₂).

**Proof.** The map Φ: T ↦ {0} ∪ ±T is a bijection from subsets of Z_{>0} to symmetric subsets of Z containing 0. By Theorem 1, D(M_e,N) = Φ(1 + W_e). The translation T ↦ 1 + T and Φ both preserve:
* finiteness and cofiniteness (Φ(T) is cofinite in Z iff T is cofinite in Z_{>0});
* equality and inclusion;
* Turing degree, and m-degree for T ≠ ∅. A ≤_m T by a ↦ |a| for a ≠ 0, and 0 ↦ a fixed element of T. T ≤_m A by the identity. In particular A is decidable, m-complete or T-complete exactly when T is.
* "d ∈ ·": |d| ∈ 1 + W_e.
* "= Z": W_e = N.

So each set of indices in the table is literally the corresponding classical index set, for example {e : D(M_e,N) cofinite} = Cof, which gives hardness. Upper bounds: Löh–Uschold enumerate D(M,N) uniformly from triangulations, through simplicial approximations on iterated barycentric subdivisions. So "d ∈ D(M,N)" is Σ⁰₁ uniformly in (M, d), and each property has the same quantifier form as for W_e. ∎

**Status.** PROVED-informal, given Theorem 1.

**Prior art.** None found; see Theorem 1. The Σ⁰₁-completeness of "fixed degree" is new for a fixed aspherical target. [HD] has the simply connected 15-dimensional target S²×S⁵×S⁸, with the source varying over a family and every degree set a cone (closed under integer multiples).

---

## Corollary 3 (domination onto one fixed aspherical 8-manifold)

**Statement.** For the fixed aspherical 8-manifold N of Theorem 1 and every fixed d ≠ 0, the set {e : M_e admits a map of degree d onto N} is Σ⁰₁-complete, and so is {e : M_e dominates N}. The sources M_e are T²-bundles over the fixed base P × Y and differ only in one Euler class.

This answers the Duan–Wang decidability question (arXiv math/0402119), already answered negatively in [HD] on a simply connected family, in a different regime: aspherical target, dimension 8, and every degree d simultaneously. It is a direct reading of Theorem 2, rows 1–2. PROVED-informal.

**Corollary 3' (aspherical sources, CONDITIONAL).** Assume Kawauchi's hyperbolic imitation theorem, cited from memory: every closed oriented 3-manifold Y receives a degree-one map from a closed hyperbolic 3-manifold Y' that induces an isomorphism on integral cohomology. Then:
* Y' has the same triple form μ, because a degree-one map that is an isomorphism on cohomology preserves cup products and fundamental classes;
* Theorem 1 holds with Y' in place of Y;
* M_e is a torus bundle over the aspherical base P × Y', hence aspherical.

So "does one closed aspherical 8-manifold dominate another" is undecidable, Σ⁰₁-complete, even with the target fixed. Status: CONDITIONAL on the imitation theorem; its exact hypotheses, a homology isomorphism and not just a degree-one map, must be checked against Kawauchi (1989).

---

## Proposition 4 (few top cells, quantitative)

**Statement.** Fix k ≠ 0, p ≥ 5 and q ≥ p + 3. Deciding whether k ∈ D(M_G, S² × S^p × S^q) is undecidable already on the sub-family of [HD] whose 4-complex K_G has at most 112 four-cells. The bound is at most 54 four-cells, conditional on Sun's universal system (arXiv 2609.01594v3).

**Proof.** [HD] C1 turns a system of s quadratic equations into s quadratic forms Q_l, one per equation, after doubling equations with odd linear part, which does not change s. The K_G it builds has exactly s four-cells, and k ∈ D(M_G, Y) iff the system is solvable over Z. [MCT] proves that solvability of systems of s quadratic equations is undecidable for s ≥ 112 from a published universal system, and for s ≥ 54 under Sun. ∎

**Status.** PROVED-informal, given [HD] and [MCT]; the 54 is conditional. Modest: it bounds the 4-cells, not b_2.

---

## Remark 5 (why 8 in this framework)

In designs of the type of Theorem A — principal T^r-bundles over B × Y with a rigid "pin base" B — one needs:
* r ≥ 2 pins: r = 1 is killed by [I] §6, routes 1–2;
* b_2(B) ≥ r rationally independent pin classes, with every nonzero-degree self-map of B acting trivially on them, so that K = I is forced;
* dim Y = 3, because the output must be a cubic form.

Surfaces have b_2 = 1, so dim B ≥ 3 and the total dimension is at least 3 + 3 + 2 = 8. This is a no-go for the framework only, not for degree sets: Theorem D of [II] is 7-dimensional, with one pin and a coupled class.

---

## Open combined targets (the 3 most valuable)

**O1. Asymmetric c.e. sets (the full c.e. degree-set conjecture).** Kill-first finding: any design where the constraints are cup products of degree-one classes (quadratic in ξ) and the output is det K times a cubic in ξ is invariant under ξ ↦ −ξ. K is fixed by quadratic data, so det K is even in ξ. Hence such a design yields only symmetric sets, whatever the target's chirality. Theorem D of [II] escapes because its output det K·d with K_22 ∝ d is a square, and gives only squares. Two routes are left.
* (a) Even-dimensional Y. Missing lemmas, refining [I] §7:
  * (i) a pin base with 3 pins on which Case C dies, for example vanishing cup product ∧²H¹(B;Q) → H²(B;Q) on a 2-plane containing a pin;
  * (ii) a realisation theorem for (H¹ cup → H², quartic form) by closed 4-manifolds. Doubles of thickened 2-complexes do not work: there all quartic products of H¹ classes vanish, because the classes extend over the 5-dimensional thickening;
  * (iii) a Theorem F for quartic outputs.
* (b) Intersection. If the split-map description of [OBS] row 6 (D of split maps onto A#B equals D_surj(·,A) ∩ D_surj(·,B)) extends to 8-dimensional aspherical summands with all nonzero-degree maps split, then two things would follow.
  * With A = N of Theorem 1, and if D_surj(M_e,N) = D(M_e,N),
  * and a chiral aspherical 8-manifold B with D_surj(X,B) = {0} ∪ (1 + 4Z),
  
  every set {0} ∪ (1 + 4A), A ⊆ Z c.e., would be a degree set. Proof: intersect {0} ∪ ±{|1+4a| : a ∈ A} with {0} ∪ (1 + 4Z). This is an asymmetric set that encodes an arbitrary c.e. set. Missing: π_1-surjectivity of every nonzero-degree map onto N, the absence of non-split maps, and B.

**O2. Dimension 7 for symmetric c.e. sets.** Take a hyperbolic surface Σ as pin base, with a single pin b, Euler classes b + t_1t_2 and t_2t_3, and dimension 2 + 3 + 2 = 7. Repeating Case A of [I] gives K = [[1,k],[0,m]] and

D = {0} ∪ ⋃_{k,m ∈ Z} m·S(μ; α + kγ, mγ).

Missing lemma: a version of Theorem F stable under α ↦ α + kγ and γ ↦ mγ. The frame argument of [III] Lemma 2.1 fails for |m| ≥ 2, since its right-hand side 1 becomes m. An exact one-variable control of these spurious values would give dimension 7.

**O3. The domination order.** Theorem 2 shows that inclusion of degree sets over a fixed target is Π⁰₂-complete. Does Gromov's domination preorder on closed oriented 8-manifolds (or on aspherical ones) embed every c.e. partial order? Missing lemma: a target-varying analogue of Theorem 1 (a fixed source M_0 with {D(M_0,N_e)} = all symmetric c.e. sets), plus control of degree sets between the sources M_e themselves (D(M_e, M_f) for different Euler classes, by the same Lemma 3.2 analysis with Y as base on both sides).

---

## Ranked list and assessment

1. **Theorem 1 (universal target).** The strongest item. The new step is short (one pin row; the target is independent of Y) and was checked against every lemma of [III] it touches. It inherits every condition of Corollary H: Sullivan with torsion-free H_1 (cited from memory), the Belolipetsky–Lubotzky reading of b_1 ≥ 2, Theorem A\*'s rigidity arguments, and Löh–Uschold. It can bear as much weight as Corollary H can, no more.
2. **Theorem 2 (arithmetical hierarchy).** Formally a corollary of Theorem 1 plus textbook index sets. The transfer is a bijection, so it carries no additional risk. Outside the project, it is the most legible statement: degree-set questions are exactly as hard as the corresponding questions about c.e. sets.
3. **Corollary 3 / 3'.** Undecidable domination onto a fixed aspherical 8-manifold: solid given Theorem 1. The aspherical-source version 3' rests on an imitation theorem cited from memory; treat it as conditional until Kawauchi is read.
4. **Proposition 4.** A correct but modest bookkeeping combination of [HD] and [MCT].
5. **Remark 5.** A no-go for the framework only.

Honest assessment: nothing here settles the asymmetric conjecture or lowers the dimension. The combination step that produces Theorems 1–2 is small, and its value is structural: the degree-set spectrum of one aspherical manifold is classified, and with it the exact logical complexity of natural questions. All results are only as reliable as the unaudited chain [I] → [II] → [III], whose weakest links are Sullivan's theorem with torsion-free H_1 and the Betti-number reading of Belolipetsky–Lubotzky.

Sources (web search, prior-art check): [Löh–Uschold, arXiv 2202.03159](https://arxiv.org/pdf/2202.03159); [On the realisation problem for mapping degree sets, arXiv 2303.11922](https://arxiv.org/pdf/2303.11922); [Costoya–Muñoz–Viruel, arXiv 2301.13719](https://arxiv.org/pdf/2301.13719); [NWW realisation of degrees](https://people.math.osu.edu/neofytidis.1/papers/NWW_realisationdegrees.pdf).


# Part G. Algebraic geometry: universality, fixed objects, the Grothendieck ring

Informal. Every repository ingredient is an unaudited written proof, and its conditions carry over.

Short verdict. The theme splits cleanly into two parts.
- Fano schemes and fixed sheaves give positive combined theorems: Thm 1 and Thm 3.
- The Grothendieck ring is provably blind to every universality construction in the repository. What survives there is a decidability theorem and a reduction (Thm 2), not an undecidability theorem.
- Target (1), an undecidable equality in K₀(Var_k), is not reached. The exact missing lemma is in Open target B.

---

## Theorem 1 (the Fano-scheme functor turns a decidable isomorphism problem into a universal one)

**Statement.** Let K be the computably presented algebraically closed field of characteristic 0 from ProjectiveIsomorphismComputableField, and R a universal c.e. equivalence relation. There is a computable sequence X_0, X_1, … of smooth complete intersections of quadrics X_i ⊂ P^{N_i}_K with the following properties.
(a) Deciding whether X_i ≅ X_j as abstract K-varieties is decidable. Each X_i is canonically polarized, and X_i ≅ X_j iff they are projectively equivalent.
(b) F_1(X_i) ≅ F_1(X_j) as abstract schemes iff i R j. So isomorphism of Fano schemes of lines is a universal c.e. equivalence relation on this family, and "F_1(X_i) ≅ F_1(X_0)" is c.e.-complete.
(c) The classes [F_1(X_i)] ∈ K₀(Var_K) are all equal.
(a) and (b) also hold over C, with the coefficients named in a fixed computable subfield.

**Why it matters.** The scheme of lines is the most classical invariant of a projective variety. Here the sources are rigid: finite automorphism groups, and isomorphism decidable by quantifier elimination. Yet recognising when two of their Fano schemes are isomorphic is as hard as any c.e. equivalence relation. So no algorithm reconstructs isomorphism types of Fano schemes, even on smooth sources of fixed degree type with ample canonical class. (c) shows the motivic class carries none of this information.

**Ingredients.**
- TuringMachinesInFixedTensors/SmoothOrderThree Thm Q.1 and Cor Q.1′, any infinite field. Q.1 is PROVED modulo the paper's Lemma N.
- ProjectiveIsomorphismComputableField: smooth projective surfaces V_{p_i} = Bl_{p_i}(Bl_S E²) with V_{p_i} ≅ V_{p_j} iff i R j. This rests on Andrews–Lempp–Miller–Ng–San Mauro–Sorbi, Rabin, and Poonen's automorphism paper.
- Grothendieck–Lefschetz (Pic of a smooth complete intersection of dimension ≥ 3 is Z·H).
- Gröbner bases over a computable field, and the Nullstellensatz.

**Proof of the new combination step.**
1. *Construction.*
   - Put W_i = V_{p_i}, given by Rees-algebra equations over K (computable in i).
   - Cor Q.1′ with r_0 = 1, via LowOrderTensors S2: S_i = W_i × P¹ ⊂ P^{m_i}, cut out by quadrics, whose lines are exactly the fibres, so F_1(S_i) ≅ W_i.
   - Q.1 gives a nonempty Zariski-open set of tuples (Q_1..Q_p) ∈ Γ′^p, defined over K, whose members cut out a smooth complete intersection X with F_1(X) = F_1(S_i) scheme-theoretically. Here p = 2m + 2s + μ + 1 and N = p + e + s + 1, with s = 3.
   - Q is Zariski-dense in the affine space Γ′^p. So enumerate tuples with rational coordinates in a computable basis of Γ′, and test each one:
     - smoothness and codimension p, by the Jacobian ideal (Gröbner over K);
     - equality of the coefficient ideals of F_1 on the Grassmannian charts, by ideal membership both ways.
   - The first tuple that passes defines X_i. This is the dovetailed search of FieldsAndBounds Thm A, run over K. Hence i ↦ X_i is computable.
2. *(b).* F_1(X_i) ≅ W_i = V_{p_i}, so (b) is the theorem of ProjectiveIsomorphismComputableField. That theorem gives c.e.-completeness of the fixed comparison V_{p_0}.
3. *(a).*
   - n := dim X_i = e + s + 1 ≥ 4, so Pic X_i = Z·H.
   - Adjunction gives K_{X_i} = O(c) with c = 2p − N − 1 = p − e − s − 2 ≥ m + s + μ − 1 > 0, using e ≤ m. So K is ample.
   - An abstract isomorphism φ: X_i → X_j satisfies φ^*K = K. Since Pic = Z·H with H the ample generator, it also satisfies φ^*H = H.
   - A complete intersection is projectively normal, so φ is induced by some g ∈ PGL_{N+1}(K), and N_i = N_j is forced.
   - The ideal of X in degree 2 is exactly span(Q_1..Q_p). So X_i ≅ X_j iff there is a g with det g ≠ 0 and every Q^{(j)}_k ∘ g in span(Q^{(i)}). This is an existential sentence over an algebraically closed field, decided by Gröbner bases (1 ∉ ideal, after adding the variable for 1/det g). The answer is the same over C, by elementary equivalence of algebraically closed fields.
4. *(c).* [V_p] = [Bl_S E²] − 1 + [P¹] for every p (blow-up formula), and [F_1(X_i)] = [V_{p_i}]. ∎

**Status.** PROVED-informal, modulo Q.1 (Lemma N) and ProjectiveIsomorphismComputableField with its cited inputs. N_i, p_i can be made constant by using a relative embedding of the family {V_p}; (a) does not need it.

**Prior art.** The universal ceer for smooth projective surfaces is ProjectiveIsomorphismComputableField. Every projective scheme being the Fano scheme of a smooth complete intersection of quadrics is Q.1. The combination, and the decidable-source/universal-target contrast, were not found. Searches were light.

**Variant (remark).** Every projective scheme is F_1 of a smooth hypersurface; see SchemeOfLinesSharpBounds and the effective universality of 2612.00619 t:fano. Running Thm 1 with that input gives the same statement for smooth hypersurfaces of large degree.

---

## Theorem 2 (K₀ is blind to universality; on canonically polarized manifolds K₀-equality is isomorphism and is decidable)

**Statement.** Let k be an algebraically closed field of characteristic 0 with a computable presentation.
(a) If X, Y are smooth projective connected varieties with K_X and K_Y ample, then [X] = [Y] in K₀(Var_k) iff X ≅ Y.
(b) This relation is decidable, uniformly in the dimension.
(c) For smooth projective non-uniruled X, Y: [X] ≡ [Y] mod L iff X and Y are birational. For varieties of general type this relation is decidable.
(d) Consequence. Any undecidability of K₀-equality modulo L on smooth projective varieties must come from one of two sources:
   - non-uniruled varieties that are not of general type, where it is exactly undecidability of birational equivalence;
   - uniruled varieties, which means stable birationality of rationally connected fibrations.
   None of the repository's universal constructions reaches K₀. Their outputs differ by blow-ups or by point positions (Thm 1(c); MotivicFallout X3).

**Why it matters.** This answers the decidability side of "is equality in K₀(Var_C) decidable?" on the largest class where K₀ determines the variety. It also pins down where an undecidability proof would have to live. Equality in K₀ restricted to canonically polarized manifolds coincides with isomorphism. That is close to Liu–Sebag (Math. Z. 2010), who proved the Larsen–Lunts piecewise-isomorphism property for varieties with finitely many rational curves.

**Ingredients.**
- Larsen–Lunts, char 0: K₀/(L) ≅ Z[SB].
- The non-uniruled step of ResolutionFallout/GrothendieckRingNilpotents Thm 6, step 4: stably birational and non-uniruled implies birational. It is characteristic-free given its input.
- Birational invariance of the canonical ring.
- Gröbner bases and quantifier elimination over algebraically closed fields.

**Proof.**
- (a)
  - LL sends the class of a smooth projective connected variety to its basis element, so [X] = [Y] gives SB(X) = SB(Y).
  - K ample implies non-uniruled. In char 0 a covering family of rational curves contains free curves C with −K·C ≥ 2.
  - Step 4 of GrothendieckRingNilpotents Thm 6 then gives X ⇢ Y birational.
  - X = Proj R(X, K_X) and R is a birational invariant, so X ≅ Y.
- (b)
  - Search m = 1, 2, … until mK_X and mK_Y are both very ample. A basis of H⁰(mK) is computable, and checking that the map is a closed immersion is a Gröbner computation. Termination holds because K is ample.
  - An isomorphism X → Y identifies ω's canonically, hence H⁰(mK) linearly and compatibly with the embeddings.
  - So X ≅ Y iff the two pluricanonical images are projectively equivalent, an existential sentence decided as in Thm 1 step 3.
- (c)
  - "Only if" is step 4 as in (a).
  - "If": birational smooth projective varieties are stably birational (Hironaka plus weak factorization; already in LL).
  - Decision for general type: search m with φ_{mK_X} and φ_{mK_Y} both birational onto their images (degree-1 check by Gröbner; such m exist for all sufficiently divisible m by bigness).
  - Plurigenera and pluricanonical sections are birational invariants. So X ~ Y iff the two images are projectively equivalent. Conversely, projectively equivalent images give X ~ φ(X) ≅ φ(Y) ~ Y.
- (d) is (a)–(c) together with the trichotomy uniruled / general type / intermediate. ∎

**Status.** PROVED-informal in char 0.
- Char p is NOT claimed. There, K ample does not exclude uniruledness: Shioda's unirational surfaces of general type are counterexamples.
- LL in char p is in any case only PROVED-MOD-RES (Bhatt–Kollár project, perfect fields).

**Kill note for question (1).** K3 and abelian families with infinite automorphism groups cannot produce undecidable isomorphism inside algebraic families. Polarizations of fixed degree are finite up to automorphisms (Narasimhan–Nori; Sterk), so the isomorphism relation on parameters is constructible. The ProjectiveIsomorphism mechanism of integer translations on an exceptional line needs uniruled blow-ups, which K₀ identifies.

### Proposition 2.4 (the rational-point character). PROVED-informal; non-computability CONDITIONAL

**Statement.** Let k be any field of characteristic 0.
- There is a unique ring homomorphism Φ_k: K₀(Var_k) → Z with Φ_k([X]) = 1 if X(k) ≠ ∅ and 0 otherwise, for X smooth projective integral.
- Φ_k(L) = 0.
- Over k = Q, Φ_Q is not computable on classes of smooth projective geometrically integral varieties.
- The prime ideal ker Φ_Q is not generated by any c.e. set of classes.
- The last two items are conditional on HTP(Q) being undecidable (Bhargava–Burungale, treated as given in this repository) and on Poonen, JEMS 2009 (smooth projective ≡ arbitrary over number fields).

**Proof.**
1. *Well defined on Z[SB_k].*
   - Lang–Nishimura makes "has a k-point" a birational invariant of smooth projective integral varieties.
   - X × P^n has a point iff X does.
   - LL (valid over every field of characteristic 0, by Bittner's presentation) gives K₀/(L) ≅ Z[SB_k]. Define Φ on the basis.
2. *Multiplicative.*
   - A smooth integral variety with a k-point is geometrically integral. So if X(k) ≠ ∅, then X × Y is integral and has a point iff Y does.
   - If X(k) = ∅, no component of X × Y has a point, since a point would project to one.
3. *Non-computability.* Computing Φ_Q on smooth projective classes is deciding rational points on smooth projective varieties over Q. By Poonen 2009 that is equivalent to HTP(Q).
4. *Kernel.*
   - Equality in K₀ is c.e. (finite cut-and-paste certificates).
   - If ker Φ_Q were generated by a c.e. set of classes, membership [X] ∈ ker Φ_Q would be c.e.
   - For smooth projective X that means X(Q) = ∅, which is co-c.e.-complete under the hypothesis. ∎

**Weight.** Low. This is almost certainly folklore. A search found LL and Kuber's surjection K₀ → Z[sb], but no explicit statement of Φ. It does not give undecidability of K₀-equality; that is C5 in the log, OPEN.

---

## Theorem 3 (Hilbert's tenth problem for one fixed coherent sheaf on P^n_Z)

**Statement.**
1. There are one fixed coherent sheaf 𝒬 on P^{12}_Z and two global sections s_0, s_1 ∈ H⁰(P^{12}_Z, 𝒬) such that {a ∈ Z : ∃ P ∈ P^{12}(Z) with P^*(s_0 + a·s_1) = 0 in P^*𝒬} is c.e.-complete.
   - 𝒬 is the cokernel of a fixed map O(−1)^M → O^q, and s_0, s_1 are images of constant sections.
2. For n ≤ 1 the problem "given a coherent sheaf 𝒬 on P^n_Z by a graded presentation and a section s, does s vanish at some integral point?" is decidable, uniformly in the instance.
3. Conditionally, P^{12} drops to:
   - P^5, on the Sun–Xie construction (Hexagon 2612.00568, six left unknowns; read from an unaudited preprint), provided that construction is uniform with the parameter in the right-hand side;
   - P^3, under Sun's 2017 conjecture (BilinearFourLeftUnknowns), under the same uniformity.

**Why it matters.** It is the "fixed object" form of the integral-point problem, stated in the language of coherent sheaves on arithmetic projective space. One sheaf on P^{12}_Z already carries a universal Diophantine problem in a one-parameter family of sections, while on P^1_Z every instance is decidable. The gap n = 2…11 is a precise question about integral points on arithmetic log pairs; by BilinearThreeLeftUnknowns Thm 3(iii), n = 2 is the open BLIN_3 problem. Honest weight: this is a translation of a fixed universal Diophantine polynomial. The content is the sheaf dictionary and the sharp decidable range, not new hardness.

**Ingredients.**
- Z.-W. Sun, Sci. China Math. 64 (2021): every c.e. subset of N is {a : ∃ z ∈ Z^{11}, P(a, z) = 0}. Cited from memory, not downloaded.
- FewLeftUnknownsPinning Lemma 1.1: PolyLin_n ≤_m BLIN_{n+1}, explicit.
- BilinearThreeLeftUnknowns Part C Thm 3(i): BLIN_r ≡_m VS(P^{r−1}_Z).
- FewLeftUnknownsThreeToFive / BilinearThreeLeftUnknowns Thm A: BLIN_2 is decidable (and BLIN_1 is in P).

**Proof of the combination step.**
1. *Parameter into one constant.*
   - Let P(a, z) be Sun's polynomial for a c.e.-complete set.
   - Consider the polynomial system in n = 12 unknowns (z_0, z_1..z_11): P(z_0, z) = 0 and z_0 = a.
   - All coefficients are fixed except the constant term of the second equation.
2. *Lemma 1.1 with the constant moved to c.*
   - Left unknowns x_0, x_1..x_{12} (so x_i = z_{i−1}).
   - Anchor x_0 v_∅ = 1, which forces x_0 = ±1.
   - Chains x_0 v_μ = x_i v_{μ−e_i}, so v_μ = x_0^{|μ|+1} μ(z).
   - Each equation Σ_μ m_μ μ(z) = −m_∅ becomes the row x_0 Σ_{μ≠∅} m_μ v_μ = −m_∅, using x_0 v_∅ = 1 in place of the constant term.
   - The row reads Σ m_μ μ(x_0 z) = −m_∅. So the solutions are z′ = x_0 z, and the row for z_0 = a reads x_0 z_0 = a.
   - The matrices A_0..A_{12} are fixed, and c(a) = c_0 + a·e. Completeness is direct.
3. *Sheaf form.*
   - Put 𝒬 = coker(𝓜: O(−1)^M → O^q), with 𝓜 = Σ x_i A_i.
   - For any x = gP with P primitive, M(x)y = c is solvable iff c ∈ g·im M(P). Hence ∃x iff ∃ primitive P iff P^*(c̄) = 0 in coker M(P) = P^*𝒬 (pullback is right exact and P^*O(−1) ≅ Z). The case c = 0 is trivial.
   - With s_0 = c̄_0 and s_1 = ē this is (1). Membership in c.e. is clear.
4. *(2).* VS(P^n_Z) ≡_m BLIN_{n+1} (Thm 3(i)), and BLIN_1, BLIN_2 are decidable. ∎

**Status.** PROVED-informal modulo Sun 2021 and the two repository lemmas. Part 3 is CONDITIONAL as stated; the uniformity check needs the Sun–Xie source.

---

## Remarks (true, low weight)
- **R1. Nilpotent Fano classes.** By Q.1 over C, there are smooth complete intersections of quadrics X, X′ with x = [F_1(X)] − [F_1(X′)] = [A_I] − [A] ≠ 0 and x² = 0 (GrothendieckRingNotReduced). Likewise [F_j] − [F_j′] = x·[Gr(j+1, 2)]-type classes, using Cor Q.1′ with general r_0. Over F̄_p, x ≠ 0 is mod-res.
- **R2. Non-reducedness.** Smooth hypersurfaces have non-reduced F_1 exactly when d ≥ N ≥ 4 (SchemeOfLinesSharpBounds). Complete intersections of quadrics have no degree threshold: Q.1 realises every non-reduced scheme in degree 2. The threshold moves to the number of quadrics (p ≥ 3 by Reid). K₀ cannot see any of this, since [X] = [X_red] (C9).

---

## Three most valuable OPEN combined targets

- **A. Smooth-projective rational points over R_0(t), unconditional.**
  - Result: rational points undecidable on smooth projective varieties over R_0(t), and hence Φ_{R_0(t)} non-computable with no hypothesis at all.
  - Inputs: FieldsAndBounds Thm B (PROJ(R_0(t)) undecidable, via Denef and Lemma B0), Poonen 2009's Châtelet-bundle smoothing, and Prop 2.4.
  - Missing lemma: for Châtelet surfaces y² − a z² = P(x), P an irreducible quartic over R_0(t), a local-global principle with respect to the real places, corrected by the real reciprocity (connectedness) obstruction. A Ducros-type theorem for real function fields is the expected source; it is not read.
  - The naive Hasse principle fails: a section {a < 0} → {P > 0} must be continuous across disconnected fibres. So Poonen's construction would also need the obstruction to vanish by design.
- **B. Undecidable equality in K₀(Var_C).**
  - By Thm 2(d), this is equivalent to finding either:
    - a computable family of smooth projective non-uniruled, non-general-type varieties with undecidable birational equivalence; or
    - a uniruled family with undecidable stable birationality.
  - Missing lemma (first branch): a family where Bir acts on some birational datum with infinitely many orbits and integer-translation dynamics, as in ProjectiveIsomorphism, while violating the Kawamata–Morrison finiteness that kills K3 and abelian families. No candidate is known, and the cone conjecture predicts none in Kodaira dimension 0.
- **C. Any-degree smooth machine on a complete intersection of quadrics.**
  - Result: rational-chain connectivity (geometric R-equivalence) c.e.-complete on one fixed smooth complete intersection of quadrics, by applying LowOrderTensors R2 through Q.1.
  - Missing lemma (SmoothOrderThree open question 1): a degree-2 Q.1 controlling conics, i.e. the stratified count for maps P¹ → X of degree 2 with λ(s_{u_i L}) = ν_i·f^*L, making F_{conics}(X) = F_{conics}(S).
  - Hexagon 2612.00539 already has a fixed smooth variety with an abelian base, so the new value would be "quadrics only, over Z".

---

## Ranking and honest assessment

1. **Thm 1 (Fano-scheme isomorphism is a universal ceer over decidable sources).** Solid as a combination. The new step is short and checkable; the weight rests on Q.1 (Lemma N, unaudited) and on ProjectiveIsomorphismComputableField. Its limitation: it lives over a specially built computable algebraically closed field (or C with named coefficients), not Q̄, inherited from the input.
2. **Thm 2 (K₀-equality = isomorphism on canonically polarized manifolds; decidable; where undecidability must live).** Elementary and, I believe, correct. Part (a) is close to Liu–Sebag and may be essentially known. The decision procedures and the localisation (d) are the useful content. It closes the K₀-equality question negatively in the regime where K₀ is strong.
3. **Thm 3 (fixed coherent sheaf on P^{12}_Z).** Correct but mostly a dictionary: Sun's universal polynomial in the language of sheaves, with the sharp decidable range n ≤ 1 and the open window 2 ≤ n ≤ 11 (2 ≤ n ≤ 4 under preprint hypotheses).
4. **Prop 2.4 (rational-point character).** Probably folklore. It records why K₀ over Q sees HTP(Q) only through a non-computable character, never through equality.

Net: no headline-level theorem emerged on this theme. The strongest honest output is Thm 1 plus the structural negative answer of Thm 2 to the question of undecidable equality in K₀. Targets A and B are the two places where one more lemma would give a statement a working algebraic geometer would recognise as significant.

Sources consulted for prior art (web): Larsen–Lunts arXiv math/0110255; Kuber arXiv 1311.1736; Liu–Sebag, Math. Z. 2010 (via the question of Larsen and Lunts, Proc. AMS 138 (2010)).


# Part C. Sharp thresholds and complexity


Notation follows MultiplicativeComplexityThresholds (MCT):
- H_n: linear system plus n products l·l' = l''.
- Q_k: k integral quadratic equations.
- C_c: extension into S² over 4-dimensional pairs with c relative 4-cells.
- BLIN_r: (Σ x_i A_i)y = c, with x ∈ Z^r and y ∈ Z^N.

---

## Theorem A (the lower end of the thresholds: one quadric is already NP-hard)

**Statement.**
- (a) Q_1, solvability of a single integral quadratic polynomial equation over Z, is decidable and NP-hard.
- (b) Restricted to positive definite quadratic polynomials in 5 variables, it is NP-complete.
- (c) H_4 is NP-hard.
- (d) C_1 is decidable and NP-hard when the input pair is given in the coefficient presentation: the 4-cell is attached to a wedge of 2-spheres, and the attaching class is given by its integer coordinates in binary. Here C_1 is extension of a map into S² over a 4-dimensional pair with one relative 4-cell.

So the scale "number of quadrics / 4-cells / products before undecidability" reads as follows:
- Q_1: decidable but NP-hard.
- Q_2: NP-hard, decidability open.
- Q_54: undecidable, CONDITIONAL on Sun 2609.01594.
- Q_68: undecidable, given the repository's sign reduction.
- Q_112: undecidable, from the published Mishchenko–Treier/Jones system.
- For products: H_0 ∈ P, H_1 decidable, H_4 NP-hard, and undecidability at H_107, H_109 or H_241 under the same three conditions.

**Why it matters.** It gives the first rung of the complexity ladder below the undecidability thresholds of MCT, and it shows the threshold phenomenon is two-sided: the decidable side already contains NP-hard problems at the very first quadric and the very first 4-cell. In topological terms, one relative 4-cell already makes S²-extension NP-hard in the compressed presentation, while dimension-4 extension into S² is known to be undecidable with unboundedly many cells (Čadek–Krčál–Matoušek–Vokřínek–Wagner) and is undecidable from 54/68/112 cells (MCT Thm 5).

**Ingredients.**
- Manders–Adleman 1978: "αx² + βy = γ has a solution in nonnegative integers" is NP-complete, with α, β, γ in binary. Published. The repository's own self-contained variant is OperationThreshold Thm 3.
- MCT Lemma 0.5(a): u ≥ 0 ⇔ u = a² + b² + c² + c, by Gauss–Legendre.
- MCT Theorem 5 (C_c ≡_m Q_c), Q_1-to-C_1 direction only. QUOTED from the repository: LocalExtensionUniversality §3.
- Siegel and Grunewald–Segal for decidability of Q_1. QUOTED.

**Proof of the new step.**
- (a), (b). Given an MA instance (α, β, γ) with α, β > 0, output
  F = αx² + β(s_1² + s_2² + s_3² + s_3) − γ.
  - If (x, y) ∈ N² solves αx² + βy = γ, write y = s_1² + s_2² + s_3² + s_3 (Lemma 0.5(a)). This gives an integer zero of F.
  - Conversely, an integer zero gives y := s_1² + s_2² + s_3² + s_3 ≥ 0, and (|x|, y) solves the MA instance, because x enters only through x².
  - The reduction is linear-time, so Q_1 is NP-hard.
  - The quadratic part αx² + β(s_1² + s_2² + s_3²) is positive definite. Every zero then satisfies |x| ≤ √(γ/α) and |s_i| ≤ √(γ/β) + 1, so a zero, if one exists, has polynomial bit size and serves as an NP certificate. That proves (b).
  - Decidability of Q_1 in general is Siegel / Grunewald–Segal.
- (c). F = 0 is linear in the four products [x·x], [s_1·s_1], [s_2·s_2] and [s_3·(s_3+1)], so the instance is an H_4 instance.
- (d). The Q_1 ≤ C_1 construction attaches one 4-cell to ∨_{i=0}^{4} S²_i along Σ_i S_ii η_i + Σ_{i<k} S_ik [ι_i, ι_k], where S is the symmetric matrix of the homogenised 2F. In the coefficient presentation this is linear in the bit size. Decidability of C_1 follows from C_1 ≤ Q_1 (MCT Thm 5) and Siegel. ∎

**Caveat (d).** If the pair must be given as a simplicial complex, an attaching class with coefficient γ needs a size that is polynomial in γ (or extra 4-cells to compress it). The unary version of MA is in P, since |x| ≤ √γ, so NP-hardness in the simplicial model is not established.

**Status.**
- (a)–(c): PROVED-informal, given Manders–Adleman (published).
- (d): PROVED-informal in the coefficient model, given MCT Thm 5 (unaudited repository).

**Prior art.**
- (a)/(b) are very likely folklore consequences of MA. Garey–Johnson list MA; positive definite quadratic representation problems are known to be NP-hard in related forms (e.g. "representation by a positive definite form" is NP-hard). I would not claim (a)/(b) as new.
- The reading in the thresholds language (H_4 NP-hard, C_1 NP-hard while decidable) is not in MCT, ShortIntegerProgramRoots or LocalExtensionUniversality (grep for "NP-hard" and "Manders" in MCT: none).

**Corollary (sharp gap).** Q_2 = C_2 is NP-hard and contains the residual cubic-surface problem (★) of MCT Thm 4(d). Its decidability is open. If τ_+ (the product cost of positivity) were 2, the same reduction would give H_3 NP-hard.

---

## Theorem B (fixed-threshold tensor rank over Z with an explicit, exact threshold; fixed-pattern rank-3 completion)

**Statement.** Let F = {f_1, …, f_t} ⊂ Z[x][z_1, …, z_n] be a universal polynomial system in which the input x ∈ N enters only through coefficients. Write F_x for its specialisation. Let g(F) := |Γ(F)| be the size of Shitov's set of signed partial monomials and partial sums, computed with x an indeterminate. Then there are explicit integers N_1 = |H| = 6g² − 12g + 8 and r_0 = κ* + 3 ≤ N_1² + 3, both computable from F, such that:
- (i) **(fixed pattern)** there is one pattern Ω ⊂ [N_1]² for which "does an integer partial matrix with blank pattern Ω admit a rank-3 completion over Z" is undecidable;
- (ii) **(fixed threshold, fixed cube)** "R_Z(T) ≤ r_0" (equivalently "R_Z(T) = r_0") is undecidable for T ∈ Z^{r_0 × r_0 × r_0}.

Moreover g(F) ≤ 3 + 2n + 8σ(F), where σ is the total number of monomial occurrences.

Numerically, for Sun's system (S) (MCT §1.1) with its 19 positivity rows, n ≤ 110 and σ ≤ 268. Hence:
- g ≤ 2367;
- N_1 ≤ 3.4·10^7;
- **r_0 ≤ 1.2·10^15**.

This is CONDITIONAL on Sun 2609.01594. With the published system (J) the same formula applies. Its σ was not counted (the Mishchenko–Treier equations are not on disk); n ≤ 116 with the 18-sign reduction, and any σ ≤ 2000 gives r_0 < 2·10^18.

**Why it matters.** UncomputableMultiplicationCounts Theorem 1 gave only "some r_0 ≤ R_max", by pigeonhole over finitely many thresholds. Its R_max came from a single 9-variable universal polynomial and was astronomically large, and the threshold itself was not identified. Here the threshold is a specific integer, computable by a finite symbolic computation, and below 10^15 (conditional) / 10^18 (published system, pending one count). Statement (i) is the cleanest fixed-size form of Shitov's matrix-completion theorem: one fixed blank pattern, rank 3, over Z.

**Ingredients.**
- Shitov 1611.01559: Def. 10, Lemma 11, Cor. 12, Lemmas 14–16. Read in source.
- MCT §1.1–1.2: the system (S) and its sign reduction Lemma 1.1.
- UncomputableMultiplicationCounts Lemma 1.1(a): padding.

**Proof of the new step.**
1. *Genericity.* Treat x as an indeterminate and build Γ(F), H and the matrix B(F) of Shitov's Def. 10 over Z[x][z].
   - For each pair of elements of Γ, "they coincide after x ↦ a" is a polynomial identity in a. It holds for every a or for finitely many a.
   - Likewise for each pair (u, v) ∈ H²: "φ(u, v) is constant in z after x ↦ a" and "φ(u, v) = f_i after x ↦ a" hold for all a or for finitely many.
   - So outside a finite set E ⊂ N, Γ(F_a), H(F_a) and the blank pattern of B(F_a) are the generic ones. Only the non-blank entries vary with a (they are constants depending polynomially on a).
   - Hence κ_a = κ*, the generic blank count, for a ∉ E.
2. *Undecidability at one threshold.* By Shitov Lemmas 14–16 (S = R = Z, an integral domain), R_Z(T(B(F_a))) ≥ κ_a + 3 always, with equality iff B(F_a) has a rank-3 completion over Z. By Cor. 12 that happens iff F_a has an integer zero, i.e. iff a ∈ W, a fixed c.e.-complete set. W \ E is still undecidable, so both (i), with Ω the generic pattern, and the fixed-format version of (ii) at threshold κ* + 3 are undecidable.
3. *Cube.* T(B(F_a)) has format H × H × (1 + κ*). The pairs u = (1, γ, δ), v = (1, γ', δ') with γ, γ', δ, δ' ∈ Γ give at least ~g⁴ blanks, so κ* ≥ |H| once g ≥ 10. All sides are therefore ≤ r_0 = κ* + 3, and zero padding (UMC Lemma 1.1(a)) gives the r_0-cube.
4. *Counts.*
   - Γ(λ z_i z_j) adds at most 6 new elements and each partial sum at most 2, so g ≤ 3 + 2n + 8σ.
   - H consists of the triples with some coordinate ±1, so |H| = g³ − (g − 2)³.
   - For (S): introduce b, Q, e, C, W, g as variables with linear defining rows. A row-by-row monomial count of (8.10)–(8.25) gives 154 monomial occurrences (22 in the six definitions plus 132 in the rows; tally in LOG notes), plus 19 positivity rows u − 1 − a² − b² − c² − c with 6 each, so σ = 268.
   - n ≤ 47 + 6 + 57 = 110, and g ≤ 2367.
   - κ* ≤ |H|² ≤ (3.36·10^7)² ≈ 1.13·10^15. ∎

**Status.**
- PROVED-informal given Shitov (published) and the system (S): CONDITIONAL on Sun 2609.01594, with MCT Lemma 1.1 for the sign reduction.
- The formula version is unconditional for any published universal system. The numerical value for (J) is OPEN pending σ_J.
- The upper bound r_0 ≤ 1.2·10^15 is an upper bound on the exact threshold; I did not compute κ* itself.

**Prior art.**
- Shitov gives undecidability with an input-dependent format and threshold.
- UMC Thm 1 gives existence of an unidentified fixed r_0.
- No fixed-pattern rank-3 completion statement was found (UMC; TuringMachinesInFixedTensors/StandardTensorProblems).

---

## Theorem C (order and four-square rows priced exactly at three left unknowns)

**Statement.** BLIN_3 plus m rows of the form x_0(l·y − g·w_0) = s_1² + s_2² + s_3² + s_4² (l, g constant; s_j right unknowns) is undecidable for:
- **m = 32**: unconditional, from the published 9-unknown theorem over N (Matiyasevich 1975 / Jones 1982);
- m = 29: CONDITIONAL on Sun 2609.01594 (8 unknowns over N);
- m = 17: CONDITIONAL on Sun–Xie 2612.00568 (4 unknowns over N).

The same numbers count constant-coefficient inequalities in BLIN_3^{ord}. In general m ≤ 3ν + 5 from any representation over N with ν unknowns.

**Why it matters.** BilinearFourLeftUnknowns H.4 proved BLIN_3 + O(1) rows undecidable with m "about 3n + 2", n unspecified. This pins the exchange rate in the unconditional world: 32 four-square rows at r = 3 do the work that otherwise needs r = 12 left unknowns (Sun 2021: 11 integer unknowns ⇒ BLIN_12). Each four-square row is worth at most one left unknown (FewLeftUnknownsThreeToFive IV), so rows are unconditionally a cheaper currency than left unknowns only at a rate of about 32 rows for 9 unknowns.

**Ingredients.**
- MR 1974, Theorem 1 and its proof, (17)–(19), F5, F6. Read in source.
- BilinearFourLeftUnknowns H.4 construction (unaudited).

**Proof of the new step (the count).**
- MR start from a representation (3) with ν unknowns over N. Formula (17) has the atoms F2 (one), F3 (one), F4 (ν − 1) and F5 (one), so there are ν + 2 interval atoms P < D·d < Q. Each atom is two strict inequalities Dd − P − 1 ≥ 0 and Q − 1 − Dd ≥ 0: 2ν + 4 rows.
- Sign rows for b, c ≥ 0: 2.
- Sign rows for the d's:
  - F2: MR derive z ≥ V(K)(1 + aK + b) from F2 itself, so d = z − V(…) ≥ 0 is automatic.
  - F3 (18): K^{…}d > b − 1 ≥ −1 with K ≥ 1 forces d ≥ 0.
  - F5: if b ≥ 1 then bd > b − 1 forces d ≥ 1; if b = 0 the atom holds for any d.
  - F4: d ≥ 0 is kept as a row (ν − 1 rows). It may well be automatic, but I did not verify the exponents.
- In H.4(ii) the row w_0 ≥ 1 is unnecessary: the global flip (x, y) ↦ (−x, −y) preserves every four-square row.
- Total: 2ν + 4 + 2 + ν − 1 = 3ν + 5. For ν = 9, 8, 4 this is 32, 29, 17. ∎

**Status.** PROVED-informal (a count on a published theorem plus the unaudited H.4 encoding). Modest.

**What MR does not give (question 1, answered negatively).**
- In H_n, an MR atom costs 1 product (D·d) plus 2 × 3 for the two strict inequalities, i.e. 7.
- In Q_k it costs 1 quadric when Q > P holds automatically (then (Dd − P − 1)(Q − 1 − Dd) = a² + b² + c² + c is equivalent), else 2.
- But P_ν, D_ν, Q_ν and V(K) must be evaluated from (b, c). V(K) = Σ_l c_l K^{μ − N(l)} has one term per monomial of the base equation R, with distinct exponents. Any universal R has at least hundreds of monomials (≥ σ² for R = Σ f_i² built from (S)), and the huge fixed exponents cost about log₂ μ products each by addition chains.
- So no MR-based count approaches 107/54. KILLED as a route.
- The best unconditional table therefore stays at **H: 241** (published (J)) / **109** (with the repository's 18-sign reduction), and **Q = C (4-cells): 112 / 68**.
- CP² top cells: ≤ 68 unconditionally, since cubic systems contain quadratic ones; the substitution trick of MCT Thm 6 was not run on (J).

---

## Theorem D (two-sided exchange-rate table; the left-unknown spectrum of one fixed map)

**Observation D.0 (PROVED, trivial but unifying).** For the multiplication map μ: Z × Z → Z, the Manin-7.2 system problem with r left unknowns, Σ_{i,j} a^{(q)}_{ij} μ(u_i, v_j) = c_q, is literally BLIN_r, with a^{(q)}_{ij} = (A_i)_{qj}.

For any fixed B: Z^m × Z^n → Z^p of left rank m (after quotienting radicals), the system problem SYS_B(ℓ) with ℓ left vector unknowns is a BLIN_{ℓm} instance, since B(u_i, v_j) = Σ_k u_{ik} B(e_k, v_j) is bilinear in the ℓm scalars u_{ik} and the coordinates of the v_j. Hence:
- SYS_B(1) ∈ P when m = 1;
- SYS_B(ℓ) is decidable whenever ℓm ≤ 2 (BLIN_2 decidable, ManinThresholdCompanions/FewLeftUnknowns Thm A);
- Manin 7.2 (undecidable for every B) is necessarily a statement about unboundedly many left vector unknowns (its frame normalisation alone uses m of them).

**Table (statement of Theorem D).** For the fixed map μ, the ladder in r reads:

| r | plain | + constant-coefficient order / four-square rows |
|---|---|---|
| 1 | P (Hermite normal form) | — |
| 2 | decidable; NP-hard; NP-complete on the Pell-pinned fragment (ThreeToFive IV) | OPEN (BLIN_2^{ord}) |
| 3 | decidable ⇒ sums of three cubes decidable (ThreeToFive III); main stratum Hasse principle; degree ≤ 2 decidable (ThreeLeftUnknowns) | **undecidable, unconditional, with 32 rows** (Thm C) |
| 4 | between HTP_Z(3) and LinHTP_Z(4); undecidable under Sun's Conj. 1.1 | — |
| 5 | NP-hard; + 1 row undecidable CONDITIONAL on Sun–Xie | — |
| ≥ 6 | undecidable CONDITIONAL on Sun–Xie | — |
| ≥ 10 | undecidable CONDITIONAL on Sun 2609 | — |
| ≥ 12 | undecidable, unconditional (Sun 2021, 11 unknowns) | — |

The decidable side is uniform in r: the Hasse principle on the main stratum holds for all r (BilinearFourLeftUnknowns S.1), so every undecidability encoding needs a polynomial equation, a non-proportional denominator, or a quadric with W ≠ ∅.

Product / quadric / 4-cell ladder (Thm A + MCT): Q_1 = C_1 NP-hard and decidable; Q_2 NP-hard, open; Q_68 undecidable (repository signs), Q_112 (published), Q_54 (cond.). H: 0 in P, 1 decidable, 4 NP-hard, 109/241 undecidable (107 cond.).

Fixed-tensor side (TuringMachinesInFixedTensors M-D, T6): on one fixed concise B_U over Z,
- rook distance ≤ k with k fixed: in P, since at most |𝒢|^k label sequences are each checked in polynomial time;
- k in unary: NP-complete;
- k in binary: NEXP-complete;
- connectivity: c.e.-complete;
- {u : d ≤ |u|^b}: an NTIME hierarchy.

**Status.** Assembly. D.0 and the table entries from Thms A and C are new; the rest is quoted with the stated conditions.

**Killed (question 2, "one B for everything").**
- The direct sum μ ⊕ B_U fails: ((0, u), (1, 0)) is always a zero pair, so the rook distance collapses to 2.
- No P-hardness at any rook level was found: distances on marks are ≥ c(T + |u|), so logarithmic bounds are trivial.
- A genuine single-B spectrum including P-completeness is OPEN.

---

## Three most valuable open combined targets

1. **Decidability of Q_2 = C_2 (two quadrics / two 4-cells).** It is NP-hard (Thm A). The missing lemma is a decision procedure (or undecidability) for the cubic surface (★) PQT = γT² + δT + uP + vQ + d with congruences (MCT Thm 4(d)). Equivalently: for the log-K3 surface U, either a finite descent or an explicit family of locally solvable unsolvable instances. Settling it fixes the exact 4-cell threshold at the bottom (c* = 2 or c* > 2).
2. **τ_+ = 2 (positivity in two products).** The missing lemma is a two-product Diophantine definition of N over Z, or a proof that none exists. Lemma 0.5(b) excludes one product. τ_+ = 2 gives H_88 undecidable (cond.), H_91 = 55 + 2·18 from (J) with the repository's signs, and H_3 NP-hard.
3. **BLIN_4 from MR.** The missing lemma is: one extra left unknown certifies all ν + 2 interval atoms of an MR representation (BilinearFourLeftUnknowns H.3(v)). Theorem C shows the atoms cost 3ν + 5 four-square rows, so equivalently one left unknown must absorb 32 rows. A weaker but still significant target is BLIN_3 + m rows for m ≤ 5.

(Also open: σ_J, which gives an unconditional numeric r_0 in Thm B; and the exact κ*.)

---

## Ranking and honest assessment

1. **Theorem B (explicit exact fixed threshold, fixed-pattern rank-3 completion).** The most significant outside the project: it turns "some astronomically large fixed r_0" into a concrete threshold ≤ 1.2·10^15 (conditional on Sun's preprint) and an unconditional explicit formula. The genericity argument (step 1) is simple and I believe it is solid; it rests on Shitov's published theorem. The numeric bound is a hand count, an upper bound only, and inherits the unaudited sign reduction of MCT Lemma 1.1 and the correctness of (S).
2. **Theorem A (Q_1 / H_4 / C_1 NP-hard while decidable).** Solid, since it is a few lines from Manders–Adleman, but the Q_1 part is almost certainly folklore. What is worth recording is the thresholds reading: the very first quadric or 4-cell is NP-hard, so the ladder is NP-hard → open → undecidable over 1 → 2 → 54/68/112. (d) holds only in the coefficient presentation.
3. **Theorem C (32 rows unconditional at r = 3).** Bears weight as a careful count on MR. It depends on the unaudited H.4 encoding, and one F4 sign point is left as a row rather than proved automatic. Modest improvement.
4. **Theorem D / D.0.** Mostly assembly. D.0 (BLIN_r = the left-unknown spectrum of μ; SYS_B(ℓ) ⊂ BLIN_{ℓm}) is easy but clarifies that the BLIN ladder is the fine structure of Manin 7.2 for the simplest map. Its weight is organisational, not a new theorem.

Target (1) is answered negatively: MR does not beat 107/54, and the best unconditional numbers remain 241/112 (109/68 with the repository's sign reduction). Target (2) is not achieved in the strong form (no P-complete level; the direct-sum construction fails).
