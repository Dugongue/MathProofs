# WeilFrontierObstacleErasure — definitions, statements, proofs

Written proofs only. Status labels: PROVED, CONDITIONAL on X, OPEN, KILLED. Obstacle labels: GENUINE, RELATIVIZED (to instrument I, escaped by J), ARTEFACT, REDUCED (to Y). The Hodge conjecture remains open; nothing below proves a new case of it unconditionally.

---

## 0. Corrections to the record (read first)

**0.1 Discriminant compensation is Schoen's.** The statement "HC for generic split Weil 2(n+1)-folds implies HC for all Weil 2n-folds" (repository hodge/ programme, `agent2_weil_cycles.md` §3.1 and `MASTER_SYNTHESIS.md` §C) is, for n = 2, Schoen, *Compositio Math.* 114 (1998), Prop. 10 (degenerate discriminant −1 sixfolds to a product of a Weil fourfold of arbitrary discriminant and a Weil surface). Markman (arXiv 2502.03415) uses exactly this to pass from split sixfolds to all fourfolds. The general-n version (Theorem 2 below) is the same mechanism. Credit: Schoen.

**0.2 Exact scope of Markman.** 2502.03415: Weil classes are algebraic on every polarized Weil sixfold of discriminant −1, every imaginary quadratic K; hence on all Weil fourfolds (Schoen) and HC for abelian fourfolds; 2509.23403 records HC for all abelian varieties of dimension ≤ 5. The object E = Φ(F₁^∨ ⊠ F₂) of his main theorem is *not* semiregular; the semiregular object is obtained by a Ḡ-equivariant descent to Y = (X × X̂)/Ḡ (Ḡ a finite group of translations of order (d+1)², rank 8d coprime to it) followed by a μ_{8d}-twisted normalization, and the semiregularity proof "is special to genus 3" (2502.03415, after Thm. "algebraicity").

**0.3 The "Schottky wall" is an artefact.** `w5_l4_weil_eightfolds_and_markman_n4_wall.md` lists as Wall 1 that a very general principally polarized abelian fourfold is not a Jacobian. A semiregular object at a *single* point of a Weil family suffices (Theorem 8). The location of the starting point (Jacobian locus, product locus, CM point) is irrelevant. ARTEFACT.

**0.4 The "Semiregularity–Obstruction Conservation Law" is overclaimed.** `c1r3_markman_n3_to_n4_split_eightfolds.md` §3 and `w5_l4_...` Wall 2 assert dim ker σ_F ≥ 5 for every simple object F on an abelian fourfold with Mukai vector in the invariant plane, for every δ and D. The argument compares ext² with rank(o_v) = 12. The relevant comparison is with dim HT²(X) = 28. What Serre duality actually gives is dim ker σ_F ≥ ext²(F,F) − 28 = χ(F,F) + 2 ext¹(F,F) − 30 (Theorem 10). This forces a kernel only when χ(F,F) > 30 − 2 ext¹(F,F). The low-χ window is not excluded. Conversely, the same report's §4.3 claim that the law "does not hold on A₈" misses that for Orlov images of exterior products the obstruction is inherited exactly (Theorem 9). Both statements need replacing by Theorems 9–10.

**0.5 Non-split eightfold families contain no X × X̂ points.** Markman's construction puts a *split* Weil structure on X × X̂ (discriminant (−1)ⁿ; 2502.03415 §§2–3). So it cannot start on a non-split eightfold family, which needs either split tenfolds (Theorem 2) or a different starting object.

---

## 1. Setup and standard facts

K = ℚ(√−D) is imaginary quadratic. A *Weil 2n-fold* is (A, η, ω): an abelian variety A of dimension 2n, an embedding η: K → End_ℚ(A) whose two eigenspaces on H^{1,0}(A) both have dimension n, and a K-compatible polarization ω (η(a)^*ω = N(a)ω). Put V = H¹(A, ℚ), a 2n-dimensional K-space. H(u,v) = E(η(√−D)u, v) + √−D·E(u,v) is a K-hermitian form of signature (n,n). Its discriminant is d = det H ∈ ℚ^×/N(K^×), with sign (−1)ⁿ. The structure is *split* if d ≡ (−1)ⁿ. The Weil space is W_A = (∧^{2n}_K V) ⊂ H^{2n}(A, ℚ), a K-line (2-dimensional over ℚ). Over ℂ, V_ℂ = V⁺ ⊕ V⁻ (the eigenspaces of η(√−D)), and W_A ⊗ ℂ = ∧^{2n}V⁺ ⊕ ∧^{2n}V⁻. Complex conjugation swaps the two lines. Write HC_W(A) for "W_A is spanned by classes of algebraic cycles".

Facts used (all standard):

