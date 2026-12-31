# A six-dimensional decomposition at the ternary selected-sum threshold

Let $P,Q$ be pairwise mutually unbiased ternary projective measurements on a nonzero finite-dimensional complex space. Let $R$ be **one** projection unbiased to both in the same sense. Thus for each pair of projections $S,T$ from different settings we have $STS=S/3$ in both orders. Put
$$
 L=1+h,\qquad h>1,\qquad h^3-h=1/3.
$$

**Theorem.** Suppose $\|P_i+Q_j+R\|\le L$ for all nine pairs. Then the entire system $P,Q,R$ is an orthogonal direct sum of systems of the following two kinds.

* In complex dimension three, $P,Q$ are bases and $R$ is a line.
* In complex dimension six, $P,Q$ are quaternionic bases and $R$ is a quaternionic line in the same quaternionic structure.

This bounds the dimensions of irreducible systems at equality in the [selected-sum theorem](../PhysicalTernary/Angles.md) with one fixed outcome. It also applies to generalized visibility after merging the other two outcomes of a third measurement, since the complement of $R$ respects the decomposition. A simultaneous splitting for all outcomes of a third ternary measurement is left open.

## An operator identity on pairs of eigenvectors

Use the [orientation normal form and equality criterion](../PhysicalTernary/Angles.md), Sections 1, 2 and 4. They use just the single projection $R$ and the two sandwich identities with it. In $K^3$ we have coordinate projections $P_i$ and columns for $Q_j,R$ given by
$$
 3^{-1/2}(I,U^j,U^{2j})^{\mathsf T},\qquad
 3^{-1/2}(I,V,W)^{\mathsf T}.
$$
Here $U^2+U+I=0$, and $U,V,W$ are unitary. Write $K=E\oplus F$ for the eigenspaces of $U$ with eigenvalues $\omega=e^{2\pi\mathrm i/3},\bar\omega$, respectively. Put
$$
 A=V=\begin{pmatrix}a&x\\-x^*&a'\end{pmatrix},\qquad
 B=WV^*=\begin{pmatrix}b&y\\-y^*&b'\end{pmatrix},\qquad
 C=W^*=\begin{pmatrix}c&z\\-z^*&c'\end{pmatrix}.
$$
The diagonal blocks are normal with spectra on the boundary of the triangle with vertices $1,\omega,\bar\omega$. We have $a+b+c=0$ and likewise on $F$. Also $xx^*=I-aa^*$ and $xa'=a^*x$, with cyclic counterparts. The two diagonal blocks of $BA=C^*$ give
$$
 yx^*=ba+a^*+b^*=:D,\qquad
 (I-bb^*)(I-aa^*)=b^*Da^*+Da+bD.
$$
The second equality follows by multiplying $y^*x=b'a'+(a')^*+(b')^*$ on the left by $y$ and right by $x^*$.

Keep this as an operator identity. On expansion, every monomial has all $b,b^*$ factors to the left of all $a,a^*$ factors. Thus if the $\alpha$ eigenspace of $a$ and $\beta$ eigenspace of $b$ are nonorthogonal, taking a matrix element between their eigenvectors and cancelling their nonzero inner product gives
$$
 1-|\alpha|^2-|\beta|^2-|\gamma|^2+
 2\operatorname{Re}(\alpha\beta\gamma)=0,\qquad
 \gamma=-\alpha-\beta. \tag{1}
$$
Here $\gamma$ is initially just a scalar. The same argument applies cyclically by $CBA=I$.

## Commutation inside each orientation

For a complex number $u$, let $p_j(u)=(1+2\operatorname{Re}(\omega^{-j}u))/3$ be its affine barycentric coordinates, indexed by $j=0,1,2$. They sum to one. For each $j$ the three operators $p_j(a),p_j(b),p_j(c)$ are positive and sum to $I$ by the spectral condition and $a+b+c=0$. Normality of $c$ also gives
$$
 [a,b^*]=[a^*,b]. \tag{2}
$$

First let $a\xi=\alpha\xi$ for a vertex $\alpha=\omega^j$. Positivity gives $p_j(b)\xi=0$, so $b^*\xi=-\alpha b\xi-\bar\alpha\xi$. Projecting (2) applied to $\xi$ onto any other eigenspace of $a$, of eigenvalue $\delta$, shows that the component of $b\xi$ there vanishes unless
$$
 -\alpha(\delta-\alpha)=\bar\delta-\bar\alpha.
