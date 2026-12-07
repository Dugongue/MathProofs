# Hilbert's tenth problem for holomorphic functions via the Oka principle

Informal written proof, not independently audited. Priority not established: only light literature searches were made.

**Status of the main claims**

| Claim | Status |
|---|---|
| Thm A: interpolation problem for holomorphic maps S → Q, with S a varying reduced affine 4-fold, is undecidable | PROVED-informal, unconditional (DPRM only) |
| Thm B: H10 for O(Cⁿ) in the language {0,1,+,·,z₁,…,zₙ}, no extra predicate, is undecidable for every n ≥ 4 | PROVED-informal, unconditional (follows from Thm A) |
| Same with S required to be *smooth* affine | OPEN |
| n = 1: the Oka method gives only instances that are always solvable | PROVED-informal (no-go) |
| n = 2, 3: Oka instances with simply connected targets are decidable | PROVED-informal, modulo the cited decidability of extension below dimension 4 |
| Algebraic analogue (regular maps) follows | KILLED (algebraic Oka fails); the algebraic H10 over C[z] is Denef 1978 anyway |

No result from Koymans–Pagano, Bhargava–Burungale, Glazer or the repo's bilinear theorem is used. The only hardness input is the DPRM theorem, through the classical fact that integer quadratic systems encode into maps to S² from 4-dimensional complexes (Čadek–Krčál–Matoušek–Vokřínek–Wagner, arXiv 1302.2370; the same encoding is `LocalExtensionUniversality/README.md` §3).

---

## 0. Formulation, and the obvious killer

*K1 (KILLED).* If the system has coefficients in Z and the unknowns range over O(Cⁿ), it is solvable iff it is solvable in C: constants are entire functions, and you can evaluate a solution at a point. So the topology must enter through the coefficients. The honest formulations are these:

- **(Form 1) Varying source.** The input is a reduced affine variety S ⊂ C^M defined over Q, given by generators of its radical ideal in Z[x₁..x_M]. Unknowns range over O(S), coefficients lie in Z[x]. On a reduced Stein space, O(S) = O(C^M)/I_S·O(C^M) by Cartan's Theorem B, so this is the same as entire functions on C^M modulo explicit generators.
- **(Form 2) Fixed ring O(Cⁿ), coefficients in Z[z₁..zₙ].** This is the language L_z = {0,1,+,·,z₁..zₙ} of Pheidas–Vidaux and Pasten, with no Eval or ord predicate.

Thm A is Form 1 with dim S ≤ 4. Thm B is Form 2 with n ≥ 4.

**Target.** Q = {M ∈ M₂(C) : tr M = 0, M² = I} = {(z,u,v) : z² + uv = 1}, where M = [[z,u],[v,−z]]. It is the conjugacy class of J = diag(1,−1), so Q ≅ SL₂/T with T the diagonal torus. It is affine and a complex homogeneous space, hence Oka (Grauert). It is ≃ S² (Q ≅ TS²; also Q ≅ P¹×P¹∖Δ). A holomorphic map S → Q is exactly a triple (z,u,v) ∈ O(S)³ with z² + uv = 1. This is technical point (c).

**(b) Which targets.** The Oka step needs an Oka target that is ≃ S² and affine, so that maps are tuples of functions. Q is one. CP¹ is Oka but compact, so maps to it are not tuples of functions. The repo's undecidable extension theorems for other targets (the bilinear theorem's targets, CPⁿ and so on) are not needed. S² in dimension 4 is the minimal case (§5).

---

## 1. Statements

**Theorem A.** There is no algorithm that decides the following. Given a reduced affine variety S over Q with dim S ≤ 4, a closed subvariety A ⊂ S, and a regular map f: A → Q, all over Q, does f extend to a holomorphic map F: S → Q?

Equivalently, in Form 1: does the system

 Z² + UV = 1,  Z − f̃_Z = Σ_l g_l W_l,  U − f̃_U = Σ_l g_l W′_l,  V − f̃_V = Σ_l g_l W″_l

have a solution (Z,U,V,W,W′,W″) in O(S)? Here g_l generate I(A) ⊂ Q[S], and f̃ are lifts to Q[S] of the components of f (denominators cleared).

The problem is undecidable already on the explicit family (S_G, A, f) of §3, one instance for each integer gate system G. On that family the answer is "yes" iff G has an integer solution.

