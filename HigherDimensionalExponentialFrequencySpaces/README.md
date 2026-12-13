# Higher-dimensional frequency spaces

**Theorem.** Let $F$ on $\mathbb C^s$ be

$$
F(z)=c+\sum_{j=1}^N a_j e^{\ell_j(z)}
$$

with distinct nonzero homogeneous complex linear forms $\ell_j$, arbitrary constant $c$ and nonzero complex $a_j$. Put $d=\dim_{\mathbb C}\operatorname{span}_{\mathbb C}\{\ell_j\}$. Assume

$$
d\ge2,\qquad \dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{\ell_j\}>d.
$$

Suppose that for some $z_0$ the $a_j e^{\ell_j(z_0)}$ are all algebraic. Solvability of finite polynomial systems with coefficients in $\mathbb Z[F]$ over $\mathcal O(\mathbb C^s)$ is $\Sigma^1_1$-hard, using one fixed template with one varying integer. Computable Taylor coefficients of $F$ give $\Sigma^1_1$-completeness.

We use *Analytic completeness for finite sums of linear exponentials* and its companion *Algebraic amplitudes and unknown constant shifts*. The additional issue is that the common period lattice may have high rank. Integral slicing reduces it on each component independently.

## Simultaneous slicing

By translating in the proof, changing coordinates, restricting and pulling back, we can assume the amplitudes are algebraic and $s=d$. Recover the $N$ units up to permutation by the Borel argument and use all algebraic normalizations in conjunction as in the companion proof. The following choices depend only on the list of forms.

Use $d+1$ integral monomial rows so that for every permutation the exponent forms have complex rank $d$ and rational rank $d+1$. As in the two-dimensional proof, take a nonzero complex minor and a nonzero rational minor as polynomials in the row entries for each permutation, and take an integral point off the zero set of their product.

For each permutation let $\Pi\subset\mathbb C^{d+1}$ be the image of the resulting exponent map divided by $2\pi i$. This is a hyperplane and

$$
K=\Pi\cap\mathbb Q^{d+1}
$$

has rational dimension at most $d-1$. Otherwise the hyperplane would admit a nonzero rational normal, contradicting rational independence.

Choose an integral $(d-2)\times(d+1)$ matrix $B$ whose restrictions to each $\Pi$ and $K$ have maximal possible rank. Indeed one can take for each space a maximal minor nonzero as a polynomial in the entries of $B$ by choosing a basis of that space. Again avoid the zero set of the finite product of nonzero minors. Thus $\Pi\cap\ker B$ has complex dimension two and

$$
\dim_{\mathbb Q}(K\cap\ker B)\le1
$$

for every permutation. For $d=2$ the matrix is empty.

Complete $B$ to a square integral matrix of nonzero determinant by three more rows. After this change the first $d-2$ rows are slice coordinates and the remaining three identify each $\Pi\cap\ker B$ with a plane in $\mathbb C^3$. Its rational points have dimension at most one over $\mathbb Q$ since the coordinate change has rational inverse. Thus the three remaining exponent forms restricted to the two-dimensional kernel of the slice map have complex rank two and rational rank three. Indeed a rational dependence would make the image a rational plane and give two independent rational points. Apply the simultaneous unimodular choice in §3 or §4 of the two-dimensional proof to this finite collection of planes.

## Working in the quotient

Write $P_1,\ldots,P_{d-2}$ for the slice monomial units and $p,q,r$ for the last three units after these choices. In each normalization impose **all** the equations of the selected grid construction modulo

$$
(P_1-1,\ldots,P_{d-2}-1).
$$

Each such congruence is a polynomial equation with additional multipliers. In particular even the unit tests in the grid construction are taken in this quotient.

By independence of the slice forms, after an affine change of variables the quotient is the product of entire-function rings on a locally finite family of affine planes indexed by $\mathbb Z^{d-2}$. This follows by repeated simple-zero division and extension from closed analytic subsets of Stein space, exactly as for the one-coordinate restrictions in [the interpolation construction, §4](https://hexagonmath.org/pdf/2612.00734v1#page=33). A finite system in this product is soluble precisely when it is soluble separately on every plane. The last three units on such a plane are linear exponentials with possible scalar factors.

For soundness, one normalization recovers the true unweighted exponentials. On its plane through the origin the units $p,q,r$ are correctly normalized. The simultaneous period filter from the two-dimensional proof applies regardless of the permutation. Hence any solution supplies an infinite branch.

For completeness choose the permutation used in the two-dimensional proof. In every normalization and on every plane, either the three units have a common one-point or there is none. In the first case translate that plane to the common point, giving the chosen unweighted instance there. In the second case use the explicit empty-mark witnesses of the companion proof. All these solutions can be chosen independently in the products. This proves hardness. The upper bound again follows by arithmetical checks on a single existential array of Taylor coefficient names.

As in the companion proof, it is sufficient for each permutation that the resulting $d+1$ monomial units simultaneously take algebraic values at some point, which may depend on the permutation. Use the finite family of normalizations directly on those monomials in that case.
