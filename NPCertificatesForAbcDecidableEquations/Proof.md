# NP certificates for the equations the announced abc inequality decides: proofs

Status: written proof, not independently audited; conditional results depend on statements announced without proof.

Notation. h is the absolute logarithmic Weil height. For a number field M of degree d, rd(M) = |disc M|^{1/d} is the
root discriminant. For x ∈ M \ {0,1}, ρ(x) is the `logarithmicRadical` of the Lean files:
(1/d)·Σ log N𝔭, summed over the primes 𝔭 of M at which x or x − 1 has nonzero valuation. Input sizes are bit lengths.
Integers are written in binary. A polynomial of degree n with coefficients of absolute value ≤ H has size about
n·log H; degrees are counted in unary, as is usual for Smale's size s(f).

## 0. The announced inputs, exactly as used

(A_Q) `AbcInequalityRationals.lean`, `Statement`: for every n ≥ 0 and coprime positive integers a + b = c,
c ≤ K_n · rad(abc)^{1+1/(n+1)}, with K_n = tower(3, 12n+90) = 2^{2^{2^{12n+90}}}.

(A_d) `AbcInequalityFields.lean`, second conjunct (`SharpInequalityFixedDegree`), at n = 0: for every number field M of
degree d and x ∈ M \ {0,1},
h(x) ≤ 2(ρ(x) + log rd M) + C_d, with C_d = 2^{2^{4·((d+3)!)^{160}}}.

(A_all) `AbcInequalityFields.lean`, third conjunct (`InequalityFixedDegree`), at t = 0: for every number field M of
degree d and x ∈ M \ {0,1},
h(x) ≤ 2ρ(x) + C_0 · (log rd M + (1 + log d)^{E_0}), with C_0 = tower(2, 2^{17}) = 2^{2^{2^{17}}}, E_0 = 2^{2^{14}}.
`AbcInequalityRelative.lean` (`SlopeOneExplicit`, t = 0) gives the same shape with the smaller coefficient 2^{2^{14}} in
front of log rd M; either can be used below.

The point of (A_all) for complexity: the constant does not depend on the degree except through a power of log d, and
the field enters only through log rd M. Fields whose degree and ramified primes are polynomially bounded therefore
contribute polynomially bounded terms. (A_d) gives much smaller exponents when the degree is fixed, but its constant is
a double exponential in a factorial of d, so it is useless when d grows with the input.

Two classical facts are used throughout.

(R) Root discriminant (Hensel–Serre bound v_p(disc M) ≤ d − 1 + d·v_p(d)): log rd M ≤ log d + Σ_{p ramified in M} log p.

(H) Möbius transformations: for γ ∈ PGL_2(Q̄) with matrix entries of height h(γ) (as a point of P^3),
|h(γ(P)) − h(P)| ≤ h(γ) + log 2 for every P ∈ P^1(Q̄).

## 1. S-unit equations

**Lemma 1.1.** Let S be a finite set of primes of M and u ∈ M \ {0,1} with u and 1 − u S-units. Then
ρ(u) ≤ (1/d)·Σ_{𝔭 ∈ S} log N𝔭 ≤ Σ_{p ∈ S_Q} log p, where S_Q is the set of rational primes below S.

Proof. Every 𝔭 counted by ρ(u) lies in S. For a rational prime p, Σ_{𝔭 | p} log N𝔭 = Σ f_𝔭 log p ≤ d log p. ∎

**Theorem 1 (S-unit equations, polynomial height).** Conditional on (A_all): every solution of u + v = 1 in S-units
of M satisfies
h(u) ≤ 2 Σ_{p ∈ S_Q} log p + C_0 (log rd M + (1 + log d)^{E_0}).
Over Q, conditional on (A_Q) with n = 0: if a u + b v = c with u, v positive S-units of Z (all prime factors in S) and
a, b, c nonzero integers, then max(|au|, |bv|) ≤ |c| · K_0 · (|abc| ∏_{p∈S} p)^2.

Proof. The first statement is (A_all) plus Lemma 1.1. For the second, move terms so that A + B = C with A, B, C positive,
{A, B, C} = {|au|, |bv|, |c|}. Let g = gcd(A, B); g divides |c|. Then (A/g) + (B/g) = C/g is coprime and
rad((A/g)(B/g)(C/g)) ≤ |abc| ∏_{p∈S} p, so max(A, B, C) ≤ g · K_0 (|abc| ∏_{p∈S} p)^2 ≤ |c| K_0 (|abc| ∏ p)^2. ∎

