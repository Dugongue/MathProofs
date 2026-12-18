# Effective compact induction: depth arithmetic, finite algorithms and an intertwining sandwich

Status: **Informal, for review.**

## Summary

M. H. Weissman's manuscript *Cuspidal representations of p-adic groups are compactly induced* (public repository github.com/MartyWeissman/compact-induction-theorem, version CI-induction-70, December 2026) claims that every irreducible cuspidal k-representation π of G = **G**(F), for any field k with char k ≠ p, is cInd from the full stabilizer G_x of a point x of the reduced building, W ⊂ V^{G_{x,r+}}. The pair (x, W) comes from a recursion of equivariant consistent systems of idempotents at depths r = s_0 > s_1 > … > s_m. That theorem is a **claimed result** and is not ours. Everything below that uses it is labelled "PROVED MODULO Weissman".

This note makes the recursion effective. We prove the following.

1. Every depth in the recursion is rational with explicitly bounded denominator.
2. The canonical point x lies in one finite set P, which depends only on G and not on π or its depth.
3. This gives an explicit upper bound on the number of cuspidal representations of bounded depth, valid for every coefficient field of characteristic ≠ p.
4. The recursion is an algorithm over **any** computable field of characteristic ≠ p. It uses only linear algebra: no factorization and no irreducibility tests.
5. Isomorphism of cuspidal representations reduces to a single solvability test of a linear system. Module isomorphism in general would need an Edmonds-type test.

We also give a self-contained sufficient condition (U_r) for cInd W to be irreducible and isomorphism-rigid. It sits in a sandwich with Weissman's necessary condition (12.1): (U_r) ⟹ (P_r). The m = 0 stratum of the recursion lies entirely inside (U_r). On the negative side, uniform irreducibility testing is undecidable over some computable coefficient fields, and m = 1 = dim X is attained.

## Results

| # | Statement | Status |
|---|---|---|
| A | Depth arithmetic: s_j ∈ (1/(e_G L_G^{j+1}))ℤ, and x ∈ o + (1/(e_G L_G^{n+2}))X_*(S_ad) | PROVED MODULO Weissman (Lemma 6.5, Prop. 10.3, §12) |
| B | One finite set P ⊂ C of canonical points for all π and all depths. Count of Λ-trivial cuspidals of depth ≤ R is ≤ Σ_{x∈P} [G_x : Λ G_{x,R+}] | PROVED MODULO Weissman |
| C | Effective recursion: from a finite level-R datum, compute (s_j), x and W over any computable field with char ≠ p, by linear algebra only. O((dim U)^3) field operations for fixed (G, R) | PROVED MODULO Weissman |
| D | Isomorphism of irreducible cuspidals from level data reduces to finitely many tests "Hom_{G_x}(ᵞW, W′) ≠ 0", each a linear system | PROVED MODULO Weissman |
| E | Intertwining sandwich: (U_r) ⟹ cInd W irreducible supercuspidal (k = ℂ) and Hom_G(cInd W, cInd W′) ≠ 0 ⟺ conjugate pairs. (U_r) ⟹ x is a vertex of the depth-r cut arrangement. (U_r) ⟹ (P_r). At depth 0, (U_0) ⟺ canonical form | PROVED (standard technique; credits below) |
| F | m(π) = 0 ⟹ the canonical pair satisfies (U_r). Hence the m = 0 stratum is classified by G-orbits of (U_r)-pairs | PROVED MODULO Weissman |
| G | m = 1 = dim X is attained (twist of depth-zero cuspidal of GL_2 by a character of positive depth, p odd) | PROVED MODULO Weissman |
| H | Over a computable field without a splitting algorithm, "is this finite datum an irreducible cuspidal representation?" is undecidable (already for GL_1) | PROVED (from Fröhlich–Shepherdson / Rabin) |
| I | Placements: irreducibility of cInd W is Π⁰₁ (over ℂ); isomorphism of arbitrary irreducible cInd's is Σ⁰₁; both decidable at depth 0 and under (U_r) | PROVED; full decidability OPEN |
| J | GL_n: conjugacy of unrefined minimal K-types at a point is isomorphism of cyclic-quiver representations, so it is polynomial time. There is no tensor-isomorphism hardness at this layer | PROVED (standard reformulation) |
| K | Conjectures: (U_r) ⟺ m = 0 for canonical pairs; depths s_j are Moy–Prasad jumps at bounded-denominator points (uniform denominator); m ≤ (length of a Yu datum) + 1 | CONJECTURE |

