# Proofs: variable-exponent Pillai and generalised Fermat equations under the announced abc

Notation. tower(0, x) = x, tower(h+1, x) = 2^tower(h, x), so tower(3, x) = 2^(2^(2^x)). For n ≥ 0 put

  K_n = tower(3, 12n + 90),  ε_n = 1/(n+1).

## 0. The statements used, read exactly

**AbcInequalityRationals.lean** (`AbcStatement.AbcInequality`): for every n ∈ N and all a, b, c ∈ N with a, b > 0,
gcd(a, b) = 1, a + b = c,

  c ≤ K_n · rad(abc)^(1 + ε_n).

This is a statement about positive coprime triples only, with an explicit constant for each ε of the form 1/(n+1).
Nothing about effectivity is needed beyond the explicit constant: every bound below is a closed formula.

**AbcInequalityFields.lean** (`AbcStatement.SharpInequalityAllDegrees`): for all d, n, every number field F with
[F:Q] = d and every x ∈ F, x ∉ {0, 1}:

  h(x) ≤ (1 + ε_n)·(ρ(x) + log|D_F|/d) + C(d, n),  C(d, n) = 2^2^2^((d+3)!^(80(d+1)) · (n+2)^(d+1)),

where h is the absolute logarithmic Weil height (Mathlib `logHeight₁` divided by d) and
ρ(x) = (1/d)·Σ log N𝔭 over the primes 𝔭 of O_F at which x or x − 1 has non-zero valuation (each prime once).

Throughout, "primitive" for an integer equation A + B = C means: the three terms have no common prime factor outside
the primes of the fixed coefficients (made precise in each statement).

## 1. Pillai's equation with all four unknowns

**Theorem 1.1** (CONDITIONAL on AbcInequalityRationals). Let k ∈ Z, k ≠ 0. Every solution of

  x^m − y^n = k,  x, y ≥ 2,  m, n ≥ 2,  (m, n) ≠ (2, 2)

satisfies max(x^m, y^n) ≤ K_5^36 · |k|^42. In particular m, n ≤ 36·2^(2^150) + 42·log₂|k|, and the solution set is
finite and explicitly computable.

*Proof.* Replacing (x, m, y, n, k) by (y, n, x, m, −k) we may assume k > 0. Put A = x^m, B = y^n, so A = B + k and
A > B. Let g = gcd(A, B); then g | k. The triple (B/g, k/g, A/g) consists of positive pairwise coprime integers with
B/g + k/g = A/g. Its radical divides rad(x)·rad(y)·rad(k/g), which is ≤ x·y·(k/g). By the announced inequality with
n = 5 (ε = 1/6):

  A/g ≤ K_5 (x y k/g)^(7/6),  so  A ≤ K_5 · g · (k/g)^(7/6) · (xy)^(7/6) ≤ K_5 · k^(7/6) · (xy)^(7/6).

Now x = A^(1/m) and y = B^(1/n) < A^(1/n), and 1/m + 1/n ≤ 1/2 + 1/3 = 5/6 because (m, n) ≠ (2, 2). Hence
(xy)^(7/6) ≤ A^(35/36), so A^(1/36) ≤ K_5 k^(7/6), i.e. A ≤ K_5^36 k^42. Since x ≥ 2, m ≤ log₂ A, and
log₂ K_5 = 2^(2^150). ∎

*Choice of n.* With 1/m + 1/n ≤ 5/6 one needs (5/6)(n+2)/(n+1) < 1, i.e. n ≥ 5; since log K_n grows doubly
exponentially in n, the least admissible n gives the best bound.

**Remarks.** (i) (m, n) = (2, 2) is genuinely excluded: x² − y² = k is a factorisation problem with finitely many
solutions for each k, trivially computable, so the theorem plus this case decides the full equation. (ii) y = 1 must be
excluded: x^m − 1 = k then holds for one value of x^m but for every n. (iii) The same computation gives the strong
(Pillai) form: for all such x, y, m, n and every j ≥ 0,

  |x^m − y^n| ≥ ( A^(1 − (1/m + 1/n)(1 + ε_j)) / K_j )^(1/(1 + ε_j)),  A = max(x^m, y^n),

