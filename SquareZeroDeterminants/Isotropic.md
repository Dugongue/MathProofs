# A square-zero comparison from an isotropic subspace

Let $K=\mathbf F_4$ with $\bar a=a^2$. Suppose an ordinary tensor system includes a measured space $V$ of dimension $n$ carrying a perfect Hermitian form. The maps $g:V\to V'$ in comparisons are isometries. All original data are retained.

A square-zero mark on the measured space ordinarily requires an image, a kernel and an identification of the quotient by the kernel with the image. For a Hermitian comparison over $K$, an isotropic subspace alone gives a mark on an **auxiliary** space of the same dimension with the same determinant. Applied to a transported nilpotent algebra this gives a deterministic rank bound without any small parameter assumption.

## 1. An auxiliary marked space

Let $I\subset V$ be totally isotropic of dimension $b$. Assume every comparison transports it to the corresponding target subspace, or impose that condition. Write
$$
 M=I^\perp/I,\qquad L=V/I^\perp .
$$
Choose bases for $I,M$ and the dual Hermitian basis in $L$, so that the pairing of basis vectors in $I$ against those of $L$ is the identity. Such bases exist by perfectness. Concatenate a basis of $I$ and lifts of the other two bases to a matrix $P$. Use analogous choices at the target. If the actions on $I,M$ are $X,Y$, respectively, the action on $L$ is $\bar X^{-\mathsf T}$. Its determinant equals $\det X$, since $\bar z^{-1}=z$ in $K^\times$. Thus
$$
 \det g=\frac{\det P'}{\det P}(\det X)^2\det Y.
 \tag{1}
$$

Use the auxiliary space $I\oplus M\oplus I$, with matrices $\operatorname{diag}(X,Y,X)$. Use the same frames $P,P'$ to identify this direct sum at each end with a copy of the original based space. By (1) its matrix $P'\operatorname{diag}(X,Y,X)P^{-1}$ has exactly determinant $\det g$. It transports the square-zero map from the last copy identically onto the first, zero elsewhere, in the indicated frames. This map has rank $b$.

In particular, after including the known factor in (1), use only $I^*\oplus M$ as the remaining measured space, of dimension $n-b$. Indeed $\det X^{-1}=(\det X)^2$. The required subquotient and repetition maps are forced by inclusion, projection and direct sum marks. No further constraint is imposed on $g$, which need not itself transport the displayed square-zero map. With conjugate endpoint choices every descent remains involutive on the auxiliary spaces after composing with coordinate conjugation. The assertion only uses induced maps on subquotients and direct sums. The new measured space need not carry a transported Hermitian form, so (1) alone does not iterate automatically.

If the subspaces are given by a polynomial list of candidate conjugate pairs, a branch may use one specified pair. Coverage of a desired comparison by at least one branch remains necessary. For simultaneous transported flags the next construction avoids branching.

## 2. Combining all the steps of a flag

Let $0=F_0<F_1<\cdots<F_l=V$ be a transported flag. Write $G_i=F_i^\perp$ and form
$$
 I=\sum_i (F_i\cap G_i),\qquad I^\perp=\bigcap_i(F_i+G_i).
$$
This $I$ is totally isotropic since for $i\le j$ the first summand at $i$ lies in $F_j$ and the summand at $j$ annihilates $F_j$. It contains every individual step radical.

For $1\le p\le l$, $0\le q<l$, use the pieces
$$
 D_{p,q}=\frac{F_p\cap G_q}
 {(F_{p-1}\cap G_q)+(F_p\cap G_{q+1})}.
$$
A simultaneous basis for the two flags is obtained by choosing a complement to the denominator at each position. Indeed induction in increasing $p$ and decreasing $q$ expresses $F_p\cap G_q$ as the direct sum of the complements with indices $i\le p,\ j\ge q$. In the induction the two preceding intersections overlap exactly in $F_{p-1}\cap G_{q+1}$.

Consequently $I$ consists of the cells with $p\le q$ and $I^\perp$ of those with $p\le q+1$, giving
$$
 b=\sum_{p\le q}\dim D_{p,q},\qquad
 n-2b=\sum_p \dim D_{p,p-1}.
 \tag{2}
$$
The basis itself need not be transported. Order the cells by any linear extension putting smaller first index and larger second index first in the partial order. The sums over initial sets are sums of intersections, so form transported filtrations of $I$ and of $M$ by using the appropriate cells and passing to the quotient. Their successive factors are the displayed $D_{p,q}$. This is the two-filtration method used for a different pairing in *Odd primitive multiplicities in twisted Frobenius algebras*.

Thus only off-diagonal cells on one side, with inverse determinant, and diagonal cells with ordinary determinant are needed. Frame factors are obtained as in (1) by lifting ordered bases. If every retained cell has logarithmic dimension, attach the exterior algebra and top determinant line of each separately. Products and duals of lines combine all requirements using binary multiplication tensors. The attachments are polynomial size and pack into one ordinary comparison by *One three-tensor carrying three arbitrary determinant characters*. No logarithmic bound on the sum of the dimensions is needed.

## 3. A uniform rank bound from a nilpotent action

Take a transported nilpotent associative matrix algebra $J$ closed under Hermitian adjoint. For instance take the radical of any transported unital algebra closed under adjoints. The radical is preserved by adjoint since it is the largest nilpotent ideal. The constructions and complexity of finite-algebra decomposition are as in *Extracting nilpotent marks by deflating three adjoint algebras*. No assumptions on the size of $J/J^2$ are needed.

Use $F_i=\ker J^i$, meaning the common kernel of all products of $i$ members, starting at $F_0=0$. Then $G_i=J^iV$ by adjoint closure, with $G_0=V$. Use the first $l$ for which $J^l=0$. The flag is strict since $G_{i+1}=JG_i$ and equality before zero would persist. It can be computed by iterated spans, avoiding enumeration of words.

**Theorem.** The subspace in Section 2 satisfies
$$
       JI^\perp\subseteq I,\qquad
       2b\ge \operatorname{rank} Z/t
       \quad\text{for every }t\ge1,\quad Z\in M_t(J).
 \tag{3}
$$
Here $Z$ is a block matrix acting on $t$ copies of $V$. In particular a single operator of rank at least $\eta n$ in this algebra gives a deterministically selected square-zero mark of rank at least $\eta n/2$ on the auxiliary copy. One need not know that operator, and the bound also applies to the supremum of normalized block ranks.

**Proof.** For every $1\le i\le l$ we have
$$
 JI^\perp\subseteq J(F_i+G_i)\subseteq F_{i-1}+G_{i+1},
$$
setting $G_{l+1}=0$. In a simultaneous basis a cell with indices $p,q$ occurring in the intersection of the latter sums must have $q\ge p+1$, by taking $i=p$. All such cells lie in $I$. Thus $J$ acts trivially on the remaining Hermitian middle $M$. For the rank bound, $Z$ takes $(I^\perp)^{\oplus t}$ into $I^{\oplus t}$. The codimension of its restricted domain is $bt$, and its restricted image has dimension at most $bt$. This proves (3). $\square$

The factor two cannot be improved for this choice of $I$. Take $V$ of dimension three with standard form and let $J$ be the span of $T$ and $T^2$, where $T=vw^{\mathsf T}+wv^{\mathsf T}$ for $v=(1,1,0)^{\mathsf T}$ and $w=(0,0,1)^{\mathsf T}$. This is the symmetric three-step block in *Reading the last determinant through a nilpotent matrix of index three*. Here $T$ has rank two and $I=Kv$. Direct sums give the same ratio in unbounded dimensions.

The result leaves open how to obtain high rank uniformly when the available transported algebras have small radicals, and how to continue stripping the non-Hermitian part in general.
