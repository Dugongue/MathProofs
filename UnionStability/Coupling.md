# An inverse cube root interval for the sharp union-closed entropy law

Let $\mathcal S$ be any union-closed family of $m\ge2$ distinct subsets of a finite set. Write $L=\ln2$, $a=\log_2 m$, and use entropy $H$, binary entropy $h$ and relative entropy $D$ in nats. Let $X$ have any law on $\mathcal S$, with all element frequencies at most $p\le1/2$.

**Theorem.** For an absolute constant $c>0$,

$$
p\le c\,a^{-1/3}\quad\Longrightarrow\quad H(X)\le a h(p).
$$

For positive caps in this range, after reducing $c$ if needed, equality holds exactly when the family consists of all unions of disjoint nonempty groups, chosen independently at rate $p$, ignoring unused elements. This improves the inverse square root scale for the small-frequency interval. The constant is existential. This does not establish the unrestricted bound or Frankl's conjecture.

### Idea

Rounding the ideal number of independent copies leaves a binary entropy loss of order $p^2$ at each independent bit. Instead, correlate the copies slightly at the informative steps. The kernel must preserve the entire marginal process on each subcollection when the other copies are ignored. A second difference of product densities does this. We can make the union exactly fair at the independent-bit model, even with a nonintegral ideal number of copies.

Maximal correlation controls second moments. A stopped likelihood comparison controls the posterior on all the other paths even given a rare path. The latter comparison costs order $p^3$ per informative step in expectation. To avoid multiplying a small absolute error by the number of terms in an entropy expansion, we retain only the terms before the corresponding product becomes small.

