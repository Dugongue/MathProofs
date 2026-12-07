# Smooth solutions in one complex variable, all fibre dimensions: proofs

Informal written proof, not independently audited.

## 0. Setting

C^∞(C) is the ring of smooth complex-valued functions on C = R², with the constant z. A system P_1, …, P_s ∈ Q̄[z, u_1, …, u_m] defines V ⊂ C × C^m and f(z, u) = z; solutions are sections of f. We use the repository packages

- [HG] SmoothSectionsHolomorphicGermCriterion: a finite set B ⊂ C (atypical values) over whose complement f is a Thom–Mather trivial stratified submersion (Whitney stratification by Zariski-locally-closed strata, applied to a compactification); the criterion (HG); its necessity (Thm 3.1) and decidability (Thm 4.1); local equivalence of C^∞, C^ω, holomorphic, formal and algebraic germs with the same branch classes (Cor. 2.2).
- [F1] SmoothSolutionsFibreDimensionOne: Theorem 1 there proves the following smoothing statement for every algebraic family of generic fibre dimension ≤ 1 (the proof uses only: normalisation, algebraic Sard, Thom–Mather triviality off a finite set; it does not use that the coefficients are algebraic numbers):

**Lemma R.** Let B' ⊂ C be finite and contain the atypical values of the family, Y = C ∖ ∪_{b∈B'} D_b (open discs, pairwise disjoint closures), A ⊂ Y the union of closed annuli A_b around the holes (inner boundary ∂D_b), and s a continuous section over Y which is holomorphic on a neighbourhood of A. Then there is a C^∞ section over Y equal to s on a neighbourhood of a slightly smaller union of annuli.

[HG] reduced decidability of H10 over C^∞(C) to Lemma R for V itself (in the form: s equal to holomorphic germs h_b on the annuli). [F1] proved it in fibre dimension ≤ 1. Here we remove the dimension restriction by reducing to [F1]: a continuous section of V can be traded for a continuous section of an auxiliary algebraic subfamily W ⊂ V of fibre dimension ≤ 1, built so that W sees every connected component of every regular fibre of V connectedly.

## 1. Two algebraic lemmas

Let K = C(z), K̄ an algebraic closure, V_K̄ the geometric generic fibre. Regular fibres means V_z, z ∉ B. For z ∉ B, π_0(V_z) (classical topology; equal to the Zariski connected components for complex algebraic sets) is locally constant in z by Thom–Mather triviality, so the *sheets* — pairs (z, c), c a component of V_z — form a finite covering Sh → C ∖ B.

**Lemma 1.1 (holomorphic branches through a given sheet).** For each z_0 ∉ B and each component c of V_{z_0} there is an irreducible algebraic curve Γ ⊂ V, finite and dominant over C near z_0, with a holomorphic branch over a disc around z_0 passing through c at z_0.

*Proof.* Pick v ∈ c and let S be the stratum through v; S is a locally closed algebraic manifold, dim S = d + 1, and f|S is a submersion with fibre dimension d. Let L ⊂ C^m be a generic affine subspace of codimension d through the u-coordinate of v, and Λ = C × L. Generic L is transverse to T_v S and T_v L ∩ T_v S_{z_0} = 0; hence near v, S ∩ Λ is a smooth complex curve on which df ≠ 0, i.e. the graph of a holomorphic map on a disc around z_0. Near v, S is open in its closure, so the germ of cl(S) ∩ Λ at v is this curve, and the irreducible component Γ of cl(S) ∩ Λ through v is an algebraic curve contained in V. ∎

For an irreducible horizontal algebraic curve Γ ⊂ V let R_Γ ⊂ C be the finite set consisting of B, the branch points of Γ → C, and the points over which Γ → C is not finite (poles). Over C ∖ R_Γ, Γ is a finite étale cover and each of its branches lies in one sheet; the induced map of finite coverings Γ|_{C∖R_Γ} → Sh is open and closed, so its image is a union of connected components of Sh|_{C∖R_Γ}.

**Corollary 1.2 (a covering family of curves).** There are finitely many irreducible horizontal algebraic curves Γ_1, …, Γ_N ⊂ V such that for every z_0 ∈ C ∖ B and every component c of V_{z_0}, some Γ_i has a holomorphic branch over a disc around z_0 passing through c.

*Proof.* For each connected component O of Sh choose by Lemma 1.1 a curve Γ_O through a sheet of O; by the remark it has holomorphic branches through every sheet of O over every z ∉ R_{Γ_O}. The exceptional set ∪_O R_{Γ_O} ∖ B is finite; for each of its points q and each component c of V_q add a curve from Lemma 1.1. ∎

**Lemma 1.3 (connecting configuration).** Let Γ_1, …, Γ_N ⊂ V be irreducible horizontal algebraic curves. There is a closed algebraic subset W ⊂ V with all fibres over a dense open of C of dimension ≤ 1, containing every Γ_i, and a finite set E ⊂ C, E ⊇ B, such that for every z ∉ E and every connected component c of V_z, the set W_z ∩ c is non-empty and connected.

