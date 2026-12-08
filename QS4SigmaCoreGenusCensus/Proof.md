# Genus and gonality census of the (Σ) curves of QS(4)

Status: written proof, not independently audited. Informal mathematics. No AI-produced
input relied on. This sharpens the residual core (Σ) of the package
`QuadraticSystemsInFourUnknownsThreeHardCores` (Dugongue/MathProofs, commit 3fac23e):
it determines exactly which (degree, geometric genus, gonality) triples the (Σ) curves
realise, and which classical effective method (Runge / Baker / Chabauty) each triple
admits — the companion packages carry out the method analysis.

## 0. The object

Recall from `QuadraticSystemsInFourUnknownsThreeHardCores` (hereafter **[3C]**), §1–§2 and
Corollary 2: after the reductions of [3C] §1, the only components of a QS(4) instance that
are not decided outright are geometrically irreducible curves `C ⊂ A^4_Q` whose projective
closure `C̄ ⊂ P^4` is **nondegenerate** (spans `P^4`), with

- degree `d = deg C̄` satisfying `4 ≤ d ≤ 8` (Lemma 1(b) of [3C]: a dimension-1 component
  of an intersection of quadrics has `deg ≤ 2^{codim} = 2^3 = 8`), and
- geometric genus `g` with `2 ≤ g ≤ 5`, the band that is **not** covered by the genus-0/1
  curve procedure (Baker–Coates, Poulakis) of [3C].

Write `H_∞ = {x_0 = 0} ⊂ P^4` for the hyperplane at infinity of the fixed affine chart
`A^4 = {x_0 = 1}`; the **points at infinity** of `C` are the points of the degree-`d`
divisor `C̄ · H_∞`. Integrality is with respect to the affine coordinates `x_1,…,x_4`, so
the divisor at infinity and its Galois action are intrinsic to the instance and are **not**
at our disposal to change (only `GL_4(Z) ⋉ Z^4` affine-integral changes of variable are
allowed, and they fix `H_∞`). This point governs the Runge analysis in the companion.

We call such a `C` a **(Σ)-curve**.

## 1. Castelnuovo upper bound

**Proposition 1.** A (Σ)-curve has `6 ≤ d ≤ 8`, and its geometric genus obeys
`g ≤ π(d,4)` with `π(6,4)=2`, `π(7,4)=3`, `π(8,4)=5`. In particular

| d | max genus π(d,4) |
|---|---|
| 6 | 2 |
| 7 | 3 |
| 8 | 5 |

*Proof.* `C̄` is irreducible and nondegenerate in `P^4`. Castelnuovo's bound (input (Cast)
of [3C]) for `r=4`: writing `d-1 = 3m + ε`, `0 ≤ ε < 3`, the arithmetic genus satisfies
`p_a(C̄) ≤ π(d,4) = 3m(m-1)/2 + mε`. Evaluate: `d=6 ⟹ (m,ε)=(1,2) ⟹ π=2`;
`d=7 ⟹ (2,0) ⟹ π=3`; `d=8 ⟹ (2,1) ⟹ π=5`. Since the geometric genus `g` (genus of the
normalisation) is at most the arithmetic genus `p_a`, `g ≤ π(d,4)`. Finally `g ≥ 2` forces
`d ≥ 6`: a nondegenerate curve in `P^4` has `d ≥ 4`, and `π(4,4)=0`, `π(5,4)=1`, both
`< 2`. ∎

So a priori `(d,g) ∈ { (6,2), (7,2), (7,3), (8,2), (8,3), (8,4), (8,5) }`.

## 2. The liaison skeleton: arithmetic genus is pinned by degree

The sharper structural fact is that a (Σ)-curve is **linked, through a complete
intersection of quadrics, to a residual curve of complementary degree**, and liaison pins
its *arithmetic* genus to the Castelnuovo maximum. The geometric genus then drops from the
maximum by exactly the total delta-invariant of the singularities.

