# The exact Hadwiger–Debrunner threshold and the inverse weak-net function

## Main result

Fix $d\ge2$. Write $\mathrm{HD}_d(p,q)$ for the worst piercing number of a finite family of at least $p$ nonempty compact convex sets in $\mathbb R^d$ with the $(p,q)$ property. Every $p$ distinct members must contain $q$ with a common point. Assume $p\ge q\ge d+1$. A piercing set meets every member.

Write $f_d(\epsilon)$ for the least universal size of a weak $\epsilon$-net for finite nonempty point sets in $\mathbb R^d$. The piercing points may lie anywhere, and they must hit every convex set containing at least an $\epsilon$ fraction of the given points. For integers $p\ge d+1$ put

$$
u_d(p)=\inf\{\epsilon\in(0,1]: f_d(\epsilon)\le p\},
$$

$$
Q_d(p)=\min\{r\ge d+1:\ \mathrm{HD}_d(p,q)=p-q+1
\text{ for every integer }r\le q\le p\},
$$

where $r$ is integral. The minimum exists by Helly's theorem, and $p-q+1$ is always a lower bound by taking $p-q$ isolated sets and a disjoint cluster of $q$ intersecting sets.

**Theorem 1.** For every fixed $d\ge2$ there is a constant $C_d$ such that

$$
p u_d(p)\le Q_d(p)\le C_d p u_d(p).
$$

In particular the exact value $\mathrm{HD}_d(p,q)=p-q+1$ holds throughout $q\ge C_d p u_d(p)$. If $f_d(\epsilon)=O_d(\epsilon^{-\rho}\log^b(2/\epsilon))$ with $\rho\ge1$, $b\ge0$, the threshold is $O_d(p^{1-1/\rho}\log^{b/\rho}(2p))$.

The sharper Theorem 2 below identifies the leading constant relative to the running maximum of $j u_d(j)$ using two recent weak-net lower bounds.

