# Integral binary restriction and tensor isomorphism

Four research drafts with written proofs. The statements below describe the proposed results and their limits. Independent review is pending.

## [Integral restriction to binary tensors](WRestriction.md)

Let $S$ be an integral three-tensor of geometric rank $g$ over $\overline{\mathbb Q}$ and let $T$ be any integral $2\times2\times2$ target, including $W=e_{112}+e_{121}+e_{211}$.

* At $g\ge5$, integral restriction is equivalent to restriction modulo every positive integer. For concise targets, integral solutions approximate any finite selection of integral local solutions when solutions exist at every prime. The [previous general bound](../IntegralSubrankAndTensorIsomorphism/Approximation.md) for $W$ was ten.
* At $g=4$ with a support of dimension at least five, restriction is decidable. For $W$ the proof separates the regular local branch from a possible second branch on three unique rational subspaces. With a support of dimension at least seven the ordinary local criterion suffices.
* More generally, decidability holds whenever the order-four minors of the matrix of four pair contractions have polynomial gcd one for some ordering of the modes. This includes examples at $g=3$.

The unrestricted integral $W$ problem remains open here, including geometric rank four with all three support dimensions four.

## [Finite-field transport in every fixed tensor order](NextTransport.md)

For every fixed order bound, under centralizers of operators with each elementary divisor occurring at most twice, decision and exact counting of transporters are Las Vegas polynomial time over finite fields and deterministic polynomial time in fixed characteristic. Arbitrary Jordan lengths are allowed. The result includes isometry groups satisfying the condition on their asymmetries and flags with all successive dimensions one or two.

The proof extends [the order-three argument](../IntegralSubrankAndTensorIsomorphism/Filtered.md) using a calculation of cocycles for simple binary modules and a classification of the possible projections of stabilizers. It addresses a restricted case of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). Arbitrary multiplicities and growing tensor order remain outside the result.

## [Linear proof degree for algebra tensors](NextDegree.md)

For geometric nonisomorphism to a multiplication tensor of a unital associative algebra of dimension $n$, the draft gives degree $O(n+1)$ Nullstellensatz and ordinary Polynomial Calculus refutations in every characteristic when all basic corners have dimension at most one. Matrix multiplicities are unrestricted. The bound also holds for a larger class in which the active corners are spanned by products through one-dimensional corners.

Under vanishing of the diagonal radical corners a separate reduction transfers degree $D$ on the basic comparisons to degree $O(n+D+1)$ on the original equations. The unrestricted questions of [Galesi, Grochow, Pitassi and She](https://arxiv.org/pdf/2305.19320#page=31) remain open here.

## [Integral pencils and arbitrary matrix orders](NextOrders.md)

The draft gives deterministic polynomial-time many-one equivalences between integral matrix similarity, fixed-variable integral pencil isomorphism, and right ideal principality for arbitrary orders in explicit products of matrix algebras over number fields. Allowing substitutions with at least three geometric rank drops gives a truth-table equivalence.

For rational matrix factors, nilpotent similarity and purely singular fixed-variable pencils already suffice. This rational-factor problem has unconditional NP and coNP certificates. The reduction to commutative principality alone and general moving substitutions with fewer than three rank drops are separate questions.
