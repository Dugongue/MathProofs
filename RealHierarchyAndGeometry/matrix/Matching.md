# Matching semialgebraic sets and shattering finite samples

We use the problems in Schaefer, Cardinal and Miltzow, [The Existential Theory of the Reals as a Complexity Class, A43](https://arxiv.org/pdf/2407.18006#page=81) and [A-Open5 and A-Open6](https://arxiv.org/pdf/2407.18006#page=84). Inputs use quantifier-free descriptions with rational data in variable dimension. Reductions are polynomial time on bit strings. For background on ordinary Hausdorff distance see [Jungeblut, Kleist and Miltzow](https://doi.org/10.1007/s00454-023-00562-5).

## Two matching problems

**Theorem 1.** Each of the following is $\exists\forall\exists\mathbb R$-complete.

* Given $A,B\subseteq\mathbb R^n$ and a rational $d$, is there a translation of $A$ at Hausdorff distance at most $d$ from $B$?
* Is the infimum of Hausdorff distances over ambient Euclidean isometries at most $d$?

Hardness holds for nonempty compact sets at threshold one. The second problem is exactly the **extrinsic** definition in A-Open6. Two ambient isometries reduce to one by composing with the inverse of the other. We make no assertion for the intrinsic Gromov-Hausdorff metric on abstract metric spaces.

**Membership.** Take $d\ge0$ as negative thresholds always fail. Existentially choose translation $t$ and, if allowed, a matrix $O$ with $O^\top O=I$. Set $g(a)=Oa+t$. For each $a\in A$ and each $\epsilon>0$ require a $b\in B$ with $\|g(a)-b\|^2\le(d+\epsilon)^2$. Require the reverse test too, universally choosing $b$ and existentially choosing $a$. The two tests share the prefix by using distinct variables, with membership and positivity as guards. This works with nonclosed sets and the extended convention that two empty sets match and exactly one empty set fails. All Euclidean self-isometries are affine orthogonal by translation of the origin and polarization on the standard basis.

For the infimum variant let $M(r)$ assert existence of such a match at $d+r$. The desired statement is eventual truth of $M(r)$ for positive $r$ tending to zero. By the univariate sampling bound of [the closed-cube proof](Proof.md), applied to this fixed-block formula with no other free variables, we can test $M(\delta)$ using a polynomial length constant chain in the outer existential block. Polynomials encoded with binary powers may first use gate equations in the final existential block to evaluate all atoms. Thus no attainment assumption is needed for the upper bound.

### The construction

By [closed-cube completeness](Proof.md) it suffices to decide

$$
\exists x\in I^p\quad\forall y\in I^q\quad\exists z\in I^r\quad F(x,y,z)=0,
\qquad I=[-1,1].
$$

Pad unused variables to ensure $p,q,r\ge1$ and $l=q+r+1>p$. Use orthogonal blocks $X=\mathbb R^p$ and $Q=\mathbb R^l$, with coordinates $(X,Y,Z,w)$ of respective dimensions $p,q,r,1$. Put $\eta=1/(10(p+q+r+1))$. Scaled points in any one box have norm at most $1/10$.

The main cluster in $A$ consists of the challenges $(0,\eta y,0,0)$ and the safety points $(0,\eta y,0,3/2)$ for all $y\in I^q$. In $B$ include the same safety points and all points

$$
(\eta x,\eta y,\eta z,w),\qquad
F(x,y,z)=0,\quad x,y,z\text{ in their cubes},\quad
w\ge0,\quad w^2+\|\eta z\|^2=1 .
$$

Here $x,y,z$ are the displayed coordinates divided by $\eta$, so there is no hidden projection in the input. All main points have norm below two.

Let $e_1,\ldots,e_l$ be the standard basis of $Q$. Introduce centers
$$
c_0=100 e_1,\qquad c_j=c_0+10^{j+3}e_j\quad(1\le j\le l).
$$
At each center $c$ add the following two clusters, one per set.
$$
A_c=c+\{v\in X : \|v\|\le1/2\},\qquad
B_c=\{c\}\cup(c+\{u\in Q : \|u\|=1\}).
$$
These compact semialgebraic sets have polynomial size descriptions. The powers of ten have only linearly many digits.

### Completeness of the construction

Given a winning $x_*$, translate by $t=\eta x_*\in X$. In the auxiliary clusters, the translated disk contains $c$, so each sphere point is covered within one. The whole translated disk is within one of $c$. In the main cluster the safety points cover each other within $1/10$. Every witness point in $B$ is within one of the translated safety point with the same $y$. Indeed $w\ge9/10$ and the squared distance is at most
$$
(2/10)^2+(1/10)^2+(6/10)^2<1.
$$
For each challenge choose a witness at the same $x_*,y$. Its distance is exactly one by the sphere equation.

### Rigidity and soundness

For compact nonempty inputs, infimum at most one gives an actual motion achieving distance at most one. Along a minimizing sequence the rotations lie in a compact group and the translations are bounded by tracking one fixed point against the bounded target. A convergent subsequence gives the result by uniform convergence on the source and the Hausdorff triangle inequality.

Suppose $g=O+t$ in affine notation achieves distance at most one. Regard the main cluster as centered at zero. Every cluster lies in the radius-two ball about its center. If two clusters have a matched pair at distance at most one, their centers after transformation are at distance at most five. Because centers within either configuration are separated by at least 100 and both directions are covered, this induces a bijection of centers. It preserves each pairwise distance up to ten.

The unique close pair $\{0,c_0\}$ is preserved as a set. Each remaining center $c_j$ has minimum distance $10^{j+3}$ to that pair, forcing its own label to be preserved. Distances to $c_1$ distinguish $0$ from $c_0$ by 100. Thus all clusters match their namesakes.

Put $U=OX$ and let $P$ be orthogonal projection onto $U^\perp$. Since $l>p$, choose a unit vector $u\in Q\cap U^\perp$. For every auxiliary center $c$, both $c+u$ and $c-u$ lie within one of the transformed disk, hence within one of $g(c)+U$. It follows that
$$
\|P(c-g(c))\pm u\|^2\le1 .
$$
Adding implies $P(c-g(c))=0$. Subtract the equations for $c_j$ and $c_0$. Since $Oe_j\in U^\perp$ this gives $Pe_j=Oe_j$. The right side has norm one, forcing $Pe_j=e_j$. Thus $O$ fixes $Q$ pointwise, $U=X$ and $t\in X$. Rotations inside $X$ are harmless.

A transformed challenge is now $(t,\eta y,0,0)$. A safety point cannot cover it. The squared distance to any witness point is
$$
1+\|t-\eta x'\|^2+\|\eta y-\eta y'\|^2.
$$
By compactness a covering point exists, so $x'=t/\eta$ is in the required cube, $y'=y$, and there is a witness for every challenge using this same $x'$. This proves soundness even for arbitrary isometries. Together with the translation construction this proves both claims. $\square$


## VC dimension with real parameters

**Theorem 2.** A-Open5 is polynomial-time many-one equivalent to truth of sentences

$$
\exists x\in\mathbb R^p\quad\forall b\in\{0,1\}^k\quad\exists z\in\mathbb R^r\quad \phi(x,b,z)
$$

with a quantifier-free semialgebraic matrix. Hardness holds for families specified by a single polynomial equation of degree at most four in points and parameters together, each fiber finite. This identifies the precise mixed prefix. Whether a real universal block reduces to the Boolean block in this model remains a separate question.

**Proof of the upper bound.** For a family defined by a Boolean formula with $s$ polynomial tests of degree at most $D$ and $m$ real parameters, the [Goldberg–Jerrum bound, Theorem 2.2](https://www.cs.ox.ac.uk/people/paul.goldberg/papers/goldbergjerrum.pdf#page=8) gives VC dimension at most $2m\log_2(8eDs)$, enlarging $s,D,m$ to at least one if necessary. This is polynomial in input length even for binary exponents. One can round up using the bit lengths of $D,s$ plus five in place of the logarithm. Reject a larger binary threshold and accept threshold zero. For the remaining threshold $k$ guess $k$ distinct points, quantify a universal bit string of length $k$, and guess one parameter realizing its membership pattern. The resulting formula has polynomial length.

**Proof of hardness.** For the displayed mixed sentence use sample points $(u,\lambda)$ with $u\in\mathbb R^p$ and $\lambda$ a coordinate vector among $e_0,\ldots,e_k$ in $\mathbb R^{k+1}$. Each fiber chooses one $x$ and a mask $(b_0,b_1,\ldots,b_k)$. Include precisely the points $(x,e_i)$ with $b_i=1$, provided the mask consists of bits and
$$
b_0=0\quad\text{or}\quad\phi(x,b,z)
$$
holds for the fiber parameter $z$. Invalid choices give the empty set. An $x$ witnessing the sentence permits every pattern on its $k+1$ points. Conversely, a shattered sample of size $k+1$ lies in one all-positive fiber, so its points have the same $x$ and exhaust the labels. Each pattern containing label zero forces exactly the specified $b$ and a valid $z$. The label zero ensures that even the all-zero original pattern needs a witness.

To implement the degree bound, include extra real parameters verifying the mask validity and the displayed disjunction. They can be checked by quadratic equations. Evaluate arithmetic circuits by gate equations, and for each tested value $f$ introduce bits for negative, zero and positive summing to one. For the zero bit $h$ impose $hf=0$. For the positive bit $a$ impose $a(fv^2-1)=0$ with a fresh real $v$, splitting products by gates, and similarly for the negative bit using $-f$. Boolean gates on the resulting bits use products and complements. Require the final output to be one. Thus satisfying values of the extra parameters exist exactly when the guard holds, independently of the point. Any failure of a gate makes the fiber empty. For the point impose $u=x$, $\lambda_i^2=\lambda_i$, $\sum_i\lambda_i=1$ and $\sum_i\lambda_i b_i=1$. Sum squares of all the quadratic residuals. This is a polynomial-size quartic equation. The construction preserves every required pattern and creates no spurious nonempty fiber. $\square$

The proof is related to the Boolean shattering reduction in [Schaefer, Deciding the Vapnik–Červonenkis Dimension is $\Sigma_3^p$-complete](https://www.sciencedirect.com/science/article/pii/S0022000098916026). The real parameter block and the uniform degree restriction are relevant here.