Unconditionally the best bounds (Győry–Yu 2006; Matveev, Yu linear forms) are exponential in |S| and contain factors
polynomial in the primes of S (from p-adic linear forms), hence exponential in the input size.

## 2. Thue and Thue–Mahler equations

Input: a binary form F ∈ Z[X, Y] of degree n with coefficients of absolute value ≤ H having at least three pairwise
non-proportional linear factors over Q̄, an integer m ≠ 0, primes p_1, …, p_s. Unknowns: coprime x, y ∈ Z and
z_1, …, z_s ≥ 0 with F(x, y) = m p_1^{z_1} ⋯ p_s^{z_s}. (Primitive solutions only: non-primitive solutions can be
infinite when s ≥ 1.)

After a unimodular substitution with entries ≤ n (which changes heights by O(n log n) and keeps all statements) we may
assume a_0 = F(1, 0) ≠ 0, so F = a_0 ∏_j (X − α_j Y). Choose three distinct roots α_1, α_2, α_3 and put
β_k = a_0 α_k (algebraic integers) and L = Q(α_1, α_2, α_3), d = [L:Q] ≤ n^3.

**Theorem 2 (Thue–Mahler).** Conditional on (A_all), every primitive solution satisfies
log max(|x|, |y|) ≤ 2 (log|a_0| + log|Δ_3| + log|m| + Σ_i log p_i) + C_0 (log rd L + (1 + 3 log n)^{E_0}) + h_γ + log 2,
where Δ_3 = N_{L/Q}(∏_{k<l} (β_k − β_l)) ≠ 0 and h_γ = O(log((n+1)H)) is the height of the Möbius map below.
Moreover log rd L ≤ 3 log n + 3(2n log n + (2n − 1)(n + log H)) and log|Δ_3| ≤ 3n^3 log(4(n+1)H). Hence
log max(|x|,|y|) and every z_i are bounded by a polynomial in (n, log H, log|m|, Σ log p_i).

Proof. Siegel's identity (α_2 − α_3)(x − α_1 y) + (α_3 − α_1)(x − α_2 y) + (α_1 − α_2)(x − α_3 y) = 0 gives w + w' = 1 with
w = −(α_2 − α_3)(x − α_1 y)/((α_1 − α_2)(x − α_3 y)), w' = −(α_3 − α_1)(x − α_2 y)/((α_1 − α_2)(x − α_3 y)).
No x − α_k y vanishes (else F(x, y) = 0), so w ∉ {0, 1}.

Support. In O_L, ∏_{j} (a_0 x − β_j y) = a_0^{n−1} m ∏ p_i^{z_i} (product over all roots, taken in the splitting field
and descended; it suffices that each a_0 x − β_k y divides a_0^{n−1} m ∏ p_i^{z_i} in the ring of integers of the
splitting field). So a prime of L dividing a_0 x − β_k y lies over a prime dividing a_0 m p_1⋯p_s. The coefficients
α_k − α_l are, up to the factor a_0, divisors of Δ_3. Hence w and 1 − w are S-units for S = primes of L over primes
dividing a_0 Δ_3 m p_1 ⋯ p_s, and Lemma 1.1 gives ρ(w) ≤ log|a_0| + log|Δ_3| + log|m| + Σ log p_i.

Height. w = γ(x : y) for the Möbius map γ(t) = c (t − α_1)/(t − α_3), c = −(α_2 − α_3)/(α_1 − α_2). By (H),
log max(|x|, |y|) = h(x : y) ≤ h(w) + h_γ + log 2, and h_γ ≤ 4 max_k h(α_k) + 4 log 2 + h(c) = O(log((n+1)H)) since
h(α) ≤ log((n+1)H) for roots of F(X, 1).

Field. L is ramified only at primes dividing a_0 disc(f_k) for the minimal polynomials f_k of β_k; by Mignotte's bound
the f_k have coefficients ≤ 2^n (n+1) H |a_0|^{n}, and |disc f| ≤ n^{2n} (height)^{2n−2}. With (R) this gives the stated
bound on log rd L; the bound on Δ_3 is the trivial bound on a norm of a product of three differences.

Applying (A_all) to w and combining gives the inequality. Finally p_i^{z_i} ≤ |F(x, y)| ≤ (n+1) H max(|x|,|y|)^n. ∎

