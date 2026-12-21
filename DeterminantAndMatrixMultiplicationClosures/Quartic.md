# NP-hardness of border determinantal complexity in fixed degree

**Theorem.** For polynomials of total degree at most four with integer coefficients given by their full coefficient lists, it is NP-hard to distinguish
$$
        \mathrm{dc}_{\mathbb Q}(F)\le d
        \quad\text{from}\quad
        \underline{\mathrm{dc}}_{\mathbb C}(F)>d .
$$
Here $\mathrm{dc}$ allows affine linear matrices. Border means coefficientwise closure of determinants of the indicated size.

The idea is to separate coordinates by two nilpotent matrices instead of one diagonal matrix. This keeps the degree bounded even as the matrix size grows. A cancellation identity in a threefold tensor product makes the clause terms independent of the chosen coloring. The limiting argument uses the two kernels at a smooth zero as in [the determinant orbit proof](DeterminantClosure.md). All details of the construction follow.

## 1. Three-dimensional labels

Use two-colorability of a three-uniform hypergraph with $p$ vertices. This is the positive not-all-equal problem, or one can use the signed reduction in [the orbit proof](DeterminantClosure.md) with separate vertices for opposite literals and include constraints of size two requiring those vertices to have different colors. We give the construction for triples. To replace a size-two constraint on $i,j$, use three fresh vertices $a,b,c$ and the four triples $ija,ijb,ijc,abc$. If $i,j$ agree then all three new vertices must have the other color, which fails. If they differ any nonmonochromatic triple on the new vertices works. Remove duplicate edges.

For each vertex $i$ choose a distinct positive integer $\lambda_i=i$, and on a three-space with basis numbered $0,1,2$ put
$$
 A=E_{01}+E_{12},\qquad
 B=E_{10}-E_{21},\qquad
 P_i=tA+s\lambda_i B,\qquad D_i=I+P_i .
$$
Direct multiplication gives $P_i^3=0$, hence $D_i^{-1}=I-P_i+P_i^2$ and $\det D_i=1$ identically. In fact
$$
                 P_i^2=
 \begin{pmatrix}
 t s\lambda_i&0&t^2\\
 0&0&0\\
 -s^2\lambda_i^2&0&-s\lambda_i t
 \end{pmatrix}.
$$
The pair $A,\lambda_i B$ generates the full matrix algebra. Indeed $A\lambda_i B$ is diagonal with three distinct entries $\lambda_i,-\lambda_i,0$, giving the coordinate projections, and the two arrows connect adjacent coordinates in both directions. Under reversal of the basis the transpose pair becomes $A,-\lambda_i B$. The $2p$ pairs with scalars $\pm\lambda_i$ are mutually inequivalent, since $A^2 B^2$ has trace $-1$ and distinguishes absolute values after scaling, while $A B$ acts on $\ker A$ by the parameter after scaling. In particular on their direct sum one can isolate the first line of each block by a polynomial in the two operators. Indeed $A^2$ has image the first line on each block, and $AB$ with the corresponding scalars separates those images. The algebra contains all individual matrix units, as also follows by multiplying such a single-block map on both sides by the full algebra in that block.

## 2. A cancellation identity for a triple

For coordinate spaces at distinct vertices write juxtaposition for tensor product in the fixed vertex order. Subscripts identify the acting or occupied factor. Put
$$
                   a_i=e_0/\lambda_i,\qquad b_i=e_2,\qquad c_i=e_1
$$
in space $i$. For each triple choose a cyclic ordering. For the three cyclic choices of $(i,j,k)$ set
$$
 U_i=(a_i b_j+b_i a_j)c_k-(a_i b_k+b_i a_k)c_j.
$$
Thus $\sum_i U_i=0$ by symmetry. Also $\sum_i P_i U_i=0$ since $P_i a_i=s c_i$ and $P_i b_i=t c_i$, and the resulting terms cancel across the two positions occupied by $c$.

Put $\gamma_i=D_i^{-1}c_i$. Directly,
$$
              \gamma_i=c_i-P_i c_i,\quad
              D_i^{-1}a_i=a_i-s\gamma_i,\quad
              D_i^{-1}b_i=b_i-t\gamma_i.
$$
Define $H_i=D_j^{-1}D_k^{-1}U_i$. The terms with $\gamma_j\gamma_k$ cancel, leaving the **linear** dependence on the two marker variables
$$
                  H_i=(a_i b_j+b_i a_j)\gamma_k
                       -(a_i b_k+b_i a_k)\gamma_j.
$$
Moreover $\sum_i H_i=0$ by applying $\prod_j D_j^{-1}$ to $\sum_i D_i U_i=0$. For each edge take $H_e$ to be the $H_i$ at its smallest vertex, times the product of the three $\lambda$ values to clear denominators. Its constant term is nonzero. It is a linear combination of any two of the $H_i$. This freedom will place each nonlinear term across a chosen cut.

