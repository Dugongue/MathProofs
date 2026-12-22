# Exact decision costs for the visible dimension of an attractor

Fix $n\ge 1$ and rational $\epsilon>0$. There is a fixed finite conservative bimolecular reaction network, a fixed linear map $L$ with zero-one entries, and a computable family of rational rates in $[1,1+\epsilon]$ indexed by $n$ ordinary program indices. The phase space is **one probability simplex**. A specified attractor $\mathcal A$ in this simplex satisfies

$$
L(\mathcal A)=\prod_{i=1}^n [0,d_i],\qquad
d_i>0\ \Longleftrightarrow\ \text{program }i\text{ runs forever on empty input}.
$$

The attractor has an explicit rational polynomial trapping description. Every orbit with no pair of marginals initially concentrated at its exceptional corner converges in distance to a fixed compact set on which $L=0$. Thus even almost-everywhere convergence of these measurements to zero is compatible with a full-dimensional box in the attractor.

In particular the Hausdorff, upper and lower box, and covering dimensions of this image all equal the number of nonhalting programs. Already the promise of dimension zero versus full dimension is undecidable, by repeating one input. The dimensions here are those of a linear image. No lower bound on a positive side length is promised.

## 1. Proof of the box theorem

Use [fixed-size replicator hardness, F2](../FixedReplicator/README.md) for each program. We recall precisely the input used. The two action counts are fixed. There is a distinguished corner with probabilities $p,q$ of its two actions. Every unilateral alternative at that corner strictly improves the corresponding payoff. Every trajectory except the corner itself converges in distance to $K=\{pq=0\}$. For halting programs $K$ attracts uniformly on a neighborhood. For nonhalting programs an exterior orbit approaches $K$ backwards. These properties are the fixed-size extension of Yuan and Sun, [Theorems 1.3 and 9.1](https://hexagonmath.org/pdf/2612.05984v1), using the computable formulation of Hooper's theorem in [Ganz, Theorem 8.13](https://hexagonmath.org/pdf/2612.00734v1#page=92).

For each game take $u=2-p-q$ and a rational $0<r<1$ small enough that each alternative beats its corner action by at least some rational $a>0$ when $u\le r$. The inequalities are linear in the opposing distribution so the choices are effective. In replicator time,

$$
\dot u\ge a[p(1-p)+q(1-q)]\ge a(1-r)u
$$

on this cap. Thus $B=\{u\ge r\}$ is strictly trapping. For the replicator flow $\phi$, the set $A=\bigcap_{t\ge0}\phi_t(B)$ is compact connected by nestedness and convexity of the original $B$. It contains $K$. In the halting case every point of $B$ enters the attracting neighborhood and finitely many open inverse images cover $B$, giving uniform convergence there and $A=K$. Otherwise the exterior orbit with past approaching $K$ lies in $B$ throughout by forward invariance. Thus its point at time zero belongs to $A$. The image of $A$ by $pq$ is consequently an interval $[0,d]$ with precisely the desired positivity rule.

### Coupling all games on one simplex

Species are tuples of $2n$ actions, grouped into $n$ ordered pairs. In an ordered encounter a recipient replaces a single coordinate $j$ by the donor's value of that coordinate. The donor stays unchanged. Omit unchanged reactions. The rate depends only on the donor's pair containing $j$, and is $1+hP_j$ where $P_j$ is that player's payoff at that pair after shifting the table to be nonnegative. Take a common rational bound $M\ge1$ for all shifted payoffs and rational $h>0$ sufficiently small that $hM\le\epsilon$.

Write $Z$ for the joint distribution and $Z_S$ for its marginal on coordinates $S$. Put $x_j=Z_{\{j\}}$. Let $v_j$ be the vector of donor masses by value of coordinate $j$, weighted by its rate, and $s_j$ its sum. In tensor products below put factors in coordinate order. Counting gains and losses gives

$$
\dot Z_S=\sum_{j\in S}(v_j\otimes Z_{S\setminus\{j\}}-s_j Z_S),\qquad
\dot x_j=v_j-s_jx_j .
$$

The equations preserve the simplex. Every complete trajectory in it is a product of its one-coordinate marginals. Indeed, assuming independence on all smaller subsets, subtraction of the derivative of $\bigotimes_{j\in S}x_j$ gives for the difference the scalar multiplier $-\sum_{j\in S}s_j\le-|S|$. Boundedness in the infinite past forces zero. This proves the induction, and also proves forward invariance of independence by uniqueness. There the equations are exactly the independent replicator flows at speed $h$.

For each pair the difference $D$ between its pair marginal and the product of its two individual marginals decays by this same scalar equation even off the independent locus. That pair evolves autonomously. Its two individual marginal derivatives differ from the independent field by at most $4hM\|D\|_1$ in summed norm, by substituting the product plus $D$ in the weighted masses and their sums. Impose on the joint simplex, for each pair, the inequalities

$$
u\ge r,\qquad \|D\|_1\le\delta,\qquad
0<4M\delta<a(1-r)r
$$

where the last inequality specifies a choice of rational constant. The first two define a compact region $T$ jointly over all pairs, using all sign choices for the norm. Both boundary inequalities point strictly inward by the estimates just proved. Consequently each positive-time image of $T$ lies in its relative interior.

The nested intersection of these images is an ambient attractor $\mathcal A$ by compactness. It consists exactly of points having complete trajectories in $T$, by uniqueness and compactness. The independence argument therefore identifies it with the products of points in the individual $A_i$, and conversely all those products stay in $T$ for all times. Define $L_i$ to sum masses of species carrying both stars in pair $i$. On products it equals $p_i q_i$. This proves the box assertion.

For the pointwise statement, let $w(t)$ denote one pair of individual marginals and $\psi$ its speed-$h$ replicator flow. Decrease $h$ so $hM<1$ and the speed-$h$ field has Lipschitz constant $\ell<1$ on each product of simplices, using polynomial derivative bounds. For $t\ge b\ge0$, the derivative of $\psi_{b-t}w(t)$ has norm at most

$$
4hM\|D(0)\|_1 e^{-2t+\ell(t-b)}.
$$

Indeed the autonomous part cancels under differentiation and the flow derivative is bounded by $e^{\ell(t-b)}$ on tangent vectors. Integration for $b=0$ gives a limiting phase $w_*$, and for general $b$ gives $\|w(b)-\psi_b w_*\|_1=O(e^{-2b})$. Each positive marginal coordinate stays at least its initial value times $e^{-hMt}$ by the donor equation. Thus $w_*$ cannot be the corner unless the pair started there. The individual game convergence now applies. Every limit point of an ambient trajectory lies on a complete trajectory in the simplex by compactness and time translation, hence is independent. Under the stated exclusion every limit point therefore belongs to the fixed compact set of products with each pair in $K_i$. This proves convergence in distance.

## 2. A single linear measurement for arbitrary monotone decisions

For any monotone Boolean function $f$ on $n$ bits with $f(0)=0$, sum the masses of species for which $f$ accepts the vector of indicators that both stars occur in each pair. The resulting scalar image of $\mathcal A$ is an interval of dimension exactly $f(b)$ where $b_i$ indicates nonhalting. Indeed on products this is the acceptance probability for independent bits of means $p_iq_i$. It vanishes at the zero vector and is positive somewhere exactly when $f(b)=1$, by monotonicity and positive probability of simultaneous success in every active coordinate. Connectedness gives the interval. In particular a **single species concentration** suffices for conjunction of all $n$ bits.

## 3. Sharp costs in rounds of halting queries

On the family of the box theorem, deciding the parity of the visible dimension costs exactly as many halting queries as computing the entire dimension, in the following sense. For nonnegative integer query budgets $q_1,\ldots,q_r$ in successive parallel rounds, either task is possible exactly when

$$
\prod_{j=1}^r(1+q_j)\ge n+1 .
$$

The inputs may be the actual rational rates and trapping data with the promise of belonging to the family. One recovers a generating tuple by enumeration and exact comparison. The dimension is intrinsic to these data. In particular one batch needs $n$ queries and fully adaptive computation needs $\lceil\log_2(n+1)\rceil$.

**Upper bound.** The possible halting counts form $n+1$ ordered alternatives. Each threshold that at least $k$ programs halt is a single halting question by dovetailing. Partition the current range into at most $q_j+1$ consecutive pieces as evenly as possible and query their boundaries. Iterated ceiling division gives the claim.

**Lower bound.** Suppose a parity solver exists. On any fixed promised input, approximate the halting oracle by running programs for $s$ steps at stage $s$, also allowing the entire solver $s$ steps. Enforce round and batch limits even off the true path. Ignore stages without a completed output. The resulting stream stabilizes to the answer because the true finite computation eventually has correct replies. Its completed outputs have at most $\prod_j(1+q_j)$ consecutive constant blocks. Indeed the first batch is fixed whenever reached and the vector of answers increases coordinatewise, so the stages split into at most $1+q_1$ successive groups. Within each group the next batch is fixed whenever reached. Induct on the remaining rounds. An earlier termination has a fixed output on that transcript. This reasoning needs no termination on false oracle branches.

For clarity one can force $n+1$ alternating blocks directly. Construct $n$ programs knowing their own tuple. They compute the promised input from the tuple and simulate the preceding stage approximation. A common controller starts with $k=0$. Whenever the next completed output equals the parity of $n-k$, record that output and, if $k<n$, authorize program $k+1$ to halt and increment $k$. After recording at $k=n$ stop issuing instructions. Each program halts precisely upon its own authorization. Self-reference here uses only syntactic substitution. Let $s(a,i)$ compile a nullary program running routine $a$ on $(a,i)$. Take $a$ to be the code of the routine which on $(b,i)$ uses the tuple $(s(b,1),\ldots,s(b,n))$ and follows the controller for position $i$. Then the desired indices are $s(a,i)$. Bounded stage simulations terminate even when simulating these programs themselves.

If the controller ever waited forever, exactly $k$ programs would halt, forcing the awaited parity by stabilization. Hence it records all $n+1$ alternating outputs. This proves the lower bound.

The same construction gives completeness at every finite level of bounded changes. Use the parity of $n-\dim L(\mathcal A)$, which starts at zero under the enumeration of halts and changes at most $n$ times. Given any computable binary approximation starting at zero with at most $n$ changes, let program $i$ halt upon seeing the $i$th change. The resulting parity is its limiting bit. This classification is for the promised family and does not assert recognition of arbitrary trapping presentations.