whenever the exponent is positive.

**Corollary 1.2** (CONDITIONAL, as 1.1). For each k ≠ 0 the set P_k = {(x, y, m, n)} of Theorem 1.1 is a finite set
listed by a finite search. Consequently every equation of the form

  x^(f(x,y)) − y^(g(x,y)) = k,

with f, g arbitrary computable functions with values ≥ 2, is decidable with computable solution set: its solutions are
the elements of P_k ∪ {solutions with (f, g) = (2, 2)} satisfying m = f(x,y), n = g(x,y), and the second set is finite
(factorisation). Example: x^y − y^x = k (x, y ≥ 2, (x, y) ≠ (2, 2)) has all solutions with max(x^y, y^x) ≤ K_5^36 |k|^42.

*Proof.* Each solution gives an element (x, y, f(x,y), g(x,y)) of P_k, or one with exponents (2,2). ∎

Status: Theorem 1.1 is a KNOWN-IMPLICATION in qualitative form (abc ⇒ Pillai's conjecture; see Waldschmidt's survey
of Pillai's work). New: the explicit bound from the announced constant, and Corollary 1.2 (exponents tied to bases).
Unconditionally, Pillai's conjecture with all four unknowns is open for every k ≠ ±1 (k = 1 is Catalan, Mihăilescu
2004); for fixed exponents it is Siegel–Baker effective, for fixed bases Baker effective.

## 2. Fermat–Catalan and Beal with all exponents variable

**Theorem 2.1** (CONDITIONAL on AbcInequalityRationals). Let a, b, c be non-zero integers. Let x, y, z be non-zero
integers with gcd(x, y, z) = 1 and p, q, r ≥ 2 with 1/p + 1/q + 1/r < 1, such that

  a x^p + b y^q = c z^r.

Then M := max(|a x^p|, |b y^q|, |c z^r|) ≤ (K_41 · |abc|^(85/42))^1764. For a = b = c = 1: M ≤ K_41^1764,
K_41 = tower(3, 582).

*Proof.* Every hyperbolic signature satisfies 1/p + 1/q + 1/r ≤ 1/2 + 1/3 + 1/7 = 41/42. Write the relation as
A + B = C with A, B, C positive, each of A, B, C one of ±a x^p, ±b y^q, ±c z^r (move terms across and change sign);
then C = M. Let g = gcd(A, B) = gcd(A, B, C). If a prime ℓ divides g and ℓ ∤ abc, then ℓ divides two of x, y, z, hence
the third, contradicting gcd(x, y, z) = 1. If ℓ | g: when ℓ divides at most one of x, y, z, at least two terms have
ℓ-valuation equal to that of their coefficient; when ℓ divides two of them it does not divide the third, whose term has
ℓ-valuation that of its coefficient. In all cases v_ℓ(g) ≤ v_ℓ(abc). So g ≤ |abc|.

The triple A/g + B/g = C/g is coprime and positive; its radical divides rad(abc)·|xyz|. With |x| ≤ (M/|a|)^(1/p) ≤ M^(1/p)
and the same for y, z, rad ≤ |abc| · M^(41/42). The announced inequality with n = 41 (ε = 1/42):

  M ≤ g · K_41 · (|abc| M^(41/42))^(43/42) ≤ K_41 |abc|^(85/42) M^(1763/1764).

So M^(1/1764) ≤ K_41 |abc|^(85/42). ∎

(n = 41 is the least n with (41/42)(n+2)/(n+1) < 1.)

