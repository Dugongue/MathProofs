# Random rank-one bilinear systems: five bands, and generic decidability band by band

Written proof, not independently audited. Informal mathematics; no computation.

## 0. Setting

B(u, v) = uv on Z × Z. A system of shape (r_L, r_R, s) is

  uᵀ A_q v = c_q  (1 ≤ q ≤ s),  u ∈ Z^{r_L}, v ∈ Z^{r_R},

with A_q ∈ Z^{r_L × r_R} and c ∈ Z^s. Writing M(u) = Σ_i u_i M_i, where M_i is the s × r_R matrix whose q-th row is the i-th row of A_q, the system is M(u) v = c. This is exactly BLIN_{r_L} with p = s rows and N = r_R right unknowns (FewLeftUnknownsFeasibilityTable). Worst case: BLIN_1 ∈ P, BLIN_2 decidable and NP-hard, BLIN_r undecidable for r ≥ 12. For B = uv, QBLIN(B) with unrestricted shape is Σ⁰₁-complete.

**Encoding and distribution.** The shape is fixed. (A, c) is uniform in [−H, H]^N, N = s r_L r_R + s, and H → ∞. Throughout, r_L, r_R ≥ 2. Generic algorithms are as in the companion package GenericDecidabilityOfManinSystemsAtFixedShape (henceforth [F]).

**The projective model.** For c ≠ 0, an integer solution has u ≠ 0 and v ≠ 0. Put w(u, v) = (uᵀA_q v)_q, a vector of (1, 1)-forms, and

  Y = Y_{A,c} = {([u], [v]) ∈ P^{r_L−1} × P^{r_R−1} : rank[w(u, v), c] ≤ 1}.

Y is cut out by the s − 1 forms Σ_q μ_q uᵀA_q v with μ ⊥ c. For generic (A, c) these span a generic (s − 1)-dimensional space of r_L × r_R matrices. So Y is a complete intersection of s − 1 general divisors of bidegree (1, 1), of dimension r_L + r_R − 1 − s, smooth (Bertini) and connected when its dimension is positive.

The boundary is D = Y ∩ {w_1 = 0}, which equals Y ∩ {w = 0} when c_1 ≠ 0 and is a general complete intersection of one more (1, 1)-divisor. Adjunction gives

  K_Y = O(s − 1 − r_L, s − 1 − r_R)|_Y,  K_Y + D = O(s − r_L, s − r_R)|_Y.

