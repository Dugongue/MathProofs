# Explicit abc ⇒ effective Mordell ⇒ (Σ) decidable in genus ≤ 5

Status: written proof, not independently audited. Informal mathematics. No AI-produced
input relied on. Completes the (Σ) analysis of
`QuadraticSystemsInFourUnknownsThreeHardCores` (Dugongue/MathProofs, commit `3fac23e`,
hereafter **[3C]**) begun in `QS4SigmaCoreGenusCensus` and `QS4SigmaCoreDecidabilityByMethod`.
We write out, with every hypothesis named, the conditional chain by which an **explicit
(effective) form of the abc conjecture** decides the whole of (Σ), and we pin down exactly
which link of the chain each genus `2 ≤ g ≤ 5` needs.

## 0. The claim and the inputs

**(Σ) (from [3C] §4).** Given a geometrically irreducible affine curve `C ⊂ A^4_Q` of
geometric genus `2 ≤ g ≤ 5` that is a component of a quadratic system, decide whether
`C(Z) ≠ ∅`.

Named inputs (used as cited, each a *stated conjecture* or a *theorem conditional on it*):

- **(abc_eff)** *Explicit abc over `Q`.* There are effective constants: for coprime positive
  integers `a + b = c`, `c ≤ K · rad(abc)^{1+κ}` for explicit `K, κ > 0` (e.g. any fixed
  `κ > 0` with an effective `K(κ)`). More generally the effective abc over a number field
  `k` with explicit dependence on `k` (Vojta's height inequality in the `0`-dimensional
  case). This is a **conjecture**; no unconditional proof is used.
- **(Belyi)** *Belyi's theorem (unconditional).* Every smooth projective curve `X/Q̄` admits
  a finite morphism `β: X → P^1` ramified only over `{0,1,∞}`; `β` can be taken defined over
  a number field, with effective control of its degree and height from `X` (Belyi 1979;
  effective versions, e.g. Khadjavi, give degree and height of `β` bounded computably in
  terms of the genus and the defining equations).
- **(Elkies)** *abc ⇒ effective Mordell (Elkies 1991, "ABC implies Mordell", IMRN).* Modulo
  (abc_eff), for any curve `X/Q` of genus `g ≥ 2` there is an **effectively computable**
  height bound `B(X)` such that every `P ∈ X(Q)` has Weil height `h(P) ≤ B(X)`.
- **(recent corroboration, cited not used).** Effective-abc ⇒ `Z` Diophantine / effective
  height statements over number fields (arXiv `2611.16130`, `2611.17124`, `2611.24748`) and
  the recent effective-Siegel-conditional computations already in this repository
  (`RationalDistanceProblemsAndCuboidsModuloRanks`) run the same engine; we use the Elkies
  route as the cleanest for Mordell.

## 1. The chain, written out

**Theorem 1 (abc ⇒ (Σ) decidable).** Assume (abc_eff). Then there is an algorithm deciding
(Σ) for every genus `2 ≤ g ≤ 5` (indeed for every `g ≥ 2`). Explicitly, on input a (Σ)-curve
`C ⊂ A^4` it outputs an effective height bound `B` and returns "`C(Z) ≠ ∅`" iff some
`x ∈ Z^4` with `max_i |x_i| ≤ B` lies on `C`.

*Proof.* Four links.

**(L1) From the instance to a smooth projective model over `Q`.** By [3C] §1 the component
`C` is defined over `Q` and geometrically irreducible; its normalisation `X` is a smooth
projective geometrically irreducible curve over `Q` of genus `g ≥ 2`, with a birational
morphism `ν: X → C̄ ⊂ P^4` computable from the quadrics (resolve the singularities of the
space curve `C̄`; the delta-invariants are the census datum of `QS4SigmaCoreGenusCensus`).
Each affine coordinate `x_i` is a rational function `x_i ∈ Q(X)`, computable, with an
effective denominator bound `M` (resultants; [3C] Lemma 2 style). An integer point of `C`
is a point `P ∈ X(Q)` with `x_i(P) ∈ Z` for all `i`; in particular its Weil height in `P^4`
is `h([1:x_1:…:x_4](P)) = log max(1,|x_i(P)|)` and this is `≤ c_1 · h_X(P) + c_2` for the
height `h_X` relative to a fixed ample class on `X` and effective `c_1,c_2` (functoriality of
heights under the computable morphism `ν` composed with the inclusion; the `x_i` are
degree-bounded functions on `X`).

**(L2) Effective Mordell for `X` (Elkies, conditional on abc_eff).** Since `g ≥ 2`, apply
(Elkies): there is an effectively computable `B_X` with `h_X(P) ≤ B_X` for all `P ∈ X(Q)`.
The mechanism (made explicit here for `g ≤ 5`): take a Belyi map `β: X → P^1` (Belyi),
unramified outside `{0,1,∞}`, of effectively bounded degree `n` and height. For
`P ∈ X(Q)`, the point `β(P) ∈ P^1(Q)` writes `β(P) = a/c` (reduced) and yields the
abc-triple `(a, c−a, c)` up to the three cusps. Because `g ≥ 2`, Riemann–Hurwitz forces `β`
to be **heavily ramified over `{0,1,∞}`**: `2g − 2 = n(−2) + ∑_{Q↦0,1,∞}(e_Q − 1)`, so the
total ramification over the three cusps is `2n + 2g − 2`, i.e. on average each fibre has far
fewer than `n` points. Pulling the ramification back, the three numbers `a, c−a, c`
factorise through high powers (the exponents are the ramification indices `e_Q ≥ 2` wherever
`β` ramifies), so `rad(a(c−a)c)` is small compared to their size by a factor governed by
`2g−2 > 0`. Feeding this into (abc_eff) `c ≤ K·rad^{1+κ}` gives, once `2g − 2` exceeds the
loss `κ·(…)`, a bound `h(β(P)) ≤ B'` with `B'` effective; since `β` is finite of effective
degree and height, `h_X(P) ≤ B_X` effectively. (For `g ≤ 5` the Riemann–Hurwitz surplus
`2g−2 ∈ {2,4,6,8}` is strictly positive, which is all Elkies' inequality needs; the smaller
`g`, the smaller the surplus and the larger `B_X`, but it stays finite and effective for
every `g ≥ 2`.)