- **(F1) Landherr.** Two K-hermitian forms of equal dimension, signature and determinant class are isometric. So (n, K, d) determines a connected Shimura datum for G = U(H), with symmetric domain of dimension n². Write Sh(n,d) for a connected component of the corresponding Shimura variety, with level structure fine enough that a universal family 𝒜 → Sh(n,d) exists (van Geemen, *An introduction to the Hodge conjecture for abelian varieties*, Th. 5.2, 6.12).
- **(F2) Weil.** For Hodge-generic (A, η, ω) the Hodge group is SU(H) and the Hodge ring is the ring of SU(H)-invariants: Hdg^k(A) = ℚω^k for k ≠ n, and Hdg^n(A) = ℚωⁿ ⊕ W_A. A flat class in H^*(𝒜_t) stays Hodge on the Hodge-generic fibre if and only if it lies in Inv(V,H) := ℚ[ω] ⊕ W. W is primitive (ω·W = 0). The reason is that ω·W is SU(H)-invariant in degree 2n+2, where the invariants are ℚω^{n+1}, while the centre of U(H) acts on W through det and trivially on ℚω^{n+1}.
- **(F3) Shimura signature.** For a polarized weight-one ℚ-Hodge structure with K-action, the hermitian form has signature (p,q) if and only if the eigenspace multiplicities on H^{1,0} are (p,q).
- **(F4) Hasse–Minkowski / Meyer.** An indefinite quadratic form over ℚ in ≥ 5 variables is isotropic.
- **(F5) Real approximation.** For a connected linear algebraic group G over ℚ, G(ℚ) is dense in G(ℝ) (Platonov–Rapinchuk, Algebraic Groups and Number Theory, Thm. 7.7).
- **(F6) Relative Chow varieties.** For a projective family 𝒜 → S with relatively ample L, the cycles of fixed dimension and L-degree ≤ B in fibres are parametrized by a scheme Chow_{≤B}(𝒜/S) that is proper over S with finitely many irreducible components (Kollár, *Rational Curves on Algebraic Varieties*, I.3–I.4). Cycle classes are locally constant along connected families of cycles.
- **(F7) Buchweitz–Flenner** (Duke 2003, Th. 5.1), with Markman's twisted version for abelian varieties (2502.03415 §10). Let a perfect complex or (twisted) sheaf E on a fibre be *semiregular*, meaning the map σ: Ext²(E,E) → ⊕_p H^{p+2}(Ω^p), e ↦ Σ_p (−1)^p/p!·tr(At(E)^p ∘ e), is injective. Then E deforms over the germ of the locus where ch(E) (respectively κ(E) = exp(−c₁/r)ch(E)) stays of Hodge type.

---

## 2. Theorem 1 (Witt structure of Weil hermitian forms) — PROVED

Let H have dimension 2n ≥ 2, signature (n,n) and determinant d. Then:

(a) The anisotropic kernel of H has K-dimension 0 or 2.

(b) H is split ⟺ the Witt index of H is n ⟺ H ≅ (hyperbolic plane)ⁿ.

(c) If H is non-split, then H ≅ (hyperbolic plane)^{n−1} ⊥ H₀ with H₀ binary, anisotropic, of signature (1,1), and det H₀ ≡ (−1)^{n−1} d ≢ −1.

*Proof.* q(x) = H(x,x) is a ℚ-quadratic form in 4n variables, indefinite. A K-subspace on which H is anisotropic and indefinite has K-dimension ≤ 2: in K-dimension m ≥ 3 the associated quadratic form has 2m ≥ 6 variables and is isotropic by (F4), and an isotropic vector for q is isotropic for H. By Witt decomposition H ≅ (hyp)^w ⊥ H_an. H_an has signature (n−w, n−w), so it is 0 or indefinite of dimension 2(n−w) ≤ 2. That gives (a). A binary form ⟨a,b⟩ is isotropic ⟺ −ab ∈ N(K^×) ⟺ det ≡ −1. Since det(hyp) = −1, det H = (−1)^w det H_an. If H_an = 0 then w = n and d ≡ (−1)ⁿ. If H_an = H₀ is binary then w = n−1, det H₀ ≡ (−1)^{n−1}d, and H₀ anisotropic ⟺ det H₀ ≢ −1 ⟺ d ≢ (−1)ⁿ. ∎

*Consequence.* The ℚ-rank of SU(H) is n in the split case and n−1 otherwise. This is the group-theoretic form of the split / non-split dichotomy that Brosnan's degeneration remark (arXiv 2609.14169, as reported in `w5_l4_...`) refers to.

---

## 3. Theorem 2 (compensation ladder; Schoen's mechanism for all n) — PROVED

Fix K. Suppose the Weil classes are algebraic on the Hodge-generic member of every split Weil 2m-fold family. Then for every n < m and every discriminant d, the Weil classes are algebraic on every Weil 2n-fold of discriminant d.

*Proof.* Downward induction on n. Each step only needs the generic split member of the next family, and "every Weil 2n-fold" includes the generic split 2n-fold. So it suffices to show: HC_W on the generic split 2(n+1)-fold implies HC_W on every Weil 2n-fold.

*Step 1 (the product point).* Let (A, η_A, ω_A) be a Weil 2n-fold with determinant d; d has sign (−1)ⁿ. Let c = |d| and H_S = ⟨1, −c⟩. Then det(H_A ⊥ H_S) = −c·d = (−1)^{n+1}|d|² ≡ (−1)^{n+1}. A Weil surface (S, η_S, ω_S) with hermitian form H_S exists: the U(1,1) domain is non-empty, and every point of it is a polarized weight-one Hodge structure with K-action of signature (1,1), so it is of Weil type by (F3). X = A × S, with η = η_A × η_S and ω = ω_A + ω_S, is a Weil 2(n+1)-fold with split form H_A ⊥ H_S. By (F1) it is a point of Sh(n+1, split).

*Step 2 (spreading).* By hypothesis the flat sub-local system 𝕎 of Weil classes is algebraic on the very general fibre. By Theorem 4(b) it is algebraic on every fibre, X included.

*Step 3 (contraction).* W_X ⊂ W_A ⊗ W_S, because ∧^{2n+2}_K(V_A ⊕ V_S) = ∧^{2n}_K V_A ⊗_K ∧²_K V_S. W_S consists of rational (1,1)-classes, which are algebraic by Lefschetz. The intersection pairing restricted to W_S is non-degenerate: W_S is the SU(H_S)-invariant part of H²(S), and the invariant pairing makes it orthogonal to the non-trivial isotypic part.

For t ∈ W_S, the correspondence c_t(y) = pr_{A*}(y · pr_S^* t) preserves algebraicity and satisfies c_t(w ⊗ v) = (∫_S v·t)·w. Take a nonzero x ∈ W_X and view it in W_A ⊗ W_S ≅ Hom(W_S^∨, W_A). Non-degeneracy gives some t ∈ W_S with c_t(x) ≠ 0. So W_A contains a nonzero algebraic class y.

