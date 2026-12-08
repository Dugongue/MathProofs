# Proofs

Announced statements are cited as "announced by L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proof not yet public", with the file and the name.

## 1. Constant ambiguity and SPP

A language L is in UP_{≤c} if there are a polynomial q and a polynomial-time predicate R(x, y) such that x ∈ L ⟺ ∃ y ∈ {0,1}^{q(|x|)} R(x, y), and #{y : R(x, y)} ≤ c for every x. GapP is the closure of #P under subtraction. L ∈ SPP if some g ∈ GapP has g(x) = 1 for x ∈ L and g(x) = 0 otherwise (Fenner–Fortnow–Kurtz).

**Lemma 1.1.** UP_{≤c} ⊆ SPP.

*Proof.* Let f(x) = #{y : R(x, y)}. For 1 ≤ j ≤ c the function C(f(x), j) is in #P: a machine guesses y^{(1)} < … < y^{(j)} (lexicographic order) and accepts iff R(x, y^{(i)}) holds for all i. Put g = Σ_{j=1}^{c} (−1)^{j+1} C(f, j) ∈ GapP. Since 0 ≤ f ≤ c, the binomial sum Σ_{j=0}^{c} (−1)^j C(f, j) equals Σ_{j=0}^{f} (−1)^j C(f, j), which is 1 if f = 0 and 0 if f ≥ 1. So g = 1 − that sum = [f ≥ 1] = 1_L(x). ∎

**Lemma 1.2.** If L ∈ UP_{≤c} is NP-hard under polynomial-time many-one reductions, then NP ⊆ UP_{≤c} ⊆ SPP. The same holds for a promise problem in PromiseUP_{≤c}, provided the reduction maps yes-instances to yes-instances and no-instances to no-instances (so its outputs satisfy the promise).

*Proof.* Compose: for A ∈ NP with A ≤_m L via r, the predicate R(r(x), y) witnesses A ∈ UP_{≤c}. For promise problems, r(x) always lies in the promise set, so the count bound holds on all inputs. Then apply Lemma 1.1. ∎

Consequences of NP ⊆ SPP (all KNOWN, Fenner–Fortnow–Kurtz 1994): SPP ⊆ ⊕P ∩ C_=P ∩ Mod_kP, and SPP is low for PP, so PP^NP ⊆ PP^SPP = PP. Relative to an oracle, NP ⊄ ⊕P, and hence NP ⊄ SPP. Indeed, a ⊕P^A computation is the parity of exponentially many paths, each reading polynomially many oracle bits. It is therefore a GF(2)-polynomial of degree poly(n) in the 2^n oracle bits, while OR of 2^n bits has GF(2)-degree 2^n; diagonalise. So NP ⊆ SPP is a genuine collapse, not provable by relativising methods.

## 2. The announced uniform count, read exactly

UniformBombieriLang.lean, `UniformPoints.PointBounds.Count`, asserts the following. Let k be algebraically closed of characteristic 0, and σ, N ∈ N with N ≤ σ. Let t ⊂ k be algebraically independent, and K ⊆ k an intermediate field of degree ≤ σ over Q(t). Let X ⊆ k^N be cut out by polynomials over k of total degree ≤ σ. Suppose that for every field L ⊇ k and every ξ ∈ L^N satisfying all polynomial relations of X, the field k(ξ) is `GeneralType` over k. Then #(X ∩ K^N) ≤ ack(23, σ + 1).

We use it with t = ∅, so K is a number field of degree ≤ σ, and k = Q̄.

*The hypothesis.* For a point ξ of X with values in an extension field L, k(ξ) is the function field of the Zariski closure of ξ in X, an irreducible closed subvariety; every irreducible closed subvariety arises this way (take ξ its generic point). For a closed point, k(ξ) = k. Then `GeneralType k k` holds with n = 0: the empty family is a transcendence basis, the 0 × 0 matrix is the identity, m = 1, g = 1, and `Regular` quantifies over discrete valuation rings of k containing k, of which there are none. So the hypothesis says: every positive-dimensional irreducible closed subvariety of X is of general type, i.e. X is hereditarily of general type. (Here we read `GeneralType` as general type; see the README, weakest step.)

For curves: X is hereditarily of general type iff every geometric component has geometric genus ≥ 2.

`UniformPoints.PointBounds.Lang` asserts, under the same Uniformly-quantifiers and with no hypothesis on X: X ∩ K^N is covered by at most B = ack(23, σ+1) irreducible closed subsets Z, each cut out in degree ≤ B, none of which `Dominates` a nontrivial general-type field. That is, none admits a dominant rational map to a positive-dimensional variety of general type.

