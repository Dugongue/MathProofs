# Proof: finite projective dimension kills exactly the untwisted part of a self-extension

Status: written proof, not independently audited.

## 0. Conventions

- k is a field, K an algebraic closure of k. A is a finite-dimensional k-algebra, J = rad A. Modules are finitely generated right modules.
- For an A-module X write X_K = X ⊗_k K, an A_K-module, A_K = A ⊗_k K.
- S is a simple A-module, D = End_A(S) (a division algebra, finite-dimensional over k) and F = Z(D) its centre. **Standing hypothesis (Sep): F/k is separable.** It holds automatically when k is perfect, in particular over every finite field, every number field and over R.
- The *extension quiver* of an algebra has the isomorphism classes of simple modules as vertices and an arrow T → T′ when Ext¹(T, T′) ≠ 0. A loop is an arrow T → T.

### 0.1 The two F-actions on Ext¹_A(S, S)

Ext¹_A(S, S) is a D–D-bimodule by functoriality: for a ∈ D and ξ ∈ Ext¹_A(S, S) put a·ξ := a_*ξ (a acting on the target copy of S) and ξ·a := a^*ξ (a acting on the source copy). Restricting to the centre F gives a module over the commutative k-algebra F ⊗_k F, (a ⊗ b)ξ := a·ξ·b.

Because F/k is finite separable, F ⊗_k F is a finite product of fields, and the multiplication map μ: F ⊗_k F → F splits off a factor: there is a unique idempotent e ∈ F ⊗_k F (the *separability idempotent*) with

  μ(e) = 1 and (a ⊗ 1 − 1 ⊗ a)e = 0 for all a ∈ F.

**Definition.** The *untwisted part* of Ext¹_A(S, S) is Ext¹_A(S, S)_untw := e·Ext¹_A(S, S), and the *twisted part* is (1 − e)·Ext¹_A(S, S). So Ext¹ = untwisted ⊕ twisted, and the untwisted part is exactly the largest F⊗F-submodule on which a·ξ = ξ·a for all a ∈ F.

If F/k is Galois with group G, then F ⊗_k F ≅ ∏_{σ∈G} F via a ⊗ b ↦ (a·σ(b))_σ, and correspondingly

  Ext¹_A(S, S) = ⊕_{σ∈G} E_σ,  E_σ := {ξ : ξ·b = σ(b)·ξ for all b ∈ F}.

(The idempotent of the factor σ acts as the projection onto E_σ; the identity factor is e.) Then E_id is the untwisted part and ⊕_{σ≠1} E_σ the twisted part. We call ξ ∈ E_σ a *σ-twisted* self-extension.

## 1. Base change

**Lemma 1.1.** For finite-dimensional A-modules X, Y and all i ≥ 0 there are isomorphisms Ext^i_{A_K}(X_K, Y_K) ≅ Ext^i_A(X, Y) ⊗_k K, natural in X and Y. Moreover pd_{A_K} X_K ≤ pd_A X.

*Proof.* Take a resolution P_• → X by finitely generated projective A-modules. Since K is flat over k, P_• ⊗_k K → X_K is a resolution by finitely generated projective A_K-modules, which gives the bound on projective dimension. For P finitely generated projective, Hom_{A_K}(P_K, Y_K) = Hom_A(P, Y) ⊗_k K (true for P = A, hence for summands of A^n). Taking cohomology of Hom(P_•, Y) ⊗_k K, which commutes with − ⊗_k K by flatness, gives the isomorphism. Naturality in X and Y is clear from the construction (comparison maps of resolutions). ∎

By naturality, the D ⊗_k K-bimodule structure of Ext¹_{A_K}(S_K, S_K) (through End_{A_K}(S_K) ⊇ D ⊗_k K) is the base change of the D–D-bimodule structure of Ext¹_A(S, S).

**Lemma 1.2 (splitting of S_K).** Let X := Hom_k(F, K), a finite set with |X| = [F : k] by (Sep). For ρ ∈ X let c_ρ ∈ F ⊗_k K be the primitive idempotent with (a ⊗ 1)c_ρ = ρ(a)c_ρ (a ∈ F). Then:
1. F ⊗_k K = ∏_{ρ∈X} K c_ρ, and Σ c_ρ = 1.
2. S_K = ⊕_ρ S_ρ with S_ρ := c_ρ S_K = S ⊗_{F,ρ} K, an A_K-submodule.
3. Each S_ρ is isotypic: S_ρ ≅ T_ρ^{m} for a simple A_K-module T_ρ and m = deg(D/F) = √[D:F]. For ρ ≠ ρ′, T_ρ ≇ T_ρ′.

