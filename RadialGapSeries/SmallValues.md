# Radial small values of Hadamard gap series

Let $f(z)=\sum_{j\ge1}a_jz^{n_j}$ be analytic on the unit disc, with positive integer exponents satisfying $n_{j+1}\ge qn_j$ for a fixed $q>1$. Write

$$
F(t,y)=f(e^{it-y}),\qquad M(y)=\max_j |a_j|e^{-n_j y},\qquad y>0.
$$

**Theorem.** If $M(y)\to\infty$ as $y\downarrow0$, then for almost every $t$,

$$
\liminf_{y\downarrow0}\frac{|F(t,y)|}{M(y)}=0.
$$

This answers the question of D. Gnuschke and Ch. Pommerenke in Problem 5.67 of Hayman and Lingham. We use the two steps suggested in *Solved conjectures*, issue 3322. For finiteness we freeze each coefficient when the maximizing index first reaches or passes it. This reduces arbitrary radial growth to recurrence for partial sums. For exclusion of a positive finite lower limit we rescale at a doubling of the maximum term. Even if the limit is a single exponential, the next group of higher frequencies eventually causes cancellation.

Discard zero coefficients. Constants below may depend on $q$.

## Local moments

Use normalized length on an interval $I$ of length $l$ and write expectation as $\mathbb E_I$. Let $Y(t)=\sum b_j e^{i\nu_j t}$ have positive frequencies with consecutive ratios at least $q$, first frequency $\nu$, and $\sum |b_j|^2=v^2$. For $l\nu\ge1$,

$$
\mathbb E_I|Y|^4\le C_q v^4.
\tag{1}
$$

