# Small zeros and the integral Hasse principle for random integer polynomials

Written proof, not independently audited. Informal mathematics; no computation.

This extends the package GenericDecidabilityOfStandardEncodings (cited below as GDSE), whose two open rows are
generic decidability of Hilbert's tenth problem over Z at shape (n, d) = (2, d ≥ 4) and 3 ≤ n ≤ (d − 1)2^d.
Both rows stay open. What is proved here: how small a zero of a random instance can be, an exact reformulation of
the solvable density, a positive-proportion failure of the integral Hasse principle at every even degree, the
corrected form of the "search against local obstruction" algorithm, and what a generic algorithm would have to do in
the range d > n.

## 0. Model

Poly(n, d; H): f ∈ Z[x_1..x_n], total degree ≤ d, every coefficient in [−H, H], uniform; N = C(n+d, n) coefficients;
densities are limits as H → ∞ at fixed (n, d). Write f = a_0 + g with g(0) = 0, and f̃ for the degree-d part.
|x| = |x|_∞. A generic algorithm never answers wrongly and halts on a set of density 1.

## 1. An exact reformulation by the constant term

**Lemma 1.1. PROVED.** P(f has an integer zero) = (2H + 1)^{−1} · E_g |g(Z^n) ∩ [−H, H]|, and for every x ∈ Z^n,
P(f(x) = 0) = (2H + 1)^{−1} · P(|g(x)| ≤ H).

*Proof.* a_0 is uniform on [−H, H] and independent of g; f is solvable iff −a_0 ∈ g(Z^n), and f(x) = 0 iff
a_0 = −g(x). □

So the solvable density is 0 iff a typical g takes o(H) distinct values in [−H, H] on Z^n.

## 2. Anti-concentration at a single point

**Proposition 2.1. PROVED.** Let d ≥ 1, x ∈ Z^n, R = |x| ≥ 1. Then
P(|g(x)| ≤ H) ≤ (1/R + 1/(2H + 1))^d, hence P(f(x) = 0) ≤ (2H+1)^{−1} (1/R + 1/(2H+1))^d.

*Proof.* Choose i with |x_i| = R. The monomials x_i, x_i², …, x_i^d belong to the shape; call their coefficients
b_1, …, b_d. Condition on every other coefficient of g; then g(x) = S + r with r fixed and S = Σ_{j=1}^d b_j x_i^j,
and we need S ∈ I := [−H − r, H − r], an interval containing 2H + 1 integers.
S = x_i T with T = Σ_{j=1}^d b_j x_i^{j−1} ∈ Z, so T lies in I/x_i, which contains at most (2H+1)/R + 1 integers.
Fix such a value τ. Then b_1 ≡ τ (mod x_i), so b_1 has at most (2H+1)/R + 1 choices; given b_1,
(τ − b_1)/x_i = Σ_{j≥2} b_j x_i^{j−2} and we recurse; at the last step b_d is determined. So at most
((2H+1)/R + 1)^{d−1} tuples give T = τ, and at most ((2H+1)/R + 1)^d tuples give S ∈ I, out of (2H+1)^d. □

In particular P(|g(x)| ≤ H) ≤ (2/R)^d for R ≤ 2H + 1 and ≤ 2^d (2H+1)^{−d} for R > 2H + 1.

## 3. Small zeros are rare up to the natural scale

Let c_n = 2n·3^{n−1}; the number of x ∈ Z^n with |x| = R ≥ 1 is (2R+1)^n − (2R−1)^n ≤ c_n R^{n−1}.

**Theorem 3.1. PROVED.** For Y ≥ 1, with Y' = min(Y, 2H + 1),

