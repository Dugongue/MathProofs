# Proofs: two-unknown equations along the subring axis

**Status: informal, not independently audited.**

Label: given the announced Alpöge statements (Dec 2026; proofs not public), used: 16 (`EffectiveMordellSharp.lean`, conjuncts `AllDegrees.Mordell` and `AllDegrees.Siegel`, applied with K = ℚ). Theorem 2(a), Theorem 3 and Lemmas 1–3 are unconditional. The derivations are proved.

## 0. Notation and conventions

- 𝒫 is the set of primes. For S ⊆ 𝒫, R_S = ℤ[S⁻¹]. For a finite set T, ℤ_(T) = R_{𝒫∖T} = {a/b : p ∤ b for p ∈ T}.
- D_2(R) = {f ∈ ℤ[x, y] : ∃ (a, b) ∈ R² with f(a, b) = 0}. Polynomials are given by their integer coefficients.
- RANK is the function E ↦ rank E(ℚ) on elliptic curves over ℚ given by Weierstrass equations.
- For an elliptic curve E over ℚ, Sel²(E/ℚ) is the 2-Selmer group. It is finite and computable (classical 2-descent; cited by name, not opened).
- A plane curve means an irreducible component of {f = 0}. For a component C geometrically irreducible over ℚ, C̃ is its smooth projective model (normalisation of the projective closure), g its geometric genus, and the *places at infinity* are the points of C̃(ℚ̄) where x or y has a pole. Their number is n. This is the notion `Type' G g n` in the Lean file. Points of C̃ not at infinity map to points of the affine curve C.
- Statement 16, `AllDegrees.Mordell` with K = ℚ: if G ∈ ℚ[x, y] has total degree ≤ δ, is irreducible over ℚ̄ and has geometric genus ≥ 2, and all coefficients have height ≤ H, then every rational zero (a, b) of G has h(a), h(b) ≤ δ^{2^{420}}(H + 1). (Over ℚ the field term is log 1 + (1 + log 1)^{2^{55}} = 1.)
- Statement 16, `AllDegrees.Siegel` with K = ℚ: if moreover G has type (g, n) with 2g + n > 2, then every zero (a, b) with a, b ∈ R_S, S finite, has h(a), h(b) ≤ δ^{2^{420}}(H + Σ_{p∈S} log p + 1).

The Lean genus is defined through Riemann–Roch on the function field, which agrees with the geometric genus of the normalisation; we state everything with the standard notion.

## 1. Reduction to geometrically irreducible components

**Lemma 1 (components; unconditional).** Given f ∈ ℤ[x, y], one can compute: finitely many explicit rational points (the *sporadic points*), and finitely many curves C_1, …, C_k over ℚ that are geometrically irreducible, together with the following data for each C_i: g_i, n_i, the field of definition of the places at infinity, the finitely many singular points of C_i, and a smooth projective model C̃_i with the normalisation map. Moreover {f = 0}(ℚ) = (sporadic points) ∪ ⋃_i C_i(ℚ), and C_i(ℚ) is the union of the images of the affine points of C̃_i(ℚ) and of the rational singular points of C_i.

*Proof.* Factor f over ℚ and over ℚ̄ (computable). A ℚ-irreducible factor that is not geometrically irreducible has all its rational points in the intersection of two distinct conjugate components. That intersection is finite and computable, and its rational points are the sporadic points (together with the rational points of zero-dimensional factors, which do not occur for a nonzero polynomial in two variables except as points of curves). For geometrically irreducible components, normalisation, genus, singular points and places at infinity are computable by standard algorithms (Puiseux expansions or integral closure). The last claim holds because the normalisation map is surjective onto C_i and is an isomorphism away from the singular points. ∎

So for every ring R between ℤ and ℚ, deciding f ∈ D_2(R) reduces to deciding, for each component C (with the finitely many explicit exceptions tested directly), whether some affine point P ∈ C̃(ℚ) has x(P), y(P) ∈ R. Testing whether a given rational number lies in R_S needs the prime factors of its denominator and finitely many queries to S.

## 2. A p-adic closure lemma

