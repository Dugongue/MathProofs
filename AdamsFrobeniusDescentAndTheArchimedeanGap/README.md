# Adams Frobenius descent and the archimedean gap

Status: unconditional; informal, not independently audited. No hypothesis is used. This package proves no main
conjecture; it states exactly where the Frobenius mechanism of the function-field undecidability proofs dies over
number fields, and what an F₁-structure on Spec Z (an "absolute shtuka" structure) would have to add.

Context. The function-field proofs that Hilbert's tenth problem (H10) is undecidable over F_q(t) (Pheidas, Videla,
Shlapentokh, Eisenträger) use the absolute Frobenius x ↦ x^p, the Artin–Schreier operator ℘(w) = w^p − w and
integer pole orders at every place. A geometry over the field with one element in which Spec Z is a curve has been
announced (Alpöge and coauthor, December 2026, statements only, no proof released), and similar constructions are
expected from Scholze and collaborators. Its natural Frobenius is the Adams operation q ↦ q^m on Borger's F₁-model
Z[q, q^{-1}] of G_m. This package asks where that Frobenius can reach and what it lacks.

## Results

| # | statement | status |
|---|---|---|
| 2.1 | In a number field K, no subring carries a ring endomorphism φ with φ(a) = a^m (m ≥ 2) for an element a of positive height: a must be 0 or a root of unity of order prime to m | PROVED (Weil height + Kronecker) |
| 3.1 | The Adams Frobenius F_m of Z[q^{±1}] descends along q ↦ a (a algebraic) iff a is a root of unity of order N prime to m; there it is the Artin symbol of m in Gal(Q(ζ_N)/Q), with finite orbits. It descends along every transcendental a | PROVED |
| 3.2 | So the Adams Frobenius reaches algebraic numbers only inside Q^ab = Q ⊗ F_{1^∞}, and only as Galois action; on the copy Δ = {q = 1} of Spec Z it is the identity | PROVED (corollary) |
| 4.1 | On the q-line the whole function-field mechanism exists over Z: additive F_m, telescoping q^{m^s} − q ∈ ℘_m(Λ), integer pole law at 0 and ∞ | PROVED |
| 5.1 | Archimedean pole law: in any field of characteristic 0, no nonzero additive subgroup obeys an integer (mod-m) pole law at an archimedean absolute value | PROVED |
| 5.2 | Finite places: an additive subgroup with arbitrarily deep poles obeying a mod-m pole law at v forces m to divide the absolute ramification index e(v) | PROVED |
| 6.1 | A characteristic-one semiring (1 + 1 = 1) has no nonzero additively invertible element, hence no Artin–Schreier operator | PROVED |
| 6.2 | Viro's tropical hyperfield escapes 5.1 and 6.1: F_m(a) = ma is a hyperfield endomorphism and ℘_m obeys the pole law | PROVED |
| G | The gap as five requirements G1–G5 (ultrametric infinity; not idempotent; correspondence not map; legs on Δ; non-neutral archimedean metric) | consequence of the above with known obstructions |

Full proofs: [Proof.md](Proof.md).

## What this says

The Frobenius channel of the function-field proofs has three ingredients: a Frobenius ring endomorphism, an
additive Artin–Schreier operator, and integer pole orders at every place. Over Z all three exist on the
transcendental q-line (4.1), which is why H10 over Z[q] and Q(q) is undecidable, as Denef already proved. None of
them can be pushed down to an algebraic point of positive height (2.1, 3.1). The archimedean places forbid integer
pole laws for any additive group (5.1), and characteristic one forbids subtraction (6.1). Multivalued addition is
the minimal framework escaping both (6.2). The "genuinely new archimedean component" that earlier analysis left
open therefore has a sharper description. It must make infinity ultrametric without becoming idempotent. Its link
to the number field must be a definable relation, not a ring map.

## Relation to earlier obstructions

- K1 (ObstructionsAbsoluteFrobeniusDerivation): Frobenius lifts modulo p for all elements and all p force F = Q.
  Theorem 2.1 is the exact single-element version and holds over every number field, Q included.
- AdamsFixedPointsForceLegs: legs at Δ are forced. Corollary 3.2 explains this on the Diophantine side, since the
  Frobenius is trivial on Δ and is not a function of the specialised value off the cyclotomic locus.
- K3 (product-formula neutrality of the Cartier relation) is the height-side counterpart; it is requirement G5.

## Open questions

1. Is there a hyperring extension of O_K (for example a quotient of the adèle class hyperring of Connes–Consani)
   on which an Adams-type hyperendomorphism exists and the integer pole law holds at the archimedean places?
2. Does a mod-m pole law at finitely many places with m | e, together with the product formula, ever suffice to
   transport the Artin–Schreier characterisation of an exponent orbit inside a number field?
3. Theorem 3.1 for the q-deformations used in Habiro-ring constructions: does the Frobenius of the Habiro ring of
   a number field descend anywhere off the cyclotomic locus?

## Credits

Function-field undecidability: T. Pheidas, C. Videla, A. Shlapentokh, K. Eisenträger, J. Denef. F₁-geometry:
J. Borger (Λ-rings), M. Kapranov and A. Smirnov (F_{1^n}), A. Connes and C. Consani (arithmetic site, hyperring of
adèle classes), O. Viro (tropical hyperfield). Kronecker, Ostrowski. The trigger is the announcement by L. Alpöge
and coauthor (December 2026; statements only). The single-element Frobenius theorem, the descent theorem, the
pole-law theorems and the gap list are new here in this form, though each proof is short.
