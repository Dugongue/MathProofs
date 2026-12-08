# Oka fibres and semi-abelian torsors carry no rigid entire witnesses: proofs

Informal written proof, not independently audited.

## 0. Setting

O = O(C) is the ring of entire functions of z, M its fraction field, K = C(z). A system S ⊂ Q̄[z][x_1, …, x_n] has *witnesses* p ∈ O^n. For a witness p let V = V_p ⊂ A^n_K be its Zariski closure over K; evaluation K[V] → M, f ↦ f(p), is injective. A witness is *rigid at (Σ, N) in f ∈ K[V]* (Σ ⊂ C finite, N ≥ 0) if every witness p′ whose closure is contained in V and whose coordinates have the same N-jets as those of p at every point of Σ satisfies f(p′) = f(p). f is *transcendental* if f(p) ∉ K.

(F1) K is algebraically closed in M (a meromorphic function algebraic over C(z) is rational). Hence K is algebraically closed in K(V) ⊂ M, so V_K is geometrically irreducible.

By the exponential criterion (package `ExponentialsAndTorusFibresOverEntireFunctions`, Theorem 1), a Diophantine definition of E = {(c, e^{cz}) : c ∈ C} over O would make Hilbert's tenth problem over O undecidable, and every witness over (c, e^{cz}), c ≠ 0, would have to be rigid at Σ = {0}, N = 0 in the coordinate e^{cz} (package `SplitGroupActionsAndRigidEntireWitnesses`, Corollary D). This package proves two no-go theorems for such witnesses.

Cited inputs, stated as in the sources (or as quoted in the repository package `EntireSolutionsInSprayFibredFamilies`, marked "used as cited" where we did not reopen the source):

(I1) **Forstnerič, Forum Math. 15 (2003), Theorem 2.1** (single-valued case), as quoted in `EntireSolutionsInSprayFibredFamilies`: let X be an irreducible Stein space, h : Z → X a holomorphic map of complex spaces, X_0 ⊂ X a closed complex subvariety containing the image of the ramification locus of h, and suppose h is an elliptic submersion over X ∖ X_0 (fibre-dominating sprays over a neighbourhood of each point of X ∖ X_0). If F : X → Z is a continuous section holomorphic in a neighbourhood of X_0, then F is homotopic, through continuous sections holomorphic near X_0 and tangent to F to any prescribed finite order along X_0, to a holomorphic section. Used as cited.

(I2) Resolution of singularities in characteristic 0 (Hironaka): a proper birational morphism ϖ : Ṽ → V from a smooth variety, an isomorphism over the regular locus.

(I3) Steinberg's theorem: for a perfect field of cohomological dimension ≤ 1, H¹(K, L) = 0 for every connected linear algebraic group L (J.-P. Serre, *Galois Cohomology*, III.2.3). K = C(z) has cohomological dimension 1 (Tsen).

(I4) The coset theorem of `EntireSectionsOfTwistedToriAreCosets`: for every algebraic torus T over K, the Zariski closure over K of an entire section of T is t·T′, with T′ a K-subtorus and t ∈ T(K).

(I5) Bloch–Ochiai–Kawamata: the Zariski closure of the image of a holomorphic map C → A into a complex abelian variety is a translate of an abelian subvariety. Noguchi–Winkelmann–Yamanoi (Acta Math. 188 (2002)): a holomorphic map f : C → A with Zariski-dense image meets every non-empty effective divisor of A in infinitely many points (consequence of their second main theorem with truncation, N_1(r, f^*D) ≥ (1 − ε)T_f(r) outside an exceptional set, and T_f(r)/log r → ∞ for non-constant f, since a non-constant f does not extend meromorphically to P¹: A contains no rational curves). Used as cited, in the same form as in `SplitGroupActionsAndRigidEntireWitnesses`, Theorem C.

Spray-fibred is used exactly as in `EntireSolutionsInSprayFibredFamilies`, Definition 0.1: a variety W → A¹ (over C) is *spray-fibred* if there is a finite set B such that W is smooth over C ∖ B with connected fibres, and every point of C ∖ B has a neighbourhood U over which W_U → U admits a fibre-dominating spray (a holomorphic vector bundle E → W_U and a holomorphic map s : E → W_U preserving fibres, s(0_w) = w, ds_{0_w}(E_w) = T_w(W_{f(w)})).

