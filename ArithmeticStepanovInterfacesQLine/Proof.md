# Proofs

Notation as in the companion package on the twist step: for a number field K, primes 𝔭 with norm N𝔭; for a finite
set S of primes, θ_S = Σ_{𝔭∈S} log N𝔭. A Euclidean lattice is a finite free Z-module V with a norm ‖·‖ on V ⊗ R;
h(V,R) := log #{v ∈ V : ‖v‖ ≤ R}.

## 1. The chain S1–S5 over Spec O_K

Bombieri's version of Stepanov over F_q (curve C of genus g, q a square, N = #C(F_q)):
S1 F = Σ f_i^{√q} g_i^q with f_i ∈ L(A), g_i ∈ L(B); injective in (f_i) when √q A < q.
S2 on C(F_q), g^q = g, so F agrees with G = Σ f_i^{√q} g_i ∈ L(√q A + B); if ℓ(A)ℓ(B) > ℓ(√q A + B), pick (f_i) ≠ 0 with G = 0.
S3 F = (Σ f_i g_i^{√q})^{√q} (additivity of the √q-th power map), so F vanishes to order ≥ √q at each point.
S4 deg F ≤ √q A + q B, so √q (N − 1) ≤ √q A + q B.
S5 optimise with ℓ(m) ≥ m + 1 − g: N ≤ q + (2g+1)√q + 1.

Over Spec O_K the "points" are primes, the multiplicity at 𝔭 is the 𝔭-adic valuation, and "dimension" is replaced
by the log-count h. We isolate the formal steps.

Lemma 1 (arithmetic linear algebra; PROVED). Let ρ: V → W be a Z-linear map of Euclidean lattices with operator norm
≤ e^{c}. If h(V,R) > h(W, e^{c}R), then ker ρ contains u ≠ 0 with ‖u‖ ≤ 2R.
Proof. ρ maps the ball of radius R in V into the ball of radius e^{c}R in W, a set of smaller cardinality; two distinct
v, v' have ρ(v) = ρ(v'); take u = v − v'. ∎
(The loss is the additive constant log 2 in the degree, against the exact linear algebra of S2.)

Lemma 2 (degree bound S4; PROVED). If a ∈ O_K is non-zero and v_𝔭(a) ≥ μ for every 𝔭 ∈ S, then
μ θ_S ≤ log |N_{K/Q}(a)| = Σ_σ log |σ(a)|.
Proof. ∏_{𝔭∈S} 𝔭^μ divides (a), so its norm divides |N(a)|, a non-zero integer. ∎

Definition (Stepanov datum of multiplicity μ for S). A Euclidean lattice map ρ: V → W with norm ≤ e^c, a Z-linear map
r: V → O_K, constants D and R, such that: (i) h(V,R) > h(W,e^cR); (ii) for every u ∈ ker ρ \ {0}: r(u) ≠ 0 and
v_𝔭(r(u)) ≥ μ for all 𝔭 ∈ S; (iii) Σ_σ log|σ(r(u))| ≤ D + n_K log ‖u‖ for u ∈ V.

Theorem 3 (PROVED). A Stepanov datum gives θ_S ≤ (D + n_K log(2R)) / μ.
Proof. Lemma 1 gives u, (ii) and Lemma 2 give μθ_S ≤ Σ_σ log|σ r(u)|, and (iii) bounds this. ∎

Corollary 4 (calibration; PROVED from the companion package). Fix L/Q Galois with group G and α ∈ (0,1/2]. Suppose
that for every class C and every large x there is a Stepanov datum for S = S(x;C) (unramified primes p ≤ x with
Frob_p ∈ C, over K = Q) of multiplicity μ ≥ x^α with D + log(2R) ≤ μ((|C|/|G|) x + B x^{1−α} log^k x). Then
θ(x;C) ≤ (|C|/|G|)x + B x^{1−α} log^k x, hence (prime powers add O(x^{1/2})) ψ(x;C) ≤ (|C|/|G|)x + O(x^{1−α} log^k x),
and by the companion Theorem A, ζ_L(s) ≠ 0 and all Artin L(s,χ) of L/Q are holomorphic on Re s > 1 − α. With
α = 1/2 for all L this is ERH. Any α > 0 for L = Q would be a zero-free half-plane for ζ, which is unknown. ∎

