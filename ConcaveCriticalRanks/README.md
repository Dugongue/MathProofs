## 2. Simultaneous discrete concavity

Fix any $I$ and denote the sum defining $d_b(I)$ by $W_b$. Let $X,Y$ act on binary-form duals by precomposition with multiplication by $x,y$. They commute, and
$$
X W_b+Y W_b=W_{b-1}\qquad(1\le b\le N).
$$
This follows by writing each form of degree $N-b+1$ as $x$ and $y$ times forms of one lower degree. For $1\le b<N$ the sequence
$$
W_{b+1}\longrightarrow W_b\oplus W_b\longrightarrow W_{b-1},
\qquad
u\longmapsto(Xu,Yu),\quad
(v,w)\longmapsto Yv-Xw
$$
has injective first arrow, surjective second arrow and zero composition. Injectivity uses that $xS_b+yS_b=S_{b+1}$. Consequently
$$
d_{b+1}(I)+d_{b-1}(I)\le2d_b(I).
$$
Furthermore $d_{b+1}(I)-d_b(I)\le1$. For a nonempty subset this follows from $d_0=1,d_1\le2$ and concavity. It is immediate for the empty set.

For any nonnegative combination of degrees in an interval of integers, keep its total mass and its first moment in the degree. Concentrate the mass at the two adjacent integers bracketing the mean, in proportions giving that mean. Piecewise linear interpolation of each $d_b(I)$ is concave, so this replacement weakly increases **every** weighted dimension. Integer masses stay integral because the number assigned to the higher degree is the first moment minus the lower degree times total mass. A zero combination needs no change.

## 3. An exact rounding step

For (2), take a feasible relaxed solution of mass $\gamma$ and increase its mass to $l=\lceil\gamma\rceil$ by adding the difference at any allowed degree. Balance the degrees as above. On the adjacent pair $b,b+1$ the weights are $l-\theta,\theta$. Round $\theta$ down to an integer and put the difference back at $b$. On any subset the loss is at most
$$
(\theta-\lfloor\theta\rfloor)(d_{b+1}(I)-d_b(I))<1 .
$$
The resulting right side is an integer and the required lower bound is an integer. All constraints therefore still hold. With only one active degree of integer mass there is nothing to round. This proves Theorem 1, and also
$$
\operatorname{irank}(M^{\oplus l})=lR_0+\lceil l\gamma\rceil
$$
for every positive integer $l$ in the one-orientation case.

For (1), round up the masses of the two separate degree lists and the number $c$. For each list increasing its mass is done by adding at an allowed degree, then balancing. When the upper-degree coefficient is rounded down as before the loss is less than one on each side. 
If the sum of the three rounded masses is at most $\lceil\gamma\rceil+1$, adding one further common unit certainly covers any joint loss, which is less than two. Otherwise all three masses have nonzero fractional parts whose sum is at most one. One of the two separate lists has fractional part at most one half. Increase that list at degree $D$ before balancing. On every nonempty subset of its side the gain is at least $(D-1)/2\ge1$, since $L_i(D)$ has dimension $D-1$ by nondegeneracy of the middle pairing. This offsets its whole loss of less than one. For an empty subset there is no loss. Thus the total loss in any joint inequality is now less than one, giving feasibility by integrality. This proves the claimed additive bound.

## 4. Polynomial optimization without expanding multiplicities

By Section 2 it suffices to enumerate pairs of adjacent degrees for each list in (1), allowing zero weights. For fixed pairs there are at most five variables, including $c$. The empty system is immediate and the nonempty case allows an objective bound $\sum_i m_i$ by taking only common units. The same reduction works for the relaxation.

We describe how to avoid writing an exponential constraint list. Maintain a collection of explicit inequalities, starting with nonnegativity and the objective bound. Optimize the current fixed-dimensional program exactly. For an integer optimum use Lenstra's [Integer Programming with a Fixed Number of Variables](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1983i/art.pdf). For a real optimum ordinary rational linear programming suffices.

At this candidate maximize violation of (1) by minimizing the sum of weighted dimensions minus the multiplicity function separately on each side. Each dimension function is submodular since it is the dimension of a sum of subspaces, and the multiplicity function is modular. The coefficients are nonnegative. Exact polynomial minimization follows from Iwata, Fleischer and Fujishige, [A Combinatorial, Strongly Polynomial-Time Algorithm for Minimizing Submodular Functions](https://arxiv.org/abs/math/0004089). Scale rational coefficients to integers when needed. Each value query uses only the displayed binary-form matrices and ordinary field rank.

If the optimum passes these tests, it solves the full program for the fixed pairs. Otherwise add a maximally violated inequality. Its four dimension coefficients are integers between zero and $N+1$, and its common coefficient is the fixed $D$. For the given dimension tuple a maximally violated inequality must have the largest possible right-hand demand $m(I)+m(J)$, since its left-hand capacity is unchanged for that tuple. Thus the same tuple can never require another cut. At most $(N+2)^4$ cuts are needed per choice of adjacent degrees. All explicit constraint coefficients have polynomial bit length, and the number of adjacent choices is polynomial. Taking the best over the choices proves Theorem 2.

## 5. Reading the parameters from promised matrices

When matrices themselves are supplied under the hypotheses, the input data above can also be extracted by polynomial linear algebra. Substitute $x=t,y=zt$ and expand multiplication by the truncated matrix as an ordinary block map over $k(z)$ on the $h$ coefficients. The leading column space is the coefficient at $t^{h-1}$ of the image vectors divisible by $t^{h-1}$. Its dimension is $\rho_i$, by diagonalization over the chain ring. Transposition gives the other space. The constant vectors in a rational subspace are found by taking linear equations for that subspace, clearing denominators and equating coefficients over $k$. This identifies the orientation and the constant summands.

In the remaining two coordinates a rational generator of the exceptional column line can be cleared of denominators and divided by its polynomial greatest common divisor. Homogenize to the larger of the two degrees. The resulting relatively prime pair is the required one up to a scalar, by the primitive homogeneous frame description. The functional is found by a linear solve. The rational eliminations use matrices of polynomial size and degree. Ratios of minors bound the degrees of reduced elimination entries polynomially, and univariate polynomial arithmetic suffices. This extraction uses the promised critical condition. No claim of a recognition test for unrestricted presentations is needed.