## 1. The Oka no-go theorem

**Theorem 1.** Let p be a witness with closure V, and let ϖ : Ṽ → V be a resolution of singularities of V (viewed as a variety over C fibred over A¹ by z, after clearing denominators of the K-equations of V). If Ṽ → A¹ is spray-fibred, then for every finite Σ ⊂ C, every N ≥ 0 and every transcendental f ∈ K[V] there is a witness p′ with closure contained in V, the same N-jets as p on Σ, and f(p′) ≠ f(p). In particular p is rigid in no transcendental function.

*Proof.* *Lift.* The set T = {z : p(z) ∈ Sing V} is discrete, because p is a generic point of V over K (some equation of Sing V does not vanish at p). On C ∖ T put p̃ = ϖ^{-1} ∘ p; near a point of T, ϖ is proper, so p̃ is locally bounded in local embeddings and extends holomorphically (Riemann extension). So p̃ : C → Ṽ is a holomorphic section with ϖ ∘ p̃ = p. Conversely, ϖ ∘ q is an entire point of V, hence a witness with closure ⊂ V, for every holomorphic section q of Ṽ → C.

*Choice of a point to move.* Let B be the finite set of the spray-fibred hypothesis, enlarged by Σ, by the finitely many poles of the coefficients of f, and by the finitely many z for which f restricted to the fibre V_z is constant. The last set is finite: f ∉ K and V_K is geometrically irreducible (F1), so f is non-constant on V_{K̄}, hence f : V → A¹_K is dominant and f|V_z is non-constant for all z outside a finite set (constructibility). Fix z_1 ∉ B. Since ϖ is surjective, f ∘ ϖ is non-constant on the fibre Ṽ_{z_1}, which is a connected complex manifold; pick y ∈ Ṽ_{z_1} with f(ϖ(y)) ≠ f(p(z_1)).

*A continuous section.* Enlarging B finitely, Ṽ → C ∖ B is a C^∞ locally trivial fibration (Verdier; Thom–Mather; as in `EntireSolutionsInSprayFibredFamilies` §3). Let D = {|z − z_1| ≤ r} ⊂ C ∖ B be a closed disc with a C^∞ trivialisation Ṽ_D ≅ D × Y, Y connected, and write p̃(z) = (z, φ(z)) on D. Since Ṽ → C is a submersion at y, there is a holomorphic local section σ through y, σ(z_1) = y; shrinking, σ is defined on {|z − z_1| ≤ r/2}, σ(z) = (z, ψ(z)). The loops φ|_{|z − z_1| = r} and ψ|_{|z − z_1| = r/2} in Y are both null-homotopic (they extend over discs) and Y is path-connected, so they are freely homotopic; a free homotopy H : S¹ × [r/2, r] → Y between them defines F on the annulus r/2 ≤ |z − z_1| ≤ r by F(z) = (z, H(arg z, |z − z_1|)). Put F = σ on |z − z_1| ≤ r/2 and F = p̃ outside D. F is a continuous section of Ṽ → C, equal to p̃ near B, holomorphic near z_1, with F(z_1) = y.

*Oka principle.* Apply (I1) with X = C, X_0 = B ∪ {z_1} (a finite set), Z = Ṽ, h the projection: h is a submersion over C ∖ B with fibre-dominating sprays, hence an elliptic submersion over X ∖ X_0, and the ramification locus of h lies over B. F is holomorphic near X_0. So there is a holomorphic section q, tangent to F to order N along X_0. Then q ≡ p̃ to order N at every b ∈ B ⊇ Σ, hence the coordinates of p′ := ϖ ∘ q have the same N-jets as those of p on Σ (ϖ is holomorphic), and q(z_1) = F(z_1) = y. So f(p′)(z_1) = f(ϖ(y)) ≠ f(p)(z_1) (z_1 is not a pole of the coefficients of f). p′ is a witness of S, since S vanishes on V. ∎

