# A quadratic barrier for Diophantine complements of rings of S-integers

## Headline

**Theorem 1 (quadratic barrier).** Let K be a number field, or a global function field of odd characteristic, and let O = O_{K,S} be an infinite ring of S-integers. No polynomial P(x, y_1, …, y_m) over K of degree at most 2 in the unknowns y, with any number m of unknowns and any degree in x, can satisfy {a ∈ K : ∃ y ∈ K^m, P(a, y) = 0} = K \ O. In fact, if the solvable set contains K \ O, it contains all but finitely many elements of O.

Zhi-Wei Sun (arXiv 2612.28072) shows that Q \ Z is diophantine over Q with three unknowns, using a polynomial of degree 20 in those unknowns. He also proves that one unknown never suffices (his Theorem 1.8) and conjectures that two never suffice (his Conjecture 1.9). Theorem 1 adds a second, independent lower bound: whatever the number of unknowns, degree 2 in them never suffices. Degree 4 does suffice (Proposition 2). This settles the "degree ≤ 2 in the unknowns" case of Sun's Conjecture 1.9 completely and leaves degree 3 open. Honest rank: about 30 to 45 of the top 50. It is a clean, sharp, unconditional theorem about a conjecture posed in a brand-new preprint, but its proof is a short local argument built on Hasse–Minkowski, so it should not displace the current top 20.