**Theorem B.** For every n ≥ 4 there is no algorithm that decides whether a finite system of polynomial equations with coefficients in Z[z₁,…,zₙ] has a solution in the ring O(Cⁿ) of entire functions of n variables.

*Comparison.* Pheidas–Vidaux (arXiv 1711.09412; IMRN 2022) prove undecidability for O(C^m), m ≥ 2, but only after adding a binary evaluation predicate Eval₀ and ≠. Their Question 1 (p. 5) asks whether Eval is positive-existentially definable in L_{z₁,z₂}, which is exactly the obstacle to the plain-language problem. Pasten (2406.12791v2, p. 1) describes the several-variable case as "settled [11]", citing Pheidas–Vidaux, so that "settled" includes the predicate. Thm B removes the predicate for n ≥ 4, by a route that is topological rather than arithmetic. It defines no integers.

---

## 2. Tools

**2.1 Gluing lemma (effective).** Let V ⊂ C^a and W ⊂ C^b be affine varieties over Q, with closed subvarieties B ⊂ V, B′ ⊂ W and an isomorphism ψ: B → B′. Then one can compute a reduced affine variety U over Q, with closed subvarieties V′ ≅ V and W′ ≅ W, such that U = V′ ∪ W′, V′ ∩ W′ = image of B, and the identification is ψ. As a topological space (classical topology), U is the pushout V ⊔_B W.

*Proof.*
1. Lift ψ and ψ⁻¹ to polynomial maps Ψ: C^a → C^b and X: C^b → C^a. This is possible because polynomials on B, B′ are restrictions of polynomials, effectively over Q.
2. Let g₁..g_r generate I(B) and h₁..h_s generate I(B′).
3. Embed V by v ↦ (v, Ψ(v), g(v), 0) and W by w ↦ (X(w), w, 0, h(w)) in C^{a+b+r+s}. Both are closed embeddings, being graphs.
4. If the images meet, then g(v) = 0 and h(w) = 0, so v ∈ B and w ∈ B′, and w = ψ(v). Conversely every v ∈ B gives a common point. So the images meet exactly along the copy of B, glued by ψ.
5. Take U to be the reduced union. Its ideal is the intersection of the two ideals, which is computable.
6. A space that is the union of two closed subsets is the pushout of them over their intersection. ∎

The inclusion of a closed semialgebraic subset is a cofibration (semialgebraic triangulation). So every such pushout is a homotopy pushout, and finite iterated gluings compute homotopy colimits. Gluing along a disjoint union of closed subvarieties of the current variety is allowed, as long as the gluing map is a closed immersion.

**2.2 The relative degree-one gadget ρ.** Let h = xy − 1, Z_h = {h = 0} ⊂ C² (≅ C^*, through the coordinate x), and

 P(x,y) = [[x, xy−1],[1−xy, y(2−xy)]] ∈ SL₂(Z[x,y]).

Here det P = xy(2−xy) + (xy−1)² = 1, and P|_{Z_h} = diag(x, x⁻¹). Put ρ = P J P⁻¹ : C² → Q.
- ρ|_{Z_h} ≡ J, because diagonal matrices commute with J.
- **Claim:** ρ: (C², Z_h) → (Q, J) has relative degree ±1. Use the fibration T → SL₂ → Q, P ↦ PJP⁻¹. The map P lifts ρ to (C², Z_h) → (SL₂, T). Since π₁(SL₂) = π₂(SL₂) = 0, the boundary π₂(Q) ≅ π₂(SL₂,T) → π₁(T) is an isomorphism, and it sends [ρ] to [P|_{Z_h}] = [x ↦ diag(x,x⁻¹)], a generator. The pair (C², Z_h) is ≃ (D², S¹), since C² is contractible and Z_h ≃ S¹. ∎
- Precomposing with the swap σ(x,y) = (y,x) reverses the circle Z_h (x ↦ x⁻¹), so ρ∘σ has degree ∓1.

**2.3 The algebraic 2-sphere X_c.** Let D_a = C², Ann = C^*_s × C_t, D_b = C². Glue Z_h ⊂ D_a to C^*×{0} ⊂ Ann, and C^*×{1} ⊂ Ann to Z_h ⊂ D_b, by 2.1, identifying x with s. The result X_c is a reduced affine surface over Q. It is ≃ D² ∪_{S¹} (S¹×I) ∪_{S¹} D² = S².

