# The Hasse barrier and the uniformity barrier for Diophantine definitions of integrality

Status: written proof, not independently audited.

Throughout, K is a number field, Ω_K its set of places, K_v the completion at v, and S a finite set of finite places. O_S denotes the ring of S-integers (O_∅ = O_K). "Diophantine with n unknowns" means: there is F ∈ K[x, y_1, …, y_n] with x ∈ D ⟺ ∃ y ∈ K^n F(x, y) = 0. Write δ_K(D) for the least such n (∞ if none) and ρ_K(D) = δ_K(K \ D) for the least number of universal quantifiers in a universal definition ∀y F(x,y) ≠ 0 of D.

Inputs used as proved:
- [Sun, 2612.00791, Thm 1.1–1.2] For every global field K and finite S, K \ O_S is Diophantine over K with 4 unknowns; explicitly for Q with the degree-12 polynomial H(x,s,t,y,z).
- [Bhargava–Burungale, 2611.16130; 2612.08971] Z is Diophantine in Q and in every totally real number field.
- Classical: Hasse–Minkowski; Hasse norm theorem; Hilbert irreducibility in the form of Serre (Topics in Galois Theory, §3.4–3.5); Chevalley's constructibility theorem; Fried–Haran–Völklein (Th(Q^tr) is decidable, Contemp. Math. 174, 1994); J. Robinson (Th of the ring Z^tr of totally real algebraic integers is undecidable, 1959/1962).

---

## 1. One unknown never suffices

**Theorem A.** Let D ⊆ K be Diophantine over K with one unknown. Then D is thin (in the sense of Serre) or cofinite. Consequently none of O_S, K \ O_S, Z (for K = Q), N (for K = Q), Q \ N is Diophantine with one unknown, and

  2 ≤ δ_K(K \ O_S) = ρ_K(O_S) ≤ 4  for every number field K and every finite S,

and 2 ≤ δ_Q(Z), 2 ≤ δ_Q(N).

*Proof.* Let D = {x : ∃y F(x,y) = 0}. Factor F = g(x) ∏_i F_i(x,y) over K with g ∈ K[x] and each F_i irreducible of positive y-degree n_i. Roots of g give finitely many points of D. Let C_i be the plane curve F_i = 0 and π the projection to x; then D = (finite) ∪ ⋃_i π(C_i(K)).
- If n_i = 1, F_i = a(x)y + b(x) and π(C_i(K)) ⊇ {x : a(x) ≠ 0}, which is cofinite.
- If n_i ≥ 2 and C_i is geometrically irreducible, π: C_i → A^1 is dominant of degree n_i ≥ 2, so π(C_i(K)) is thin of type 2 by definition (Serre, Topics, §3.1).
- If C_i is irreducible over K but not geometrically irreducible, C_i(K) lies in the intersection of the conjugate geometric components, a finite set; its image is finite (thin of type 1).
A finite union of thin sets is thin, so D is thin or contains a cofinite set.

Now O_S is not cofinite (its complement contains 1/p for p ∉ S) and not thin: it contains O_K, and a thin subset of A^1(K) contains O(N^{[K:Q]/2} log N) elements of O_K of house ≤ N (S. D. Cohen; Serre, Topics, Thm 3.4.4), while O_K has ≍ N^{[K:Q]} such elements. K \ O_S is not cofinite (it misses O_K) and not thin: pick α ∈ K \ O_S with α + O_K ⊆ K \ O_S (any α with w(α) < 0 for some w ∉ S); if K \ O_S were thin, so would be its translate by −α, which contains O_K, contradicting the count. The same arguments apply to Z, N, Q \ N ⊇ −1 − N. The upper bound 4 is [2612.00791, Thm 1.1]. ∎

---

## 2. The Hasse barrier

**Definition (LGC family).** Let X ⊆ A^1 × A^n be a closed subscheme over K, π the projection, L = π(X(K)). We say X is *locally-globally controlled off a finite set E* if for every x_0 ∈ K \ E:
- (HP) if X_{x_0}(K_v) ≠ ∅ for all v ∈ Ω_K, then X_{x_0}(K) ≠ ∅;
- (C) for every v, if x_0 is a v-adic limit of points x_k ∈ K_v with X_{x_k}(K_v) ≠ ∅, then X_{x_0}(K_v) ≠ ∅.

Equivalently by contraposition, (C) says: if X_{x_0}(K_v) = ∅ then there is a v-adic neighbourhood N of x_0 with X_x(K_v) = ∅ for all x ∈ N.

