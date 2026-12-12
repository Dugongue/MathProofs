# Point orbits, conjugacy and dominant morphisms

Six research drafts extending the [ordinary isomorphism papers](https://github.com/Dugongue/MathProofs/tree/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism). The results are proposed proofs awaiting independent verification. No provisional arithmetic announcements are used.

## Main questions

| Draft | What is fixed? | What varies? |
| --- | --- | --- |
| [Individual points](Points.md) | One simply connected smooth projective variety, an embedded line and a reference point | A rational point on that line. Its orbit test is equivalent to isomorphism after blowing up or deleting that point. |
| [Conjugacy](RefGroups.md) | One simply connected smooth projective variety of Kodaira dimension zero and a reference automorphism | Infinite-order automorphisms in one birational conjugacy class |
| [Dominant morphisms](RefGeometry.md) | One smooth projective target | Pairwise nonisomorphic simply connected sources with trivial automorphism groups. Every dominant morphism is a point blowdown up to isomorphism. |
| [Square degrees](RefEtale.md) | One target for all square degrees | A source index and a rational parameter. The index forces the degree of every dominant morphism to the target. |
| [Every positive degree](Degrees.md) | A target for each chosen finite divisibility system | A divisor and a rational parameter. All dominant morphisms are finite étale of the required degree. |
| [Integral K3 lattices](RefPicard.md) | Finitely many specified pairs of tangent conics | A common cubic in seven coefficients. A density-one and effective specialization argument supplies the required surfaces. |

In the first five drafts the fixed-reference decision problems on the indicated inputs are proposed to be complete for computably enumerable sets. Allowing both parameters to vary gives universality under computable reduction of equivalence relations, for the morphism problems at compatible indices and between the specified source and target families. The reductions use rational data and their answers agree over all fields of characteristic zero.

## How to audit the claims

All five reductions depend on the group construction in the earlier papers, particularly the embedding in [§3 of the main argument](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md). A failure there would affect all five.

The point paper gives a separate geometric route. A third singularity supplies a common fixed point, and a projective bundle forces preservation of the coordinate span even if the Picard number jumps. Check the finite-projection argument in §2 and the descent and extension arguments in §§5–6. This version is uniruled.

The remaining reductions use the earlier rank-five construction. The lattice paper checks the integral classes and gives another argument for the monodromy step. The arbitrary-degree paper uses the dominant morphism paper, including its proof that dominant maps between the underlying simply connected models must be isomorphisms. Its curve version has dimension independent of the chosen degree. Its abelian version retains Kodaira dimension zero.

These arguments give no low-dimensional bound suitable for the surface isomorphism problem. The results about morphisms require everywhere-defined maps.
