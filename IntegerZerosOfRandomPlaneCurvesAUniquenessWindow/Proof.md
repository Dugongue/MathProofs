# Integer zeros of random plane curves: a uniqueness window

Written proof, not independently audited. Informal mathematics; no computation.

## 0. Model and known input

Fix d ≥ 3 and N = (d + 1)(d + 2)/2. A random instance is f ∈ Z[x, y] of degree ≤ d with all N coefficients
independent and uniform in [−H, H]. Write |P| = max(|x|, |y|) for P = (x, y) ∈ Z².

Input from the repository package SmallZerosAndTheIntegralHassePrincipleForRandomPolynomials (SZ), Theorem 3.1(a)
with n = 2: P(f has an integer zero with |P| ≤ Y) ≤ C(1 + Y²H^{−d})/H. In particular zeros of size ≤ H^{(d+1)/2 − ε}
occur with probability O(H^{−2ε}). The package IntegralPointsOnRandomPlaneCurvesByGenus (Thm 3.2) gives the range
|P| ≤ H. Whether P(f has an integer zero) → 0 is open (both packages).

## 1. Exceptional curves

**Lemma 1.1. PROVED.** Let E_H be the set of f in the box whose projective closure F(x, y, z) = z^d f(x/z, y/z) is
singular (this includes every f of degree < d, and every reducible f). Then #E_H ≤ C_d H^{N−1}, and every f outside
E_H has only finitely many integer zeros.

*Proof.* Homogenisation is a bijection between polynomials of degree ≤ d in x, y and ternary forms of degree d, with
the same N coefficients. The discriminant of ternary forms of degree d is a nonzero polynomial in these coefficients
that vanishes exactly at singular forms; a form z·G or a product of two forms is singular (two components meet).
A nonzero polynomial in N variables of degree D vanishes at ≤ D(2H + 1)^{N−1} points of the box (Schwartz–Zippel).
Outside E_H the closure is a smooth plane curve of degree d ≥ 3, hence geometrically irreducible of genus
(d − 1)(d − 2)/2 ≥ 1, and Siegel's theorem (QUOTED) gives finitely many integer points. □

So the curves with infinitely many integer points (lines, Pell conics, y = x³, ...) have density 0, and the question
is about smooth curves only.

**Lemma 1.2 (primitive reduction). PROVED.** Let s(H) be the proportion of solvable f in the box and s′(H) the
proportion of solvable primitive f (content 1) among primitive f. If s′(H) → 0 then s(H) → 0.

*Proof.* f = k f′ with f′ primitive of height ≤ H/k, and f is solvable iff f′ is. Given ε, choose X_0 with
s′(X) < ε for X ≥ X_0. Then the number of solvable f is at most Σ_{k ≤ H/X_0} ε(2H/k + 1)^N + Σ_{H/X_0 < k ≤ H} (2X_0 + 1)^N
≤ ε·C·ζ(N)(2H + 1)^N + H(2X_0 + 1)^N, and the second term is o(H^N) since N ≥ 2. □

## 2. Uniqueness of the curve through a large integer point

**Lemma 2.1 (resultant bound). PROVED.** Let c_1, c_2 ∈ Z[x, y] be coprime in Q[x, y], of degree ≤ d and height
≤ H, both vanishing at P ∈ Z². Then |P| ≤ 1 + C_d H^{2d}, with C_d = (2d)!(d + 1)^{2d}.

*Proof.* Treat x (the y-coordinate is symmetric). If some c_i has y-degree 0, it is a nonzero polynomial in x of height
≤ H vanishing at x_0, so |x_0| ≤ 1 + H by Cauchy's bound. Otherwise R(x) = Res_y(c_1, c_2) is nonzero because
c_1, c_2 have no common factor of positive y-degree, and none of y-degree 0 either (coprime). R(x_0) = 0: the
specialisations c_i(x_0, y) have the common root y_0, and if a leading coefficient drops, R(x_0) is a power of the
other leading coefficient times the resultant of the specialisations, or both drop and R(x_0) = 0. R is the
determinant of a Sylvester matrix of size ≤ 2d whose entries are polynomials in x with ≤ d + 1 coefficients of size
≤ H, so its coefficients are bounded by (2d)!(d + 1)^{2d}H^{2d}. An integer root of a nonzero integer polynomial is at
most 1 + (max coefficient) in absolute value. □

**Corollary 2.2. PROVED.** If |P| > 1 + C_d H^{2d}, then among primitive polynomials of height ≤ H that are
irreducible over Q, at most two (a polynomial and its negative) vanish at P.

*Proof.* Two such polynomials that are not ± each other are non-associate irreducibles in Q[x, y], hence coprime.
Lemma 2.1. □

**Theorem 2.3 (the window). PROVED.** Let Ω_H be the primitive f in the box outside E_H. For every Y,

  #{f ∈ Ω_H : f has an integer zero P with 1 + C_d H^{2d} < |P| ≤ Y} ≤ 2(2Y + 1)².