**Lemma 2.1 (non-thin open conditions).** Let v_1, …, v_m be places of K, N_j ⊆ K_{v_j} nonempty open sets, and w a finite place not in S ∪ {v_1, …, v_m}. Then W = {x ∈ K : x ∈ N_j for all j, w(x) < 0} is contained in K \ O_S and is not thin.

*Proof.* W ⊆ K \ O_S since w ∉ S. W is the set of K-points satisfying finitely many nonempty local open conditions (at v_1, …, v_m, w). The complement of a thin subset of A^1(K) is dense in ∏_{v ∈ T} K_v for every finite set T of places (Serre, Topics, §3.5, Hilbert irreducibility with weak approximation). Hence a thin set cannot contain W. ∎

**Theorem B (Hasse barrier).** Let D = T ∪ L_1 ∪ … ∪ L_m with T thin and L_j = π(X_j(K)) for families X_j that are locally-globally controlled off finite sets E_j. Then D ≠ K \ O_S. In particular K \ O_S is not Diophantine through any polynomial F = g(x) ∏_j F_j whose factors F_j define LGC families.

*Proof.* Suppose D = K \ O_S. Since O_S is infinite, pick x_0 ∈ O_S \ ⋃_j E_j. Since L_j ⊆ D and x_0 ∉ D, X_{j,x_0}(K) = ∅. By (HP) there is a place v_j with X_{j,x_0}(K_{v_j}) = ∅, and by (C) a v_j-adic neighbourhood N_j of x_0 with X_{j,x}(K_{v_j}) = ∅ for every x ∈ N_j; hence L_j ∩ N_j = ∅. (If several j share a place, intersect the neighbourhoods.) Let W be the set of Lemma 2.1 for these N_j and an auxiliary w. Then W ⊆ K \ O_S = D and W ∩ L_j = ∅ for all j, so W ⊆ T, contradicting Lemma 2.1. ∎

Remark. The proof shows more: in any decomposition D = T ∪ ⋃ L_j ∪ G of K \ O_S with T thin and L_j LGC, the remaining part G must contain all but a thin subset of every set W of Lemma 2.1 built at an integral point x_0. So every definition of K \ O_S needs a "reciprocity" piece G whose solvability is not decided place by place. In [2612.00791] over Q, the factor 7 + 8x² − s² − t² − y² of H is an LGC piece (it defines v_2(x) < 0 by the three-square theorem), while the factor P is the non-LGC piece, built from Châtelet surfaces with a Brauer–Manin obstruction; Theorem B shows such a piece cannot be avoided.

---

## 3. Families that are locally-globally controlled

**Proposition 3.1 (one quadratic equation).** Let F ∈ K[x][y_1, …, y_n] have degree ≤ 2 in y. Then X = {F = 0} is locally-globally controlled off a finite set.

*Proof.* Write F = q_x(y) + ℓ_x(y) + c(x) with q_x a quadratic form and ℓ_x linear over K[x]. Over K(x) diagonalise q and complete squares: there are M ∈ GL_n(K(x)), b ∈ K(x)^n, r ≤ n, a_1, …, a_r ∈ K(x)^× and l_{r+1}, …, l_n, c' ∈ K(x) such that, with y = M z + b,

  F = Σ_{i ≤ r} a_i z_i² + Σ_{i > r} l_i z_i + c'.

Let E be the finite set of x_0 at which M, M^{-1}, b, a_i^{±1}, l_i or c' has a pole, together with the zeros of each nonzero l_i and of c' if c' ≠ 0. For x_0 ∉ E the substitution specialises to an invertible affine map over K and over every K_v.
Case 1: some l_i ≠ 0 (i > r). Then for x_0 ∉ E one solves for z_i, so X_{x_0}(K) ≠ ∅; (HP) and (C) hold trivially.
Case 2: all l_i = 0 and c' = 0: always solvable (z = 0). Case 3: all l_i = 0, c' ≠ 0, r = 0: never solvable off E. Case 4: all l_i = 0, c' ≠ 0, r ≥ 1. For x_0 ∉ E and any field L ⊇ K among K, K_v, X_{x_0}(L) ≠ ∅ iff the nondegenerate form ⟨a_1(x_0), …, a_r(x_0)⟩ represents −c'(x_0) ≠ 0 over L. (HP) is the Hasse–Minkowski theorem for representations. For (C): for x ∈ K_v close enough to x_0, a_i(x)/a_i(x_0) and c'(x)/c'(x_0) are squares in K_v (close to 1 at a finite place; positive at a real place; any value at a complex place), so the forms at x and at x_0 are equivalent after rescaling variables, and solvability is locally constant at x_0. ∎