## Setting and notation

- F is a non-archimedean local field with residue characteristic p, and **G** is connected reductive over F with G = **G**(F) and centre Z.
- X is the reduced Bruhat–Tits building, of dimension n (the F-rank of the derived group).
- S is a maximal F-split torus with apartment A. The translation space of A is X_*(S_ad) ⊗ ℝ. Φ is the set of relative roots, each an integral functional on the lattice X_*(S_ad), and ψ = a + c are the affine roots.
- C ⊂ A is a closed alcove and o is a vertex of C.
- e_G is a positive integer such that every value ψ(o) of an affine root at o and every jump of the torus filtration T_s lies in (1/e_G)ℤ. It exists because all these values lie in v_F(E^×) + (bounded rational shifts) for a finite splitting extension E/F [BT], [MP1].
- Fix a ℤ-basis of X_*(S_ad), so that each a ∈ Φ is an integer row vector of length n. Put

  R_G = {(a, −1), (a, 0), (0, 1) : a ∈ Φ} ⊂ ℤ^{n+1},

  L_G = lcm{ |det M| : M a nonsingular (n+1)×(n+1) matrix with rows in R_G }.

  This is a finite lcm over a finite set. Hadamard's bound gives |det M| ≤ (1 + max_a ‖a‖)^{n+1}.
- Depths, Moy–Prasad groups G_{x,s}, G_{x,s+}, cuts at depth s (the hyperplanes ψ = s), purification and the systems pr^j are as in Weissman's manuscript (§§2–12).

The recursion (Weissman §12.1) has the following shape. pr^0 consists of the Moy–Prasad projections at depth s_0 = r. While dim Supp(F^j) > 0, Weissman's Thm 11.8 gives s_j > 0 and a least depth s_{j+1} ∈ [0, s_j) at which the purification is nonzero, and dim Supp(F^{j+1}) < dim Supp(F^j). It terminates at m ≤ dim Supp(S_π) ≤ n. The final support is a single G-orbit of vertices of the subdivision by cuts at depths {0, s_0, …, s_m}, and W = pr^m_x V.

## A. Depth arithmetic

**Theorem A.** Let π be irreducible cuspidal of depth r, with recursion depths s_0 > … > s_m.

- (i) s_j ∈ (1/(e_G L_G^{j+1}))ℤ for every j.
- (ii) The canonical point can be chosen in C with x − o ∈ (1/(e_G L_G^{m+2}))·X_*(S_ad).
- (iii) In addition, s_0 > s_1 > … > s_{m−1} > 0 and s_m ≥ 0. The value 0 occurs only as the last term, and m ≤ dim Supp(S_π) ≤ n. Part (iii) is Weissman's Thm 11.8 and §12.1, restated.

*Proof.* **Step 1: piecewise-constant membership.** Fix a stage j and put b = s_j (or b = ∞ for the initial step, where pr^{−1} means "no condition"). Consider

E_j = {(x, s) ∈ C × [0, b) : x ∈ Supp F^j(s)}, where F^j(s) is the purification of pr^j at depth s.

For the initial step use instead E_{−1} = {(x, s) ∈ C × [0, ∞) : V^{G_{x,s+}} ≠ 0}.

By Definition 6.4 and Lemma 6.5 of the manuscript, the stalk F^j_x(s) is determined by three things:

- the old cell of x, which fixes the old stalk F^j_x, the old top cells incident to x and the apartments through them;
- the group G_{x,s+};
- the Iwahori decompositions of G_{x,s+} attached to the (A, d).

The last two are determined by the set {ψ : ψ(x) > s} together with the torus group T_{s+}. Hence membership of (x, s) in E_j is constant on each relatively open face of the hyperplane arrangement 𝓗_j in A × ℝ consisting of:

- ψ(x) − s = 0 for every affine root ψ;
- s = t for every torus jump t, and s = 0;
- ψ(x) = s_i for i ≤ j, including the walls ψ(x) = 0 that bound C.

Only finitely many of these hyperplanes meet C × [0, b′] for any finite b′.

**Step 2: closedness.** E_j is closed in C × [0, b). This is shown in the proof of Prop. 10.3 of the manuscript: if F_x(s) = 0 then F_y(t) = 0 for (y, t) near (x, s). E_{−1} is closed because G_{x,s+} ⊂ G_{y,t+} for (y, t) near (x, s) (Lemma 2.6 of the manuscript), so V^{G_{y,t+}} ⊂ V^{G_{x,s+}}.

