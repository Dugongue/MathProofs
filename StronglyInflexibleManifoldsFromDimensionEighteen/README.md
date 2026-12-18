# Strongly inflexible simply connected manifolds from dimension 18

**Status:** informal written proofs, for review. Not independently audited. The two families are proved by hand; exact computer checks (cohomology, derivations, the class of ∂ν) agree for the first members. One item is partial (see below).

A closed oriented manifold T is *strongly inflexible* if the set of degrees of maps M → T is finite for every closed oriented M of the same dimension. The paper *Simply connected strongly inflexible manifolds* (D. Ganz, December 2026; short version in [SimplyConnectedStronglyInflexibleManifolds](../SimplyConnectedStronglyInflexibleManifolds/)) produced simply connected examples in dimension 36, in every even dimension ≥ 36 and in odd dimensions from 71 (≡ 3 mod 4) and 109 (≡ 1 mod 4); before that the smallest simply connected inflexible manifold known had dimension 64. This note lowers the dimension to 18 and fills every odd dimension from 21.

## Main results

| # | Statement | Status |
|---|---|---|
| 1 | **Even family.** E_j (j ≥ 0): generators x, y, u, v of degree 2; a, b, c, e, f of degree 3; z of degree 7+2j; da = uv, db = yv, dc = yu, de = xv, df = x², dz = y^j(ube − yae + xab) + xy^{3+j} + y^{4+j} + u^{4+j} + v^{4+j}. It is elliptic of formal dimension 18+2j and rationally inflexible. | Proved |
| 2 | **Odd family.** O_j (j ≥ 0): generators x, y, u, v of degree 2; a, b, c, e, f, g of degree 3; z of degree 7+2j; da = v², db = uv, dc = yv, de = yu, df = xu, dg = x², dz = y^j(vbc − uac + yab + vef − ybf + xbe) + xy^{3+j} + y^{4+j} + u^{4+j}. It is elliptic of formal dimension 21+2j and rationally inflexible. | Proved |
| 3 | **Criterion.** For an algebra S ⊗ Λz with S pure, generated in degrees 2 and 3 with monomial quadratic differentials: if the stabiliser of the span of the quadrics is diagonal plus a strictly triangular part, and the multigraded pieces of dz are non-exact, separated and have affinely independent characters, then every degree-zero derivation is nilpotent, so the algebra is rationally inflexible when elliptic. | Proved |
| 4 | Simply connected closed strongly inflexible manifolds exist in **every even dimension ≥ 18 and every odd dimension ≥ 21**. Gromov's question on finite functorial semi-norms (do they vanish on simply connected classes?) has a negative answer in each of these degrees. | Proved |
| 5 | The models E_j and O_j themselves are realised by closed manifolds for every n in that set except possibly n = 20, 24, 28, 32 (products of two even-family members cover multiples of 4 from 36). | Proved |
| 6 | For n = 20, 24, 28, 32: realisation of E_1, E_3, E_5, E_7 themselves needs the intersection form on the middle cohomology to be hyperbolic; an explicit Lagrangian is given, but the form was computed by machine only. (Existence of strongly inflexible manifolds in these dimensions is item 4 and does not depend on this.) | Partial |
| 7 | An explicit 93-term certificate P with dP = ∂(y^9) for E_0, the 18-dimensional algebra. | Finite identity, found and verified exactly by computer |
| 8 | Lower bound unchanged: no rigid class in positive degree ≤ 7. With the converse theorem of [StrongInflexibilityIsRationalInflexibility](../StrongInflexibilityIsRationalInflexibility/), the smallest dimension of a simply connected strongly inflexible manifold lies in [8, 18]. | Open: dimensions 8–17 and 19 |

By the converse theorem, every simply connected strongly inflexible manifold has a rationally inflexible minimal model; so manifolds with rationally inflexible model also exist in dimensions 20, 24, 28 and 32, although it is not shown that E_1, E_3, E_5, E_7 are their models.

## File

- [Proof.md](Proof.md): definitions, the criterion, both families with complete proofs, consequences, the explicit certificate, and the search data.

## Enumeration-only data

Searches over algebras of the shape "pure part in degrees 2 and 3 plus one or two further generators" found no rationally inflexible example of formal dimension below 18, and none in dimension 19; random algebras with generators in degrees 2–9 showed no rigid class in degrees 8–12. These are searches, not proofs; the exact search spaces are listed in the file.

## Open questions

1. Is there a simply connected Sullivan algebra with a nonzero rigid class in some degree from 8 to 17, or in degree 19?
2. A hand computation of the middle intersection forms of E_1, E_3, E_5, E_7.
3. Any lower bound above 7.

## Credits and prior work

Inflexible rational homotopy types: Arkowitz and Lupton; Crowley and Löh (manifolds in dimensions 64, 108, 208, 228 and the link to functorial semi-norms); Amann; Costoya and Viruel; Costoya, Méndez and Viruel. Ellipticity and the formal dimension formula: Halperin; Félix, Halperin and Thomas. Realisation of rational types by manifolds: Sullivan; Barge. Gromov's question: Gromov, Metric Structures 5.35. Prior art for dimensions below 36 was not searched beyond these sources.
