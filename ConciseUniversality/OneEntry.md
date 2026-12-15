# A binary concise tensor requiring high degree in one entry

Over $\mathbb C$ put $\ell=95$ and $s=(k+1)(k+2)/2$ for $k\ge4$. Set

$$
q=2\ell^2s+2 .
$$

**Theorem.** There is a zero-one tensor $P$ of format $q\times q\times q$ with the following properties.

* Its slices are $I_q$, then $q-2$ binary rank-one matrices and one further binary matrix of rank two. All the nonidentity slices are supported in one upper corner and every product of two of them is zero. All three flattenings have rank $q$.
* Both border rank and border cactus rank are exactly $q+1$.
* Every polynomial vanishing on the border-rank-at-most-$q$ locus and nonzero at $P$ has degree at least $2^k$ **in one prescribed coordinate alone**. The same conclusion holds for the border cactus locus. The tensor has only $O(q)$ nonzero entries.
* On the line changing that coordinate to $t$, the full inverse-image ideal is $(t^{2^k}-1)$, also at every positive grouped power $a$ for threshold $q^a$. The inverse-image map at that power is polynomial of degree at most $a$.
* On the tuple of nonidentity slices the identical one-coordinate degree bound holds for the closure of simultaneously diagonalizable tuples. It also holds for polynomial tests on the corresponding Grassmannian chart of the variety of reductions, and for homogeneous Plücker equations in total degree.

The result gives $2^{\Omega(\sqrt q)}$ along an explicit sequence of dimensions. The constant in the format is chosen for a uniform binary construction. Conciseness prevents zero padding as a way of claiming all intermediate dimensions.

## Two points or none

Use symmetric matrices with indices $0,1,\ldots,k,z,*$. The star has zero off-diagonal entries. Impose

$$
M_{ii}=M_{0,i+1}\ (1\le i<k),\qquad
M_{kk}=M_{00},\qquad
M_{zz}=M_{0z},\qquad
M_{**}=M_{01}+tM_{00}.
$$

The free entries are $M_{00}$ and the $s$ off-diagonal pairs away from the star. At a projective rank-one point we have a square up to scalar. If its zeroth coordinate vanished then all diagonal entries would vanish, an impossibility. Normalize at $M_{00}=1$. The minors express the matrix as $xx^{\mathsf T}$ with $x_0=1$ even over the local rings. Then $x_*=0$ and

$$
x_1=-t,\qquad x_{i+1}=x_i^2,\qquad x_k^2=1,\qquad x_z^2=x_z .
$$

Thus the relative section is exactly two copies of $\operatorname{Spec}\mathbb C[t]/(t^{2^k}-1)$. The two choices are $x_z=0,1$. At any accepted point $|x_i|=1$ for $1\le i\le k$.

## Making every coefficient of the dependence nonzero

Let $H(t)$ be the matrix with $M_{00}=1$ and all free off-diagonal entries zero. It is diagonal with ones at $0,k$, and $t$ at the star. The other coordinate matrices $B_1,\ldots,B_s$ have disjoint binary supports of size at most three. Order them with the $0z$ pair first, all pairs among $0,\ldots,k$ next, and the $iz$ pairs for $1\le i\le k$ last.

Write the difference between the two accepted squares (choice one minus choice zero) as $\sum d_i B_i$. Then $d_1=1$, the middle coordinates vanish, and the last $k$ entries have modulus one. Use the triangular basis

$$
C_i=B_i+B_{i+1}+B_{i+3},
$$

where out-of-range terms are zero. Each $C_i$ is binary with at most nine ones. In this basis the same difference has coefficients $c_i=d_i-c_{i-1}-c_{i-3}$, taking $c_j=0$ for $j\le0$.

**Claim.** All $c_i$ are nonzero simultaneously at every accepted parameter.

Put $a_j=0$ for $j\le0$, $a_1=1$, and $a_j=a_{j-1}+a_{j-3}$ for $j>1$. The contribution of $d_1$ to $c_i$ is $(-1)^{i-1}a_i$ by induction. The contribution of any later $d_j$ has modulus at most $a_{i-j+1}$. The sequence $a_i$ is nondecreasing for positive indices and $a_{i+3}\ge2a_i$. Hence $\sum_{h=1}^m a_h\le6a_m$ by grouping terms in triples backwards. At least ten middle coordinates vanish, so every later contribution together has modulus at most $\sum_{h=1}^{i-9}a_h$. This is zero for $i\le9$, and otherwise at most $6a_{i-9}\le(6/8)a_i$. This proves the claim.

## Concise completion

Use the [binary lift for bounded support](Corner.md) with $H=9$, $p=19$, $\ell=95$ on every $C_i$, leaving $H(t)$ unlifted. The resulting space $W(t)$ has $q-1$ independent generators. It has $q-2$ isolated reduced rank-one sections from the lifts, plus exactly the two original sections just computed. The matrix side $b=k+3+3\ell s$ satisfies $2b<q$. Embed in the first $b$ rows and last $b$ columns and adjoin $I_q$ as a slice. Only the star entry of the last slice depends on $t$. The tensor at zero is $P$.

At a root, the difference of the two original squares is $\sum c_i C_i$. Replacing each $C_i$ by the signed sum of its private lifts gives a relation on all $q$ rank-one points with no zero coefficient. These points span $W(t)$ since either original square has coefficient one on $H(t)$. They form a circuit. [Lemma 1](Corner.md) gives border rank $q$. The roots are simple in characteristic zero, so every pulled-back border equation is divisible by $t^{2^k}-1$. Now [Lemma 2](Corner.md) with two special sections gives ideal equality for both loci at all powers. Off the roots border cactus rank exceeds $q$, and changing just one simple tensor from any root gives border rank at most $q+1$. The number of nonzeros is linear because each private lift has bounded support and the identity contributes $q$.

A separating polynomial restricts to a nonzero multiple of $t^{2^k}-1$ on this line. This forces the claimed single-coordinate degree. At power $a$ the same argument gives total degree at least $2^k/a$ for a separator of the powered tensor.

## Commuting tuples and planes

The normalized-slice argument in [Lemma 1](Corner.md) gives the exact same pullback for the principal component of commuting tuples. All our matrices are traceless except the identity. For planes use the closure of conjugates of the traceless diagonal $(q-1)$-plane in $\mathfrak{sl}_q$. The span of the nonidentity tuple lies in that closure precisely at the roots. Indeed near an independent tuple, taking traceless parts and then the span is regular wherever independence persists. This sends simultaneously diagonalizable tuples there to conjugate planes. Conversely a local Grassmannian frame on a neighborhood of a given plane gives an ordered basis varying regularly. A limit of conjugate planes thus gives a limit of simultaneously diagonalizable tuples after a fixed change of frame.

Choose a nonzero basis minor avoiding the star entry. Such a minor exists because removing that coordinate leaves the tuple at zero unchanged and independent. It stays constant on the line. The chart entries and the Plücker coordinates are affine-linear in $t$ because only one basis vector varies and it varies linearly. Therefore either type of separating equation has degree at least $2^k$ after restriction. This is a degree obstruction for the principal component and the variety of reductions even on square-zero inputs.
