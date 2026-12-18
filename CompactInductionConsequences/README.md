# Consequences of the compact induction theorem: formal-degree lattice, the KZ criterion, rationality of the depth sequence, and a version history

Status: Informal, for review.

## Summary

M. H. Weissman's manuscript *Cuspidal representations of p-adic groups are compactly induced* (public repository github.com/MartyWeissman/compact-induction-theorem, version CI-induction-70, 18 December 2026; not yet on a preprint server) claims: for every connected reductive group G over a nonarchimedean local field F of residue characteristic p, and every field k with char k ≠ p, every irreducible smooth cuspidal k-representation π of G = G(F) of depth r is isomorphic to cInd_{G_x}^G W, where G_x is the full stabilizer of a point x of the reduced Bruhat–Tits building X and W ⊂ V^{G_{x,r+}} is irreducible; the pair (x, W) is natural up to G-conjugacy. We call this **Theorem CI**. It is a claimed result of that manuscript, not ours; everything below that uses it is labelled "PROVED MODULO CI".

We derive consequences and compare the nine public versions of the manuscript. The main points: (A) formal degrees of compactly induced representations lie in a fixed lattice D_G^{-1}ℤ_{>0}, depending only on G, so (modulo CI) all supercuspidal formal degrees do; (B) an exact twist criterion for induction from a subgroup of the form KZ with K compact, including an unconditional proof that simple supercuspidals of GL_n (n ≥ 2) are never induced from such a subgroup, and the converse modulo CI when the cocentre quotient is cyclic; (C) the "pairing hypothesis" of the manuscript's §12.3 holds for all tamely ramified groups at every p, so its type-refinement corollary holds there (modulo CI); (D) the depths s_0 > s_1 > … of the manuscript's recursion are rational with denominators bounded in terms of G alone. This revives a claim that was dropped from the manuscript after its tenth version. We also give (E) a mod-ℓ projectivity criterion and a lifting statement, and (F) a single-orbit character formula. Finally we list what CI does and does not make unconditional, give a table of claims added, dropped or weakened across versions, and state a conjecture that matches the recursion's invariants with Yu data.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | If π ≅ cInd_H^G σ with H open and compact modulo Z, then d(π) ∈ D_G^{-1}·ℤ_{>0} (Haar measure with μ(IZ/Z) = 1), with D_G depending only on G | PROVED |
| A2 | Every irreducible supercuspidal complex π has D_G·d(π) ∈ ℤ_{>0}; in particular d(π) ≥ 1/D_G | PROVED MODULO CI; unconditional for GL_n, for classical groups with p odd, and for tame G with p ∤ \|W\| |
| B1 | If π ≅ cInd_{KZ}^G σ with K compact open, then π ⊗ χ ≅ π for every unramified χ trivial on Z | PROVED |
| B2 | For n ≥ 2, every F and every simple supercuspidal π of GL_n(F) whose central character is trivial on O_F^×, π is not compactly induced from any KZ with K compact | PROVED (uses the classical Frobenius character formula) |
| B3 | If G_x/J_xZ is cyclic (e.g. GL_n, or whenever η(G)/η(Z) is cyclic), then π is induced from some KZ if and only if π ⊗ χ ≅ π for all unramified χ trivial on Z | PROVED MODULO CI |
| C1 | The manuscript's condition (12.1) is equivalent to Moy–Prasad nondegeneracy whenever a Moy–Prasad isomorphism compatible with parabolics exists; hence the refinement assertion of the manuscript's Corollary 1.2 at r > 0 holds for every G that splits over a tamely ramified extension, at every p | PROVED MODULO CI and the Moy–Prasad isomorphism for tame groups |
| D1 | All depths s_j of the recursion are rational, s_j ∈ N_G^{-1}ℤ with N_G depending only on G (this was Corollary 8.6 of the tenth version and was dropped later) | PROVED MODULO the manuscript's Lemma 6.5 and Proposition 10.3 |
| D2 | The profile ((s_0,d_0),…,(s_m,d_m)), with d_j = dim Supp(F^j), is an invariant of the inertial class: d_0 > … > d_m = 0 and m ≤ d_0 ≤ dim X | PROVED MODULO CI (naturality and unramified-twist invariance from the manuscript) |
| D3 | If π ≅ π′ ⊗ χ, where χ is a character of G trivial on every G_{y,r+} and depth(π′) < r = depth(π), then d_0 = dim X | PROVED |
| E1 | For k algebraically closed of characteristic ℓ ≠ p: π is projective in Rep_{k,ω}(G) if and only if W is a projective module over the finite twisted group algebra of Γ_x = G_x/(Z G_{x,r+}) | PROVED MODULO CI |
| E2 | Every projective irreducible cuspidal F̄_ℓ-representation lifts to an irreducible cuspidal Q̄_ℓ-representation with an integral structure that reduces to it | PROVED MODULO CI |
| F1 | For regular elliptic γ, Θ_π(γ) = Σ_{y ∈ G·x, γy = y} tr(γ \| W_y), a finite sum; Θ_π vanishes at γ unless γ fixes a point of the canonical orbit; \|Θ_π(γ)\| ≤ dim W · #(X^γ ∩ G·x) when ω is unitary | PROVED MODULO CI and the Frobenius formula |
| P | Profile conjecture: for tame G with p ∤ \|W\|, {s_j} equals the set of Yu depths together with 0 when depth-zero data occur, and d_j equals the dimension of the reduced building of the corresponding twisted Levi | CONJECTURE (checked on four families) |