The second result (Theorem 3) is that, over Q, quadratic systems in three unknowns are exactly as hard as deciding rational points on genus-one quartic curves. Over Z the same fragment is decidable (repository note QuadraticSystemsInThreeUnknownsAreDecidable). So at three unknowns rationals are strictly harder than integers unless that classical problem is decidable.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Quadratic barrier: over a global field K (char ≠ 2) with O_{K,S} infinite, a polynomial of degree ≤ 2 in the unknowns, with any number of unknowns, whose solvable set contains K \ O_{K,S} has a solvable set containing all but finitely many elements of O_{K,S}. Hence K \ O_{K,S} (and K \ R for every finitely generated subring R with fraction field K) is not diophantine by such a polynomial. | PROVED |
| 1A | Structure lemma: for P of degree ≤ 2 in the unknowns, the solvable set T_P is, outside a finite set, either everything, or a square-class set {e(a) ∈ K^{×2}}, or a Hasse set whose complement is locally open at some place around each of its points, or finite. | PROVED |
| 2 | Q \ Z is diophantine over Q by a single polynomial of degree ≤ 4 in the unknowns, and by a system of equations of degree ≤ 2 in the unknowns. So, for one equation, the least possible degree in the unknowns is 3 or 4. | PROVED (using Koenigsmann's theorem) |
| 3 | QS_Q(1) and QS_Q(2) are decidable. QS_Q(3) (finitely many rational quadratic equations in three unknowns, rational solutions) is Turing-equivalent to G (rational points on smooth intersections of two quadrics in P^3), and G many-one reduces to QS_Q(3). | PROVED |
| 3' | QS_Q(3) is decidable if Ш(E/Q)[2^∞] is finite for every elliptic curve E/Q. | CONDITIONAL (finiteness of 2-primary Ш) |
| 4 | Consistency of Sun's three-unknown claims with the repository's decidable class, and with Theorem 1: no conflict. | PROVED (check) |
| 5 | Levin's Vojta theorem (arXiv 2612.27652) and the three repository notes: no statement there is conditional on Vojta or the GCD conjecture, and Levin's theorem is ineffective, so no decision statement becomes unconditional. | PROVED (negative finding) |

---

## 1. The quadratic barrier

### Setting and notation

K is a global field: a number field, or a finite extension of F_q(t) with q odd. S is a finite set of places of K (for a number field it contains the archimedean places), and O = O_{K,S} = {a ∈ K : v(a) ≥ 0 for all nonarchimedean v ∉ S}. Assume O is infinite. This always holds for number fields. For function fields it holds exactly when S ≠ ∅; compare Sun, arXiv 2612.28072, remark after Theorem 1.8.

For P ∈ K[x, y_1, …, y_m] put
 T_P = {a ∈ K : ∃ y ∈ K^m, P(a, y) = 0}.
"P has degree ≤ 2 in the unknowns" means every monomial of P has total degree ≤ 2 in y_1, …, y_m. The coefficients are arbitrary polynomials in x.

Write F = K(x). Homogenize in the unknowns with a new variable w:
 Φ(y, w) = w^2 P(x, y/w) ∈ K[x][y_1, …, y_m, w],
a quadratic form in m + 1 variables over F (possibly degenerate or zero). For a ∈ K let Φ_a be its specialization, a quadratic form over K. Then a ∈ T_P if and only if the projective quadric {Φ_a = 0} ⊂ P^m has a K-point with w ≠ 0.

Inputs used:
- (HM) Hasse–Minkowski over global fields of characteristic ≠ 2 (O'Meara, *Introduction to Quadratic Forms*, 66:1 for number fields; the function-field case is in the same reference, 66:1 and §66 remarks). A nondegenerate quadratic form over K is isotropic over K iff it is isotropic over every completion K_v.
- (WA) Weak approximation for finitely many places of K.
- (Ch) Chebotarev density, or Schur's theorem over K: a nonconstant polynomial h ∈ K[x] has a root modulo infinitely many primes of K.
- Linear algebra of quadratic forms over a field of characteristic ≠ 2: diagonalization, radical.

### Lemma 1.1 (anisotropy is an open condition)

Let v be a place of K and let c = (c_1, …, c_r) ∈ (K_v^×)^r with diag(c) anisotropic over K_v. Then there is a neighbourhood N of c in K_v^r such that diag(c') is anisotropic over K_v for every c' ∈ N.

*Proof.* Let B = {z ∈ K_v^r : max_i |z_i|_v = 1}. It is compact, and the map (c', z) ↦ |Σ c'_i z_i^2|_v is continuous. Its minimum over {c} × B is μ > 0 by anisotropy. Since K_v^r × B is locally compact and the map is uniformly continuous on a compact neighbourhood of {c} × B, there is a neighbourhood N with |Σ c'_i z_i^2|_v ≥ μ/2 on N × B. Every nonzero vector is a scalar multiple of an element of B, so diag(c') is anisotropic for c' ∈ N. ∎

### Lemma 1.2 (structure of T_P; item 1A)

Let P have degree ≤ 2 in the unknowns. There is a finite set E ⊂ K such that exactly one of the following holds.
- (i) T_P ⊇ K \ E.
- (ii) There is e ∈ K[x], not a square in F, with T_P \ E = {a ∉ E : e(a) ∈ K^{×2}}.
- (iii) There are r ≥ 3 and c_1, …, c_r ∈ F^× such that, for a ∉ E, all c_i(a) are defined and nonzero and a ∈ T_P ⟺ diag(c_1(a), …, c_r(a)) is isotropic over K.
- (iv) T_P is finite.

*Proof.* If Φ = 0 then P = 0 and (i) holds with E = ∅. Assume Φ ≠ 0 and let ρ ≥ 1 be its rank over F. Let Λ ⊂ F^{m+1} be its radical, a subspace of dimension m + 1 − ρ. Choose M ∈ GL_{m+1}(F) whose last m + 1 − ρ columns are a basis of Λ such that, in the new coordinates z = M^{-1}(y, w), Φ = c_1 z_1^2 + … + c_ρ z_ρ^2 with c_i ∈ F^×. Put E_0 = the finite set of a ∈ K at which an entry of M or M^{-1} has a pole, or det M(a) = 0, or some c_i has a zero or pole. For a ∉ E_0, specialization commutes with all of this. Φ_a has rank ρ, its radical Λ_a is spanned by the specialized basis of Λ, and Φ_a = Σ c_i(a) z_i^2 in the specialized coordinates.

Let λ be the linear form "w-coordinate", viewed on F^{m+1}.

*Case A: λ is not identically zero on Λ.* Pick a basis vector b of Λ with λ(b) ≠ 0 in F. For a ∉ E_0 with λ(b)(a) ≠ 0 (cofinitely many a), b(a) ∈ K^{m+1} is a K-point of {Φ_a = 0} with w ≠ 0. This is (i).

*Case B: λ vanishes on Λ.* Then λ induces a nonzero linear form λ' on F^{m+1}/Λ ≅ F^ρ (λ ≠ 0 on F^{m+1}). For a outside E_0 and outside the zeros and poles of the (finitely many) coefficients of λ' in the z_1, …, z_ρ coordinates, the K-points of {Φ_a = 0} are the points of the cone over the quadric Q'_a = {Σ_{i ≤ ρ} c_i(a) z_i^2 = 0} ⊂ P^{ρ−1} with vertex P(Λ_a). The w-coordinate of such a point is λ'_a of its image in P^{ρ−1}, and vertex points have w = 0. So for such a:
 a ∈ T_P ⟺ Q'_a(K) ⊄ {λ'_a = 0}.  (★)
Let E be E_0 together with these finitely many further points.

- ρ = 1: P^{ρ−1} = P^0 is a point and the equation c_1 z_1^2 = 0 has no solution with z_1 ≠ 0, so Q'_a(K) = ∅ and T_P ⊆ E: (iv). (Concretely Φ = c_1 w^2, so P = c_1(x) has degree 0 in y.)
- ρ = 2: Q'_a ⊂ P^1 is {c_1(a) z_1^2 + c_2(a) z_2^2 = 0}. It has a K-point iff −c_1(a)c_2(a) ∈ K^{×2}, and then exactly two. If −c_1 c_2 ∈ F^{×2}, the two points are given over F by (1 : ±τ) with τ ∈ F, and λ' vanishes on at most one of them over F. Enlarging E finitely, the other point gives a ∈ T_P for every a ∉ E: (i). If −c_1 c_2 ∉ F^{×2}, write −c_1 c_2 = e/d^2 with e, d ∈ K[x]. Then e is not a square in F. For a ∉ E (also excluding zeros of d), a K-point of Q'_a exists iff e(a) ∈ K^{×2}, and then both points are K-points. Their values of λ'_a are not both 0, since λ'_a ≠ 0 on K^2 and the two points span it. So (★) gives (ii).
- ρ ≥ 3: Q'_a is a nondegenerate quadric of dimension ρ − 2 ≥ 1. It is geometrically irreducible, being of rank ≥ 3, and it is not contained in the hyperplane λ'_a = 0, being an irreducible quadric. If Q'_a(K) ≠ ∅, projecting from a K-point shows Q'_a is K-birational to P^{ρ−2}, so Q'_a(K) is Zariski dense in Q'_a and not contained in {λ'_a = 0}. So (★) reads a ∈ T_P ⟺ Q'_a(K) ≠ ∅: (iii). ∎

### Lemma 1.3 (density of non-integral elements)

Let v be any place of K, b ∈ O and ε > 0, and let E ⊂ K be finite. There is a ∈ K \ (O ∪ E) with |a − b|_v < ε.

*Proof.* Pick a nonarchimedean place 𝔮 ∉ S ∪ {v} and π ∈ K with 𝔮(π) = 1. By (WA) for the two places v and 𝔮, there are infinitely many y ∈ K with |y|_v < ε and |y − π^{-1}|_𝔮 < 1, so 𝔮(y) = −1. Put a = b + y. Since 𝔮(b) ≥ 0, 𝔮(a) = −1 and a ∉ O. Infinitely many choices of y avoid E. ∎

### Lemma 1.4 (square classes)

Let e ∈ K[x] be nonzero and not a square in F = K(x), and let E ⊂ K be finite. There is a ∈ K \ (O ∪ E) with e(a) ≠ 0 and e(a) ∉ K^{×2}.

*Proof.* Write e = c · g^2 · h with c ∈ K^×, g, h ∈ K[x], h monic and squarefree. If h = 1 then c ∉ K^{×2}, and any a ∈ K \ (O ∪ E) with g(a) ≠ 0 works; such a exists by Lemma 1.3. Otherwise h is nonconstant and squarefree, so disc(h) ≠ 0 and Res(g, h) ≠ 0 (cancel common factors of g and h into the square). By (Ch) choose a prime 𝔩 ∉ S at which the coefficients of g and h are integral, c, disc(h) and Res(g, h) are units, and h has a root r̄ in the residue field. Lift r̄ to r ∈ O. Then h(r) ≡ 0 and h'(r) ≢ 0 mod 𝔩. Let ϖ be a uniformizer at 𝔩. Since h(r + tϖ) ≡ h(r) + tϖh'(r) mod 𝔩^2, choosing t ∈ O appropriately gives 𝔩(h(r + tϖ)) = 1. Now pick, by (WA), y ∈ K with 𝔩(y) ≥ 2 and 𝔮(y) = −1 at a further prime 𝔮 ∉ S ∪ {𝔩} at which r, t and ϖ are integral, and put a = r + tϖ + y. Then 𝔩(h(a)) = 1, 𝔩(g(a)) = 0 (𝔩 ∤ Res(g, h) and h(a) ≡ 0), and 𝔩(c) = 0, so 𝔩(e(a)) = 1 is odd. Hence e(a) ≠ 0 and e(a) ∉ K^{×2}. Also 𝔮(a) = −1, so a ∉ O, and infinitely many choices of y avoid E. ∎

### Theorem 1 (PROVED)

Let K, S and O be as above, with O infinite, and let P ∈ K[x, y_1, …, y_m] have degree ≤ 2 in y. If T_P ⊇ K \ O, then O \ T_P is finite. Consequently T_P ≠ K \ O. The same holds with O replaced by any finitely generated subring R ⊂ K with fraction field K.

*Proof.* Take E and the case from Lemma 1.2.
- (iv) is impossible, because K \ O is infinite (it contains π^{-n} for a prime π ∉ S).
- (ii) is impossible. Lemma 1.4 gives a ∈ (K \ O) \ E with e(a) ∉ K^{×2}, so a ∉ T_P.
- (iii): suppose n ∈ O \ E and n ∉ T_P. Then D_n = diag(c_1(n), …, c_r(n)) is anisotropic over K. By (HM) there is a place v with D_n anisotropic over K_v. The c_i are rational functions regular at n, so a ↦ (c_i(a))_i is v-adically continuous at n. By Lemma 1.1 there is ε > 0 such that D_a is anisotropic over K_v, hence over K, for every a ∈ K \ E with |a − n|_v < ε. By Lemma 1.3 such an a exists in K \ O. It is not in T_P, a contradiction. So O \ T_P ⊆ E.
- (i): O \ T_P ⊆ E.

In all possible cases O \ T_P ⊆ E is finite. Since O is infinite, T_P ≠ K \ O.

For R: R is generated by finitely many elements, so R ⊆ O_{K,S} with S the set of poles of the generators (together with the archimedean places). S ≠ ∅ in the function-field case because R ⊄ F_q, its fraction field being K. R is infinite, since it is a domain that is not a finite field. If T_P ⊇ K \ R ⊇ K \ O_{K,S}, then O_{K,S} \ T_P is finite, so R \ T_P is finite and T_P ≠ K \ R. ∎

**Corollary 1.5 (PROVED).** Q \ Z has no diophantine representation over Q, in any number of unknowns, by a polynomial of degree ≤ 2 in the unknowns. Together with Sun's Theorem 1.8 (arXiv 2612.28072: no representation with one unknown), every diophantine representation of Q \ Z uses at least two unknowns and has degree at least 3 in them. Both bounds hold for every number field and every O_{K,S}.

**Remarks.**
(a) *Sharpness of the hypothesis that O is infinite.* For a global function field with S = ∅, O = F_q is finite, and Sun's Remark 1.4 gives K \ F_q = {x : ∃u, (x^q − x)u = 1}, of degree 1 in the unknown. Theorem 1 needs, and uses, exactly the infinitude hypothesis under which Sun proves his one-unknown obstruction.
(b) *Systems.* The theorem is about a single equation. Systems of equations of degree ≤ 2 in the unknowns do define Q \ Z (Proposition 2), so "one quadratic equation" is the exact borderline.
(c) *Sun's quadratic factors.* Sun's degree-20 polynomial H is a product P_0 · ∏_q L_q, where each L_q is quadratic in (u, v, w). By Theorem 1 the L_q alone cannot cover all non-integers. Their solvable sets are case (iii) sets that cover p-adic congruence classes, and the elliptic factor P_0 is indispensable. For example L_2 = u^2 + v^2 + w^2 − (7 + 8x^2): for x ∈ Z_2, 7 + 8x^2 ≡ 7 mod 8, so it is not a sum of three squares in Q_2. This 2-adic open neighbourhood of every integer is exactly the neighbourhood that Lemma 1.1 predicts.
(d) The proof shows more. If T_P contains a set that is dense in K_v for every place v (around each point of O) and contains elements in every square class, then T_P is cofinite in O. This distinguishes the theorem from the "thin or cofinite" dichotomy of Daans–Dittmann–Fehm (arXiv 2102.06941, the thin-or-cofinite corollary in their Section 8), which concerns essential fibre dimension 0. Quadric fibres here have arbitrary dimension.

## 2. The degree-4 upper bound

**Proposition 2 (PROVED, using Koenigsmann's theorem that Q \ Z is diophantine over Q).** There are m and a polynomial P ∈ Z[x, y_1, …, y_m] of degree ≤ 4 in y with T_P = Q \ Z. There is also a finite system of polynomials, each of degree ≤ 2 in y, whose common solvable set is Q \ Z.

*Proof.* Take any representation x ∉ Z ⟺ ∃y G(x, y) = 0. Sun's H with three unknowns will do, or Koenigsmann's. Apply Skolem's reduction to the unknowns only. Treating x as a coefficient, introduce a new unknown z_μ for each monomial μ in y of degree ≥ 2 occurring in G, through a chain of equations z_{μ} = z_{μ'} y_j (or y_i y_j), each of degree 2 in the unknowns. Then G becomes linear in the new unknowns, with coefficients in Z[x]. This gives a system q_1 = … = q_k = 0 of degree ≤ 2 in the unknowns with the same solvable set. Over Q, q_1 = … = q_k = 0 ⟺ Σ q_i^2 = 0, which has degree ≤ 4 in the unknowns. ∎

Combined with Corollary 1.5: for a single equation, the minimal degree in the unknowns of a diophantine representation of Q \ Z is 3 or 4. Which one is open (Question 1).

## 3. Quadratic systems over Q in three unknowns

**Definitions.** QS_Q(v): given q_1, …, q_k ∈ Z[x_1, …, x_v] of degree ≤ 2, decide whether they have a common zero in Q^v. G: given quadratic forms Q_1, Q_2 ∈ Z[X_0, …, X_3] whose common zero set C ⊂ P^3 is a smooth curve (necessarily of genus one), decide whether C(Q) ≠ ∅. This is the problem G of the repository note QuadraticSystemsInThreeUnknownsAreDecidable.

### Lemma 3.1 (affine quadrics over Q; PROVED)

Given g ∈ Q[y_1, …, y_n] of degree ≤ 2, it is decidable whether g has a rational zero.

*Proof.* This is the constant-parameter case of Lemma 1.2. The analysis there is uniform and effective over K = Q itself, with no parameter: compute the radical Λ of the homogenized form and a diagonalization by linear algebra. Then:
- if λ ≠ 0 on Λ, the answer is yes;
- if rank 1 (λ = 0 on Λ), the answer is no;
- if rank 2, test whether −c_1c_2 is a rational square;
- if rank ≥ 3, test isotropy of diag(c_1, …, c_r) over Q, which is decidable by (HM) and the finite computation of Hilbert symbols at 2, ∞ and the primes dividing the c_i.

Linear g (rank 2, both lines rational) is covered. ∎

### Theorem 3 (PROVED)

(a) QS_Q(1) and QS_Q(2) are decidable.
(b) G ≤_m QS_Q(3).
(c) QS_Q(3) ≤_T G. Hence QS_Q(3) and G are Turing-equivalent. QS_Q(3) is decidable iff G is.

*Proof of (a).* One unknown: compute the gcd and its rational roots. Two unknowns: decompose V(q_1, …, q_k) ⊂ A^2 into Q-irreducible components. If a component is all of A^2, the answer is yes. For a non-geometrically-irreducible component, rational points lie in the intersection of its conjugates, a finite set. For a curve component V(g) with g geometrically irreducible of degree ≤ 2, apply Lemma 3.1. Points are checked directly.

*Proof of (b).* Given C = V(Q_1, Q_2) smooth, compute the zero-dimensional scheme C ∩ {X_0 = 0} and its rational points. This is a finite algebra computation. If it has a rational point, output the solvable instance {x_1 = 0}. Otherwise C(Q) ≠ ∅ iff the affine system Q_i(1, x_1, x_2, x_3) = 0 (i = 1, 2) has a rational solution, which is a QS_Q(3) instance. Compare Theorem B(a) of the repository note, where over Z the same embedding needs four unknowns.

*Proof of (c).* Let V = V(q_1, …, q_k) ⊂ A^3. Compute its Q-irreducible components W. V(Q) ≠ ∅ iff some W(Q) ≠ ∅.
- W not geometrically irreducible: W(Q) lies in the intersection of the geometric components. Recurse in lower dimension, exactly as in Step 1 of the repository note.
- dim W = 3: yes.
- dim W = 2: W = V(g) with g ∈ Q[x, y, z] geometrically irreducible of degree ≤ 2 (Step 2 of the repository note). Apply Lemma 3.1.
- dim W = 0: check the finitely many points.
- dim W = 1, W = C geometrically irreducible. By Lemma 4.1 of the repository note (a statement over the algebraic closure, so valid here), C has geometric genus ≤ 1. Compute the genus and the finitely many singular points of C, and test their rationality.
  - Genus 0. Compute the smooth projective model C̃ and its anticanonical conic model. Decide C̃(Q) ≠ ∅ by Lemma 3.1. If C̃(Q) = ∅, only rational singular points of C can be rational points. If C̃(Q) ≠ ∅, then C̃ ≅ P^1_Q has infinitely many rational points. All but finitely many (places at infinity, preimages of singular points) map to affine rational points of C. Answer yes.
  - Genus 1. In Lemma 4.1 of the repository note, genus 1 occurs only when the closure C̄ ⊂ P^3 is nondegenerate of degree 4 with arithmetic genus ≤ 1 (Castelnuovo). Then arithmetic genus = geometric genus = 1, so C̄ is smooth. A smooth nondegenerate quartic of genus one in P^3 is the complete intersection of the two independent quadrics containing it: h^0(O(2)) − h^0(O_C̄(2)) = 10 − 8 = 2, and these two quadrics cut out C̄. Compute them by linear algebra, giving a G-instance C̄. Query G. If C̄(Q) = ∅, then C(Q) = ∅. Otherwise C̄(Q) ≠ ∅: find a rational point by search (this terminates), and compute a Weierstrass model E ≅ C̄. Compute the 2-Selmer group Sel^2(E/Q), which is finite and effective (Cassels; Cremona's two-descent), and for each σ ∈ Sel^2 the associated 2-covering D_σ : Y^2 = g_σ(X, Z), a binary quartic with nonzero discriminant. Then σ lies in the image of E(Q)/2E(Q) iff D_σ(Q) ≠ ∅. By Theorem B(c) of the repository note, D_σ(Q) is in explicit bijection with the rational points of a smooth intersection of two quadrics in P^3, so G decides it. This yields #E(Q)/2E(Q) = 2^{rk} · #E(Q)[2], and hence the rank. If rk > 0, then C̄(Q) is infinite and C̄ ∩ {X_0 = 0} is finite, so C(Q) ≠ ∅. If rk = 0, compute E(Q) = E(Q)_tors (Nagell–Lutz), transport to C̄, and test which points are affine.

Every branch terminates with finitely many G-queries. ∎

**Corollary 3' (CONDITIONAL on finiteness of Ш(E/Q)[2^∞] for all E/Q).** QS_Q(3) is decidable. (Under this hypothesis G is decidable; this is the standard fact recorded in the repository note, Section 2.)

**The threshold picture**, quadratic systems by number of unknowns:

| unknowns | over Z | over Q |
|---|---|---|
| 1, 2 | decidable | decidable (Theorem 3a) |
| 3 | decidable (repository note, Theorem A) | ≡_T G (Theorem 3) |
| 4 | ≥ G (repository note, Theorem B(a), disjunctive) | contains G, del Pezzo quartic surfaces, and canonical genus-5 curves |

Over the integers the genus-one obstruction first appears at four unknowns. Over the rationals it already appears at three, because there is no integrality condition to remove the point-at-infinity bookkeeping.

## 4. Consistency check: Sun (arXiv 2612.28072) against the repository's decidable class

- Sun's Theorem 1.1 represents x ∉ Z over Q with three rational unknowns and a degree-20 polynomial. QuadraticSystemsInThreeUnknownsAreDecidable concerns integer zeros of quadratic systems over Z. The two never meet: Sun's polynomial is neither quadratic nor integral-valued in the relevant sense, and Theorem 1 shows that no degree-2 representation could exist. **No conflict.**
- Sun's Corollary 1.2 (∀^4∃^3 over Q undecidable) uses an undecidability result of Sun–Xie for zeros in N^4. That result is cited as a 2026 preprint, which we have not checked. It does not touch three-unknown decidability over Z, which concerns degree ≤ 2 only.
- Sun's Theorem 1.8 (one unknown never suffices) and Theorem 1 here are logically independent. Neither implies the other, and both use the same hypothesis that O is infinite.
- Sun's L_2 factor (Remark (c) in §1) was checked by hand to behave as Lemma 1.2(iii) predicts.

## 5. Levin (arXiv 2612.27652) against the repository notes

Levin proves Vojta's inequality on blowups of abelian surfaces along zero-dimensional subschemes (his Theorem 1.1), the origin-height bound h_0 ≤ ε ĥ_L + O(1) (Theorem 1.2), and Silverman's GCD bound for pairs of elliptic divisibility sequences (Corollary 1.3).

Findings, with status PROVED by inspection:
1. None of the three repository notes (QuadraticSystemsInThreeUnknownsAreDecidable, ArtinSchreierH10, ArithmeticFromRationalChains) states anything conditional on Vojta's conjecture or on a GCD conjecture. A text search for Vojta, GCD, Silverman and Bombieri finds nothing.
2. The one place where the repository note on quadratic systems says "only conditional effective bounds exist" (integral points on curves cut by three quadrics in A^4 and on surfaces cut by two quadrics) asks for *effective* bounds. Levin's method (Faltings–Vojta, Faltings' product theorem, McQuillan) is ineffective: the O(1) depends on F, S and ε with no computable bound, and the exceptional set Z is not shown to be computable. So it cannot turn any decidability question there into an unconditional one.
3. Levin's varieties (blowups of abelian surfaces, for example Sym^2 of a genus-2 curve) do not arise as components of quadratic systems in three or four unknowns. By Lemma 4.1 of the repository note every curve component has genus ≤ 1, and the surface components are quadrics. Nothing in the cluster becomes unconditional.

This is a clean negative answer to the second question asked of this cluster.

## What is new relative to the sources

- Theorem 1 and Lemma 1.2: new. This is not in Sun (who treats one unknown, any degree) or in Daans–Dittmann–Fehm (essential fibre dimension 0, thin-or-cofinite). It settles the degree-≤2 case of Sun's Conjecture 1.9 for every number of unknowns.
- Proposition 2: a routine Skolem argument, recorded to make the degree threshold 3-or-4 precise.
- Theorem 3: new as stated. It is the rational analogue of the repository note's Theorem A, with the exact Turing degree G in place of decidability. Its ingredients (two-descent, Theorem B(c) of the repository note) are standard or in-house.
- §4: consistency check, no conflict found.
- §5: negative finding, with the precise reason (ineffectivity).

## Enumeration-only data

None. No computation was needed. The only numerical check, L_2 ≡ 7 (mod 8) on Z_2, is done by hand in Remark 1(c).

## Open questions

1. Is Q \ Z (or K \ O_{K,S}) diophantine over Q by a single polynomial of degree 3 in the unknowns? Theorem 1 and Proposition 2 put the minimum at 3 or 4. A cubic fibration has genus-one or cubic-surface fibres, where Hasse principles fail, so the argument of Lemma 1.1 breaks down.
2. Sun's Conjecture 1.9 for two unknowns and degree 3 in (u, v): can a family of plane cubics y-solvable exactly off Z exist? This is equivalent to a question about which fibres of an elliptic surface over P^1_Q have rational points.
3. Characteristic 2: does Theorem 1 hold for global function fields of characteristic 2 with S ≠ ∅? There quadratic forms and Artin–Schreier equations replace diagonal forms. Sun's Theorem 1.5 uses degree 6n in three unknowns.
4. What is the least number r such that Q \ Z is the solvable set of a system of r equations of degree ≤ 2 in the unknowns? Theorem 1 gives r ≥ 2. Skolem gives a finite but large r.
5. Is G decidable unconditionally? By Theorem 3 this is equivalent to the decidability of QS_Q(3).