*Proof.* Each Γ_i has generic point a K̄-point of V_K̄; let S_0 be the finite set of all these points and all their Gal(K̄/K)-conjugates. Add, for every connected component Q of V_K̄ not meeting S_0, one K̄-point of Q together with its conjugates; call the result S (finite, Galois-stable, meeting every Q).

Each connected component Q of V_K̄ is a connected affine algebraic set over an algebraically closed field, so any two of its points are joined by a chain of irreducible curves (in an irreducible variety any two points lie on an irreducible curve, e.g. Mumford, *Abelian varieties*, §6, Lemma; in a connected one, pass between irreducible components through common points). Choose one representative Q in each Galois orbit of components and a finite union D_Q of irreducible curves in Q, connected, containing S ∩ Q. Let D be the union of all Galois conjugates σ(D_Q) and S. For each component Q', D ∩ Q' is the union of the σ(D_Q) with σ(Q) = Q' and of S ∩ Q'; each such σ(D_Q) is connected and contains σ(S ∩ Q) = S ∩ Q' ≠ ∅, so D ∩ Q' is connected. D is a finite union of curves and points, Galois-stable, hence the base change of a closed K-subscheme D_K ⊂ V_K. Let W be the Zariski closure of D_K in C × C^m; W ⊂ V, W ⊇ Γ_i (Γ_i is the closure of its generic point), and the generic fibre of W has dimension ≤ 1.

