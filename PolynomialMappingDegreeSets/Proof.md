# Mapping degree sets: polynomial images without a marking

Informal written proof, not independently audited. Conditional on hypothesis (H_P) below, for which no source was found.

**Update and correction (added after first publication).**
1. Hypothesis (H_P) has been removed: see the folder [UnconditionalAndChiralDegreeSets](../UnconditionalAndChiralDegreeSets), §1. Theorems A and C below hold unconditionally, given cited classical results.
2. The novelty remark in §0 and §1 was wrong as first written. It said that {±n²} lies outside every class realised in the literature because it contains no infinite arithmetic progression. That argument fails: D(CPⁿ,CPⁿ) = {kⁿ} (arXiv 2303.11922, Example 1.6), so {0} ∪ {n²} = D(CP²,CP²) is classical, and arXiv 2607.27993 also realises norm-form value sets without infinite progressions. What Theorem C adds is {0} ∪ ±q(Z) for every one-variable integer polynomial q, including non-multiplicative sets such as ±{n² + 1}. The text below has been amended accordingly.

Date 2026-12-06. Informal mathematics only. No Lean, no computation used in any proof.

## 0. Headline

* **Theorem C (PROVED-informal, CONDITIONAL on (H_P) below and on Sullivan's realisation theorem):** for every integer polynomial in one variable q, the set {0} ∪ q(Z) ∪ (−q(Z)) is a mapping degree set D(M,N) of closed, oriented, connected 8-manifolds. More generally the same holds for Q(Z^n) ∪ −Q(Z^n) whenever Q is in the class 𝒬_n defined in §5 (every coefficient of y^m divisible by the multinomial coefficient of m; this class contains every sum of one-variable polynomials in disjoint variables). In particular **{n² : n ∈ Z} ∪ {−n² : n ∈ Z} = D(M,N)**: the symmetric form of the squares. (The asymmetric set {0} ∪ {n²} is classical: it is D(CP²,CP²). See the correction above.)
* **Theorem A (reduction, CONDITIONAL on (H_P)):** for every closed oriented 3-manifold Y with torsion-free H_1 and all classes η_1, η_2 ∈ H²(Y;Z) there are closed oriented 8-manifolds with
  D(M,N) = {0} ∪ { ⟨ξ_1∪ξ_2∪ξ_3,[Y]⟩ : ξ_i ∈ H¹(Y;Z), ξ_1∪ξ_2 = η_1, ξ_2∪ξ_3 = η_2 }.
  The marking of `SingleMarkedSphereSpectra` is replaced by a rigid hyperbolic factor P whose two pinned classes in H²(P) play the role of the homogenising coordinate U = 1.
* The full conjecture is **OPEN**. The precise remaining gap is the arithmetic problem stated in §8, plus asymmetric sets, which need an even-dimensional variant (§7).

The hypothesis used throughout:

> **(H_P)** There is a closed orientable hyperbolic 3-manifold P with b_1(P) = 2 and trivial isometry group.

Status of (H_P): CONDITIONAL, believed standard but not verified here. Belolipetsky–Lubotzky (cited as [BL, Theorem 1.1] in arXiv 2505.16285, p. 20) give closed hyperbolic k-manifolds with any prescribed finite isometry group for every k ≥ 2, but without control of b_1. A route to b_1 = 2: take a closed hyperbolic P_0 with b_1 = 2 and a null-homologous knot K ⊂ P_0 with hyperbolic complement and no symmetries, then perform the long fillings ±1/q. These keep H_1 = H_1(P_0), are hyperbolic for large q (Thurston), and for long fillings the isometries of the filled manifold preserve the short core geodesic, hence come from symmetries of the complement. Each step is a standard type of result. None was checked against a source. **This is the weakest step of Theorems A and C.**

Facts about P used below (all PROVED-informal from (H_P)):
(P1) Q = π_1(P) is torsion-free hyperbolic. The centraliser of a nontrivial element is infinite cyclic, and a non-elementary subgroup has trivial centraliser.
(P2) Every self-map σ of P with deg σ ≠ 0 is homotopic to id_P. Gromov's inequality forces deg σ = ±1. A degree ±1 map is π_1-surjective, and Q is Hopfian (residually finite), so σ_* is an automorphism. Mostow rigidity then makes σ homotopic to an isometry, and the only isometry is id_P.
(P3) H¹(P;Q) has rank 2, so every triple cup product of degree-one classes vanishes. Every product α∪α' of degree-one classes is torsion, because it pairs to zero with H¹ (an alternating trilinear form on a rank-2 lattice vanishes) and the pairing H² × H¹ → Z is perfect modulo torsion. Fix b_1, b_2 ∈ H²(P;Z) that are linearly independent over Q (b_2(P) = 2).

## 1. Prior art (sources read in full text)

* arXiv 2303.11922 (Neofytidis–Wang–Wang, BLMS 2023): realisation problem; finite arithmetic sequences; Löh–Uschold's c.e. bound quoted.
* arXiv 2301.13719 (Costoya–Muñoz–Viruel, Adv. Math. 2024): every finite set containing 0, in dimension 3.
* arXiv 2505.16285 (Neofytidis–Sun–Tian–Wang–Wang): fibre-preserving theorem for circle bundles; finite sets in every dimension ≥ 4. Their Prop. 4.4 base manifold has H_1 = Z and is a graph-manifold union of two knot exteriors, not hyperbolic. It has a Z² subgroup, so it cannot replace P here.
* arXiv 2607.26926v2 (Neofytidis survey, 13 Oct 2026): states a complete answer for finite sets only. No c.e. or infinite-Diophantine result.
* arXiv 2607.27993v2 (Costoya–Muñoz–Valverde-Morales–Viruel, 2 Dec 2026): realisable sets are stable under multiplication by finite sets and by the class C generated from additive submonoids by sums and products. Every infinite set they realise therefore contains an infinite arithmetic progression (an additive monoid with a nonzero element contains an infinite AP, and sums and products with sets containing 0 or a nonzero element preserve this). They list arithmetic progressions with finitely many positive terms as still open. [Corrected: this description is incomplete. The same paper realises norm-form value sets as self-mapping degree sets (its Proposition 3.1), which contain no infinite progression, and squares are classical via D(CP²,CP²). It has nothing on primes or on general c.e. sets.]
* arXiv API searches ("mapping degree sets"; degree + computably + enumerable + manifolds; author Uschold) returned nothing on the c.e. or infinite-Diophantine case since 2023.
* This repository (names matching *Degree*, *Realiz*, *Inflexible*). Relevant hits:
  - `ManinTop20/ManinPersistenceAndDegrees.md` §4: degree sets into (S^n)^3. They are only divisibility-upward, because the target has huge self-degrees.
  - `ManinLensExactRealizations/SingleMarkedSphereSpectra.md`: needs the marking.
  - `ThirtyProblemsGrind/worker3/P6_MappingDegreeSets.md`: partial. It has a single circle bundle and stops at the "coupling vs pinning dilemma". Theorem A resolves that dilemma by using two pins and the path-graph target of §3.

  The claims of Theorems A and C are not in the repo.
* Not downloaded: Crowley–Löh, Amann and Costoya–Viruel on inflexibility. They are not needed for the proofs below. The inflexibility used is (P2) plus Lemma 3.3.

## 2. Lemma 1: closure properties of D(M,N), and consistency

Let M, N be closed oriented connected n-manifolds and D = D(M,N).

* (C1) 0 ∈ D (constant map). PROVED.
* (C2) D(M,M)·D·D(N,N) ⊆ D (composition). PROVED.
* (C3) D is c.e. (Löh–Uschold, Prop. A.1, as quoted in 2303.11922 and 2301.13719). This is simplicial approximation plus enumeration. KNOWN.
* (C4) If −1 ∈ D(M,M) ∪ D(N,N), then D = −D (special case of C2). PROVED.
* (C5) If ‖N‖ > 0 (simplicial volume), then |d| ≤ ‖M‖/‖N‖ for d ∈ D, so D is finite. The same holds for every functorial seminorm finite on M and positive on N. KNOWN (Gromov; Crowley–Löh).
* (C6) If d ∈ D with d ≠ 0, then f^*: H^*(N;Q) → H^*(M;Q) is an injective ring map. This constrains pairs, not sets. KNOWN.
* (C7) If π_{n−1}(N) = 0, then D(M_1#M_2, N) = D(M_1,N) + D(M_2,N) (2303.11922 Lemma 3.5). KNOWN.

**Consistency.** Write Mult(A) = {k : kA ⊆ A}. A c.e. set A ∋ 0 is compatible with C1–C5 as soon as there are M, N with D(M,M), D(N,N) ⊆ Mult(A) ∋ 1 and, if A is infinite, ‖N‖ = 0. For a generic A (not closed under multiplication by any k ∉ {0,1}), this requires D(M,M) ⊆ {0,1} and D(N,N) ⊆ {0,1}, i.e. inflexible chiral source and target. No closure property known to me forces more. The conjecture is consistent with C1–C7. PROVED-informal.

The target N of Theorem A has D(N,N) = {0, ±1} (Lemma 3.3). By C4 every set it produces is symmetric. This is a structural limitation of odd fibre rank (§7), not a contradiction.

## 3. Theorem A (reduction)

**Target.** On P × T³ let t_1, t_2, t_3 be the standard classes of T³. Let N^8 be the principal T²-bundle with Euler classes
E_1 = b_1 + t_1t_2 and E_2 = b_2 + t_2t_3.
Then N is aspherical, and Γ = π_1(N) is the central extension of Q × Z³ by Z² with these classes.

**Source.** Given Y and η_1, η_2 ∈ H²(Y;Z), let M^8 be the principal T²-bundle over B = P × Y with Euler classes e_ℓ = b_ℓ + η_ℓ.

**Theorem A.** Assume (H_P), and H_1(Y;Z) torsion-free. Then
D(M,N) = {0} ∪ { μ_Y(ξ_1,ξ_2,ξ_3) : ξ_i ∈ H¹(Y;Z), ξ_1∪ξ_2 = η_1, ξ_2∪ξ_3 = η_2 },
where μ_Y(a,b,c) = ⟨a∪b∪c,[Y]⟩. (Up to one global orientation sign. That sign is irrelevant because the set is symmetric: replace every ξ_i by −ξ_i.) Status: PROVED-informal, CONDITIONAL on (H_P).

**Lemma 3.1 (centraliser).** Every finite-index subgroup Γ' of Γ has centraliser exactly the fibre subgroup Z².
*Proof.* Let γ lie over (q,v). Then q centralises a finite-index subgroup of Q, so q = 1 by (P1). Since the Euler classes have no mixed term, Γ ≅ (Γ_b × H_ω)/Z² with antidiagonal Z²: lifts of Q commute with lifts of Z³. The commutator of lifts of v and w is (ω_1(v,w), ω_2(v,w)), with ω_1 = t_1∧t_2 and ω_2 = t_2∧t_3. Suppose this vanishes for all w in a finite-index sublattice. From ω_1(v,·) = 0 we get v_1 = v_2 = 0, and then from ω_2(v,·) = 0 we get v_3 = 0. So v = 0. ∎

**Lemma 3.2 (fibre preservation and degree).** Let f: M → N have deg f ≠ 0 and Φ = f_*. Then:
* Φ maps the fibre image F_M ⊂ π_1M (central) into Z², via a matrix K ∈ M_2(Z).
* Φ descends to g: B → P × T³.
* f is homotopic to a fibre-preserving map covering g with fibre map K, and deg f = det K · deg g.
* g^*E = K e.

Conversely, every pair (g,K) with g^*E = Ke is realised by a fibre-preserving map.

*Proof.* Since deg f ≠ 0, Φ(π_1M) has finite index: otherwise f lifts to an infinite cover of N, which has H_8 = 0. F_M is central, so Φ(F_M) lies in the centraliser, which is Z² by Lemma 3.1. Hence Φ induces φ̄: π_1B → Q × Z³, and g exists because the target is aspherical.

The map p∘f is homotopic to g∘π_M (same π_1 map, aspherical target), so π_M^*(g^*E) = f^*p^*E = 0. For a principal T²-bundle, ker(π_M^*: H²(B) → H²(M)) is the span of e_1, e_2 (Serre spectral sequence, d_2 = Euler classes). Hence g^*E = c e for an integer matrix c, and c is unique because e_1, e_2 are rationally independent (they restrict to b_1, b_2).

Let f' be the fibre-preserving map covering g with fibre map c: it exists because c_*M ≅ g^*N. Then Φ'Φ^{-1} = χ is a homomorphism π_1M → Z², since the fibre group is central. The restriction ρ of χ to the fibre lies in the kernel of d_2: H⁰(B;H¹(T²)) → H²(B), i.e. Σρ_ℓ e_ℓ = 0. So ρ = 0 and c = K. Then χ factors through π_1B. Twisting f' fibrewise by a map B → T² representing χ gives a fibre-preserving map with π_1-map Φ, which is homotopic to f by asphericity. Counting preimages of a regular value gives deg = det K · deg g. ∎

**Proof of Theorem A.** Write g = (h, x) with h: P × Y → P and x = (x_1, x_2, x_3), x_i ∈ H¹(P×Y) = H¹(P) ⊕ H¹(Y), x_i = a_i + ξ_i. Then
deg g = ⟨h^*ω_P ∪ x_1x_2x_3, [P×Y]⟩.

*Case A: h_*(Q × 1) is non-elementary.* Then h_*(1 × π_1Y) centralises it, so it is trivial by (P1). Hence h ≃ σ∘pr_P. If deg σ = 0 then deg g = 0. Otherwise σ ≃ id by (P2), so h^*ω_P = ω_P × 1, and deg g = μ_Y(ξ_1,ξ_2,ξ_3), because only the H⁰(P)⊗H³(Y) component of x_1x_2x_3 pairs with ω_P × 1.

Now compare g^*E_ℓ = Σ_ℓ' K_{ℓℓ'} e_ℓ' componentwise in the Künneth decomposition (Y has torsion-free cohomology, so Künneth has no Tor term).
* H²(P)⊗1: b_ℓ + (torsion, by P3) = Σ K_{ℓℓ'} b_ℓ'. Hence K = I rationally, so K = I.
* H¹⊗H¹: (a_1ξ_2 − a_2ξ_1) or (a_2ξ_3 − a_3ξ_2), up to sign, must vanish. This only constrains a.
* 1⊗H²: ξ_1∪ξ_2 = η_1 and ξ_2∪ξ_3 = η_2.

So deg f = det I · μ_Y(ξ). The a_i do not enter the degree, and a = 0 is always allowed.

*Case B: h_*(Q) is cyclic and nontrivial.* Then h_*(π_1Y) lies in its cyclic centraliser, so h factors through S¹ up to homotopy. Hence h^*ω_P = 0 and deg g = 0.

*Case C: h_*(Q) = 1.* Then h ≃ h'∘pr_Y, so h^*ω_P = 1 × θ with θ ∈ H³(Y). The H³(P) component of x_1x_2x_3 is a_1a_2a_3 = 0 by (P3). So deg g = 0.

Conversely, every solution ξ gives g = (pr_P, ξ) with g^*E = e, so M ≅ g^*N and the bundle map has degree μ_Y(ξ). ∎

**Lemma 3.3.** D(N,N) = {0, ±1}. PROVED-informal.
*Proof.* Apply the proof to M = N (Y = T³, η = t_1t_2, t_2t_3). The rows ξ_i = A^*t_i satisfy ξ_1∧ξ_2 = t_1∧t_2 and ξ_2∧ξ_3 = t_2∧t_3. Hence ξ_2 ∈ span(t_1,t_2) ∩ span(t_2,t_3), so ξ_2 = εt_2. Then ξ_1 ≡ εt_1 and ξ_3 ≡ εt_3 modulo t_2, and det = ε³ = ε. Both signs occur (A = ±I). ∎

## 4. The arithmetic object, a general formula, and the local-constancy killer

Let U = H¹(Y;Z). Identify H²(Y;Z) ≅ Hom(U,Z) by c ↦ (w ↦ ⟨c∪w,[Y]⟩); this is valid for H_1 torsion-free, by Poincaré duality. Write μ = μ_Y, and α, γ for the functionals of η_1, η_2. Set (x,y,z) = (ξ_1,ξ_2,ξ_3). Then
S(μ;α,γ) = { μ(x,y,z) : μ(x,y,·) = α, μ(y,z,·) = γ }.
By Sullivan (Topology 1975), every alternating trilinear form on a free abelian group of finite rank is μ_Y for some closed oriented 3-manifold with H_1 free. Status: KNOWN, cited from memory. The torsion-freeness of H_1 in his surgery construction is a second weak point.

**Proposition 4.1 (formula).** Put β_y(a,b) = μ(a,y,b). Then
S = { β_y^{-1}(α,γ) : y ∈ U, α ∈ β_y(U), −γ ∈ β_y(U) }.
Here β_y^{-1}(α,γ') := β_y(a,c) for any a, c with β_y(a,·) = α and β_y(c,·) = γ'; it is well defined. PROVED.
*Proof.* μ(x,y,·) = β_y(x,·) and μ(y,z,·) = −β_y(z,·). Moreover D = β_y(x,z) = α(z). Since α vanishes on the radical of β_y, D does not depend on the choice of z (or of x). ∎

**Lemma 4.2 (local constancy, KILLER).** Take a source of dimension m with torus coordinates ξ_1..ξ_m and prescribed products ξ_i∪ξ_j = η_ij for the edges of a graph G on [m]. On every irreducible component of the complex solution variety, the degree μ(ξ_1..ξ_m) is constant if every connected component of G is non-bipartite or balanced bipartite. PROVED.
*Proof.* Let A_i := ⟨ξ_1⋯δξ_i⋯ξ_m⟩. Differentiating ξ_i∪ξ_j = η_ij and multiplying by the remaining factors gives A_i + A_j = 0 on each edge, and δD = Σ A_i. An odd cycle forces A = 0 on its component. A balanced bipartite component gives Σ = 0. So dD vanishes on Zariski tangent spaces, hence D is constant on each irreducible component. There are finitely many components, so D takes finitely many values. ∎

Consequences, all KILLED:
* the triangle (all three products prescribed, m = 3);
* a single nondegenerate 2-form on T^{2p} (perfect matching), where directly t_1⋯t_{2p} = ω^p/(p!·Pf ω), so the degree equals ⟨η^p⟩/(p!Pf);
* the surface case m = 2.

The path 1–2–3 used in Theorem A is unbalanced bipartite, so it survives.

## 5. Theorem B (explicit realisation) and Theorem C

**Data.**
* Fix n, d ≥ 1 and λ ∈ Hom(R,Z), where R = Z[t_1..t_n]/(monomials of degree > d) is free on monomials.
* R̄ = R ⊕ Zf ⊕ Zg. K_k (k = 1..n) is multiplication by t_k on R and zero on f, g.
* W = R̄ ⊕ R̄^* with the unimodular symplectic form J((r,ψ),(r',ψ')) = ψ'(r) − ψ(r').
* K̃_k(r,ψ) = (K_k r, ψ∘K_k), and K̃_0 = I. Every K̃_k is J-self-adjoint, and the K̃_k commute.
* σ_k(v,w) = J(K̃_k v, w) is alternating.
* U = Z^{n+1} ⊕ W with basis e_0..e_n of the first summand, and μ = Σ_{k=0}^n e_k^* ∧ σ_k.
* α = J(â,·) and γ = J(ĝ,·) on W, both zero on Z^{n+1}, where â = (1_R + f + g, 0) and ĝ = (0, λ − f^* + g^*).

**Theorem B.** S(μ;α,γ) = Q_λ(Z^n) ∪ (−Q_λ(Z^n)), where
Q_λ(y) = λ((1 + Σ y_k t_k)^{-1}) = Σ_{|m|≤d} (−1)^{|m|} binom(|m|; m) λ(t^m) y^m.
Status: PROVED-informal.

*Proof.* Write y = y_0 + y_W with y_0 = p e_0 + Σ y_k e_k, and Φ = pI + Σ y_k K̃_k. This is multiplication by φ = p + Σ y_k t_k (by p on f and g), acting on R̄^* by precomposition. It is J-self-adjoint and commutes with every K̃_k. Expanding μ(u,v,w) = Σ_k [u_k σ_k(v,w) − v_k σ_k(u,w) + w_k σ_k(u,v)], the two equations become:

* (W-part) Φx_W = Σ_k x_k K̃_k y_W − â and Φz_W = ĝ + Σ_k z_k K̃_k y_W.
* (e_k-part) J(K̃_k y_W, x_W) = 0 and J(K̃_k y_W, z_W) = 0 for all k.

The output is D = α(z) = J(â, z_W).

*Step 1 (frame forces p = ±1).* K̃_k for k ≥ 1 has no f- or f^*-component, and Φ acts by p there. Reading the f and f^* coordinates gives
p x_f = x_0 c − 1, p x_{f^*} = x_0 d, p z_f = z_0 c, p z_{f^*} = z_0 d − 1,
with (c, d) the (f, f^*)-coordinates of y_W.
* If a prime q divides p, then (x_0, z_0)^T(c, d) ≡ I_2 mod q. This is impossible, since the left side has rank ≤ 1.
* If p = 0, then x_0c = 1 and z_0c = 0 give z_0 = 0, contradicting z_0d = 1.

So p = ±1, and Φ is invertible over Z because φ is a unit of R.

*Step 2 (the output ignores y_W).* With Φ invertible, z_W = Φ^{-1}(ĝ + Σ z_k K̃_k y_W). For commuting self-adjoint operators, J(K̃_k y, Φ^{-1}K̃_j y) = J(y, K̃_kΦ^{-1}K̃_j y) = 0, since J(v,Av) = 0 for self-adjoint A. So the e_k-constraint for x reduces to J(K̃_k y_W, Φ^{-1}â) = 0. Hence J(â, Φ^{-1}K̃_k y_W) = J(Φ^{-1}â, K̃_k y_W) = 0, and D = J(â, Φ^{-1}ĝ).

*Step 3 (evaluate).* Φ^{-1}ĝ = (0, λ∘φ^{-1} − p^{-1}f^* + p^{-1}g^*), so D = λ(φ^{-1}) − p^{-1} + p^{-1} = λ(φ^{-1}).
* For p = 1 this is Q_λ(y').
* For p = −1, φ^{-1} = −(1 − Σ y_k t_k)^{-1}, so D = −Q_λ(−y').

*Step 4 (realisation).* Every y' ∈ Z^n with p = ±1 is attained, with y_W = 0, x_0 = z_0 = 0, x_W = −Φ^{-1}â and z_W = Φ^{-1}ĝ, which are integral. ∎

**Theorem C.** Combine Theorems A and B with Sullivan. For every λ, the set {0} ∪ ±Q_λ(Z^n) is D(M,N) for closed oriented 8-manifolds. Status: PROVED-informal, CONDITIONAL on (H_P) and on Sullivan with H_1 free.

The class 𝒬_n = {Q_λ} is exactly the integer polynomials in which the coefficient of y^m is divisible by binom(|m|; m). It contains:
* every one-variable integer polynomial of degree ≤ d (all multinomials are 1);
* all sums of such polynomials in disjoint variables.

Examples:
* q = y²: D = {±n²}. This is the symmetric squares case, **done conditionally**.
* q = y^k: ±k-th powers.
* y_1² + y_2²: ± sums of two squares.

These are effective in λ.

## 6. Killed routes (each with its killer)

1. **Single circle bundle with nondegenerate ω** (the N_6 of P6_MappingDegreeSets.md and all r = 1, m even): the degree is ⟨η^p⟩/(p!Pf ω), constant (Lemma 4.2). KILLED.
2. **r = 1 with degenerate ω**: N contains a torus factor along the radical, so Z ⊆ D(N,N) and D is closed under all integer multiples (C2). KILLED for non-ideal sets.
3. **All pairwise products prescribed** (free 2-step nilmanifold fibre; triangle when m = 3): Lemma 4.2. KILLED.
4. **Surface source Y (m = 2)**: finite (also Lemma 4.2). KILLED.
5. **Fully pinned x** (x = fixed frame vector): the output σ(y,z) only sees pinned coordinates and is constant (Prop. 4.1, radical argument). KILLED. All three vectors must vary.
6. **Commuting J-design with unimodular Φ, used to impose Diophantine constraints**, even with inhomogeneous e_k-components α_0, γ_0: the substitution y_W ↦ Φ^{-1}y_W turns the constraints J(K̃_k y_W, Φ^{-1}â) = α_k into constant constraints. Only polynomial images arise. KILLED as a route to general c.e. sets.
7. **Odd fibre-base rank m**: −I preserves all 2-forms and has det −1, so −1 ∈ D(N,N) and only symmetric sets arise (C4). KILLED for asymmetric sets, in particular for {0} ∪ {primes} and {0} ∪ {squares} without signs.
8. **Connected sum of sources Y**: decouples μ = μ' ⊕ μ'', giving only sumsets S' + S''. This is useful for building, but cannot couple pins. KILLED as a pinning device.
9. **Targets with nilmanifold, torus or (S^n)^k factors**: self-degrees contain all k-th powers, so D is multiplicatively closed. KILLED (C2).
10. **Hyperbolic or positive-simplicial-volume targets**: D is finite (C5). KILLED for infinite sets.
11. **Using the NS+25 base** (2505.16285 Prop. 4.4) instead of a hyperbolic P: its group contains Z² (JSJ torus), so the cyclic-centraliser step (P1) fails. KILLED as a substitute for (H_P).
12. (Heuristic, not a proof.) A single central extension of a hyperbolic group as target gives degree sets that are unions of APs indexed by Hom(G,Q)/conj. Equations over hyperbolic groups are decidable (Sela; Dahmani–Guirardel), so this is expected to be tame. Not pursued.

## 7. Asymmetric sets (OPEN)

By §6.7, Theorem A's shape (m = 3) only gives symmetric sets. The natural fix is m = 4 with the star graph: ξ_1∪ξ_j = η_j for j = 2, 3, 4 (r = 3 pins). This graph is unbalanced bipartite, so Lemma 4.2 does not kill it. On T⁴ every A with A^*(t_1t_j) = t_1t_j has det A = +1: A^*t_1 = λt_1 with λ = ±1 and A^*t_j ≡ λt_j. So the target has D(N,N) = {0,1}, chiral as needed.

Missing pieces:
(i) a base P with three pins and vanishing triple cup product on H¹(P;Q);
(ii) a realisation theorem for the needed part of the cohomology ring of a 4-manifold Y (cup H¹×H¹→H² and the 4-form);
(iii) a 4-dimensional analogue of Theorem B, with an inhomogeneous term breaking ξ ↦ −ξ, e.g. Y = Y³ × S¹ with η_j having a nonzero H¹(Y³)θ component.

Status OPEN. No killer found.

## 8. The precise remaining gap

Under (H_P), Theorem A reduces the symmetric half of the conjecture to:

> **Problem B\*.** For every symmetric c.e. set A ∋ 0, are there an alternating trilinear form μ on some Z^s and α, γ ∈ (Z^s)^* with S(μ;α,γ) ∪ {0} = A?

Theorem B solves B\* for A = {0} ∪ ±Q(Z^n), Q ∈ 𝒬_n. A general c.e. set needs existential witnesses constrained by polynomial equations. Route 6 shows that commuting designs cannot supply them, so a **non-commuting** family K̃_k is required. For p = ±1 and general K̃_k the same computation gives D = J(â,Φ^{-1}ĝ) − z_0^T C x_0, subject to C x_0 = a(y) − α_0 and C z_0 = γ_0 − g(y), where:
* C_{kj} = J(K̃_k y_W, Φ^{-1}K̃_j y_W) is antisymmetric;
* a = (K̃y_W)^T J Φ^{-1} â;
* g = (K̃y_W)^T J Φ^{-1} ĝ.

The open task is to choose non-commuting K̃_k so that these linear systems in (x_0, z_0, y_W) are solvable exactly when a prescribed polynomial system P(y') = 0 holds, without changing the output. For {0} ∪ ±primes this is the first unsolved instance. Its asymmetric version also needs §7.

## 9. Weakest steps, by theorem

* Theorem A:
  - (H_P) existence (§0).
  - Then the H²(P)-component comparison (needs b_1, b_2 rationally independent and α-cups torsion, P3).
  - The Serre/Gysin facts in Lemma 3.2 are standard.
* Theorem B: self-contained linear algebra. Its weakest point is sign bookkeeping, which is harmless because the set is symmetric.
* Theorem C: Sullivan's realisation with H_1 torsion-free (cited from memory, not re-read), plus (H_P).
* Lemma 4.2: the passage from "dD = 0 on tangent spaces" to "constant on components" uses characteristic 0 and reducedness. Standard.
