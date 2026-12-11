# Proofs

## Conventions and recalled results

Truncation levels follow the standard convention: τ≤−1 is inhabitedness, τ≤0 is π₀, τ≤1 is the fundamental groupoid, τ≤n is the n-type. A map of spaces is an *n-equivalence* if it is a bijection on π₀ and an isomorphism on π_k for 1 ≤ k ≤ n at all base points. A reduction f is *pointwise fidelity-n* if τ≤n S(x) ≃ τ≤n T(f x) for every x, by some equivalence. It is *induced fidelity-n* if a given map S(x) → T(f x) is an n-equivalence, or for n = −1 if it preserves inhabitedness in both directions.

Wagoner's complexes SSE(R) (survey arXiv 2006.01051, Def. 8.1.1) have square matrices over R as vertices (nondegenerate ones for R = {0,1}, ℤ₊), edges (R, S) for A = RS, B = SR, and triangles for R₁R₂ = R₃, R₂S₃ = S₁, S₃R₁ = S₂. SE(R) is defined the same way with shift equivalences as edges (survey Ap. 8.7.3). Recalled results (not reopened):
- (Wa1) π₁(SSE({0,1}), A) ≅ Aut(σ_A). π₁(SSE(ℤ₊), A) ≅ Aut(σ_A)/Simp(A). π₁(SSE(ℤ), A) ≅ Aut(G_A, Â). Under these identifications the inclusion maps are the quotient map followed by the dimension representation ρ_A: Aut(σ_A)/Simp(A) → Aut(G_A, Â) (survey Thm 8.2.2 and the diagram after it).
- (Wa2) π_k(SSE({0,1}), A) = 0 for k ≥ 2. For a principal ideal domain R, SSE(R) → SE(R) is a homotopy equivalence and π_k = 0 for k ≥ 2 (Wagoner, as stated in the survey §8.2).
- (Ep) Epperlein, arXiv 1911.06236. Thm 4.6: every conjugacy of vertex shifts is a composite of elementary conjugacies. Thm 5.6: the nerve of the groupoid of vertex shifts with respect to elementary conjugacies is isomorphic to SSE({0,1}). Thm 3.4 with Thm 3.7: the fundamental groupoid of that nerve is the conjugacy groupoid.
- (KR) Kim–Roush (1999): there are primitive A, B that are SE-ℤ₊, hence SSE-ℤ, but not SSE-ℤ₊. The sgc_m cocycles and the Cocycle Lemma are recalled from the survey §8.4, Lemma 8.4.1. SE-ℤ is decidable (Kim–Roush, survey Thm 2.4.16(2)). SE-ℤ ⇒ SSE-ℤ (Williams). For primitive matrices, SE-ℤ₊ ⇔ SSE-ℤ (survey Prop. 2.1.4, as cited in its Remark 1.11.28).
- (BS) Boyle–Schmieding, arXiv 1501.04695, (1.4): for a ring R, the SSE-R classes inside the SE-R class of A are in bijection with NK₁(R)/E(A, R), and E(A, R) is trivial for nilpotent A.

## B1. Index shift

**Proposition B1.** Let F: Z → Z′ be a map of CW complexes, and V ⊆ Z⁰ a set of vertices meeting every component. For u, v ∈ V let P(u, v) denote the space of paths from u to v. Then:
(a) P(u, v) ≠ ∅ ⇔ P′(Fu, Fv) ≠ ∅ for all u, v iff π₀F is injective.
(b) The induced maps P(u, v) → P′(Fu, Fv) are bijections on π₀ for all u, v iff π₀F is injective and π₁F is an isomorphism at every base point.
(c) For n ≥ 0, they are n-equivalences for all u, v iff π₀F is injective and π_kF is an isomorphism for 1 ≤ k ≤ n+1.

*Proof.* (a) The direction ⇒ always holds. The direction ⇐ is π₀-injectivity on V, which is π₀-injectivity since V meets every component. (b) If P(u, v) ≠ ∅, choose p ∈ P(u, v). Concatenation gives a homotopy equivalence Ω_u Z → P(u, v), compatible with F. So π₀P(u, v) is a π₁(Z, u)-torsor, and the induced map is the F-equivariant map of torsors along π₁F. An equivariant map of torsors is bijective iff the group map is bijective. Taking u = v shows necessity. (c) In addition, π_k(P(u, v), p) ≅ π_{k+1}(Z, u), naturally in F. ∎

