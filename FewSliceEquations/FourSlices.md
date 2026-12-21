# Four matrix slices already require superpolynomial separating degree

**Theorem.** Over any algebraically closed field and for every sufficiently large $r$, an affine line in format $4\times r\times r$ meets the border rank at most $r$ locus in a finite set of at least
$$
                              \exp(\Omega(r^{1/3}))
$$
distinct points. Its intersection with the border cactus rank at most $r$ locus is the same. Every equation of either variety separating any exterior point on the line has at least this degree.

We use three alternating-array indices and the identity slice. In place of a constant invariant subspace we obtain a moving subspace of bounded degree. Many spectral collisions force at least one specialization to give the desired incidence conditions.

## 1. A moving plane

We retain the conventions of [commutator compression, Sections 1 and 2](../OrbitAndSecantEquations/SecLinear.md). Let $X,Y$ be copies of an $h$-space and $H=X\oplus Y$. Fix matrices
$$
 D=\begin{pmatrix}d_0&0\\0&a\end{pmatrix},\quad
 N=\begin{pmatrix}e&f\\a-d_0&b\end{pmatrix},\quad
 M=\begin{pmatrix}a&b-e\\0&d_0\end{pmatrix},\quad
 T_0=\begin{pmatrix}0&I\\0&0\end{pmatrix}.
$$
Let $L:X\to F_+$ and $R:E_+\to Y$ be fixed. Use arrays from $H\oplus E_+$ to $H\oplus F_+$. On the main blocks take
$$
                    C_{21}=I,\quad C_{J1}=M,\quad C_{J2}=N.
$$

Use extra rows $(0,L)$ and $(-L,0)$ for $C_{J1},C_{J2}$ and extra columns $\binom R0,\binom0R$ for $C_{1J},C_{2J}$ respectively. Complete by zero and alternation. Apply compression with realization dimension $h$.

A constant graph $(Ay,y)$ invariant under $N,D$, killed by $L$ on its first component and containing $0\oplus\operatorname{im}R$, suffices for membership. Indeed use the graph formulas
$$
 P_1=\binom I0,\quad P_2=\binom A I,\quad
 Q_1=(0,I),\quad Q_2=(-I,A),\quad
 P_J=\binom{A a-e}{d_0},\quad Q_J=(-a,Aa-b)
$$
on the main space. Add $L$ to the extra rows of $P_J$ and $R$ to the extra columns of $Q_J$, all else zero. The products give the required array by $d_0 A=Aa$, $f=A(a-d_0)A+Ab-eA$ and $LA=AR=0$.

Conversely membership for either locus gives, over the rational function field in $\xi$, an $h$-plane $Z(\xi)$ invariant under $N+\xi D$ with
$$
              0\oplus\operatorname{im}R\subseteq Z(\xi)
                    \subseteq \ker L\oplus Y,
$$
represented by polynomial Plücker coordinates of degree at most $2h$. To see this, use the [cactus necessity argument](../SharpSegreDefiningDegree/SecQuiverGenerators.md) and normalize $C_{21}$ on its invertible main block as in the graph criterion. The normalization is regular on the chart and fixes the given data.

For exact normalized realizations $P_1,P_2$ have independent column spaces summing to $H$, and $Q_1,Q_2$ vanish on the extra columns. We have $Q_1P_2=I$, $Q_2P_1=-I$ and $Q_iP_i=0$ for $i=1,2$. Thus $Q_2+\xi Q_1$ kills $P_2+\xi P_1$. It follows that the main block of $C_{J2}+\xi C_{J1}$ preserves the image plane of $P_2+\xi P_1$, the extra rows kill it and the extra columns land in it. Its Plücker coordinates are polynomials of degree at most $h$.

These properties persist on the closure by projectivizing the entire list of coefficients of those polynomials. Decomposability, preservation and the two extra incidences are homogeneous closed conditions on the Plücker coordinates at each $\xi$ (using the affine cones of the incidence relations, thus allowing zero). Equating coefficients and projecting from the projective coefficient space gives a closed condition. The limiting polynomial vector is not identically zero, so gives a plane generically. Apply $I-\xi T_0$ to it, increasing the Plücker degree by at most $h$. The desired conditions follow from
$$
 (I-\xi T_0)(N+\xi M)(I+\xi T_0)=N+\xi D,\qquad
 (-L,\xi L)(I+\xi T_0)=(-L,0),\qquad
 (I-\xi T_0)\binom{\xi R}{R}=\binom0R.
