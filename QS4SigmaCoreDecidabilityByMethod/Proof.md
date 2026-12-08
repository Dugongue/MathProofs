# The (Σ) core of QS(4): decidable subfamilies, method by method

Status: written proof, not independently audited. Informal mathematics. No AI-produced
input relied on. Companion to `QS4SigmaCoreGenusCensus`; both sharpen the (Σ) core of
`QuadraticSystemsInFourUnknownsThreeHardCores` (Dugongue/MathProofs, commit `3fac23e`,
hereafter **[3C]**). We give the complete list of (Σ)-instances decided by each classical
effective method, with every conditional hypothesis named, and we separate the
**unconditional** subfamilies (Runge, Baker) from the ones conditional on a
Mordell–Weil-rank computation.

Throughout, `C ⊂ A^4` is a (Σ)-curve: geometrically irreducible, defined over `Q`,
nondegenerate closure `C̄ ⊂ P^4` of degree `d ∈ {6,7,8}` and geometric genus
`2 ≤ g ≤ 5`, with the census of `QS4SigmaCoreGenusCensus` (gonality `γ`, points at infinity
`C̄·H_∞`, `H_∞ = {x_0=0}`). Let `ν: X → C̄` be the smooth projective model of genus `g`.
Integer points of `C` are `X(Z)` in the sense: points of `X` whose image coordinates
`x_1,…,x_4 ∈ Z`. We repeatedly use that integrality in the `x_i` pulls back, along any
fixed non-constant rational map `X → Y` defined over a number field `k`, to
**`S`-integrality** on `Y` for an **effectively computable** finite set `S` of places of
`k` (the primes where the map or its inverse can have denominators, bounded by the
resultants of the defining equations — a Lemma-2/Lemma-3 ([3C]) style denominator bound).

## 1. Runge's method — unconditional, elementary

**Theorem 1 (Runge subfamily).** If the divisor at infinity `C̄·H_∞` splits into at least
two Galois orbits over `Q` (equivalently: it is not a single `Gal(Q̄/Q)`-orbit — in
particular whenever `C` has `≥ 2` rational points at infinity), then `X(Z)` is finite and
**effectively computable**, with an explicit height bound.

*Proof.* This is Runge's method in the sharp form of Bombieri (and Bombieri–Gubler,
*Heights in Diophantine Geometry*, Thm 9.6.5). For `S`-integral points over a number field
`k` with the divisor at infinity `D`, Runge's condition is

> `#{Galois orbits of the support of D over k}  >  |S|`.

Here `k = Q`, `S = {∞}` (true integer points, `|S| = 1`), and `D = C̄·H_∞`. The hypothesis
gives `#orbits ≥ 2 > 1`, so Runge applies. Concretely: partition the `∞`-points into two
Galois-stable nonempty groups `A ⊔ B`; choose functions `f_A, f_B ∈ Q(C̄)` with poles only
on `A`, resp. only on `B`, and no common pole. At an integer point `P`, at most one of
`f_A(P), f_B(P)` can be large archimedean-ly while the `x_i(P)` are integers, which bounds
`|P|` effectively (the two groups cannot both approach infinity along the same `S`-integral
point). The resulting bound is polynomial in the coefficients and small — Runge bounds are
the most benign in the subject. ∎

**Checkability.** The splitting of `C̄·H_∞` is decided algorithmically: eliminate to get the
degree-`d` divisor at infinity as the zero set of a one-variable resultant and factor it
over `Q`. So the Runge subfamily is an **explicit, decidable** subfamily of (Σ), cutting
across all genera `2…5` and all gonalities. It is exactly the subfamily where the geometry
at infinity is *reducible over Q*; the complementary (Σ)-instances have an irreducible
degree-`d` divisor at infinity and need a global method.

## 2. Baker's method I — hyperelliptic and superelliptic strata, unconditional

By the census (`QS4SigmaCoreGenusCensus`, Cor 6), the strata `(6,2), (7,2), (8,2)` and the
hyperelliptic members of `(7,3), (8,3), (8,4)` have gonality `γ = 2`: the unique `g^1_2` is
defined over `Q`, giving a model `y^2 = f(x)`, `f ∈ Q[x]`, `deg f = 2g+1` or `2g+2`,
squarefree.