**Lemma 2 (closure; unconditional).** Let E be an elliptic curve over ℚ, Γ ⊆ E(ℚ) a subgroup given by finitely many generators, T a finite set of primes, and for each p ∈ T let U_p ⊆ E(ℚ_p) be a set defined by a quantifier-free formula in the language of valued fields with parameters from ℚ, which is open in E(ℚ_p). Then it is decidable whether some γ ∈ Γ satisfies γ ∈ U_p for every p ∈ T.

*Proof.* Fix a minimal Weierstrass model. For p ∈ T let k_p = 1 if p is odd and k_p = 2 if p = 2, and let E_k(ℚ_p) be the subgroup of points with v_p(x) ≤ −2k, together with O. For k ≥ k_p the formal logarithm gives an isomorphism of topological groups λ_p : E_k(ℚ_p) → p^k ℤ_p, and E_k(ℚ_p) is torsion-free (standard facts on formal groups, cited by name). The quotient E(ℚ_p)/E_{k_p}(ℚ_p) is finite, and the class of a given rational point is computable from finitely many p-adic digits. Hence Γ' = {γ ∈ Γ : γ ∈ E_{k_p}(ℚ_p) for all p ∈ T} has finite index in Γ, a set of coset representatives γ_1, …, γ_N is computable, and generators of Γ' are computable (Schreier). Γ' is torsion-free, so Γ' ≅ ℤ^r with computable basis P_1, …, P_r.

If r = 0 then Γ is finite and we test its elements directly. Let r ≥ 1. The map φ = (λ_p)_{p∈T} : Γ' → ∏_{p∈T} ℤ_p is a homomorphism. Write φ_p(v) = Σ_i v_i λ_p(P_i). Each φ_p extends continuously to ℤ_p^r. So φ extends to Φ : ∏_{p∈T} ℤ_p^r → ∏_{p∈T} ℤ_p, Φ((w_p)_p) = (φ_p(w_p))_p. The source is compact, so Φ has closed image ∏_p φ_p(ℤ_p^r) = ∏_p p^{m_p}ℤ_p, where m_p = min_i v_p(λ_p(P_i)). By the Chinese remainder theorem ℤ^r is dense in ∏_{p∈T} ℤ_p^r. Hence φ(ℤ^r) is dense in the image of Φ, and the closure of Γ' in ∏_p E(ℚ_p) is ∏_p H_p with H_p = λ_p^{−1}(p^{m_p}ℤ_p) = E_{m_p}(ℚ_p).

Each m_p is finite and computable. The λ_p(P_i) are not all zero, since λ_p is injective and P_1 ≠ O. Compute them to increasing p-adic precision until some digit is nonzero, then compute the others beyond that valuation.

The closure of Γ is ⋃_j (γ_j + ∏_p H_p). Since ∏_p U_p is open, Γ meets it iff the closure of Γ does. That happens iff for some j and for every p ∈ T the set (γ_j + H_p) ∩ U_p is nonempty. Each of these finitely many conditions is a sentence in the language of valued fields over ℚ_p: the group law and the condition v_p(x(P − γ_j)) ≤ −2m_p are algebraic or valuative. The theory of ℚ_p is decidable (Ax–Kochen, Ershov; cited by name, not opened). ∎

**Lemma 3 (genus 0 over semilocal rings; unconditional).** Let C be a geometrically irreducible plane curve over ℚ of geometric genus 0, and T a finite set of primes. Then it is decidable whether some affine point P ∈ C̃(ℚ) has x(P), y(P) ∈ ℤ_(T).

*Proof.* Decide whether C̃(ℚ) ≠ ∅: C̃ is a conic, and this is Legendre's criterion via Hasse–Minkowski (computable). If C̃(ℚ) = ∅ the answer is no. Otherwise compute an isomorphism t : C̃ → ℙ¹ over ℚ, and write x, y as rational functions of t. For p ∈ T let U_p = {t ∈ ℙ¹(ℚ_p) : t is not a pole of x or y, and v_p(x(t)) ≥ 0, v_p(y(t)) ≥ 0}. Near a pole, v_p(x(t)) or v_p(y(t)) tends to −∞, so U_p is open and closed in ℙ¹(ℚ_p). By weak approximation for ℙ¹ (equivalently, ℚ is dense in ∏_{p∈T} ℚ_p), ℙ¹(ℚ) meets ∏_p U_p iff every U_p is nonempty. Each nonemptiness is a sentence over ℚ_p, decidable as in Lemma 2. ∎