Notation used throughout. Z is the centre of G. X is the reduced building, of dimension n (the F-rank of G_der). Fix an alcove C with Iwahori subgroup I. G_x is the stabilizer of x, and J_x = G_x ∩ ker η is its unique maximal compact subgroup, where η: G → Hom(X^*(G)_F, ℤ) is the usual valuation map (manuscript, Lemma 2.3). Formal degrees are taken with respect to the Haar measure μ on G/Z normalized by μ(IZ/Z) = 1.

---

## A. A lattice for formal degrees

**Lemma A.0.** For x in the closed alcove C̄ we have IZ ⊂ G_x and [G_x : IZ] < ∞. As x ranges over C̄, only finitely many groups G_x occur.

*Proof.* The Iwahori subgroup fixes C̄ pointwise and Z acts trivially on X, so IZ ⊂ G_x. Both groups are open and compact modulo Z, so the index is finite. If x lies in the open face σ of C̄, then G_x lies in the setwise stabilizer of σ, which contains the parahoric K_σ with finite index. The group G_x is then the stabilizer of x for the finite group of permutations that this stabilizer induces on σ̄, and C̄ has finitely many faces. ∎

Put **D_G = lcm_{x ∈ C̄} [G_x : IZ]**. Here [G_x : IZ] = [G_x : K_xZ]·[K_xZ : IZ]. The second factor divides [K_x : I], which is the number of 𝔽_q-points of the flag variety of the reductive quotient at x.

**Theorem A1 (PROVED).** Let H ⊂ G be open and compact modulo Z, let σ be an irreducible smooth complex representation of H, and suppose π = cInd_H^G σ is irreducible with unitary central character. Then

  d(π) = dim σ / μ(H/Z) ∈ D_G^{-1} ℤ_{>0}.

*Proof.* The formula d(π) = dim σ / μ(H/Z) is classical. For w ∈ σ ⊂ π, the matrix coefficient g ↦ ⟨π(g)w, w⟩ is supported on H. Schur orthogonality on the compact group H/Z (σ has a central character) gives ∫_{G/Z} |⟨π(g)w,w⟩|² = μ(H/Z)·‖w‖⁴/dim σ.

Now H/Z is compact and acts on the complete CAT(0) space X with bounded orbits, so it fixes a point y (Bruhat–Tits fixed point theorem). Thus H ⊂ G_y and π = cInd_{G_y}^G σ′ with σ′ = Ind_H^{G_y} σ irreducible, dim σ′ = [G_y : H] dim σ and μ(G_y/Z) = [G_y : H] μ(H/Z). The ratio is unchanged, so we may assume H = G_y. Since G acts transitively on alcoves (the image of G_sc(F) already does), we may conjugate y into C̄. Then μ(G_y/Z) = [G_y : IZ]·μ(IZ/Z) = [G_y : IZ], which divides D_G. Hence D_G·d(π) = dim σ′ · D_G/[G_y : IZ] ∈ ℤ_{>0}. ∎

**Corollary A2 (PROVED MODULO CI).** For every irreducible supercuspidal complex representation π of G, after an unramified twist making ω unitary, D_G·d(π) ∈ ℤ_{>0}. In particular the formal degrees of supercuspidals form a subset of D_G^{-1}ℤ_{>0} that is bounded below by 1/D_G. The lattice does not depend on the depth.

