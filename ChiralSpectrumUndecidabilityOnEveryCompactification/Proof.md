# Chiral spectra of D6-branes on arbitrary integral 3-cycles of a fixed orientifold: where the problem is decidable and where it is not

Written proof, not independently audited. Pure mathematics; no computation is used.

Status labels: PROVED (full proof here), KNOWN (cited), CONDITIONAL (on a named statement), OPEN.

---

## 0. Setting

**Geometry (fixed throughout).** X is a compact oriented 6-manifold with an orientation-reversing involution σ (for a Calabi–Yau threefold: an antiholomorphic involution, the type IIA orientifold action). Put

- L = H₃(X, ℤ)/torsion, with the intersection form ω (alternating, unimodular by Poincaré duality), rank L = b₃ = 2r;
- σ_* : L → L, with σ_*² = 1 and ω(σx, σy) = −ω(x, y) (σ reverses orientation). Write σ for σ_*.
- L₊ = ker(σ − 1), L₋ = ker(σ + 1).

**Lemma 0.1. PROVED.** L₊ and L₋ are Lagrangian, both of rank r, and ω restricts to a non-degenerate pairing β : L₊ × L₋ → ℤ, β(u, v) = ω(u, v). For a Calabi–Yau threefold, r = h^{2,1} + 1.

*Proof.* For x, y ∈ L₊, ω(x, y) = ω(σx, σy) = −ω(x, y), so ω(x, y) = 0; likewise on L₋. Over ℚ, L_ℚ = L₊,ℚ ⊕ L₋,ℚ and ω is non-degenerate, so each summand is a maximal isotropic subspace paired perfectly with the other; hence both have dimension r and β is non-degenerate. For a CY threefold b₃ = 2h^{2,1} + 2. □

**Fixed physical data.** The O6-plane class o = [O6] ∈ L₊; the tadpole class Q ∈ L₊ (standard normalisation Q = 4o; we only use Q ≠ 0); a finite set P ⊂ L of K-theory probe classes; optionally a calibration functional φ : L → ℝ with φ∘σ = φ and φ(o) > 0 (φ(Π) = ∫_Π Re Ω). A stack is a **brane** if φ(Π) > 0 and an **anti-brane** if φ(Π) < 0. We assume

(H) there is t ∈ L with (1 + σ)t = Q and ω(t, p) ∈ 2ℤ for all p ∈ P

(the orientifold admits at least one charge-consistent configuration, anti-branes allowed).

**Stacks.** A configuration is a list of stacks a = 1, …, K with ranks N_a ∈ ℤ_{>0} and classes Π_a ∈ L. "General classes" means every class in L is allowed: every integral 3-class of a closed oriented 6-manifold is represented by an embedded oriented submanifold (Thom), so no further restriction is imposed. The intersection data are

  I_ab = ω(Π_a, Π_b), I_ab′ = ω(Π_a, σΠ_b), I_aa′ = ω(Π_a, σΠ_a), I_aO = ω(Π_a, o).

The chiral spectrum of ∏U(N_a) is (standard table; see the companion package PriorArtAndRulesForBraneLandscapeDecidability and Blumenhagen–Cvetič–Langacker–Shiu, hep-th/0502005): (N_a, N̄_b) with multiplicity I_ab, (N_a, N_b) with I_ab′, symmetric of U(N_a) with ½(I_aa′ − I_aO), antisymmetric with ½(I_aa′ + I_aO). For N_a ≥ 2 the representation content and the integers (I_ab, I_ab′, I_aa′, I_aO) determine each other; for N_a = 1 see Remark 1.3.

**Constraints.** RR tadpole: Σ_a N_a(Π_a + σΠ_a) = Q. K-theory: Σ_a N_a ω(Π_a, p) ∈ 2ℤ for every p ∈ P.

**Decision problems** (the geometry is fixed; the input is the gauge group and the spectrum).

- FULL: input K, (N_a), and all I_ab (a < b), I_ab′ (a ≤ b), I_aO. Question: is there a configuration (Π_a) with exactly these intersection numbers satisfying tadpole and K-theory? Anti-branes allowed.
- FULL⁺: as FULL, all stacks branes (φ rational, i.e. φ(L) ⊂ ℚ after scaling).
- VIS_a: stacks split into visible V (all data among V prescribed, as in FULL) and a hidden sector that is completely free (any number of hidden stacks, any classes, any intersections with V); tadpole and K-theory on the total configuration.
- VIS_b: hidden stacks H with given ranks; data among V and between V and H prescribed; data among H free.
- PART (partial spectrum): a set E of listed pairs of stacks; for {a, b} ∈ E both I_ab and I_ab′ are prescribed; unlisted pairs are unconstrained; I_aa′, I_aO prescribed for a chosen subset of stacks. Tadpole and K-theory on the whole configuration.