Remark. Only fibres over C ∖ B matter, and B may be any finite set; ramified fibres, singular fibres and the jets at Σ impose nothing. The theorem is a statement about the closure V alone, so it applies to every system whose witness has closure V.

**Corollary 2 (families that are Oka after a finite twist).** Let p be a witness with closure V and suppose there are a finite extension L/K and a finite set B ⊂ C, containing the branch points of L, such that V is smooth over C ∖ B with connected fibres and one of the following holds:
 (a) V_L ≅ Y_L for a smooth affine variety Y over C that is elliptic in Gromov's sense: for example C^k, (C^*)^k, a homogeneous space of a complex linear algebraic group, or any smooth flexible affine variety (flexible ⇒ elliptic: Arzhantsev–Flenner–Kaliman–Kutzschebauch–Zaidenberg, Duke Math. J. 162 (2013), used as cited);
 (b) the coordinate ring of V_L, localised at finitely many z-values, carries finitely many locally nilpotent derivations over L ⊗ C[z, 1/ℓ] whose vector fields span the vertical tangent space at every point of every fibre over C ∖ B.
Then p is rigid in no transcendental function, at any (Σ, N). In particular no witness of a Diophantine definition of E has such a closure.

*Proof.* Enlarge B so that the K-isomorphism (resp. the derivations) has no poles and V is smooth over C ∖ B; then Ṽ = V over C ∖ B (the resolution is an isomorphism over the regular locus), and the fibres of Ṽ over C ∖ B are those of V. Over a small disc U ⊂ C ∖ B, L is unramified, so a branch of each generator of L over K is holomorphic on U. In case (a) the isomorphism V_L ≅ Y_L specialises to a holomorphic trivialisation V_U ≅ U × Y; pulling back a dominating spray of Y gives a fibre-dominating spray. In case (b) the derivations specialise to complete holomorphic fibre-tangent fields θ_1, …, θ_k on V_U (flows of locally nilpotent fields are polynomial in time, hence complete); s(t, w) = φ^1_{t_1} ∘ ⋯ ∘ φ^k_{t_k}(w) on the trivial bundle V_U × C^k has ds_{0_w}(e_i) = θ_i(w), so it is fibre-dominating. So V is spray-fibred and Theorem 1 applies. For E: Corollary D of `SplitGroupActionsAndRigidEntireWitnesses`. ∎

What Corollary 2 recovers and adds.
- It recovers, by one argument, the non-rigidity of split and twisted homogeneous spaces and quadrics (`TwistedFormsAndRigidEntireWitnesses`, Corollary 2), of twisted Danielewski surfaces x y = p(z, w) twisted by u² − d v² with p(z, ·) squarefree, and of the norm-form Danielewski varieties with generically smooth fibres (`NormFormDanielewskiEntireWitnesses`, whose explicit norm splitting also covers the remaining cases).
- It adds: every K-form of a smooth flexible affine variety, and every twisted family whose split symmetries (after a finite extension of K) give complete vector fields spanning the fibres, whether or not those symmetries generate an algebraic group over K. This answers, for the fibrewise flexible class, the question of whether twisted forms of flexible varieties whose split symmetries are not algebraic over K can carry rigid witnesses: they cannot.
- It does not cover twisted forms of non-flexible varieties such as the Koras–Russell cubic x + x²y + s² + t³ = 0 (its locally nilpotent fields vanish along x = 0). The split form is excluded by the algebraic argument of `SplitGroupActionsAndRigidEntireWitnesses` (Proposition B2); we do not know whether the Koras–Russell cubic is elliptic or Oka, and twisted forms of it remain open.

Consequence. A rigid witness must have a resolved closure Ṽ that is not spray-fibred, on top of the earlier conditions (trdeg ≥ 2, not monomial, line, torus or twisted torus type; not hyperbolic under the family big Picard hypothesis). So its fibres must be neither Gromov-elliptic in this sense nor (conditionally) hyperbolic.

## 2. Semi-abelian families with a torsor divisor

Let G be a semi-abelian group scheme over K: a commutative K-group with an exact sequence 0 → T → G → A → 0, T a K-torus (split or not), A an abelian variety over K, π : G → A. Let D_A ⊂ A be an effective divisor over K with A ∖ D_A affine, and put

 X := π^{-1}(A ∖ D_A) = G ∖ π^{-1}(D_A).

