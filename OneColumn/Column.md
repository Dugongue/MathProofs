# Any finite scheme by varying one column

Fix an algebraically closed field $K$ of any characteristic. Let $X\subset\mathbb A^r$ be a nonempty finite closed scheme with coordinate algebra $A=K[t_1,\ldots,t_r]/I$ of dimension $d$ as a vector space. The ideal $I$ can be nonradical.

**Theorem.** There is a concise tensor family of format $q\times q\times q$ in which the $r$ parameters appear **once each as individual entries of a single column of a single rank-one slice**. All remaining entries are fixed. One slice is the identity and the other $q-1$ slices are independent rank-one matrices supported in a common strictly upper rectangular corner. Their products vanish.

* The inverse image of the reduced border-rank locus of threshold $q$ is $X$, including its full ideal. The same holds for border cactus rank, and for both loci at every grouped power $a$ with threshold $q^a$.
* Off $X$ both one-copy ranks are exactly $q+1$. On $X$ both are $q$.
* The principal component of commuting tuples has the same section. In characteristic zero so does the variety of reductions on an affine Grassmannian chart.
* One can take $q=O(d^3+r)$.

At a power we use the polynomial map obtained by taking the grouped power of the input. In particular any nonconstant univariate polynomial occurs as the generator of the entire ideal on a coordinate line. The [squaring construction](Degree.md) gives a much smaller binary realization for special polynomials.

## A rank-one point that reads multiplication

Choose a basis $b_1=1,b_2,\ldots,b_d$ of $A$ and let $a_i$ be the image of $t_i$ in $A$. For a scalar $z$ and a linear functional $\lambda$ on $A$ make a rectangular matrix $M(z,\lambda)$ with columns $0,1,\ldots,d$, these same rows, and $r$ further rows marked by stars. Its entries are

$$
M_{00}=z,\quad M_{0j}=M_{j0}=\lambda(b_j),\quad M_{ij}=\lambda(b_i b_j)
\quad(1\le i,j\le d),
$$

$$
M_{*i,0}=t_i z,\qquad M_{*i,j}=\lambda(a_i b_j)
\quad(1\le i\le r,\ 1\le j\le d).
$$

The coefficient of $z$ is the moving rank-one matrix $B(t)$. All $d$ coefficient matrices $M_j$ of the dual coordinates $\lambda(b_j)$ are fixed. Their independence together with $B(t)$ follows from row zero.

At every projective rank-one point $z$ is nonzero by the minors $zM_{jj}-\lambda(b_j)^2$ and the linear description of every entry. Normalize $z=1$. The entire scheme in this chart is given by

$$
\lambda(b_i b_j)=\lambda(b_i)\lambda(b_j),\qquad
\lambda(a_i b_j)=t_i\lambda(b_j).
$$

Indeed these are exactly the minors with the normalized pivot. In particular $\lambda(1)$ is idempotent. Where it is zero the functional vanishes by multiplication by one. This gives a copy of the base represented by $B(t)$. Where it is one, the functional is a unital algebra map and the second set of equations says $\lambda(a_i)=t_i$. These conditions represent $X$ over every commutative $K$-algebra, proving the splitting without any reduction.

## Lifting the fixed matrices

Use the [last construction of the corner lemmas](Corner.md) with $H=d+1$ and the factorization $M_j I_H^{\mathsf T}$ for each fixed generator. Its proof needs only the duality identities for the lift, so arbitrary entries in $M_j$ are allowed. Leave $B(t)$ untouched. Choose a prime $p$ between $L$ and $2L$ with

$$
L=10(d+1)+\lceil\sqrt{r/d}\rceil,\qquad \ell=5p .
$$

Such a prime exists by Bertrand's postulate. Use $q=2+2\ell^2d$. The two corner dimensions sum to $2(d+1)+r+6\ell d\le q$, and $q=O(d^3+r)$. There are $q-1$ independent rank-one generators. The section is the disjoint union of $q-1$ copies of the base and one copy of $X$ by Lemma 3 and the corner lemma.

## Why every equation survives on the nonreduced base

To apply Lemma 2 it remains to show that every ordinary border equation pulls back into $I$. Over $A$ the universal unital map gives a rank-one matrix $R$ with pivot one, satisfying

$$
R=B(t)+M_1+\sum_{j=2}^d b_j M_j .
$$

In a larger polynomial family allow $R$ to be an arbitrary outer product with pivot one, take arbitrary rectangular matrices $N_2,\ldots,N_d$, and use variables $u_j$ in place of $b_j$. Define

$$
N_1=R-B(t)-\sum_{j=2}^d u_j N_j .
$$

Lift the $N_j$ by the same fixed right factors. On a dense open, all $u_j$ are nonzero and $B(t),N_1,\ldots,N_d$ are independent. Independence is possible by specializing at any closed point of $X$ to the original matrices. The parameter space is affine, using the first column and row of $R$ with the pivot fixed. On this open the lifted generators, $B(t)$ and $R$ form a circuit by the signed relations. Lemma 1 proves minimum border rank there, so every border equation vanishes identically in this polynomial family. Substituting the universal data over $A$ now proves the desired containment.

Lemma 2 gives equality of ideals for both loci at every power. Any two tensors in our family differ by at most one simple tensor because all changes are confined to one column of one slice. Comparing with any closed point of $X$ gives the asserted upper bound everywhere.

## Commuting tuples and the variety of reductions

[First-slice normalization](Corner.md) gives equality for the principal component of commuting tuples. In characteristic zero consider the variety of reductions, the closure of the conjugates of the traceless diagonal $(q-1)$-plane. Near an independent traceless tuple, taking traceless parts and then their span is regular and sends the principal component into this closure by density. Conversely a local Grassmannian frame on this closure gives a tuple in the principal component by density of conjugate planes. A change of frame, even one varying regularly with the parameters, preserves that component and its ideal, by applying the action and its inverse. The two maps prove equality of the inverse-image ideals. A single Grassmannian chart suffices. The coordinate rows of the frame corresponding to the variable entries vanish at the origin, since the fixed lifts have zero there as well. Indeed the left and right dual rows have intersecting supports only for matching indices, and each fixed matrix has zero in the indicated positions. A nonzero basis minor avoiding these rows remains constant on the family.

For background on the principal component see [Jelisiejew and Šivic](https://arxiv.org/abs/2106.13137) and on reductions see [Iliev and Manivel](https://arxiv.org/abs/math/0501329).
