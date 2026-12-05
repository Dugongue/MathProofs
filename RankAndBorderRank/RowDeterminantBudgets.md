# Pivot-free row matrices and the cost of replacement

Fix $n\ge4$ over an algebraically closed field. Keep all row factors separate in $P_n^{\otimes k}$, and write $C=2^{n-1}$ and $d=k(n-3)$. An apolar scheme of length $r$ in affine row charts gives a coordinate algebra $A$ and a functional $\phi$ with the prescribed visible row-word evaluations. Let $A_\phi$ be its quotient by the radical of $(a,b)\mapsto\phi(ab)$. For each copy choose $n-3$ distinct coordinate labels in distinct rows. The other three labels are complementary. The row matrices $M_i$ have size two. In a copy order the chosen labels, and let each entry use only complementary labels and selected labels up to its position. The upper-right entry omits its own selected label, and both diagonal entries have nonzero coefficient there. Each entry is divided by the unit chart covector of its row.

## Exact optimum after replacement

Over all apolar replacements and admissible row matrices, the least possible dimension of the image of $\bigotimes_i M_i$ over the evaluation algebra is exactly $C^k$. A minimizing choice requires no unit entries in the row matrices.

For the lower bound take the three remaining rows in every copy, restrict them to the complementary labels, and use the three-row Koszul flattening. Its rank on $P_3$ is eight over every field. In the basis $e_i^*\otimes e_j$, the six vectors with $i\ne j$ map to six distinct coordinate directions, and the three with $i=j$ have a skew-symmetric block with all off-diagonal entries $\pm1$ and rank two. Over an evaluation algebra the Koszul flattening of a pure tensor factors through free rank two once one coordinate of its exterior factor is a unit. Perturb that coordinate by a parameter $t$ so it becomes a unit over $A_\phi\otimes_K K((t))$. Modding out the exterior input by the line of this factor gives the free factorization.

Apply $\phi$ to the Kronecker product of the residual flattenings and the row matrices. At $t=0$ the scalar matrix is block triangular. Each nonzero permanent word must assign each selected label to its own selected row, since other rows are restricted to complementary labels and earlier selected rows cannot use later selected labels. A block using an upper-right entry therefore vanishes. Every diagonal block is a nonzero scalar times the external three-row flattening and has rank $8^k$. Taking the same nonsingular diagonal minor in every block gives rank at least $2^d8^k$. Before specialization, the free factorizations of the residual flattenings bound the scalar rank by $2^k\dim_K\operatorname{im}(\bigotimes_i M_i)$. Indeed the underlying scalar map factors through $2^k$ copies of the indicated image before applying the evaluation functional. Specialization cannot increase rank, so the image dimension is at least $C^k$.

For equality use the Boolean algebra with one square-zero variable per non-anchor label in each copy. The same label has the same value in every row of its copy. The anchor is $1$ and the functional reads the squarefree top coefficient, giving the permanent. Select distinct non-anchor labels and put $M_i=\operatorname{diag}(z_i,z_i)$. The Kronecker product is $\left(\prod_i z_i\right)I_{2^d}$, so its image dimension is $2^d\cdot 2^{k(n-1)-d}=C^k$.

