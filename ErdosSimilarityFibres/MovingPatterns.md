# Avoidance along moving patterns, uniformly over prescribed rates of motion

The same large compact set can exclude every translation of a moving sequence for almost every value of its parameter. Neither a fixed shape nor a common dilation is needed. We prove a gauge version uniform in the choice of the moving functions and their additive offsets. The exceptional parameter set itself can depend on those functions.

For background on periodic tests and almost-everywhere dilation results see [Kolountzakis](https://doi.org/10.1112/S0024609397003056) and [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734). Here we compare lengths in parameter space and localize the rate of motion pointwise. The application to coefficient curves includes parameters where every lower-order coefficient has zero derivative.

## The moving-sequence theorem

Prescribe any two positive sequences $\ell_i\le h_i$ with $h_i\to0$. There is a Hausdorff gauge $g$ with $g(r)/r\to\infty$ as $r\downarrow0$ such that for every $\varepsilon>0$ there is a compact $E\subseteq[0,1]$ of Lebesgue measure greater than $1-\varepsilon$ with the following property.

On any open interval $J$, let $f_i:J\to\mathbb R$ be continuously differentiable, with first derivatives uniformly Hölder continuous on compact subintervals for some common positive exponent. Ignore finitely many indices in imposing this regularity. Then the set of $s\in J$ satisfying both conditions below has zero Hausdorff $g$-measure.

* Eventually $\ell_i\le |f_i'(s)|\le h_i$.
* For some real $x$ and some integer $N$, one has $x+f_i(s)\in E$ for every $i\ge N$.

In particular the set is Lebesgue null. One can use any countable collection of pairs of envelopes, by taking the minimum lower and maximum upper over an increasing initial segment growing slowly enough that the upper envelope still tends to zero. Indeed for each $m$ choose a threshold past which the first $m$ upper envelopes are below $1/m$ and increase the initial segment at these thresholds.

No estimate on $f_i(s)$ itself is required. For example, for any prescribed positive $v_i\to0$ and **every** sequence of real numbers $b_i$ chosen after $E$, the functions $f_i(s)=b_i+s v_i$ are covered by taking $\ell_i=h_i=v_i$.

## A single periodic test

Use a small number $0<p<1/10$ and a frequency $q>0$. Delete from $[0,1]$ the relatively open set
$$
 H=\{y: \|qy\|_{\mathbb R/\mathbb Z}<p\}.
$$
Its measure is at most $2p+2/q$. If a translate of a finite list of $f_i(s)$ survives, the circle points $q f_i(s)\bmod1$ miss a common open arc of length $2p$. There are at most $4/p$ fixed open arcs of length $p$ such that each open arc of length $2p$ contains one of them. Equally spaced centres with mesh at most $p/2$ suffice.

Suppose on a closed interval $I$ the $n$ selected phase functions $q f_i$, in increasing order of speed, are strictly monotone with absolute derivative between $a_j$ and $4a_j$ at step $j$, where
$$
 a_1|I|\ge100,\qquad a_{j+1}\ge 1000a_j .
$$
We claim the set missing a fixed arc at every step has length at most $(1-p/8)^n |I|$. On a current parent of length $L$ with $a_j L\ge100$, the phase image has length at least $a_j L$. At least $a_j L-2$ whole unit periods fit after cutting at an endpoint of the forbidden arc. In each full period except the first and last discard the inverse of that open arc. Discarded length is at least
$$
 (a_j L-4)p/(4a_j)>pL/8.
$$
The interior gaps between successive discarded intervals have length at least $(1-p)/(4a_j)$, and the end intervals each contain one full period. Every remaining interval thus has length at least $1/(5a_j)$, giving the inductive length condition at the next step. This proves the claim. The retained set is a finite union of closed intervals.

## Localizing the derivatives

Choose $p_k=2^{-k-5}$ and $n_k$ large enough that
$$
 (4/p_k)(1-p_k/8)^{n_k}\le 2^{-3k}.
$$
At stage $k$ choose a block of $n_k$ increasing indices, starting after all earlier blocks, with $h_i<1$ and with each next upper bound less than $1/2000$ times the preceding lower bound. Write $m_k$ for the minimum of the lower bounds in that block. Choose a mesh size $\rho_k\in(0,2^{-k})$ so small that $k\rho_k^{1/k}<m_k/4$. Choose $q_k$ with
$$
 q_k m_k\rho_k\ge 1000,\qquad q_k> 2^k,
$$
increasing at least fourfold at each step. For $E$ use the complement in $[0,1]$ of all periodic deletions with $(p,q)=(p_k,q_k)$ starting at a sufficiently late stage. This has the required measure by summability.

Work on a fixed compact interval $J_0\subset J$ of positive length and fix a common starting index $N$ for both pointwise conditions. For all sufficiently large $k$ subdivide $J_0$ into equal closed intervals with disjoint interiors and lengths between $\rho_k/2$ and $\rho_k$. On each interval meeting our target set choose a target point $s_0$. Each derivative in the block differs from its value there by less than $m_k/4$ throughout the interval. Indeed the common Hölder constant on $J_0$ is eventually at most $k$, and the exponent is eventually at least $1/k$. Order the block in reverse index order and take $a_j=q_k |f_i'(s_0)|/2$ for the corresponding index $i$. The hypotheses of the single test now hold. In particular $a_1 |I|\ge250$ and every $a_j\le q_k$.

On each selected interval the target set is covered by the retained intervals from the tests for at most $4/p_k$ arcs. Across all intervals this gives total length at most $2^{-3k}|J_0|$, counting overlap. Each retained interval has length at least $1/(5q_k)$. It can therefore be covered by intervals of length $r_k=1/(10q_k)$ with combined length at most twice its own length. Define $g$ by $g(0)=0$, $g(r_k)=2^k r_k$, with linear interpolation and increasing continuation above $r_1$. This is an increasing gauge with $g(r)/r\to\infty$. The total gauge cost of the cover is at most $2^{1-2k}|J_0|$, tending to zero. Exhaust $J$ by compact intervals and take the countable union over $N$. $\square$

The Hölder hypothesis can be replaced by any countable list of prescribed moduli of continuity, allowing a constant multiplier on each compact subinterval. In the mesh choice require that the first $k$ moduli be below $m_k/(4k)$ at $\rho_k$.

## All smooth coefficient curves at once

Let $u_i\ne0$ tend to zero. Use $\ell_i=|u_i|^i$ and $h_i=\sqrt{|u_i|}$ after ignoring a finite initial segment. Fix the resulting $E$ and $g$. For an arbitrary real sequence $b_i$, consider a smooth function $F(s,z)$ on $J$ times a neighbourhood of zero. At each parameter $s$ suppose
$$
 \partial_s\partial_z^m F(s,0)\ne0
$$
for some integer $m\ge1$ which may depend on $s$. For Hausdorff $g$-almost every $s$, no translation of any tail of
$$
 b_i+F(s,u_i)
$$
is contained in $E$. Indeed absorb $F(s,0)$ into the translation and set $f_i(s)=b_i+F(s,u_i)-F(s,0)$. At each fixed $s$ take the first such $m$. Taylor expansion gives $|f_i'(s)|\sim c(s)|u_i|^m$ with $0<c(s)<\infty$, so both pointwise derivative bounds hold eventually. Uniform continuity estimates follow from bounds on the second $s$ derivative on compact sets.

In particular, for every $d\ge1$, the exceptional coefficients
$$
 \left\{\theta\in\mathbb R^d : \exists x,N\quad
 x+b_i+\sum_{j=1}^d\theta_j u_i^j\in E\ \text{for all }i\ge N\right\}
$$
meet **every** immersed $C^{1,\alpha}$ curve, $\alpha>0$, in a set of zero Hausdorff $g$-measure. The same expansion applies with $F(s,z)=\sum_j\theta_j(s)z^j$ and the Hölder derivative hypothesis holds directly. Images of $g$-null sets on compact subintervals stay $g$-null under Lipschitz maps since $g(r)/r$ is nonincreasing for $r\le r_1$. The exceptional coefficients can still contain individual points. In particular this does not exclude the linear pattern at every dilation.


## Two uniform variants

**Rough monotone perturbations.** The moving-sequence theorem also applies, with the same $E$ and $g$, when on a given compact nondegenerate interval one has, for all sufficiently large $i$,
$$
 d_i |s-t|\le |f_i(s)-f_i(t)|\le 4d_i|s-t|,\qquad \ell_i\le d_i\le h_i.
$$
No derivative is required. Each function is continuous and injective, hence strictly monotone. In the single test only the two bounds on differences were used. Take $a_j=q_k d_i$ on the whole interval in reverse block order, dispensing with the mesh subdivision. The required first length bound holds eventually since $q_k m_k\to\infty$. The same covers prove the conclusion. In particular, one may select completely different monotone distortions at successive indices.

**Many additive offsets at once.** In either proof take a family $\mathcal B$ of sequences of additive offsets. Assume that at each sufficiently large stage $k$, the vectors
$$
 (q_k b_i\bmod1)_{i\text{ in block }k},\qquad b\in\mathcal B,
$$
can be covered by at most $2^k$ balls of radius $p_k/8$ for the maximum circle distance. Then outside a single $g$-null set of parameters, at the points where the derivative condition holds in the differentiable case, no sequence $f_i(s)+b_i$ with $b\in\mathcal B$ has a translated tail in $E$.

Indeed an avoided arc of length $2p_k$ for actual offsets leaves an avoided open arc of length $7p_k/4$ for the corresponding centre. The same fixed list of length-$p_k$ arcs still works, using the mesh $p_k/2$. The centre contributes only additive constants to the phases, preserving all speed estimates. Sum the cover costs over the centres to obtain at most $2^{1-k}|J_0|$ at stage $k$. The tail index may depend on $b$ because one can fix a common starting index first and then take a countable union.