$$
This would give $\operatorname{Re}(\bar\alpha\delta)=1$, impossible. Hence each vertex eigenspace reduces $b,c$, which commute on it. By cycling, the same holds for the vertex eigenspaces of $b,c$. Their span reduces all three, and the commutators vanish on that span.

On the orthogonal complement there are no vertex eigenvalues. For any nonorthogonal pair as in (1), each of $p(\alpha),p(\beta)$ has two positive entries and one zero. Since
$$
 27\prod_j p_j(u)=1-3|u|^2+2\operatorname{Re}(u^3)
$$
and $\alpha^3+\beta^3+\gamma^3=3\alpha\beta\gamma$, equation (1) implies $\prod_j p_j(\gamma)=0$. Hence at some index $p_j(\alpha)+p_j(\beta)=1$. Both summands are strictly between zero and one. The two barycentric lists are therefore permutations of each other, implying $|\alpha|=|\beta|$. Summing the spectral projections over each modulus and cycling gives $|a|=|b|=|c|$. This common operator commutes with all three by normality.

Restrict to a common modulus $\rho$, with $0<\rho<1$. Since $c=-a-b$,
$$
 \operatorname{Re}(a^*b)=-\rho^2 I/2.
$$
If the barycentric zeros of $\alpha,\beta$ coincide, then $\gamma$ is a vertex and $\operatorname{Re}(\bar\alpha\beta)=(1-2\rho^2)/2>-\rho^2/2$. Otherwise the one common positive position has sum one, and the three lists have distinct zeros and are cyclic shifts. Thus $\beta=\omega^{\pm1}\alpha$, giving $\operatorname{Re}(\bar\alpha\beta)=-\rho^2/2$. Taking the expectation of the displayed operator identity on any unit $\alpha$ eigenvector $\xi$ gives the average of these scalar values weighted by the squared lengths of its $b$ spectral components. The larger value is excluded. Consequently
$$
 b^*\xi=-\frac{\rho^2}{\alpha^2}(b+\alpha I)\xi .
$$
Project (2) again onto any other $\delta$ eigenspace of $a$. A nonzero component of $b\xi$ would imply
$$
 -\frac{\rho^2}{\alpha^2}(\delta-\alpha)=\bar\delta-\bar\alpha
 =-\frac{\rho^2}{\delta\alpha}(\delta-\alpha),
$$
a contradiction. Thus $a,b,c$ commute on all of $E$. Exchanging orientations gives the same conclusion for $a',b',c'$.

## Lifting to quaternionic lines

Choose an orthonormal joint eigenbasis of $E$. For a basis vector $\xi$ with eigenvalues $\alpha,\beta,\gamma$, the vectors $x^*\xi,y^*\xi,z^*\xi$ have squared norms $1-|\alpha|^2,1-|\beta|^2,1-|\gamma|^2$. The squared modulus of the inner product of the first two is
$$
 |\beta\alpha-\bar\gamma|^2=(1-|\alpha|^2)(1-|\beta|^2)
$$
by $yx^*=ba-c^*$ and (1). The cyclic versions show that all nonzero vectors in this list span the same line. There are either none or at least two, since two vertices among three triangle points summing to zero force the third to be a vertex.

If all vanish, $\mathbb C\xi$ reduces $A,B,C,U$. Otherwise take a unit vector $\nu$ on the common line in $F$. The intertwining identity $xa'=a^*x$ and normality imply $a'\nu=\bar\alpha\nu$ whenever $x^*\xi\ne0$. The same holds for the other two blocks, and the zero-sum relation supplies any missing eigenvalue. In particular $x\nu$ lies in $\mathbb C\xi$, by $xx^*\xi=(1-|\alpha|^2)\xi$ if $x^*\xi\ne0$, and by $x^*x=I-(a')^*a'$ otherwise. The analogous statements for $y,z$ show that the plane spanned by $\xi,\nu$ reduces all four unitaries, each acting by a matrix
$$
 \begin{pmatrix}u&v\\-\bar v&\bar u\end{pmatrix}.
$$
Distinct such planes are orthogonal. Indeed, their lists share at least one nonzero position, and for that position orthogonality follows from $xx^*=I-aa^*$ or its counterpart. The unused part of $F$ reduces all four unitaries and splits into lines by commutation of the primed blocks. Taking three coordinate copies of every line and plane proves the theorem.

For the visibility assertion, compression of a parent gives parents on every summand at the same visibility. Conversely the direct sum of the summand parents works at their minimum visibility. $\square$
