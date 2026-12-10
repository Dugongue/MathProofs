# Unital hardness: every ring with 1 is NP-hard under every bounding device

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## Statement

**Theorem 1 (one reduction for all rings).** There is a polynomial-time map φ ↦ S_φ from 3-CNF formulas to finite systems of polynomial equations with coefficients in {0, 1} (in the language +, ·, 0, 1, noncommuting variables) such that for **every** associative ring R with 1 ≠ 0 (commutative or not, Noetherian or not, of any characteristic):

- (a) if φ is satisfiable, S_φ has a solution in R with all unknowns, and all subterm values, in {0, 1};
- (b) if S_φ has any solution in R, then φ is satisfiable.

**Corollary 2 (no tractable rings).** For every ring R with 1 ≠ 0 and every device whose slices eventually contain {0, 1}, the bounded existential problem is NP-hard; so is the unbounded existential problem with integer coefficients. Hence, unless P = NP, *no* nonzero unital ring has a polynomial-time bounded existential problem, and for rings the P/NP-complete question reduces entirely to NP-membership: a bounded problem over a unital ring is NP-complete iff the device is certificate-compact (CompactnessIsCertificateLength, 1949efd).

**Theorem 3 (semirings).** The same map, with x + x̄ = 1 and x·x̄ = 0, works for every semiring S with 1 ≠ 0 in which each commutative subsemiring containing 1 has a homomorphism onto the Boolean semiring 𝔹 or onto a field. This holds for every ring, and for every semiring that is zero-sum-free and has no zero divisors (N, Q_{≥0}, the tropical semirings, (N, max, ·), 𝔹[G] for every group G).

**Theorem 4 (uniformity over classes).** For every nonempty class K of rings with 1 ≠ 0, "is S solvable in some member of K" and "is S solvable in every member of K" are both NP-hard by the same map: solvability in a field, in a C*-algebra, in a matrix ring of unspecified size, in a division ring, in a group ring. (For arbitrary systems, not of the form S_φ, these problems can be much harder: "solvable in some nonzero ring" asks whether 1 ≠ 0 in the finitely presented ring Z⟨x⟩/(S), a non-triviality problem that is undecidable for noncommutative presentations (an Adian–Rabin-type fact, cited here as background, not used).)

Status: all PROVED.

## Why it matters

In the CSP world the interesting algebras are those that sit on the tractable side. Corollary 2 says that no nonzero unital ring ever does: the multiplicative identity, idempotence x² = x and a commuting test together pp-construct Boolean satisfiability in every ring at once. So any classification of bounded equation problems over rings is a classification of **upper** bounds, i.e. of certificate routes (witness length, polyhedral vertices, succinct certificates, effective heights), never of P versus NP-hard. This explains why every bounded problem over a unital ring in the repository came out NP-hard, whatever the device, and why the interesting variation was always on the upper side (NP, ∃R, the Nullstellensatz problem, PSPACE, Σ⁰₁).

## Corollary table

| Prior result | Special case |
|---|---|
| Larose–Zádori (IJAC 16, 2006) Cor. 3.16: SysPol of a finite ring is in P iff the ring is a zero ring | the unital case of their hard side, now for all rings with 1 including infinite ones and any device |
| FeasibleManinBilinearSystems, 0eaa0f3: B-systems in a constant box NP-complete for every B ≠ 0 | the frame-and-centre compiler maps ring systems over the centre C (a ring with 1) into B-systems; hardness is Theorem 1 for C transported by the compiler (0eaa0f3 uses X² = X, Xe = X for a primitive idempotent e, the same gadget) |
| BooleanGadgetTransferLaw, 5671756, mechanism (G); idempotent semirings retract onto 𝔹 iff they have a strong prime ideal; B-systems over 𝔹[Z] and (N, max, ·) NP-hard | Theorem 3, the 𝔹-homomorphism case |
| IdempotentSemiringBilinearSystems, ff2d8ac: Boolean, finite lattice and tropical semirings, B ≠ 0 NP-complete | Theorem 3 (hard side) |
| MonoidSchemeShadowOfManinsTheorem, 9038dd0: binomial H10 over Z NP-complete | consistent: binomial systems contain x² = x and x·y = 0 but not x + x̄ = 1 in binomial form; hardness there comes from a different encoding (not reproved here) |
| ManinBilinearProblemOverFieldsAndFunctionRings, b8b0dd9; real box ∃R (89c0675); bounded degree over C[z] (6e229b5) | Corollary 2: these are NP-hard by Theorem 1; their content is the upper bound, which is where the device acts |
| **New** | Bounded equations over every noncommutative unital ring (matrix rings M_n(Z), Weyl algebras, quaternion orders, free algebras, group rings Z[G], operator algebras) are NP-hard under every device containing 0 and 1 |
| **New** | "Is this system of noncommutative polynomial equations solvable in some C*-algebra / some field / some nonzero ring" is NP-hard by one uniform reduction (an NP-hardness floor under undecidable or high-complexity problems) |

## Open questions

1. Non-unital rings: an infinite ring with nonzero multiplication but no 1 (e.g. 2Z, the augmentation ideal of a group ring). Larose–Zádori settle finite rings; Theorem 1 needs an identity or at least an idempotent e with eRe ≠ 0.
2. Groups: is there a group-theoretic analogue, "every infinite f.g. group is NP-hard under the word-metric device"? Known for nilpotent groups (053d102); open in general.
3. Theorem 4 for "solvable in every member of K": for K = finite fields this is the complement of an NP-hard problem; is it coNP-complete, or does it climb (Ax's theorem gives decidability of the theory of all finite fields)?

## Credits

B. Larose and L. Zádori (SysPol over finite rings); T. J. Schaefer and S. A. Cook (Boolean satisfiability). The commuting-test reduction is elementary; we found no statement of Theorem 1 in this generality, but the commutative case is folklore and we do not claim it as new.