## 3. Fixed families (Result 2)

Let F ∈ Z[x, w_1..w_k], σ = max(k, deg F, 1), B = ack(23, σ+1). Let E be a finite set such that V_x is hereditarily of general type for x ∉ E. (This includes the requirement F(x, ·) ≢ 0. The x with F(x, ·) ≡ 0 are the common roots of the coefficient polynomials, hence finitely many unless F ≡ 0.)

For x ∉ E, V_x is cut out by the single polynomial F(x, ·) of degree ≤ σ over Z ⊂ Q̄ in k ≤ σ variables. With K = Q, §2 gives #V_x(Q) ≤ B. Verifier: on input x, if x ∈ E, accept exactly the witness y = 0 when x ∈ L_{F,p} (a hard-coded table of |E| bits). Otherwise accept y = w iff |w_i| < 2^{p(ℓ(x))} and F(x, w) = 0. Each w is encoded in a unique way, and accepted witnesses are distinct points of V_x(Q) ∩ Z^k. So there are at most max(B, 1) of them. This verifier runs in polynomial time and decides L_{F,p}. ∎

No height bound is used: the D-language carries its own witness bound p. Effectivity of B is irrelevant to membership in UP_{≤B}.

## 4. Curves with the curve in the input (Result 3)

Fix δ, d ≥ 1 and σ = max(δ, d, 2). Instance: f ∈ Z[t] monic irreducible of degree ≤ d, K = Q[t]/(f), and G ∈ K[u, v] of total degree ≤ δ, with coefficients in the power basis. Promise: every geometric component of {G = 0} has geometric genus ≥ 2.

*NP verifier.* By the announced `AllDegrees.Mordell` (EffectiveMordellSharp.lean), every K-point (u, v) has h(u), h(v) ≤ δ^{2^{420}}(H + log|D_K|/d + (1 + log d)^{2^{55}}). Here H is at most the input length, and log|D_K| is polynomial in it. Hence the points have power-basis encodings of polynomial length (Lemma 2 of RationalPointsOnHigherGenusCurvesInNP). The verifier accepts an encoding (u, v) of polynomial length iff G(u, v) = 0, and arithmetic in K is polynomial time. No reducibility lemma is needed under our promise, which is stronger than the one in that package.

*Count.* Embed K ⊂ Q̄. Then X = {G = 0} ⊂ Q̄² is cut out in degree ≤ σ, N = 2 ≤ σ, and [K:Q] ≤ σ. By the promise, X is hereditarily of general type, so #X(K) ≤ ack(23, σ+1) by §2. Distinct accepted encodings are distinct K-points. Hence RAT_{δ,d} ∈ PromiseUP_{≤ack(23,σ+1)}.

*Integral version.* Over O_K, or O_{K,S} with S given by an integer N whose prime divisors define S: integral points are K-points, so the count is the same. NP membership comes from the announced `AllDegrees.Siegel` (genus ≥ 2 components are hyperbolic: 2g + n > 2), as in IntegralPointsThueMahlerAndTwoUnknownComplexity, Result 1. ∎

## 5. Thue and Thue–Mahler (Result 4)

*Thue.* Fix r ≥ 4. Instance: a binary form F ∈ Z[u, v] of degree r with disc F ≠ 0, and m ∈ Z \ {0}. The affine curve C: F(u, v) = m is smooth. If F_u = F_v = 0, Euler's identity r·F = uF_u + vF_v gives F = 0 ≠ m. Its closure F(u, v) = m z^r in P² is smooth at infinity. At z = 0 the gradient is (F_u, F_v, 0) (the z-derivative −r m z^{r−1} vanishes for r ≥ 2), and F_u = F_v = 0 at a root of F means a repeated root, excluded by disc F ≠ 0. So C is the affine part of a smooth plane curve of degree r. It has genus (r−1)(r−2)/2 ≥ 3 and is geometrically irreducible (smooth plane curves are irreducible). By §2 with σ = r, #C(Q) ≤ ack(23, r+1). NP membership: IntegralPointsThueMahlerAndTwoUnknownComplexity, Result 2 (announced `AllDegrees.Siegel`).