All problems are in Σ⁰₁ (search over integer configurations).

---

## 1. Even/odd coordinates

For a class Π put x = Π + σΠ ∈ L₊ and y = Π − σΠ ∈ L₋.

**Lemma 1.1. PROVED.**
(a) Π ↦ (x, y) is injective with image L̃ = {(x, y) ∈ L₊ × L₋ : x + y ∈ 2L}. In particular 2L ⊆ L₊ ⊕ L₋, and in suitable bases of L₊ ≅ ℤ^r, L₋ ≅ ℤ^r the pairing is β(u, v) = uᵀGv with G = diag(1, …, 1, 2, …, 2).
(b) 4I_ab = β(x_a, y_b) − β(x_b, y_a), 4I_ab′ = −β(x_a, y_b) − β(x_b, y_a), 2I_aa′ = −β(x_a, y_a), 2I_aO = −β(o, y_a).
(c) Tadpole ⟺ Σ_a N_a x_a = Q. K-theory ⟺ Σ_a N_a ω(x_a + y_a, p) ∈ 4ℤ for all p ∈ P.
(d) If φ∘σ = φ then φ vanishes on L₋ and φ(Π) = ½φ(x).

*Proof.* (a) 2Π = x + y gives injectivity and the description of the image. For the elementary divisors: let f ∈ Hom(L₊, ℤ). By unimodularity there is z ∈ L with ω(u, z) = f(u) for all u ∈ L₊. Write 2z = z⁺ + z⁻ with z^± ∈ L_±; since ω(u, z⁺) = 0, β(u, z⁻) = 2f(u). So the cokernel of L₋ → Hom(L₊, ℤ), v ↦ β(·, v), is killed by 2, i.e. the elementary divisors of β lie in {1, 2}; take Smith bases. (b) Expand Π_a = ½(x_a + y_a), σΠ_b = ½(x_b − y_b), and use ω(L₊, L₊) = ω(L₋, L₋) = 0, ω(y, x) = −β(x, y). For I_aO use o ∈ L₊. (c) Π + σΠ = x. (d) φ(y) = φ(σy) = −φ(y) for y ∈ L₋. □

So the full intersection data of a configuration are exactly the K × K integer matrix

  M_ab := β(x_a, y_b)  (all a, b, diagonal included)

together with d_a := β(o, y_a): indeed β(x_a, y_b) = 2(I_ab − I_ab′) for a ≠ b, β(x_a, y_a) = −2I_aa′, β(o, y_a) = −2I_aO, and conversely. In matrix form, with X = (x_a) and Y = (y_a) as r × K integer matrices and Z := GY,

  M = XᵀZ,  XN = Q,  oᵀZ = dᵀ,

plus congruences (membership (x_a, y_a) ∈ L̃, K-theory), all of which depend only on (X, Y) modulo 4.

**Corollary 1.2 (rank bound). PROVED.** If a full spectrum is realisable on (X, σ), the "chirality matrix" C with C_ab = I_ab − I_ab′ (a ≠ b), C_aa = −I_aa′ has rank at most b₃/2 (= h^{2,1} + 1 for a CY threefold). *Proof.* M = 2C = XᵀZ with X of size r × K. □

**Remark 1.3 (U(1) stacks).** For N_a = 1 only the symmetric count s_a = ½(I_aa′ − I_aO) is visible. If Q = κo, then d_b = κ⁻¹Σ_a N_a M_ab by (c), so s_a = −¼M_aa + (4κ)⁻¹Σ_b N_b M_ba determines M_aa whenever N_a ≠ κ (in particular for N_a = 1, κ = 4). So in the standard normalisation the representation content always determines the full intersection data, and I_aO is redundant given the tadpole.

---

## 2. Theorem A: non-degenerate spectra are decidable on every orientifold

**Lemma 2.1 (orbit lemma). PROVED.** Given r, matrices X₀, W ∈ ℤ^{r×t}, a modulus m ≥ 1 and a finite set S ⊆ GL_r(ℤ/m), it is decidable whether some g ∈ GL_r(ℤ) satisfies gX₀ = W and (g mod m) ∈ S. If moreover vectors w_1, …, w_n ∈ ℤ^r, a rational row vector φ with φW ≠ 0, and finitely many strict affine inequalities in the numbers φ(gw_i) are given, it remains decidable whether such a g also satisfies them.

*Proof.* (1) Compute row Hermite normal forms U₀X₀ = H₀, U_W W = H_W (U₀, U_W ∈ GL_r(ℤ)). Two r × t integer matrices are left GL_r(ℤ)-equivalent iff their row Hermite normal forms coincide, so gX₀ = W is solvable iff H₀ = H_W =: H, and then the solutions are g = U_W⁻¹ h U₀ with h ∈ Stab(H).

