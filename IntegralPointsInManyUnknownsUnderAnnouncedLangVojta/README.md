# IntegralPointsInManyUnknownsUnderAnnouncedLangVojta

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

What do the effective Lang–Vojta statements announced by L. Alpöge and coauthor (December 2026; Lean statements
without proofs, BombieriLangHeights.lean, component `LogarithmicHeights.Special`) say about Diophantine equations in
n ≥ 4 unknowns over Z and over rings of S-integers? The three-unknown case was settled in the repository package
ThreeUnknownEquationsDecidableOutsideDegreeThree: there, log general type is enough, because every exceptional
subvariety of a surface is a curve. From four unknowns on that argument breaks. This package records what survives.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Complete intersection of degrees d_1, …, d_c in A^n with smooth closure and smooth intersection with the hyperplane at infinity: K + D = (Σd_i − n)H. Log general type iff Σd_i ≥ n + 1, log Calabi–Yau iff Σd_i = n, κ̄ = −∞ iff Σd_i ≤ n − 1. The smoothness conditions are decidable | PROVED (adjunction) |
| **2.1** | **Dimension drop.** If W ⊂ A^n is geometrically irreducible of log general type, one computes a proper closed subset Z_W ⊊ W, depending only on the equations of W, such that for every number field F and every finite S, every point of W(O_{F,S}) off Z_W has height ≤ G(g)·Σ_{𝔭∈S} log N𝔭 + G(g + [F:Q])(1 + log\|disc F\|), with G(g) = ack(21, g + 5) | CONDITIONAL on BombieriLangHeights.lean / `LogarithmicHeights.Special` |
| 2.2 | For each fixed dimension, "log general type" is decidable for affine varieties (Hacon–McKernan–Xu effective birationality plus constructive resolution; the algorithm exists, its constant is not explicit) | KNOWN-IMPLICATION |
| **2.3** | **Computable exceptional set.** Every affine W ⊂ A^n has a computable finite list of geometrically irreducible subvarieties of dimension ≥ 1, none of log general type (the residual list), whose union Exc(W) is closed and has this property: for all F, S, the points of W(O_{F,S}) off Exc(W) have bounded, explicitly computable height. Exc(W) contains every subvariety on which the integral points over some O_{F,S} are Zariski dense, and Exc(W) ≠ W when W is of log general type | CONDITIONAL, as 2.1 (with 2.2) |
| **3.1** | **Thresholds.** For every n: H10 over Z (or O_{F,S}, uniformly) in n unknowns is decidable iff integral points are decidable on geometrically irreducible affine varieties of dimension 2, …, n − 1 in A^n that are not of log general type. The same holds over N with "integral points" replaced by points with non-negative coordinates. So ν(Z) and ν(N) are located entirely by log-special varieties; the bounds 3 ≤ ν(Z) ≤ 11 and 3 ≤ ν(N) ≤ 9 do not move | CONDITIONAL, as 2.3 |
| 3.2 | Reverse direction: with Sun's 11-unknown universal equation, integral points on non-log-general-type affine varieties of dimension ≤ 10 in A^11 are undecidable | CONDITIONAL, as 2.3 (undecidability input unconditional) |
| 4.1 | Very general P of degree d ≥ 2n − 1 in n ≥ 3 unknowns (d ≥ 2n − 2 if n ≥ 6): V(O_{F,S}) computable and V(F) computable, with no rank oracle (Clemens–Ein–Voisin, Pacienza: every subvariety of the closure is of general type) | CONDITIONAL on `LogarithmicHeights.Special` resp. `ProjectiveHeights.Special` |
| 4.2 | Very general forms F of degree d ≥ 2n in n + 1 variables: the S-unit form equation F(x_0, …, x_n) ∈ O_S^* (x primitive) has finitely many, computable solutions (Pacienza–Rousseau: all log subvarieties of (P^n, {F = 0}) of dimension ≥ 2 are of log general type; curves decidable directly) | CONDITIONAL on `LogarithmicHeights.Special` |
| 4.3 | "Very general" is not a Zariski-open condition, and no integer polynomial is known to satisfy it; 4.1–4.2 are promise results. Zariski-open (generic) versions need hyperbolicity: see the companion package GenericHyperbolicEquationsUnderAnnouncedHeights | REMARK |
| 5.1 | Four unknowns: a smooth-at-infinity V ⊂ A^4 of degree d ≥ 4 contains no plane, quadric or cubic surface (Grothendieck–Lefschetz: every surface in V̄ has degree divisible by d). Exceptional surfaces still occur: x^d + y^d + z^d + u^d + 1 = 0 (d odd ≥ 5) is of log general type but contains A^1 × (affine Fermat curve) | PROVED |
| 5.2 | n ≥ 5 unknowns: there are smooth-at-infinity V ⊂ A^n of every degree d ≥ n + 1 (log general type) containing the surface x³ + y³ + z³ = k, w = v = 0. So log general type plus smoothness does not remove the sums-of-three-cubes problem from n ≥ 5 unknowns | PROVED |

