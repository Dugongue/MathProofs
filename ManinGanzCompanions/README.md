# Companions, finite generation and universal comparison

Six research drafts for independent review. The central question is whether isomorphisms over all completions force a finite list of possible global varieties. The collection also studies which group-theoretic tests survive passage to geometry and to finite quotients.

## Start with the two companion papers

[**Infinitely many everywhere locally isomorphic smooth projective varieties**](Companions.md) proposes a counterexample to [Mazur's Conjecture 1, §5](https://arxiv.org/pdf/math/9307231#page=10). It gives a family indexed by powers of two. For two distinct indices and a field of characteristic zero, the claimed criterion for isomorphism is that at least one of $13,17,221$ be a square in the field. This holds over the real numbers and over every $p$-adic field. It fails over the rationals.

This shorter proof uses a triquadric K3 surface with two prescribed conics and a projective bundle. It is independent of the group word problem and of both Picard rank calculations in earlier work. The central verification task is to recover every possible isomorphism on the base of the bundle and then check Galois equivariance.

[**A single companion class with universal rational isomorphism**](UniversalCompanions.md) takes a second route. The proposed comparison test on one sequence is
$$
 (Y_i)_k\simeq (Y_j)_k
 \quad\Longleftrightarrow\quad
 i\,E\,j\ \text{or one of }13,17,221\text{ is a square in }k ,
$$
where $E$ is universal among computably enumerable equivalence relations. Over the rationals this would encode every such equivalence relation. Over every completion the answer is always yes. The common complex variety would be simply connected of Kodaira dimension zero with finitely generated full automorphism group.

The distinction from the earlier [finite-precision results](https://github.com/Dugongue/MathProofs/tree/6f47b06a3418d05e226668fbf3ce74c34825bf5e/ManinGanzFinitePrecision) matters. Compatible local isomorphisms now exist at each good prime. The comparison that can fail is passage from the local fields to the rationals.

## Four structural results

| Draft | Main proposed result |
| --- | --- |
| [Finite generation](Generation.md) | In a single smooth projective family, deciding finite generation of the full geometric automorphism group is undecidable. In negative instances it surjects onto a free group of countably infinite rank. |
| [Exact transfer](Transfer.md) | Subgroup membership and membership in the profinite closure transfer simultaneously to ordinary and profinite conjugacy. Even conjugacy in the completion can be undecidable. |
| [Involutions and real forms](Swaps.md) | One fixed complex variety has a sequence of real forms whose isomorphism relation is universal. The proof converts group relations to conjugacy of involutions. |
| [Degree spectra](DegreesFurther.md) | A fixed embedded abelian surface suffices for an undecidable set of degrees of its translates. With a finitely generated full automorphism group the test uses a fifth power of an elliptic curve. The ambient variety can have large dimension. |

## How the transfer works

1. Group constraints are imposed by matching graphs on marked rational curves. Forgetting the internal variables retains precisely the chosen relation on the two endpoints.
2. Doubling paths permits involutions that exchange matching copies. Simultaneous conjugacy then tests whether several endpoint constraints admit one common solution.
3. A quadratic character decides whether the corresponding constraint is visible over the comparison field. The three particular characters above are individually nontrivial over the rationals, but every completion makes at least one trivial.
4. The universal construction arranges that every two of the constraints are solvable. Satisfying all three is exactly membership in a prescribed subgroup. The coset construction in §2 of the universal paper applies to any finitely generated subgroup of a finite product of finite-rank free groups.

The new algebraic checks include the module argument in §2 of the universal paper, the three-edge cycle and the finite three-skeleton in the finite generation paper, and the recovery of exactly the intended switches in §4 of the involution paper. The stronger geometric results use the [earlier K3 and shift constructions](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism). The shorter companion paper can be reviewed separately.

No claim of priority or external verification is made. No provisional arithmetic announcements are required.