This is unconditional wherever compact induction is already known: GL_n (Bushnell–Kutzko), unitary, symplectic and special orthogonal groups with p odd (Stevens), and tame G with p ∤ |W| (Yu's construction and Fintzen's exhaustion; Yu's inducing groups are open and compact modulo Z). A supercuspidal with D_G·d(π) ∉ ℤ would refute CI.

*Sanity check (GL_2).* Here D_G = lcm(q+1, 2). Depth-zero supercuspidals have d = (q−1)/(q+1). Representations induced from the normalizer of the Iwahori have d = dim W/2.

*Remark (Hiraga–Ichino–Ikeda).* Wherever the formal degree conjecture d(π) = (dim ρ/|S_φ|)·|γ(0, Ad∘φ, ψ)| is known (for example GL_n, and the cases established by Gan–Ichino and others), A2 becomes an integrality constraint on adjoint γ-factors of supercuspidal L-parameters. The constraint is explicit once the canonical measure of Hiraga–Ichino–Ikeda is compared with μ(IZ/Z) = 1. Both measures are rational in q, so the constraint has content only through the denominator D_G.

*Covering groups.* The proof uses only that the inducing group is a point stabilizer. It therefore applies verbatim to the genuine representations of the manuscript's Appendix A (Theorem A.4), with IZ replaced by its inverse image.

## B. When is the inducing group of the form KZ?

The manuscript notes that the full stabilizer G_x need not be of the form KZ with K compact, as asked in the conjecture of Johnson–Weissman as quoted there. Versions 0 and 10 contained an actual counterexample: the trivial representation of the units of a quaternion division algebra. From version 20 on, this was replaced by the weaker observation that a GL_2 point stabilizer is not of the form KZ. We give an exact criterion.

Let X_nr(G)^Z be the group of unramified characters of G that are trivial on Z. It is the dual of the finite abelian group η(G)/η(Z).

**Proposition B1 (PROVED).** If π ≅ cInd_{KZ}^G σ with K compact open, then π ⊗ χ ≅ π for all χ ∈ X_nr(G)^Z.

*Proof.* cInd_{KZ}^G(σ) ⊗ χ ≅ cInd_{KZ}^G(σ ⊗ χ|_{KZ}), and χ is trivial on K (unramified characters kill compact subgroups) and on Z. ∎

**Theorem B2 (PROVED).** Let n ≥ 2, let Π ∈ GL_n(F) be the standard element normalizing the standard Iwahori subgroup (Π^n = ϖ), and let π be a simple supercuspidal representation of GL_n(F) in the sense of Gross–Reeder and Knightly–Li, with central character ω trivial on O_F^×. Then π ⊗ χ ≇ π for every nontrivial unramified χ = ζ^{v∘det} with ζ^n = 1. Hence π is not compactly induced from any subgroup KZ with K compact.

*Proof.* Write π = cInd_H^G W with H = Z⟨Π⟩I^+ and W a character extending an affine generic character of I^+/I^{++}, with W(Π) ≠ 0. The element Π has characteristic polynomial X^n − ϖ (Eisenstein), so it is regular elliptic.

Its fixed-point set in X is the barycentre b of the standard alcove. Indeed, the fixed set is convex and contains b. If it contained y ≠ b, it would contain the initial germ of [b, y], a nonzero tangent vector at the interior point b fixed by Π. But Π acts on the tangent space of the alcove as the cyclic permutation of the vertices, which has no nonzero fixed vector, since the vertex vectors from the barycentre sum to zero.

By the Frobenius character formula for compact induction from an open subgroup that is compact modulo the centre (Harish-Chandra; see Bushnell–Henniart's GL(2) book for n = 2),

  Θ_π(Π) = Σ_{gH ∈ G/H, g^{-1}Πg ∈ H} W(g^{-1}Πg).

If g^{-1}Πg ∈ H ⊂ G_b, then Π fixes gb, so gb = b and g ∈ G_b = Z⟨Π⟩I. We may take g = t in the diagonal torus T(O). Then t^{-1}Πt = Π·(Π^{-1}t^{-1}Πt), and the second factor lies in T(O) ∩ H = (O^× scalars)·T(1+p). There W is ω (trivial on O^×) times something trivial on T(1+p) ⊂ I^{++}. So every term equals W(Π), and Θ_π(Π) = M·W(Π) with M ≥ 1. Since Θ_{π⊗χ}(Π) = χ(Π)Θ_π(Π) = ζ·Θ_π(Π) ≠ Θ_π(Π) for ζ ≠ 1, the representations π ⊗ χ and π are not isomorphic. Proposition B1 finishes the proof. ∎

(By contrast, depth-zero supercuspidals of GL_n are induced from ZGL_n(O), so they are stable under all of X_nr(G)^Z.)

**Theorem B3 (PROVED MODULO CI).** Let π be an irreducible supercuspidal complex representation with canonical pair (x, W). Suppose B_x := G_x/J_xZ is cyclic. This holds whenever η(G)/η(Z) is cyclic, for example for GL_n, GSp_{2n} or any G whose cocentre has F-rank one. Then

  π is induced from some KZ with K compact ⇔ π ⊗ χ ≅ π for all χ ∈ X_nr(G)^Z ⇔ W ≅ Ind_{J_xZ}^{G_x} σ for some σ.

*Proof.* (⇒) is B1. For (⇐), take χ ∈ X_nr(G)^Z and an isomorphism a: π ⊗ χ → π. The manuscript's recursion is unchanged by unramified twists: the averages, isotypic spaces, pure components, depths and supports are the same (proof of its Corollary 1.2). So the canonical stalk W_x of π ⊗ χ is the same subspace W_x of V, with G_x acting by W ⊗ χ. By naturality (its Proposition 12.1), a intertwines the projections at every stage, so a(W_x) = W_x. Hence W ⊗ χ|_{G_x} ≅ W. The restriction map X_nr(G)^Z → (G_x/J_xZ)^∧ is surjective, because B_x ↪ η(G)/η(Z) and ℂ^× is divisible. So W ⊗ ψ ≅ W for every character ψ of B_x.

Put N = J_xZ. Let σ ⊂ W|_N be irreducible, with inertia group I in G_x. The quotient I/N is cyclic, so σ extends to I. By Gallagher and Clifford, W ≅ Ind_I^{G_x}(σ̃ ⊗ τ) and W|_N = ⊕_{g ∈ G_x/I} σ^g with multiplicity one. Hence dim Hom_N(W, W) = [G_x : I]. On the other hand,

  dim Hom_N(W, W) = dim Hom_{G_x}(W, W ⊗ ℂ[B_x]) = #{ψ : W ⊗ ψ ≅ W} = |B_x|.

So I = N and W ≅ Ind_N^{G_x} σ, which gives π ≅ cInd_{J_xZ}^G σ. Conversely, if π = cInd_{KZ}^G σ, then KZ fixes a point and the argument of A1 yields such a W at that point. ∎

**Open question B4.** If B_x is not cyclic, could a fully ramified 2-cocycle (W|_N = e·σ with e > 1) give a supercuspidal that is stable under X_nr(G)^Z but not induced from any KZ? A natural place to look is a group with η(G)/η(Z) ≅ (ℤ/2)² that is not a product.

## C. The pairing hypothesis of §12.3 is automatic for tame groups

In versions 30–60, Corollary 1.2 asserted without conditions that every type refines an unrefined minimal K-type of Moy–Prasad. Version 70 keeps this at r > 0 only under a "pairing hypothesis": characters of G_{x,r}/G_{x,r+} correspond to dual cosets in g*_{x,−r}/g*_{x,(−r)+}, compatibly with parabolics. The reason given is that the group and Lie-algebra quotients can differ under wild ramification, even for tori (Kaletha–Prasad). Version 70 proves the group-theoretic statement (12.1) unconditionally: W^{G_{x,r} ∩ P(F)} = 0 for every F-parabolic P, including G.

Call a character φ of G_{x,r}/G_{x,r+} **group-nondegenerate** if φ is nontrivial on G_{x,r} ∩ P(F) for every F-parabolic P (including G). Say G satisfies **(MP_par) at (x, r)** if there is an isomorphism e: g_{x,r}/g_{x,r+} → G_{x,r}/G_{x,r+} that carries (g_{x,r} ∩ Lie P(F)) + g_{x,r+} onto (G_{x,r} ∩ P(F))G_{x,r+} for every F-parabolic P.

**Theorem C1.** Assume (MP_par) at (x, r) with r > 0. Then a character φ of G_{x,r}/G_{x,r+} is group-nondegenerate if and only if the dual coset X* + g*_{x,(−r)+} attached to φ through e and a character of F of conductor p_F contains no nilpotent element. Consequently:

1. (PROVED MODULO CI and the Moy–Prasad isomorphism for tamely ramified groups.) If G splits over a tamely ramified extension of F, then for every p, including p | |W|, every irreducible constituent of W|_{G_{x,r}} is a nondegenerate character in the sense of Moy–Prasad, and the refinement assertion of the manuscript's Corollary 1.2 holds without the pairing hypothesis. The Moy–Prasad isomorphism for tame groups is in Kaletha–Prasad's *Bruhat–Tits Theory* (see also Adler and Yu). It is built from root subgroups and the tame torus filtration, so it satisfies (MP_par): when x ∈ A(S) and P ⊇ Z_G(S), both sides factor over the torus and the roots of P.
2. In general, (12.1) is the correct intrinsic replacement for nondegeneracy. Modulo CI, every irreducible cuspidal k-representation contains a group-nondegenerate pair (G_{x,r}, φ) at its canonical point, for every G and p.

*Proof.* (⇐) This is the manuscript's own argument. If the coset contains a nilpotent Y, a rational cocharacter λ (Kempf–Rousseau; Moy–Prasad §3.4) puts Y in strictly positive weights. Then Y annihilates Lie P_λ = g_{λ ≥ 0}, so by (MP_par) φ is trivial on G_{x,r} ∩ P_λ(F).

(⇒) Suppose φ is trivial on G_{x,r} ∩ P(F). Since x and the facet at infinity of P lie in a common apartment, we may choose S with x ∈ A(S) and P ⊇ Z_G(S). Then g_{x,r} and its dual decompose over the torus and root spaces, so X* can be changed by an element of g*_{x,(−r)+} to annihilate all of Lie P(F). Such a functional is supported on the negative λ-weight spaces for a cocharacter λ defining P, so it is contracted by λ(t) as t → 0 and is therefore nilpotent. For P = G the character is trivial, and the coset contains 0. ∎

## D. Rationality of the depth sequence and the profile invariant

The tenth version used depth parameters on the simple roots and successive minima. Its Corollary 8.6 asserted that the successive minima s_0, …, s_{m−1} lie in N^{−1}ℤ with N depending only on G. Later versions replaced this route by purified projections (§§6–11 of version 70), and the rationality statement disappeared. We recover it for the current recursion.

**Theorem D1 (PROVED MODULO the manuscript's Lemma 6.5 and Proposition 10.3).** There is N_G ∈ ℤ_{>0} depending only on G such that, for every irreducible cuspidal k-representation, every depth s_0 = r > s_1 > … > s_m ≥ 0 of the recursion lies in N_G^{−1}ℤ.

*Proof.* Fix an apartment A containing C̄. Affine roots are ψ = a + c with a a rational linear form, in coordinates where X_*(S) ⊗ ℚ is the rational structure, and c ∈ e^{−1}ℤ, where e is the ramification index of a splitting field. The torus filtration jumps in v_F(E^×) ⊂ e^{−1}ℤ. Moy–Prasad give r ∈ ℚ with bounded denominator; it also follows from the argument below applied to the localization.

Suppose s_0, …, s_j ∈ N_j^{−1}ℤ. Consider the finite affine hyperplane arrangement 𝒜_j in A × ℝ restricted to C̄ × [0, s_j]. It consists of {ψ(y) = s} for all affine roots ψ, of {s = c} for c a torus jump or c ∈ {0, s_0, …, s_j}, and of the vertical hyperplanes {ψ(y) = s_i} (the old cuts, Definition 2.5, which include the walls at depth 0). Only finitely many of these meet the compact set C̄ × [0, s_j]. All have rational equations, with denominators dividing lcm(e, N_j) up to a constant depending only on the root datum.

(i) *F_y(s) is constant on each open cell of 𝒜_j.* By Definition 6.4 and the proof of Lemma 6.5, F_y(s) depends only on the old cell of y (hence the incident old top cells, constant off the vertical hyperplanes) and on the group G_{y,s+}. The Iwahori factors U_{A,d} ∩ G_{y,s+} are determined by G_{y,s+}. By Definition 2.4, G_{y,s+} = ⟨T_{s+}, U_ψ : ψ(y) > s⟩, and this is constant as long as no ψ(y) − s changes sign and s crosses no torus jump.

(ii) *Σ := {(y, s) ∈ C̄ × [0, s_j) : y ∈ Supp F(s)} is closed* (proof of Proposition 10.3). By (i) it is a union of open cells.

(iii) The next depth s_{j+1} is min{s : (y, s) ∈ Σ}, by Proposition 10.3 and the transitivity of G on alcoves. Pick (y*, s_{j+1}) ∈ Σ in an open cell κ ⊂ Σ. The closure κ̄ is a polytope, and s attains its minimum on κ̄ at a vertex v. Since s(v) ≤ s_{j+1} < s_j and Σ is closed in C̄ × [0, s_j), we get v ∈ Σ, so s(v) = s_{j+1}. Thus s_{j+1} is the s-coordinate of a vertex of 𝒜_j, which solves a nonsingular rational linear system of size n+1.

By Cramer's rule, s_{j+1} ∈ (Δ_G·lcm(e, e_T, N_j))^{−1}ℤ, where Δ_G bounds the relevant determinants and depends only on the root datum. Since m ≤ n (D2), iterating at most n times gives N_G. ∎

**Proposition D2 (PROVED MODULO CI).** Let d_j = dim Supp(F^j). Then d_0 > d_1 > … > d_m = 0 and m ≤ d_0 ≤ n. The profile Prof(π) = ((s_0, d_0), …, (s_m, d_m)) is an invariant of the isomorphism class, and of the inertial class (unramified twists). In particular the recursion has at most one step on a tree, which restores a remark of version 20 that was later dropped.

*Proof.* Strict decrease is the manuscript's Theorem 11.8. The depths are invariant by its Proposition 12.1, and the supports are intertwined by the same proposition, so the dimensions are invariant too. Invariance under unramified twists is the last paragraph of the proof of its Corollary 1.2. ∎

**Proposition D3 (PROVED).** Suppose π ≅ π′ ⊗ χ, where χ is a character of G trivial on G_{y,r+} for all y, r = depth(π), and r′ = depth(π′) < r. Then Supp(S_π) has nonempty interior, so d_0 = n.

*Proof.* V^{G_{y,r+}} = (π′)^{G_{y,r+}}. Choose x′ with (π′)^{G_{x′,r′+}} ≠ 0. Since r > r′, G_{y,r+} ⊂ G_{x′,r′+} for all y in a neighbourhood of x′ (the manuscript's Lemma 2.6). So these y lie in the support. ∎

**Conjecture P (profile conjecture).** Let G be tame with p ∤ |W|, and let π come from a Yu datum (G^0 ⊊ … ⊊ G^d = G, x, (r_0 < … < r_{d−1} ≤ r_d), ρ, (φ_i)). Then Prof(π) is read off the datum: the s_j are the distinct values among the r_i at which the twisted Levi changes, read downwards from s_0 = r and followed by 0 when depth-zero data occur, and d_j is the dimension of the reduced building of the corresponding G^i.

*Evidence.*

- Depth-zero supercuspidals: Prof = ((0, 0)), and m = 0 by the manuscript.
- Simple supercuspidals of PGL_n and GL_n: the support at depth 1/n is the orbit of alcove barycentres, by the affine-genericity argument of B2. Prof = ((1/n, 0)), matching the single Yu depth 1/n with G^0 an anisotropic torus mod centre.
- A depth-zero representation twisted by a deep character of G: Prof = ((r, n), (0, 0)) by D3. This matches the datum G^0 = G, which has depths r and 0.
- The tenth version's Example 10.8, SL_2 × SL_2 with factors of depths r_1 < r_2: Prof = ((r_2, 1), (r_1, 0)). This matches G^0 = G_1 × T_2, whose reduced building has dimension 1.

## E. Mod-ℓ consequences

Let k be algebraically closed of characteristic ℓ ≠ p, and let π be an irreducible cuspidal k-representation with central character ω and canonical pair (x, W). Put Γ_x = G_x/(Z G_{x,r+}), a finite group. Let A_x = k[G_x/G_{x,r+}] ⊗_{k[ZG_{x,r+}/G_{x,r+}]} k_ω, a twisted group algebra of Γ_x of dimension |Γ_x|.

**Theorem E1 (PROVED MODULO CI).** π is projective in Rep_{k,ω}(G) if and only if W is a projective A_x-module. In particular π is projective when ℓ ∤ |Γ_x|.

*Proof.* cInd_{G_x}^G is left adjoint to the exact restriction functor, so it preserves projectives. Restriction from G to the open subgroup G_x has the exact right adjoint given by smooth induction, so it also preserves projectives. W is a G_x-direct summand of π|_{G_x}, because ⊕_{y ≠ x} W_y is G_x-stable. Finally, inflation from G_x/G_{x,r+} has exact left and right adjoints (coinvariants and invariants under a pro-p group, with p invertible in k). Hence W is projective in Rep_ω(G_x) if and only if it is projective over A_x. For ℓ ∤ |Γ_x|, A_x is semisimple by Maschke's theorem for twisted group algebras. ∎

**Theorem E2 (PROVED MODULO CI).** Let O = W(k) and K = Frac(O). If W lifts to an O-free G_x-module W̃ with W̃ ⊗ k ≅ W (for example, if W is projective over A_x), then π̃ = cInd_{G_x}^G(W̃ ⊗ K) is an irreducible cuspidal K̄-representation. Its lattice cInd W̃ reduces to π.

*Proof.* Cuspidality holds because matrix coefficients are compactly supported modulo Z. Suppose L′ ⊂ L = cInd W̃ is a saturated G-stable sublattice. Then L′/ℓ ↪ π, so either L′/ℓ = π or L′/ℓ = 0. For K′ pro-p open, L^{K′} = ⊕_{G_x g K′} W̃^{G_x ∩ gK′g^{−1}} has only finitely many nonzero summands. A summand vanishes exactly when its reduction does (invariants under pro-p groups commute with reduction), and π^{K′} is finite-dimensional. So L^{K′} is finitely generated, and Nakayama's lemma applied to L′^{K′} + ℓL^{K′} = L^{K′} gives L′ = L or L′ = 0. Hence π̃ is irreducible. ∎

## F. A single-orbit character formula (PROVED MODULO CI)

For regular elliptic γ the fixed set X^γ is compact (Schneider–Stuhler), so G·x ∩ X^γ is finite. The Frobenius formula for cInd_{G_x}^G W reads Θ_π(γ) = Σ_{y ∈ G·x, γy = y} tr(γ | W_y). Hence Θ_π(γ) = 0 unless γ fixes a point of the canonical orbit, and |Θ_π(γ)| ≤ dim W·#(G·x ∩ X^γ) when ω is unitary. Integrality of these values when ω has finite order was already known from the Schneider–Stuhler character formula, so we do not claim it.

---

## What CI makes unconditional, and what it does not

| Consequence | Status given CI |
|---|---|
| The compact induction conjecture (Kutzko; Schneider's formulation) for all G and all p | follows (it is CI) |
| [G, π]_G-types for every supercuspidal inertial class (manuscript, Corollary 1.2) | follows |
| Refinement of unrefined minimal K-types at r > 0 | follows for tamely ramified G at every p (C1); open for wild G, where (12.1) is the intrinsic substitute |
| Cuspidal k-types in the sense of Henniart–Vignéras for all G (k any field, char ≠ p) | follows |
| Formal-degree lattice D_G^{−1}ℤ_{>0} | follows (A2) |
| Types for non-cuspidal Bernstein components (G-covers) | **not implied**. Known for GL_n (Bushnell–Kutzko), inner forms of GL_n (Sécherre–Stevens), classical groups with p odd (Miyauchi–Stevens), and tame G with p ∤ \|W\| (Kim–Yu, with exhaustion by Fintzen). Open in general |
| Exhaustion by Yu's construction when p divides \|W\| | **not implied**. CI is non-explicit, and Yu's construction does not reach wild supercuspidals |
| Bernstein decomposition over ℂ | already known (Bernstein); CI adds only the type form of supercuspidal blocks |
| ℤ[1/p]- or ℤ_ℓ-block decomposition | **not implied**. Known in tame cases (Dat–Fintzen). Uniqueness of supercuspidal support can fail mod ℓ (Dudas) |
| Local Langlands parameters | **not implied**. CI gives no parameter |
| Existence of cusp forms with prescribed supercuspidal local components | already known without CI (pseudo-coefficients and the simple trace formula or Poincaré series; see e.g. Shin). CI only makes the test function explicit: the idempotent of (G_x, W) |
| Mod-ℓ projectivity criterion and lifting of projective cuspidals | follows (E1, E2) |

## Version history of the manuscript (nine public versions)

The order is: Induction-and-collapse (12 Dec), CI-rewrite-0, CI-one-orbit-10, CI-induction-20, 30, 40, 50, 60, 70.

| Version | Main change | Added | Dropped or weakened |
|---|---|---|---|
| Induction-and-collapse | ℂ-coefficients, supercuspidal, unitary (Hermitian) method, hypothesis H(m), "first facet" identity | Elementary collapse theorem (after barycentric subdivision; on the original building without inversions); obstruction for a simple supercuspidal of PGL_4(ℚ_3); dichotomy theorem 9.1 (compact induction or a nonzero proper Jacquet module, for any unitary irreducible); quaternion counterexample to the KZ form | — |
| rewrite-0 | depth parameters on simple roots | "assign different depths to the simple roots" | abstract softened to "present an argument" |
| one-orbit-10 | successive minima and markings; at most n steps | **Corollary 8.6: minima lie in N^{−1}ℤ**; collapse obstructions "in every residue characteristic" (PGL_4 for p odd, PGL_6 for p = 2); twist remark; Example 10.8 (SL_2 × SL_2, where permuting the simple-root depths kills the stalk) | — |
| 20 | consistent systems of idempotents (Meyer–Solleveld), purification | Hecke-idempotent form; "on a tree at most one step" | **collapse theorem, PGL obstructions and rationality all removed**; quaternion counterexample replaced by the GL_2 observation |
| 30 | k-coefficients (char ≠ p), cuspidal rather than supercuspidal | Corollary 1.2 (types and refinement of unrefined minimal K-types), stated unconditionally; naturality | "tree" remark gone |
| 40 | localization language | Appendix A (finite cyclic covers) | — |
| 50 | purity near a point, propagation along a flat | — | — |
| 60 | purified projections, convexity section | Moy–Prasad pairing cited for refinement | — |
| 70 | new title; §§6–12 reorganized | (12.1) proved unconditionally; AI declaration | **refinement at r > 0 made conditional on the "pairing hypothesis"** |

Dropped claims treated as open problems here:

- Rationality (Cor 8.6 of v10): recovered for the v70 recursion as D1.
- Tree bound (v20): recovered as D2.
- KZ counterexample (v0, v10): restored and sharpened as B2 and B3.
- Unconditional refinement (v30–v60): recovered for tame G as C1. It remains open for wildly ramified G.
- The elementary collapse theorem and the PGL_4(ℚ_3), PGL_4 and PGL_6 obstructions are absent from versions 20–70 and are not reproved here. Their exact range (which (G, π) admit equivariant collapse on the original building) remains open.
- The dichotomy of v0 Theorem 9.1, for irreducible representations that are not supercuspidal, was not carried to k-coefficients. Open question: does the v70 recursion, run on an arbitrary irreducible k-representation, stop either at a single orbit or with a nonzero proper Jacquet module?

## Connections with other topics

We looked for bridges to Fedor Manin's extension and mapping-space problems and to the Selberg class (non-unique factorisation, GRH failure above degree 80/19). **We found no genuine bridge.** The only contact is that cuspidal automorphic representations of GL_n with a supercuspidal component at v have local L-factor 1 at v (Godement–Jacquet), which is independent of CI. We record this negative result deliberately.

## Open questions

1. (B4) Is there a supercuspidal that is stable under X_nr(G)^Z, with B_x not cyclic, but that is not induced from any KZ?
2. Prove or refute the profile conjecture P, even for GL_n, where Bushnell–Kutzko simple strata give a candidate.
3. Find optimal values of D_G and N_G. Does N_G divide a fixed power of D_G, and is the iterated Cramer bound in D1 far from sharp?
4. For wildly ramified G, does every type contain a character satisfying (12.1) whose Lie-algebra dual coset is nonnilpotent for some substitute pairing (for example via Kaletha–Prasad's wild tori)?
5. Do the depth sequence and profile determine the Bernstein-centre support of the block, given the finite datum (G_x, W)?

## Credits

- **Theorem CI** and all of its internal lemmas cited here (Definition 2.4, Definition 2.5, Lemma 2.6, Definition 6.4, Lemma 6.5, Proposition 6.7, Proposition 10.3, Theorem 11.8, Proposition 12.1, Corollary 1.2, (12.1), Appendix A): M. H. Weissman, *Cuspidal representations of p-adic groups are compactly induced*, manuscript, github.com/MartyWeissman/compact-induction-theorem, version CI-induction-70 (18 Dec 2026). Earlier versions: Induction-and-collapse, CI-rewrite-0, CI-one-orbit-10, CI-induction-20 to 60, same repository. The manuscript states it was developed with substantial AI assistance and is still being revised.
- Moy–Prasad (filtrations, unrefined minimal K-types, depth rationality); Bruhat–Tits; Kaletha–Prasad, *Bruhat–Tits Theory* (Moy–Prasad isomorphism, wild tori); Adler; Yu (tame supercuspidals, smooth models); Fintzen (exhaustion); Kim–Yu (tame types); Bushnell–Kutzko (GL_n, types); Sécherre–Stevens; Stevens; Miyauchi–Stevens; Schneider–Stuhler (sheaves, character formula, compact fixed sets); Meyer–Solleveld (consistent systems); Henniart–Vignéras (mod-ℓ types); Dat–Fintzen; Dudas; Gross–Reeder and Knightly–Li (simple supercuspidals); Harish-Chandra (Frobenius character formula); Bushnell–Henniart (GL(2)); Hiraga–Ichino–Ikeda and Gan–Ichino (formal degree conjecture); Shin (automorphic Plancherel density); Johnson–Weissman (collapse, KZ form); Kempf–Rousseau; Godement–Jacquet; Bernstein.
- The consequences A1–F1, the version comparison and Conjecture P are new in this note, with the statuses given above.
