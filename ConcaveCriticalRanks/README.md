# Exact ceilings and polynomial rank algorithms for critical mixtures

We study the inner rank of a direct sum over $R=k[x,y]/(x,y)^h$ using a list of matrix types and multiplicities given in binary. Here $k$ is any field and $h$ is counted in the size parameter. In the critical family defined below the input can represent an exponentially larger matrix.

**Theorem 1.** If all types have the same orientation, the inner rank of the sum equals the ceiling of its asymptotic inner rank per repetition. This holds for every multiplicity vector. Every optimum can be replaced by one using at most two consecutive polynomial degrees.

**Theorem 2.** In a mixture of both orientations the asymptotic inner ranks of the two parts add. The inner rank exceeds the ceiling of the asymptotic value by at most **one**, and this is sharp. Section 3 gives an exact criterion for the one-unit gap.

**Theorem 3.** For both orientations together, exact inner rank and asymptotic inner rank can be determined in polynomially many field operations and polynomial bit work on the auxiliary integers. Over explicitly represented finite fields the bit complexity is polynomial. The bound uses the binary lengths of the multiplicities. A five-variable integer program suffices for each of polynomially many choices of adjacent degrees.

## 1. Data and covering formulas

Write $D=h+2$, $N=2D-2$, and $S_b=k[x,y]_b$. A critical matrix has constant nonzero Smith orders with sum $D$ on all substitutions $x=\alpha t,y=\beta t$ modulo $t^h$ along projective directions over the algebraic closure. Its inner rank exceeds the number $\rho$ of these orders. By [critical Smith lifting](../CriticalSmithLifting/README.md), after transposition if necessary its leading row space is constant and its leading column space has $\rho-1$ constant basis columns and one homogeneous basis column of degree $D$. We require the matrix in this orientation to have $\rho+1$ rows. After removing the constant column directions, the exceptional column is $(P_i,Q_i)^{\mathsf T}$ with relatively prime forms of degree $D$ for type $i$.

The data for the algorithm can be given as directional ranks $\rho_i$, orientations and pairs $P_i,Q_i$, together with multiplicities $m_i$. Equivalently use nonzero functionals $\ell_i$ on $S_N$ vanishing on $P_i S_{D-2}+Q_i S_{D-2}$. Each is unique up to scaling. This includes the [three-by-three family](../HeterogeneousSmithRanks/README.md) from middle-pairing functionals.

For any subset $I$ of types set
$$
L_i(b)=\{\ell_i(f\,\cdot):f\in S_{N-b}\}\subset S_b^*,\qquad
d_b(I)=\dim\sum_{i\in I}L_i(b),\qquad m(I)=\sum_{i\in I}m_i.
$$
The middle pairing is nondegenerate. Indeed in the quotient by $(P_i,Q_i)$ no nonzero homogeneous class below top degree $N$ is killed by both variables. If such a class represented by $w$ of degree $j<N$ satisfies
$$
xw=P_i a+Q_i b,\qquad yw=P_i c+Q_i d,
$$
then $P_i(ya-xc)=Q_i(xd-yb)$. The parenthesized terms have degree $j+2-D<D$ and hence vanish by relative primality. Thus $a,b$ are divisible by $x$, proving $w\in(P_i,Q_i)$. Successive multiplication by variables therefore takes every nonzero class below the top degree to a nonzero top class. The top degree is one-dimensional by relative primality, and $\ell_i$ detects it. In particular $d_{D-1}(I)=D$ for nonempty $I$.

Let $A,B$ denote the lists of oriented types and transposed types respectively. By the [critical quotient mixture formula](../CriticalQuotientMixtures/README.md), rank is $R_0=\sum_i m_i\rho_i$ plus the minimum of
$$
c+\sum_{b=D}^N(p_b+q_b)
$$
over nonnegative integers satisfying
$$
m(I)+m(J)\le cD+\sum_{b=D}^N\big(p_b d_b(I)+q_b d_b(J)\big)
\qquad(I\subseteq A,\ J\subseteq B). \tag{1}
$$
The asymptotic excess $\gamma$ is the optimum with real variables. More explicitly if $M$ is the given direct sum, $R_0+\gamma=\lim_{l\to\infty}\operatorname{irank}(M^{\oplus l})/l$. For one orientation the same formula reduces to the minimum of $\sum_{b=D-1}^N n_b$ with
$$
m(I)\le\sum_b n_b d_b(I) \tag{2}
$$
for all subsets, using $D-1$ for the common term.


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



### Combining the orientations

Let $\gamma_A,\gamma_B$ be the separate relaxed one-orientation excesses. Then $\gamma=\gamma_A+\gamma_B$. In fact for fixed separate lists of weights in (1) the minimum real common cost $c$ is the sum of the two maximum deficits divided by $D$. Each maximum includes the empty set and is nonnegative. The two optimizations therefore separate.

