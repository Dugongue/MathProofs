# Which product tests detect extremal projective boxes?

Fix $d\ge2$ and a prime power $q$. In part $i$ take the points $X_i$ of a projective space over $\mathbb F_q$, with uniform measure. All dimensions tend to infinity. A relation $W\subseteq\prod_i X_i$ is required to contain no box spanning one part and attaining prescribed fixed positive ranks in every other part. Impose this prohibition in all orientations. The targets may depend on the orientation.

By [the projective spanning box theorem](../ProjectiveSpanningBoxes/README.md), the extremal limiting density is $\rho=1/q$ for equal dimensions, and the same upper bound holds in general. Here we study sequences of allowed relations with density tending to $\rho$. All expectations use independent uniform choices and we identify $W$ with its indicator.

**Theorem 1.** For every $i$ we have
$$
 \sup_{|f|,|g|\le1}\left|
 \mathbb E (W(x)-\rho) f(x_i)\,g(x_{-i})
 \right|\longrightarrow0 .
$$
Functions may be complex. The test $g$ can depend jointly on all the other parts.

In contrast, tests that share variables across the two sides can detect even an extremal sequence. Let $\mathcal A$ be a fixed family of subsets of $\{1,\ldots,d\}$ and put
$$
 D_{\mathcal A}(W)=\sup_{|f_A|\le1}
 \left|\mathbb E (W(x)-\rho)\prod_{A\in\mathcal A} f_A(x_A)\right|.
$$
Join two distinct indices by an edge if some $A\in\mathcal A$ contains both.

**Theorem 2.** Suppose all opposite targets are at least two, with $q$ arbitrary. The following are equivalent.

1. Every extremal sequence as above satisfies $D_{\mathcal A}(W)\to0$.
2. The graph of the tests has an isolated vertex.

When condition 2 fails, examples of equal dimensions have $\liminf D_{\mathcal A}(W)\ge 1/q$. In particular for three projective spaces, even targets two permit persistent discrepancy against products of functions on pairs. These examples distinguish the projective regime from the unrestricted matroid limit in [the general box theorem](../MatroidBoxThreshold/MatroidBoxes57.md) when comparing forms of stability.

## 1. A local concentration statement

Fix the spanning part $X$, write $Y_1,\ldots,Y_m$ for the other parts with $m=d-1$, and write $S_y\subseteq X$ for the neighborhood of a tuple of the other parts. Use $\mu$ for uniform probability on $X$.

**Lemma 3.** For every $\eta,\tau>0$, there are $\gamma>0$ and $N$ depending only on $q$, the fixed targets and $\eta,\tau$, with the following property for sufficiently large dimension of $X$. For any test set $R\subseteq X$ and either fixed sign, the tuples satisfying all three conditions
$$
 \begin{aligned}
 |\mu(S_y)-\rho|&\le\gamma,\\
 \pm(\mu(R\cap S_y)-\rho\mu(R))&\ge\eta,\\
 \mu(S_y\mathbin{\triangle} H)&\ge\tau
       \qquad\text{for every hyperplane }H
 \end{aligned}
$$
contain no product of independent sets of size $N$ in the opposite parts. Only the prohibition with $X$ as spanning part is needed.

*Proof.* We give the argument by contradiction along a sequence of growing grids with $\gamma\to0$ and dimensions of $X$ tending to infinity. Its nonexistence implies the claimed finite parameters by taking $\gamma=1/j$, $N=j$ and minimum dimension $j$ if the conclusion fails. Lift each neighborhood to vectors by including all representatives and zero, and lift $R$ by its nonzero representatives. This changes the displayed measures by $o(1)$ uniformly. Call the lifted neighborhoods $W(x,y)$, using vector arguments for $x$.

We use the ordered witness selection in [the proof of the spanning box theorem, Sections 2–6](../ProjectiveSpanningBoxes/README.md). We detail its application since we now assume density close to the threshold instead of strictly above it. Let $r_j$ be the opposite targets for this orientation. On every ordered grid of shape $(r_1,\ldots,r_m)$ choose a nonzero linear functional $v$ vanishing on the common vector neighborhood. On subgrids of sizes tending to infinity, product Ramsey selection gives both of the following.

- For each subset $S$ of the slots $(j,a)$, $1\le a\le r_j$, the mixed difference $\Delta_S v$ on two alternatives in those slots is identically zero or always nonzero, with all alternatives respecting their order.
- Every original grid of that shape has common vector neighborhood of measure at least a fixed $\beta>0$.

For the second assertion homogenize the measures to within $\rho^{\prod r_j}/4$. The average on independent draws is at least $(\rho-o(1))^{\prod r_j}$ by successive conditional duplication and Jensen, and repetitions have vanishing probability. These arguments use the first condition of the lemma on every tuple of the selected product.

