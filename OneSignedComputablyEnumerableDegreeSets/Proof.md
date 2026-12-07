# Mapping degree sets IV: one-signed computably enumerable sets, by intersection

Informal written proof, checked by hand once, not independently audited. Date 2026-12-06. No computation is used in any proof.

This continues the folders **PolynomialMappingDegreeSets** [I], **UnconditionalAndChiralDegreeSets** [II] and **SymmetricComputablyEnumerableDegreeSets** [III] of this repository. Throughout, manifolds are closed, oriented and connected, and D(M,N) = {deg f : f: M → N}.

## 0. Results and status

| | Statement | Status |
|---|---|---|
| Prop 1 | **Intersection principle for infinite sets.** If π_{n−1}(N_i) = 0, D(M_i,N_j) = {0} for i ≠ j, and every nonzero d ∈ ∩_i D(M_i,N_i) is the degree of a π_1-surjective map M_i → N_i for every i, then D(#_i M_i, #_i N_i) = ∩_i D(M_i,N_i). | PROVED-informal, given the gluing lemma of Rong–Wang (quoted, §1) |
| Lemma 2 | In the construction of [III, Cor H], every nonzero degree is the degree of a π_1-surjective map. | PROVED-informal |
| **Thm 3** | **Every computably enumerable set A ⊆ Z_{≥0} with 0 ∈ A, and every computably enumerable A ⊆ Z_{≤0} with 0 ∈ A, is a mapping degree set of closed oriented connected 8-manifolds.** | PROVED-informal, given [III, Cor H], Prop 1, Hilbert–Waring |
| Cor 4 | R·F is a mapping degree set for every R as in Thm 3 and every finite F ∋ 0. In particular **every geometric progression of integers together with 0 is a mapping degree set** (11-manifolds). | PROVED-informal, given Thm 3 and Costoya–Muñoz–Valverde-Morales–Viruel, Thm 5.2 (quoted) |
| Prop 5 | Every c.e. A ∋ 0 equals H(A_+) ∩ (−H(A_−)), with H(T) = {0} ∪ T ∪ Z_{<0}. So the full realisation conjecture follows from realising the sets H(T) with the side conditions of Prop 1. H({1}) = Z_{≤1} is an open case named by Costoya–Muñoz–Valverde-Morales–Viruel. | PROVED-informal (reduction); the H(T) are OPEN |
| §6 | Why the trilinear construction of [I]–[III] cannot be made chiral directly: parity, shears, one-direction pins. | PROVED-informal for the designs stated |
| §7 | Mixed-sign asymmetric c.e. sets, e.g. {0, −1} ∪ {primes} and Z_{≤1}. | OPEN |

Combined with [III, Cor H] and the Löh–Uschold theorem (every D(M,N) is computably enumerable): **a set A ∋ 0 that is symmetric, or contained in Z_{≥0}, or contained in Z_{≤0}, is a mapping degree set if and only if it is computably enumerable.**

## 1. The intersection principle for infinite sets

We use three facts from the literature.

* (F1) [Costoya–Muñoz–Viruel, arXiv 2301.13719, Lemma 3.1] If π_{n−1}(N) = 0, then D(#_i M_i, N) = Σ_i D(M_i,N) (sumset). Read.
* (F2) [same, Lemma 3.2] D(M, #_i N_i) ⊆ ∩_i D(M, N_i). (Compose with the degree-one collapse #_i N_i → N_i.) Read.
* (F3) Gluing lemma [Rong–Wang, *The preimage of submanifolds*, Math. Proc. Camb. Phil. Soc. 112 (1992); Sun–Wang–Wu–Zheng, Osaka J. Math. 49 (2012)], as stated in Neofytidis's survey arXiv 2607.26926, Lemma 3.11: if f_i: M_i → N_i (i = 1..k) are π_1-surjective maps of the same degree d between n-manifolds, n ≥ 3, then there is a π_1-surjective map #_i M_i → #_i N_i of degree d. Read in the survey only; the original papers were not read.

**Proposition 1.** Let M_i, N_i (i = 1..k) be n-manifolds, n ≥ 3, with
(1) π_{n−1}(N_i) = 0 for all i;
(2) D(M_i, N_j) = {0} for i ≠ j;
(3) every nonzero d ∈ ∩_i D(M_i,N_i) is, for every i, the degree of some π_1-surjective map M_i → N_i.
Then D(#_i M_i, #_i N_i) = ∩_i D(M_i,N_i).

*Proof.* ⊆: by (F2), then (F1) and (1), then (2): D(#_j M_j, #_i N_i) ⊆ ∩_i D(#_j M_j, N_i) = ∩_i Σ_j D(M_j,N_i) = ∩_i D(M_i,N_i).
⊇: 0 is the degree of a constant map. For d ≠ 0 in the intersection, (3) and (F3) give a map of degree d. ∎

Costoya–Muñoz–Viruel prove the same identity (their Proposition 3.7) under the hypothesis that the intersection is finite, adding handles S^{n−1} × S^1 whose number grows with the set; the π_1-surjectivity hypothesis (3) replaces the handles and allows infinite intersections.

## 2. π_1-surjective realisation in the symmetric construction

Recall [III]: for a symmetric c.e. A ∋ 0 there are a closed oriented 3-manifold Y with H_1(Y;Z) torsion-free and cup form μ on U = H¹(Y;Z) = A ⊕ B ⊕ C ⊕ D (the summands of [III, §1]), classes η_1, η_2, and 8-manifolds M_1, N_1 with D(M_1,N_1) = {0} ∪ S(μ;α,γ) = A ([II, Thm A\*], [III, Thm G, Cor H]). N_1 is a principal T²-bundle over P × T³ and M_1 a principal T²-bundle over P × Y, P a closed hyperbolic 3-manifold; both are aspherical.

**Lemma 2.** Every nonzero d ∈ D(M_1,N_1) is the degree of a π_1-surjective map M_1 → N_1.

*Proof.* By [III, Prop 2.3 and Thm F], d = μ(x,y,z) for a *normalised* solution x = x_B ∈ B, y = y_C ∈ C, z = z_A ∈ A of the constraint equations, and the frame block of [III, Thm F] is part of the system. Its equations read y_0(x_B)_{f'} = 1, y_0(z_A)_h = 1 with y_0 = (y_C)_0 = ±1 [III, Lemma 2.1]. So x has entry ±1 at the coordinate f' of B, y has entry ±1 at the coordinate c_0 of C, and z has entry ±1 at the coordinate h of A. Since x, y, z lie in three different direct summands of U, the 3 × 3 minor of (x, y, z) at (f', c_0, h) is ±1, so (x, y, z) extends to a basis of U = Hom(H_1(Y;Z), Z). Equivalently the homomorphism π_1(Y) → Z³, γ ↦ (x(γ), y(γ), z(γ)), is onto.

In [II, proof of Thm A\*] (converse direction) d is realised by the bundle map covering g = (pr_P, (x,y,z)): P × Y → P × T³ with fibre matrix K = I. On π_1 the base map is id × (onto map to Z³), hence onto Q × Z³, and the fibre map Z² → Z² is the identity. The image of π_1(M_1) therefore contains the fibre subgroup and maps onto π_1(N_1)/Z², so it is all of π_1(N_1). ∎

## 3. The chiral summand

Let N_2 = CP⁴ and M_2 = #_s CP⁴ (s copies, standard orientations).

* π_7(CP⁴) = π_7(S⁹) = 0 (fibration S¹ → S⁹ → CP⁴).
* Maps from an 8-manifold X to CP⁴ correspond to classes u ∈ H²(X;Z) (CP⁴ → CP^∞ is 9-connected), and the degree is ⟨u⁴,[X]⟩. For X = #_s CP⁴, H² has basis h_1..h_s with h_ih_j = 0 for i ≠ j, so D(M_2, N_2) = {k_1⁴ + … + k_s⁴ : k ∈ Z^s}.
* By the Hilbert–Waring theorem (cited from memory; s = 19 suffices by Balasubramanian–Deshouillers–Dress) we may fix s with **D(M_2,N_2) = Z_{≥0}**.
* Every map to CP⁴ is π_1-surjective.

**Cross terms.** D(M_2, N_1) = {0}: M_2 is simply connected and N_1 aspherical, so every map M_2 → N_1 lifts to the contractible universal cover. D(M_1, N_2) = {0}: let B = P × Y, π: M_1 → B. The Serre spectral sequence of the T²-bundle gives H²(M_1;Q) = π^*H²(B;Q). Indeed, the transgression H¹(B;Q) ⊗ H¹(T²) → H³(B;Q), c_1⊗f_1 + c_2⊗f_2 ↦ c_1e_1 + c_2e_2 (e_ℓ = b_ℓ + η_ℓ), is injective: the H²(P)⊗H¹(Y) component forces the H¹(Y)-parts of c_ℓ to vanish (b_1, b_2 independent), and the H¹(P)⊗H²(Y) component then forces the H¹(P)-parts to vanish (η_1, η_2 independent, as α and γ are nonzero functionals supported on the different summands A and B); and H²(T²) transgresses injectively. So every u ∈ H²(M_1;Z) is rationally π^*v, and u⁴ = π^*(v⁴) = 0 because dim B = 6. Hence every map M_1 → CP⁴ has degree 0.

## 4. Theorem 3

**Theorem 3.** Let T ⊆ Z_{>0} be computably enumerable. Then

D(M_1 # M_2, N_1 # CP⁴) = {0} ∪ T,

where (M_1,N_1) realises the symmetric set {0} ∪ T ∪ (−T) as in §2 and M_2 = #_s CP⁴ as in §3. Reversing the orientation of the CP⁴ summand of the target gives {0} ∪ (−T). All manifolds are closed, oriented, connected and 8-dimensional.

*Proof.* {0} ∪ ±T is symmetric and computably enumerable, so [III, Cor H] gives (M_1,N_1). Apply Proposition 1 with k = 2: (1) N_1 is aspherical and π_7(CP⁴) = 0; (2) is §3 (cross terms); (3) holds by Lemma 2 for (M_1,N_1) and trivially for (M_2,CP⁴). Hence D = ({0} ∪ ±T) ∩ Z_{≥0} = {0} ∪ T. ∎

Examples, now mapping degree sets of 8-manifolds: {0} ∪ {primes}; {0} ∪ {2^k : k ≥ 0}; {0} ∪ K for K the halting set (coded in Z_{>0}), which is not decidable; {0} ∪ {primes p with p + 2 prime}.

## 5. Products with finite sets; geometric progressions

**Quoted.** [Costoya–Muñoz–Valverde-Morales–Viruel, arXiv 2607.27993, Theorem 5.2] For every finite F ⊆ Z with 0 ∈ F and every pair M, M' of closed oriented connected manifolds of equal dimension there are 3-manifolds N, N' with D(N,N') = F and D(M × N, M' × N') = D(M,M')·F. (Read, including the proof, which places no condition on M, M'.)

**Corollary 4.** For R as in Theorem 3 and F finite with 0 ∈ F, the set R·F = ∪_{f∈F} f·R is a mapping degree set of 11-manifolds. In particular, for all integers a ≠ 0 and r, the geometric progression {0} ∪ {a r^k : k ≥ 0} is a mapping degree set.

*Proof.* The first sentence is Theorem 3 plus the quoted theorem. For |r| ≤ 1 the progression is finite (Costoya–Muñoz–Viruel). For r ≥ 2 it is computably enumerable and one-signed, so Theorem 3 applies directly (dimension 8). For r ≤ −2 put R = {0} ∪ {r^{2j} : j ≥ 0} ⊆ Z_{≥0} and F = {0, a, ar}; then R·F = {0} ∪ {a r^{2j}} ∪ {a r^{2j+1}} is the progression. ∎

This answers positively the question of Neofytidis–Wang–Wang whether every geometric progression together with 0 is a mapping degree set ([NWW, Problem 1.8], as listed in arXiv 2303.11922, Problem 1.4; finite progressions were done earlier). Infinite geometric progressions contain no infinite arithmetic progression, so they lie outside the class C of 2607.27993.

## 6. Why the trilinear construction cannot be made chiral directly

These results explain why §1–§4 import the sign from a separate summand instead of building it into the construction of [I]–[III]. Setting: target a principal T^r-bundle over P × T^m with Euler classes E_ℓ in H²(P) ⊕ H¹(P)⊗H¹(T^m) ⊕ ∧²H¹(T^m), source over P × Y.

* **6.1 (parity, [II, Lemma 3.1]).** Without mixed H¹(P)⊗H¹(T^m) parts, (p, t) ↦ (p, −t) preserves every Euler class whatever the H²(P) parts and whether or not they vanish; for m odd it lifts to a self-map of degree −1. Euler classes with no H²(P) part (free fibre entries K_ℓℓ) do not help. Example: adding E_3 = t_1t_3 to the target of [II, Thm A\*] gives degrees −k²β_3(y) with k = K_33, still a symmetric set. PROVED-informal.
* **6.2 (shears).** If the mixed parts are c ⊗ λ_ℓ with λ_ℓ = ι_σω_ℓ for one σ ∈ Z^m (ω_ℓ the ∧²-part), the shear (p,t) ↦ (p, t + σ·s(p)), s: P → S¹ representing c, identifies the target with one without mixed parts. So 6.1 applies. PROVED-informal.
* **6.3 (one-direction pins kill).** Take m = 3, E_1 = b_1 + t_1t_2 + c⊗λ_1(t), E_2 = b_2 + t_2t_3 + c⊗λ_2(t), c ∈ H¹(P), b_1, b_2 independent. For a map of nonzero degree, the H¹(P)-components of x_i = ξ_i + (P-part) are α_i c (other directions are killed as in [II, §1.3, Case A]), K = I, and the c-components of the pulled-back Euler classes give α_1y − α_2x + λ_1(x,y,z) = ζ_1 and α_2z − α_3y + λ_2(x,y,z) = ζ_2, where ζ_ℓ is the c-part of the source class. After a shear (6.2) the non-absorbable data are r = (t_3-coefficient of λ_1), p' = (t_1-coefficient of λ_2) and κ = (t_1-coefficient of λ_1) + (t_3-coefficient of λ_2). If r ≠ 0, then z ≡ ζ_1/r modulo span(x,y) and the degree is μ(x,y,ζ_1)/r = α(ζ_1)/r. If p' ≠ 0 the degree is γ(ζ_2)/p' up to sign. If r = p' = 0 ≠ κ, then either z ≡ ζ_2/α_2 mod y with degree α(ζ_2)/α_2, or y lies in finitely many positions, or x is fixed modulo y. In every case the degree set is finite. So in this design one gets a symmetric set or a finite one. PROVED-informal.
* **6.4 (pins of a coordinate).** A coordinate fixed modulo the others makes the degree constant (e.g. x fixed mod y gives degree γ(x)). Linear constraints that see only one coordinate of y need a fixed class v ∈ H¹(Y) with ι_vμ of small rank. Such a v costs a base coordinate that a 3-dimensional Y cannot pay for. On product sources Y × S¹ the cross cup products y ∪ θ are full tensors, and they pin y. Recorded as a heuristic obstruction, not a theorem.

## 7. What remains

**Proposition 5 (reduction).** For c.e. A ∋ 0 put A_± = {a > 0 : ±a ∈ A} and H(T) = {0} ∪ T ∪ Z_{<0}. Then A = H(A_+) ∩ (−H(A_−)). Hence, if every H(T) (T ⊆ Z_{>0} c.e.) is D(M_T,N_T) with N_T aspherical, with every nonzero degree realised by π_1-surjective maps, and with D(M_T, −N_{T'}) = D(M_{T'}, −N_T) = {0} for the two pairs used, then by Proposition 1 every c.e. set containing 0 is a mapping degree set. *Proof:* compare positive and negative parts. ∎

The simplest H(T) is H({1}) = Z_{≤1} = {…, −2, −1, 0, 1}, an arithmetic progression with finitely many positive terms. Costoya–Muñoz–Valverde-Morales–Viruel list this class as open (2607.27993, introduction). Further open examples not covered by Thm 3, Cor 4 or [III]: {0, −1} ∪ {primes}; {0} ∪ {primes} ∪ {−squares}. A "union lemma" (D_1 ∪ D_2 realisable whenever D_1, D_2 are) would also suffice. Connected sums of targets give intersections and connected sums of sources give sums, but no union construction is known to us.

**Dimension.** Theorem 3 is in dimension 8, as is [III, Cor H]. In dimensions 1 and 2 every mapping degree set is Z or a symmetric interval {−k, …, k} (Neofytidis–Wang–Wang, Example 1.5, as quoted in 2303.11922), so asymmetric sets need dimension ≥ 3. Whether one-signed infinite c.e. sets occur in dimensions 3 to 7 is open here.

## 8. What it rests on

* [III, Cor H], hence [II, Thm A\*] (Mostow rigidity, Gromov's inequality, Belolipetsky–Lubotzky with b_1 ≥ 2 read off the proof), Sullivan's realisation theorem with torsion-free H_1 (cited from memory), Davis–Putnam–Robinson–Matiyasevich.
* Costoya–Muñoz–Viruel, *Finite sets containing zero are mapping degree sets*, Adv. Math. 457 (2024), arXiv 2301.13719: Lemmas 3.1, 3.2 (read).
* The gluing lemma of Rong–Wang (1992) and Sun–Wang–Wu–Zheng (2012), read only as stated in C. Neofytidis, *A topological interpretation of numbers*, arXiv 2607.26926, Lemma 3.11.
* Hilbert–Waring for fourth powers (cited from memory).
* Costoya–Muñoz–Valverde-Morales–Viruel, *Realizing additive monoids as mapping degree sets*, arXiv 2607.27993, Theorem 5.2 (read; Cor 4 only).
* Löh–Uschold, Proposition A.1 (degree sets are c.e.), as quoted in 2301.13719 and 2607.27993; only for the "only if" direction.

## 9. Weakest steps

1. (F3): the original sources of the gluing lemma were not read. The statement is used exactly as the survey gives it (same degree d on every summand, π_1-surjective, n ≥ 3).
2. Everything inherited through [III, Cor H], in particular Sullivan's theorem with torsion-free H_1 (from memory) and the Belolipetsky–Lubotzky reading in [II, §1.4].
3. Lemma 2 uses the precise frame block of [III, Thm F] (columns f, h of A, rows f', h' of B); a different normal form would need its own unimodularity check.
