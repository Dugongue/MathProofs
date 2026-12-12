# Logarithmic cohomology is A¹-colocalization: definitions, statements, proofs

Status: written proof, not independently audited.

## 0. Setting and inputs

Throughout, S is a quasi-compact quasi-separated scheme with trivial log structure.

* **MS(S)** is the stable ∞-category of non-A¹-invariant motivic spectra (Nisnevich version) of Annala–Hoyois–Iwasa: P¹-spectra in Nisnevich sheaves of spectra on Sm_S satisfying elementary blow-up excision [AHI25], [AHI-At, §7].
* **logSH(S)** is the log motivic stable homotopy category of Binda–Park–Østvær. We use the model of [BPØ, Thm 1.3.1 / Cor 3.4.7]: P¹-spectra in strict Nisnevich sheaves of spectra on SmlSm_S that are local for the projections Y × (Pⁿ, Pⁿ⁻¹) → Y, n ≥ 1. For Y ∈ SmlSm_S write ∂Y for the boundary divisor and Y° := Y − ∂Y for the open part where the log structure is trivial.
* **j : Sm_S → SmlSm_S** gives a smooth scheme the trivial log structure. **ω : SmlSm_S → Sm_S**, Y ↦ Y°. Then ω ∘ j = id.
* **ω^♯ : MS(S) → logSH(S)** is the colimit-preserving symmetric monoidal functor induced by j [BPØ, Constr. 4.0.19]; X₊ ↦ X₊. Its right adjoint is denoted **Φ**.
* **ω_♯ : logSH(S) → SH(S)** is induced by ω, with right adjoint **λ** [BPØ, Constr. 4.0.8].
* **SH(S) = MS(S)^{A¹}** is the full subcategory of A¹-invariant motivic spectra; **ι** the inclusion, **L** its left adjoint (symmetric monoidal), **R** its right adjoint, which exists by [AHI-At, Prop 6.1]. A¹-local objects are closed under colimits (loc. cit., proof).

Named inputs (each step below says which one it uses):

* **(P) Park, Theorem 1.1** [Park26]: ω^♯ is a symmetric monoidal equivalence for every qcqs S. Hence Φ is an inverse equivalence, and Φ is symmetric monoidal.
* **(H) Park, HHA 2025, Theorem 1.1** [Park25]: for k a perfect field admitting resolution of singularities, the right adjoint of ω_♯ is colimit-preserving, symmetric monoidal and fully faithful, and sends Σ^∞(Y°)₊ to Σ^∞Y₊ for every proper Y ∈ lSm/k (in particular for proper Y ∈ SmlSm/k).
* **(A) Annala–Hoyois–Iwasa, Atiyah duality** [AHI-At]: Cor 5.15 (Atiyah duality for smooth projective X), Def 6.3 and Prop 6.21 (A¹-colocalization (−)^♭ of 1_{A¹}-modules), Lemma 6.24 and Prop 6.25 (cube formula), Prop 6.27 (crystalline comparison).
* **(B) BPØ** [BPØ]: Constructions 4.0.8, 4.0.19; Prop 2.2.21 (products in SmlSm).

## 1. The two restriction functors

**Lemma 1.1.** Φ is levelwise restriction along j, and λ is levelwise precomposition with ω: for A ∈ SH(S) and Y ∈ SmlSm_S, (λA)_m(Y) = A_m(Y°).

*Proof.* At the level of presheaves of spectra, left Kan extension j_! is left adjoint to restriction j^*. j sends Nisnevich distinguished squares in Sm_S to strict Nisnevich distinguished squares, and by [BPØ, Constr. 4.0.19] it sends elementary blow-up squares to squares that are cocartesian in logSH(S), and P¹ to P¹. For an adjunction F ⊣ G in which F carries a class A of maps to B-local equivalences, G carries B-local objects to A-local objects, because map(a, Gy) ≅ map(Fa, y). So j^* preserves local objects and P¹-Ω-spectra, and the induced right adjoint on local objects is j^* itself. The same argument applies to ω_! ⊣ ω^*: ω sends strict Nisnevich squares to Nisnevich squares, sends Y × (Pⁿ, Pⁿ⁻¹) → Y to Y° × Aⁿ → Y°, an A¹-equivalence, and sends P¹ to P¹ [BPØ, Constr. 4.0.8]. So precomposition with ω preserves local objects and is the right adjoint λ. ∎