(2) Write H = [H₁; 0] with H₁ ∈ ℤ^{s×t} of full row rank s. If hH = H, with h = [[h₁₁, h₁₂], [h₂₁, h₂₂]], then h₁₁H₁ = H₁ and h₂₁H₁ = 0; since H₁ has a right inverse over ℚ, h₁₁ = I, h₂₁ = 0. Hence Stab(H) = {[[I_s, A], [0, D]] : A ∈ ℤ^{s×(r−s)}, D ∈ GL_{r−s}(ℤ)}.

(3) The reductions mod m of these matrices are exactly the [[I, Ā], [0, D̄]] with det D̄ = ±1, because GL_n(ℤ) maps onto {D̄ ∈ GL_n(ℤ/m) : det D̄ = ±1} (SL_n(ℤ) → SL_n(ℤ/m) is onto, classical; add diag(−1, 1, …, 1)). So the congruence condition is a finite check over residue pairs (Ā, D̄).

(4) Positivity. Put θ = φU_W⁻¹ = (θ₁ | θ₂) (sizes s, r − s) and w_i′ = U₀w_i = (w_i′⁽¹⁾; w_i′⁽²⁾). Since φW = φU_W⁻¹H = θ₁H₁ ≠ 0, θ₁ ≠ 0. Then φ(gw_i) = θ₁w_i′⁽¹⁾ + λw_i′⁽²⁾ with λ = θ₁A + θ₂D. Let cℤ = θ₁ℤ^s (c > 0 rational). Fix residues (Ā, D̄). As A runs through Ā + mℤ^{s×(r−s)}, θ₁A runs through the coset θ₁Ā + mcℤ^{1×(r−s)}. The class of θ₂D modulo mcℤ^{1×(r−s)} depends only on D modulo N₀ := m·num(c)·den(θ₂), and by the surjectivity in (3) the residues mod N₀ of the D ∈ GL_{r−s}(ℤ) with D ≡ D̄ (mod m) are exactly the matrices mod N₀ that reduce to D̄ and have determinant ±1. So the admissible λ form a computable finite union of cosets λ_j + mcℤ^{1×(r−s)}. For each coset the question "is there ν ∈ ℤ^{r−s} such that λ = λ_j + mcν satisfies the given strict rational affine inequalities" is integer linear feasibility, decidable (Presburger arithmetic). If s = r the stabiliser is trivial and everything is a finite check. □

**Theorem A. PROVED.** For every fixed (L, ω, σ, o, Q, P) (and rational φ with φ(Q) ≠ 0), the problems FULL and FULL⁺ restricted to instances with rank M = r are decidable, uniformly. The same holds for VIS_a and VIS_b on instances whose visible matrix M_VV has rank r.

*Proof (FULL, FULL⁺).* Suppose (X, Y) realises the instance and rank M = r. Then X and Z = GY have rank r. Let Λ := Xᵀℤ^r ⊆ ℤ^K be the lattice spanned by the rows of X. Then Λ_ℚ ⊇ col_ℚ(M) and both have dimension r, so Λ_ℚ = E := col_ℚ(M); and every column of M equals Xᵀ(column of Z) ∈ Λ. Hence

  C₀ := (ℤ-span of the columns of M) ⊆ Λ ⊆ E ∩ ℤ^K.

C₀ has full rank in E, so there are finitely many such Λ, all computable. Fix one and a matrix X_Λ whose rows are a basis of Λ. The X with row lattice Λ are exactly X = gX_Λ, g ∈ GL_r(ℤ). Since Xᵀ is injective, Z is then unique: Z = g^{−T}Z_Λ where X_ΛᵀZ_Λ = M (Z_Λ is integral because C₀ ⊆ Λ). Now translate every remaining condition into a condition on g:

- Y = G⁻¹g^{−T}Z_Λ must be integral, (x_a, y_a) ∈ L̃, and the K-theory congruences hold: all depend only on g modulo m := 8|det G| (g^{−1} mod m is determined by g mod m). Let S_Λ ⊆ GL_r(ℤ/m) be the computable set of good residues.
- Tadpole: g·(X_ΛN) = Q.
- O6 data: oᵀZ = dᵀ ⟺ (g⁻¹o)ᵀZ_Λ = dᵀ. Z_Λ has rank r, so Z_Λᵀy = d has at most one solution y = y_o; if it has none, or y_o ∉ ℤ^r, discard Λ; otherwise the condition is g·y_o = o.
- Positivity (FULL⁺): φ(Π_a) = ½φ(gX_Λe_a) > 0 for all a.