**Proposition 3.2 (cyclic norm equations).** Let L/K be cyclic of degree d with basis ω_1, …, ω_d and f ∈ K[x]. The family N_{L/K}(Σ y_i ω_i) = f(x) is locally-globally controlled off the zeros of f.

*Proof.* (HP) is the Hasse norm theorem. (C): for f(x_0) ≠ 0 the local norm group N(L_w^×) ⊆ K_v^× is open, and f(x)/f(x_0) lies in it for x close to x_0. ∎

**Proposition 3.3 (proper families with Hasse principle and density).** Let 𝒞 be a class of smooth proper geometrically integral varieties over number fields satisfying (i) the Hasse principle and (ii) Y(K) ≠ ∅ ⇒ Y(K) Zariski dense. Let X_i be a K-irreducible component of {F = 0} ⊆ A^1 × A^n dominating A^1 whose generic fibre is geometrically integral and birational to Y_η ∈ 𝒞 over K(x), and suppose Y_η spreads out to a smooth proper family Y → W over a dense open W ⊆ A^1 with all fibres Y_{x_0} (x_0 ∈ W(K)) in 𝒞. Then π(X_i(K)) ∩ W = L_i ∪ R_i where L_i = {x_0 ∈ W(K) : Y_{x_0}(K) ≠ ∅} is locally-globally controlled and R_i ⊆ π(Z(K)) for a proper closed subset Z ⊊ X_i.

*Proof.* Choose dense opens U ⊆ X_i and V ⊆ Y, isomorphic over W (shrinking W). After shrinking W, Y \ V has no vertical components, so for x_0 ∈ W(K), V_{x_0} is dense open in Y_{x_0}. If Y_{x_0}(K) ≠ ∅ then Y_{x_0}(K) is Zariski dense by (ii), so V_{x_0}(K) ≠ ∅ and x_0 ∈ π(U(K)); conversely π(U(K)) ∩ W ⊆ L_i. Put Z = X_i \ U. (HP) for L_i is (i). (C): if x_k → x_0 in W(K_v) with points P_k ∈ Y_{x_k}(K_v), properness of Y → W and local compactness of K_v give a convergent subsequence with limit in Y_{x_0}(K_v). ∎

Examples of 𝒞: smooth quadrics of dimension ≥ 1; Severi–Brauer varieties; del Pezzo surfaces of degree ≥ 5; conic bundle surfaces over P^1 with at most three degenerate geometric fibres (these are K-rational once they have a K-point and satisfy the Hasse principle; Iskovskikh; Colliot-Thélène–Sansuc–Swinnerton-Dyer, J. reine angew. Math. 373/374, 1987).

**Corollary B1 (no quadratic definitions).** For every number field K and finite S, K \ O_S is not Diophantine through any polynomial F(x, y_1, …, y_n) of degree ≤ 2 in the unknowns, for any n, nor through any product of such polynomials, nor through any product of cyclic norm equations. Equivalently, O_S has no universal definition ∀y F(x,y) ≠ 0 with F quadratic in y.

*Proof.* Theorem B with Propositions 3.1 and 3.2 (T = ∅). ∎

By contrast, every Diophantine set is defined by a finite system of quadratic equations (introduce a new unknown for each product), so the barrier is about a single equation; any quadratic system defining K \ O_S has at least two equations.

**Corollary B2 (two unknowns need genus ≥ 1).** Suppose K \ O_S = {x : ∃(y_1, y_2) ∈ K² F(x, y_1, y_2) = 0}. Then {F = 0} has a component X_i dominating the x-line whose generic fibre is geometrically irreducible of geometric genus ≥ 1, and the union G of the sets π(X_i(K)) over such components is not thin; more precisely G contains all but a thin subset of every set W of Lemma 2.1 built at a point x_0 ∈ O_S off a finite set.

*Proof.* Classify the components X_i of the surface {F = 0}: (a) vertical components (x constant) contribute finitely many points; (b) dominant components whose generic fibre is not geometrically irreducible: outside a proper closed subset, K-points map to K-points of the curve B with function field the algebraic closure of K(x) in K(X_i), of degree ≥ 2 over the x-line, so they contribute a thin set; (c) dominant components with geometrically irreducible generic fibre of geometric genus 0: the smooth proper model is a conic over K(x), Proposition 3.3 applies with 𝒞 = conics; (d) genus ≥ 1. Proper closed subsets Z ⊊ X_i are curves and contribute, by Theorem A's argument, thin, finite or cofinite sets; a cofinite contribution is impossible inside K \ O_S. So K \ O_S = T ∪ ⋃ L_i ∪ G with T thin and L_i LGC. If G were thin it could be absorbed in T, contradicting Theorem B; the refined statement is the Remark after Theorem B. ∎

