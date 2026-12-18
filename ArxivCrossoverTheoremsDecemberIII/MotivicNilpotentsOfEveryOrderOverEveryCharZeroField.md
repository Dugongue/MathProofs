# Nilpotents of every order in K_0(Var_k) for every field of characteristic zero

## Headline

**Theorem A.** For every field k of characteristic 0 and every m ≥ 1, the Grothendieck ring K₀(Var_k) contains a subring isomorphic to Z[X₁,…,X_m]/(X₁²,…,X_m²). In particular it contains nilpotents of every order: y^{m+1} = 0 and y^m ≠ 0. The nilradical of K₀(Var_k) is therefore neither nilpotent nor finitely generated, and it contains a free abelian group of infinite rank.

This strengthens the repository's square-zero result (#2 in the top 50: GrothendieckRingNotReduced, "square-zero elements in K₀(Var) in characteristic 0") from "not reduced" to "nilpotents of unbounded order". It closes Open item 4 of that note. Honest placement: about #20–30. It is a structural upgrade of a top-3 entry, but the new ingredient is a product version of the Hilbert-irreducibility step, not a new idea. It does **not** use the three new preprints. Neither do the other results: the preprints gave only routine corollaries (Results B, C), a classical boundary statement (Result D) and a check (no errors found, §E).

## Results

| # | Statement | Status |
|---|---|---|
| A | For every char-0 field k and every m: Z[X₁..X_m]/(X_i²) embeds in K₀(Var_k); nilpotents of every order; nilradical not finitely generated, of infinite rank | PROVED (relies on GrothendieckRingNotReduced Thm 3.1, step 3, as stated there) |
| A.1 | Number fields F_i and abelian 4-folds A_i/F_i (i ≤ m) with End = Λ and Hom_Q̄(A_i^σ, A_{i'}^{σ'}) = 0 for all (i,σ) ≠ (i',σ') | PROVED (same input) |
| B | Ji–Payne ⇒ Hodge–Deligne classes e_c(A₄), e_c(A₅) in K₀(MHS). The two weight-0 classes of A₅ (from H¹⁵ and H²⁰) cancel, so e_c cannot see the odd cohomology | PROVED from Ji–Payne, the two main theorems (A₄ and A₅) |
| C | Baek–Merkurjev ⇒ if ind(A) is not square-free, every smooth projective model X of SL₁(A) has [X] ∉ Z + L·K₀(Var_F) | PROVED (short corollary) |
| D | Limit of the K3 universality engine: over Q̄, isomorphism of hypersurfaces is decidable in dimension ≥ 3 (all hypersurfaces) and for smooth surfaces of degree ≠ 4. Any projective variety over a number field with finite automorphism group scheme has finitely many companions | PROVED (classical inputs; low novelty) |
| E | Audit of the three preprints at the points checked: no error found | check |

---

## A. Nilpotents of every order

### A.0 Inputs used (all from the repository note GrothendieckRingNotReduced, file AllFieldsCharZero, and the notes it cites)

