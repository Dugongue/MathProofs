# Projective Hilbert's tenth problem over k(t) in characteristic p

## Headline

**Theorem (Theorem 3 below).** Fix a prime p. There is a computable sequence of smooth projective F_p-varieties 𝒳_n with morphisms f_n : 𝒳_n → P¹ such that, for **every** field k of characteristic p (F_p, F̄_p, every algebraically closed field, every imperfect field), f_n ⊗ k has a section if and only if n ∈ D, where D is a fixed c.e.-complete set. Equivalently, for K = k(t), the generic fibre X_n of f_n ⊗ k is a regular projective K-variety with X_n(K) ≠ ∅ exactly when n ∈ D. Hence there is no algorithm deciding whether a projective variety over F_p(t), F̄_p(t) or any computable k(t) has a rational point. The same holds for whether a smooth hypersurface over k(t) contains a k(t)-line, and for whether a morphism from a smooth projective F̄_p-variety to P¹ has a section.

The new ingredient is an *arc lemma*: an affine variety all of whose K((s))-points are K[[s]]-integral has no regular K-points at infinity in any compactification. The second ingredient is a verification that the Artin–Schreier interpretation of the repository note ArtinSchreierH10 has this integrality property. Bhatt–Kollár resolution in characteristic p then makes the total space smooth.