Hence, for every ε > 0, almost all f (density 1 in the box) have no integer zero in the window
C_d H^{2d} < |P| ≤ H^{N/2 − ε}, where N/2 = (d + 1)(d + 2)/4. The window is nonempty for d ≥ 5
(2d < (d + 1)(d + 2)/4 iff d² − 5d + 2 > 0).

*Proof.* Every f ∈ Ω_H is irreducible (smooth closure). Send f to one of its zeros in the window. By Corollary 2.2 each
P has at most two preimages. The number of P with |P| ≤ Y is (2Y + 1)². With Y = H^{N/2 − ε} this is O(H^{N − 2ε}).

Passing to all f: write f = k f′ with f′ primitive; f has a window zero iff f′ does, and f ∈ E_H iff f′ is singular.
Fix K_0 ≥ 1. (i) f with ht(f′) ≥ H/K_0: then k ≤ K_0, and f′ ranges over primitive non-exceptional polynomials of
height ≤ H with a window zero (the threshold C_d H^{2d} is the one for height H, valid for all of them), at most
2(2Y + 1)² of them by Corollary 2.2; so at most 2K_0(2Y + 1)² such f. (ii) f with ht(f′) < H/K_0: at most
Σ_{h < H/K_0} C h^{N−1}·(2H/h + 1) ≤ C′H^N K_0^{1−N} of them. (iii) f ∈ E_H: O(H^{N−1}). Letting K_0 → ∞ slowly gives
density 0. □

**Corollary 2.4. PROVED.** For d ≥ 5 and every ε > 0, almost all random plane curves of degree d have no integer
zero P with |P| ≤ H^{(d+1)/2 − ε} or C_d H^{2d} < |P| ≤ H^{(d+1)(d+2)/4 − ε}. Consequently the solvable density
tends to 0 if and only if

  #{f ∈ Ω_H : f has an integer zero with |P| in [H^{(d+1)/2 − ε}, C_d H^{2d}] or |P| > H^{(d+1)(d+2)/4 − ε}} = o(H^N)

for some ε > 0.

(For d = 3, 4 only the first range is available and the open range is [H^{(d+1)/2 − ε}, ∞).)

## 3. Why the two methods stop where they do

- **Small range.** SZ's bound is a first moment: Σ_{|P| ≤ Y} P(f(P) = 0). For |P| = R ≥ H the per-point probability
  is ≍ H^{−d−1} in the worst case (conditioning on the d pure powers of the larger coordinate), and R² points per
  dyadic shell give R²H^{−d−1}, which is o(1) exactly up to R = H^{(d+1)/2}. Refining the per-point probability does
  not help by itself: P(f(P) = 0) = H^{−N}·#{c in the box : c(P) = 0} up to constants, and the lattice
  {c : c(P) = 0} has determinant ≍ |P|^d in dimension N − 1, so by Minkowski every P with |P| ≤ H^{(d+3)/2} lies on a
  nonzero curve of height ≤ H. A better first moment needs an average over P of the number of short vectors in these
  lattices, which is the original count again.
- **Window.** Uniqueness converts curves into points, and points are counted trivially, so the method stops at
  H^{N/2}. It starts at H^{2d}, and Lemma 2.1 is sharp up to constants already for d = 1 (two lines of height H meet
  at an integer point of size ≍ H² when their determinant is ±1).
- **First moment of the number of zeros is infinite.** E_H contains curves with infinitely many integer points
  (for example y − x^d ∈ E_H), and P(f = ±(y − x^d)) > 0, so E[#integer zeros] = ∞ for every H. Any first-moment
  argument must first remove E_H, as above.

## 4. Open

1. The middle range [H^{(d+1)/2}, H^{2d}] (all d ≥ 3), and everything beyond H^{(d+1)(d+2)/4}.
2. With any effective size bound |P| ≤ H^K for integer points on smooth curves outside E_H (such a bound, with a
   very large K, is announced in the literature: see IntegralPointsOnRandomPlaneCurvesByGenus), the tail beyond H^K
   disappears and only finitely many dyadic ranges remain; the window covers those up to H^{N/2} only.
3. The certificate question: a non-solvability certificate on a positive proportion of indefinite locally solvable
   curves. Not addressed beyond the remark that asymptotic lines with rational slope (which would give such
   certificates through the integrality of b·y − a·x) occur with density 0 by Hilbert irreducibility.

## 5. Sources

- Repository: SmallZerosAndTheIntegralHassePrincipleForRandomPolynomials (Theorem 3.1),
  IntegralPointsOnRandomPlaneCurvesByGenus (Theorem 3.2, context).
- C. L. Siegel (integral points on curves of positive genus): QUOTED.
- Schwartz–Zippel bound; Cauchy's root bound; resultants and Sylvester matrices: standard.
- Minkowski's theorem on successive minima: standard.
- Prior art: we found no statement of the solvable density of random plane curves; the uniqueness lemma is a
  standard resultant estimate, and we claim nothing beyond its use for the window.