- B = (−1,−11)_Q is a definite quaternion algebra and Λ is a maximal order. I is a non-principal right ideal with I ⊕ I ≅ Λ² and I ⊕ Λ ≅ Λ² (ResolutionFallout note GrothendieckRingNilpotents, Lemma 2).
- **(T)** The Serre–Poonen tensor construction. Let R be an abelian variety over k with a ring map Λ → End_k(R), and P a finitely generated projective right Λ-module. Then P ⊗_Λ R is an abelian variety over k, and (P ⊕ P′) ⊗_Λ R ≅ (P ⊗_Λ R) × (P′ ⊗_Λ R). If End_k(R) = Λ, the map Hom_Λ(P,P′) → Hom_k(P⊗R, P′⊗R) is bijective. An inclusion I ⊂ Λ of finite index induces an isogeny I ⊗ R → R.
- **LL.** The Larsen–Lunts map K₀(Var_k) → Z[SB_k] exists over every field of characteristic 0. It sends a smooth projective X to its stable birational class {X}, and Z[SB_k] is free abelian on these classes.
- **(R) Rigidity.** Two abelian varieties over k that are stably birational are isomorphic as abelian varieties. GrothendieckRingNotReduced §1 step 5 gives the proof. Let φ: Y×P^a ⇢ Y′×P^b be birational with inverse ψ. A rational map from a smooth variety to an abelian variety extends to a morphism, and it is constant on rational subvarieties. So pr_{Y′}∘φ induces a morphism f: Y → Y′, and pr_Y∘ψ induces g: Y′ → Y. Then g∘f = id and f∘g = id on dense opens, hence everywhere. Translating, f is an isomorphism of abelian varieties.
- **The family** (GrothendieckRingNotReduced Thm 3.1, proof steps 1–5). S is a component of a PEL Shimura variety over a number field, with universal abelian 4-fold 𝒜 → S carrying a Λ-action. M is S viewed as a Q-variety, of dimension d. A generic rational linear projection π: M̄ → P^d is finite and étale over an open U. The geometric sheets j of M_U → U carry the blocks V_j = V_ℓ of the fibre. H° is the identity component of the Zariski closure of the geometric monodromy on ⊕_j V_j. Its image in each GL(V_j) contains a conjugate of G₁^{der} (inputs (C), (Bo) there), and G₁^{der} has no nonzero invariants on V or V^∨. **Step 3 of that proof** ("Claim") gives Hom_{H°}(V_j, V_{j′}) = 0 for j ≠ j′, for the chosen projection. That note itself flags this step as the one that carries the weight. **(Se)** is Serre's form of Hilbert irreducibility: for an ℓ-adic family over a geometrically irreducible variety W whose rational points are not thin, the t ∈ W(Q) at which the Galois image is smaller than the arithmetic monodromy image form a thin set.

### A.1 Proposition (orthogonal witnesses). PROVED (on the inputs above)

*For every m ≥ 1 there are number fields F₁,…,F_m and abelian 4-folds A_i over F_i such that End_{Q̄}(A_i) = End_{F_i}(A_i) = Λ, and Hom_{Q̄}(A_i^σ, A_{i′}^{σ′}) = 0 whenever (i,σ) ≠ (i′,σ′), where σ: F_i → Q̄ and σ′: F_{i′} → Q̄ are embeddings.*

*Proof.*
1. Fix π, U as in A.0 with the conclusion of step 3. Consider π^m: M_U^m → U^m ⊂ (P^d)^m and the family 𝒳^{(m)} := pr₁^*𝒳 × ⋯ × pr_m^*𝒳 over U^m, where 𝒳 = R_{M_U/U}(𝒜) is the Weil restriction used in step 4 there. The fibre of 𝒳^{(m)} over t = (t₁,…,t_m) is the product of the fibres of 𝒳 over the t_i. Its ℓ-adic Tate module is ⊕_{i,j} V_{i,j}, where V_{i,j} is the block of sheet j over the i-th coordinate.
2. *Geometric monodromy.* In characteristic 0, π₁((U_Q̄)^m) = π₁(U_Q̄)^m (SGA 1, X.1.7). The factor i acts only on the blocks V_{i,·}, through the representation ρ of the case m = 1. So the geometric monodromy image is ρ(π₁(U_Q̄))^m. The Zariski closure of a product is the product of the closures, so the identity component of that closure is (H°)^m.
3. *Vanishing of cross-homomorphisms.* (a) For i = i′ and j ≠ j′, Hom_{(H°)^m}(V_{i,j}, V_{i,j′}) ⊆ Hom_{H°}(V_j, V_{j′}) = 0 by step 3 of GrothendieckRingNotReduced Thm 3.1. (b) For i ≠ i′, let φ: V_{i,j} → V_{i′,j′} be equivariant. The i-th factor H°_{(i)} acts trivially on V_{i′,j′}, so φ factors through the coinvariants (V_{i,j})_{H°_{(i)}}. Their dual is the space of H°_{(i)}-invariants of V_{i,j}^∨. That space is 0, because the image of H° in GL(V_j) contains a conjugate of G₁^{der}, which has no invariants on V^∨. Hence φ = 0.
4. *Specialization.* U^m is a dense open subset of the rational variety (P^d)^m, so U^m(Q) is not thin. By (Se) there is t ∈ U^m(Q) at which the Galois image ρ_t(G_Q) equals the arithmetic monodromy image. In particular G_Q acts transitively on the sheets over each t_i, because M is irreducible over Q. So π^{-1}(t_i) = Spec F_i is a single point w_i. The sheets over t_i are the embeddings σ: F_i → Q̄, and the block V_{i,σ} is V_ℓ(A_i^σ) with A_i := 𝒜_{w_i}, which carries Λ over F_i.
5. Let L be a finite extension over which a given homomorphism A_i^σ → A_{i′}^{σ′} is defined. ρ_t(G_L) has finite index in ρ_t(G_Q), so its Zariski closure contains (H°)^m. By Tate-module rigidity, Hom(A_i^σ, A_{i′}^{σ′}) ⊗ Q_ℓ ↪ Hom_{(H°)^m}(V_{i,σ}, V_{i′,σ′}), which is 0 by step 3 when (i,σ) ≠ (i′,σ′). End_{Q̄}(A_i) = Λ follows exactly as in step 5 of GrothendieckRingNotReduced Thm 3.1: End⁰ ⊗ Q_ℓ lies in the commutant of G₁^{der}, which is B ⊗ Q_ℓ, and Λ is maximal and acts over F_i. ∎