So the induced fidelity of the "path space" problem is the connectivity of the map of complexes shifted down by one, together with π₀-injectivity.

## B2. Pointwise collapse

**Theorem B2.** Let I be the set of pairs (A, B) of primitive {0,1}-matrices with λ_A, λ_B > 1. For R ∈ {{0,1}, ℤ} and (A, B) ∈ I, the space P_R(A, B) of paths in SSE(R) is homotopy-discrete and is either empty or countably infinite. Hence:
(i) every pointwise tier-n invariant of P_R on I, for any n ≤ ∞, is a function of whether P_R(A, B) ≠ ∅;
(ii) a computable map g: I → I is a pointwise fidelity-∞ reduction from P_{{0,1}} (or P_ℤ) to P_{{0,1}} (or P_ℤ) iff it preserves inhabitedness;
(iii) the identity on I, from P_{{0,1}} (conjugacy) to P_ℤ (SSE-ℤ, equivalently SE-ℤ₊ for primitive matrices), is pointwise fidelity ∞ on exactly the pairs where SE-ℤ₊ ⇒ SSE-ℤ₊ holds.

*Proof.* By (Wa2) the components are aspherical. So, when nonempty, P_R(A, B) ≃ Ω_A SSE(R) ≃ π₁(SSE(R), A), a discrete set. Countability: the complexes have countably many cells. Infinitude: in Aut(σ_A) the shift σ_A has infinite order, since X_A is infinite when λ_A > 1. Its image Â in Aut(G_A, Â) has infinite order, since Â^k = id on G_A would force all nonzero eigenvalues of A to be roots of unity, contradicting λ_A > 1. So every nonempty P_R(A, B) is homotopy equivalent to a countably infinite discrete set, and every τ≤n of it is the same. (i), (ii) and (iii) follow. For (iii), SSE over {0,1} between {0,1}-matrices is SSE-ℤ₊ by B3(b) below, and primitive SSE-ℤ is SE-ℤ₊ by (KR). ∎

*Remark.* For R = ℤ₊ the same holds at τ≤0: π₀P is an Aut(σ_A)/Simp(A)-torsor, and this group is infinite because it maps onto a group containing Â. Asphericity of SSE(ℤ₊) is not known to us, so B2 is stated only for {0,1} and ℤ.

So the *pointwise* hierarchy cannot distinguish Kim–Roush's phenomenon from a mere failure of inhabitedness. Only the induced version carries information.

## B3. Induced fidelity of the known bridges

**(a) Conjugacy ↔ SSE({0,1}).** By (Ep), the fundamental groupoid of SSE({0,1}) is the groupoid of vertex shifts and conjugacies, via edge paths ↦ composite elementary conjugacies. Both sides are 1-types: the conjugacy sets are discrete, and SSE({0,1}) is aspherical by (Wa2). So the induced map of solution spaces (path space → set of conjugacies) is an equivalence for every pair: induced fidelity ∞.

**(b) SSE({0,1}) → SSE(ℤ₊): exactly −1.**
*π₀-injective.* Let A, B be nondegenerate {0,1}-matrices in one SSE(ℤ₊) component. Their edge shifts are conjugate (Williams). For a {0,1}-matrix the edge shift is conjugate to the vertex shift, because an edge is determined by its endpoints. So the vertex shifts are conjugate, and by (Ep, Thm 4.6) the conjugacy is a composite of elementary conjugacies. By (Ep, Thm 5.6) this is an edge path in SSE({0,1}).
*π₀-surjective* onto the components of SSE(ℤ₊). A nondegenerate ℤ₊-matrix A with graph G satisfies A = RS, where R (vertices × edges) records initial vertices and S (edges × vertices) records terminal vertices. Then SR is the {0,1} edge matrix, and R, S are nondegenerate.
*π₁.* By (Wa1) the map is Aut(σ_A) → Aut(σ_A)/Simp(A), with kernel Simp(A). This kernel is nontrivial for the {0,1} presentation A = [[1,1],[1,1]] of the full 2-shift. The swap of the two loops of the one-vertex graph (2) is a graph automorphism fixing the vertex, so it is a simple automorphism. It is the flip x ↦ x̄, which is not the identity.
By B1, the induced path-space map preserves inhabitedness and is not injective on π₀ at (A, A). Its induced fidelity is exactly −1.