This is exactly Lemma 2.1 with X₀ = [X_ΛN | y_o], W = [Q | o], S = S_Λ, w_a = X_Λe_a; the hypothesis φW ≠ 0 holds because φ(Q) ≠ 0. Conversely every g found gives a realisation. Run this for each of the finitely many Λ. □

*Proof (VIS_b, VIS_a).* For VIS_b with rank M_VV = r, run the argument on the visible stacks. A hidden stack h then satisfies β(x_h, y_v) = M_hv for all v ∈ V, i.e. (g⁻¹x_h)ᵀZ_Λ = M_{h,V}, which determines g⁻¹x_h =: ξ_h; and β(x_v, y_h) = M_vh for v ∈ V, i.e. X_Λᵀ(gᵀGy_h) = M_{V,h}, which determines gᵀGy_h =: ζ_h. So x_h = gξ_h and y_h = G⁻¹g^{−T}ζ_h; integrality, gluing and K-theory are again congruences on g, and the tadpole becomes g·(X_ΛN_V + Σ_h N_hξ_h) = Q. Hidden–hidden data are free by definition; Lemma 2.1 applies.

For VIS_a: given any visible configuration with total S_vis = Σ_{v∈V} N_vΠ_v, the hidden sector can be one stack of rank 1 and class t − S_vis with t as in (H) (choose t among the infinitely many solutions t + L₋′, L₋′ := {u ∈ L₋ : ω(u, p) ∈ 2ℤ ∀p}, so that t − S_vis ≠ 0); tadpole and K-theory then hold. So VIS_a with anti-branes allowed is the visible problem without tadpole and K-theory: Lemma 2.1 with X₀ = y_o, W = o. With all stacks required to be branes, the hidden completion exists iff either the visible configuration already satisfies tadpole and K-theory, or φ(S_vis) < φ(Q)/2 (every t from (H) has φ(t) = φ(Q)/2 since φ(L₋) = 0; a single hidden stack of class t − S_vis is then a brane). Both alternatives are instances of Lemma 2.1 (the second adds the strict inequality φ(g·X_ΛN_V) < φ(Q)). □

**Remark 2.2.** The proof uses the shape of the linear constraints: the tadpole and the O6 data say that g maps two fixed vectors to two fixed vectors. Proposition E below shows that complete bilinear data combined with arbitrary affine constraints would be undecidable, so this is not a formality.

---

## 3. Theorem B: the rigid case b₃ = 2

**Theorem B. PROVED.** If r = 1 (b₃ = 2; e.g. a rigid Calabi–Yau threefold, h^{2,1} = 0), all of FULL, FULL⁺, VIS_a, VIS_b and PART are decidable (with gluing, K-theory and, for the ⁺-versions, rational φ).

*Proof.* Here x_a, y_a are integers (after choosing generators of L₊, L₋) and β(x, y) = g₀xy with g₀ ∈ {±1, ±2}. Since Q ≠ 0, the vector x = (x_a) is non-zero.

FULL/FULL⁺: M = g₀ x yᵀ. If M ≠ 0, the factorisation of a rank-one integer matrix is unique up to x ↦ λx, y ↦ λ⁻¹y with λ ranging over the finitely many divisors of the content of a fixed primitive factor, so finitely many candidates are checked. If M = 0, then x_a y_b = 0 for all a, b and some x_a ≠ 0, so y = 0; then d = 0 is necessary and the rest (Σ N_a x_a = Q, congruences on x_a, signs of φ(x_a)) is an integer linear system with congruences and strict inequalities: decidable.

VIS_a: by §2 the hidden sector removes tadpole and K-theory (with positivity it adds the strict inequality φ(S_vis) < φ(Q)/2 or the visible tadpole); the visible block is handled exactly as FULL, except that x_V = 0 is now possible, in which case M_VV = 0 and the conditions on y_V are linear.

VIS_b: every visible–hidden datum is a single product g₀x_vy_h = M_vh or g₀x_hy_v = M_hv. If M_VV ≠ 0, the visible unknowns take finitely many values and all hidden equations become linear. If M_VV = 0, then x_V = 0 or y_V = 0 (if some x_v ≠ 0, all y_v vanish). In either branch the remaining visible–hidden equations are products of two unknowns equal to constants: an unknown occurring in an equation with non-zero right-hand side takes finitely many values (divisors), and an equation with right-hand side 0 is the disjunction "one factor is 0". This is a finite case split into integer linear systems with congruences (and strict inequalities): decidable.

PART: each listed equation has the form x_a y_b = c. Variables occurring in some equation with c ≠ 0 take finitely many values; the remaining listed equations are x_a y_b = 0, a finite disjunction; every branch is an integer linear system with congruences and strict inequalities. □

---

