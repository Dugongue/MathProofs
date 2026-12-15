# An effective series and a particle bound for the sharp Lieb–Oxford constant

We give an exact value in the form of a series of nonnegative rational numbers. Its terms involve only bounded integer computations. In particular the remainder bound does not depend on uncomputed constants or on the particle number. The finite sums are extremely expensive. The formula does not identify a crystal structure or give competitive numerical bounds.

For a random finite configuration with intensity $\rho$ in three dimensions put

$$
 m=\int\rho,\qquad J=\int\rho^{4/3},\qquad
 D=\frac12\iint\frac{\rho(x)\rho(y)}{|x-y|}\,dx\,dy,\qquad
 V=\mathbb E\sum_{i<j}|x_i-x_j|^{-1},\qquad G=D-V.
$$

We work with finite terms. The intensity is the expected counting measure, so for a symmetric law with $N$ particles it is $N$ times the one-particle marginal. Let $C$ denote the least constant in $G\le CJ$ simultaneously for all such fixed numbers $N\ge1$. This is the normalization of ProofAtlas 357, December 13 edition. Allowing a random particle number during the proof is important. We return to fixed particle number in Section 6.

**Theorem.** Define $A(e)$ by the finite rational rule in Section 1. For $e=2^{-p}$, $p\ge1$,

$$
 A(e)-2e\ \le\ C\ \le\ A(e)+5e. \tag{1}
$$

In particular set $b_0=0$ and

$$
 b_p=\max\{b_{p-1}, A(2^{-p})-2^{1-p}\}.
$$

The series is

$$
 \boxed{\displaystyle C=\sum_{p=1}^{\infty}(b_p-b_{p-1})},
 \qquad 0\le C-b_p\le 7\cdot 2^{-p}.
$$

For every $p$ we give a symmetric law with ratio $G/J\ge C-7\cdot 2^{-p}$ using $O(2^{6p})$ particles. In particular the best ratio $C_N$ with exactly $N$ particles satisfies $C-C_N=O(N^{-1/6})$. All precision statements concern absolute error.