Choose an inclusion-maximal $S$ having nonzero difference throughout, allowing the empty difference to mean $v$. Pass to a subsequence where $S$ is fixed. If $S$ is empty then $v$ is constant by single-entry changes. Its kernel $H$ witnesses every grid. For each $x$ outside $H$ the opposite relation has density $o(1)$, uniformly, since any positive density gives the fixed complete product by the duplication bound and removal of collisions. Thus the average of $\mu(S_y\setminus H)$ tends to zero. As $\mu(H)\to\rho$ and the individual densities tend uniformly to $\rho$, this contradicts the third condition.

If $S$ contains two slots of the same part, sample the slots independently in disjoint consecutive intervals, and let $\chi$ be a nontrivial additive character of $\mathbb F_q$. Multiplying the occupancy indicator of the full grid by $\chi(v(x))$ leaves it unchanged, so the expectation is at least $\beta$. But every occupancy factor misses a slot of $S$. Repeated Cauchy–Schwarz in these slots bounds the $2^{|S|}$-th power of that expectation by the mean of $\chi((\Delta_S v)(x))$. This is $o(1)$ by orthogonality on the vector space, since collisions have vanishing probability and the functional is nonzero otherwise.

We are left with one selected slot in each of $s\ge1$ distinct parts. On middle intervals of the subgrid labels write $z$ for the coordinates of those $s$ parts, $u$ for the remaining coordinates and $f_{x,u}(z)=W(x,z,u)$. Use independent pairs of labels in each $z$ coordinate to form the $2^s$ corners $z^\omega$. Set
$$
 B=\mathbb E_{x,u,z^0,z^1}\prod_{\omega\in\{0,1\}^s}f_{x,u}(z^\omega).
$$
The one-corner estimate of [Section 6 there](../ProjectiveSpanningBoxes/README.md) gives
$$
 B\le \rho\, B^{1-2^{-s}}+o(1).
$$
For clarity, its inputs are the nonzero mixed difference on distinct alternatives and vanishing of larger differences. The latter makes the difference independent of the undoubled slots, by changing them one at a time. Almost every occupied cube admits a common completion of its alternatives to the original shape by the ordered completion lemma. Thus the mixed difference annihilates $x$ on those cubes. Remove one occupancy factor and insert the indicator of this annihilation. In its character expansion each nontrivial term has vanishing expectation by repeated Cauchy–Schwarz in the removed corner's variables and orthogonality on $x$. The trivial term has coefficient $\rho$, and the remaining mixed box moment is at most $B^{1-2^{-s}}$ by Cauchy–Schwarz and concavity. This upper estimate uses no strict gap above $\rho$.

For the lower estimate let $a(x)=\mathbb E_{u,z} f_{x,u}(z)$. Then
$$
 B\ge\mathbb E_x a(x)^{2^s},\qquad
 \mathbb E_x a(x)=\rho+o(1)
$$
by conditional duplication and Jensen. The two estimates imply $\mathbb E_x(a(x)-\rho)^2\to0$, since the second moment to the power $1/2$ is bounded by the $2^s$-moment to the power $1/2^s$, and the latter is at most $\rho+o(1)$. Yet the fixed signed condition on every tuple of the middle intervals gives
$$
 \left|\mathbb E_x 1_R(x)(a(x)-\rho)\right|\ge\eta-o(1),
$$
a contradiction. This proves Lemma 3. $\square$

## 2. Isolated variables mix

For each orientation the proportion of tuples with $|\mu(S_y)-\rho|>\gamma$ tends to zero for every fixed $\gamma>0$ by the projective box bound at equality. Also the sets of tuples in Lemma 3 have vanishing proportion uniformly in $R$. Otherwise independent draws of $N$ labels per part give a full such grid with probability bounded below by a positive constant, by the product moment estimate. The probability of failure of independence in any part tends to zero, since a bounded-rank flat in a growing projective space has vanishing relative size.

Put $b_R(y)=\mu(R\cap S_y)-\rho\mu(R)$. When $X$ is the points of a vector space of dimension $k$ modulo scalars, hyperplanes have measure $h=(q^{k-1}-1)/(q^k-1)$ and distinct ones intersect in measure $h_2=(q^{k-2}-1)/(q^k-1)$. We have the two estimates
$$
 h_2\longrightarrow \rho^2,\qquad
 \sum_H|\mu(R\cap H)-h\mu(R)|^2\le1.
$$
For the second, the Gram matrix of $1_H-h$ has constant nonpositive off-diagonal $h_2-h^2$ and diagonal $h-h^2$, giving operator norm at most $h-h_2\le1$. Apply its analysis operator to $1_R$.

