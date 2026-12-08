# Free divisibility conditions and the sign barrier for Pell tori over polynomial rings

Written proof, not independently audited.

## 0. Setting and notation

k = Q̄ or C, K = k(z). Systems have coefficients in Z[z]; "fibre dimension" is the dimension of the generic fibre over K
of the zero set. T_n, U_n are the Chebyshev polynomials (T_n(cos θ) = cos nθ, U_{n−1}(cos θ) = sin nθ / sin θ), with
T_{−n} = T_n, U_{−n−1} = −U_{n−1}, U_{−1} = 0, U_0 = 1.

For a non-zero integer β, the scaled Pell torus is T_β : a² − z(z − β)b² = 1, with t = (2z − β)/β and b̃ = (β/2)b, so
that a² − (t² − 1)b̃² = 1. Its polynomial points are ±(T_n(t), U_{n−1}(t)), n ∈ Z (Denef), and the normalisation
(z − β) | (a − 1) selects the sign +. The integer n is the index. (Repository package
PellExponentialLinksOverPolynomialRings, Lemmas 2.1–2.2: the index is the value (β/2)b(β); Pell values X_n(m) = T_n(m),
Y_n(m) = U_{n−1}(m) appear at split points.)

All tori below with the same β are said to have the same shape. The products package (ProductsOfPellToriOverPolynomialRings,
Theorem 1) already uses ν tori of one shape.

## 1. Divisibility between indices costs no fibre dimension

**Lemma 1.1 (Chebyshev divisibility).** For integers N, M: U_{N−1}(t) divides U_{M−1}(t) in k[t] iff N | M (with the
convention 0 | M iff M = 0).

*Proof.* N = 0: U_{−1} = 0 divides only 0 = U_{M−1}, i.e. M = 0. N = ±1: U_0 = 1 and U_{−2} = −1 divide everything, and
±1 | M always. |N| ≥ 2: U_{|N|−1} has the |N| − 1 simple roots cos(jπ/|N|), 1 ≤ j ≤ |N| − 1, and U_{N−1} = ±U_{|N|−1}.
If M = 0 both sides hold. Otherwise U_{M−1}(cos θ) = sin Mθ / sin θ, which vanishes at θ = jπ/|N| (where sin θ ≠ 0) for
all j iff it vanishes at j = 1 (j = 1 gives |N| | M, and then every j works) iff N | M. Simple roots of the divisor
make "vanishes at every root" equivalent to divisibility. ∎

**Lemma 1.2 (linear forms are polynomial).** For every integer linear form L(n) = c₀ + Σ c_i n_i there is a polynomial
G_L ∈ Z[t, a_1, b̃_1, …, a_r, b̃_r] with G_L(t, T_{n_1}, U_{n_1−1}, …) = U_{L(n)−1}(t) and F_L with
F_L(…) = T_{L(n)}(t), for all n ∈ Z^r.

*Proof.* (T_n, U_{n−1}) is the image of n under the group isomorphism Z → {units of norm 1 of k[t][√(t²−1)]} modulo ±,
n ↦ T_n + √(t²−1)U_{n−1} = (t + √(t²−1))^n. Products give the addition law
T_{m+n} = T_mT_n + (t² − 1)U_{m−1}U_{n−1}, U_{m+n−1} = T_mU_{n−1} + U_{m−1}T_n; inversion is (T_n, −U_{n−1}); the
constant term c₀ uses the fixed point (T_{c₀}, U_{c₀−1}) ∈ Z[t]². Composing gives G_L, F_L with integer coefficients. ∎

**Theorem 1 (free divisibility).** Let r tori of one shape β carry indices n_1, …, n_r (normalised as above). For any
integer linear forms L, L′, adding the condition

  G_{L′}(t, a, b̃) · q = G_L(t, a, b̃)   (q a new unknown)

to a system does not change its fibre dimension, and on polynomial points it imposes exactly L′(n) | L(n). In particular
n_j | L(n) (take L′ = n_j, G_{L′} = b̃_j) is free.

*Proof.* On polynomial points the condition says U_{L′(n)−1}(t) divides U_{L(n)−1}(t) in k[t] (q is then the quotient,
which lies in Q[t]); by Lemmas 1.1–1.2 this is L′(n) | L(n). Fibre dimension: over K, on the open set G_{L′} ≠ 0, q is
determined, so that part of the zero set has the dimension of the old system. The rest lies over the hypersurface
G_{L′} = 0 of the old zero set (dimension ≤ d − 1 if the old fibre dimension is d and G_{L′} does not vanish on a
component; if it vanishes identically on a component, the new condition there is G_L = 0, again a proper closed subset
unless G_L also vanishes identically) with q free, so it has dimension ≤ d. Hence the generic fibre dimension stays d.
(If G_{L′} vanishes identically on a top-dimensional component, L′(n) = 0 identically on it and the condition is
L(n) = 0 there, consistent with 0 | L iff L = 0.) ∎

Several such conditions can be imposed at once, each with its own quotient unknown, for the same reason.