*Step 4 (K-translates).* Choose a ∈ 𝒪_K generating a power 𝔭^h of a split prime ideal 𝔭 ≠ 𝔭̄. Then η_A(a)^* acts on the two complex lines of W_A ⊗ ℂ by σ(a)^{2n} and σ̄(a)^{2n}. These differ: equality would give 𝔭^{2nh} = 𝔭̄^{2nh}. So y and η_A(a)^*y are linearly independent and span the 2-dimensional W_A. Both are algebraic. ∎

*Remark.* Only the generic split member is used at each stage, so a single split 2m-fold family per K controls every lower Weil family over K. The ladder is one-way. No mechanism is known that goes from all Weil 2n-folds to the generic split 2(n+1)-fold; see Corollary 5.2 for why density alone fails.

---

## 4. Theorem 3 (boundary transfer and boundary blindness) — PROVED

Let 𝒜 → Δ* be a one-parameter degeneration of Weil 2n-folds of discriminant d with unipotent monodromy, and suppose the K-action extends to the semi-abelian Néron model. Let I = W_{−2}H₁ be the weight −2 part of the limit mixed Hodge structure on H₁. Then:

(a) I is a K-subspace, totally isotropic for H, of some K-dimension k ≤ Witt index (Theorem 1). Gr^W_{−1} = I^⊥/I is H₁ of the abelian part B. B is a Weil 2(n−k)-fold with hermitian form H|_{I^⊥/I} of discriminant (−1)^k d.

(b) The limit Weil space is pure. As a Hodge structure it is W_B ⊗ T, where T is a one-dimensional K-line of pure Tate type (k,k). So its Hodge-theoretic content is exactly that of the Weil classes of the abelian part B.

(c) (Boundary blindness) In each case below, every boundary stratum has abelian part with HC_W known.
- Non-split sixfolds: k ∈ {1, 2}; the abelian part is a non-split Weil fourfold (Markman + Schoen) or a non-split Weil surface (Lefschetz).
- Split eightfolds: k ∈ {1, 2, 3, 4}; the abelian part is a split sixfold (Markman), a split fourfold, a surface, or a point.
- Non-split eightfolds: k = 1 gives a non-split sixfold, which is open. k = 2, 3 give known cases.

*Proof.* Endomorphisms preserve the weight filtration, which is functorial, so I and I^⊥ are K-stable. For degenerations of abelian varieties, W_{−2} = Im N and W_{−1} = Ker N = (Im N)^⊥ with respect to the polarization E. Since N is E-skew with N² = 0, E(Nx, Ny) = −E(x, N²y) = 0, so I = Im N is E-isotropic. Being K-stable, it is H-isotropic (H is built from E and η(√−D)). The E-orthogonal and H-orthogonal of a K-subspace coincide. Gr_{−1} is polarized by the induced form and carries the induced K-action. By Witt cancellation (H ≅ (hyp)^k ⊥ H|_{I^⊥/I}), the induced hermitian form has signature (n−k, n−k), so B is of Weil type by (F3). Its determinant is (−1)^{−k}d ≡ (−1)^k d. This is (a).

For (b): N acts on ∧^{2n}_K V as the derivation induced by a nilpotent K-linear map, that is, by tr_K(N) = 0. So W is N-invariant, as it must be, since W is a flat sub-local system. The weight filtration on ∧^{2n}_K is induced. The top exterior power of a filtered K-space is canonically the tensor product of the top exterior powers of its graded pieces: det_K I ⊗ det_K(I^⊥/I) ⊗ det_K(V/I^⊥). The first and third factors are K-lines inside pure Tate structures (Gr_{−2} ≅ ℚ(1)^{2k}, Gr_0 ≅ ℚ^{2k}), so their tensor product is a K-line of Tate type. The middle factor is W_B. (c) is (a) plus Theorem 1 (the Witt index caps k), Markman (0.2) and Lefschetz (1,1). ∎

*What this erases and what it does not.* Cycles specialize from the generic fibre to the boundary, never the other way. So (c) does not yield HC_W on the interior. What it shows is that every method reading only the graded limit data at the boundary is blind to the frontier: for split eightfolds and non-split sixfolds that data is entirely algebraic. Type: RELATIVIZED. The instrument is the graded limit mixed Hodge structure; the obstacle lives in the extension data and in deformation from the boundary. Degeneration methods therefore REDUCE to a log-semiregularity statement on a boundary object. That is the same input as Theorem 8, so degenerations are not a cheaper escape.

---

## 5. Bounded degree on the Weil family

Fix (n, K, d) and the universal family 𝒜 → S = Sh(n,d), with relatively ample L. For B ∈ ℕ let

  T_B = { t ∈ S : W_t ⊂ span_ℚ{[Z] : Z ⊂ 𝒜_t effective of dimension n, L-degree ≤ B} }, and δ(t) = min{B : t ∈ T_B} ∈ ℕ ∪ {∞}.

**Theorem 4 (closedness, dichotomy) — PROVED.** (This is the Weil case of the general principle proved in the companion package HodgeSandwichAndUniformWitnessReductions; a self-contained proof is given here.)

(a) Each T_B is a closed algebraic subset of S, defined over a number field if S is.

(b) The following are equivalent: HC_W at one very general point; T_B = S for some B; T_B is Zariski-dense for some B; δ is bounded on some Zariski-dense set; HC_W at every point of S.

(c) (Witness-growth dichotomy) Either δ is bounded on S, or for every B the set {δ ≤ B} lies in a proper closed subset. In the second case δ is unbounded on every Zariski-dense subset, in particular on every Hecke orbit.

*Proof.* (a) Let N = dim H^{2n}. Let C = Chow_{≤B}(𝒜/S) and C^{(N)} its N-fold fibre power over S, proper over S with finitely many connected components Γ (F6). Along a path in Γ the classes [Z₁], …, [Z_N] are flat sections. W is a flat sub-local system, because monodromy lies in U(H) and acts on W through a character. So the condition W_t ⊂ span([Z_j]) is constant on Γ. Since any span of classes is spanned by ≤ N of them, T_B is the union of the images of the finitely many Γ where the condition holds. These images are closed because the maps are proper.

