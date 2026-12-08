# Semilattice methods for the Manin programme (index)

**Status: informal, not independently audited.** This index covers ten packages that apply commutative idempotent semigroups to the Manin bilinear-undecidability programme. The structures used are semilattices, idempotent semirings, Clifford monoids (semilattices of groups), strong semilattices of rings, Pierce sheaves, F_1 / monoid schemes and tropical semifields. The programme itself covers Manin's Conjecture 7.2 (`BilinearDiophantineUndecidability`, `6ef5a65`), H10 over fields, the concurrence wall (`ConcurrenceWallExtensionsIndex`, `c71dba9`), and complexity-in-a-box.

## Packages

| Package | Commit | Result | Status |
|---|---|---|---|
| IdempotentSemiringBilinearSystems | `ff2d8ac` | Frame normalisation without inverses: the idempotent power A^N of a frame replaces A⁻¹. Over 𝔹, finite bounded distributive lattices and T_N, T_Z, T_Q, T_R, every fixed nonzero integral B is NP-complete and B = 0 is in P. | proved |
| BooleanGroupSemiringsAndTheIdempotenceWall | `c817a36` | There is no idempotence wall. In 𝔹[G], positive-existential solvability and scalar Manin systems are Σ⁰₁-complete when G has torsion-free rank ≥ 2. Finite G is NP-complete. | proved; 𝔹[Z] and (N, max, ·) open |
| TropicalShadowsOfManinSystems | `4e6d39e` | v_p / finite-place tropical shadows are a necessary NP test. For every fixed nonzero B, one fixed shadow has a Σ⁰₁-complete fibre. Hardness lives in archimedean size. | proved; uses the ManinExtensions fixed-pair construction |
| CliffordSemilatticeBackEnds | `654d426` | Push-down lemma. Over a finite semilattice Y, a strong semilattice is undecidable iff some component is, for virtually nilpotent groups and for rings with finitely generated additive group. | proved (hard side from Manin 7.2 / Koymans–Pagano) |
| CliffordGluingCreatesBilinearHardness | `5840f41` | Gluing F_k over abelian components with joint shadow rank ρ ≥ 2 is Σ⁰₁-complete, although both components are decidable. ρ = 0 is decidable. | proved; ρ = 1 open |
| SemilatticeRowGadgetNoGo | `ca29aa3` | No normal band admits even a one-term row gadget; (G4) is the unique failing clause. A computable locally finite semilattice has Σ⁰₁-complete equations. | proved; general bands open |
| DiophantineLatticeOfFinitelyPresentedRings | `a15279c` | H10 of every commutative ring is an ideal of one distributive lattice D. Products give meets, directed colimits give joins, and the Pierce sheaf is a prime decomposition. The degree profile is not a join map. | proved |
| PierceStalkTransferForManinBilinearSystems | `8d8ed83` | Stalkwise transfer fails both ways with infinitely many stalk types: every degree occurs with uniformly decidable stalks. With finitely many types the degree is the join of the minimal ones. Boolean powers are covered. | proved |
| TropicalConcurrenceWall | `85a7245` | Tropical incidence realisability is Γ-independent, in NP and polyhedral, so there is no wall and no Mnëv universality. Constant-coefficient tropical data over (K, v) inherit the wall of the residue field. Q-valuated matroids over k((t^Q)) are equivalent to Th_∃⁰(k). | proved; one step via Anscombe–Fehm |
| MonoidSchemeShadowOfManinsTheorem | `9038dd0` | The support semilattice reduces binomial H10 to one torus. It is NP-complete over Z and in NP ∩ coNP over Q, and three monomials carry full H10. The pairing threshold is τ(B) = 2 for monomial (F_1) B and τ = 1 for the dot product on Z⁵. | proved; τ for small dot products open |

## Main dividing line

Idempotence by itself is neither a source of hardness nor a wall.

1. **Purely multiplicative or idempotent data are decidable.** This covers binomial systems over Z, Q and fields (support semilattice plus unit group), tropical incidence geometry, finite and tropical idempotent semirings (NP-complete or P, B = 0 versus B ≠ 0), and normal bands as row-gadget targets.
2. **Undecidability needs an additive relation of length 3.** That relation can come from a second pairing term, from the additive width of B within one output coordinate (dot product), from Minkowski sums over a group of rank ≥ 2 (𝔹[Z²]), from gluing structure maps of rank ≥ 2 (Clifford), or from infinitely many Pierce or stalk types.
3. **Semilattices are the right bookkeeping for base change.** Ring-level H10 is an ideal of a distributive lattice of finitely presented rings, and the Pierce sheaf is its prime decomposition. Concurrence-wall data over valued fields descend to the residue field.

The rank-1 cases are open in three separate places: 𝔹[Z], Clifford gluing at ρ = 1, and dot products on Z^n with n ≤ 4. In each, a single unit or a single extra additive direction is not yet known to suffice.

## Open questions

- 𝔹[Z] and (N, max, ·): is there a rank-1 wall?
- Clifford gluing at shadow rank 1, the free-group analogue of word equations with length constraints.
- τ(B) for the dot product on Z², Z³, Z⁴. Conjecture: τ(B) = 2 iff B is monomial.
- Every fixed nonzero B over 𝔹[Z²], where neither idempotent powers nor a top element are available.
- A ring whose stalks are all undecidable but which is decidable as a whole.
- Coinitiality of S_B in D for general integral B, which amounts to naturality of the compiler in the base ring.
- Tropical incidence: is every partial linear space tropically realisable, and is the problem NP-hard?
- Constant-coefficient realisability over (Q, v_p).

## Corrections recorded in this round

- "Locally finite ⇒ equations decidable" is false for infinite computable semilattices. It is true for finitely generated ones (`ca29aa3`).
- "Every additively idempotent semiring is decidable for bilinear systems" is false (`c817a36`).
- The degree profile of H10 across rings is not a join-semilattice map into Turing degrees (`a15279c`).

## Credits

Each package lists its own sources. These include Koymans–Pagano (arXiv 2412.01768), Bhargava–Burungale (arXiv 2611.16130), Manin (arXiv 2007.10632), Pierce, Deitmar, Lorscheid, Eisenbud–Sturmfels, Speyer, Anscombe–Fehm, Robinson (ACVF) and DPRM.
