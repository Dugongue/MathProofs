# Châtelet surfaces over global function fields, and undecidability of rational points

**Status: informal written proofs, for review. Not independently audited. Prior art was searched for and not found;
the search was not exhaustive.**

## Statements

Let k be a global function field of characteristic p > 2.

**Theorem (Brauer–Manin is the only obstruction).** For every Châtelet surface X: y² − az² = P(x) over k, with P
separable of degree 3 or 4 (smooth projective model), X(A_k)^{Br X} ≠ ∅ implies X(k) ≠ ∅. Only the vertical classes
(a, Π_{i∈J} p_i(x)) with Σ_{i∈J} deg p_i even are needed. Status: PROVED, using Tian's theorem (Duke Math. J. 166,
2017, Thm 1.1(3)) that smooth complete intersections of two quadrics in P^n, n ≥ 5, over k satisfy the Hasse principle.
This is the Hasse-principle half of the Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem, over k.

**Theorem (weak approximation; fourth pass, [WeakApproximation.md](WeakApproximation.md) §A).** For the same X,
X(k) is dense in X(A_k)^{Br X}: Brauer–Manin is the only obstruction to weak approximation as well. In particular
weak approximation holds with no condition when P is an irreducible quartic, an irreducible cubic, or linear times an
irreducible cubic. Status: PROVED given Tian Thm 1.1(3) and 1.2. The proof avoids the Colliot-Thélène–Sansuc descent
identity: it corrects the conic coordinate by a local norm-one torus (open image by local class field theory), then
a global element of the rational torus R¹_{K/k}G_m by weak approximation. Liang (arXiv:1805.08851 §5.2) names this
function-field input as missing.

**Corollary.** If P is an irreducible quartic, an irreducible cubic, or a linear factor times an irreducible cubic,
X satisfies the Hasse principle. Hasse failures can occur only for factorization types (2,2), (2,1,1), (1,1,1,1).
The irreducible-quartic case is the one Poonen's construction (J. Eur. Math. Soc. 2009) uses. Tian remarks that the
CTSSD results hold over global function fields of odd characteristic but that the details had not been written down.

**Corollary B (Poonen over k).** (i), (ii): there is no algorithm deciding whether a projective geometrically
integral k-variety, all of whose k-points are smooth points, has a k-point.
- Status: PROVED modulo one published effective theorem, Szpiro's height bound (Astérisque 86, 1981, §8 Cor. 2) or
  Kim's theorem (Math. Res. Lett. 4, 1997), which Poonen cites in his §11. Neither primary text was obtained; the
  statement was checked in Kim's survey (arXiv math/0210330). When Poonen's auxiliary curves are smooth over k the
  proof is complete from sources read in full (Buium–Voloch); they are only guaranteed regular.
- Correction to Poonen §11 over k: the step "X integral, hence generically smooth" is false over an imperfect field
  (V(x^p − t) is integral and nowhere smooth). BrauerManin.md §B.1 repairs it by an induction on the non-regular
  locus, computed by the Jacobian criterion with ∂/∂t. Poonen's non-isotriviality claim is proved there as well (§B.2).
(iii): the same for regular projective geometrically integral varieties. Status: additionally conditional on
resolution of singularities over k, as supplied by the Lean project discussed in
[ResolutionFallout](../ResolutionFallout/README.md) (label PROVED-MOD-RES there).

**Lemma C.1.** In any device of Poonen's type, the fibre at infinity is everywhere locally soluble with no rational
point: a Hasse-principle failure is unavoidable.

## Idea of the proof

1. Descent by class field theory (Hilbert reciprocity, Hasse norm theorem, the exact sequence for a quadratic
   extension) from the surface to the variety Y_ρ = {ξ : ρ·N(ξ) ∈ k + kθ} ⊂ P⁷, an intersection of two quadrics with
   exactly 8 singular points. For reducible P, orthogonality to the even-degree vertical classes, plus a scalar at
   one auxiliary place, fixes the parities needed to choose ρ.
2. Projection from a general 4-plane fibres Y_ρ into 3-dimensional two-quadric intersections in P⁵, all
   geometrically integral; Lang–Weil, Hensel, the implicit function theorem and weak approximation give a smooth,
   everywhere locally soluble fibre.
3. Tian's theorem gives it a rational point, which is smooth on Y_ρ; Lang–Nishimura carries it to the surface.

No resolution of singularities is used.

## Files

- [Proof.md](Proof.md): the irreducible-quartic case in full, Corollary B, Lemma C.1.
- [BrauerManin.md](BrauerManin.md): the theorem for all Châtelet surfaces, the re-check of Poonen §11 over k (repair
  of generic smoothness, non-isotriviality, the effective bound), and further questions (smooth hypersurfaces over
  F_q(t), points on rationally connected varieties over Q_p^nr).
- [WeakApproximation.md](WeakApproximation.md): weak approximation for all Châtelet surfaces; isotrivial twists by a
  free abelian group action (exact criterion for points and local solubility, Hasse principle over F_q(t)); a sharp
  reduction of "smooth hypersurface beyond étale-Brauer–Manin over F_q(B), g(B) ≥ 1" to a curve-avoidance statement;
  kills of monomial diagonal twists and a Frobenius-transport route; partial progress on the effectivity gap.
- [NonInvariance.md](NonInvariance.md) (fifth pass): Liang's Theorem 3.1 over every global function field of odd
  characteristic (explicit: y² − az² = x⁴ + 2tx² + t over F_q(t), L = k(√(t² − t))); an unconditional 3-fold whose
  rational points are dense in the Brauer–Manin set over k but not over a quadratic L (Creutz–Voloch replaces Stoll's
  conjecture); Corollary B's effectivity for p ≥ 5 from Buium–Voloch alone; birational invariance of Brauer–Manin
  density for surfaces; the corrected statement of the hypersurface reduction.

## Open

- (N′): a smooth pointless hypersurface over F_q containing no curve birational to a Frobenius twist of a given
  pointless curve B with simple Jacobian (would give a smooth hypersurface beyond étale-Brauer–Manin over F_q(B)).
- Effectivity of Poonen's construction for p = 3; Wu's version of non-invariance for every separable L/k.
- A computable bound for k-points on non-isotrivial regular, non-smooth curves over k from sources read in full, or
  the primary texts of Szpiro and Kim.
- The analogue over F_q(t) of Poonen's question on smooth hypersurfaces.

## Credits

Tian (the Hasse principle for two quadrics in P⁵), Poonen (the undecidability construction), Szpiro, Kim and
Buium–Voloch (effective bounds), Colliot-Thélène–Sansuc–Swinnerton-Dyer (the theorem over number fields).