(b) If HC_W holds at a very general t₀, then t₀ ∈ ∪_B T_B. A very general point avoids every countable union of proper closed subsets, so some T_B = S. T_B is closed, so Zariski-dense implies T_B = S. The remaining implications are immediate.

(c) follows from (a) and (b). ∎

**Corollary 4.1 (Σ⁰₁ form) — PROVED,** modulo the standard effectivity of algebraic de Rham cycle classes over number fields (Simpson, Theoret. Comput. Sci. 392 (2008)). "HC_W on the generic member of Sh(n,d)" is equivalent to a Σ⁰₁ sentence. The witness is a generically finite dominant C′ → S defined over a number field, a relative cycle 𝒵 ⊂ 𝒜 ×_S C′, and a ℚ̄-point c ∈ C′ at which the W_dR-component of [𝒵_c] is nonzero. Sufficiency: the K-translates of a nonzero element of W span W, and ωⁿ is algebraic, so T_{deg 𝒵} contains a dense open set. Necessity: take a multisection of a dominating component in (a). Failure is therefore Π⁰₁, and cannot be certified by any finite search.

**Theorem 5 (known-algebraic special loci in every frontier family) — PROVED,** given Markman (0.2), Schoen and Lefschetz (1,1).

(a) Sh(3,d) with d non-split contains, for every factorization d ≡ d₁d₂ with d₂ < 0, the special subvariety Sh(2,d₁) × Sh(1,d₂) (points isogenous to fourfold × surface), of dimension 4 + 1 = 5 out of 9.

(b) Sh(4,d) for any d contains Sh(3,split) × Sh(1,−d), of dimension 9 + 1 = 10 out of 16, and Sh(2,d₁) × Sh(2,d₂) with d₁d₂ ≡ d, of dimension 8.

(c) HC_W holds on all these loci, on all their Hecke translates, and on CM points (for example the point E^{2n}, E with CM by 𝒪_K, whose Hodge ring is generated by divisors; see the companion package HodgeObstacleMapAndSynthesis). The union of Hecke translates of any of them is analytically dense in S.

*Proof.* The form inclusions H₆ ⊥ H₂ ≅ H (resp. H₄ ⊥ H₄′ ≅ H) exist by (F1): dimension, signature and determinant match (for (b), (−1)·(−d) = d). They induce morphisms of Shimura data, whose points are K-isogenous to products. On a product B × S′, W_{B×S′} ⊂ W_B ⊗ W_{S′} (§1). When HC_W(B) and HC_W(S′) hold, W_B ⊗ W_{S′} is spanned by products of algebraic classes, so every element of W_X is algebraic. K-isogenies φ give K-equivariant isomorphisms φ_* on rational cohomology. These carry W to W and algebraic classes to algebraic classes. Hecke translates g·Z, g ∈ G(ℚ), parametrize K-isogenous varieties. By (F5), G(ℚ)·Z̃ is dense in the symmetric domain. ∎

**Corollary 5.1 (frontier = one boundedness question) — REDUCED.** For each frontier family S ∈ {Sh(3, non-split), Sh(4, d)}, HC_W on S is equivalent to the boundedness of the integer function δ on some Zariski-dense subset of the known-algebraic set 𝒦 = ∪_g g·Z of Theorem 5. On 𝒦 ∩ S(ℚ̄), δ is a total function, computable by search given an enumeration of 𝒦 ∩ S(ℚ̄), since HC_W holds there.

**Corollary 5.2 (why Hecke density does not suffice) — PROVED.** A Hecke translate by an isogeny of degree N transports a witness of degree e to one whose degree is bounded only by a function of N and e that grows with N. From a fixed point there are only finitely many K-isogenies of bounded degree, so N → ∞ along any infinite sequence of distinct translates. Transported witnesses therefore have no uniform degree bound. Theorem 4(c) says this is not a defect of the transport: if HC_W fails generically, every witness family on 𝒦 has unbounded degree. The repository's "Compactness–Complexity Escape Wall" (`m4_adams_archimedean_zp_hodge_crossover.md`) is this corollary. Type REDUCED: it is the uniformity question itself, not a separate barrier.

**Lemma 5.3 (confinement) — PROVED.** A construction carried out on a family over a proper special subvariety Z ⊊ S proves HC_W at most on Z and its Hecke translates. The cases covered are Shimura curves in the Weil locus, product loci, CM points, Kuga–Satake subloci, and Jacobian-of-X × X̂ loci. A Hodge-generic point of S lies on no proper special subvariety, because the smallest special subvariety through a point is the one cut out by its Mumford–Tate group. Escaping requires Theorem 4 (a uniform degree) or Theorem 8 (deformation).

---

## 6. Lemma 6 (off-middle closure) — PROVED

Let A be a Hodge-generic Weil 2n-fold. Let R(A) ⊂ H^*(A, ℚ) be the smallest subspace containing Hdg^k(A) for all k ≠ n and closed under cup product, Pontryagin product, the Fourier transform ℱ, and a^*, a_* for a ∈ End(A) = 𝒪_K (up to finite index). Then R(A) = ℚ[ω], so R(A) ∩ W_A = 0.

*Proof.* By (F2), Hdg^k = ℚω^k for k ≠ n. ℚ[ω] is closed under cup product. ℱ(ω^k) ∈ ℚω^{2n−k}: ℱ is induced by the Poincaré bundle and is equivariant for the group preserving E, and ℚω^{2n−k} is the invariant line. x * y = ±ℱ^{−1}(ℱx · ℱy), so ℚ[ω] is closed under Pontryagin product. a^*ω = N(a)ω, and a_* = deg(a)·(a^*)^{−1} on cohomology. ℚ[ω] ∩ H^{2n} = ℚωⁿ, and ℚωⁿ ∩ W = 0. ∎