*Proof.* (1) is the structure of a finite separable algebra over an algebraically closed field. (2) F ⊂ D = End_A(S) acts on S by A-linear maps, so F ⊗_k K acts on S_K by A_K-linear maps; the c_ρ are orthogonal idempotents summing to 1, giving an A_K-module decomposition, and c_ρ S_K = S ⊗_F (F ⊗_k K)c_ρ = S ⊗_{F,ρ} K.
(3) Let B := A/ann_A(S). By Wedderburn, B is a simple algebra with centre F (B ≅ End_D(S) ≅ M_r(D^op) acting on S ≅ (D^op)^r … with Z(B) = Z(D) = F). Then B ⊗_k K = ∏_ρ B ⊗_{F,ρ} K, and each factor B ⊗_{F,ρ} K is a central simple K-algebra, hence ≅ M_N(K). The module S_ρ is a module over this factor, so it is a direct sum of copies of its unique simple module T_ρ; the factors for ρ ≠ ρ′ are different, so T_ρ and T_ρ′ have different annihilators in A_K and are not isomorphic. The multiplicity is m = deg D because End(S_ρ) = D ⊗_{F,ρ} K ≅ M_m(K). ∎

## 2. The main identity

**Theorem 2.1 (untwisted part = descent of the k̄-loops).** Under (Sep), there are natural isomorphisms

  (e·Ext¹_A(S, S)) ⊗_k K ≅ ⊕_{ρ∈X} Ext¹_{A_K}(S_ρ, S_ρ) ≅ ⊕_{ρ∈X} Ext¹_{A_K}(T_ρ, T_ρ)^{m²},

  ((1 − e)·Ext¹_A(S, S)) ⊗_k K ≅ ⊕_{ρ≠ρ′} Ext¹_{A_K}(S_ρ′, S_ρ).

In words: the untwisted part of the self-extensions of S is exactly the k-form of the loops at the conjugates T_ρ over K, and the twisted part is exactly the k-form of the arrows between distinct conjugates.

*Proof.* By Lemma 1.1 and Lemma 1.2(2), Ext¹_{A_K}(S_K, S_K) = ⊕_{ρ,ρ′} Ext¹_{A_K}(S_ρ′, S_ρ), where the (ρ, ρ′) summand is c_ρ·Ext¹·c_ρ′ (c_ρ acting on the target, c_ρ′ on the source). Base-changing the F ⊗_k F action gives an action of (F ⊗_k F) ⊗_k K = (F ⊗_k K) ⊗_K (F ⊗_k K) = ∏_{(ρ,ρ′)} K·(c_ρ ⊗ c_ρ′), and c_ρ ⊗ c_ρ′ acts as the projection onto the (ρ, ρ′) summand.

Write e ⊗ 1 = Σ ε_{ρρ′} c_ρ ⊗ c_ρ′ with ε_{ρρ′} ∈ {0, 1} (an idempotent of a product of copies of K).
- If ρ ≠ ρ′, choose a ∈ F with ρ(a) ≠ ρ′(a) (possible because ρ ≠ ρ′ as maps on F). From (a ⊗ 1 − 1 ⊗ a)e = 0 we get (ρ(a) − ρ′(a))ε_{ρρ′} = 0, so ε_{ρρ′} = 0.
- The multiplication map μ ⊗ K: (F⊗_kK) ⊗_K (F⊗_kK) → F ⊗_k K sends c_ρ ⊗ c_ρ′ to c_ρc_ρ′ = δ_{ρρ′}c_ρ. From μ(e) = 1 = Σ c_ρ we get ε_{ρρ} = 1 for every ρ.

Hence e ⊗ 1 is the projection onto ⊕_ρ Ext¹(S_ρ, S_ρ) and (1 − e) ⊗ 1 the projection onto the off-diagonal summands. Since (e·Ext¹_A) ⊗_k K = (e ⊗ 1)(Ext¹_A ⊗_k K), the first two isomorphisms follow, and the last one is S_ρ ≅ T_ρ^m. ∎

## 3. Consequences

We use one external theorem.

**Theorem (ILP).** [Igusa–Liu–Paquette, *A proof of the strong no loop conjecture*, Adv. Math. 228 (2011) 2731–2742, Thm. 2.2 with Morita equivalence.] Let Λ be a finite-dimensional algebra over an algebraically closed field and T a simple Λ-module with pd_Λ T < ∞. Then Ext¹_Λ(T, T) = 0.

