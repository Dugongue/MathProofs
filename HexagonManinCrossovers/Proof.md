# Part I. Diophantine equations, number fields and logic

Conventions. For a field or ring R and a fixed R-bilinear map B: U × V → W of finite free R-modules, a *raw system* is a finite list of rows Σ_{i,j} a^{(q)}_{ij} B(u_i, v_j) = c_q with scalar coefficients a ∈ R, right sides c_q ∈ W, unknowns u_i ∈ U, v_j ∈ V. RAW_R(B) is the set of solvable raw systems. Manin's Conjecture 7.2, now a theorem (BilinearDiophantineUndecidability/PROOF.md §1), is RAW_Z(B) undecidable for every nonzero integral B. HTP(L) means polynomial systems with coefficients in L, solutions in L; for number fields this is ≡_m the integer-coefficient version (adjoin θ with its minimal polynomial; HomogeneousBilinear.md §1). (BB) is the claim of Bhargava–Burungale (arXiv 2611.16130) that Z is Diophantine in Q.

Hexagon inputs used in this file (AI-generated deposits, unrefereed):
- [Ryan] Hexagon 2612.00096, J. Ryan (mixed authorship), *Diophantine Definition of the Integers in Every Fixed Totally Real Number Field*, Thm 1.1: for every totally real K there is D_K ∈ Z[X, Y_1..Y_r] with x ∈ Z ⟺ ∃ y ∈ K^r D_K(x,y)=0 (x ∈ K).
- [Jaswal] Hexagon 2611.01058, M. Jaswal (no human author claimed), Thm 1.1 + Remark 1.5: under (I1)–(I3), Z is Diophantine in K with 25 unknowns; (I1)–(I3) hold for K = Q (first index curve), so Z is Diophantine in Q with 25 unknowns; also for every layer of the cyclotomic Z_2-extension (Thm 1.3).
- [Sun–Xie] Hexagon 2612.00568, Z.-W. Sun and J. Xie (human sponsor Zhi-Wei Sun, "humanUnderstanding: all"), Thm 1.1 / Prop 9.3: every c.e. A ⊆ N has a ∈ A ⟺ ∃ (w,x,y) ∈ Z^3, z ∈ N with P_A(a,w,x,y,z)=0, and ⟺ ∃ five integers with Q_A = 0.

---

## §1. The field form of Manin's theorem, and the rational extension problem

### Theorem 1 (field form)

Let K be a number field, B: U × V → W a nonzero K-bilinear map of finite-dimensional K-spaces. Let U', V' be the quotients by the left and right radicals, β the induced map, 𝒜 = {(L,R) ∈ End(U') × End(V')^op : β(Lu,v) = β(u,Rv)} the adjoint algebra and C = Z(𝒜) its centre, a finite-dimensional commutative K-algebra containing K·1. Then:

(a) For every maximal ideal 𝔪 of C, with residue field L = C/𝔪 (a finite extension of K): HTP(L) ≤_m RAW_K(B).
(b) RAW_K(B) ≤_m HTP(K).
(c) For a finite extension L/K and B_L: L × L → L the multiplication, read as a K-bilinear map: C(B_L) = L and RAW_K(B_L) ≡_m HTP(L).