**Remark 2.1 (comparison).** Unconditionally (Baker 1968; Bugeaud–Győry 1996) log max(|x|,|y|) is bounded by
c(n) R (log R) (R + log(H|m|)) with R a regulator, which is exponential in log H; for Thue–Mahler there are further
factors polynomial in max p_i. For a FIXED form F these bounds are polynomial in |m|, so fixed-F Thue equations are
already in NP unconditionally; the announced abc is needed when F is part of the input or when primes are present.

## 3. Integral points on superelliptic and hyperelliptic curves (Darmon type)

Input: f ∈ Z[X] squarefree of degree n, coefficients ≤ H, leading coefficient a_0, and m ≥ 2 in unary, with
n ≥ 3 if m = 2 and n ≥ 2 if m ≥ 3. Unknowns: x, y ∈ Z with y^m = f(x). (Non-squarefree f is reduced to this case in the
standard way; it changes only which roots carry a congruence condition.)

Put β_j = a_0 α_j for the roots α_j, X = a_0 x, g(T) = a_0^{n−1} f(T/a_0) = ∏ (T − β_j) (monic, integral), so
g(X) = a_0^{n−1} y^m. Let Bad = primes dividing m a_0 disc(f).

**Lemma 3.1 (Darmon multiplicities descend).** Let N be the splitting field of f and 𝔓 a prime of N above p ∉ Bad.
Then at most one j has v_𝔓(X − β_j) > 0, and for that j, v_𝔓(X − β_j) ≡ 0 mod m. Consequently, for every
subfield L ∋ β_k and every prime P of L above p ∉ Bad, v_P(X − β_k) ≡ 0 mod m.

Proof. β_j − β_l divides disc(g) = a_0^{(n−1)(n−2)} disc(f), a 𝔓-unit, so two factors cannot share 𝔓. Then
v_𝔓(X − β_j) = v_𝔓(a_0^{n−1} y^m) ≡ 0 mod m. N is unramified at p (p ∤ a_0 disc f), so v_𝔓 = v_P on L. ∎

Let L = Q(β_1, β_2, β_3) (or Q(β_1, β_2) when m ≥ 3), L' = L(ζ_m), and M = L'(η_1, η_2, η_3) with η_k^m = X − β_k.
By Lemma 3.1 and Kummer theory M/L' is unramified outside Bad; L' is ramified only at Bad. So
[M:Q] ≤ n^3 m^4 and, by (R), log rd M ≤ log(n^3 m^4) + log m + log|a_0| + log|disc f|.
M depends on the solution; this is harmless because (A_all) is uniform over all number fields.

**Theorem 3 (superelliptic integral points).** Conditional on (A_all), every solution satisfies
log|a_0 x| ≤ log X_0 + [M:Q]·(2 Σ_{p ∈ Bad} log p + C_0 (log rd M + (1 + log [M:Q])^{E_0})) + (m+1) log m + log(4R),
where R = 1 + max_j |β_j| ≤ 2(n+1)H|a_0| and X_0 = (4R)^{2m}. In particular log|x| and log|y| are bounded by a polynomial
in (n, m, log H).

Proof. Assume |X| ≥ X_0 and fix an archimedean embedding σ of M (we write η_k for η_k^σ, β_k for β_k^σ).

Case m ≥ 3 (two roots). η_1^m − η_2^m = β_2 − β_1 = ∏_{r=0}^{m−1} (η_1 − ζ^r η_2). The m points ζ^r η_2 lie on a
circle of radius |η_2| ≥ (|X|/2)^{1/m}, spaced by 2|η_2| sin(π/m) ≥ (4/m)|η_2|. So at most one index r_1 has
|η_1 − ζ^{r_1} η_2| < (2/m)|η_2|, and the product formula for β_2 − β_1 forces
|η_1 − ζ^{r_1} η_2| ≤ 2R (m/2)^{m−1} (|X|/2)^{−(m−1)/m}. Pick any r_2, r_3 different from r_1 and each other. The identity
(ζ^{r_2} − ζ^{r_3})(η_1 − ζ^{r_1} η_2) + (ζ^{r_3} − ζ^{r_1})(η_1 − ζ^{r_2} η_2) + (ζ^{r_1} − ζ^{r_2})(η_1 − ζ^{r_3} η_2) = 0
(both coefficients vanish identically) gives w + w' = 1 with
w = −(ζ^{r_2} − ζ^{r_3})(η_1 − ζ^{r_1} η_2) / ((ζ^{r_1} − ζ^{r_2})(η_1 − ζ^{r_3} η_2)), and
|w|_σ ≤ R m^{m+1} 2^{2−m}/|X|.

