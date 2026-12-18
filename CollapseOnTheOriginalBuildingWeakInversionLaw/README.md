# Elementary collapse on the original building: the weak-inversion law, isolated fixed points, and local Lefschetz invariants

Status: Informal, for review.

Crossover with M. H. Weissman's manuscript *Cuspidal representations of p-adic groups are compactly induced* (public repository github.com/MartyWeissman/compact-induction-theorem; latest version CI-induction-70, 18 Dec 2026), and in particular with the elementary-collapse material in its earlier versions `Induction-and-collapse` (v0, 12 Dec 2026) and `CI-one-orbit-10`. Those versions prove that the Schneider–Stuhler sheaf of a supercuspidal collapses equivariantly onto an injective sheaf on the barycentric subdivision of the building, and also on the original building when the action has no inversions. They also show that collapse on the original building can fail: for PGL₄(ℚ₃), and in `CI-one-orbit-10` (Thm 14.1) for PGL_{kd} with k, d ≥ 2 and p ∤ d. The present note asks which groups and representations admit collapse on the **original** building X₀. This is the reading of Johnson–Weissman's question [JW, Conj. 1.3] that the manuscript separates from the subdivided one.

## Summary

The obstruction to collapse on X₀ is governed by **isolated fixed points of cell symmetries**. Call a symmetry of a closed facet *elliptic* if its only fixed point in the affine span of the facet is the barycentre. We prove the following.

1. Weissman's alcove-trace obstruction can never be triggered by an element acting on the alcove with an isolated fixed point. For such g we prove the exact identity tr(g | V^N) = tr(g | E^N). For PGL_ℓ with ℓ prime, every candidate element is of this kind, so the obstruction is empty.
2. If every facet symmetry induced by a facet stabilizer is trivial or elliptic (*weak inversions*), Weissman's collapse on X₀ goes through verbatim. The proof is a one-line lemma: the stabilizer of each graded piece of the wall filtration fixes an exterior point of the facet.
3. The weak-inversion property is classified. For an irreducible building it holds exactly in three cases: (i) there are no inversions; (ii) the relative rank is 1; (iii) the local Dynkin diagram is Ã_{ℓ−1} with ℓ prime and the group realizes the full rotation group ℤ/ℓ. Hence every irreducible supercuspidal of GL_ℓ, PGL_ℓ or GL_ℓ(D), with ℓ prime, collapses on X₀. This uses Bushnell–Kutzko and Sécherre–Stevens, and does not depend on the general compact induction theorem.
4. With the counterexamples of `CI-one-orbit-10`, this gives a threshold law for PGL_n. Every supercuspidal collapses on X₀ if and only if n is prime. This is proved for all (n, p) except n = p^a with a ≥ 2, which remains open.
5. Collapse invariants beyond the trace. For any group element h we prove that a signed and an unsigned *local Lefschetz number* over h-stable cells are invariant under equivariant elementary collapse. For elliptic h the signed one is automatically compatible, because it is the Harish-Chandra character. The unsigned one gives a new necessary condition, the *orientation-reversal defect*. Separately, the volume-weighted Euler characteristic is a collapse invariant equal to the formal degree. Weissman's subdivided collapse therefore re-derives the Schneider–Stuhler Euler–Poincaré formula, with the orientation characters dropping out.

## Results

