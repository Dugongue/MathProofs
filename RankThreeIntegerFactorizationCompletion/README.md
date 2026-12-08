# One pairing suffices for the dot product on Z³: rank-3 integer factorization completion is undecidable

**Status: proved, informal, not independently audited.** The only undecidability input is the Davis–Putnam–Robinson–Matiyasevich theorem (for Z), and, for the rational corollary, the theorem of Bhargava–Burungale that Z is Diophantine in Q (arXiv 2611.16130). No computation is used as proof.

## Question

`MonoidSchemeShadowOfManinsTheorem` (`9038dd0`) introduced the pairing threshold τ(B): the least number of pairing terms per equation that makes Manin bilinear systems for B undecidable. It proved τ(B) = 2 for every nonzero monomial (F₁-definable) B, and τ(B_n) = 1 for the dot product B_n(u, v) = u·v on Zⁿ with n ≥ 5, leaving n = 2, 3, 4 open. `LengthThreeClosingRelationLaw` (`8d55ded`) predicted τ(B₂) = 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **τ(B₃) = 1.** For the dot product on Z³, systems of single-pairing equations u_i·v_j = c (left unknowns u_i ∈ Z³, right unknowns v_j ∈ Z³, c ∈ Z) are Σ⁰₁-complete. H10(Z) many-one reduces to them with right-hand sides in {0, ±1} plus the constants of the instance. Hence τ(B_n) = 1 for all n ≥ 3. | proved |
| 2 | **Matrix form.** Given a partial integer matrix (finitely many specified entries), deciding whether there are integer matrices L ∈ Z^{3×I}, R ∈ Z^{3×J} with (LᵀR)_{ij} equal to every specified entry is Σ⁰₁-complete. The same holds for every inner dimension k ≥ 3. For k = 1 the problem is in NP. k = 2 is open. | proved (k ≥ 3, k = 1) |
| 3 | **Any commutative ring.** For every commutative ring R, H10(R) many-one reduces to one-pairing B₃-systems over R, i.e. to inner-dimension-3 factorization completion over R. Over Q this problem is therefore undecidable (Bhargava–Burungale). Over F_q(t) it is undecidable (Pheidas, Videla). | proved (reduction); undecidability as cited |
| 4 | **Scalar forms.** Let B(u, v) = uᵀGv with an integral matrix G, with Smith invariant factors d₁ \| d₂ \| …. If rank G = 1, then τ(B) = 2. If rank G ≥ 3 and d₁ = d₂ = d₃, then τ(B) = 1; this covers every unimodular form of rank ≥ 3. | proved |
| 5 | **The F₁-width.** Define the width w(B) of a scalar form as its rank, the least number of monomials u_a v_b in any basis. Then w = 1 gives τ = 2, and w ≥ 3 (equal leading invariant factors) gives τ = 1. A single equation of width w is an additive relation of length w + 1, so inside one pairing the threshold lies between length 3 (w = 2, open) and length 4 (w = 3, undecidable). | proved, except w = 2 |

## Why three coordinates suffice

The n = 5 construction of `9038dd0` uses five coordinates, but only three roles are needed: a **left-affine** coordinate (equal to 1 on left gadget vectors), a **data** coordinate, and a **right-affine** coordinate (equal to 1 on right gadget vectors). With left (1, x, 0) and right (q, y, 1), the pairing is q + xy, so a single equation makes q = −xy. Linking a coordinate of two vectors uses a fresh vector whose free entry sits in the other side's affine coordinate. Addition uses one left vector (1, a, b) against a right vector (r, 1, 1), giving r = −(a + b). The full gadget list is in `PROOF.md`.

## Why two coordinates resist

With n = 2, a product of two free entries leaves no third coordinate for an affine 1. Every vector that carries a product has both coordinates free, and linking one coordinate of such a vector to another vector picks up the product with the other coordinate. Every linking attempt we tried either creates a new product or only bounds values by divisors of constants. We do not know whether rank-2 integer factorization completion is decidable.

## Open questions

1. τ(B₂): is inner-dimension-2 integer factorization completion decidable? Equivalently, systems x_i·y_j + x′_i·y′_j = c.
2. Scalar forms of rank ≥ 3 with unequal leading invariant factors (e.g. u₁v₁ + u₂v₂ + 2u₃v₃). The construction needs every linking variable to divide correctly. We expect τ = 1.
3. Vector-valued B (p ≥ 2 output coordinates). A one-pairing equation fixes all output coordinates at once, so a width-3 output coordinate does not obviously suffice. Conjecture of `9038dd0`: τ(B) = 2 iff B is monomial.
4. Minimal number of unknowns, and whether the constants can be restricted to {0, ±1} without instance constants (they can be compiled from 1 by addition gadgets; not checked for size).

## Credits

Davis, Putnam, Robinson, Matiyasevich (DPRM); Manin, *Rational homotopy type and computability* (arXiv 2007.10632); Bhargava–Burungale (arXiv 2611.16130); Pheidas (1991) and Videla (1994) for F_q(t); Deitmar and Lorscheid for the F₁ vocabulary. Low-rank matrix completion over fields has a large literature with universality-type results; we did not check whether the field case of Result 3 appears there, and the integer statement we did not find. Earlier packages in this repository: `MonoidSchemeShadowOfManinsTheorem` (`9038dd0`), `LengthThreeClosingRelationLaw` (`8d55ded`), `BilinearDiophantineUndecidability` (`6ef5a65`), `PortfolioTop30` (`2c33be3`).

See `PROOF.md`.