**Lemma 0.1 (dictionary).** Let (A, c) be an instance with c ≠ 0. Integer solutions correspond to pairs (P, k), where P = ([u_0], [v_0]) ∈ Y(Q) \ D with u_0, v_0 primitive integral, and k ∈ Z satisfies k·w(u_0, v_0) = c. Given (P, k), the solutions are (t u_0, t' v_0) with tt' = k, finitely many. Every such P is an S-integral point of the affine variety Y \ D for S = {∞} ∪ {primes dividing c_1}.

*Proof.* Write u = t u_0, v = t' v_0. Then w(u, v) = tt' w(u_0, v_0). The functions u_i v_j / w_1 generate the coordinate ring of the affine variety (P × P) \ {w_1 = 0}. At P their values lie in (1/c_1)Z, because w_1(u_0, v_0) divides c_1. ∎

## 1. The five bands

Let ν = max(r_L, r_R).

| band | range of s | geometry of Y \ D | generic answer | status |
|---|---|---|---|---|
| I | s ≤ ν − 1 | fibration with surjective linear fibres | Hasse principle for 100% of instances; solvable density Π σ_ℓ ∈ (0, 1) | PROVED ([F] 1.4–1.6) |
| II | ν ≤ s ≤ r_L + r_R − 3 | dim ≥ 2; log general type unless s = r_L = r_R (log Calabi–Yau) | integer points not Zariski dense | PROVED from announced VojtaConjecture; decidability OPEN |
| III | s = r_L + r_R − 2 | curve of genus g(r_L, r_R) minus C(r_L+r_R−2, r_L−1) points | generically decidable | PROVED from KNOWN (g = 0), from quoted effective results or announced VojtaConjecture (g = 1), from announced EffectiveMordell (g ≥ 2) |
| IV | s = r_L + r_R − 1 | C(r_L+r_R−2, r_L−1) ≥ 2 points, Galois-conjugate | generically decidable; solvable density 0 | PROVED |
| V | s ≥ r_L + r_R | empty over C | generically decidable; density O(1/H) | PROVED ([F] 2.1, δ = r_L + r_R − 1) |

Band I in this table needs ν ≥ s + 1 together with the other count ≥ 2. Then [F] applies with ρ_B = 1 and κ = ν − s + 1 ≥ 2. For band I [F] gives 1 − σ_ℓ ≤ (2ℓ^{s−1−r_R})^{r_L} when r_R is the larger count.

## 2. Band IV: finitely many points, density zero

**Theorem 2.1 (PROVED).** Let s = r_L + r_R − 1. Off a proper Zariski-closed set the instance is decided by computing the finite set Y and testing its rational points with Lemma 0.1. The density of solvable instances is 0, with O(H^{−1/2} log H) of the box solvable.

*Proof.* Generically Y is a reduced set of d = C(r_L + r_R − 2, r_L − 1) points: this is the multidegree of s − 1 general (1, 1)-divisors, the coefficient of h_1^{r_L−1} h_2^{r_R−1} in (h_1 + h_2)^{r_L+r_R−2}. Moreover D = ∅, since s general (1, 1)-divisors on a space of dimension s − 1 do not meet. Decidability is clear.

For the density, consider 𝒴 = {(A, c, P) : P ∈ Y_{A,c}}. The group GL_{r_L} × GL_{r_R} acts transitively on P × P and compatibly on (A, c). The fibre of 𝒴 over a point P = ([u], [v]) is {(A, c) : rank[w_A(u, v), c] ≤ 1}. Since A ↦ w_A(u, v) is a linear surjection onto C^s, this fibre is a linear space times the irreducible variety of rank-≤1 pairs in C^s × C^s. So 𝒴 is irreducible of dimension N, and 𝒴 → A^N is dominant and generically finite of degree d ≥ 2.

The set of (A, c) ∈ Q^N whose fibre has a rational point is therefore a thin set (J.-P. Serre, *Topics in Galois Theory*, §3.1). A thin set contains O(H^{N−1/2} log H) integer points of the box (S. D. Cohen, Proc. London Math. Soc. 43 (1981); Serre, *Lectures on the Mordell–Weil Theorem*, §13.1). By Lemma 0.1, solvability requires a rational point of Y. ∎

## 3. Band III: curves

Let s = r_L + r_R − 2. Then Y is a smooth connected curve. Using h_1·Y = C(r_L+r_R−3, r_L−2) and h_2·Y = C(r_L+r_R−3, r_R−2),

  2g − 2 = (r_R − 3)·C(r_L+r_R−3, r_L−2) + (r_L − 3)·C(r_L+r_R−3, r_R−2),

and #D = (h_1 + h_2)·Y = C(r_L+r_R−2, r_L−1). Examples:
- min(r_L, r_R) = 2 gives g = 0. For r_L = 2: 2g − 2 = (r_R − 3) − (r_R − 1) = −2.
- (3, 3) gives g = 1, with 6 boundary points.
- (3, 4) gives g = 3.
- (r, r) gives 2g − 2 = (r − 3)·C(2r−2, r−1), so g = 11 for r = 4.
- Otherwise g ≥ 2.

**Theorem 3.1.** Off a proper Zariski-closed set, band III instances are decided by an algorithm. The status depends on the genus:
(a) g = 0: KNOWN in this repository. The instance is a BLIN_2 instance (if r_R = 2, transpose every A_q), and BLIN_2 is decidable on every instance (ManinThresholdCompanions/FewLeftUnknowns, Theorem A).
(b) g = 1 (r_L = r_R = 3, s = 4): PROVED from announced VojtaConjecture, statement vojtaExplicit. Alternatively it follows from the effectivity of S-integral points on genus-one curves, via Thue–Mahler equations (J. Coates, 1969–70), quoted and not rechecked.
(c) g ≥ 2: PROVED from announced EffectiveMordell, statement CurveHeights.Plane with PlaneGenus, announced December 2026, full proof not yet public.

*Proof.* (c) Y(Q) is finite and effectively computable. Choose two ratios x, y of (1, 1)-forms that generate the function field of Y. Then (x, y): Y ⇢ A² is birational onto an affine plane curve G = 0 over Q, irreducible over Q̄, whose function field has genus g ≥ 2. So G satisfies HasLargeHeight, by the equivalence PlaneGenus.

CurveHeights.Plane (with K = Q, d = 1, δ = deg G, H the log height of the coefficients) bounds the absolute log height of every rational affine point of G = 0 by (15δ)^{2·10^9}(1 + H) + (15δ)^{4·10^16}. Every point of Y(Q) outside a finite, computable exceptional set maps injectively to such a point. The exceptional set consists of the poles of x and y and the points where the map is not a local isomorphism; it is a finite subscheme found by Gröbner bases. So Y(Q) is found by enumerating rational points of bounded height on G and pulling back, together with the exceptional points. Then Lemma 0.1 decides the instance.

(b) By Lemma 0.1, solutions give S-integral points of the genus-one affine curve Y \ D, with D six reduced points. Apply vojtaExplicit to the smooth complete curve Y with K = 0 (canonical divisor of a genus-one curve), D (normal crossings: distinct points) and A = D (ample).

For S-integral points with respect to D, the truncated counting function outside S vanishes once S also contains the primes dividing the modulus N of the chosen Weil functions. The inequality then reads h_D(P) ≤ ε h_D(P) + (explicit error), so h_D(P) is bounded with ε = 1/2. Enumerate and test with Lemma 0.1. ∎

## 4. Band II: log general type and non-density

**Theorem 4.1 (PROVED from announced VojtaConjecture, statement vojtaBothDegrees).** Let ν ≤ s ≤ r_L + r_R − 3 and exclude s = r_L = r_R. For (A, c) off a proper Zariski-closed set there is a proper closed subvariety Z ⊊ Y such that all but finitely many integer solutions (u, v) have ([u], [v]) ∈ Z.

*Proof.* K_Y + D = O(s − r_L, s − r_R)|_Y.
- If s > r_L and s > r_R, this is ample.
- If s = r_R > r_L, it is the pullback of O(s − r_L) under the first projection Y → P^{r_L−1}. That projection is birational: for generic [u] the square matrix M(u) is invertible, and [v] = [M(u)^{−1}c] is the unique point over [u]. So the divisor is big. The case s = r_L > r_R is symmetric.

D is a smooth divisor (a general complete intersection), so it has normal crossings. Take A = O(1, 1)|_Y. By Kodaira's lemma, h_{K+D} ≥ c·h_A − C off a proper closed set, for some c > 0.

vojtaBothDegrees, over K = Q with r = 1, gives a proper closed Z_0 and a constant C' with h_K(P) + h_D(P) ≤ N^{(1)}_{D,S}(P) + ε h_A(P) + C' off Z_0. By Lemma 0.1 the truncated counting function vanishes on our points after enlarging S by the primes of the modulus. With ε < c, h_A(P) is bounded off Z = Z_0 ∪ (the Kodaira exceptional set). Northcott's theorem leaves finitely many P outside Z, and each P carries finitely many solutions. ∎

This is a qualitative statement. It does not decide band II. Points on Z must be handled recursively, and components of Z of dimension ≥ 2 that are not of log general type are not controlled.

**The excluded case s = r_L = r_R = r (log Calabi–Yau).** Here Y ≅ P^{r−1} birationally, and solvability asks for u ∈ Z^r with det M(u) dividing adj(M(u)) c. For r = 2 this is the Pell branch of BLIN_2 (decidable, with possibly exponentially large solutions). For r ≥ 3 it is OPEN; it contains the unimodular problem det M(u) = ±1 for a determinantal form of degree r in r variables.

## 5. The BLIN_r table (generic tier at fixed p, N)

Translate (r_L, r_R, s) = (r, N, p). For every r ≥ 2:

| p versus (r, N) | generic tier |
|---|---|
| p ≤ max(r, N) − 1 | Hasse for 100%; generically decidable; density Π σ_ℓ |
| max(r, N) ≤ p ≤ r + N − 3 | integer points not Zariski dense (except p = r = N); OPEN |
| p = r + N − 2 | generically decidable (genus 0 KNOWN; genus ≥ 1 from announced statements) |
| p = r + N − 1 | generically decidable; density 0 |
| p ≥ r + N | no complex solution for 100%; density O(1/H) |

So BLIN_r is generically decidable at every fixed (p, N) outside the band max(r, N) ≤ p ≤ r + N − 3, including for r ≥ 12, where it is undecidable when (p, N) are unrestricted. The band is nonempty only when min(r, N) ≥ 3.

## 6. Heuristic for the open band (CONJECTURE, not proved)

Count solutions with |u| ≈ U and |v| ≈ V. There are about U^{r_L}V^{r_R} candidates, and each must hit c, which has probability about (HUV)^{−s}. The total U^{r_L−s} V^{r_R−s} H^{−s} is summable over dyadic (U, V) exactly when s > ν.

Conjecture: in band II the solvable density is 0 for s > ν, while local solvability has positive density. So the integral Hasse principle fails for 100% of locally solvable instances there. This is why band II needs finiteness theorems rather than local tests.

## 7. Self-check and weakest steps

1. Theorem 3.1(b) and Theorem 4.1 use the Vojta statement with Weil functions normalised by a modulus N. For effectivity in 3.1(b) the modulus must be computable for explicit Weil functions on Y. This is standard (explicit Nullstellensatz) but not written out here, and it is the weakest step of the package.
2. Theorem 3.1(c): the passage from Y to a plane model is birational. Rational points outside the computable finite exceptional set correspond injectively, so finiteness and the height bound transfer.
3. Theorem 2.1: thinness needs 𝒴 irreducible. This follows from the transitive group action and the irreducibility of the fibre over one point.
4. Genericity of the defining span: as (A, c) varies, the span of {Σ μ_q A_q : μ ⊥ c} is a generic (s − 1)-dimensional subspace, because (A_q) is generic and c^⊥ is a hyperplane.
