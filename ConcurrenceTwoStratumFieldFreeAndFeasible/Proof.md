# The concurrence-two stratum is field-free, first-order and feasibly provable — proofs

Informal mathematics, self-checked once, not independently audited. No step uses an
AI-produced result.

## 0. Models and the invariant

**Incidence model.** An instance is a finite incidence structure `S = (P, L, I)`,
`I ⊆ P × L`. A *realisation over a field K* is a pair of injective maps
`P → P²(K)`, `L → P²(K)^∨` such that `p ∈ ℓ ⟺ (p, ℓ) ∈ I` (incidences and non-incidences
both prescribed). `S` is a *partial linear space* (PLS) if two distinct lines share at most
one point (equivalently two distinct points lie on at most one common line).

**Matroid model.** An instance is a simple rank-3 matroid `M`; its *lines* are the rank-2
flats with at least three points. A realisation over `K` is an injective map
`E(M) → P²(K)` whose collinear triples are exactly the triples contained in a line of `M`
(and not all points collinear).

**Concurrence degree.** For a point `p`, `d(p)` = number of lines through `p`. The base
packages' "concurrence degree" of an instance is `max_p d(p)`; the stratum `MT_{≤2}` is
`max_p d(p) ≤ 2`, i.e. `τ = 0` where `τ` = number of points with `d(p) ≥ 3`.
Write `n_i` = number of points with `d(p) = i` (`i = 0, 1, 2`) and
`N(S) = |L| + n_1 + 2 n_0`.

## 1. The tangent-line realisation

For `a ∈ K` put

```
ℓ_a = (1, a, a²)          (the line X + aY + a²Z = 0),
p_{xy} = (xy, −(x+y), 1)  for x ≠ y in K.
```

**Lemma 1.1 (exact incidence).** `p_{xy} ∈ ℓ_a ⟺ a ∈ {x, y}`.
*Proof.* `xy − a(x+y) + a² = (a − x)(a − y)`, and `K` has no zero divisors. ∎

**Lemma 1.2 (injectivity).** `ℓ_a = ℓ_b ⟺ a = b` (second coordinates of normalised
vectors); and `p_{xy} = p_{uv} ⟺ {x, y} = {u, v}`.
*Proof.* Both points are normalised with last coordinate 1, so equality means
`xy = uv` and `x + y = u + v`. Then `(x − u)(x − v) = x² − (u+v)x + uv = x² − (x+y)x + xy = 0`,
so `x ∈ {u, v}`, and `y` is the other root. ∎

No characteristic restriction is needed (in characteristic 2 the lines `ℓ_a` are not
concurrent: a common point `(X, Y, Z)` would give `X + aY + a²Z = 0` for three values of
`a`, forcing `X = Y = Z = 0`).

## 2. Theorem A (incidence model)

> **Theorem A.** Let `S` have `τ(S) = 0`.
> (i) If `S` is realisable over some field then `S` is a PLS.
> (ii) If `S` is a PLS and `|K| ≥ N(S)`, then `S` is realisable over `K` by the explicit
>      tangent-line realisation of §1.
> (iii) Hence over every infinite field `K`: `S` realisable over `K` ⟺ `S` is a PLS. The
>      answer does not depend on `K`.
> (iv) Over `ℚ` the realisation has integer coordinates of absolute value `≤ N(S)²` and is
>      computable in logarithmic space from `S`.

*Proof.* (i) Two distinct lines of `P²(K)` meet in exactly one point, so two distinct
prescribed lines cannot both contain two distinct prescribed points.

(ii) Choose distinct parameters in `K`: one parameter `a_ℓ` per line `ℓ ∈ L`, one fresh
parameter `s_p` per point with `d(p) = 1`, two fresh parameters `s_p, s'_p` per point with
`d(p) = 0`; this needs `N(S)` distinct elements. Map `ℓ ↦ ℓ_{a_ℓ}`, and

- `d(p) = 2`, `p` on `ℓ, ℓ'`: `p ↦ p_{a_ℓ a_ℓ'}`;
- `d(p) = 1`, `p` on `ℓ`: `p ↦ p_{a_ℓ s_p}`;
- `d(p) = 0`: `p ↦ p_{s_p s'_p}`.

Lines are distinct by Lemma 1.2. Each point is assigned an unordered pair of parameters,
and distinct points get distinct pairs: for `d = 2` because `S` is a PLS (two points on the
same two lines would make those lines share two points), and in the other cases because the
pair contains a fresh parameter used nowhere else. So points are distinct (Lemma 1.2). By
Lemma 1.1, `p_{xy}` lies on the prescribed line `ℓ_{a_ℓ}` iff `a_ℓ ∈ {x, y}`, which is
exactly the prescribed incidence (fresh parameters are not line parameters). ∎(ii)