**Step 3: minimum at a vertex.** Let s* be the minimum of s on E_j. By the manuscript, s* = s_{j+1} (Prop. 10.3, attained). Take (x*, s*) ∈ E_j and let Φ be its face of 𝓗_j. Then Φ ⊂ E_j, and its closure is a pointed polyhedron, since it lies in C × [0, ∞) with C compact. Minimizing s over that closure, the minimum is reached at a vertex v. By closedness of E_j and minimality, v ∈ E_j and s(v) = s*. The point v is a 0-dimensional face of 𝓗_j, so it is the unique solution of n + 1 independent equations taken from the list in Step 1.

In the coordinates x − o, each equation has its row in R_G. Its right-hand side is one of three kinds:

- −ψ(o) ∈ (1/e_G)ℤ, for ψ(x) − s = 0;
- t ∈ (1/e_G)ℤ, for s = t;
- s_i − ψ(o), for ψ(x) = s_i.

By Cramer's rule, s* = det(M_s)/det(M). Here det(M_s) is an integral combination of the right-hand sides and det(M) divides L_G.

**Step 4: induction.** For s_0 = r, apply Step 3 to E_{−1}. The right-hand sides lie in (1/e_G)ℤ, so r ∈ (1/(e_G L_G))ℤ. Inductively, if s_0, …, s_j ∈ (1/(e_G L_G^{j+1}))ℤ, then all right-hand sides lie in that group, and s_{j+1} ∈ (1/(e_G L_G^{j+2}))ℤ.

**Step 5: the point.** The canonical support consists of vertices of the subdivision by cuts at depths {0, s_0, …, s_m} (manuscript §12.2). Translate one of them into C. Such a vertex x solves n independent equations a_i(x − o) = s_{k_i} − ψ_i(o). The n×n minor det(a_i) is, up to sign, an (n+1)-determinant with rows (a_i, 0) and (0, 1), so it divides L_G. Cramer's rule gives (ii). ∎

**Remarks.**

- Rationality of the depth r alone is due to Moy–Prasad [MP1, MP2]. The new content is rationality, with an explicit bounded denominator, of the whole recursion sequence and of the canonical point.
- The denominator bound grows with j. Whether it can be made uniform in j is Conjecture K2.

## B. One finite set of inducing points, and an explicit count

**Corollary B1.** Let P = C ∩ (o + (1/(e_G L_G^{n+2}))X_*(S_ad)). This is a finite set depending only on G. Every irreducible cuspidal k-representation of every depth, for every k with char k ≠ p, is ≅ cInd_{G_x}^G W with x ∈ P and W ⊂ V^{G_{x,r+}} irreducible. (PROVED MODULO Weissman: combine Theorem A(ii) with m ≤ n and G-conjugation into C.)

**Corollary B2 (explicit count).** Let Λ ⊂ Z be a discrete subgroup with Z/Λ compact, and let k be any field with char k ≠ p. Let N_k(R, Λ) be the number of isomorphism classes of irreducible cuspidal k-representations of depth ≤ R on which Λ acts trivially. Then

N_k(R, Λ) ≤ Σ_{x∈P} #Irr_k(G_x / Λ G_{x,R+}) ≤ Σ_{x∈P} [G_x : Λ G_{x,R+}] < ∞.

*Proof.* Take π in the count, with canonical pair (x, W), x ∈ P, W ⊂ V^{G_{x,r+}} and r ≤ R. Then W is trivial on G_{x,R+} ⊂ G_{x,r+} and on Λ. So W is an irreducible representation of the finite group G_x/ΛG_{x,R+}, which is finite because G_x/Λ is compact and G_{x,R+} is open. Since π ≅ cInd W, the map (x, W) ↦ π is a surjection onto the set being counted. Over any field, the number of simple modules of a finite group is at most its number of conjugacy classes, hence at most its order. ∎