| # | Statement | Status |
|---|---|---|
| A | Isolated-fixed-point rigidity: if g ∈ K = G_C has no fixed point on ∂C, then tr(g \| V^N) = tr(g \| E^N) for every V ≅ c-Ind_K^G E and every N ⊴ K fixing C̄ pointwise. Hence the alcove-trace obstructions (v0 Prop 13.3; `CI-one-orbit-10` Props 14.6–14.7) are vacuous at g. | PROVED |
| A′ | For GL_ℓ / PGL_ℓ, ℓ prime, every g ∈ K that fixes no panel has an isolated fixed point, so the alcove-trace obstruction is empty for every chamber-induced representation. | PROVED |
| B | Weak-inversion collapse: under (WI), the Schneider–Stuhler sheaf (at any level where the inducing space is fixed) collapses G-equivariantly on X₀ onto an injective, equivariantly indecomposable sheaf. | PROVED MODULO Weissman's collapse framework (`CI-one-orbit-10` Prop 12.2 and Thm 13.3; v0 Prop 11.2 and Thm 1.2) and an inducing decomposition (Weissman's Thm 1.1 in general) |
| B′ | Classification: (WI) ⇔ no inversions, or relative rank 1, or local Dynkin diagram Ã_{ℓ−1}, ℓ prime, with Ω_G ≅ ℤ/ℓ acting by rotation | PROVED |
| B″ | Every irreducible supercuspidal of GL_ℓ(F), PGL_ℓ(F) or GL_ℓ(D) (ℓ prime, any p, any F) admits equivariant collapse on X₀ for all large levels | PROVED MODULO Weissman's collapse framework + Bushnell–Kutzko / Sécherre–Stevens (not the general compact induction theorem) |
| C | PGL_n law: "every supercuspidal of PGL_n(F) collapses on X₀ at large level" holds iff n is prime, for all (n, p) with n not of the form p^a, a ≥ 2 | PROVED MODULO B″ and `CI-one-orbit-10` Thm 14.1 (Weissman) |
| C′ | Case n = p^a, a ≥ 2 (e.g. PGL₄ over dyadic fields) | OPEN |
| D | Local Lefschetz invariants: for h ∈ G and a finite set S of h-stable cells closed under h-stable codimension-one incidences, both Σ_{σ∈S}(−1)^{dim σ} tr(h\|F_σ) and Σ_{σ∈S}(−1)^{dim σ} ε_σ(h) tr(h\|F_σ) are invariant under equivariant elementary collapse | PROVED |
| D′ | Orientation-reversal defect: for elliptic h, collapse on X₀ forces δ_h(F) = −Σ_{σ′} 2^{c(σ′)−1} tr(h\|D_{σ′}), the sum over h-stable target cells on which all h-cycles have even length | PROVED (necessary condition) |
| E | Volume-weighted Euler characteristic χ_vol is a collapse and subdivision invariant and equals the formal degree on every standard injective target; with Weissman's subdivided collapse this re-derives Σ_σ (−1)^{dim σ} dim V^{U_σ^{(e)}}/vol(G_σ) = d(V) | PROVED MODULO v0 Thm 1.2(1) (formula itself due to Schneider–Stuhler) |
| F | Boolean local law: a piece constant with coefficient K on a Boolean interval, with a cyclic group Γ acting freely on the toggle set, collapses equivariantly iff tr(s \| K) = 0 for all s acting nontrivially, iff K is induced from the pointwise fixer | PROVED |
| G | Coprime monotonicity: for g of order prime to p normalizing a pro-p chain N_e ⊇ N_{e+1}, the number of g-fixed contributing N_e-orbits is non-decreasing in e (Glauberman's lemma) | PROVED |
| H | Table of types: where (WI) holds, where the alcove-trace obstruction is available, and where neither applies | PROVED (combinatorial) |

## Conventions

These follow Weissman (v0 §10, `CI-one-orbit-10` §11). G = 𝐆(F) is a connected reductive p-adic group. X₀ is its reduced Bruhat–Tits building with the original polysimplicial cell structure. Facet stabilizers G_σ (setwise) are compact open modulo the centre Z.

A sheaf F is a covariant functor on the face poset, with a map F_σ → F_τ for σ ≤ τ. An equivariant structure is a compatible family F_σ → F_{gσ}. A *basic elementary sheaf* is ℂ on a pair D ⋖ τ (codimension one) with the identity restriction. An *elementary sheaf* is a direct sum of basic ones. An *equivariant elementary collapse* is the quotient by an equivariant subsheaf that is elementary after forgetting the action.

I_σ(D) is the constant sheaf D on the closed cell σ̄, extended by zero. A *standard injective target* is a locally finite sum T = ⊕_{σ′∈Gσ₀} I_{σ′}(D_{σ′}) over one orbit of cells. Its compact sections are ⊕ D_{σ′} = c-Ind_{G_{σ₀}}^G D_{σ₀}. These are the targets produced by Weissman's theorem. S^{(e)} denotes the Schneider–Stuhler sheaf, whose stalk at σ is V^{U_σ^{(e)}}. For an alcove C, its stalk is V^{N_e} with N_e = U_C^{(e)}.

For an element g stabilizing a cell σ, write ε_σ(g) = ±1 for the orientation character.

---

## A. Isolated fixed points make the alcove trace rigid

**Theorem A.** Let C be an alcove, K = G_C, and suppose V ≅ c-Ind_K^G E with E finite-dimensional. Let N ⊴ K be a compact open subgroup fixing C̄ pointwise. Let g ∈ K have no fixed point on the boundary ∂C. Then

  tr(g | V^N) = tr(g | E^N).

In particular |tr(g | V^N)| ≤ dim E. If N acts trivially on E, the trace equals tr(g | E).

*Proof.* Write V = ⊕_{xK∈G/K} V_x with V_x = π(x)E, the block over the alcove xC. For h ∈ G, π(h)V_x = V_{hx}, and hxK = xK if and only if h(xC) = xC.

*Step 1: for every h ∈ gN, the only h-stable alcove is C.* Since N fixes C̄ pointwise, h acts on C̄ exactly as g does, and fixes the barycentre c of C. Suppose h(xC) = xC. Then h fixes the barycentre c′ of xC, because an affine automorphism of a simplex fixes its barycentre. The fixed set of an isometry of the CAT(0) space X₀ is convex, so it contains the geodesic [c, c′].

If c′ ≠ c, an initial piece of that geodesic lies in the open alcove C. The open chamber is open in X₀: only finitely many closed chambers meet a small ball around c, and only C̄ contains c. So h, and hence g, fixes a second point of C. The fixed set of the affine map g|_{C̄} is then an affine subspace of positive dimension through an interior point, intersected with C̄. Such a set reaches ∂C, which contradicts the hypothesis. Hence c′ = c, and xC = C, because c lies in a unique open cell.

*Step 2: trace computation.* Let e_N = ∫_N π(n) dn, with total mass 1. Since g normalizes N, tr(g | V^N) = tr(π(g)e_N). The operator π(g)e_N has image in the finite-dimensional space V^N, and V^N lies in finitely many blocks. Its trace is therefore the finite sum Σ_x tr(P_x π(g) e_N P_x), where P_x is the block projection. Now P_x π(g)e_N P_x = ∫_N P_x π(gn) P_x dn, and by Step 1 this vanishes unless x ∈ K. The surviving term is the trace of g e_N on V_1 = E, which is tr(g | E^N). ∎

**What this says about the obstruction.** Weissman's obstruction (v0 Prop 13.3; `CI-one-orbit-10` Prop 14.6) shows that collapse on X₀ forces |tr(g | F_C)| ≤ dim E for every g ∈ K stabilizing no panel. The "two traces" refinement (`CI-one-orbit-10` Prop 14.7) forces tr(g | F_C^P) ∈ {0, tr(g | F_C)}. By Theorem A both conditions hold automatically at every g with an isolated fixed point. So an obstructing element must act on the vertices of C by a permutation that is fixed-point-free (no panel fixed) and has at least two cycles (a boundary fixed point exists).

The fixed points of a simplex symmetry with vertex permutation π are the barycentric vectors that are constant on the cycles of π. So g has a fixed point on ∂C if and only if π has at least two cycles.

**Corollary A′ (prime rank of type A).** Let G = GL_n(F) or PGL_n(F). The type of a vertex shifts by v(det g) mod n, so g ∈ K acts on the n vertices of C by rotation by k = v(det g) mod n. That rotation has gcd(k, n) cycles. Hence g fixes no panel if and only if k ≢ 0, and g has an isolated fixed point if and only if gcd(k, n) = 1. If n = ℓ is prime, every g ∈ K fixing no panel has gcd(k, ℓ) = 1. For every chamber-induced V ≅ c-Ind_K^G E, the alcove-trace obstruction therefore detects nothing, at any level. ∎

This explains why Weissman's counterexamples need n composite (g = Π^k with gcd(k, n) = k ≥ 2 in `CI-one-orbit-10` Thm 14.1). It also shows that nothing of this kind can exist for n prime. Section B shows that in that case collapse actually holds.

---

## B. Weak inversions suffice for collapse on X₀

**Definition (WI).** G acts on X₀ with *weak inversions* if, for every facet σ and every g ∈ G_σ, the affine symmetry of σ̄ induced by g is either the identity or has the barycentre as its only fixed point in aff(σ).

For a simplex with vertex permutation π, the fixed space in aff(σ) has dimension (#cycles of π) − 1. So, on simplices, (WI) says that every induced vertex permutation is trivial or a single cycle.

**Key Lemma B.1.** This is in the setting of Weissman's factorization criterion (`CI-one-orbit-10` Prop 12.2; v0 Prop 11.2). There V = ⊕_{b∈Ω} D_b over one orbit Ω, H_τ is the pointwise stabilizer of τ, and the graded pieces of the separating-wall filtration are indexed by pairs (σ, O) with O = H_σ b and σ = (τ, b) the first cell. Let S(σ, O) = {g : gσ = σ, gO = O}. Then S(σ, O) acts on P = σ̄ through affine symmetries fixing the point b ∈ aff(P) ∖ relint(P). Under (WI), S(σ, O) therefore fixes P pointwise.

*Proof.* Let g ∈ S(σ, O). Then gb ∈ O = H_σ b, so gb = hb for some h ∈ H_σ. The element s = h⁻¹g fixes b, and acts on σ̄ exactly as g does, since h fixes σ̄ pointwise.

Choose an apartment containing σ̄ and b. It contains the convex hull Q = conv(σ̄ ∪ {b}), and s maps Q isometrically onto itself. An isometry between convex subsets of Euclidean spaces is affine. Q spans aff(σ), because b ∈ aff(P) (this is shown in the manuscript, just before (11.2) in v0). So the restriction of s to Q is the affine extension of s|_{σ̄}, and that extension fixes b.

When the height h(τ, b) is positive, b ∉ relint P (manuscript, same place). So the symmetry fixes two distinct points of aff(σ), namely b and the barycentre. Under (WI) it is therefore the identity. ∎

**Theorem B (weak-inversion collapse).** Assume (WI). Let V be smooth irreducible with a decomposition V = ⊕_{y∈Ω} D_y over one G-orbit Ω = Gb, with D_b finite-dimensional, G_b-stable, π(g)D_y = D_{gy}, and N(b) = U_{σ(b)}^{(e)} fixing D_b pointwise. Then the coordinate-projection map S^{(e)} → I = ⊕_σ I_σ(E_σ), with E_σ = ⊕_{σ(y)=σ} D_y, is a G-equivariant collapse on X₀ itself. The target is injective and equivariantly indecomposable, and its compact sections are V.

*Proof.* Weissman's proof of `CI-one-orbit-10` Thm 13.3(2) (equivalently v0 Thm 1.2(2)) uses the absence of inversions at exactly one point: the final step of Prop 12.2 (v0 Prop 11.2) applies the product-of-simplices Lemma 11.5 (v0 Lemma 10.5) to each graded summand (σ, O) under its stabilizer. That lemma needs the stabilizer to fix P pointwise. Lemma B.1 supplies this under (WI). Every other step is unchanged: the subsheaf filtration by height, the identification of the graded pieces on P ∖ ∂_b P, transport over orbits, Lemma 11.2 (v0 Lemma 10.2), injectivity and indecomposability of I. ∎

**Theorem B′ (classification).** Suppose the reduced building is irreducible of rank ≥ 1, and let Ω_G be the image of G in the automorphism group of the local Dynkin diagram. Then (WI) holds if and only if one of the following holds:
 (i) Ω_G = 1, so there are no inversions (for example, simply connected groups, or E₈, F₄, G₂);
 (ii) the relative rank is 1, so the building is a tree;
 (iii) the local Dynkin diagram is Ã_{ℓ−1} with ℓ prime, and Ω_G ≅ ℤ/ℓ acts by rotation.

*Proof.* The vertices of a facet have pairwise distinct types. An element of G_σ therefore acts on σ̄ through the permutation of the type set T(σ) induced by its image ω ∈ Ω_G. A type-preserving element stabilizing σ fixes it pointwise.

(⇐) In case (i) all induced permutations are trivial. In case (ii) the cells are vertices and edges, and the only nontrivial permutation of an edge is the swap, a single cycle. In case (iii) a nontrivial rotation of the ℓ-cycle Ã_{ℓ−1} with ℓ prime is an ℓ-cycle on all nodes. Its only nonempty stable subset of nodes is the whole set, so it can stabilize only alcoves, on which it acts by a single cycle.

(⇒) Every ω ∈ Ω_G is realized by an element of K = G_C. This holds because the type-preserving subgroup acts transitively on alcoves: it contains the image of the simply connected cover, which is strongly transitive. Applying (WI) to σ = C shows that every nontrivial ω is a single cycle on all m = rank + 1 nodes, hence has order exactly m. If m = ab with a, b > 1, then ω^a is nontrivial of order b < m, which is impossible. So m = ℓ is prime, or m = 2, which is rank 1.

If ℓ ≥ 3 and Ω_G ≠ 1, the diagram has an automorphism permuting its ℓ ≥ 3 nodes transitively. Among affine (local) Dynkin diagrams, Ã_n is the only one containing a cycle. Every other one is a tree, and a tree with ≥ 3 vertices has both leaves and non-leaves, so its automorphism group is not transitive. Hence the diagram is Ã_{ℓ−1}. In its dihedral automorphism group the elements acting as ℓ-cycles are the rotations, so Ω_G ≅ ℤ/ℓ. ∎

**Corollary B″.** Let G be GL_ℓ(F), PGL_ℓ(F), or GL_ℓ(D) for a central division algebra D, with ℓ prime. Then for every irreducible supercuspidal V and every large level e, the Schneider–Stuhler sheaf of V collapses G-equivariantly **on the original building** onto an injective, equivariantly indecomposable sheaf.

*Proof.* Case (iii) of B′ applies. For GL_m(D) the local diagram is Ã_{m−1}, and Ω = ℤ/m via the valuation of the reduced norm. That map is surjective because a uniformizer of D has reduced norm of valuation 1.

The inducing decomposition comes from Bushnell–Kutzko for GL_n and Sécherre–Stevens for GL_m(D): V ≅ c-Ind_J^G Λ, with J = E^× J⁰ contained in the normalizer of a hereditary order. That normalizer is G_b for the corresponding point b. Put D_b = Ind_J^{G_b} Λ.

For e large, U_{σ(b)}^{(e)} fixes D_b by smoothness, because D_b is finite-dimensional. This uses [SS, Cor. I.2.9]. Theorem B then applies. ∎

This does **not** use the general compact induction theorem of the manuscript. It uses only the collapse section of the manuscript together with the classical exhaustion theorems.

---

## C. The threshold law for PGL_n

**Theorem C.** Let P(n, p) be the statement: "for every irreducible supercuspidal V of PGL_n(F) (F of residue characteristic p), the Schneider–Stuhler sheaf of V admits, at all sufficiently large levels, an equivariant collapse on X₀ onto an injective sheaf."
- If n is prime, P(n, p) holds for every p (Corollary B″).
- If n is composite and not a power of p, P(n, p) fails. Indeed, n then has a factorization n = kd with k, d ≥ 2 and p ∤ d. If n = p^a m with m > 1 and a ≥ 1, take d = m; if p ∤ n, take any factorization. Weissman (`CI-one-orbit-10` Thm 14.1) gives a simple supercuspidal of depth 1/n with no such collapse at any level e ≥ 1.
- If n = p^a with a ≥ 2, the question is **open** (C′).

So for PGL_n, collapse on the original building is controlled by primality of n, up to the p-power exception. For p odd the first failure is PGL₄. For p = 2 the first unconditional failure is PGL₆, while PGL₄ is open.

**Why the method stops at n = p^a.** Write g = Π^{n/d} for the rotation element of order d. Every element of the coset gN_e has order divisible by d, because its image in ℤ/n has order d. When p | d, the eigenvalues of g on g-stable orbit lines can be nontrivial p-th roots of unity, and the counting argument of `CI-one-orbit-10` Lemma 14.9 can cancel. For n = p^a every admissible d is a power of p.

There is a further structural point when q = 2 and n = 4. There dim E = (q−1)^{n−1} = 1, so the bound |tr| ≤ 1 is very strong, but the stable lines carry signs ±1. The orientation-reversal defect of §D is the natural next invariant to try.

**Lemma G (coprime monotonicity).** Let N_e ⊇ N_{e+1} be compact open pro-p subgroups with N_{e+1} normal in N_e, both normalized by g, with ord(g) prime to p. Let V = c-Ind_J^G χ, with the eigenvalue of g on every g-stable contributing orbit line equal to a fixed root of unity λ (as in `CI-one-orbit-10` Lemma 14.9). Then tr(g | V^{N_e}) = λ c_e, where c_e is the number of g-stable contributing N_e-orbits on G/J, and c_e ≤ c_{e+1}.

*Proof.* A contributing N_e-orbit O splits into N_{e+1}-orbits, all of which are contributing, because their stabilizers are smaller. N_e permutes these suborbits transitively through a finite p-group quotient, and g acts compatibly. By Glauberman's lemma (coprime action on a transitive set of a group of coprime order, one of the two solvable), a g-stable O contains a g-stable suborbit. ∎

This is a complement to the explicit level-by-level bounds of `CI-one-orbit-10` Lemmas 14.9–14.11: once the obstruction fires at some level, it fires at every higher level.

---

## D. Local Lefschetz invariants of equivariant collapse

**Theorem D.** Let F have finite-dimensional stalks, and let h ∈ G. Let S be a finite set of h-stable cells that is closed under h-stable codimension-one incidences: if D ⋖ τ are both h-stable and one of them lies in S, so does the other. Put

  L_h(F; S) = Σ_{σ∈S} (−1)^{dim σ} tr(h | F_σ),  Λ_h(F; S) = Σ_{σ∈S} (−1)^{dim σ} ε_σ(h) tr(h | F_σ).

Both are invariant under equivariant elementary collapse.

*Proof.* Let J be an equivariant elementary subsheaf. Choose a non-equivariant decomposition of J into basic pairs. At a cell τ, let A_τ = Σ_{D⋖τ} im(J_D → J_τ). This is intrinsic. It is the direct sum over facets D of the components A_τ^D coming from pairs (D, τ), because pairs of type (D, τ) vanish at every coface of τ.

The restriction map J_τ/A_τ → ⊕_{U⋗τ} J_U is injective, with image ⊕_U A_U^τ. Both maps are h-equivariant, and h permutes the summands according to its action on cells. A block-permutation matrix contributes trace only through its fixed blocks, so

  tr(h | J_τ) = Σ_{D⋖τ, hD=D} tr(h | A_τ^D) + Σ_{U⋗τ, hU=U} tr(h | A_U^τ).

Sum (−1)^{dim τ} tr(h | J_τ) over τ ∈ S. Each h-stable pair D ⋖ τ lies entirely in S or entirely outside it. Such a pair contributes tr(h | A_τ^D) with the signs (−1)^{dim τ} and (−1)^{dim D}, which cancel. So L_h(J; S) = 0.

For Λ_h, note that h fixes the inward normal from D into τ, so ε_τ(h) = ε_D(h), and the same cancellation applies. Additivity of trace on 0 → J → F → F/J → 0 finishes the proof. ∎

Weissman's Lemma 13.1 (v0) is the special case S = {C}, for g stabilizing the alcove C and fixing no panel: C is maximal and no h-stable facet exists.

**Elliptic elements.** Suppose Fix(h) is compact. A cell stable under h has its barycentre fixed, so the set X^h of h-stable cells is finite and closed, and Theorem D applies with S = X^h. Write L_h(F) and Λ_h(F) for the resulting numbers. Let T = ⊕_{σ′∈Gσ₀} I_{σ′}(D_{σ′}) be a standard injective target. Then T_τ = ⊕_{σ′≥τ} D_{σ′}, and therefore:

- Λ_h(T) = Σ_{σ′∈X^h∩Gσ₀} tr(h | D_{σ′}). The inner sum Σ_{τ≤σ′, hτ=τ} (−1)^{dim τ} ε_τ(h) is the cellular Lefschetz number of h on the contractible cell σ̄′, which is 1. For regular elliptic h, this is the Frobenius formula for the character of c-Ind_{G_{σ₀}}^G D_{σ₀}. For the Schneider–Stuhler sheaf, the Schneider–Stuhler character formula gives Λ_h(S^{(e)}) = Θ_V(h). **The signed invariant therefore never obstructs.**
- L_h(T) = Σ_{σ′} e_h(σ′) tr(h | D_{σ′}), where e_h(σ′) = Σ_{τ≤σ′, hτ=τ} (−1)^{dim τ}. For a simplex on which h has cycles of lengths l₁, …, l_c, the h-stable faces are the nonempty unions of cycles. This gives e_h(σ′) = 1 − Π_i (1 + (−1)^{l_i}), which equals 1 if some cycle has odd length and 1 − 2^c if all cycles have even length.

**Corollary D′ (orientation-reversal defect).** Let δ_h(F) = Σ_{σ∈X^h, ε_σ(h)=−1} (−1)^{dim σ} tr(h | F_σ) = (L_h − Λ_h)(F)/2. If F collapses equivariantly on X₀ onto T, then for every elliptic h,

  δ_h(F) = − Σ_{σ′ ∈ X^h ∩ Gσ₀, all h-cycles on σ′ even} 2^{c(σ′)−1} tr(h | D_{σ′}).

So the obstruction to collapse on X₀ is carried by stable cells whose orientation is reversed. This is invisible to characters and is the natural successor to the alcove trace in the open cases (C′ and the gap types in §H).

---

## E. The Euler characteristic is the formal degree

For a G-sheaf F with finite-dimensional stalks, define χ_vol(F) = Σ_{σ∈G∖X₀} (−1)^{dim σ} dim F_σ / vol(G_σ/Z).

**Theorem E.**
1. χ_vol is invariant under equivariant elementary collapse. An orbit of basic pairs (D, τ) with pair stabilizer S contributes [G_D : S]·c / vol(G_D) = c / vol(S) at D and the same amount with the opposite sign at τ.
2. χ_vol(sd F) = χ_vol(F). Group chains by their largest cell σ. The chains ending at σ contribute (1/vol G_σ) Σ_{chains in ∂σ̄, including ∅} (−1)^{length}, and this sum equals (−1)^{dim σ} because χ(∂σ̄) = 1 + (−1)^{dim σ − 1}.
3. For a standard injective target, χ_vol(T) = dim D_{σ₀}/vol(G_{σ₀}/Z) · Σ_{τ≤σ₀} (−1)^{dim τ} = d(V), the formal degree of V = c-Ind_{G_{σ₀}}^G D_{σ₀}. This follows from the mass formula over pairs τ ≤ σ′ and χ(σ̄₀) = 1.

*Consequence.* Weissman's collapse on the barycentric subdivision (v0 Thm 1.2(1)) gives, at every level where the inducing space is fixed,

  Σ_{σ∈G∖X₀} (−1)^{dim σ} dim V^{U_σ^{(e)}} / vol(G_σ/Z) = d(V).

This is Schneider–Stuhler's Euler–Poincaré formula for the formal degree [SS]. The collapse proof shows directly why the orientation characters ε_σ drop out: twisting a coefficient space by a character does not change its dimension. Since the identity holds for every supercuspidal, χ_vol can **never** obstruct collapse on X₀. This complements Theorem D, where the signed Lefschetz number likewise never obstructs and only the unsigned one can.

---

## F. The Boolean local law

In the wall filtration, a graded piece on a simplex P is constant with coefficient space K on the faces N ∪ T, T ⊆ Pos. Here N is the set of vertices at which b has non-positive barycentric coordinate, and Pos is the complementary set. Lemma B.1 shows that the piece stabilizer S fixes b, so it preserves N and Pos. Let S₀ ⊴ S be the pointwise fixer of P and Γ = S/S₀.

**Proposition F.** Suppose Γ is cyclic and acts freely on Pos ≠ ∅. This is automatic in type A, where face symmetries are type rotations. Then the following are equivalent:
 (a) the piece collapses S-equivariantly to zero on the original face poset;
 (b) tr(s | K) = 0 for every s ∈ S ∖ S₀;
 (c) K ≅ Ind_{S₀}^S W for some S₀-representation W.

*Proof.* (c ⇒ a) Write K = ⊕_{γ∈S/S₀} γW. Pick i ∈ Pos. The summand γW collapses by toggling the vertex γi, using pairs in decreasing dimension (as in v0 Lemma 10.5). This is S₀-equivariant because S₀ fixes every vertex. The choices transport over S/S₀, and the summands are independent.

(a ⇒ b) Apply Theorem D with S = {top cell N ∪ Pos}. The top cell is maximal in the support. An element s ∉ S₀ fixes no facet in the support, because the support facets are obtained by deleting one vertex of Pos and s has no fixed point there. So tr(s | K) is invariant, and its final value is 0.

(b ⇒ c) Character vanishing off S₀ means K ⊗ λ ≅ K for every character λ of the cyclic group S/S₀. Decompose K into twist-orbits of irreducibles. By Clifford theory with cyclic quotient, an irreducible whose twist-stabilizer is Λ is induced from S₁ = ker Λ ⊇ S₀. The orbit sum is then Ind_{S₁}^S(W₁ ⊗ ℂ[S₁/S₀]) = Ind_{S₀}^S Res W₁. The multiplicities are constant along twist-orbits, so K is a sum of such orbit sums. ∎

**Corollary F′ (sufficient criterion for any supercuspidal of PGL_n).** Suppose that for every nonzero graded piece (σ, O) of the wall filtration of S^{(e)} → I, every s ∈ S(σ, O) acting nontrivially on σ̄ has tr(s | K_{σ,O}) = 0. Then the collapse exists on X₀. For n prime the hypothesis is empty (Lemma B.1 and B′).

---

## H. Table of types (absolutely simple adjoint, split)

Two properties are compared. The first is (WI) ⇒ collapse on X₀ for all supercuspidals (Theorem B). The second is whether the alcove-trace obstruction is *available*, meaning Ω_G contains a fixed-point-free element with at least two cycles on the nodes, which Theorem A shows is necessary for that obstruction.

| Type (adjoint) | Ω action on local diagram | (WI) | alcove-trace obstruction available | known |
|---|---|---|---|---|
| A_{n−1}, n prime | ℤ/n rotation, single n-cycles | yes | no | collapse on X₀ for all supercuspidals (B″) |
| A_{n−1}, n composite | rotation by d (d \| n, 1 < d < n) has d cycles of length n/d | no | yes | fails for some simple supercuspidal if n ≠ p^a (`CI-one-orbit-10`); open if n = p^a |
| B_n (n ≥ 2) | swaps nodes 0, 1 | no | no (fixes nodes) | open |
| C_n, n odd ≥ 3 | reversal, fixed-point-free | no | yes | open; conjectured to fail for p odd |
| C_n, n even | reversal fixes node n/2 | no | no | open |
| D_n, n odd ≥ 5 | ℤ/4, generator fixed-point-free | no | yes | open; conjectured to fail for p odd |
| D_n, n even | (ℤ/2)², each element fixes node n/2 | no | no | open |
| E₆ | ℤ/3, fixes the central node | no | no | open |
| E₇ | ℤ/2, fixes nodes | no | no | open |
| E₈, F₄, G₂, any simply connected | trivial | yes (no inversions) | no | collapse (Weissman) |
| relative rank 1 (trees) | at most a swap | yes | — | collapse on X₀ (B) |

Simply connected groups and SL_n (n arbitrary) have no inversions, so collapse holds on X₀ by Weissman's own Thm 1.2(2). The new cases are the prime-rank adjoint and inner-form type A groups.

---

## Open questions

1. **(C′) PGL_{p^a}.** Does every supercuspidal of PGL₄(F) with F dyadic collapse on X₀? The simple supercuspidals over ℚ₂ have dim E = 1. Compute the orientation-reversal defect δ_h (Corollary D′) for elliptic h ∈ Π²I.
2. **Isolated-fixed-point conjecture.** For every G failing (WI), is there a supercuspidal whose Schneider–Stuhler sheaf admits no equivariant collapse on X₀ at large level? The table's "available" rows (C_n and D_n with n odd) are the first test. The candidates are epipelagic and simple supercuspidals in the sense of Gross–Reeder and Reeder–Yu, with p odd, using the order-2 or order-4 rotation element. The rows with "no" (B_n, C_{2k}, D_{2k}, E₆, E₇) need a new invariant, and D′ is the candidate.
3. **Converse of Proposition F globally.** Is collapse on X₀ equivalent to the piecewise trace criterion of Corollary F′? In other words, can a global collapse always be reorganized along Weissman's wall filtration?
4. **Level dependence.** If collapse on X₀ exists at level e, does it exist at every level e′ ≥ e? Lemma G proves the analogous monotonicity for the trace obstruction when the order is prime to p.
5. **Discrete Morse form.** With whole coefficient spaces, an equivariant collapse is an equivariant acyclic matching in the sense of Forman and Freij. Is the minimal number of critical cell orbits, over all equivariant matchings on X₀, a new invariant of supercuspidals? It equals one orbit exactly when collapse on X₀ exists.

## Credits

- M. H. Weissman, *Cuspidal representations of p-adic groups are compactly induced*, manuscript, github.com/MartyWeissman/compact-induction-theorem: versions CI-induction-70 (latest), CI-one-orbit-10 (§§11–14: elementary collapse, factorization criterion Prop 12.2, Thm 13.3, the alcove-trace obstruction and Thm 14.1 for PGL_{kd}) and Induction-and-collapse v0 (§§10–13, the PGL₄(ℚ₃) example). The compact induction theorem is a claimed result of that manuscript. Nothing here depends on it except where Theorem B takes its inducing decomposition from it (outside type A).
- S. Johnson and M. H. Weissman, *Types and collapse for cuspidal representations of groups acting on trees*, arXiv:2607.27590 (Conjecture 1.3).
- P. Schneider and U. Stuhler, *Representation theory and sheaves on the Bruhat–Tits building*, Publ. Math. IHÉS 85 (1997): the sheaves S^{(e)}, Euler–Poincaré and character formulas.
- C. J. Bushnell and P. C. Kutzko, *The admissible dual of GL(N) via compact open subgroups* (1993); V. Sécherre and S. Stevens, *Représentations lisses de GL_m(D) IV: représentations supercuspidales* (2008): exhaustion by types.
- K. Adiprasito and B. Benedetti, barycentric subdivisions of convex complexes are collapsible (2020), as used in the manuscript.
- G. Glauberman, fixed points in groups with operator groups (1964): Glauberman's lemma.
- B. Gross and M. Reeder (2010) and M. Reeder and J.-K. Yu (2014): simple and epipelagic supercuspidals, for the conjectural rows of the table.
- R. Forman (discrete Morse theory) and R. Freij (equivariant discrete Morse theory, 2009).
- J. Tits, *Reductive groups over local fields* (1979): local Dynkin diagrams; V. Kac: Ã_n is the only affine diagram with a cycle.
