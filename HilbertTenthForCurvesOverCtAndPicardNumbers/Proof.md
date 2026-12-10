# Hilbert's tenth problem for curves over ℂ(t) and Picard numbers of elliptic surfaces

Written proof, not independently audited.

Throughout, K = ℂ(t), F = ℚ̄(t) ⊂ K, and "computable" means computable on finite presentations (polynomials with coefficients in ℚ̄[t], algebraic numbers given by minimal polynomials and isolating data). Places of F are the points v ∈ P¹(ℚ̄); F_v = ℚ̄((s_v)) is the completion. Every Galois group of F_v is Ẑ (Puiseux), and every finite extension of F_v is totally ramified.

## 0. Definitions

**0.1 The problem H10(K).** Input: a finite system Σ of polynomial equations f_1 = … = f_m = 0 with f_i ∈ ℤ[t][x_1,…,x_n]. Question: does Σ have a solution in Kⁿ? Write V_Σ ⊂ A^n_{ℚ(t)} for the affine scheme it defines.

**0.2 The curve layer.** CL is H10(K) restricted to the inputs with dim V_Σ ≤ 1 (Krull dimension of ℚ(t)[x]/(f), which equals the dimension over any extension field, in particular over K or F̄). Membership in CL is decidable (Gröbner bases over ℚ(t)). This is a syntactic, instance-by-instance definition. The variant "the Zariski closure of V_Σ(K) has dimension ≤ 1" is a promise problem and is not treated here.

**0.3 Constants.** For an algebraic number α with minimal polynomial μ over ℚ, and a system Σ(α) with coefficients in ℚ(α)[t], let Σ' = Σ(c) ∪ {μ(c) = 0} with c a new variable. Then Σ' ∈ CL whenever Σ(α) ∈ CL, and Σ' is solvable in K iff Σ(α) is. Proof: a root of μ in K lies in ℂ (ℂ is algebraically closed in K), so it equals τ(α) for some τ ∈ Aut(ℂ/ℚ); τ extends to K fixing t, and maps solutions of Σ(τα) to solutions of Σ(α). Denominators in ℚ̄(t) are cleared by multiplying equations. Hence we may freely pose systems with coefficients in ℚ̄(t).

**0.4 The genus-one problem G1.** Input: a smooth projective geometrically integral curve C of genus 1 over F, given by homogeneous equations with coefficients in ℚ̄[t]. Question: C(K) ≠ ∅? G1^quart is the restriction to curves y² = g(x) (smooth model in P(1,1,2)) with g ∈ ℚ̄[t][x] squarefree of degree 4. Each G1 instance is a finite disjunction of CL instances (standard affine charts), so G1 ≤_tt CL, and likewise for G1^quart.

**0.5 The Picard oracle RHO.** Input: a, b ∈ ℚ̄[t] with 4a³ + 27b² ≠ 0. Output: the geometric Picard number ρ(S) of the Kodaira–Néron model S → P¹ of E_{a,b}: y² = x³ + a x + b over F (smooth projective relatively minimal elliptic surface with zero section; ρ over ℚ̄ equals ρ over ℂ). Write χ(S) = χ(O_S). RHO_{≤k} is the restriction to χ(S) ≤ k; χ(S) is computable (it is the least k such that some F-isomorphic Weierstrass model satisfies deg a ≤ 4k, deg b ≤ 6k, minimal at all finite places).

**0.6 The χ-graded curve layer.** The algorithm of §3 attaches to each instance Σ ∈ CL a finite list of genus-one curves over F (the smooth projective models of the geometrically integral 1-dimensional components of V_Σ over F that have genus 1). CL_{≤k} consists of the instances all of whose genus-one curves C have χ(Jac C) ≤ k (S the Kodaira–Néron model of Jac C). G1_{≤k}: genus-one curves with χ(Jac C) ≤ k.

## 1. Statements

**Theorem A (PROVED).** CL ≤_tt RHO, by one uniform algorithm that asks at most one query per genus-one curve attached to the input, the query being the Kodaira–Néron model of its Jacobian. Hence CL_{≤k} ≤_tt RHO_{≤k} for every k.