It follows that a uniform subexponential replacement budget is equivalent to the asymptotic Segre cactus rank formula $C$. Such a budget gives $C^k\le r_k\exp(o(k))$ for minimum lengths $r_k$. A single smaller length at a finite power would contradict this by tensoring that scheme. Conversely, the sharp lower bound on input lengths makes the explicit Boolean scheme a replacement of at most the input length. For the asymptotic cactus-rank convention and submultiplicativity see [Christandl, Gesmundo, and Oneto](https://arxiv.org/abs/1907.03487).

## Counterexamples on the given evaluation algebra

Even without pivots, the original algebra may require nearly the maximum possible image dimension $2^d r$. To see this, let $R=n^{nk}$ and choose $R$ ordered generic Segre points forming a basis of the ambient tensor space. Require every coefficient of the tensor in this basis to be nonzero. This is a nonempty open condition for each coefficient, since a coordinate basis can be permuted to put a nonzero tensor entry in any chosen position. Also require that in every physical row any $N=\binom{n+1}{2}$ projections determine a quadratic form. Each such open condition is nonempty, as is seen by evaluating on coordinate vectors and their pairwise sums. The finite intersection is nonempty by irreducibility. The resulting scheme is reduced and inclusion-minimal with every point coefficient nonzero, so $A_\phi$ is its full coordinate algebra.

In any compatible row chart, the determinant numerator of an admissible $M_i$ is a nonzero quadric. The coefficient of the square of its selected label is the product of the two corresponding diagonal coefficients, since the upper-right entry omits that label. Thus each determinant vanishes at at most $N-1$ points. At least $R-d(N-1)$ points have all matrices invertible. On a reduced algebra the Kronecker image decomposes into its pointwise images, giving

$$
\dim_K\operatorname{im}\bigotimes_i M_i\ge 2^d[R-d(N-1)].
$$

This argument imposes no pivot requirement. It also applies to noncoordinate contractions whenever the row matrices have the same coefficient conditions in an adapted basis.

The same failure occurs on punctual inclusion-minimal schemes of length $C^k(1+O(1/k))$ for every fixed $n\ge4$. The normalized image dimension is at least $(1-o(1))2^d/k$ for every admissible choice. The evaluator is the sum of the Boolean functional in degree $D=k(n-1)$ and an auxiliary functional in a higher degree. In this example retaining only degree $D$ recovers the Boolean scheme. A separate stretched-chain construction gives an exponential length gap for $n\ge12$ and an exact length formula for a four-row obstruction. [Global-chain obstruction](GlobalChainPivotFree.md) · [Stretched-chain examples](PunctualPivotFreeObstruction.md)

The obstruction can also survive degree extraction. For every fixed $n\ge11$ there are standard-graded punctual schemes of length $C^k+O_n(\Gamma^{k-1})$ with $\Gamma<C$ for which the normalized image grows exponentially. The output becomes Boolean after changing the coordinates of the designated last copy. [Homogeneous obstruction](GradedPivotFreeObstruction.md)

On other schemes the freedom to use matrices with no unit entries gives a strict improvement on the same input. For the four-row split-chain scheme, the exact minimum image dimension is $10^k$ at input length $14^k$, while the optimized quadratic-deviation sum is $16^k$. For $n\ge5$ the corresponding split-chain scheme already attains image dimension $C^k$. [Exact split-chain computation](SplitChainPivotFree.md)

## A direct sufficient image estimate

Let the chosen admissible matrices be $M_i=U_i+D_i$ over $A_\phi$, where $U_i$ is an outer product over $A_\phi$ and every entry of $D_i$ belongs to an ideal $J_i$. Define $J_H=\prod_{i\in H}J_i$ for nonempty $H$. Then

$$
\dim_K\operatorname{im}\bigotimes_i M_i\le r+\sum_{\varnothing\ne H\subseteq[d]} 2^{|H|}\dim_K J_H.
$$

Expand in subsets $H$ of error factors. The term with no errors factors through one free copy of $A_\phi$. For the term indexed by $H$, contract the input by the row part of each outer product outside $H$. The remaining $2^{|H|}$ coordinate outputs of the error matrices lie in $J_H$ before applying the columns of the outer products. Thus that term factors through $J_H^{2^{|H|}}$. Rank subadditivity gives the estimate. The same criterion applies if $M_i$ has an outer-product factorization modulo $J_i$, by lifting the two vectors. It does not require unit pivots in $M_i$ or in the outer-product factors.

In particular, it suffices that products of more than $s=o(k)$ distinct error ideals vanish. The bound is then at most $r\sum_{j=0}^s2^j\binom dj=r\exp(o(k))$. One can also allow many error factors if their high-order ideal products have sufficiently small dimension.

Other sufficient conditions give a new Boolean evaluation even when the original algebra couples all copies. These include agreement of $n-2$ rows modulo ideals with small products, and saturation of the visible row-word span in all but $o(k)$ copies. Saturation in all but one copy gives the exact lower bound by matrix-valued peeling. [Row agreement](LocalizedRowAgreement.md) · [Matrix-valued peeling](MatrixValuedPeeling.md)

Lean checks the image-rank subadditivity estimate with prescribed range subspaces and the normalized prefix-loss recurrence. The scheme constructions and tensor bounds have written mathematical proofs. [Lean proof](RowImageBoundsProof.md)
