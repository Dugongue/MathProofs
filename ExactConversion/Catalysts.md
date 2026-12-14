# One returned tensor for every finite word

This note combines [the arithmetic families](Global/Proof.md) with the minimum-dimension question for tensor catalysts. It compares exact conversion, local feasibility and information at all positive block lengths. For the general notion of a catalyst see [Christandl, Jensen and Zuiddam on tensor rank and tensor powers](https://arxiv.org/abs/1705.09379) and [catalytic tensor inequalities](https://theoryofcomputing.org/articles/v017a002/v017a002.pdf). The elementary extraction arguments needed here are included.

## 1. A fixed family with two possible costs

Write $\langle r\rangle=\sum_{i=1}^r e_i\otimes e_i\otimes e_i$. Restriction $U\succeq V$ means that three local linear maps take $U$ to $V$. For tensors over $\mathbf Z$ use integer matrices, and measure support dimensions by the three flattening ranks after rational scalar extension. Group corresponding factors in products.

**Theorem.** For any computably enumerable $W\subseteq\mathbf N$ take the synchronized fixed integral family $T(e,x)$ from [§§2, 5 and 6](Global/Proof.md), using the extra factor
$$
 E(z)=(z^2-13)(z^2-17)(z^2-221)
$$
in the original polynomial as well as a fresh copy in the denominator constraint. There are $d=9$ free parameters $x$ besides the index $e$. The following hold simultaneously over the rationals with rational parameters and over the integers with integral parameters.

* For an arbitrary nonempty word $x_1,\ldots,x_l$ the test
$$
 \langle r^l\rangle\succeq \bigotimes_{j=1}^l T(e,x_j)
$$
holds exactly when every letter passes the pointwise rank-$r$ test. The criterion applies even if the same bad letter is repeated arbitrarily often in the presence of good letters.
* Demand a **single** nonzero tensor $C$ such that
$$
 \langle r^l\rangle\otimes C
 \succeq
 \bigotimes_{j=1}^l T(e,x_j)\otimes C
$$
for every word, allowing the maps to depend on the word. The three coordinatewise minimum support dimensions are attained together. They are $(1,1,1)$ off $W$ and $(2,2,2)$ on $W$.
* The same answer holds if only words of one prescribed positive length are tested. Every completion, every $\mathbf Z_p$ and every $\mathbf Z/m$ for $m>1$ allow conversion without an auxiliary tensor at every length for their own parameters. One explicit integral tensor of format $2\times2\times2$ works for **all** indices, lengths and parameters.
* For a single word over $\mathbf Q$ containing a bad letter, the working catalysts with support dimensions $(2,2,2)$ are, up to independent basis changes on their supports, exactly multiplication tensors of quadratic fields in which the normalized chart of every letter has a point. In particular no split diagonal pair works for a bad word.

Thus the test of whether the simultaneous minimum is two is computably enumerable complete for a suitable fixed family, while pointwise uncatalyzed feasibility is decidable in polynomial time. All varying entries occupy one row of one slice. Assuming [Sun–Xie](https://hexagonmath.org/2612.00568v1) the number $d$ can be four. The nine-dimensional statement and the proofs below need no recent preprint. The simultaneous quantifier concerns the same catalyst, with separate maps. A single universal linear map on every input is a different problem, as illustrated in [the graph-state problem](Wires.md).

## 2. Extracting an obstruction from any successful word

Use the matrices of [§5](Global/Proof.md) before the final fixed basis change. For a letter $j$ write $K_j$ for its third slice space of dimension $r$. It contains a matrix with entry $00$ equal to one. A rank-one matrix in $K_j$ with nonzero $00$ entry normalizes to a point of the arithmetic chart, and conversely. A point makes the tensor an image of $\langle r\rangle$ by the basis replacement there. This applies over the integers for the integral points furnished by synchronization.

First work over the rationals. Let $K=\bigotimes_j K_j$ in matrix coordinates and let $P$ be the third slice space of a nonzero catalyst on its effective supports. The linear maps on the first two modes act on matrices by $M\mapsto U M V^t$. Their image of the source slice space contains $K\otimes P$, since the third map only forms linear combinations. Both spaces before applying any maps have dimension $r^l\dim P$. Thus the image is exactly $K\otimes P$, by an isomorphism on the source slice space.

Suppose $P$ contains a nonzero matrix of rank one. Let $P_1$ be the span of all its rank-one matrices. The diagonal slice space of $\langle r^l\rangle$ tensored with $P_1$ is spanned by rank-one matrices. Its image lies in $K\otimes P_1$: every block in a rank-one image, fixing the noncatalyst row and column indices, lies in $P$ and has rank at most one. This block condition gives the claimed subspace by extending a basis of $P_1$ to a basis of $P$. The dimensions match, so the image fills $K\otimes P_1$. The all-zero pivot block projects this space onto $P_1$ by the pivot-one matrices of the letters. Some rank-one image therefore has nonzero pivot block. Keep a nonzero entry in that block fixed and freeze all letters but one at the pivot. The resulting submatrix in the remaining $K_j$ has rank one with nonzero pivot. This works for every $j$, proving that all letters are good.

This rules out any catalyst with first or second support dimension one for a bad word. If instead $\dim P=1$ write $P=\mathbf Q B$ with $B$ of rank $b>0$. The image is spanned by matrices of rank at most $b$, each of the form $H\otimes B$. Some such $H$ has nonzero pivot, hence rank one by multiplicativity, giving the same contradiction. This covers the scalar case too. In particular for a bad word the target rank strictly exceeds $r^l$. For an integral conversion the same necessary conditions follow by passing to $\mathbf Q$, and good integral letters already have integral decompositions.

## 3. The cost-two converters and their classification

For a finite free commutative algebra $A$ with identity write $M_A$ for its multiplication tensor, with output first. A chart point for each letter over $A$ gives a product conversion over $A$. Replace each matrix entry $a$ of its first map by the regular multiplication block $L_a$ and the second and third by the transposed blocks. The identity
$$
 (L_a\otimes L_b^t\otimes L_c^t)M_A=(L_{abc}\otimes I\otimes I)M_A
$$
follows by evaluating on two inputs. Expanding the maps proves the required conversion with one copy of $M_A$ returned intact. For $A=\mathbf Z[\sqrt{13}]$ and its rational extension, take the original extra factor to zero at $\sqrt{13}$ and the denominator variable to one. All other original witnesses can be zero, with gates evaluated normally. All three support dimensions equal two by the identity of the algebra and faithfulness of its action. This proves the universal upper bound. Rank-one local solutions follow directly from the local decompositions, with no need to extract fields from rings. A high letter exists exactly on $W$, and repetition supplies a bad word of every positive length.

For the final classification a minimal catalyst on a bad word has a two-dimensional matrix space $P$ in size two, all nonzero members invertible by §2. By an invertible left change put $I$ in the space and write $P=\langle I,B\rangle$. No rational eigenvalue of $B$ is possible, so $P=\mathbf Q[B]$ is a quadratic field by Cayley–Hamilton. Its action on the two-dimensional column space is its regular representation by choosing any nonzero vector as generator. These basis changes and the choice of slice basis identify the tensor with $M_P$.

The image space in §2 is now spanned by matrices of rank at most two. One has nonzero pivot block $L_a$, necessarily invertible. Freeze all other letters to obtain a block matrix $(L_{h_{uv}})$ with $h\in K_j\otimes P$, still of rational rank at most two. The Schur complement of $L_a$ is zero, giving $h_{uv}=h_{u0}a^{-1}h_{0v}$. Normalize by $a$. This is the required chart point over the field for each letter. The converse follows from the block conversion. This proves the classification.

## 4. Exact dynamics and absence of a scalar converter

Choose $W$ to be the positive index set of [the matrix and elliptic-curve orbits](Orbit/Proof.md). It is computably enumerable simply by enumerating words and testing the rational vectors there. Under the local instruction hypothesis in that note, exact reachability, failure of a scalar converter on **some** tensor word, and a required common support dimension of two have identical truth values for each input index. All the simultaneous approximation statements in that note coexist with the everywhere-local tensor conversions here. This last comparison identifies decision predicates. It gives no canonical matching between the times of a dynamical orbit and the tensor parameters representing an arithmetic witness.