This one lemma contains the Product No-Go (`agent2_weil_cycles.md` §4.1: Pontryagin products of pushforwards of lower-dimensional varieties), the Pontryagin Weight No-Go (`r17_a2_kerr_tayou_prym_ceresa_weil6.md` §3: only Beauville weight-0 parts carry classes, and those lie in Hdg^{≠n}), and the C^{(3)} trap (`r19_a2_level3_p3_correspondences_nogo.md` §3). Instrument I: classes generated from off-middle Hodge classes of A by functorial operations. Escaped by J: middle-degree data not generated that way. Examples are an n-dimensional subvariety not dominated by a product, a sheaf whose ch_n is not a polynomial in lower data, or a correspondence from a variety whose middle cohomology carries W.

---

## 7. Theorem 7 (Box-Product Hodge-Locus No-Go) — PROVED (new)

Let X = B × S′ be a product point of a Weil family. Here (B, η_B, ω_B) is a Weil 2n-fold, (S′, η_{S′}, ω_{S′}) is a Weil 2m-fold, η = η_B × η_{S′} and ω_X = ω_B + ω_{S′}. Let α ∈ H^*(B, ℚ) and β ∈ H^*(S′, ℚ). If α ⊗ β ∈ Inv_X := ℚ[ω_X] ⊕ W_X, that is, if α ⊗ β stays Hodge on the Hodge-generic deformation of (X, η, ω_X), then the W_X-component of α ⊗ β is zero.

Hence none of the following can deform to the Hodge-generic member of the Weil family of X while carrying a Weil component:
- a product cycle Z_B × Z_{S′};
- the Chern character ch(F ⊠ G) or κ(F ⊠ G) = κ(F) ⊗ κ(G) of an exterior product of perfect complexes (possibly twisted by a B-field of the form p^*b₁ + q^*b₂);
- the class of any object whose characteristic class is a pure Künneth tensor.

*Proof.* Let G_B = SU(H_B) and G_{S′} = SU(H_{S′}). Then G_B × G_{S′} ⊂ SU(H_B ⊥ H_{S′}), so Inv_X ⊂ Inv_B ⊗ Inv_{S′}, with Inv_B = ℚ[ω_B] ⊕ W_B and similarly for S′ (invariants of a product group on a tensor product). By reductivity, H^*(B) = Inv_B ⊕ N_B and H^*(S′) = Inv_{S′} ⊕ N_{S′}, with N the sums of non-trivial isotypic components. Write α = α₀ + α₁ and β = β₀ + β₁. Then α ⊗ β ∈ Inv_B ⊗ Inv_{S′} forces α₀⊗β₁ = α₁⊗β₀ = α₁⊗β₁ = 0. If α ⊗ β ≠ 0, this gives α₁ = β₁ = 0.

Now write α = a + u and β = b + v with a ∈ ℚ[ω_B], u ∈ W_B, b ∈ ℚ[ω_{S′}], v ∈ W_{S′}. Inv_B ⊗ Inv_{S′} is the direct sum of ℚ[ω_B]⊗ℚ[ω_{S′}], ℚ[ω_B]⊗W_{S′}, W_B⊗ℚ[ω_{S′}] and W_B⊗W_{S′}. We have ℚ[ω_X] ⊂ ℚ[ω_B]⊗ℚ[ω_{S′}] and W_X ⊂ W_B⊗W_{S′} (Künneth: ∧^{2n+2m}_K(V_B ⊕ V_{S′}) = ∧^{2n}_K V_B ⊗_K ∧^{2m}_K V_{S′}). So the W_X-component of α ⊗ β is u ⊗ v, and it must lie in W_X.

**Claim: W_X contains no nonzero rational pure tensor.** Over ℂ, W_X ⊗ ℂ = (L_B⁺ ⊗ L_{S′}⁺) ⊕ (L_B⁻ ⊗ L_{S′}⁻), where L^± = ∧^{top}V^±. A rational u ≠ 0 is u = c·u⁺ + c̄·u⁻ with c ≠ 0, since conjugation swaps L⁺ and L⁻; likewise v = e·v⁺ + ē·v⁻. The (+,−) component of u ⊗ v is c·ē·u⁺⊗v⁻ ≠ 0, so u ⊗ v ∉ W_X. Hence u ⊗ v = 0. ∎

*Escape (exact).* At a product point the Weil classes are algebraic. By the Claim, each nonzero one has tensor rank exactly 2 in W_B ⊗ W_{S′}: it is a sum of two product cycles and never a single one. A single product of Weil classes has a nonzero component in the "conjugate" Weil space (L⁺⊗L⁻ ⊕ L⁻⊗L⁺), which is the Weil space of the structure η_B × η̄_{S′}. To deform off the product locus, an object's characteristic class must have Künneth tensor rank ≥ 2 inside W_B ⊗ W_{S′}. Candidates are cones and extensions of two box products, Fourier–Mukai images of box products under equivalences of D(B × S′) that mix the factors (these exist only where Hom(B, S′^∨) ≠ 0-type structure is present), or twisted sheaves whose B-field has a component in H¹(B) ⊗ H¹(S′). No repository no-go addresses tensor-rank-2 objects. OPEN.

*Consistency with Markman.* His E = Φ(F₁^∨ ⊠ F₂) is a box product on X × X, but the Weil structure lives on X × X̂, where X alone carries no Weil structure, and Φ mixes the factors. Theorem 7 does not apply. This is precisely the "mixing equivalence" escape.

---

## 8. Theorem 8 (single-point semiregularity principle) — PROVED, given (F7)