**Corollary 2 (exchange rate).** The following are equivalent: (i) RAW_Q(B) is undecidable for every nonzero Q-bilinear B (the field form of Manin's Conjecture 7.2); (ii) HTP(L) is undecidable for every number field L.

**Corollary 3.** If Z is Diophantine in some residue field L of C(B), then RAW_K(B) is Σ⁰₁-complete. In particular:
- under (BB), whenever Q is a residue field of C(B) for a Q-bilinear B (e.g. every nondegenerate scalar form, whose centre is Q, and B = I_1);
- conditional on [Ryan], whenever some residue field of C(B) is totally real;
- conditional on [Jaswal], whenever some residue field is one of Jaswal's fields (Q, the layers of the cyclotomic Z_2-extension, the fields of his Thm 1.2);
- under abc over L (repository theorem [WeightedDegreesAndDecision/ConditionalNumberFields.md](../WeightedDegreesAndDecision/ConditionalNumberFields.md)), always.

**Proof of (a).** *Radicals.* B factors through U' × V'. A raw system for β lifts to one for B with the same rows (fixed vectors lifted arbitrarily); solutions project, and solutions downstairs lift by choosing representatives. So work with β, which has zero radicals.

*Frames.* Fix bases e_1..e_m of U', f_1..f_n of V'. Add frame unknowns a_i, b_j and the rows β(a_i,b_j) = β(e_i,f_j) (right side a fixed vector of W). Define A e_i = a_i, D f_j = b_j. Bilinearity gives β(Au, Dv) = β(u,v). If Au = 0 then β(u,v) = β(Au,Dv) = 0 for all v, so u = 0: A is injective, hence invertible (finite dimension); likewise D. The pair (A^{-1}, D^{-1}) preserves β, so applying it to every unknown preserves every row termwise and moves the frames to (e,f). Hence we may assume a_i = e_i, b_j = f_j, and any fixed vector Σλ_i e_i may be written inside a pairing as Σλ_i a_i, which is coefficient-only syntax. (Over a field no unimodularity argument is needed; this is the only simplification relative to the integral proof.)

*Centre variables.* For a ring variable X take left unknowns x^X_i and right unknowns y^X_j with rows β(x^X_i, b_j) − β(a_i, y^X_j) = 0. With L_X e_i = x^X_i, R_X f_j = y^X_j this is (L_X, R_X) ∈ 𝒜. For each element E = (L_E, R_E) of a fixed K-basis of 𝒜 add β(x^X_i, R_E f_j) = β(L_E e_i, y^X_j), where R_E f_j and L_E e_i are fixed combinations of frame vectors. The left side is β(L_X e_i, R_E f_j) = β(L_E L_X e_i, f_j), the right side β(L_E e_i, R_X f_j) = β(L_X L_E e_i, f_j); zero left radical gives L_E L_X = L_X L_E. The left projection 𝒜 → End(U') is injective (L = 0 forces β(u,Rv) = 0 for all u, so Rv lies in the zero right radical). So X ∈ C.

*Gates.* X+Y=Z: β(x^X_i + x^Y_i − x^Z_i, b_j) = 0. XY=Z: β(x^Y_i, y^X_j) = β(x^Z_i, b_j); the left side is β(L_Y e_i, R_X f_j) = β(L_X L_Y e_i, f_j), so L_Z = L_X L_Y. Constant X = κ ∈ C: β(x^X_i, b_j) = β(L_κ e_i, f_j). A solution of a polynomial system over C gives a raw solution with standard frames; conversely, normalise the frames and read the centre elements. So HTP(C) (with constants from C) ≤_m RAW_K(B).

*Residue field.* 𝔪 is a finitely generated ideal, 𝔪 = (g_1..g_k). Replace each equation f(X) = 0 over L by f̃(X) = Σ_l Z_l g_l over C, with f̃ a lift of f and fresh Z_l. A solution over C maps to one over L; a solution over L lifts because C → L is onto. All data (bases, 𝔪, lifts, generators) are fixed finite data for the fixed B, so the composite is a many-one reduction. ∎(a)

*(b)* Write unknowns in coordinates: a raw system becomes a system of polynomial equations of degree ≤ 2 over K. ∎

*(c)* If (P,Q) is adjoint for B_L, then P(u)v = uQ(v); u = 1 gives Q = multiplication by λ = P(1), and then v = 1 gives P = multiplication by λ. So 𝒜 = C = L. RAW_K(B_L) ≤ HTP(L) is reading the rows as equations over L (coefficients in K, constants in L); HTP(L) ≤ RAW_K(B_L) is (a) with 𝔪 = 0. ∎

*Corollary 2.* (ii)⇒(i) by (a) applied to any residue field. (i)⇒(ii): if HTP(L) were decidable, RAW_Q(B_L) would be by (c). ∎ *Corollary 3.* RAW_K(B) is c.e. (enumerate K-tuples). If Z is Diophantine in L, the DPRM theorem with every integer variable guarded by the definition (and four squares, or Siegel's theorem at a real place, for nonnegativity; or the signed Sun–Xie/Matiyasevich form over Z) makes HTP(L) Σ⁰₁-hard; compose with (a). ∎

**Remarks.** (1) The integral theorem is unconditional (Koymans–Pagano); the field form is *exactly* as hard as HTP over all number fields, so it is open in general and Corollary 3 is the current state. (2) Example: for Manin's Remark 7.11 maps whose centre has only imaginary quadratic residue fields (Z[i]-type), Corollary 3 needs HTP(Q(i)), which neither Ryan nor Jaswal covers; only the abc-conditional repository theorem applies.

### Theorem 4 (rational-target extension problem)

Let Y be a simply connected finite complex that is not a rational H-space, d the least degree with a nonzero differential in its minimal model, ι: Y → Y_(0) the rationalisation. REXT(Y): given a finite simplicial pair (X,A) and a simplicial map f: A → Y, decide whether ι∘f extends to X → Y_(0). Let B_Y be the bilinear map of Manin's Theorem 8.1 (built from a rationally unique higher Whitehead product [α, β, γ_3, …, γ_ℓ] in π_d(Y)), and B_{Y,Q} its rationalisation. Then

RAW_Q(B_{Y,Q}) ≤_m REXT(Y) on pairs with cd(X,A) = d+1,

so HTP(L) ≤_m REXT(Y) for every residue field L of C(B_Y) ⊗ Q (Theorem 1(a)). Consequently REXT(Y) is undecidable whenever Z is Diophantine in such an L: under (BB) when Q is a residue field (e.g. Y = S², where B is the Hopf pairing, centre Q; and every Y with p = 1 in Manin's notation); conditional on [Ryan] when a residue field is totally real; under abc in general. If Y *is* a rational H-space, REXT(Y) is decidable: Y_(0) is a product of rational Eilenberg–MacLane spaces, so extension is the linear condition that each pulled-back fundamental class f*ι_n lies in the image of H^n(X;Q) → H^n(A;Q). So, modulo HTP over the relevant residue field, REXT has the same dichotomy as the integral problem.

**Proof.** Use Manin's construction verbatim: A = ∨_q S^d_q ∨ ∨_{i≥3} S^{d_i}, f sending S^{d_i} to γ_i and S^d_q to the class with pairings c_q (rational right sides and coefficients may be cleared: scaling all left unknowns by N multiplies every right side by N, and rows may be multiplied by integers; the θ-basis is dual to a basis of π_d(Y)/torsion, so every integral vector is realised); X adds variable spheres with mapping cylinders of degrees ℓ_1, ℓ_2, fat wedges FW(S^{d_1}_i, S^{d_2}_j, S^{d_3}, …), and for each q a (d+1)-cell along τ[S^d_q] − Σ a^{(q)}_{ij}[ω_{ij}]. Now analyse maps to Y_(0). (i) Since ℓ_1, ℓ_2 act invertibly on π_*(Y_(0)), the variable spheres take arbitrary classes α_i ∈ π_{d_1}(Y) ⊗ Q, β_j ∈ π_{d_2}(Y) ⊗ Q. (ii) For every such choice the map extends over each fat wedge: Y_(0) is an H-space through degree d−1 and the fat wedge has dimension ≤ d, so the only lifting obstruction, in H^{d+1}, vanishes (Manin's Lemma 8.2, which is stated in Y_(0)). (iii) By the Andrews–Arkowitz formula (Manin's Lemma 8.5; it is multilinear in the pairings and holds rationally) every element of [α_i, β_j, γ_3, …] has the same class in π_d(Y_(0)) = π_d(Y) ⊗ Q, with θ-pairings B_{Y,Q}(α_i, β_j). (iv) The last cells extend iff τ c_q − Σ a^{(q)}_{ij} B_{Y,Q}(α_i, β_j) = 0 in π_d(Y) ⊗ Q ≅ Q^p, independent of the choices in (ii) by (iii). Since τ ≠ 0, replacing α by α/τ shows the instance extends iff the raw system is solvable over Q. ∎

**Status.** Theorem 1 and the reduction in Theorem 4: PROVED (informal, elementary; uses Manin's Lemmas 8.2, 8.5 as stated). Undecidability consequences: CONDITIONAL on (BB) (not Hexagon), on [Ryan] Thm 1.1 for totally real residue fields, on [Jaswal] Thm 1.1/Rem 1.5 for his fields; I did not verify Ryan's or Jaswal's proofs. **Credit:** Hexagon 2612.00096 (Jack Ryan, mixed authorship); Hexagon 2611.01058 (Manvir Jaswal, no human author claimed); F. Manin (§§7–8 construction); Koymans–Pagano (integral case). **Prior-art check:** Manin 2007.10632 text grepped (no rational-target extension problem, no field form beyond Prop 7.5 for f.g. free rings); repo grep for rationalisation + decidability/HTP finds nothing; repo uses Ryan only for full-fraction subrings (BilinearArithmeticAndTopology/Arithmetic.md) and a matrix-completion pattern (HexagonResearchExtensions/OneEntryRankTwo.md). No web check done; the field-form reduction (a) is a routine transcription of the integral proof, so priority rests on the exact equivalence (Corollary 2) and Theorem 4.

---

## §2. Homogeneous bilinear problems over totally real fields

**Theorem 5.** Conditional on [Ryan]: for every totally real number field K,
(a) HB(B_K) and PB(B_K) (HomogeneousBilinear.md §§1, 3, 4) are Σ⁰₁-complete, already for rows with at most three terms of coefficients ±1 and two designated unknowns;
(b) for every order 𝒪 in a finite-dimensional division algebra D over Q whose centre F is totally real (e.g. totally definite quaternion orders over F), HB(B_𝒪) is Σ⁰₁-complete.

**Proof.** HomogeneousBilinear.md Theorem 2 gives HB(B_K) ≡_m HTP_Z(K) (with the 3-term ±1 normal form) and HTP_Z(F) ≤_m HB(B_𝒪); Theorem 3(2) gives PB(B_K) ≡_m HTP_Z(K) for K with a real place. [Ryan] makes HTP_Z(K) Σ⁰₁-hard (integer-guarded DPRM, nonnegativity by Siegel's four-square theorem at a real place). Upper bounds: c.e. by enumeration. ∎

**Status.** CONDITIONAL on [Ryan] Thm 1.1 (unverified). Discharges hypothesis (H_K) of HomogeneousBilinear.md for all totally real K; (b) is new for non-rational centres. **Credit:** Hexagon 2612.00096 (Jack Ryan). **Prior art:** HomogeneousBilinear.md carries (H_K) as an open hypothesis; grep shows no update citing Ryan.

---

## §3. Few left unknowns over fields

BLIN_r(K): given K-matrices A_1..A_r (p × N) and c ∈ K^p, is there x ∈ K^r, y ∈ K^N with M(x)y = c, M(x) = Σ x_i A_i? (Field version of [ManinThresholdCompanions/FewLeftUnknowns.md](../ManinThresholdCompanions/FewLeftUnknowns.md); BLIN(K) unrestricted is RAW_K(I_1).) HTP_n(K) denotes systems in n unknowns.

**Theorem 6.** Let K be a number field.
(a) BLIN_1(K), BLIN_2(K) are decidable, uniformly.
(b) HTP_{r−1}(K) ≤_m BLIN_r(K) ≤_m HTP_r(K) for every r ≥ 1 (for the second reduction K needs a real place, or use the norm-form collapse of systems; see proof).
(c) BLIN_3(Q) ≡_m existence of rational points on quasi-projective plane curves (closed curves in P² minus finite sets), for which no algorithm is known (genus 1: Sha; genus ≥ 2: effective Faltings).
(d) Conditional on [Jaswal] (K = Q, Remark 1.5) and [Sun–Xie] Prop 9.3: HTP_108(Q) and hence BLIN_r(Q) for r ≥ 109 are undecidable. The same bound holds over every field of Jaswal's Thms 1.2–1.3, and conditional on [Ryan] BLIN_r(K) is undecidable for r ≥ 4(1 + k_K) + 5 for every totally real K, k_K the number of unknowns in Ryan's D_K.

So over Q the open window is 3 ≤ r ≤ 108 (over Z it is 3 ≤ r ≤ 5 by SunXieBilinearCrossovers).

**Proof.** *Cone.* If c = 0 the answer is yes. Otherwise x ≠ 0, and (x,y) ↦ (λx, λ^{-1}y) preserves solutions, so only the point [x] ∈ P^{r−1}(K) matters. For fixed x, y exists iff rank M(x) = rank [M(x)|c] (linear algebra over a field).

(a) r = 1: test x = 1. r = 2: test x = (0,1), then x = (1,t). Let ρ be the generic rank of M(1,t) over K(t). The finitely many t with rank M(1,t) < ρ are roots of the gcd of the ρ-minors; test the K-rational ones directly. For other t the condition is the vanishing of all (ρ+1)-minors of [M(1,t)|c], univariate polynomials: if all vanish identically, any non-exceptional t ∈ K works; else test their K-rational common roots. Root-finding over K is effective.

(b) Lower: the SunXie exact encoding over a ring (left x_0, x_1..x_n, right monomial wires; x_0 is a unit because x_0 y_{0,0} = 1) is valid over any field, so HTP_n(K) ≤ BLIN_{n+1}(K). Upper: c ≠ 0; a solution exists iff for some chart x_k = 1, some ρ', some ρ'-minor m of M(x) and all (ρ'+1)-minors h of [M(x)|c]: m(x) ≠ 0 and h(x) = 0. Encode m ≠ 0 by t·m = 1. Each branch uses the r−1 chart coordinates plus t: r unknowns. Over a field a finite disjunction of single equations in the same unknowns is their product, and a finite system is one equation (sum of squares at a real place; in general A^ℓ − 2B^ℓ with ℓ > [K:Q] prime, as in [BilinearArithmeticAndTopology/Arithmetic.md](../BilinearArithmeticAndTopology/Arithmetic.md)). So BLIN_r(K) ≤ HTP_r(K).

(c) "≥": an affine plane curve f(z_1,z_2) = 0 is an HTP_2(Q) instance; use (b). "≤": the cone reduction shows BLIN_3(Q) asks for a Q-point of a constructible subset S of P²(Q) defined over Q by minor conditions. Decompose S effectively into locally closed pieces: a nonempty open subset of P² has Q-points (Q is Zariski dense); zero-dimensional pieces are checked directly; the rest are curves minus finite sets. ∎(c)

(d) Take a non-recursive c.e. A and Sun–Xie's mixed form: a ∈ A ⟺ ∃ (w,x,y) ∈ Z³, z ∈ N with P_A = 0. Over Q, impose w, x, y, z ∈ Z by Jaswal's F (25 auxiliary unknowns each, 4 × 26 = 104 unknowns), and z ≥ 0 by z = s_1² + s_2² + s_3² + s_4² (Lagrange; an integer that is a sum of rational squares is ≥ 0): 108 unknowns; collapse to one equation by a sum of squares. Then BLIN_109(Q) by (b), and monotonicity in r (pad with a zero A_i). (Five-integer form: 5 × 26 = 130, worse.) For totally real K use Siegel's theorem at a real place in place of Lagrange. ∎

**Status.** (a)–(c): PROVED. (d): CONDITIONAL on [Jaswal] Thm 1.1 for K = Q (25-unknown count from his Appendix B, unverified) and [Sun–Xie] Prop 9.3 (unverified; human co-author checked per the paper). **Credit:** Hexagon 2611.01058 (Manvir Jaswal), Hexagon 2612.00568 (Zhi-Wei Sun, Junyi Xie), Hexagon 2612.00096 (Jack Ryan). **Prior art:** FewLeftUnknowns.md treats Z only; SunXieBilinearCrossovers treats Z and local rings only; repo grep for unknown counts over Q found nothing. No literature check of "HTP over Q with few unknowns" beyond the papers read; if Bhargava–Burungale or Sun state a smaller count, (d) improves mechanically (bound = 4(1+k) + 4 + 1).

---

## §4. Rational lines on smooth hypersurfaces over number fields (carry-over of 2612.00619 Thm 26.1)

LINE(K): given a smooth projective hypersurface H ⊂ P^N_K (integer or K-coefficients) together with a point p_0 ∈ H(K), does H contain a line defined over K?

**Theorem 7.** For every number field K, LINE(K) ≡_m HTP(K), uniformly in the input. Consequently LINE(K) is Σ⁰₁-complete: for every totally real K conditional on [Ryan]; for K = Q and Jaswal's fields conditional on [Jaswal] or (BB); for every K under abc over K (repository ConditionalNumberFields.md).

**Proof.** (HTP(K) ≤ LINE(K).) Given f, produce a projective K-scheme W with W(K) ≠ ∅ ⟺ f has a K-zero: if K has a real place, by Lemma 1.1 of [ManinThresholdCompanions/ProjectivePointsAndFiniteness.md](../ManinThresholdCompanions/ProjectivePointsAndFiniteness.md) carried to K (prime c with √c ∉ K, bounding quadric, Siegel's four-square theorem; HomogeneousBilinear.md Theorem 3(2) proof); if K is totally imaginary, by Poonen (JEMS 2009) / [HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md](../HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md) §1 (cited there; not rechecked). Apply 2612.00619 Theorem 2.1, which is stated and proved over an arbitrary infinite field (§2.1: the genericity argument produces a hypersurface over the given field, since a nonempty open subset of affine space over an infinite field has a rational point): S = W × P¹ embedded by L^a ⊠ O(1), plus a disjoint isolated K-point p_0 in a separate coordinate block (2612.00619 §26: a positive-degree line cannot map to the isolated point, so the line functor is unchanged). This yields a smooth H ⊇ S over K with F_1(H) ≅ W scheme-theoretically over K and universal line W × P¹, so K-lines on H are exactly the lines {w} × P¹ with w ∈ W(K). The selection of H is effective over K exactly as in §26 (dovetailed search over degree and forms in the ideal; smoothness by elimination over K̄; equality of line-ideals on each Grassmannian chart by Gröbner bases over K). Output (H, p_0).
(LINE(K) ≤ HTP(K).) On each identity-minor chart of the Grassmannian substitute the universal 2-row matrix; the line lies in H iff all coefficients of the resulting binary form vanish. Collapse each chart's system to one equation (sum of squares at a real place, or A^ℓ − 2B^ℓ with ℓ > [K:Q] prime, which vanishes only at A = B = 0 since X^ℓ − 2 is Eisenstein), use disjoint variable tuples per chart and multiply. ∎

**Status.** Theorem 7's equivalence: PROVED modulo 2612.00619 Thm 2.1 (Hexagon deposit, written proof) and, for totally imaginary K only, Poonen 2009 (cited). Σ⁰₁-completeness: CONDITIONAL on [Ryan] Thm 1.1 (totally real), [Jaswal] (his fields), (BB) (Q). **Credit:** Hexagon 2612.00096 (Jack Ryan); Hexagon 2611.01058 (Manvir Jaswal). **Prior art:** 2612.00619 §26 states only K = Q; [HypersurfaceHassePrinciple/LinesAndConics.md](../HypersurfaceHassePrinciple/LinesAndConics.md) cites §26 for Q only; repo grep (rational line + totally real) finds nothing. A routine transport, recorded because.

---

## No-gos and ammunition

1. **BLIN_5 over Z (window 3..5).** Sun–Xie Prop 9.3 is 3 signed + 1 natural witness; the anchor x_0 plus four witnesses would give BLIN_5 if the single sign condition z ≥ 0 could be paid for without a left unknown. It cannot be paid for by right unknowns: for fixed left values the right side is a linear system, whose solvability (Heger) is a Boolean combination of polynomial (non)vanishing and polynomial divisibility in the left unknowns; in one variable, divisibility sets {x : f(x) | g(x)} are finite ∪ periodic on all of Z (write Dg = Qf + R; |f| > |R| eventually forces R(x) = 0 unless R ≡ 0, and then the condition is D | Q(x)), so they never separate x from −x on a tail. Any route to BLIN_5 must couple the sign to the other witnesses inside Sun–Xie's certificate (Lemma 3.1/Cor 3.1: the certificate t equals a separated rational Θ whose sign encodes A ≥ 0). The rank-deficiency form of Sun–Xie's J (stacked multiplication matrices have rank < n) is bilinear-friendly but needs a nonzero right kernel vector, and "y ≠ 0" is not bilinear over Z (no normalisation y_i = 1). Exchange rate: a bilinear encoding of "∃ y ≠ 0, M(x)y = 0" with O(1) extra left unknowns gives BLIN_{5+O(1)} directly from Lemma 3.1, bypassing the sign.
2. **Field threshold window.** Over Q the window is 3 ≤ r ≤ 108 (Theorem 6), and r = 3 is exactly rational points on plane curves. Any Diophantine definition of Z in Q with k unknowns gives undecidability at r = 4(1+k) + 5; a definition of N in Q with k' unknowns gives r = 3(1+k) + (1+k') + 1.
3. **Uniformity over towers (from C5).** Jaswal's F depends on K through the constant H of his Thm 1.6. Uniform H, κ over the layers of the cyclotomic Z_2-extension would give Z Diophantine in the infinite field Q_∞ = ∪ K_{2^k}, hence HTP undecidable over an infinite algebraic extension of Q, and by Theorem 1 the field form of Manin over Q_∞ for every B with residue field in the tower.
4. **Field form = HTP over number fields (Corollary 2).** Anyone proving HTP(L) undecidable for a new class of L (CM fields, imaginary quadratic) immediately gets RAW_L-type bilinear undecidability and REXT(Y) undecidability for every Y whose Manin centre has such a residue field (Manin's Z[i]-type targets need L = Q(i)).
5. **Delta-method no-go (C6).** Intersections of bilinear forms are never smooth complete intersections, so "non-singular intersection of R quadrics in ≥ n variables" results (2611.01222 and successors) never apply to bilinear rows directly; only Birch-type codimension hypotheses can.


# Part II. Groups, rings and algebras

Informal written proofs, not independently audited.

Conventions follow [ManinThresholdCompanions/NoncommutativeRings.md](../ManinThresholdCompanions/NoncommutativeRings.md) (cited as **NCR**). Rings are associative and unital. BL(R) is the set of solvable raw systems Σ c_k x_{a_k} y_{b_k} = w. D(R) is the Diophantine problem with constants. "Commutative theorem" is the finite-image dichotomy of [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §1. **Denef** means: D(F_q[t]) is undecidable (Denef 1979). **GMO** means Garreta–Miasnikov–Ovchinnikov, arXiv:1805.02573, Thm 5.1: an infinite f.g. commutative unital ring of positive characteristic has undecidable D. That theorem rests on Denef and Eisenträger, not on Koymans–Pagano.

Prior-art note for all of §1–§2. GMO's general non-commutative theorem (their Thm 4.10) needs (L/I_n)² infinite, where L/I_n is module-finite over the scalars. Over a finite field that quotient is finite, so the theorem says nothing about infinite f.g. associative algebras over finite fields. Kharlampovich–Myasnikov (arXiv:1606.03617) treat free associative algebras and group algebras of free products of groups (torsion-free settings). The clone mentions GK dimension, free products of algebras and braces nowhere (grep of ManinThresholdCompanions, PortfolioTop30, BilinearDiophantineUndecidability, TopThirtyExtensions). A web search found nothing for GK-dimension-one Diophantine results.

---

## §1. Noetherian rings of GK dimension ≤ 1, and the rank-two truncated algebras of 2612.00214

**Theorem 1.1.** Let A be an infinite algebra over a finite field F_q, finitely generated as an algebra (equivalently, as a ring). Suppose A is right or left Noetherian and GKdim A ≤ 1. Then BL(A) is Σ⁰₁-complete.

**Hypotheses used.**
- (SW) Small–Warfield, J. Algebra 91 (1984): a prime affine algebra of GK dimension 1 over a field is a finitely generated module over its centre. Quoted from memory; I have not reread it.
- Artin–Tate.
- GMO Thm 5.1 (or the commutative theorem).
- NCR Theorem 1.2, Lemma 2.2 and Lemma 6.1.

**Proof.**
1. If A is only left Noetherian, pass to A^op. Reading the rows Σ c x·_op y = Σ c y x with the roles of left and right unknowns swapped gives BL(A^op) ≡ BL(A). So assume A is right Noetherian.
2. By NCR Lemma 6.1 there is an ideal P such that S = A/P is infinite, prime and just-infinite, and BL(S) ≤_m BL(A). That lemma uses Lemma 2.2, with P a f.g. right ideal by Noetherianity and S directly finite because it is Noetherian.
3. GKdim S ≤ GKdim A ≤ 1. An affine algebra of GK dimension < 1 is finite-dimensional: for a generating subspace V ∋ 1, either dim V^n stabilises or dim V^n ≥ n. Since S is infinite, GKdim S = 1.
4. By (SW), S is a finite module over its centre Z. By Artin–Tate, Z is an affine F_q-algebra. Z is infinite because S is.
5. S is Noetherian, hence directly finite, so BL(S) ≡_m D(S) by NCR Thm 1.2. Also D(Z) ≤_m D(S): add the equations ξ g_i = g_i ξ for the finitely many algebra generators g_i of S, which cuts Z out of S. D(Z) is undecidable by GMO Thm 5.1 (Z is infinite, f.g., commutative, of characteristic p). The commutative theorem gives the same conclusion directly for S.
6. Hence BL(S), and so BL(A), is undecidable. BL(A) is c.e., so it is Σ⁰₁-complete. □

**Remark.** The semiprime affine GK1 case needs no Noetherian hypothesis. Small–Stafford–Warfield (1985) show such an algebra is finite over its centre, hence Noetherian, so Theorem 1.1 applies.

**Corollary 1.2 (exchange rate).** If a finitely generated infinite F_q-algebra with decidable BL exists and is one-sided Noetherian, then its GK dimension is at least 2. By Bergman's gap, GK dimension never lies strictly between 1 and 2.

**Proposition 1.3 (crossover with 2612.00214, Thm 2.1(3)).** Let f = ax² + bxy + cyx + dy² ∈ F_q⟨x,y⟩ have invertible coefficient matrix M = (a b; c d). Let u, v ≥ 2 and A_{u,v} = F_q⟨x,y⟩/(x^u, y^v, f). Then A_{u,v} is right and left Noetherian with GKdim ≤ 1. Consequently BL(A_{u,v}) is decidable iff A_{u,v} is finite-dimensional, and Σ⁰₁-complete otherwise.

**Proof.**
1. Let B = F_q⟨x,y⟩/(f). Over the algebraic closure, B ⊗ F̄_q is a quantum plane xy = qyx (q ≠ 0) or the Jordan plane xy − yx = y². These are the Artin–Schelter regular algebras of dimension 2. Equivalently, it is the Zhang twist of the polynomial ring, which is the identification in 2612.00214 §2. Both are iterated Ore extensions, so they are Noetherian domains with Hilbert function dim B_D = D + 1.
2. Noetherianity descends from B ⊗ F̄_q to B by faithful flatness: I ⊗ F̄_q = I′ ⊗ F̄_q forces I = I′. B ⊂ B ⊗ F̄_q is a domain.
3. x^u is a nonzero homogeneous element of B, and left multiplication by it is injective. So dim(B/x^uB)_D = (D+1) − (D−u+1) = u for D ≥ u−1.
4. A_{u,v} is a graded quotient of B/x^uB, so its Hilbert function is bounded by u. That gives GK ≤ 1, and A_{u,v} is Noetherian as a quotient of B.
5. If A_{u,v} is finite, BL is decidable trivially (finite image). If it is infinite, Theorem 1.1 applies. □

**Status.** Theorem 1.1 is PROVED, given the quoted (SW), GMO and NCR. Proposition 1.3 is PROVED and uses no Hexagon result.

The explicit form is CONDITIONAL on 2612.00214 Thm 2.1(3), the orbit criterion I did not re-derive: over F_q, BL(A_{u,v}) is undecidable iff [x] and [y] lie in a common finite S-orbit of size ≤ min(u,v).

**Credit.** Hexagon 2612.00214, Peiwei Wu and Qian Peng ("Codex assisted with the mathematical derivations…"); question of Mare (MathOverflow 393302).

---

## §2. Free products of truncated polynomial algebras (the f = 0 case of 2612.00214), and Mare's second example

**Theorem 2.1.** Let F = F_q, r ≥ 2, n_1, …, n_r ≥ 2, and A = F⟨x_1,…,x_r⟩/(x_1^{n_1}, …, x_r^{n_r}), the free product of the algebras F[x_i]/(x_i^{n_i}). Then D(A) and BL(A) are Σ⁰₁-complete.

This applies for every exponent. The p-power case over F_p is a group algebra F_p[C_{p^a} * C_{p^b} * …] and was already covered by NCR Thm 3.1. For (n_1,n_2) ≠ (2,2), A has exponential growth, is not PI and is not Noetherian, so §1 does not reach it.

**Proof.** Write x = x_1, y = x_2, z = xy.

1. *Monomial algebra.* A is a monomial algebra. Its basis is the set of normal words, those containing no x_i^{n_i}. The product of normal words is their concatenation if that is normal, and 0 otherwise. Every z^k = (xy)^k is normal, so F[z] ⊂ A is a polynomial ring.

2. *When zw and wz vanish.* For a normal word w, the concatenation zw = xyw is normal unless w begins with y^{n_2−1}: the only new run is the y-run across the boundary, and the x-run is 1 < n_1. Likewise wz is normal unless w ends with x^{n_1−1}.

3. *The centraliser.* Let C = {c ∈ A : cz = zc}. **Claim:** C = F[z] ⊕ K, where K is the span of the normal words that begin with y^{n_2−1} and end with x^{n_1−1}.
   - Write c = Σ c_w w. Compare the coefficients of zc and cz at a normal word u.
   - [zc]_u = c_{L(u)} if u begins with xy, where L(u) is u with that prefix removed, and 0 otherwise.
   - [cz]_u = c_{R(u)} if u ends with xy, where R(u) is u with that suffix removed, and 0 otherwise.
   - Suppose c_w ≠ 0 and w is not a power of z.
   - *Forward chain.* If zw ≠ 0, then u = zw forces u to end with xy, and c_w = c_{w_1} with w_1 = R(u), so zw = w_1z and |w_1| = |w|. Iterating gives a chain. The step map is a partial injection on words of a fixed length. If the chain never stops, it returns to w, so z^k w = w z^k as words. Then w and z are powers of a common word, and since z is primitive, w is a power of z, excluded. So the chain ends at some w_k with zw_k = 0.
   - *Backward chain.* Symmetrically it ends at some w_{−l} with w_{−l}z = 0.
   - *The chain is a single word.* If l + k ≥ 1, the left end a = w_{−l} has a successor, so za ends with xy. If |a| ≥ 2, a ends with xy, so its last letter is y, which contradicts a ending with x^{n_1−1}. If |a| = 1, za ends with "ya" ≠ "xy". If a is empty, az = z ≠ 0. Each case is a contradiction, so l = k = 0, and zw = wz = 0.
   - Conversely, every power of z and every w with zw = wz = 0 lies in C. That proves the claim.

4. *K is an ideal of C.*
   - z^iK = Kz^i = 0 for i ≥ 1.
   - A nonzero product of two words of K still begins with y^{n_2−1} and ends with x^{n_1−1}, so KK ⊆ K.
   - Hence C → F[z], p + k ↦ p, is a ring homomorphism split by the inclusion.

5. *Chain of reductions.*
   - D(F[z]) ≤_m D(C) by NCR Lemma 2.1 (retraction).
   - D(C) ≤_m D(A): add ξz = zξ for each unknown ξ.
   - D(F_q[t]) is undecidable by Denef. So D(A) is undecidable.

6. *A is directly finite.* A is connected graded. In the completion Â = Π_n A_n, an element with nonzero constant term is invertible. So ab = 1 forces b = a^{−1} in Â, and ba = 1.

7. By NCR Thm 1.2, BL(A) ≡_m D(A). □

**Lemma 2.2 (an identity).** In any algebra, let w be an element and t an element with t^n = 0. If w + tw + wt = 0, then w = 0.

*Proof.* Let L and R be left and right multiplication by t. They commute, and Lⁿ = Rⁿ = 0. Then w = −(L+R)w = (−1)^m (L+R)^m w, and (L+R)^{2n−1} = 0. □

**Corollary 2.3 (Mare's second example, 2612.00214 §3).** For f = xy² + y² + y²x and n ≥ 2, over every field K, A(f;n,n) = K⟨x,y⟩/(x^n, y^n, f) equals K⟨x,y⟩/(x^n, y²). Over F_q its BL and D are Σ⁰₁-complete.

*Proof.* Apply Lemma 2.2 with w = y² and t = x. Conversely, y² = 0 implies f = 0 and y^n = 0. Then Theorem 2.1 applies with (n_1, n_2) = (n, 2). □

This replaces the paper's M_2(K[t]) witness with an exact presentation. The paper's witness sends y to tE_{21}, which squares to 0, consistent with y² = 0.

**Corollary 2.4.** Let r ≥ 3 and f ∈ (x_3, …, x_r), the two-sided ideal. Then A(f; n_1, …, n_r) retracts onto F⟨x_1,x_2⟩/(x_1^{n_1}, x_2^{n_2}): send x_k ↦ 0 for k ≥ 3, with the evident section. So BL is undecidable over F_q (NCR Lemma 2.1 and Theorem 2.1).

These are some of the algebras that 2612.00214 Thm 4.1 shows to be infinite-dimensional.

**Status.**
- Theorem 2.1: PROVED (Denef plus NCR).
- Lemma 2.2 and Corollary 2.3: PROVED, and independent of the paper's correctness.
- Corollary 2.4: PROVED.

**Credit.** Hexagon 2612.00214 (Wu, Peng); Mare.

---

## §3. BL for the product of a left brace that is not bilinear (2612.00298, the P = ∅ brace)

**Setting.**
- B = Z³, N(x,y,z) = (0,x,y), θ_t = (1+N)^t, a∘b = a + θ_{a_1}(b).
- This is the brace of 2612.00298 §3 with P = ∅, which is a brace of Bardakov–Neshchadim–Yadav type.
- Brace axioms, checked independently: θ preserves the first coordinate, so λ_{a∘b} = θ_{a_1+b_1} = λ_a λ_b, and λ is a homomorphism (B,∘) → Aut(B,+).
- The brace product is a*b = λ_a(b) − b = (0, a_1b_1, a_1b_2 + C(a_1,2) b_1), with C(t,2) = t(t−1)/2.
- * is additive in b but **not** in a. So BRIDGE Cor 3 (bilinear products) does not apply.

**Theorem 3.1.** Solvability of finite systems Σ_k c_k (x_{a_k} * y_{b_k}) = w (c_k ∈ Z, w ∈ Z³, unknowns in B) is Σ⁰₁-complete. Hardness holds already with at most four terms per row and coefficients in {±1, −2}.

**Proof.** Reduce raw integer systems Σ_{ij} a^q_{ij} X_iY_j = c_q (DPRM; this is (M) for β = multiplication on Z, residue field Q, so Koymans–Pagano is not needed).

1. *Unknowns.* Left unknowns x_i, u, v. Right unknowns y_j, w_0, s_q.
2. *Fixing rows.*
   - (R1) u*w_0 = (0,1,0).
   - (R2) v*w_0 − 2(u*w_0) = (0,0,1).
3. *What (R1)–(R2) force.*
   - (R1) gives u_1w_{01} = 1.
   - The second coordinate of (R2) gives (v_1 − 2u_1)w_{01} = 0, so v_1 = 2u_1.
   - The third coordinate of (R2) equals (C(2u_1,2) − 2C(u_1,2))w_{01} = u_1²w_{01} = u_1, so u_1 = 1.
   - Then w_{01} = 1. (R1) holds with w_{02} = 0, and the other coordinates of u, v are free. Note that a*b depends on a only through a_1.
4. *The slack gadget.* For every b, v*b − 2(u*b) = (0, 0, b_1).
5. *Main rows.* For each q:
   (R_q) Σ a^q_{ij} x_i*y_j + v*s_q − 2(u*s_q) = (0, c_q, 0).
   - Second coordinate: Σ a^q_{ij} x_{i1} y_{j1} = c_q.
   - Third coordinate: (junk) + s_{q1} = 0, which is always solvable by choosing s_{q1}.
6. *Equivalence.* The x_{i1} and y_{j1} range over all of Z. So the instance is solvable iff the integer system is. □

**Remark.** The same slack idea should work for the other λ-homomorphic braces λ_a = (1+N)^{φ(a)} with φN = 0: the leading term φ(a)Nb, modulo N²Z^n and torsion, is integer scalar multiplication. I wrote out only the case N³ = 0, n = 3.

**Status.** PROVED (DPRM only). **Significance: low.** The multiplicative group already has undecidable equations (GroupEquations.md, f.g. class 2, not virtually abelian). The content is that the BL format survives a product that is only one-sided linear, using a slack term in place of BRIDGE's injective ι. The paper's actual groups G_P (P infinite) are not finitely generated and remain outside the interface (see §5).

**Credit.** Hexagon 2612.00298, "Claude (Opus 5.5), on prompts by A. Caranti"; braces of Bardakov–Neshchadim–Yadav.

---

## §4. Ammunition lemma: kernel transfer from two sides

**Lemma 4.1 (two-sided form of NCR Lemma 2.2).** Let π : R → S be onto, with S directly finite and ker π = J_R + J_L. Here J_R = Σ_{i≤m} j_iR is a f.g. right ideal and J_L = Σ_{l≤m′} Rj′_l is a f.g. left ideal. Then BL(S) ≤_m BL(R).

**Proof.**
1. *Unknowns.* Left unknowns a, p_i, z′_{q,l}. Right unknowns b, z_{q,i}, p′_l.
2. *Rows.*
   - ab = 1.
   - p_ib = j_i for each i.
   - ap′_l = j′_l for each l.
   - For each original row q: Σ cxy − Σ_i p_i z_{q,i} − Σ_l z′_{q,l} p′_l = w̃_q, where w̃_q is a lift of w_q.
3. *Soundness.*
   - π(b)π(a) = 1 by direct finiteness.
   - π(p_i) = π(j_i)π(a) = 0, and π(p′_l) = π(b)π(j′_l) = 0.
   - So π of each row is the original row.
4. *Completeness.* Lift the S-solution and take a = b = 1, p_i = j_i, p′_l = j′_l. Each residual lies in J_R + J_L, so it can be written in the required form. □

**Use.** By Small–Stafford–Warfield, an affine GK1 algebra A over F_q is PI. Its prime radical N is nilpotent, and A/N is finite over an affine centre, hence Noetherian and directly finite. By Lemma 4.1 and §1, BL(A) is undecidable whenever N = J_R + J_L.

So the general GK1 case (Corollary 1.2 without Noetherian) reduces to one structural statement, recorded as **Question 4.2**: for affine GK1 algebras, is the prime radical a sum of a f.g. right ideal and a f.g. left ideal? For one bimodule piece supported on a curve C ⊂ A²_{s,t}, this is the partial-fraction splitting of O(C) into functions with poles over s = ∞ and functions with poles over t = ∞, which is plausible by Riemann–Roch. The higher powers N^j have "middle" variables, and I did not settle them. All my triangular test algebras satisfy the hypothesis or retract onto F_q[t].

---

## §5. No-gos and open items

- **(Retraction route is dead for f.g. rings.)** NCR Thm 4.1 proves decidability by retracting onto finite subrings that contain the constants. If R is f.g. and infinite, constants may include the generators, and a subring containing them is R. Any f.g. infinite decidable example therefore needs a different mechanism.
- **(Where the candidates now sit.)** Combining §1–§2 with NCR:
  - a decidable f.g. infinite F_q-algebra is not one-sided Noetherian of GK ≤ 1;
  - it is not a free product of truncated polynomial algebras;
  - it is not a group algebra of a polycyclic-by-finite group or of a group with an infinite-order element whose virtual centraliser is VA.
  - Torsion group algebras survive. F_p[G] for the residually-p p-torsion Kazhdan GS group of 2612.00227 is a new concrete member: f.g., infinite, not PI (Passman), GK = ∞, ω-adically separated (Jennings).
- **(Smallest open members of a concrete family.)** In 2612.00214:
  - the case (x+y)² = 0 at cutoff ≥ 4;
  - three or more generators with a general f ∈ J² (Thm 4.1).

  Both are infinite, and BL is unknown for both.
- **(2612.00214 §5 is not infinite-dimensional as shown.)** The cubic-perturbation algebra is shown only to be non-admissible. Its witness is a 3×3 representation, which is finite over F_q. Do not use it as an infinite example.
- **(Brace groups G_P, 2612.00298, P infinite.)** Equations with constants in G_P give a bilinear problem (the commutator pairing) over rank-two lattices with squarefree P-denominators. This is a "semi-local" bilinear problem sitting between the integral (undecidable) and rational (open) cases. For finite P, G_P is f.g. and undecidable by GroupEquations. Infinite P is OPEN.
- **(Virtually solvable group rings.)** Every f.g. infinite solvable G has a finite-index normal H with H ↠ Z: take the first infinite factor of the derived series. The step BL(F_q[H]) ⇒ BL(F_q[G]) is missing, because the kernel to F_q[G/core] is not one-sided f.g. With Lemma 4.1 it suffices that this kernel is J_R + J_L. OPEN.
- **(Hyperlinear non-sofic group, 2611.01103.)** It is the first group where the Elek–Szabó direct-finiteness input to BL ≡ D (NCR §3) is unavailable. It is not f.g., so it is not a candidate.


# Part III. Topology and geometry

These are informal proofs, self-checked once and not audited. Every Hexagon result used here is AI-produced and, unless I say otherwise, no human has checked it. I verified the step I use, or I mark the theorem CONDITIONAL.

Our results used throughout (not re-derived):
- 2612.00484: cutoff N(Y) = degree of the first relation in H*(Y;Q).
- LocalExtensionUniversality (LEU): every extension problem is the retraction of a 4-complex X' = ∨S² ∪ (4-cells) onto S²; for every R the criterion is "z ∈ H²(X';R), z|S²_0 = generator, z∪z = 0".
- ManinThresholdCompanions/FewLeftUnknowns (FLU).

---

## III.A. A five-element monoid with undecidable functor extension (dimension 4, the least possible)

**Setting.** M5 = {1, x00, x01, x10, x11} with x_ij·x_kl = x_il, a 2×2 rectangular band with an identity adjoined. For a finite simplicial complex K, P(K) is its face poset and sd K = N(P(K)). λ: P(sd K) → P(K) sends a chain to its maximum (the last-vertex map); λ_k is the k-fold composite. A functor from a poset to a monoid M labels each relation p<q by an element of M, with label(p<r) = label(q<r)·label(p<q).

**Problem FEXT(M, d).** Given a finite simplicial complex K with dim K ≤ d, a subcomplex A, m ≥ 0, and a functor F: P(sd^m A) → M. Do there exist k ≥ m and a functor G: P(sd^k K) → M with G|_{P(sd^k A)} = F∘λ_{k−m}?

**Theorem A.**
1. Let M be any finite monoid with bounded integral homology. Then FEXT(M, d) is decidable for d < N(BM) and c.e.-complete for d ≥ N(BM). Here N(BM) is the degree of the first relation in H*(BM;Q), and N(BM) ≥ 4.
2. FEXT(M5, 4) is c.e.-complete, while FEXT(M5, 3) is decidable. Moreover, through LEU every extension problem, for every simply connected finite target and in every dimension, reduces in polynomial time for fixed target and dimension bound to FEXT(M5, 4) with a fixed boundary datum. The 6-element monoid M6 of 2611.01042 also has a c.e.-complete FEXT(M6, 4), although BM6 is infinite-dimensional.

**Proof.**

*(i) Combinatorial model.*
- Kan's Ex satisfies Hom(sd^k K, X) = Hom(K, Ex^k X). The structure map X → Ex X is induced by the last-vertex map.
- Ex^∞ NM is a Kan complex weakly equivalent to NM, whose realization is BM.
- K is finite, so Hom(K, Ex^∞ NM) = colim_k Hom(sd^k K, NM) along the λ maps.
- For a simplicial complex, sd^k K = N(P(sd^{k−1}K)), and the nerve is fully faithful. So simplicial maps sd^k K → NM are exactly functors P(sd^{k−1}K) → M.
- The target Ex^∞ NM is Kan and A ⊂ K is a cofibration. Hence an extension up to homotopy of the map represented by F exists iff a strict extension exists, which happens at some finite stage k.
- So FEXT(M, d) is literally the problem EXT(BM, d), with boundary maps presented through Ex^∞ NM. Membership in c.e. is clear: search over k and G.

*(ii) Comparison with finite targets.*
- If H_*(BM) is bounded, then BM ≃ T, a finite simply connected complex (2611.01042 Thm 1.2). For part 1 I use only the implication "bounded homology ⇒ finite-dimensional finite type ⇒ simply connected". I checked the proof outline but not the K-theory step, so part 1 is CONDITIONAL on 2611.01042 Thm 1.1/1.2. For M5 and M6 it is not needed.
- Fix T and a map h: sd^j T → NM that induces an isomorphism on H_* in degrees ≤ d+1. A search finds one: such maps exist by (i), and homology of NM in each degree is computable because NM has finitely many simplices in each degree. A map between simply connected spaces that is a homology isomorphism up to degree d+1 is (d+1)-connected.
- Transfer of instances in both directions is a halting search over simplicial maps and simplicial homotopies on subdivided prisms. Since h is (d+1)-connected, extension over a pair of dimension ≤ d is the same problem for T and for BM.
- Part 1 then follows from 2612.00484 applied to T. N ≥ 4 because indecomposables of a simply connected space sit in degrees ≥ 2.

*(iii) M5.*
- BM5 ≃ S². This is classical: Fiedorowicz (Amer. J. Math. 1984, Lemma pp. 33–34) and McDuff's treatment of rectangular bands. 2611.01042 §5.1 reproves it: a length-2 projective resolution, plus the explicit labelled 2-sphere D_2, which gives s_2: S² → BM5 with f_2(z_2) = 1.
- I checked that resolution by hand: R = ZM5 has basis e, u, a, b, c, with ab = c; 0 → Re → Ru → Re → Z → 0, where d1(s) = sa and d2(s) = sb.
- N(S²) = 4, from the relation x² = 0. Hence FEXT(M5, 4) is c.e.-complete and FEXT(M5, 3) is decidable, by (i), (ii) and 2612.00484.
- The universality statement is LEU Theorem 1, composed with the labelled sphere D_2 as the fixed boundary datum F on A = S²_0.

*(iv) M6.*
- 2611.01042 Prop 5.2(c): BM6 ≃ ∨_{n≥2} S^n. I checked the cycle z_n and cocycle f_n argument in outline.
- For pairs of dimension ≤ 4, cellular approximation rel A shows that extension into ∨_{n≥2} S^n is the same as extension into the finite wedge W5 = S²∨S³∨S⁴∨S⁵.
- N(W5) = 4, from x2² = 0. This is CONDITIONAL on 2611.01042 Prop 5.2.

∎

**Remarks.**
- For each fixed k the problem is a finite CSP over a 5-element alphabet, so it is in NP. All undecidability lives in the unbounded subdivision depth.
- On a non-identity label, the M5 cocycle rule reads (row, col)(p<r) = (row of the later edge, col of the earlier edge). It is a two-bit "row/column inheritance" constraint on the face poset of a subdivided 4-complex.
- U(M) is always finite for finite M: the image of M in U(M) is a finite submonoid of a group, hence a subgroup, and it generates U(M). So π1(BM) is always finite.

**Status.** Part 2 for M5 is PROVED: it uses only classical inputs (Fiedorowicz, Kan Ex^∞) plus 2612.00484 and LEU. Part 1 in general, and the M6 clause, are CONDITIONAL on 2611.01042 (Thm 1.2, Prop 5.2).

**Credit.** Hexagon 2611.01042 and 2611.01426, Floris Alderliefste (sponsor; AI-produced, "no human has checked"), for the monoid-model viewpoint, M6, and the reproof for M5. Ben-Bassat (Theorem C) for "every finite simply connected complex is BM".

**Prior-art check.**
- Done: one web query, plus the repo folder names. Nothing found on decidability of extension into classifying spaces of finite monoids.
- That every connected space is BM for a discrete monoid (McDuff 1979) is classical; the undecidability corollary for a 5-element monoid was not located.

**Open.**
- The least order of a finite monoid M with some undecidable FEXT(M, d). It is ≤ 5. Rectangular bands I×J with identity need |I|, |J| ≥ 2.
- The least number of arrows in a finite category with undecidable extension.

---

## III.B. Kochen–Specker orthogonality embeddings: ∃R-complete over R, equivalent to HTP(Q) over Q

**Setting.** A direction-injective orthogonal representation of a finite graph G in K³ assigns nonzero vectors with pairwise distinct directions (all vertices, i.e. [v_i] ≠ [v_j] for i ≠ j), such that adjacent vertices are orthogonal. "Faithful" additionally requires non-adjacent vertices to be non-orthogonal. This is the "embeddability problem" of Arends–Ouaknine–Wampler (AOW11) for Kochen–Specker vector systems, with rays as vectors. AOW's cubic-grid version asks: is there N such that G embeds with all vectors in Z³ ∩ ∂[−N,N]³?

**Theorem B.**
1. Deciding whether G has a direction-injective orthogonal representation in R³ is ∃R-complete. The same holds for faithful representations, and already for bipartite graphs without 4-cycles.
2. Over Q, and equivalently on cubic grids of some resolution, the problem is many-one equivalent to Hilbert's tenth problem over Q. Hence it is c.e.-complete given Bhargava–Burungale (arXiv 2611.16130: Z is Diophantine in Q). The same holds over any number field F for which HTP(F) is c.e.-complete, e.g. totally real F, conditional on 2612.00096.

**Proof.**

*Key step: Hsu 2612.00181, Prop. 6.* For an infinite field K and a simple rank-3 matroid M, M is K-representable iff the point–line incidence graph G_M (points of M, all rank-2 flats, incidence edges) has a direction-injective orthogonal representation in K³. Equivalently, iff it has a faithful one.

*I checked (⇒ from orthogonal representation to matroid representation).* Points p and line normals n_l satisfy p ⊥ n_l on incidences.
- Dependent triples lie in one flat l, so all three are ⊥ n_l ≠ 0, so the determinant is 0.
- Suppose p, q, r are not in a common flat but are projectively collinear, spanning a plane P. Then the flat l of {p,q} and the flat l' of {p,r} are distinct. Both normals are ⊥ P, so they are parallel. This contradicts direction-injectivity.
- So bases have nonzero determinant, and distinct points have distinct directions (M simple). Hence the points represent M.

*(⇐) from matroid representation to orthogonal representation.*
- Take normals n_l = p × q for two points of each flat. Then apply Hsu's Lemma 1 (dual shear p ↦ Tp, n ↦ T^{−T}n with generic T), which removes the coincidences [p] = [n] and the accidental orthogonalities.
- I checked the identity behind it: (Tp)^T(T^{−T}n) = p^T n, and the obstructions are nonzero polynomial conditions in (t, s). Over an infinite field a good choice exists.

*Hardness.* The map M ↦ G_M is polynomial time and gives bipartite graphs without 4-cycles (two points share at most one flat).
- Rank-3 matroid realizability over R is ∃R-complete (Mnëv 1988; Shor 1991).
- Rank-3 matroid realizability over Q is many-one equivalent to HTP(Q) (Sturmfels, Bull. AMS 17, 1987, via von Staudt constructions; quoted, not reread).

*Membership.*
- Over R: the realizability condition is an existential first-order sentence over R, so the problem lies in ∃R (AOW11 already note this).
- Over Q: enumerate rational vectors.
- Cubic grid ⇔ rational: scale each rational vector by its sup-norm, then clear denominators (Hsu Prop. 8). Conversely a grid embedding is rational.

∎

**Relation to the ∃R compendium.** Schaefer–Cardinal–Miltzow (arXiv 2407.18006) list CG-Open16, "Representing Graph with Orthogonal Vectors in R³", as open. Their version asks only for n distinct vectors, with no restriction on non-adjacent vertices. Distinct vectors may be parallel, so that version is not the direction-injective one. Theorem B settles the direction-injective and faithful variants, which are the ones relevant to Kochen–Specker rays. The compendium's literal version remains open: closed conditions cannot force non-parallelism, so the reduction does not transfer.

**Status.**
- PROVED: the Hsu step is verified by me; Mnëv/Shor/Sturmfels are classical and cited.
- The undecidability clause in part 2 is CONDITIONAL on Bhargava–Burungale (not a Hexagon work, unrefereed).
- The number-field clause is CONDITIONAL on 2612.00096.

**Credit.** Hexagon 2612.00181, Chia Chuan Hsu (AI-assisted, GPT-6.2 Sol). The cubic-grid counterexample G2 and Prop. 6 are theirs. The complexity corollaries are ours.

**Prior-art check.**
- Done: web search found no undecidability or ∃R statement for orthogonal embeddings.
- The compendium (read locally via pdftotext) lists the problem as open, with only ∃R membership known.
- Not checked: Peeters-type papers on orthogonality dimension over finite fields, which are not the same question.

**Manin link.** This is one more HTP(Q)-complete geometric family next to 2612.00619 (rational lines on smooth hypersurfaces) and LEU Thm 3 (Q-local retraction onto S²). By Lee–Vakil and Hsu Thm 3, it is also scheme-universal, like our "every projective scheme is a scheme of lines".

---

## III.C. Three 4-cells: rational retraction onto S² is decidable on nonsingular nets, with a count of maps

**Setting.**
- X' = S²_0 ∨ … ∨ S²_{s−1} ∪ three 4-cells, attached by Σ_i (S_j)_ii η_i + Σ_{i<k} (S_j)_ik [ι_i, ι_k] as in LEU §3.
- F_j(z) = z^T S_j z, so z∪z = (F_1, F_2, F_3)(z) up to sign, and V = {F = 0} ⊂ P^{s−1}.
- **NS** is the class where V is a nonsingular complete intersection of codimension 3. NS is decidable by the Jacobian criterion.

**Theorem C.** Let X' ∈ NS with s = b_2(X') ≥ 22. The following are equivalent and decidable:
- (a) S²_0 → (S²_0)_Q extends over X' (rational retraction);
- (b) some map X' → S² has nonzero degree on S²_0;
- (c) V(R) ≠ ∅.

Moreover, for any real zero z⁰ ∈ R^s \ {0} of F, and any w ∈ C_c supported in a small enough neighbourhood of z⁰:

 Σ_{z ∈ Z^s, z∪z = 0} w(z/P) = S·J·P^{s−6} + O(P^{s−6−δ}), with S·J > 0 when w(z⁰) > 0.

So the integral classes z ∈ H²(X';Z) with z∪z = 0 grow like P^{s−6} in every real direction allowed by V. These classes are the images of [X', S²] (the map [X',S²] → {z : z² = 0} is surjective because S² → P_3S² is 4-connected).

**Proof.**

*Equivalences.*
- (a) ⇔ there is z ∈ Q^s with z_0 = 1 and F(z) = 0 (LEU Thm 1 with R = Q) ⇔ V(Q) has a point with z_0 ≠ 0.
- (b) ⇔ there is an integral z with F(z) = 0 and z_0 ≠ 0 (the degree on S²_0 is z_0; surjectivity as above). By scaling, (a) ⇔ (b).
- (b) ⇒ (c) is trivial.

*(c) ⇒ (b).*
1. V is a nonsingular complete intersection of dimension s−4 ≥ 18, hence connected and so irreducible.
2. Its homogeneous ideal (F_1, F_2, F_3) is saturated and contains no linear form, so V ⊄ {z_0 = 0}.
3. V is nonsingular, so every real point is smooth, and V(R) is a real manifold of dimension s−4. It is therefore Zariski dense in V. Choose z⁰ ∈ V(R) with z⁰_0 ≠ 0.
4. Molla's Theorem 1.1 applies with w ≥ 0 supported near z⁰ and w(z⁰) > 0.
   - S > 0: by Birch–Lewis/Schuur, three quadratic forms in ≥ 13 variables over Q_p have a nontrivial common zero, which is a smooth point of V. Molla Lemma 9.1 then gives S > 0.
   - J > 0: z⁰ is a nonsingular real zero.
5. So for large P there are integral z with F(z) = 0 and z/P near z⁰, hence z_0 ≠ 0. This gives (b).

*Decidability.* (c) is decidable by Tarski. In fact the whole equivalence uses only the Hasse principle, which Heath-Brown [HB17, quoted in Molla §1] gives already for s ≥ 19 (with weak approximation, which replaces step 5). The counting formula is Molla's Theorem 1.1 restated. ∎

**Status.**
- Decidability for s ≥ 19 is PROVED modulo Heath-Brown 2017 (published, quoted via Molla, not reread).
- The asymptotic count, and the self-contained route for s ≥ 22, are CONDITIONAL on Molla 2611.01222, Thm 1.1 and Lemma 9.1 (unrefereed Hexagon deposit).

**Credit.** Hexagon 2611.01222, Esrafil Ali Molla.

**Prior-art check.**
- The repo has pairs (ImmersionCutoffExtensions/TwoQuadraticEquations.md, D1–D4, integral and congruence versions) and nothing on three rows or on rational retraction.
- The topological translation is ours. Its arithmetic content is Heath-Brown and Molla.

**What it does NOT give (OPEN).**
- Integral retraction (z_0 = 1 exactly) with three cells. That needs an individual inhomogeneous three-quadric asymptotic, which Molla explicitly does not have. Pierce–Schindler–Wood give it only for almost all targets.
- The fewest 4-cells count s0 is unchanged: between 2 and 1771 classically, ≤ 83 conditional on Sun.
- Exchange rate: one 4-cell = one quadratic row. For rational retraction, one cell is decidable (Hasse–Minkowski); two cells are decidable on smooth pencils with s ≥ 8 (Heath-Brown 2018, Hasse principle); three cells are decidable on NS with s ≥ 19.
- So the "rational fewest-4-cells" question is: least c such that rational retraction with c cells (no smoothness assumption) is HTP(Q)-hard. Conjecturally c ≥ 3 (Colliot-Thélène for dP4 would make two-cell instances decidable). Open.

---

## III.D. Left unknowns (removed)

BLIN_r undecidable for r ≥ 6 via Sun–Xie (Hexagon 2612.00568) is already in [SunXieBilinearCrossovers](../SunXieBilinearCrossovers); see also [FewLeftUnknownsPinning](../FewLeftUnknownsPinning). Not claimed here. Sun–Xie does not help the fewest-4-cells count: the degree of their polynomial is huge.

---

## No-gos / kills
- 2612.00478 (cartographic recognition: decidable for n ≤ 4, undecidable for n ≥ 6, n = 5 open). The undecidability is Novikov's, and n = 5 is exactly PL S⁴ recognition. No Manin input.
- 2611.01476 (local Hurewicz depth). Undecidability of depth ≥ n is plain Novikov–Adian via cones on links. No crossover.
- Minimal N for scheme of lines: no Hexagon work in the catalogue bears on it.


# Part IV. Complexity, algorithms and constraint satisfaction

Conventions. EXT(Y,d), cases (0)/(F)/(FH)/(FN)/(QH)/(N), strips and gadgets 1.1–1.2, Lemmas 1–2 are those of [BoundedWidthExtension/README.md](../BoundedWidthExtension/README.md). Raw systems, frames, centre compilation and the two-term chain are those of [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §1 and §3. FPR_Ω is fixed-point logic with counting and rank operators over F_p for p ∈ Ω. FPC = FPR_∅.

---

## X1. Finite-homotopy extension problems and rank logic

**Credit.** Hexagon 2612.00515 (Qian Peng, Peiwei Wu, "A prime-field rank logic dichotomy for finite-template CSPs", authorship mode "mixed"). Hexagon 2612.00447 (Peng–Wu, "Permutation transporters and bounded cohomological width", mixed). Hexagon 2612.00516 (Peiwei Wu et al., "Bounded-degree Cutting Planes refutations for tractable finite-domain CSPs", mixed). Manin side: BoundedWidthExtension (Lemmas 1–2, §2 strict Mal'cev operation, §4 hardness gadget).

**Setting.** Y is a fixed finite simply connected simplicial complex, d ≥ 3, and W = P_{d-1}Y is in case (F), so all π_i(Y), i < d, are finite and not all zero. An input is an ordered simplicial pair (X, A) with dim X ≤ d and a simplicial f: A → Y, encoded as an unordered relational structure. It has one sort of q-simplices for each q ≤ d, the face relations ∂_i (i-th face for the vertex order of the simplex), and a unary mark M_σ for each simplex σ of W in the image of A → Y → W. Every finite family of such pairs is FO-recognisable.

**Theorem X1.**
(a) *(Unconditional.)* There is a finite multisorted template 𝕎 = 𝕎_{Y,d} of finite signature with EXT(Y,d) = CSP(𝕎) ∩ {well-formed inputs}. Its core has a WNU polymorphism iff W is an H-space.
(b) *(Unconditional, given Grädel–Pakusa 2019.)* Suppose a prime p divides |π_k(Y)| for some k < d. Then every FPR_Ω sentence defining EXT(Y,d) has p ∈ Ω. In particular EXT(Y,d) is never definable in FPC in case (F), even in case (FH), where it is in P (indeed coMod_mL-complete, BoundedWidthExtension Thm 3).
(c) *(Unconditional, given Grädel–Pakusa.)* In case (FN), EXT(Y,d) is not definable in FPR (any finite Ω).
(d) *(CONDITIONAL on 2612.00515 Thm 1.2, which rests on 2612.00447.)* In case (FH), EXT(Y,d) is definable in FPR_{P(n)}, with one inflationary fixed point and solvability quantifiers, where n = |core 𝕎| and P(n) = primes ≤ n. Together with (c): **in case (F), EXT(Y,d) ∈ FPR ⟺ W is an H-space.**
(e) *(CONDITIONAL on 2612.00447.)* In case (FH) there is k = k(Y,d) such that Ó Conghaile's cohomological k-consistency decides EXT(Y,d). So one uniform local algorithm replaces the special iterated Z/q-linear-algebra algorithm of BoundedWidthExtension §4.
(f) *(CONDITIONAL on 2612.00516.)* In case (FH), every non-extendable (X, A, f) has a Cutting Planes refutation of bounded degree D(Y,d) and polynomial binary size, over the one-hot indicators "simplex τ of X goes to simplex ω of W".

**Proof.**
*(a) Template.* Case (F): W has a minimal Kan model with finitely many simplices in each dimension. 𝕎 has sorts W_q for q ≤ d, face relations {(ω, ∂_iω)}, and singleton unary relations {ω} for the finitely many marked values. As in BoundedWidthExtension §2:
- vertices of A are ordered by their images and the rest by input order, so A → W is simplicial for ordered complexes;
- f extends to X → Y iff it extends to X → W, because (W, Y) is d-connected and dim X ≤ d;
- since W is Kan, a continuous extension rel A exists iff a simplicial one does.

A simplicial extension is exactly a homomorphism of the input structure to 𝕎. A multisorted template becomes single-sorted by taking the disjoint union of the sorts with sort predicates. A Mal'cev operation on each sort extends to the union: on a mixed triple, return z if x = y, return x if y = z, and return x otherwise. These choices satisfy the Mal'cev identities, and no relation tuple ever mixes sorts in one coordinate.

*(FH ⇒ WNU).* BoundedWidthExtension §2 builds a strict simplicial t: W³ → W with t(x,x,z) = z and t(x,y,y) = x. It is a polymorphism of the face relations (it is simplicial) and of the singletons (t(x,x,x) = x). So 𝕎 has a Mal'cev polymorphism. If r: 𝕎 → C is a retraction onto the core, then r∘t restricted to C is a Mal'cev polymorphism of C. A Mal'cev term is Taylor, and an idempotent Taylor algebra has a WNU term (Maróti–McKenzie). So core(𝕎) has a WNU.

*(FN ⇒ no WNU).* By BoundedWidthExtension Lemma 2, take disjoint nonempty P_0, P_1 ⊆ P = ∏_j π_j(W). For every m and every ρ ⊆ {0,1}^m, the relation ρ̂ is the restriction set R_G of a complex G of dimension ≤ d whose boundary consists of copies of V. R_G is the projection to the boundary copies of the homomorphism set of G (with its marks) to 𝕎, followed by the homotopy-class map. The domain "maps V → W" is pp-definable as a tuple of simplices. "Homotopic" is pp-definable through the cylinder V × I. So 𝕎 pp-interprets the Boolean structure with domain P_0 ∪ P_1 modulo the equivalence ρ̂_= = P_0² ∪ P_1² and all relations ρ̂, that is, the structure with every Boolean relation. That structure has no Taylor polymorphism. Taylor polymorphisms (height-1 identities) are preserved under pp-interpretations (Barto–Opršal–Pinsker), so 𝕎 has none, and its core has no WNU. ∎(a)

*(b) FO-reduction from CSP(T_{C_p,3}).* Here T_{C_p,3} is the template on F_p whose relations are all cosets of subgroups of F_p^a, a ≤ 3. Fix 0 ≠ g ∈ π_k(Y) of order p. Given an instance J, an FO-interpretation I_J builds a complex as follows:
- For each element a of J: one sphere S^k_a, with a (k+1)-cell attached along p·[S^k_a]. This forces x_a ∈ π_k(Y)[p].
- For each constraint "(x_a, x_b, x_c) ∈ coset {Lx = b}": L is a fixed F_p-matrix and b a fixed vector. Use one copy of the fixed linear gadget of 1.1 imposing Lx = b·g. It consists of extra (k+1)-cells attached along integer combinations of fresh spheres, with a marked sphere carrying g.
- Each gadget sphere is joined to S^k_a by a cylinder S^k × I. The cylinder's end simplices are defined to be the simplices of S^k_a, so no quotient is needed.

All simplices are tuples (constraint, simplex of a fixed gadget) or (element, simplex of a fixed sphere or cylinder). Faces and vertex orders are given by fixed tables, so the construction is a (multi-dimensional, quotient-free) FO-interpretation.

Correctness is the argument of BoundedWidthExtension §4:
- π_k(Y)[p] ≅ F_p^s with s ≥ 1.
- A solution over F_p^s gives one over F_p by applying a functional φ with φ(g) = 1.
- An F_p-solution x gives the solution x·g.
- An assignment extends over the cells iff the linear relations hold (1.1).

FPR_Ω is closed under FO-interpretations, and the characteristic of each rank operator is preserved (this closure is used verbatim in 2612.00515 §4). So an FPR_Ω definition of EXT pulls back to one of CSP(T_{C_p,3}). By Grädel–Pakusa (JSL 84 (2019), Thm 3.3 and Lemmas 3.17–3.18, as packaged in 2612.00515 Lemma 4.1, whose proof I read), that forces p ∈ Ω. In case (F) some π_k is finite and nonzero, so such a p exists, and FPC = FPR_∅ fails. ∎(b)

*(c).* In case (FN), compose two quotient-free FO-reductions.
1. CSP(T_{C_q,3}) → a Boolean CSP with a fixed finite list of relations: encode F_q in ⌈log₂ q⌉ bits and add a validity relation.
2. That Boolean CSP → EXT: use the gadgets G_ρ of Lemma 2, with variables as copies of V linked by cylinders V × I.

Lemma 2 and homotopy extension give correctness. This works for every prime q. A defining FPR sentence uses only finitely many characteristics, so take q outside them and apply (b)'s Grädel–Pakusa step. ∎(c)

*(d), (e), (f).* By (a), core(𝕎) has a WNU in case (FH). Apply 2612.00515 Thm 1.2 ((1) ⇒ (2) ⇒ (3)) to CSP(𝕎), then intersect with the FO-definable well-formedness condition. The same argument with 2612.00447 gives (e), and with 2612.00516 gives (f). Item (f) needs no well-formedness, since it concerns refutations. ∎

**Status.** (a), (b), (c): PROVED. They use BoundedWidthExtension Lemmas 1–2 and §2 (this repository, written and self-checked), Grädel–Pakusa (published), Barto–Opršal–Pinsker and Maróti–McKenzie. (d), (e), (f): CONDITIONAL on 2612.00515 Thm 1.1/1.2, 2612.00447 main theorem and 2612.00516 main theorem respectively; none of these was verified beyond the statements and §4 of 2612.00515. Weakest own step: (a) needs the strict t of §2 to be a genuine simplicial map W³ → W on the chosen minimal model, which is BoundedWidthExtension's own weakest step (a).

**Prior-art check.** Clone grep (Taylor/Lifting/BoundedWidth/Hexagon* folders) found nothing on rank logic, FPC or Coh_k for extension problems. One web search ("homotopy extension problem … rank logic") found only Manin's paper and generic CSP-logic papers; the closest is Beikmohammadi–Bulatov arXiv 2512.05120 (discrete homotopy and PCSP), which is a different question. Light check: novelty provisional.

**Open (ammunition).** *Exact prime spectrum conjecture:* in case (FH), EXT ∈ FPR_Ω iff Ω ⊇ {p : p divides |π_i(Y)| for some i < d}. "Only if" is (b). For "if", 2612.00515 gives primes ≤ |core 𝕎|, which is far larger. The complexity analogue holds: coMod_mL with exactly m = the product of those primes (BoundedWidthExtension Thm 3). A proof would need the torsor sizes in the transporter induction of 2612.00447 to be products of the |π_i|, plausible since the Mal'cev algebra here is a central-extension tower with abelian layers π_i.

---

## X3. Manin's fixed bilinear problem over C and over R: HN-complete, in AM, and an ∃R / HN split read off from real places of the centre

**Credit.** Hexagon 2611.01018 ("Hilbert's Nullstellensatz is in AM from a zero-free half-plane of Dedekind zeta functions, after Koiran"; authorship "no-human-author-claimed", sponsor F. Alderliefste; the text says GPT-6 Astra / Claude, "No human has checked it"). Manin side: ManinExtensions §1 (centre compilation) and §3 (two-term chain).

**Setting.** B: U × V → W is a fixed nonzero Z-bilinear map of finite free lattices. For a field K ⊇ Q, RAW_K(B) is the problem: given integers a_ij and integral right sides c ∈ W, is a raw system Σ a_ij B(u_i, v_j) = c solvable with u_i ∈ U_K, v_j ∈ V_K? HN is solvability over C of integer polynomial systems; ETR is solvability over R. Let Z_Q be the centre of the adjoint algebra of the radical quotient B̄ over Q (a nonzero finite-dimensional commutative Q-algebra), with Z_Q^red ≅ ∏ K_i number fields.

**Theorem X3.**
(i) RAW_C(B) is polynomial-time equivalent to HN, for every nonzero B. Hence it is NP-hard, it lies in AM ⊆ Π₂^p granted Hu's or Cureton–Thorner's zero-free half-plane (2611.01018 Cor. C) or GRH (Koiran), and it is not coNP-hard unless PH collapses to Σ₂^p.
(ii) If some K_i has a real embedding, RAW_R(B) is ∃R-complete. If every K_i is totally imaginary, RAW_R(B) is HN-hard and in ∃R. For Gaussian multiplication on Z[i] it is HN-complete.
(iii) Restricted to the two-term ±1 equations of ManinExtensions §3, with primal pathwidth ≤ w(B), RAW_C(B) is still NP-hard (and in AM conditionally). Compare the same bounded-pathwidth syntax over Z (c.e.-complete, ManinExtensions Thm 3) and over any finite image (P, by dynamic programming).

**Proof.**
*Upper bounds.* A raw instance is an integer bilinear polynomial system in the coordinates, so it is an HN instance (over C) or an ETR instance (over R) of linear size.

*Compiler over a field K of characteristic 0.* ManinExtensions §1 (domain case) works verbatim over a field. Radicals are quotiented out and lifts are free. The frame equations B(a_i, b_j) = B(e_i, f_j), with e, f bases of the radical quotients, force a, b to be bases, giving A, D ∈ GL with B(Au, Dv) = B(u, v); the Noetherian step is not needed over a field. The adjoint algebra is defined by linear equations over Q, so Adj_K = Adj_Q ⊗ K and its centre is Z_K = Z_Q ⊗ K. Choose rational generators of Adj_Q, clear denominators, and write their fixed columns in the frame with integer coefficients.

Each centre variable is stored as the columns (P a_i, Q b_j). It is subjected to the adjoint tests B(P a_i, b_j) = B(a_i, Q b_j) and to commutation against the generators. Products X·Y = Z are compiled by B(P_Y a_i, Q_X b_j) = B(P_Z a_i, b_j). Addition is compiled by the two-shift identity of §3, and integer constants by frame column tests. Every right side is integral (c_ij = B(e_i, f_j) or 0).

Normalising by (A, D) is an automorphism of Adj_K fixing the scalars, so an integer polynomial system S has a raw solution iff S has a solution in Z_K. The direction from Z_K to raw: put frames = bases and P = Q = the centre element.

*(i).* Z_C is a nonzero finite-dimensional commutative C-algebra (it contains C·1, and B ≠ 0 forces B̄ ≠ 0), so it is a product of local Artinian algebras with residue field C.
- S solvable over C ⇒ the scalar solution z·1 ∈ Z_C solves S.
- A Z_C-solution maps to a C-solution under any residue map.

So HN ≤_p RAW_C(B), and RAW_C(B) ≤_p HN by the upper bound. Then 2611.01018 Thm A plus Thm B or Cor. C gives HN ∈ AM. The PH remark is standard: coNP ⊆ AM implies PH = Σ₂^p (Boppana–Håstad–Zachos).

*(ii).* Z_R = Z_Q ⊗ R is a product of local Artinian R-algebras L. The residue fields of L are R at real places of the K_i and C at complex places.
- *Some residue field is R.* If S has a real solution z, the scalar solution z·1 works. A Z_R-solution projects to that real residue field. So ETR ≤_p RAW_R(B).
- *All residue fields are C.* In each L the polynomial x² + 1 has a simple root mod the maximal ideal, so Hensel's lemma gives j ∈ L with j² = −1 exactly. Then R[j] ≅ C is a coefficient field, and z ↦ (z via R[j_L])_L is an R-algebra map C → Z_R. So a complex solution of S gives a Z_R-solution, and a Z_R-solution gives a complex one through any residue map. Hence HN ≤_p RAW_R(B).

For Gaussian multiplication: adjoint pairs are (P(u), Q(v)) = (λu, λv), so the centre is Q(i). Moreover RAW_R(B) literally is bilinear systems over C with Z[i] data, which lies in HN. ∎(ii)

*(iii).* Self-contained version of Plaisted's reduction (NP-hardness of a common root of two sparse polynomials: Plaisted 1977 and TCS 31 (1984), Thm 3.3). Let a 3-CNF on n variables be given. Assign distinct primes p_1, …, p_n = O(n log n) and put N = ∏ p_i. Every root of x^N − 1 is ζ^k with ζ = e^{2πi/N}; read k as the assignment "x_i is true iff p_i | k". For a literal define:
- x_i: the factor x^{N/p_i} − 1, which vanishes at ζ^k iff p_i | k;
- ¬x_i: the factor Σ_{j<p_i} x^{jN/p_i}, which vanishes iff p_i ∤ k.

For each clause let f_C be the product of its three factors: at most p³ monomials, exponents in binary. Then {x^N − 1 = 0, f_C = 0 for all C} has a complex root iff the CNF is satisfiable (by CRT every assignment is some k).

Compile into the bounded-pathwidth chain of ManinExtensions §3, run over Z_C. Each cell carries the centre variable x, a running power and a running product or sum along its frame. Square-and-multiply chains for x^e use O(log e) cells. Every gate costs ≤ 2 pairing terms with ±1 coefficients, and the bags are two adjacent templates. By the compiler argument with Z_C, solvability is equivalent to a common complex root. ∎

**Status.** (i) reductions PROVED; the AM membership is CONDITIONAL on 2611.01018 (Thm A plus Hu 2026 or Cureton–Thorner 2026, unrefereed; or GRH via Koiran 1996, published). Only the statements of 2611.01018 §1 were read; its route is Koiran's and the AM step is its Prop. 17.2 of 2611.00987, not checked. (ii) PROVED; whether the totally imaginary case is ∃R-hard or in HN is OPEN in general. (iii) PROVED, given ManinExtensions §3 (own, written).

**Prior-art check.** Clone: BilinearComplexityTrichotomy, ManinGeometryAndConstraints/Languages and the Top30 RankCompletion files treat Z, finite rings and hidden scalar outputs; nothing on RAW over C or R or on HN/AM (grep "Nullstellensatz" found nothing in the Manin folders). The Hexagon catalogue has no fixed-B field ladder. Web: Plaisted gcd NP-hardness confirmed via citations (arXiv 2606.12144, Plaisted TCS 1984). Novelty provisional.

**Ammunition.** For a fixed nonzero integral B the field ladder is:
- finite images: NP-complete, P at bounded pathwidth (prior);
- C: HN-complete, NP-hard even at bounded pathwidth, AM (conditional);
- R: ∃R-complete or HN-hard, according to the real places of the centre;
- Z: c.e.-complete even at bounded pathwidth.

The real places of Z_Q are the new invariant deciding R-complexity. Is RAW_Q(B) equivalent to HTP(Q) for every nonzero B? The same compiler gives HTP(Q)-hardness whenever some K_i = Q, since the residue map lands in Q. Membership is immediate.

---

## Manin-internal results found on the way (no fresh Hexagon partner; ammunition only)

**M1. Bit-budget ladder at bounded pathwidth, for every nonzero integral B** (uses Yu 2612.00279 only through our ShortProofNPEqualsD; already crossed, so not counted). Take the two-term ±1 raw systems of ManinExtensions Thm 3 at pathwidth ≤ w(B):

| bound on all entries | complexity |
|---|---|
| \|entry\| ≤ N, N unary | P |
| K bits, K unary | NP-complete |
| K bits, K binary | NEXP-complete |
| none | c.e.-complete (Thm 3) |

*Proof sketch.*
- P: dynamic programming with (2N+1)^{O(1)} states per bag.
- Hardness: the chain builds the integer inputs by doubling chains of length equal to their bit length. The terminal template evaluates the fixed predicate F_L of ShortNPD Thm 2 (NP rows, witness Õ(t^16) bits). For NEXP, use the universal version U(e, x, t) with t in binary. Uniformity in t holds because S = poly(t) enters the tableau conditions only as a numeric parameter of Diophantine powers (ShortNPD §6), with witness poly(t) bits.
- Honest solutions use standard frames and centre columns T·e_i, so the budget is met. Soundness ignores the budget.

Unlike BitBoundedPairings (dot product, r ≥ 3, unbounded width), this holds for every nonzero integral B and at bounded pathwidth. Status: sketch-level PROVED. The weakest step is uniformity of ShortNPD Thm 2 in a binary time bound (not written out).

**KILLED.** "Finite nonzero image ⇒ NP-complete; bounded pathwidth ⇒ P": prior art, [Top10CrossoverProofs/BilinearComplexityTrichotomy.md](../Top10CrossoverProofs/BilinearComplexityTrichotomy.md) and [ManinThresholdCompanions/HomogeneousBilinear.md](../ManinThresholdCompanions/HomogeneousBilinear.md) §8. The only addition, non-definability in FPR (via the same Grädel–Pakusa pull-back as X1(c), with frames copied per element and tied by equalities), is a one-line remark.