The starting points are the indirect energy inequality of Lieb and Oxford, the localization of Coulomb systems by Graf and Schenker, and the localized particle laws used by Lewin, Lieb and Seiringer in [Statistical Mechanics of the Uniform Electron Gas](https://arxiv.org/abs/1705.10676). See also [Improved Lieb–Oxford bound on the indirect and exchange energies](https://arxiv.org/abs/2203.12473) and [Pálsson's ion-sphere bound](https://arxiv.org/abs/2612.12980). The proof below uses no numerical bound from those papers. We stop random plane cuts according to **expected mass**, and bound the sum of the errors at all scales by a maximal-function estimate.

## 1. The finite rational rule

Use the following parameters, with ceilings as indicated.

$$
\begin{aligned}
 K&=(20000/e)^3, & L&=1024K/e, & \eta&=(e/8)^2, &
 h&= e\eta/(16K),\\
 n&=\lceil 2L/h\rceil, & s&=n^3, & \ell&=L/n, &
 \tau&=(e/64)^2,\\
 T&=\lceil 8L/\tau+48K^{5/3}/e\rceil,& m_0&=(e/3)^3,\\
 H&=\left\lceil\frac{4(s+2)TKL}{he m_0^2}\right\rceil .
\end{aligned}
$$

Divide $[0,L]^3$ into $s$ equal cubes of side $\ell$ with centers $z_i$. A table has $H$ rows of $s$ nonnegative integers, each row summing to at most $T$. It specifies the uniform distribution of a random count vector $a$ by selecting a row. Write $v_i=\mathbb E a_i$ and require $0<\sum v_i\le K$. Define

$$
 c_{ij}=(|z_i-z_j|+2h)^{-1},\qquad
 J_*=\ell^{-1}\sum_i v_i^{4/3},
$$

$$
 D_*=\tfrac12\sum_{ij}c_{ij}v_i v_j,\qquad
 V_*=\tfrac12\sum_{ij}c_{ij}\mathbb E[a_i(a_j-\mathbf{1}_{i=j})],
 \qquad F=D_*-V_*.
$$

For a wholly rational rule, put $j_0=1/(LH^2)$. Round the $c_{ij}$ down in $D_*$ and up in $V_*$ to multiples of $e j_0/(4T^2)$. Denote the difference by $F^-$. Round each term $\ell^{-1}v_i^{4/3}$ up to a multiple of $e j_0/(12Ks)$ and add to give $J^+$. Integer comparisons after squaring or cubing suffice for all rounding, including equality. Discard tables with $J^+>2$. Set $A(e)$ to the largest of zero and all the remaining $F^-/J^+$. This is a bounded calculation on integers, with no optimization over real configurations. Equivalently count the tables meeting each candidate threshold by introducing variables for the entries and the intermediate bits of the arithmetic tests. Local gate constraints with unique outputs reduce these counts to finite sums over assignments.

Here are three elementary estimates used below. For any intensity, Young's convolution inequality and Hölder with exponents $4/3,4$ bound the part of $D$ at distances below $R$ by

$$
 \tfrac12(4\pi R)^{1/2}J^{3/2}\le 2\sqrt R\,J^{3/2}.
$$

Indeed the restricted kernel has squared $L^2$ norm $4\pi R$. The remaining part is at most $m^2/(2R)$. Taking $R=m^{4/3}/J$ for nonzero mass gives

$$
 D\le 3m^{2/3}J. \tag{2}
$$

The piecewise constant density with mass $v_i$ in cube $i$ has integral of its $4/3$ power equal to $J_*$. Since the distance from a point to its center is at most $h$, its energy dominates $D_*$. Thus $F\le 3KJ_*$. Also $J_*\ge(\sum v_i)^{4/3}/L\ge j_0$ by Hölder and the minimum nonzero mass $1/H$. The two roundings together give

$$
 0\le F-F^-\le e j_0/4,\qquad 0\le J^+-J_*\le e j_0/(12K).
$$

In particular a nonempty table with mass at most $K$ and $J_*\le1$ has

$$
 F\le (A(e)+e)J_* . \tag{3}
$$

Indeed it passes the denominator cutoff and $A(e)\le3K$. The zero table satisfies (3) too.

## 2. Cutting down to bounded expected mass

Suppose $G\le BJ$ holds for every random particle law with bounded support, bounded particle count and expected mass at most $K$, where $B\ge0$. We show that $G\le(B+e)J$ holds for every fixed particle number. First allow any bounded particle count and take the original support inside a ball of radius $R/2$ about the origin.

At scale $t$ take a Poisson number of planes with mean $16R/t$. Choose normals $\theta$ uniformly on the unit sphere and offsets uniformly in $[-4R,4R]$, independently. The expected absolute projection of any segment of length $r$ is $r/2$, so its endpoints remain in the same cell with probability $\exp(-r/t)$. The kernel

$$
 W_t(x,y)=\frac{1-\exp(-|x-y|/t)}{|x-y|}
 =\int_0^{1/t}\exp(-u|x-y|)\,du
$$

is positive semidefinite on finite signed measures in the ball, with diagonal $1/t$. Indeed each integrand is an average of same-cell indicators at scale $1/u$, whose quadratic forms are sums of squared cell masses. Use the constant kernel at $u=0$.

For any current region, apply this positivity to the counting measure restricted to the region minus its mean, then take expectations. The pair cost with kernel $W_t$ plus the expected diagonal contribution $m/(2t)$ dominates the direct energy with kernel $W_t$, where $m$ is the mass of this region. Thus

$$
 G_{\rm region}\le \mathbb E_{\rm cut}\sum_{\rm children}G_{\rm child} +m/(2t).
$$

For any given partition the region laws are restrictions of the original law. We sample all planes independently of the particles.

At stage $j=0,1,\ldots$ take a fresh set of planes with $t_j=R2^{-j}$, cutting only regions of mass greater than $K$. To bound the total cost, let

$$
 M(x)=\sup_{r>0}\frac{1}{|B(x,r)|}\int_{B(x,r)}\rho,\qquad
 d=d(x)=(K/(5M(x)))^{1/3}.
$$

These are finite and positive for $\rho\,dx$-almost every $x$ when the mass is nonzero. A region containing $x$ with mass greater than $K$ must reach beyond distance $d$ from $x$, so $d\le R$ when such a region is cut.

For $0<d\le R$, the probability that the cell at $x$ after one cut at scale $t$ reaches distance $d$ is at most $6\exp(-d/(128t))$. For each signed coordinate axis ask for a normal within Euclidean distance $1/4$ of the axis and offset in $(\theta\cdot x,\theta\cdot x+d/4)$. The cap fraction is $1/64$ and the offset fraction is $d/(32R)$, giving mean $d/(128t)$ per axis. These six planes suffice since every unit direction has dot product at least $1/\sqrt3-1/4>1/4$ with one of the normals.

Let $P_j(x)$ be the probability that $x$ belongs to a region cut at stage $j$. For $j\ge1$ the preceding cut alone gives the preceding tail bound at $t_{j-1}$. Thus for $d\le R$,

$$
 \sum_j P_j(x)/t_j\le 1/R+12\sum_{i\ge0}t_i^{-1}\exp(-d/(128t_i))\le 3073/d .
$$

For the last inequality integrate $\exp(-du/128)$ over disjoint intervals $[1/(2t_i),1/t_i]$. If $d>R$ the sum is zero.

For clarity, the centered maximal operator satisfies $\int M^{4/3}\le324J$. Its weak $L^1$ constant is at most $27$ by covering compact subsets of a level set by finitely many witnessing balls, then greedily choosing disjoint balls in decreasing radius and tripling them to cover. Discarding the part of $\rho$ at most $b/2$ gives

$$
 |\{M>b\}|\le (54/b)\int_{\rho>b/2}\rho .
$$

Integrating against $(4/3)b^{1/3}\,db$ gives the claimed bound since $216\cdot 2^{1/3}<324$. Hence $\int\rho M^{1/3}\le324^{1/4}J<5J$ for $J>0$. Summing the expected cutting costs gives at most

$$
 \frac{3073}{2}(5/K)^{1/3}\int\rho M^{1/3}\le 20000 K^{-1/3}J=eJ .
$$

After any finite number of stages apply the hypothesis to the stopped regions. Their $J$ values sum to at most $J$. The remaining gains are bounded above by the remaining direct energies. Their expected sum tends to zero by dominated convergence in the original direct integral, since the probability of still being in a heavy region tends to zero almost everywhere. This proves the assertion for bounded support. Restricting a fixed-particle law to increasing balls, allowing the count in each ball to vary, gives the general result by monotone convergence of $D,V,J$ separately.

## 3. One large cube and one fine grid

Consider a bounded-count law of bounded support with mean mass at most $K$. The empty law is trivial. Dilate all positions by the original $J$ so that $J$ becomes one, since $J,D,V$ all scale inversely with length. Use independent plane partitions from Section 2, now at a constant scale $t=K/e$. Enclose the support in a closed ball of diameter $R$. Cut only the regions of diameter greater than $L$, starting with the whole ball. For each point in a region being cut the probability of remaining in a region of diameter greater than $L$ is at most

$$
 q=6\exp(-L/(256t))=6\exp(-4)<1/2.
$$

Indeed such a cell reaches beyond distance $L/2$ from the point, so the six-cap estimate applies. After $j$ rounds the expected mass still needing cuts is at most $K q^j$. Summing the localization errors costs at most $K/(2t(1-q))\le e$. The expected direct energy of the unfinished regions after $j$ rounds is at most $q^j D$, by testing the first endpoint of each pair. Each stopped region $Q$ fits inside a cube of side $L$. Thus it suffices to prove

$$
 G_Q\le (A(e)+3e)J_Q \tag{4}
$$

for the restriction to each such region.

Write $m$ for its mean mass. We can assume $G_Q>0$ and $m\ge m_0$, since otherwise (2) gives the desired conclusion when $m<m_0$. In particular

$$
 1\ge J_Q\ge m^{4/3}/L\ge m_0^2/L,\qquad V_Q<D_Q\le3K^{2/3}J_Q .
$$

**Truncating high counts.** Replace every sample with count $b>T$ by the empty configuration. Let $I$ indicate the replaced event, let $\mu$ be the original counting measure in $Q$, and use $\rho_Q$ for its mean. Denote the lost mean measure by $\sigma=\mathbb E[I\mu]\le\rho_Q$, its mass by $u$, and the lost pair cost by $V_{\rm tail}$. Since the diameter is below $2L$,

$$
 V_{\rm tail}\ge Tu/(4L),\qquad \mathbb E I\le K/T .
$$

The direct energy loss is at most the full bilinear integral between $\rho_Q$ and $\sigma$ with kernel $1/r$. Split it into $\exp(-r/\tau)/r$ and $W_\tau$. The first part is at most $4\sqrt\tau\,J_Q^{3/2}\le eJ_Q/16$ by Young’s inequality, since the squared kernel norm is $2\pi\tau$.

For the second part use $W_\tau$ as a bilinear form. Its positivity on $\mu-2\rho_Q$ gives

$$
 W_\tau(\rho_Q,\mu)\le W_\tau(\rho_Q,\rho_Q)+\tfrac14 W_\tau(\mu,\mu).
$$

Multiply by $I$ and take expectations. The right side contributes at most

$$
 2(K/T)D_Q+\tfrac12 V_{\rm tail}+u/(4\tau)
 \le eJ_Q/8+V_{\rm tail},
$$

where the diagonal is absorbed by half the lost pair cost. Hence the loss in gain is at most $3eJ_Q/16$.

**Discretization.** Translate the containing cube to the cube in Section 1 and take the truncated random counts $a_i$ in the small cubes. Compute the starred quantities using this law. Denote the truncated direct and pair energies by $\widetilde D,\widetilde V$. Jensen and the pointwise cost bounds give $J_*\le J_Q$, $V_*\le\widetilde V$ and $D_*\le\widetilde D$. At distances $r\ge\eta$, the denominator of $c_{ij}$ is between $r$ and $r+4h$. Using the short-distance bound of Section 1 for the rest,

$$
 \widetilde D-D_*\le 2\sqrt\eta\,J_Q^{3/2}+(4h/\eta)D_Q\le e J_Q .
$$

Hence $G_Q\le F+(1+3/16)eJ_Q$.

## 4. Making the law rational

Whenever the mean vector decreases componentwise by total mass $u$, its discrete direct energy decreases by at most $Ku/h$, by expanding the difference of the two quadratic forms and using $c_{ij}\le 1/h$.

Each remaining count vector determines a point in dimension $s+1$ by adjoining its discrete pair cost. Preserve the average of these points by a mixture of at most $s+2$ of them. To see this, whenever more have positive weights, take an affine dependence and adjust weights along it until one vanishes, preserving nonnegativity, mass of the probability law and the average. This preserves both $D_*$ and $V_*$.

Round each weight down to a multiple of $1/H$, assigning the remainder to the empty vector. The mean decreases componentwise by total mass at most $(s+2)T/H$, so the cost in $F$ is at most

$$
 K(s+2)T/(hH)\le e m_0^2/(4L)\le eJ_Q/4.
$$

The resulting table still has $J_*\le J_Q$. Applying (3) gives (4), since the full loss including the fine grid and (3) is at most $5eJ_Q/2$. Summing (4) and adding the cost of the fixed-scale cuts gives $B=A(e)+4e$ in Section 2. This proves the upper bound in (1).

## 5. Realizing a table without a singularity penalty

Assume $A(e)>2e$ and pick a maximizing table. Then $F^->0$, $V_*\le D_*\le3KJ_*$ and $J_*\le2$. Sample a uniform row and place the indicated particles independently and uniformly in their respective small cubes. Then independently move each particle by a uniform vector on the sphere of radius $\eta$. Call this law $P'$. Its intensity is the convolution of the piecewise constant intensity with a probability measure, so $J'\le J_*$ by Jensen.

For two points originally at distance $r>0$, the average inverse distance after one displacement is

$$
 \tfrac12\int_{-1}^1(r^2+\eta^2-2r\eta u)^{-1/2}\,du
 =1/\max(r,\eta).
$$

After two independent displacements the average is still at most $1/\max(r,\eta)$, since averaging the first expression over the other displacement preserves the cap $1/\eta$ and averaging the bound by the inverse distance gives $1/\max(r,\eta)$ again. Equality with $1/r$ holds for $r\ge 2\eta$. As $c_{ij}^{-1}\le r+4h$, even for two particles in the same small cube, we get

$$
 V'\le(1+4h/\eta)V_*\le V_*+(3e/4)J_* .
$$

The direct energy before displacement is at least $D_*$. Its loss is bounded by the part below distance $2\eta$, hence by $2\sqrt{2\eta}\,J_*^{3/2}\le(e/2)J_*$. Consequently

$$
 G'\ge F^--(5e/4)J_*\ge(A(e)-5e/4)J_* .
$$

## 6. Fixed count and optimality

After sampling from $P'$ with realized count $b$, add $T-b$ independent uniform particles in a cube of side $U=32KT^2/(e j_0)$ at distance at least $U$ from the expanded cube. Permute all labels uniformly. The resulting law is symmetric with exactly $T$ particles. The new cube contributes at most $T^{4/3}/U\le T^2/U$ to $J$. Its internal pair cost is at most $3T^2/U$ by applying (2) to one uniform particle's density and counting pairs, and the cross pair cost is at most $T^2/U$. All additional direct terms are nonnegative.

Write $G_{\rm tot},J_{\rm tot}$ for the resulting functionals. Since $A(e)\le 3K$ and $J_*\ge j_0$, Section 5 gives

$$
 G_{\rm tot}-(A(e)-2e)J_{\rm tot}
 \ge (3e/4)J_*-(4+3K)T^2/U\ge0.
$$

If $A(e)\le2e$ one uniform particle suffices for (1). Equivalently one can take $T$ independent uniform particles in a common cube, whose gain is positive.

In particular the constructed laws with exactly $T$ particles give ratios within $7e$ of the optimal constant. As $e$ decreases we have $T=O(e^{-6})$. If $C_N$ denotes the best ratio at fixed particle number $N$, then $C_N$ is nondecreasing by adding any prescribed number of particles in a remote cube and taking its size and distance to infinity as above. Even for unbounded original support, the potential of a uniform unit mass in a cube of side $U$ is at most $(2\pi+1)/U$ everywhere by splitting at distance $U$, so the extra pair costs vanish. The added density tends to zero in $L^{4/3}$, giving convergence of $J$ by the triangle inequality. Choosing the largest $p$ with $T\le N$ gives

$$
 C-C_N=O(N^{-1/6}).
$$

Indeed $N<T(2^{-p-1})=O(2^{6p})$. Equation (1) proves the series formula and its error bound. For any smaller proposed constant increase $p$ until $b_p$ exceeds it, then use the construction at an index yielding that maximum. The finite algorithm specifies the value and sharpness up to any prescribed error, although its enumeration is impractical.

## Finite check

For a small test of the cost rule use three collinear centers of spacing one, $h=1$ and three rows each of sum two. The Universal Engine minimized $36 V_*$ for all 28 column totals summing to six. Both minima and optimizer counts agreed with independent enumeration of all $6^3$ tables. For instance the balanced totals $(2,2,2)$ give minimum 11 with six optimizers, one row for each pair of distinct centers. This tests the pair convention alone.