Remark (the datum is empty without structure). Take V = Z, W = 0, r(1) = N = ∏_{p∈S} p^μ, R = 1, D = μθ_S: a datum with
D exactly μθ_S. So Theorem 3 has no slack and Corollary 4 has content only if D is computed from intrinsic degrees
(in Stepanov, D = √q A + q B from the bidegree) without prior knowledge of S. Lemmas 5–7 say what this forces.

## 2. On Spec O_K alone the method is Chebyshev's

Lemma 5 (PROVED). Let I = ∏_{𝔭∈S} 𝔭^μ. Then min { log|N(a)| : 0 ≠ a ∈ I } lies in [μθ_S, μθ_S + log √|d_K|].
Proof. Lower bound: Lemma 2. Upper bound: Minkowski's theorem gives 0 ≠ a ∈ I with
|N(a)| ≤ (4/π)^{r_2} (n!/n^n) √|d_K| N(I) ≤ √|d_K| N(I). ∎
So auxiliary ELEMENTS of O_K (the "functions on the curve") reach exactly the true value of θ_S and no inequality can be
extracted without knowing S: the saving must come from constructing auxiliary objects on a product, where the
vanishing conditions are cheaper than μ·#S (S2). Over F_q the same is true: the least degree of a function with a
μ-fold zero at every rational point is μN + O(g). Chebyshev's binomial-coefficient method is the case "auxiliary
integer with zeros at primes, degree = archimedean size" and has the known limitations (integer Chebyshev /
Gelfond–Schnirelman–Nair barrier: the integer transfinite diameter of [0,1] exceeds 1/e, so that method cannot reach
the prime number theorem).

Lemma 6 (rank growth; PROVED). For a Euclidean lattice V of rank r, h(V,R) = r log R + O_V(1) as R → ∞.
Proof. Lattice-point counting in a ball of radius R: #{v: ‖v‖ ≤ R} = vol(B_1) R^r / covol(V) + O(R^{r−1}). ∎
Consequence. S2 needs h(V_{A,B}) to exceed h(W) where W has "degree" ≍ √x A + B, and S1 needs h(V_{A,B}) ≍ h(A)·h(B)
(the count of pairs (f_i) indexed by a basis of L(B)). If the lattices V_{A,B} have rank bounded independently of
(A,B), then by Lemma 6 h(V_{A,B}) grows linearly in log R, i.e. additively in the degrees, never multiplicatively. So
the auxiliary space must have rank growing with one of the degrees: one factor of the "square" must be geometric (a
polynomial degree), the other arithmetic (archimedean size). Example: Z[T]_{deg < A} with coefficients of size ≤ e^B
has h ≍ A·B. The square must look like the arithmetic surface A^1_{O_K} (a q-line), not like Spec(O_K ⊗ O_K), which is
of relative dimension 0 over Spec Z.