**Lemma 1.2 (Hexagon 2612.00199v2, (5.2)).** Φ ∘ λ ≅ ι. Equivalently ω^♯ ∘ ι ≅ λ, and L ≅ ω_♯ ∘ ω^♯.

*Proof.* By Lemma 1.1, (Φλ A)_m(X) = (λA)_m(jX) = A_m(ω j X) = A_m(X) for X ∈ Sm_S, naturally in A, with the same bonding maps since ω j P¹ = P¹. So Φλ is the inclusion of A¹-local objects. Using (P), ω^♯ι ≅ ω^♯Φλ ≅ λ. Passing to left adjoints of Φλ ≅ ι gives ω_♯ω^♯ ≅ L. ∎

**Definition 1.3.** For (X, ∂X) ∈ SmlSm_S put M(X, ∂X) := Φ(Σ^∞(X, ∂X)₊) ∈ MS(S), the *log motive* of the pair seen in MS. For E ∈ MS(S) put E^log(X, ∂X) := map_{logSH(S)}(Σ^∞(X, ∂X)₊, ω^♯E). By (P), E^log(X, ∂X) ≅ map_{MS(S)}(M(X, ∂X), E), and E^log(X, ∅) = E(X). The open immersion jX° → (X, ∂X) in SmlSm_S gives a natural map u_X : Σ^∞X°₊ → M(X, ∂X).

**Proposition 1.4 (any qcqs S).** For every (X, ∂X) ∈ SmlSm_S the map u_X is an L-equivalence: L(u_X) : Σ^∞X°₊ ≅ L M(X, ∂X) in SH(S).

*Proof.* For A ∈ SH(S), by (P) and Lemma 1.2,
map(M(X, ∂X), ιA) ≅ map(Σ^∞(X, ∂X)₊, ω^♯ιA) ≅ map(Σ^∞(X, ∂X)₊, λA) = (λA)(X, ∂X) = A(X°),
by Lemma 1.1. Under these identifications, precomposition with u_X is (λA)(jX° → (X, ∂X)) = A(ω of that map) = A(id_{X°}), the identity. Hence map(L M(X,∂X), A) → map(LΣ^∞X°₊, A) is an equivalence for all A ∈ SH(S), and Yoneda in SH(S) concludes. ∎

## 2. Proper pairs over a field

From now on k is a perfect field admitting resolution of singularities, S = Spec k.

**Theorem 2.1.** Let (X, ∂X) ∈ SmlSm/k with X proper, U := X°. Then M(X, ∂X) is A¹-local, and u_X exhibits it as the A¹-localization of U:
M(X, ∂X) ≅ ιL(Σ^∞U₊) = ι(Σ^∞_{SH}U₊).

*Proof.* The right adjoint of ω_♯ is unique, so the functor of (H) is λ. By (H), Σ^∞(X, ∂X)₊ ≅ λ(Σ^∞U₊) in logSH(k). Applying Φ and Lemma 1.2, M(X, ∂X) ≅ Φλ(Σ^∞U₊) ≅ ι(Σ^∞U₊), which is A¹-local. A map from Σ^∞U₊ to an A¹-local object that is an L-equivalence (Proposition 1.4) is the unit of the localization, so u_X identifies M(X, ∂X) with ιLΣ^∞U₊. ∎

Special cases: X = Spec k gives that the sphere 1_k ∈ MS(k) is A¹-local (Hexagon 2612.00199v2, Cor 1.2); ∂X = ∅ gives Park's Corollary 1.2 (X₊ is A¹-local for X smooth proper).

**Corollary 2.2 (A¹-local spectra form a symmetric monoidal subcategory).** ι : SH(k) → MS(k) is colimit-preserving and symmetric monoidal. Equivalently, 1_k is A¹-local and the tensor product in MS(k) of two A¹-local spectra is A¹-local.