(iii) is (i) + (ii). (iv) Take the parameters `1, …, N(S)`. The coordinates are
`ab ≤ N²`, `a + b ≤ 2N`, `a² ≤ N²`. Each coordinate is a product or sum of two
`O(log N)`-bit numbers indexed by the input, so the map is logspace computable. ∎

**Corollary A.1 (realisation space).** For a PLS with `τ = 0` and any infinite `K`, the
realisation space is a nonempty Zariski-open subset of
`(P²)^{∨ L} × (P¹-bundle)^{n_1} × (P²)^{n_0}`: choose the lines (distinct), then each
degree-2 point is forced, each degree-1 point is a free point of its line, each degree-0
point is free; all remaining conditions (distinctness, non-incidence) are open, and the
set is nonempty by (ii). Hence it is irreducible, `K`-rational, of dimension
`2|L| + n_1 + 2 n_0` before the `PGL_3`-quotient. ∎

## 3. Theorem B (matroid model)

> **Theorem B.** Every simple rank-3 matroid `M` with `τ(M) = 0` (and `n = |E(M)|`) is
> realisable over every field `K` with `|K| > N(M) + n³`, in particular over every infinite
> field. Over `ℚ` a realisation with integer coordinates of absolute value
> `≤ (N(M) + n³)²` is computable deterministically in polynomial time.

*Proof.* Use the same assignment with indeterminate parameters. Incidences and
injectivity are as in Theorem A (a simple rank-3 matroid is a PLS for its lines). The extra
requirement is that a triple `{p, q, r}` not contained in a line of `M` is not collinear.
Write `p = p_{ab}`, `q = p_{cd}`, `r = p_{ef}` and

```
D = det [[ab, a+b, 1], [cd, c+d, 1], [ef, e+f, 1]].
```

*Claim: `D ≢ 0` as a polynomial in the parameters.* Fresh parameters occur in exactly one
point. Case 1: some parameter, say `f`, occurs in exactly one of the three pairs. Then
`p, q` do not depend on `f`, and `r = p_{ef} = f·(e, −1, 0) + (0, −e, 1)` traces the line
`ℓ_e` minus one point as `f` varies. If `D ≡ 0` then `ℓ_e` is contained in the line through
`p, q` (which is a line since `p ≠ q`),
so `p, q ∈ ℓ_e`, i.e. `e` occurs in both other pairs; then `e` occurs in all three pairs,
`e` is a line parameter (it occurs more than once), and `p, q, r` lie on the matroid line
with parameter `e` — excluded. Case 2: every parameter occurs in at least two pairs. Six
slots, so at most three parameters. If one occurs in all three pairs the triple lies on its
line (excluded as before). Otherwise the pairs are `{a,b}, {b,c}, {c,a}` with `a, b, c`
distinct: the three points are the vertices of the triangle cut out by `ℓ_a, ℓ_b, ℓ_c`,
which are not concurrent by Lemma 1.1, so the vertices are not collinear and `D ≢ 0`. ∎(claim)

*Choosing values.* There are at most `n³/6` polynomials `D`, each of degree `≤ 2` in any
single variable (a variable occurs in at most two rows, linearly in each), plus at most
`N²/2` distinctness conditions `x ≠ y`. Assign parameters one at a time keeping every
condition a nonzero polynomial: if `F(X, rest) ≢ 0` has degree `≤ 2` in `X`, fix a monomial
of `rest` with a nonzero coefficient polynomial in `X`; at most 2 values of `X` kill that
coefficient, so at most 2 values make `F(α, rest) ≡ 0`. A distinctness condition excludes
at most one value. So at each step at most `n³/3 + N` values are forbidden, and any field
with more than `N + n³` elements (or the integers `1, …, N + n³` over `ℚ`) supplies an
admissible value. At the end every condition is a nonzero constant. The search is
polynomial-time over `ℚ`. ∎

(Check of the parametrisation in Case 1: `p_{ef} = (ef, −(e+f), 1)` is affine-linear in
`f` with direction `(e, −1, 0)`, which is the point `ℓ_e ∩ {Z = 0}`; so the image of
`f ↦ p_{ef}` is `ℓ_e` minus that point.)

## 4. Theorem C (complexity)