X is affine (π is affine, being a T-torsor) and T acts on X by translation over K, with K[X]^T = K[A ∖ D_A].

**Hypothesis (R).** Every point s ∈ (A ∖ D_A)(M) whose coordinates (for one, hence every, closed K-embedding of A ∖ D_A in affine space) are meromorphic on C with finitely many poles lies in (A ∖ D_A)(K).

Remark on (R). Multiplying the coordinate functions g_i by a polynomial ℓ(z) is a K-isomorphism onto a new affine model in which s has entire coordinates; so (R) says that entire points of the family A_z ∖ D_{A,z} are K-rational. For D_A ample the fibres are Kobayashi hyperbolic (by (I5): an entire curve in A_z ∖ D_{A,z} has Zariski closure a translate of an abelian subvariety disjoint from the divisor, impossible in positive dimension because a positive-dimensional complete variety is not contained in the affine A_z ∖ D_{A,z}). So (R) is an instance of the family big Picard hypothesis "entire sections of hyperbolic fibrations are algebraic" named in `ExponentialsAndTorusFibresOverEntireFunctions`, Corollary 5.

**Lemma 3.** (R) holds unconditionally when A and D_A are constant, i.e. A = A_0 ⊗ K and D_A = D_0 ⊗ K for a complex abelian variety A_0 and an effective divisor D_0 with A_0 ∖ D_0 affine.

*Proof.* Let s be as in (R), with coordinates g_i(s) meromorphic with finitely many poles, g_i ∈ C[A_0 ∖ D_0]. The map z ↦ (g_i(s(z)))_i is meromorphic into affine space, hence holomorphic into projective space, landing in the closure of the image of A_0 ∖ D_0. Composing with the birational inverse to A_0 and using that a meromorphic map from a one-dimensional complex manifold to a projective variety is holomorphic, s extends to a holomorphic map ŝ : C → A_0 with ŝ^{-1}(D_0) contained in the finite pole set. By (I5) the Zariski closure of ŝ(C) is a + H, H an abelian subvariety. If dim H > 0, then a + H ⊄ A_0 ∖ D_0 (a positive-dimensional complete variety in an affine variety), so D_0 ∩ (a + H) is a non-empty effective divisor of a + H, and ŝ, Zariski dense in a + H, meets it infinitely often by (I5): contradiction. So H = 0, ŝ is constant, and s ∈ A_0(C) ⊂ (A ∖ D_A)(K). ∎

**Theorem 4.** Assume (R). Let p be a witness whose closure V lies in X. Then p is rigid in no transcendental function, at any (Σ, N).

*Proof.* Let g_1, …, g_m generate K[A ∖ D_A] = K[X]^T. They are polynomials in the coordinates of X with coefficients in K, so g_i(p) is meromorphic with finitely many poles; s := π(p) ∈ (A ∖ D_A)(M) has these coordinates. By (R), s ∈ (A ∖ D_A)(K). Hence V ⊂ P_s := π^{-1}(s), a closed K-subvariety of X which is a T-torsor over K. By (I3), P_s has a K-point t_0, and τ ↦ τ·t_0 is a K-isomorphism T → P_s. In the closed embedding of P_s given by the coordinates of X, p is an entire section of the K-torus P_s ≅ T, so by (I4) its closure is V = t·T′ for a K-subtorus T′ ⊂ T and t ∈ P_s(K). T′ acts on V over K, and K[V]^{T′} = K (over K̄ the action is simply transitive). So every transcendental f ∈ K[V] is not T′-invariant, and Theorem 1 of `TwistedFormsAndRigidEntireWitnesses` (connected linear K-groups acting on V move every non-invariant function while fixing jets at any finite set) gives the conclusion. ∎

**Corollary 5.** If A and D_A are constant (G arbitrary: the torus may be twisted and the extension class may vary), no witness with closure in G ∖ π^{-1}(D_A) is rigid in a transcendental function; such closures cannot carry witnesses of a Diophantine definition of E. For non-constant (A, D_A) with D_A ample the same holds under the family big Picard hypothesis.