*Proof.* A direct argument: ι preserves colimits because A¹-local objects are closed under colimits [AHI-At, proof of Prop 6.1]. Since L is a symmetric monoidal localization, L-equivalences are stable under tensoring with any object, so A¹-local objects are closed under internal Hom out of any object; since P¹ is invertible, they are closed under Σ^{±2,±1}. Let 𝒞 ⊂ SH(k) be the class of A with ιA ⊗ ιB A¹-local for all B ∈ SH(k). By resolution of singularities every U ∈ Sm/k has a proper SNC compactification (X, ∂X) ∈ SmlSm/k [Park25, §2]. For two such pairs, by Theorem 2.1 and the symmetric monoidality of Φ (from (P)),
ιΣ^∞U₊ ⊗ ιΣ^∞V₊ ≅ M(X, ∂X) ⊗ M(Y, ∂Y) ≅ Φ(Σ^∞((X, ∂X) × (Y, ∂Y))₊) = M(X × Y, ∂(X × Y)),
and X × Y is proper with (X × Y)° = U × V [BPØ, Prop 2.2.21], so the right side is A¹-local by Theorem 2.1. Both sides commute with colimits and with Σ^{-2n,-n} in each variable, and SH(k) is generated under colimits by the Σ^{-2n,-n}Σ^∞U₊. So 𝒞 = SH(k), A¹-local objects are closed under ⊗, and the lax structure map ιA ⊗ ιB → ι(A ⊗ B), being an L-equivalence between A¹-local objects, is an equivalence. The unit is preserved by the case X = Spec k of Theorem 2.1. (Alternatively: ι ≅ Φλ with Φ symmetric monoidal by (P) and λ symmetric monoidal and colimit-preserving by (H).) ∎

**Corollary 2.3.** The unit 1_k → ιL1_k is an equivalence of commutative algebras, so 1_{A¹} = 1_k, Mod_{1_{A¹}}(MS(k)) = MS(k), and the A¹-colocalization E ↦ E^♭ of [AHI-At, Def 6.3] is defined on all of MS(k) and coincides with R.

*Proof.* ιL is lax symmetric monoidal and the unit 1 → ιL1 is a map of commutative algebras; it is an equivalence by Theorem 2.1 with X = Spec k. Then the inclusion MS^{A¹} → Mod_{1_{A¹}}(MS) of [AHI-At, Cor 6.2] is ι, and its right adjoint is R. ∎

**Theorem 2.4 (log cohomology is A¹-colocalization).** For every E ∈ MS(k) and every proper (X, ∂X) ∈ SmlSm/k with U = X°, there is an equivalence, natural in morphisms of proper pairs,
E^log(X, ∂X) = map_{logSH(k)}(Σ^∞(X, ∂X)₊, ω^♯E) ≅ (E^♭)(U) = map_{SH(k)}(Σ^∞U₊, RE).
In particular:
1. (Compactification independence.) For any two proper SNC compactifications (X, ∂X), (X', ∂X') of the same U, E^log(X, ∂X) ≅ E^log(X', ∂X'), for every E ∈ MS(k).
2. (Smooth proper values.) E^♭(X) ≅ E(X) for every smooth proper X and every E ∈ MS(k) (extending [AHI-At, Prop 6.21] from smooth projective X to smooth proper X, under resolution).
3. (Uniqueness of log extensions.) If F ∈ logSH(k) is any log spectrum whose restriction to Sm/k is E (i.e. ΦF ≅ E), then F(X, ∂X) ≅ E^♭(X°) on proper pairs.

*Proof.* E^log(X, ∂X) ≅ map(M(X, ∂X), E) by (P); ≅ map(ιLΣ^∞U₊, E) by Theorem 2.1; ≅ map_{SH}(LΣ^∞U₊, RE) by ι ⊣ R; and RE = E^♭ by Corollary 2.3. Naturality: u_X is natural in the pair, and so are the adjunction equivalences. (1) both sides equal E^♭(U). (2) take ∂X = ∅. (3) F ≅ ω^♯ΦF = ω^♯E by (P). ∎

**Theorem 2.5 (residue cube; projective pairs).** Let X be smooth projective over k with SNC divisor ∂X = ∂₁X + … + ∂_nX, ∂_IX := ∩_{i∈I} ∂_iX (∂_∅X = X), N_I the normal bundle of ∂_IX in X. Then:
1. M(X, ∂X) ≅ tfib_{I ⊆ {1..n}} Th_{∂_IX}(N_I) in MS(k), where Th_Z(N) = Σ^∞P(N ⊕ O)/P(N), for the cube of [AHI-At, Constr. 6.22] with ξ = 0;
2. E^log(X, ∂X) ≅ tcofib_I E(Th_{∂_IX}(N_I)) for every E ∈ MS(k);
3. Σ^∞(X, ∂X)₊ is dualizable in logSH(k).

