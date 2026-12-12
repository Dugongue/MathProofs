# Diophantine sets over rings of integers of totally real algebraic fields are the sets enumerable from the root set

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

Let L be a totally real algebraic field, possibly of infinite degree over ℚ, and suppose ℤ is Diophantine over its ring of integers O_L. By Mazur–Rubin–Shlapentokh (arXiv 2208.09963) this holds whenever some elliptic curve E/ℚ of positive rank gains no rank over L, and then one integer system works for all such L. We prove the MRDP theorem for these rings, relative to the root set Root(L) = {f ∈ ℤ[x] : f has a root in L}:

- X ⊆ ℕ is Diophantine over O_L if and only if X is enumeration reducible to Root(L).

Over a number field this is the classical statement, because Root is computable. Over infinite L there are two obstacles: a conjunction of unboundedly many root conditions, and the evaluation g(θ) of a polynomial of unbounded degree. The first is removed by passing to a compositum. The second is replaced by a linear divisibility (b − θ) | g(b) in O_L together with a Diophantine bound on the conjugates of θ (Siegel's four-square theorem in totally real fields) and a norm-size argument.

## Main results

| # | Statement |
|---|---|
| Prop 2.1 | For totally real L with ℤ Diophantine over O_L, the relation "θ ∈ O_L is a root of the monic integer polynomial with code g" is Diophantine over O_L, uniformly in g. |
| Cor 2.2 | Root(L) and O_L ∖ ℤ are Diophantine over O_L. |
| Thm 3.1 | X ⊆ ℕ is Diophantine over O_L ⟺ X ≤_e Root(L). |
| Cor 3.2 | HTP(O_L) ≡_m K_{Root(L)}, the enumeration-complete set over Root(L). If Root(L) is total, HTP(O_L) ≡_m Root(L)′. |
| Cor 3.3 | If Root(L) is total, the Σ_n fragment of Th(O_L) is Σ⁰_n(Root(L))-complete for every n ≥ 1 (prenex shift 0), and Th(O_L) ≡_T Root(L)^(ω). |
| Prop 4.1 | Every totally real L with E(L)/E(ℚ) torsion, for a fixed E/ℚ of positive rank, satisfies the hypothesis with one integer system. Example: ℚ(ζ_{p^∞})⁺, where MRDP holds verbatim (Diophantine = c.e.). |

## What changed versus earlier packages

- **AlgebraicFieldsHilbertTenthSpectrum**, open question 5 ("if ℤ is Diophantine in K, must Root(K)′ ≤_T H10(K)?"). It is answered for rings of integers of totally real algebraic fields: yes when Root(L) is total, and in general in the sharper form HTP(O_L) ≡_m K_{Root(L)}. For fields the question stays open, because the divisibility step needs integrality.
- **DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing** proved "Diophantine = e-reducible to the ring" for subrings of number fields. This is the analogue for rings of integers of infinite totally real fields, with the root set in place of the ring.
- **NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree** found only a positive prenex shift for the fields K_S. For the rings treated here the shift is 0.

## Open questions

1. The field version: if ℤ is Diophantine in an infinite algebraic field L, is every X ≤_e Root(L) Diophantine over L?
2. Quadratic extensions of totally real fields (CM case), also covered by Mazur–Rubin–Shlapentokh: is "bounded house" Diophantine there?
3. Is Root(L) total for every totally real L with ℤ Diophantine over O_L?

## Credits

B. Mazur, K. Rubin and A. Shlapentokh (existential definability from rank stability, arXiv 2208.09963); B. Mazur and K. Rubin (diophantine stability); A. Shlapentokh, K. Kato, K. Ribet, D. Rohrlich (abelian fields with finitely many ramified primes); C. L. Siegel (four squares); Y. Matiyasevich, M. Davis, H. Putnam, J. Robinson (MRDP). For the number-field comparisons: Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).