**Theorem B (PROVED).** RHO ≤_tt G1^quart, by one uniform algorithm whose queries are 2-coverings of the given curve E_{a,b}, so their Jacobians are E_{a,b}. Hence RHO_{≤k} ≤_tt G1^quart_{≤k}.

**Corollary C (PROVED).** For every k ∈ ℕ ∪ {∞}: CL_{≤k} ≡_tt G1_{≤k} ≡_tt G1^quart_{≤k} ≡_tt RHO_{≤k}. In particular H10 over ℂ(t) restricted to curves is decidable iff the geometric Picard number of Weierstrass elliptic surfaces over ℚ̄ is computable, iff existence of ℂ(t)-points on curves y² = g(x), deg g = 4, is decidable.

**Corollary D (PROVED, unconditional).** CL_{≤2} is decidable. In particular: (i) every instance of CL whose genus-one curves all have Jacobian surface rational (χ = 1), K3 (χ = 2), or constant (χ = 0) is decided; (ii) every instance without genus-one components is decided; (iii) for g ∈ ℤ[t][x] squarefree of degree 3 or 4 in x with all coefficients of t-degree ≤ 4, solvability in ℂ(t) of y² = g(x), and of any CL instance whose genus-one curves are birational to such curves (for example y² = g(x) together with inequations encoded as u·h(x, y, t) = 1), is decidable; with coefficient degrees ≤ 2 the Jacobian surface is rational or constant and ρ = b₂.

**Corollary E (CONDITIONAL on the Tate conjecture T¹ for divisors on elliptic surfaces over number fields).** CL is decidable.

**Proposition F (PROVED).** Components of genus 0, genus ≥ 2 (isotrivial or not, affine or projective), dimension 0, non-reduced, reducible, singular and non-geometrically-integral parts are decided unconditionally and uniformly; the only oracle use is in genus 1.

**Corrections to the setup (PROVED or cited).**
1. Constant curves of genus ≥ 1 are YES instances (their constant points are infinitely many); finiteness holds only for non-constant isotrivial or non-isotrivial curves of genus ≥ 2.
2. The criterion "a divisor D on the surface with D·F = 1 gives a point" uses no Brauer group input; Br(F) = 0 (Tsen) is used for Pic⁰(C) = J(F), index = period, and for 2-coverings being quartic double covers.
3. In the Shioda–Tate formula the m_v are numbers of fibre components, not multiplicities.
4. The K3 algorithm of Charles (arXiv 1111.4117, Theorem 1) terminates assuming the Hodge conjecture for X × X in a residual case. The unconditional statement for K3 surfaces is Poonen–Testa–van Luijk (arXiv 1210.3720), Theorem "unconditional NS for K3", via the Tate conjecture for K3 surfaces (proved in Madapusi Pera and others, cited there).
5. At a place of good reduction H¹(F_v, E)[n] ≅ E[n] ≠ 0 (these classes are multiple fibres); what vanishes is E(F_v)/n. The descent below therefore needs no local conditions at bad places.

## 2. Basic lemmas

**Lemma 2.1 (descent to ℚ̄(t)).** For V of finite type over ℚ(t): V(K) ≠ ∅ iff V(F) ≠ ∅. Consequently H10(K) is Σ⁰₁: enumerate tuples in F and test.

*Proof.* A K-point has finitely many coordinates, each a ratio of polynomials in t with complex coefficients. Let R = ℚ̄[c_1,…,c_N] ⊂ ℂ be generated by all these coefficients; R is a finitely generated ℚ̄-domain, and the point is an R[t]_g-point for some nonzero g ∈ R[t]. Choose a ℚ̄-point c⁰ of Spec R (Nullstellensatz) outside the proper closed subset where all coefficients of g vanish. Specialising c ↦ c⁰ gives an F-point, because the equations of V have coefficients in ℚ(t) and specialisation is a ring map R[t]_g → ℚ̄[t]_{g(c⁰,t)}. ∎

**Lemma 2.2 (Tsen).** F and K are C₁; Br(F) = Br(K) = 0; every smooth projective genus-0 curve over F is ≅ P¹_F.

