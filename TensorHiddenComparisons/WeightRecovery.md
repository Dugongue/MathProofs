# Recovering an approximate basis from noisy weights

Fix a finite field $k=\mathbf F_q$. An unknown basis of lines $\mathcal B$ in an $n$-dimensional space $X$ gives the weight
$$
 w(s)=|\{L\in\mathcal B:s(L)\ne0\}|,\qquad s\in X^* .
$$
Suppose a polynomial-time integer statistic $r$ satisfies $|r(s)-w(s)|\le a$ everywhere, for a given nonnegative integer $a$.

**Theorem.** A deterministic procedure using $q^{O_q(a+1)}(n+1)^{O(1)}$ time finds a basis of lines missing at most $O_q(a)$ true lines. Every linear isomorphism preserving the observed statistic between two such instances carries all but $O_q(a)$ lines of the resulting basis into the other basis.

For example take contraction rank in the first position of a diagonal tensor on a basis with both other families independent. The bound allows any error whose first-position contractions have rank at most $a$. An independent first family of codimension $b$ can be completed to a basis at the cost of increasing the noise bound by $b$. The hypothesis concerns the entire dual space.

## Estimating masses by linear programming

Take $d=1024(a+1)$ for positive $a$ and $d=1$ for $a=0$. When $n<d$ return any basis. Otherwise identify vectors with polynomials of degree below $n$ in visible coordinates. For each $\beta$ in a finite extension $K/k$ of size $M$, project by $\pi_\beta(u)=u(\beta)$. Use the smallest extension with
$$
             M>10^6(n+1)^4 q^{2d+2}.
$$
For each projection solve the rational linear feasibility problem with variables $0\le z_L\le1$ on the $k$-lines in $K$,
$$
  \left|r(s\circ\pi_\beta)-\sum_L z_L{\bf1}_{s(L)\ne0}\right|\le a
                  \qquad (s\in\operatorname{Hom}_k(K,k)).
$$
Use an empty list if infeasible. When projection is injective on the union of the true lines, the projected basis indicators are feasible. All systems have size polynomial in $M$.

Fix any subspace $D$ of dimension at most $d$. Except for a fraction below $1/100$ of the choices of $\beta$, projection is injective on the union of $D$ and all true lines. Count differences in this union and use the univariate root bound. In particular no true line outside $D$ projects into its image. For every $W\le D$ at such a good choice, average the constraints first over all functionals and then over the annihilator of $\pi_\beta(W)$. Subtracting the means and comparing with the true solution gives
$$
 \left|\sum_{L\subseteq \pi_\beta(W)} z_L
            -|\{J\in\mathcal B:J\subseteq W\}|\right|
       \le E=4a/(1-1/q).
$$

## Passing to a global list

List lines of weight at least $1/2$ at each projection. There are at most $2(n+a/(1-1/q))$ by the first average. Recover the nonzero vectors whose evaluations are nonzero elements of listed lines for at least half the projections. Use the interpolation and coefficient recovery in [deterministic transporter recovery](../TensorProjectivePencils/MatchedTransport.md), with agreement $1/2$, listing all nonzero field multiples on each retained line. The displayed choice of $M$ suffices for its interpolation bound. Verify agreement directly and retain the resulting lines in a set $\mathcal C$.

Suppose $d$ true lines are missing and let $D$ be their span. At a good projection let $m$ be their aggregate weight deficit from one. The mass on other lines in the projected span is at most $m+E$. Choose $W$ by retaining each of the $d$ lines independently with probability $1/2$ and taking the span. Each other line in the projected span has support at least two, so enters with probability at most $1/4$. The estimate on $W$ gives
$$
                  d/2-E\le (d-m)/2+(m+E)/4 ,
$$
hence $m\le5E$. At most $10E$ of the $d$ lines fail the threshold at each good projection. The expected failure count is at most $10E+d/100<d/2$, contradicting their omission.

Now suppose $d$ independent spurious lines are present in $\mathcal C$. Use their span for $D$ and keep each independently with probability $p=1/8$. At most $d$ true lines are inside $D$, each supported on at least two of these coordinates. At a good projection let $m'$ be the aggregate weight on the chosen spurious basis. Then
$$
                      p m'\le p^2 d+E .
$$
Consequently the mean number passing threshold is at most $2pd+2E/p+d/100<d/2$. This contradicts the required agreement.

Take a maximal independent subset of $\mathcal C$ and complete it to a basis. The list spans dimension at least $n-d+1$ and fewer than $d$ spurious lines can be selected. For the transport assertion, two true bases compatible with the same statistic differ by $O_q(a)$ lines. Indeed the same averaging estimate applies directly on $X$ to the difference of their counts. Take the span of a random half-subset of the first basis. Each line of the second absent from the first enters this span with probability at most $1/4$ instead of $1/2$, so at most $4E$ lines differ. Pull back the second presentation and apply this argument. $\square$

## What vector queries alone can miss

A basis with just one exceptional line can still conceal a group from an oracle that takes a list of vector correspondences and returns any group element satisfying them, or reports impossibility. For a hidden nonzero $u\in\ker e_1^*$ take
$$
                H_u=\{I+c u e_1^*:c\in k\}.
$$
Only the first coordinate line can move. The oracle can always return the identity for a list consisting of equalities. A request containing $x\mapsto y$ with $x\ne y$ can succeed only for $ku=k(y-x)$. Thus along the all-negative path for these requests each query rules out at most one hidden line. Distinct hidden lines give distinct groups, so deterministic generator recovery in this model can need at least $(q^{n-1}-1)/(q-1)-1$ queries. Ordinary tensor comparisons can impose additional data, including dual constraints. This example leaves the full oracle question open.