**Corollary 2.2** (CONDITIONAL). (i) The Fermat–Catalan conjecture holds in explicit form: the primitive solutions of
x^p + y^q = z^r with 1/p + 1/q + 1/r < 1 have z^r ≤ 2^(1764 · 2^(2^582)); there are finitely many value triples
(x^p, y^q, z^r), and all are found by a finite search. Exponents of bases ±1 are free (1 + 2³ = 3² holds with every p
such that 1/p + 1/3 + 1/2 < 1); exponents of bases of absolute value ≥ 2 are ≤ 1764 · 2^(2^582).

(ii) Beal / Tijdeman–Zagier. Every primitive solution of x^p + y^q = z^r in positive integers with p, q, r ≥ 3 has
signature ≠ (3,3,3) (Euler) and so 1/p + 1/q + 1/r ≤ 1/3 + 1/3 + 1/4 = 11/12. With n = 11 (ε = 1/12, (11/12)(13/12) =
143/144): z^r ≤ K_11^144 = 2^(144 · 2^(2^222)). So Beal's conjecture is equivalent to the non-existence of a primitive
solution below this explicit bound: a finite (astronomical) computation.

*Proof.* (i) Theorem 2.1 with a = b = c = 1 and log₂ K_41 = 2^(2^582). (ii) As in 2.1 with σ ≤ 11/12, coefficients 1,
g = 1. ∎

Status: finiteness is a KNOWN-IMPLICATION of abc (Darmon–Granville; Mauldin; Granville–Tucker). New: the explicit
bounds from the announced constant, so that Fermat–Catalan and Beal become Δ₀-sentences with an explicit bound. This
does not decide them in practice. Unconditionally, finiteness is known for each fixed hyperbolic signature
(Darmon–Granville, via Faltings, ineffective), not for the union over signatures.

## 3. Number fields, uniformly in the degree

**Theorem 3.1** (CONDITIONAL on AbcInequalityFields, SharpInequalityAllDegrees). Let F be a number field of degree d.
Let x, y, z ∈ O_F be non-zero with the ideals (x)+(z) = (y)+(z) = O_F, and p, q, r ≥ 1 with x^p + y^q = z^r. Let σ be the
sum of 1/p, 1/q, 1/r over those of x, y, z that are not units, and suppose σ ≤ 41/42. Then t = x^p / z^r satisfies

  h(t) ≤ 1764 · [ (43/42)(log 2 + log|D_F|/d) + C(d, 41) ].

Hence: (a) for every non-unit base among x, y, z, the norm of the base and its exponent are bounded:
p ≤ d·h(t)/log 2 when x is not a unit; (b) the set of ratios t arising, over all F of degree d with root discriminant
|D_F|^(1/d) ≤ X, is a finite and computable subset of Q̄ (Northcott).

*Proof.* Since x^p + y^q = z^r and xyz ≠ 0, t ∉ {0, 1}, and 1 − t = y^q/z^r. The primes where t or t − 1 has non-zero
valuation divide xyz, so ρ(t) ≤ (1/d)(log N(x) + log N(y) + log N(z)), with N the absolute norm of the ideal (units
contribute 0).

At a prime 𝔭 | z, 𝔭 ∤ x, so v_𝔭(t) = −r·v_𝔭(z) and the finite-place part of h(t) is at least (r/d) log N(z). Likewise
h(t) = h(1/t) ≥ (p/d) log N(x), and h(t) + log 2 ≥ h(1 − t) = h(1/(1−t)) ≥ (q/d) log N(y) (at 𝔭 | y, 𝔭 ∤ z). So
ρ(t) ≤ σ·(h(t) + log 2). Insert into the announced inequality with n = 41:

  h(t) ≤ (43/42)(σ h(t) + σ log 2 + log|D_F|/d) + C(d, 41),

and (43/42)σ ≤ 1763/1764. Rearranging gives the bound. (a) follows from the displayed lower bounds for h(t);
(b) from Northcott's theorem in degree ≤ d, effective. ∎

**Remark 3.2.** Units must be treated as in the statement. If x and z are units of infinite order, t is a unit and
1 − t = y^q/z^r, so {t} is finite, but each t is hit by infinitely many (x, p, z, r) through the unit group: finiteness
holds for ratios, not for tuples. The root-discriminant term is the one the announcement carries for every degree; for
fixed F it is a constant.