## 3. Theorem 1: finite S

**Theorem 1.** Given statement 16: D_2(R_S) is decidable for every finite S, uniformly in S.

*Proof.* By Lemma 1 it suffices to treat a geometrically irreducible component C of type (g, n). Since C is affine, n ≥ 1.

(i) g ≥ 2. By `AllDegrees.Mordell`, every affine rational point (a, b) of C has height at most δ^{2^{420}}(H + 1). There are finitely many rationals of bounded height. Enumerate them, keep those on C, and test whether a, b ∈ R_S.

(ii) g = 1, or g = 0 and n ≥ 3. Then 2g + n > 2. By `AllDegrees.Siegel`, every zero (a, b) ∈ R_S² has height at most δ^{2^{420}}(H + Σ_{p∈S} log p + 1). Enumerate. (For g = 1 this is also unconditional by Baker–Coates; for g = 0, n ≥ 3 by Baker's method through unit equations. Both cited by name.)

(iii) g = 0 and n ∈ {1, 2}. This case is classical and unconditional; we give the argument. If C̃(ℚ) = ∅ there are no affine points. Otherwise C̃ ≅ ℙ¹ over ℚ. Let A = ℚ[C̃ ∖ {places at infinity}], the ring of functions regular away from infinity. It is the integral closure of ℚ[x, y] in ℚ(C).
 - n = 1: the unique place at infinity is Galois-fixed, hence rational. Put it at t = ∞, so A = ℚ[t].
 - n = 2: put the two places at {0, ∞} if they are rational, so A = ℚ[t, t⁻¹]; or at the roots of an irreducible quadratic t² − e if they are conjugate, in which case U = C̃ ∖ {∞'s} is the affine conic u² − e w² = 1 (a one-dimensional torus 𝕋), via u = (t² + e)/(t² − e), w = 2t/(t² − e).

 In each case A is generated by finitely many coordinate functions (t; or t, t⁻¹; or u, w), each integral over ℚ[x, y]. Clearing denominators in the monic equations gives a computable integer N ≥ 1 such that x(P), y(P) ∈ R_S implies N·(each coordinate of P) is integral over R_S, hence lies in R_S. Enlarge S to S' = S ∪ {primes dividing N, and the denominators of the coefficients expressing x, y in the coordinates}. Every point with x, y ∈ R_S has coordinates in R_{S'}, and conversely a point with coordinates in R_{S'} has x, y ∈ R_{S'}. So the question is whether some point with coordinates in R_{S'} satisfies the finitely many conditions v_q(x) ≥ 0, v_q(y) ≥ 0 for q ∈ S' ∖ S.
 - n = 1: t ranges over (1/N)R_S. For q ∉ S the condition is an open subset V_q of (1/N)ℤ_q. By the Chinese remainder theorem (1/N)R_S is dense in ∏_{q∈S'∖S}(1/N)ℤ_q. So a solution exists iff each V_q is nonempty, which is decidable over ℚ_q.
 - n = 2: the points with coordinates in R_{S'} form the group 𝕋(R_{S'}) (respectively R_{S'}^× in the split case). It is finitely generated with computable generators: S'-units, respectively norm-one S'-units of ℚ(√e), computed by the classical algorithms (cited by name). The conditions at q ∈ S' ∖ S bound the valuations at q of the coordinates, because x or y has a pole at each place at infinity. So the admissible valuation vectors at S' ∖ S form a finite computable set. Each one cuts out a coset of the subgroup Γ_0 of elements with zero valuation at all q ∈ S' ∖ S. Γ_0 lies in the compact group ∏_{q∈S'∖S} 𝕋(ℤ_q), which is a compact one-dimensional q-adic Lie group in each factor. The closure argument of Lemma 2 applies verbatim, with the q-adic logarithm on a torsion-free open subgroup, and decides whether a coset meets the open conditions. ∎

## 4. Theorem 2: semilocal rings

**Theorem 2.** Let T be a finite set of primes.
(a) (Unconditional.) RANK ≤_T D_2(ℤ_(T)), uniformly in T.
(b) (Given 16.) D_2(ℤ_(T)) ≤_T RANK, uniformly in T. Hence D_2(ℤ_(T)) ≡_T RANK ≡_T D_2(ℚ).

*Proof of (a).* Let E/ℚ be given. Compute Sel²(E/ℚ) and dim E(ℚ)[2] =: t. For each δ ∈ Sel²(E/ℚ) there is a 2-covering C_δ with an explicit quartic model y² = q_δ(x), q_δ ∈ ℤ[x] of degree 4 with nonzero discriminant. A model of this shape exists for every Selmer element (classical 2-descent: a locally soluble 2-covering has a rational divisor of degree 2; cited by name). The image of E(ℚ)/2E(ℚ) in Sel² is {δ : C_δ(ℚ) ≠ ∅}, and it has 2^{r+t} elements, r = rank E(ℚ). So r is computable from the answers to the questions "C_δ(ℚ) ≠ ∅?".

Fix δ and write q = q_δ, with binary quartic form Q(X, Z) = Z⁴ q(X/Z). If the leading coefficient q_4 is a square, C_δ has a rational point at infinity; answer yes. Otherwise every rational point of C_δ is affine. For every choice function σ : T → {0, 1}, pick integers c, e with
- (c, e) ≡ (0, 1) mod p if σ(p) = 0, and (c, e) ≡ (1, 0) mod p if σ(p) = 1, for p ∈ T;
- gcd(c, e) = 1.

This is possible. Choose e by the Chinese remainder theorem. Then choose c in the residue class required modulo ∏_{p∈T} p and avoiding 0 modulo the finitely many primes ℓ ∉ T dividing e; primes ℓ ∈ T dividing e do not divide c, by the congruences. Complete (c, e) to a matrix (a b; c e) ∈ SL₂(ℤ). Put

  q^σ(s) = Q(e s − b, −c s + a) ∈ ℤ[s],

so the curve y'² = q^σ(s) is the image of y² = q(x) under x = (e s − b)/(−c s + a), y' = y(−c s + a)².

*Claim.* C_δ has an affine rational point iff for some σ the equation y'² = q^σ(s) has a solution (s, y') ∈ ℤ_(T)².

(⇐) Let (s, y') be such a solution. If −c s + a ≠ 0, then x = (e s − b)/(−c s + a), y = y'/(−c s + a)² is a rational point of y² = q(x). If −c s + a = 0, then q^σ(s) = Q(e s − b, 0) = q_4(e s − b)⁴ and y'² = q_4 (e s − b)⁴ with e s − b ≠ 0 (the matrix is invertible). So q_4 is a square, which we excluded.

(⇒) Let x = X/Z in lowest terms with y² = q(x). For each p ∈ T, X and Z are not both divisible by p. Set σ(p) = 0 if p ∤ Z and σ(p) = 1 otherwise (then p ∤ X). With the corresponding matrix, s = (a X + b Z)/(c X + e Z). For p ∈ T, cX + eZ ≡ Z or X mod p, which is a p-adic unit, so s ∈ ℤ_(T). Then q^σ(s) ∈ ℤ_(T), since q^σ has integer coefficients. And y' = y(−c s + a)² satisfies y'² = q^σ(s) by construction. As y' ∈ ℚ and ℤ_(T) is integrally closed, y' ∈ ℤ_(T).

So r is computed with at most 2^{|T|}·#Sel² oracle queries to D_2(ℤ_(T)). ∎

*Proof of (b).* By Lemma 1 it suffices to decide, for each geometrically irreducible component C of type (g, n), whether an affine P ∈ C̃(ℚ) has x(P), y(P) ∈ ℤ_(T).
- g ≥ 2: compute C̃(ℚ)'s affine points by `AllDegrees.Mordell` as in Theorem 1(i), then test.
- g = 0: Lemma 3, unconditional.
- g = 1: first decide whether C̃(ℚ) ≠ ∅ with the RANK oracle. That D_2(ℚ) ≤_T RANK given statement 16 was proved in the earlier packages TwoUnknownEquationsAndMordellWeilRanks and FieldUniformTwoUnknownEquationsAndRankDegrees. For completeness, the genus-one step: compute a rational divisor D of some degree m on C̃ (a line section) and the Jacobian E. The map C̃ → E, P ↦ [mP − D] makes C̃ an m-covering of E, and it defines a class η ∈ H¹(ℚ, E[m]). Decide local solubility of C̃ (computable). If C̃ is locally soluble, η ∈ Sel^m(E/ℚ), which is computable, and C̃(ℚ) ≠ ∅ iff η lies in the image of E(ℚ)/mE(ℚ). From r = RANK(E), generators of E(ℚ) are computable: search for r independent points and saturate, with the index bounded by computable lower bounds for the canonical height. So the image is computable.
 If C̃(ℚ) ≠ ∅, choose a point as origin. Then C̃ ≅ E and C̃(ℚ) is identified with Γ = E(ℚ), with known generators. For p ∈ T put U_p = {P ∈ C̃(ℚ_p) not at infinity : v_p(x(P)) ≥ 0, v_p(y(P)) ≥ 0}. This set is open and closed: near a place at infinity a coordinate has negative valuation. It is defined without quantifiers after transport to E. Lemma 2 decides whether Γ meets ∏_p U_p.

Adding the finitely many rational singular points and sporadic points finishes the proof. The equivalence with D_2(ℚ) follows from (a), (b) and the earlier packages (RANK ≡_T D_2(ℚ) given 16). ∎

## 5. Theorem 3: arbitrary S

**Theorem 3 (unconditional).** For every S ⊆ 𝒫: S ≤_m D_1(R_S) ≤_m D_2(R_S) ≤_1 S′, where D_1 is the one-unknown problem and S′ is the jump of S.

*Proof.* p ∈ S iff the equation p x − 1 = 0 has a solution in R_S. A one-unknown equation is a two-unknown equation not involving y. D_2(R_S) is c.e. in S: enumerate pairs of rationals and zeros, and confirm that each denominator has all its prime factors in S, which takes finitely many S-queries. ∎

## 6. Corollaries

**Corollary 4 (where the two-unknown contrast between ℤ and ℚ sits).** Given 16:
(i) D_2(R_S) is decidable for every finite S, and D_2(ℤ_(T)) ≡_T RANK for every finite T.
(ii) The following are equivalent: RANK is computable; D_2(ℚ) is decidable; D_2(ℤ_(T)) is decidable for some finite T; D_2(ℤ_(T)) is decidable for all finite T.
(iii) If RANK is not computable, the decidable region of D_2 on the subring axis contains every finite S and no cofinite S. Its boundary lies among the infinite, co-infinite sets, exactly as for the multiplicative scale set (M1) of ScaleSetsAndTheMasterFlipLaw (decidable for finite U, undecidable for cofinite U with large non-inverted primes). It differs from the box scale set (M2), whose boundary is at ∅ ↦ {p}.

*Proof.* (i) is Theorems 1 and 2. (ii) follows from (i) and RANK ≡_T D_2(ℚ). (iii) follows from (i). ∎

**Corollary 5 (inverting finitely many primes never changes the two-unknown answer's complexity; removing finitely many primes from ℚ never helps).** Given 16, for finite S and finite T: D_2(R_S) ≡_T ∅ and D_2(ℤ_(T)) ≡_T D_2(ℚ). In particular a two-unknown equation is decidable over every ring ℤ[1/m] uniformly in m, while over ℚ it is exactly as hard as ranks, and this hardness is already present over every semilocal ring ℤ_(T).

## 7. Self-check

- Theorem 2(a) never uses statement 16. The only inputs are 2-descent (Selmer computable, quartic models) and integral closedness of ℤ_(T). The matrix choice handles p = 2 (residues (0, 1), (1, 0) are fine mod 2).
- In Theorem 2(a) the oracle questions are about curves y'² = q^σ(s) of genus one; points at infinity of these models correspond to s with −cs + a = 0 or to the original points at infinity, both handled.
- In Lemma 2 the use of the decidability of Th(ℚ_p) is for finitely many sentences with rational parameters; the group law of E is given by polynomials, so "P − γ_j ∈ E_m(ℚ_p)" is expressible.
- Lemma 3 and Theorem 2(b) for genus 0 use weak approximation; there are no conditions at primes outside T over ℤ_(T), which is why no torus structure is needed there.
- What is not claimed: anything about infinite co-infinite S beyond Theorem 3; any complexity bound.