**Corollary A.2.** Let k be any field of characteristic 0. Fix embeddings F_i ↪ k̄ and put k′_i = kF_i and R_i := Res_{k′_i/k}(A_i ⊗ k′_i). Then End_k(R_i) ≅ Λ, and Hom_{k̄}(R_i, R_{i′}) = 0 for i ≠ i′.

*Proof.* Over k̄, R_i is the product of the A_i^σ over the k-embeddings of k′_i. Distinct k-embeddings restrict to distinct embeddings of F_i. Homomorphisms of abelian varieties do not change under extension of algebraically closed fields of characteristic 0. The first claim is then the "consequence" paragraph of GrothendieckRingNotReduced Thm 3.1, applied to A_i. The second is A.1 for i ≠ i′. ∎

### A.3 Theorem A. PROVED (on the inputs above)

Let k have characteristic 0, m ≥ 1, and let R₁,…,R_m be as in A.2. Put x_i := [I ⊗_Λ R_i] − [R_i] ∈ K₀(Var_k).

1. x_i² = 0.
2. The ring map Θ: Z[X₁,…,X_m]/(X₁²,…,X_m²) → K₀(Var_k), X_i ↦ x_i, is injective.
3. y := x₁ + ⋯ + x_m satisfies y^{m+1} = 0 and y^m ≠ 0.
4. The nilradical 𝔑 of K₀(Var_k) contains elements of every nilpotency order. It is not nilpotent and not finitely generated, and it contains a free abelian group of infinite rank.

*Proof.*
1. By (T), [I⊗R_i]² = [(I⊕I)⊗R_i] = [Λ²⊗R_i] = [R_i]², and [I⊗R_i][R_i] = [(I⊕Λ)⊗R_i] = [R_i]². Expanding gives x_i² = 0. (This is ResolutionFallout GrothendieckRingNilpotents Thm 1(i).) So Θ is well defined.
2. The monomials μ_T = ∏_{i∈T} X_i, for T ⊆ {1,…,m}, form a Z-basis of the source. For S ⊆ T put
 Y_{T,S} := ∏_{i∈S} (I⊗R_i) × ∏_{i∈T∖S} R_i, with Y_{∅,∅} = Spec k.
 Expanding gives Θ(μ_T) = Σ_{S⊆T} (−1)^{|T∖S|} [Y_{T,S}]. Each Y_{T,S} is an abelian variety over k, so LL sends it to the basis element {Y_{T,S}}.
 *Claim: the {Y_{T,S}} are pairwise distinct.* Suppose {Y_{T,S}} = {Y_{T′,S′}}. By (R), Y_{T,S} ≅ Y_{T′,S′} as abelian varieties. By (T), I⊗R_i is isogenous to R_i. A.2 then gives T = {i : Hom_{k̄}(R_i, Y_{T,S}) ≠ 0}, so T = T′. Write an isomorphism f as a matrix of components f_{i′i} ∈ Hom_k(P_i⊗R_i, P′_{i′}⊗R_{i′}), where P_i, P′_i ∈ {I, Λ}. For i ≠ i′ these vanish, because up to isogeny they lie in Hom(R_i,R_{i′}) = 0. So f is diagonal and each f_{ii} is an isomorphism P_i⊗R_i ≅ P′_i⊗R_i. Since End_k(R_i) = Λ, full faithfulness in (T) gives P_i ≅ P′_i. Since I ≇ Λ, P_i = P′_i, and so S = S′.
 Now suppose Σ_T c_T Θ(μ_T) = 0. Apply LL. The basis elements {Y_{T,S}} occurring for different T are distinct, so for each T we get Σ_S ±c_T {Y_{T,S}} = 0, hence c_T = 0.
