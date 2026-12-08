# Proofs

Throughout, h is the absolute logarithmic Weil height on Q̄. For x ∈ K, H_K(x) = e^(d·h(x)) with d = [K : Q]. The announced inputs are used exactly as stated in the Lean files.

- **(AM)** `Arithmetic.IntegralPoints.AllDegrees.Mordell` (EffectiveMordellSharp.lean). For every δ, every number field K, every embedding i : K → Q̄, and every G ∈ K[x, y] such that: total degree ≤ δ; `HasLargeHeight (map i G)` (G is irreducible over Q̄ and its curve has geometric genus ≥ 2); and every coefficient has absolute log height ≤ H. Then every zero P ∈ K² of G satisfies, for j = 1, 2,
  h(P_j) ≤ δ^(2^420) · (H + log|D_K|/d + (1 + log d)^(2^55)).
- **(PL)** `Arithmetic.CurveHeights.Plane` (EffectiveMordell.lean). Same hypotheses with [K:Q] = d. The conclusion is
  h(P_j) ≤ (15δd)^(2·10^9·d) (1 + H + log|D_K|) + (15δd)^(4·10^16·d).
- **(UC)** UniformMordellCountSharp.lean, `Count`. A smooth projective curve C/F of genus g ≥ 2 has #C(F) ≤ ack(18, g + [F:Q] + 5).

Both (AM) and (PL) bound every K-zero of the affine plane model, singular ones included.

## 1. Size of the input parameters

Let f ∈ Z[t] be monic irreducible of degree d, with coefficients of absolute value ≤ e^(L_f). Let θ be a root and K = Q(θ). Then:

- log M(f) ≤ L_f + log(d + 1), and h(θ) = log M(f)/d.
- log|D_K| ≤ log|disc f| ≤ (2d − 1)(L_f + log(d + 1)) by Hadamard. Hence log|D_K|/d = O(L_f + log d) = O(n).
- An element c = Σ c_i θ^i with rational c_i of bit length ≤ n has h(c) ≤ Σ_i h(c_i) + (d − 1)h(θ) + log d = O(n·d) ≤ O(n²). (A crude bound suffices.)

So in (AM), H = O(n²), δ ≤ n and d ≤ n. Since (1 + log d)^(2^55) ≤ C₀·d for an absolute (astronomical) constant C₀, the bound is

    B(n) := δ^(2^420)(H + log|D_K|/d + (1 + log d)^(2^55)) ≤ C₁ · n^(2^420 + 2).          (1.1)

In (PL), for fixed d, the bound is O_d(n^(4·10^16·d)), dominated by the additive term.

## 2. Lemma 2 (encoding size of a point of bounded height)

**Lemma 2.** Let x ∈ K with h(x) ≤ B. Then x = (1/(m·disc f)) Σ_{i<d} a_i θ^i with integers m ≥ 1 and a_i satisfying
log m ≤ dB and log|a_i| ≤ log d! + dB + log m + log|disc f| + (d − 1) log M(f).
In particular x has a binary encoding of length O(d·(dB + d(L_f + log d))). Conversely, every x ∈ K is so encoded.

*Proof.* Let 𝔟 = {a ∈ O_K : a x ∈ O_K} be the denominator ideal. Then N𝔟 = ∏_{v finite} max(1, |x|_v)^(d_v) ≤ H_K(x) ≤ e^(dB). Let m be the positive generator of 𝔟 ∩ Z. Then m divides N𝔟, since N𝔟 ∈ 𝔟, so m ≤ e^(dB) and mx ∈ O_K. Because disc(f)·O_K ⊆ Z[θ], y := m·disc(f)·x = Σ a_i θ^i with a_i ∈ Z. Solve the Vandermonde system V a = (σ_j(y))_j by Cramer's rule. |det V| = |disc f|^(1/2) ≥ 1. Each numerator determinant is at most d!·max_j|σ_j(y)|·∏_j max(1, |θ_j|)^(d−1) ≤ d!·max_j|σ_j(y)|·M(f)^(d−1). Finally log|σ_j(x)| ≤ d·h(x) ≤ dB, and |σ_j(y)| ≤ m|disc f|·|σ_j(x)|. ∎

## 3. Lemma 3 (short witnesses for possibly reducible G)

**Lemma 3.** Let G ∈ K[x, y] be nonzero of total degree ≤ δ with coefficient heights ≤ H. Assume every absolutely irreducible component of {G = 0} defined over K has geometric genus ≥ 2. Then every P ∈ K² with G(P) = 0 satisfies h(P_j) ≤ poly-bound(δ, d, H, log|D_K|) as in (1.1), with the exponent 2^420 + O(1).