**Corollary B3 (three unknowns need fibres outside 𝒞).** In a 3-unknown definition of K \ O_S, the components whose generic fibre over K(x) is birational to a surface in the class 𝒞 above (quadric surfaces, del Pezzo surfaces of degree ≥ 5, conic bundles with ≤ 3 degenerate fibres, Severi–Brauer surfaces) contribute only LGC and thin sets; the remaining components (surfaces outside 𝒞, e.g. Châtelet surfaces with 4 degenerate fibres, as in [2612.00791], or genus ≥ 1 fibrations) must cover all but a thin part of every W of Lemma 2.1. Same proof, using Proposition 3.3 and, for components whose generic fibre is not geometrically integral, the Stein factorisation as in (b).

Conditional remark. Under the Bombieri–Lang conjecture, a dominant component of type (d) in Corollary B2 whose total space is of general type contributes only thin or cofinite sets (its K-points lie on finitely many curves). So under Bombieri–Lang, a 2-unknown definition of K \ O_S needs a genus-one fibration or a genus ≥ 2 fibration on a surface not of general type.

---

## 4. The uniformity barrier

**Theorem C.** Fix n and F ∈ Z[x, y_1, …, y_n] (or with coefficients in a fixed number field K_0, considering only K ⊇ K_0).
1. (All number fields.) Let 𝒦 be a family of number fields that is cofinal (every number field lies in some member). Then F does not define K \ O_K existentially in every K ∈ 𝒦; equivalently, ∀y F(x,y) ≠ 0 does not define O_K in every K ∈ 𝒦. Likewise, F does not define Z existentially in every K ∈ 𝒦, and does not define O_K existentially in every K ∈ 𝒦.
2. (Totally real fields.) Let 𝒦 be a family of totally real number fields, cofinal among totally real fields. Then F does not define Z existentially in every K ∈ 𝒦, and ∀y F(x,y) ≠ 0 does not define O_K in every K ∈ 𝒦.

So the Diophantine definitions of Z in totally real fields of [2612.08971] and the four-quantifier universal definitions of O_K of [2612.00791] necessarily depend on the field, whatever the number of unknowns; uniform first-order definitions exist only with quantifier alternation (Rumely 1980).

*Proof.* Let M = ⋃_{K ∈ 𝒦} K. Suppose F defines K \ O_K existentially in every K ∈ 𝒦. Claim: for x ∈ M, x ∉ O_M ⟺ ∃y ∈ M^n F(x,y) = 0, where O_M is the integral closure of Z in M. (⇒) x ∈ K for some K ∈ 𝒦 (cofinality), x ∉ O_K, so a witness exists in K^n ⊆ M^n. (⇐) Q(x, y) lies in some K' ∈ 𝒦; since x ∈ K' and the witness lies in K'^n, x ∉ O_{K'}, i.e. x is not an algebraic integer. The same argument shows: if F defines Z (resp. O_K) existentially in every K ∈ 𝒦, then F defines Z (resp. O_M) existentially in M.
1. Here M = Q̄. By Chevalley's theorem every existentially definable subset of an algebraically closed field is finite or cofinite. Q̄ \ Z̄, Z̄ and Z are infinite and co-infinite.
2. Here M = Q^tr, the field of totally real numbers (Q(x,y) ⊆ Q^tr is totally real, hence lies in a totally real field, hence in a member of 𝒦 up to enlarging, by cofinality). If Z were existentially definable in Q^tr, relativising quantifiers would reduce Th(Z, +, ·) to Th(Q^tr), contradicting decidability of Th(Q^tr) (Fried–Haran–Völklein). If Q^tr \ Z^tr were existentially definable, Z^tr would be universally definable in Q^tr, reducing Th(Z^tr) to Th(Q^tr), contradicting J. Robinson's undecidability of Th(Z^tr). ∎

Remark. The argument is elementary; Part 1 is likely folklore, but we did not find it stated. It shows that the "uniform four unknowns" of [2612.00791] is uniform in the count, not in the polynomial: the count 4 is uniform over all global fields, but the polynomial cannot be.

---

## 5. Decidability consequences of the affine Nullstellensatz

Setting of [2612.00844]: C is the completion of an algebraic closure of F_q((1/θ)), A = C[T]{τ} with τa = a^q τ, acting on C[[T]]; for P = Σ_{γ ≤ d} p_γ τ^γ with p_0 p_d ≠ 0, P is regular if p_0(0) p_d(0) ≠ 0; rad(P) removes a left factor τ^k. Let k ⊆ C be the algebraic closure of F_q(θ) in C (a computable field on which the q-power map is computable), and A_k = k[T]{τ}.