P(f has an integer zero with |x| ≤ Y) ≤ (2H+1)^{−1} [ 1 + c_n 2^d Σ_{R=1}^{Y'} R^{n−1−d} + c_n 2^d Y^n (2H+1)^{−d} ].

Consequently, with constants depending only on (n, d):
(a) d > n: P(zero with |x| ≤ Y) ≤ C (1 + Y^n H^{−d}) / H. Zeros of size ≤ H^{d/n} occur with probability O(1/H)
(sharp: x = 0 alone gives 1/(2H+1)), and zeros of size ≤ H^{(d+1)/n − ε} with probability O(H^{−nε}).
(b) d = n: P(zero with |x| ≤ Y) ≤ C (log(2 + Y') + Y^n H^{−d}) / H.
(c) d < n: P(zero with |x| ≤ Y) ≤ C Y^{n−d} / H for Y ≤ 2H + 1; zeros of size ≤ H^{1/(n−d) − ε} are rare.

*Proof.* Union bound over the finitely many x with |x| ≤ Y, Lemma 1.1 for x = 0 and Proposition 2.1 otherwise;
the sum over R > 2H + 1 is at most Y^n. □

GDSE Proposition 1.1 gave rarity only up to size o(H^{1/n}). For n = 2 and d ≥ 3, Theorem 3.1(a) moves this to
H^{(d+1)/2 − ε}: a solvable instance of a random plane curve of degree d ≥ 3 almost surely has only zeros larger
than H^{(d+1)/2 − ε}. The scales match the heuristic Σ_x 1/(H|x|^d): its partial sums converge for d > n, grow like
log for d = n and like Y^{n−d} for d < n.

**Corollary 3.2. PROVED.** For d > n ≥ 1, ρ_sol(n, d) := lim P(f solvable), if it exists, equals
lim P(f has an integer zero and every integer zero has |x| > H^{(d+1)/n − ε}), for every ε > 0.

## 4. The integral Hasse principle fails for a positive proportion at every even degree

**Theorem 4.1. PROVED** (sieve input quoted, the same as GDSE Theorem 2.1(c)). Let d ≥ 2 be even, n ≥ 2 and
(n, d) ≠ (2, 2). Then the set of f that have a zero in R^n and in Z_p^n for every p, but no zero in Z^n, has
positive lower density.

*Proof.* (i) *Bounded real zeros.* Let D_δ be the set of f with f̃(u) ≥ δH for every real u with |u| = 1. For f ∈ D_δ
and real x with |x| = r ≥ 1, homogeneity gives f̃(x) ≥ δH r^d, and each of the fewer than N lower-degree terms is at
most H r^{d−1} in absolute value, so f(x) ≥ H r^{d−1}(δr − N) > 0 when r > N/δ. Hence every integer zero of f lies in
|x| ≤ N/δ, and by Theorem 3.1 (or GDSE Proposition 1.1) P(f has an integer zero with |x| ≤ N/δ) = O_δ(1/H).

(ii) *A positive-measure archimedean region.* Let Ω ⊂ [−1, 1]^N be the set of normalised coefficient vectors u
whose top part satisfies ũ(v) ≥ 1/4 on the real sup-sphere and whose constant term satisfies u_0 ≤ −1/2. It is
semialgebraic (Tarski), so its boundary has measure 0, and it has positive measure: at the point whose top part is
(1/2)(x_1^d + … + x_n^d) (minimum 1/2 on the sup-sphere, as d is even), with u_0 = −3/4 and all other coordinates 0,
changing every coordinate by at most 1/(8N) keeps the top part ≥ 1/4 on the sup-sphere and u_0 ≤ −1/2. For
a ∈ HΩ ∩ Z^N the polynomial f lies in D_{1/4} and has a real zero, since f(0) = a_0 < 0 and f → +∞.

(iii) *Sieve.* The density of a ∈ HΩ ∩ Z^N such that f has a Z_p-zero for every p equals 2^{−N} vol(Ω) Π_p σ_p > 0,
with σ_p > 0 as in GDSE Theorem 2.1(c). The argument is the one used there: congruence conditions at finitely many
primes equidistribute in HΩ because ∂Ω has measure 0; the tail of large primes is controlled by Ekedahl's sieve
(T. Ekedahl 1991; B. Poonen, Duke Math. J. 118 (2003), Theorem 3.3 form; used as cited), whose exceptional set has
upper density tending to 0 in the full box and therefore in HΩ; and for p beyond a constant, f mod p outside the
reducible-or-constant locus has a smooth F_p-point that lifts by Hensel. The reducible locus has codimension ≥ 2
exactly at the shapes allowed here (GDSE Theorem 2.1(c)).

By (i), all but O(1/H) of these instances have no integer zero. □

The exceptional instances are not hard: they are decided by a bounded search. This is the "definiteness test" of the
companion package GenericDecidabilityAtFixedShape. The point of Theorem 4.1 is what it says about the algorithm of
GDSE Proposition 3.1.

**Corollary 4.2. PROVED.** At every shape with d even and ρ_loc(n, d) > 0, including the circle-method range
n > (d − 1)2^d and the quadratic shapes n ≥ 3, the algorithm "search for a zero in parallel with a search for a local
obstruction" is not a generic algorithm. Equivalently (GDSE Proposition 3.1), the integral Hasse principle fails for
a positive proportion of instances.

**Proposition 4.3. PROVED.** Let A⁺ run the parallel search above and, in parallel, test whether f̃ is definite
(decidable over the real closed field); if it is, A⁺ searches the explicit ball |x| ≤ N H / m(f̃), where m(f̃) is the
minimum of |f̃| on the sup-sphere (a positive real algebraic number computable from f̃), and answers. A⁺ never errs.
It is a generic algorithm at (n, d) iff the integral Hasse principle holds for 100% of the instances whose top form
is indefinite.

*Proof.* The bound of Theorem 4.1(i) with δH replaced by m(f̃) shows that every real zero of a definite-top f lies
in |x| ≤ N H / m(f̃). Top forms that are semidefinite but not definite form a proper real-algebraic subset of top
coefficient space up to a measure-zero boundary, hence have density 0. The rest is GDSE Proposition 3.1 restricted
to the indefinite part. □

In the circle-method range, GDSE Theorem 4.1 shows that A⁺ is generic. So the correct generic algorithm there is A⁺,
not A.

## 5. What generic decidability at d > n requires

The indefinite part has positive density at every shape with ρ_loc > 0: indefinite top forms form an open cone of
positive measure, and the sieve of Theorem 4.1(iii) applies with that cone in place of Ω. For odd d every top form
is indefinite.

**Proposition 5.1. PROVED.** Let d > n ≥ 2 with ρ_loc(n, d) > 0; this covers n = 2, d ≥ 3 and 3 ≤ n < d. If A⁺ is
a generic algorithm at (n, d), then for every ε > 0 a positive proportion of all instances are solvable and have
every integer zero of size > H^{(d+1)/n − ε}.

*Proof.* If A⁺ is generic, 100% of the locally solvable indefinite instances, a set of positive density, are
solvable. By Theorem 3.1(a), all but O(H^{−nε}) of all instances have no zero of size ≤ H^{(d+1)/n − ε}. □

The heuristic count H^{−1} Σ_{|x| > Y} |x|^{−d} = O(H^{−1} Y^{n−d}) makes such giant minimal zeros implausible.
Under that heuristic A⁺ is not generic when d > n. Then any generic algorithm at (2, d ≥ 4), or at 3 ≤ n < d, must
certify that there is no integer zero on a positive proportion of locally solvable instances with real points at
infinity. For n = 2 this is effective Siegel on a positive-density set of plane curves. The available effective
methods all fail on a density-one set of plane curves of degree d ≥ 4 (used as cited):
- Runge's method needs at least two Galois orbits of points at infinity. A generic curve has d points at infinity
  forming one orbit, because the top form is irreducible (Hilbert irreducibility).
- Bilu's criterion needs the differences of the m points at infinity to generate a subgroup of rank ≤ m − 3 in the
  Jacobian. Generically m = d and this subgroup is a Galois module of expected rank d − 1.
- The effective Siegel theorem for Galois coverings (Yu. Bilu, Compositio Math. 1997; R. Dvornicich and U. Zannier,
  independently) does not transfer. The Galois closure of x : C → P¹ (group S_d generically) is ramified over C, so
  Chevalley–Weil gives no bounded field of definition for the lifted integral points.

For d = 3 and n = 2 the shape is decidable outright (genus ≤ 1: Baker–Coates; genus 0: Poulakis). So Theorem 3.1
also gives a decidable shape whose solvable instances, if they have positive density, carry only zeros above
H^{2−ε}.

## 6. What is not proved, and the gap

1. The main rows remain OPEN: generic decidability at (2, d ≥ 4) and at 3 ≤ n ≤ (d − 1)2^d. Nothing here decides a
   positive proportion of indefinite locally solvable instances.
2. Solvable density 0 at (2, d ≥ 3) remains OPEN. By Lemma 1.1 and Theorem 3.1 it is equivalent to
   E_g #{g-values in [−H, H] attained at points with |x| > H^{(d+1)/2 − ε}} = o(H). The tried route was this. For
   |x| above a fixed power of H, two coprime curves of height H cannot share x, by the resultant bound, so x lies on a
   unique irreducible height-H curve. The quantitative subspace theorem bounds the number of subspaces containing
   very large approximations to an asymptote, but not uniformly the number of points on each line. That last
   uniformity is the missing step.
3. For n > d (inside 3 ≤ n ≤ (d − 1)2^d) the results give only the small-zero scale H^{1/(n−d)} and the definite-part
   failure. The affine-integral analogue of Browning–Le Boudec–Sawin's random Fano Hasse principle (GDSE §5) is untouched.

## 7. Prior art

Proposition 2.1 and Theorem 3.1 are elementary and probably folklore. We did not find them stated in the height-box
model in our searches, and claim no novelty beyond the explicit form. Theorem 4.1 is the elementary observation that
definite top forms have bounded real zero sets, combined with the standard sieve. The definiteness test itself appears
in the companion package GenericDecidabilityAtFixedShape. What is new relative to GDSE is the consequence for the
parallel-search algorithm (Corollary 4.2, Proposition 4.3).