**Corollary 1.3.** Let ν_div be the least r such that there is no algorithm deciding integer solvability of finite
systems consisting of polynomial equations P(n_1, …, n_r) = 0 and conditions L′(n) | L(n) with L, L′ integer linear
forms. Then the least undecidable fibre dimension μ over k[z] satisfies μ ≤ ν_div ≤ ν (ν as in the earlier package:
the least undecidable number of integer unknowns). Concretely: if an integer system in ν unknowns contains an unknown q
that occurs only in one equation of the form q·L′(n) = L(n), it can be realised in fibre dimension ν − 1.

*Proof.* Base equations at z = β as in the products package (they live in the same shape), divisibilities by Theorem 1.
For the second sentence, eliminating q gives L′(n) | L(n) (when L′(n) = 0 the equation forces L(n) = 0 and q is free,
which matches 0 | L). ∎

The second sentence is a criterion; we have not checked whether the published 11-unknown or the preprint 9-unknown
equations have an unknown of this form. The final single equations of such constructions are sums of squares of
many equations, so the structure would have to be traced through the construction.

**Consequence for degrees.** If L′(n) | L(n) with L(n) ≠ 0 then |L′(n)| ≤ |L(n)| (degree of the divisor ≤ degree of the
dividend). So the free predicate carries absolute-value inequalities, but only together with divisibility.

## 2. The sign barrier

The torus involution (a, b) ↦ (a, −b) sends index n to −n. The earlier package asked for a "sign-free" way to force an
index to be ≥ 0 without extra fibre dimension (that would turn natural-number bounds into fibre-dimension bounds).

**Lemma 2.1 (divisibility is sign-blind).** The predicate L′(n) | L(n) is invariant under L′ ↦ −L′ and under L ↦ −L.
For L′ = n_j it is invariant under the involution of the j-th torus.

*Proof.* N | M iff −N | M iff N | −M. ∎

**Theorem 2 (no one-index positivity gadget).** Fix one torus with index n. Let S ⊆ Z be the set of n satisfying a finite
conjunction of conditions, each of one of the following kinds:
- (a) fixed-modulus conditions: (z − c)^e divides a polynomial in z, a, b with coefficients in Z̄[z] (values and jets at
  fixed points c ∈ Q̄, ramified or split);
- (b) moving-modulus Chebyshev conditions: (αn + β′) | (γn + δ) for integers α, β′, γ, δ (Theorem 1 with one index).

If S contains every n ≥ n₀ for some n₀, then S = Z. In particular S ≠ N, and no such gadget forces n ≥ 0.

*Proof.* (a) At a fixed point c, a, b and their z-derivatives up to order e − 1 are polynomials in n, λ^n and λ^{−n},
where λ = m + √(m² − 1), m = (2c − β)/β (for m = ±1, i.e. at the ramified points, they are polynomials in n alone,
since T_n(±1), U_{n−1}(±1) and all their derivatives are polynomial in n up to the sign (±1)^n). Hence each condition
says E(n) = 0 for an exponential polynomial E(n) = Σ_μ p_μ(n) μ^n with finitely many distinct non-zero algebraic bases μ
(a factor (−1)^n is just the base μ = −1). The functions n ↦ n^a μ^n, for distinct non-zero μ and a ≥ 0, are
linearly independent as functions on {n₀, n₀ + 1, …} (standard: the sequence E(n) satisfies the linear recurrence with
characteristic polynomial Π_μ (X − μ)^{deg p_μ + 1}, and its representation by the p_μ is unique). So if E vanishes for
all n ≥ n₀, every p_μ is the zero polynomial and E vanishes on all of Z.

(b) If α = 0: β′ | (γn + δ) is periodic in n, so it holds for all n if it holds for all large n. If α ≠ 0: from
(αn + β′) | (γn + δ) we get (αn + β′) | Δ with Δ = αδ − β′γ. If Δ ≠ 0 only finitely many n qualify, contradicting
"all large n". If Δ = 0 then γn + δ = (γ/α)(αn + β′), and for large n (αn + β′ ≠ 0) divisibility means γ/α ∈ Z; then
it holds for every n (when αn + β′ = 0 also γn + δ = 0, and 0 | 0).

A conjunction of conditions each of which, holding for all large n, holds for all n, has the same property. ∎

**Remark (where a gadget would have to live).** Theorem 2 says positivity cannot be read off one index by fixed points
or by Chebyshev moving moduli. A sign-free gadget would need either another index (costing fibre dimension, unless it is
shared with the equation being encoded) or a moving modulus that is not of Chebyshev-linear type (a divisor polynomial
not of the form G_{L′}). For moduli of the form G_{L′} with several indices, Lemma 2.1 shows they cannot separate n_j
from −n_j when the dividend is fixed. We do not have a no-go for general moving moduli; the question stays open in that
generality.

## 3. Fibre dimension two with divisibility

The package PellToriFibreDimensionTwoDecidable decides fibre dimension 2 for base equations, links and split equations
(conditional on an announced effective Siegel theorem, unconditional in the cases of its Theorem 2). Divisibility
conditions (Theorem 1) need two tori of the same shape; then the links are trivial (m = 1 at the common ramified point:
X_n(1) = 1, Y_n(1) = n), so a same-shape fibre-dimension-2 system consists of base equations, split equations and
divisibilities L′(n) | L(n).

