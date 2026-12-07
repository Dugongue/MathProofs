# Split group actions and rigid entire witnesses: proofs

## 0. Setting and notation

O = O(C) is the ring of entire functions of z, M its fraction field, K = C(z) ⊂ M. A system S ⊂ Q̄[z][x_1, …, x_k, y_1, …, y_l] defines the Diophantine set D = { x ∈ O^k : ∃ y ∈ O^l, S(x, y) = 0 }; the pairs p = (x, y) ∈ O^{k+l} are *witnesses*.

For a witness p, let V = V_p ⊂ A^{k+l}_K be its Zariski closure over K. Evaluation at p gives an injective K-algebra map K[V] → M (p is a generic point of V), and S vanishes on V. We use:

**(F1)** K is algebraically closed in M (a meromorphic function algebraic over C(z) is rational). Hence a coordinate x_j of a witness is transcendental over K iff x_j ∉ K, iff the coordinate function x_j|_V ∈ K[V] is not in K.

**(F2)** In characteristic 0, f ∈ K(V) is algebraic over K iff δ(f) = 0 for every K-derivation δ of K(V).

A set D ⊆ O^k is *finitely determined* if there are a finite Σ ⊂ C and N ≥ 0 such that two elements of D with equal N-jets at all points of Σ coincide. The exponential set E = { (c, e^{cz}) : c ∈ C } is finitely determined (Σ = {0}, N = 0). A witness p is *rigid at Σ, N in the coordinate x_j* if every witness p' with the same N-jets as p at Σ (and at any further finite set) has x'_j = x_j. By the exponential criterion of the companion package ExponentialsAndTorusFibresOverEntireFunctions (Theorem 1), a Diophantine definition of E would make Hilbert's tenth problem over O undecidable, and every witness over (c, e^{cz}) with c ≠ 0 would have to be rigid at {0}, 0 in the coordinate u = e^{cz}.

## 1. Moving witnesses along split group actions

A *K-action of G_a* on an affine K-variety V is the same as a locally nilpotent K-derivation ∂ of K[V]; its flow is φ_s^*(f) = Σ_{n ≥ 0} s^n ∂^n(f)/n! (a finite sum). A *K-action of G_m* is the same as a Z-grading K[V] = ⊕_m K[V]_m; its Euler derivation is E(f) = Σ m f_m. Define

    Rig(V) := { f ∈ K[V] : ∂f = 0 for every locally nilpotent K-derivation ∂, and f ∈ K[V]_0 for every K-grading }.

Rig(V) is contained in the Makar-Limanov invariant ML(V) and contains K.

**Theorem A (split actions destroy rigidity).** Let p be a witness with closure V and let x_j be a coordinate with x_j|_V ∉ Rig(V). Then for every finite Σ ⊂ C and N ≥ 0 there is a witness p' with the same N-jets as p at every point of Σ and x'_j ≠ x_j. In particular, a witness is never rigid in a coordinate x_j with x_j|_V ∉ Rig(V).

*Proof.* Let B ⊂ C be the finite set consisting of Σ and the poles of the (finitely many) elements of K that occur as coefficients below.

*G_a case.* Let ∂ be a locally nilpotent K-derivation with ∂(x_j) ≠ 0 in K[V]. For every coordinate function x_i (of all k + l coordinates) and every n, ∂^n(x_i) is a polynomial in the coordinates with coefficients in K; let B also contain the poles of these coefficients (finitely many, since ∂^n x_i = 0 for n large). Then a_{i,n} := (∂^n x_i)(p) ∈ M is holomorphic off B. For s ∈ M the point φ_s(p), with coordinates

    x_i(φ_s p) = x_i(p) + Σ_{n ≥ 1} s^n a_{i,n}/n!,

lies in V(M), because the action G_a × V → V is a K-morphism. Hence S(φ_s p) = 0. Take s = ε ℓ with ε ∈ C and ℓ ∈ C[z] vanishing to order N' at each point of B, where N' ≥ N + 1 + max_{b, i, n} (pole order of a_{i,n} at b). Then each coordinate of φ_s p minus the corresponding coordinate of p is holomorphic at every b ∈ B and vanishes there to order > N. Off B everything is holomorphic. So p' := φ_{εℓ}(p) is a witness with the same N-jets as p on Σ.
Since K[V] → M is injective and ∂x_j ≠ 0, a_{j,1} ≢ 0. Choose z_1 ∉ B with a_{j,1}(z_1) ≠ 0 and choose ℓ additionally with ℓ(z_1) = 1 (possible: interpolation). Then x'_j(z_1) − x_j(z_1) = Σ_{n ≥ 1} ε^n a_{j,n}(z_1)/n! is a polynomial in ε with non-zero linear coefficient, so it is non-zero for all but finitely many ε.

