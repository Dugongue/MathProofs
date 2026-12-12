# Proof: Manin's bilinear conjecture holds over every number field

Status: written proof, not independently audited.

## 0. Conventions and inputs

**Raw systems.** Let R be a commutative ring and B: U × V → W an R-bilinear map of finite free R-modules. A *raw system* is a finite list of rows

  Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q,  1 ≤ q ≤ s,

with scalar coefficients a ∈ R, right sides c_q ∈ W, left unknowns u_i ∈ U and right unknowns v_j ∈ V. RAW_R(B) is the set of solvable raw systems. When B is *integral*, that is B: ℤ^m × ℤ^n → ℤ^p extended to R by scalars, the *literal* problem RAW^lit_R(B) is the restriction to integer coefficients and integer right sides. This is Manin's input format (F. Manin, *Rational homotopy type and computability*, arXiv:2007.10632, Conjecture 7.2), read with unknowns in R.

**H10 notation.** HTP_ℤ(C) is the set of finite systems of polynomials with integer coefficients having a common zero in the commutative ring C. HTP(K) allows coefficients in K. For a number field these are many-one equivalent (adjoin a primitive element with its minimal polynomial; any other root in K differs by an automorphism).

**Inputs.**

- **(★)** For every number field M, ℤ is Diophantine in M: there are a finite system f_1, …, f_t ∈ M[X, Y_1, …, Y_c] with x ∈ ℤ ⟺ ∃ y ∈ M^c, f_i(x, y) = 0 for all i (x ∈ M). This is Bhargava–Burungale, arXiv 2612.08971, Theorem B with Corollary 1.4, applied with abc over M, which holds by the theorems of Alpöge et al. (Dec 2026, confirmed).
- F. Manin, arXiv:2007.10632, §§7–8 (the frame normalization of §7 and Lemmas 8.2, 8.5), used only in §3.2.
- The many-one reductions recorded in the repository packages HexagonManinCrossovers (Part I, Theorems 1, 4, 5, 7) and ManinThresholdCompanions/HomogeneousBilinear.md (Theorems 2, 3). Those packages proved the reductions; what they lacked was undecidability of H10 over a general number field. We restate each reduction we use and prove it where it is short.

## 1. Definitions of ℤ with rational witnesses, and ℚ-algebras

**Lemma 1.1 (rational-witness definition).** For every number field M there is a finite system χ_M(x; U) of polynomials with **integer** coefficients in variables x, U_1, …, U_N such that

1. for x ∈ M: x ∈ ℤ ⟺ ∃ U ∈ M^N with χ_M(x, U) = 0;
2. for x ∈ ℤ there is U ∈ ℚ^N with χ_M(x, U) = 0.

*Proof.* Take the system f_i of (★), with coefficients in M. Fix a ℚ-basis ω_1, …, ω_d of M and substitute Y_j = Σ_r ω_r U_{jr}. Expanding every coefficient and every product ω_rω_s in the basis and clearing one common denominator c ∈ ℤ_{>0} gives identities

  c · f_i(X, (Σ_r ω_r U_{jr})_j) = Σ_{r=1}^d ω_r g_{ir}(X, U),  g_{ir} ∈ ℤ[X, U].

Let χ_M be the system of all g_{ir}. (2): for x ∈ ℤ take a witness y ∈ M^c of (★) and let U be its rational basis coordinates. Then each g_{ir}(x, U) is rational, Σ_r ω_r g_{ir}(x, U) = 0, and linear independence of the ω_r over ℚ gives g_{ir}(x, U) = 0. (1, ⇒) is the same argument. (1, ⇐): if (x, U) ∈ M^{1+N} solves χ_M, then y_j = Σ_r ω_r U_{jr} ∈ M solves every f_i (the identity holds in M, no independence over M is needed), so x ∈ ℤ. ∎

This is the first half of Bhargava–Burungale's Proposition 4.3; their second half (clearing denominators so that witnesses are integers) uses a real place, and is not needed for ℚ-algebras. The parameters of (★) are absorbed into the integer coefficients by the basis expansion.

**Theorem 1.2 (ℚ-algebras with a number-field point).** Let C be a commutative ℚ-algebra and π: C → M a unital ring homomorphism to a number field M. Then the computable map

  P(X_1, …, X_n) ↦ Σ_P := { P(X) = 0 } ∪ { χ_M(X_k; U^{(k)}) = 0 : 1 ≤ k ≤ n }