*Proof.* Let C be an absolutely irreducible component through P.

(a) C is defined over K. Then C = {G₁ = 0} for an irreducible factor G₁ ∈ K[x, y] of G that stays irreducible over Q̄. Normalise one coefficient of G₁ to 1. By Gelfond's inequality (product of factors over a number field), the projective height of G₁ is at most h_proj(G) + O(δ). Each coefficient of the normalised G₁ is a ratio of two coordinates of that vector, so its affine height is at most h_proj(G₁) ≤ δ²·H + O(δ). By hypothesis `HasLargeHeight (map i G₁)` holds. Apply (AM) to G₁ with H replaced by δ²H + O(δ). The bound stays polynomial, with the δ-exponent raised by at most 2.

(b) C is not defined over K. Some σ ∈ Gal(Q̄/K) has C^σ ≠ C, and P = P^σ lies on C ∩ C^σ, a finite set. C and C^σ are components of G = 0 defined over a field of degree ≤ δ·d. The points of C ∩ C^σ are cut out by two coprime polynomials of degree ≤ δ and polynomially bounded height. Arithmetic Bézout (Philippon), or the elementary resultant estimate after a generic linear change of coordinates with small integer coefficients, bounds their heights by O(δ²(H + δ log δ)). This bound is quoted, not re-derived. ∎

## 4. Result 1 (RAT≥2 ∈ NP) and Result 2

The verifier receives (x, y) encoded as in Lemma 2. It computes G(x, y) in Z[θ]-arithmetic with denominators and checks that it equals 0 modulo f, in time polynomial in the encoding length. By Lemma 3, if a K-zero exists then one exists with h(P_j) ≤ C·n^(2^420 + 2+O(1)). By Lemma 2 its encoding has length O(n²·B) = O(n^(2^420+O(1))). Completeness and soundness are immediate. The promise is used only in Lemma 3.

Result 2 is the same argument with (PL) in place of (AM). For fixed d the bound is O_d(n^(4·10^16·d)).