## 3. The polynomial and the yes construction

Use vectors $x_i,y_i$ of three variables each and three scalar variables $z,t,s$. Define
$$
 f=z-\sum_i x_i^{\mathsf T}D_i^{-1}y_i
            +\sum_e H_e(x_i:i\in e).
$$
The last notation means contraction of the three coefficient indices against the three $x$ vectors. This polynomial has degree at most four. The denominator clearing gives integral coefficients of polynomial bit length. The dense list therefore takes polynomial time to produce.

Set $d=3p+1$. For a proper coloring, use a $3p$ by $3p$ block diagonal matrix $D$, with blocks $D_i$ on red vertices and $D_i^{\mathsf T}$ on blue ones. Use stacked variable vectors $a,b$ with block pair $(x_i,y_i)$ on red and $(y_i,x_i)$ on blue, independently of the fixed basis vectors of Section 2. Form
$$
                   \begin{pmatrix}D+C&b\\ a^{\mathsf T}&z\end{pmatrix}
$$
where $C$ goes only from red block rows to blue block columns. The determinant is
$$
              z-a^{\mathsf T}D^{-1}b+a^{\mathsf T}D^{-1}C D^{-1}b .
$$
For a triple, two of its pairs cross the cut. Use the representation of $H_e$ by the two $H_i$ whose untouched indices are opposite these pairs. For a pair with red $j$, blue $k$ and untouched $i$, place the contraction of $U_i$ against $x_i$ in block $C_{jk}$, ordering indices $j,k$ and including the sign and the common multiplier of the edge. Its contribution is the contraction against $x_j,x_k$ after applying $D_j^{-1}$ and $D_k^{-1}$ respectively to the two coefficient indices. This gives exactly the desired term. Add all contributions in the same blocks. There are no interaction terms since $C D^{-1}C=0$. This gives the asserted determinant.

## 4. Recovering a coloring from a limit

Suppose $f$ is a limit of size $d$ determinants. At the origin the tangent is $z=0$, and the quadratic on it is $-\sum_i x_i^{\mathsf T}y_i$, of rank $6p=2(d-1)$ with radical spanned by $t,s$. Use smooth approaching zeros, translated tangent coordinates, and a corank-one normal form as in [the orbit proof](DeterminantClosure.md). We spell out the implications needed here.

At each approaching point the quadratic on its tangent is a nonzero scalar times $-h^{\mathsf T}l$ on $d-1$ pairs of linear forms, and the cubic is a sum of products of an $h$ form, an $l$ form and a linear form. By rank all the pairs are jointly independent for sufficiently late points. The varying tangent radicals have dimension two and converge. Lift the $t,s$ directions to convergent vectors in those radicals. Differentiating the tangent cubic in each gives two quadratic forms that descend to the quotient by the radical and are mixed between the two families of forms. The inverse polar matrix of the tangent quadratic times the polar matrix of each derivative thus gives two endomorphisms preserving both complementary maximal isotropic spaces $h=0$ and $l=0$ on that quotient. The two original spaces, including the radical, lie on the hypersurface in translated coordinates.

Use the fixed complement $t=s=0$ in the tangent chart to identify all quotients. The endomorphisms converge to the corresponding operators for the limiting quadratic and cubic. The only terms of the tangent cubic containing $t,s$ are
$$
                         \sum_i x_i^{\mathsf T}(tA+s\lambda_i B)y_i.
$$
Consequently, up to a common minus sign, the resulting pair on the $y_i$ spaces is $A,\lambda_i B$ and on the $x_i$ spaces it is the transpose pair.

After passing to a subsequence the two invariant subspaces converge. Each limit is invariant, hence a sum of entire three-dimensional blocks by Section 1. Isotropy and dimension force it to take exactly one block out of $x_i,y_i$ for each $i$. To see the two limits remain complementary, take any noncommutative polynomial in the pair. Its trace on the whole quotient is the sum of its traces on the two varying subspaces. This equality passes to the limit by continuity in subspace charts. Taking polynomials isolating the individual block projections shows each block occurs exactly once in the two limits together.

The two limiting spaces with the radical restored lie in $f=0$. At $t=s=0$ each edge has its own nonzero trilinear form on three distinct $x$ blocks. If all three were in one limiting space, setting other coordinates to zero would contradict vanishing. Thus the choice of the space containing $x_i$ colors the hypergraph properly. This proves necessity.

The conclusion applies also to membership in the size-$d$ determinant orbit closure for the degree-$d$ homogenization of $f$, using additional unused variables to reach $d^2$. This follows by homogenizing affine representations and dehomogenizing limits. The homogeneous orbit input here is a padded polynomial. No equality of affine complexity with that of the unpadded degree-four homogenization is needed.