(integer coefficients throughout) is a many-one reduction of HTP_ℤ(ℤ) to HTP_ℤ(C). It depends only on M, not on C or π.

*Proof.* If P(z) = 0 with z ∈ ℤ^n, Lemma 1.1(2) gives rational witnesses U^{(k)} ∈ ℚ^N. Since C contains ℚ·1, (z, U) is a point of C on which every equation, having integer coefficients, holds (the identities hold in ℚ). Conversely, if (X, U) ∈ C is a solution, apply π: (π X_k, π U^{(k)}) ∈ M solves χ_M, so π X_k ∈ ℤ by Lemma 1.1(1), and P(πX) = π P(X) = 0. ∎

**Corollary 1.3.** Every nonzero finite-dimensional commutative algebra C over a number field K has Σ⁰₁-hard HTP_ℤ(C), and Σ⁰₁-complete HTP_ℤ(C) when C is given by a structure-constant table. *Proof.* C has a maximal ideal 𝔪; M = C/𝔪 is a finite extension of K, a number field. Apply Theorem 1.2 to C → M. Membership: enumerate tuples in C. ∎

C may have nilpotents and several residue fields; no section M → C is needed, because integers have rational witnesses and every ℚ-algebra contains ℚ.

## 2. The field form of Manin's Conjecture 7.2

**Theorem 2.1.** Let K be a number field and B: U × V → W a nonzero K-bilinear map of finite-dimensional K-spaces. Then RAW_K(B) is Σ⁰₁-complete.

**Theorem 2.2 (literal form).** Let B: ℤ^m × ℤ^n → ℤ^p be a nonzero integral bilinear map and K a number field. Then RAW^lit_K(B), with integer coefficients, integer right sides and unknowns in K^m, K^n, is Σ⁰₁-complete.

Both are proved by one compiler, §§2.1–2.3, followed by Theorem 1.2. We write the proof for Theorem 2.2 and indicate the changes for Theorem 2.1.

### 2.1 Radicals

Let rad_L ⊆ ℤ^m and rad_R ⊆ ℤ^n be the left and right radicals of B. They are kernels of maps into free abelian groups, hence saturated, so U' = ℤ^m/rad_L and V' = ℤ^n/rad_R are free and nonzero (B ≠ 0). B descends to β: U' × V' → ℤ^p with zero radicals, and this persists after ⊗K because K is flat over ℤ. Fix bases e_1, …, e_a of U' and f_1, …, f_b of V' and lift them to integer vectors ẽ_i, f̃_j. For u ∈ K^m and v ∈ K^n we have B(u, v) = β(ū, v̄), so any row written with β and K-unknowns is a row written with B; solutions upstairs project, solutions downstairs lift by choosing preimages. All rows below are written with B and integer data.

### 2.2 Frames

Introduce frame unknowns a_1, …, a_a ∈ K^m and b_1, …, b_b ∈ K^n and the rows

  B(a_i, b_j) = β(e_i, f_j) ∈ ℤ^p  (all i, j).

Define A ∈ End_K(U'_K) by A e_i = ā_i and D ∈ End_K(V'_K) by D f_j = b̄_j. Bilinearity gives β(Au, Dv) = β(u, v) for all u, v. If Au = 0 then β(u, v) = β(Au, Dv) = 0 for all v, so u = 0 by the zero left radical; thus A is injective, hence invertible, and likewise D. The pair (A^{-1}, D^{-1}) preserves β, so applying A^{-1} to every left unknown and D^{-1} to every right unknown preserves every row term by term and moves the frames to (e, f). We may therefore assume ā_i = e_i and b̄_j = f_j. Consequently a fixed vector Σ_i λ_i e_i inside a pairing may be written as Σ_i λ_i a_i, which is coefficient-only syntax; for λ ∈ ℤ the coefficients are integers. Over a field no unimodularity argument is needed.

### 2.3 Centre variables and gates

Let 𝒜_ℤ = {(L, R) ∈ End_ℤ(U') × End_ℤ(V')^op : β(Lu, v) = β(u, Rv) ∀u, v}, the integral adjoint ring, and C_ℤ its centre. Both are computable by integer linear algebra, and both coordinate projections of 𝒜_ℤ are injective by the zero radicals. Since 𝒜 and its centre are cut out by rational linear equations, 𝒜_K = 𝒜_ℤ ⊗ K and C_K := Z(𝒜_K) = C_ℤ ⊗ K, a nonzero (it contains 1) commutative finite-dimensional K-algebra.

