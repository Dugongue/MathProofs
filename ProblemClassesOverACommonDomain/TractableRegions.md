# Tractable regions of a problem class

**Status:** written proofs, not independently audited. No Lean formalization. The complexity dichotomy used in Section 3 is the theorem of Dyer and Richerby; what is added here is its translation into the coordinates of [Proof.md](Proof.md), and the consequences of that translation. Priority of the translation has not been checked. Section 5 proves that for connected finite homotopy types the face is exactly the H-spaces; Section 6 proves the fibrewise version (the face is the fibrewise Mal'cev fibrations). Section 8 proves that every problem off the face is #P-hard with no hypothesis on fundamental groups, using the Bulatov–Grohe dichotomy. Section 9 proves that on the face every absolute problem is in FP, using the Bulatov–Dalmau algorithm and the primitivity of k-invariants of H-spaces; together these give a complete dichotomy for counting maps into any finite homotopy type. Section 10 proves the fibrewise algorithm from the Mal'cev operation alone, giving the dichotomy over any finite base with no hypothesis on fundamental groups. The whole chain is unaudited and depends on the cited Bulatov–Grohe and Bulatov–Dalmau theorems.

Notation as in [Proof.md](Proof.md). A class has probes 𝒟, targets 𝒯 and coordinates h(X,A); the problem P_A is the point (h(X,A))_X. The **tractable region** is the set of targets A for which P_A is computable in polynomial time. The question is what this region looks like in the coordinates.

Answer in brief, for relational structures (graphs, constraint languages, non-negative weights): the whole class lies in a convex cone cut out by explicit linear inequalities in the coordinates, one for each doubly marked probe, and the tractable region is exactly the set of points of the class on the face where all these inequalities are equalities. Everything off that face is #P-complete.

## 1. Closure properties that hold in any class

Assume probes have a polynomial size and h(X,A) is a non-negative integer with polynomially many bits.

**Proposition 1.**
1. *Products.* If targets have products with h(X, A × B) = h(X,A) h(X,B), the tractable region is closed under products.
2. *Roots.* If A^k is tractable for some k ≥ 1 then A is tractable. (P_A is the integer k-th root of P_{A^k}.)
3. *Division.* If A × B and B are tractable and P_B has no zeros, then A is tractable.
4. *Sums.* In the setting of Theorem 3 of Proof.md, a sum of connected targets with positive multiplicities is tractable on connected probes if and only if every summand is.
5. *Change of domain.* If L : 𝒟′ → 𝒟 is polynomial-time and h′(X′,RA) = h(LX′,A), then R maps the tractable region of the first class into that of the second. In particular A tractable implies A^W tractable for every fixed probe W.

All five are immediate from multiplicativity, Theorems 3 and 4 of Proof.md, and exact integer arithmetic. Items 1 to 3 say that the tractable region is a multiplicatively closed and root-closed set. They do not say that a product of two hard problems is hard. From the axioms alone that can fail: P_A = 2^f and P_B = 2^{n−f} with f hard have an easy product. Section 4 shows that it does not fail for relational structures.

## 2. The deficiency of a marked probe

Let targets be finite relational structures H (or matrices and tensors with non-negative real weights) and h the number (or weighted sum) of homomorphisms. A **doubly marked probe** is a probe X with two tuples S and T of its vertices. For a ∈ H^S and b ∈ H^T let

  N_X(a,b) = number of homomorphisms X → H that send S to a and T to b.

For non-negative integers i, j, k, l let Γ_{ijkl}(X) be the probe with four node tuples a, c (of the shape of S) and b, d (of the shape of T), together with i copies of X glued between a and b, j copies between c and d, k copies between a and d, and l copies between c and b. If S and T share vertices, the corresponding node vertices are identified. Then

  h(Γ_{ijkl}(X), H) = Σ_{a,b,c,d} N(a,b)^i N(c,d)^j N(a,d)^k N(c,b)^l.

Define the **deficiency**

  D_X(H) = h(Γ_{3211}X, H) − 2 h(Γ_{2122}X, H) + h(Γ_{1033}X, H).

It is a fixed linear form in three coordinates of the problem P_H.

**Theorem 5.** D_X(H) ≥ 0 for every target H and every doubly marked probe X. Equality holds if and only if the matrix N_X is block-rank-one: whenever N(a,b), N(a,d), N(c,b) are nonzero, N(a,b) N(c,d) = N(a,d) N(c,b).

Proof. With x = N(a,b), y = N(c,d), z = N(a,d), w = N(c,b),

  x z w (x y − z w)² = x³y²zw − 2 x²y z²w² + x z³w³.

Summing over a, b, c, d gives D_X(H) = Σ x z w (xy − zw)². Every term is non-negative, and the sum vanishes exactly when xy = zw on every quadruple with xzw ≠ 0. When S and T overlap, the three factors x, z, w being nonzero already forces the identifications made in the gadget, so no violating quadruple is lost.

So every problem of the class satisfies the countable family of linear inequalities D_X ≥ 0. The class sits inside the convex cone they define.

## 3. The tractable region is a face

**Theorem 6.** Let H be a finite relational structure, with non-negative rational weights allowed. Then P_H is computable in polynomial time if and only if D_X(H) = 0 for every doubly marked probe X. Otherwise P_H is #P-complete.

Proof. By Theorem 5 the condition says that N_X is block-rank-one for all X with two marked tuples. The matrices N_X are exactly the matrices M(ū,v̄) = #{w̄ : R(ū,v̄,w̄)} for primitive-positive definable R, so the condition is strong balance in the sense of [Dyer and Richerby](https://arxiv.org/abs/1003.3879), whose theorem is that the counting problem is in FP for strongly balanced languages and #P-complete otherwise. For non-negative weights the corresponding statement is the weighted dichotomy of [Cai, Chen and Lu](https://arxiv.org/abs/1012.5659), whose first condition is the same block-rank-one condition; for weights the remaining conditions of that theorem must be added, so in the weighted case the face is necessary for tractability and the equivalence is stated here only for unweighted structures and for symmetric non-negative matrices ([Bulatov and Grohe](https://doi.org/10.1016/j.tcs.2005.09.011)).

In the language of the opening sentence: the variables that separate two problems of a class are the coordinates h(X,·); the tractable problems are those whose variables satisfy the linear equations

  h(Γ_{3211}X) + h(Γ_{1033}X) = 2 h(Γ_{2122}X)  for all doubly marked X,

and every problem of the class satisfies the same relations with ≥. The boundary between the tiers is therefore not an arbitrary subset of coordinate space. It is where the class meets one face of a cone.

**Example.** For graphs and X a single edge with its endpoints marked, N is the adjacency matrix and D_X(H) = 0 says that each component is complete bipartite or complete with all loops. This one inequality already gives the dichotomy of [Dyer and Greenhill](https://doi.org/10.1002/1098-2418(200010/12)17:3/4%3C260::AID-RSA5%3E3.0.CO;2-W). For the path on four vertices, D counts the configurations a–b, a–d, c–b with c–d missing, and equals 2.

**Remarks.**
- The face is defined by infinitely many equations. Dyer and Richerby show that membership is decidable, so finitely many X suffice for each H, with no uniform bound claimed here.
- The deficiency is a quantitative variable: D_X(H) measures how far the problem is from the face along the probe X. Whether its size has a complexity meaning (for approximation, or for parameterised versions) is not addressed.
- The statement is for the exact observer. Modulo a prime the equations can hold without tractability structure, in line with the remark on modular observers in Proof.md.

## 4. Hardness is prime

**Theorem 7.** Let A and B be relational structures. If N^A_X fails to be block-rank-one and X has a homomorphism to B, then N^{A×B}_X fails to be block-rank-one. Consequently, if A × B is tractable then every probe witnessing the hardness of A has no homomorphism to B, and the same with A and B exchanged. If B has an element on which every relation holds (a fully looped point), then A × B is tractable if and only if both A and B are.

Proof. N^{A×B}_X is the Kronecker product N^A_X ⊗ N^B_X. Choose (β,δ) with N^B(β,δ) ≠ 0 and a violating quadruple a, b, c, d for A. The rows (a,β), (c,β) and columns (b,δ), (d,δ) give the same quadruple scaled by powers of N^B(β,δ), which is still violating. Conversely a Kronecker product of block-rank-one matrices is block-rank-one. A fully looped point receives every probe.

So on relational structures the hard region behaves like a prime ideal for the product, up to the vanishing of coordinates: a product is easy only when the factors are easy or when one factor kills the other's hardness witnesses by having no homomorphisms from them. This is the statement that Section 1 could not give from the axioms.

## 5. Finite homotopy types

Let Y be π-finite. A doubly marked probe is a finite complex X with two subcomplexes S, T. Define Γ_{ijkl}(X) by the same gluing, as a homotopy pushout, and

  N_X(a,b) = homotopy cardinality of the fibre of Map(X,Y) → Map(S,Y) × Map(T,Y) over (a,b).

Since Map(Γ,Y) is the corresponding homotopy fibre product and homotopy cardinality integrates over a base,

  h Map(Γ_{ijkl}X, Y) = ∫ N(a,b)^i N(c,d)^j N(a,d)^k N(c,b)^l,

the integral over (a,b,c,d) ∈ Map(S,Y)² × Map(T,Y)² with respect to homotopy cardinality. The proof of Theorem 5 goes through with the sum replaced by this integral:

**Theorem 8.** D_X(Y) ≥ 0 for every π-finite Y and every doubly marked complex X, with equality if and only if N_X is block-rank-one on π₀Map(S,Y) × π₀Map(T,Y).

A **Mal'cev operation** on Y is a map t : Y³ → Y with t(x,x,y) ≃ y and t(x,y,y) ≃ x as maps Y² → Y. An **H-structure** is a map m : Y × Y → Y whose restrictions to the two axes Y × ∗ and ∗ × Y are freely homotopic to the identity.

**Theorem 9 (the face for connected homotopy types).** Let Y be connected and π-finite with π_i(Y) = 0 for i ≥ D. Give Y a cell structure with finite skeleta, let X_Y = (Y × Y)^{(D)} be the D-skeleton of the product, marked by S = Y^{(D)} × ∗ and T = ∗ × Y^{(D)}. The following are equivalent.

1. Y is an H-space.
2. Y has a Mal'cev operation.
3. D_X(Y) = 0 for every doubly marked finite complex X.
4. D_X(Y) = 0 for the single probe X = X_Y, which has dimension D.

So for a connected target the face is cut out by one linear equation in three coordinates, on a probe built from the target itself, and probes of dimension at most D already decide it.

Proof.

*Preliminaries.* (i) An H-structure in the sense above can be normalised to a strict two-sided unit: by homotopy extension make m the identity on Y × ∗; then φ = m|∗ × Y is a pointed map freely homotopic to the identity, hence a pointed homotopy equivalence, and m ∘ (id × φ⁻¹) restricts to the fold map on Y ∨ Y up to pointed homotopy. (ii) For connected Y with an H-structure the shear map (x,y) ↦ (m(x,y), y) is an equivalence, since on each homotopy group it is (α,β) ↦ (α + β, β). (iii) Because π_i(Y) = 0 for i ≥ D, restriction [W,Y] → [W^{(D)},Y] is a bijection for every complex W: the obstructions to extending maps and homotopies lie in cohomology with coefficients π_i(Y), i ≥ D.

*1 ⇔ 2.* Given m, let x/y be the first component of the inverse shear and put t(x,y,z) = m(x/y, z). Then t(x,y,y) ≃ x by definition of the division, and x/x ≃ ∗ because the shear sends (∗,x) to (x,x), so t(x,x,z) ≃ z. Given t, the map m(x,z) = t(x,∗,z) is an H-structure.

*2 ⇒ 3.* Fix (X;S,T) and let r : Map(X,Y) → Map(S,Y) × Map(T,Y) be restriction, K ⊆ [S,Y] × [T,Y] the set of components it hits. The operations m and t act pointwise on mapping spaces and commute with r.

Rectangularity: if g₁, g₂, g₃ restrict to (a,b), (a,d), (c,b), then t(g₃,g₁,g₂) restricts to (t(c,a,a), t(b,b,d)) ≃ (c,d). So K contains (c,d).

Equal fibres: by (ii) applied pointwise, right multiplication R_f by any f ∈ Map(X,Y) is a self-equivalence of Map(X,Y), and it covers the self-equivalence R_{r(f)} of the base. So the homotopy fibres of r over p and over p·r(f) are equivalent. Given g₁, g₂ ∈ Map(X,Y), the shear equivalence gives f with g₁·f ≃ g₂, so any two points of K are related in this way. Hence all nonempty fibres have the same homotopy cardinality.

So N_X is a positive constant times the indicator of a rectangular set, which is block-rank-one, and D_X(Y) = 0 by Theorem 8.

*3 ⇒ 4* is trivial.

*4 ⇒ 1.* Let i : Y^{(D)} → Y be the inclusion and c the constant map. The restrictions to X_Y of the constant map and of the two projections Y × Y → Y show that (c,c), (i,c) and (c,i) lie in K. By block-rank-one, N(c,c) N(i,i) = N(i,c) N(c,i) > 0, so (i,i) ∈ K: there is a map (Y × Y)^{(D)} → Y restricting to i on both marked axes up to homotopy. By (iii) it extends to m : Y × Y → Y, and m restricted to each axis agrees with the identity on the D-skeleton, hence is homotopic to the identity. So Y is an H-space by (i).

**Corollaries.**
- *Classifying spaces.* For Y = BG the face is exactly the abelian groups: the coordinates h(X,BG) = |Hom(π₁X,G)|/|G| satisfy all the equations D_X = 0 if and only if G is abelian.
- *Infinite loop targets* lie on the face, and so do all H-spaces that are not infinite loop spaces. The face is strictly larger than the linear (stable) targets.
- *Primality without exceptions.* Y × Y′ is an H-space if and only if both factors are (each is a retract of the product and a retract of a Mal'cev space is Mal'cev). Since homotopy cardinalities never vanish, the exceptional case of Theorem 7 does not occur: a product of connected targets is on the face exactly when both factors are.
- *Contrast with relational structures.* There a Mal'cev operation is necessary and not sufficient for the face. For connected homotopy types it is sufficient, because connectivity turns the Mal'cev operation into a multiplication whose translations are equivalences, and that is what equalises the fibres.

**Relation to the counting cutoff.** In the absolute simply connected case, the [classification of homotopy lift counting](../LiftingCountingCutoff/LiftingCountingCutoff.lean) says: counting homotopy classes of maps from complexes of dimension at most D into W is in FP if the truncation V_D = P_{D−1}(LW) of the free loop space has a Mal'cev operation, and #P-complete otherwise. V_D is connected with vanishing homotopy from degree D on, so Theorem 9 applies with the same D: the criterion of that theorem is the single equation D_X(V_D) = 0 for X = X_{V_D}. Given that classification, which is cited and not re-audited here, the boundary between FP and #P-complete for homotopy class counting is again the face of the cone, as for relational structures.

With one marked point per side the condition is empty for connected Y, so higher-dimensional markings are needed, in agreement with the fact that hardness of homotopy counting appears only at a positive dimension cutoff.

**Open.** (a) The relative case is treated in Section 6. (b) Disconnected targets are treated in Section 7. (c) Targets with nontrivial fundamental group are treated in Section 8: off the face is always #P-hard, and on the face tractability is proved for 1-types and 2-types. (d) Theorem 9 uses probes of dimension D for a target with homotopy below D; whether lower-dimensional probes can already detect a failure is the dimension cutoff question and is not addressed by the face.

## 6. The fibrewise version

Fix a finite complex B. The class over B has as probes the finite complexes over B, (X, g : X → B), under disjoint union; as targets the fibrations q : V → B whose fibres are connected with finite homotopy groups, zero from degree D on; and as coordinates

  h((X,g), V) = homotopy cardinality of the space Map_B(X,V) of lifts of g.

This is a counting class, and fibre products over B are its products. A doubly marked probe is (X; S, T) over B. The gadgets Γ_{ijkl}(X) are glued as before and map to B through g, the matrix N_X is the homotopy cardinality of the fibres of

  r : Map_B(X,V) → Map_B(S,V) × Map_B(T,V),

and Theorem 8 holds over B with the same proof: D_X(V) ≥ 0, with equality if and only if N_X is block-rank-one.

A **fibrewise Mal'cev operation** is a map t : V ×_B V ×_B V → V over B with t(x,x,y) ≃ y and t(x,y,y) ≃ x by homotopies over B. No section of q is assumed, so there is no fibrewise H-structure to speak of; the Mal'cev operation is the right notion.

Choose a simplicial model of V with finite skeleta, and let

  X_V = (V ×_B V ×_B V)^{(D)},  S = {(x,x,y)}^{(D)},  T = {(x,y,y)}^{(D)},

a probe over B of dimension D, marked by the D-skeleta of the two partial diagonals. The marks overlap in the full diagonal, which the gadget of Section 2 allows.

**Theorem 10 (the face over a base).** For V → B as above the following are equivalent.

1. V has a fibrewise Mal'cev operation.
2. D_X(V) = 0 for every doubly marked probe X over B.
3. D_X(V) = 0 for the single probe X = X_V.

Proof.

*1 ⇒ 2.* The operation t acts pointwise on spaces of lifts and commutes with r. Rectangularity of the image K of r on components is as in Theorem 9: if g₁, g₂, g₃ restrict to (a,b), (a,d), (c,b) then t(g₃,g₁,g₂) restricts to (c,d).

Equal fibres. Let g₁, g₂ be lifts of g and define τ(γ) = t(γ, g₁, g₂) on Map_B(X,V). It is induced by the map of fibrations over X

  g*V → g*V,  v ↦ t(v, g₁(x), g₂(x)).

On the fibre over x this is v ↦ t(v, y, z) with y, z in one fibre F of q. Since F is connected, a path from z to y deforms it to v ↦ t(v, z, z) ≃ v, so it is an equivalence. A map of fibrations that is an equivalence on fibres induces an equivalence on spaces of sections, so τ is a self-equivalence. The same formula with the restrictions of g₁, g₂ defines a self-equivalence τ′ of the target of r, and r τ = τ′ r. Hence the homotopy fibres of r over p and over τ′(p) are equivalent. For p = r(g₁) one has τ′(p) = t(r g₁, r g₁, r g₂) ≃ r(g₂). So any two points of K have equivalent fibres, N_X is a positive constant times the indicator of a rectangular set, and D_X(V) = 0.

*2 ⇒ 3* is trivial.

*3 ⇒ 1.* Let p₁, p₂, p₃ : X_V → V be the three projections; they are lifts. Write, for the classes of lifts on the marks,

  on S: a = [(x,x,y) ↦ x], c = [(x,x,y) ↦ y];  on T: b = [(x,y,y) ↦ y], d = [(x,y,y) ↦ x].

Then r(p₂) = (a,b), r(p₁) = (a,d) and r(p₃) = (c,b). Block-rank-one gives N(a,b) N(c,d) = N(a,d) N(c,b) > 0, so (c,d) lies in K: there is a lift t₀ : X_V → V whose restrictions to S and T are homotopic over B to (x,x,y) ↦ y and (x,y,y) ↦ x. Because the fibres of q have no homotopy from degree D on, restriction to the D-skeleton is a bijection on classes of lifts over B for every complex over B (the obstructions lie in cohomology with local coefficients π_i(F), i ≥ D). So t₀ extends to t : V ×_B V ×_B V → V over B, and its restrictions to the two partial diagonals agree with the projections on D-skeleta, hence are homotopic to them over B. This t is a fibrewise Mal'cev operation.

The step 3 ⇒ 1 is the homotopy form of the classical fact that a variety has a Mal'cev term exactly when the relation generated by (x,x), (x,y), (y,y) in the free algebra is rectangular. Taking B a point gives a second proof of Theorem 9 that does not pass through H-spaces.

**Corollary (the counting cutoff is a face).** In the [classification of homotopy lift counting](../LiftingCountingCutoff/LiftingCountingCutoff.lean), for a map p : E → B of finite simply connected complexes with simply connected fibre, exact counting of lifts from sources of dimension at most D is in FP if V_D = P_{D−1}(L_B P_D(p)) has a fibrewise Mal'cev operation and #P-complete otherwise. The fibres of V_D → B are connected with no homotopy from degree D on, so by Theorem 10 the criterion is the single linear equation

  h(Γ_{3211}X) + h(Γ_{1033}X) = 2 h(Γ_{2122}X),  X = X_{V_D},

among three coordinates of the problem attached to V_D, on probes of dimension D. Given that classification, which is cited and not re-audited here, the FP region of the lift-counting class over B is the face of the cone, in the full generality of that theorem.

**Primality over B.** V ×_B V′ has a fibrewise Mal'cev operation if both factors do. The converse needs a retraction of the fibre product onto a factor over B, which exists when the other factor has a section; without a section it is not claimed.

## 7. Disconnected fibres

Let q : V → B be a fibration over a finite complex whose fibres have finitely many components, each with finite homotopy groups that vanish from degree D ≥ 1 on. Let C = π₀^B(V) be the finite covering of B whose fibre over b is the set of components of q⁻¹(b). Then V → C has connected fibres and is in the setting of Section 6.

**Theorem 11.** The following are equivalent.

1. V has a fibrewise Mal'cev operation over B.
2. D_X(V) = 0 for every doubly marked probe X over B.
3. D_X(V) = 0 for the single probe X_V = (V ×_B V ×_B V)^{(D)} marked by its partial diagonals.
4. V has a fibrewise Mal'cev operation over C.

So connectivity of the fibres is not needed in Theorem 10, and the disconnected part of a target never obstructs tractability structure: only the fibrewise components matter.

Proof.

*2 ⇒ 3* is trivial. *3 ⇒ 1* is the argument of Theorem 10, which used only the three projections and the vanishing of π_i of the fibres, at every base point, for i ≥ D ≥ 1.

*1 ⇔ 4.* Since C → B is a covering, the triple fibre product C ×_B C ×_B C is the disjoint union of open and closed pieces according to which of the three coordinates coincide, and V ×_B V ×_B V decomposes accordingly. The piece where all three coincide is V ×_C V ×_C V. Given t over B, its restriction to this piece lands in the same fibrewise component, because each fibre F_i³ is connected and t(x,x,x) ≃ x; so it is a Mal'cev operation over C. Given t_C over C, define t over B piecewise: t = t_C where c₁ = c₂ = c₃; t(x,y,z) = z where c₁ = c₂ ≠ c₃; t(x,y,z) = x on the remaining pieces. The identities t(x,x,y) ≃ y and t(x,y,y) ≃ x hold on each piece.

*4 ⇒ 2.* A lift of g : X → B to V is a lift c to C followed by a lift of c to V, so

  Map_B(X,V) = ⊔_c Map_C((X,c), V),

the union over the finitely many lifts c of g. For a disjoint union of probes N_X is the Kronecker product of the matrices of the pieces, and a Kronecker product of block-rank-one matrices is block-rank-one, so let X be connected. If S or T is empty, N_X is a single row or column. Otherwise a lift c is determined by its restriction to S, and also by its restriction to T, because lifts to a covering of a connected complex are determined at one point. Rows of N^B_X are indexed by lifts on S, which are grouped by their underlying lift c_S to C, and columns likewise. The matrix is therefore block diagonal: the block of c is N^C_{(X,c)}, placed at (c|S, c|T), and distinct c occupy distinct row groups and distinct column groups. Each block is block-rank-one by Theorem 10 applied over C. So N^B_X is block-rank-one and D_X(V) = 0.

**Corollaries.**
- *Absolute case.* A π-finite space Y lies on the face if and only if every component of Y is an H-space, if and only if Y has a Mal'cev operation. For a finite groupoid this says every vertex group is abelian.
- *Coverings.* Every finite covering of B lies on the face; an equivariant Mal'cev operation on a set with a group action is t(x,y,z) = z if x = y and x otherwise.
- *Contrast with relational structures.* For finite sets with relations a Mal'cev operation does not imply the face. For fibrations it always does: the part of the target that looks like a set is a covering, lifts to a covering are unique once fixed at a point, and that uniqueness is what a relational structure lacks.

**Tractability.** By the displayed decomposition, and since the count is multiplicative over the components of X and a connected probe has at most |π₀F| lifts to C, the counting problem of V over B reduces in polynomial time to that of V over C. So tractability over C implies tractability over B. The converse, extracting a single summand c from the sum, is a separation statement of the kind of Theorem 3 of Proof.md over the covering and is not proved here.

## 8. Off the face every problem is #P-hard, with no connectivity hypothesis

The cited counting cutoff needs the base, the total space and the fibre to be simply connected. The hardness half does not need any of this, and follows directly from the deficiency.

**Disjoint marks.** Replacing X by X ∪ S × [0,1] ∪ T × [0,1], with marks S × 1 and T × 1, does not change N_X and makes the marks disjoint. Assume this below.

**Lemma (cancelling the vertex weights).** Let M be a space with π-finite components and a ∈ M. Then the loop space Ω_a M has homotopy cardinality 1/h(M_a), where M_a is the component of a. Consequently, for a probe S over B, the fibre over a of the restriction Map_B(S × S¹, V) → Map_B(S, V) to S × pt has homotopy cardinality 1/h(Map_B(S,V)_a).

Proof. Ω_a M is the fibre of the path fibration over the connected space M_a with contractible total space. The fibre in the second statement is Ω_a Map_B(S,V).

**Theorem 12.** Let V → B be as in Section 7 (in particular any π-finite space Y with homotopy below degree D, when B is a point). If D_X(V) > 0 for some doubly marked probe X, then computing h Map_B(−,V) is #P-hard under polynomial-time Turing reductions, already on probes of dimension at most max(dim X, dim S + 1, dim T + 1).

Proof. Let N = N_X, a matrix with non-negative rational entries, rows indexed by π₀Map_B(S,V) and columns by π₀Map_B(T,V), not block-rank-one by Theorem 8. Let G be a bipartite multigraph with sides L and R. Build a probe X_G over B: one copy S_u of S for each u ∈ L, one copy T_v of T for each v ∈ R, one copy of X for each edge uv glued along its marks to S_u and T_v, and one copy of S × S¹ (respectively T × S¹) glued along S × pt to each S_u (respectively T_v). Restriction to the nodes is a fibration

  Map_B(X_G, V) → ∏_u Map_B(S,V) × ∏_v Map_B(T,V)

whose fibre over a point is the product of the fibres of the pieces. Integrating homotopy cardinality over the base, the factor h(Map_B(S,V)_a) of each node is cancelled by the lemma, and

  h Map_B(X_G, V) = Σ_{σ} ∏_{uv ∈ E(G)} N(σ(u), σ(v)),

the sum over all assignments σ of row indices to L and column indices to R. This is the partition function of G for the edge-weight matrix N with no vertex weights. Let A be the symmetric matrix with blocks 0, N, Nᵀ, 0. For a connected bipartite graph, Z_A is the sum of the two values obtained from the two choices of sides; for a connected non-bipartite graph Z_A = 0; and Z_A is multiplicative over components. So Z_A is computable in polynomial time from h Map_B(−,V). The components of A are bipartite and correspond to the blocks of N, and N is not block-rank-one, so by the theorem of [Bulatov and Grohe](https://doi.org/10.1016/j.tcs.2005.09.011) computing Z_A is #P-hard.

Combined with Theorems 9 to 11:

**Corollary 1 (hardness is exactly the complement of the face).** For every fibration V → B as in Section 7, with no assumption on fundamental groups: if V has no fibrewise Mal'cev operation, then h Map_B(−,V) is #P-hard on probes of dimension at most D + 1. In the absolute case: if some component of Y is not an H-space, weighted counting of maps into Y is #P-hard.

The bound D + 1 comes from the witness X_V of dimension D with marks of dimension D. This also settles the point left open in Section 7: hardness does not have to be transported from the covering C to B.

**Corollary 2 (complete dichotomy for 1-types).** Let 𝒢 be a finite groupoid. Weighted counting of maps into B𝒢 is in FP if every vertex group is abelian and #P-hard otherwise. For a finite group G: computing |Hom(π₁X, G)| for finite 2-complexes X is in FP if G is abelian and #P-hard if not.

The statement for a finite group is not new: it is the theorem of [Samperton and Weiß](https://arxiv.org/abs/2602.02885), who also relate it to obstruction theory. It is recovered here as the 1-type case of the general statement; the extension to groupoids is immediate.

Proof. Hardness is Corollary 1 together with Theorem 9 (BG is an H-space only for abelian G); the witness has D = 2, and probes can be cut down to their 2-skeleta without changing π₁. For abelian G, |Hom(π₁X,G)| = |Hom(H₁(X),G)| is computed from a Smith normal form.

**Corollary 3 (complete dichotomy for connected 2-types).** Let Y be connected with π₁ = A, π₂ = M finite and no higher homotopy. Weighted counting into Y is in FP if Y is an H-space and #P-hard otherwise.

Proof. Hardness is Corollary 1. If Y is an H-space, A is abelian and acts trivially on M, and the k-invariant k ∈ H³(K(A,1);M) is primitive, so α ↦ k_*(α) is a homomorphism H¹(X;A) → H³(X;M). The stage K(M,2) → Y → K(A,1) is principal, so for connected X

  h Map(X,Y) = #{α : k_*α = 0} · |H²(X;M)| · |M| / (|A| · |H¹(X;M)|).

The number of zeros is |H¹(X;A)| divided by the order of the subgroup generated by the values of k_* on a generating set of H¹(X;A). Each value is the pullback of a fixed cocycle along a simplicial classifying map, and all the orders are computed by Smith normal forms.

The algorithmic half for all H-spaces is Section 9.

## 9. On the face every absolute problem is in FP

**Theorem 13.** Let Y be π-finite with homotopy below degree D, and suppose every component of Y is an H-space. Then X ↦ h Map(X,Y) is computable in polynomial time on finite simplicial complexes X of arbitrary dimension. No hypothesis on fundamental groups.

**Corollary (the absolute dichotomy).** For every π-finite space Y, weighted counting h Map(−,Y) is in FP if every component of Y is an H-space, and #P-hard otherwise. Equivalently, the FP problems of the class of finite homotopy types are exactly the points on the face D_X = 0, and all other points are #P-hard. For ordinary counting, X ↦ |[X,Y]| is in FP if every component of the free loop space LY is an H-space and #P-hard otherwise, because |[X,Y]| = h Map(X,LY).

The corollary is Theorems 9, 11, 12 and 13. The proof of Theorem 13 has a structural part, which uses the multiplication, and an algorithmic part, which uses a strict Mal'cev operation on a finite model.

*Reduction to counting classes.* Products over the components of X and sums over the components of Y reduce to X connected and Y a connected H-space. Then all components of Map(X,Y) are equivalent (Theorem 9, translations), and π_i(Map(X,Y), const) = [X, Ω^iY], so

  h Map(X,Y) = ∏_{i=0}^{D} |[X, Ω^iY]|^{(−1)^i},  |[X, Ω^iY]| = |π_i(Y)| · |[X, (Ω^iY)₀]|.

Each (Ω^iY)₀ is a connected H-space. So it suffices to compute |[X,Z]| for a connected π-finite H-space Z.

*Structure.* Let Z(n) be the Postnikov sections, L_n = [X, Z(n)], π_n = π_n(Z). Z is simple, each Z(n) is an H-space, and each L_n is a loop (a set with a product with unit and unique divisions). The projection p_n : L_n → L_{n−1} is a homomorphism of loops. The k-invariants of an H-space are primitive (classical: Kahn, Stasheff), so the obstruction

  o_n : L_{n−1} → H^{n+1}(X; π_n)

is a homomorphism from a loop to an abelian group, with kernel the image of p_n. The stage is principal, so the kernel of p_n is H^n(X;π_n) modulo the image of the homomorphism of groups

  δ_n : [X, ΩZ(n−1)] → H^n(X; π_n)

induced by the loop of the k-invariant. The fibres of a homomorphism of loops are cosets of its kernel and have equal size. Hence

  |[X,Z]| = ∏_{n=1}^{D−1} |H^n(X;π_n)| / ( |im o_n| · |im δ_n| ).

The cohomology groups are computed by Smith normal forms. It remains to compute the two images, which are subgroups of cohomology groups; for that it is enough to have, in polynomial time, a set of elements generating L_{n−1} and [X,ΩZ(n−1)] under the operation a, b, c ↦ (a/b)·c, together with their values under o_n and δ_n. A homomorphism to an abelian group sends this operation to u − v + w, so the image is the subgroup generated by the differences of the values on the generators.

*Finite models with a strict Mal'cev operation.* Let W be either Z(n−1) or ΩZ(n−1). Claim: W has a Kan simplicial model M with finitely many simplices in each dimension, determined by its simplices of dimension at most D, and a simplicial map t : M³ → M with t(x,x,y) = y and t(x,y,y) = x exactly, which induces a, b, c ↦ (a/b)·c on homotopy classes.

- For W = ΩZ(n−1): take a simplicial group Γ modelling it, a minimal subcomplex M ⊂ Γ with a retraction ρ : Γ → M, and t(x,y,z) = ρ(x y⁻¹ z). The identities hold exactly on M because ρ is the identity there.
- For W = Z(n−1): take a minimal Kan model M and a simplicial map t₀ representing m(x/y, z), where x/y comes from a homotopy inverse ψ of the shear map φ. Choose (φ,ψ) as an adjoint equivalence. Then the two homotopies from t₀(x,x,x) to x, one from φψ ≃ id and one from ψφ ≃ id, are homotopic relative to their ends, so the homotopies t₀(x,x,y) ≃ y and t₀(x,y,y) ≃ x can be chosen to agree on the diagonal. They define a homotopy on the subcomplex of M³ formed by the two partial diagonals, and homotopy extension into the Kan complex M replaces t₀ by a homotopic t with exact identities.

A minimal Kan complex with finite homotopy groups vanishing from degree D has finitely many simplices in each dimension and is D-coskeletal.

*Generators.* Simplicial maps X → M are the solutions of a constraint satisfaction instance: one variable for each simplex of X of dimension at most D, with domain the simplices of M of that dimension, and one binary constraint for each face relation. The template is fixed and finite, and t preserves all its relations and is a Mal'cev operation on each sort (across sorts set t(x,y,z) = z if x = y and x otherwise). By the algorithm of [Bulatov and Dalmau](https://doi.org/10.1137/050628957) one obtains in polynomial time a set G of solutions whose closure under coordinatewise t is the set of all solutions. Every homotopy class is represented by a simplicial map because M is Kan, so the classes of G generate [X,W] under (a/b)·c.

*Values.* Fix once a cocycle κ on M representing the k-invariant, respectively its loop. For a simplicial map g the value o_n(g) or δ_n(g) is the class of g*κ, computed simplex by simplex.

This proves Theorem 13. The algorithm uses the multiplication only to know that the count is a product of orders of images of homomorphisms; the computation itself sees only the Mal'cev operation.

**Remarks.**
- The fibrewise statement is Section 10. Over a base without a section there is no multiplication, and the structural part is redone there with the Mal'cev operation alone.
- Consistency check with Section 8: for a 2-type the formula reduces to the one in Corollary 3, since δ₂ vanishes on the discrete space ΩZ(1) = A and o₁ = 0.

## 10. The fibrewise algorithm and the full dichotomy

**Theorem 14.** Let B be a finite simplicial complex and V → B a fibration whose fibres have finitely many components, each with finite homotopy groups vanishing from degree D on. If V has a fibrewise Mal'cev operation, then for finite simplicial pairs (T,A) over B with a prescribed lift on A, the homotopy cardinality of the space Map_B^A(T,V) of lifts extending the prescription, and the number of its components, are computable in polynomial time. No hypothesis on fundamental groups, on the dimension of T, or on the existence of a section.

**Corollary (the dichotomy over a base).** For every such V → B, the problem (X,g) ↦ h Map_B(X,V) is in FP if V has a fibrewise Mal'cev operation and #P-hard otherwise. The FP problems of the class over B are exactly the points on the face D_X = 0. For ordinary counting of vertical homotopy classes of lifts to W → B the same holds with the fibrewise free loop space L_B W in place of V.

This is Theorems 11, 12 and 14. It contains the cited counting cutoff for truncated targets and removes its simple connectivity hypotheses.

Proof of Theorem 14.

*Reductions.* By Section 7, pass to the covering C of fibrewise components; a connected T has boundedly many lifts to C. So let the fibres F be connected. Then F is an H-space, hence simple, and the fibrewise Postnikov stages V(n) → V(n−1) are principal for a local system 𝓛_n of groups π_n(F) pulled back from B, with classes k_n. Write Γ_n = Map_B^A(T,V(n)) and S_n = π₀Γ_n.

*A strict operation.* Take a minimal Kan fibration M → B modelling V. It has finitely many simplices in each dimension and is determined over B by its simplices of dimension at most D; its fibrewise Postnikov quotients M(n) have the same properties. Claim: the Mal'cev operation can be chosen simplicial with t(x,x,y) = y and t(x,y,y) = x exactly. First use fibrewise homotopy extension on the partial diagonal {(x,x,y)} to make the first identity exact. A homotopy H from t(x,y,y) to x then restricts on the full diagonal to a loop γ at the identity in Map_B(V,V). Composing H with the reverse of the loop (x,y) ↦ γ(x) at the projection makes its restriction to the diagonal null relative to its ends, and a further homotopy extension makes it constant there. Now the constant homotopy on the first partial diagonal and H on the second agree on their intersection, and homotopy extension from their union gives the exact operation. It descends to every M(n), and it fixes any prescribed lift on A because t(s,s,s) = s.

*Structure from the Mal'cev operation alone.* The operation acts pointwise on Γ_n, compatibly with the projections p_n.

(a) For lifts a, b the map τ = t(−,a,b) is a self-equivalence of Γ_n with τ(a) ≃ b: on the absolute lift space this is the argument of Theorem 10, and the relative space is the fibre over the fixed point s_A of the restriction to A. Hence all components of Γ_n are equivalent, and τ is a bijection of S_n.

(b) The induced map on π_n of the fibres, π_n(F)³ → π_n(F), is a homomorphism φ with φ(u,u,w) = w and φ(u,w,w) = u. Such a homomorphism is φ(u,v,w) = u − v + w, and its existence on a group forces the group to be abelian.

(c) By naturality of the fibrewise k-invariants under the map t and (b), the obstruction o_n : S_{n−1} → H^{n+1}(T,A;𝓛_n) satisfies o_n(t(a,b,c)) = o_n(a) − o_n(b) + o_n(c). So its image is empty or a coset of a subgroup I_n, and by (a) all its nonempty fibres have the same size. The image of p_n is o_n⁻¹(0).

(d) H^n(T,A;𝓛_n) acts on S_n with orbits the fibres of p_n. By (a), applied compatibly at stages n and n−1, all nonempty fibres of p_n have the same size, namely |H^n(T,A;𝓛_n)| / |J_n|, where J_n is the image of the homomorphism δ_n : π₁(Γ_{n−1}, s) → H^n(T,A;𝓛_n) at a reference lift s.

(e) π₁(Γ_{n−1}, s) is the set of classes of lifts of the pair (T × S¹, T × pt ∪ A × S¹) extending s, and π_i(Γ, s) likewise with Sⁱ. Pointwise t induces on π₁(Γ_{n−1}, s) a homomorphism as in (b), so this group is abelian and t acts on it as u − v + w.

Therefore, with S₀ a point,

  |S_n| = |S_{n−1}| · |H^n(T,A;𝓛_n)| / ( |I_n| · |J_n| )  if 0 ∈ im o_n, and |S_n| = 0 otherwise,

and h Map_B^A(T,V) = |S_{D−1}| · ∏_{i ≥ 1} |π_i(Γ, s)|^{(−1)^i}, where each |π_i(Γ,s)| is a number of components of the same kind for the pair built from T × Sⁱ, with i ≤ D.

*Computation.* Simplicial lifts T → M(n) over B extending the prescription are the solutions of a constraint satisfaction instance over a fixed finite template: one variable for each simplex of T of dimension at most D, with domain the simplices of M(n) over its image in B, binary constraints for the face relations, and singleton constraints on A. The exact operation t preserves all of these. The algorithm of [Bulatov and Dalmau](https://doi.org/10.1137/050628957) decides solvability and returns a polynomial-size set of solutions generating all solutions under t; since M(n) → B is a Kan fibration, their classes generate S_n under t. With a fixed cocycle representing k_n, the value of o_n on a solution is the class of the pulled back cocycle, and the value of δ_n on a lift of T × S¹ is the relative obstruction class under H^{n+1}(T × S¹, T × pt ∪ A × S¹) ≅ H^n(T,A). By (c) and (e) the coset im o_n and the subgroup J_n are generated by the values on the generators, and their orders, the test 0 ∈ im o_n, and the orders of the twisted cohomology groups are computed by Smith normal forms. A reference lift s at each stage is one of the solutions returned; if there is none the count is zero.

**Remarks.**
- Theorem 13 is the case B = pt, and (b) to (e) replace the appeal to primitivity of k-invariants of H-spaces by naturality of k-invariants under t.
- The exact operation is obtained here by three homotopy extensions; the adjoint equivalence used in Section 9 is not needed.
- For non-truncated targets and sources of bounded dimension one truncates first, as in the cited cutoff; the interaction of the truncation degree with the dimension bound is treated there and not here.

## 11. What is and is not established

- Established (written): Proposition 1; Theorem 5 (the universal inequalities and their equality case); Theorem 7; Theorem 8; Theorem 9 (for connected finite homotopy types the face is exactly the H-spaces, detected by one probe) and its corollaries; Theorem 10 (over a base, the face is exactly the fibrations with a fibrewise Mal'cev operation, detected by one probe); Theorem 11 (the same with disconnected fibres; in the absolute case the face is the spaces all of whose components are H-spaces).
- Established given the cited dichotomy: Theorem 6, the tractable region of an unweighted relational class is the face D_X = 0.
- Established given the cited counting cutoff: the FP region of homotopy lift counting over a base is the face, in the generality of that theorem (simply connected base, total space and fibre).
- Established given the Bulatov–Grohe dichotomy: Theorem 12, every problem off the face is #P-hard, for all fibrations with π-finite truncated fibres and no hypothesis on fundamental groups; the complete dichotomies for finite groupoids and for connected 2-types.
- Established given Bulatov–Grohe, the Bulatov–Dalmau algorithm and primitivity of the k-invariants of H-spaces: Theorem 13 and the absolute dichotomy. For every π-finite Y, weighted counting into Y is in FP if every component is an H-space and #P-hard otherwise; ordinary counting of homotopy classes likewise with LY in place of Y.
- Established given Bulatov–Grohe and the Bulatov–Dalmau algorithm: Theorem 14 and the dichotomy over a base, with no hypothesis on fundamental groups and no section: FP exactly on the face (fibrewise Mal'cev), #P-hard off it.
- Not established: the converse of primality over a base without a section; for relational structures, a bound on how many probes X are needed for a given target; any complexity meaning of the size of D_X.
- Not new: the dichotomies themselves, and the block-rank-one condition. The new content is that the condition is a family of three-term linear relations among the coordinates of the problem, satisfied as inequalities by every problem of the class, and the primality statement of Section 4.
