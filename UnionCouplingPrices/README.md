# Coupling and prices for union entropy

Use natural logarithms, $L=\ln2$, binary entropy $h$ and $\alpha=h(p)/L$. Let $X$ be a random row in a finite union-closed family of $m$ sets, with each element present with probability at most $p\le1/2$. The sharp law asks for $H(X)\le\alpha\ln m$.

We prove the law through **1/48 for every family**, and through **1/2** under either a density hypothesis or a mixed finite pricing test. In either full-range case a uniform row for $m\ge2$ must have some element of frequency at least half, since otherwise the sharp bound would be strictly below $\ln m$. These informal proofs leave the general [sharp entropy law](https://hexagonmath.org/abs/2612.07043v1) and Frankl conjecture open.

## 1. Adaptive pair coupling

We use the scalar comparison and divergence bound in [Uniform union entropy, Sections 1 and 3](../UniformUnionEntropy/README.md). For $0<p\le1/48$ put
$$
 a=1-p,\quad \ell=-\ln a\le1/47,\quad \lambda=L/\ell,\quad
 k=\lceil\lambda\rceil,\quad n=k-2,\quad d=\lambda-n\in[1,2].
$$
For any coordinate order there is a coupling of $k$ copies whose union $Y$ satisfies
$$
 H(Y)\ge L H(X)/h(p)+(L/2000)\sum_i\min(r_i,1-r_i),
 \qquad r_i=H(X_i\mid X_{<i})/h(p).
$$

At each coordinate write $V$ for the conditional probability of absence given one path's own past, $x=\mathbb E V\ge a$ and $r=\mathbb E h(V)/h(p)$. For $r>0$ choose $b\in[x,1)$ with $x h(b)/b=r h(p)$. This uses only the one-path law. The first two paths use a shared fresh uniform threshold with probability
$$
 \theta=(b^{d-1}-b)/(1-b),
$$
and independent fresh thresholds otherwise. At $r=0$ use $\theta=0$. The remaining $n$ paths run independently of each other and of the pair. All paths have the correct law. Given the histories, the probability of absence from the union is $CW$, where
$$
 C=(1-\theta)V_1V_2+\theta\min(V_1,V_2),\qquad W=\prod_{j=3}^k V_j .
$$

Since $b^{d-1}\le1-(d-1)(1-b)$, we have $\theta\le2-d$ at every step. For any two functions of the respective pair histories their absolute covariance is at most $2-d$ times the product of their standard deviations. Indeed decompose each centered function into successive conditional expectation differences along its own path. These are also differences in the joint filtration since each next bit has its own prescribed conditional law. Cross-time products have zero expectation. At a common time, conditional on both pasts, the independent part gives zero covariance and the shared part contributes at most $\theta$ times the product of conditional standard deviations by Cauchy–Schwarz. Sum using Cauchy–Schwarz and orthogonality.

### Scalar gain

For $r>0$ put $y=1-\ln b/\ln a$. Concavity gives $r\ge(a/b)(1-b)/(1-a)\ge e^{-\ell y}(1-y)$, so $1-r\le(1+\ell)y$. For $j=n,\lambda$ write
$$
 \psi_j(s)=h(s^j)/(s^{j-1}h(s)),\qquad U(s)=\ln s\ln(1-s)/h(s).
$$
Direct differentiation gives $d\ln\psi_j/d\ln s=(U(s)-U(s^j))/\ln(1/s)$ also for real $j$. The numerator is positive on $[a,1)$ since $1-s<s^j<s$ and $1/U$ is symmetric and strictly concave. For $s\le a^{0.55}$ in that interval, $1/2\le s^j\le\exp(-0.55(L-2/47))<0.70$. Hence
$$
 U(s)\ge\ln48/(1+\ln48)>0.794,\qquad U(s^j)\le U(0.70)<0.706 .
$$
Integration gives
$$
 \ln(\psi_j(b)/\psi_j(a))\ge0.088\ln(1/(1-\min(y,0.45))).
$$
Decimal logarithm bounds throughout follow by extracting powers of two and using $\ln t=2\sum_{i\ge0}v^{2i+1}/(2i+1)$ with $v=(t-1)/(t+1)$ and tail bound $2|v|^{2N+1}/((2N+1)(1-v^2))$ from $i=N$ (take $N=8$ for $1\le t\le2$). In particular $0.6931<L<0.6932$, $\ln48>3.87$, $\ln(10/7)<0.357$, $\ln(10/3)<1.205$.

When $y\ge0.45$, concavity, $\mathbb E C\ge1-2p$ and the independent scalar comparison give
$$
 \mathbb E h(CW)\ge(1-2p)(x/b)^n h(b^n)
 \ge (23/24)r h(a^n)\exp(0.088\ln(20/11)).
$$
Here $2a^n-1\le a^{-2}-1<0.044$, so $h(a^n)\ge L(1-0.044^2)$ by the entropy series. The last bound exceeds $1.005Lr$.

### Cost of the pair

For $y\le0.45$, condition on the pair and apply the scalar replacement to each reserve variable. This gives
$$
 \mathbb E h(CW)\ge (x/b)^n\mathbb E h(Z),\qquad
 Z=b^n C,\quad c=b^d,\quad z=b^n c=2^{y-1}.
$$
The reference value of $C$ at $(b,b)$ is $c$. Put $q=1-b$, $\Delta=b-x\le\ell y$, $D_i=V_i-b$ and $S=\mathbb E D_i^2$. For Bernoulli divergence $K$ direct expansion gives
$$
 \mathbb E K(V\Vert b)=\Delta\ln(1/q)/b .
$$
Pointwise $(V-b)_-^2\le bK(V\Vert b)/\ln(1/q)$ by the divergence bound in the linked proof, since $(2b-1)\ln(1/q)\le b\ln(b/q)$ by $q\ln(1/q)\ge q\ge-b\ln b$. On the positive side $(V-b)_+^2\le2q K(V\Vert b)$ by the second derivative. In particular $S\le\Delta$ since $2q\ln(1/q)/b<0.17$. Thus $\mathbb E V^2=b^2-2b\Delta+S\le b^2$, and Cauchy–Schwarz gives $\mathbb E C\le c$. Since $z\ge1/2$,
$$
 \mathbb E h(Z)=h(z)+h'(z)(\mathbb E Z-z)-\mathbb E K(Z\Vert z)
 \ge h(z)-\mathbb E K(Z\Vert z).
$$

Take $f=1.54$ for $y\le1/3$ and $f=1.88$ otherwise. Then
$$
 K(Z\Vert z)/h(z)\le c^{-2}\big[f(C-c)_-^2+3.5(C-c)_+^2\big].
$$
Indeed $K(t\Vert z)/(t-z)^2$ is convex in $t$ by the integral Taylor remainder and convexity of $1/[t(1-t)]$. On $[0,z]$ the endpoint bounds after multiplying by $z^2/h(z)$ are $-\ln(1-z)/h(z)$ and $z/[2(1-z)h(z)]$. On $[z,1]$ use $K(t\Vert z)\le(t-z)^2/[z(1-z)]$. Here $z\le0.684$, $h(z)>0.62$, $-\ln(0.316)<1.16$, and for $y\le1/3$ we have $z\le0.63$, $h(z)>0.65$, $-\ln(0.37)<1$. These entropy bounds follow from $h(z)\ge L-u^2/2-(L-1/2)u^4$ for $u=2z-1$.


For the negative deviation of the product we have
$$
 (V_1V_2-b^2)_-^2\le b^2(D_1+D_2)^2+2bq(D_1^2+D_2^2).
$$
For like signs this is immediate. For opposite signs $-u,v$ use $(bu-bv+uv)_+^2\le(bu-bv)_+^2+2bu^2v$ since $bu-bv+uv\le bu$ and $v\le q$. The covariance bound gives $\mathbb E D_1D_2\le(2-d)S+\Delta^2$. For the minimum the expected squared negative deviation is at most $2S$. By convexity and $1-\theta\le(d-1)/b$ (integrate the derivative of $t^{d-1}$),
$$
 \mathbb E[(C-c)_-^2]\le2(1+1/(4a)+2p)S+2\Delta^2\le2.60S+2\Delta^2,
$$
using $(d-1)(2-d)\le1/4$. Also $\mathbb E[(C-c)_+^2]\le4\mathbb E[(V-b)_+^2]$ by coordinatewise monotonicity and unit Lipschitz constants. Split the expectation of $K(V\Vert b)$ by sign. Since $0.17(2.60f+14)\le2.60f$, the two pointwise divergence bounds imply
$$
 \eta=\mathbb E K(Z\Vert z)/h(z)\le c^{-2}(2.60f\Delta+2f\Delta^2).
$$
As $c^2\ge a^4>0.919$ and $\Delta\le0.45/47$, this is at most $4.40\Delta$ or $5.37\Delta$ in the two respective ranges. Thus $-\ln(1-\eta)\le\eta/(1-\eta)$ is at most $4.60\ell y$ or $5.68\ell y$.

Finally
$$
 \frac{(x/b)^n h(z)}{Lr}
 =(x/a)^{n-1}(b/a)^d\frac{\psi_\lambda(b)}{\psi_\lambda(a)}.
$$
Its logarithm is at least $\ell y+0.088\ln(1/(1-y))$. Use $\ln(1/(1-y))\ge y$ in the first range and $\ge y+y^2/2\ge7y/6$ in the second. After subtracting the loss, at least $0.003y$ remains in both cases since $\ell\le1/47$. Consequently $\mathbb E h(CW)\ge Lr(1+0.003y)$ in this regime. Since $r(1-r)\ge\min(r,1-r)/2$, both regimes give the claimed increment, also trivial for $r=0$.

Conditioning each union bit on all path histories and summing proves the coupling theorem. Since $H(Y)\le\ln m$, it proves the sharp law. Equality forces every $r_i$ to be zero or one. As in Section 4 of the linked proof, the unit positions are independent bits of bias $p$, the other positions determined by them. Equality gives one family member per pattern, so the inverse projection preserves unions and maps zero to the empty set by the cap. Each point records the OR of at most one bit by the cap. This gives exactly all unions of disjoint nonempty blocks chosen independently with probability $p$, allowing unused points and zero blocks. The converse follows directly.

## 2. Missing sets and the four-fifths theorem

For either remaining theorem it suffices to work at $p_*=1-1/\sqrt2\le p<1/2$. For $0<p<p_*$, taking the union with an independent copy raises the cap to $2p-p^2\le1/2$ without reducing the entropy divided by binary entropy of the cap. Indeed the scalar comparison of Section 1 with exponent two applies since $1-s<s^2$ for $s\ge1-p$, giving the factor $h(2p-p^2)/h(p)$ by conditioning on histories. Iterate until reaching the desired range, which takes finitely many steps since the absence parameter squares. The endpoints zero and one half are immediate.

**Biased missing-set inequality.** For a proper union-closed subfamily of the cube on $N$ coordinates let $F(t)$ be the probability of missing the family under product bits of bias $t$. Then
$$
 \frac{\ln(t/F(t))}{-\ln(1-t)}
$$
is nondecreasing on $(0,1)$. Equality throughout occurs for example if exactly the sets containing a fixed point and avoiding a fixed list of other points are missing. Their complement is union-closed.

To prove this, let $A$ and $B$ sum over the coordinates the probabilities over all other bits of respectively entering and leaving the missing sets as the bit rises. Differentiating gives $F'=A-B$. A missing set has at most one immediate deletion in the family since two would generate it by union. Hence $tA\le F$. Entropy tensorization applied to the missing-set indicator gives
$$
 F\ln(1/F)\le t\ln(1/t)A+(1-t)\ln(1/(1-t))B
 \le h(t)F/t-(1-t)\ln(1/(1-t))F'.
$$
For the first inequality, split $\operatorname{Ent}(g)=\mathbb E[g\ln g]-\mathbb E[g]\ln\mathbb E[g]$ into expected one-bit entropy and entropy of the conditional mean. Iterate, bounding entropy of an average by average entropy by log-sum convexity. Each pivotal direction contributes the displayed one-bit cost. Rearranging proves the derivative assertion.

**Theorem.** If $m\ge(4/5)2^N$, the full sharp law holds. One may first discard unused coordinates and identify identical columns, operations preserving the hypotheses on the row law and all row entropies.

The full cube follows by subadditivity. Otherwise set $\delta=F(1/2)\le1/5$, $z=1-2p\in[0,\sqrt2-1]$, $s=\log_2(1/(2\delta))$. The monotonicity just proved gives
$$
 F(p)\ge p(2\delta)^{-\ln(1-p)/L}
 =\delta(1-z)(1+z)^s .
$$
Since $s\ge\log_2(5/2)>1.3$,
$$
 (1-z)(1+z)^s\ge1-z^2+0.3z(1-z)\ge1-0.58z^2
$$
by $1-z\ge\sqrt2 z$. On the other hand $1-\alpha\ge z^2/(2L)$ by the entropy series, so
$$
 1-(1-\delta)^\alpha
 \le\delta-(1-\delta)(1-\alpha)(\delta+\delta^2/2)
 \le\delta(1-0.58z^2),
$$
using $(1-\delta)(1+\delta/2)\ge0.88$. Thus $1-F(p)\le(1-\delta)^\alpha$. Comparing the law of $X$ by relative entropy with product bits of bias $p$ conditioned on membership gives
$$
 H(X)\le N h(p)+\ln(1-F(p))\le\alpha\ln m .
$$
This uses the cap for each coordinate and $\ln((1-p)/p)\ge0$. The independent union reduction finishes the proof.


## 3. A mixed pricing and transport certificate

Fix a set of markers $N$ and let $r(I)$ count rows meeting $N$ exactly in $I$. Suppose
$$
 r(I)=b(I)e^{A(I)},\qquad A(I)=\sum_j a_j\mathbf1_{G_j}(I)
$$
with $b(I)\ge0$, $a_j>0$ and finitely many increasing events $G_j$ on the marker cube. For each $j$ require nonnegative weights on ground elements totaling at most two such that each row triggering $G_j$ has weight at least one. Different events may use different weights, including on nonmarkers.

Choose marker prices $w_i\ge1$, $d=\sum_i w_i$ and $D_I=\prod_{i\in I}(2^{w_i}-1)$. Require for every intersection $E$ of events, including the whole cube for the empty intersection, that
$$
 \sum_{I\subseteq B,\ I\in E} b(I)\le\sum_{I\subseteq B,\ I\in E}D_I
 \quad(B\subseteq N),
$$
with equality at $B=N$. **Under these finite conditions the full sharp law holds.** With no events this recovers the additive [restricted-count pricing test](../DiscrepancyUnionEntropy/README.md). With $b(I)=1$ and unit prices it includes the single-bit input case of [covered fibers](../CoveredFiberEntropy/README.md).

### Proof

Let $\mu_t$ be the product law with inclusion probabilities $1-(1-t)^{w_i}$. For $p_*\le p<1/2$ and $q=p/(1-p)$ retain markers independently with probabilities $q^{w_i}$ to form $B$. Averaging the test gives
$$
 \sum_{I\in E} b(I)q^{w(I)}\le\sum_{I\in E} D_I q^{w(I)}
 \le (1+q)^d\mu_p(E),
 \qquad w(I)=\sum_{i\in I}w_i .
$$
The last step uses $(2^w-1)q^w\le(1+q)^w-1$ since $(1+x)^w-x^w$ increases weakly for $x\ge1$. For $V=\sum_j v_j\mathbf1_{G_j}$ with $v_j\ge0$, expand $e^V$ into intersections with nonnegative coefficients. This yields
$$
 \sum_I b(I)q^{w(I)}e^{V(I)}\le (1+q)^d\mathbb E_{\mu_p}e^V,
 \qquad m=2^d\mathbb E_{\mu_{1/2}}e^A
$$
by the endpoint equalities applied to $e^A$.

Write $s_j=\Pr(X\cap N\in G_j)\le2p$ by the row covers. Give each actual row of pattern $I$ reference weight $q^{w(I)}e^{\alpha V(I)-A(I)}$. The Gibbs inequality, the marginal cap and convexity of log moments give
$$
 H(X)\le d h(p)+\sum_j a_j s_j+
 \alpha\left(\ln\mathbb E_{\mu_p}e^V-\sum_j v_j s_j\right).
$$
Put $\kappa=\ln(1/p)/L$, $\phi(s)=\kappa s/(1+(\kappa-1)s)$. We have $s\le\alpha\phi(s)$ on $[0,2p]$ since $\alpha\ge4p(1-p)$ by the entropy series and $2p\kappa\ge1$ by concavity on $[1/4,1/2]$, giving $4p(1-p)\kappa-1-2p(\kappa-1)\ge0$.

Use the simultaneous transport inequality of [Variable conditional alphabets, Section 2](../UnionStability/Transport.md):
$$
 \max_Q \left[\sum_j a_j\phi(Q(G_j))-D_{\rm KL}(Q\Vert\mu_p)\right]
 \le\ln\mathbb E_{\mu_{1/2}}e^A .
$$
Here $Q$ ranges over all laws on the cube. Its maximizing law $Q_*$ has full support by the entropy slope at zero. Put $t_j=Q_*(G_j)$ and choose $v_j=a_j\phi'(t_j)$. First-order optimality gives $Q_*\propto e^V\mu_p$. The tangent inequality $a_j\phi(s_j)\le a_j\phi(t_j)+v_j(s_j-t_j)$ now bounds the right side of the Gibbs inequality by $d h(p)$ plus $\alpha$ times the transport maximum. This is at most $\alpha\ln m$. Section 2 handles smaller caps.

### Example where the separate tests fail on the specified markers

Use five markers with prices $(1,1,2,2,1)$ and two gains $\ln2$ on the events “1 or 2” and “1 and 3”. Allow a separate optional fresh bit for each true event. Each event has a cover of mass at most two.

Start with $b(I)=D_I$. For each fixed pattern on 1 and 2 shift eight units from pattern 34 to 345 on the remaining markers, changing counts 9 and 9 to 1 and 17. This moves mass upward without changing any event value, proving every required test.

To realize the residual counts, use two disjoint ordered pairs of auxiliary elements $A_0,B_0$. If neither 3 nor 4 occurs take no auxiliaries. With just 3 among them take all of $A_0$ and any initial segment of $B_0$, and interchange roles for just 4. With both take both pairs in full, allowing also any initial segment of a fresh 16-point chain if 5 occurs. The choices are closed under unions since initial segments are nested, simultaneous presence of 3 and 4 fills both pairs, and all optional triggers are increasing.

Exact counts fall from 3 at pattern 3 to 1 at pattern 34, excluding an increasing log count. The total is $32+64+112+112=320$ by the four patterns on 1 and 2. Restricted counts for the partition $\{1,3,4,5\},\{2\}$ are 144 and 3, whose product exceeds 320. Thus both separate tests fail on these markers while the mixed certificate applies. $\square$
