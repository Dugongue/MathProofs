# Sparse words under a product of permutation groups

Let $\mathcal C$ be the class of groups excluding a fixed sufficiently large alternating group as a section. It is closed under sections and extensions and has the polynomial primitive order bound used in [the tree argument](../ModularVertexFlags/Algorithm.md). Throughout, all polynomial bounds are uniform in total input size.

For each position $i$ take an explicit alphabet $X_i$, a permutation group $H_i$ and a supplied subgroup $L_i\le H_i$ in $\mathcal C$ of polynomial index. All groups are given by generators. For two explicit sparse lists of words in $\prod_i X_i$, allowing colors and multiplicities, the full transporter under $\prod_i H_i$ is computable in deterministic polynomial time. This extends the explicitly listed local group method of [Arvind and Rattan, Theorem 2](https://arxiv.org/pdf/1408.3510#page=9). The product of indices need not be small.

## Coset intersection

Two cosets of arbitrary subgroups of the product can be intersected by acting independently on two copies and preserving each coordinate diagonal in $X_i^2$. The diagonal condition says exactly that the two permutations agree there. Process coordinates successively. In the current projected group on the two copies of position $i$, intersect with $L_i\times L_i$ by stabilizing the pair of base cosets. Its orbit is polynomial by the index assumption. This uses coset comparison by membership and Schreier generators. Try the resulting polynomially many cosets. Within each use the polynomial color algorithm for $\mathcal C$ on the diagonal indicator. Lift via projection kernels and combine all successful subcosets by generators and ratios. At the end project onto one copy. This works without normality.

## Prefix trees

Represent each list by its prefixes with leaf labels recording multiplicities by color. Include a single empty subtree type at each depth for absent children. For every pair of nodes at equal depth compute the coset of suffix transformations carrying one subtree to the other. Both empty gives the full group, exactly one empty gives failure, and leaves compare labels. Work bottom up.

At position $i$, the table already gives every transporter $C_{xy}$ in the remaining product from the child indexed by $x$ to the child indexed by $y$ of the other node. A pair $(h,g)$ of a letter permutation and a suffix transformation succeeds precisely when

$$
g\in C_{x,hx}\quad\text{for every }x\in X_i.
$$

It is essential to use the same $g$ everywhere. Enumerate cosets modulo $L_i$ for the current letter only. Within one coset carry the full group of pairs through Luks recursion on the letter positions, splitting according to the letter projection. For an invariant subset of letters the successful elements inside a search coset form a subcoset if nonempty. Indeed the ratio of two successes preserves the source family of subtrees on that subset under the joint action. Thus one can process separate orbits successively. In a transitive step enumerate the polynomially bounded primitive block action and recurse on the block kernel. At a singleton the target letter is fixed, so intersect the current coset with the requirement on $g$ by the preceding routine, using the unrestricted first factor.

The polynomial recursion bound depends only on the letter projection, which stays in $\mathcal C$ after the initial branching. The suffix restriction at a singleton uses table lookup and one coset intersection, with no recursive subtree search. Store representatives and reduced generators on the disjoint union of alphabets. The number of stored node pairs is polynomial in the sparse input size. This proves the claim.
