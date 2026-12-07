# Châtelet surfaces over global function fields, and undecidability of rational points

**Status: informal written proof, for review. Not independently audited. Prior art was searched for and not found;
the search was not exhaustive.**

## Statements

Let k be a global function field of characteristic p > 2.

**Theorem A.** Let a ∈ k^* and let P ∈ k[x] be an irreducible quartic. The Châtelet surface y² − az² = P(x) (smooth
projective model) satisfies the Hasse principle. Status: PROVED, using Tian's theorem (Duke Math. J. 166, 2017,
Thm 1.1(3)) that smooth complete intersections of two quadrics in P^n, n ≥ 5, over k satisfy the Hasse principle.

This is the one case of the Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem that Poonen's construction (J. Eur.
Math. Soc. 2009) uses. Tian remarks that the CTSSD results hold over global function fields of odd characteristic
but that the details had not been written down.

**Corollary B.** (i), (ii): there is no algorithm deciding whether a projective geometrically integral k-variety,
all of whose k-points are smooth points, has a k-point. Status: PROVED, taking from Poonen's §11 his remarks on
effectivity over function fields (Samuel, Szpiro's height bound), which were not re-verified here.
(iii): the same for regular projective geometrically integral varieties. Status: conditional on resolution of
singularities over k, as supplied by the Lean project discussed in
[ResolutionFallout](../ResolutionFallout/README.md) (label PROVED-MOD-RES there).

**Lemma C.1.** In any device of Poonen's type (W → P¹ proper with image of rational points equal to A¹(k)), the
fibre at infinity is everywhere locally soluble with no rational point: a Hasse-principle failure is unavoidable.

## Idea of the proof of Theorem A

1. Elementary descent using only class field theory (Hilbert reciprocity, the Hasse norm theorem, the exact
   sequence for a quadratic extension): local solubility of the surface produces ρ in the quartic field L such that
   the variety Y_ρ = {ξ : ρ·N_{M/L}(ξ) ∈ k + kθ} ⊂ P⁷, M = L(√a), has smooth local points everywhere and maps
   rationally to the surface.
2. Y_ρ is an intersection of two quadrics in P⁷ with exactly 8 singular points.
3. Projecting from a general 4-plane gives a family over P² of 3-dimensional two-quadric intersections in P⁵, all of
   whose fibres are geometrically integral. Lang–Weil and Hensel give local points on every fibre at almost all
   places; the implicit function theorem and weak approximation handle the rest. So some smooth fibre is everywhere
   locally soluble.
4. Tian's theorem gives it a rational point, which is a smooth point of Y_ρ; Lang–Nishimura carries it to the surface.

No resolution of singularities is used. The proof does not follow CTSSD's, whose papers were not consulted.

The full proof is in [Proof.md](Proof.md). Line references to Poonen's paper there are to a text extraction of the
arXiv version.

## What to check

- Lemma A.4 (the fibration step) and the dimension count for the non-transverse locus.
- Poonen §11 effectivity, for Corollary B.
- Prior art.

## Open

The full CTSSD theorem (reducible quartics, cubics) over global function fields: the descent varieties are again
intersections of two quadrics, but the Brauer-group bookkeeping was not done.

## Related

Further material from the same pass (decidable region for smooth hypersurfaces over F_q(t), points over Q_p^nr) is in
[ResolutionFallout/ChateletAndRationalPoints.md](../ResolutionFallout/ChateletAndRationalPoints.md).

## Credits

Tian (the Hasse principle for two quadrics in P⁵), Poonen (the undecidability construction),
Colliot-Thélène–Sansuc–Swinnerton-Dyer (the theorem over number fields).
