# A series for the Witsenhausen value and a convergent selection of optimal controllers

**Audited revision, 15 December 2026.** See the [assessment of earlier claims](WReview.md) and the [faster precision bound](WPrecision.md).

## 1. Problem and form of the answer

Consider [ProofAtlas 359, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), using the convention of the [cited lecture slide](https://people.seas.harvard.edu/~ho/DEDS/OO/Lecture4/Slide01.html). Let $U,V$ be independent standard real Gaussians, $X=\sigma U$, $\sigma>0$, $k>0$. Write $f$ for the first **state** and $g$ for the second **estimate**. Minimize over measurable policies

$$
 J(f,g)=\mathbb E\left[k(f(X)-X)^2+(f(X)-g(f(X)+V))^2\right].
$$

Where another convention uses weight $k_0^2$, set $k=k_0^2$. If $\sigma=0$ and $k>0$, zero controls attain zero and the visited actions must vanish almost surely. If $k=0$, the minimum is zero and the optimal pairs have $f(X)=d$ almost surely and $g(y)=d$ for almost every $y$, for an arbitrary constant $d$. Indeed, conditional on almost every state value $t$, zero loss requires $g(t+V)=t$ almost surely. Translates of Gaussian noise all have strictly positive densities, so two different such values are impossible. For a negative weight the cost is unbounded below by using matching constant states and estimates of growing magnitude.

**Theorem.** The finite rules below give rational numbers $v_p$ and policies $(f_p,g_p)$ for $p=1,2,\ldots$ such that, writing $J_*$ for the infimum,

$$
 |v_p-J_*|\le 2^{-p},\qquad J(f_p,g_p)\le J_*+2^{-p}.
$$

The exact answer in series and limit form is

$$
 J_*=v_1+\sum_{p=1}^\infty(v_{p+1}-v_p),\qquad
 (u_1^*(x),u_2^*(y))=\left(\lim_p f_p(x)-x,\ -\lim_p g_p(y)\right).
$$

The series converges absolutely. The first limit exists outside a countable set, where one may use the lower limit instead. The second converges locally uniformly. Both controls converge in mean square on actual runs coupled by the same $U,V$. A binary tree specified by finite tests describes all optimal pairs up to null sets. One explicit choice is made without assuming uniqueness or taking an unspecified subsequence.

For fixed positive rational parameters, each term and policy description takes $2^{O_{k,\sigma}(p^2)}$ bit operations or fewer. The search is large and unsuited to practical benchmark evaluation. The value and excess loss have error bounds at each step. We leave open a closed formula and a uniform effective rate of convergence to one particular optimizer.

Starting points include [Wu and Verdú](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf) on optimal transport and [Saldi, Yüksel and Linder](https://arxiv.org/abs/1511.04657) on finite approximation. See also [Lu and Li](https://arxiv.org/abs/2610.25853) on the linear region. We apply the finite observation method of *The real complexity of adaptive observation* to an infinite policy description and the revision method of *Exact costs of revising Boolean answers in integral dynamics* to stabilize each prefix.

## 2. A compact description that loses no optima

Fix integers $B\ge 2+2\sigma$, $H\ge 2+2\sigma+2\sigma^2$. Define

$$
 L(y)=2|y|+B,\quad b(y)=e^{-H(1+|y|)},\quad D=8+2B^2.
$$

Given $c=(c_0,c_1,\dots)\in[-1,1]^{\mathbb N_0}$, put

$$
 d_0=1,\quad d_j=(4/\lceil\sqrt j\rceil)^j\quad(j\ge1),\qquad
 A_c(z)=\sum_{j\ge0}d_jc_jz^j,\qquad
 g_c(y)=\operatorname{clip}_{[-L(y),L(y)]}
 \frac{A_c'(y)}{\max(b(y), A_c(y))}.
$$

The weights ensure entire convergence even for codes unrelated to probability laws. Coordinatewise convergence gives locally uniform convergence of decoders.

The zero pair costs $k\sigma^2$. For any pair doing at least as well, $F=f(X)$ satisfies $\|F\|_2\le2\sigma$. Its best decoder is the posterior mean, unique almost everywhere by squared loss. It has the above code with

$$
 d_j c_j=\mathbb E[e^{-F^2/2}F^j]/j!.
$$

Maximizing the integrand in absolute value and using $j!\ge(j/e)^j$ bounds the coefficient by $(\sqrt e/\sqrt j)^j$ for $j\ge1$. Gaussian convolution gives the ratio $A_c'/A_c$ and Jensen gives $A_c(y)\ge\exp(-2\sigma |y|-2\sigma^2)\ge b(y)$. Under the posterior at $y$, the expected squared residual $(F-y)^2$ is at most its prior expectation, since the weight $\exp(-(F-y)^2/2)$ decreases with the squared residual. By Cauchy–Schwarz the posterior mean is bounded by $2|y|+2\sigma$. Thus both safeguards leave this decoder unchanged.

For any code set

$$
 R_c(t)=\mathbb E(t-g_c(t+V))^2,\quad
 Q_c(x,t)=k(t-x)^2+R_c(t),\quad
 M(c)=\mathbb E\min_t Q_c(X,t).
$$

Comparison with $t=0$ gives $\min_t Q_c(x,t)\le kx^2+D$ and every minimizer satisfies

$$
 |t|\le 2|x|+\sqrt{D/k}.
$$

The minimum exists by continuity and coercivity. Minimizers are ordered as $x$ increases, by adding the two optimality inequalities. The smallest choice is measurable, and the open intervals from the smallest to largest choices at ties are disjoint. Thus ties occur at most countably often. For codes converging coordinatewise, risks converge uniformly on bounded $t$ by the common linear envelope and Gaussian tails. The minimum also converges and $M$ is continuous by dominated convergence. Compactness of the code cube gives a minimizing code. Its value is $J_*$ by the posterior argument. Every optimal pair agrees almost everywhere with one obtained this way, since both best responses are forced almost everywhere and the second observation has positive density everywhere.

## 3. How many coefficients suffice?

Use rational comparisons for rational parameters. For definiteness take the least adequate integers in the successive bounds. For dyadic approximations use the left endpoint of a certified enclosure at the first working precision, clipped to zero for nonnegative data, refining until the required error is strict. With arbitrary real parameters take certified rational enclosures of the inputs and use slack in all bounds. For an unrestricted integer choose one in the open interval of length two above the lower bound. For an even cutoff search the even integers directly. Run strict feasibility tests for candidate cutoffs in parallel with increasing precision and retain the first certified choice with ties resolved by smallest index. This avoids deciding equality of reals at an integer boundary. The finite procedures then use arbitrarily precise input approximations.

At precision $p$ put $\eta=2^{-p}/32$. Choose an even integer $R\ge2$, and integers

$$
 T>2\sigma R+\sqrt{D/k}+1,\qquad S=T+R,\qquad W=3T+2R+B+1.
$$

Take $T$ within two units above the right hand side. Increase $R$ until

$$
 (3k\sigma^2+2D+54T^2+6B^2+36)2^{-R^2/4}<\eta .
$$

This needs $R=O(\sqrt{p+1})$ for fixed parameters. For a standard normal $Z$ the tail probability beyond $R$ is at most $2e^{-R^2/4}$ and the tail second moment at most $3e^{-R^2/4}$ by Cauchy–Schwarz and the Gaussian tail bound. Outside $|U|\le R$ use $t=0$. Inside, restrict to $|t|\le T$ and omit $|V|>R$ from the second loss. The integrand of that loss is bounded by $27T^2+12V^2+3B^2$. The total omitted loss is less than $\eta$ for any such actions, counting the entire outer $U$ tail. The restricted truncated minimum is within $\eta$ of $M(c)$, since the full minimizer lies within the allowed action interval on the interior.

Take $m\ge64(S+1)^2$. The Taylor tails after $m$, for function and derivative on $[-S,S]$, are bounded by $(m+2)2^{-m}$ each, since $d_j S^j\le2^{-j}$ for $j>m$. Bound all three norms through derivative two by

$$
 K= 1+\sum_{j=0}^{m}(j+1)^2 d_j S^j +\sum_{j>m}(j+1)^2 2^{-j}.
$$

The last sum is rational by differentiating a geometric series. We have $\log_2 K=O(S^2)$ by maximizing $j\log(4S/\sqrt j)$ and using the geometric estimate already beyond $64(S+1)^2$.

Put $b_0=2^{-2H(1+S)}$, $C=b_0^{-1}+K b_0^{-2}$. Clipped division with denominator floor magnifies errors of size $\delta$ in function and derivative by at most $C\delta$. Select $m$ and then $l$ large enough that

$$
 2WC\big(2(m+2)2^{-m}+K\,2^{1-l}\big)<\eta .
$$

First require the first term's contribution below $\eta/2$, then the second. Both indices are $O(p+1)$. Encode $c_j=-1+2\sum_{r\ge1}a_{jr}2^{-r}$ by bits. Inspect the rectangle $0\le j\le m$, $1\le r\le l$. Use the midpoint of each indicated interval and zero coefficients after $m$ as representative. Any two codes in that rectangle differ in decoder by less than $\eta/(2W)$ on $[-S,S]$. Consequently for every feasible truncated action rule, replacing a code by its representative changes expected truncated cost by less than $\eta$. The bound $W$ controls both residuals.

## 4. Finite rational tables

For each rectangle assignment let $g$ be its representative decoder. On $[-S,S]$ its Lipschitz constant is at most

$$
 G=2+K/b_0+K(K+H)/b_0^2.
$$

This follows by differencing the quotient and using the Lipschitz bounds for maximum and clipping. On the truncated box in $(u,t,v)$ consider

$$
 a(u,t)=k(t-\sigma u)^2,\qquad h(t,v)=(t-g(t+v))^2.
$$

Their sum has sup norm at most $P=k(T+\sigma R)^2+W^2$. A bound for the sum of their Lipschitz constants in the maximum metric is

$$
 E=2k(T+\sigma R)(1+\sigma)+2W(1+2G).
$$

Partition each interval for $u,t,v$ uniformly with widths at most $\rho$, using midpoints. For rational parameters take the largest dyadic power $\rho\le1$ with $4E\rho<\eta$, and the least adequate cell counts. With real parameters one can instead use a strict rational upper bound on $E$ in this choice. Use the same partition for $u,v$. At each $u$ midpoint minimize over the $t$ midpoints the table

$$
 a(u,t)+\sum_v w_v h(t,v),
$$

where $w_v$ is standard Gaussian mass of the cell. Average the minima with $u$ cell masses, leaving tail mass out. This order preserves the information restriction. There is one action for all noise cells in a row.

Use nonnegative dyadic lower approximations to each cell mass with total deficit below $\eta/(8(P+1))$ per axis. Approximate each $a,h$ within $\eta/8$ by dyadics and do all remaining arithmetic exactly. For instance with $N$ noise cells use the least integer $d\ge 0$ with $2^{-d}<\eta/(128N(P+1))$, using a strict rational upper bound for $P$ if necessary. Enclose each entry and mass to width below $2^{-d}$, round the lower endpoint down to $d$ binary places and clip at zero. Each deficit is less than $2^{1-d}$. Break ties by least index. A row score changes by less than $\eta/2$ from numeric errors. Outer weighting adds less than $\eta/8$ when applied to exact row minima. Subtract one table or measure at a time and use total mass at most one.

For any $u$ in a row and any allowed continuous action, replacing the action by its nearest grid point and both integration variables by midpoints costs at most $E\rho$. This also works in reverse for the selected grid action held constant within its row. Let $s_p$ be the computed average for this rectangle. The preceding estimates imply

* $|s_p-M(c)|\le4\eta$ for **every** code in the rectangle, by adding truncation, replacement, mesh and numerical errors.
* The representative and its selected row policy, extended by zero first state outside the grid, cost at most $s_p+3\eta$.
* For each fixed real $x$ eventually inside the grid, the selected action has full conditional loss under the representative within $4\eta$ of the conditional optimum. Here only the uniform noise tail, mesh and two row errors enter. Compare with the full minimizing action, which lies inside the grid interval.

There are $2^{(m+1)l}$ tables and $2^{O(p+1)}$ cells per axis. For rational parameters each cell calculation to the stated tolerance takes polynomially many bits and operations in $p+1$. Indeed each Gaussian mass can be enclosed by integrating the Taylor polynomial of $\exp(-z^2/2)$ with remainder bounded by $(R^2/2)^{q+1}/(q+1)!$ at degree $q$ in the exponent. Taking $q$ a sufficiently large multiple of $p+1$ suffices also after multiplying by interval length and cell count. Use the analogous bound for $b$ and standard rapidly convergent arctangent series for $\pi$. The reciprocal floor costs only $O(p+1)$ guard bits. The representative polynomial has rational coefficients of polynomial bit length. Dyadic rounding at the specified tolerances avoids long common denominators. This proves the complexity bound.

## 5. Selecting a single optimum

Let $v_p$ be the smallest table score at stage $p$. Then $|v_p-J_*|\le4\eta$. Keep the rectangle assignments with $s_p\le v_p+8\eta$. Every optimal code passes, in either expansion at dyadic boundaries. Every passing code has $M(c)\le J_*+16\eta$.

Order all bit positions by increasing $j+r$ then increasing $j$. At stage $p$ choose the lexicographically first assignment on the union of the first $p$ rectangles passing **all** stages through $p$. Set unspecified bits to zero when interpreting this assignment as an infinite string. The search is finite, nonempty, and still within the stated bound since the union fits in an $O(p+1)$ by $O(p+1)$ square. Use the current rectangle's representative decoder as $g_p$ and its selected row action at $u=x/\sigma$ as $f_p(x)$, setting $f_p=0$ off the grid. At cell boundaries take the leftmost incident cell. The cost bound follows from $4+8+3<32$ in units of $\eta$.

These infinite strings increase weakly in lexicographic order because constraints only accumulate. The first $h$ bits can change at most $2^h-1$ times. Every prefix stabilizes. The limiting string satisfies every finite test, so its code $c^*$ minimizes $M$. Conversely any string satisfying all the tests minimizes $M$ by the shrinking error bound. This proves the assertion about the full tree, where each level imposes its table constraint on the corresponding finite positions.

The representative codes converge coordinatewise to $c^*$ as $m,l$ tend to infinity. Thus $g_p\to g_{c^*}$ locally uniformly. At fixed $x$, comparison with $t=0$ and the conditional bound give

$$
 |f_p(x)|\le2|x|+\sqrt{(D+4)/k}.
$$

The bound also holds off the grid. Conditional risks converge uniformly on this compact action interval, so every cluster point minimizes the limiting conditional risk. Outside the countable tie set this gives convergence, and at ties the lower limit is a minimizer. The common linear envelopes give mean square convergence by dominated convergence, also for $g_p(f_p(X)+V)$. Finally the error bound on $v_p$ makes the displayed telescoping series absolutely convergent.

## 6. A quantitative restriction on the optimal first state

In the monotone representative the number of jumps on $[-r,r]$ is $O_{k,\sigma}(1+r^2)$, uniformly over all optima. Away from at most that many exceptional points the first state is locally real analytic.

Indeed set $P_c(t)=kt^2+R_c(t)$. Extend the risk to an entire function by integrating $(z-g_c(y))^2$ against $(2\pi)^{-1/2}\exp(-(y-z)^2/2)$ over real $y$. The linear envelope gives a bound $C_1(1+|z|^2)\exp(|z|^2/2)$ for $P_c$, uniformly in $c$, by centering at $\operatorname{Re} z$. Cauchy's estimate on unit circles bounds its second derivative similarly with radius increased by one.

Fix $a>\sqrt{2D/k}$. The centered second difference at $0$ with step $a$ is at least $2ka^2-2D>ka^2$. Hence some $s\in[-a,a]$ has $P_c''(s)\ge k$, by the triangular integral formula. Put $b=1+a+2r+\sqrt{D/k}$. Jensen's disk formula at $s$ with outer radius $2b$ bounds the number of zeros of $P_c''$ within distance $b$ by

$$
 \frac{\log\max_{|z-s|\le 2b}|P_c''(z)|-\log k}{\log 2}=O_{k,\sigma}(1+r^2).
$$

Every jump spans a disjoint open interval of state values with endpoint derivatives $P_c'=2kx$ at the jump input $x$. Both limiting endpoints minimize by continuity and the common action bound. Rolle's theorem charges a distinct zero to each jump. At a unique minimizer with nonzero second derivative the analytic implicit function theorem applies, since nearby minimizing actions converge to it. The remaining unique but degenerate minima are themselves zeros, with input determined by $P_c'/2k$. This proves the bound. It permits infinitely many jumps escaping to infinity.

This is a proposed constructive answer in the sense of the series and strategy limits above. The table sizes, the lack of a stabilization time for the selected prefix, and the distinction between exact limits and closed forms matter when evaluating that answer.


## 7. Certified approximations along every optimal path

There is a stronger guarantee if one keeps all the passing assignments. For every exact optimum, at every stage there is a surviving table whose actions approximate those of that optimum with an explicit error. Along the string for the optimum no discovery of a stabilization time is necessary.

Fix an optimal code and take the representative $g_p'$ and row policy $f_p'$ of its stage rectangle. Use the monotone pointwise minimizing representative $f$ and the continuous posterior decoder $g$ of the exact optimal pair, including at null inputs. On $|x|\le\sigma R$, $f_p'(x)$ is within $8\eta$ of minimizing $Q_c(x,\cdot)$ in loss. Indeed apply the conditional row comparison and change the decoder at the two actions, using the uniform truncated comparison and the omitted Gaussian tail. Put $h=\sqrt{\eta/k}$. Comparing the action at $x$ with the exact minimizing actions at $x\pm h$ and cancelling the common risk terms gives

$$
 f(x-h)-4h\le f_p'(x)\le f(x+h)+4h .
$$

For example subtract optimality of $f(x+h)$ against $f_p'(x)$ at $x+h$ from the approximate comparison at $x$ to obtain $2kh(f_p'(x)-f(x+h))\le 8\eta$.

Put $A=2(\sigma R+h)+\sqrt{D/k}+2$. On this central interval all three state functions in the sandwich are bounded in absolute value by $A$, using also the grid bound $T$ if necessary by increasing $A$ to $\max(A,T)$. Integrating $f(x+h)-f(x-h)$ over the interval gives at most $4Ah$ by translation. The density of $X$ is at most $1/\sigma$. Hence

$$
 \mathbb E|f_p'(X)-f(X)|^2\le
 \mathcal E_p=2A(4Ah/\sigma+4h)+(24\sigma^2+4D/k)2^{-R^2/4}.
$$

The outer term follows from $f_p'=0$ there. The bound is also the squared first-control error.

For the second action, optimality forces $g$ to equal its posterior mean everywhere by continuity and positive output density. Its derivative is the posterior variance, by differentiating the Gaussian ratio, and so is bounded by $(|y|+2\sigma)^2$ by the residual estimate of Section 2. On $|U|,|V|\le R$ both second inputs lie in $[-S,S]$. There the mean squared contribution of the difference between second actions is at most

$$
 2(\eta/(2W))^2+2(S+2\sigma)^4\mathcal E_p .
$$

For the complement let $Z=4\sigma |U|+2\sqrt{(D+4)/k}+2|V|+B$. Both actions have magnitude at most $Z$ by the conditional comparison and the linear envelopes. Add at most $8(\mathbb E Z^4)^{1/2}2^{-R^2/8}$ by Cauchy–Schwarz and the union bound. Thus the finite list contains approximations with effective mean square errors tending to zero for **each** optimum. Extra entries can survive at finite depth. Only paths satisfying all tests characterize actual optima.


**Corollary under uniqueness.** For computable positive parameters, if the optimal pair is essentially unique, the exact pair is computable in the mean square sense on coupled runs, without a supplied isolation margin.

Indeed every sequence chosen from the finite surviving lists converges to that pair in this metric. Otherwise extract a coordinatewise converging subsequence of representative codes. Its limit minimizes $M$ by the cost bounds and continuity. The conditional row argument of Section 5 gives mean square convergence along this subsequence, contradicting uniqueness and the assumed failure. Hence the list diameters tend to zero. Distances within a finite list are computable. Truncate $U,V$ with the common envelope $Z$ above, subdivide at all row boundaries, and integrate on the resulting compact boxes by the decoder Lipschitz bounds, enlarging the compact interval in Section 4 if needed. Boundary curves of the rows have Gaussian measure zero. For an assigned tolerance, search in parallel over levels and precisions until the certified covering radius from Section 7 plus an upper bound on the list diameter is below tolerance. Any entry at that level then suffices. This argument does not assume uniqueness for the general series theorem.