Status: KNOWN-IMPLICATION in qualitative form (abc over number fields ⇒ generalised Fermat; Browkin, Elkies). New:
the explicit, degree-uniform bound with the announced constant.

## 4. The signature spectrum and the exact remaining wall

For non-zero integers a, b, c let

  Spec(a, b, c) = { (p, q, r) ∈ Z_{≥2}³ : a x^p + b y^q = c z^r has a solution with x, y, z ∈ Z, xyz ≠ 0,
                    gcd(x, y, z) = 1 }.

Signatures split by χ = 1/p + 1/q + 1/r − 1: hyperbolic (χ < 0), Euclidean (χ = 0: (3,3,3), (2,4,4), (2,3,6) up to
order), spherical (χ > 0: (2,2,r) for r ≥ 2, (2,3,3), (2,3,4), (2,3,5) up to order).

Let EUC be the set of (a, b, c, σ) with σ Euclidean and σ ∈ Spec(a, b, c).

**Theorem 4.1.** (i) (CONDITIONAL on AbcInequalityRationals.) Membership in Spec(a, b, c) is decidable relative to
EUC, uniformly in (a, b, c). Since EUC is by definition a set of membership queries to Spec, the problems
"σ ∈ Spec(a, b, c)" and EUC are Turing equivalent.

(ii) (Unconditional, sketch.) EUC ≤_T D₂(Q): each Euclidean query is equivalent to the existence of a rational point,
outside an explicit finite set, on one of finitely many explicit genus-one curves over Q, namely twists

  a X³ + b Y³ = c,  a X² + b Y⁴ = c,  a X² + b Y³ = c  (with finitely many coefficient changes),

of j-invariant 0, 1728, 0 respectively. Here D₂(Q) is two-unknown Diophantine equations over Q (repository package
TwoUnknownEquationsAndMordellWeilRanks, where D₂(Q) ≡_T RANK(Q) conditional on EffectiveMordell.lean).

(iii) EUC contains Sylvester's problem "is c a sum of two non-zero rational cubes?" (the query (1, 1, c, (3,3,3))),
whose decidability is open (it is known conditional on finiteness of Tate–Shafarevich groups, or BSD-type input).

*Proof.* (i) Given (p, q, r): if hyperbolic, Theorem 2.1 bounds every solution, so search up to the bound. If spherical,
Beukers' theorem (1998) gives an effective finite list of polynomial parametrisations covering all primitive solutions,
and decides whether one exists (unconditional). If Euclidean, ask EUC.

(ii) (3,3,3): primitive solutions with xyz ≠ 0 are exactly the rational points of aX³ + bY³ = c·1 in projective form
aX³ + bY³ = cZ³ with XYZ ≠ 0 (scale to coprime integers). (2,4,4): from a primitive solution put Y = y/z, X = x/z²;
then aX² = c − bY⁴. Conversely, from a rational point write Y = y/z in lowest terms; then a(Xz²)² ∈ Z, so Xz² = u/s
with s² | a, and (u, y, z) solves a/s² · u² + b y⁴ = c z⁴ after the coefficient change; gcd(y, z) = 1 gives
primitivity. Only the finitely many s with s² | a occur, giving finitely many explicit curves. (2,3,6): the same with
X = x/z³, Y = y/z² on aX² + bY³ = c; denominators of a rational point have the form (cube, square) up to a bounded
factor dividing a power of ab, again finitely many coefficient changes. The excluded points (xyz = 0) are finitely
many and explicit. Each curve is a twist of y² = x³ + D (j = 0) or of y² = x³ + Dx (j = 1728).

(iii) a = b = 1, σ = (3,3,3). ∎

