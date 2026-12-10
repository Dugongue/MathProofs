# Effective finiteness versus effectivity: three levels for finite Diophantine sets

**Status: informal, not independently audited.** Theorem 1 and Theorem 2 are proved (elementary). Theorem 3 is Matiyasevich's 1974 theorem on non-effectivisable estimates, recast as a barrier. The placement table quotes the literature; entries marked [recalled] were not re-checked against the source.

## The question

For a family of Diophantine problems whose solution sets are finite (rational points on curves of genus ≥ 2, integral points on affine curves, points of subvarieties of abelian varieties, S-unit equations), there are three different things one can mean by "effective":

- **E0 (decision).** One can decide whether the solution set is empty.
- **E1 (effective finiteness).** One can compute an upper bound N(x) for the number of solutions.
- **E2 (effectivity).** One can compute an upper bound for the heights of all solutions (equivalently, list them).

Bombieri–Vojta–Rémond gives E1 for curves of genus ≥ 2 over number fields; effective Mordell is E2 and is open. We prove what the implications between these levels are in general, which of them are formal, and which require geometry.

## Main results

Setting: a computable class 𝒞 of instances x, each with a finite solution set S(x) inside a countable set with a computable height (finitely many elements below any bound, computably listable), with "a ∈ S(x)" decidable. Call 𝒞 **puncture-closed** if from x and a finite F ⊂ S(x) one computes x_F ∈ 𝒞 with S(x_F) = S(x) ∖ F.

**Theorem 1 (formal part).**
(a) List ≡_T Count, and both are computable iff a computable height bound exists (E2).
(b) Ex ≤_T List always; on puncture-closed classes List ≤_T Ex. So on puncture-closed classes E0 ⟺ E2.
(c) E1 ⇒ List is computable with at most N(x) mind changes (the natural enumeration is such an approximation). So E1 places List in the Ershov class of ω-c.e. functions with a computable mind-change bound, but not in general lower.

**Theorem 2 (geometric classes are puncture-closed).** Rational points on quasi-projective curves of genus ≥ 2, integral points on affine curves, rational points of closed subvarieties of abelian varieties (with the punctured varieties allowed as quasi-projective varieties) are puncture-closed classes. Hence for each of them decision of non-emptiness (E0) is equivalent to effectivity (E2), over every number field, uniformly.

**Theorem 3 (barrier; Matiyasevich 1974).** There is a puncture-closed class with E1 holding with N ≡ 1 on which E0 fails: the single-fold exponential Diophantine representation of a non-computable c.e. set. Consequently E1 ⇏ E0 for abstract classes, and **no argument that uses only finiteness, an effective bound on the number of solutions, a computable height and closure under punctures can prove effective Mordell.** For polynomial Diophantine equations over ℕ, the analogous class exists if and only if some non-computable c.e. set has a Diophantine representation with a computably bounded number of solutions per instance (implied by Matiyasevich's single-fold conjecture, open).

## Placement table

| Class over a number field K | E1 | E2 (⟺ E0 by Theorem 2) | Source |
|---|---|---|---|
| S-unit equations ax + by = 1 | yes, uniform (Evertse) | yes | Baker; Evertse 1984 |
| Thue equations F(x,y) = m | yes | yes | Baker 1968 |
| Integral points, genus 0 and 1 | yes | yes | Baker; Baker–Coates 1970 |
| Integral points on superelliptic curves | yes | yes | Baker; ours QS4SigmaCoreDecidabilityByMethod `a7e7f06` |
| Integral points, genus ≥ 2, general | yes (contained in rational points) | open | Siegel; effective Siegel open |
| Rational points, genus ≥ 2 | yes, N computable from g, [K:ℚ], a height of Jac(C) and a rank bound | open; yes under explicit abc | Bombieri 1990, Rémond 2000 [recalled]; Elkies + ours QS4SigmaCoreAbcEffectiveMordellSiegel `e27b48c` |
| Same, uniform in height | N = c(g,[K:ℚ])^{1+rk} | open | Dimitrov–Gao–Habegger, Kühne |
| Subvarieties of abelian varieties without translates of abelian subvarieties | yes | open | Faltings; Rémond's explicit Mordell–Lang count [recalled] |
| Curves of genus ≥ 2 over ℂ(t), non-isotrivial | yes | yes, unconditional | Tan, alg-geom/9502011; ours CurveLayerMovingInvariantsAndBrauerFiniteness `30ff991` |
| Single-fold exponential Diophantine | yes (N = 1) | **no** | Matiyasevich 1974 |
| General polynomial Diophantine | no finiteness | no | DPRM |

## Corollaries

| Prior result | How it is a special case |
|---|---|
| CL_K ≡_T R_K ⊕ F_K, F_K ≤_T CL_K by punctures (ours, `30ff991`) | Theorem 1(b) + Theorem 2 for rational points of genus ≥ 2 |
| Effective abc ⇒ the curve layer is decided except genus one (ours, UniformABCCurvesNumberFieldsAndTowers `c7e14e1`) | E2 row under explicit abc, then Theorem 1(b) |
| Matiyasevich 1974: non-effectivisable estimates for exponential Diophantine equations | Theorem 3 |
| Bombieri–Vojta–Rémond explicit counts | E1 row; by Theorem 1(c) the Faltings set is ω-c.e. |
| **New.** Effective Mordell over K ⟺ decidability of K-points on punctured curves of genus ≥ 2 ⟺ computability of #C(K), uniformly in K | Theorem 1, Theorem 2 |
| **New.** For every number field K, the function C ↦ C(K) (genus ≥ 2) is computable with a computable bound on mind changes, unconditionally | Theorem 1(c) + Rémond's bound + 2-Selmer rank bound |
| **New.** Effective Mordell is not a formal consequence of Bombieri–Vojta–Rémond: any proof must use a property that single-fold exponential Diophantine families lack | Theorem 3 |
| **New.** For subvarieties of abelian varieties as in Faltings's theorem, deciding non-emptiness of X(K) is equivalent to effective Mordell–Lang heights | Theorem 2 |

## Why it matters outside logic

Effectivity problems in Diophantine geometry are usually stated as "find an effective height bound". Theorem 2 shows that for every puncture-closed geometric class this is the same as the plain decision problem, so effective Mordell is literally Hilbert's tenth problem for the curve class, and Theorem 3 says exactly which abstract information cannot suffice: counting results never upgrade to effectivity by a general argument. The level E1 strictly between "finite" and "effective" is where Faltings's theorem currently sits.

## Open questions

1. Is there a natural geometric class over a number field at level E1 but provably not E2 (an analogue of Matiyasevich's example inside algebraic geometry)? Over ℚ this would refute a uniform form of effective Mordell, or require a family of curves of growing genus.
2. Polynomial single-fold: equivalent here to the existence of a bounded-fold Diophantine representation of a non-computable c.e. set.
3. Is the Dimitrov–Gao–Habegger–Kühne constant c(g,d) computable? If so, the mind-change bound is uniform in heights.

## Credits

Matiyasevich (1974, non-effectivisable estimates; single-fold exponential Diophantine representations; with Jones 1984); Baker; Baker–Coates; Evertse; Siegel; Faltings; Vojta; Bombieri; Rémond; Dimitrov–Gao–Habegger (Annals 2021); Kühne; Elkies (abc ⇒ Mordell); Tan; Davis–Putnam–Robinson–Matiyasevich.