3. The x_i commute and square to zero, so y^r = r!·Σ_{|T|=r} Θ(μ_T). Hence y^{m+1} = 0 and y^m = m!·Θ(μ_{{1..m}}). This is nonzero by (2), since the source is torsion free.
4. By (3), applied for every m, 𝔑 has elements of every order. If 𝔑 were generated by finitely many n₁,…,n_r with n_j^e = 0, then 𝔑^{r(e−1)+1} = 0 and every element would have order at most r(e−1)+1, a contradiction. The 2^m − 1 elements Θ(μ_T) with T ≠ ∅ lie in 𝔑 and are Z-independent by (2), for every m. ∎

*Remarks.* (i) Over an uncountable algebraically closed field the witnesses come more cheaply, from m very general, pairwise non-isogenous points of the family (Baire, as in GrothendieckRingNotReduced §1). The argument above is what reaches Q and all other countable fields. (ii) The image of Θ is invisible to every motivic measure with Q-coefficients that factors through Chow motives, because I⊗R_i and R_i are isogenous. Only stable birational invariants see it.

---

## B. Hodge–Deligne classes of A₄ and A₅ (Ji–Payne, arXiv 2612.28902). PROVED from their two main theorems

A_g is a smooth Deligne–Mumford stack of dimension N = g(g+1)/2. Its rational cohomology is that of the coarse space, which is a rational homology manifold. Poincaré duality with mixed Hodge structures gives H^k_c ≅ (H^{2N−k})^∨(−N). Write [V] for the class in K₀(MHS) (semisimplified) and L = [Q(−1)]. From the Ji–Payne theorem for A₄ (N = 10), where H¹² = E₃(−6) has weights 12 and 18:
 e_c(A₄) = Σ(−1)^k[H^k_c] = L¹⁰+L⁹+L⁸+2L⁷+L⁶+L⁵+L⁴+L.
From the theorem for A₅ (N = 15), where H¹⁵ = Q(−15), H¹⁸ = E₃(−9) and H²⁰ = E_{3,5}(−10):
 e_c(A₅) = L¹⁵+L¹⁴+L¹³+2L¹²+2L¹¹+2L¹⁰+2L⁹+2L⁸+L⁷+L⁶+L⁵+L³+L².
*Derivation of the cancellation.* The weight-30 class Q(−15) in H¹⁵ gives Q(0) in H¹⁵_c, with sign −1. The weight-30 quotient Q(−15) of H²⁰ gives Q(0) in H¹⁰_c, with sign +1. Hence Gr^W_0 contributes zero.

**Consequence.** The only odd cohomology of A₅, H¹⁵, is invisible in every Euler-characteristic invariant: E-polynomial, point counts, or the class in K₀(MHS). Its weight-0 dual is cancelled exactly by the top-weight class in degree 20. Both have the Euler characteristics 9 and 18, consistent with Taïbi's computation (cited by Ji–Payne). The coefficient sum, the Poincaré polynomials and the non-tautological degrees (12 for A₄; 15, 18, 20 for A₅) were recomputed and agree with the paper. Novelty: bookkeeping only. No K₀(Var)-level statement about the class of the coarse A_g follows, and whether it lies in Z[L] stays open (Q4).

## C. Baek–Merkurjev (arXiv 2612.28954) in K₀(Var). PROVED

*Statement.* Let F have characteristic 0, let A be a central simple F-algebra with ind(A) not square-free, and let X be a smooth projective variety birational to SL₁(A) (one exists by Hironaka). Then [X] ∉ Z·1 + L·K₀(Var_F). The same holds after every field extension F′/F for which ind(A_{F′}) is still not square-free.