*Thue–Mahler.* Fix r ≥ 4 and s. Instance: F as above, m ≠ 0, primes p_1, …, p_s (primality checkable in polynomial time). Solutions: (u, v, z_1, …, z_s) with gcd(u, v) = 1, z_i ≥ 0, F(u, v) = m ∏ p_i^{z_i}. Write z_i = r q_i + e_i with 0 ≤ e_i < r and put Z = ∏ p_i^{q_i}. Then (U, V) = (u/Z, v/Z) is a rational point on C_e: F(U, V) = m_e with m_e = m ∏ p_i^{e_i} ≠ 0, a curve of the previous type. The map from solutions with residue vector e to C_e(Q) is at most two-to-one. If (u', v', Z') = λ(u, v, Z) with (u, v), (u', v') primitive integer pairs, then λ = ±1, so Z' = ±Z, and Z' = Z since both are positive. This forces q' = q by unique factorisation, hence z' = z, and (u', v') = ±(u, v). There are r^s residue vectors, so the number of solutions is at most 2r^s·ack(23, r+1). NP membership: the same package, Result 3. ∎

## 6. Barrier (Result 5)

Results 2–4 place each problem in (Promise)UP_{≤c}. Apply Lemma 1.2. ∎

## 7. Witness localisation for D-universal polynomials (Result 6)

Let (F, p) represent an NP-complete language L. If V_x were hereditarily of general type for all but finitely many x, Result 2 would give L ∈ UP_{≤B}, hence NP ⊆ SPP. So, unless NP ⊆ SPP, the set of x for which V_x contains a positive-dimensional subvariety not of general type is infinite.

For the second part, apply `Lang` to X = V_x (σ as in §3, K = Q). V_x(Q) is covered by at most B irreducible closed subsets Z, each of degree ≤ B, none dominating a positive-dimensional variety of general type. Zero-dimensional Z are single points, at most B of them. So all witnesses of x except at most B lie on positive-dimensional subvarieties of this weakly special type. This holds for every x, with B depending only on (k, deg F).

*Consistency with NP = D.* In the construction of ShortProofNPEqualsD the witnesses of an input x run over Pell pairs on the conics s² − Cst + t² = 1. These are genus-0 curves with two conjugate places at infinity, and they are not of general type. Their number of witnesses grows with x, because the row assignment can be permuted. This is consistent with Result 6, and Result 6 says it could not be otherwise unless NP ⊆ SPP.

## 8. Sharpness (Result 7)

*Genus 0.* Manders–Adleman: {(α, β, γ) : ∃ y₁, y₂ ∈ N, αy₁² + βy₂ = γ} is NP-complete. Its fibres are parabolas, and the number of witnesses (the number of y₁ ≤ √(γ/α) in prescribed residue classes) is unbounded.

*Genus 1.* E: y² = u³ + 2 has positive rank, so E(Q) is infinite. Given any n points P_j = (a_j/e_j², b_j/e_j³), let t = lcm(e_j). The points (t² a_j/e_j², t³ b_j/e_j³) are integral on y² = u³ + 2t⁶. So integral points on Mordell curves are unbounded in number, as are integral points on genus-1 curves of degree 3 in the input. A uniform count therefore fails in genus ≤ 1, and the barrier argument has no input there. Every curve in Results 3–4 has genus ≥ 2. ∎

## 9. Unconditional comparison (Result 8, sketch)

Dimitrov–Gao–Habegger (with Kühne's equidistribution for the full uniformity) give #C(Q) ≤ c(g)^{1 + rk J(Q)}. A 2-descent bounds rk J(Q) ≤ c'(g)(1 + ω(2Δ)), with Δ the discriminant of a model. Δ is polynomial in the coefficients, so log|Δ| = O_δ(ℓ), and ω(n) ≤ (1 + o(1)) log n / log log n. Hence the count is at most 2^{O_δ(ℓ / log ℓ)}. Subexponential ambiguity gives no class collapse that we know of. Unconditional NP membership of RAT_{δ,1} is also unknown (it rests on the announced height bound).

## Self-check (adversarial)

- *Quantifiers in `Count`.* B depends on σ only; K must have degree ≤ σ over Q. In Result 3 we take σ ≥ d. Correct.
- *Promise problems.* NP-hardness of a promise problem is meant with reductions whose outputs satisfy the promise. That is the standard meaning, and Lemma 1.2 uses exactly this.
- *Fixed families.* The finite exceptional set E is handled by a table; the number of witnesses there is 0 or 1.
- *Weakest step.* The reading of `GeneralType` (README). A second, smaller point: Result 4 needs C_e geometrically irreducible, which holds because C_e is smooth and plane.