Case m = 2 (three roots). Replacing η_2, η_3 by ±η_2, ±η_3 we may assume |η_1 − η_2|, |η_1 − η_3| are the small members
of the pairs {η_1 ∓ η_k}: since (η_1 − η_k)(η_1 + η_k) = β_k − β_1 and the larger factor is ≥ |η_1| ≥ (|X|/2)^{1/2}, the
smaller is ≤ 2R(|X|/2)^{−1/2}; then all η_k ± η_l with a plus sign are ≥ (|X|/2)^{1/2} in absolute value. The identity
(η_1 − η_2) + (η_2 + η_3) = (η_1 + η_3) gives w = (η_1 − η_2)/(η_1 + η_3), 1 − w = (η_2 + η_3)/(η_1 + η_3), and
|w|_σ ≤ 4R/|X|.

S-units. Each η_k − ζ^r η_l (resp. η_k ± η_l) divides β_l − β_k in O_M, and ζ^a − ζ^b divides m. So w, 1 − w are
S-units for S = primes of M above Bad, and ρ(w) ≤ Σ_{p ∈ Bad} log p by Lemma 1.1.

Height. h(w) = h(1/w) ≥ (1/[M:Q]) log^+ |1/w|_σ ≥ (1/[M:Q]) (log|X| − log(4R) − (m+1) log m).

Combining with (A_all) gives the bound. y is then bounded by |f(x)|^{1/m}. ∎

**Corollary 3.2 (Hall–Lang, explicit exponent).** Conditional on (A_d) for d ≤ 48: every integral point of
y^2 = x^3 + Ax + B (A, B ∈ Z, 4A^3 + 27B^2 ≠ 0) satisfies |x| ≤ exp(48 C* + 1200) · max(|A|, |B|, 2)^{577},
C* = max_{d ≤ 48} C_d.

Proof. Here n = 3, m = 2, a_0 = 1, [M:Q] ≤ 48, Bad = primes dividing 2Δ with |Δ| = |4A^3 + 27B^2| ≤ 31 H^3,
H = max(|A|, |B|, 2). Use (A_d) instead of (A_all): h(w) ≤ 2(ρ(w) + log rd M) + C*, with ρ(w) ≤ log(2|Δ|) and
log rd M ≤ log 48 + log(2|Δ|). So (1/48)(log x − log(4R)) ≤ 4 log(2|Δ|) + 2 log 48 + C*, R ≤ 2 + H, and for
x ≥ X_0 = (4R)^4 (with 4R ≤ 8H) this gives
log x ≤ log(8H) + 192 log(62 H^3) + 96 log 48 + 48 C* ≤ 577 log H + 48 C* + 1200.
Smaller x are below X_0 ≤ (8H)^4. ∎

Lang conjectured |x| ≤ C max(|A|, |B|)^κ with absolute C, κ ("Hall–Lang"). We found no source deriving it from abc; the
derivation above needs abc over number fields with explicit dependence on the field through rd(M), which is exactly what
the announced statement supplies. The exponent 577 is an artefact of the crude archimedean estimate; Hall's exponent 2
is expected.

**Corollary 3.3 (Mordell curves, abc over Q only).** Conditional on (A_Q) with n = 9: every integral point of
y^2 = x^3 + k (k ≠ 0) has |x| ≤ (1.5 K_9)^4 · |k|^{8.4}, K_9 = tower(3, 198).

Proof. If x < 0 then |x|^3 ≤ |k|. If 0 < x < |k| we are done. Otherwise write the equation as A + B = C with
{A, B, C} = {x^3, |k|, y^2}, C ≥ x^3 (C = y^2 if k > 0, C = x^3 if k < 0). g = gcd(A, B) divides k, and
rad(ABC/g^3) ≤ x|y||k| with |y| ≤ √2 x^{3/2} (as x ≥ |k|). (A_Q) with ε = 1/10 gives
x^3/|k| ≤ K_9 (√2 x^{5/2} |k|)^{11/10}, i.e. x^{1/4} ≤ 2^{0.55} K_9 |k|^{2.1}. ∎

## 4. Rational points and one-variable value problems: the triangle condition

The integral-point theorems used S-units (multiplicity ∞ at the points at infinity). For rational points and for
"F(t) is m-full" (Campana multiplicities: every prime of F(t) divides it at least m times) a single three-term identity
works exactly when three of the orbifold points have multiplicities with 1/m_1 + 1/m_2 + 1/m_3 < 1 (a hyperbolic
triangle), with m = ∞ for the point at infinity when t is required to be integral.