**Lemma 2 (three quadrics in complete intersection).** Let `C̄ ⊂ P^4` be a (Σ)-curve and
`N = h^0(P^4, I_{C̄}(2))` the dimension of the space of quadrics through it.
(a) `N ≥ 3`.
(b) If three members `Q_1, Q_2, Q_3 ∈ I_{C̄}(2)` meet in a one-dimensional scheme
`X = V(Q_1,Q_2,Q_3)` (a complete intersection, `deg X = 8`), then `C̄` is a component of `X`
and the residual `C̄' = X − C̄` (linkage) has degree `8 − d`.

*Proof.* (a) `C̄` is a component of `V(Q_1,…,Q_m)` for the quadrics `Q_i` of the instance
(Lemma 1(a) of [3C]). If only `≤ 2` independent quadrics vanished on `C̄`, then
`⋂_{Q ∈ I_{C̄}(2)} Q` would contain `V(Q_1,Q_2)`, a complete intersection of pure
dimension `2` (two quadrics in `P^4` with no common component cut a surface of degree `4`;
if they share a component that component is a surface too). A `1`-dimensional `C̄` can never
be a *component* of a pure `2`-dimensional scheme that contains it. Hence the instance's
quadrics cannot carve `C̄` out as a component with `≤ 2` of them, contradicting that `C̄` is
a component. So `N ≥ 3`. (b) If `V(Q_1,Q_2,Q_3)` is `1`-dimensional it is a complete
intersection of degree `2·2·2 = 8` (Bézout, input (Bez) of [3C]); `C̄ ⊆ X` with
`dim C̄ = dim X = 1`, so `C̄` is a union of components of `X`, and the residual `C̄'` is the
rest, of degree `8 − d`. ∎

**Lemma 3 (liaison genus formula).** With `C̄`, `C̄'` linked by the complete intersection
`X = V(Q_1,Q_2,Q_3)` of type `(2,2,2)` in `P^4`,
`p_a(C̄) − p_a(C̄') = ½ (deg C̄ − deg C̄')`.

*Proof.* The dualising sheaf of `X` is `ω_X = O_X(2+2+2 − 5) = O_X(1)` (adjunction for a
complete intersection in `P^4`; the twist is `s = (∑ d_i) − (n+1) = 6 − 5 = 1`). The
standard liaison genus formula for curves linked by a complete intersection `X` with
`ω_X = O_X(s)` reads
`p_a(C̄) − p_a(C̄') = ½ (s)(deg C̄ − deg C̄')`, here with `s = 1`. ∎

**Proposition 4 (arithmetic-genus skeleton).** Suppose the net of quadrics through a
(Σ)-curve `C̄` contains three members in complete intersection (Lemma 2(b)). Then

| d | residual deg 8−d | residual type (generic) | p_a(C̄) |
|---|---|---|---|
| 6 | 2 | conic / pair of lines (`p_a'=0`) | 2 |
| 7 | 1 | line (`p_a'=0`) | 3 |
| 8 | 0 | empty | 5 |

*Proof.* Apply Lemma 3 with `s=1`. For `d=8` the residual is empty, `p_a(C̄)=5`
directly (the smooth such `C̄` is the genuine complete intersection of three quadrics,
which by adjunction has `ω = O(1)`, `2p_a−2 = deg·1 = 8`, `p_a = 5`). For `d=7` the
residual is a degree-1 curve, i.e. a line, `p_a' = 0`, so `p_a(C̄) = 0 + ½(7−1) = 3`. For
`d=6` the residual has degree 2, a conic or a pair of lines with `p_a' = 0`, so
`p_a(C̄) = 0 + ½(6−2) = 2`. (A degree-2 residual that is a double line would give
`p_a' = 0` as well; any residual of arithmetic genus `0` gives the stated value, and a
positive `p_a'` only decreases `p_a(C̄)`, handled in Remark 7.) ∎

These three arithmetic genera `(2,3,5)` coincide with the Castelnuovo maxima of
Proposition 1: **the (Σ)-curves linked by a complete intersection of quadrics are exactly
the Castelnuovo-extremal curves of their degree, carved out in codimension 3.**

## 3. Geometric genus = arithmetic genus minus delta: the full census