We first show $\sup_H\mathbb E_y |b_H(y)|\to0$. For every fixed $\eta>0$ and all large dimensions, a tuple with $b_H(y)\le-\eta$ must have $\mu(S_y\mathbin{\triangle} J)\ge\eta/3$ for every hyperplane $J$, since $h_2-\rho h\to0$. Lemma 3 and degree concentration therefore make the mean negative part vanish uniformly. The mean itself tends uniformly to zero since
$$
 |\mathbb E_y b_H(y)|\le\mathbb E_x|\mathbb E_y W(x,y)-\rho|=o(1).
$$
For this last equality choose any other spanning part, use convergence in mean absolute deviation of its neighborhood fractions on the remaining tuples, then average those fractions conditional on $x$. This is where the other orientations enter.

For arbitrary $R$ fix $\eta>0$ and choose $\tau<\min(\eta/4,\rho(1-\rho)/4)$. Apart from a vanishing proportion of tuples, $|b_R(y)|\ge\eta$ implies $\mu(S_y\mathbin{\triangle} J)<\tau$ for some hyperplane $J$, by Lemma 3. Any such $J$ has $|\mu(R\cap J)-h\mu(R)|>\eta/2$ once $k$ is large. There are at most $4/\eta^2$ possibilities by the Gram estimate. For each such $J$ closeness implies $b_J(y)\ge(1-\rho)h-\tau>\rho(1-\rho)/2$, so only a uniformly vanishing proportion of tuples are close. We have proved $\sup_R\mathbb E_y |b_R(y)|\to0$.

This bounds the claimed discrepancy when the first test is an indicator and the second is any bounded function. Expressing a bounded real function as the difference of integrals of indicators, then taking real and imaginary parts, proves Theorem 1. $\square$

## 3. Every test graph without isolated vertices admits structured examples

If some vertex is isolated, the product of the tests factors as a function of that vertex times a function of the others. Theorem 1 gives the required convergence.

Now suppose there are no isolated vertices. Choose an inclusion-minimal set of edges covering every vertex. Each edge has an endpoint of degree one in the chosen subgraph, since otherwise the edge could be deleted. Hence each component is a star, allowing single edges as stars. Choose a center for each component. This thinning to stars will make the constant terms in certain affine equations agree exactly.

Use equal vector dimensions $k$ and fix one nonzero representative $v_i(x_i)\in\mathbb F_q^k$ for each projective point. For the chosen edge set $E$ put
$$
 P(x)=\sum_{\{i,j\}\in E} v_i(x_i)\cdot v_j(x_j),\qquad
 W(x)=1_{\{P(x)=0\}},
$$
using the standard bilinear pairing. To see the spanning prohibition, suppose an occupied box reaches rank at least two on all parts except the proposed spanning part $i$.

- If $i$ is a leaf, fix all other coordinates except its center. Two distinct center points give two affine equations for $v_i(x_i)$ satisfied by the entire $i$-side of the box. Their normals are independent because they are representatives of distinct projective points. Some nonzero linear combination of the equations cancels their constant terms and still has nonzero normal. Thus this side lies in a hyperplane.
- If $i$ is a center, vary just one of its leaves over two distinct points, fixing all other coordinates except $i$. The sum of terms not involving $i$ stays fixed, since the varied leaf participates only in its edge to $i$. Subtracting the equations gives a homogeneous equation whose normal is the nonzero difference of the two leaf representatives. Again the side cannot span.

These arguments hold for any representative choices, in every characteristic.

For density, choose representatives with first nonzero coordinate one. For any nontrivial additive character $\chi$, the square matrix
$$
 M_{uv}=\chi(u\cdot v)
$$
on all $q^k$ vectors satisfies $MM^*=q^k I$ by orthogonality. Therefore the mean of $\chi(u\cdot v)$ for independent uniform representatives in any two representative sets has absolute value at most $q^{k/2}/((q^k-1)/(q-1))=o(1)$, by Cauchy–Schwarz. The same bound holds after multiplying rows and columns by phases. Fix all variables except the endpoints of any chosen edge. The other terms contribute only such phases and a constant, so $\mathbb E\chi(P)=o(1)$. Character expansion gives $\mathbb E W=\rho+o(1)$.

Assign each chosen edge to a test set $A\in\mathcal A$ containing its endpoints. Taking for $f_A$ the character of the sum of its assigned terms realizes $\prod_A f_A=\chi(P)$. Hence
$$
 \mathbb E (W-\rho)\prod_A f_A=\mathbb E W-\rho\,\mathbb E\chi(P)\longrightarrow \rho.
$$
This proves Theorem 2. $\square$

The proof provides an exact classification for the stated target range. At target one a single fixed opposite tuple may already have to give a homogeneous hyperplane, and the affine equations for the leaves do not by themselves enforce that stronger condition.