**Lemma 4.1 (Campana multiplicities descend).** Let F ∈ Z[T] be squarefree, t ∈ Z (or t = X/Z in lowest terms with
F homogenised), and suppose every prime p ∉ Bad dividing F(t) divides it at least m times (resp. to a multiple of m). Then
for every prime P of L = Q(β_1, β_2, β_3) above p ∉ Bad and every k, v_P(a_0 X − β_k Z) is 0 or ≥ m (resp. ≡ 0 mod m).

Proof. In the splitting field N, a prime 𝔓 above p divides at most one factor a_0 X − β_j Z (as in Lemma 3.1), so
v_𝔓(a_0 X − β_k Z) is 0 or equals v_𝔓(a_0^{n−1} F(X, Z)) = e(𝔓|p)·v_p(F(X, Z)) = v_p(F(X, Z)) since p is unramified. ∎

(The descent fails at a single prime of L only if two conjugate factors share a prime of N, which Lemma 4.1 excludes.)

**Theorem 4 (triangle class).** Conditional on (A_all) (with t chosen as indicated), the following have all solutions
of logarithmic height bounded by a polynomial in the input size:
(a) rational points of y^m = f(x), m ≥ 4, f squarefree with ≥ 3 roots (t = 3 in (A_all));
(b) rational t with F(t) m-full, m ≥ 4, F squarefree with ≥ 3 roots (t = 3);
(c) integers t with F(t) m-full, m ≥ 3, F squarefree with ≥ 2 roots (t = 2);
(d) primitive solutions of a x^p + b y^q = c z^r with 1/p + 1/q + 1/r < 1, coefficients and exponents in the input
(conditional on (A_Q); the explicit bounds are those of the repository packages
ConsecutiveAndThreeTermPowerfulNumbersUnderAnnouncedAbc and VariableExponentFermatAndPillaiEquationsUnderAnnouncedAbc,
e.g. |z^r| ≤ tower(3, 582)^{1764} · (polynomial in |abc|)).

Proof of (a), (b). Write P = (X : Z) primitive and w = c (a_0 X − β_1 Z)/(a_0 X − β_3 Z) from Siegel's identity on three
roots, so w = γ(P) with γ Möbius of height O(log((n+1)H)), and h(P) ≤ h(w) + O(log((n+1)H)) by (H). By Lemma 4.1 every
good prime P of L dividing a_0 X − β_k Z does so at least m times, so
Σ_{good P | a_0X − β_kZ} log NP ≤ (1/m) log|N_{L/Q}(a_0 X − β_k Z)| ≤ (d/m)(h(P) + log(|a_0| + R)).
Hence ρ(w) ≤ (3/m)(h(P) + log(|a_0| + R)) + Σ_{p∈Bad} log p. (A_all) with t = 3 (slope 5/4) gives
h(P) ≤ (5/4)(3/m) h(P) + (polynomial terms), and (5/4)(3/4) = 15/16 < 1. So h(P) ≤ 16·(polynomial terms).
Proof of (c). Use two roots and the point at infinity: w = c(a_0 t − β_1)/(a_0 t − β_2); for t ∈ Z the only
contributions to ρ(w) are good primes dividing a_0 t − β_1 or a_0 t − β_2 (each ≥ m times) and Bad; so
ρ(w) ≤ (2/m)(log|t| + O(log((n+1)H))) + Σ_{Bad} log p, h(w) ≥ log|t| − O(log((n+1)H)), and slope 4/3 (t = 2) gives
(4/3)(2/3) = 8/9 < 1. ∎

Outside the triangle condition a single identity gives nothing: for (2,2,∞) (powerful values of a quadratic at
integers, Pell families) there are infinite families with minimal solutions exponentially long in the input (the
negative Pell equation x^2 − D y^2 = −1 with D = 5^{2k+1} has log x_0 ≫ 5^k ≫ √D: Lagarias 1980), so no polynomial
height bound holds at all. For hyperbolic orbifolds with no hyperbolic triangle (e.g. powerful values of a cubic at
integers, (2,2,2,∞), or rational points on hyperelliptic curves) the only abc route is Elkies' Belyi argument, whose
bounds are not polynomial (companion package ComplexityLevelsOfAbcDecidableFragments).

## 5. Integral points on genus-0 curves with at least three points at infinity (sketch)

