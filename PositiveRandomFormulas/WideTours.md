# Directed orders over an arbitrary fixed positive range

**Theorem 5.** For each fixed $B>1$ the Hamilton path and directed tour conclusions of [Theorem 4](Tours.md) hold on $[1,B]$. More precisely there is $1<p\le2$ depending only on $B$ and an input-independent distribution of homogeneous, syntactically multilinear, nonnegative formulas of polynomial size and logarithmic depth with
$$
\mathbb E Z=P,\qquad \mathbb E Z^p\le 2P^p
$$
at each input in the box. Polynomial size and polynomial dependence on inverse error in the one-output-division result continue to hold. We do not claim bounded relative variance for this construction in the wider range.

Use the same ordered path sum $P$ with left and right boundary factors as in Theorem 4. We retain its balanced split, random boundary vertices $i,j$ and unbiased one-step estimate $Y$. The essential issue is that an unlikely set of first-half vertices under a uniform order may be much more likely under the weighted order.

## 1. A density upper bound

We use the doubly stochastic permanent estimate of McCullagh in the form proved in [Divoux and Wang, Proposition 3.1](https://arxiv.org/pdf/2610.23755#page=8). For $D=J+E$ scaled to row and column sums $m$, with all entries between two fixed positive constants,
$$
m!\le \operatorname{per}(D)\le C_B m!.
$$
For the upper bound apply their proposition to $D/m$. The deviations $E/m$ have entries $O_B(1/m)$ and bounded Frobenius norm. If $D_{ij}\ge\lambda>0$ with $\lambda<1$, then $D/m$ is the sum of $\lambda J/m$ and $1-\lambda$ times a doubly stochastic matrix. The latter matrix contracts Euclidean norm by Jensen, hence $\|E/m\|_{\rm op}\le1-\lambda$. The determinant factor is bounded since $-\log(1-s^2)\le C_\lambda s^2$ for the singular values $s$ in this interval. The lower bound is van der Waerden's. Finitely many smaller orders can be absorbed into the constants.

Thus the scaling, Jensen and cycle-opening comparisons in Sections 1–2 of Theorem 4 give the same estimates (2) there with constants depending on $B$, on the full matrix and its principal blocks. Fill the diagonal by one before scaling. Write $\mu$ for the uniform law on sets $S$ of size $a=\lfloor m/2\rfloor$ and $\nu$ for the law of the first $a$ vertices as an unordered set under the weighted order. Let $b=m-a$ and $z$ be the sign vector equal to one on $S$ and minus one elsewhere. For $m\ge2$ define
$$
M=(E+E^t)/(2m),\qquad c_m=(m/4)(1/a+1/b)\le2.
$$
The endpoint comparison and block means in Theorem 4 give
$$
Y/P\le C_B\exp(c_m z^t M z),\qquad
\frac{d\nu}{d\mu}(S)=\mathbb E[Y/P\mid S]\le C_B\exp(c_m z^t M z). \tag{1}
$$
The density identity follows by summing over the two random boundary vertices. We will bound a small exponential moment of the quadratic form under $\nu$ itself.

## 2. Linear concentration under the weighted order

For every vector $f$ with $|f_i|\le L/\sqrt m$ and $L>0$ we have
$$
\nu\{|f^t z|>u L\}\le C_B\exp(-c_B u^2)\qquad(u\ge0). \tag{2}
$$
Use the original unscaled arc weights. Draw a weighted order, then independently freeze each successive edge of weight $x$ with probability $1-1/x$. The frozen edges form disjoint chains including isolated points. Given these chains, each ordering of the chains has probability proportional to its two endpoint factors. This follows by cancellation of all unfrozen arc weights. Its likelihood relative to the uniform order of chains is at most $B^2$.

For the uniform rearrangement give all chains independent fair signs, then put the positive chains first and the negative chains last, uniformly ordering each sign class. This produces a uniform order, by symmetry. Write $w$ for the signs inherited by individual vertices. To obtain $z$ from $w$ in this rearrangement one changes at most $(|\sum_i w_i|+1)/2$ signs, since only the location of the single cut changes. Hence
$$
|f^t z|\le |f^t w|+L(|\sum_i w_i|+1)/\sqrt m.
$$
It suffices to bound the two sign sums before rearrangement, when the frozen chains were obtained from the original order.

Condition now only on that original order. Along it the signs start fair. At every step they are refreshed independently to a fair sign with probability $1/x\ge1/B$, otherwise carried forward. This follows from independence of the freeze coins and chain signs. Exposing signs in order, the two values of a revealed sign change the conditional expectation of $f^t w$ by at most
$$
2(L/\sqrt m)\sum_{j\ge0}(1-1/B)^j=2BL/\sqrt m.
$$
Indeed couple the futures until the next refresh, after which they agree. The mean is zero. The bounded-increment exponential estimate in the matching proof gives subgaussian tails uniformly in the original order. The identical argument with $f_i=1/\sqrt m$ controls the other sum. Average over the original order and use the factor $B^2$ for the rearrangement. This proves (2). The two conditioning steps have different roles. The signs are generated on the frozen chains, so their sums before rearrangement depend on the chains and their signs alone.

## 3. Removing the large spectral directions

Fix a small absolute $\theta>0$ to be specified. Split $M=H+R$ spectrally, keeping in $H$ the eigenvalues with absolute value greater than $\theta$. Since $\|M\|_F=O_B(1)$, this keeps $O_{B,\theta}(1)$ eigenvalues. Each corresponding unit eigenvector $f$ has $|f_i|\le C_B/(\theta\sqrt m)$ by the eigenvector equation and the row norm bound. By (2) and a union bound,
$$
\nu\{|z^t H z|>u\}\le C_{B,\theta} e^{-c_{B,\theta}u}. \tag{3}
$$

The remainder satisfies $\|R\|_{\rm op}\le\theta$, $\|R\|_F=O_B(1)$ and $\max |R_{ij}|\le C_{B,\theta}/m$, the last by subtracting the finitely many delocalized directions. Under $\mu$ it obeys
$$
\mathbb E_\mu e^{8|z^t R z|}\le C_{B,\theta}. \tag{4}
$$
Indeed pair the vertices as in Theorem 4 and write $z=U\xi+v$. The singleton terms are bounded by the entry estimate. The matrix $U^t R U$ has Frobenius norm at most $2\|R\|_F$, operator norm at most $2\theta$ and bounded trace by the entry estimate. The [Hanson–Wright inequality](https://arxiv.org/abs/1306.2872) gives the centered quadratic form tail at $t$ bounded by
$$
2\exp\{-c\min(t^2/(4\|R\|_F^2),t/(2\theta))\}.
$$
Choose $\theta$ so $c/(2\theta)>9$. Integration above the crossover proves (4), uniformly in the pairing.

To change measure, split the event $|z^tRz|>u$ according to whether $|z^tHz|>u$. The first part is controlled by (3). For the other part use (1) and (4) to bound its $\nu$ probability by
$$
C_B e^{2u}\mathbb E_\mu[e^{2|z^t Rz|}\mathbf1_{\{|z^t Rz|>u\}}]
\le C_{B,\theta}e^{-4u}.
$$
This proves an exponential tail for $|z^t M z|$ under $\nu$. It does not require the large spectral directions to have a large exponential moment under the uniform split.

For some fixed $1<p\le2$ sufficiently close to one, (1) therefore gives
$$
\mathbb E (Y/P)^p
\le C_B^{p-1}\mathbb E_\mu\left[
\mathbb E(Y/P\mid S)e^{2(p-1)|z^t M z|}\right]
=C_B^{p-1}\mathbb E_\nu e^{2(p-1)|z^t M z|}
\le D_B.
$$

## 4. Recursion with a fractional moment

For independent identically distributed variables $X_i$ with mean $a$ and $1<p\le2$,
$$
\mathbb E\left|t^{-1}\sum_{i=1}^t X_i-a\right|^p
\le 2^p t^{1-p}\mathbb E |X_1|^p. \tag{5}
$$
Subtract independent copies inside the expectation using Jensen. The differences are independent symmetric variables, so one may multiply them by independent signs. The conditional $p$th moment of the signed sum is at most the second moment to power $p/2$, which is at most the sum of the individual absolute $p$th powers. The triangle bound on the differences proves (5).

Inductively suppose both recursive estimates have normalized $p$th moment at most two. A single repetition $X$ has mean $P$ and $\mathbb E |X/P|^p\le4D_B$ by conditional independence. Choose a fixed number $t=t(B)$ of repetitions so that $(2^p t^{1-p}4D_B)^{1/p}\le2^{1/p}-1$. Minkowski and (5) give the desired normalized moment at most two for the average. The recursion therefore has polynomial size. Final averaging gives relative error $\epsilon$ with failure probability $\delta$ using $O_B((\epsilon^{-p}/\delta)^{1/(p-1)})$ repetitions by (5) and Markov. This is polynomial for fixed $B$. The finite list and output division follow as in [Theorem 3](OneDivision.md). $\square$