## 4. Theorem C: b₃ = 4

**Theorem C. PROVED.** If r = 2 (b₃ = 4; h^{2,1} = 1), FULL is decidable (anti-branes allowed), with gluing and K-theory congruences, for every (L, ω, σ, o, Q, P). FULL⁺ is decidable except possibly on the instances of case (b2) below. (VIS_a and VIS_b for r = 2 are decidable on non-degenerate visible blocks by Theorem A; the degenerate visible blocks are not treated here.)

*Proof.* Use M = XᵀZ, Z = GY ∈ Gℤ^{2×K}, XN = Q ≠ 0 (so X ≠ 0), oᵀZ = dᵀ. Let ρ = rank M. If ρ = 2, Theorem A applies. Let ρ ≤ 1.

(a) rank X = 1. Then X = wαᵀ with w ∈ ℤ² primitive, α ∈ ℤ^K, and Q = (αᵀN)w forces w = ±Q/cont(Q) and αᵀN = ±cont(Q) (two cases). If M ≠ 0, M = α(wᵀZ) has rank one and α is a rational multiple of a fixed primitive vector α₀ with αᵀN fixed, so α is determined (no solution if α₀ᵀN = 0). If M = 0, α is constrained only linearly. In both cases Z satisfies the linear equations wᵀZ = μᵀ (μ determined by M = αμᵀ, or μ = 0), oᵀZ = dᵀ, Z ∈ Gℤ^{2×K}, and congruences: an integer linear system with congruences (and, for FULL⁺, the strict inequalities α_aφ(w) > 0): decidable.

(b) rank X = 2. Then Xᵀ is injective and rank Z = ρ.
 (b0) Z = 0: then d = 0 and M = 0 are necessary, and X is constrained by XN = Q and congruences (and signs): integer linear feasibility.
 (b1) rank Z = 1 and Q, o linearly independent: Z = vγᵀ with v a generator of the line through the columns intersected with Gℤ², M = (Xᵀv)γᵀ determines γ up to finitely many scalings and then α := Xᵀv; oᵀv is determined by d = (oᵀv)γ (γ ≠ 0), and Qᵀv = Nᵀα by the tadpole. Two independent linear conditions determine v. For each of the finitely many candidates, X satisfies the linear system Xᵀv = α, XN = Q with congruences: decidable.
 (b2) rank Z = 1 and Q ∥ o (the physical case Q = 4o). As in (b1) everything is reduced to: v ∈ Gℤ² primitive in Gℤ² with oᵀv = κ (κ determined), then a linear system for X. Symmetry: let Γ be the group of h ∈ GL₂(ℤ) with h ≡ I mod m, m := 8|det G|, and ho = o. Each h ∈ Γ induces the automorphism (x, y) ↦ (hx, h*y), h* := G⁻¹h^{−T}G, of (L₊ × L₋, β): h* is integral and ≡ I mod 8 because det G | m; it preserves L̃, all congruences (which only see residues mod 4), the matrix M (β-invariance), the O6 data (β(o, h*y) = β(h⁻¹o, y) = β(o, y)) and the tadpole (hQ = Q since Q ∥ o). So it maps realisations to realisations, acting on v by v ↦ h^{−T}v. Choose a basis of L₊ with o = c·e₁. Then h = [[1, a], [0, 1]] with a ∈ mℤ, and h^{−T}(v₁, v₂) = (v₁, v₂ − av₁), while oᵀv = cv₁ = κ fixes v₁ = κ/c. If κ ≠ 0, the v on the line fall into finitely many Γ-orbits (v₂ mod mκ/c); if κ = 0, v = (0, v₂) is determined up to sign. For each orbit representative, X satisfies a linear system with congruences: decidable.

In (b2) the tadpole consequence Qᵀv = Nᵀα is a consistency check on κ (Q is a multiple of o). □

The case (b2) with positivity is left open because the calibration φ is not Γ-invariant.

---

## 5. Theorem D: partial spectra are Σ⁰₁-complete on every orientifold with b₃ ≥ 6

**Theorem D. PROVED.** Let (L, ω, σ, o, Q, P) be any orientifold lattice with r ≥ 3 (b₃ ≥ 6; for a CY threefold, h^{2,1} ≥ 2) satisfying (H). Then PART is Σ⁰₁-complete. More precisely, there is a computable map from finite Diophantine systems to PART instances such that the system is solvable iff the instance is realisable; the instances have one unlisted stack (a tadpole filler) and every other stack lies in at least one listed pair. Hardness holds already when every listed pair carries both multiplicities I_ab and I_ab′ (so it also holds for partial lists of representations).

