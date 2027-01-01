# Identical real volumes, arbitrary enumerable lattice laws

We give a fixed-dimensional family of open, connected semialgebraic sets of finite volume with smooth semialgebraic boundary. A volume-preserving vertical translation identifies any two members and preserves every base coordinate. The volumes inside all centered cubes of radii at least one are identical. Yet the ordinary counts of integer points, divided by the side parameter, realize **every uniformly left computably enumerable discrete semimeasure** as a limiting law.

The projection of the integer points to just one coordinate is injective. No boundary contains any integer point. In every neighborhood of one lattice-empty member, for uniform displacement of the boundary graphs and smooth convergence on compact sets, every law still occurs.

## Statement and inputs

A semimeasure here is a sequence $q_j\ge0$ with $\sum_j q_j\le1$. Uniform left enumeration means that one algorithm gives increasing rational approximations to all its entries. Use the following results.

* [OpenAI, *Single-fold Diophantine representations*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Single-fold-Diophantine-representations-September-24-2026/paper.pdf), Theorem 1.1, supplies a polynomial over the nonnegative integers with exactly one witness tuple for each member of a computably enumerable relation and none otherwise.
* [OpenAI, *Universal computation and algorithmic randomness in Newtonian gravity*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf) (IV), Lemma 3.1, gives a prefix-free machine for each such semimeasure.

For one fixed dimension $d+1$ use coordinates $(x,t)$ where $x$ includes a coordinate $X$ and an output coordinate $j$. For integral $B\ge1$ write $N_j(B)$ for the unweighted count with label $j$ in $[-B,B]^{d+1}$ and $N(B)$ for the total. We prove

$$
\sum_{j\ge0}\left|\frac{N_j(B)}{B+1}-q_j\right|\longrightarrow0,\qquad
\frac{N(B)}{B+1}\longrightarrow\sum_j q_j .
$$

The normalization is linear because $X$ is injective with values in $[0,B]$. The ordinary density in the full ambient lattice is zero.

## First build a sparse arithmetic set

List uniformly all prefix-free machines by accepting enumerated graph entries only when the program is incomparable by prefix with every previously accepted program, including equality. This leaves every genuine prefix-free graph unchanged except for duplicates. Denote the index by $e$. For a halting binary program $p$ set

$$
s=2^{|p|},\qquad r=\sum_{i=0}^{|p|-1}p_i2^i
$$

with the first program bit least significant. The graph of $(e,s,r,j)$ for output $j$ is computably enumerable. Apply the single-fold theorem once to get $P(e,s,r,j,w)=0$ with witness tuple $w$. On the nonnegative base coordinates $x=(X,s,r,j,w,y)$ impose

$$
F_e(x)=P(e,s,r,j,w)^2+(X-r-s(y+1))^2=0 .
$$

The low bits of $X$ recover at most one program by prefix-freeness. Then the output, the witness and $y$ are unique. No choice of machine changes $d$.

For one program its allowed $X$ form the progression $r+s,r+2s,\ldots$. Once $s,r,j,w$ fit in the cube, the bound on $X$ also bounds $y$. The count divided by $B+1$ is at most $1/s$ and tends to $1/s$. For $B=2^n-1$ the count is exactly $2^n/s-1$ when the parameters fit, zero otherwise. Thus the dyadic normalized counts increase to their limits. For all radii the summable majorant $\sum_p1/s\le1$ proves convergence in the stated norm by first restricting to finitely many programs.

## Place the set in a moving tube

Let $\epsilon=1/(2d)$ and define on real base space

$$
R(x)=\frac1{8\prod_i(1+x_i^2)},\quad b(x)=\frac1{1+\|x\|^2},\quad
S_i(x)=\frac12\left(1+\frac{2x_i+1}{\sqrt{(2x_i+1)^2+\epsilon}}\right),
$$

$$
H_e(x)=1-\frac{2\prod_i S_i(x)}{1+F_e(x)^2},\qquad
C_{e,\delta}(x)=R(x)\left(1+\frac{\sqrt[3]{2}}4 b(x)+\delta H_e(x)\right).
$$

For rational $0\le\delta\le1/2$ use the open tube $|t-C_{e,\delta}(x)|<R(x)$. These functions are real analytic and semialgebraic, and $|H_e|<1$. The fiber is contained in $(-1,1)$, so the only possible integer height is zero. Its inclusion is equivalent to

$$
\frac{\sqrt[3]{2}}4 b(x)+\delta H_e(x)<0.
$$

Equality at an integer base is impossible. There $H_e$ belongs to a tower of quadratic extensions of the rationals, which cannot contain $\sqrt[3]{2}$ since its degree is three. This explains the small cubic offset.

At an integer $x_i\ge0$ one has $1-S_i\le\epsilon/4$ by $1-1/\sqrt{1+u}\le u/2$. At a negative integer $S_i\le\epsilon/4$. Consequently $H_e\le-3/4$ on the desired nonnegative solutions, while $H_e>0$ whenever a coordinate is negative or the integral value of $F_e$ is nonzero. At $\delta=1/2$ the test accepts precisely all desired lattice bases since $\sqrt[3]{2}/4<3/8$. At each smaller positive $\delta$ it omits at most finitely many of them because $b(x)\to0$. The same limits follow. The dyadic normalized count for any program still increases, since the omitted initial segment of its progression is fixed and possibly empty. At $\delta=0$ the tube is lattice-empty and independent of $e$.

All tubes are diffeomorphic to $\mathbb R^d\times(-1,1)$ by rescaling the fiber. Between tubes just translate vertically by the difference of centers. This map has Jacobian determinant one. Each vertical length is $2R(x)$, so all volumes equal $\pi^d/4$ by the one-dimensional arctangent integral. Every centered cube of radius at least one contains the full fibers over its base cube. The volume identity in fact holds on every measurable base restriction. As $\delta\downarrow0$ the center displacement is at most $\delta/8$ and, for fixed $e$, every derivative of the displacement tends to zero uniformly on each compact set.

## A common asymptotic error with six bodies

Use the universal machine of IV, Theorem 1.1, for the time-one single-coordinate Gaussian experiment with six equal masses in space. With its index and $\delta=1/2$, the tube realizes the entire unconditional word law. If $s_*$ is the survival probability, put

$$
L_n=s_*-\frac{N(2^n-1)}{2^n}.
$$

The counts are computable by finite integer tests and increase after normalization to the random real $s_*$. IV, Theorem 7.6, yields

$$
L_n\sim\Pr(T>1,\ D(1)>n)\sim\Pr(T>1,\ W(1)>n)
$$

where $D$ is diameter and $W$ maximum speed. The ratios tend to one. By IV, Lemma 7.5, the same holds for the position-window deficit $\Delta(n)$ in [The cost of reproducing two position readings](Rank.md). Thus the normalized lattice deficit also gives the order of all four approximation errors there.

For a different application take $q_j=4^{-j-1}$ on any computably enumerable set and zero elsewhere. The total limit has exactly that set's degree. Successive digits are recoverable because the tail after each term is at most one third of its weight. Every modulus for the dyadic count limit computes this number, and conversely the limit gives a modulus by comparison with the increasing approximants. Hence even the degree of convergence can range over every enumerable degree arbitrarily near the same empty tube.
