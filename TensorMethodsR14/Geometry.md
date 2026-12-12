# Exact switching in continuous time with five symmetric Markov generators

**Theorem.** For any computably enumerable $K\subseteq\mathbb N$, there exist five fixed rational symmetric rate matrices of dimension $m$ with every off-diagonal rate at least one, and a rational quadratic probability path $p(s)$ on $[0,1]$. Start at $p(1/(n+1))$. A control is a nonempty finite list of letters with arbitrary positive real dwell times. All trajectories have first probability at least $1/m$. Some control attains equality at its endpoint exactly when $n\in K$.

The stationary law is uniform and every switching sequence converges exponentially to it as total time tends to infinity. The question is exact finite-time attainment. The controller chooses a single rate matrix for the whole distribution at each step. It does not observe individual states. The time horizon and number of switches have no a priori bound.

The main issue in passing from [discrete positive definite letters](../TensorMethodsR13/Geometry.md) is to exclude spurious hits from arbitrary fractional durations. A continuous detector will force each successful run, after merging adjacent equal letters, to have every duration exactly $\log 2$.

## The program

Take the affine starting vector $x(n)$, two unimodular maps $U,V$ and coordinate selector $D$ from the [affine orbit construction](../TensorMethodsR8/Geometry.md). Use the five edges

$$0\xrightarrow{U}1,\quad 0\xrightarrow{V}2,\quad
1\xrightarrow{I}3,\quad 2\xrightarrow{I}3,\quad 3\xrightarrow{I}0.$$

Nonempty walks from zero to zero with $D$ annihilating the resulting data exist exactly for $n\in K$. We construct two independent systems for each edge, both with rational symmetric generators.

## A clock that detects an incorrect switch

In an orthonormal basis $f,e_0,e_1,e_2,e_3$ use markers $v_i=2f+e_i$. For edge $i\to j$ let $P$ be orthogonal projection onto the plane of $v_i,v_j$, $Q=I-P$, $w=2v_j-v_i$ and $M=2ww^\top/9$. All matrices are rational, and $\|w\|^2=9$. On a real matrix $Y$ and scalar $z$ use

$$Y'=MY+YM+zQ,\qquad z'=\operatorname{tr}(QY).$$

The generator is symmetric in ordinary matrix-entry coordinates together with the scalar, since the $Q$ couplings are adjoints. Start with $Y=v_0v_0^\top$, $z=0$. Positive semidefiniteness of $Y$ and nonnegativity of $z$ persist. Indeed, on each constant interval

$$Y(t)=e^{Mt}Y(0)e^{Mt}+\int_0^t z(u)e^{M(t-u)}Qe^{M(t-u)}\,du.$$

Iterating this integral equation and $z(t)=z(0)+\int_0^t\operatorname{tr}(QY(u))\,du$ from the uncoupled terms preserves positivity and converges by the usual factorial bound for linear Picard iteration. In particular $z$ is nondecreasing.

A zero final value of $z$ forces the coupling to vanish throughout. Then $Y=vv^\top$ and $v'=Mv$. On each interval $v$ belongs to the edge plane, since $z'=\|Qv\|^2=0$. Starting at the tail,

$$e^{Mt}v_i=v_i+\frac{e^{2t}-1}{3}(2v_j-v_i).$$

This ray returns to neither endpoint for $t>0$ except at $t=\log 2$, when it is $2v_j$. Starting instead at the head gives $v_j+2(e^{2t}-1)(2v_j-v_i)/3$, on neither endpoint ray or line for any $t>0$.

Distinct edges have distinct unordered endpoint pairs. Their planes intersect only on a common endpoint line or at zero, since the four markers are linearly independent. After merging repetitions, each genuine switch therefore occurs on an endpoint line. Requiring a final return to the line of $v_0$ imposes the same condition on the last interval. The formulas prove that precisely the legal returns with duration $\log 2$ per edge pass the test

$$z+\operatorname{tr}((I-v_0v_0^\top/5)Y)=0.$$

## Realizing data updates at the common time

Choose integral embeddings $W_i$ with $W_i^\top W_i=pI$ and $W_i^\top W_j=G^{-1}$ on edge $i\to j$ labeled $G$. As in the [Gram construction](../TensorMethodsR13/Geometry.md), set other off-diagonal blocks to zero or their required transposes, take $p$ sufficiently large and factor by rows supported on one or two coordinates. Also require $p>1$ and $pG^\top G-I$ positive definite on every edge.