There is a continuous Φ: X_c → S² that maps D_a, Ann, D_b, Z_a, Z_b onto the standard pieces D₊, S¹×[0,1], D₋ and the two circles, by homotopy equivalences:
- on Z_h, (x, 1/x) ↦ x/|x|, extended over C² by Tietze;
- on Ann, (s,t) ↦ (s/|s|, clamp Re t).
By the gluing theorem for cofibrations, Φ and Φ×Φ induce homotopy equivalences on every union of pieces.

τ is the automorphism of X_c given by σ on D_a and D_b and (s,t) ↦ (s⁻¹,t) on Ann. It has degree −1.

f₀: X_c → Q is ρ on D_a and the constant J on Ann ∪ D_b. It is regular over Q, consistent on Z_a, and has degree ±1 by 2.2, since it factors through X_c/(Ann ∪ D_b) ≃ D_a/Z_a.

**2.4 Algebraic punctured S²×S².** The product X_c × X_c is the union of nine closed product pieces.
- **Y_end** is the union of the eight pieces other than D_a×D_a. Its intersection with D_a×D_a is Σ := (Z_a×D_a) ∪ (D_a×Z_a) ≅ {(pq−1)(tu−1) = 0} ⊂ C⁴, a reduced 3-fold.
- **Y_mid** is the union of the seven pieces other than D_a×D_a and D_b×D_b. It has two boundary copies Σ_a and Σ_b, which are disjoint because D_a ∩ D_b = ∅.

Under Φ×Φ:
- Σ ≃ ∂(D₊×D₊) = S³;
- Y_end ≃ S²×S² minus an open 4-ball ≃ S²∨S², and Σ ↪ Y_end is the attaching map ±[ι₁,ι₂];
- Y_mid ≃ S²×S² minus two disjoint open balls.

Fix p ∈ Ann ∖ (Z_a ∪ Z_b). The sphere copies σ = X_c×{p} and σ′ = {p}×X_c lie in Y_end and Y_mid, miss Σ_a and Σ_b, meet each other only at (p,p), and give the basis of H².

**2.5 Oka principle with interpolation, singular source.** Forstnerič–Lárusson, *Survey of Oka theory* (arXiv 1009.1934):
- p. 7 defines BOP: a continuous map f: S → X that is holomorphic on K ∪ T can be deformed to a holomorphic map, with the deformation fixed on T.
- After their Theorem 3.3 (pp. 7–8): "These equivalences also hold if the inclusion T ⊂ S in BOP and POP is allowed to be the inclusion in a reduced Stein space of a closed analytic subvariety", citing [19] for singular sources.
- Theorem 3.1 (Grauert) and the list on p. 8: complex homogeneous manifolds are Oka.
- Text read from the e-print. The same statement is Theorem 2.2 of Forstnerič, *Oka manifolds: from Oka to Stein and back* (arXiv 1211.6383): if Y has CAP, maps X → Y from any reduced Stein space X satisfy all forms of the Oka principle, with approximation, (jet-) interpolation and parameters; it refers to his book, Theorem 5.4.4, for the precise statement. The book itself was not read.

In BOP, "holomorphic on T" may be taken in the weak sense that f|_A is holomorphic. If a version demanding holomorphy on a neighbourhood of A is preferred, upgrade as follows:
1. Extend f's components to O(S) by Theorem B, and compose with a holomorphic retraction of a neighbourhood of Q ⊂ C³ (Docquier–Grauert). This gives a holomorphic f̃ on a neighbourhood U ⊃ A.
2. Take a closed regular neighbourhood N ⊂ U of A that deformation retracts to A by r.
3. Both F₀|_N and f̃|_N are homotopic rel A to f∘r.
4. By homotopy extension, replace F₀ by a map equal to f̃ on N.

**2.6 Extension criterion for S².** Let (S, A) be a CW pair up to homotopy with A ≃ S² and H^k(S, A; G) = 0 for all k ≥ 5 and all G. Let f: A → S² and a = f*[S²]. Then f extends over S iff there is z ∈ H²(S;Z) with z|_A = a and z ∪ z = 0 ∈ H⁴(S;Z). No simple connectivity of S is needed.