Majorize the interval indicator by a translated smooth bump on scale $l$. For the squared norm of $Y^2$ this gives a matrix indexed by ordered pairs with entries bounded by $C(1+l|\xi-\xi'|)^{-2}$ by two integrations by parts, where $\xi,\xi'$ are the corresponding frequency sums. Every window of length $\nu$ contains $O_q(1)$ sums counting multiplicity. In a window $[u,u+\nu]$ meeting the sums, $u\ge\nu$ and the larger summand lies between $u/2$ and $2u$. There are boundedly many choices for it and then for the other by separation. Thus the matrix of bounds has bounded row and column sums. Apply $2|ab|\le |a|^2+|b|^2$.

When $|b_j|\le B$, direct integration gives

$$
|\mathbb E_I Y|\le C_q B/(l\nu),\qquad
|\mathbb E_I Y^2|+\big|\mathbb E_I|Y|^2-v^2\big|\le C_q B^2/(l\nu).
\tag{2}
$$

A nonzero sum or difference has modulus at least $(1-1/q)$ times the larger frequency. With the larger at position $j$ there are at most $2j$ pairs and $\sum j q^{1-j}<\infty$. These estimates extend from finite sums by (1) on tails.

There are $D,C,c,\rho>0$ depending only on $q$ such that if $l\nu\ge D$ and $v>0$, for any fixed unit complex number $u$ the set

$$
\Re(\bar uY)\le -cv,\qquad |Y|\le Cv
\tag{3}
$$

has relative length at least $\rho$. For $X=\Re(\bar uY)/v$, (2) with $B=v$ gives second moment at least $1/3$ for large $D$, while (1) bounds its fourth moment. Interpolation gives $\mathbb E_I|X|$ bounded below. Increasing $D$ makes the mean of $X$ smaller in modulus than half this bound. Hence the negative part has mean bounded below. Discarding $|Y|>Cv$ loses arbitrarily little of that mean by (1), and discarding negative parts below $c$ loses at most $c$. The remaining bounded integrand gives the assertion.

## A recurrence estimate for arbitrary coefficients

Let $S_k(t)=\sum_{i\le k} b_i e^{in_i t}$ and $B_k=\max_{i\le k}|b_i|$, with $b_1\ne0$ and $B_k\to\infty$. We prove that $|S_k|/B_k$ cannot tend to infinity on a set of positive measure.

At index $k$ use the dyadic partition of $[0,2\pi)$ with cell length in $[1/n_k,2/n_k)$. These partitions are nested. On a cell $I$ with midpoint $t_I$ put $z=S_k(t_I)/B_k$, $R=|z|$. Throughout $I$ the normalized sum differs from $z$ by at most a constant $C_q$ since $\sum_{i\le k}n_i\le C_q n_k$.

Use the increasing concave scalar function $p(r)=\log\log(e+r)$ for $r\ge0$ and write $P(z)=p(|z|)$. We show that for $R$ sufficiently large one can choose $h>k$ such that the length-weighted mean of the new midpoint values of $P$ at index $h$ inside $I$ is at most $P(z)$.

Put $A=R/(\log R)^2$. Choose the first $h>k$ for which either $|b_h|>2B_k$ or $\sum_{k<i\le h}|b_i|^2\ge A^2 B_k^2$. This exists by unboundedness. In the first case let $Y$ be the sum of terms strictly between $k$ and $h$, divided by $B_k$. By (2), $\mathbb E_I |Y|\le A+O_q(1)$. The new midpoint modulus on the child containing $t$ is at most $(R+|Y(t)|)/2+O_q(1)$ by the variation bounds at both levels and $|b_h|\le B_h$. Its mean is below $R$, so concavity suffices.

Otherwise include term $h$ in $Y$, still dividing by $B_k$. Its squared coefficient norm $v^2$ lies in $[A^2,A^2+4]$. The new midpoint modulus is at most $|z+Y(t)|+C_q$. Regard $Y$ as a real two-vector. By (1) and (2),

$$
\mathbb E_I Y=O_q(1),\qquad
\mathbb E_I YY^{\mathsf T}=\tfrac12 v^2\operatorname{Id}+O_q(1),\qquad
\mathbb E_I|Y|^3=O_q(A^3).
$$

At radius $R$ the planar Laplacian is

$$
\Delta P=p''(R)+p'(R)/R
=\frac{e}{R(e+R)^2\log(e+R)}-\frac1{(e+R)^2\log^2(e+R)}
\le -\frac{c_0}{R^2\log^2 R}
$$

for large $R$ with absolute $c_0>0$. On radii between $R/2$ and $2R$, derivatives of orders $j=1,2,3$ are $O(1/(R^j\log R))$ by differentiation. Thus

$$
p(|z+Y|+C_q)\le P(z)+\nabla P(z)\cdot Y+
\tfrac12 Y^{\mathsf T}D^2P(z)Y+
O_q\left(\frac1{R\log R}+\frac{|Y|^3}{R^3\log R}\right).
$$

For $|Y|\le R/2$ use Taylor's formula and the derivative bound for the added constant. For larger $Y$, concavity gives the upper bound $p(R)+p'(R)(|Y|+C_q)$, and the cubic error absorbs the linear and quadratic terms. Taking expectations gives at most

$$
P(z)+\tfrac14 v^2\Delta P(z)
+O_q\left(\frac1{R\log R}+\frac1{\log^7 R}\right).
$$

The negative term has magnitude at least a constant times $(\log R)^{-6}$. This proves the mean inequality.

Start at any fixed index and freeze every cell once its midpoint ratio is below the large threshold. Iterate the other cells as above. The resulting nonnegative functions have bounded integrals by the mean inequality. By Fatou they cannot tend to infinity on a set of positive measure. At a point where the original ratios tend to infinity all sufficiently late midpoint ratios also tend to infinity and exceed the threshold. Starting late enough therefore gives an unfrozen path tending to infinity. The countable union over starting indices proves recurrence.

## Freezing at changes of the maximum term

For $i\ge2$ let $s_i$ be the height where the maximizing index first reaches or passes $i$ as $y$ decreases. More precisely, the maxima over $j<i$ and $j\ge i$ agree there. Their ratio is strictly monotone by separation of exponents, and they cross since $M(y)\to\infty$ at zero and the first term dominates at infinity. Only finitely many terms can maximize on any compact height interval by absolute convergence. Hence $s_i$ decrease weakly to zero and ties can give repeated heights. Put $s_1=s_2$ and $b_i=a_i e^{-n_i s_i}$.

Then $B_k\le M(s_k)$ and $B_k\to\infty$. At every change the new largest maximizing index $i$ has $|b_i|=M(s_i)$, and there are infinitely many changes approaching zero. Put $y_k=s_k+1/n_k$. At $s_k$ some maximizing index is less than $k$ for $k\ge2$, so $M(y_k)\ge e^{-1}M(s_k)$. We claim uniformly that

$$
|F(t,y_k)-S_k(t)|\le C_q M(s_k).
\tag{4}
$$

In passing from $s_k$ to $y_k$ the head changes by at most $M(s_k)\sum_{i\le k} n_i/n_k$, while the tail at $y_k$ costs at most $M(s_k)\sum_{j\ge1}e^{-q^j}$. For the difference of the head at $s_k$ from the frozen sum use the upper bound

$$
\int_{s_k}^{s_1}\sum_{i\le k,\ s_i\ge y}n_i |a_i|e^{-n_i y}\,dy.
$$

Except at ties, each index in this sum is at most the maximizing index $j(y)$. The integrand is bounded by $C_q n_{j(y)}M(y)=-C_q M'(y)$ by geometric summation. This proves (4). Recurrence now yields finite radial lower limit almost everywhere.

## Rescaling at a positive lower limit

Suppose the lower limit is finite and positive on a set of positive measure. Take an angle $t_0$ there which is a density point of every set containing it of the form

$$
E_{b,k}=\{t: |F(t,y)|\ge b M(y)\text{ for all }0<y<1/k\},
$$

with positive rational $b$ and positive integer $k$. This is possible by the density theorem and countability. Write $L$ for the lower limit at $t_0$. For every rational $0<b<L$ there is such a set containing $t_0$. Thus a fixed positive proportion of angles with ratio below a fixed $b<L$ in arbitrarily small intervals centered at $t_0$, at heights tending to zero, is impossible.

Choose heights $s\downarrow0$ along which $|F(t_0,s)|/M(s)\to L$. All limits below refer to this sequence or subsequences. Write $m=M(s)$ and choose $0<d<s$ with $M(s-d)=2m$. Let $N$ be an exponent attaining $m$ at $s$. Then $Nd\le\log 2$. Pass to a subsequence with $Nd\to\alpha$. Put

$$
\lambda_i=n_i d,\quad b_i=a_i e^{in_i t_0-n_i s}/m,\qquad
G_s(z)=\sum_i b_i e^{i\lambda_i z}.
$$

Here the $b_i$ are new coefficients, bounded by $\min(1,2e^{-\lambda_i})$. On $\Im z>-1$ the functions $G_s$ are locally uniformly bounded. Indeed $G_s(0)$ stays bounded, the variation of terms with $\lambda_i\le1$ is bounded on compact sets by a constant times $\sum_{\lambda_i\le1}\lambda_i=O_q(1)$, and the rest have summable exponential bounds by the gaps. Pass to a locally uniform limit $G$.

For every $z=x+iy$ in this half-plane,

$$
|G(z)|\ge L e^{-\alpha y}.
$$

In fact, for a fixed rational $b<L$ as above we can find $x_s\to x$ with $t_0+dx_s\in E_{b,k}$ by density. The height $s+dy$ is positive and tends to zero. Use the term of exponent $N$ to bound $M(s+dy)/m$ below by $e^{-Ndy}$, pass to the limit and let $b$ increase to $L$. Equality holds at zero. The minimum modulus principle applied to $G(z)e^{-i\alpha z}$ gives

$$
G(z)=G(0)e^{i\alpha z},\qquad |G(0)|=L.
\tag{5}
$$

For precision, on any compact frequency interval in $(0,\infty)$ the coefficients $b_i$ tend uniformly to zero except for the selected exponent $N$. If $\alpha>0$, the coefficient at $N$ tends to $G(0)$ and $L=1$. To see this consider the complex measures $\sum_i\lambda_i b_i\delta_{\lambda_i}$. Their total variations are uniformly bounded, with tails uniformly small both at zero and at infinity by the preceding bounds. Their Fourier transforms with positive sign are $G_s'/i$, so by (5) and uniqueness of Fourier transforms every weak subsequential limit is $\alpha G(0)\delta_\alpha$. Any subsequence of frequencies tending to a positive finite value is isolated from all its neighbors by a fixed gap there. Testing with a continuous bump about the limit thus gives the claimed coefficient convergence, since only $N$ can approach $\alpha>0$. Its coefficient has modulus one.

## When the limit is constant

Suppose $\alpha=0$. Choose $u\in(0,d)$ so that

$$
\sum_i |b_i|^2(e^{n_i u}-1)^2=\epsilon^2
$$

for a fixed small $0<\epsilon<1$. The norm is continuous and reaches at least one at $d$, by the term attaining $2m$ there. On $|x|\le1$ the normalized increment from height $s$ to $s-u$ at angle $t_0+dx$ is

$$
\sum_i b_i(e^{n_i u}-1)e^{i\lambda_i x}.
$$

For any fixed $K$ the terms with $\lambda_i\le K$ have total absolute sum tending to zero. Below a small $\eta<1$ their sum is $O_q(\eta)$ by geometric summation. Between $\eta$ and $K$ use the coefficient convergence just proved, with $Nd\to0$. Take $K>D$. The remaining frequencies have coefficient norm tending to $\epsilon$ and satisfy (3) on $[-1,1]$, with direction $G(0)/L$. The old value $G_s(x)$ tends uniformly to $G(0)$. On a proportion at least $\rho$ the new squared modulus after normalization by $m$ is therefore at most

$$
L^2-2Lc\epsilon+C^2\epsilon^2+o(1).
$$

Choose $\epsilon$ sufficiently small. Since $M(s-u)\ge m$, this contradicts density at $t_0$.

## When one frequency survives

Now $\alpha>0$ and $L=1$. Write $b_*$ for the coefficient at $N$. At height $s$ the terms with $n_i>N$ have total normalized absolute sum tending to zero, by convergence on compact frequency intervals and the exponential tail. Consequently the lower terms at $t_0$ sum to $o(1)$ in normalized units, by (5) at zero and $b_*\to G(0)$.

At height $s-u$, $0\le u<s$, divide by $m e^{Nu}$ and remove the phase $e^{ix}$ at angle $t_0+x/N$. The term at $N$ is then $b_*$. For each fixed $R$ the lower terms together are $o(1)$ uniformly for $|x|\le R$ and all these $u$. Indeed, before removing the phase their sum is

$$
e^{-Nu}\sum_{n_i<N} b_i e^{n_i u+i n_i x/N}.
$$

Replacing the inner exponentials by one gives $o(1)$. The replacement error is at most

$$
(Nu+R)e^{-(1-1/q)Nu}\sum_{n_i<N}|b_i|\,n_i/N=o(1).
$$

Here $n_i/N\le1/q$, the prefactor is bounded, and the sum tends to zero by splitting at $n_i/N=\eta$ and using geometric summation below and coefficient convergence above.

Choose $u\in(0,s)$ so that the higher terms after division have coefficient norm $\epsilon$, that is,

$$
\sum_{n_i>N}|b_i|^2 e^{2(n_i-N)u}=\epsilon^2 .
$$

This norm starts at $o(1)$ and becomes unbounded as $u\uparrow s$ for each fixed $s$, since $M(s-u)\to\infty$ while $m e^{Nu}$ stays bounded. The frequencies after phase removal are $n_i/N-1$ for $n_i>N$, still with ratios at least $q$ and first frequency at least $q-1$. Fix $R$ with $2R(q-1)\ge D$. Apply (3) on $[-R,R]$ in direction $b_*$. On a proportion at least $\rho$ the squared modulus after division is at most

$$
1-2c\epsilon+C^2\epsilon^2+o(1).
$$

For small fixed $\epsilon$ this is bounded strictly below one. Since $M(s-u)\ge m e^{Nu}$ and $N\to\infty$, this again contradicts density. Both possibilities have been excluded, completing the proof.

## Sources and status

* W. K. Hayman and E. F. Lingham, *Research Problems in Function Theory*, arXiv:1809.07200, Problem 5.67, including the earlier bounded-growth case.
* *Solved conjectures*, issue 3322, “Gnuschke–Pommerenke question on lower radial growth of Hadamard gap series”, for the suggested concavity and normal-limit strategy.

This is a written proof without formal verification or a claim of priority.