*G_m case.* Let K[V] = ⊕ K[V]_m be a grading with x_j ∉ K[V]_0. Write x_i = Σ_m (x_i)_m (finite sums) and let B contain the poles of the coefficients of the (x_i)_m. For λ ∈ M^* the point λ·p with coordinates Σ_m λ^m (x_i)_m(p) lies in V(M). Put λ = e^{εℓ} with ℓ as above. Then x_i(λ·p) − x_i(p) = Σ_m (e^{mεℓ} − 1)(x_i)_m(p); each term is holomorphic off B, and at b ∈ B the factor e^{mεℓ} − 1 vanishes to order ≥ N' which absorbs the pole. So λ·p is a witness with the same N-jets on Σ. Some (x_j)_m with m ≠ 0 is non-zero in K[V], hence (x_j)_m(p) ≢ 0. Choose z_1 off B where all (x_j)_m(p) are holomorphic and that one is non-zero, ℓ(z_1) = 1. Then ε ↦ x_j(λ·p)(z_1) = Σ_m e^{mε}(x_j)_m(p)(z_1) is a non-constant exponential polynomial in ε, so some ε moves x_j(z_1). ∎

**Corollary A1 (infinitesimal criterion).** Let L ⊂ Der_K(K(V)) be the K(V)-span of all locally nilpotent K-derivations and all Euler derivations of K-gradings of K[V]. If L = Der_K(K(V)) ("V is generically split-flexible over K"), then Rig(V) = K, and no witness with closure V is rigid in any transcendental coordinate.

*Proof.* If f ∈ Rig(V) then δ f = 0 for all δ in a spanning set of Der_K(K(V)), hence for all K-derivations, so f is algebraic over K (F2), hence f ∈ K by (F1) applied to f(p). Theorem A applies to every coordinate not in K. ∎

## 2. A^1-ruled non-product fibres

**Proposition B1 (Danielewski-type surfaces).** Let p(z, w) ∈ K[w] have deg_w p ≥ 1 and n ≥ 1, and let V = { x^n y = p(z, w) } ⊂ A^3_K. Then V is generically split-flexible over K. Consequently a witness whose closure (in these three coordinates) is V is never rigid in a transcendental coordinate.

*Proof.* x^n y − p is irreducible (degree one in y, with coprime coefficients x^n and p), so K[V] is a domain of dimension 2 with x, w algebraically independent. The derivation ∂ = x^n ∂_w + p_w(z, w) ∂_y is locally nilpotent (∂x = 0, ∂w = x^n ∈ ker, ∂y = p_w(w) and ∂^{d} y = 0 for d > deg_w p) and kills x^n y − p, since ∂(x^n y − p) = x^n p_w − p_w x^n = 0. The grading deg x = 1, deg y = −n, deg w = 0 (and deg z = 0) is preserved by the equation; its Euler derivation is E = x ∂_x − n y ∂_y. If a ∂ + b E = 0 in Der_K(K(V)), evaluating on x gives b x = 0, so b = 0; evaluating on w gives a x^n = 0, so a = 0. Two independent derivations span the 2-dimensional Der_K(K(V)). Apply Corollary A1. ∎

For n = 1 one also has the second locally nilpotent derivation y ∂_w + p_w ∂_x, and ML(V) = K; for n ≥ 2, ML(V) = K[x] is non-trivial, but the torus action still moves x. So both the flexible and the non-flexible Danielewski surfaces are excluded.

**Proposition B2 (Koras–Russell type threefolds).** Let V = { x + x^2 y + s^2 + t^3 = 0 } over K (or the same with coefficients a(z), b(z) ∈ K^* in front of s^2, t^3). Then V is generically split-flexible over K.

*Proof.* ∂_1 = x^2 ∂_s − 2 s ∂_y and ∂_2 = x^2 ∂_t − 3 t^2 ∂_y are locally nilpotent and kill the equation; the grading (x, y, s, t) ↦ (6, −6, 3, 2) preserves it, with Euler derivation E. On the coordinates (x, s, t) — which form a transcendence basis of K(V) — the three derivations act by the matrix with rows (0, x^2, 0), (0, 0, x^2), (6x, 3s, 2t), whose determinant is 6 x^5 ≠ 0. So they span the 3-dimensional Der_K(K(V)). ∎

(With coefficients a, b the same derivations work after scaling: ∂_1 = x^2 ∂_s − 2 a s ∂_y, ∂_2 = x^2 ∂_t − 3 b t^2 ∂_y.)

The same check shows that affine spaces, split affine toric varieties (Euler derivations of the r independent gradings), and the hypersurfaces x y = p(z, w_1, …, w_r) with p non-constant in w (derivations x ∂_{w_i} + p_{w_i} ∂_y together with E = x ∂_x − y ∂_y; on the transcendence basis x, w_1, …, w_r the matrix is triangular with diagonal x, …, x) are excluded as closures of rigid witnesses.