**Theorem 2 (hyperelliptic subfamily, unconditional).** For every hyperelliptic (Σ)-curve,
`X(Z)` is finite and **effectively computable**, with no unproved hypothesis.

*Proof.* The affine coordinates `x_1,…,x_4` are rational functions of `(x,y)` with
denominators dividing an effectively computable `M ∈ Z` (clear denominators in the
birational map `C̄ ⇢ {y^2=f(x)}`, bounding `M` by resultants as in [3C] Lemma 2). Hence an
integer point of `C` gives an `S`-integral point of `y^2 = f(x)` over `Q`, where
`S = {∞} ∪ {p : p | M}` is finite and explicit. Baker's effective theorem for integral
points on hyperelliptic curves — Baker (1969), with the sharp `S`-integral and
number-field forms of Sprindžuk, Brindza, Bilu, Bugeaud, Győry (via linear forms in
logarithms and the *hyperelliptic / superelliptic equation* `y^2 = f(x)` with `f`
squarefree of degree `≥ 3`) — gives an effective upper bound `max(H(x), H(y)) ≤ B`, `B`
computable from `f` and `S`. Enumerate `|x| ≤ B`, test. Since `X(Z) ⊆` the pullback of
these `S`-integral points, `X(Z)` is decided. ∎

This covers **all genus-2 (Σ)-curves** `(6,2),(7,2),(8,2)` outright, and every hyperelliptic
curve in the higher strata. More generally any (Σ)-curve admitting a **superelliptic**
model `y^m = f(x)` over a number field (e.g. a cyclic trigonal curve, `m=3`) is decided by
the same theorem (Baker's superelliptic form). This is the largest unconditional slice
beyond Runge.

## 3. Baker's method II — Thue and S-unit shapes

Some (Σ)-curves reduce their integral-point problem to a **Thue equation** or an
**`S`-unit equation**, both effective by Baker. Two triggers:

**Theorem 3 (Thue shape).** Suppose the divisor at infinity is supported on a single point
`∞_0` of the smooth model `X` (e.g. `d = 3m` with one totally ramified place over `x_0=0`)
and `X` carries a function `t ∈ Q(X)` with a single pole at `∞_0` of order coprime to the
others, such that eliminating produces a binary form equation `F(s,t) = c`, `F ∈ Z[s,t]`
with `≥ 3` pairwise non-proportional linear factors over `Q̄`. Then `X(Z)` is finite and
effectively computable by Thue–Baker (input (Th) of [3C]).

*Sketch.* This is the mechanism already used in [3C] Lemma 3 for the rational surface
components; for a curve it fires when the model has few places at infinity and the integral
structure of two functions with controlled poles forces a binary-form identity. The number
of qualifying (Σ)-curves depends on the place structure at infinity, which the census does
not fix; we record it as a method, decidable on the subfamily where the elimination yields
such an `F`. ∎

**Theorem 4 (`S`-unit shape).** If `X \ ν^{-1}(C)` (the `∞`-fibre) together with the
ramification of a degree-`γ` map `φ: X → P^1` makes the integral points satisfy a unit
equation `u + v = 1` with `u, v` `S`-units in a computable number field (e.g. three
`Q̄`-points at infinity in "triangle" position, or a bielliptic structure reducing to the
`S`-unit equation on an elliptic quotient), then `X(Z)` is finite and effectively computable
by the Baker–Evertse–Győry effective theory of `S`-unit equations.

These two are the curve analogues of the surface mechanism of [3C] §2–3; they are
unconditional but apply only on the explicitly-checkable subfamilies where the elimination
produces the stated shape. They matter most for the trigonal `γ=3` strata, which frequently
reduce to Thue–Mahler or `S`-unit equations.

## 4. Chabauty–Coleman — conditional on a rank inequality (and on computing the rank)

Integer points lie among rational points: `X(Z) ⊆ X(Q)`. Chabauty–Coleman (CC) bounds the
**rational** points when the Mordell–Weil rank is small. Let `J = Jac(X)`, `r = rank J(Q)`.

**Theorem 5 (CC subfamily).** If `r < g`, then for a prime `p` of good reduction the `p`-adic
Coleman integrals of the `g − r`-dimensional annihilator of `J(Q)` in `H^0(X_{Q_p}, Ω^1)`
vanish on `X(Q)`, giving an effective finite superset of `X(Q)` (Coleman's bound
`#X(Q) ≤ #X(F_p) + 2g − 2` for `p > 2g` of good reduction), from which `X(Q)`, hence
`X(Z)`, is computed. Conditional on: (i) `r < g`, and (ii) the ability to **provably compute
`r`** and generators of a finite-index subgroup of `J(Q)` — which for these Jacobians is a
descent computation whose termination is guaranteed if `Ш(J/Q)[ℓ^∞]` is finite for one
usable `ℓ` (the same Sha-type hypothesis as the (Γ) core of [3C]).

**Rank profiles realised.** The QS(4) origin imposes **no** constraint on `r`: the Jacobian
of a (Σ)-curve of each genus `2,3,4,5` is a general abelian variety of that dimension
(the complete-intersection moduli dominate the relevant stratum of `A_g` for `g ≤ 5`), so
every rank `0 ≤ r` occurs. CC therefore fires exactly on the subfamily `{r ≤ g−1}`:
`r ≤ 1` for `(6,2)`; `r ≤ 2` for the genus-3 strata; `r ≤ 3` for `(8,4)`; `r ≤ 4` for the
canonical `(8,5)`. This subfamily is **not** decidable by inspection of the equations alone
(it is a rank condition), but it **is** decidable once the descent terminates; unconditional
termination of the descent is the Sha hypothesis. The practical reach is highest for `g=2`
(genus-2 CC is routine) and lowest for `g=5`.

## 5. Quadratic Chabauty — conditional on rank = g together with a Néron–Severi condition

When `r = g` the Coleman annihilator is `0` and CC says nothing. Quadratic Chabauty (qCC;
Balakrishnan–Dogra, and Balakrishnan–Dogra–Müller–Tuitman–Vonk) extends the method using
`p`-adic height pairings and the non-abelian (depth-2) Chabauty–Kim theory.

**Theorem 6 (qCC subfamily).** Suppose `r = g` and the Néron–Severi rank `ρ(J) ≥ 2`
(equivalently `NS(J)` has rank `> 1`, e.g. `J` has real multiplication, is a product/is
isogenous to one with extra correspondences, or `X` has a nontrivial automorphism). Then
depth-2 Chabauty–Kim produces a `p`-adic locally-analytic function vanishing on `X(Q)` whose
zero set is finite and effectively enumerable, deciding `X(Q) ⊇ X(Z)`. Conditional on:
(i) `r = g`; (ii) `ρ(J) ≥ 2` (checkable: it is an algebraic condition on `J`); (iii) the
Chabauty–Kim/Selmer-rank inequality `dim Sel_2 < g + ρ − 1` so the quadratic locus is
finite; (iv) provable computation of `r`, `ρ`, and the relevant `p`-adic heights (Sha-type
finiteness as in §4).

The genus-2 stratum `(6,2)` with `ρ(J) ≥ 2` is the best-developed case (bielliptic and
RM genus-2 qCC are implemented). Genus-3 qCC (plane quartics, `(7,3)/(8,3)`) is available.
Genus 4–5 qCC is at the current frontier and not a routine decision procedure; the
canonical `(8,5)` stratum with `r = 5` is effectively **out of present reach** by qCC.

## 6. Elliptic (covering) Chabauty — conditional on a rank inequality over a number field

**Theorem 7 (elliptic-Chabauty subfamily).** Suppose `X` admits a non-constant map
`φ: X → E` of degree `n` to an elliptic curve `E` over a number field `k` (e.g. `X`
bielliptic over `k`, or trigonal with an elliptic quotient), and `rank E(k) < [k:Q]`. Then
Bruin's covering ("elliptic") Chabauty determines the points of `E(k)` lying under
`X(Z)`, hence decides `X(Z)`. Conditional on: (i) existence of such `φ` (an algebraic
condition on `X`, checkable); (ii) `rank E(k) < [k:Q]`; (iii) provable computation of
`E(k)` (Sha-type finiteness for `E`, far weaker than for a `g≥2` Jacobian — elliptic
descent plus Cassels–Tate often settles it unconditionally for small conductor / CM).

This is the most *practical* conditional tool for the trigonal `γ=3` and bielliptic strata
`(7,3),(8,3),(8,4)`: a degree-3 map to `P^1` or a bielliptic involution frequently yields an
elliptic quotient of small rank, and then the method is nearly unconditional. It does **not**
reach the gonality-4 `(8,5)` stratum, which has no map to a curve of genus `≤ 1`.

## 7. The decidable map (summary)

| stratum (d,g,γ) | Runge (§1) | Baker (§2–3) | CC (§4) | qCC (§5) | ell.Chab (§6) |
|---|---|---|---|---|---|
| (6,2,2) | if ≥2 orbits ∞ | **always** (hyperell.) | r≤1 | r=2, ρ≥2 | if ell. quotient, rk<[k:Q] |
| (7,2,2) | if ≥2 orbits ∞ | **always** (hyperell.) | r≤1 | — | — |
| (7,3,2) | if ≥2 orbits ∞ | **always** (hyperell.) | r≤2 | — | — |
| (7,3,3) | if ≥2 orbits ∞ | Thue/S-unit shape | r≤2 | r=3, ρ≥2 | **typical** (trigonal) |
| (8,2,2) | if ≥2 orbits ∞ | **always** (hyperell.) | r≤1 | — | — |
| (8,3,·) | if ≥2 orbits ∞ | if hyperell./shape | r≤2 | r=3, ρ≥2 | if ell. quotient |
| (8,4,·) | if ≥2 orbits ∞ | if hyperell./shape | r≤3 | r=4, ρ≥2 (hard) | if bielliptic/trigonal |
| (8,5,4) | if ≥2 orbits ∞ | — | r≤4 | r=5 (out of reach) | — |

**Reading of the map.**
- **Unconditional coverage:** Runge (any stratum with reducible `∞`-divisor) ∪ all
  hyperelliptic strata (all genus-2, i.e. `(6,2),(7,2),(8,2)`, plus hyperelliptic members
  elsewhere) ∪ the Thue/`S`-unit-reducible trigonal instances. In particular **every
  genus-2 (Σ)-curve is decided unconditionally** (Baker), and every (Σ)-curve with ≥2
  Galois orbits at infinity is decided unconditionally (Runge).
- **Conditional on a provable rank computation (⇐ Sha-finiteness of the relevant
  Jacobian/quotient):** CC (`r<g`), qCC (`r=g, ρ≥2`), elliptic Chabauty (elliptic quotient
  of rank `< [k:Q]`). Each gives a genuine *decision* on its subfamily once the rank is
  known; the only non-algorithmic ingredient is unconditional termination of the descent,
  i.e. the same Sha hypothesis that conditions the (Γ) core of [3C].
- **The residual hard kernel:** the smooth canonical **(8,5,4)** stratum with `r ≥ 5` (so
  CC fails) and no useful extra structure (qCC out of present reach, no elliptic quotient,
  not hyperelliptic, `∞`-divisor irreducible so no Runge). This is exactly the stratum that
  needs the abc / effective-Mordell input of the companion `QS4SigmaCoreAbcEffectiveMordellSiegel`.

## 8. What is and is not proved

- **Proved (unconditional).** Runge decides the ≥2-orbit subfamily (Thm 1); Baker decides
  every hyperelliptic/superelliptic (Σ)-curve, hence all genus-2 strata (Thm 2); Thue and
  `S`-unit reductions decide their explicit subfamilies (Thm 3–4).
- **Proved conditionally (hypotheses named at each theorem).** CC on `{r<g}` (Thm 5), qCC on
  `{r=g, ρ≥2, Selmer inequality}` (Thm 6), elliptic Chabauty on `{elliptic quotient of rank
  < [k:Q]}` (Thm 7) — each additionally needing a provable rank computation (Sha-type
  finiteness).
- **Not claimed.** Any unconditional decision of the `(8,5)` canonical stratum of high rank,
  nor general effective Siegel in genus `≤ 5`. That stratum is isolated here and handed to
  the abc companion.