For a ring variable X introduce left unknowns x^X_i ∈ K^m and right unknowns y^X_j ∈ K^n with the rows

  B(x^X_i, b_j) − B(a_i, y^X_j) = 0,

and, for each element E = (L_E, R_E) of a fixed ℤ-basis of 𝒜_ℤ,

  B(x^X_i, R_E f_j) − B(L_E e_i, y^X_j) = 0,

where R_E f_j and L_E e_i are integer combinations of frame unknowns. With L_X e_i = x̄^X_i and R_X f_j = ȳ^X_j the first rows say (L_X, R_X) ∈ 𝒜_K. The second rows read β(L_E L_X e_i, f_j) = β(L_X L_E e_i, f_j), so the zero left radical gives L_E L_X = L_X L_E; the ℤ-basis of 𝒜_ℤ spans 𝒜_K over K, and the left projection is injective, so X ∈ C_K. Gates, for all i, j:

| Gate | Rows |
| --- | --- |
| X + Y = Z | B(x^X_i + x^Y_i − x^Z_i, b_j) = 0 |
| X · Y = Z | B(x^Y_i, y^X_j) − B(x^Z_i, b_j) = 0 |
| X = n, n ∈ ℤ | B(x^X_i, b_j) − n B(a_i, b_j) = 0 |

In the product row the left side is β(L_Y e_i, R_X f_j) = β(L_X L_Y e_i, f_j). Every gate forces equality of left components, hence of adjoint pairs. A solution in C_K of a polynomial system with integer coefficients, written as gates, gives a raw solution with standard frames; conversely normalise the frames of a raw solution and read the centre elements. All coefficients are integers and all right sides lie in ℤ^p. Hence

  HTP_ℤ(C_K) ≤_m RAW^lit_K(B).

### 2.4 Conclusion

By Corollary 1.3, HTP_ℤ(C_K) is Σ⁰₁-hard; compose. RAW^lit_K(B) is c.e. (enumerate K-tuples, test exactly). This proves Theorem 2.2.

*Changes for Theorem 2.1.* For a K-bilinear B the radicals are K-subspaces, the adjoint algebra 𝒜 and centre C are taken over K, the basis E runs over a K-basis of 𝒜, and L_E e_i, R_E f_j are K-combinations of frame unknowns, so coefficients lie in K and right sides in W. The remainder is identical, with C a nonzero finite-dimensional commutative K-algebra and Corollary 1.3 applied to it. ∎

**Remark 2.5 (what was already known).** HexagonManinCrossovers, Part I, Theorem 1 proved HTP(M) ≤_m RAW_K(B) for every residue field M of C, and Corollary 2 there proved: the field form holds for every nonzero B over ℚ ⟺ H10(M) is undecidable for every number field M. The right side is now (★). ManinBilinearBaseRingTable recorded the ℚ and number-field rows as "undecidable if H10 is undecidable over some residue field", with the general implication as a sketch. Theorem 2.2 settles both rows for every nonzero B, already in the literal reading, and its proof (Theorem 1.2) avoids the residue-field lifting step altogether.

## 3. Consequences

### 3.1 The master theorem over number fields

**Theorem 3.1.** Let K be a number field and let R be K or a ring of S-integers O_{K,S} with S finite (S = ∅ gives O_K). For a fixed integral bilinear map B, the problem RAW_R(B) is decidable if B = 0 and Σ⁰₁-complete otherwise. For R = K this holds already in the literal reading, and also for every fixed K-bilinear B.

*Proof.* R = K: Theorems 2.1 and 2.2. R = O_{K,S}, S finite: this is the finite-image dichotomy for finitely generated rings recorded in ManinBilinearBaseRingTable (row O_K, O_{K,S}), resting on Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman; for arbitrary S see the companion package ManinConjectureHoldsOverEveryRingOfSIntegers. B = 0: every row reads 0 = c_q. ∎

So over every number field the decidable side of Manin's dichotomy is empty: the only fixed bilinear map with decidable problem is zero, over the field and over its rings of S-integers alike. Contrast: over ℝ the problem is ∃ℝ-complete iff the centre has a real place, over ℂ and ℚ̄ it is decidable (HexagonManinCrossovers, Part IV X3; ManinBilinearBaseRingTable).

