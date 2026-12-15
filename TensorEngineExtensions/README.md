# Universal Engine extensions for tensor determinants

Given tensors $A,B$, count the invertible comparisons $hA(x,y)=B(fx,gy)$ separately for each triple $(\det f,\det g,\det h)$. The entry at $(1,1,1)$ answers special-linear tensor isomorphism. The sum of all entries answers ordinary tensor isomorphism.

**Status.** The raw prime-field algorithms are exact and can take exponential time. The proofs below give sufficient conditions for polynomial time, some using an ordinary TI oracle. The unrestricted polynomial reduction asked for in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135) remains open. The proofs are informal. The executable checks use finite examples and exact arithmetic.

## Results and their dependencies

* [Counting](Counting.md) gives two raw algorithms, including the determinant correction for annihilators and a way to count a whole branch of comparisons by linear algebra. If the minimum of slice rank and codimension over the three modes is $d$, the first algorithm costs $q^{d^2}\operatorname{poly}(N)$ over a fixed field of size $q$. The second is polynomial in the orbit size of a matrix space and the input length. Section 5 combines these calculations with TI queries and the next two results.
* [Probes](Probes.md) uses graded equations and common eigenspaces to find small sets of images or small sets of classes of images. Repeating the two operations in any order gives the same final space of relations for the fixed family of tests. A trivial residual label action suffices for determinant recovery.
* [Factors](Factors.md) uses triangular actions on pairs of matrices whose product is a slice. With ordinary TI it recovers generators and witnesses in time polynomial in the input and the auxiliary orbit counts. It includes a polynomial case for arbitrary subsets of a coordinate grid in hidden bases.
* [Decomposition](Decomposition.md) works from equations over fixed odd fields without a TI oracle. It finds a splitting and a tree. Logarithmic summand dimension and logarithmic branch-width suffice. An identity on eight choices recovers joint determinant information from local replacements when matrices and their inverses are additive outputs.
* [Source and tests](Source.md) supplies three additional problem kinds for the Universal Engine. The implementation covers raw counting and explicit lists of local choices. It uses a heuristic to select a tree and checks the resulting computation exactly. The general tree construction, polar splitting and TI oracle procedures are mathematical results only.

## A small distinction the engine detects

Over $\mathbb F_3$ take one label and the two slices $A_1=I_2$, $B_1=\operatorname{diag}(1,2)$. Then $\det h=2f^2\det g=2\det g$. Each of the two choices of $f$ permits all $48$ invertible $g$, with $h$ determined. There are $96$ ordinary comparisons, none special-linear, and $24$ with determinants $(1,1,2)$. Thus a positive ordinary answer alone loses information needed by the special-linear test.

For a larger example, Section 4 of Counting derives the exact counts for the regular algebra of a nilpotent Jordan block. Two pinned slices suffice to force the entire label action, independently of its dimension.

## What still has to be controlled

A general pencil may have large candidate spaces at the first pin, many factor orbits, and a large residual group after the graded tests. The equation method needs small cuts in a suitable presentation. No argument here guarantees that one of these costs is polynomial on every input. A common obstruction to the first method is visible already at the empty prefix, where independent left and right multiplication of one nonzero slice spans the entire matrix space.