> **Theorem C.** On the stratum `τ = 0`:
> (i) incidence model: realisability over any infinite field is first-order definable on
>     the incidence structure (the PLS axiom), hence in DLOGTIME-uniform `AC⁰`; a witness is
>     produced in logarithmic space;
> (ii) matroid model: the answer over any infinite field is always "yes"; a witness is
>     produced in polynomial time;
> (iii) over a finite field `F_q`: incidence model realisable if PLS and `q ≥ N`;
>     unrealisable if `|L| > q² + q + 1` or `|P| > q² + q + 1`; matroid model realisable
>     if `q > N + n³`.

Immediate from Theorems A and B. In particular no arithmetic of the base field is
consulted: the stratum is decidable uniformly in `K`, and identically over `ℚ`, `ℝ`, `ℂ`,
number fields, `ℚ_p`, `F_q((t))`, `F_q(t)`, `ℚ^ab`, `ℚ^tr`, … .

## 5. Theorem D (feasible provability)

> **Theorem D.** Formalise incidence structures and rational points by binary strings in
> the language of Cook's `PV`. Then `PV_1` (hence also `S¹₂`, which is `∀Σ^b_1`-conservative
> over it) proves
>
> `∀S [ τ(S) = 0 → ( PLS(S) ↔ ∃R ≤ t(S) Real_ℚ(S, R) ) ]`
>
> where `t` is a polynomial size bound, and the `→` direction is witnessed by the explicit
> `PV` function of §2.

*Proof sketch.* `→`: the witness function `S ↦ R(S)` is polynomial-time; `Real_ℚ(S, R(S))`
is a conjunction of polynomially many identities and non-identities between integers built
from the parameters. Each incidence is the identity `(a − x)(a − y)` evaluated
(Lemma 1.1), each non-incidence and distinctness uses "a product of nonzero integers is
nonzero" and the root argument of Lemma 1.2. These are open (quantifier-free) facts about
`ℤ` provable in `PV_1`, and the universal closure over all instances follows by
`PV`-induction on notation (polynomial induction) over the list of objects.
`←`: if two distinct prescribed lines shared two distinct prescribed points `p ≠ q`, both
line vectors would be orthogonal to `p` and `q`, hence proportional to the cross product
`p × q ≠ 0` (an explicit polynomial identity, `ℓ·p = ℓ·q = 0 ⇒ ℓ ∧ (p × q) = 0`), so the
lines coincide — contradicting injectivity. Again an open identity over `ℚ`. ∎

So the decidability of the base stratum `MT_{≤2}` is provable in bounded arithmetic, with
an explicit polynomial-time realiser; this is the feasible-proof question of the brief,
answered positively at the weakest standard level (`PV_1`).

## 6. Corrections to the base packages

**(a) "Degree ≤ 2 residual system ⇒ decidable" is false as a general statement.** Every
Diophantine system is equivalent, by introducing new variables for products (Skolem), to a
system of equations of degree `≤ 2`; so systems of quadrics over `ℤ` are HTP-complete and
over `ℚ` are as hard as `H10(ℚ)`. Moreover, in the incidence presentation every incidence
`p · ℓ = 0` is bilinear (degree 2) at every concurrence degree; the cubic concurrence
determinant only appears after eliminating the point. The decidability of `MT_{≤2}` is
therefore not a consequence of "equations of degree ≤ 2", but of Corollary A.1: at
`τ = 0` the realisation space is an open subset of a rational tower, nonempty iff the PLS
axiom holds. No conic or quadric arithmetic, no Hasse principle, is involved.

**(b) The resolution hypothesis is not needed.** The base master-theorem package proves
`MT_{≤2}` decidable over `F_q((t))` conditionally on embedded resolution in
characteristic `p` (via Denef–Schoutens). Theorem C(i) decides it over every field with
the same first-order test and no hypothesis. The base statement "resolution buys
decidability exactly up to degree 2" should be replaced by: the degree-`≤ 2` stratum is
decidable outright, uniformly in the field, in `AC⁰`.

**(c) The undecidable stratum needs more than concurrence degree 3.** A single point of
concurrence degree 1000 does not create hardness (companion package
`TriplePointSlicewiseRealisability`): what is needed is an unbounded *number* of points of
degree `≥ 3`.

## 7. Conditional-dependency map

Everything above is unconditional and self-contained. Cited only for comparison: Skolem's
degree reduction; the base packages (`f85aaa9`, `aa09927`) for the statements being
corrected; Nazir–Yoshinaga (arXiv:1009.0202) for the related class of inductively
connected line arrangements, whose realisation spaces are connected. The rationality of the
`τ = 0` realisation space (Corollary A.1) is elementary and presumably folklore; what is
added here is the explicit integral witness, the uniform first-order test, the finite-field
bounds and the bounded-arithmetic proof.
