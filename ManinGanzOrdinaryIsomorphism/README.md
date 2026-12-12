# Isomorphism of smooth projective varieties and universal equivalence relations

**Status.** Proposed proof for independent review. The target is the first part of [Ganz, Question 9.15](https://hexagonmath.org/pdf/2612.00860v1#page=139). The arguments use no provisional arithmetic results.

## Main claim

In one smooth projective family over the rational projective line, comparison to one fixed fibre is computably enumerable complete. Pairwise isomorphism realizes every computably enumerable equivalence relation. The answer on rational parameters is the same over $\mathbb Q$, $\overline{\mathbb Q}$, $\mathbb C$ and every characteristic-zero field.

The proposed examples are all birational to one product of K3 surfaces. They are simply connected over the complex numbers and mutually diffeomorphic, with Kodaira dimension zero. They are high-dimensional blowups. The construction gives no undecidability result for K3 surfaces themselves, for surfaces in general or in any prescribed small dimension.

## How to read the proof

Start with [Ordinary isomorphism](Ordinary.md). Its first construction uses an elliptic curve and a matrix parameter. [The projective-line refinement](SimplyConnected.md) replaces the elliptic curve by another K3 surface and the moving graph by a moving point in one surface coordinate. The following three papers supply the lemmas used by both constructions.

| Argument | What it must establish |
| --- | --- |
| [Fixing both conics](OrbitLattice.md) | The ordered stabilizer has exactly the required actions, even when both triples of involutions are prescribed in advance. The appendix includes the lattice descent. |
| [Systems of projective transformations](OrbitSurfaces.md) | Abstract isomorphisms recover every simultaneous constraint. The extra quadric selects even words in the three involutions. |
| [Group relators](OrbitGroups.md) | A finite list of constraints suffices for equality in a two-generator quotient with special relators. Sections 3–4 of the main paper prove that these relators suffice for universality. |

The key change from the [single-surface approach](https://github.com/Dugongue/MathProofs/blob/2c146951dbace5a1f57dcb38ebdf4e86eeda1e39/ManinGanzProjectiveOrbits/NextStabilizer.md) is that several surfaces can share transformation variables. Using a fixed finite product, one can require a group word to give a specified output on one curve while another curve records a quotient of that word. Matching the blowup centers imposes all equations simultaneously. A single ordinary isomorphism witnesses the comparison.

## Boundaries of the result

The specialization step gives existence of rational K3 models. The proof uses finitely many such models once and for all and does not specify their coefficients numerically. This suffices for undecidability. No claim is made of a uniform algorithm to find specializations for arbitrary conic data.

For context, [Yasuda](https://arxiv.org/abs/2107.09277) treats decidable cases including smooth irreducible varieties with big canonical or big anticanonical sheaf. The proposed examples lie outside those positivity regimes. No polarization, marking or chain of allowed intermediate varieties is an input to the test.