**Lemma 2.3 (computable field operations).** F is a computable field with a splitting algorithm; so are its finite extensions. Primary decomposition, radicals, dimension, geometric irreducibility, normalisation of curves, genus, Riemann–Roch spaces, smooth projective models of surfaces over ℚ̄ with a map to P¹ (resolution of surface singularities, then fibres), intersection numbers, and h⁰ of line bundles on such surfaces are computable. (Fried–Jarden, *Field Arithmetic*, Ch. 19, for splitting algorithms; standard effective algebraic geometry for the rest.) These are cited, not re-proved.

**Lemma 2.4 (points and multisections).** Let X' be a smooth projective surface over ℚ̄ with a flat morphism f: X' → P¹ whose generic fibre is a smooth projective geometrically integral curve C/F. Then C(F) is in bijection with sections of f, and C has an F-rational divisor of degree d iff some divisor D on X' has D·F = d (F a fibre).

*Proof.* Sections ↔ points by the valuative criterion. Restriction of divisors Div(X') → Div(C) is surjective (take closures), and deg(D|_C) = D·F. ∎

**Lemma 2.5 (index one gives a point).** In 2.4 with g(C) = 1: C(F) ≠ ∅ iff the subgroup {D·F : D ∈ NS(X')} of ℤ is ℤ.

*Proof.* If P ∈ C(F), its section E has E·F = 1. Conversely, if D·F = 1 then L = O(D)|_C is a line bundle of degree 1 on C over F; Riemann–Roch on a genus-1 curve gives h⁰(L) = 1, so L ≅ O(P) for an effective F-rational divisor P of degree 1, i.e. an F-point. D·F depends only on the class of D in NS(X'). ∎

**Lemma 2.6 (generalised Shioda–Tate).** In 2.4 with g(C) = 1, let J = Jac(C) and assume J is not constant (not F-isomorphic to E₀ ⊗ F for an elliptic curve E₀/ℚ̄). Let r_v be the number of irreducible components of f⁻¹(v). Then

ρ(X') = 2 + Σ_v (r_v − 1) + rank J(F),

and J(F) is finitely generated.

*Proof.* (a) J has F/ℚ̄-trace 0: a nonzero trace would give an F-isogeny B ⊗ F → J with B/ℚ̄ an elliptic curve; then J is isotrivial, J ≅ twist of B ⊗ F by a homomorphism ξ: Gal(L/F) → Aut(B), and Hom_F(B ⊗ F, J) = {ψ ∈ End(B) : ξ(σ)ψ = ψ ∀σ} = 0 when ξ is nontrivial (End(B) is constant, Gal acts trivially on it); ξ trivial means J constant. By Lang–Néron, J(F) is finitely generated.
(b) Pic(C) ≅ Pic_{C/F}(F) since Br(F) = 0 (Hochschild–Serre: 0 → Pic(C) → Pic_{C/F}(F) → Br(F)). Hence Pic⁰(C) ≅ J(F), and Pic(C) is finitely generated of rank 1 + rank J(F).
(c) Restriction Pic(X') → Pic(C) is surjective with kernel V' generated by vertical prime divisors: if D|_C = div(φ)|_C then D − div_{X'}(φ) restricts to 0, so is vertical.
(d) Pic⁰(X') is divisible (ℚ̄-points of an abelian variety); its image in the finitely generated group Pic(C) is a divisible finitely generated group, hence 0. So Pic⁰(X') ⊂ V' and NS(X')/V̄' ≅ Pic(C), V̄' the image of V' in NS(X').
(e) rank V̄' = 1 + Σ_v (r_v − 1). The kernel of NS → Num is finite, so compute in Num ⊗ ℚ. Let T be a finite set of places containing all v with r_v > 1 and at least one other v. The formal ℚ-span of the components over T has dimension Σ_{v∈T} r_v. If x = Σ_{v∈T} x_v is numerically 0 (x_v supported on f⁻¹(v)), then x_v·Γ = x·Γ = 0 for every component Γ of f⁻¹(v), so by Zariski's lemma (the intersection form on the components of a fibre is negative semidefinite with radical ℚ·f*(v)) x_v = c_v F; then x ≡ (Σ c_v) F, and intersecting with a multisection gives Σ c_v = 0. Conversely such x are numerically 0. The kernel has dimension |T| − 1, so dim = Σ_{v∈T} r_v − |T| + 1 = 1 + Σ_v (r_v − 1); fibres outside T are ≡ F and add nothing.
(f) Adding ranks: ρ = rank V̄' + rank Pic(C). ∎

Applied to the Kodaira–Néron model S of a non-constant E (Shioda; Tate): rank E(F) = ρ(S) − 2 − Σ_v (r_v(S) − 1). The fibre types of S, hence r_v(S), are computable (Tate's algorithm).

**Lemma 2.7 (torsion bound).** Let E/F be a non-constant elliptic curve. Then E(F)_tors ⊂ E[2520]; hence E(F)_tors = E(F)[2520] is computable (F-points of a finite F-scheme).

*Proof.* If j(E) ∉ ℚ̄ and P ∈ E(F) has exact order N, the pair (E, P) gives an F-point of the coarse modular curve Y₁(N), i.e. a ℚ̄-morphism P¹ → X₁(N) whose composite with j: X₁(N) → X(1) is j(E), non-constant. By Lüroth, X₁(N) has genus 0, so N ∈ {1,…,10,12}; every element order divides lcm(1,…,10,12) = 2520. If j(E) ∈ ℚ̄ and E is non-constant, E is the twist of E₀ ⊗ F by a nontrivial ξ: Gal(L/F) → Aut(E₀, O), L = ℚ̄(Y). Torsion of E₀(L) = E₀(ℚ̄)_tors (a torsion element is a morphism Y → E₀[n], hence constant), and a constant Q gives a point of E(F) iff ξ(σ)Q = Q for all σ. Some ξ(σ) = α ≠ 1, and (1 − α)Q = 0 with deg(1 − α) = |1 − ζ|² ∈ {4, 3, 2, 1}; so Q ∈ E₀[4]. ∎

**Lemma 2.8 (constant Jacobian).** If C/F has genus 1 and Jac(C) ≅ E₀ ⊗ F is constant, then C(F) ≠ ∅ iff C(F_v) ≠ ∅ for every v iff, on a smooth projective model X' → P¹, every fibre has a component of multiplicity 1. This is decidable.

*Proof.* The torsors trivial at every place form Ш(E₀ ⊗ F / F) ≅ Br(E₀ × P¹) (Grothendieck, *Le groupe de Brauer III*, §4, for an elliptic surface with section over an algebraically closed field). For S = E₀ × P¹ over ℚ̄: b₂ = 2 = ρ and H³(S, ℤ) is torsion-free, so Br(S) = 0. Locally, C(F_v) ≠ ∅ iff the fibre of a regular proper model over the strict henselisation has a multiplicity-one component (a smooth point of a reduced component lifts by Hensel, the residue field being algebraically closed; conversely a section meets the fibre in a multiplicity-one component). ∎

## 3. The algorithm of Theorem A

Input Σ ∈ CL. All steps are computations over F (Lemma 2.1) using Lemma 2.3.

**Step 1 (reduce, decompose).** Replace V_Σ by (V_Σ)_red over F (same points). Decompose into F-irreducible components W.

**Step 2 (dimension 0).** A 0-dimensional component is a finite set of closed points; it has an F-point iff some closed point has residue field F. Decidable.

**Step 3 (non-geometrically-irreducible).** If W is F-irreducible of dimension 1 but not geometrically irreducible, its geometric components W₁,…,W_e (e ≥ 2) are permuted transitively by Gal(F̄/F), so W(F) ⊂ W₁ ∩ … ∩ W_e, a closed subset of dimension 0 defined over F. Apply Step 2 to it.

**Step 4 (geometrically integral curves).** W geometrically integral of dimension 1, possibly singular, affine. Compute Sing W (dimension 0; apply Step 2 to it), the normalisation, and the smooth projective model C of W with the finite set B of closed points of C not lying over W^sm (points over Sing W and over infinity). W^sm(F) ≅ (C ∖ B)(F). So W(F) ≠ ∅ iff Sing W has an F-point or U(F) ≠ ∅, U := C ∖ B. Compute g = g(C).

**Step 5 (genus 0).** C ≅ P¹_F (Lemma 2.2), so U(F) is cofinite in the infinite set P¹(F): YES.

**Step 6 (genus ≥ 2).** See §4: C(F) is either infinite (C constant: YES) or a finite computable set; answer YES iff C(F) ⊄ B.

**Step 7 (genus 1).** See §5: one RHO query.

The answer is YES iff some component (or some singular, or intersection, point) gives YES. The number of queries is the number of genus-one curves C produced in Step 4, and the queries depend only on the input, not on oracle answers: a truth-table reduction.

## 4. Genus ≥ 2 (Proposition F)

**4.1 Isotriviality is decidable.** Spread C out to a smooth proper family 𝒞 → U₀ over a dense open U₀ ⊂ P¹_ℚ̄. C is isotrivial (C_{F̄} ≅ C₀ ⊗ F̄) iff all fibres 𝒞_u, u ∈ U₀(ℚ̄), are isomorphic (the Isom scheme Isom_{U₀}(𝒞, C₀ × U₀) is finite unramified over U₀; it is surjective iff all fibres are isomorphic to C₀, and then a component dominates U₀ and trivialises 𝒞 over a finite cover). Both properties are Σ⁰₁: non-isotrivial — find u, u' with 𝒞_u ≇ 𝒞_{u'} (isomorphism of two explicit genus ≥ 2 curves over ℚ̄ is decidable: Isom is a finite computable scheme); isotrivial — find a finite extension L/F and an L-isomorphism C_L ≅ C₀ ⊗ L. Run both searches in parallel; exactly one halts.

**4.2 Isotrivial case.** Let L/F be finite Galois (enlarge to the Galois closure), G = Gal(L/F), L = ℚ̄(Y), φ: C_L ≅ C₀ ⊗ L. Aut(C₀) is finite and constant, so ξ_σ = φ ∘ σ(φ)⁻¹ ∈ Aut(C₀) is a homomorphism G → Aut(C₀), and C(F) ≅ {Q ∈ C₀(L) : ξ_σ(σQ) = Q ∀σ}. Now C₀(L) = C₀(ℚ̄) ⊔ Mor⁺(Y, C₀) where Mor⁺ is the set of non-constant morphisms; by Riemann–Hurwitz their degrees are ≤ (g(Y) − 1)/(g − 1), so Mor⁺(Y, C₀) is finite and computable (a constructible set of bounded-degree maps, finite by de Franchis). Constant points: σ acts trivially on them, so the condition is ξ_σ(Q) = Q.
- If ξ is trivial, C ≅ C₀ ⊗ F is constant and C(F) ⊃ C₀(ℚ̄) is infinite: YES.
- Otherwise the fixed set of some nontrivial automorphism is finite, so C(F) is finite and computable.

**4.3 Non-isotrivial case: effective Manin–Grauert.** Compute the relatively minimal smooth model f: S → P¹ of C (smooth projective model with a map to P¹, then contract (−1)-curves in fibres), the number s of singular fibres and K²_{S/P¹}, where K_{S/P¹} = K_S − f*K_{P¹}. For P ∈ C(F) with section E_P, put h_K(P) = K_{S/P¹}·E_P. Since E_P ≅ P¹, the geometric logarithmic discriminant is d(P) = −2.

*Height bound (cited).* Tan, arXiv alg-geom/9502011, Theorem A: for a non-isotrivial relatively minimal fibration of genus g ≥ 2 with s singular fibres and an algebraic point P, h_K(P) ≤ (2g − 1)(d(P) + s) − K²_{S/C} if f is semistable, and h_K(P) < (2g − 1)(d(P) + 3s) − K²_{S/C} otherwise. With d(P) = −2 both give

h_K(P) < H := (2g − 1)(3s − 2) − K²_{S/P¹}.

(Esnault–Viehweg, Compositio Math. 76 (1990) 69–85, give h_K(P) < 2(2g − 1)²(d(P) + s), an alternative explicit bound; earlier explicit bounds are due to Szpiro, Astérisque 86 (1981).)

*From h_K to an ample degree.* Fix a very ample A on S (computable embedding S ⊂ P^N). L_a = K_{S/P¹} + aF is big for a ≥ 1: f_*ω^{⊗m}_{S/P¹} is a vector bundle of rank (2m − 1)(g − 1) on P¹ (m ≥ 2) with all splitting degrees ≥ 0 (semipositivity, Fujita; Viehweg), so h⁰(mL_a) = h⁰(P¹, f_*ω^{⊗m}_{S/P¹}(ma)) ≥ (2m − 1)(g − 1)(ma + 1), which grows like m². Search over (m, a) and compute h⁰(mL_a − A) until a nonzero section is found: mL_a = A + Z with Z ≥ 0 explicit; the search halts because L_a is big (Kodaira's lemma). For a section E not contained in Supp Z, Z·E ≥ 0, so

A·E ≤ m L_a·E = m(h_K(P) + a) < m(H + a) =: D.

Sections contained in Supp Z are among its finitely many explicit horizontal components; test them directly.

*Enumeration.* A section of degree d = A·E is a morphism σ: P¹ → S ⊂ P^N with f ∘ σ = id, given by N + 1 binary forms of degree d without common zero, up to a common scalar. For each d < D the set of such σ is a constructible subset of a projective space over ℚ̄, computable by elimination, and finite since C(F) is finite (Manin; Grauert); compute its points. This lists C(F); answer YES iff C(F) ⊄ B.

## 5. Genus 1 (Theorem A, genus-one step)

Let C/F be smooth projective of genus 1 and U = C ∖ B.

**5.1 Data.** Compute J = Jac(C) as a Weierstrass curve y² = x³ + a x + b (a, b ∈ ℚ̄[t]; via Riemann–Roch on C, or classical invariants for 2-, 3-, 4-coverings), its Kodaira–Néron model S, χ(S), and the r_v(S). Compute a smooth projective model X' → P¹ of C and its r_v(X'). Decide whether J is constant (j ∈ ℚ̄, then decide whether the twist class is trivial: the finite F-scheme Isom(J, E₀ ⊗ F) has an F-point).

**5.2 J constant (χ(S) = 0).** Decide C(F) ≠ ∅ by Lemma 2.8. If C(F) ≠ ∅, then C ≅ E₀ ⊗ F and C(F) ⊃ E₀(ℚ̄) is infinite, so U(F) ≠ ∅. No query.

**5.3 J non-constant: existence on C.** Query ρ(S). Put r := ρ(S) − 2 − Σ_v (r_v(S) − 1) = rank J(F) (Lemma 2.6 for S) and ρ' := 2 + Σ_v (r_v(X') − 1) + r = ρ(X') (Lemma 2.6 for X'). Run the unconditional algorithm of Poonen–Testa–van Luijk (arXiv 1210.3720, Theorem "Computing NS X^sep", part (b)) on X' (defined over a number field) with input ρ'; it returns NS(X'_ℚ̄) with explicit divisors representing generators. Compute the intersection numbers of the generators with F and their gcd δ. By Lemma 2.5, C(F) ≠ ∅ iff δ = 1. (If p_g(X') = 0 one may instead take ρ' = b₂(X') by Lefschetz (1,1), with no query.)

**5.4 J non-constant: the affine curve U.** If C(F) = ∅, answer NO. Otherwise find O ∈ C(F) by search (it halts), so (C, O) ≅ J =: E over F, and E(F) is finitely generated (Lemma 2.6). If r > 0, E(F) is infinite and B finite: YES. If r = 0, E(F) = E(F)[2520] is finite and computable (Lemma 2.7); answer YES iff E(F) ⊄ B.

The same query ρ(S) serves 5.3 and 5.4. χ(S) = χ(Jac C), giving the χ-grading of Theorem A.

**Proof of Theorem A.** Steps 1–4 are exhaustive: every F-point of V_Σ lies on a 0-dimensional component, or on a non-geometrically-irreducible 1-dimensional component (hence on the finite intersection), or in Sing W, or in W^sm ≅ U for a geometrically integral W. Steps 5–7 decide each U correctly by §§4–5 and Lemmas 2.2, 2.5–2.8. The procedure is uniform in Σ and the oracle questions are computed before any answer is used. ∎

**Proof of Corollary D.** RHO_{≤2} is computable: χ = 0 gives S = E₀ × P¹, ρ = 2; χ = 1: S is rational, p_g = 0, ρ = b₂ = 10 (Lefschetz (1,1)); χ = 2: S is a K3 surface (q = 0 because χ > 0, p_g = χ − 1 = 1, K_S = (χ − 2)F = 0), and ρ(S) is computed unconditionally by Poonen–Testa–van Luijk, Theorem "unconditional NS for K3" (Tate's conjecture for K3 surfaces over finitely generated fields of characteristic 0 being proved; see the references there). Theorem A gives (i), (ii). For (iii): the Jacobian of y² = g(x), g quartic (or cubic) with invariants I, J, is y² = x³ − 27 I x − 27 J, where I, J are homogeneous of degrees 2, 3 in the coefficients of g. If those coefficients have t-degree ≤ 2k then deg I ≤ 4k, deg J ≤ 6k, so this Weierstrass model, viewed over P¹ with a ∈ H⁰(O(4k)), b ∈ H⁰(O(6k)), has χ ≤ k after minimalisation (minimalisation only lowers χ). k = 2 gives coefficient degrees ≤ 4, k = 1 gives ≤ 2. ∎

**Proof of Corollary E.** Poonen–Testa–van Luijk, Theorem "Computing Num" part (a), in characteristic 0 (where their étale-cohomology hypothesis holds by Madore–Orgogozo and E¹ is proved): an algorithm computing rk NS that terminates iff T¹(X, ℓ) holds. Apply it to the surfaces S of Theorem A. ∎

## 6. The converse (Theorem B)

Input a, b ∈ ℚ̄[t], E = E_{a,b}, S its Kodaira–Néron model.

**6.1** If E is constant, ρ(S) = ρ(E₀ × P¹) = 2. Assume E non-constant; then E(F) is finitely generated (Lemma 2.6(a)) and, by Shioda–Tate, ρ(S) = 2 + Σ_v (r_v(S) − 1) + r, r = rank E(F). The r_v(S) are computable, so it suffices to compute r. Since |E(F)/2E(F)| = 2^r · |E(F)[2]| and E(F)[2] is computable (roots of x³ + a x + b in F), it suffices to compute |E(F)/2E(F)|.

**6.2 Good places contribute nothing.** Let T ⊂ P¹(ℚ̄) contain ∞ and the zeros of 4a³ + 27b². For v ∉ T, E has good reduction and E(F_v)/2 = 0: reduction E(F_v) → Ẽ_v(ℚ̄) is surjective (Hensel), Ẽ_v(ℚ̄) is divisible, and the kernel is the formal group over s_v ℚ̄[[s_v]], uniquely divisible in characteristic 0 (formal logarithm). So the Kummer image of E(F) in H¹(F, E[2]) lies in

H¹_T := {ξ ∈ H¹(F, E[2]) : res_v ξ = 0 for all v ∉ T}.

**6.3 H¹_T is finite and computable.** With A = F[x]/(x³ + a x + b), H¹(F, E[2]) ≅ ker(N: A^×/A^{×2} → F^×/F^{×2}) (valid over any field of characteristic ≠ 2). A = ∏ L_i with L_i = ℚ̄(Y_i). For v ∉ T, A ⊗ F_v is a product of fields with residue field ℚ̄ and units are squares there, so res_v ξ = 0 iff δ has even valuation at all places of A above v. Hence H¹_T ⊂ ∏_i G_i with G_i = {δ ∈ L_i^× : ord_w δ even for w ∤ T}/L_i^{×2}, an extension of a subgroup of Pic(Y_i ∖ T_i)[2] by O_{T_i}^×/O_{T_i}^{×2}; both are finite (O_T^×/ℚ̄^× is finitely generated and ℚ̄^× is 2-divisible; Pic(Y∖T)[2] = {x : 2x ∈ Λ}/Λ for a finitely generated Λ in the divisible group Pic⁰(Y) up to a finite group) and computable by Riemann–Roch on Y_i.

**6.4 Coverings.** For ξ ∈ H¹_T let C_ξ → E be the corresponding 2-covering; its class as an E-torsor is the image of ξ in H¹(F, E)[2], so by the exact Kummer sequence 0 → E(F)/2 → H¹(F, E[2]) → H¹(F, E)[2] → 0,

ξ ∈ image of E(F)/2 ⟺ C_ξ(F) ≠ ∅.

Since Br(F) = 0, the obstruction map H¹(F, E[2]) → Br(F) vanishes, so every C_ξ is a double cover of P¹, y² = g_ξ(x) with g_ξ ∈ F[x] quartic, computable from δ (classical two-descent; Cremona–Fisher–O'Neil–Simon–Stoll, *Explicit n-descent on elliptic curves I*, for the obstruction map and the explicit models; the model x − θ = δ z² as an intersection of two quadrics in P³ is always available). After clearing denominators g_ξ ∈ ℚ̄[t][x], and Jac(C_ξ) = E. Then

|E(F)/2E(F)| = #{ξ ∈ H¹_T : C_ξ(F) ≠ ∅},

computed by |H¹_T| non-adaptive G1^quart queries. So ρ(S) is computed. ∎

**Remark (why Selmer alone does not see ρ).** With Ш(E/F) ≅ Br(S) ≅ (ℚ/ℤ)^{b₂ − ρ} ⊕ H³(S, ℤ)_tors (Grothendieck), |Sel²| = |E(F)/2| · |Ш[2]| has 2-rank r + (b₂ − ρ) + (finite part) = b₂ − 2 − Σ(r_v − 1) + (finite part), a topological quantity. Selmer is computable without oracle but carries no information on ρ; the oracle is needed exactly to split Sel² into E(F)/2 and Ш[2].

## 7. Remarks

1. ρ is trivially approximable from below (enumerate curves), so RHO ≤_T ∅' unconditionally; Corollary C shows the exact degree is that of a Σ⁰₁ set (CL), i.e. decidability of CL is equivalent to an algorithm certifying upper bounds for ρ on elliptic surfaces.
2. The oracle family is exactly Kodaira–Néron models of Weierstrass elliptic surfaces over P¹_ℚ̄ (equivalently, by Theorem A applied to G1, the surfaces attached to the genus-one curves of the input); no other surfaces are queried, and the χ of each query equals χ(Jac C) of the curve that caused it.
3. All three directions are truth-table reductions with explicitly computable query sets.

## References

- S.-L. Tan, Height inequality of algebraic points on curves over functional fields, arXiv alg-geom/9502011.
- H. Esnault, E. Viehweg, Effective bounds for semipositive sheaves and for the height of points on curves over complex function fields, Compositio Math. 76 (1990) 69–85.
- L. Szpiro, Propriétés numériques du faisceau dualisant relatif, Astérisque 86 (1981).
- Yu. Manin (1963), H. Grauert (1965): Mordell's conjecture over function fields.
- B. Poonen, D. Testa, R. van Luijk, Computing Néron–Severi groups and cycle class groups, Compositio Math. 151 (2015), arXiv 1210.3720.
- F. Charles, On the Picard number of K3 surfaces over number fields, arXiv 1111.4117.
- K. Madapusi Pera, The Tate conjecture for K3 surfaces in odd characteristic (cited via Poonen–Testa–van Luijk).
- S. Lang, A. Néron, Rational points of abelian varieties over function fields (1959).
- T. Shioda, On the Mordell–Weil lattices (1990); J. Tate, Algorithm for determining the type of a singular fibre (1975).
- A. Grothendieck, Le groupe de Brauer III.
- J. Cremona, T. Fisher, C. O'Neil, D. Simon, M. Stoll, Explicit n-descent on elliptic curves I. Algebra (2008).
- M. Fried, M. Jarden, Field Arithmetic, Ch. 19.
- J. Madore, F. Orgogozo, Calculabilité de la cohomologie étale modulo ℓ.