The proof follows the frame idea (pin coordinates by pairing with a frame of stacks, multiply free coordinates), adapted to the orientifold: one cannot normalise frames by all of Sp(L), and the image pairings I_ab′ must be controlled. We work with **u-stacks** (classes in L₊) and **v-stacks** (classes in L₋): for a u-stack a and a v-stack b, Lemma 1.1(b) gives I_ab = β(Π_a, Π_b) and I_ab′ = −I_ab, so listing a pair costs exactly one bilinear equation.

**5.1 Elementary systems.** By the theorem of Matiyasevich (with Davis, Putnam, Robinson), solvability in integers of finite systems of equations of the three forms

  t_i = 1, t_k = t_i + t_j, t_k = −t_i t_j

is Σ⁰₁-complete (negation is t_k = −t_i·t₁ with t₁ = 1; a product is two negated products; every polynomial equation is a finite system of these).

**5.2 Frames and frame coordinates.** The instance contains u-frame stacks E_1, …, E_r and v-frame stacks F_1, …, F_r with the listed data (for all i, j)

  I(E_i, E_j) = I′(E_i, E_j) = 0, I(E_i, F_j) = 2δ_ij, I′(E_i, F_j) = −2δ_ij.

(F–F pairs are unlisted.) In any realisation, write x^E_i, y^E_i for the even/odd parts of E_i, etc. By Lemma 1.1(b) the data say β(x^E_i, y^F_j) = 8δ_ij, β(x^F_j, y^E_i) = 0 and β(x^E_i, y^E_j) = 0. The first shows that the x^E_i span L₊,ℚ and the y^F_j span L₋,ℚ; the third then gives y^E_j = 0. For every other stack S we define integer **frame coordinates**

  d_j(S) := β(x^S, y^F_j), e_i(S) := β(x^E_i, y^S).

Since x^S = Σ_i (d_i(S)/8) x^E_i and y^T = Σ_j (e_j(T)/8) y^F_j,

  β(x^S, y^T) = ⟨d(S), e(T)⟩ / 8  (standard dot product on ℤ^r).  (5.2.1)

**u-forcing.** For a stack S declared a u-stack, list the pairs (S, E_i) with I = I′ = 0. Their data give β(x^E_i, y^S) = 0 for all i, hence y^S = 0 and σΠ_S = Π_S. Then for any stack T, β(x^T, y^S) = 0, so for a u-stack S and any T, listing (S, T) with I(S, T) = 2κ, I′(S, T) = −2κ is equivalent (Lemma 1.1(b)) to

  ⟨d(S), e(T)⟩ = 64κ.  (5.2.2)

**Pins.** For a u-stack S, the pair (S, F_j) listed with I = 2p, I′ = −2p says d_j(S) = 8p. For any stack T paired with the u-frame, (E_i, T) listed with I = 2p, I′ = −2p says e_i(T) = 8p (using y^E_i = 0). Stacks T used on the right of (5.2.2) are called v-stacks; their even parts are never constrained and never used.

**Completeness frame.** Take Smith bases (e_i) of L₊, (e_i*) of L₋ with β(e_i, e_j*) = δ_iδ_ij, δ_i ∈ {1, 2} (Lemma 1.1(a)), and set E_i := e_i, F_j := (2/δ_j)e_j* (both integral classes). Then all frame data hold, and for a u-stack Π = Σ s_i e_i and a v-stack Π = Σ u_i e_i*: d(Π) = 8s, e(Π) = 4(δ_iu_i)_i.

**5.3 The scaled system.** We build a system 𝒢₀ of **dot-product constraints**: a finite set of "u-objects" with vectors D ∈ ℤ^r and "v-objects" with vectors F ∈ ℤ^r, some coordinates prescribed ("pinned"), and for some (u, v) pairs the value ⟨D, F⟩ prescribed. The PART instance realises the scaled system 𝒢 = 8𝒢₀: u-stack S with d(S) = 8D, v-stack T with e(T) = 8F; pins 8p; and (5.2.2) with κ equal to the 𝒢₀-value.

- Soundness: in any realisation, (d(S)/8, e(T)/8) is a solution of 𝒢₀ in (⅛ℤ)^r by (5.2.1)–(5.2.2).
- Completeness: if 𝒢₀ has an integer solution (D, F), the u-stacks Σ_i D_i e_i ∈ L₊ and v-stacks Σ_i (2F_i/δ_i)e_i* ∈ L₋ (integral since δ_i ∈ {1, 2}) give d = 8D, e = 4δ∘(2F/δ) = 8F, so all data hold.

Coordinates 4, …, r are pinned to 0 for every object (this is where r ≥ 3 is used: three coordinates carry the gadgets).