### 3.2 The rational-target extension problem

Let Y be a simply connected finite simplicial complex, ι: Y → Y_(0) its rationalisation, and REXT(Y) the problem: given a finite simplicial pair (X, A) and a simplicial map f: A → Y, does ι∘f extend to a map X → Y_(0)?

**Theorem 3.2.** If Y is not a rational H-space, REXT(Y) is Σ⁰₁-hard, already on pairs with cd(X, A) = d + 1, where d is the least degree of a nonzero differential in the minimal model of Y. If Y is a rational H-space, REXT(Y) is decidable.

*Proof.* HexagonManinCrossovers, Part I, Theorem 4 gives RAW_ℚ(B_{Y,ℚ}) ≤_m REXT(Y) on such pairs, where B_{Y,ℚ} is the rationalisation of the nonzero integral pairing B_Y of Manin's Theorem 8.1. We recall the construction: A is a wedge of spheres carrying the fixed higher Whitehead product data and the right sides; X attaches variable spheres through mapping cylinders of degrees ℓ_1, ℓ_2, fat wedges, and one (d+1)-cell per row. Over Y_(0) the degrees ℓ_1, ℓ_2 act invertibly, so the variable spheres take arbitrary classes in π_*(Y) ⊗ ℚ; the fat wedges always extend because Y_(0) is an H-space through degree d − 1 (Manin's Lemma 8.2); and by the Andrews–Arkowitz formula (Manin's Lemma 8.5) the last cells extend iff τ c_q = Σ a^{(q)}_{ij} B_{Y,ℚ}(α_i, β_j) in π_d(Y) ⊗ ℚ, with a fixed τ ≠ 0 that is absorbed by rescaling. The data are integral, so the source problem is RAW^lit_ℚ(B_Y), which is Σ⁰₁-hard by Theorem 2.2. For a rational H-space, Y_(0) is a product of rational Eilenberg–MacLane spaces and extension is the linear condition that each pulled-back fundamental class lies in the image of H^n(X; ℚ) → H^n(A; ℚ). ∎

Before (★) this dichotomy was conditional for every Y except those whose Manin centre has ℚ (or, via Bhargava–Burungale 2612.08971, a totally real field) as a residue field. Targets whose pairing centre has only imaginary quadratic residue fields (Manin's Remark 7.11 type, ℤ[i]-centred) are now covered. The integral and rational extension problems now have the same dichotomy, with the same threshold dimension d + 1.

### 3.3 Homogeneous bilinear systems

For B integral, HB(B) asks for a solution of a homogeneous raw system with prescribed nonzero unknowns, and PB(B) for a solution with nonzero left and right tuples (ManinThresholdCompanions/HomogeneousBilinear.md §1).

**Theorem 3.3.** (a) For every number field K, HB(B_K) and PB(B_K) are Σ⁰₁-complete, where B_K is multiplication on O_K read as an integral map. (b) For every order 𝒪 in a finite-dimensional division algebra D over ℚ, with arbitrary centre F, HB(B_𝒪) is Σ⁰₁-complete, already for rows with at most three terms, coefficients ±1 and two designated unknowns.

*Proof.* HomogeneousBilinear.md Theorem 2 gives HB(B_K) ≡_m HTP_ℤ(K) and HTP_ℤ(F) ≤_m HB(B_𝒪) ≤_m HTP(ℚ) with the three-term normal form; Theorem 3 there gives PB(B_K) ≡_m HTP_ℤ(K) for every K (for totally imaginary K by Poonen, JEMS 2009, as cited there). HTP_ℤ(F) is Σ⁰₁-hard by Corollary 1.3 with C = F. Upper bounds: c.e. ∎

This discharges the hypothesis (H_K) of HomogeneousBilinear.md for every number field, and HexagonManinCrossovers Theorem 5 for non-totally-real centres.

### 3.4 Rational lines on smooth hypersurfaces

**Theorem 3.4.** For every number field K, LINE(K) (given a smooth projective hypersurface H ⊂ P^N_K and a point p_0 ∈ H(K), does H contain a line defined over K?) is Σ⁰₁-complete.

*Proof.* HexagonManinCrossovers, Part I, Theorem 7 gives LINE(K) ≡_m HTP(K) for every number field K, uniformly in the input (for totally imaginary K through Poonen 2009, as cited there). HTP(K) is Σ⁰₁-complete by (★). ∎

### 3.5 Fields of finite type

**Theorem 3.5.** Let F be a finitely generated field of characteristic 0 and B a nonzero F-bilinear map of finite-dimensional F-spaces. Then RAW_F(B) is undecidable.

*Proof.* HexagonManinCrossovers, Part I, Theorem 1(a) is stated for number fields but its proof (radicals, frames, centre, and the residue lift f̃(X) = Σ_l Z_l g_l with generators g_l of a maximal ideal 𝔪 of the centre C) uses only that the base is a field and C is finite-dimensional; it gives HTP(M) ≤_m RAW_F(B) for the residue field M = C/𝔪, a finite extension of F. If F has transcendence degree 0, M is a number field and (★) applies. Otherwise M is the function field of a variety of positive dimension over a number field (its field of constants), and HTP(M) is undecidable by K. Eisenträger, *Hilbert's tenth problem for function fields of varieties over number fields and p-adic fields*, J. Algebra 310 (2007). ∎

Only undecidability is claimed in positive transcendence degree; Σ⁰₁-completeness there would need the many-one form of the cited reduction, which we did not re-check.

### 3.6 What does not follow

1. **Uniformity in the target.** For each fixed B, and each fixed Y in §3.2, a many-one reduction exists. A compiler that computes it from (K, B) or from Y would need the map M ↦ χ_M to be computable on residue fields. Bhargava–Burungale (2612.08971, Remark 4.4) show that no single formula works even for all totally real fields, and their height constants are not effective as stated. Whether M ↦ χ_M is computable is open. The integral compiler (UniformTargetCompiler, UniformTargetCompilerNumberFields) is uniform because its arithmetic stage uses certifiable rank data; the rational one has no such certificate yet.
2. **Infinite algebraic extensions.** For ℚ^ab, ℚ^tr and ℚ^sol nothing changes. Over ℚ̄ and over real closed fields the bilinear problem is decidable for every B.
3. **Literal form over rings.** Theorem 1.2 needs C ⊇ ℚ. Rings of S-integers with S infinite need integer witnesses; that is the companion package.

## 4. Earlier entries this changes

| Earlier package | Entry | Before | Now |
|---|---|---|---|
| ManinBilinearBaseRingTable | ℚ row | undecidable for p = 1, rank-one slices, B_{O_K} with K totally real; general B iff H10 over residue fields (sketch) | Σ⁰₁-complete for every B ≠ 0, literal reading included (Theorem 2.2) |
| ManinBilinearBaseRingTable | number field K row | as for ℚ | same (Theorems 2.1, 2.2) |
| ManinBilinearBaseRingTable | open question 2 (field compiler) | sketch | proved (§2, Theorem 1.2) |
| HexagonManinCrossovers I | Corollary 3, Theorem 4 consequences | conditional on residue fields | unconditional for every B, every Y (Theorems 2.1, 3.2) |
| HexagonManinCrossovers I | Theorem 5 | totally real centres, via an unrefereed source | every number-field centre (Theorem 3.3) |
| HexagonManinCrossovers I | Theorem 7 | Σ⁰₁-complete for totally real K, ℚ | every K (Theorem 3.4) |
| ManinThresholdCompanions | HomogeneousBilinear (H_K) | open hypothesis | holds for every K (Theorem 3.3) |

## References

- F. Manin, *Rational homotopy type and computability*, arXiv:2007.10632, Conjecture 7.2, §7, Theorem 8.1, Lemmas 8.2, 8.5.
- M. Bhargava, A. Burungale, arXiv:2611.16130; arXiv:2612.08971, Theorem B, Corollary 1.4, Proposition 4.3, Remark 4.4.
- L. Alpöge et al., the 41 statements (Dec 2026, confirmed), in particular abc over every number field.
- P. Koymans, C. Pagano, arXiv:2412.01768; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (rings of integers).
- B. Poonen, *Existence of rational points on smooth projective varieties*, J. Eur. Math. Soc. 11 (2009).
- K. Eisenträger, J. Algebra 310 (2007).
- Repository packages: BilinearDiophantineUndecidability, HexagonManinCrossovers, ManinBilinearBaseRingTable, ManinThresholdCompanions, UniformTargetCompilerNumberFields.