The scalar argument develops the variational method of [Sawin](https://arxiv.org/abs/2211.11504). For the entropy question see [The residual entropy curve of union-closed families](https://hexagonmath.org/abs/2612.07043v1). The common-noise comparison and stopping rule draw on the methods of [Optimal strategies and exact costs in Witsenhausen's counterexample](https://hexagonmath.org/abs/2612.02440v1) and [The arithmetic of Shannon capacity](https://hexagonmath.org/abs/2612.02558v1). No result about optimal control or graph capacities is assumed.

## 1. Scalar estimates

Suppose the theorem fails. Work along a sequence of violations of the inequality or its equality classification with $ap^3\to0$, $p>0$. We may assume $H(X)\ge a h(p)$ and exclude the indicated equality models. Thus $p\to0$. Take $k$ nearest to $L/\ln(1/(1-p))$, so $kp\to L$ and $(1-p)^k=1/2+O(p)$. All estimates below are uniform along this sequence.

For any $V\in[0,1]$ of mean $x\ge x_0=1-p$ put $d=\mathbb E h(V)$ and $r=d/h(p)\in[0,1]$. For independent copies we have, eventually, with an absolute $\gamma>0$,

$$
\mathbb E h(\prod_{j=1}^k V_j)\ge h(x_0^k)\,[r+\gamma r(1-r)]. \tag{1}
$$


For $d>0$ choose $b\in[x,1)$ with $d=xh(b)/b$, possible by concavity and strict decrease of $h(b)/b$. For fixed $0<y<1$, the ratio of derivatives of $h(yv)/v$ and $h(v)/v$ is $\ln(1-yv)/\ln(1-v)$, decreasing as a running weighted average of $y(1-u)/(1-yu)$ with weight $1/(1-u)$. Thus the first function is convex in the second. Jensen under the law reweighted by $V/x$ gives $\mathbb E h(yV)\ge x h(yb)/b$, also at the endpoints. Replacing one factor at a time by a variable on $\{0,b\}$ of mean $x$ bounds the expectation below by $(x/b)^k h(b^k)$.

Set $\psi(s)=h(s^k)/(s^{k-1}h(s))$ and $U(s)=\ln s\ln(1-s)/h(s)$. The reciprocal of $U$ equals $\int_0^1(s^t+(1-s)^t)\,dt$, strictly concave and symmetric. Differentiation gives
$$
\frac{d\ln\psi}{d\ln s}=\frac{U(s)-U(s^k)}{\ln(1/s)}.
$$
For $s\ge x_0$ the numerator is positive eventually, since $1-s<s^k<s$. For $k\ln(1/s)\ge 3L/4$ it is bounded below by an absolute positive constant, since $s^k$ stays near the middle and $s\to1$. Write $T=k\ln(1/x_0)$ and $t=k\ln(1/b)$. Integration from $x_0$ to $b$ gives $\ln(\psi(b)/\psi(x_0))\ge c_1(1-t/T)$ with absolute $c_1>0$, using $T\to L$. Concavity gives $r\ge(x_0/b)(1-b)/(1-x_0)\ge e^{-(T-t)/k}t/T$, so $1-r\le2(1-t/T)$. Multiply $d$ by $x^{k-1}\psi(b)$ to get (1). The case $d=0$ is immediate.

Fix any order of the ground set. Write $u_i$ for the conditional inclusion probability given the earlier bits, $r_i=\mathbb E h(u_i)/h(p)$ and $R=\sum r_i=H(X)/h(p)\ge a$. For independent copies, conditioning the union on all earlier input bits and applying (1) with $V=1-u_i$ gives $\ln m\ge h(x_0^k) R$. Thus the set $B=\{i:r_i\ge1/2\}$ has at most $3a$ members eventually. It is fixed in advance.

If $u\in[0,1]$, $\mathbb E u\le p$ and $\mathbb E h(u)=(1-D_0)h(p)$ then

$$
(\ln(1/p))(1-o(1))\mathbb E(u-p)^2+
h'(p)(p-\mathbb E u)\le D_0 h(p). \tag{2}
$$

Indeed the difference after subtracting the second term equals the expected divergence of a bit of bias $u$ from bias $p$. Pointwise for $u\le(\ln(1/p))^{-2}$ this divergence dominates $(u-p)^2(\ln(1/p))^2/2$ by curvature. Above this cutoff use $u\ln(u/p)-u+p\ge(1-o(1))u\ln(1/p)$ and $u\ge(u-p)^2$.


## 2. A consistent coupling with a stopping rule

We construct $k$ copies with the correct individual laws for target absence probability
$$
z=1/2.
$$
Expose all copies in parallel in the fixed order. Outside $B$ use conditionally independent updates. On $B$ write $u_j$ for the inclusion probability in copy $j$ given its own past at this step. For an incoming bit $b_j$ set
$$
D_j=\min(1,p/u_j)(b_j-u_j),
$$
using multiplier one at zero. Each path keeps its own running sum of $D_j^2$ over steps in $B$. As soon as this reaches $M=10ap+1/p$, use $D_j=0$ on that path at all subsequent steps. This does not change its conditional bit probability.

Relative to independent bits of these biases use the density
$$
1+\lambda\left[\prod_j(1-D_j)-2\prod_j(1-D_j/2)+1\right],\qquad
\lambda=\frac{z/(1-p)^k-1}{(1+p)^k-2(1+p/2)^k+1}. \tag{3}
$$
The denominator tends to $(e^{L/2}-1)^2>0$, so $\lambda=O(p)$. Since $-p\le D_j\le1$, the products are bounded by $e^{kp}$, and the density is positive eventually. Each $D_j$ has conditional mean zero under its reference bit. Integrating away any copies simply removes their factors, with the same $\lambda$. For one remaining bit the bracket vanishes. Thus the entire process on any subcollection has the same restricted update rule, depending only on that subcollection's past. When all biases equal $p$ and no path has stopped, the probability of all zeros is exactly $z$.

On one path the conditional second moment of $D_j$ is at most $p$. Since $e^x\le1+(e-1)x$ on $[0,1]$, iterating conditional expectations gives an exponential moment of the running sum bounded by $\exp(3ap(e-1))$. Thus the probability any path ever stops is at most
$$
\epsilon=k e^{-1/p}.
$$

### Two controls on the histories

At every prefix, the following hold between a single history and the tuple of all other histories.

* For any two square-integrable statistics, one of each side, their covariance in absolute value is at most $\rho=Cp^{3/2}$ times the product of their standard deviations.
* For every possible history of the single copy, the conditional law of all others differs from their marginal law by at most $\delta=o(1)$ in total variation, uniformly.

For the first claim, at each step the ratio of the joint update to the product of its two side marginals differs from one by at most $C p |D_j|$, by subtracting the two versions of (3). Its squared deviation integrated under the product is at most $C^2p^3$. Conditional Cauchy–Schwarz gives the covariance bound for this update. For the whole histories use the martingale differences of each statistic in its own history. The restriction property shows these are still martingale differences in the joint filtration. Cross terms at different times vanish. Apply the update bound and Cauchy–Schwarz over times and histories, using the sum of squared differences for each variance.

For the second claim fix a path on the single side. The likelihood ratio on the other side is the product of the same step ratios since the single path has its prescribed marginal transitions. At each step this ratio factor has conditional mean one under the marginal update of the others and second moment at most $1+C^2p^2 D_j^2$, now with $D_j$ fixed by the prescribed path. Thus the product has second moment at most $\exp(C^2p^2(M+1))=1+o(1)$. Cauchy–Schwarz proves the assertion. Both controls apply also after discarding any of the other histories.


## 3. The entropy supplied by each step

First consider $i\notin B$, with conditional absence probabilities $V_j=1-u_j$. Their individual law is that of $V$ in (1). We show that
$$
\mathbb E h(\prod_j V_j)\ge (1-o(1))\mathbb E_{\rm ind} h(\prod_j V_j) . \tag{4}
$$
The error is relative even for arbitrarily small entropy. For functions of individual histories with values in $[0,1]$, the expectation of their product is within $\delta$ of the product of expectations. To see this, remove the first factor $f$ by expanding it as $1-(1-f)$. The error relative to multiplying the remaining expectation by $\mathbb E f$ is at most $\delta(1-\mathbb E f)$ by the second control. Induct, multiplying the remaining error by $\mathbb E f$. Also, given one history, the product of factors on the other histories has expectation within $2\delta$ of its independent value.

Use the nonnegative expansion
$$
h(v)=-v\ln v+\sum_{n\ge2}\frac{v-v^n}{n(n-1)}.
$$
For the first term expand the logarithm of the product and condition on the distinguished factor. The remaining independent expectation is $x^{k-1}$, bounded away from zero, so the relative loss is $O(\delta)$. For the numerator at degree $n$ telescope from the product of the $V_j$ to that of $V_j^n$. The term with $j$ preceding factors raised to $n$ has distinguished factor $V_{j+1}-V_{j+1}^n$ and remaining independent expectation
$$
x^{k-1} w^j,\qquad w=\mathbb E[V^n]/x,\quad 0\le j<k .
$$
Retain terms while $w^j\ge\sqrt{\delta}$, using any positive upper bound $\delta=o(1)$ in the comparison. Each retained term loses at most a relative $O(\sqrt\delta)$. The discarded geometric tail is at most a fraction $\sqrt\delta$ of the independent sum by shifting it back to the first term. This proves (4), including zero summands by continuity. By (1) these steps give at least $L(r_i+c_2 r_i)$ each for a fixed $c_2>0$ eventually.

### Steps in B

For a fixed such step put $D_0=1-r_i\le1/2$, $\mu=\mathbb E u_j$, $\xi=(p-\mu)/p$, and $v=\operatorname{Var}(u_j)/p$. By (2),
$$
\xi+v\le(1+o(1))D_0 .
$$

For any identically distributed $[0,1]$ factors $A_j$ on the respective histories, of variance $\sigma^2$, the first and second moments of their product differ from the independent moments by $O(\rho k^{3/2}\sigma^2)$. Indeed, let $V_b$ be the variance of a product of the first $b$ factors. Appending a factor changes the variance from what it would be under independence of that factor and the preceding product by at most $6\rho\sigma\sqrt{V_b}$, applying the first control to the variables and their squares (squaring is 2-Lipschitz here). Thus
$$
V_{b+1}\le V_b+\sigma^2+6\rho\sigma\sqrt{V_b}.
$$
Induction gives $V_b\le2b\sigma^2$ since $\rho\sqrt k=o(1)$. In either moment telescope one factor at a time, accumulating at most $O(\rho\sigma^2\sum_{b\le k}\sqrt b)$ as claimed.

Set $P=\prod_j(1-u_j)$ and $P_0=(1-p)^k$. The error in its moments is $o(D_0)$ by the preceding estimate. Consequently
$$
\mathbb E(P-P_0)^2
=P_0^2\big(\exp(L(2\xi+v))-2\exp(L\xi)+1\big)+o(D_0)
\le \tfrac14(e^{LD_0}-1)+o(D_0).
$$
Indeed the independent moment ratios to $P_0$ and $P_0^2$ are $(1+p\xi/(1-p))^k$ and $((1+p\xi/(1-p))^2+pv/(1-p)^2)^k$. Expanding their logarithms gives errors $o(D_0)$ even as $D_0$ goes to zero. At fixed $\xi+v$ the displayed exponential difference decreases with $\xi$, since $e^{L(\xi+v)}<2$ eventually.

Write $Z_i$ for the conditional absence probability of the union given all pasts. In (3) at the all-zero outcome the bracket uses factors $1+\min(u_j,p)$ and $1+\min(u_j,p)/2$ until stopping. Comparing with constant biases $p$ by telescoping the products, one has
$$
|Z_i-z-(P-P_0)|\le C p\left(\sum_j|u_j-p|+\mathbf1_{\{\text{some path stopped}\}}\right).
$$
Its mean square is $O(p^2 k^2 pD_0+p^2\epsilon)=O(pD_0+p^2\epsilon)$ by (2). Hence by the triangle inequality in mean square,
$$
\mathbb E(Z_i-z)^2\le \tfrac14(e^{LD_0}-1)+o(D_0)+O(\epsilon), \tag{5}
$$
using for example $(s+t)^2\le(1+\sqrt p)s^2+(1+1/\sqrt p)t^2$.

At $z=1/2$, the power series of $L-h((1-u)/2)$ has coefficients $1/(2j(2j-1))$ on $u^{2j}$ summing to $L$. Thus $L-h(Z_i)\le4L(Z_i-1/2)^2$. Since $e^{LD_0}-1\le 2(\sqrt2-1)D_0$ on $[0,1/2]$, these steps supply at least $L(r_i+c_3(1-r_i))-O(\epsilon)$ for an absolute $c_3>0$ eventually.


## 4. Decoding singleton patterns

Let $Y$ be the union. Since previous output bits are functions of previous input histories, the chain rule gives
$$
aL\ge H(Y)\ge LR+c_4 J-O(a\epsilon),\qquad J=\sum_{i\notin B}r_i+\sum_{i\in B}(1-r_i)
$$
for some $c_4>0$. The stopping estimate allows $\epsilon=k\exp(-4ap-1/p)$ throughout since $10-3(e-1)>4$. As $R\ge a$, we have $J=O(a\epsilon)$, $l=|B|=a+O(a\epsilon)$ and $D(Y\|\operatorname{Unif}(\mathcal S))=O(a\epsilon)$.

The divergence of $X_B$ from independent bits of mean $p$ is at most $h(p)J$, since cross entropy is at most $lh(p)$ by the cap and entropy is at least $h(p)\sum_{i\in B}r_i$ by dropping conditioning. Missing a singleton pattern costs divergence at least $p(1-p)^{l-1}$ by conditioning the reference measure on its complement. But $a\epsilon h(p)=o(p(1-p)^{l-1})$ as $a=o(p^{-3})$, $l=a+o(1)$ and $\ln(1-p)\ge-2p$. Thus all singleton patterns occur, and likewise the empty pattern.

Choose one member above each singleton. If two share a point then at least $3\cdot2^{l-2}$ distinct unions contain it, hence its uniform frequency is at least $3/4-o(1)$. Under $Y$ it is at most $kp\to L<3/4$, impossible by Pinsker's inequality. Thus we have $l$ disjoint members. If $l$ stays bounded on a subsequence then $m=2^l$ eventually there. All patterns are realized by unions and the empty pattern, so subadditivity on $B$ suffices. Equality forces independent bits of bias $p$. The row above the empty pattern must be empty, since union with each other row leaves its pattern unchanged and thus every point of this row would occur surely. The disjoint singleton representatives therefore generate exactly the stated model. Otherwise $l\to\infty$ and the following lemma finishes the contradiction as $(m+1)/2^l\to1$.


## 5. Completion lemma

Suppose a union-closed family has $l\ge1$ disjoint nonempty members, called blocks, and after adjoining the empty set has size $M=R_0 2^l$ with $1\le R_0\le17/16$. We prove the sharp law.

In a family of $N$ tuples closed under setting any entry to a designated full value, write $j$ for the number of nonfull entries. For $y\ge1$ one has
$$
F(y)=\sum_{\rm tuples}y^j\le N^{\log_2(1+y)}.
$$
Sample proportionally to $y^j$. In each one-coordinate fiber there is one full choice and some number $b$ of alternatives. With $r=by/(1+by)$ its entropy $\ln(1+by)-r\ln y$ is at least $r((1+y)\ln(1+y)/y-\ln y)$ since $(1+x)\ln(1+x)/x$ increases. The sum of these conditional entropies is at most joint entropy $\ln F-\mathbb E[j]\ln y$. Using $\mathbb E[j]=yF'/F$ shows that $\ln F/\ln(1+y)$ is nonincreasing. Evaluate at one.

Give one point in each block mass $1/l$ and let $v(A)$ be the mass of row $A$. For $t>0$ set $q=e^{-t/l}$, $r=\log_2(1+1/q)$, $\tau=2^{1-r}=2q/(1+q)$. The generated cube contributes $(1+q)^l$ to the sum of $e^{-t v(A)}$. Partition other rows by their exact outside part when nonempty, otherwise by their first partially occupied block and its contents. All varying blocks may be completed by union. In a class of size $2^l z$ there are at least $l-1$ varying slots, so the preceding bound with $y=1/q$ gives a contribution divided by $(1+q)^l$ of at most
$$
q^{-1}z^r\le z\tau^2 ,
$$
since $z\le1/16$ and $\tau^2\le q$.

Put $B_t(x)=(1+\exp(-t/\log_2 x))^{\log_2 x}$ for $x>1$ with value one at one. The derivative of $\ln B_t$ with respect to $\ln x$ is $h(1/(1+\exp(t/\log_2 x)))/L$, increasing and at $2^l$ equal to $s=h(\tau/2)/L\ge\tau$ by concavity. Thus
$$
B_t(M)/B_t(2^l)-1\ge R_0^s-1\ge(R_0-1)s R_0^{s-1}\ge(R_0-1)\tau^2.
$$
Here $R_0^{s-1}\ge s$ by $\ln R_0\le1$ and $\ln s\le s-1$. Summing the classes proves $\sum_A e^{-t v(A)}\le B_t(M)$. Removing an adjoined empty row preserves this inequality with size decreased by one since $B_t'(x)\le B_t(x)/x\le1$. Relative entropy against the normalized summands now gives $H(X)\le\ln B_t(m)+tp$. Taking $t=a\ln((1-p)/p)$ proves the bound for interior caps, with endpoints immediate. For $0<p<1/2$ the ratio comparison is strict if $R_0>1$, since $s>\tau$. Deleting the empty row also gives strictness since $B_t'(x)<1$ at positive $t$. In the remaining case the cube is the whole family, and equality requires independent choices at the cap by subadditivity. Conversely these choices attain equality. This completes the proof.