**Proposition 3.** For two tori of the same shape, systems of base equations, split equations without jets, and
divisibility conditions are decidable, under exactly the hypotheses of the companion package's Theorem 1 (announced
effective Siegel for hyperbolic base-curve components of genus ≥ 2; unconditional when those components have genus ≤ 1).

*Proof.* By the companion package (Lemma A for base and split conditions, Lemma D for intersections; used as cited),
the solution set of the base and split equations is a computable finite union of elementary sets: points, full
congruence classes, (Poly) families (f(s), g(s)) with f, g ∈ Q[s] and s in a parameter set (finite union of points and
half-progressions), and (Pell) families. No (Graph) families arise, because graphs come only from links. We show that a
finite conjunction of divisibility conditions A(n) | B(n) (A = L′, B = L, linear forms) is decidable on each elementary
set.

- Points: evaluate.
- Congruence classes {n ≡ a mod M} (and lines with rational slope from split equations, which are cosets): writing
  n = a + M·u with u ∈ Z² (or u ∈ Z), the conditions become divisibilities between linear forms in the integer
  parameters. Existential sentences of (Z, +, |) are decidable (L. Lipshitz, The Diophantine problem for addition and
  divisibility, Trans. AMS 235 (1978); used as cited).
- (Poly): A(s) = A(f(s), g(s)), B(s) are in Q[s], integer-valued on the parameter set. If A is constant, A(s) | B(s) is
  periodic in s (B has rational coefficients with bounded denominators). Otherwise, choose c ∈ Z_{>0} and Q, R ∈ Z[s] with
  cB = QA + R, deg R < deg A. If R ≠ 0, A(s) | B(s) implies A(s) | R(s), hence |A(s)| ≤ |R(s)| or R(s) = 0, which bounds
  |s| effectively apart from the finitely many roots of R. If R = 0, then for A(s) ≠ 0 the condition is c | Q(s), periodic
  in s. So each condition is "finite computable set, or periodic up to a finite computable set", and conjunctions of such
  are decidable on half-progressions.
- (Pell): the family is n = Φ(x_s, y_s), an affine-linear image of the orbit x_s + √D y_s = ω η^s of a norm equation
  x² − Dy² = c (D > 0 not a square, η a unit of infinite order). A and B become affine-linear forms
  A = α x + β y + γ, B = α′ x + β′ y + γ′ in (x_s, y_s). As s → +∞, (x_s, y_s) grows exponentially in the direction
  (√D, ±1) (sign fixed by the orbit), and as s → −∞ in the other direction. If α = β = 0, A is constant and the
  condition is periodic in s (linear recurrences modulo a fixed integer are periodic). Otherwise α√D ± β ≠ 0 and
  B/A → ℓ_± = (α′√D ± β′)/(α√D ± β), with an explicit exponential rate. If ℓ_± is irrational, B/A is an integer for only
  finitely many s in that tail, and the bound on s is effective. If ℓ_± = p/q is rational, then α′ = ℓα and β′ = ℓβ
  (√D is irrational), so qB = pA + qc₀ with c₀ = γ′ − ℓγ; then A | B implies A | q c₀, so finitely many s if c₀ ≠ 0,
  and if c₀ = 0 the condition is "A = 0 or p/q ∈ Z", i.e. all s or finitely many. Again each condition is finite or
  periodic up to a finite set, on each tail.

All bounds are effective, so the procedure decides the system. ∎

Jets at split points produce terms such as n·Y_n(m) (derivatives of Chebyshev polynomials); we have not checked that
the companion classification covers them together with divisibility, so they are excluded from Proposition 3.

## 4. What is not settled

1. Undecidability of the Pell-exponential language (with or without the free divisibilities) in fewer than 9 integer
   unknowns. Corollary 1.3 gives a criterion for saving one unknown; we have not traced it through any published
   construction.
2. A sign-free positivity gadget using several indices or general moving moduli. Theorem 2 excludes one-index gadgets
   built from fixed points and Chebyshev moduli.
3. Fibre dimension 3 with divisibilities: it contains, for example, equations P(n_1, n_2, n_3) = 0 together with
   n_1 | n_2 at no extra cost.

## 5. References

- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
- L. Lipshitz, The Diophantine problem for addition and divisibility, Trans. AMS 235 (1978) (used as cited).
- T. J. Rivlin, Chebyshev Polynomials (standard facts on zeros and composition of Chebyshev polynomials).
- Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021); On Hilbert's tenth problem over the
  integers with few unknowns, arXiv:2609.01594 (preprint, abstract only).
- Same repository: PellExponentialLinksOverPolynomialRings, ProductsOfPellToriOverPolynomialRings,
  PellToriFibreDimensionTwoDecidable, FixedBaseExponentialEquationsAndPellToriDecidability.

## 6. Weakest steps

1. Proposition 3 relies on the companion classification of fibre-dimension-2 solution sets (used as cited, conditional
   as there) and on the claim that split equations between same-shape tori give only cosets.
2. Theorem 1's fibre-dimension count on the locus G_{L′} = 0 is argued component by component, briefly.
