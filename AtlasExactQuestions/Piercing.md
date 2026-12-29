# Exact Hadwiger–Debrunner thresholds and weak nets without logarithmic losses

## Results and scope

For fixed $d\ge2$, consider finite families $\mathcal F$ of at least $p$ nonempty compact convex sets in $\mathbb R^d$. The $(p,q)$ property requires an intersecting $q$-tuple in every $p$ members, where $p\ge q\ge d+1$. Write $\tau$ for the least number of points meeting every member, $\nu$ for the largest number of pairwise disjoint members and $\mathrm{HD}_d(p,q)$ for the maximum of $\tau$ over the indicated families. The elementary lower bound $t=p-q+1$ is attained by $t-1$ separate singletons and $q$ further sets sharing a point away from those singletons and missing them all.

Let $f_d(\varepsilon)$ be the optimal worst-case size of a weak $\varepsilon$-net for finite nonempty point multisets in $\mathbb R^d$. Such a net meets every convex set containing at least an $\varepsilon$ fraction of the points, counting multiplicity. Following [Keller, Section 3](https://arxiv.org/pdf/2611.40068v2#page=5), put
$$
 u(m)=\inf\{\varepsilon\in(0,1]: f_d(\varepsilon)\le m\}
 \quad(m\ge1),
$$
and let $Q_d(p)$ be the least $q_0\in[d+1,p]$ such that $\mathrm{HD}_d(p,q)=p-q+1$ for all $q_0\le q\le p$.

**Threshold theorem.** For some constant $C_d$ and all sufficiently large $p$,
$$
             p u(p)\le Q_d(p)\le C_d p u(p).
             \tag{1}
$$
Keller's equation (13) gives the comparison with $\log^2(p+e)$ on the upper side. The argument below removes that factor. In particular for $s\ge1$ and $b\in\mathbb R$, the two estimates
$$
 f_d(\varepsilon)=\Theta\bigl(\varepsilon^{-s}\log^b(2/\varepsilon)\bigr),
 \qquad
 Q_d(p)=\Theta\bigl(p^{1-1/s}\log^{b/s}(2p)\bigr)
$$
are equivalent. Indeed both are equivalent by monotone inversion to $u(p)=\Theta(p^{-1/s}\log^{b/s}(2p))$. In either direction one can test sufficiently small and sufficiently large fixed multiples of the proposed inverse. The strict inequalities $\varepsilon>u(m)$ and $\varepsilon<u(m)$ respectively imply $f_d(\varepsilon)\le m$ and $f_d(\varepsilon)>m$, so endpoint attainment is immaterial.

**Stability theorem.** Write $j=q-d$, $L=\lceil p^{(d-1)/j}\rceil$, and $\beta=j/(2^{d+7}pL)$. Every such family satisfies
$$
              \tau\le \frac{t-1+\nu}{2}
                    +\frac{4p}{q}+1+f_d(\beta).
              \tag{2}
$$
In particular when $q\ge\max(2d,\log_2 p)$, one can replace $\beta$ by $c_d q/p$ for some $c_d>0$. In this range the estimate also gives $\mathrm{HD}_d(p,q)\le t+O_d(f_d(c_d q/p))$, since $\nu\le t$ by extending any $t+1$ disjoint members to $p$, and $f_d(x)\ge\lfloor1/x\rfloor$. Compare [Keller, Smorodinsky and Tardos, Proposition 2.8](https://arxiv.org/pdf/1512.04026#page=7).

These are results on the transition to the exact formula and on stability for [ProofAtlas 457, edition 36 status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They leave the individual values below that transition open. The proof uses the matching idea from the [earlier explicit planar criterion](../AtlasLayers/Piercing.md), a packing linear program with an upper bound on each variable, and a dimension reduction in the geometric absorption argument of Keller.

## 1. A constrained packing and its dual

Use one representative per realizable membership pattern as the available points. There are finitely many and they suffice for all the constraints below. Set $a=j/(2^{d+5}L)$. Maximize $\sum_{A\in\mathcal F}w_A$ subject to
$$
      0\le w_A\le1,\qquad \sum_{A\ni x}w_A\le a\quad\text{for all points }x.
$$
We claim the maximum is less than $2p$. Otherwise scale to sum $2p$, then select each set independently with probability $w_A$.

For any intersecting $q$-tuple its lexicographically first common point is the first common point of some $d$ of its members. Indeed the strict lexicographic initial segment preceding that point is convex. Adjoin it and use Helly's theorem. The obstructing subfamily uses the segment and at most $d$ of the original sets. Pad the latter to $d$ if needed. Therefore each intersecting $q$-tuple has a certificate consisting of such a $d$-tuple and $j$ other sets containing its first common point. Counting these certificates, the expected number of intersecting $q$-tuples selected is at most
$$
 \frac{(2p)^d}{d!}\frac{a^j}{j!}
 \ \le\ (2p)^d\left(\frac{ea}{j}\right)^j
 \ \le\ 2^d p\left(\frac e{2^{d+5}}\right)^j < p.
$$
The initial count uses independence for distinct members and bounds each elementary symmetric sum by the corresponding power of the total weight divided by a factorial, namely $(\sum w_i)^k/k!$. Deleting one selected member per surviving intersecting $q$-tuple thus leaves more than $p$ sets on average, impossible.

By finite linear programming duality there exist nonnegative weights $y_x,z_A$ with
$$
      a\sum_x y_x+\sum_A z_A < 2p,\qquad
      z_A+\sum_{x\in A}y_x\ge1\quad(A\in\mathcal F).
$$
Rational weights suffice since the finite program has rational data. Put $\mathcal E=\{A:z_A\ge1/2\}$. Then $|\mathcal E|<4p$. All other sets are pierced with $f_d(a/(4p))=f_d(\beta)$ points. Indeed if there are any such sets, normalize the $y_x$ and represent them as a uniform multiset. Each such set has mass at least $\beta$. This dual argument accounts for the sets whose individual probabilities would have been too large for unrestricted scaling.

From $\mathcal E$ repeatedly remove an intersecting $q$-tuple while at least $p$ sets remain, spending fewer than $4p/q$ points. Of the remaining fewer than $p$ sets all but at most $p-q=t-1$ are pierced by one more point. To see this extend them to $p$ sets of $\mathcal F$ and use the property. On the at most $t-1$ exceptions take a maximal matching of intersecting pairs. The unmatched members are pairwise disjoint, hence at most $\nu$ in number. This gives (2). For the stated simplification of $\beta$, use $j\ge q/2$ and $L\le 2^{2(d-1)}+1$.

## 2. Absorption in one lower dimension

For positive integers $m,r$ put $h_r(m)=(\lfloor\log_2(m+1)\rfloor+1)^r$. The [Kaiser–Rabinovich theorem, Theorem 6.1](https://link.springer.com/content/pdf/10.1007/PL00009421.pdf#page=12) says the following for a family of ordered $m$-tuples of convex sets in $\mathbb R^r$. If in every subfamily of size at most $h_r(m)$ there is one coordinate whose sets have common intersection, then one can select a point per coordinate so each tuple contains at least one selected point in its corresponding coordinate. For families smaller than the bound the hypothesis includes the entire family. For compact entries this formulation permits empty entries even if a nonempty version is used. Make $m+1$ copies of each tuple, replacing each empty occurrence by its own distinct private singleton outside all genuine entries. Strong intersection of the required subfamilies persists. Only $m$ copies overall can be served by the private singletons, so every original tuple is served by a genuine entry. Identical nonempty tuples may be identified.

Let $D_1,\dots,D_m$ be disjoint members and $\mathcal X$ a subfamily having a common point $v$. We say it can be absorbed if choosing one point per $D_i$ suffices to pierce $\mathcal X$. If absorption fails then some at most $h_{d-1}(m)$ members of $\mathcal X$ have no common point in any $D_i$.

Indeed $v$ lies outside every $D_i$ in this case. In each coordinate choose a hyperplane strictly separating $v$ from $D_i$, and project each $A\cap D_i$ centrally from $v$ to this hyperplane. The images are compact convex sets, possibly empty, since central projection on the relevant half-space takes segments to segments. If a direction belongs to several images in coordinate $i$, the first point of $D_i$ on that ray belongs to all the associated $A$ by convexity and $v\in A$. This point depends only on the direction and $D_i$. Hence both common intersections within a coordinate and simultaneous piercing by one point per coordinate lift back to $D_i$. Apply Kaiser–Rabinovich in dimension $d-1$.

This gives the following refinement of [Keller, Proposition 1](https://arxiv.org/pdf/2611.40068v2#page=5). For $p>q\ge2d+1$ and $q\ge 2h_{d-1}(p-q)+d+1$, every $(p,q)$ family either has the $(p-d-1,q-d)$ property or satisfies $\tau\le t$.

Here is the deduction. If the shifted property fails choose $S$ of size $p-d-1$ containing no intersecting $(q-d)$-tuple. Adjoining any $d+1$ other members shows those $d+1$ intersect and $S$ has an intersecting subfamily $X$ of size $q-d-1$. Thus $Y=\mathcal F\setminus S$ intersects by Helly. If two of the $m=p-q$ members of $S\setminus X$ intersect, pair them to get the result. Otherwise use these members as the disjoint $D_i$. It suffices if $X\cup Y$ intersects or if either $X$ or $Y$ can be absorbed. If all three options fail, take a nonintersecting Helly witness in $X\cup Y$ of size at most $d+1$ and a failed-absorption witness from each of $X,Y$ as above. Their union has size at most $q$. Enlarge it within $X\cup Y$ to size $q$, and adjoin all $D_i$. An intersecting $q$-tuple uses exactly one $D_i$, so misses just one of the enlarged $q$ members. It contains one whole failed-absorption witness, a contradiction.

## 3. The threshold

For clarity, two elementary facts used in [Keller, Lemmas 1–2](https://arxiv.org/pdf/2611.40068v2#page=5) are recorded here.

1. If $\varepsilon p\ge q$, then $f_d(\varepsilon)\le\mathrm{HD}_d(p,q)$. Use the family of convex hulls of all $\lceil\varepsilon |X|\rceil$-element submultisets of $X$. If there are at least $p$ distinct hulls, averaging incidences over $X$ gives the property, and otherwise one can add distinct large balls containing every hull until the same argument applies. This proves the lower side of (1).
2. For integers $1\le m\le p$ one has $m u(m)\le 2p u(p)$. Indeed $f_d(\varepsilon/k)\ge k f_d(\varepsilon)$ by placing $k$ translated and scaled copies of one extremal point multiset in disjoint balls and using the heavy hulls inside each ball. Such a multiset exists by finiteness and integrality of the worst-case bound. Set $k=\lceil p/m\rceil$. For any $\delta>u(p)$ with $k\delta\le1$, this gives $f_d(k\delta)\le p/k\le m$. If $k\delta>1$ use $u(m)\le1$. Let $\delta$ decrease to $u(p)$.

Also
$$
            p u(p)\ge c'_d (\log_2 p)^{d-1}
            \tag{3}
$$
for all large $p$, by the [Bukh–Matoušek–Nivasch weak-net lower bound](https://arxiv.org/abs/0812.5039). Substitute a sufficiently small constant times $(\log_2 p)^{d-1}/p$ into their $\Omega_d(\varepsilon^{-1}\log^{d-1}(1/\varepsilon))$ estimate. The classical weak-net theorem ensures $u(p)\to0$.

Define $U(p)=\max_{1\le m\le p}m u(m)$ over integers and
$$
                   H(p)=K U(p)+A\log_2 p.
$$
Choose $A$ with $A\log_2(1/(1-1/(4d)))\ge d+1$. We prove by strong induction that $q\ge H(p)$ implies $\tau\le t$ for a sufficiently large fixed $K$ depending on $d$. All lower size cutoffs below can be imposed before a final increase of $K$, which makes the remaining bounded initial range vacuous.

We can assume $q\le (d-1)p/d+1$ by the classical Hadwiger–Debrunner theorem, so $t\ge p/d$. For large $K$, (3) ensures $q\ge2d+1$, $q\ge\log_2 p$, and $q\ge2h_{d-1}(p-q)+d+1$. It also ensures $4p/q+1\le p/(16d)$ for large $p$. Let $m_0=\lfloor p/(16d)\rfloor$. Since $u(m_0)\le U(p)/m_0$, taking $K$ large gives
$$
                c_d q/p>u(m_0),\qquad
                f_d(c_d q/p)\le p/(16d),
$$
where $c_d$ is the small constant from (2). If $\nu<t/4$, (2) now gives $\tau\le 5t/8+t/8<t$.

Suppose $\nu\ge t/4$. By Section 2 we are done unless the family has the shifted property with parameters $p-d-1,q-d$. Remove a packing of maximum size $\nu$ and let
$$
             P=p-d-1-\nu,\qquad Q=q-d-1 .
$$
The shifted property gives $\nu\le(p-d-1)-(q-d)+1=p-q$. Indeed any $p-q+1$ disjoint sets could be extended to $p-d-1$ members of depth at most $q-d-1$, a contradiction. Thus the packing fits inside such a subfamily. As at most one packing member can occur in an intersecting tuple, the remaining family has the $(P,Q)$ property. In particular $P\ge Q$. We may assume $q\ge2d+2$ so $Q\ge d+1$. Now $P\le (1-1/(4d))p$. Monotonicity of $U$ and the choice of $A$ give $H(P)\le H(p)-(d+1)\le Q$. The inductive bound plus one point for each removed set costs
$$
                    \nu+P-Q+1 = p-q+1 .
$$
This proves the induction. The bounds $U(p)\le2p u(p)$ and (3) prove (1), including the effect of rounding the threshold to an integer.

## 4. Near-extremal families

In the nonclassical range $q\le(d-1)p/d+1$ assume $q/(p u(p))\to\infty$. For each fixed $0<\delta<1$, the estimate $u(\lfloor\delta p\rfloor)\le2pu(p)/\lfloor\delta p\rfloor$ gives $f_d(c_d q/p)\le\delta p$ eventually. Thus (2) gives
$$
                  \tau\le(t-1+\nu)/2+o(t).
$$
In particular $\tau\ge t-o(t)$ forces $\nu\ge t-o(t)$. A near-maximal piercing requirement far above the transition must come with a nearly equally large disjoint packing. This does not specify the constant in the threshold, the exact weak-net function or the remaining individual Hadwiger–Debrunner numbers.