**Theorem D.** 
1. (Inclusion of solution sets.) Given finite generating sets of left ideals J_1, J_2 ⊆ A generated by elements of A_k, compute the right gcd G_i of the generators of J_i in k(T){τ}, cleared of denominators and made primitive over k[T]. If rad(G_1) is regular, then V(J_1) ⊆ V(J_2) iff rad(G_1) right-divides G_2 in k(T){τ}. Hence inclusion and equality of the solution sets in C[[T]] are decidable when the relevant radicals are regular, and the F_q[[T]]-rank of V(J_1) is deg_τ rad(G_1).
2. (Inhomogeneous equations.) If P ∈ A is regular, then PX = F is solvable in C[[T]] for every F ∈ C[[T]].

*Proof.* 1. The Euclidean algorithm in the left and right Euclidean ring C(T){τ} only uses the field operations of k(T) and σ (no inverse of σ is needed for right division: the quotient's leading coefficient is q_n / σ^{n−d}(p_d)), so it runs in k(T){τ} and its output generates C(T){τ}J_i. By [2612.00844, lemma on minimal elements, §2], C(T){τ}J_i = C(T){τ}min(J_i) and V(J_i) = V(min(J_i)); since min(J_i) = s G_i with s ∈ C(T)^× and nonzero elements of C(T) act injectively on C((T)), V(J_i) = V(G_i) = V(rad(G_i)). Apply [2612.00844, Nullstellensatz theorem, part (2)] to the principal ideal A·G_1, whose minimal element is the primitive G_1: if rad(G_1) is regular then I(V(G_1)) = \overline{A rad(G_1)} = A ∩ C(T){τ} rad(G_1). Thus V(J_1) ⊆ V(J_2) ⟺ G_2 ∈ I(V(J_1)) (as V(J_2) = V(G_2)) ⟺ G_2 ∈ C(T){τ} rad(G_1), decided by right division in k(T){τ}; regularity is checked by evaluating two coefficients at T = 0. The rank is [2612.00844, lemma on regular operators, §2].
2. If d = 0, X = F/p_0 with p_0 a unit of C[[T]]. If d ≥ 1, put Y = (X, τX, …, τ^{d−1}X); PX = F becomes τY = C_P Y + (0, …, 0, F/p_d) with C_P the companion matrix, in GL_d(C[[T]]) by regularity. Write Y = Σ_m Y_m T^m, C_P = Σ_j C_j T^j. The coefficient of T^m reads σ(Y_m) − C_0 Y_m = (terms in Y_0, …, Y_{m−1} and F). As in [2612.00844, lemma on regular operators, §2], y ↦ σ(y) − C_0 y is an étale isogeny of G_a^d over the algebraically closed field C, hence surjective on C^d, so the Y_m can be chosen successively; the first coordinate of Y solves PX = F. ∎

Contrast. Hilbert's tenth problem for the nonlinear Frobenius-twisted language over function fields is undecidable in many settings (Pheidas; Videla; for the characteristic-p Châtelet route see our 2612.00860), while the τ-linear ("affine") fragment over C[[T]] is decidable in the regular case by Theorem D. For L-functions of affine equations [2612.00843], the sufficient condition for rationality with F_q[T]-coefficients (top τ-coefficient free of T) is syntactically decidable; whether rationality of L(P,U) is decidable in general is open, since the example P = (1 + θT)τ + 1 gives a transcendental L-function.

---

## 6. Open questions

1. Is δ_Q(Q \ Z) equal to 2, 3 or 4? By Corollary B2, a 2-unknown definition needs a genus ≥ 1 fibration covering a non-thin set; by Corollary B3, a 3-unknown definition needs surfaces outside the class 𝒞.
2. Is Z Diophantine over Q via one quadratic equation, or via finitely many conic families? Theorem B does not apply to Z, because Z is not dense in R or in Q_p \ Z_p.
3. Is there, for each d, one polynomial defining Z (or K \ O_K) in all number fields of degree ≤ d? Theorem C uses infinite unions and says nothing here.
4. Decide V(J_1) ⊆ V(J_2) without the regularity hypothesis (where V(J) can fail to be finitely generated, [2612.00844, Example (b) of §3]).
5. Recount the product-system threshold m* (now 3 ≤ m* ≤ 99) and the explicit H10(Q) unknown count (27, Sun 2610.20691) using the 4-natural-unknown representation of Sun–Xie (2612.00568).