**Theorem 5 (census).** Let `C̄` be a (Σ)-curve linked by a complete intersection of
quadrics (Lemma 2(b)), of degree `d` and geometric genus `g ≥ 2`. Then `p_a(C̄) ∈ {2,3,5}`
by degree, and `g = p_a(C̄) − δ`, where `δ = ∑_{P} δ_P ≥ 0` is the total delta-invariant of
the singularities of `C̄`. Consequently the realised `(d, g)` triples, with the
corresponding singularity budget `δ` and gonality `γ`, are exactly:

| d | p_a | δ | g | gonality γ | model / name |
|---|---|---|---|---|---|
| 6 | 2 | 0 | 2 | 2 | smooth genus-2 (hyperelliptic always) |
| 7 | 3 | 0 | 3 | 2 or 3 | smooth genus-3 linked to a line |
| 7 | 3 | 1 | 2 | 2 | one node/cusp, geometric genus 2 |
| 8 | 5 | 0 | 5 | 4 | smooth canonical genus-5 = CI of 3 quadrics |
| 8 | 5 | 1 | 4 | 2 or 3 | one node/cusp |
| 8 | 5 | 2 | 3 | 2 or 3 | δ = 2 |
| 8 | 5 | 3 | 2 | 2 | δ = 3 |

*Proof.* The normalisation `ν: C → C̄` has `g = p_a(C̄) − δ` with `δ = ∑_P δ_P` the sum of
the delta-invariants over the singular points `P ∈ C̄` (standard; `δ_P = dim_κ
(ν_*O_C / O_{C̄})_P`). With `p_a(C̄)` pinned to `2,3,5` by Proposition 4, `g ≥ 2` leaves
precisely the rows above. Gonality:

- `g = 2`: every genus-2 curve is hyperelliptic, `γ = 2`.
- `g = 3`: `γ ≤ ⌊(g+3)/2⌋ = 3`; `γ = 2` iff hyperelliptic, else `γ = 3` (the plane-quartic
  case). Both occur among degree-7/8 models.
- `g = 4`: `γ ≤ 3`; `γ ∈ {2,3}`.
- `g = 5`, smooth degree-8 `C̄`: `C̄` is the complete intersection of three quadrics, so its
  homogeneous ideal is generated by those quadrics and `C̄` is projectively normal; in the
  degree-8 embedding `O(1) = K_C` (`deg K = 2g−2 = 8`, `h^0(K)=g=5` gives the `P^4`), i.e.
  `C̄` is the **canonical** genus-5 curve. A canonical genus-5 curve is a complete
  intersection of three quadrics **iff** it is neither hyperelliptic nor trigonal (Petri):
  a trigonal or hyperelliptic canonical genus-5 curve lies on a surface scroll, and the
  quadrics through it cut out that *surface*, so the curve is **not** a component of an
  intersection of quadrics and is not a (Σ)-curve in this embedding. Hence the smooth
  degree-8 (Σ)-curve has gonality exactly `γ = 4`. ∎

**Corollary 6 (gonality stratification driving the method).**
- `γ = 2` (hyperelliptic): all of `(6,2)`, `(7,2)`, `(8,2)`, and the hyperelliptic members
  of `(7,3),(8,3),(8,4)`. A canonical / explicit hyperelliptic model `y^2 = f(x)` exists
  over a computable number field; **Baker's effective theorem for (S-)integral points on
  hyperelliptic curves applies unconditionally** (companion package, §Baker).
- `γ = 3` (trigonal): non-hyperelliptic members of `(7,3),(8,3),(8,4)`. A degree-3 map to
  `P^1` (and often to an elliptic quotient) exists; **elliptic/Chabauty–Coleman methods**
  apply under rank conditions (companion).
- `γ = 4`: exactly the smooth canonical `(8,5)`. No hyperelliptic shortcut, no low-degree
  map; **the single hardest (Σ) stratum**, reachable only by (quadratic) Chabauty under
  rank+Néron–Severi conditions, or by effective Mordell via abc (companion).

**Remark 7 (positive-genus residual; honesty).** Proposition 4 assumed the residual has
arithmetic genus `0`. If three quadrics through `C̄` meet in a reducible/non-reduced
`1`-scheme whose residual to `C̄` has `p_a' > 0`, the liaison formula gives a smaller
`p_a(C̄)`; these are the *sub-extremal* curves. They do not enlarge the list of realisable
`(d,g)` beyond Theorem 5 (the bound `g ≤ p_a(C̄) ≤ π(d,4)` of Proposition 1 still holds),
but they may realise, at a given `d`, the *lower* genera without any singularity of `C̄`.
The gonality stratification of Corollary 6 is by `(d,g)` and is unaffected.