**Remark (what Rig(V) ≠ K needs).** Theorem A says a rigid transcendental coordinate must lie in Rig(V). By Corollary A1, Rig(V) ≠ K exactly when split actions do not span the tangent directions generically. A cylinder A^1 × C over a hyperbolic curve C has Rig = K[C], but then the C-coordinate of an entire witness is an entire section of a hyperbolic curve family, hence algebraic by the companion classification of transcendence-degree-one entire solutions; so it is not a transcendental rigid coordinate. A rigid coordinate must therefore come from a closure V with κ-type directions that are not split-group orbits: twisted tori (excluded separately by the companion package EntireSectionsOfTwistedToriAreCosets), A^1-fibrations over complete bases, or varieties with non-negative log Kodaira dimension.

## 3. Semi-abelian fibres with constant coefficients

**Theorem C (isotrivial semi-abelian fibres).** Let G be a semi-abelian variety over C, D ⊂ G an effective divisor with X := G \ D affine (D ample), and let X ⊂ A^m be a closed embedding over C. Suppose the closure V of a witness lies in the constant variety X_K (its equations have constant coefficients), and that the coordinates of V are restrictions of coordinates of X. Then every witness with closure V is of monomial type, hence (by ExponentialsAndTorusFibresOverEntireFunctions, Theorem 4(a)) not rigid in any transcendental coordinate.

*Proof.* A witness p ∈ X(O) is an entire curve f: C → X ⊂ G. By the logarithmic Bloch–Ochiai theorem (Noguchi 1981; see Noguchi–Winkelmann, *Nevanlinna Theory in Several Complex Variables and Diophantine Approximation*, 2014, Ch. 4–6) the Zariski closure of f(C) in G is a translate g + H of a semi-abelian subvariety H. The curve f is Zariski dense in g + H and avoids D ∩ (g + H). By the second main theorem of Noguchi–Winkelmann–Yamanoi (Acta Math. 188, 2002) a Zariski-dense entire curve in a semi-abelian variety meets every non-empty effective divisor; hence D ∩ (g + H) = ∅ and g + H ⊂ X. A closed subvariety of the affine X is affine, so g + H is an affine semi-abelian variety translate, i.e. H is an algebraic torus (an affine semi-abelian variety has trivial abelian part, since abelian varieties of positive dimension are not affine and H → its abelian quotient would be surjective with affine source onto a complete target, forcing the target to be a point). Choose an isomorphism H ≅ G_m^r over C. Then f = g + τ(t) with t = (e^{h_1}, …, e^{h_r}) entire units, and every coordinate function of X restricted to g + H is a Laurent polynomial in τ with constant coefficients. So p = Φ(t) with Φ ∈ C[τ^{±1}]^m: monomial type. ∎

**Status of the non-isotrivial case.** For a semi-abelian scheme over a Zariski-open subset of the z-line with moving divisor D_z, the analogous statement needs a log Bloch–Ochiai theorem with moving targets (closure of an entire section is a translate of a semi-abelian subgroup scheme). The torus part with Galois twist is EntireSectionsOfTwistedToriAreCosets (Theorem 1). For a non-isotrivial abelian part we do not have a written proof, and we leave this case open; if the moving-target statement holds, the same argument (affine ⇒ torus part) makes all such witnesses non-rigid.

## 4. Consequences for the exponential set

**Corollary D.** In any Diophantine definition of E = { (c, e^{cz}) } over O with coefficients in Q̄[z], for every c ≠ 0 and every witness p over (c, e^{cz}), with closure V:
1. trdeg_K V ≥ 2, and V is not of monomial, line, split-torus or twisted-torus type (companion packages);
2. the coordinate u (= e^{cz}) lies in Rig(V): it is killed by every locally nilpotent K-derivation of K[V] and is homogeneous of degree 0 for every K-grading of K[V];
3. in particular V is not generically split-flexible over K: not A^n, not a Danielewski surface x^n y = p(z, w) with deg_w p ≥ 1, not a Koras–Russell threefold, not a split toric variety, and not (if u is a coordinate of the constant part) an affine open of a constant semi-abelian variety.

*Proof.* Item 2 is Theorem A with Σ = {0}, N = 0 applied to j = u: a moved witness p' would give (c', u') ∈ E with c'(0) = c(0), hence c' = c, and u' ≠ e^{cz}, impossible. Item 3 follows from Corollary A1 and Propositions B1, B2 and Theorem C. ∎

This turns the vague requirement "rigid entire sections" into a checkable algebraic one: the defining system must have, over K, a witness variety whose split-group invariant ring Rig(V) contains a transcendental (non-K) function that is the coordinate u. Examples of affine K-varieties with transcendental elements in Rig(V) and no hyperbolic quotient — the remaining candidates — include twisted (non-split) forms of flexible varieties, varieties of log general type that are not hyperbolic, and non-isotrivial semi-abelian fibres.

## Status

Cited, not reproved: Borel/Green and the companion classification results (for Corollary D item 1); the logarithmic Bloch–Ochiai theorem; the Noguchi–Winkelmann–Yamanoi second main theorem for semi-abelian varieties; standard facts on locally nilpotent derivations and gradings (G_a- and G_m-actions). Everything else is proved above.