**(c) SSE(ℤ₊) → SSE(ℤ).** π₀ is not injective on primitive matrices (KR), so by B1(a) this is not fidelity −1. At the pairs (A, A), which are always inhabited, the induced map on π₀ of path spaces is ρ_A. For primitive A the positive cone G_A⁺ is nonzero and every ρ_A(φ) preserves it. The automorphism −id of (G_A, Â) does not preserve it. So ρ_A is not surjective, and the map is not fidelity 0 even on yes-instances. (Its kernel is Inert(σ_A)/Simp(A).)

**(d) SSE(ℤ) → SE(ℤ).** This is a homotopy equivalence (Wa2, R = ℤ a PID), so it induces equivalences of all path spaces: fidelity ∞.

**(e) SSE(R) → SE(R) for a ring R.** Components of SSE(R) are the SSE-R classes and components of SE(R) are the SE-R classes (SE-R is an equivalence relation). By B1(a), induced fidelity −1 ⇔ SE-R ⇒ SSE-R for all A ⇔ NK₁(R)/E(A, R) = 0 for all A, by (BS). Since E(A, R) = 0 for nilpotent A (BS), this holds iff NK₁(R) = 0. ∎

## B4. The complete obstruction as relative H₁

Fix a primitive ℤ₊-matrix A. Let X = SSE(ℤ)_A be its component, and Y = X ∩ SSE(ℤ₊) the subcomplex with nonnegative nondegenerate vertices and edges (R, S) with R, S nonnegative. A path in SSE(ℤ₊) between vertices of Y stays in X, hence in Y. Then π₀Y is the set of SSE-ℤ₊ classes of nondegenerate nonnegative matrices that are SSE-ℤ to A. Among primitive matrices, these are the SSE-ℤ₊ classes inside the SE-ℤ₊ class of A (KR).

**Theorem B4.** (a) In the exact sequence H₁(X) → H₁(X, Y) →∂ H₀(Y) → H₀(X) = ℤ, the kernel of H₀(Y) → ℤ is the augmentation subgroup of the free abelian group ℤ[π₀Y], and it is isomorphic to H₁(X, Y)/im H₁(X). For B ∈ Y⁰ and any edge path γ in X from B to A, ∂[γ] = [A] − [B]. Hence B SSE-ℤ₊ A iff [γ] ∈ im H₁(X).
(b) Let G be an abelian group. Call a 1-cocycle c on X (a function on oriented edges, odd under reversal, with c₁ + c₂ = c₃ on each triangle) *admissible* if c vanishes on the edges of Y and on every loop of X. For admissible c, f_c(v) := c(any edge path from A to v) is well defined and constant on the components of Y. Conversely, every function on π₀Y with f(A) = 0 is f_c for an admissible c, namely c = δf̃ with f̃ any extension of f to X⁰.
(c) If c vanishes on Y-edges but not necessarily on loops, then f_c is well defined with values in G/c(π₁(X, A)).

*Proof.* (a) H₀(Y) is free on π₀Y, and H₀(X) = ℤ because X is connected. The map is the augmentation. ∂ sends a relative 1-cycle to its boundary. Exactness at H₁(X, Y) gives the isomorphism. [A] − [B] = 0 in H₀(Y) iff A and B lie in one component of Y.
(b) Two edge paths from A to v differ by a loop, on which c vanishes, so f_c is well defined. Along a Y-edge c vanishes, so f_c is constant on Y-components. For the converse, δf̃ is a cocycle, vanishes on loops (it is exact), and vanishes on Y-edges (f is constant on Y-components). Its integral from A is f̃ − f̃(A) = f on Y⁰.
(c) Paths from A to v form a torsor under loops at A, and c is additive. Loops at other base points are conjugate to loops at A by paths, and conjugation does not change c. ∎

