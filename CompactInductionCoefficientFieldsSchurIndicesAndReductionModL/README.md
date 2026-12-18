# Coefficient fields, Schur indices and reduction mod ℓ for compactly induced cuspidal representations

Status: Informal, for review.

## Summary

M. H. Weissman's manuscript *Cuspidal representations of p-adic groups are compactly induced* (github.com/MartyWeissman/compact-induction-theorem, version CI-induction-70, December 2026; a manuscript in progress, not yet refereed) claims that for every field k with char k ≠ p, every irreducible cuspidal k-representation (π, V) of G = 𝐆(F) of depth r is compactly induced, V ≅ cInd_{G_x}^G W, from the full stabilizer G_x of a point x of the reduced building and an irreducible G_x-submodule W ⊂ V^{G_{x,r+}}, the pair (x, W) being produced by a natural recursion and canonical up to G-conjugacy. We call this **Theorem CI** and the pair it produces the **canonical pair**. Everything below is **PROVED MODULO Theorem CI** unless stated otherwise; nothing here claims Theorem CI.

We first observe (Lemma 1) that the recursion of Theorem CI is *class-level*: every projection in it is the central idempotent of a set of isomorphism classes of irreducible representations of a pro-p Moy–Prasad group, and the sets are computed from the "occurrence data" of π by rules that only use restriction of classes, purity of classes and non-vanishing. From this we derive, for arbitrary coefficient fields:

1. **Base change and Galois descent of the canonical pair** (Theorem A): for k perfect and Ω ⊇ k algebraically closed, every constituent of V ⊗_k Ω has canonical pair (x, e·π_σ) with the *same* point and the *same* k-rational idempotent e; conversely π is realizable over a subfield L iff its canonical W is.
2. **Fields of rationality** (Theorem B): ℚ(π) = ℚ(tr W); ℚ(π) is a finite extension of the field ℚ(ω_π) of central-character values, contained in a Kummer extension of a cyclotomic extension of ℚ(ω_π); trdeg ℚ(π) ≤ rank X^*_F(𝐆); up to an unramified twist, ℚ(π) is abelian (cyclotomic) and π is realizable over ℚ(μ_e).
3. **Schur indices and real/quaternionic type** (Theorem C): m(π) = m(W) divides dim W; for finite-order central character the Benard–Schacher and Brauer–Speiser theorems transfer to cuspidals; the sign of a self-dual cuspidal equals the sign of its canonical W.
4. **Integral structures and reduction mod ℓ** (Theorem D): every G-stable lattice in π is cInd_{G_x}(L ∩ W); π has finitely many stable lattices up to homothety, exactly one iff the reduction is irreducible; the reduction is irreducible iff W̄ is, in particular whenever ℓ ∤ |Φ_x| (Φ_x = image of G_x in PGL(W)); when irreducible, its canonical pair is the reduction of the canonical pair; and an irreducible cuspidal F̄_ℓ-representation lifts to characteristic 0 iff its canonical W̄ lifts.
5. **Transcendence** (Proposition E) and an honest **no-bridge** statement for Hilbert's tenth problem over coefficient fields (Proposition F).

## Results table