*Proof.*
1. Let T = hofib(ι²: K(Z,2) → K(Z,4)) = P₃S². Then e: S² → T is 4-connected, and its fibre F is 3-connected.
2. A class z with z² = 0 gives g: S → T with g*ι = z. Since A ≃ S² and [S², T] = Z is detected by ι, g|_A ≃ e∘f. (For a general A, lifts differ by H³(A), which is why the hypothesis A ≃ S² is there.)
3. By homotopy extension, arrange g|_A = e∘f.
4. The obstructions to lifting g to S² rel A lie in H^{k+1}(S, A; π_k F) with k ≥ 4. The coefficients are untwisted because T is simply connected. These groups vanish by hypothesis.
5. Conversely, if r extends f, then z = r*[S²] has z² = r*([S²]²) = 0. ∎

---

## 3. The construction of S_G

**Gate systems.** By DPRM, solvability over Z of systems of the following kind is undecidable. The unknowns are z₀,…,z_N, with the normalisation z₀ = ±1. Each equation has one of two shapes:
- (Add) z_l z₀ − z_i z₀ − z_k z₀ = 0;
- (Mul) z_l z₀ − z_i z_k = 0.

Indices may repeat. The sign z₀ = −1 is harmless, because z ↦ −z preserves homogeneous quadratic equations. Write equation j as Σ_{m=1}^{r_j} η_m z_{a_m} z_{b_m} = 0, with η_m = ±1 and r_j ∈ {2, 3}.

**Equation piece R_j.** Chain r = r_j copies of the 2.4 pieces, Y_end^{(1)} ∪_Σ Y_mid^{(2)} ∪_Σ ⋯ ∪_Σ Y_end^{(r)}, gluing Σ_b of each piece to Σ_a of the next by the identity of the model (2.1). Up to homotopy:
- R_j is the connected sum #_m ±(S²×S²)_m;
- its 2-skeleton is a wedge of 2r spheres, and its single 4-cell is attached along Σ_m ±[ι_{a_m}, ι_{b_m}];
- H¹ = H³ = 0, H² = Z^{2r} is dual to the sphere copies σ_m, σ′_m, and H⁴ = Z;
- for w = Σ (α_m σ_m* + β_m σ′_m*), w² = 2 Σ_m ε_m α_m β_m · [top], where ε_m = ±1.

The signs ε_m depend only on the fixed gadget conventions and on the position m. They are a finite universal table, computable once from a triangulation.

**Hubs and tubes.**
- For each variable i, take a hub H_i ≅ X_c.
- For each sphere copy σ that stands for variable i, take a tube X_c × C. Glue X_c×{0} to σ by the identity, or by τ, and X_c×{1} to H_i (2.1). The gluing locus σ ⊔ H_i is a disjoint union of closed subvarieties, so the gluing map is a closed immersion.
- Choose the τ-twists so that each term m of R_j has sign η_m. A τ on the tube of σ_m flips the sign of term m.

Set S_G = (⊔_j R_j) ∪ (hubs) ∪ (tubes), A = H₀, f = f₀ (2.3).

**Dimension.** The R_j have dimension 4, tubes 3, hubs 2. So dim S_G = 4. Everything is over Q and computable from G in polynomial time.