By Theorem 1 the integral excess lies between $\lceil\gamma\rceil$ and $\lceil\gamma_A\rceil+\lceil\gamma_B\rceil$. If these differ, both fractional parts are positive and their sum is at most one. Put $a=\lfloor\gamma_A\rfloor$, $b=\lfloor\gamma_B\rfloor$. On side $A$ define
$$
F_A(j)=\min_{\sum n_d=j}
\max_{I\subseteq A}\left(m(I)-\sum_{d=D-1}^{N} n_d d_d(I)\right)
$$
using nonnegative integer weights. Define $F_B$ similarly. The smaller excess $a+b+1$ is attainable exactly when
$$
F_A(a)+F_B(b)\le D. \tag{3}
$$
Indeed if (3) holds, use the two separate lists and one common unit. Private units of degree $D-1$ may always be counted as common units in (1), which is at least as permissive. Conversely suppose excess $a+b+1$ is attained with $p,q$ separate units and $c$ common units. Since $q+c\ge b+1$ and $p+c\ge a+1$, we have $p\le a$, $q\le b$. Give $a-p$ of the common units entirely to side $A$ and $b-q$ entirely to side $B$. Each assigned unit reduces the maximum deficit of its side by exactly $D$, because on neither side can the final deficit be zero at that cost, and the degree-$D-1$ dimension is $D$ on every nonempty subset. The sum of deficits is now at most $D$, proving (3).


For sharpness use $h=5$, $D=7$ over the rationals. Choose four distinct rational parameters $u$ other than $1,-1$, and take
$$
P_u=x^{D-1}(x+uy),\qquad Q_u=y^{D-1}(y+ux).
$$
They are relatively prime within each pair. The middle-pairing argument of Section 1 and the [three-by-three construction](../HeterogeneousSmithRanks/README.md) realize the four types. In degree $D$ the space $L_u(D)$ is the annihilator of the span of $P_u,Q_u$, since multiplication by forms of degree $D-2$ detects every nonzero quotient class of degree $D$. Each has dimension six, and any two sum to the full eight-dimensional space since their annihilators are disjoint. Use one copy of each type on each side. Each side has relaxed excess at most one half by putting weight one half at degree $D$, so the combined relaxed excess has ceiling one. Yet a single private unit cannot serve both orientations and a single common unit has capacity seven below the total demand eight. The integral excess is two. This proves Theorem 2.

## 4. Polynomial optimization without expanding multiplicities

By Section 2 it suffices to enumerate pairs of adjacent degrees for each list in (1), allowing zero weights. For fixed pairs there are at most five variables, including $c$. The empty system is immediate and the nonempty case allows an objective bound $\sum_i m_i$ by taking only common units. The same reduction works for the relaxation.

We describe how to avoid writing an exponential constraint list. Maintain a collection of explicit inequalities, starting with nonnegativity and the objective bound. Optimize the current fixed-dimensional program exactly. For an integer optimum use Lenstra's [Integer Programming with a Fixed Number of Variables](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1983i/art.pdf). For a real optimum ordinary rational linear programming suffices.

At this candidate maximize violation of (1) by minimizing the sum of weighted dimensions minus the multiplicity function separately on each side. Each dimension function is submodular since it is the dimension of a sum of subspaces, and the multiplicity function is modular. The coefficients are nonnegative. Exact polynomial minimization follows from Iwata, Fleischer and Fujishige, [A Combinatorial, Strongly Polynomial-Time Algorithm for Minimizing Submodular Functions](https://arxiv.org/abs/math/0004089). Scale rational coefficients to integers when needed. Each value query uses only the displayed binary-form matrices and ordinary field rank.

If the optimum passes these tests, it solves the full program for the fixed pairs. Otherwise add a maximally violated inequality. Its four dimension coefficients are integers between zero and $N+1$, and its common coefficient is the fixed $D$. For the given dimension tuple a maximally violated inequality must have the largest possible right-hand demand $m(I)+m(J)$, since its left-hand capacity is unchanged for that tuple. Thus the same tuple can never require another cut. At most $(N+2)^4$ cuts are needed per choice of adjacent degrees. All explicit constraint coefficients have polynomial bit length, and the number of adjacent choices is polynomial. Taking the best over the choices proves Theorem 2.

## 5. Reading the parameters from promised matrices

When matrices themselves are supplied under the hypotheses, the input data above can also be extracted by polynomial linear algebra. Substitute $x=t,y=zt$ and expand multiplication by the truncated matrix as an ordinary block map over $k(z)$ on the $h$ coefficients. The leading column space is the coefficient at $t^{h-1}$ of the image vectors divisible by $t^{h-1}$. Its dimension is $\rho_i$, by diagonalization over the chain ring. Transposition gives the other space. The constant vectors in a rational subspace are found by taking linear equations for that subspace, clearing denominators and equating coefficients over $k$. This identifies the orientation and the constant summands.

In the remaining two coordinates a rational generator of the exceptional column line can be cleared of denominators and divided by its polynomial greatest common divisor. Homogenize to the larger of the two degrees. The resulting relatively prime pair is the required one up to a scalar, by the primitive homogeneous frame description. The functional is found by a linear solve. The rational eliminations use matrices of polynomial size and degree. Ratios of minors bound the degrees of reduced elimination entries polynomially, and univariate polynomial arithmetic suffices. This extraction uses the promised critical condition. No claim of a recognition test for unrestricted presentations is needed.
