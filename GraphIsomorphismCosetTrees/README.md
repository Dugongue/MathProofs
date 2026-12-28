# Graph isomorphism with nonnormal map kernels

An assignment in a graph comparison can specify both the destination of a point and a map at that point. These readings are cosets. If their stabilizer is nonnormal, multiplying two readings as group elements is undefined. Passing to the normal core can introduce a large module outside the hypotheses of the locality theorem.

We work with [Xuda Ye, *A faster deterministic algorithm for graph isomorphism*, version 1](https://hexagonmath.org/2612.07827v1). These are written proofs for review. Applications to that manuscript are conditional on its cited structural results. We have not independently verified its graph algorithm.

**Main result.** Simultaneous processing of all grades of a physical block extends to arbitrary map kernels. Replace a whole map by successive actions on the children of a coset tree. Translate the operands of each test together. After a cut, the equal sizes of the fibres over the prescribed paths make the right difference of two witnesses well defined on all surviving tests. No module bound on the extra interval down to the normal core is required.

The remaining cost depends on the number of abelian steps. We give a way to reduce that number by retaining only part of a map and recovering exact joint readings at the end. In one family this takes the length from arbitrarily large to one, even though every bounded list of output slots alone can miss the defining equation.

## Reading order

| Note | Question answered |
| --- | --- |
| [Abelian steps](Depth.md) | How many steps does an exact coset take? The bound in terms of subnormal defect and derived length is sharp. |
| [Coset trees](Trees.md) | Why do witnesses still compose after deletions, and why does a test still fit on a short frame? |
| [Simultaneous comparison](Transfer.md) | How do the positions, abelian coefficients and changing moving counts enter the locality recurrence? |
| [Shortening maps](Lifting.md) | Which information can be dropped when exact maps can be restored jointly on all tests? |
| [Deep classes](Correction.md) | Why can taking a common derived quotient lose a four-point affine relation? |

## Quantitative scope

Let $w$ be the conditional point allowance, $z=\log_2(2q)$ for the field size $q$, and $L$ the longest required chain of abelian steps at a single occurrence after the entering keys are fixed. One can use the shorter chains of the lifting theorem when its inclusions hold. The logarithmic multiplier for the locality radius in one block is at most

$$
 O_A\bigl((1+L+w\log(2+w))w^3z\bigr).
$$

This replaces repeated charges for separate grades by a single sequence. At $w=O_A(\sqrt{x/z})$ and $L=O_A(x^{3/2})$ the bound is $O_A(x^3/\sqrt z)$, compared with the $O_A(x^{7/2}/\sqrt z)$ allowance in Lemma 60.8. This calculation bounds a radius used inside the proof.

**The unrestricted exponent remains open in this approach.** A rank-two interval can encode a regular quotient of arbitrarily large derived length. A different rank-two example rules out independent choices of deep classes even with every destination fixed. The unresolved step is to bound the length needed for the actual graph comparisons while retaining relations among those choices. We obtain neither a faster unrestricted graph algorithm nor a proof that graph isomorphism is in polynomial time.