**Cohomology.** Let P = ⊔R_j ⊔ ⊔H_i. Tubes meet each other only inside P, so S_G is the pushout of P ← ⊔∂T_e → ⊔T_e along a cofibration, where ∂T_e = S² ⊔ S² and T_e ≃ S². Mayer–Vietoris, using H¹ = H³ = H⁴ = 0 for ⊔∂T_e, gives:
- H²(S_G) = {classes on P and on tubes agreeing on tube ends} = Z^{N+1}. Here z is determined by z_i := z(H_i), and z(σ) = ±z_i on every copy, with the sign set by the twist.
- H⁴(S_G) ≅ ⊕_j H⁴(R_j) = Z^{#eq}, and z² ↦ (z|_{R_j})².
- H^k(S_G) = 0 for k ≥ 5.

Since A ≃ S², we get H^k(S_G, A) = 0 for k ≥ 5. Hence

 z² = 0 ⟺ 2 Σ_m η_m z_{a_m} z_{b_m} = 0 for all j ⟺ every equation of G holds,

and z|_A = f*[S²] ⟺ z₀ = ±1.

---

## 4. Proofs

**Theorem A.** The following are equivalent:
1. G has an integer solution;
2. there is z as in 2.6 (by §3);
3. f extends continuously over S_G (by 2.6);
4. f extends holomorphically (by 2.5; the converse is trivial).

DPRM and the gate reduction make (1) undecidable. ∎

**Theorem B.**
1. Noether normalisation over Q gives a finite morphism π: S_G → C⁴ (in general C^d with d ≤ 4, composed with C^d ⊂ C⁴), computable by a generic linear projection.
2. M = Q[S_G] is a finite Q[y]-module. Compute generators m₁ = 1, …, m_b, relations r₁..r_a ∈ Q[y]^b, and a multiplication table m_i m_k = Σ c_{ikl}(y) m_l.
3. For finite morphisms, analytification commutes with pushforward. By Theorem B on C⁴ and the flatness of O^an over O^alg, O(S_G) = O(C⁴) ⊗_{C[y]} M = O(C⁴)^b / Σ r_l O(C⁴), with the induced multiplication.
4. So each unknown in O(S_G) becomes b entire functions on C⁴. Each equation E = 0 of Thm A becomes "the representative of E, computed with the table, equals Σ_l r_l w_l" with fresh unknowns w_l. Clear denominators.
5. This is a system over Z[z₁..z₄] that is solvable in O(C⁴) iff the Thm A system is solvable in O(S_G).
6. For n > 4: a system over Z[z₁..z₄] is solvable in O(C⁴) iff it is solvable in O(Cⁿ). Compose with the projection one way, and restrict to z₅ = ⋯ = zₙ = 0 the other way. ∎

**Effectivity (d).** Every step is computable: DPRM and gates; the gluings in 2.1 (radical ideals and intersections over Q); Noether normalisation and the module presentation (Gröbner bases). The sign table ε is a finite constant. Even without computing it, one of finitely many candidate reductions is correct, which still proves undecidability. It is computable anyway, by simplicial cohomology of a semialgebraic triangulation of the fixed gadgets.

---

## 5. Lower dimensions: what the method cannot do

**(n = 1), PROVED-informal no-go.** Let S be any reduced 1-dimensional Stein space, A ⊂ S a closed subvariety, Y a connected Oka manifold and f: A → Y holomorphic. Then a holomorphic extension always exists.

*Proof.*
1. S has the homotopy type of a CW complex of dimension ≤ 1 (Hamm; for open Riemann surfaces, classical). So H^{≥2}(S) = 0.
2. A is a discrete set together with whole irreducible components. Mayer–Vietoris over the discrete set A ∩ (closure of S∖A) shows H¹(S) → H¹(A) is onto. Hence H^{≥2}(S, A; G) = 0.
3. The obstructions to extending into Y lie in H^{k+1}(S, A; π_k Y) for k ≥ 1, which vanish. The k = 0 obstruction vanishes because Y is connected. Coefficients may be local; the groups still vanish by the same cohomological dimension count.
4. BOP (2.5) then gives a holomorphic extension. ∎

So every instance the Oka principle can translate, in one variable, has the answer "yes". The one-variable problem needs a non-topological source of arithmetic, such as Pasten's Pell/Chebyshev mechanism for bounded order. This makes precise the remark that curves carry too little topology.

**(n = 2, 3), simply connected targets.** Instances with a simply connected Oka target are decidable, so they give no hardness.
- A Stein space of dimension ≤ 3 has cohomological dimension ≤ 3 (Hamm). The same Mayer–Vietoris argument gives H^{≥4}(S, A) = 0 when dim A ≤ 3.
- For simply connected finite Y, extension from pairs of dimension < N(Y) is decidable, and N(Y) ≥ 4 always: Manin; repo `ManifoldExtensionCutoffs`. For S² this is the decidable range dim ≤ 2k−1 of Čadek et al. (from memory).
- So four complex dimensions is the floor of the method for simply connected targets, and Thm B attains it.
- Status: PROVED-informal, modulo the cited decidability theorems and an effective semialgebraic triangulation of (S, A).
- Non-simply-connected affine Oka targets G/H (π₁ virtually abelian) in dimensions 2–3: not analysed, OPEN for the method.

---

## 6. Algebraic version (question 3): KILLED as a consequence

Regular maps S → Q extending f are not governed by homotopy: the algebraic Oka principle fails in general.

*Standard counterexample class (from memory, elementary).* Let E be an elliptic curve and p ∈ E. A unit of C[E∖p] has divisor supported at p and of degree 0, so it is constant. So every regular map E∖p → C^* is constant, although [E∖p, C^*] = H¹ = Z². C^* is even an algebraic group. More generally, maps from affine curves of positive genus into algebraic tori miss most homotopy classes.

So Thm A's "holomorphic" cannot be replaced by "regular" via this proof. Whether the regular-map problem on the family S_G is decidable is OPEN. A solvable G gives a continuous and a holomorphic extension, but no regular one is constructed.

The algebraic H10 with coordinate constants is already undecidable for the ring C[z] itself (Denef, TAMS 242 (1978), cited in Pasten ref. [5]). So the algebraic analogue of Thm B is old and much stronger, and Thm B's content is analytic.

---

## 7. Routes examined and set aside

- **K1.** Constant coefficients over O(Cⁿ): reduces to C. Killed (§0).
- **K2.** "Every finite complex is ≃ a smooth affine variety": not available. Mixed Hodge theory restricts π₁ and rational homotopy types of smooth varieties (Morgan 1978; Arapura; from memory). This is why S is singular, and why the smooth version is left OPEN.
- **K3.** Eliashberg's Stein thickening of a regular neighbourhood in R⁸. It gives a Stein 4-fold ≃ X′, but not a finite input, and with no control of a complex submanifold A. Killed for decision problems.
- **K4.** Complexified simplicial complexes (unions of complex affine spans of simplices, vertices on the moment curve). These realise any K up to homotopy with dim_C = dim K, by the nerve theorem. But clutching into T = C^* is impossible on unions of lines, since a regular map C → C^* is constant, so no degree-one map to Q was found. Abandoned in favour of X_c.
- **K5.** Real-form degree count. A real polynomial map into the round sphere {x²+y²+z² = 1} is bounded, hence constant. Killed.
- **K6.** Lefschetz slicing of a big smooth model down to dimension 4. Certifying genericity effectively is unclear, and singular slices need stratified Lefschetz theorems. Abandoned.
- **K7.** Products of four punctured curves (smooth, dimension 4). Cup squares give only tensor-shaped bilinear systems, with no visible universality. Abandoned.
- **An earlier unchecked sketch (Hopf map SL₂ → Q, squaring via N = SL₂ ×^T (V₁⊕V₋₁), Noether normalisation).**
  - Its conclusion (C⁴, plain language) is confirmed by the different construction above.
  - Its Noether-normalisation step is correct and is used here (§4).
  - Its gluing step is replaced by 2.1, and its "Oka on reduced singular Stein spaces" by 2.5 (cited).
  - Its squaring gadget is not needed.

---

## 8. Prior art check

- **This repository.** Searched names for *Oka*, *Entire*/*ntire*, *Holomorph*/*olomorph*, *Stein*. The only hit was `ManinREquivalenceEightFields/01_SymplecticPseudoHolomorphic.md`, which is unrelated by title and was not opened.
- **Read in full text:**
  - Pasten 2406.12791v2: bounded order, one variable;
  - Pheidas–Vidaux 1711.09412: several variables with Eval₀;
  - Garcia-Fritz–Pasten 2308.05714: lacunary finite order;
  - Forstnerič–Lárusson 1009.1934 and Forstnerič 1211.6383: Oka statements.
- **Web searches** (two queries, 2026-12-06) found no Oka/H10 link and no removal of Eval.
- **Not downloaded:** Robinson 1951 (full first-order theory of O(C) undecidable, as quoted in Pheidas–Vidaux p. 4), Rubel, Lipshitz–Pheidas, Vidaux. They are cited only as described in the downloaded papers.
- The encoding of quadratic systems into S² in dimension 4 is Čadek et al. 1302.2370 (from memory) and repo `LocalExtensionUniversality` §3.

**Novelty status.** Apparently new: Thm A, and Thm B for n ≥ 4 in the plain language. Publication priority unverified; the search was light.

---

## 9. Weakest steps

1. **2.5, the Oka principle with interpolation for a singular reduced Stein source.** It is cited through the survey's sentence and its reference [19]; the theorem and proof in [19] were not read. This is the load-bearing citation.
2. **The homotopy identifications in 2.3–2.4** (the piecewise maps Φ, Σ ≃ S³ as the Whitehead attaching map, and the iterated gluing as a connected sum). They are standard, but written briefly.
3. **The sign table ε.** It is handled by the finite-table argument rather than computed by hand.
4. **Theorem B's identification O(S) = O(C⁴) ⊗_{C[y]} C[S]** for a finite π on a reducible, non-equidimensional S. It is standard (finite pushforward commutes with analytification; Theorem B), but cited, not reproved.