Finiteness alone over ℂ is classical (Harish-Chandra; Bernstein's uniform admissibility). The point of B2 is a bound by finite-group indices that is uniform in k and in p, including wild p and modular k.

## C. The recursion is an algorithm (linear algebra only)

**Model.** k is a computable field with char k ≠ p. "(G, R) is explicit" means the following finite group-theoretic data is given:

- for one representative point y of each cell of the subdivision of C by cuts at depths in Q_R = (1/(e_G L_G^{n+1}))ℤ ∩ [0, R], the finite groups G_y/ΛG_{y,R+};
- their subgroups G_{y,s+}/ΛG_{y,R+} for s ∈ Q_R;
- the Iwahori factors U_{A,d} ∩ G_{y,s+} for the finitely many faces d of the Weyl fan in A;
- the identifications of these groups between neighbouring cells.

For split groups with a Chevalley presentation this is routine to produce. Put N = ∩_{y∈C} G_{y,R+}, which is open because only finitely many distinct groups occur.

The level-R datum of π is D_R(π) = (U = π^N, and for each representative y the operators e_{G_{y,R+}} and π(g)e_{G_{y,R+}}, for g in a generating set of G_y/ΛG_{y,R+}). These operators preserve U because N ⊂ G_{y,R+} ⊲ G_y. The space U is finite-dimensional because cuspidal irreducibles are admissible [Vignéras; HV, Prop. 4.10].

**Theorem C.** There is an algorithm that, given an explicit (G, R) and D_R(π) for an irreducible cuspidal π of depth ≤ R, outputs:

- the depth sequence (s_0, …, s_m);
- the canonical point x ∈ P;
- W = pr^m_x V as a subspace of U, with its G_x-action.

It uses only field operations in k: sums, intersections, kernels and images of subspaces, and solving linear systems. In particular it never factors polynomials or tests irreducibility. For fixed (G, R) it uses O((dim U)^3) field operations.

*Proof.*

1. **Stalks live in U.** Every stalk F^j_y ⊂ V^{G_{y,r+}} ⊂ V^{G_{y,R+}} ⊂ U, by refinement and r ≤ R. Every group H with G_{y,R+} ⊂ H ⊂ G_y gives an averaging operator e_H = |H/G_{y,R+}|^{-1} Σ_{h∈H/G_{y,R+}} π(h)e_{G_{y,R+}}. This is computable, and only powers of p are inverted. On V^{G_{y,R+}}, averaging over U_{A,d} ∩ G_{y,s+} equals e_H for H = (U_{A,d} ∩ G_{y,s+})G_{y,R+}.

2. **Depth r.** r = min{s ∈ (1/(e_G L_G))ℤ : e_{G_{y,s+}} U ≠ 0 for some representative y}. This is a finite search by Theorem A.

3. **Pure components.** By (4.2) of the manuscript, Pure(M) = span_K e_{U} e_{Ū} M. This is computable as the closure of a subspace under finitely many generator matrices.

4. **Purified stalks.** For x ∈ C, every old top cell incident to x is K_x-conjugate to one inside C, because the parahoric K_x is transitive on the alcoves whose closure contains x. Any two apartments containing a top cell τ and x are conjugate by an element fixing both, which lies in G_x [BT]. Hence (6.3) of the manuscript becomes a finite sum:

   F_x(s) = Σ_{τ ⊂ C old top cell, x ∈ τ̄} span_{G_x}( F_τ ∩ Pure_{A_0, d_τ, s}(F_x) ).

   Here A_0 ⊃ C is fixed, and F_τ is the old stalk viewed inside F_x through the face identities.

5. **Projections without factoring.** The operator pr^{j+1}_y must act as the identity on the G_{y,s+}-isotypic spaces meeting F^{j+1}_y and as zero on the others. On V^{G_{y,R+}} this operator is the action of a central idempotent of k[H], H = G_{y,s+}/G_{y,R+}, a finite p-group, so k[H] is semisimple. It is computed as follows.
   - Let Z = Z(k[H]), with the class sums as basis, and let I = Ann_Z(F^{j+1}_y), which is the kernel of a linear map.
   - The wanted idempotent is e = 1 − f, where f is the identity element of the ideal I. Since Z is commutative semisimple, Z = I × eZ.
   - f is the unique element of I with f z = z for all z in a basis of I. This is a linear system.

   No primitive idempotents are needed. On arbitrary vectors v ∈ U, use pr^{j+1}_y = pr^{j+1}_y ∘ pr^0_y, with pr^0_y = e_{G_{y,r+}}.

6. **Least depth.** By Theorem A, s_{j+1} lies in the finite set (1/(e_G L_G^{j+2}))ℤ ∩ [0, s_j). Test the candidates in increasing order. For each, compute the purified stalks at one point per cell of the refined subdivision of C (exact rational polyhedral arithmetic), and stop at the first nonzero system. By Lemma 6.5 of the manuscript, stalks are constant on cells.

7. **Termination.** Stop when the support, computed cell by cell, is 0-dimensional. This happens after m ≤ n stages. Output a 0-cell x ∈ C with F^m_x ≠ 0, together with W = F^m_x.

8. **Operation count.** All counts of stages, candidate depths, cells and group elements depend only on (G, R). Each step is Gaussian elimination on subspaces of U. ∎

**Remark (why "no factoring" matters).** Over a general computable field, decomposing a module into isotypic components, or deciding whether it is irreducible, is not effective (Theorem H). Weissman's recursion only ever needs projections onto sums of isotypic spaces determined by a given submodule. Its output W is irreducible by the theorem, not by a test. This is why the algorithm works over every computable k with char k ≠ p.

## D. Isomorphism with a single linear system

**Theorem D.** Given D_R(π) and D_R(π′), compute the canonical pairs (x, W) and (x′, W′) with x, x′ ∈ C (Theorem C). Then π ≅ π′ if and only if there exists γ in the finite set Γ_{x,x′} = {γ ∈ G_C/(G_C ∩ G_x) : γx = x′} with Hom_{G_{x′}}(ᵞW, W′) ≠ 0. Each test is a homogeneous linear system with dim W · dim W′ unknowns. Here G_C is the stabilizer of C, which acts on C through a finite group.

*Proof.* By Weissman's naturality (Prop. 12.1 and Thm 1.1), π ≅ π′ if and only if the G-orbits of the canonical pairs coincide.

If x′ = gx with x, x′ ∈ C, choose k ∈ K_{x′} with kgC = C. Then γ = kg ∈ G_C and γx = x′. Moreover ᵍW ≅ ᵞW as G_{x′}-modules, since k ∈ G_{x′}.

Both W and W′ are irreducible. A nonzero homomorphism between irreducible modules is an isomorphism, over any field. ∎

**Remark.** Without the canonical form, one would compare the equivariant coefficient systems of Schneider–Stuhler [SS]. That is isomorphism of modules over a finite-dimensional algebra, and it requires finding an invertible element in a linear space of matrices (an Edmonds-type problem). This is polynomial over finite fields [CIK], [BL], but in general it is not just a solvability test. The canonical pair turns this into a "Hom ≠ 0" test.

## E. The intertwining sandwich (U_r) ⟹ irreducible, rigid; (U_r) ⟹ (P_r)

Let x ∈ X, r ≥ 0, and W an irreducible G_x-representation trivial on G_{x,r+}. Consider two conditions.

- **(U_r)**: W^{U ∩ G_{x,r}} = 0 for the unipotent radical U of every proper F-parabolic subgroup.
- **(P_r)** (Weissman (12.1)): W^{G_{x,r} ∩ P(F)} = 0 for every F-parabolic P, including P = G.

Weissman proves that every canonical pair with r > 0 satisfies (P_r).

**Theorem E.**

- (a) If W satisfies (U_r) and g ∉ G_x, then Hom_{G_x ∩ G_{gx}}(W, ᵍW) = 0 and Hom_{G_x ∩ G_{gx}}(ᵍW, W) = 0. Hence over ℂ, cInd_{G_x}^G W is irreducible and supercuspidal of depth ≤ r.
- (b) **Rigidity.** If W satisfies (U_r) and W′ is any irreducible G_{x′}-representation trivial on G_{x′,r+} (same r), then Hom_G(cInd W, cInd W′) ≠ 0 if and only if (x′, W′) ∈ G·(x, W).
- (c) (U_r) implies that x is a vertex of the arrangement of cuts at depth r. At r = 0 this means x is a vertex of X.
- (d) (U_r) ⟹ (P_r).
- (e) At r = 0: (U_0) holds if and only if x is a vertex and W|_{K_x} is inflated from a cuspidal representation of the reductive quotient M_x. This is exactly the canonical depth-zero form (Moy–Prasad; Weissman Cor. 1.2 at r = 0).

*Proof.*

**(b), which contains (a).** By Mackey and Frobenius,

Hom_G(cInd W, cInd W′) = ⊕_{g ∈ G_x\G/G_{x′}} Hom_{G_x ∩ G_{gx′}}(W, ᵍW′).

This uses that compact induction from an open, compact-mod-centre subgroup restricts to a direct sum.

Suppose z = gx′ ≠ x. Choose an apartment containing x and z, and put d = z − x. Let U = U_{A,d}, whose roots are those with a(d) > 0. For an affine root ψ with gradient a, a(d) > 0 and ψ(x) ≥ r, we have ψ(z) = ψ(x) + a(d) > r. Hence U ∩ G_{x,r} ⊂ N := G_{x,r} ∩ G_{z,r+}.

N is normal in G_x ∩ G_z, being an intersection of normal subgroups of G_x and of G_z. It acts trivially on ᵍW′. Let φ ≠ 0 be in the Hom space and choose w with φ(w) ≠ 0. Then φ(e_N w) = e_N φ(w) = φ(w) ≠ 0, so W^N ≠ 0, and hence W^{U ∩ G_{x,r}} ≠ 0. This contradicts (U_r).

So only double cosets with gx′ = x contribute. For those, Hom_{G_x}(W, ᵍW′) ≠ 0 forces ᵍW′ ≅ W, since both are irreducible. This proves (b).

For (a), take W′ = W. The reverse Hom is handled in the same way with g^{-1}. Over ℂ, an intertwining set equal to G_x gives irreducibility and supercuspidality of cInd W (the standard criterion, e.g. [BH, §11], [MP2, Prop. 6.6]; Vignéras for ℓ-modular k with both Hom directions). The depth bound holds because W ⊂ (cInd W)^{G_{x,r+}}.

**(c).** Suppose x lies in an open cell of positive dimension of the depth-r cut arrangement, and let d be tangent to that cell. Every ψ with ψ(x) = r is constant along the cell, so a(d) = 0. Therefore U_{A,d} ∩ G_{x,r} ⊂ G_{x,r+}, which acts trivially on W, and W^{U ∩ G_{x,r}} = W ≠ 0.

**(d).** G_{x,r} ∩ P(F) ⊃ G_{x,r} ∩ U for proper P, and G_{x,r} ⊃ G_{x,r} ∩ U for P = G.

**(e).** At depth 0, U ∩ K_x maps onto the unipotent radicals of the parabolic subgroups of M_x [BT]. Combine this with (c). ∎

**The gap is real.** Let π = (χ∘det) ⊗ π_0 for GL_2 (Theorem G), and let W be its canonical inducing representation. Restricted to G_{x,r}, W is the scalar character χ∘det, which is trivial on every U ∩ G_{x,r}. So (U_r) fails, while (P_r) holds. Thus (U_r) is sufficient but not necessary. Weissman's recursion is what handles the Levi directions left open between (U_r) and (P_r).

Under the pairing identification of [MP2, §3], (U_r) says that no G_x-conjugate of the coset X + 𝔤*_{x,(−r)+} attached to W kills Lie(U)_{x,r}. In other words, its constituents are stable under F_q-rational one-parameter subgroups (Hilbert–Mumford). This recovers the stable-vector constructions of Reeder–Yu [RY] and Fintzen–Romano [FR] as special cases, so the technique is theirs and Moy–Prasad's. The point here is the placement between Weissman's (P_r) and his recursion.

## F. The m = 0 stratum is exactly classified by (U_r)-orbits

**Theorem F.** If the recursion for π has m = 0 (Supp S_π is discrete), then its canonical pair (x, W) satisfies (U_r). Hence, by E(b), the irreducible cuspidals with m = 0 are in bijection with the G-orbits of (U_r)-pairs (x, W) whose induced localization is discrete. The isomorphism test against an arbitrary level-r pair is the finite orbit check of E(b).

*Proof.* Suppose v ∈ W, v ≠ 0, is fixed by U ∩ G_{x,r} with U = U_{A,d}. For y = x + εd and ε > 0 small,

G_{y,r+} ⊂ (U ∩ G_{x,r}) · G_{x,r+}.

To see this, consider the generators U_ψ with ψ(y) > r.

- If ψ(x) > r, then U_ψ ⊂ G_{x,r+}.
- If ψ(x) = r, then a(d) > 0, so U_ψ ⊂ U ∩ G_{x,r}.
- ψ(x) < r is impossible for small ε.

Also T_{r+} ⊂ G_{x,r+}, and the right-hand side is a group because G_{x,r+} ⊲ G_x. Since v ∈ W ⊂ V^{G_{x,r+}}, we get v ∈ V^{G_{y,r+}}, so y ∈ Supp S_π for all small ε. This contradicts discreteness. ∎

## G. m = dim X is attained (n = 1)

**Proposition G.** Let p be odd and G = GL_2(F), so n = 1. Let π_0 = cInd_{ZK}σ be a depth-zero cuspidal, with x_0 a vertex, and χ a character of F^× of depth r ∈ ℤ_{>0}. Then π = (χ∘det) ⊗ π_0 has depth r and m(π) = 1. The canonical pair is reached only after one purification, with s_1 ∈ [0, r) ∩ (1/(e_G L_G^2))ℤ.

*Proof.*

- **χ∘det is trivial on G_{y,r+}.** det(G_{y,r+}) = det(T_{r+}) ⊂ U_F^{r+}, because unipotent generators have determinant 1.
- **Positive-dimensional support.** For y within a(·)-distance r of x_0, every ψ with ψ(y) > r has ψ(x_0) > 0, so G_{y,r+} ⊂ G_{x_0,0+}. Hence V^{G_{y,r+}} ⊃ π_0^{G_{x_0,0+}} ≠ 0. So Supp S_π contains open segments, and m ≥ 1. Since m ≤ n = 1, m = 1.
- **Depth exactly r.** For s < r, the central subgroup Z ∩ G_{y,s+} acts through χ²·ω_0. Here ω_0 is the central character of π_0, which is trivial on U^1_F, and χ² has depth r because p is odd. So there are no G_{y,s+}-fixed vectors, and the depth is r.
- **s_1.** Theorem A gives the stated constraint. ∎

Whether m = n is attained for every n (multi-step Yu data) is open.

## H. Obstruction: irreducibility testing needs a splitting algorithm

**Theorem H.** There is a computable field k of characteristic 0 for which the following problem is undecidable: "Given a finite datum for a smooth k-representation of G = GL_1(F) (here every irreducible is cuspidal), decide whether it is irreducible." The same holds for any G whose centre contains a nontrivial split torus.

*Proof.* By Fröhlich–Shepherdson [FS56] and Rabin [Ra60], there is a computable field k, for example ℚ(√p_i : i ∈ S) with S a c.e. non-recursive set of primes, whose set of squares is undecidable.

Define ρ_a on F^× by letting O^× act trivially and ϖ act by the matrix [[0, a], [1, 0]]. Then ρ_a is irreducible if and only if X² − a is irreducible over k, if and only if a ∉ k^{×2}.

For general G, use an unramified character G → ℤ to twist an absolutely irreducible cuspidal π_0 by ρ_a. The commutant contains k[X]/(X² − a). ∎

Theorem C avoids this obstruction because, under the promise that π is irreducible cuspidal, the recursion never needs an irreducibility test.

## I. Decidability placements

- **Irreducibility of cInd_{G_x}W over ℂ.** It holds if and only if the intertwining set equals G_x (Schur's lemma for countable dimension gives one direction; the Hecke algebra H(G, G_x, W) gives the other). The complement is witnessed by a double coset g together with a nonzero finite-group Hom. Each such witness is checkable by linear algebra over the finite quotient (G_x ∩ G_{gx})/Λ(G_{x,R+} ∩ G_{gx,R+}). Hence reducibility is Σ⁰₁ and irreducibility is Π⁰₁. Both are decidable at depth 0 (E(e)) and under (U_r) (E(a), a finite check over the faces of the Weyl fan in one apartment).
- **Isomorphism of two irreducible cInd's from arbitrary pairs.** This is Σ⁰₁ (search for an intertwiner). It is decidable if one pair satisfies (U_r) (E(b)), and decidable from level data in all cases (Theorem D).
- **The finite list of Λ-trivial cuspidals of depth ≤ R.** It is non-uniformly decidable, being finite (B2). A uniform algorithm producing it from (G, R) would follow from an effective intertwining radius. Such a radius would be a computable B(G, R) such that every nontrivial intertwiner of a level-R pair is realized by some g with d(x, gx) ≤ B. Its existence is **OPEN**. We note that the naive candidate condition W^{U_Ψ ∩ G_{x,r}} = 0 for "τ-cut" root sets Ψ = {a : a(v) > τ} fails for genuine supercuspidals. Example: GL_3 with X a companion matrix, which kills E_13.

## J. Cross with isomorphism problems: no tensor-isomorphism hardness at the minimal-K-type layer for GL_n

**Proposition J.** Let G = GL_n(F) and x a point given by a lattice chain of period e. Two depth-r characters of G_{x,r}/G_{x,r+} correspond to elements X, X′ of 𝔤_{x,−r}/𝔤_{x,(−r)+} by the trace pairing; this identification is valid for GL_n [BK]. They are G_x-conjugate if and only if, for one of the ≤ e rotations of the chain, the corresponding representations of the cyclic quiver with dimension vector (n_i) are isomorphic. This is decidable in polynomial time in n log q.

*Proof.* M_x = ∏GL_{n_i}(F_q) acts on the graded piece ⊕_i Hom(V_i, V_{i+k}) by change of basis. Here k is determined by r·e mod e. G_x/K_xZ acts by rotation of the chain. Orbits are therefore isomorphism classes of representations of the path algebra of a disjoint union of cyclic quivers. Isomorphism of modules over a finite-dimensional algebra over F_q is in deterministic polynomial time [CIK], [BL]. ∎

So the orbit problems that arise are 2-tensor (quiver) problems, not 3-tensor problems. Tensor-isomorphism-complete families need unbounded 3-tensors. For classical groups the Moy–Prasad graded pieces are (self-dual) quiver representations. For exceptional groups the θ-representations have bounded dimension. Our honest conclusion is that compact induction does not yield tensor-isomorphism hardness for classifying supercuspidals: once the canonical pair is known, the problem is linear algebra (Theorem D).

## K. Conjectures and open questions

1. **(U_r) ⟺ m = 0 for canonical pairs.** The direction m = 0 ⟹ (U_r) is proved (Theorem F). The converse, (U_r) for the canonical pair ⟹ m = 0, is open. So is the related question whether every (U_r)-pair is the canonical pair of its induced representation.
2. **Uniform denominators.** Is there an N_G with s_j ∈ (1/N_G)ℤ for all j, for instance with every s_j a Moy–Prasad jump at an optimal point? Theorem A only gives a bound growing like L_G^{j+1}.
3. **Yu-length bound.** For tame supercuspidals with a Yu datum (G^0 ⊊ … ⊊ G^d = G, r_0 < … < r_d), is m ≤ d + 1 with {s_j} ⊂ {0, r_0, …, r_d}? Theorem G is consistent with this: d = 0, depths (r, 0).
4. **Sharpness of m ≤ n for all n.**
5. **Effective intertwining radius** (see I). Equivalently, the uniform computability of the classification of cuspidals of depth ≤ R from (G, R) alone.
6. **Supercuspidality in the ℓ-modular case.** Decidability from level data. Depth 0 reduces to finite groups of Lie type; positive depth is open.

## Credits

- **M. H. Weissman**, *Cuspidal representations of p-adic groups are compactly induced*, manuscript, github.com/MartyWeissman/compact-induction-theorem, version CI-induction-70 (Dec 2026). This is the claimed theorem and the recursion (Thm 1.1, Prop. 10.3, Thm 11.8, §12, (12.1), Cor. 1.2) used throughout. It is not ours.
- [BT] F. Bruhat, J. Tits, *Groupes réductifs sur un corps local* I, II.
- [MP1, MP2] A. Moy, G. Prasad, *Unrefined minimal K-types for p-adic groups* (Invent. Math. 1994); *Jacquet functors and unrefined minimal K-types* (Comment. Math. Helv. 1996).
- [SS] P. Schneider, U. Stuhler, *Representation theory and sheaves on the Bruhat–Tits building* (Publ. IHÉS 1997).
- [MS] R. Meyer, M. Solleveld, consistent systems of idempotents.
- [BK] C. Bushnell, P. Kutzko, *The admissible dual of GL(N) via compact open subgroups*; [BH] C. Bushnell, G. Henniart, *The local Langlands conjecture for GL(2)*.
- [HV] G. Henniart, M.-F. Vignéras; M.-F. Vignéras, *Représentations ℓ-modulaires d'un groupe réductif p-adique avec ℓ ≠ p* (1996).
- [RY] M. Reeder, J.-K. Yu, *Epipelagic representations and invariant theory* (JAMS 2014); [FR] J. Fintzen, B. Romano, *On the Moy–Prasad filtration and stable vectors* (2017); J. Fintzen, *On the construction of tame supercuspidal representations* / exhaustion (Ann. of Math. 2021); J.-K. Yu (2001).
- [FS56] A. Fröhlich, J. C. Shepherdson, *Effective procedures in field theory* (1956); [Ra60] M. O. Rabin, *Computable algebra, general theory and theory of computable fields* (1960).
- [CIK] A. Chistov, G. Ivanyos, M. Karpinski, *Polynomial time algorithms for modules over finite dimensional algebras* (ISSAC 1997); [BL] P. Brooksbank, E. Luks, *Testing isomorphism of modules* (J. Algebra 2008).
- Harish-Chandra and J. Bernstein, for finiteness and uniform admissibility.