$$
In applying these incidences to varying arrays, the cone statement can also be seen by embedding the Grassmannian by Plücker coordinates and imposing the incidence equations on each standard chart, homogenizing with an extra power of that chart's pivot to make them vanish off the chart.

## 2. The star and the weights

Use [the general transverse intersection](AllFields.md) on $U$ of dimension $2k$, with $k$ a multiple of 32, $u=k/2$, $w=k/32$, and 64 sources $F_i$ of dimension $k+u-w$ included in $U$. Add the source $F$ of dimension $k+1$ included in $U$, with the one linear test $(H_1-t L_1)p=0$ on its vectors, using the separating forms of that intersection. The desired dimensions are $k$ at the center, $u$ on each $F_i$ and one on $F$. Denote each vertex space by $V_s=X_s\oplus Y_s$ with $\dim Y_s$ the desired dimension. Choose each $X_s$ transverse to the finitely many prescribed solutions before the final test.

Choose integer weights $t_s$ as follows. Use one for $F$, the same $b$ between $k+2$ and $k+4$ for each $F_i$, and $bc$ for $U$ with $200k\le c\le200k+2$. Choose them prime to the characteristic if positive. Suppose subspaces of dimensions $z_s$ meet all arrow inclusions and have
$$
                   \sum_s t_s z_s=\sum_s t_s\dim Y_s .
$$
Reduction modulo $b$ gives $z_F=1$, and division by $b$ forces $z_U=k$ because all 64 other dimensions together vary by less than $c$. Thus $\sum_i z_{F_i}=64u$.

For general $F_i$ we must have
$$
                  \sum_i z_{F_i}(z_{F_i}-u+w)\le k^2.
$$
Indeed the dimension count in the transverse intersection proof works with $z_{F_i}$ in place of $u$ for the auxiliary dimensions, including when a summand in this estimate is negative. There are only finitely many dimension lists. The left side is $64uw+\sum_i(z_{F_i}-u)^2$, so all dimensions are as prescribed.

## 3. Many simultaneous spectral collisions

Choose $l$ of order $k^3$ with a sufficiently large constant factor, prime to the characteristic if positive. Put $d_s=l t_s$. For each vertex use a pencil $B_s(\xi)$ of order $d_s$ with the following properties.

* Its characteristic polynomial over $K(\xi)$ is irreducible and separable, distinct for different vertices. The coefficient of $\xi$ in the matrix is diagonal with distinct eigenvalues, also disjoint across vertices.
* At $l^2$ distinct finite values of $\xi$, all pencils have a common eigenvalue $\lambda$, simple in each pencil, and the spectrum of each individual pencil is simple. The left and right eigenvectors there for $\lambda$ have every coordinate nonzero.

Here $K$ denotes the ground field. Start with the plane curves
$$
                 \lambda^{d_s}+\alpha_s x^{d_s}-(1+\alpha_s)=0
$$
for general nonzero $\alpha_s\ne -1$. They are irreducible since their projective closures are smooth plane curves. Realize these as determinants of $\lambda I-xD_s-C_s$ with $D_s$ diagonal on the distinct roots of $z^{d_s}+\alpha_s$, and $C_s$ a weighted cyclic permutation with product of edge weights $1+\alpha_s$. Choose the $\alpha_s$ to make the root lists disjoint. The curves contain the common grid $\lambda^l=x^l=1$.

Substitute $x=\xi+\eta\lambda$ for general $\eta$ and left multiply each pencil by $(I-\eta D_s)^{-1}$ to restore monicity. The new $\xi$ coordinates of the grid are distinct, since each pair excludes at most one scalar. The new diagonal slopes are the original ones transformed by $z\mapsto z/(1-\eta z)$. At $\eta=0$ all the individual spectra at the grid are simple, and all coordinates of the indicated left and right eigenvectors are nonzero by the cyclic equations. These open conditions therefore hold for general $\eta$ as well. Irreducibility persists by the linear change and Gauss's lemma. This proves the assertions.

## 4. Building the array

Use $d_s$ copies of $V_s$ with diagonal block $B_s(\xi)\otimes I_{V_s}$ of $N+\xi D$. For each source use one copy to map by its inclusion to one private copy of the central vertex. Thus these arrow blocks belong to $N$. Impose the final test from one copy of $F$ into a new one-dimensional component of $X_0$ on which the plane must be zero. The test goes into the upper blocks $e,f$ of $N$ and is affine-linear in $t$.