Remark (deciding the promise). Under the stronger promise "G absolutely irreducible of genus ≥ 2", no factoring is needed. Absolute irreducibility is decidable in polynomial time (Kaltofen). The geometric genus of a plane curve is computable (Noether's formula via Puiseux expansions or the adjoint ideal). We did not verify a polynomial-time bound for the genus computation, so the language version (genus checked rather than promised) is only claimed to be in NP^(GENUS).

## 5. Result 3 (EXPTIME; class E for fixed δ, d)

Enumerate all encodings allowed by Lemma 2 with B from (1.1). For each candidate x, test whether G(x, Y) ≡ 0. That happens only if the vertical line x = x₀ is a K-component of genus 0, which the promise excludes. Otherwise factor G(x, Y) ∈ K[Y] (polynomial time; A. K. Lenstra, Landau) and keep its K-roots y. The number of candidates is 2^(O(encoding length)) = 2^(O(n^(2^420+O(1)))).

For fixed (δ, d), use (PL): B = O_{δ,d}(1 + H + log|D_K|) = O(n). The encoding length is O_{δ,d}(n), so the time is 2^(O(n)).

## 6. Result 4 (FP^NP listing)

The following problem is in NP: given (f, G), a finite list L of K-points and a bit-prefix π, does some K-zero outside L have an encoding (in the canonical length-bounded form of Lemma 2) that begins with π? Prefix search finds a new point, or certifies that there is none, with O(encoding length) queries. Repeat until the answer is "none". Total queries: O(n^(O(1)))·(#C(K) + 1).

Points of the affine model map to points of the smooth model C̃, injectively off the at most (δ−1)(δ−2)/2 singular points, and each singular point has at most δ branches. So #(affine K-zeros) ≤ #C̃(K) + δ³. By (UC), #C̃(K) ≤ ack(18, g + d + 5). This is a constant once g and d are fixed, so the listing problem is in FP^NP for fixed (g, d).

Remark. (UC) is uniform in the height but not primitive recursive in g. The height-dependent count from Lemma 2 is ≤ e^(O(d²B)). For fixed g the minimum of the two is the better bound.

## 7. Result 5 (the shape of the bound is optimal)

Let B*(δ, d, H, D) be the least valid bound: the supremum of h(P_j) over all (K, G, P) with those parameters.

**(i) Linear in δ·H.** Take a ≥ 2 and k ≥ 3, and set

    G_{a,k}(x, y) = (y − x^k)² − (x^5 − a^5 + 1) ∈ Z[x, y].

The substitution z = y − x^k is a birational automorphism of the plane. It carries G_{a,k} = 0 to z² = x^5 − (a^5 − 1). The polynomial x^5 − c is squarefree for c ≠ 0, so the curve is absolutely irreducible of geometric genus 2. The coefficients are ±1, ±2, a^5 − 1, so H = log(a^5 − 1) < 5 log a, and δ = 2k. The point (a, a^k + 1) lies on the curve and has h = log(a^k + 1) > k log a = (δ/2)·log a > δ·H/10. So B*(δ, 1, H, 1) > δ·H/10 along this family (d = 1, K = Q). The δ-exponent in any bound of the form δ^e·H is therefore at least 1.

**(ii) Linear in log|D_K|.** Fix d ≥ 2 and a squarefree f ∈ Z[x] of degree d + 3 ≥ 5, so that the curve C : y^d = f(x) has geometric genus ≥ 2. Let p range over the primes dividing d, and suppose also that f(x₀) ∉ −4Q^4 when 4 | d. For each such p, the curves w^p = c·f(x) have genus ≥ 2. By Faltings, only finitely many x₀ ∈ Q make f(x₀) a p-th power in Q, or lie in −4Q^4. So for all but finitely many x₀ ∈ Q the polynomial Y^d − f(x₀) is irreducible over Q (Capelli). Then P = (x₀, y₀), with y₀ a root, is a K-point of C for K = Q(y₀), where [K : Q] = d.

Infinitely many distinct fields K arise: otherwise one field would carry infinitely many points of C, contradicting Faltings. By Hermite, finitely many fields of degree d have bounded discriminant, so |D_K| is unbounded along this family while δ = d + 3 and H = h(f) stay fixed.

Now let g₀ be the primitive minimal polynomial of y₀ over Z. D_K divides disc g₀, because disc g₀ is the discriminant of the invariant order of the binary form, an order of K. Mahler's inequality gives |disc g₀| ≤ d^d·M(g₀)^(2d−2), and log M(g₀) = d·h(y₀). Hence

    h(y₀) ≥ (log|D_K| − d log d) / (2d(d − 1)).

So B*(d+3, d, h(f), D) ≥ (log D − d log d)/(2d(d−1)) for infinitely many D.

Upper bound for comparison: (AM) gives B* ≤ δ^(2^420)(H + log D/d + (1 + log d)^(2^55)). Both the H-dependence and the log D-dependence are linear, and this is best possible up to the factors depending on (δ, d).

## 8. Result 6

Any enumeration of all x ∈ K with h(x) ≤ B visits at least the rationals 1, …, ⌊e^B⌋. With B ≥ (log|D_K| − d log d)/(2d(d−1)) from 7(ii), that is at least (|D_K|/d^d)^(1/(2d(d−1))) candidates. This is exponential in the input length, because log|D_K| is part of it. Any polynomial-time algorithm for RAT≥2 would therefore have to avoid exhaustive search by height (descent, Chabauty-type or sieve information).

## 9. Result 7 (two-unknown table over Q)

- Genus 0. A conic ax² + by² = cz² has a solution of polynomial size when solvable (Holzer; Cassels), so solvability is in NP. Insolubility is certified by a prime p with a local obstruction (primality is in P), so it is in coNP. For degree ≥ 3 genus-0 plane curves we need a conic model computed with polynomial height (via adjoints). This is a sketch, not checked.
- Genus 1. By the earlier package TwoUnknownEquationsAndMordellWeilRanks, this stratum is ≡_T RANK(Q). No complexity bound, and not even decidability, is known.
- Genus ≥ 2. NP by Result 1.

Self-check (adversarial, once).
(a) Quantifiers: (AM) is uniform over all δ, K, i, G, H. Nothing in the bound depends on the point.
(b) Number field versus Q: Results 1–4 are over arbitrary K; the field is part of the input.
(c) Rational versus integral: everything here concerns K-rational points of the affine model.
(d) Is effectivity actually available? (AM) is an explicit closed formula, so B is computable from the input.
(e) The d-term: (1 + log d)^(2^55) ≤ C₀·d holds with C₀ = sup_d (1 + log d)^(2^55)/d < ∞. It is a constant, not a polynomial degree.
(f) In 7(i), the curve's coefficient heights are max_m h(coeff) as in the Lean statement: affine heights of integers, i.e. log|c|.