For a fixed degree D, let P(x, y) = 0 be an absolutely irreducible plane curve of degree ≤ D, genus 0, with at least
three places at infinity. A rational parametrisation over a field K of degree ≤ 2 exists with height polynomial in
log H (for fixed D); the places at infinity correspond to parameter values τ_1, …, τ_r, r ≥ 3. For an integral point,
the values t − τ_k are, up to factors from a computable finite set of polynomially bounded height, S-units of
L = K(τ_1, τ_2, τ_3) with S the primes over a computable integer of polynomially bounded size (classical; e.g.
Poulakis' explicit version of Siegel's theorem in genus 0). Siegel's identity and (A_all) then bound h(t) and hence
h(x), h(y) polynomially in log H. Status: CONDITIONAL, sketch; weakest step is the polynomial height of the
parametrisation and of the S-unit normalisation, which we did not write out.

## 6. Complexity consequences

**Theorem 6.** Conditional on the announced abc statements as indicated, the following decision problems are in NP
(the witness is a solution written in binary; verification is polynomial-time arithmetic):

| Problem (input) | Announced input | Unconditional status known to us |
|---|---|---|
| THUE: F(x,y) = m (F, m) | (A_all) | bounds exponential in log H; NP for fixed F (Remark 2.1) |
| THUE–MAHLER (F, m, p_1..p_s) | (A_all) | exponential |
| SUPERELLIPTIC: y^m = f(x) over Z (f, m unary) | (A_all) | exponential (Baker, Brindza, Bugeaud) |
| WEIERSTRASS: integral points of y^2 = x^3 + Ax + B (A, B) | (A_d), d ≤ 48 | exponential (Baker–Coates; Hajdu–Herendi) |
| MORDELL: y^2 = x^3 + k (k) | (A_Q) | log|x| ≪ |k|^{1+ε} (Stark): exponential |
| S-UNIT over Q (a, b, c, S) | (A_Q) | compact exponent certificates exist (exponents have polynomially many bits by Baker–Yu), verification needs identity testing of huge numbers: randomised (MA-type), not known in NP |
| S-UNIT over a number field (field, coefficients, S) | (A_all) | exponential |
| TRIANGLE CLASS of §4 (rational points y^m = f, m ≥ 4; m-full values; generalized Fermat) | (A_all), (A_Q) | no algorithm known for (a) in general (genus ≥ 2 rational points); (b)-(d) no polynomial bound |
| GENUS 0, ≥ 3 points at infinity, fixed degree | (A_all), sketch | exponential |

For every problem in the table, "no solution" is in coNP, "exactly k solutions" (k in unary) is in DP, and the number of
solutions is a #P function, because all solutions lie in a box of polynomial bit length that is computable from the
input.

Proof. Theorems 1–4 bound every solution's bit length by a polynomial p(input) computable from the input. A witness is
a solution of at most that length (for Thue–Mahler, exponents z_i are bounded by p as well); verification is
evaluation of the equation (polynomially many multiplications of polynomial-size integers; for m-full conditions the
witness also includes the factorisation of the value with Pratt certificates for its primes). For number-field S-units
the witness is the coordinate vector of u in a power basis; its size is polynomial in h(u), d and log|disc| (standard
estimate via the inverse Vandermonde matrix), and S-unit-ness is checked by computing the norm of u and of 1 − u and
factoring them with the help of the witness's list of primes. ∎

**Proposition 6.1 (fixed |S| is in P).** Conditional on (A_Q): for each fixed s, the S-unit problem over Q with
|S| ≤ s is in P.

Proof. By Theorem 1 every exponent vector of u has Σ e_i log p_i ≤ p(input), so there are at most p(input)^s
candidates; for each, test whether c − au is ± b times an S-unit by trial division by the p_i. ∎

## 7. Self-check

- Quantifiers: (A_all) is used for the field M generated by the solution; it is a statement about all number fields at
  once, so the dependence of M on the solution is allowed. The bounds on [M:Q] and on the ramified primes of M hold for
  every solution.
- Effectivity: all constants are explicit numbers fixed by the Lean statements; nothing is merely "effective".
- Number field vs Q: Theorem 1 over Q and Corollary 3.3 use only `AbcInequalityRationals`; everything else needs
  `AbcInequalityFields` (or `AbcInequalityRelative`).
- Integral vs rational: Theorems 2, 3 and 4(c) are integral; 4(a), (b), (d) rational.
- Weakest steps: §5 is a sketch; in Theorem 3 the uniform bound on rd M through Kummer theory at primes above m (wild
  ramification is covered by (R), which allows any ramification at primes in Bad); Corollary 3.2's constant bookkeeping.