*Proof.* Lemma 3 and Theorem 4; for E, Corollary D of `SplitGroupActionsAndRigidEntireWitnesses`. ∎

Remarks.
1. With T split, Ext¹_K(A_0 ⊗ K, G_m) ≅ Â_0(K) = Â_0(C) (a constant abelian variety has no non-constant K-points: no rational curves), so G is then constant; Corollary 5 overlaps `SplitGroupActionsAndRigidEntireWitnesses`, Theorem C, but allows divisors of G that are not constant. With T a non-split norm-one torus split by L = K(√d), extensions of A_0 ⊗ K by T correspond (sketch, not needed for the theorem) to points P ∈ Â_0(L) with σP = −P, which can be non-constant once the curve t² = d(z) has positive genus (e.g. P = Abel–Jacobi image of [x − σx] into its Jacobian); then G is a non-isotrivial semi-abelian scheme with constant abelian quotient.
2. The divisor class D = π^{-1}(D_A) is exactly the T-stable case. For a general effective divisor D of G with G ∖ D affine (D not T-stable), a witness need not project to a rational point of A and its closure need not be a torus coset; this case needs a moving-target logarithmic Bloch–Ochiai theorem and remains open.

## 3. Status summary

- Theorem 1, Corollary 2: proved, citing (I1), (I2) and AFKKZ (flexible ⇒ elliptic).
- Lemma 3, Theorem 4, Corollary 5 (constant (A, D_A)): proved, citing (I3)–(I5) and Theorem 1 of `TwistedFormsAndRigidEntireWitnesses`.
- Corollary 5 for non-constant (A, D_A): conditional on the family big Picard hypothesis.
- No trdeg ≥ 2 rigid witness was found; whether E is Diophantine over O(C) remains open.

## 4. Weakest steps

1. (I1) is used as quoted in `EntireSolutionsInSprayFibredFamilies`; its jet-interpolation clause along a finite set is the only feature used beyond existence.
2. The continuous modification near z_1 uses a C^∞ local trivialisation of Ṽ over a disc in C ∖ B; this needs B large enough that Ṽ → C ∖ B is a locally trivial fibration (Verdier, Thom–Mather), as in the cited package. Any finite enlargement of B is harmless. (The spray-fibred hypothesis is assumed to hold over C ∖ B for the enlarged B, which is automatic since it is a local condition over C ∖ B_original.)
3. (I4) is applied to the K-torus P_s ≅ T in the embedding given by the coordinates of X. If the coset theorem is read for a fixed model of T, the K-isomorphism introduces finitely many zeros and poles of characters; its proof (Borel's theorem on the Galois cover) is insensitive to finitely many zeros and poles, but we did not re-check this line by line.

## 5. References

- F. Forstnerič, The Oka principle for multivalued sections of ramified mappings, Forum Math. 15 (2003) 309–328.
- I. Arzhantsev, H. Flenner, S. Kaliman, F. Kutzschebauch, M. Zaidenberg, Flexible varieties and automorphism groups, Duke Math. J. 162 (2013).
- M. Gromov, Oka's principle for holomorphic sections of elliptic bundles, J. Amer. Math. Soc. 2 (1989).
- H. Hironaka, resolution of singularities in characteristic zero, Ann. of Math. 79 (1964).
- R. Steinberg, Regular elements of semisimple algebraic groups, Publ. IHÉS 25 (1965); J.-P. Serre, *Galois Cohomology*, III.2.3.
- A. Bloch; T. Ochiai; Y. Kawamata (closures of entire curves in abelian varieties). J. Noguchi, J. Winkelmann, K. Yamanoi, The second main theorem for holomorphic curves into semi-abelian varieties, Acta Math. 188 (2002).
- Earlier packages of this repository: `SplitGroupActionsAndRigidEntireWitnesses`, `TwistedFormsAndRigidEntireWitnesses`, `NormFormDanielewskiEntireWitnesses`, `EntireSectionsOfTwistedToriAreCosets`, `EntireSolutionsInSprayFibredFamilies`, `ExponentialsAndTorusFibresOverEntireFunctions`.