**The Kim–Roush counterexample in this form.** sgc₂ is a ℤ/2-valued cocycle on all of SSE(ℤ) (Cocycle Lemma, survey Lemma 8.4.1). It vanishes on edges of SSE(ℤ₊) between matrices with tr(M) = tr(M²) = 0 (survey §8.4). Every vertex of X has the same nonzero spectrum as A, so the same traces of powers. If tr(A) = tr(A²) = 0, sgc₂ vanishes on every Y-edge. Kim–Roush exhibit A with this property, sgc₂ vanishing on π₁(SSE(ℤ), A), and a path γ from A to a primitive B with sgc₂(γ) ≠ 0 (survey §8.4, items (1)–(3)). In the language of B4, sgc₂ is admissible on X, and f_{sgc₂} is a ℤ/2-valued SSE-ℤ₊ invariant on the SE class with f(A) = 0 ≠ f(B). Their argument manufactures a tier-0 invariant by integrating a tier-1 cocycle given by a polynomial in the edge data.

## B5. Finite coefficients see finitely much

**Proposition B5.** If c is admissible with values in a finite group G, then f_c separates at most |G| components of Y. If c₁, …, c_k are admissible with values in G₁, …, G_k, together they separate at most ∏|G_i|. The Kim–Roush cocycles sgc_m and Wagoner's Φ_{2m} are defined with the needed vanishing only when tr(A^j) = 0 for all j ≤ m (resp. ≤ 2m). For primitive A with λ_A > 1, A^j is positive for large j, so tr(A^j) > 0. Hence only finitely many m qualify, and the whole family separates finitely many SSE-ℤ₊ classes in the SE class of A.

*Proof.* f_c takes at most |G| values. Products are immediate. The trace condition is from the survey §§8.4–8.5. ∎

The finiteness conclusion is stated in the survey §8.6. B4–B5 locate it: a negative answer to Problem 8.6.2 (infinitely many classes) requires admissible cocycles with infinite image, for example ℤ-valued ones.

## B6. Decidability as computability of a separating cocycle

**Theorem B6.** The following are equivalent.
(i) SSE-ℤ₊ is decidable on pairs of nondegenerate ℤ₊-matrices.
(ii) There is an algorithm that, given a nondegenerate ℤ₊-matrix A and an edge e of SSE(ℤ)_A, outputs c_A(e) ∈ ℤ, where each c_A is admissible (for X = SSE(ℤ)_A, Y = X ∩ SSE(ℤ₊)) and f_{c_A} is injective on π₀Y.

*Proof.* (ii) ⇒ (i). Given A, B, decide SE-ℤ (KR). If A and B are not SE-ℤ, they are not SSE-ℤ₊. Otherwise they are SSE-ℤ (Williams), so an enumeration of chains of elementary SSEs over ℤ from A to B terminates with a path γ. Then B SSE-ℤ₊ A iff c_A(γ) = 0, by injectivity of f_{c_A}.
(i) ⇒ (ii). For v ∈ X⁰, set f(v) = the least code of a matrix that is SSE-ℤ₊ to v if v is nonnegative and nondegenerate, and f(v) = 0 otherwise. This is computable by (i): search codes in order and decide. Put c_A(e) = f(target e) − f(source e). It is a coboundary, hence vanishes on loops. It vanishes on Y-edges, whose endpoints are SSE-ℤ₊. Its integral f − f(A) is injective on π₀Y. ∎

B6 is a reformulation. Its content is that the *form* of a decision procedure is forced: a complete, computable, abelian relative 1-cocycle. Kim–Roush supply polynomial cocycles of finite order. B5 shows those can never suffice for an infinite refinement.

## Summary of the tier analysis
- Tier 0 of SSE(ℤ) (= SE) does not decide SSE-ℤ₊ (KR).
- Abelian tier 1 of the pair (SSE(ℤ), SSE(ℤ₊)), i.e. H₁(X, Y)/im H₁(X), is a complete invariant (B4). No tier ≥ 2 and no non-abelian datum is needed.
- Pointwise, every tier collapses to inhabitedness (B2). Induced fidelity of the bridges is Wagoner connectivity shifted by one (B1, B3).
- The open problem is effectivity (B6; and the companion package on size moduli), not tier.