This addresses the range of exact values in [ProofAtlas](https://www.proofatlas.ai/open-problems/), problem 498 in the December 19 list. It does not compute every individual number below that range. The proof is informal, offered for review. The comparison point is [Keller, *On Exact Hadwiger-Debrunner Numbers*, v2, equation (13)](https://arxiv.org/pdf/2611.40068v2), which bounds $Q_d(p)$ between $p u_d(p)$ and $O_d(pu_d(p)\log^2(p+e))$. We use the same inverse function, replication and final one-point saving scheme. Three ingredients remove the logarithmic loss.

1. A minimax test with the sampling weights capped at one gives a large subfamily pierced by a small weak net. It uses a basis of at most $d$ sets to charge each potential high-depth point.
2. If the uncovered sets cannot be handled economically by pairing, many of them are disjoint. Adjoining **all** those disjoint sets to a test costs just one unit of intersection depth, so a recursive step reduces $p$ by a fixed factor while losing only a constant in $q$.
3. In the final saving step, a common point of the family to be absorbed permits projection to dimension $d-1$. This matters in the plane, where a logarithmic rather than a squared logarithmic condition is needed.

### Net conventions and comparisons

We abbreviate $u=u_d$, $f=f_d$. It is equivalent to use finite multisets or finite probability measures with rational weights in the definition of $f$. Indeed clear denominators and perturb repeated points to distinct points in disjoint small neighbourhoods. Take the convex hull of the perturbed copies corresponding to each heavy submultiset. The finitely many such hulls lie in a common compact ball independently of sufficiently small perturbations. Choose nets there, replacing unused points and padding to a common size. Pass to a convergent subsequence as the perturbations shrink. Each limiting hull is hit by the limiting net, by closedness and finiteness. These hulls suffice by convexity.

Recall two observations of Keller. The convex hulls of the $\lceil qn/p\rceil$-point subsets of any $n$-point set satisfy the $(p,q)$ property, by averaging incidences. We may repeat hulls until the family has size at least $p$, since the same averaging works with repetitions. To apply a piercing bound for distinct sets to such a list, thicken each hull by a small closed ball with a distinct, suitably chosen radius, preserving every intersection and making all entries distinct. Pass to a limit as above. Hence $f(q/p)\le \mathrm{HD}_d(p,q)$. Taking $q=Q_d(p)$ gives the claimed lower bound.

Placing $k$ copies of a finite point set inside disjoint balls gives $f(\epsilon/k)\ge k f(\epsilon)$, since every local heavy hull is heavy at level $\epsilon/k$ globally. Thus for $1\le m\le p$,

$$
m u(m)\le 2p u(p).
\tag{1}
$$

Indeed take $k=\lceil p/m\rceil$ and $\epsilon>u(p)$ with $f(\epsilon)\le p$. If $k\epsilon\le1$ then $f(k\epsilon)\le p/k\le m$, and otherwise $u(m)\le1<k\epsilon$. Pass to the infimum. If $u(p)=1$, (1) holds directly.

We also use the classical weak-net lower bound of [Bukh, Matoušek and Nivasch](https://arxiv.org/abs/0812.5039), which implies

$$
p u(p)\ge c_d \log^{d-1}(2p).
\tag{2}
$$

To see this, take $\epsilon=c\log^{d-1}(2p)/p$ with $c>0$ sufficiently small. The bound $f(\epsilon)=\Omega_d(\epsilon^{-1}\log^{d-1}(1/\epsilon))$ gives $f(\epsilon)>p$ for large $p$. Decrease the constant for the finitely many other $p$, using $u(p)>0$.

## 1. A capped sampling lemma

**Lemma 1.** Suppose a family $\mathcal F$ has the $(s,r)$ property with $|\mathcal F|\ge s$ and $r\ge A_d\log(2s)$ for a sufficiently large constant $A_d$. Then some finitely supported rational probability measure $\mu$ satisfies

$$
 \sum_{F\in S}\mu(F)\ge r/16\qquad
 \text{for every }S\subseteq\mathcal F,\quad |S|=s.
\tag{3}
$$

In particular fewer than $s$ members have mass less than $r/(16s)$.

**Proof.** Given real numbers $0\le x_F\le1$ with $\sum_F x_F=s$, we first show

$$
\max_y\sum_{F\ni y}x_F\ge r/16.
\tag{4}
$$

Choose exactly $s$ distinct members at random with indicators $X_F$ satisfying

$$
\mathbb E\prod_{F\in J}X_F\le\prod_{F\in J}x_F
\tag{5}
$$

for every index set $J$. Here is the elementary dependent rounding argument. While there are fractional entries, there are at least two by integrality of the sum. Move a pair $(x_i,x_j)$ along $(x_i+t,x_j-t)$ to one of the endpoints of its allowed interval in the unit square, choosing probabilities to make the conditional mean of $t$ zero. Each squarefree product is concave or affine along this segment. Its conditional expectation cannot increase. Each step eliminates at least one fractional entry, giving (5).

For any intersecting subfamily, the nearest point of its intersection to the origin is already determined by at most $d$ members. If the origin belongs, use the empty basis. Otherwise the open ball of the minimum radius about the origin is disjoint from the intersection. Helly applied with that ball gives at most $d$ members whose intersection avoids the ball, and uniqueness of the nearest point proves the claim.

Suppose (4) fails. For each intersecting basis $B$ of size $b\le d$, including the empty basis, let $y_B$ be its nearest point. The probability that all elements of $B$ are chosen and that at least $r-b$ **other** chosen members contain $y_B$ is at most

$$
\left(\prod_{F\in B}x_F\right)
\frac{(r/16)^{r-b}}{(r-b)!}
\le
\left(\prod_{F\in B}x_F\right)2^{-(r-b)} .
$$

Indeed sum (5) over the possible $r-b$ additional members, use (4)'s failure and then $r-b\ge r/2$ and $(r-b)!\ge((r-b)/e)^{r-b}$. Any intersecting selected $r$-tuple has such a basis. Summing over all bases gives probability at most

$$
2^{-(r-d)}\sum_{b=0}^d s^b/b! <1
$$

by the choice of $A_d$, contradicting the hypothesis.

Finally the point player needs only one representative per realized membership pattern. In the finite game with columns all $s$-subfamilies and entries counting how many of the column's members contain the row point, a mixed column strategy induces exactly the kind of marginals used in (4). Finite minimax gives a mixed point strategy securing (3), and rational linear programming permits rational probabilities. $\square$

## 2. An induction which loses one unit of depth

We use the [classical Hadwiger–Debrunner range](https://arxiv.org/pdf/2611.40068v2#page=1), in the form $\mathrm{HD}_d(P,Q)=P-Q+1$ if $P>d(P-Q+1)$.

**Lemma 2.** Put $\theta=1-1/(4d)$. There is a constant $B_d$ such that for $P\ge Q\ge d+1$ with

$$
Q\ge B_d(Pu(P)+\log(2P)),
\tag{6}
$$

a $(P,Q)$ family of at least $P$ members is pierced by $P-Q+2$ points provided

$$
\mathrm{HD}_d(M,Q-1)=M-(Q-1)+1
\qquad(Q-1\le M\le \theta P).
\tag{7}
$$

Here and below constants in the hypotheses can be taken large enough that $Q-1\ge d+1$.

**Proof.** The classical range allows us to assume $P-Q\ge P/d-1\ge P/(2d)$. Set

$$
t=\lfloor Q/(16d)\rfloor,\qquad s=P-Q+t,\qquad r=2t.
$$

We have $s\ge r$, and by enlarging $B_d$ we may assume $t\ge Q/(32d)$, $r\ge A_d\log(2s)$.

First suppose the $(s,r)$ property fails. Choose $s$ members with maximum depth $a<2t$. Adding any $Q-t$ other members gives $P$ sets, so $a\ge t$ and the remaining family has the $(Q-t,Q-a)$ property. Since $Q-t>d(a-t+1)$, the classical range gives a piercing by $a-t+1$ points for this remaining family. The $s$ chosen sets take at most $s-a+1$ points, using one point of depth $a$. The total is $P-Q+2$.

Otherwise use Lemma 1. Set $\delta=r/(16s)$ and $k=32d$. We have $\delta\ge Q/(256dP)$, so (6) gives $\delta/k>u(P)$ for large enough $B_d$. By replication,

$$
f(\delta)\le f(\delta/k)/k\le P/k.
$$

Take a weak $\delta$-net for the measure in (3). This leaves $h<s$ unpierced sets. Take a maximal matching of intersecting pairs of those sets, with $b$ edges. If $P/k+h-b\le P-Q+2$, one extra point per pair and per unmatched set finishes the proof. Otherwise the $m=h-2b$ unmatched members are pairwise disjoint, and

$$
m>2(P-Q+2-P/k)-h>P-Q-t-2P/k\ge P/(4d).
$$

Note that $m\le P-Q+1$, since $P-Q+2$ disjoint members could be extended to $P$ sets without an intersecting $Q$-tuple. Remove **only** the unmatched members from the original family, forgetting the net and all other points. Every $P-m$ remaining members together with the $m$ removed sets contain $Q$ intersecting sets, of which at most one was removed. Hence the remaining family has the $(P-m,Q-1)$ property. Apply (7) and add $m$ points. The total is $P-Q+2$. $\square$

## 3. Absorption in one lower dimension

Write $h_j(m)=(\lfloor\log_2(m+1)\rfloor+1)^j$. We use [Kaiser and Rabinovich, Theorem 6.1](https://doi.org/10.1007/PL00009421). For a finite family of $m$-tuples of convex sets in $\mathbb R^j$, if each subfamily of at most $h_j(m)$ tuples has a coordinate where all its entries meet, then one can choose one point per coordinate so every tuple is hit in some coordinate.

This version also holds with empty entries. Indeed duplicate each tuple $m+1$ times and replace each empty entry in each copy by a private singleton distinct from all other replacement points. The small-subfamily hypothesis persists. Any choice of $m$ points hits at most $m$ of the private singletons, so at least one copy of each tuple must be hit in an original entry. If full dimensionality is desired, thicken the finitely many nonempty compact entries and pass to a limit.

**Lemma 3.** Let $D_1,\ldots,D_m$ be nonempty compact convex sets, $m\ge1$, and let $\mathcal X$ be a finite family of compact convex sets having a common point $z$. Either there are points $y_i\in D_i$ whose union pierces $\mathcal X$, or some subfamily $\mathcal E\subseteq\mathcal X$ of size at most $h_{d-1}(m)$ has

$$
 D_i\cap\bigcap_{F\in\mathcal E} F=\varnothing
 \qquad(1\le i\le m).
$$

**Proof.** If any $D_i$ contains $z$, the first conclusion holds. Otherwise project $D_i$ from $z$ onto a strictly separating affine hyperplane $H_i$ of dimension $d-1$. For each $F$ the projection of $F\cap D_i$ is compact convex or empty. Indeed after translating $z$ to zero the projection is $x\mapsto x/\ell_i(x)$ with $\ell_i>0$ on $D_i$, and segments project to segments. Identify each $H_i$ affinely with $\mathbb R^{d-1}$.

The crucial point is that for any ray from $z$ meeting $D_i$, its **first** point of contact with $D_i$ lies in every $F$ whose trace $F\cap D_i$ meets that ray. This follows by taking the segment from $z$ to a point of the trace. Consequently a common projected point lifts simultaneously, including for a whole subfamily. Apply Kaiser–Rabinovich to the projected tuples and lift each point used, choosing an arbitrary $y_i$ at unused coordinates. $\square$

**Lemma 4.** For $p>q$, $q\ge2d+1$ and $q\ge 2h_{d-1}(p-q)+d+1$,

$$
\mathrm{HD}_d(p,q)\le
\max\{\mathrm{HD}_d(p-d-1,q-d),\ p-q+1\}.
\tag{8}
$$

**Proof.** We give the argument of Keller's Proposition 1 with the preceding dimension reduction. Unless the first term applies directly, take $p-d-1$ sets $S$ of maximum depth at most $q-d-1$. Adding any $d+1$ members from outside $S$ shows that this maximum is exactly $q-d-1$ and every such $d+1$ members meet. The family $\mathcal Y$ outside $S$ is intersecting by Helly. Take an intersecting subfamily $\mathcal X\subset S$ of size $q-d-1$, leaving $m=p-q$ sets $D_i$. If two of these meet, one saves a point immediately. Otherwise they are pairwise disjoint.

If $\mathcal X\cup\mathcal Y$ is intersecting, or if either family can be pierced by points $y_i\in D_i$ as in Lemma 3, then $m+1$ points suffice. In all other cases take a Helly witness of size at most $d+1$ to nonintersection of the union, and the two subfamilies of Lemma 3 witnessing failure of the first alternative. Their union has size at most $q$ and lies in $\mathcal X\cup\mathcal Y$. Extend it to exactly $q$ members there. Together with all $D_i$ these are $p$ members. An intersecting $q$-tuple must use precisely one of the $D_i$, so it omits only one of the chosen $q$ members. The two witnesses from Lemma 3 lie in disjoint families of indices, so one is retained in full. This is impossible. $\square$

## 4. Assembly

Fix a large integer $p$ and set $p_0=p$. For $M\le p_0$ define

$$
H(M)=K_d\big(p_0 u(p_0)+\log^{d-1}(2p_0)\big)
        + L_d\log(2M).
$$

Choose $L_d$ with $L_d\log(1/\theta)\ge d+1$. We claim the exact formula at every pair $d+1\le q\le M\le p_0$ with $q\ge H(M)$. Induct on $M$. The case $q=M$ is Helly. Otherwise, by taking $K_d$ large in terms of $d$ only, Lemma 4 applies. Put $P=M-d-1$, $Q=q-d$. We have $P\ge Q$, and by (1) the same choice of $K_d$ ensures (6), since $P u(P)\le2p_0u(p_0)$. For every $M'\le\theta P$ with $M'\ge Q-1$,

$$
Q-1=q-d-1\ge H(M)-d-1\ge H(M').
$$

Thus the induction hypothesis gives (7). Lemma 2 now yields $\mathrm{HD}_d(P,Q)\le P-Q+2=M-q+1$, and (8) proves the claim.

At $M=p_0$, (2) absorbs both logarithmic terms in $H(p_0)$ into the asserted constant times $p_0u(p_0)$. Integer rounding changes only that constant. The corollary on an upper estimate for $f$ follows by substituting $\epsilon=C p^{-1/\rho}\log^{b/\rho}(2p)$ in that estimate. $\square$

## 5. The leading constant for the monotone envelope

Define

$$
U(p)=\max_{d+1\le j\le p}j u(j).
$$

Unlike the inverse-net threshold itself this envelope is increasing in the weak sense. It appears naturally since $Q_d(p)$ is nondecreasing. Indeed, to any family at size parameter $j$ failing the exact bound one may adjoin $p-j$ isolated sets. The $(p,q)$ property holds and the excess over $p-q+1$ is preserved. In particular

$$
 U(p)\le Q_d(p), \qquad U(p)\le 2p u(p)
$$

by the lower bound and (1). We now obtain an upper estimate with leading coefficient arbitrarily close to one.

**Theorem 2.** For every fixed $0<\delta<1/100$ there is a constant $C_{d,\delta}$ such that

$$
Q_d(p)\le (1+8\delta)U(p)+C_{d,\delta}\log^{d-1}(2p).
\tag{9}
$$

Consequently if $p u(p)/\log^{d-1}(2p)\to\infty$, then

$$
Q_d(p)=(1+o(1))\max_{d+1\le j\le p} j u_d(j).
\tag{10}
$$

The growth hypothesis here follows from recent preprint bounds. For $d=2$ use [Keller, Theorem 1.1](https://hexagonmath.org/pdf/2612.03333v1), giving $f_2(1/r)=\Omega(r\log^2 r/\sqrt{\log\log r})$. For $d\ge3$ use [Bhore, Browne and Zheng, Theorem 1](https://arxiv.org/pdf/2610.40982), giving a polynomially superlinear lower bound. Indeed for each fixed $C>0$, putting $r=\lfloor p/(C\log^{d-1}(2p))\rfloor$ gives $f_d(1/r)>p$ for all sufficiently large $p$. Thus $pu(p)\ge p/r$. These two external inputs are needed for the passage from (9) to the unconditional asymptotic (10) here. The estimates (9) and the first theorem do not depend on them.

**Sharper sampling.** In Lemma 1 replace $r/16$ by $(1-\delta)r$, and allow $A_d$ to depend on $\delta$. To prove this assume every point has load less than $(1-\delta)r$. Fix a basis $B$ of size $b\le d$, and let $J$ consist of the other members containing $y_B$. For $\lambda=\delta/2$, the probability that $B$ is chosen and that at least $r-b$ of $J$ are chosen is at most

$$
e^{-\lambda(r-b)}
\mathbb E\left[\prod_{F\in B}X_F
               \prod_{F\in J}(1+(e^\lambda-1)X_F)\right]
\le
\left(\prod_{F\in B}x_F\right)
\exp\big(-\lambda(r-b)+(e^\lambda-1)(1-\delta)r\big).
$$

Expand the nonnegative products and apply (5). Since $e^\lambda-1\le\lambda+\lambda^2$, the exponent is at most $-\delta^2r/4+\delta d/2$. As before the sum of the products over bases is bounded by $\sum_{b=0}^d s^b/b!$, so the union bound is below one for sufficiently large $A_{d,\delta}$. The same minimax argument works. In particular a $(P,Q)$ family with $Q\ge A_{d,\delta}\log(2P)$ has a subfamily with complement of size less than $P$ pierced by $f((1-\delta)Q/P)$ points.

**Proof of Theorem 2.** Induct on $p$ for the exact formula whenever

$$
q\ge H_\delta(p)=(1+8\delta)U(p)+K\log^{d-1}(2p).
$$

Choose $K$ large enough in terms of $d,\delta$ only. We may exclude any fixed finite initial segment by enlarging $K$. The first theorem gives the result for $q\ge\delta p$ and sufficiently large $p$, because $u(p)\to0$ by finiteness of the weak-net numbers at every fixed positive density. Assume $q<\delta p$.

Apply Lemma 4, whose numerical hypotheses hold for large $K$. Put $P=p-d-1$ and $Q=q-d$. It suffices to obtain $\tau(\mathcal F)\le P-Q+2$ for every $(P,Q)$ family $\mathcal F$ of at least $P$ members. Set $k=\lfloor(1-3\delta)p\rfloor\ge(1-4\delta)p$. We may assume $Q\ge A_{d,\delta}\log(2P)$ and $Q\ge(1+8\delta)U(p)$. Thus

$$
\frac{(1-\delta)Q}{P}
   \ge (1-\delta)(1+8\delta)(1-4\delta)\,u(k)>u(k).
$$

The sharper sampling estimate gives a piercing by at most $k$ points except for a family $\mathcal H$ of size less than $P$. If the desired bound fails, then

$$
\tau(\mathcal H)>P-Q+2-k=p-q+1-k>2\delta p.
$$

Whenever a point meets at least $\ell=\lceil1/\delta\rceil$ remaining members of $\mathcal H$, delete all the members it meets. There are at most $\delta p$ such steps, each costing one point. The surviving subfamily $\mathcal S$ has size $m>\delta p$ and maximum depth $a<\ell$. We now forget the auxiliary points. The members of $\mathcal S$ can be pierced by $m-a+1$ points. The remaining members of the original $\mathcal F$ have the $(P-m,Q-a)$ property, since adjoining $\mathcal S$ to a test costs at most $a$ units of depth. In particular $P-m\ge Q-a$, and $Q-a\ge d+1$ by our choice of $K$.

Because $P-m\le (1-\delta)p$ and $U$ is nondecreasing, we have

$$
 H_\delta(p)-H_\delta(P-m)
 \ge K\log(1/(1-\delta))\ge d+\ell.
$$

Here $\log^{d-1}(x)$ means $(\log x)^{d-1}$ with natural logarithms, and $\log(2(P-m))\ge1$. Consequently $Q-a\ge H_\delta(P-m)$. By induction the rest costs at most $P-m-(Q-a)+1$ points. Adding the two bounds gives $P-Q+2$, a contradiction. This proves (9) after absorbing integer rounding. Divide by $U(p)$ and then let $\delta$ decrease to zero to get (10). $\square$

In particular, if $f_d(\epsilon)\sim c\epsilon^{-\rho}(\log(1/\epsilon))^b$ with $\rho>1$ and $b$ real, then inversion and the monotone envelope give

$$
 Q_d(p)\sim (c\rho^{-b})^{1/\rho}p^{1-1/\rho}(\log p)^{b/\rho}.
$$

Indeed the right side is asymptotically increasing and unbounded. Evaluating $f_d$ at this quantity divided by $p$ and multiplied by $1\pm\eta$ gives $(1\pm\eta)^{-\rho}p(1+o(1))$. This traps $p u(p)$ and its running maximum for every fixed $\eta>0$. No assumption of regular variation was needed in (9) or (10).
