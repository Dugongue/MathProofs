# The price of uncertain diagonal measurements in Gram recovery

**Theorem.** Consider real symmetric block data with a positive semidefinite ideal of rank at most $r\ge1$. Ignore at most $p$ wholly corrupted sites. On the remaining sites allow at most $t$ erroneous diagonal blocks and an off-diagonal error graph with degeneracy at most $d$, maximum degree at most $\Delta$ and at most $m$ edges. Set $d_0=\min(d,\Delta)$. The optimal worst-case loss in sites for equivariant positive semidefinite recovery is of order
$$
 r\left(p+\min\{\Delta,rd,\sqrt m\}+
 \min\{t,\ r(1+d_0),\ r+\sqrt{rm}\}\right).
$$
The constants are absolute. The upper algorithm returns rank at most $r$. The lower bound allows **unlimited rank**. Even if all erroneous diagonal entries outside the wholly corrupted sites are promised to differ by at most any prescribed $\epsilon>0$, the same lower bound holds on rational scalar examples with observed diagonal identically one.

In particular with all off-diagonal data correct and no whole-site corruptions the sharp loss is $\Theta(r\min(t,r))$. Allowing all diagonals to be untrusted thus costs order $r^2$ even when their numerical uncertainties are arbitrarily small. The guarantee sought is **exact** principal agreement, not an error estimate in a norm.

The upper bound respects independent local changes of basis and site permutations on unrestricted block dimensions. It produces one output agreeing with each explanation on some principal square missing at most the stated number of sites. It uses fixed-parameter time in the integer budgets and rank, counting ordered field operations and discrete bit operations. As in [positive recovery with trusted diagonals](../PositiveRecoveryFrontier/README.md), discarded sites may be zeroed.

## 1. Two degree scales

Replace the edge count by any finite list $\sum_v\Phi_j(\deg v)\le M_j$ as in the trusted-diagonal theorem, with nonnegative costs vanishing at zero and $\Phi_j(x)/x$ nondecreasing on positive integers. Let $T$ be the largest nonnegative integer with
$$ T\le\Delta,\qquad T\le rd,\qquad T\Phi_j(T)\le M_j\quad\text{for all }j, $$
setting $T=0$ if even a single edge violates a cost bound. Independently let $Q$ be the largest integer with
$$ 0\le Q\le d_0,\qquad rQ\Phi_j(Q)\le M_j\quad\text{for all }j. $$
We prove the more general order
$$ r\big(p+T+\min\{t,r(1+Q)\}\big). $$
Indeed for the edge count take $\Phi(x)=x$, $M=2m$. Then $1+Q$ is comparable to $1+\min(d_0,\sqrt{m/r})$ and the displayed theorem follows.

## 2. Upper bound

One option is to count the $t$ sites as additional corruptions and use [the trusted-diagonal theorem](../PositiveRecoveryFrontier/README.md) with budget $p+t$. This costs $O(r(p+t+T))$.

A second option ignores all diagonal measurements. If $Q<d_0$, some cost at $Q+1$ violates its second-scale bound. The number of sites with degree at least $Q+1$ is then less than $r(Q+1)$. Charge them as additional corruptions. If $Q=d_0$ no additional sites are needed since the graph is already $Q$-degenerate. In both cases the remaining graph is $Q$-degenerate with at most $p+r(Q+1)$ corrupted sites in total.

Use [arbitrary-field recovery](../AllFieldSharpRecovery/README.md) at rank allowance $2r$ to obtain agreement with every ideal off $O(p+r(Q+1))$ sites. Apply the positive repair rule of Section 2 of the trusted-diagonal theorem at that budget. To recall why the multiplier is only $O(r)$, a nonsingular minor witnessing excessive rank uses at most $2r+2$ labels. At rank at most $r$, a basis modulo the radical exhibits any failure of positivity on at most $r$ labels. Enumerate all minimal successful deletion sets within budget by branching at these witnesses. Sites appearing in at least a fraction $1/(2r+2)$ of the solutions hit every witness. This yields loss $O(r(p+r(Q+1)))$ and rank at most $r$. Taking the better bound proves the assertion.

## 3. A negative direction repaired by small cliques

The trusted-diagonal lower bound already supplies $\Omega(r(p+T))$. It remains to supply the extra term from $t$. Assume $t\ge1$.

For $r\ge8$ take $G=c=\lfloor r/2\rfloor$ and
$$ l=\min\{t,c(Q+1)\}. $$
Use $G$ groups of $l$ scalar sites each, $n=Gl$ sites in total. Let $R$ be the site-by-group indicator matrix. Put $P=I_G-\mathbf1_G\mathbf1_G^{\mathsf T}/G$. For a positive rational $\gamma$ to be chosen observe
$$ A_0=RPR^{\mathsf T}-\gamma\mathbf1_n\mathbf1_n^{\mathsf T}. $$
This is indefinite since the first term annihilates the constant vector. Its symmetry group acts transitively on all sites.

Partition just the first group into $c'\le c$ nonempty pieces each of size at most $Q+1$. Let $B$ have their indicator vectors as columns. Set
$$ L_0=A_0+\delta BB^{\mathsf T} $$
for any rational $0<\delta\le\min(1,\epsilon/2)$. The only changes are $l$ diagonal entries and the edges of these disjoint cliques. The maximum degree and degeneracy are at most $Q$, and the total cost of each kind is at most $c(Q+1)\Phi_j(Q)\le M_j$ when $Q\ge1$. When $Q=0$ only diagonal entries change.

Let $u=\mathbf1_G-G e_1$, a centered group vector. Then
$$ \mathbf1_n=RPu+GB\mathbf1_{c'}. $$
Thus for every real vector $x$, Cauchy–Schwarz gives
$$
 (\mathbf1_n^{\mathsf T}x)^2
 \le (\|u\|^2+G^2c'/\delta)
 \left(\|PR^{\mathsf T}x\|^2+\delta\|B^{\mathsf T}x\|^2\right).
$$
Choose rational $\gamma$ positive, below $1/4$ and below the reciprocal of the first factor. This makes $L_0$ positive semidefinite with rank at most $G-1+c'\le r$. Divide the observation and ideal by $1-1/G-\gamma\ge1/2$. The observed diagonal is now one. Every changed entry, on or off the diagonal, has changed by at most $\epsilon$.

If an equivariant positive semidefinite prediction agrees with the ideal after fewer than $n/4$ losses, discarding the first group as well leaves agreement with the observation on strictly more than half of this transitive set. For each pair a uniform symmetry sends both endpoints into that agreement set with positive probability by the union bound. Invariance forces the prediction to equal the whole observation, contradicting its negative direction. Thus the loss is at least
$$ n/4=\Omega(r\min\{t,r(1+Q)\}). $$

For $r<8$ one has $Q\le T+1$: a value $Q\ge2$ already ensures that a single edge is affordable and meets the inequalities defining $T$ at $Q$. Hence the missing lower bound follows up to an absolute factor from the trusted term and a loss of one. For the latter take a single observed one with possible ideals one and $1+\delta$. Exact simultaneous agreement requires losing the site for one of the two explanations. This completes the proof. $\square$