*Proof.* Suppose [X] ≡ c mod L. Applying LL gives {X} = c·{pt}, so c = 1 and X is stably rational. A stably rational variety is retract rational. Retract rationality is a birational invariant, so SL₁(A) would be retract rational. This contradicts Baek–Merkurjev retract-rationality corollary (§ "Main theorem": (1) ⇔ (3)), whose step (2) ⇒ (3) is their main theorem (Suslin's conjecture). ∎

For square-free index, whether [X] ≡ 1 mod L holds is equivalent to stable rationality of SL₁(A), which is not settled by the preprint (Q5).

## D. Where the K3 universality engine must live. PROVED (classical inputs; low novelty)

The repository results ManinGanzSixfold (#10: infinitely many companions of a smooth projective sixfold) and ManinGanzOrdinaryIsomorphism (#11: isomorphism c.e.-complete over every field of characteristic 0) both use infinite discrete automorphism groups of K3 surfaces. The new generic Torelli theorem for one-nodal hypersurfaces (Kim–Tenie, arXiv 2612.27448, main theorem of the introduction) does not supply such groups: hypersurfaces of dimension ≥ 3 have linear automorphisms only. D.1 and D.2 make this precise.

**D.1.** Inputs are forms over Q̄. (a) For hypersurfaces X, X′ ⊂ P^n with n ≥ 4, of any degrees and with arbitrary singularities, it is decidable whether X ≅ X′ as Q̄-schemes. The answer is the same over every algebraically closed extension. (b) The same holds for smooth surfaces in P³ of degree d ≠ 4, and for smooth plane curves.

*Proof.* (a) The case of degree 1 is trivial. For d ≥ 2, X is a complete intersection of dimension ≥ 3, so Pic X = Z·O_X(1) (Grothendieck–Lefschetz, SGA 2 XII Cor. 3.7). An isomorphism φ: X → X′ therefore satisfies φ^*O_{X′}(1) ≅ O_X(1), the ample generator. From 0 → O(1−d) → O(1) → O_X(1) → 0 we get H⁰(O_X(1)) = H⁰(P^n, O(1)). So φ is induced by some g ∈ PGL_{n+1} with g(X) = X′. Comparing degrees gives d = d′, and the condition is f′∘g = λf. The existence of (g, λ, det(g)^{-1}) solving these polynomial equations is decidable by the Nullstellensatz (Gröbner bases), and the answer is the same over all algebraically closed extensions. (b) For d ≥ 5, adjunction gives ω_X = O_X(d−4). X is simply connected (Lefschetz) and H¹(O_X) = 0, so Pic X ⊂ H²(X,Z) is torsion free. φ^*ω_{X′} = ω_X then forces φ^*O(1) = O(1), and we conclude as in (a). For d = 3, O(1) = ω^{-1}. For d ≤ 2 all such surfaces are isomorphic. For plane curves of degree ≥ 4 the g²_d is unique, so isomorphisms are linear. For degree 3 compare j-invariants, and for degree ≤ 2 the curves are rational. ∎

So among hypersurfaces over Q̄, the only case not covered is quartic surfaces, which are K3 surfaces. That is exactly the source of the automorphism groups in #10 and #11. Whether isomorphism of quartic surfaces over Q̄ is decidable is Q3.

**D.2.** Let X be a projective variety over a number field K whose automorphism group scheme is finite. Examples: smooth hypersurfaces with d ≥ 3 and (n,d) ∉ {(2,3),(3,4)} (Matsumura–Monsky), and every hypersurface of dimension ≥ 3 whose linear stabilizer is finite (D.1(a)). Then X has only finitely many companions up to K-isomorphism.

*Proof.* A companion Y has K_v-isomorphisms to X, so Isom(X,Y) is nonempty and Y is a K̄-form of X. Y is therefore classified by a class in Ш¹(K, G), where G = Aut(X_K̄) is a finite Galois module. Let L/K be finite Galois with G_L acting trivially on G. The restriction of a class in Ш¹ to G_L is a homomorphism G_L → G, defined up to conjugation, that is trivial on every decomposition group. Its kernel field is split completely at all places, so the homomorphism is trivial by Chebotarev. Hence Ш¹ lies in the image of the finite set H¹(Gal(L/K), G). ∎

*Use of Kim–Tenie.* For non-exceptional (n,d), the fibre of the one-nodal period map through a general point is a single point. On that locus the relation "isomorphic primitive intersection cohomology" is therefore projective equivalence, which is decided by D.1(a). This is a remark, not a theorem: the bad locus is not explicit, so it yields no algorithm on an explicit class.

## E. Checks of the preprints (no error found)

- **Kim–Tenie 2612.27448.**
  - The proposition "infinitesimal Torelli" (§6) uses the claim q = ⌊n/d⌋ < ⌊(n−1)/2⌋ outside {(3,3),(4,3),(4,4),(6,3)}, and the inequalities n ≥ 2q+3 and (n+2)(d−2) − 2(d+t) > 0. The latter reduces to d(n−2q−2) > 2. Exhaustive check for 3 ≤ n,d ≤ 300: the exceptional set is exactly those four pairs, and the inequalities hold elsewhere.
  - The corollary recovering f from J_f (§5; a one-nodal f is not of Sebastiani–Thom type) and the proposition recovering a cubic (§5) were re-derived by hand: correct.
  - The rational-homology-manifold and monodromy claims in the introduction were checked against the parity of the link V₂(R^{n}): correct.
  - The remark on rational unpolarized recovery (§1) is correct for very general points. Countably many Hecke translates cut the period image in proper analytic subsets unless they preserve it locally, so the infinitesimal variation is transported.
- **Ji–Payne 2612.28902.** The Poincaré polynomials, the tautological parts ∏_{i<g}(1+t^{2i}), and the Euler characteristics 9 and 18 are consistent with the stated groups (program below).
- **Baek–Merkurjev 2612.28954.** Only the logical chain of the section "Main theorem" (main theorem ⇒ retract-rationality corollary, with Voskresenskii's G(F)/R ≅ SK₁ and Colliot-Thélène–Sansuc Prop. 11) was checked: correct. The Chow-group input (theorem of §3, torsion-freeness in dimensions ≤ p−2) was not re-verified.
- **Conflict with our files.** None. The nodal triquadric of ManinGanzSixfold §2 is not a hypersurface in projective space and is untouched by the Torelli statement.

## What is new relative to the sources

- A, A.1: new. The product (U^m) Hilbert-irreducibility step and the LL bookkeeping across orthogonal witnesses go beyond GrothendieckRingNotReduced, which had only square-zero elements and listed every order as open.
- B: arithmetic consequence of Ji–Payne. The explicit cancellation of the two weight-0 classes is not stated there.
- C: immediate corollary of Baek–Merkurjev plus Larsen–Lunts.
- D: classical arguments, assembled to locate precisely the boundary of the repository's K3 constructions.
- E: verification only.

## Enumeration-only data

The program `checks.cpp` (g++ -O2 -std=c++17, under one second) does two things:
- It lists the pairs 3 ≤ n,d ≤ 300 with ⌊n/d⌋ ≥ ⌊(n−1)/2⌋: exactly (3,3), (4,3), (4,4), (6,3). It finds 0 failures of the two inequalities elsewhere.
- It recomputes the Poincaré polynomials, the tautological parts, the Euler characteristics (9, 18) and e_c(A₄), e_c(A₅) as displayed in B.

## Open questions

1. Is the image of x_i in K₀(Stacks_k) = K₀(Var_k)[L^{-1}, (L^n−1)^{-1}] nonzero, that is, is L^a·x_i ≠ 0 for all a? LL cannot decide this, since it kills L.
2. In characteristic p > 0, is K₀(Var_k) reduced? This is GrothendieckRingNotReduced Open 3. A.1 transfers verbatim except for LL, which needs weak factorization.
3. Is isomorphism of quartic surfaces (K3) over Q̄ decidable? By D.1 this is the only open hypersurface case. #11 leaves all surface cases open.
4. Is the class of the coarse space A₄ (or A₅) in K₀(Var_Q) a polynomial in L? Its E-polynomial is (B).
5. For A of square-free index ≥ 3, is a smooth projective model of SL₁(A) stably rational? By C this is equivalent to [X] ≡ 1 mod L.
6. Explicit witnesses of every order over Q. GrothendieckRingNotReduced gives an explicit square-zero element over Q and Q(i). Are there m explicit pairwise orthogonal fibres?