We specify the padding needed to fit Section 1. As in [the prescribed dimension argument](../SharpSegreDefiningDegree/SecQuadratic.md), each arrow has a lower left block from its source $X_s$ copy to a target $Y_U$ copy. Split off a complement to the kernel and match that piece by the block to its image. Use a fresh $Y_\infty$ piece for each unused $X$ piece, including the test target. Supply every unused $Y$ piece from a fresh $X_0$ piece. Use distinct new slope labels on the two ends, avoiding all ordinary slopes, and put arbitrary isomorphisms on the added pairs in the lower left block of $N$. Use zero for the other unspecified entries.

Both totals $X,Y$ now have dimension $h=O(lk^3)$, with a constant independent of $l$. Identify them pairwise so that the lower left block is $a-d_0$. Indeed the identification for each pair is the indicated isomorphism divided by the target slope minus the source slope. Take $L$ projecting onto $X_0$ and $R$ including $Y_\infty$. This achieves the required form with $l^2>2h$ for our choice of $l$.

A solution of the star gives a constant graph by putting the same chosen subspace in each copy of its vertex, the full space at $\infty$ and zero at the other end. It is invariant under $D$ and $N$. Thus Section 1 gives membership.

## 5. Recovering a solution

Suppose conversely that the compressed tensor belongs to either locus. From the moving plane remove the full $Y_\infty$ summand and the forbidden $X_0$ summand, retaining a plane $W$ on the ordinary copies of dimension $\sum_s d_s\dim Y_s$. Its Plücker degree is at most $2h$, by reading coordinates containing a fixed basis of $Y_\infty$. It is invariant under the ordinary blocks of $N+\xi D$, lower triangular in source and center order. Its projection to the sources satisfies the final test.

Project $W$ onto the sum of source spaces and intersect $W$ with the central space. The projection and intersection are invariant under their respective diagonal pencils. Over $K(\xi)$ the projection splits by vertex because the source characteristic polynomials are pairwise coprime. In each vertex the corresponding subspace has dimension $d_s z_s$ for some integer $z_s$, since it is a vector space over the degree-$d_s$ field given by its irreducible polynomial. This applies also to the central intersection. In particular the $z_s$ satisfy the weighted equality of Section 2.

Choose a nonzero Plücker coordinate using the maximum possible number of source rows, namely the generic projection rank. At some grid value this coordinate is nonzero since its degree is less than $l^2$. Thus $W$ specializes there with no drop in projection rank. Its projection and central intersection specialize as subspaces of unchanged dimensions, by elimination on the pivot minor. The splitting by source vertices persists since their coordinate projections preserve the projected space generically, hence also at this point. The ranks of the summands are unchanged by idempotent splitting. Within each vertex the characteristic polynomial of the restricted operator is the irreducible pencil polynomial raised to $z_s$ before specialization, so the same formula holds after specialization by regularity. In particular the eigenspace at the common $\lambda$ has dimension $z_s$, by simplicity on the copy index.

Write these eigenspaces as the copy eigenline tensored with subspaces $Z_s\subset V_s$ of dimensions $z_s$. For a projected vector supported at a single source and in that eigenspace, lift it to $W$ and apply the ordinary pencil minus $\lambda I$. The result belongs to the central intersection. Apply the central left eigenvector to the copy index. This kills the contribution from the lift's central component and maps the intersection into $Z_U$. The remaining term is the inclusion of the given source vector in $V_U$ times the product of two nonzero eigenvector coordinates, by construction of the private arrow. Thus the inclusions hold. The linear test on $F$ follows directly from its chosen nonzero copy coordinate. Section 2 now gives all desired dimensions. We have recovered a solution of the star.

The tensor family is affine-linear in $t$ and has the same finite nonempty intersection as the star's test, hence is a line. Both matrix sides and the threshold are $O(k^6)$ by Section 1 and [compression](../OrbitAndSecantEquations/SecLinear.md). Choose $k$ a multiple of 32 of order $r^{1/6}$ with sufficiently small constant and increase the middle space to make the threshold exactly $r$. Zero-pad the matrix sides to $r$ as in the compression proof, with cactus necessity after projection as in Section 1. The $2^{\Omega(k^2)}$ intersection points give the asserted bound.