For one edge put $X=W_i$, $Z=W_jG$, $H=Z^\top Z=pG^\top G$. The desired moments are $X^\top X=pI$, $X^\top Z=I$, $Z^\top Z=H$. Take $\lambda_0=2^{-b},\lambda_1=1,\lambda_2=2^b$. Solve

$$\sum C_r=pI,\qquad\sum\lambda_r C_r=I,\qquad\sum\lambda_r^2 C_r=H.$$

For $\{r,s,t\}=\{0,1,2\}$ the solution is

$$C_r=\frac{H-(\lambda_s+\lambda_t)I+\lambda_s\lambda_t pI}
{(\lambda_r-\lambda_s)(\lambda_r-\lambda_t)}.$$

All three are rational positive definite for sufficiently large integer $b$. The outer numerators are $H-I+(p-1)2^{\pm b}I$, both positive. The middle numerator is $H+pI-(2^b+2^{-b})I$, negative for large $b$, with negative denominator.

Factor $C_r=L_r^\top L_r$ over the rationals by rational symmetric elimination and expressing each positive pivot $a/c$ as $ac$ copies of $(1/c)^2$. Stack the $L_r$ vertically to give $\widetilde X$ and the $\lambda_r L_r$ to give $\widetilde Z$. The two concatenated column lists $(X,Z)$ and $(\widetilde X,\widetilde Z)$ have equal Gram matrices. Pad by zero rows to a common ambient size for all edges. There is a rational orthogonal $O$ sending the first list to the second. Match columns successively by reflections in the differences of unequal columns. Equal lengths ensure the match and equal inner products ensure earlier columns stay fixed.

Consequently the rational symmetric generator

$$A=O^\top\operatorname{diag}(-bI,0,bI)O$$

with extra zeros on padding satisfies $e^{(\log 2)A}W_i=W_jG$. To test data by a linear functional evolve $T'=AT+TA$ from $T=(W_0x(n))(W_0x(n))^\top$. This preserves positive semidefiniteness and has symmetric generator in entry coordinates. Add $\operatorname{tr}(E^\top E T)$ to the clock test, where $E=DW_0^\top/p$. It is always nonnegative and on legal returns equals the desired squared data residual.

## Embedding in a Markov process

Let $B_i$ denote the symmetric combined generators on $(Y,z,T)$. The nonnegative final test is linear. As in the [equilibrium embedding](../TensorMethodsR11/Geometry.md), clear its denominators, pad by coordinates of initial value zero and generator zero, add test coefficients one until the squared test norm is a perfect square, and use a rational orthogonal reflection to put the test first with a positive scale factor. Conjugate all generators accordingly, obtaining $L_i$.

In twice the resulting dimension, write $J=\mathbf1\mathbf1^\top/m$ and give $F$ columns $e_{2j-1}-e_{2j}$. Take

$$Q_i=F L_i F^\top/2-a(I-J).$$

These are rational symmetric with zero column sums. A common sufficiently large integer $a$ makes all off-diagonal entries at least one. On paired differences the action is $Q_iF=F(L_i-aI)$. Start at the uniform distribution plus a small positive rational multiple of $F$ applied to the transformed initial state divided by $(n+1)^2$. This is quadratic in $s=1/(n+1)$ and can be made strictly positive on the whole interval by coefficient bounds. The first probability minus $1/m$ is the combined test times a positive factor including $e^{-a t}$ for total time $t$.

Each generator is the sum of $m(J-I)$ and another symmetric Markov generator. On the zero-sum subspace the former is scalar $-mI$ and the latter is negative semidefinite. Thus the Euclidean distance to uniform is at most its initial value times $e^{-mt}$ for every switching sequence.

**Boundary.** Given a rational upper time bound, the same construction is decidable by finite enumeration of walks, because every successful merged interval takes exactly $\log 2$. Comparison of positive integer multiples of $\log 2$ with positive rationals terminates by irrationality. This does not settle [general time-bounded reachability for continuous-time Markov decision processes](https://doi.org/10.4230/LIPIcs.ICALP.2020.133). Prior work on [matrix exponential semigroups](https://people.mpi-sws.org/~joel/publications/matrix-exponential17abs.html) treats a different target. Priority is unverified.
