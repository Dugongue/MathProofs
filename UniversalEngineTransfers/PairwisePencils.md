# Three quadrics can encode arbitrary schemes while every pencil stays the same

A net is a three-dimensional vector space of quadratic forms. Its pencils are the two-dimensional subspaces. Work over any field $k$.

**Theorem.** For any finite list of projective $k$-schemes one can construct, on the same vector space, one net for each scheme with the following properties.

* In each net the Fano scheme of largest common planes contains the prescribed scheme as an open and closed subscheme. The planes have half the ambient vector dimension.
* For every fixed pair of coefficient vectors in $k^3$, the corresponding ordered pair of quadratic forms is simultaneously linearly equivalent across all the nets. This statement persists over every field extension. The change of coordinates may depend on the pair.
* Each net has a basis of three smooth split quadrics. Their common intersection can be required to be geometrically integral and normal with arbitrarily high codimension of its singular locus.

Thus each choice of two linear observations of the net admits a full simultaneous coordinate matching, even though the joint invariant subspaces of the three forms can encode different problems. We also give a finite-field count that distinguishes whole nets.

## 1. A modification of the two operators

Use the construction in [Every projective scheme occurs among the largest planes on three smooth quadrics](ThreeQuadrics.md), with the following change. Pad the representation spaces $M$ by spare summands with projection operators to a common dimension $h$ and pad their operator lists by zeros to a common length $b$. Use $m=b+7$ blocks. Let $S$ have identity blocks at $(i+1,i)$, and let $R=E_{1m}$ denote the block matrix with its sole identity at $(1,m)$. Put
$$
 K_{2,4}=1_M,\qquad K_{2,4+j}=B_j\quad(1\le j\le b),
 \qquad T=R+KS-SK ,
$$
where other entries of $K$ are zero. Thus $T$ has the identity at $(2,3)$, the data $B_j$ at $(2,3+j)$, and their shifted negatives in the third row, including $-1_M$ at $(3,4)$. Its first row and last column have only the original corner entry. The opposite entry $(m-2,m-1)$ to $(2,3)$ is zero. The proof by matrix units, including separation of the dual summand, therefore works without change. In detail $TS^{m-1}T=R$, the words $S^{i-1}RS^{m-j}$ give all scalar block units, and a subspace stable under them is $U^m$. Stability under $T$ is exactly stability of $U$ under each $B_j$. On the reversed dual blocks the same unit words work, but isolating entry $(2,3)$ gives zero there and the identity on the original block. This separates the two summands by a projection.

Use the forms $(z,\lambda)\mapsto\lambda(Az)$ for $A=1,S,T$ on $L\oplus L^*$ with $L=M^m$, and the smooth basis $1,1+S,1+T$. The extra third row does not affect the rank estimate in the earlier proof. It follows that the assertions on planes and on the common intersection hold. It remains to prove the matching on every pencil.

## 2. Constant data away from one point

Write $A(a,b',c)=a1+b'S+cT$. The identities
$$
 K^2=KSK=KR=RK=0
$$
give
$$
       S+tT=(1+tK)(S+tR)(1-tK).
$$
Consequently on $b'\ne0$ the full matrix is similar to the data-free matrix $a1+b'S+cR$ by a change of basis regular on that open. Its determinant is
$$
           \left(a^m-(-1)^m(b')^{m-1}c\right)^h ,
$$
by expansion of the cyclic shift determinant. This polynomial identity extends everywhere. On $b'=0$ the only singular projective point is $[0:0:1]$.

Each projective line of parameters has a $k$-rational invertible member, also over the smallest field. If its point at $b'=0$ has $a\ne0$, use that point. The line $b'=0$ itself contains the identity. Otherwise the line passes through $[0:0:1]$, and for $b'=1$ precisely one choice of $c$ is excluded on it by the determinant.

## 3. The singular point

We check the local elementary divisors of a pencil at $[0:0:1]$. On the line $b'=0$ the matrix $T$ is nilpotent with constant Jordan type. Its image is the first three blocks, since the columns $m,3,4$ supply triangular pivots with invertible diagonal blocks. Its square has image exactly the second block, as $T$ kills the first two blocks and maps the third isomorphically to the second. Its cube is zero. These ranks determine the type.

Every other line through that point has a local parameter $t$ with matrix
$$
                         T+t(S+\alpha1)
$$
for some scalar $\alpha$. Its determinant vanishes to order $(m-1)h$. Its constant matrix has nullity $(m-3)h$. The induced first derivative from $\ker T$ to $\operatorname{coker} T$ has kernel of dimension $2h$. Indeed for $x\in\ker T$ one has $x_m=0$, and vanishing in the cokernel means
$$
                    x_{j-1}+\alpha x_j=0,\qquad 4\le j\le m .
$$
Descending forces every block from 3 through $m$ to vanish. The first two blocks are unrestricted.

For completeness, the number of positive orders of local Smith factors is the nullity of the constant matrix. The number of orders at least two is the dimension of the kernel of the displayed derivative, since a vector $x$ in the initial kernel lifts to $x+ty$ in the kernel modulo $t^2$ exactly when the derivative at $x$ lies in the initial image. This characterization is unchanged by invertible row and column operations over the local ring. The sum of orders here is precisely
$$
                    (m-3)h+2h=(m-1)h .
$$
Thus all positive orders are one or two and their multiplicities are independent of the data.

## 4. Simultaneous matching over the given field

On a parameter line take the same invertible member $A_0$ and independent member $A_1$ for all nets. Consider $A_1-zA_0$ over $k[z]$. For every irreducible polynomial its local Smith orders agree, by the regular similarity on $b'\ne0$, invertibility at the other regular points, and the preceding calculation at the exceptional point. Since the invertible member is placed at infinity, there is no missing singular parameter.

Thus $A_0^{-1}A_1$ has the same rational canonical form for every net. Explicitly the cokernel of $z1-A_0^{-1}A_1$ presents the vector space with $z$ acting by that endomorphism, and its isomorphism type over the principal ideal domain $k[z]$ is determined by the local elementary divisors. Similarity of the normalized matrices gives a fixed pair of invertible left and right multipliers matching both original matrices. Their actions on $\lambda$ and $z$ give the required simultaneous change of variables for the two quadrics. Dependent coefficient pairs are included by enlarging their span to a line. The argument uses no assumption of algebraic closure. $\square$

## 5. A count that the pencils miss

The data-free comparison can even be made with a single nonzero operator. Take $M$ of dimension $h\ge2$. Compare the zero operator with the projector onto one coordinate along the others, using the same block construction for one entry. Over a finite field all subspaces of $M$ are invariant in the first case. In the second case the invariant subspaces are exactly direct sums of subspaces of the two eigenspaces, and the line spanned by a sum of nonzero vectors from the two eigenspaces is missing. By the exact correspondence with largest planes, the numbers of those planes differ. Yet all ordered pairs of linear combinations of the three quadratic forms agree up to simultaneous coordinate change.
