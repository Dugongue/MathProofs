# Balanced cubes with scalar centroid

These proofs concern ordinary tensor equivalence under independent changes in labeled modes. The main reduction is field-independent. Algorithmic bounds use explicitly represented finite fields.

## Where the unrestricted problem remains

[Symmetric cubes](SymmetricCubes.md) embeds arbitrary three-tensor equivalence into symmetric trilinear forms of linear side length with scalar pair adjoints, scalar centroid and a common invertible contraction in every mode. Independent changes, proportional congruence and even exact special-linear congruence give the same answer on the constructed pairs, over every extension. Thus even this restricted decision problem suffices for unrestricted ordinary comparison.

## Three polynomial-time results

* [Bounded geometric matrix rank](BoundedRank.md) recovers two intrinsic subspaces by spanning maximal kernels. A comparison category handles arbitrary shear terms and unbounded endomorphism algebras.
* [Quotients retaining one mode](Quotients.md) uses only a bounded number of parameters for a smaller comparison, then tests whether one shared transformation lifts. The examples have zero projective Lie stabilizer in every characteristic.
* [Large graded families](GradedFamilies.md) gives decision and exact ordinary and special-linear counts on a recognizable class with at least $q^{(1-\varepsilon)n^3}$ ordinary orbits for any fixed positive $\varepsilon$ and sufficiently large $n$. Its density estimate uses independent sampling within three specified blocks.

The first two arguments use *Deterministic ordinary equivalence for a fixed number of slices* and *Computing the geometric component algebra without factoring*. The last two also use the rectangular estimates or projective charts of *Fixed numbers of matrix slices over every finite field*. In the quotient argument an auxiliary comparison only has to agree on the retained mode. In the counting argument all remaining scalar choices must instead be included with their actual multiplicities.

The restricted algorithms do not cover arbitrary outputs of the symmetric reduction. Consequently unrestricted polynomial-time decision remains unresolved. These are mathematical manuscripts for independent review. No priority claim is made.