| # | Statement | Status |
|---|---|---|
| L1 | Recursion of Theorem CI is class-level (determined by occurrence data) | PROVED MODULO CI (by inspection of the manuscript's §§3.3, 6.2–6.3, 12.1) |
| L2 | Irreducibility lemma: ⊕ over an orbit of an irreducible W_x with idempotent projections is irreducible | PROVED |
| A | Base change / Galois descent of the canonical pair, any char ≠ p, k perfect | PROVED MODULO CI + L1 |
| A′ | Duality: canonical pair of π^∨ is (x, W^∨) | PROVED MODULO CI + L1 |
| B1 | ℚ(π) = ℚ(tr W_can) for complex cuspidal π | PROVED MODULO CI |
| B2 | [ℚ(π):ℚ(ω_π)] < ∞, inside Kummer-over-cyclotomic; trdeg ℚ(π) ≤ rank X^*_F(𝐆) | PROVED MODULO CI |
| B3 | Every complex cuspidal is an unramified twist of one with ℚ(π) ⊂ ℚ(μ_M), realizable over ℚ(μ_e) | PROVED MODULO CI (uses Brauer's theorem) |
| C1 | π realizable over L ⇔ W_can realizable over L; m(π) = index of A_W ∈ Br(ℚ(π)); ℚ(π)-form V_K = cInd W_K | PROVED MODULO CI |
| C2 | m(π) divides dim W_can; finite-order ω: μ_{m(π)} ⊂ ℚ(π), ℚ(π) ⊂ ℝ ⇒ m(π) ≤ 2, local indices trivial at finite places prime to |Φ| | PROVED MODULO CI (+ Benard–Schacher, Brauer–Speiser, Brauer/Witt) |
| C3 | ε(π) = ε(W_can) for self-dual π (char k ≠ 2); unitary self-dual π has a real form iff Frobenius–Schur indicator of W_can is +1 | PROVED MODULO CI + A′ |
| D1 | Every G-stable O-lattice of π is cInd(L ∩ W_can); π integral ⇔ ω_π integral | PROVED MODULO CI (integrality criterion recovers a theorem of Vignéras) |
| D2 | Finitely many lattices up to homothety; exactly one ⇔ reduction irreducible ⇔ W̄ irreducible | PROVED MODULO CI |
| D3 | ℓ ∤ |Φ_x| ⇒ reduction mod ℓ irreducible cuspidal of the same depth | PROVED MODULO CI |
| D4 | Irreducible reduction has canonical pair = reduction of canonical pair | PROVED MODULO CI + L1 |
| D5 | Lifting criterion: π̄ lifts ⇔ canonical W̄ lifts (a finite-group lifting problem) | PROVED MODULO CI + L1 |
| E | Twists with algebraic exponents: ℚ(π) number field iff exponents rational (Gelfond–Schneider); maximal transcendence degree (Schanuel) | PROVED MODULO CI (+ cited transcendence results) |
| F | No Diophantine content in K-realizability of twist families (rigidity) | PROVED MODULO CI / OBSTRUCTION to an H10 bridge |
| Q | Is ℓ ∤ |Φ_x| ⇒ reduction supercuspidal? Base change for imperfect k? | OPEN |

## 0. Setting and notation

F is a non-archimedean local field with residue characteristic p, 𝐆 a connected reductive F-group, G = 𝐆(F), X the reduced building, G_{x,s} the Moy–Prasad filtration, G_{x,s+} = ∪_{u>s} G_{x,u}, G_x the full stabilizer of x ∈ X. All representations are smooth. k is a field with char k ≠ p. Z = Z(G). G^0 = ∩_χ ker|χ| over F-rational characters; G/G^0 ≅ ℤ^a with a = rank X^*_F(𝐆). J_x = the maximal compact subgroup of G_x (Lemma 2.3 of the manuscript); G_x/J_x is a finite-index subgroup of G/G^0, and ZJ_x has finite index in G_x. Fix a splitting Z = Z_c × Λ_0 with Z_c = Z ∩ G^0 compact and Λ_0 ≅ ℤ^a (possible since Z/(Z∩G^0) is free of rank a, the image of Z in G/G^0 having finite index).

For a pro-p group K and an irreducible k-representation M of K (necessarily trivial on an open normal subgroup K′ with K/K′ a finite p-group), e_M denotes the central idempotent of k[K/K′] ⊂ H_k(K) cutting out M; for a set S of classes, e(S) = Σ_{M∈S} e_M. For a smooth V, V[M] = e_M V is the M-isotypic space. **Occurrence data**: Occ(V) = {(x, s, [M]) : e_M V ≠ 0, M ∈ Irr_k(G_{x,s+})}.

For a complex representation π and σ ∈ Aut(ℂ), ^σπ = π ⊗_{ℂ,σ} ℂ. The field of rationality ℚ(π) is the fixed field of {σ : ^σπ ≅ π}. For a subfield L, π is *realizable over L* if π ≅ V_L ⊗_L ℂ for an L-representation V_L.

## 1. The recursion is class-level

**Lemma 1 (class-level form; PROVED MODULO CI, by inspection).** Let (π, V) be an irreducible cuspidal k-representation. In the recursion of Theorem CI, at every stage j, point x and depth s_j, there is a set S^j_x ⊂ Irr_k(G_{x,s_j+}) with pr^j_x = e(S^j_x). The depths s_j, the supports, the cells used, and the sets S^j_x (intersected with occurring classes) are determined by Occ(V) through the following rules:

- (R0) s_0 = r is the least s with (x, s, triv) ∈ Occ(V) for some x; S^0_x = {triv}.
- (R1) For s < b = s_j and M ∈ Irr_k(G_{x,s+}) occurring in V, M ∈ S^j_x(s) iff there are an old top cell τ of the support incident to x and an apartment A ⊇ τ such that (a) some (equivalently every) constituent of M|_{G_{y,b+}} lies in S^j_y, for y ∈ τ near x; and (b) M is pure along aff_A(τ), i.e. M^U ≠ 0 and M^{U^-} ≠ 0 for the Iwahori decomposition of G_{x,s+} attached to a generic direction.
- (R2) The support at stage j is {x : S^j_x contains an occurring class}; s_{j+1} is determined by the set of s ∈ [0, b) for which some S^j_x(s) contains an occurring class.
- (R3) The recursion stops when the support is discrete; then W_x = e(S^m_x) V.

*Proof.* Definition 3.5 and the remark after it: an isotypic system satisfies pr_x ∈ Z(End_K(V)) with K = G_{x,s+}, i.e. pr_x acts by 0 or 1 on each K-isotypic space, hence pr_x = e(S) for the set S of classes on which it acts by 1 (classes not occurring in V are irrelevant). Initial step: pr^0_x averages over G_{x,r+}, i.e. e_{triv}. Purification (Definition 6.4 and (6.4)): M ⊂ F_x(s) iff some pair (τ, A) has Res_{x,τ} M ≠ 0 and M pure along aff_A(τ). By Lemma 6.2, pr_τ = pr_y is central in End_{G_{x,s+}}(V), hence acts on V[M] by 0 or 1; since pr_y = e(S^j_y) for the group G_{y,b+} ⊂ G_{x,s+}, it acts by 1 iff the constituents of M|_{G_{y,b+}} lie in S^j_y, and centrality forces "some" ⇔ "every". Purity is Definition 6.1 with Corollary 4.4(2) (M^U ≠ 0 and M^{U^-} ≠ 0), and by Proposition 5.4 it does not depend on the generic direction. Supports, cuts and least depths (§12.1) are defined by non-vanishing of these projections, and the final step is §12.2. Theorems 9.1 and 11.8 are used only to know that the outputs have the properties the manuscript asserts. ∎

We did not re-verify the manuscript's Theorems 9.1 and 11.8. Lemma 1 is a statement about the *definitions* of the recursion and holds whatever their proofs are.

**Lemma 2 (irreducibility from an orbit decomposition; PROVED).** Let V be a smooth k-representation and x ∈ X. Suppose V = ⊕_{y ∈ G·x} W_y with π(g)W_y = W_{gy}, and suppose there is an idempotent e_x in the Hecke algebra of a compact open subgroup that acts as the identity on W_x and as zero on every W_y with y ≠ x. If W_x is an irreducible G_x-module, then V is irreducible and V ≅ cInd_{G_x}^G W_x.

*Proof.* Let U ≠ 0 be a G-submodule and u = Σ_y u_y ∈ U nonzero. Choose y = gx with u_y ≠ 0. Then π(g^{-1})u has nonzero x-component, so e_x π(g^{-1}) u is a nonzero element of U ∩ W_x. This is a G_x-submodule of W_x, so it equals W_x, and U contains every translate W_y. Thus U = V. The isomorphism with cInd is the map of §12.2 of the manuscript. ∎

## 2. Theorem A: base change and descent of the canonical pair

**Theorem A (PROVED MODULO CI + Lemma 1).** Let k be a perfect field with char k ≠ p, Ω ⊇ k algebraically closed, and V an irreducible cuspidal k-representation with canonical pair (x, W) and final idempotent e = e(S^m_x) (so W = eV). Put D = End_G(V), with centre Z(D) and index m.

1. D ≅ End_{G_x}(W) is a finite-dimensional division algebra over k.
2. V ⊗_k Ω is semisimple of finite length: V ⊗_k Ω ≅ ⊕_{σ : Z(D) → Ω} π_σ^{⊕m}, where the π_σ are pairwise non-isomorphic, absolutely irreducible and permuted transitively by Aut(Ω/k).
3. Each π_σ has canonical pair (x, e·π_σ), with the same point x and the same k-rational idempotent e, and W ⊗_k Ω ≅ ⊕_σ (eπ_σ)^{⊕m}.
4. (Descent) Let π be an irreducible cuspidal Ω-representation with canonical pair (x, W_π), and L ⊂ Ω a subfield with Ω^{Aut(Ω/L)} = L. Then π is realizable over L iff W_π is realizable over L as a G_x-representation. In that case W_π = (W_π ∩ V_L) ⊗_L Ω.

*Proof.* (1) is §12.3 of the manuscript: restriction gives End_G(V) ≅ End_{G_x}(W), and W is finite-dimensional.

(2) Choose a finite Galois extension L/k splitting D. Over k, V ⊗_k L ≅ V^{[L:k]}, so every L-submodule is a k-submodule and V ⊗_k L has finite length. For an irreducible L-submodule π_1, the sum Σ_{τ∈Gal(L/k)} τ(π_1) is Galois-stable. By Galois descent for subspaces it is defined over k, so it is all of V ⊗ L. Hence V ⊗ L is semisimple and its constituents form one Galois orbit. V = cInd W is finitely presented: Hom_G(V, Y) = Hom_{G_x}(W, Y^{G_{x,r+}}), and G_x/G_{x,r+} is finitely generated, so Hom_G(V, ·) commutes with flat base change. Therefore End_G(V ⊗ L) = D ⊗_k L ≅ ∏_{σ: Z(D)→L} M_m(L), which forces V ⊗ L ≅ ⊕_σ π_σ^m with End_G(π_σ) = L. By Theorem CI over L, π_σ = cInd W_σ with End_{G_x}(W_σ) = L. By Jacobson density W_σ is absolutely irreducible, so W_σ ⊗_L Ω is irreducible. The final idempotent of π_σ is L-rational, so Lemma 2 applies to π_σ ⊗_L Ω = ⊕_y (W_σ ⊗ Ω)_y, which is therefore irreducible.

(3) We compare the recursions class by class. For a pro-p group K and a k-irreducible class N, the algebra k[K/K′] is separable, so N ⊗_k L is semisimple, its constituents form one Gal(L/k)-orbit, and distinct N have disjoint sets of constituents. By induction on the stage, the claim is that S^{π_1}_x consists of the occurring constituents of N ⊗ L for N ∈ S^V_x, with the same depths and supports. For (R1): a class M′ of π_1 lies in some M ⊗ L with M occurring in V. Purity of M′ is equivalent to purity of M, because (M ⊗ L)^U = M^U ⊗ L and the constituents of M ⊗ L are Galois-conjugate. Condition (a) holds for M′ iff it holds for M. If M|_{G_{y,b+}} contains N ∈ S^V_y, then some Galois conjugate of M′ has a constituent of N ⊗ L in its restriction. Since N ⊗ L is Galois-stable, so does M′. The converse holds because constituents of distinct N are disjoint. For (R2): if N ∈ S^V_x occurs in V, a constituent of N ⊗ L occurs in some π_σ, hence, by conjugation and the Galois-stability of N ⊗ L, in π_1. So supports and least depths coincide. The same argument from L to Ω (now with π_σ ⊗ Ω irreducible) completes the proof, and the final images are e·π_σ.

(4) If π = V_L ⊗ Ω, each σ ∈ Aut(Ω/L) gives a σ-semilinear G-isomorphism 1 ⊗ σ, i.e. a linear isomorphism ^σπ → π. As sets with G-action, π and ^σπ are equal, and every ingredient of the recursion (fixed vectors, isotypic spaces, pure components, supports) is defined from the additive G-module and the lattice of Ω-subspaces, which the twist does not change. So the canonical subspaces of ^σπ are those of π, and by naturality (Proposition 12.1 of the manuscript) 1 ⊗ σ preserves W_π at the point x. A subspace of V_L ⊗ Ω stable under Aut(Ω/L) is defined over L (minimal-support argument, using Ω^{Aut(Ω/L)} = L). Hence W_π = (W_π ∩ V_L) ⊗ Ω. The converse is cInd. ∎

**Corollary A′ (duality; PROVED MODULO CI + Lemma 1).** If π is admissible irreducible cuspidal over k with canonical pair (x, W), then π^∨ has canonical pair (x, W^∨), realized as e^∨π^∨ = {λ ∈ π^∨ : λ vanishes on ⊕_{y≠x} W_y}.

*Proof.* π^∨[M^∨] = (π[M])^*, so Occ(π^∨) is the dual of Occ(π). Duality commutes with restriction of classes, and M^U ≠ 0 ⇔ (M^∨)^U ≠ 0. By Lemma 1 the recursion for π^∨ selects exactly the dual classes, and the final image is e^∨ π^∨. ∎

## 3. Theorem B: fields of rationality

Let π be an irreducible cuspidal complex representation with canonical pair (x, W), ρ = ρ_W : G_x → GL(W), and ω_π its central character.

**Theorem B (PROVED MODULO CI).**

1. ℚ(π) = ℚ(W) = ℚ(tr ρ(G_x)).
2. ℚ(ω_π) ⊂ ℚ(π) ⊂ ℚ(ω_π)(μ_M, ω_π(λ_1)^{1/e}, …, ω_π(λ_a)^{1/e}). Here λ_i is a basis of Λ_0, e is the exponent of the finite abelian group G_x/ZJ_x, and M = e·N·N_c, with N the exponent of ρ(J_x) and N_c the order of ω_π|_{Z_c}. In particular [ℚ(π):ℚ(ω_π)] < ∞, the extension is contained in a Kummer extension of exponent e of a cyclotomic extension, and trdeg_ℚ ℚ(π) = trdeg ℚ(ω_π(Λ_0)) ≤ a = rank X^*_F(𝐆).
3. There is an unramified character χ of G such that ω_{π⊗χ} has finite order. For any such χ, ρ_{W⊗χ}(G_x) is finite, ℚ(π ⊗ χ) ⊂ ℚ(μ_M) is abelian over ℚ, and π ⊗ χ is realizable over ℚ(μ_{e′}), where e′ is the exponent of ρ_{W⊗χ}(G_x).
4. Harish-Chandra character values: for regular elliptic γ, Θ_π(γ) = Σ_{gG_x ∈ (G/G_x)^γ} tr ρ(g^{-1}γg), a finite sum, and it lies in ℚ(π).

*Proof.* (1) If ^σπ ≅ π, the canonical orbit of ^σπ is that of π, with the same subsets (proof of A(4)). An isomorphism a : ^σπ → π carries (x, ^σW) to a pair (x, a(^σW)) in the orbit of (x, W), i.e. a(^σW) = π(g)W with gx = x, so g ∈ G_x and a(^σW) = W. Hence ^σW ≅ W. Conversely ^σ cInd W = cInd ^σW. So the stabilizers of the isomorphism classes of π and W in Aut(ℂ) coincide. For an absolutely irreducible finite-dimensional representation of any group in characteristic 0, ^σW ≅ W iff σ fixes all traces, and the fixed field of Aut(ℂ/K) is K. Hence ℚ(W) = ℚ(tr ρ).

(2) ω_π(z) = tr ρ(z)/dim W, so ℚ(ω_π) ⊂ ℚ(π). For h ∈ G_x write h^e = z j with z ∈ Z and j ∈ J_x. Then ρ(h)^e = ω_π(z) ρ(j), with ρ(j) of order dividing N, commuting with the scalar. So every eigenvalue of ρ(h) is an e-th root of ω_π(z)ζ with ζ ∈ μ_N. Write z = z_c Π λ_i^{n_i}: ω_π(z_c) ∈ μ_{N_c}, so each eigenvalue lies in μ_M · Π (ω_π(λ_i)^{1/e})^{n_i}, and traces lie in the displayed field. Both steps of that tower are abelian, and the transcendence statement follows.

(3) Define χ on Λ_0 by χ(λ_i) = ω_π(λ_i)^{-1}, trivial on Z_c, as a character of ZG^0/G^0. Extend it to G/G^0 ≅ ℤ^a, which is possible because ZG^0/G^0 has finite index and ℂ^× is divisible. Then ω_{π⊗χ} has finite order, and by the computation in (2) every ρ_{W⊗χ}(h) has finite order. The image is generated by the finite normal subgroup ρ(J_x) together with finitely many finite-order elements, with abelian quotient, so it is finite. Its character has values in ℚ(μ_M), and by Brauer's theorem W ⊗ χ is realizable over ℚ(μ_{e′}). Apply cInd.

(4) The Frobenius-type formula for characters of representations compactly induced from open, compact-modulo-centre subgroups is classical (Harish-Chandra; Sally). The fixed set of a regular elliptic element on G/G_x is finite because its fixed-point set in X is bounded. Each term lies in ℚ(W) = ℚ(π). ∎

Remarks. (i) For GL_n these statements also follow from Bushnell–Kutzko types, and in tame situations from Yu's construction with Fintzen's exhaustion. We know of no reference for (2)–(3) for all G and all p. (ii) The same proof over F̄_ℓ gives: ω_π automatically has finite order, so ρ(G_x) is finite and π is realizable over the finite field 𝔽_ℓ(tr ρ). Schur indices are 1 by Wedderburn. This recovers the known fact that irreducible F̄_ℓ-representations are defined over finite fields (Vignéras), with the explicit field 𝔽_ℓ(π) = 𝔽_ℓ(tr W).

## 4. Theorem C: Schur indices, forms and signs

Let K = ℚ(π) and let A_W ⊂ End_ℂ(W) be the K-span of ρ(G_x). Since W is absolutely irreducible with trace field K, A_W is a central simple K-algebra of degree n = dim W (classical, valid for any group in characteristic 0). Define the **Schur index** m(π) as the index of A_W.

**Theorem C1 (PROVED MODULO CI).** For every field L with K ⊂ L ⊂ ℂ, π is realizable over L iff L splits A_W. In particular m(π) = min [L:K] over realizing fields L of finite degree over K. Moreover, if W_K is the simple A_W-module (dim_K W_K = nm), then V_K = cInd_{G_x}^G W_K is the unique irreducible K-representation with V_K ⊗_K ℂ ≅ π^{⊕m}, and End_G(V_K) ≅ Δ^{op}, the division algebra of A_W.

*Proof.* By Theorem A(4), π is realizable over L iff W is. For W this is equivalent to A_W ⊗_K L ≅ End_L(W_L), i.e. to L splitting A_W. For V_K: End_{G_x}(W_K) = Δ^{op} injects into End_G(cInd W_K), and dim_K End_G(V_K) = dim_ℂ End_G(π^m) = m² by the finite-presentation argument of A(2). So End_G(V_K) ≅ Δ^{op} is a division algebra. If U ⊂ V_K is a nonzero G-submodule, then U ⊗ ℂ ≅ π^j for some j ≥ 1. Frobenius reciprocity gives a nonzero G_x-map W_K → U, hence a nonzero, therefore invertible, endomorphism of V_K with image in U, so U = V_K. Uniqueness follows from Theorem A(2). ∎

**Theorem C2 (PROVED MODULO CI, transferring classical results).**

1. m(π) divides dim W_can, since the index of a central simple algebra divides its degree. Since d(π) = dim W / vol(G_x/Z) is the formal degree of a representation compactly induced from an open compact-mod-centre subgroup, m(π) divides d(π)·vol(G_x/Z), an integer invariant of π.
2. Suppose ω_π has finite order. Then ρ(G_x) is a finite group Φ̃ (Theorem B(3)) and m(π) is the Schur index over ℚ(π) of an irreducible character of Φ̃. Consequently: μ_{m(π)} ⊂ ℚ(π) (Benard–Schacher); if ℚ(π) ⊂ ℝ then m(π) ≤ 2 (Brauer–Speiser); the local index at every finite place of ℚ(π) not dividing |Φ̃| is 1, and m(π) is the least common multiple of the local indices at places over primes dividing |Φ̃| and at real places (Hasse–Brauer–Noether). The primes dividing |Φ̃| divide p·|G_x/ZG_{x,0+}|·|ρ(Z)| and are thus controlled by the finite reductive quotient at x and the depth filtration.

**Theorem C3 (sign of self-dual cuspidals; PROVED MODULO CI + A′).** Let k be algebraically closed with char k ∉ {2, p}, and π an irreducible cuspidal k-representation with π ≅ π^∨. Then W_can ≅ W_can^∨, and the sign ε(π) ∈ {±1} of the (unique up to scalar) G-invariant nondegenerate bilinear form on π equals ε(W_can). If k = ℂ and π is unitarizable (equivalently |ω_π| = 1), then π has a real form iff the Frobenius–Schur indicator ∫ χ_W(g²) dg over the compact closure of ρ(G_x) equals +1, and π is quaternionic iff it equals −1.

*Proof.* An isomorphism a : π → π^∨ carries the canonical pair (x, W) to the canonical pair (x, e^∨π^∨) of A′, which consists of the functionals vanishing off W_x. Hence the form B(v, w) = a(v)(w) satisfies B(W_x, W_y) = 0 for y ≠ x and is nondegenerate on W_x × W_x. Its restriction is a G_x-invariant form on W, symmetric or alternating with the same sign as B. Over ℂ with bounded ρ(G_x), the real/quaternionic type of W is given by the Frobenius–Schur indicator of a compact group, and π is realizable over ℝ iff W is (Theorem A(4) with L = ℝ). ∎

## 5. Theorem D: integral structures and reduction mod ℓ

Let ℓ ≠ p, E/ℚ_ℓ finite with ring of integers O, uniformizer λ and residue field κ, and π an absolutely irreducible cuspidal E-representation with canonical pair (x, W) over E. A **lattice** is a G-stable O-submodule L ⊂ π spanning π with L^K finitely generated for every compact open K. Since p ∈ O^×, the central idempotents e_M of pro-p groups have coefficients in O. Moreover O[K/K′] is a product of matrix algebras over unramified extensions of O (|K/K′| is a unit, and unramified Brauer classes over local rings vanish). So reduction gives a bijection Irr_E(K) ↔ Irr_κ(K), compatible with restriction and with dimensions of fixed points.

**Theorem D (PROVED MODULO CI; D4–D5 also use Lemma 1).**

1. Every lattice satisfies L = ⊕_{y∈G·x} (L ∩ W_y) = cInd_{G_x}^G (L ∩ W). Lattices of π correspond bijectively to G_x-stable lattices of W, by L ↦ L ∩ W with inverse cInd. π is integral iff ω_π is integral on Λ_0. The criterion "integral iff integral central character" for cuspidals is due to Vignéras; here it is recovered with an explicit lattice.
2. L/λL ≅ cInd_{G_x}^G (L∩W)/λ. The graded pieces cInd(W̄_i), for W̄_i the constituents of a reduction of W, do not depend on L (Brauer–Nesbitt). The reduction has depth exactly r. The set of lattices up to homothety is finite. It has exactly one element iff some (equivalently every) reduction of π is irreducible, iff W̄ is irreducible.
3. Let Φ_x be the image of G_x in PGL(W), a finite group and a quotient of G_x/ZG_{x,r+}. If ℓ ∤ |Φ_x|, then the reduction r_ℓ(π) is irreducible and cuspidal of depth r.
4. If r_ℓ(π) is irreducible, its canonical pair (Theorem CI over κ̄) is (x, (L∩W)/λ). Here x is the same point, and the subspace is cut out by the reduction of the same idempotent e.
5. (Lifting criterion.) An irreducible cuspidal F̄_ℓ-representation π̄ with canonical pair (x, W̄) is the reduction of a lattice in an irreducible cuspidal Q̄_ℓ-representation iff W̄ lifts to a Z̄_ℓ-free G_x-module, iff W̄ lifts as a representation of the finite group G_x/G_{x,r+}Λ_0^{N} (N the order of ω_{π̄} on Λ_0).

*Proof.* (1) In π = ⊕ W_y the final idempotent e_y ∈ H_O(G_{y,s_m+}) is the projection onto W_y along the other summands (§12.2 of the manuscript). So v = Σ_y e_y v for v ∈ L, with e_y v ∈ L ∩ W_y. Hence L = ⊕ (L∩W_y) and L ∩ W_{gx} = π(g)(L ∩ W). Conversely cInd of a G_x-stable lattice of W is a lattice. A G_x-stable lattice of W exists iff ρ(G_x) is bounded. Modulo scalars ρ(G_x) is finite (since G_x/ZJ_x is finite and ρ(J_x) is finite), so this holds iff ω_π(Λ_0) ⊂ O^×.

(2) cInd is exact. Depth: the reduction is generated by W̄ ⊂ (·)^{G_{x,r+}}, and fixed vectors of pro-p groups commute with reduction, so no vector is fixed by any G_{y,s+} with s < r. Finiteness: the stable lattices of W up to homothety are the vertices fixed by a group acting through a finite group (mod scalars) on the building of PGL(W), a bounded set of vertices, hence finite. Uniqueness iff irreducible reduction is the standard lattice lemma for absolutely irreducible finite-dimensional representations: if W̄ has a proper submodule, its preimage is a non-homothetic stable lattice. The reduction cInd(W̄) is irreducible iff W̄ is: one direction by exactness of cInd, the other by Lemma 2 applied to L/λL with e_x reduced mod λ.

(3) Twist by an integral unramified character so that ρ(G_x) is a finite group Φ̃. Twisting commutes with reduction and preserves irreducibility. Let C = Φ̃ ∩ scalars, so Φ̃/C = Φ_x. If ℓ ∤ |Φ_x|, the Sylow ℓ-subgroup C_ℓ of Φ̃ is central, so by Burnside's transfer theorem Φ̃ = C_ℓ × H with ℓ ∤ |H|. Since C_ℓ acts by scalars, W|_H is irreducible. For an ℓ′-group, reduction of irreducibles is irreducible, so W̄|_H and hence W̄ are irreducible. Apply (2). Cuspidality holds because representations compactly induced from open compact-mod-centre subgroups have matrix coefficients compactly supported modulo the centre, hence vanishing Jacquet modules, in any characteristic ≠ p (Vignéras).

(4) The reduction bijection for pro-p groups preserves restriction of classes, purity (Corollary 4.4(2) is a statement about fixed-point dimensions) and occurrence: e_M L ≠ 0 iff e_{M̄}(L/λL) ≠ 0, since e_M L is a direct summand. By Lemma 1 the recursion over κ̄ on L/λL is the reduction of the recursion over E, stage by stage, and its final image is e(L/λL) = (L∩W)/λ.

(5) If π̄ ≅ L/λL with L ⊂ π, then by (1) and (4), (L ∩ W_π)/λ is the canonical W̄ of π̄, so W̄ lifts. Conversely, if L_W lifts W̄, then L′ = cInd L_W has reduction cInd W̄ = π̄ (Theorem CI), and π′ = L′ ⊗ Q̄_ℓ is irreducible: for a G-submodule U ≠ 0, U ∩ L′ is saturated and its reduction is a nonzero G-submodule of the irreducible π̄, hence all of it. Comparing ranks of K-fixed vectors for small pro-p K gives U = π′. π′ is cuspidal as in (3). The finite-group form holds because ω_{π̄} has finite order N on Λ_0 and Λ_0 can be made to act through roots of unity after twisting by an unramified character that is ≡ 1 mod λ. ∎

Remarks. (i) Vignéras's examples (GL_2, ℓ | q+1, depth zero) of reductions that are cuspidal but not supercuspidal are consistent with D3: there ℓ divides |PGL_2(𝔽_q)|, which divides |Φ_x|. (ii) D5 reduces the lifting problem for cuspidal F̄_ℓ-representations of all p-adic groups, at all depths, to a lifting problem for representations of a finite group (an extension of a subgroup of the finite reductive quotient at x and a p-group by a finite abelian group). In depth zero this is the lifting problem for cuspidal modular representations of finite reductive groups, extended to the full stabilizer.

## 6. Transcendence and definability

**Proposition E (PROVED MODULO CI and the cited transcendence theorems).** Let π_0 be cuspidal with ω_{π_0} of finite order. Choose a basis g_1, …, g_a of G/G^0, and for t ∈ (ℂ^×)^a let χ_t be the unramified character with χ_t(g_i) = t_i. Then the algebraic closure of ℚ(π_0 ⊗ χ_t) equals that of ℚ(t_1, …, t_a), so trdeg ℚ(π_0 ⊗ χ_t) = trdeg ℚ(t).

1. If t_i = q^{s_i} with s_i algebraic, then π_0 ⊗ χ_t is realizable over ℚ̄ iff all s_i ∈ ℚ (Gelfond–Schneider).
2. If t_i = e^{α_i} with α_1, …, α_a algebraic and ℚ-linearly independent, then trdeg ℚ(π_0 ⊗ χ_t) = a (Lindemann–Weierstrass). The same holds for t_i = q^{s_i} with 1, s_1, …, s_a algebraic and ℚ-linearly independent, by Schanuel's conjecture (proved, OpenAI math release 2026), applied to log q, s_1 log q, …, s_a log q.

*Proof.* ω_{π_0⊗χ_t}(λ) = ω_{π_0}(λ)χ_t(λ) for λ ∈ Λ_0, and Λ_0 has finite index in G/G^0. So the values χ_t(Λ_0) are monomials in t with a nonsingular exponent matrix, algebraically equivalent to t. Apply Theorem B(2) and Theorem C1, realizability over ℚ̄ being equivalent to ℚ(π) ⊂ ℚ̄. ∎

**Proposition F (rigidity; PROVED MODULO CI; OBSTRUCTION to a bridge with Hilbert's tenth problem over K).** Let K ⊂ ℂ be any field and π_0 cuspidal. For a K-valued unramified character χ, π_0 ⊗ χ is realizable over K iff π_0 is. More generally, if π_0 ⊗ χ is realizable over K, then χ|_{Λ_0} takes values in K^× · ω_{π_0}^{-1}(Λ_0), and χ is determined by this up to the finite group of characters of (G/G^0)/Λ_0.

*Proof.* W_{π_0⊗χ} = W_{π_0} ⊗ χ|_{G_x} by Lemma 1, since twisting does not change occurrence data, and realizability of a twist by a K-valued character is unchanged. Apply Theorem A(4). The second statement is Theorem B(1) applied to central characters. ∎

Consequence: the realizability locus of a twist family inside X_nr(G)(K) is empty or everything. Over ℂ it is a finite union of torsion translates of K-rational points. The questions "is π realizable over K" and "what is m(π)" reduce to finitely many traces on a finite group and to Hasse invariants, which are effectively computable from (x, W). The undecidability of Hilbert's tenth problem over number fields (for ℚ via the Diophantine definition of ℤ in ℚ by Bhargava–Burungale, and for every number field) therefore has no visible entry point into the arithmetic of a single cuspidal representation. Any bridge would have to come from families whose parameter spaces are not tori of unramified characters. We record this as an obstruction, not as a theorem about undecidability.

## 7. Covering groups (Appendix A of the manuscript)

The arguments above apply to genuine representations of the finite central covers 1 → μ_n → G̃ → G → 1 of the manuscript's Appendix A (Theorem A.4), with pro-p groups replaced by the full inverse images of Moy–Prasad groups. Their finite quotients have order n·p^a, invertible in k, so the group algebras remain separable and Lemma 1 holds with the same rules. In addition ℚ(π) ⊇ ℚ(μ_n) for genuine π, since μ_n acts through the fixed embedding. In the manuscript's Example A.5, where G̃ is a pullback of F^× by a Heisenberg group of order p³ and p | n, W is a p-dimensional genuine representation of the Heisenberg group. Its Schur index over ℚ(μ_p) is 1 (Roquette's theorem for p-groups, p odd), so m(π) = 1 although dim W = p. Status: PROVED MODULO Theorem CI and Theorem A.4 (the transfer of Lemma 1 to covers is checked only at the level of definitions).

## 8. Open questions

1. **Supercuspidality of reductions.** If ℓ ∤ |Φ_x|, is r_ℓ(π) supercuspidal, i.e. not a subquotient of a properly parabolically induced representation? D3 gives irreducible cuspidal.
2. **Constituents of reducible reductions.** When r_ℓ(π) is reducible, do all its irreducible constituents have canonical point in G·x? Lemma 1 gives only Supp(S_{π̄_i}) ⊂ Supp(S_π) at the first stage.
3. **Imperfect coefficient fields.** Does Theorem A hold for imperfect k of characteristic ℓ when Z(End_G V)/k is inseparable? Then V ⊗ k̄ need not be semisimple.
4. **Explicit Schur indices.** Compute m(π) for all depth-zero cuspidals of inner forms of GL_n and of classical groups via C2. Is there a cuspidal π with finite-order central character and m(π) > 2?
5. **Which finite groups occur as Φ_x?** A classification would sharpen B3, C2 and D3 uniformly.
6. **Families.** Does any natural family of cuspidal representations, with parameters beyond unramified twists, carry Diophantine (in particular undecidable) realizability questions over number fields?

## Credits

- M. H. Weissman, *Cuspidal representations of p-adic groups are compactly induced*, manuscript, github.com/MartyWeissman/compact-induction-theorem, version CI-induction-70 (Theorem 1.1, Proposition 12.1, §§3–6, 12, Appendix A). All results here are conditional on it.
- A. Moy and G. Prasad (filtrations, unrefined minimal K-types); R. Meyer and M. Solleveld (consistent systems of idempotents); G. Henniart and M.-F. Vignéras (mod-ℓ types); M.-F. Vignéras (ℓ-modular representations of p-adic groups: integrality criterion, cuspidality of compact induction, GL_2 examples); C. J. Bushnell and P. C. Kutzko; J.-K. Yu; J. Fintzen.
- Classical finite-group and Brauer-group results: Brauer's realizability theorem, Benard–Schacher, Brauer–Speiser, Roquette, Hasse–Brauer–Noether, Burnside's transfer theorem, Frobenius–Schur, Brauer–Nesbitt.
- Harish-Chandra and P. J. Sally (character formula for compactly induced representations).
- Gelfond–Schneider, Lindemann–Weierstrass; Schanuel's conjecture as proved in the OpenAI math release (2026).
- Bhargava–Burungale (ℤ Diophantine in ℚ), and the undecidability of Hilbert's tenth problem over number fields, cited only for the obstruction in §6.