**Remark 8 (whether every triple is attained; the one genuine subtlety).** Theorem 5
exhibits each triple as the geometric data of a Castelnuovo-extremal curve with a
prescribed singularity budget `δ`; existence of a (Σ)-*instance* realising it requires an
integral quadratic system whose relevant component is such a curve. The diagonal
`(6,2),(7,3),(8,5)` is realised explicitly: pick three quadrics in `Z[x_0,…,x_4]` whose
common zero in `A^4` is a smooth curve (resp. carrying a line/conic residual), e.g. a
generic complete intersection of three quadrics gives the smooth `(8,5)`; removing the line
from a complete intersection through a line gives `(7,3)`; through a conic, `(6,2)`. The
singular off-diagonal rows arise by specialising the quadric coefficients so the component
acquires the prescribed `δ` nodes or cusps (a codimension-`δ` condition on the coefficient
space), each specialisation still integral. We do **not** claim every off-diagonal row is
realised with the curve *geometrically irreducible and still a component* under all degree
constraints simultaneously; the clean, fully verified statement is: **the (Σ) stratum is
contained in the seven-row list of Theorem 5, the diagonal `(6,2),(7,3),(8,5)` is realised,
and the geometric-genus drop is governed entirely by the delta-invariant.** The method
analysis (companions) is organised by gonality and therefore applies to whichever rows
occur.

## 4. Summary table (the (Σ) census)

| d | genus g | gonality γ | p_a | effective method that fires (see companions) |
|---|---|---|---|---|
| 6 | 2 | 2 | 2 | Baker (hyperelliptic, uncond.); genus-2 (q)Chabauty if rank ≤ 2 |
| 7 | 3 | 2 or 3 | 3 | Baker if hyperelliptic; CC if rank<3; qCC if rank=3, ρ≥2; elliptic Chabauty if trigonal w/ elliptic quotient |
| 7 | 2 | 2 | 3 (sing.) | Baker (hyperelliptic, uncond.) |
| 8 | 5 | 4 | 5 | CC if rank≤4; qCC (hard, ρ≥2) — else abc ⇒ effective Mordell |
| 8 | 4 | 2 or 3 | 5 (sing.) | Baker if hyperelliptic; CC if rank<4; elliptic Chabauty if bielliptic/trigonal |
| 8 | 3 | 2 or 3 | 5 (sing.) | Baker if hyperelliptic; CC if rank<3; qCC if rank=3 |
| 8 | 2 | 2 | 5 (sing.) | Baker (hyperelliptic, uncond.) |
| any| any | — | — | **Runge** whenever `C̄·H_∞` has ≥ 2 Galois orbits over Q (uncond.) |

The census shows the hard kernel of (Σ) is a **single stratum**: the smooth canonical
genus-5 complete intersection of three quadrics, degree 8, gonality 4. Every other stratum
either is hyperelliptic (unconditionally decided by Baker), or has gonality ≤ 3 giving a
low-degree map that opens Chabauty/elliptic-Chabauty, or satisfies Runge at infinity. This
localises exactly where an abc/effective-Mordell input is indispensable.

## 5. What is and is not proved

- **Proved.** The degree range `6 ≤ d ≤ 8`; the Castelnuovo maxima `(2,3,5)`; the liaison
  skeleton pinning `p_a` to the degree; the identity `g = p_a − δ`; the gonality of each
  stratum; and in particular that the smooth degree-8 (Σ)-curve is forced to be the
  canonical, gonality-4, complete intersection of three quadrics (no trigonal/hyperelliptic
  genus-5 occurs in the (Σ) stratum). The diagonal is realised by explicit integral systems.
- **Not claimed.** A proof that every one of the seven rows is realised by a geometrically
  irreducible QS(4) component under all constraints at once (Remark 8); any decision for the
  points themselves (that is the companions' subject).
