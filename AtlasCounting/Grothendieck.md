# The real Grothendieck constant by counting circuits

Let $K$ denote the least constant such that

$$
 \left|\sum a_{ij}\langle u_i,v_j\rangle\right|
 \le K\max_{s_i,t_j=\pm1}\left|\sum a_{ij}s_it_j\right|
$$

for every finite real matrix and all real unit vectors. We give an absolutely convergent series for $K$ using pairings of half-edges. Its terms require only finite sums, products, quotients and positive real roots. They involve no optimization over matrices, cuts, functions or linear programs.

The key reduction is a uniform bandwidth bound. For error of order $1/d$, one needs only $O(d\log d)$ scalar coefficients of a rotation invariant operator in dimension $d$. A power mean over polynomial tests for that operator can be evaluated entirely by counting circuits. The resulting deterministic bit bound for absolute error $\epsilon$ is

$$
 \exp\!\left(\exp\!\left(O(\epsilon^{-1}\log\log(1/\epsilon))\right)\right).
$$

**Scope and background.** This gives an exact series for the value in [ProofAtlas 223](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). It gives neither a simple closed form nor competitive numerical bounds. Computability was already known from [Raghavendra and Steurer](https://www.dsteurer.org/paper/grothendieck.pdf). The duality idea is closely related to the Gaussian projection games in [Heilman, Jones and Malavolta, Theorem 2.2](https://arxiv.org/abs/2610.10477). Here the projection spaces are spherical, the degree cutoff has a uniform error certificate, and pairings replace numerical integration. No priority or external acceptance is claimed.

## 1. Formula

Take $d=2^k$, $k\ge 6$, and $M=kd$. Define

$$
 H_j(t)=[z^j]\frac{1-z^2}{(1-2tz+z^2)^{d/2}},\qquad
 H=\sum_{1\le j\le M,\ j\ {\rm odd}} H_j,\qquad N=H(1).
$$

Use every list $q$ indexed by odd $j$ between $1$ and $M$ with $q_1=1$ and remaining entries in $\{-d,-d+1,\ldots,d\}/d$. Let $J$ count the lists. Write $B_q=\sum_j q_jH_j$. For $m=2Nd^2+1$ put

$$
 P(t)=2^{1-m}\sum_{i>m/2}^{m}\binom mi(1+t)^i(1-t)^{m-i}-1.
$$

Use the even exponent

$$
 L=2d\left(N\lceil\log_2(1+4dm)\rceil+\lceil\log_2 J\rceil+1\right).
$$

Compute a rational number $T_q$ as follows.

1. Draw $L$ separate pairs of vertices $(s_i,t_i)$. Put a factor $B_q(s_i\cdot t_i)$ on each pair. At each vertex $v$ independently choose a monomial $p_a t^a$ of $P$. Multiply by $p_a$ and place $a$ labeled ends there.
2. Pair all ends on the $s$ side in every possible way, and independently all ends on the $t$ side. For each side with $2b$ ends divide by $N^b D_N(b)$, where $D_n(b)=\prod_{h=0}^{b-1}(n+2h)$. Each pair at vertices $v,w$ contributes $H(v\cdot w)$, with $v\cdot v=1$.
3. Expand all factors in dot products. Replace each power $(v\cdot w)^a$ by $a$ distinguishable edges. At each vertex pair the incident half-edges in every way. An odd degree gives zero. At degree $2b$ divide by $D_d(b)$. Each closed circuit traced by alternating the edges and the local pairings gives a factor $d$. Sum all contributions with their polynomial coefficients over all choices.

Define $A_d=(\sum_q 1/T_q)^{1/L}$.

**Theorem.** Every $T_q$ is positive and

$$
 \boxed{K=A_{64}+\sum_{k=6}^{\infty}(A_{2^{k+1}}-A_{2^k})},
 \qquad |K-A_d|\le 48/d .
$$

The tail estimate needs no information about unknown extremizers.

## 2. A short list of spherical multipliers suffices

All sphere measures are uniform probabilities. Put $I=1/K$. We use $1/2\le I\le1$. Indeed expand $\sin(\pi t/4)$ into odd powers. The sum of absolute coefficients is $\sinh(\pi/4)<1$. Weight tensor powers on both sides by square roots of these absolute coefficients and put the coefficient signs on one side. Pad to unit length in mutually orthogonal extra coordinates. The new cross inner products are $\sin(\pi t/4)$. A common random hyperplane gives expected sign product $2\arcsin(\sin(\pi t/4))/\pi=t/2$ by the planar angle formula, proving $K\le2$. Only the finite span of the resulting vectors matters. The scalar case gives $K\ge1$.

For a given matrix let $S$ be its sign optimum and $V$ its unrestricted vector optimum. The latter is attained by compactness in dimension bounded by the number of vectors. The optimum $V_d$ in dimension $d$ satisfies

$$
 V_d\ge(1-2/d)V.
$$

Indeed let $G$ be a matrix of independent standard Gaussians with $d$ rows. For each unit input $u$ write $Z_u=Gu$, $F_u=Z_u/\|Z_u\|$, and $R_u=F_u-c Z_u$, with $c=\mathbb E\|Z_u\|/d$. Then $R_u$ is orthogonal in vector $L^2$ to every $Z_v$ by conditional expectation. Its squared norm is $1-w$, where $w=dc^2\ge1-1/d$. In fact radial integration gives $\mathbb E\|Z_u\|=(d-1)\mathbb E(1/\|Z_u\|)$, so Cauchy–Schwarz gives the bound. The linear terms in the rounded score contribute $wV$ in expectation. The residuals, themselves Hilbert vectors, contribute at least $-(1-w)V$.

On $S^{d-1}$ let $\Pi_j$ be orthogonal projection onto degree $j$ spherical harmonics. Its kernel is $H_j(s\cdot t)$ by the zonal harmonic expansion of the Poisson kernel, see [Axler, Bourdon and Ramey, Chapter 5, Theorem 5.33](https://www.axler.net/HFT.pdf). Thus $H_j(1)$ is the dimension and $H_j(s\cdot t)/H_j(1)$ is a Gram kernel of unit vectors. For $Q=\sum q_j\Pi_j$ let

$$
 v(q)=\sup_{|f|,|g|\le1} |\langle f,Qg\rangle|
$$

over real measurable functions. We prove

$$
 I\le\min_q v(q)\le I+6/d. \tag{1}
$$

Apply Grothendieck's inequality to the kernel $B_q(s\cdot t)$ with vector inputs $s,t$. The vector score is one since $Q$ fixes the coordinates. For the finite reduction, integrate the kernel on pairs of cells of a finite partition and use a unit representative for each cell. Sign scores are at most $v(q)$. As the mesh tends to zero the vector score converges by boundedness.

For the upper bound take any nonzero matrix and maximizing $d$-dimensional vectors $u_i,v_j$ with positive score $V_d$. Rotate the whole configuration by one Haar orthogonal transformation $U$. The bilinear form

$$
 (f,g)\longmapsto V_d^{-1}\sum a_{ij}\mathbb E[f(Uu_i)g(Uv_j)]
$$

has absolute value at most $S/V_d$ on functions bounded by one. Its degree $\ell$ multipliers for all $\ell\ge0$ are

$$
 b_\ell=\frac{\sum a_{ij}H_\ell(u_i\cdot v_j)}{V_d H_\ell(1)}.
$$

Indeed averaging over rotations fixing a point projects the degree $\ell$ space onto its zonal line. Evaluation at a point of inner product $t$ with that pole therefore multiplies evaluation at the pole by $H_\ell(t)/H_\ell(1)$. Condition first on $Uu_i$ and then use orthogonality. The formula extends by density since each expectation is bounded by the product of the two $L^2$ norms. We have $b_1=1$ and $|b_\ell|\le V/V_d$ by the Gram property.

Project one input onto its odd part and smooth it by the spherical Poisson kernel of radius $r=1-1/d$. Both operations preserve the unit ball in supremum norm, by positivity and mass one for the latter. Dividing the resulting form by $r$ gives odd multipliers $r^{\ell-1}b_\ell$. Truncation after degree $M$ costs at most $r^M/(1-2/d)\le 1/d$ by the $L^2$ operator norm and $r^M\le e^{-k}$ with $k\ge6$. For $\ell\ge3$ the remaining coefficients have magnitude at most $r^2/(1-2/d)=1+1/(d(d-2))$. Clipping and rounding to the grid costs at most $1/d$ in the same norm. Thus the minimum is at most

$$
 \frac{S/V}{(1-2/d)(1-1/d)}+2/d.
$$

Take $S/V$ down to $I$ and use $((1-2/d)(1-1/d))^{-1}\le1+4/d$ to get (1).

## 3. From bounded functions to polynomial moments

Choose a real orthonormal basis for the retained harmonics and let $Y(s)$ be its vector of values. We have $Y(s)\cdot Y(t)=H(s\cdot t)$ and $\|Y(s)\|=\sqrt N$. For a unit vector $x$ in $\mathbb R^N$ use the test

$$
 f_x(s)=P(x\cdot Y(s)/\sqrt N),\qquad F(x,y)=\langle f_x,Q f_y\rangle .
$$

The polynomial $P(t)$ is the expected majority sign of $m$ independent signs of mean $t$. Hence it is odd, bounded by one on $[-1,1]$ and $m$-Lipschitz there by coupling the signs with shared uniform random variables. Also

$$
 |t|-tP(t)\le 1/\sqrt m .
$$

Indeed if $W$ is the empirical mean, $\mathbb E|W|\ge |t|$ and $\mathbb E[(W-t)\operatorname{sign}W]\le 1/\sqrt m$ by variance.

For fixed $|g|\le1$, write $Qg=a\cdot Y$ with $\|a\|\le1$. Taking $x=a/\|a\|$ when $a\ne0$ loses at most $\sqrt{N/m}\le1/d$ against the best bounded response, by the last inequality. If $a=0$ any $x$ works. Applying this first on one side and then on the other, using self-adjointness, shows

$$
 v(q)-2/d\le\max F\le v(q)\le1.
$$

Now let $x,y$ be independent uniform points of $S^{N-1}$. Each variable has Lipschitz constant at most $m$ for $F$, by the test definition and the operator norm. Within distance $\delta=1/(2dm)$ of each maximizing argument the loss is at most $1/d$ in total. A cap of this radius has probability at least $(1+2/\delta)^{-N}$. Indeed a maximal separated set covers, and disjoint ambient balls of radius $\delta/2$ bound its size by the reciprocal. Hence

$$
 v(q)-4/d \le (\mathbb E F(x,y)^L)^{1/L}\le v(q).
$$

The two cap probabilities after taking the root cost a factor at most $e^{1/d}$ by the choice of $L$, and $e^{-1/d}\ge1-1/d$.

To identify this moment, the integral of a product of $2b$ linear forms on $S^{n-1}$ is the sum over pairings of products of the paired coefficient inner products, divided by $D_n(b)$. For odd products it is zero. This follows by expanding the Gaussian moment generating function $\exp(\|z\|^2/2)$ and dividing out the independent radial moment. Expand the $L$ factors of $F$ with separate integration vertices. Applying this rule to $x,y$ gives exactly Step 2. Applying it to the vertices identifies coordinate indices along circuits, each with $d$ free choices. Thus $T_q=\mathbb E F^L$.

Every root is positive by $I\ge1/2$. The reciprocal of $A_d$ lies between the smallest root times $J^{-1/L}$ and the smallest root. Since $J^{-1/L}\ge1-1/d$,

$$
 I-5/d\le 1/A_d\le I+6/d.
$$

Both reciprocals $I,1/A_d$ are at least $1/4$, and $I$ is at least $1/2$. This proves the error bound. Consecutive differences are absolutely summable by the geometric estimate. Telescoping proves the series identity.

## 4. Cost and small tests

The dimension $N$ is at most $\binom{M+d}{d}$ by counting monomials. Thus $N,m,L$ are all bounded by $\exp(O(d\log\log d))$. A term uses $O(LmM)$ half-edges up to an absolute factor. Writing $R=LmM$, the pairing and expansion count per list is at most $\exp(O(R\log R))$. The coefficients of $H_j$ are integral by the generating function. They have polynomial bit length in $d,M$, and the other polynomial coefficients have polynomial bit length in $R$. The product

$$
 d^L 2^{2mL} N^{Lm} D_N(Lm)^2 D_d(R)^{2L}
$$

is a common multiple of the term denominators. Indeed the $L$ original factors and at most $Lm$ further factors give at most $(L+Lm)M\le2R$ edges, so no vertex requires more than $R$ pairs. Each term can therefore be accumulated with polynomially many bits in $R$. The final sum of reciprocals uses at most $J$ times that bit length up to polynomial factors, with $\log J=O(d\log^2 d)$. Bisection using integer powers computes the root to error $\epsilon/2$ in polynomial time in these bit lengths, $L$ and $\log(1/\epsilon)$. Taking the first allowed $d\ge96/\epsilon$ proves the stated cost.

Two diagnostics for the circuit rule use uniform independent spherical vertices. For two vertices with $2b$ edges the integral is $(2b-1)!!/D_d(b)$ by fixing one point. For a four-cycle where each edge has multiplicity one or three, the integral is the trace of the product of the four kernel operators. The kernel $t$ has only the degree-one eigenvalue $1/d$. The kernel $t^3$ has degree-one eigenvalue $3/(d(d+2))$ and degree-three eigenvalue $6/(d(d+2)(d+4))$, by expanding $H_1,H_3$. Their multiplicities are $d$ and $\binom{d+2}3-d$, respectively. Thus for the tripled four-cycle in dimension three the answer is $3/5^4+7(2/35)^4$. The pairing rule can be tested by assigning an index to each edge and requiring equality at each paired incidence. These small examples test the integration step only.