*Proof.* The cube Th_{(X,∂X)}(0) of [AHI-At, Constr. 6.22] has value at I equal to the dual of f_{I♯}Σ^{−T_X|}1 = Th_{∂_IX}(−T_X|_{∂_IX}). By Atiyah duality (A, Cor 5.15), for Z smooth projective, Th_Z(ζ)^∨ ≅ Th_Z(−ζ − T_Z); with ζ = −T_X|_Z this is Th_Z(T_X|_Z − T_Z) = Th_Z([N_{Z/X}]) = Th_Z(N_{Z/X}), using the exact sequence 0 → T_Z → T_X|_Z → N_{Z/X} → 0 (this is the identification stated in [AHI-At, Rem. 6.23] and visible in the proof of Lemma 6.24 there). Each Th_Z(N) = cofib(Σ^∞P(N)₊ → Σ^∞P(N ⊕ O)₊) is a cofiber of suspension spectra of smooth projective k-schemes, hence A¹-local by Theorem 2.1 (case ∂ = ∅); so ιL Th_Z(N) ≅ Th_Z(N). By [AHI-At, Lemma 6.24] (ξ = 0), LΣ^∞U₊ ≅ tfib_I L Th_{∂_IX}(N_I). Applying the exact functor ι and Theorem 2.1 gives (1). (2) follows by mapping into E. (3): each Th_{∂_IX}(N_I) is dualizable in MS(k) by (A, Cor 5.15), finite limits of dualizable objects in a stable symmetric monoidal category are dualizable, and ω^♯ is symmetric monoidal, so Σ^∞(X, ∂X)₊ = ω^♯M(X, ∂X) is dualizable. ∎

**Corollary 2.6 (crystalline).** Let k be perfect of characteristic p > 0 admitting resolution of singularities, and HW(k)_crys ∈ MS(k) the crystalline cohomology spectrum [AHI-At, Ex. 6.17]. For every smooth projective X with SNC divisor ∂X,
(ω^♯HW(k)_crys)^log(X, ∂X) ≅ RΓ_crys((X, ∂X)/W(k)),
Kato's logarithmic crystalline cohomology. So the unique log extension of crystalline cohomology to logSH(k) computes log-crystalline cohomology on projective SNC pairs.

*Proof.* Theorem 2.4 gives (ω^♯HW(k)_crys)^log(X, ∂X) ≅ HW(k)_crys^♭(X°), and [AHI-At, Prop 6.27(ii)] identifies the latter with RΓ_crys((X, ∂X)/W(k)). ∎

**Remark 2.7 (consistency check).** For E = Hodge cohomology in characteristic 0 (an object of MS(k) by the projective bundle formula, [AHI25, Rem. 1.7]), Theorem 2.4 predicts E^log(P¹, ∞) = E(pt) and E^log(P¹, 0 + ∞) = E(pt) ⊕ E(pt)(−1)[−1]; indeed H^*(P¹, Ω¹(log ∞)) = H^*(O(−1)) = 0 and H^0(P¹, Ω¹(log(0+∞))) = H^0(O) = k, as for the A¹-invariant motives of A¹ and G_m. Whether a given log extension of Hodge cohomology in the literature is ω^♯ of Hodge cohomology is decided by Theorem 2.4(3): it suffices that its restriction to Sm/k is Hodge cohomology as a motivic spectrum.

## References

* [Park26] D. Park, Motivic spectra are logarithmic, arXiv:2612.15717.
* [Park25] D. Park, On the log motivic stable homotopy groups, Homology Homotopy Appl. 27 (2025); arXiv:2308.07683.
* [AHI25] T. Annala, M. Hoyois, R. Iwasa, Algebraic cobordism and a Conner–Floyd isomorphism for algebraic K-theory, J. Amer. Math. Soc. 38 (2025); arXiv:2303.02051.
* [AHI-At] T. Annala, M. Hoyois, R. Iwasa, Atiyah duality for motivic spectra, arXiv:2403.01561v2.
* [BPØ] F. Binda, D. Park, P. A. Østvær, Logarithmic motivic homotopy theory, arXiv:2303.02729v3.
* [Chen] X. Chen, Logarithmic Suslin rigidity and comparisons of logarithmic motives, arXiv:2611.39983.
* [Hex] Hexagon 2612.00199v2, Motivic spectra are logarithmic (record of the AI-found proof cited in Park's AI disclosure).
