# A two-weight window for polynomials on the cube

Let $`K`$ be any field of characteristic zero or at least five. Take a nonzero function $`f`$ on $`d+k`$ Boolean coordinates represented by a multilinear polynomial of degree at most $`d`$. Write $`S`$ for its support.

**Theorem.** If $`|S|<(11/8)2^k`$, its size is either $`2^k`$ or $`(5/4)2^k`$. Up to permuting and complementing coordinates and multiplying by a nonzero constant, the complete list of functions in this window is

```math
\prod_{j=1}^d(x_j+L_j(y)-1)
```

or

```math
(x_1+L(y)-1)\prod_{j=2}^d(x_j+L_j(y,x_1)-1).
```

Here $`y`$ consists of $`k`$ bits. Each $`L_j`$ is a Boolean constant or a literal, meaning one input bit or its complement. In the second case $`L=y_1+y_2`$ or $`L=y_1+y_2+y_3-1`$. Products are identities of functions, so powers of bits may be reduced. The boundary is sharp since the sum of five bits minus two has 22 nonzeros, versus a minimum of 16.

For the minimum see [Bishnoi, Clark, Potukuchi and Schmitt](https://arxiv.org/abs/1508.06020). Related settings include [optimal functions with spectral constraints](https://www.sciencedirect.com/science/article/pii/S0012365X23005022) and [trade volumes and affine types](https://arxiv.org/abs/1810.02296). Here the values may be arbitrary field elements. The proof retains the signed completion moments that appear in counting subset sums.

## The first moments

A nonzero function of multilinear degree $`s`$ has at least $`2^{d+k-s}`$ nonzeros. Fix the variables outside a highest monomial arbitrarily. That coefficient survives, so some completion is nonzero. Hence $`s=d`$. Normalize a highest monomial $`x_1\cdots x_d`$ to coefficient one. For each $`y`$ define

```math
w_y(x)=(-1)^{d-|x|}f(x,y),\qquad M_i(y)=\sum_x x_iw_y(x).
```

Interpolation gives $`\sum_x w_y(x)=1`$. Each $`M_i`$ is affine because it is the coefficient of the product of the other $`d-1`$ pivot bits after setting $`x_i=1`$. More than $`5/8`$ of fibers are singletons, where every $`M_i`$ is Boolean.

An affine form Boolean on more than $`5/8`$ of the cube has all nonzero slopes equal to $`\pm1`$. Indeed along each direction some pair of neighbors must both be Boolean. After complements of the inputs all active slopes are one. If there are at least four, freeze all but four active bits. The five resulting levels have distinct values and sizes $`1,4,6,4,1`$. At most ten points can be Boolean, impossible. With three bits only the two middle levels can supply more than five points, forcing the offset $`-1`$. With two bits three corners must be Boolean, giving the indicated pair sum up to complements of inputs and output. One or zero active bits give a literal or constant.

Every exceptional moment therefore fails to be Boolean on a binary affine flat of codimension two. This flat fixes two bits or ties three bits up to complements. Two distinct such flats have union of mass at least $`3/8`$, impossible since they consist of nonsingleton fibers. Thus all exceptional moments share a flat $`B`$. In the first case the fixed coordinates and their values determine the exceptional sum up to output complement. In the second the tied triple and its relative signs do the same, since the two forbidden triple assignments are antipodal. Thus all exceptional moments are $`L`$ or $`1-L`$ for one common choice of coordinates. Complementing a pivot complements its moment after renormalization.

## Recovering the entire function

Construct $`g`$ in the first displayed shape if there is no exceptional moment. Otherwise choose $`M_1=L`$ and use the second shape, replacing other exceptional moments by $`x_1`$ or $`1-x_1`$. Multiplying the selector factors shows that $`g`$ has the same signed moments. Outside $`B`$ its signed fiber is a unit point mass. On $`B`$ it has weights $`1-L,L`$ at the two points selected by $`x_1=0,1`$. These weights are $`-1,2`$ in some order.

Outside $`B`$, a singleton agrees with $`g`$. A two-point fiber cannot have all Boolean moments, since a differing coordinate reads one of the two nonzero weights summing to one. On $`B`$ a two-point fiber must agree with $`g`$. Its first pivot determines its weights, and the four possibilities $`0,1,L,1-L`$ for each other moment are distinct in the stated characteristics.

When all moments are Boolean, a disagreeing fiber of size $`s\ge3`$ contributes at most $`s+1\le2(s-1)`$ points to the support of $`f-g`$. Summing gives fewer than $`(3/4)2^k`$ points. In the exceptional case the baseline sizes are one off $`B`$ and two on it. A disagreeing fiber on $`B`$ contributes at most $`s+2\le5(s-2)`$, and off it at most $`2(s-1)`$. Thus the difference has fewer than $`5(11/8-5/4)2^k`$ nonzeros. In both cases the minimum bound forces $`f=g`$. The displayed products give the claimed sizes directly.

## A larger gap for indicators

If all nonzero values of $`f`$ belong to $`\{c,-c\}`$ for one $`c\ne0`$, support strictly below $`(3/2)2^k`$ forces the first shape alone. Indeed more than half the fibers are singletons. After normalization all signed weights on the support are $`\pm1`$, so no two-point fiber can have mass one. It follows that more than three quarters are singletons. Any affine form with two active slopes has a non-Boolean corner on each square in those directions. All moments are thus constants or literals, and the difference estimate $`2(|S|-2^k)<2^k`$ finishes the proof.

Take a finite abelian $`p`$-group with cyclic orders $`q_i`$ and $`p\ge5`$. For $`d=\sum_i(q_i-1)`$ and $`d+k`$ group elements $`a_j`$, the indicator of a prescribed subset sum $`g`$ has degree at most $`d`$ over $`\mathbb F_p`$. It is the coefficient of $`X^g`$ in $`\prod_j(1+z_j(X^{a_j}-1))`$ in the group algebra. For cyclic generators $`e_i`$ each $`X^{a_j}-1`$ lies in the ideal generated by $`X^{e_i}-1`$, whose respective $`q_i`$th powers vanish by Frobenius. Products of more than $`d`$ factors vanish. Thus any nonempty fiber below the larger threshold has exact minimum size and is a graph of literals, regardless of the length or repeated elements.

## Consequences for covers and connected layers

For an inclusion-minimal realized set $`T`$ of vanishing indices among $`b`$ affine forms on $`n`$ bits, take $`d=b-|T|\le n`$ and multiply the forms outside $`T`$. Its support consists exactly of witnesses to $`T`$ by minimality. Under the theorem's threshold these witnesses form either one cube parametrized by literals or a disjoint union of five such cubes of dimension $`k-2`$ or ten of dimension $`k-3`$, where $`k=n-d`$. Indeed the first exceptional factor is nonzero on five of eight assignments or ten of sixteen. Every additional affine cut restricts to an affine cut on each such cube, with directions that can flip whole blocks of ambient bits.

There is a stronger consequence when all support points have the same Hamming weight. Identify points with subsets and partition the support into ordered nonempty layers such that members containing each fixed subset occur in an interval of layers. The number of transitions is at most $`k`$ in the first shape and $`k+1`$ in the second, independently of ambient dimension.

To see this, the parameters are $`y`$ or $`(x_1,y)`$ respectively. Every ambient bit is a literal or a constant. Each parameter appears in both signs. Indeed it occurs directly, and the parameter domain contains an edge in its direction, so constant weight forces equally many positive and negative copies. For the exceptional domain this edge exists since the allowed three-bit sums are $`0,2,3`$ and the allowed four-bit sums are $`0,1,3,4`$.

Choose parameter points in the first and last layers. In the subcube fixing their agreements, order allowed points by inclusion of the coordinates changed from the first endpoint. Take a maximal chain from first to last. Consecutive points have no third allowed point agreeing everywhere they agree. Their common ambient ones force all these agreements because both signs occur. Hence their layer indices differ by at most one by the interval property. The chain length is at most the parameter count, as claimed.