Lemma 7 (multiplicity cannot come from power maps in characteristic 0; PROVED/KNOWN).
(a) In a ring R with Z ⊂ R (characteristic 0), the map a ↦ a^m is additive only for m = 1: (1+1)^m = 2 forces 2^m = 2.
(b) (Dwork/Witt congruence, KNOWN.) If a ≡ b mod p^j (j ≥ 1) then a^p ≡ b^p mod p^{j+1}; so a ≡ b mod p implies
a^{p^k} ≡ b^{p^k} mod p^{k+1}, and this is sharp in general (a = 1 + p, b = 1, p odd: (1+p)^{p^k} ≡ 1 + p^{k+1} mod p^{k+2}).
Consequence. In S3, F = Σ f_i^{√q} g_i^q is a √q-th power by additivity, and a √q-th power vanishing at P vanishes to
order √q. In characteristic 0 a sum of e-th powers is not an e-th power, and the best congruence substitute (b)
(Frobenius lifts, δ-rings, Adams operations, Witt vectors) gives extra valuation v_p(e) + 1 ≈ log_p e from an exponent
e. By Corollary 4 a multiplicity that is logarithmic in x gives nothing; a power x^α is needed. So the multiplicity
mechanism must be a derivation-type mechanism (Stepanov's original form: vanishing of derivatives up to order μ),
with a derivation that annihilates the second-factor pullbacks, the counterpart of d(g^q) = 0. This is interface
(I3*) in the README. Buium's p-derivations do not annihilate Frobenius images (δ(φ(a)) = φ(δ(a))), so they do not
supply it as they stand.

## 3. The q-line model

Lemma 8 (PROVED; classical). For n ≥ 2, log Φ_n(1) = Λ(n). Consequently
ψ(x) = Σ_{2≤m≤x} log Φ_m(1) = Σ_{2≤m≤x} Σ_{1≤a≤m, (a,m)=1} log |2 sin(π a/m)|,
a sum of the Green function log|1 − q| over the cyclotomic points of order 2..x, i.e. over the Farey fractions of
order x in (0,1).
Proof. (q^n − 1)/(q − 1) = ∏_{1<m|n} Φ_m(q); at q = 1: n = ∏_{1<m|n} Φ_m(1), i.e. Σ_{m|n, m>1} log Φ_m(1) = log n =
Σ_{m|n} Λ(m). Möbius inversion (both functions vanish at 1) gives log Φ_n(1) = Λ(n). Φ_m(1) = ∏_{(a,m)=1} (1 − e^{2πia/m})
is a positive integer and |1 − e^{iφ}| = 2|sin(φ/2)|. ∎
Interpretation: on the q-line over Z, the "points of exact size n" are the primitive n-th roots of unity; their
intersection with the "diagonal" q = 1 has finite part log Φ_n(1) = Λ(n), and by the product formula this equals the
archimedean part. So "N_n ↔ Λ(n)" is realised exactly.

Kill 9 (PROVED/KILLED). Let ψ^n: q ↦ q^n (the Adams/Frobenius operations of the λ-ring Z[q], or the Habiro-ring
Frobenius) and Γ_n := (ψ^n)^{−1}(q = 1) = {q^n = 1}. The intersection numbers with the diagonal are
(Γ_n · Δ) = log |(q^n − 1)/(q − 1)|_{q=1} = log n, exactly, with no error term. If these were the Frobenius fixed-point
counts of a space Z_q-line, its zeta function Z would satisfy −Z'/Z(s) = Σ_n (log n) n^{−s} = −ζ'(s), so Z = exp(ζ(s) − 1)
up to a constant: no zeros, no oscillating term. A Stepanov bound for (Γ_n · Δ) is therefore empty, and the zeros of ζ
enter only through the passage from Γ_n to its primitive part Φ_n, i.e. through Möbius inversion Λ = μ ∗ log, which is
equivalent to bounding the Mertens function. So the naive q-line or Habiro Frobenius does not supply interface (I2):
the "Frobenius-twisted diagonal" must see the primitive parts (Galois-isolated orbits of roots of unity), not the full
preimages.

Proposition 10 (q-line Stepanov extremal problem; PROVED). Let D_x(q) = ∏_{2≤m≤x} Φ_m(q) and, for μ ≥ 1,
E(x,μ) := inf { (1/μ) log sup_{|q|=1} |P(q)| : P ∈ Z[q], D_x^μ | P, P(1) ≠ 0 }.
(a) ψ(x) ≤ E(x,μ) for all μ.
(b) E(x,μ) ≤ S(x) := log sup_{|q|=1} |D_x(q)|, and for |q| = 1, q not a root of unity of order ≤ x,
    log |D_x(q)| = Σ_{d ≤ x} M(x/d) log |1 − q^d| − log |1 − q|, M the Mertens function.
(c) Chebyshev is the case P = Gaussian binomial: [2n choose n]_q = ∏_m Φ_m^{⌊2n/m⌋ − 2⌊n/m⌋} has non-negative
    coefficients, so its sup on the circle is its value binom(2n,n) at q = 1, and (a)-type reasoning gives
    ψ(2n) − ψ(n) ≤ log binom(2n,n) ≤ 2n log 2.
Proof. (a) Write P = D_x^μ Q with Q ∈ Z[q] (Gauss: D_x is monic). P(1) = D_x(1)^μ Q(1) with Q(1) a non-zero integer, so
|P(1)| ≥ D_x(1)^μ = e^{μψ(x)} by Lemma 8, and |P(1)| ≤ sup_{|q|=1}|P|. (b) Take Q = 1 for the inequality. For the formula,
log|Φ_m(q)| = Σ_{d|m} μ(m/d) log|q^d − 1|, so Σ_{1≤m≤x} log|Φ_m(q)| = Σ_{d≤x} log|1 − q^d| Σ_{k ≤ x/d} μ(k) and the term m = 1
is log|1 − q|. (c) The factorisation is the standard one of q-binomials into cyclotomic polynomials; non-negativity of
the coefficients is classical; Φ_m divides with exponent 1 for n < m ≤ 2n, so Σ_{n<m≤2n} Λ(m) ≤ log binom(2n,n). ∎

Check of (b) at q → 1: log|1 − q^d| = log d + log|1 − q| + o(1), and Σ_{d≤x} M(x/d) = 1, so the right side tends to
Σ_{d≤x} M(x/d) log d = ψ(x), as it must.

Open 11 (stated precisely). Is lim_{μ→∞} E(x,μ) = ψ(x)?
- If S(x) = ψ(x) (sup of |D_x| on the circle attained at q = 1), then E(x,μ) = ψ(x) for every μ and the bound
  "E(x,μ) ≤ x + O(x^{1/2+ε})" is a restatement of RH, not a reduction.
- We expect S(x) − ψ(x) ≫ x: by (b), the d ∈ (x/2, x] part of log|D_x(q)| is Σ_{x/2<d≤x} log|1 − q^d| (M = 1 there),
  a Sudler-type product, and sup_q ∏_{d≤N} |1 − q^d| grows like e^{cN} with c ≈ 0.1986 (Erdős–Szekeres, Sudler, Wright).
  This is a heuristic, not a proof, because the other ranges of d can cancel it. If S(x) − ψ(x) ≫ x, the trivial
  choice Q = 1 fails and E(x,μ) − ψ(x) is a weighted integer-Chebyshev (weighted Fekete–Szegő) constant: the least
  (1/μ) log sup_{|q|=1} w^μ |Q| over Q ∈ Z[q] with Q(1) ≠ 0, for the weight w = |D_x|/D_x(1), which equals 1 at q = 1.
  If that constant stays ≥ c x for some c > 0, the route is capped exactly as the Gelfond–Schnirelman–Nair method is;
  if it is o(x^{1/2}), the route reduces RH to a weighted integer-capacity estimate on the circle. We could not decide
  which; we record it as OPEN.

## 4. What a candidate square must satisfy (interfaces, precisely)

Let 𝒮 be a candidate "square" with a ring of sections Γ = ⊕ Γ_{A,B} (Euclidean lattices), two pullbacks pr_1^*, pr_2^*
from sections on Spec O_K, a diagonal restriction r: Γ → O_K (or to Arakelov sections), and for each size x a twisted
pullback Φ_x^* on the second factor. The Stepanov chain of §1 goes through, with Corollary 4, if:

(RR*) h(Γ_{A,B}) ≥ (h(A) − g_K)(h(B) − g_K) − O(1), with h(A) the log-count of the Arakelov space of degree A on
      Spec O_K and g_K = log √|d_K| + O(1) (van der Geer–Schoof normalisation), uniformly in x.
(S1*) injectivity of (f_i) ↦ Σ pr_1^*(f_i)^{[μ]} · Φ_x^* pr_2^*(g_i) when μA < x, where ^{[μ]} is whatever replaces the
      √x-th power (it cannot be a power map, Lemma 7).
(S2*) for f, g on Spec O_K and every prime 𝔭 of norm ≤ x in the class C: r(Φ_x^* pr_2^* g) ≡ g mod 𝔭 at that point,
      i.e. the twisted diagonal agrees with the diagonal at exactly the primes being counted, and the "agreement space"
      has log-count ≤ μA + B − g_K + O(1). By Kill 9 this cannot be the naive q-line Frobenius.
(S3*) a derivation ∂ on Γ with ∂ ∘ pr_2^* = 0 (and ∂ ∘ Φ_x^* pr_2^* = 0) such that vanishing of r(∂^j F) at 𝔭 for j < μ
      implies v_𝔭(r(F)) ≥ μ, with μ ≥ x^{1/2}.
(S4*) Σ_σ log|σ(r(F))| ≤ μA + xB + O(log ‖F‖) for F ∈ Γ_{A,B} after twisting: the archimedean degree bound; this is
      where an archimedean log-derivative estimate is needed (Lemma 8: the whole diagonal intersection is archimedean).
With (RR*)–(S4*) for all Galois L/Q and all classes, S5 gives ψ(x;C) ≤ (|C|/|G|)x + O((g_L + 1) x^{1/2}) and the companion
package gives ERH. None of (RR*)–(S4*) is known for any object; (S2*) and (S3*) are the new ones, and Lemmas 6, 7 and
Kill 9 rule out the most natural suppliers.