## Known versus new

KNOWN: adjunction; Clemens, Ein, Voisin, Pacienza on subvarieties of very general hypersurfaces; Pacienza–Rousseau on
log subvarieties of complements; Hacon–McKernan–Xu effective birationality for log canonical pairs of general type;
algorithmic resolution of singularities (Villamayor, Bierstone–Milman); Siegel's theorem and the genus-0 integral-point
algorithms (Poulakis, Alvanos–Bilu–Poulakis); Sun's 11-unknown universal equation; Matiyasevich's 9 unknowns over N.

New here, as far as we found: the dimension-drop reduction with an exceptional set that is computable and uniform in
(F, S) under the announced statement; the characterisation of ν(Z) > n and ν(N) > n through log-special varieties for
every n; and the observation that four unknowns is where log general type stops being sufficient. These are short
consequences of the announced statement and may be folklore among specialists once such statements are assumed.

Reverse direction: no conflict with known undecidability. Every universal equation must have its undecidability carried
by log-special subvarieties of its fibres (3.2), and all known constructions use Pell tori, products of conics and linear
algebra, which are log special.

## Weakest step

(a) The identification of the Lean `LogGeneral` predicate with classical log general type, inherited from the
repository package PointsOffSpecialSubvarietiesDecidable. (b) Result 2.2: the decision procedure for log general type
rests on Hacon–McKernan–Xu's effective birationality (Annals 2014), whose constant is not explicit; the algorithm exists
but is not written down. Without 2.2 the residual list in 2.3 is still computable as a finite superset (all bounded-size
proper subvarieties), and 2.1 is unaffected.

## Open questions

1. Four unknowns: can a smooth-at-infinity V ⊂ A^4 of degree ≥ 5 contain a log-special surface with unknown integral
   points? (By 5.1(a) such a surface is a member of |mH|.) Is there a Zariski-open set of degree-d polynomials (some
   d ≥ 5) whose closures contain no surface of non-log-general type? Either would give generic decidability in four
   unknowns far below the hyperbolicity bound.
2. Which κ̄ = 0 and κ̄ = 1 affine threefolds carry the undecidability in 11 unknowns (3.2)?
3. Explicit constant in 2.2 for surfaces and threefolds.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (BombieriLangHeights).
S. Lang; P. Vojta; S. Iitaka; H. Clemens; L. Ein; C. Voisin; G. Pacienza; E. Rousseau; C. Hacon, J. McKernan and C. Xu;
O. Villamayor; E. Bierstone and P. Milman; C. L. Siegel; D. Poulakis; P. Alvanos and Yu. Bilu; Yu. Matiyasevich;
J. P. Jones; Z.-W. Sun.

Proofs: [Proof.md](Proof.md).