**Proposition 4.2** (Unconditional; sketch). For fixed a, b, c the set R = {r ≥ 2 : (2,2,r) ∈ Spec(a, b, c)} is closed
under divisors ≥ 2 and is eventually periodic with computable period and pre-period. Hence for every Presburger-definable
set Σ of signatures, "Σ ∩ Spec(a, b, c) ≠ ∅" is decidable relative to EUC (conditional on the announced abc for the
hyperbolic part).

*Sketch.* Divisor closure: z^r = (z^(r/s))^s. Periodicity: a(ax² + by²) = N(ax + y√(−ab)) in O = Z[√(−ab)]. For r
beyond an explicit r₀, every prime ℓ dividing z is prime to 2ab and splits in O (if ℓ were inert it would divide both
ax and y; if ℓ | ab it would divide x and y for large r). So the ideal (ax + y√(−ab)) equals 𝔠·𝔟^r with 𝔠 in a finite
explicit list (norm dividing a power of 2·a·c bounded independently of r) and 𝔟 coprime to 2abc. The requirement that a
generator has the shape ax + y√(−ab), with the sign of the norm, is a condition in a ray class group G modulo 𝔪 = (2a)
times the conductor (narrow at infinity when ab < 0). By Chebotarev every class of G contains primes 𝔟 of degree one,
which give coprime solutions. So for r ≥ r₀, r ∈ R iff ∃ 𝔠 and κ ∈ G with [𝔠]κ^r in an explicit subset of G; this
depends only on r modulo exp(G). For Σ: the hyperbolic part of Σ ∩ Spec is decided by the finite search of Theorem 2.1
(bases ±1 give parity conditions on free exponents, a Presburger check); the finitely many other spherical shapes and
the Euclidean shapes by Beukers and EUC; the (2,2,r) part by periodicity. ∎

**Summary of the boundary.** Under the announced abc, the whole variable-exponent generalised Fermat problem with fixed
coefficients (every signature, every exponent unknown) is decidable exactly as far as three explicit families of
genus-one problems are: twists of the j = 0 and j = 1728 curves. Abc is essential: without it each hyperbolic signature
is only ineffectively finite and there are infinitely many signatures.

## 5. Consistency of the announced constant

- Known primitive Fermat–Catalan solutions (ten, the largest 17⁷ + 76271³ = 21063928², about 4.4·10¹⁴) lie far below the
  bounds; no tension.
- Catalan (k = 1): Mihăilescu's theorem (only 3² − 2³ = 1) is unconditional and consistent with Theorem 1.1.
- Unconditional abc-type bounds (Stewart–Yu: log c ≪ rad^(1/3+ε)) are exponential in the radical and give nothing for
  variable exponents; the polynomial form with exponent 1 + ε, ε < 1/41, is exactly what Corollary 2.2(i) needs.
- No project result conflicts: all statements here are bounded-height statements on three-term relations; the
  project's undecidability thresholds concern polynomial equations with free linear structure (see the companion
  package ThreeTermExponentialEquationsAndRadicalDefectUnderAnnouncedAbc).

## 6. Self-check

- Quantifiers: in 1.1 and 2.1 the constant is uniform over all exponents; this uniformity is what makes exponents
  unknowns. Checked: the radical bound uses rad(x^m) = rad(x) ≤ x, independent of m.
- Coprimality in the Lean statement: only gcd(a, b) = 1 is required; for a + b = c this implies pairwise coprimality.
  Our triples are reduced by g before applying it. Checked.
- Signs: Lean uses natural numbers; every integer relation is rearranged into positive A + B = C. Checked.
- Number fields: the Lean radical counts each prime once over the support of x and x − 1, including denominators;
  our ρ(t) bound uses only primes dividing xyz. Checked. Height normalisation: absolute (divided by d). Checked.
- Weakest step: Proposition 4.2 (ray-class periodicity for (2,2,r), a sketch, including the prime 2) and the
  coefficient-change bookkeeping in 4.1(ii) for (2,3,6). Theorem 4.1(i) relies on the effectivity of Beukers'
  parametrisations in the spherical case (stated there as constructive).
