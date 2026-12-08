# The Boolean Laurent semiring 𝔹[t, t⁻¹] is undecidable

**Status: proved, informal, not independently audited.** The only undecidability input is the Davis–Putnam–Robinson–Matiyasevich theorem. No computation is used as proof. No hypothesis beyond ZFC.

## Setting

For an abelian group G, the Boolean group semiring 𝔹[G] has as elements the finite subsets of G, with addition = union, multiplication = Minkowski sum X·Y = {x + y}, 0 = ∅ and 1 = {0}. In F₁ language, 𝔹[G] = F₁[G] ⊗_{F₁} 𝔹 is the base change of the monoid algebra F₁[G] (the F₁-torus with character group G) to the Boolean semifield. For G = Z it is the semiring of Boolean Laurent polynomials 𝔹[t, t⁻¹].

`BooleanGroupSemiringsAndTheIdempotenceWall` (`c817a36`) proved Σ⁰₁-completeness for torsion-free rank ≥ 2 and NP-completeness for finite G, and left G = Z open. Its §6 argued that recovering a chain length inside Z needs a bound M > xy, which seemed unavailable without multiplication. This package closes the case.

## Results

| # | Statement | Status |
|---|---|---|
| A | **𝔹[Z] is undecidable.** Solvability of finite systems of polynomial equations over 𝔹[Z], with constants 1 = {0} and t = {1}, is Σ⁰₁-complete. | proved |
| B | **Every non-torsion G.** If G contains an element g of infinite order, solvability over 𝔹[G] with constants 1, {g} is Σ⁰₁-hard, and Σ⁰₁-complete when G is computable. For 𝔹[G] the dividing line is therefore torsion versus non-torsion, not the torsion-free rank. | proved |
| C | **Retraction transfer.** If a semiring S contains a subsemiring S₀ and a homomorphism r : S → S₀ with r restricted to S₀ the identity, then systems with constants in S₀ are solvable over S iff they are solvable over S₀. Hence, for every additively idempotent, zero-sum-free semiring K without zero divisors, K[G] retracts onto 𝔹[G], and its positive-existential theory with constants 1, g is Σ⁰₁-hard whenever g has infinite order. This covers formal tropical Laurent polynomials T[t, t⁻¹] over T = (R ∪ {−∞}, max, +) and over T_Z, and 𝔹[Z^r] for every r ≥ 1. | proved |
| D | **Manin form.** Scalar Manin systems Σ u_i v_j (+ c) = Σ u_i v_j (+ c) over 𝔹[Z], and systems for every fixed integral B with a scalar direct summand, are Σ⁰₁-complete (via Lemma 2 of `c817a36`). | proved |
| E | **What the finite sets add.** Existential Presburger arithmetic with divisibility is decidable (Lipshitz 1978), and 𝔹[Z] interprets it through singletons. The extra power is a bounded universal quantifier supplied by non-singleton sets: the predicate Win(g, e, A, M) ⟺ e ∈ N·g and every k·g with 0 ≤ k·g ≤ e has residue ≤ A modulo M. ∃(Z, +, \|, Win) is Σ⁰₁-complete. | proved |
| F | **Selective shadows stay decidable.** Every homomorphism from 𝔹[Z] to a selective semiring (x + y ∈ {x, y}) identifies {0, 2} with {0, 1, 2}. So 𝔹[Z] is not a subdirect product of selective semirings, while its selective quotient T_Z = (Z ∪ {−∞}, max, +), via X ↦ max X, is NP-complete. | proved |

## The mechanism in one paragraph

Encode a natural number x by the singleton {x}. The chain predicate of `c817a36` defines e ∈ N·g for units g, e. For a product z = x·y, choose an unknown bound A ≥ every value of the instance and an unknown modulus M > 2A, and ask for a chain with step y + M from 0 to z + x·M. Without control, the chain may overflow: k·y may exceed M for some k ≤ x, and then the digits mix. The fix is a **window** set W = [0, A] + {b·M : b in a finite range}, built from an exact interval and an arithmetic progression. Requiring the whole chain to lie in W forces k·y ≤ A at every step, by induction, because each step adds y ≤ A to a low digit ≤ A and 2A < M. Then base-M digits are unique, and the endpoint z + x·M = j·(y + M) gives j = x and z = x·y. The bound that was missing is not M > xy but "no overflow along the chain", and finite non-singleton sets express it.

## Corrections to earlier packages

- `c817a36` §6 and its table: 𝔹[Z] is not open; it is Σ⁰₁-complete. "Rank of the unit group" is not the dividing line in the 𝔹[G] family; torsion versus non-torsion is.
- `SemilatticeMethodsForManinIndex` (`35f36b7`) and `LengthThreeClosingRelationLaw` (`8d55ded`) say that idempotent length-3 relations do not ignite. That holds for **selective** (tropical, totally ordered) relations. It fails for the free idempotent relation x + x = x over a monoid with an element of infinite order: 𝔹[Z] has a rank-1 unit group and is undecidable.
- `BilinearReadOutIgnitionLaw` (`2eb5f05`): no contradiction. Its rank-1 ceiling concerns shadow-only proofs landing in ∃(Z, +, \|). This proof is not shadow-only; it uses the window sets, which interpret more than (Z, +, C).

## Open questions

1. 𝔹[N] (finite subsets of N, the Boolean polynomial semiring 𝔹[t]). There are no nontrivial units, and we do not know a positive-existential definition of singletons.
2. 𝔹[G] for infinite torsion G, e.g. Q/Z or (Z/2)^(ω).
3. Every fixed nonzero integral B over 𝔹[Z] (no scalar summand): Σ⁰₁-complete as in the scalar case? Neither normalisation tool of `ff2d8ac` applies.
4. The number of unknowns needed: the reduction is linear in the size of a DPRM instance; no attempt was made to minimise.

## Credits

Davis, Putnam, Robinson, Matiyasevich (DPRM); Lipshitz, *The Diophantine problem for addition and divisibility* (1978); Deitmar (monoid schemes, F₁); Connes–Consani (characteristic one, T_Z); Lorscheid (blueprints). Equations over sets of integers with possibly infinite sets were studied by Jeż and Okhotin; that is a different regime (infinite solutions allowed) and not used here. Earlier packages in this repository: `BooleanGroupSemiringsAndTheIdempotenceWall` (`c817a36`), `IdempotentSemiringBilinearSystems` (`ff2d8ac`), `SemilatticeMethodsForManinIndex` (`35f36b7`), `BilinearReadOutIgnitionLaw` (`2eb5f05`), `LengthThreeClosingRelationLaw` (`8d55ded`), `BooleanGadgetTransferLaw` (`5671756`).

See `PROOF.md`.