Undecidability of isomorphism of smooth projective varieties over k(t) is not reached here (Proposition 5 explains why it cannot come directly from Hilbert's tenth problem). What is new:
- the projective (proper) form of Hilbert's tenth problem over every k(t) of characteristic p. The repository note GeometryForecasts does not cover it, and the repository note HexagonCrossingsWithTopResultsII, WeightMonodromyAndSchemesOfLines.md, Open Question 3) left it open;
- undecidability over F̄_p of a proper geometric existence problem, sections of fibrations over P¹. Its characteristic-0 analogue over C is equivalent to the open problem of rational points over C(t).

Priority: undecidability of Hilbert's tenth problem over k(t) for every k of characteristic p is due to Fehm (arXiv 2612.11560, Cor. 1.6); the repository note ArtinSchreierH10 gives an independent elementary interpretation, and we use that interpretation, not a new one.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Arc lemma: K infinite, X separated of finite type over K, V ⊆ X open dense and affine. If every K((s))-point of V has coordinates in K[[s]], then every regular K-point of X lies in V. | PROVED |
| 2 | For the Artin–Schreier translation V_S of any system S over F_p[T] (ArtinSchreierH10, audit Theorem 4): V_S is smooth over K = k(t), and every k(t)((s))-point of V_S is k(t)[[s]]-integral, for every field k of characteristic p. | PROVED |
| 3 | Main theorem: computable smooth projective 𝒳_n → P¹_{F_p} such that, for every field k of characteristic p, a section over k exists iff n ∈ D (c.e.-complete). Equivalently, the regular projective k(t)-variety X_n has a k(t)-point iff n ∈ D. Also: the projective closure of V_n has a smooth k(t)-point iff n ∈ D. | PROVED (inputs: ArtinSchreierH10 audit Thm 4 and Cor 5, Denef, Bhatt–Kollár) |
| 4 | Corollaries over K = k(t) (k computable): (a) K-points of projective K-schemes: undecidable; (b) K-lines on smooth hypersurfaces (smooth complete intersections of any codimension): undecidable; equivalently, degree-one morphisms P¹_K → X into smooth projective hypersurfaces; (c) nonconstant K-morphisms P¹_K → Y with Y regular projective: undecidable. Over k = F̄_p: sections of morphisms from smooth projective varieties to P¹: c.e.-complete. | PROVED |
| 5 | Isomorphism barrier: for any field K and smooth projective Y, isomorphism to Y among K-forms of Y is solubility of Aut_Y-torsors. Abelian torsors T give T × P¹ ≅ A × P¹ iff T(K) ≠ ∅. So Theorem 3 reaches isomorphism only through a group G = Aut_Y and torsors with undecidable solubility. | PROVED (barrier); isomorphism over k(t): OPEN |

---

## Conventions

p is a prime, k any field of characteristic p, K = k(t) with t transcendental, ℘(Z) = Z^p − Z, and f ≡ g means f − g ∈ ℘(F) in the field F under discussion. For a field F, F((s)) is the Laurent series field and v the s-adic valuation; an element is *bounded* if it lies in F[[s]]. A point of an affine scheme V ⊆ A^N over F((s)) is *integral* if all its coordinates are bounded. D is the set of indices n for which the n-th system S_n of polynomial equations over F_p[T] (with T named) has a solution in F_p[T]. By Denef ("The Diophantine problem for polynomial rings of positive characteristic", Logic Colloquium '78) this set can be taken c.e.-complete: Denef's proof is a many-one reduction from Hilbert's tenth problem over Z.

**Input used.** We use the repository note ArtinSchreierH10, file AUDIT-REPAIR, Theorem 1 (power predicate) and Theorem 4 with Corollary 5 (repaired interpretation). In that file's notation the translation of S uses the following predicates.

- Pow(u): u w = 1, (u − 1)w′ = 1, u ≡ t, w ≡ 1/t, w′ ≡ 1/(t − 1).
- R(u, x, y): t x^{p^j} ≡ u^{p^j} y and t y^{p^j} ≡ u^{p^j} x for j = 1, 2.
- Dom(x): there exist u, y with Pow(u) and R(u, x, y).
- Eq(x, x′): (x − x′)^{p²} = x − x′.
- Add(x, y, z): Eq(x + y, z).
- Constants: the codes of 0, 1 and T are 0, t and t^p.
- Mul: Pow(u), Pow(v), u v ≡ t u^p, the equalities Eq(x, x̃), Eq(y, ỹ), Eq(z, z̃), the relations R(u, x, x′), R(u, y, y′), R(u, z, z′), R(v, y, y*), R(v, z, z*), and x y* ≡ t z*.

Each "≡" introduces its own witness Z through an equation f − g = Z^p − Z. Write V_S ⊆ A^N_{F_p(t)} for the affine scheme defined by the conjunction of all these equations, one block per variable and per atomic formula of S. Clear the denominators t and t − 1, so that the coefficients lie in F_p[t]. We use the input's two conclusions:

- **(I1)** For every field k of characteristic p, V_S(k(t)) ≠ ∅ iff S has a solution in F_p[T].
- **(I2)** Every true instance has a witness in V_S(F_p(t)).

The input proves the necessity direction over k̄(t). Two standard facts from that file are used.

- **Lemma A.** If g ∈ k̄(t) has a pole of order prime to p at some point, then g ∉ ℘(k̄(t)).
- **Consequence.** −t, 1 − t and −1/t are not in ℘(K), since they have simple poles at ∞, ∞ and 0. Also t ∉ K^p = k^p(t^p): if t·b^p = a^p, then comparing degrees gives 1 + p·deg b ≡ 0 (mod p), a contradiction.

**Resolution, the form used.** Bhatt–Kollár, as written out in the Hexagon book 2612.02076, Theorem 215.1(ii), and in the companion 2612.03957 (the paragraph after its Theorem "thm:lf", citing [P2b, Thm. 1.2]). Let X be reduced and of finite type over a perfect field, and take B = Sing X. There is a coherent ideal J with V(J) ⊆ Sing X such that Bl_J X is regular and Bl_J X → X is projective, birational and an isomorphism over Reg X. We use nothing else: no snc conclusion, no functoriality, no weak factorization.

---

## 1. The arc lemma

**Theorem 1.** Let K be an infinite field, X a separated K-scheme of finite type, and V ⊆ X an open subscheme that is dense in X. Suppose V is affine, with a closed embedding V ⊆ A^N_K, and that every K((s))-point of V is integral. Then every K-point of X at which X is regular lies in V.

*Proof.* Let x ∈ X(K) be a regular point and suppose x ∉ V. Let B = X ∖ V with its reduced structure.

**Step 1: x is smooth.** A K-rational point of a scheme locally of finite type over K at which the local ring is regular is a smooth point. At a rational point, dim_K m/m² = dim O_{X,x} is the Jacobian criterion. Hence Ô_{X,x} ≅ K[[u_1, …, u_d]] as K-algebras.

**Step 2: an arc leaving B.** O_{X,x} is a regular local ring, hence a domain. The generic point of Spec O_{X,x} lies in the dense open V, so the ideal I_B·O_{X,x} is nonzero. Pick f ≠ 0 in it. Its image in K[[u]] is nonzero; let f_m be its lowest-degree form. Since K is infinite, choose c ∈ K^d with f_m(c) ≠ 0. The K-algebra map K[[u]] → K[[s]], u_i ↦ c_i s, sends f to f_m(c)s^m + (higher terms) ≠ 0. Composing O_{X,x} → Ô_{X,x} → K[[s]] gives γ : Spec K[[s]] → X. Its closed point goes to x, and its generic point avoids B, because f ↦ nonzero. So the generic point gives a K((s))-point of V.

**Step 3: contradiction.** By hypothesis the coordinates of this K((s))-point lie in K[[s]]. Since V is closed in A^N, they define a morphism γ′ : Spec K[[s]] → V ⊆ X. The morphisms γ and γ′ agree on Spec K((s)), which is schematically dense in Spec K[[s]], and X is separated. Hence γ = γ′, and x = γ(closed point) ∈ V, a contradiction. ∎

**Remark.** Theorem 1 is a valuative substitute for "V has no points at infinity". It is insensitive to the compactification and needs no resolution. It concerns only *regular* points. Over an imperfect field the naive closure can have singular rational points at infinity, as in Example 2.4 below.

---

## 2. The Artin–Schreier interpretation is s-adically integral

**Lemma 2.1.** Let F be a field of characteristic p and b ∈ F[[s]]. If b ∈ ℘(F((s))), then b(0) ∈ ℘(F), and every witness Z with b = Z^p − Z lies in F[[s]].

*Proof.* If v(Z) = −n < 0, then v(Z^p − Z) = −pn < 0, which is impossible. So Z ∈ F[[s]], and setting s = 0 gives b(0) = Z(0)^p − Z(0). ∎

**Theorem 2.** Let k be any field of characteristic p, K = k(t) and F = K((s)). For every system S:

(a) Every F-point of V_S is integral.

(b) V_S ⊗ K is smooth over K at every point.

*Proof of (a).* We treat the variables block by block.

*Pow.* Let (u, w, w′, Z_1, Z_2, Z_3) be an F-solution.
- If v(u) < 0, then w = 1/u ∈ sK[[s]], so b := w − 1/t is bounded with b(0) = −1/t. By Lemma 2.1, −1/t ∈ ℘(K), which is false.
- If v(u) > 0, then b := u − t has b(0) = −t ∈ ℘(K), which is false.
- If v(u) = 0 and u(0) = 1, then b := u − t has b(0) = 1 − t ∈ ℘(K), which is false.

Hence u is a unit and u(0) ≠ 1. So w and w′ are bounded, and by Lemma 2.1 so are the three witnesses. Reducing modulo s gives a K-solution of Pow, so by Theorem 1 of the input, u(0) = t^{p^N} ≠ 0.

*R(u, x, y), with u from Pow, hence a bounded unit.* Suppose −m := min(v(x), v(y)) < 0. Say v(x) = −m; the other case uses the second pair of conditions with x and y exchanged. In t x^p − u^p y = Z^p − Z (j = 1), the term t x^p has valuation −pm and leading coefficient t·x_{−m}^p. The term u^p y has valuation v(y) ≥ −m > −pm. So the left side has valuation −pm, which forces v(Z) = −m and t·x_{−m}^p = Z_{−m}^p. Then t = (Z_{−m}/x_{−m})^p ∈ K^p, which is false. Hence x and y are bounded, and the four witnesses are bounded by Lemma 2.1.

*Eq(x, x′).* The difference x − x′ is a root of X^{p²} − X, so it lies in F_{p²} and is bounded. So x′ is bounded iff x is.

*Every code variable is controlled.* Each code variable of the translation occurs in some R(u, ·, ·) or R(v, ·, ·) with u or v from Pow, or it is linked by Eq to such a variable. The latter case covers the input codes x̃, ỹ, z̃ and the codes x_a of S, each of which carries its own Dom block. Addition and the constants are Eq conditions between codes.

*Remaining witnesses.* These are the witnesses of u v ≡ t u^p and x y* ≡ t z*. Both sides are bounded, so the witnesses are bounded by Lemma 2.1.

*Proof of (b).* Order the equations in three blocks.

1. The Eq-type equations L^{p²} − L = 0, where L is an affine F_p-linear form in code variables with constant term in F_p[t]. Suppose the linear part of some L_j is a combination Σ c_i ℓ_i (c_i ∈ F_p) of the linear parts of others, and put δ = L_j − Σ c_i L_i ∈ F_p[t]. Then

 L_j^{p²} − L_j = Σ c_i (L_i^{p²} − L_i) + (δ^{p²} − δ).

 So that equation lies in the ideal of the others when δ ∈ F_{p²}, and V_S = ∅ otherwise. We may therefore assume the linear parts independent. Since d(L^{p²}) = 0, the gradients of this block are the negatives of these linear parts. Choose code variables giving an invertible minor.
2. The equations u w − 1 and (u − 1)w′ − 1, with dedicated variables w and w′. Their partials u and u − 1 are units on V_S.
3. All Artin–Schreier equations g − Z^p + Z = 0 (or c·(g − Z^p + Z) with c ∈ {t, t − 1}), with their own witness Z as dedicated variable and partial 1 or c ≠ 0.

No equation involves the dedicated variables of a later block. Within block 3 each equation involves only its own witness. So the Jacobian matrix, restricted to the dedicated columns, is block lower-triangular with invertible diagonal blocks at every point of V_S. By the Jacobian criterion V_S is smooth of dimension (number of variables) − (number of equations). ∎

**Corollary 2.2.** For every k, V_S(k(t)((s))) ≠ ∅ iff V_S(k(t)) ≠ ∅.

*Proof.* Reduce an integral point modulo s. ∎

So K = k(t) is existentially closed in K((s)) for the whole undecidable family, even though k(t) is not a large field.

**Corollary 2.3.** For every projective K-variety X̄ containing V_S ⊗ K as a dense open subscheme, for instance its closure in P^N_K, the set of smooth K-points of X̄ is exactly V_S(K).

*Proof.* "⊇": V_S is smooth by Theorem 2(b). "⊆": Theorem 1 and Theorem 2(a). ∎

**Example 2.4 (why "regular" matters).** Let p be odd and consider the Artin–Schreier gadget Z^p − Z = t·x^p in A²_K. Its closure in P¹ × P¹ has the K-point (∞, ∞). Put w = 1/x and Z = Z_1/w. The local equation is Z_1^p − Z_1 w^{p−1} = t. At w = 0 this forces Z_1^p = t, so the normalization has a single point over x = ∞, with residue field K(t^{1/p}). That point is not rational, and at it both partial derivatives vanish, so it is not smooth. Theorem 1 sees exactly this: the spurious K-point of the naive closure is singular, and the leading-term argument in the proof of Theorem 2 is the valuative form of the computation.

---

## 3. Main theorem

**Theorem 3.** Fix p. From n one can compute the following data.
- A reduced projective F_p-scheme 𝒳̄_n ⊆ P^N × P¹: the scheme-theoretic closure of V_n := V_{S_n}.
- A coherent ideal J_n on 𝒳̄_n.
- The smooth projective F_p-scheme 𝒳_n = Bl_{J_n} 𝒳̄_n, with f_n : 𝒳_n → 𝒳̄_n → P¹.

These have the following properties for **every** field k of characteristic p, with K = k(t).

(a) f_n ⊗ k : 𝒳_n ⊗ k → P¹_k has a section iff n ∈ D.

(b) The generic fibre X_{n,K} of f_n ⊗ k is a regular projective K-scheme, and X_{n,K}(K) ≠ ∅ iff n ∈ D.

(c) The closure of V_n ⊗ K in P^N_K has a smooth K-point iff n ∈ D.

If k is computable, each of these problems is c.e.-complete: positive instances are certified by a morphism or a point, and D is c.e.-complete.

*Proof.*

*Construction.* V_n is reduced, being smooth. Its closure 𝒳̄_n in P^N_{F_p} × P¹_{F_p} is reduced, and it is computable by saturation and elimination. The generic fibre of 𝒳̄_n → P¹ is the closure of V_n in P^N_{F_p(t)}, which contains V_n as a dense open subscheme. Local rings of 𝒳̄_n at points of V_n equal local rings of V_n, which are regular by Theorem 2(b). So V_n ⊆ Reg 𝒳̄_n.

By Bhatt–Kollár there is J with V(J) ⊆ Sing 𝒳̄_n such that Bl_J 𝒳̄_n is regular, and the blowup is an isomorphism over Reg 𝒳̄_n. To compute J, enumerate finite sets of generators. For each candidate, compute Bl_J by the Rees algebra. Test smoothness over F_p with the Jacobian criterion, which is equivalent to regularity over the perfect field F_p. Test V(J) ∩ V_n = ∅ by an ideal computation over F_p(t). The ideal supplied by Bhatt–Kollár passes both tests, so the search halts. For any ideal passing both tests, π_n : 𝒳_n → 𝒳̄_n is an isomorphism over V_n, because J is the unit ideal there.

Since V(J) is nowhere dense and V_n is dense in 𝒳̄_n, the preimage π_n^{−1}(V_n) ≅ V_n is dense in 𝒳_n. Base change along the flat map F_p → k, followed by localization to the generic fibre, preserves smoothness, the isomorphism over V_n and density. Consequently:
- 𝒳_n ⊗ k is smooth projective over k;
- X_{n,K} is regular, being a localization of a smooth k-scheme, and projective over K;
- X_{n,K} contains V_n ⊗ K as a dense affine open subscheme.

*(b) ⇐ and (a) ⇐.* If n ∈ D, (I2) gives a point of V_n(F_p(t)) ⊆ V_n(K) ⊆ X_{n,K}(K). The morphism 𝒳_n ⊗ k → P¹_k is proper, and P¹_k is a regular curve, so this K-point extends to a section by the valuative criterion.

*(a) ⇒ (b) ⇒.* A section restricted to the generic point is a K-point x of X_{n,K}. X_{n,K} is regular, so Theorem 1 applies with V = V_n ⊗ K and K infinite, using integrality over K((s)) from Theorem 2(a). It gives x ∈ V_n(K). By (I1), n ∈ D.

*(c).* This is Corollary 2.3 with (I1) and (I2). ∎

**What each input contributes.**
- The Artin–Schreier interpretation gives undecidability. Its Artin–Schreier form, with the non-p-th power t as the leading coefficient, is what makes Theorem 2(a) true.
- The arc lemma removes points at infinity. That is the step left open in the repository note HexagonCrossingsWithTopResultsII.
- Resolution in characteristic p makes the total space smooth over k. Without it one gets (b) and (c) but only a singular 𝒳̄_n in (a).
- Smoothness of V_n is what lets the positive witnesses survive the resolution.

---

## 4. Corollaries

**Corollary 4.** Let k be a computable field of characteristic p and K = k(t).

(a) **PROJ(K) is undecidable.** No algorithm decides whether a projective K-scheme has a K-point. Already the schemes X_{n,K}, which are regular and defined over F_p(t), form a c.e.-complete family.

(b) **Lines.** For each c ≥ 1, no algorithm decides whether a smooth complete intersection of codimension c in P^N_K, for example a smooth hypersurface, contains a line defined over K. Equivalently, no algorithm decides whether there is a K-morphism P¹_K → X of degree one.

(c) **Nonconstant morphisms.** No algorithm decides whether a regular projective K-variety Y admits a nonconstant K-morphism P¹_K → Y, or a closed immersion. The same holds with P¹_K replaced by any fixed regular projective X_0 that has a K-point and positive dimension.

(d) **Over F̄_p.** For k = F̄_p, and for every computable algebraically closed field of characteristic p, it is c.e.-complete to decide whether a given morphism from a smooth projective k-variety to P¹_k has a section. The answer is the same for all k on the family 𝒳_n.

*Proof.*
- (a) is Theorem 3(b).
- (b): By the repository note LinesOnCompleteIntersections, Theorem A, valid over every infinite field of every characteristic (audit in the repository note HexagonCrossingsWithTopResultsII, WeightMonodromyAndSchemesOfLines.md, Theorem 3a), there is, for N large, a smooth complete intersection X ⊆ P^N_K of codimension c with F(X) ≅ X_{n,K} as schemes. Such an X is found by the search of that note's Theorem 3c, which halts. K-lines of X are the K-points of F(X).
- (c): Take Y = X_{n,K} × X_0, which is regular, being smooth over the regular X_{n,K}. A K-point y of X_{n,K} gives the closed immersion x ↦ (y, x). Conversely, let g : X_0 → Y be any K-morphism and x_0 ∈ X_0(K). Then pr_1 g(x_0) ∈ X_{n,K}(K).
- (d) is Theorem 3(a) for k = F̄_p. To pass from smooth projective schemes to varieties (integral over k), note that a section exists iff it exists on some connected component, and the components of 𝒳_n ⊗ F̄_p are computable. So the problem for varieties is undecidable under Turing reductions. ∎

**Contrast with characteristic 0.** Over C, by generic smoothness, problem (d) is the question of C(t)-points on smooth projective C(t)-varieties. That question is open, as Hilbert's tenth problem over C(t) is. Over F̄_p, the repository note HexagonCrossingsWithTopResultsII, WeightMonodromyAndSchemesOfLines.md, Theorem 4, showed that the orbit mechanism behind the characteristic-0 isomorphism results is decidable. Corollary 4(d) is a different, Diophantine mechanism, and it survives over F̄_p. The marking by f is essential: on the family 𝒳_n it plays the role of the named constant t, which by the input's Proposition 7 cannot simply be dropped.

---

## 5. The isomorphism problem: the barrier

**Proposition 5.** Let K be any field and Y a smooth projective K-variety.

(a) For every K-variety X with X_{K̄} ≅ Y_{K̄}, the Isom functor is represented by a K-scheme Isom(X, Y), which is a torsor under the group scheme Aut_Y. Moreover X ≅_K Y iff Isom(X, Y)(K) ≠ ∅.

(b) Let A be an abelian variety over K and T an A-torsor. Then T(K) ≠ ∅ ⟺ T ≅ A ⟺ T × P¹ ≅ A × P¹.

(c) Consequently, a many-one reduction of the problem of Theorem 3 to isomorphism of smooth projective K-varieties against a fixed target Y, with geometrically isomorphic inputs, is the same as a computable family of Aut_Y-torsors whose solubility is c.e.-complete. In particular, the varieties V_n of Theorem 3, which are not torsors, cannot be used directly.

*Proof.*
- (a) Isom(X, Y) is an open subscheme of the Hilbert scheme of X × Y (Grothendieck). On it, Aut_Y acts by composition, simply transitively on geometric points.
- (b) This is the repository note ManinGanzProjectiveMorphisms (Isomorphism.md, §7), which works over every field. A point trivializes the torsor. Conversely, an isomorphism T × P¹ → A × P¹ descends to the bases, since every morphism from P¹ to a torsor under an abelian variety is constant; evaluating at a K-point then gives a point of T.
- (c) is (a) applied to the fixed target. ∎

So, on the isomorphism side, the content of Theorem 3 is limited to two routes:
1. torsors under abelian varieties over k(t), whose solubility we cannot show undecidable;
2. a characteristic-p geometric layer. The repository note HexagonCrossingsWithTopResultsII listed what that layer needs (WeightMonodromyAndSchemesOfLines.md, Remark 4.2): Picard-rank-five K3 building blocks over F_p(t), and decomposition of birational maps of products of K3 surfaces in characteristic p.

Neither is supplied here. **Undecidability of isomorphism of smooth projective varieties over k(t) remains OPEN.**

---

## What is new relative to the sources

- **Theorem 1:** the arc lemma, which turns s-adic integrality into the absence of regular rational points at infinity. It is not in the supplied sources.
- **Theorem 2:** the observation that the ArtinSchreierH10 interpretation is s-adically integral and smooth. The input proves neither. Fehm's route is not used.
- **Theorem 3:** projective and proper forms of Hilbert's tenth problem over every k(t) of characteristic p, with a smooth total space over k by Bhatt–Kollár. This settles Open Question 3 of the repository note HexagonCrossingsWithTopResultsII (WeightMonodromyAndSchemesOfLines.md) for all k, with t named.
- **Corollary 4:** undecidability of K-lines on smooth hypersurfaces over k(t), combining Theorem 3 with "every projective scheme is a scheme of lines". Also undecidability of the section problem over F̄_p.
- **Proposition 5:** a reformulation of the obstruction. It is standard, but it states exactly why Hilbert's tenth problem does not yield isomorphism through a fixed target.

## Enumeration-only data

None. No computation was used.

## Open questions

1. **Smooth compactifications.** Does V_n ⊗ k(t) admit a *smooth* projective compactification over k(t)? Equivalently, are K-points of smooth projective k(t)-varieties undecidable? A yes would give, through Corollary 4(c), undecidability of nonconstant morphisms between smooth projective k(t)-varieties. The regular compactification X_{n,K} need not be smooth: generic smoothness fails in characteristic p, and Example 2.4 shows the inseparable points at infinity that occur.
2. **Unmarked section problem over F̄_p.** Is it undecidable whether a smooth projective F̄_p-variety contains a rational curve, that is, whether there is a nonconstant morphism P¹ → Y? From Theorem 3 one would need two things. First, fibres of 𝒳_n without rational curves. Second, faithfulness of the Artin–Schreier interpretation after substituting t ↦ φ(s) for every nonconstant φ ∈ k(s). Proposition 7 of the input shows that constant φ must be excluded.
3. **Isomorphism over k(t).** Is there a computable family of torsors T_n under one abelian variety A over F_p(t) (or F̄_p(t)) with T_n(K) ≠ ∅ iff n ∈ D? By Proposition 5(b) this would give c.e.-completeness of isomorphism of smooth projective varieties over K, even for T_n × P¹ against the fixed A × P¹.
4. **Without naming t.** For which existential sentences of the language of rings, without the constant t, does Theorem 2(a) still hold? A version without t would make Corollary 4(a) a statement about the bare field.