**(L3) From `h_X` to a box in `Z^4`.** Combine (L1) and (L2): every `P ∈ X(Q)`, in
particular every integer point of `C`, satisfies
`log max_i |x_i(P)| ≤ c_1 B_X + c_2 =: log B`, so `max_i |x_i(P)| ≤ B` with `B` effective.

**(L4) Decision.** Enumerate all `x ∈ Z^4` with `max_i |x_i| ≤ B` and test membership on
`C` (evaluate the finitely many quadrics). Return "`C(Z) ≠ ∅`" iff one passes. Correct by
(L3): no integer point lies outside the box. ∎

**Remark 1 (why effective Siegel is not needed as a separate input).** `C(Z) ⊆ C̄(Q) =
X(Q)` and `g ≥ 2`, so **effective Mordell alone** (a height bound on *all* rational points)
bounds the integral points; one never needs an independent effective Siegel theorem. [3C]
Corollary 2(b) phrases the needed input as "effective Siegel in genus ≤ 5, which follows
from effective Mordell, e.g. from explicit abc by Elkies' argument" — Theorem 1 is exactly
that implication written out. The role of "genus ≤ 5" is only that it is the (Σ) range; the
argument is uniform in `g ≥ 2`.

## 2. The layered picture: what each stratum actually needs

Combining with the companions, the dependence of (Σ) on hypotheses is **not** uniform; abc
is only the *last resort*, needed on one stratum.

**Theorem 2 (layered decidability of (Σ)).** Partition the (Σ)-curves by the census strata
(`QS4SigmaCoreGenusCensus`) and the method map (`QS4SigmaCoreDecidabilityByMethod`):

1. **Unconditional (no conjecture, no rank oracle).**
   - Any stratum whose boundary divisor `C̄·H_∞` has ≥ 2 Galois orbits over `Q` — Runge.
   - Every hyperelliptic (Σ)-curve, in particular **all of genus 2** (`(6,2),(7,2),(8,2)`) —
     Baker.
   - Thue / `S`-unit-reducible trigonal instances — Baker.
2. **Conditional only on a provable Mordell–Weil rank computation (⇐ Sha-finiteness of the
   relevant Jacobian/elliptic quotient).**
   - `r < g`: Chabauty–Coleman — fires for low-rank members of every genus.
   - `r = g`, `ρ(J) ≥ 2`, Selmer inequality: quadratic Chabauty — genus 2–3 routine, 4–5
     frontier.
   - elliptic quotient of rank `< [k:Q]`: elliptic Chabauty — trigonal/bielliptic strata.
3. **Conditional on explicit abc (Theorem 1).** Everything else, and in particular the
   **residual hard kernel**: the smooth canonical genus-5 complete intersection of three
   quadrics (`d=8, g=5, γ=4`) of Mordell–Weil rank `≥ 5` (so CC fails), with `ρ(J)=1` or
   qCC out of reach, no elliptic quotient, and irreducible boundary divisor (so Runge fails).

Hence: **(Σ) is decidable unconditionally on strata 1, conditionally on Sha-type
rank-finiteness on strata 2, and in full under explicit abc (strata 3 absorb the rest).**
The *only* place where a conjecture of the strength of abc is presently unavoidable is the
high-rank canonical genus-5 stratum. ∎

**Corollary 3 (sharpened [3C] Corollary 2).** QS(4) is decidable if
(a) `Ш(J/Q)[2^∞]` is finite for the genus-one Jacobians of the (Γ) core (as in [3C]);
(b') **explicit abc** holds (which, via Theorem 1, supplies the effective Siegel in genus
≤ 5 required by [3C] Cor 2(b)); and
(c) the (Δ) core (integral points on affine quartic del Pezzo surfaces) is decidable.
Moreover (b') may be **replaced**, on all of (Σ) except the high-rank canonical genus-5
stratum, by the strictly weaker package of §1-strata-1,2 hypotheses (Runge/Baker
unconditional + Sha-type rank finiteness).

## 3. Scope and honesty

- **What is proved:** the implication (abc_eff) ⇒ (Σ) decidable for all `g ≥ 2`, with the
  Elkies/Belyi mechanism written out and the Riemann–Hurwitz surplus `2g−2 > 0` identified
  as the only genus input; and the layered statement isolating abc to one stratum.
- **What is conjectural:** (abc_eff) itself. The chain is a *reduction* of (Σ) to abc, not a
  proof of (Σ). Likewise the Sha-type hypotheses in stratum 2 are conjectural in general.
- **What is NOT claimed:** no unconditional effective Mordell, no unconditional decision of
  the canonical genus-5 stratum, no claim beyond the (Σ) core (the (Γ) and (Δ) cores are
  other lanes). Belyi's theorem is used unconditionally, but the *effective* height bound on
  `β` is cited (Khadjavi-type) and the resulting `B_X` is explicit-in-principle, not tabulated.