**5.4 Gadgets for 𝒢₀** (coordinates 1, 2, 3; e_1, e_2, e_3 the unit vectors). For every variable t and every type τ ∈ {u1, u2, u3, v1, v2, v3} there is a **carrier**:

  u-carrier of type i: D = t e_i + Σ_{j≠i} e_j; v-carrier of type j: F = −t e_j + Σ_{i≠j} e_i,

with the two entries "1" pinned and the t-entry free. **Links:** for i ≠ j, ⟨u_i-carrier(t), v_j-carrier(t′)⟩ = t − t′ + 1; prescribing the value 1 forces t = t′. The links u1–v2–u3–v1–u2–v3–u1 (a 6-cycle) force all six carriers of a variable to carry the same value. **Constant:** t = 1 by pinning the free entry of its u1-carrier to 1.

**Sum t_k = t_i + t_j.** A v-object S = (1, a, b) (first entry pinned), u-objects A = (t′, 1, 0) and B = (t″, 0, 1) (pins as displayed), with

  ⟨A, v2-carrier(t_i)⟩ = t′ − t_i = 0, ⟨B, v3-carrier(t_j)⟩ = t″ − t_j = 0,
  ⟨A, S⟩ = t′ + a = 0, ⟨B, S⟩ = t″ + b = 0, ⟨u1-carrier(t_k), S⟩ = t_k + a + b = 0.

These force t_k = t_i + t_j, and for any integer values they are satisfiable (a = −t_i, b = −t_j).

**Product t_k = −t_i t_j.** A v-object P = (p₁, p₂, 1) (third entry pinned), u-objects U = (t′, 1, 0), D = (1, 0, w), D′ = (0, 1, w′), with

  ⟨U, v2-carrier(t_i)⟩ = t′ − t_i = 0, ⟨D, v1-carrier(t_j)⟩ = w − t_j = 0, ⟨D′, v2-carrier(t_k)⟩ = w′ − t_k = 0,
  ⟨D, P⟩ = p₁ + w = 0, ⟨D′, P⟩ = p₂ + w′ = 0, ⟨U, P⟩ = t′p₁ + p₂ = 0.

They give p₁ = −t_j, p₂ = −t_k and −t_it_j − t_k = 0; conversely any integer solution of t_k = −t_it_j extends.

Every equation of 𝒢₀ is between one u-object and one v-object, so 𝒢₀ is a set of listed u–v pairs plus pins, as required in 5.3.

**5.5 Integrality.** Soundness only yields values in ⅛ℤ. For every variable t add fresh variables s, s′ with s = −t·t and s′ = −s·s (two product gadgets). If t = n/8 and s = −n²/64 ∈ ⅛ℤ then 8 | n², so 4 | n and t ∈ ½ℤ; if t = n/2 and s′ = −n⁴/16 ∈ ⅛ℤ then 2 | n⁴, so t ∈ ℤ. Hence every solution of 𝒢₀ in ⅛ℤ gives an integer solution of the elementary system (the gadget relations are polynomial identities, valid over ℚ), and every integer solution of the elementary system gives an integer solution of 𝒢₀ (all carrier and auxiliary entries are ±(variables) or constants).

**5.6 Tadpole and K-theory.** Add one unlisted stack Φ of rank 1. Given the gadget stacks with total S = Σ N_aΠ_a, put Π_Φ := t − S with t as in (H), chosen so that t ≠ S. Then (1 + σ)(S + Π_Φ) = Q and Σ ω(S + Π_Φ, p) = ω(t, p) ∈ 2ℤ. Since Φ is unlisted, this does not affect the listed data. Ranks of gadget stacks are arbitrary (say N = 1). This completes the reduction: elementary system solvable ⟺ instance realisable. Membership in Σ⁰₁ is clear. □

**Remark 5.7 (brane positivity). CONDITIONAL.** Suppose φ is irrational on L₊ (not proportional to a rational functional), as for generic complex structure. Then the reduction can be made with every stack a brane, provided the orbit of φ|_{L₊} under a finite-index subgroup Γ ⊆ GL(L₊) acting by lattice automorphisms commuting with σ is dense in Hom(L₊, ℝ). (Such density is classical for r = 2 and is the standard statement for orbits of lattices of SL_r(ℤ) on vectors not proportional to rational ones; we have not checked a reference for finite-index subgroups.) Sketch: v-stacks may be replaced by Π + w with w ∈ L₊, φ(w) ∈ (0, ε), without changing any listed datum (u-stacks have y = 0, and v–v and v–F pairs are unlisted); u-stacks can be moved by γ ∈ Γ so that φ is small positive on all of them (their frame coordinates lie in an open half-space by the pin pattern); the filler then has φ = φ(Q)/2 − Σ N_aφ(Π_a) > 0. If φ is rational, Σ_a N_aφ(Π_a) = φ(Q)/2 with each φ(Π_a) in a fixed positive discrete set bounds the number of brane stacks, and the reduction above does not apply as stated.

