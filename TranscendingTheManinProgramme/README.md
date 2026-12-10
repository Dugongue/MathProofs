# Transcending the Manin programme: general theorems (index)

**Status: index of informal packages, none independently audited.** Each package proves one general theorem stated for arbitrary structures, categories of objects, bounded problems or fields; the results of the Manin / Hilbert-tenth programme (Manin's Conjecture 7.2 on systems in values of a bilinear form, the deposited Hexagon papers and the follow-up packages in this repository) appear as corollaries next to classical theorems from outside it.

<!-- INDEX-START -->

## The general theorems

| Package | Commit | General theorem (one sentence) | Status |
|---|---|---|---|
| ExistentialTransmissionTheorem | `1b04a44` | For arbitrary first-order structures: pe-interpreting an infinite f.g. ring transmits undecidability; a rank-2 pe-definable abelian group plus cyclic-membership read-out ("two keys") is equivalent to pe-interpreting (ℤ,+,×); necessity holds for rings f.g. as groups, f.g. commutative rings and monoids, NIP structures, and fails in general (unary algebras). | proved; necessity class-restricted |
| FixedObjectUniversalityForDecisionProblems | `4d86d3f` | A marked decision problem with a pinned bilinear interface has one fixed object whose answer sets, as one integer marking varies, are exactly the c.e. sets; affine interfaces never suffice. | proved |
| CommutatorInterfaceForGroupEquations | `9160b12` | In class-two nilpotent groups with infinite commutator subgroup one fixed system of equations realises all c.e. sets as answer sets; virtually abelian groups give only semilinear sets. | proved for class ≤ 2 |
| NoDichotomyForBoundedExistentialProblems | `4bd2f9a` | Bounded existential problems over structures with a polynomially coded bounding device realise every conjunction-closed NP degree, so a P / NP-complete dichotomy is equivalent to P = NP. | proved |
| LocallyFiniteCongruenceModularDichotomy | `f909488` | Bounded equations over a locally finite algebra in a congruence-modular variety are in P iff the algebra is abelian, NP-complete otherwise, independently of the device (extends Larose–Zádori). | proved |
| CurveLayerMovingInvariantsAndBrauerFiniteness | `30ff991` | Hilbert's tenth problem restricted to curves over a number field or ℂ(t) is Turing-equivalent to Mordell–Weil ranks plus Faltings sets; over ℂ(t) to Picard numbers of elliptic surfaces; the decisive hypothesis is finiteness of a Brauer group one level below the field, not of Sha. | proved; decidability conditional as named |
| EffectiveFinitenessVersusEffectivityForDiophantineSets | `53d0eb8` | For puncture-closed classes of finite Diophantine sets, decision = effective height bound; effective counting gives only bounded mind changes, and Matiyasevich's single-fold representations show counting never upgrades to effectivity formally. | proved |
| BilinearInterfacesOverArbitraryRings | `a912ddf` | For every commutative ring R, answer sets of fixed systems in values of the standard pairing on R^r are exactly the Diophantine subsets of R^m (fixed-pattern universality ⟺ H10(R)); integral partial height-pairing data on one rational elliptic surface (Mordell–Weil lattice E8) or one K3 surface realise every c.e. set. | proved |
| UnitalHardnessForBoundedEquations | `651d6ef` | One polynomial-time map from 3-CNF to noncommutative polynomial systems is correct for every ring with 1 ≠ 0 at once, so no nonzero unital ring has a polynomial-time bounded existential problem; likewise for zero-sum-free semirings without zero divisors. | proved |
| CliffordMonoidsAreTheTractableMonoids | `3318a50` | Bounded equations over a locally finite monoid are in P iff it is a commutative Clifford monoid (semilattice of abelian groups), NP-complete otherwise; uniform algorithm in the table size. | proved |
| ResidueGroupsAndDifferentialUndecidability | `4c35228` (fix `9b69bd9`) | In a differential field of characteristic 0 the residue group {n constant : dy/y = n/s solvable} is pe-definable; when it is a ring it creates undecidability (K(t), K((t)), Puiseux series, K(t)^alg, meromorphic functions with d/dz), and it collapses to the constants exactly in the classical decidable cases (DCF₀, transseries, Liouville-closed H-fields). | proved; q-difference case open |
| CurveLayerOverGlobalFunctionFields | `c835c74` | Over every global function field the curve layer is Turing-equivalent to Mordell–Weil ranks; isotrivial genus ≥ 2 points are finitely many periodic Frobenius orbits and decided unconditionally; decidable modulo Tate for elliptic surfaces over finite fields. | proved; non-isotrivial genus ≥ 2 uses a recalled effective height inequality |
| CurveLayerTowerLawForFunctionFields | `c3709ae` | The curve layer over k(t) reduces to the curve layer over k plus Néron–Severi data of elliptic surfaces over k (equivalence for k algebraically closed); Denef's ℚ(t) and Kim–Roush's ℂ(t₁,t₂) undecidability live in dimension ≥ 2 modulo Tate, Sha and effective Mordell. | proved; placements conditional |

## How they fit together

1. **Where undecidability is created.** The transmission theorem gives the intrinsic criterion (two keys ⇔ pe-interpretation of arithmetic) for structures; fixed-object universality and the commutator interface show the same bilinear key produces *one fixed object* universal for c.e. sets, in topology (a fixed CW pair), lattices, matrix completion and nilpotent groups. Manin's Conjecture 7.2 is the common ancestor: a bilinear form with both arguments unknown.
2. **Where it is absent.** On the geometric side the curve-layer theorems show that for curves over global and function fields no bilinear key is available: the problem is governed by moving invariants (rank, Faltings set, Picard number), each computable under a finiteness conjecture (Sha, Tate, effective Mordell). The tower law shows each transcendental step adds one Néron–Severi invariant, so the known undecidable function fields (ℚ(t), ℂ(t₁,t₂)) must create their undecidability in dimension ≥ 2, consistent with the transmission theorem's requirement of a rank-2 read-out.
3. **Below the wall.** With a bounding device, there is no general P / NP-complete dichotomy (it would imply P = NP), but there is one for locally finite algebras in congruence-modular varieties, with the abelian / non-abelian line of Larose–Zádori and Bulatov–Zhuk; NP-hardness tracks loss of a Mal'cev operation, not the arithmetic keys.
4. **Same object, two questions.** On one rational elliptic surface over ℂ(t), *partial height-pairing data of sections* realise every c.e. set (BilinearInterfacesOverArbitraryRings), while *existence of a section* on any genus-one curve with that Jacobian is decidable (CurveLayerMovingInvariantsAndBrauerFiniteness: ρ = 10, Sha = 0). The difference is exactly the presence of a pinned bilinear interface with both arguments unknown. The same object can be universal for one question and decidable for another.
5. **Below the wall, sharpened.** Every nonzero unital ring is NP-hard under every bounding device (UnitalHardnessForBoundedEquations), and among locally finite monoids the tractable ones are exactly the commutative Clifford monoids. This is consistent with the congruence-modular dichotomy, where the abelian algebras are the affine ones.
6. **Differential fields.** The residue group of a differential field plays the role of the second key: when it is a ring, undecidability is created; when it equals the constants, the classical decidable cases appear.
7. **Effectivity.** For finite solution sets, decision and effectivity coincide on puncture-closed classes; counting results sit strictly between, as Matiyasevich's 1974 example shows. This is the effectivity counterpart of the moving-invariant principle.

## Top conjectures generated

1. **Moving-invariant principle for surfaces.** Point existence on surfaces over a field in the class (number fields, ℂ(t), F_q(t)) is Turing-equivalent to Néron–Severi, Brauer and special-core data plus family invariants such as t ↦ rank E_t; over ℚ some family invariant must then be non-computable (by Bhargava–Burungale).
2. **Necessity of the two keys** for all finitely generated algebraic structures in a variety (beyond the rings, monoids and NIP classes proved).
3. **Higher-class nilpotent and metabelian groups**: fixed-system universality whenever a commutator-type bilinear map with infinite image is pe-definable.
4. **A geometric Matiyasevich example**: a natural class of varieties over a number field with effective counting but no effective height bound (would refute a uniform effective Mordell or need growing genus).
5. **ℂ(t)**: Picard numbers of Jacobian elliptic surfaces with χ = 3 are computable without the Tate conjecture (equivalently, the curve layer of H10(ℂ(t)) is decidable on them).

<!-- INDEX-END -->

## Credits

Koymans–Pagano 2412.01768; Garreta–Miasnikov–Ovchinnikov 1805.02573; Bhargava–Burungale 2611.16130, 2612.08971; Matiyasevich; Davis–Putnam–Robinson; Larose–Zádori; Bulatov; Zhuk; Duchin–Liang–Shapiro; Poonen–Testa–van Luijk 1210.3720; Denef; Kim–Roush; Tan; and the authors credited in each package.