**Theorem 3.1 (the law).** Let A be a finite-dimensional algebra over a field k and S a simple A-module whose endomorphism centre F is separable over k. If pd_A S < ∞, then the untwisted part of Ext¹_A(S, S) vanishes:

  e·Ext¹_A(S, S) = 0, and if F/k is Galois, Ext¹_A(S, S) = ⊕_{σ≠1} E_σ.

In particular this holds for every simple module when gl.dim A < ∞.

*Proof.* By Lemma 1.1, pd_{A_K} S_K < ∞, hence pd T_ρ < ∞ for every ρ (T_ρ is a direct summand of S_K). By (ILP), Ext¹_{A_K}(T_ρ, T_ρ) = 0. By Theorem 2.1, (e·Ext¹_A(S,S)) ⊗_k K = 0, so e·Ext¹_A(S, S) = 0. ∎

**Corollary 3.2 (untwisted cases: the conjecture holds).** Assume pd_A S < ∞ and (Sep). Then Ext¹_A(S, S) = 0 in each of the following cases:
1. F = k, i.e. End_A(S) is a central division algebra over k (for instance End_A(S) = k; this contains the elementary/split case and the algebraically closed case).
2. The two F-actions on Ext¹_A(S, S) agree (a·ξ = ξ·a for a ∈ F). This holds when the radical-square corner of A at S is commutative: if ε is a primitive idempotent with Sε ≠ 0 and ε(A/J²)ε is commutative, then D^op ≅ ε(A/J)ε and ε(J/J²)ε commute, and Ext¹_A(S, S) ≅ Hom_{D^op}(ε(J/J²)ε, D^op) (standard for the basic corner), on which the two actions of F agree.
3. A is commutative (then F = A/m acts on everything through A).

*Proof.* In each case Ext¹ = e·Ext¹ (in case 1 because e = 1 when F = k). Apply Theorem 3.1. ∎

**Theorem 3.3 (shape of every counterexample).** Assume (Sep), pd_A S < ∞ and Ext¹_A(S, S) ≠ 0. Then:
1. F ≠ k, so [F : k] ≥ 2, and End_A(S) is not central over k.
2. The extension quiver of A_K contains an oriented cycle of length ≥ 2 all of whose vertices lie in the Galois orbit {T_ρ : ρ ∈ X}, and every vertex of it has finite projective dimension. In particular A_K is not directed on that orbit.
3. If F/k is Galois with group G, every vertex T_ρ has an arrow T_ρ → T_ρσ for some fixed σ ≠ 1 with E_σ ≠ 0 (indexing explained in the proof), and the T_ρ lie on oriented cycles of length ord(σ).

*Proof.* (1) is Corollary 3.2(1).
(2) By Theorem 3.1 the twisted part is nonzero, so by Theorem 2.1 some off-diagonal Ext¹_{A_K}(S_ρ′, S_ρ) ≠ 0 with ρ ≠ ρ′, i.e. an arrow T_ρ′ → T_ρ. Let Γ = Aut(K/k). Γ acts on X by γ·ρ = γ∘ρ, transitively (all k-embeddings of F into K are conjugate). Γ also acts γ-semilinearly on Ext¹_A(S,S) ⊗_k K = Ext¹_{A_K}(S_K,S_K) through the second factor, and this action carries c_ρ to c_{γρ}; hence it carries the (ρ, ρ′) summand bijectively onto the (γρ, γρ′) summand. So the arrow relation R ⊂ X × X, R = {(ρ′, ρ) : Ext¹(S_ρ′, S_ρ) ≠ 0, ρ ≠ ρ′}, is nonempty, irreflexive and Γ-invariant. By transitivity every vertex of X has an outgoing R-arrow. A finite directed graph in which every vertex has an outgoing edge contains an oriented cycle, and irreflexivity gives length ≥ 2. Finite projective dimension of each T_ρ was shown in the proof of Theorem 3.1.
(3) Fix ρ₀ ∈ X; then X = {ρ₀∘σ : σ ∈ G}. Under the identification of Theorem 2.1, E_σ ⊗ K corresponds to the summands with ρ′ = ρ∘σ (up to the convention σ ↔ σ⁻¹), so E_σ ≠ 0 gives arrows between T_ρ and T_{ρσ} for all ρ; iterating σ gives cycles of length ord(σ). ∎