**Remark 5.8 (what the theorem does and does not say).** The undecidability lives entirely in the freedom of unlisted pairs among listed stacks: a "partial spectrum" in which the chiral matter between some stacks is left open. Tadpole and K-theory cost nothing (one filler stack). By Theorems A–C this freedom is essential: with every pair among the stacks listed, the problem is decidable for non-degenerate spectra on every orientifold and for b₃ ≤ 4 in all cases. The construction is elementary (lattice gadgets plus DPRM); it does not use Manin's Conjecture 7.2.

---

## 6. Why the constraint shape matters

**Proposition E. PROVED.** There is r₀ such that for every r ≥ r₀ the following problem is Σ⁰₁-complete: given integer matrices A₀, A_1, …, A_n ∈ ℤ^{r×r}, is there t ∈ ℤ^n with A₀ + Σ t_iA_i ∈ GL_r(ℤ)? Equivalently: complete bilinear data AᵀB = I_r (a full pattern) together with arbitrary affine constraints on A is undecidable.

*Proof.* Let U(k, t) be a polynomial with integer coefficients such that {k ∈ ℕ : ∃t ∈ ℤ^n, U(k, t) = 0} is Σ⁰₁-complete (Matiyasevich). The polynomial 1 + U(k, t)² has a fixed arithmetic formula in the variables k, t; by Valiant's theorem (Completeness classes in algebra, 1979) there is a matrix A(k, t) of fixed size r₀ = (formula size) + 2 whose entries are variables or integer constants with det A(k, t) = 1 + U(k, t)². Substituting the input k makes the entries integers or variables t_i, i.e. an affine family A₀ + Σ t_iA_i. An integer matrix lies in GL_r(ℤ) iff its determinant is ±1, and 1 + U² = ±1 iff U = 0. For r > r₀ take the block sum with I_{r−r₀}. Membership in Σ⁰₁ is clear. AᵀB = I with A, B integral is equivalent to A ∈ GL_r(ℤ), B = A^{−T}. □

Theorem A escapes Proposition E because the physical linear constraints (tadpole, O6-plane charge) only say that g maps two fixed vectors to two fixed vectors.

---

## 7. Open problems

1. **Degenerate spectra, r ≥ 3.** Is FULL decidable when rank M < r? Smith normal form reduces M to diag(d_1, …, d_ρ, 0, …); the "core" (columns with d_i ≠ 0) has finitely many GL_r(ℤ)-orbits (|det| of the core bounded by ∏ d_i, and the off-core block of the dual side is determined modulo a full lattice), and the remaining columns form a zero-pattern block A₀ᵀB₀ = 0 in dimension r − ρ, tied to the core only through one vector equation (tadpole) and the O6 functional. For r − ρ ≤ 1 the block is trivial (A₀ = 0 or B₀ = 0); this is how Theorem C works. For split lattices (L = L₊ ⊕ L₋ unimodularly paired) without K-theory, decidability in all ranks follows from a short lattice-content argument recorded in the companion package PriorArtAndRulesForBraneLandscapeDecidability. Conjecture: FULL is decidable on every orientifold lattice.
2. **b₃ = 4, partial spectra.** PART with r = 2 is equivalent to single-term bipartite systems for the dot product on ℤ², i.e. det(u_i, w_j) = c_ij on a bipartite pattern, plus linear constraints. Decidable or not?
3. **Low-energy spectra.** With observed group ∏SU(N_a) × U(1)_Y, the data become linear forms in M determined by the hypercharge assignment (merging of representations that differ only in unobserved U(1) charges). Massless U(1)s satisfy Σ_a q_aN_ay_a = 0, and at most r U(1)s are massive. Whether these merged data can encode Diophantine problems on a fixed lattice is open.
4. **Positivity in case (b2) of Theorem C**, and Remark 5.7 without the density hypothesis.

## References

- M. Davis, Y. Matiyasevich, H. Putnam, J. Robinson (DPRM theorem); Y. Matiyasevich (1970).
- L. G. Valiant, Completeness classes in algebra, STOC 1979.
- R. Thom, Quelques propriétés globales des variétés différentiables (1954) (representability of classes).
- R. Blumenhagen, M. Cvetič, P. Langacker, G. Shiu, hep-th/0502005 (spectrum table); F. Gmeiner, R. Blumenhagen, G. Honecker, D. Lüst, T. Weigand, hep-th/0510170 (even/odd basis formalism); A. Uranga, hep-th/0011048 (K-theory probe constraints).
- Companion package PriorArtAndRulesForBraneLandscapeDecidability (rules per geometry, split-lattice decidability).