Spreading out: there are a dense open U ⊂ C ∖ B, a finite étale U' → U and a U-morphism V_U → U' with geometrically connected fibres, the fibre of V_U → U' over a point of U' above z being a connected component of V_z (π_0 of the fibres of a morphism of finite type is a finite étale sheaf over a dense open of an integral base: EGA IV_3, 9.7.7–9.7.8; Stacks Project, More on Morphisms, section "Connected components of fibres"). The generic fibres of W_U → U' are the sets D ∩ Q' (over the generic points of U'), geometrically connected and non-empty; by constructibility of geometric connectedness and non-emptiness of fibres (EGA IV_3, 9.7.7) the fibres of W_{U''} → U'' are connected and non-empty over a dense open U'' ⊂ U'. Let E be B together with C ∖ (image of U''), finite. ∎

## 2. Lemma R in every fibre dimension

**Theorem 1.** Lemma R holds for every system (any generic fibre dimension), in the form used by [HG]: B' = B and s equal on the annuli to holomorphic section germs h_b which are algebraic (branches of algebraic curves).

*Proof.* Let Γ_b ⊂ V be the irreducible algebraic curve of which h_b is a branch, and Γ_1, …, Γ_N the curves of Corollary 1.2. Apply Lemma 1.3 to all of them; this gives W and E. Let B_W be the finite set consisting of E and the atypical values of the family W → C (Thom–Mather for W). W has generic fibre dimension ≤ 1.

*Step 0: shrink the annuli.* B_W is finite, so we may replace each A_b = {r_1 ≤ |z − b| ≤ r_2} by a thinner closed annulus A'_b ⊂ A_b whose radii avoid {|p − b| : p ∈ B_W}; points of B_W inside the inner circle of A'_b lie in the new hole D'_b; s = h_b on the region between the old and new inner circles, and at the end we glue with h_b there (h_b is holomorphic on the closed outer disc). From now on Y and A denote the new region and annuli; then B_W ∩ A = ∅.

*Step 1: new holes at the remaining bad points.* Let P = B_W ∩ Y (finite, each p ∈ P is a regular value for V). For p ∈ P let c_p be the component of V_p containing s(p). By Corollary 1.2 there is a curve Γ_i ⊂ W with a holomorphic branch h_p over a closed disc D̄_p around p passing through c_p; shrink D̄_p so that the discs are disjoint, avoid A, and h_p(z) lies in the component of V_z containing s(z) for z ∈ D̄_p (both are continuous in z and components are locally constant over C ∖ B). Let A_p = D̄_p ∖ D_p^½, Y' = Y ∖ ∪_p D_p^½, A' = A ∪ ∪_p A_p. Over Y', W is Thom–Mather trivial, hence a Hurewicz fibration, and V is as well.

*Step 2: a section of W over annuli and a tree.* Put σ = h_b on A_b and σ = h_p on A_p; these are sections of W (Γ_b, Γ_i ⊂ W). Choose a tree T of disjoint embedded arcs in Y' joining the outer circles of all annuli of A' (B_W ∩ Y' = ∅ already). For an arc γ from z_1 ∈ ∂A_x to z_2 ∈ ∂A_y: σ(z_1) and s(z_1) lie in the same component of V_{z_1} (equal if x = b; by the choice of h_p if x = p), similarly at z_2, and s|γ joins s(z_1) to s(z_2). Since V|γ ≅ γ × F, the points σ(z_1), σ(z_2) lie in the same path component of V|γ. As W|γ ≅ γ × F_W and, for z ∈ γ (z ∉ E), W_z ∩ c is connected for each component c of V_z, the components of W|γ inject into those of V|γ; hence σ(z_1), σ(z_2) lie in the same component of W|γ, and there is a continuous section of W over γ joining them. This defines a continuous section σ of W over A' ∪ T.

*Step 3: extension.* Y' is C minus finitely many disjoint open discs, A' consists of closed collars of the holes and T is a tree of arcs joining them; A' ∪ T is a strong deformation retract of Y'. Since W|Y' → Y' is a fibration, σ extends to a continuous section of W over Y' (relative homotopy lifting for the pair (Y', A' ∪ T)).

*Step 4: smoothing in W.* Apply Lemma R for W (Theorem 1 of [F1]; W has generic fibre dimension ≤ 1, its atypical values lie in B_W, all of which are inside holes of Y'; σ is holomorphic on A'). This gives a C^∞ section σ' of W over Y' equal to h_b, h_p near slightly smaller annuli.

*Step 5: fill the holes.* Put σ' = h_p on D_p^½ (holomorphic, values in W ⊂ V) and, in the application, h_b on the inner discs. The result is a C^∞ section of V over Y equal to s = h_b near smaller annuli. ∎

Remarks. (i) The homotopy class of the original section s is not preserved in general, and is not needed: [HG] and [F1] use Lemma R only in existence form. (ii) The chains of strata X ⊂ cl Y_1 ⊂ cl Y_2 and the triple junctions that made the direct approach hard never occur: all stratum changes happen inside W, whose fibres are curves, where [F1] handles them with flat radial departures in the normalisation. (iii) The extra bad points P of W are harmless because the covering curves of Corollary 1.2 provide holomorphic sections of W at every regular value of V, in every component.

## 3. Consequence

**Theorem 2.** For every system over Q̄[z] (any number of unknowns, any fibre dimension):

 solvable in C^∞(C) ⇔ (HG).

Hence Hilbert's tenth problem for C^∞(C) with the constant z (coefficients in Q̄[z], in particular the language {0, 1, +, ·, z}) is decidable.

*Proof.* ⇒ is [HG] Theorem 3.1. ⇐: let c be as in (HG). For each b ∈ B the class τ_b(c) is reached by a holomorphic germ, hence (by [HG] Cor. 2.2 and the yes-search in the proof of [HG] Theorem 4.1: any germ with the same N-jet, N large, has the same class, and an algebraic solution with that jet exists by Artin's approximation theorem) by an algebraic germ h_b, holomorphic on a closed disc D̄_b. The continuous construction of the package ContinuousComplexFunctionsOneVariable (§4, Sufficiency) gives a continuous section s on Y = C ∖ ∪ D_b^½ equal to h_b on the annuli. Theorem 1 gives a C^∞ section equal to h_b near smaller annuli; glue with h_b. Decidability: (HG) is decidable ([HG] Theorem 4.1). ∎

Combined with [HG]: for every system, C^∞-solvability is decided by holomorphic (equivalently algebraic, formal) germs at the finitely many atypical points plus the continuous transport condition. In particular, C^∞(C)-solvability and continuous solvability with holomorphic germs at B coincide.

## 4. Points to check

1. Lemma 1.3 uses the generic-fibre constructibility statements of EGA IV_3 §9.7 for the morphism to the finite étale "sheet" cover; we did not write out the construction of U' (the Stein-type factorisation of π_0 over a dense open).
2. Step 3 uses relative homotopy lifting for a locally trivial (hence Hurewicz) fibration over the noncompact surface Y' and a strong deformation retraction onto A' ∪ T; standard.
3. [F1] Theorem 1 is applied to W, a variety over C rather than Q̄, and with holomorphic (algebraic) data on all annuli, including annuli where the data is a branch of a 0-dimensional stratum (handled in [F1] by putting that annulus into the region where the section follows the branch).

## 5. What remains

- C^ω: (HG) for some horizontal irreducible component is necessary ([HG] Prop. 6.1); sufficiency for singular generic fibres is open (gluing without partitions of unity).
- C^k for finite k ≥ 1.
- Complexity of the decision procedure (it is a parallel search in [HG] Theorem 4.1, with no explicit bound).

## 6. Cited, not reproved

Thom–Mather isotopy lemmas; Whitney stratifications with algebraic strata; EGA IV_3 §9.7 (constructibility of geometric connectedness / number of geometric connected components of fibres); chains of curves through points of a connected variety (Mumford, Abelian Varieties §6); Artin approximation (1968, 1969); homotopy lifting for locally trivial fibrations. Repository packages: SmoothSectionsHolomorphicGermCriterion, SmoothSolutionsFibreDimensionOne, ContinuousComplexFunctionsOneVariable.