**Corollary 3.4 (finite fields).** Let k = F_q and gl.dim A < ∞ (or just pd_A S < ∞). If Ext¹_A(S, S) ≠ 0, then End_A(S) = F_{q^n} with n ≥ 2, and Ext¹_A(S, S) = ⊕_{0<j<n} E_{Frob^j}, a sum of Frobenius-twisted pieces; over F̄_q the n conjugates of S lie on Frobenius cycles of length n/gcd(j, n). Every simple A-module with End_A(S) = F_q satisfies the strong no loop property.

*Proof.* Wedderburn: finite division rings are fields, so D = F = F_{q^n}; F/F_q is Galois cyclic generated by Frobenius. Apply Theorems 3.1 and 3.3. ∎

**Corollary 3.5 (real field).** Let k = R and pd_A S < ∞. If End_A(S) ≅ R or ≅ H, then Ext¹_A(S, S) = 0. If End_A(S) ≅ C, then every self-extension of S is complex-antilinear: Ext¹_A(S, S) = E_conj (i·ξ = −ξ·i, i.e. ξ·i = −i·ξ), and over C the two conjugate simples form a 2-cycle T ⇄ T̄ in the extension quiver.

*Proof.* Frobenius: D ∈ {R, C, H}; F = R in the first and third case, so Corollary 3.2(1) applies. For D = C, G = {1, conj} and Theorem 3.1 leaves only E_conj; Theorem 3.3 gives the 2-cycle. ∎

**Corollary 3.6 (perfect fields: reformulation of the conjecture).** Let k be perfect. The following are equivalent:
- (a) the strong no loop property holds for all finite-dimensional k-algebras;
- (b) no finite-dimensional k-algebra has a simple module S of finite projective dimension with a nonzero twisted self-extension.

*Proof.* By Theorem 3.1 every self-extension of a simple of finite projective dimension is twisted, so a counterexample to (a) is the same thing as a counterexample to (b). ∎

## 4. The instance of 2612.01270

Tang (Hexagon 2612.01270, Thm. 1.1 and §6) constructs A over k = F_2 of finite global dimension and a simple L with End_A(L) ≅ F_8 and Ext¹_A(L, L) ≠ 0; the self-extension comes from the local algebra R = F_8[t; σ]/(t²) with t·d = σ(d)·t, σ a generator of Gal(F_8/F_2). As named input we use only these statements of 2612.01270 (we did not re-run its finite calculations).

Consistency with the law: the class of (5.7) in 2612.01270 satisfies ξ·d = σ^{±1}(d)·ξ, so it lies in a single twisted piece E_{σ^{±1}} and has zero untwisted component, as Theorem 3.1 requires. Theorem 3.3(3) predicts that over F̄_2 the three conjugates of L form an oriented 3-cycle (ord σ = 3) with no loops, which is exactly what §6 of 2612.01270 finds by direct computation ("three off-diagonal components", extensions S_i → S_{i+1}). Corollary 3.4 shows that the field-degree 3 there is not essential to the mechanism, while degree 1 is impossible; whether degree 2 is possible is open (§5).

## 5. Open questions

1. **Degree two.** Is there a finite-dimensional F_q-algebra (or R-algebra) of finite global dimension with a simple S, End(S) quadratic over k, and Ext¹(S, S) ≠ 0? By Corollary 3.5 over R this is the question whether the strong no loop property holds for all finite-dimensional real algebras.
2. **Inseparable centres.** Over imperfect k with F/k inseparable the separability idempotent does not exist and S_K need not be semisimple. Is there a counterexample with F/k purely inseparable (where no Galois twist is available)?
3. **Higher Ext.** For which i does the untwisted part of Ext^i_A(S, S) vanish when pd S < ∞? Theorem 2.1 holds verbatim for every i; any vanishing theorem over K for Ext^i(T,T) descends to the untwisted part.
4. **Artin algebras over non-field bases.** The law is stated for algebras over fields. For an Artin algebra over a commutative Artinian ring the analogous decomposition should use the residue field of the centre; we have not written it.

## References

- [ILP] K. Igusa, S. Liu, C. Paquette, A proof of the strong no loop conjecture, Adv. Math. 228 (2011) 2731–2742.
- [Ig] K. Igusa, Notes on the no loops conjecture, J. Pure Appl. Algebra 69 (1990) 161–176.
- [Le] H. Lenzing, Nilpotente Elemente in Ringen von endlicher globaler Dimension, Math. Z. 108 (1969) 313–324.
- [GGZ] E. L. Green, W. H. Gustafson, D. Zacharia, Artin rings of global dimension two, J. Algebra 92 (1985) 375–379.
- [T] Q. Tang, A counterexample to the no loop and strong no loop conjectures, Hexagon 2612.01270.