Let S be any Weil family Sh(n,d), t ∈ S any point, and E a perfect complex (or a twisted sheaf in Markman's sense) on 𝒜_t with κ(E) ∈ Inv(V,H) = ℚ[ω] ⊕ W, a nonzero W-component, and E semiregular. Then HC_W holds on all of S.

*Proof.* κ(E) stays Hodge on all of S by (F2). By (F7), E deforms over a neighbourhood U of t in S. The ch_n of the deformed objects gives algebraic classes with nonzero W-component on U, with bounded degree: a flat family of objects over a connected base has a relative Quot/Hilbert presentation of bounded degree after shrinking U. So T_B ⊇ U for some B. U is Zariski-dense, so T_B = S by Theorem 4. The K-translates of a nonzero W-component span W. ∎

*Erased by Theorem 8.* The Schottky wall (0.3): ARTEFACT. Confinement (Lemma 5.3) for deformation methods: the starting point may lie on any special locus. In particular, the 10-dimensional product loci of Theorem 5(b), the Jacobian × dual loci and CM points are all admissible starting points.

---

## 9. Theorem 9 (Künneth semiregularity equivalence) — PROVED

Let X₁, X₂ be smooth projective with trivial Todd class (for example abelian varieties). Let F_i ∈ D^b(X_i) and let Φ: D^b(X₁ × X₂) → D^b(Y) be a Fourier–Mukai equivalence. Put E = Φ(F₁ ⊠ F₂). For F ∈ D^b(X) let τ^i_F: Ext^i(F,F) → HH_{−i}(X) = ⊕_p H^{p+i}(X, Ω^p) be the boundary–bulk (generalized trace) map e ↦ tr(exp(−At_F) ∘ e). Then τ^0_F(id) = ch(F) and τ²_F = σ_F. The statement:

E is semiregular ⟺ for i = 1, 2: σ_{F_i} is injective, τ¹_{F_i} is injective, and τ⁰_{F_i} is injective on Hom(F_i, F_i) (automatic for F_i simple with ch(F_i) ≠ 0).

The equivariant version also holds. Suppose G_i ⊂ X_i are finite groups of translations, F_i are G_i-equivariant, and Ē is the descent of the (G₁ × G₂)-equivariant object E to Y/Ḡ, where Ḡ ≅ G₁ × G₂ acts freely. Then Ē is semiregular ⟺ the same three conditions hold on the G_i-invariant subspaces Ext^•(F_i,F_i)^{G_i}.

*Proof.* (i) Künneth: Ext^•(F₁⊠F₂, F₁⊠F₂) = Ext^•(F₁,F₁) ⊗ Ext^•(F₂,F₂), and HH_•(X₁×X₂) = HH_•(X₁) ⊗ HH_•(X₂).

(ii) Multiplicativity: At(F₁⊠F₂) = At(F₁)⊠1 + 1⊠At(F₂). The two summands commute (both have total degree 2), so exp(−At) factors. The trace is multiplicative on exterior products. Hence τ_{F₁⊠F₂} = τ_{F₁} ⊗ τ_{F₂}, up to the Koszul sign.

(iii) Invariance: Φ induces isomorphisms Ext^•(F₁⊠F₂, F₁⊠F₂) ≅ Ext^•(E,E) and Φ^{HH}: HH_•(X₁×X₂) ≅ HH_•(Y), intertwining the categorical Chern character maps (Căldăraru, *The Mukai pairing I, II*; Căldăraru–Willerton 2010; Macrì–Stellari 2009). The HKR identification differs from the one making Φ^{HH} cohomological by multiplication by td^{1/2}, which is 1 here. So σ_E corresponds to τ_{F₁⊠F₂} restricted to Ext².

(iv) Grading: Ext² = ⊕_{i+j=2} Ext^i(F₁) ⊗ Ext^j(F₂), and τ^i ⊗ τ^j lands in HH_{−i}(X₁) ⊗ HH_{−j}(X₂). For distinct (i,j) these are distinct summands, since HH_{−i} is the q − p = i part. So σ_E is injective ⟺ each τ^i_{F₁} ⊗ τ^j_{F₂} with i + j = 2 is injective ⟺ each factor is injective, as a tensor product of linear maps between non-zero spaces is injective iff both are.

(v) Equivariant version: Ext_{Y/Ḡ}(Ē,Ē) = Ext_Y(E,E)^Ḡ, and invariants of G₁ × G₂ on a tensor product are the tensor product of invariants. Translations act trivially on rational cohomology, so HH_{−2}(Y/Ḡ) ≅ HH_{−2}(Y) compatibly. ∎

*Relation to the repository.* `c1r3_...` §4.1 ("Künneth inheritance wall") proved one direction (ker σ_{F_i} ⊂ ker σ_E). Theorem 9 is the equivalence. Its value is as a REDUCTION: semiregularity of Markman-type objects on a Weil 2n-fold is a statement about objects on an abelian n-fold, including the equivariant descent that made n = 3 work.

---

## 10. Theorem 10 (the fourfold criterion) — PROVED; the window is CONDITIONAL

Let X be an abelian fourfold, G ⊂ X a finite group of translations, and F a simple G-equivariant object. Put ext^i_G = dim Ext^i(F,F)^G and χ_G = Σ(−1)^i ext^i_G = χ(F̄, F̄), where F̄ is the descent of F to X/G.

(a) Under Serre duality (K_X trivial) σ_F^G is, up to sign, the dual of the bulk–boundary map κ_F^G: HT²(X) = H²(𝒪) ⊕ H¹(T) ⊕ H⁰(∧²T) → Ext²(F,F)^G. Hence σ_F^G is injective ⟺ κ_F^G is surjective.

(b) dim ker σ_F^G ≥ ext²_G − 28 = χ_G + 2·ext¹_G − 30. So semiregularity requires χ_G ≤ 30 − 2·ext¹_G. If F is moved non-trivially by translations and Pic⁰ (ext¹_G ≥ 8), this means χ_G ≤ 14.

(c) τ¹ injectivity requires ext¹_G ≤ dim HH_{−1}(X) = 56.

*Proof.* (a) The target of σ is ⊕_p H^{p+2}(Ω^p) (dimensions 6, 16, 6). Its Serre dual is ⊕_p H^{2−p}(Ω^{4−p}) ≅ ⊕ H^{2−p}(∧^p T) = HT²(X), using K_X ≅ 𝒪. Ext²(F,F) is self-dual under Serre duality for a fourfold with trivial canonical bundle. The Serre pairing is G-invariant, so it remains non-degenerate on invariants. Under these identifications σ is adjoint to the action map κ. This is the boundary–bulk / bulk–boundary adjunction of Căldăraru–Willerton (*The Mukai pairing I*, Thm. on adjointness); in Bloch's original form, the semiregularity map is dual to the map induced by contraction with the Atiyah class. (b) rank σ = rank κ ≤ 28. For simple F, Serre duality gives ext⁰_G = ext⁴_G = 1 and ext³_G = ext¹_G, so ext²_G = χ_G − 2 + 2·ext¹_G. (c) is immediate. ∎

*Audit (0.4).* The repository's bound "dim ker σ ≥ 4Dδ(δA² + B²) + 1 ≥ 5" is not implied by these facts. The proved bound is (b).

*Window (CONDITIONAL on the Euler characteristic formula χ = 8Dδ(δA² + B²) of `c1r3_...` §3, not re-derived here, and only for non-equivariant F with ext¹ = 8).* Semiregularity is possible only if 8Dδ(δA² + B²) ≤ 14, that is, δ = 1 (K = ℚ(i) in that normalization), D = 1, and (A,B) a primitive minimal vector. For equivariant F the relevant number is χ of the descended object on X/G, where the polarization type changes. The window is then open and must be computed case by case.

*Combined (CONDITIONAL on the dimension-independence of Markman's twisted Buchweitz–Flenner verification for abelian varieties, 2502.03415 §10, which we have not re-checked for 8-folds).* By Theorems 8, 9, 10 and Schoen, HC_W for all split Weil eightfolds over K, and hence for all Weil sixfolds over K, follows from:

**(M4)** An abelian fourfold X, finite translation groups G₁, G₂ acting freely on X × X̂ through the Rouquier map, and simple G_i-equivariant objects F_i such that:
- ch(F_i) lie in Markman's rational K-secant plane, with ch(F₁^∨) ⊗ ch(F₂) in his open subset and rank Φ(F₁^∨⊠F₂) ≠ 0 (2502.03415, 2509.23079);
- κ^{G_i}_{F_i}: HT²(X) → Ext²(F_i,F_i)^{G_i} is surjective;
- τ¹ is injective on Ext¹(F_i,F_i)^{G_i}.

(M4) concerns objects on a fourfold only. At one ℚ̄-point it is a finite linear-algebra check, so "∃ (M4)-witness" is a Σ⁰₁ sentence. It is sufficient, not necessary.

---

## 11. Obstacle table for the frontier

Type labels as defined in the header.

| No-go (repository report) | Instrument it relativizes to | Cheapest escaping class | Escape killed by another no-go? | Type / status |
|---|---|---|---|---|
| Product No-Go (`agent2_weil_cycles.md` §4.1) | f_*[Y] for Y dominated by a product, at a Hodge-generic point; classes generated from Hdg^{≠n} (Lemma 6) | Product structure on A itself at special points (Thm 5), plus deformation (Thm 8) or uniform degree (Thm 4) | Naive sheaf version killed by Box No-Go (Thm 7); tensor-rank-2 objects survive | RELATIVIZED (I = off-middle generation; J = middle-degree objects + deformation). Proof correct. |
| Hard Semiregularity (`agent3_secant_realization.md` §4) | Simple centered *divisor* sheaves i_*(V⊗M) on abelian fourfolds; full-Ext² injectivity | Markman's equivariant-descended twisted Orlov images (0.2); equivariant invariants cut Ext² (Thm 9 equivariant) | No | ARTEFACT for the frontier: its class is not the one used by the successful method, and it is stated on fourfolds, where HC_W is known. RELATIVIZED. |
| Fano-of-lines tautology (`agent3_...`) | Transfer of (A,W) to a hypersurface Fano scheme | Not needed: a reformulation, not an obstacle | — | ARTEFACT (faithful re-encoding that worsens the problem; drop). |
| Level-3 Isotrivial Normal-Function (`r18_a2_...` §3) | Codim-2 classes from relative FM of 1-cycle families over isotrivial bases, squared; coupling through H¹(B)⊗H³(A) (level 1) | Direct codim-n objects (sheaves with ch_n carrying W) + Thm 8; level-3 correspondences | Level-3 hosts constrained by the P³ no-go (next row); direct objects not killed | RELATIVIZED. Proof correct as summarized (rests on J_a(P³) = 0 for Hodge level 3). |
| Leray-Spread (`r18_a2_...` §4) | Leray L² classes of Y² on non-isotrivial total spaces; fibre restriction kills L^{≥1} | Classes in L⁰ = H⁰(S, R^{2n}): global relative cycles whose fibre restriction is Weil, e.g. the deformed objects of Thm 8 | No | RELATIVIZED (I = normal-function-squared spreads). |
| P³ correspondences (`r19_a2_...`) | Correspondences Γ ∈ CH³(Y × A₆) from non-circular level-3 hosts; for non-split A₆, End(P³)^{σ=1} = (−D, −det H)_ℚ is a division algebra | Hosts with h^{3,0} ≥ 2 carrying SU(3,3)-indecomposable H³; essentially circular (the host must already contain the Weil-type structure) | Effectively yes for non-circular hosts | RELATIVIZED, with the escape circular; the class "non-circular level-3 host" is closed. Note the division-algebra criterion is the P³-avatar of Theorem 1(c). |
| Satake Weight-1 (`r10_a1_...` §3.2) | Weight-1 (Kuga–Satake / QM abelian) realizations of SU(3,3) representations other than V, V^∨ | None within weight 1 (Deligne's classification: only minuscule level-1 representations) | — | GENUINE for weight-1 transfer methods (contradicts Deligne's classification); kills them forever. Irrelevant to sheaf methods. |
| Signature (`r11_a1_...` §3.2) | Weight-2 hosts polarized by the Spin(q_h)-invariant form | SU(3,3)-only hosts; the same report shows these carry W only as a flat trivial summand | Effectively yes | RELATIVIZED. The Spin(q_h)-coupled hypothesis is probably never realizable at all, which would make it ARTEFACT; not settled here. |
| Pontryagin Weight (`r17_a2_...` §3) | Beauville components of cycles generated from curves; only weight-0 parts carry classes | n-dimensional generators (Lemma 6) | No | RELATIVIZED (special case of Lemma 6). |
| Polarization-Twisting (`r17_a2_...` §1) | Changing the polarization on a fixed Hodge-generic A (NS = ℚω, det scales by squares) | Change the variety: Schoen compensation (Thm 2) | No | ARTEFACT as an obstacle to HC: the discriminant is an isogeny invariant (van Geemen Th. 5.2(3)). ERASED by Thm 2, modulo split 2(n+1)-folds. |
| Schottky wall (`w5_l4_...` Wall 1) | Requiring the starting abelian fourfold to be very general | Any single point (Thm 8) | — | ARTEFACT (0.3). |
| Conservation law (`c1r3_...` §3; `w5_l4_...` Wall 2) | Simple objects on an abelian fourfold, non-equivariant, large χ | Low-χ window; equivariant descent (Thm 10) | — | Overclaimed (0.4); correct form is Thm 10(b). REDUCED to (M4). |
| Compactness–Complexity Escape Wall (`m4_...`) | Transport of witnesses along Hecke operators | None needed: it *is* the uniformity question | — | REDUCED (Cor. 5.1–5.2). |

**Construction classes named in the task, kill-checked:**
- *Non-product correspondences:* survive Lemma 6 only if they carry middle-degree data not generated off-middle. OPEN.
- *Degenerations and limit MHS:* boundary-blind (Thm 3c); they reduce to log-semiregularity, which is no cheaper than Thm 8.
- *Families over Shimura curves in the Weil locus:* confined (Lemma 5.3); useful only as hosts of a semiregular starting point (Thm 8).
- *Twisted / Brauer-twisted sheaves:* already used by Markman. They escape the Box No-Go only with a mixing B-field component. OPEN.
- *Non-centered / non-divisor objects:* this is Markman's class; reduced to (M4) by Thms 9–10.
- *Markman secant sheaves on the eightfold side:* exactly (M4). Non-split eightfolds cannot be reached this way (0.5).
- *CM-point witnesses (bounded degree):* dense algebraic sets are free (Thm 5c). The content is uniformity (Cor. 5.1).

---

## 12. Sharpest honest statement

**No unconditional new case of the Hodge conjecture is proved.** Fix K. Weil classes are algebraic on every non-split Weil sixfold of discriminant d over K if any one of the following holds:

1. **(U₆)** δ is bounded on a Zariski-dense subset of the known-algebraic set 𝒦 ⊂ Sh(3,d) (Cor. 5.1; equivalent, not just sufficient).
2. **(S₆)** One semiregular object E on one point of Sh(3,d), with κ(E) ∈ ℚ[ω] ⊕ W and nonzero W-part (Thm 8). It cannot be a pure box product at a fourfold × surface point (Thm 7).
3. **(U₈) or (S₈)** The analogue of 1 or 2 for Sh(4, split) over K (Thm 2, Schoen). (S₈) is implied by **(M4)**, CONDITIONAL on the 8-fold twisted Buchweitz–Flenner step (Thms 9, 10).

Weil classes on Weil eightfolds of discriminant d over K follow from (U₈) or (S₈) for Sh(4,d), or from the analogue for Sh(5, split). Markman's mechanism is unavailable for d ≢ 1 (0.5).

---

## 13. Open questions

1. Decide (M4) for genus-4 Jacobians with Markman's secant sheaves (2509.23079, Ex. 11.2.7) and some translation groups G_i. This means computing Ext^•(F,F)^G and the rank of κ^G: HT²(X) → Ext²(F,F)^G (28 columns).
2. Verify (or refute) the χ formula of `c1r3_...` §3, and compute χ of the descended objects on X/G. Is the equivariant window non-empty for every K?
3. Tensor-rank-2 objects at product points (escape of Thm 7): is there a semiregular extension of two box products on (split sixfold) × (Weil surface)? Theorem 9 extends to direct sums only with cross-Ext terms Ext^•(F,F′) ⊗ Ext^•(G,G′). Compute the criterion.
4. Is the Spin(q_h)-coupled weight-2 Hodge structure of the Signature No-Go realizable at all? If not, reclassify that no-go as ARTEFACT.
5. Log-semiregularity at the k = 1 boundary of Sh(4, split), whose abelian part is a split sixfold with Markman's semiregular object: does a semiregular object on the boundary stratum extend to a log-semiregular object on the degeneration?

---

## Credits

Schoen, Compositio Math. 65 (1988) and 114 (1998) Prop. 10. Markman, arXiv 2502.03415, 2509.23079, 2509.23403. Buchweitz–Flenner, Duke Math. J. 2003. Bloch, Invent. Math. 1972 (semiregularity). Căldăraru, The Mukai pairing I, II; Căldăraru–Willerton, The Mukai pairing I: a categorical approach (2010). Macrì–Stellari, Infinitesimal derived Torelli (2009). Weil, Abelian varieties and the Hodge ring (1977). van Geemen, An introduction to the Hodge conjecture for abelian varieties (1994). Landherr (1936). Kollár, Rational Curves on Algebraic Varieties (1996). Platonov–Rapinchuk. Simpson, Theoret. Comput. Sci. 392 (2008). Moonen–Zarhin. Repository hodge/ programme reports as cited by file name.
