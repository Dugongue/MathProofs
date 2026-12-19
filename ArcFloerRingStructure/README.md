# The Arc-Floer ring: Hodge windows, nilpotence, character selection and semihomogeneous computations

Status: **Informal, for review.**

## Summary

The Hexagon preprint "The Arc-Floer Conjecture" (hexagon:2612.04158v1, part of N. Budur's *Loops and mirrors* project) proves the multiplicative Arc-Floer conjecture (Theorem A there). For a germ f : (C^N,0) → (C,0) with an isolated critical point, the algebra AH(f) = Q·1 ⊕ ⊕_{m>0} H_c^{2md+•}(R_m;Q) of restricted contact loci, with the restricted principal-parts fusion product of hexagon:2612.04147, is isomorphic as a unital bigraded algebra to SH(f) = Q·1 ⊕ ⊕_{m>0} HF^•(φ^m,+;Q) with the finite-slope pair-of-pants product. Both source papers say that their AI-generated content has not yet been verified. Every statement below that uses them is labelled accordingly.

This note treats the ring as an invariant of the singularity. The arc side has structure that the Floer side does not visibly have: mixed Hodge structures, source rotations and resolution strata. All of it is compatible with the product, and we use it to constrain the Floer ring. Main results:

1. **Hodge-window nilpotence theorem.** The reduced Hodge types (P,Q) of AH^j_m lie in the window |P−Q| ≤ d, j−d ≤ P+Q ≤ j, max(P,Q) ≤ (1−lct)m + d. Since types add under fusion, every element that is not Hodge–Tate of type (j/2, j/2) with weight equal to degree is nilpotent, with an explicit index. Every element of degree j > 2(1−lct)m is nilpotent. On the cusp the bound is sharp: it predicts r̂^4 = 0 while r̂^3 ≠ 0.
2. **Character selection rule.** A product of classes at orders m and ℓ sees only their parts fixed by the g-th power of the source rotation, g = gcd(m,ℓ). For coprime orders only rotation-invariant classes multiply. Eigenvalues of the order-m rotation are g_S-th roots of unity, with g_S = gcd of the multiplicities on a resolution stratum. A class whose character has exact order r kills every class of order not divisible by r. In the semihomogeneous case the terminal classes carry exactly the Milnor monodromy eigenvalues.
3. **Semihomogeneous and A_1 computations.** We give the complete Poincaré series in (m,j) for every semihomogeneous germ in all degrees, and a congruence calculus for products. The positive-order ideal satisfies I^3 = 0 and I^2 ≠ 0 for: A_1 with N ≥ 5 (I^2 ≠ 0 when N is odd); ordinary plane e-fold points with e ≥ 4; and semihomogeneous germs with e ≥ 3N−2, N ≥ 4. For A_1 in every N we determine the product skeleton, including v_k·v_h = (−1)^{d/2}·2·w_{k+h} ≠ 0 for N odd in all negative degrees. In all these cases AH(f) ≅ SH(f) is not finitely generated.
4. **Two-variable Poincaré series.** The E_1-level series is P_1(s,u) = 1 + Σ_S P^c_{T_S}(u) Π_{i∈S} x_i/(1−x_i) with x_i = s^{N_i}u^{2(N_i−ν_i)}. This is the Betti-number shadow of the Denef–Loeser formula. It is a rational upper bound, sharp under E_1-degeneration, and has the same Euler specialization. We conjecture that the true series is rational, and state a two-variable "Floer monodromy conjecture". The checks on A_1, semihomogeneous germs and the cusp pass.

No earlier entry changes. This note complements the companion note *ArcFloerAdditiveConsequences* (same series; its Results 3, 6–8 on the top degree, the equivariant Lefschetz identity, the conjectured equivariance of the cap map and the transported Hodge structures).

## Notation and conventions

- f : (C^N,0) → (C,0) has an isolated critical point, d = N−1 ≥ 1. V_m = (tC[t]/(t^{m+1}))^N and R_m = {γ ∈ V_m : f(γ) ≡ t^m mod t^{m+1}}.
- AH^j_m = H_c^{2md+j}(R_m;Q), AH = Q·1 ⊕ ⊕_{m>0,j} AH^j_m with restricted fusion ⋆. I = ⊕_{m>0} AH_m is the positive-order ideal.
- SH^j_m = HF^j(φ^m,+;Q), and Φ : AH → SH is the isomorphism of Theorem A of hexagon:2612.04158.
- T_m : V_m → V_m, γ(t) ↦ γ(e^{2πi/m}t) is the source rotation. It preserves R_m.
- h : Y → C^N is a log resolution that is an isomorphism off 0, with div(f∘h) = Σ N_iE_i and K_{Y/C^N} = Σ(ν_i−1)E_i, so ν_i is the log discrepancy. The strict transform is included with N = ν = 1. For a stratum S (a set of components with E_S° ≠ ∅ containing at least one exceptional component), T_S is its angular cover, a smooth variety of pure dimension d (hexagon:2612.04147, §7).
- lct = lct_0(f). For every component meeting h^{-1}(0) we have ν_i ≥ lct·N_i.
- **Reduced Hodge type.** AH^j_m carries Deligne's mixed Hodge structure on H_c^{2md+j}(R_m). For x in the Deligne component I^{p,q}, put (P,Q) = (p−md, q−md) and W = P+Q, the reduced weight. Fusion is a morphism of MHS (hexagon:2612.04147, Thm 5.2) and the shift md is additive in m, so **reduced types add under fusion.**

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Hodge window: every class of AH^j_m has reduced type (P,Q) with \|P−Q\| ≤ d, j−d ≤ W ≤ j, max(P,Q) ≤ (1−lct)m+d; also j ≤ 2(1−lct)m+2d | PROVED MODULO hexagon:2612.04147 (Prop 7.1, Thm 5.2) |
| 2 | Nilpotence: if x has reduced type (P,Q) and x^n ≠ 0, then n\|P−Q\| ≤ d, n(j−W) ≤ d and n(j/2 − (1−lct)m) ≤ d. Non-nilpotent elements are Hodge–Tate with W = j = 2P, P ≤ (1−lct)m. W_{j−1}AH^j_m is nil | PROVED MODULO same |
| 3 | Floer form: every x ∈ SH^j_m with j > 2(1−lct)m is nilpotent, with x^n = 0 for n > d/(j/2 − (1−lct)m); if lct = 1, every element of positive degree is nilpotent | PROVED MODULO Thm A of hexagon:2612.04158 + #1 |
| 4 | Sharpness on the cusp y²−x³: #2 predicts r̂^4 = 0, p̂^2 = 0, q̂^3 = 0, ζ̂^2 = 0, all consistent with the product table of hexagon:2612.04158, Ex. 15.3, where r̂_0^3 ≠ 0 | PROVED (consistency) |
| 5 | Character selection: x⋆y = π_g(x)⋆π_g(y) ∈ Fix(T_{m+ℓ}^g), where g = gcd(m,ℓ) and π_g projects onto Fix(T^g). For coprime orders only T-invariant parts multiply | PROVED MODULO hexagon:2612.04147 (§2.3, Prop 2.4) |
| 6 | Eigenvalues of T_m on AH_m are g_S-th roots of unity, g_S = gcd{N_i : i ∈ S}, for strata S carrying an order-m contact vector. A class of exact character order r annihilates every class of order not divisible by r | PROVED MODULO hexagon:2612.04147 (Prop 7.1) |
| 7 | Semihomogeneous germs (smooth projective tangent cone of degree e): explicit Poincaré series in (m,j) in all degrees; link classes are T-invariant; terminal classes carry the Milnor monodromy eigenvalues | PROVED MODULO hexagon:2612.04147 (§14) |
| 8 | I^3 = 0 and I^2 ≠ 0 for: A_1 with N ≥ 5 odd; ordinary plane e-fold point with e ≥ 4; semihomogeneous with e ≥ 3N−2, N ≥ 4. I^3 = 0 also for A_1 with N ≥ 6 even. I^{2d+1} = 0 when e = N | PROVED MODULO hexagon:2612.04147 (§14, Prop 11.1) |
| 9 | A_1 (f = Σx_i²) in every N: product skeleton. v_k⋆v_h = (−1)^{d/2}·2·w_{k+h} ≠ 0 for N odd; v_k⋆v_h = 0 for N even; v_k annihilates every class of odd order for N odd; the only other products that can be nonzero are listed | PROVED MODULO same |
| 10 | In the cases of #8, AH(f) ≅ SH(f) is not finitely generated. In general, if I is nil then AH(f) is not finitely generated | PROVED (given #8) |
| 11 | Isolated canonical singularities: the positive-order degree-0 ideal is nilpotent; with #2, every homogeneous element with j ≥ 0 is nilpotent | PROVED MODULO hexagon:2612.04147 (Thm G, Cor 13.3) |
| 12 | E_1 Poincaré series P_1(s,u) (formula above): rational, coefficientwise ≥ P(s,u), equal under E_1-degeneration, same value at u = −1 | PROVED MODULO hexagon:2612.04147 (Prop 7.1) |
| 13 | I is nil for every isolated f (equivalently AH(f)_red = Q) | CONJECTURE (true in all cases of #8, f = xy, the cusp) |
| 14 | P(s,u) is rational; poles along s^{N}u^{2(N−ν)} = 1 force e^{−2πiν/N} to be a monodromy eigenvalue | CONJECTURE (checked on A_1, semihomogeneous, cusp) |
| 15 | The ring cannot see ν_i through characters: characters coming from E_i are deck characters (N_i-th roots of unity). Any ring-level route to the Denef–Loeser monodromy conjecture must go through degrees or slopes | OBSTRUCTION |
| 16 | Plane curves: the ring AH(f) ≅ SH(f) is an embedded topological invariant. In every dimension min{m : AH_m ≠ 0} = mult(f), so topological invariance of the ring would imply Zariski's multiplicity conjecture | PROVED MODULO Thm A + isotopy invariance of surface Floer theory; the implication is PROVED |

## 1. The Hodge window and nilpotence

**Lemma 1.1 (window).** Let x ∈ AH^j_m ⊗ C have reduced type (P,Q). Then
(i) W ≤ j; (ii) W ≥ j−d; (iii) |P−Q| ≤ d; (iv) max(P,Q) ≤ (1−lct)m + d; (v) j ≤ 2(1−lct)m + 2d.

*Proof.* By hexagon:2612.04147, Prop 7.1, R_m (after multiplying by a free affine factor, which changes nothing up to a Tate twist) has a finite filtration by closed algebraic subsets. Its successive differences are disjoint unions of smooth varieties U_{S,w}, indexed by strata S and contact vectors w ∈ Z_{>0}^S with Σ w_iN_i = m, and there is an MHS isomorphism (their (7.4))

  H_c^{2md+j}(U_{S,w})(md) ≅ H_c^{j+2a(w)}(T_S)(a(w)),  a(w) = Σ w_i(ν_i − N_i).

The localization sequences are exact sequences of MHS. So the twisted group AH^j_m(md) has a finite filtration by sub-MHS whose graded pieces are subquotients of ⊕_{S,w} H_c^{s}(T_S)(−A), with A := −a(w) = Σ w_i(N_i−ν_i) and s := j − 2A. Hodge numbers of subquotients are bounded by those of the source, so it suffices to check (i)–(v) on H_c^s(T)(−A) for T smooth of pure dimension d.

By Poincaré duality, H_c^s(T) ≅ H^{2d−s}(T)^∨(−d). Deligne's bounds for the smooth variety T say that H^{k}(T) has types (p',q') with 0 ≤ p',q' ≤ min(k,d) and p'+q' ≥ k. Hence H_c^s(T) has types (p,q) = (d−p', d−q') with p,q ∈ [max(0,s−d), d] and p+q ≤ s. The twist (−A) gives P = p+A, Q = q+A. Then:
(i) W = p+q+2A ≤ s+2A = j.
(ii) p+q ≥ 2max(0,s−d) ≥ s−d, so W ≥ s−d+2A = j−d.
(iii) |P−Q| = |p−q| ≤ d.
(iv) P ≤ d + A. Since ν_i ≥ lct·N_i for every component meeting h^{-1}(0), A ≤ (1−lct)Σw_iN_i = (1−lct)m.
(v) j = s+2A ≤ 2d + 2(1−lct)m. ∎

**Theorem 1.2 (nilpotence).** Let x ∈ AH^j_m ⊗ C, m > 0, be of a single reduced type (P,Q). If x^n ≠ 0, then

  n|P−Q| ≤ d,  n(j − P − Q) ≤ d,  n(max(P,Q) − (1−lct)m) ≤ d,  n(j/2 − (1−lct)m) ≤ d.

*Proof.* Fusion is a morphism of MHS (hexagon:2612.04147, Thm 5.2). Deligne's splitting I^{p,q} is functorial and compatible with tensor products, so x^n lies in AH^{nj}_{nm} with reduced type (nP, nQ). Apply Lemma 1.1 (iii), (ii), (iv), (v) to x^n. ∎

**Corollary 1.3.** (a) Every element of AH⊗C whose Deligne components all lie outside the Hodge–Tate diagonal {P = Q, W = j} is nilpotent. In a graded-commutative Q-algebra the nilpotent elements form an ideal N, so AH⊗C / N is a quotient of the subalgebra H^{HT} := ⊕_{m,j} I^{j/2+md, j/2+md}(AH^j_m⊗C), which is a subalgebra because types add. (b) Over Q: W_{j−1}AH^j_m ⊂ N for all m > 0, j. (c) Every non-nilpotent homogeneous element satisfies j/(2m) ≤ 1−lct. *Proof.* Components with P ≠ Q or W < j are nilpotent by Theorem 1.2, and N is an ideal. Elements of W_{j−1} have all components with W < j. ∎

**Corollary 1.4 (Floer side).** Transport by Φ. Every x ∈ SH^j_m(f) with j > 2(1−lct)m is nilpotent, and x^n = 0 for n > d/(j/2 − (1−lct)m). If lct = 1, every element of positive degree is nilpotent, with x^n = 0 for n > 2d/j. The Hodge-type conclusions transport to SH(f)⊗C through Φ as a multiplicative 4-grading (m, j, P, Q). That grading depends on Φ and is not claimed to be intrinsic to Floer theory. *Proof.* The degree bound needs only Lemma 1.1(v), applied to x^n. ∎

The degree bound (v) is the arc-side form of McLean's top-degree theorem (arXiv:1608.07541); compare the companion note, Result 3. The new content of Theorem 1.2 is in the first two inequalities, which come from the Hodge structure.

**Example 1.5 (cusp, sharpness).** f = y²−x³, d = 1, lct = 5/6, so 1−lct = 1/6. In the basis of hexagon:2612.04158, Ex. 15.3, the classes p̂_k, q̂_k, r̂_k, ζ̂_k sit in bidegrees (6k+2, 2k+2), (6k+3, 2k+2), (6k+4, 2k+2), (6k, 2k+2). The last inequality of Theorem 1.2 gives n·(k+1 − m/6) ≤ 1, i.e. n·2/3 ≤ 1, n·1/2 ≤ 1, n·1/3 ≤ 1 and n·1 ≤ 1 respectively. Hence p̂^2 = 0, q̂^3 = 0, r̂^4 = 0 and ζ̂^2 = 0. The table there has r̂_{0,+1}^2 = p̂_{1,+1} and p̂_{1,+1}r̂_{0,+1} = ζ̂_2 ≠ 0, so r̂_0^3 ≠ 0 and the bound is attained. It also has q̂q̂ = (scalar)·ζ̂ and ζ̂·I = 0, both consistent. Every positive-order element of the cusp ring is nilpotent.

## 2. Characters: the selection rule

**Theorem 2.1 (selection rule).** Let x ∈ AH_m, y ∈ AH_ℓ and g = gcd(m,ℓ). Let π_g^{(m)} = (g/m) Σ_{s=0}^{m/g−1} T_m^{gs} be the rational projector onto Fix(T_m^g). Then

  x ⋆ y = π_g^{(m)}(x) ⋆ π_g^{(ℓ)}(y),  and x ⋆ y ∈ Fix(T_{m+ℓ}^g).

In particular, for gcd(m,ℓ) = 1 only the T-invariant parts multiply, and the product is T-invariant.

*Proof.* hexagon:2612.04147, §2.3, proves μ(T_m^{−ℓ}x, T_ℓ^{−m}y) = μ(x,y) for fusion μ on relative homology, by rotating the two centres once about each other. The operators T_m^{−ℓ} and T_ℓ^{−m} have coprime orders m/g and ℓ/g, so the Chinese remainder theorem gives invariance under each one separately; this is stated there. Alexander duality turns this into the same statement on H_c, with the exponents possibly inverted. Decompose over a cyclotomic field K. If T_m x = λx then (λ^{±ℓ} − 1)(x⋆y) = 0, so x⋆y = 0 unless λ^ℓ = 1. Together with λ^m = 1 this means λ^g = 1. The sum of the eigenspaces with λ^g = 1 is Fix(T_m^g), which proves the first identity; the same holds for y. Prop 2.4 there gives T_{m+ℓ}(x⋆y) = T_m x ⋆ T_ℓ y, hence T_{m+ℓ}^g(x⋆y) = x⋆y for x, y fixed by T^g. The projector is rational. ∎

**Proposition 2.2 (eigenvalue localization).** Every eigenvalue λ of T_m on AH_m⊗K satisfies λ^{g_S} = 1 for some stratum S that admits w ∈ Z_{>0}^S with Σ w_iN_i = m, where g_S = gcd{N_i : i ∈ S}. For |S| = 1 this means λ^{N_i} = 1 with N_i | m.

*Proof.* Source rotation preserves the centre of the lifted arc and its contact orders, so it preserves each U_{S,w}. On leading normal coefficients it acts by a_i ↦ e^{2πiw_i/m}a_i. It acts linearly on the affine fibres, preserving the complex orientation, so the identification (7.4) is equivariant, with T_m acting on T_S = {(x,a) ∈ E_S° × (C*)^S : u(x)Π a_i^{N_i} = 1} through the element b = (e^{2πiw_i/m})_i. This element lies in G_S = ker(Π b_i^{N_i}). Write the character as g_S times a primitive character; then G_S has identity component a torus and π_0(G_S) = Z/g_S. The identity component acts trivially on cohomology, so b^{g_S} acts trivially on H_c(T_S). The filtration of AH_m is T_m-stable and finite groups are semisimple in characteristic 0, so the eigenvalues on AH_m are among those on ⊕ H_c(T_S). ∎

**Corollary 2.3.** A class whose T-character has exact order r annihilates every class of order ℓ with r ∤ ℓ. *Proof.* If λ has exact order r and λ^{gcd(m,ℓ)} = 1, then r | ℓ. ∎

Under the conjectural equivariance of the cap map (companion note, Conjecture 7: T_m ↔ the Z/m-action of φ on HF(φ^m,+)), Theorem 2.1 becomes a Floer statement: the pair-of-pants product HF(φ^m)⊗HF(φ^ℓ) → HF(φ^{m+ℓ}) factors through the φ^{gcd(m,ℓ)}-fixed parts. Geometrically this is the expected effect of braiding two inputs, which acts on them by φ^ℓ and φ^m. Unconditionally, Φ∘T∘Φ^{-1} is a family of ring automorphisms of SH(f) satisfying the same laws.

## 3. Semihomogeneous germs and A_1

Let f = g + (higher-order terms), where g is homogeneous of degree e ≥ 2 and X = {g = 0} ⊂ P^{N−1} is smooth. Put σ = N − e, F = {g = 1} (Milnor fibre, a bouquet of μ = (e−1)^N spheres of dimension d), and L = {g = 0} ∩ S^{2N−1}, the link of the cone, which is a circle bundle over X.

**Additive input (hexagon:2612.04147, §14, (14.3)–(14.5)).** The source-order filtration of R_m degenerates, with short exact localization sequences, and (with σ as above)

  AH^j_m ≅ ⊕_{1≤a, ea<m} H^{2σa+j−1}(L;Q) ⊕ [e|m] H_c^{2σ(m/e)+j}(F;Q).

The stratum of source order a is an iterated affine bundle over the punctured cone C° = L×R_{>0} when ea < m (the *link classes at level a*), and is F × C^{N(m−a)} when ea = m (the *terminal classes*). The extracted text of that paper drops the symbol σ; the exponents above follow from the rank computation N(m−a)−(m−ea) = md−σa given there.

**Lemma 3.1.** Let n = d−1 and let p = dim H^n_prim(X) = ((e−1)^N + (−1)^N(e−1))/e, where for n = 0 we put p = #X − 1. Then H^•(L;Q) = Q[0] ⊕ Q^p[n] ⊕ Q^p[n+1] ⊕ Q[2n+1].
*Proof.* Use the Gysin sequence for the circle bundle L → X, whose Euler class is ± the hyperplane class h: H^k(L) = coker(h : H^{k−2}X → H^kX) ⊕ ker(h : H^{k−1}X → H^{k+1}X). Lefschetz and hard Lefschetz make h injective below the middle degree and surjective above it. The cokernel in degree n and the kernel in degree n+1 are both the primitive part. The value of p is the standard primitive middle Betti number of a degree-e hypersurface. ∎

So every class has degree j = c − 2σa for a *type* c ∈ {1, d, d+1, 2d}, with level a ≥ 1:
- link classes at level a (ea < m): c = 1 (multiplicity 1), c = d (p), c = d+1 (p), c = 2d (1);
- terminal classes (m = ea): c = d (multiplicity μ, lifting H_c^d(F)), c = 2d (multiplicity 1, lifting H_c^{2d}(F) = Q).

**Proposition 3.2 (Poincaré series).** P(s,u) := Σ dim AH^j_m s^m u^j equals

  P(s,u) = 1 + [s^e u^{−2σ} / (1 − s^e u^{−2σ})] · [ s·u·(1 + p u^{d−1} + p u^d + u^{2d−1}) / (1−s) + μ u^d + u^{2d} ].

*Proof.* Sum the additive formula. Each level a contributes Σ_{m>ea} s^m = s^{ea+1}/(1−s) times u^{1−2σa}P_L(u) from the link, and s^{ea}u^{−2σa}P^c_F(u) from the terminal stratum. ∎

*Checks.* At u = −1 one gets χ(AH_m) = [e|m](1 + (−1)^dμ) = Λ(φ^m), since the monodromy of g has order e and A'Campo's formula has a single term. For f = xy (e = N = 2) the formula gives m−1 classes in each of degrees 1 and 2, matching hexagon:2612.04158, §15.1. For the cubic in five variables (p = 10, μ = 32) it reproduces the degree-0 table of Ex. 15.2 there. All dimensions depend only on (N,e).

**Characters.** On the terminal stratum, T_m multiplies the leading coefficient v ∈ F by e^{2πia/m} = e^{2πi/e}, which is the geometric monodromy of g; it acts linearly on the affine factor. On a link stratum it acts on C° through the connected group C*, hence trivially on cohomology. The short exact sequences (14.5) split T-equivariantly. Therefore **link classes are T-invariant, and the λ-eigenspace of AH_{ek} for λ ≠ 1 maps isomorphically onto the λ-eigenspace of the Milnor monodromy on H_c^•(F).** With Corollary 2.3: a terminal class with monodromy eigenvalue of exact order r kills every class of order not divisible by r.

**Lemma 3.3 (congruence calculus).** Let x, y have types c_1, c_2 and levels a_1, a_2. If x⋆y ≠ 0, then there is a type c′ such that D := c_1+c_2−c′ ∈ 2σZ (D = c_1+c_2−c′ if σ = 0), and x⋆y lies in classes of type c′ at level a′ = a_1+a_2 − D/(2σ). Such classes must exist in order m_1+m_2: a link class needs ea′ < m_1+m_2, a terminal class needs ea′ = m_1+m_2. *Proof.* Degrees add, and the classes present in a given bidegree are exactly the ones listed. ∎

**Lemma 3.4 (terminal products).** Let x, y be terminal at orders ek, eh, with ρ_k(x) = α ∈ H_c^d(F), ρ_h(y) = β. Suppose the bidegree (e(k+h), 2d − 2σ(k+h)) contains only the terminal top class w_{k+h} (normalized by ∫_F ρ(w) = 1). Then x⋆y = (∫_F α∪β)·w_{k+h}.
*Proof.* hexagon:2612.04147, Prop 11.1: restriction to the last source-order stratum is multiplicative, ρ_{k+h}(x⋆y) = ρ_k(x)∪ρ_h(y). It is injective on a bidegree containing only the terminal class. ∎

**Theorem 3.5.** (a) *Large degree:* if N ≥ 4 and e ≥ 3N−2, the only products that can be nonzero are (type 1)·(type d) → type d+1 and (type d)·(type d) → type 2d, both at level a_1+a_2. Hence I^3 = 0. Moreover I^2 ≠ 0: for terminal x, y one has x⋆y = (∫α∪β)·w, and the intersection form on H_c^d(F) is nonzero.
(b) *Ordinary plane e-fold point* (N = 2, e ≥ 4): the only products that can be nonzero are (degree-odd type 1)·(type 1) → type 2. So I^3 = 0, and I^2 ≠ 0 by the terminal products, since the skew form on H_1 of the Milnor fibre (genus (e−1)(e−2)/2 ≥ 1) is nonzero.
(c) *σ = 0* (e = N): all degrees lie in [1, 2d], so I^{2d+1} = 0.

*Proof.* (a) Here 2|σ| = 2(e−N) ≥ 4d. Over all type triples, D ranges in [2−2d, 4d−1], so D ∈ 2σZ forces D = 0. The triples with D = 0 for d ≥ 3 are (1,d,d+1) and (d,d,2d). Type d+1 and type 2d classes therefore annihilate everything, and type 1 squares are zero, which gives I^3 = 0. For terminal x, y the target bidegree contains only w: a type-2d link class at level k+h would need e(k+h) < e(k+h), and the other types would need D′ ∈ {2d−1, d, d−1} ⊂ 2σZ \ {0}, which is impossible. Lemma 3.4 applies. The intersection form of the Milnor fibre of g is nonzero for e ≥ 3: its radical is ker(M−1) (Arnold–Gusein-Zade–Varchenko), which is not all of H_d(F) for a homogeneous g of degree e ≥ 3. So there are α, β with ∫α∪β ≠ 0.
(b) The types are 1 and 2, with 2|σ| = 2(e−2) ≥ 4, and D ∈ {0,1,2,3}. Only D = 0 survives, from (1,1) → 2. Terminal products are handled as in (a): the target type 1 would need an odd D′ ∈ 2σZ.
(c) For σ = 0 every degree is c ∈ {1,…,2d}, and products add degrees. ∎

**Theorem 3.6 (A_1 in every N).** Let f = x_1²+…+x_N², so e = 2, σ = d−1, F ≅ T*S^d, and L = V_2(R^N) (orthonormal 2-frames). Rationally, H^•(L) = H^•(S^{2d−1}) for d even and H^•(S^d × S^{d−1}) for d odd, so p = 0 or 1 respectively. Write v_k ∈ AH_{2k}^{d−2σk} and w_k ∈ AH_{2k}^{2d−2σk} for lifts of the terminal classes ([S^d]-dual and point class).
(a) Let N ≥ 3. (For N = 2, i.e. f = xy, the positive-order ideal squares to zero by hexagon:2612.04158, §15.1.) For every k, h ≥ 1 the bidegree of w_{k+h} contains only w_{k+h}. Hence v_k⋆v_h = (−1)^{d/2}·2·w_{k+h} ≠ 0 for d even, and v_k⋆v_h = 0 for d odd. These are the self-intersection numbers of the vanishing sphere. For d = 2, k = h = 1 this is v⋆v = −2u_4 of hexagon:2612.04158, Ex. 15.1. For k+h > 2 the products lie in negative degrees and are new.
(b) The character of v_k is (−1)^{d+1}, the degree of the antipodal map, which is the Picard–Lefschetz monodromy. For N odd, v_k annihilates every class of odd order. Every other class is T-invariant.
(c) For N ≥ 5 the only products that can be nonzero are:
  - N odd (d even ≥ 4): (type 1)·(type 1) → type 2d at level a_1+a_2+1, and v_k⋆v_h as in (a);
  - N even (d odd ≥ 5): (type 1)·(type 1) → type 2d at level a_1+a_2+1; (type 1)·(type d) → type d+1 at level a_1+a_2; (type d)·(type d) → type 2d at level a_1+a_2. Terminal·terminal products here are zero by (a).
In both cases I^3 = 0, and I^2 ≠ 0 for N odd.

*Proof.* (a) In bidegree (2(k+h), 2d−2σ(k+h)): a type-2d link class needs level k+h < (k+h), which is impossible; a type-1 class has the wrong parity; for d odd, type d (degree of parity d, hence odd) has the wrong parity, and type d+1 would need level k+h−1/2. So only w_{k+h} is present, and Lemma 3.4 together with S^d·S^d = (−1)^{d(d−1)/2}χ(S^d) gives the formula. (b) The leading coefficient is multiplied by e^{2πi a/(2a)} = −1. Then apply Corollary 2.3 with r = 2. (c) Work through all type pairs modulo 2σ = 2d−2 with the values c ∈ {1, d, d+1, 2d}, reducing 2d ≡ 2. For d ≥ 5 odd, the only congruences c_1+c_2 ≡ c′ are (1,1,2d) with D = −2σ, (1,d,d+1) and (d,d,2d) with D = 0. Every coincidence for the other pairs needs 2d−2 to divide one of d−2, d+1, d+2, 2, 3d−1, which happens only for d ∈ {2,3,4}. For d even ≥ 4 there are no link classes of types d, d+1. The only possible coincidence besides (1,1,2d) and (d,d,2d) is (2d,2d) → type d at d = 4, with D = 12 = 2·(2σ) and a′ = a_1+a_2−2. That target is terminal, so it needs m′ = 2a′, but m′ = m_1+m_2 ≥ 2a_1+2a_2 > 2a′, so it is infeasible. In all cases the possible products land in types d+1 or 2d, which annihilate everything. Hence I^3 = 0. ∎

The A_1 cases N = 3, 4 are not settled by degrees (σ = 1, 2 force too many coincidences). For N = 3 (the A_1 surface) we have v_k⋆v_h = −2w_{k+h} for all k, h ≥ 1, and v_k annihilates every odd order by (b). Together with Ex. 15.1 of hexagon:2612.04158 this gives all degree-0 products. See §5.

**Corollary 3.7 (no finite generation).** In the cases of Theorem 3.5(a),(b) and 3.6(c), AH(f) ≅ SH(f) is not a finitely generated Q-algebra. More generally, if I is nil then AH(f) is not finitely generated.
*Proof.* A graded-commutative algebra generated by finitely many homogeneous nilpotent elements of positive order has a nilpotent augmentation ideal, so it is finite-dimensional. But AH_{ke} ≠ 0 for every k, since R_{ke} ⊃ F × affine space is a nonempty variety with nonzero top compactly supported cohomology. If I^3 = 0, every element of I is nilpotent. ∎

## 4. The two-variable Poincaré series

**Proposition 4.1.** For a log resolution h as above,

  P(s,u) ≤ P_1(s,u) := 1 + Σ_S P^c_{T_S}(u) · Π_{i∈S} x_i/(1−x_i),  x_i := s^{N_i}u^{2(N_i−ν_i)},

coefficientwise. Here P^c_T(u) = Σ_s dim H_c^s(T)u^s and S runs over strata meeting h^{-1}(0). Equality holds if and only if the spectral sequence of hexagon:2612.04147, Thm 8.4 / Prop 7.1, degenerates at E_1 in every order. Moreover P(s,−1) = P_1(s,−1) = 1 + Σ_m Λ(φ^m)s^m.
*Proof.* The E_1 term in order m and degree j is ⊕_{(S,w)} H_c^{j+2a(w)}(T_S), with u^j = u^s·Π u^{2w_i(N_i−ν_i)} and s^m = Π s^{w_iN_i}. Summing over w ∈ Z_{>0}^S gives the product of geometric series. Euler characteristics are invariant under passage to E_∞, and at u = −1 the sum is Denef–Loeser's χ_c(R_m) = Λ(φ^m). ∎

This is the Betti-number analogue of Denef–Loeser's formula for the motivic zeta function, Σ_S (L−1)^{|S|−1}[Ũ_S] Π L^{−ν_i}T^{N_i}/(1−L^{−ν_i}T^{N_i}). Here u^{2} plays the role of L, after the shift by 2md. Degeneration holds for semihomogeneous germs, and Proposition 3.2 is exactly P_1 for the blow-up of the origin, with strata {E} (T_E = F) and {E, strict transform} (T ≃ C° ≃ L). It fails for the ungrouped filtration of the cusp (hexagon:2612.04147, §15). Even so, the cusp series computed from the basis of hexagon:2612.04158, Ex. 15.3,

  P_cusp = 1 + Σ_{k≥1} s^{6k}(2u^{2k+1}+u^{2k+2}) + Σ_{k≥0}(2s^{6k+2}+3s^{6k+3}+2s^{6k+4})u^{2k+2} + Σ_{k≥1}Σ_{m>6k} s^m(u^{2k+1}+u^{2k+2}),

is rational with poles on 1−s and 1−s^6u^2, the strict transform and E_3 = (N,ν) = (6,5). It specializes at u = −1 to Λ(φ^m) = −1, 0, 2, 3, 2, 0 for m ≡ 0,…,5 mod 6 (m ≥ 6).

**Conjecture 4.2.** (a) P(s,u) is rational for every isolated f. (b) *(two-variable Floer monodromy conjecture)* If P(s,u) has a polar curve s^N u^{2(N−ν)} = 1, then e^{−2πiν/N} is an eigenvalue of the monodromy on H^•(F).

P(s,u) is the Hilbert series of SH(f), so it is a symplectic invariant of φ, and Conjecture 4.2 does not refer to a resolution. Checks: for A_1 the pole s²u^{−2σ} has (N,ν) = (2, d+1) and e^{−πi(d+1)} = (−1)^{d+1}, the Picard–Lefschetz eigenvalue. For a semihomogeneous germ the pole (e, N) gives e^{−2πiN/e}, an eigenvalue of the Fermat-type monodromy (take every exponent e−1). For the cusp, (6,5) gives a primitive sixth root of unity. In every case the pole 1−s gives the eigenvalue 1 on H^0. The relation with the Denef–Loeser conjecture is open: P records Betti numbers, not Hodge–Deligne classes, so cancellations of poles in Z_mot and in P need not match.

## 5. Degree zero and canonical singularities

**Proposition 5.1.** Suppose f^{-1}(0) is normal with an isolated canonical singularity. Then the degree-0 positive part J = ⊕_{m>0} AH^0_m satisfies J^n = 0 for n > M_0/e + 1, where M_0 is the stabilization bound of hexagon:2612.04147, Thm G / Thm 12.1. Every homogeneous element of degree j ≥ 0 and positive order is nilpotent, and AH_red is generated by images of Hodge–Tate classes of negative degree.
*Proof.* Thm G there gives AH^0_i ⋆ AH^0_j = 0 for i ≥ M_0 and j > 0. In a product of n positive-order degree-0 factors, the first n−1 factors have total order ≥ (n−1)e ≥ M_0, so the product vanishes. Canonical singularities have lct = 1, so elements of positive degree are nilpotent by Corollary 1.4, and Corollary 1.3 handles the rest. ∎

For the A_1 surface (canonical, d = 2) the remaining candidates are the negative-degree Hodge–Tate classes: terminal v_k (k ≥ 2), w_k (k ≥ 3), and type-2d link classes at level a ≥ 3. We have v_k⋆v_h = −2w_{k+h}, and v_k kills every odd order. The products v_k⋆w_h land in the one-dimensional top link class at level k+h−1 and are not decided here.

## 6. Invariance and what the ring can distinguish

- The pair-of-pants ring depends only on the graded exact symplectomorphism φ up to compactly supported isotopy (standard naturality of Floer theory). For plane curves (d = 1), the embedded topological type determines the Milnor fibration up to fibre-preserving diffeomorphism (Lê; A'Campo's description from the resolution graph). On surfaces, compactly supported exact symplectomorphisms that are smoothly isotopic rel boundary are exactly isotopic (Moser), so **AH(f) as a ring is an embedded topological invariant of plane curve germs** (PROVED MODULO Theorem A and these standard facts; the additive version is Result 11 of the companion note).
- In every dimension, min{m : AH_m ≠ 0} = mult_0(f). This is elementary: R_m = ∅ for m < e, while R_e ⊃ F_e × affine space with F_e = {f_e = 1} ≠ ∅. So topological invariance of the ring, or even of its set of nonzero orders, would imply Zariski's multiplicity conjecture for isolated hypersurface singularities.
- Equal μ and spectrum: inside the semihomogeneous family with fixed (N,e), every invariant computed here (Poincaré series, characters, the product skeleton, the terminal intersection pairing) coincides, as it must under μ-constant deformation. Distinguishing pairs with equal μ and spectrum would need non-semihomogeneous examples. Reducible plane curves with equal spectral data but different topology are a natural test (by the first bullet the ring is topological there), but no computation is attempted.

## 7. The monodromy conjecture: what the product can and cannot do

By Proposition 2.2, the T-characters of classes from a divisor E_i are deck characters of T_i → E_i°, i.e. N_i-th roots of unity, and the selection rule multiplies them. The log discrepancy ν_i never enters a character. On the arc side ν_i enters only through degrees: classes from E_i lie in a band j ∈ (2m(1−ν_i/N_i), 2m(1−ν_i/N_i) + 2d] (Lemma 1.1 and its proof). The Denef–Loeser prediction e^{−2πiν_i/N_i} = e^{2πi(1−ν_i/N_i)} is the exponential of that slope. **OBSTRUCTION:** no argument that uses only the product and the characters can produce the eigenvalue e^{−2πiν/N}. A route through Arc-Floer has to tie slopes to characters, as Conjecture 4.2(b) does, or use the Hodge structure, which via Denef–Loeser determines the Hodge spectrum (companion note, §5).

## Open questions

1. Is the positive-order ideal I nil for every isolated f (Conjecture 13)? Is I nilpotent (I^K = 0 for some K)? For the cusp I^4 = 0 = I^{2d+2}; for f = xy, I^2 = 0; for the cases of Theorem 3.5/3.6, I^3 = 0.
2. A_1 surface and A_1 in four variables: the full ring. Are the products of type-1 link classes (odd, maximal level a = (m−1)/2) into w_{a_1+a_2+1} nonzero? On the Floer side these are products of bottom classes of geodesic Morse–Bott families of the Dehn twist landing on the zero section.
3. Rationality of P(s,u) and the two-variable Floer monodromy conjecture (4.2).
4. Equivariant Arc-Floer (companion note, Conjecture 7). It would make Theorem 2.1 a statement about braiding in Floer theory.
5. The ordinary triple point (D_4 curve) and semihomogeneous germs with 2|N−e| < 4d: decide the products that the congruence calculus allows.
6. Is the Hodge–Tate subalgebra H^{HT} (Corollary 1.3) finitely generated modulo nilpotents? Is AH_red always Q?

## Credits

- hexagon:2612.04158v1, "The Arc-Floer Conjecture" (N. Budur's *Loops and mirrors* project, KU Leuven): Theorem A, Theorem 10.3, §15 and Examples 15.1–15.3. The paper states that its AI-generated content has not yet been verified.
- hexagon:2612.04147v1, "Fusion product on compactly supported cohomology of arc contact loci" (same project, same caveat): Theorems A, C, G, Thm 5.2, Prop 2.4 and §2.3, Prop 7.1, Thm 8.4, Prop 11.1, §14.
- N. Budur, J. Fernández de Bobadilla, Q. T. Lê, H. D. Nguyen, arXiv:1911.08213 (additive Arc-Floer conjecture, contact-locus spectral sequence).
- J. de la Bodega, E. de Lorenzo Poza, arXiv:2308.00051 (degree correction; plane curves).
- M. McLean, arXiv:1608.07541 (Floer cohomology, multiplicity and lct).
- J. Fernández de Bobadilla, T. Pełka, arXiv:2204.07007 (radius-zero monodromy).
- J. Denef, F. Loeser (Lefschetz numbers of iterates of monodromy and truncated arcs; motivic Igusa zeta functions; Hodge spectrum); N. A'Campo (zeta function of monodromy); P. Deligne (mixed Hodge theory); V. I. Arnold, S. M. Gusein-Zade, A. N. Varchenko (intersection forms of Milnor lattices); Lê Dũng Tráng (topology of plane curve Milnor fibrations); O. Zariski (multiplicity question); P. Seidel (fixed-point Floer cohomology, Dehn twists).
- Companion note in this series: *ArcFloerAdditiveConsequences* (equivariant Lefschetz identity, top-degree formula, transported Hodge structures).
