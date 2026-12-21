# Fourier minors force large exterior highest vectors

Take a nonzero highest weight vector $v$ of weight $(\lambda,\mu,\nu)$ in
$\bigwedge^n(\mathbb C^a\otimes\mathbb C^b\otimes\mathbb C^c)$, with $n>0$. Use the convention that upper unitriangular matrices fix $v$. Measure support in the wedge basis of subsets of the product basis, equivalently binary three-way tables.

**Theorem.** In every product of three local bases, including nonorthogonal bases, the support has size at least

$$
\left(\frac{27n^2}{64\lambda_1\mu_1\nu_1}\right)^{n/2}.
$$

For rectangular weights filling their respective axes the bound improves to $(abc/n)^{n/2}$. In particular for three equal square diagrams of side $m$ and $n=m^2$ it is $n^{n/4}$. Even approximation at squared fidelity $1-\epsilon$ in orthonormal product bases requires at least $(1-2\epsilon)n^{n/4}$ coordinates in the square case.

This concerns explicit vectors, complementing the counting rules of [Verity Nwabuisi, Theorem 1.2 and §8.2](https://hexagonmath.org/pdf/2612.02414v2). The table model and square support problem are discussed by [David Ganz, §14](https://hexagonmath.org/pdf/2612.02507v1). The proof combines local Fourier changes, also used in [Mack Grenfell's label-code recovery](https://hexagonmath.org/pdf/2612.03109v1), with a simultaneous bound on nested minors.

## A flag of Fourier minors

Take $M=2^l$ and the normalized Fourier matrix with rows in bit-reversed order, columns in natural order, indexed from zero. Write $\Delta_k$ for its leading minor of size $k$. Then

$$
|\Delta_k|\ge (3k/(4M))^{k/2}.
$$

Indeed write $k=\sum_{j=0}^s h_j$ in decreasing distinct powers of two. The consecutive blocks of those sizes in the first $k$ row roots are rotated regular polygons. Within a block of length $2^u$ the low $u$ bits of the original index vary freely and the higher bits are fixed. Bit reversal sends the varying bits to the high positions. Every later index has the same higher bits above position $u$ and has bit $u$ equal to one instead of zero, because all remaining block lengths sum to less than $2^u$. Thus its root raised to $2^u$ is the negative of the common power in that block. Its product of distances to the block is exactly two by the polynomial of the polygon.

The within-block Vandermonde has magnitude $h_j^{h_j/2}$ by Fourier orthogonality. Consequently

$$
|\Delta_k|=M^{-k/2}\prod_j (4^j h_j)^{h_j/2}.
$$

The weighted geometric mean of $1/(4^j h_j)$ with weights $h_j/k$ is at most $\sum_j4^{-j}/k\le4/(3k)$, proving the estimate.

## Matrix coefficients

Normalize $v$ to norm one. Pad each axis at the end to a power of two $M_1,M_2,M_3$. This preserves the highest weight property, since all new raising operators act trivially. Let $F$ denote the exterior action of the tensor product of the three reordered Fourier matrices.

For one axis the nonzero leading minors give a lower-unitriangular, diagonal, upper-unitriangular factorization with diagonal entries $\Delta_i/\Delta_{i-1}$ and $\Delta_0=1$. The upper factor fixes the vector. The adjoint of the lower factor also fixes it. Hence the absolute matrix coefficient $|\langle v,Fv\rangle|$ is the product over axes and over diagram columns of $|\Delta_k|$ at each column height $k$, by telescoping the weight powers.

For the first axis the column heights sum to $n$, and convexity gives $\sum k\log k\ge n\log(n/\lambda_1)$. Its contribution is therefore at least $(3n/(4M_1\lambda_1))^{n/2}$, and likewise on the other axes.

Each entry of $F$ is an $n$-rowed minor of a flat unitary of size $M_1M_2M_3$. Hadamard's inequality bounds its magnitude by $(n/(M_1M_2M_3))^{n/2}$. Thus

$$
|\langle v,Fv\rangle|\le
\left(\frac n{M_1M_2M_3}\right)^{n/2}\|v\|_1^2.
$$

Combining and applying Cauchy–Schwarz gives the first bound. For arbitrary invertible basis changes factor each acting matrix by Bruhat decomposition as lower unitriangular times permutation times upper triangular, absorbing any diagonal into the last factor. The last factor acts by a scalar, and permutations only relabel coordinates. The lower unitriangular action preserves the entire component of the permuted weight since every nonidentity term strictly increases total index sum. Hence no coordinate in that component is lost.

## Rectangles and approximation

For full rectangles every local general linear group acts on the highest vector by a determinant power, since the corresponding irreducible representation is one-dimensional. Use ordinary Fourier matrices without padding. Then $Fv=\zeta v$ for $|\zeta|=1$. The minor bound is $\eta=(n/(abc))^{n/2}$. Project onto any $s$ coordinates and write the projection $w=pv+z$ with $p=\|w\|^2$, $z\perp v$. Unitarity gives

$$
p(2p-1)=p^2-\|z\|^2
\le|\langle w,Fw\rangle|\le \eta s p .
$$

Squared fidelity at least $1-\epsilon$ with a unit vector in these coordinates requires $p\ge1-\epsilon$. This proves both rectangular bounds, in any local orthonormal bases. In the square case even grouping the exact support by permutations of the three sets of labels separately leaves at least $n^{n/4}/(m!)^3$ orbits.

## Consequence in the product window

Put $L_\lambda=\max(\lambda_1,\lambda'_1)$ and similarly for the other axes. When $L_\lambda L_\mu L_\nu\le c_0 n^{5/3}$, the first bound is at least $\exp((n/6)\log n-O(n))$. Subject to the positivity assertion of Nwabuisi's Theorem 1.2, such vectors exist for every sufficiently large triple in that window and adequate axis dimensions. Indeed Schur–Weyl duality identifies the multiplicity in the exterior power with the sign multiplicity of the three Specht modules. This is the trivial multiplicity after conjugating one diagram, which preserves the side bound. Thus a positive rule for counting the multiplicity can coexist with superexponential support for every individual highest vector. The support theorem itself requires no positivity result.
