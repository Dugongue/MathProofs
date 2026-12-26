# A null set separating thick and thin sections at the same magnifications

Write $M_\sigma(r)=\sup_v \sigma([v,v+r])$ and use continuous nondecreasing Hausdorff gauges, positive off zero and zero at zero. Fix a gauge $h$. Let $\mathcal F$ be any family of probability measures on $[0,1]$ satisfying

$$
 \lim_{r\downarrow0}\sup_{\sigma\in\mathcal F} M_\sigma(r)/h(r)=0,\qquad
 \lim_{T\to\infty}\frac1{2T}\int_{-T}^T
       \sup_{\sigma\in\mathcal F}|\widehat\sigma(v)|\,dv=0.
 \tag{1}
$$

The supremum under the integral is measurable by continuity in frequency. Write $\widehat\sigma(v)=\int e^{-2\pi ivs}\,d\sigma(s)$. The second condition allows arbitrarily slow decay, and even persistent peaks on sparse sets.

Fix countably many bounded sequences $a=(a_i)$ of distinct reals and any function $G(r)\to\infty$ as $r\downarrow0$.

**Theorem.** There exist a compact null set $P\subset[-3,2]$ carrying a probability with $M(r)\le rG(r)$ for all sufficiently small $r$, and a perfect compact $C\subset[1,2]$ of packing dimension one containing $1$, with the following properties.

* For every $\sigma\in\mathcal F$, every $c\in C$ and **every** $x\in[0,1]$, the compact set
$$
 \{s\in\operatorname{supp}\sigma:x-cs\in P\}
 \tag{2}
$$
is not sigma-finite for $\mathcal H^h$. It supports a probability with interval masses $o(h(r))$ uniformly over all these choices.
* For each $\eta>0$ one compact $E\subset[0,1]$ of length greater than $1-\eta$ works for every listed sequence. Given arbitrary real numbers $z_i$, define
$$
 D(a,z)=\{s\mid\exists b\ \forall i\quad b+s a_i+z_i\in E\}.
$$
For every $c\in C$, every $x\in\mathbb R$ and every array $z$,
$$
 \mathcal H^h\{s\in D(a,z):x-cs\in P\}=0.
 \tag{3}
$$
Even eventual containment gives the same conclusion.

Thus every section (2) retains full mass for its witnessing probability after exclusion of any countable list of translated and perturbed copy conditions. The small-section statement holds for one common template and the very magnifications at which the large-section conclusion holds. The family in (1) is prescribed in advance. This does not establish the Erdős similarity conjecture for arbitrary sequences.

Compare [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on exceptional parameters, [Mattila](https://arxiv.org/abs/2310.07538) on sections, and [Elekes and Steprāns](https://arxiv.org/abs/1109.5307) on translates of a compact null set. We combine the finite label method of *Large sets of dilations with small exceptional sections under every translation* with simultaneous control of localized oscillatory integrals. All details needed here are given below.

## 1. Examples of the test family

For one atomless law the Fourier condition in (1) is automatic. Indeed the average of its squared modulus tends by dominated convergence to the mass of the diagonal for the product law, which is zero. Apply Cauchy–Schwarz. Consequently (2) is available for any one prescribed nonempty perfect compact set in $[0,1]$, even of Hausdorff dimension zero, with the gauge chosen suitably. Put an atomless probability on the set by nested binary splitting into disjoint closed intervals meeting it in their interiors, with lengths tending to zero and fair weights. Its concentration function tends to zero by compactness, so one can take a gauge tending to zero sufficiently slowly. For instance choose $r_j$ decreasing to zero with $M_\sigma(r_j)\le 4^{-j}$ and interpolate $h(r_j)=2^{-j}$ linearly. A finite list of such sets works in the same way.

There are also uncountable families in (1) with no common pointwise Fourier decay. One may start with a fixed atomless law $\tau$ and allow all convolutions $\tau*\rho$ with arbitrary probabilities $\rho$ keeping the result in $[0,1]$, since the concentration and Fourier modulus are bounded by those of $\tau$. For an example with persistent peaks take the law of $\sum_{k\ge1}\epsilon_k 3^{-k}$ for independent fair bits $\epsilon_k$. Its Fourier modulus at $3^m$ equals the positive product $\prod_{l\ge1}\cos(\pi 3^{-l})$. Alternatively one may take all laws with a given bound on concentration as in (1) and any common Fourier majorant tending to zero.

## 2. Finite masks

At a stage let $q\ge32$ be an integer and put $L=\lceil4q\log q\rceil$. Enumerate finitely many labels $r$. For all sufficiently large $n$ there are words $d_{ri}$ of length $n$ on the grid of mesh $1/q$ in $\mathbb R/\mathbb Z$ with the following property. For every grid word $v_i$, at most $L$ labels admit a grid element $w$ for which
$$
 d_{ri}\ne v_i+w\qquad(1\le i\le n).
 \tag{4}
$$
Indeed with independent uniform letters the probability that $L$ specified labels work for a specified $v$ and specified individual shifts is at most $e^{-nL/q}$. Multiply by $M^L q^{n+L}$ where $M$ is the number of labels. The bound tends to zero.

For the sequence scheduled at this stage choose a limit point $a_*$ and $n$ indices $k_i$ past the stage number so that the nonzero absolute values of $u_i=a_{k_i}-a_*$ increase with consecutive ratios at least $100q$. Choose these in reverse order. With $\|\cdot\|$ denoting distance to the nearest integer, take a smooth nonnegative periodic function $\beta$ of period one supported where $\|t\|\le1/q$ and equal to one on $\|t\|\le1/(2q)$. Form
$$
 H_r(t)=\prod_{i=1}^n\beta(u_i t-d_{ri}).
$$
This has an absolutely convergent exponential series, by twice integrating by parts for each smooth factor. Combine coincident frequencies. Its constant coefficient is positive. In fact it is the long interval mean by absolute convergence. Each interval of length $4/|u_1|$ contains a subinterval of length $1/(q|u_n|)$ on which $H_r=1$. At each frequency retain an interval of length $1/(q|u_i|)$ centered at an exact solution inside the preceding interval, possible by the ratios. Divide $H_r$ by its constant coefficient to obtain $B_r$ with constant term one.

Let $f$ be smooth nonnegative supported in $[-3,2]$. Use a smooth nonnegative partition of unity $\psi_r$ there with each function supported in an interval of length at most $\delta$, choosing the labels to index this partition before constructing the words. For $\lambda>0$ set
$$
 f_\lambda(t)= f(t)\sum_r\psi_r(t) B_r(\lambda t).
 \tag{5}
$$
These functions have a common finite supremum bound independent of $\lambda$, and their supports lie inside the old support. Each point in the new support is in some label interval with
$$
 \|\lambda u_i t-d_{ri}\|\le1/q\quad(1\le i\le n).
 \tag{6}
$$
Choose the partition with total interval length at most $20$, for instance by overlapping intervals of length $\delta\le1$ with step $\delta/2$. Hence using just the first constraint the new support has length at most $40/q+O(M/(\lambda |u_1|))$.

## 3. Frequency selection

For any finite list of continuous tests $g$ on $[0,1]$, any finite list of $c\in[1,2]$, and any $\epsilon>0$, arbitrarily large $\lambda$ satisfy simultaneously
$$
 \sup_{x\in[0,1],\,\sigma\in\mathcal F}
 \left|\int g(s)(f_\lambda-f)(x-cs)\,d\sigma(s)\right|
 <\epsilon .
 \tag{7}
$$
Moreover the same bounds hold in sufficiently small closed relative neighborhoods of all the listed $c$. We may also make $\int_J(f_\lambda-f)$ arbitrarily small for finitely many intervals $J$.

Indeed truncate the absolutely convergent series of each $B_r-1$ with arbitrarily small uniform error. Each remaining term has a nonzero real frequency $b$. Apart from a factor of modulus one its integral uses the oscillation $e^{-2\pi i\lambda b c s}$ against $\sigma$ with multiplier $g(s) f(x-cs)\psi_r(x-cs)$. Approximate this multiplier uniformly on the square by finite sums of continuous functions of $x$ times real-frequency characters in $s$, by Stone–Weierstrass. For a term with character frequency $v$, the resulting Fourier factor is bounded by $\sup_{\sigma\in\mathcal F}|\widehat\sigma(\lambda b c-v)|$, whose average over $[T,2T]$ in $\lambda$ tends to zero by (1). The sum of all finitely many such errors is therefore small at a common, arbitrarily large $\lambda$. Continuity with a uniform modulus for the integrands at this fixed $\lambda$ gives the neighborhoods. The interval assertion follows by the same truncation and the Riemann–Lebesgue lemma as $\lambda\to\infty$.

## 4. Simultaneous choices

Begin with $C_0=[1,2]$ and a smooth function $0\le f_0\le1$ supported in $[-3,2]$ and equal to one on $[-2,1]$. At stage $j\ge1$ choose in each component of $C_{j-1}$ finitely many points spaced at least $d_j$ apart, including its old marked point ($1$ initially). Choose $d_j<2^{-j}$ so small that every component admits at least $\max(2,d_j^{-1+1/j})$ such points. Denote the full finite set by $V_j$.

Choose an integer $q\ge2^{j+6}|V_j|$, then $\delta<1/j$ with $L h(\delta)<2^{-j}$. Schedule every sequence infinitely often, adding a dummy sequence if necessary. Prepare (5) with $f=f_{j-1}$. Write $B\ge1$ for a uniform supremum bound on both functions before choosing $\lambda$.

Use $e_j=2^{-j-3}$. We claim we can choose $f_j=f_\lambda$ with $\lambda>1$ and new support of length at most $41/q$ satisfying
$$
 \left|\int_{J}(f_j-f_{j-1})(x-cs)\,d\sigma(s)\right|
 \le e_j h(|J|)
 \tag{8}
$$
for every closed interval $J\subset[0,1]$ of positive length, every $x\in[0,1]$, $\sigma\in\mathcal F$, and all $c$ in small relative neighborhoods of $V_j$. Also require the bound $e_j$ for $J=[0,1]$ and
$$
 \left|\int_I(f_j-f_{j-1})\,dt\right|
 \le e_j W(|I|)
 \tag{9}
$$
for every closed interval $I\subset[-3,2]$, $|I|>0$, where $W(r)=r\max(1,\min(G(r),r^{-1/2}))$ for $r\le1$ and $W(r)=1$ above one. Require the bound $e_j$ also for the total integral.

For sufficiently short intervals both inequalities already hold by $2B M_\sigma(r)=o(h(r))$ uniformly and $2Br=o(W(r))$. For the remaining lengths the tolerances are bounded below by a positive number. Approximate all interval indicators by a finite list of continuous tests, with errors uniformly small in $L^1(\sigma)$ and $L^1(dt)$ on the respective domains. This follows by rounding endpoints to a fine mesh and smoothing within one mesh step, using uniform atomlessness from (1). For (9) the finite rounded intervals themselves suffice. Apply (7) and its interval assertion to this finite list with errors small enough to absorb the approximations using $2B$. This proves the claim.

Form $C_j$ from disjoint nondegenerate closed intervals in $C_{j-1}$, one containing each new marked point $v\in V_j$, within the neighborhoods of validity above. Make their lengths at most $2^{-j}$ and so small that
$$
 \lambda |v-c|\max_i |u_i|\le1/(jq)
 \tag{10}
$$
throughout the interval marked by $v$. This ends the stage.

## 5. The two section bounds

Set $C=\bigcap_j C_j$, $P=\bigcap_j\operatorname{supp} f_j$. The supports are nested, so $P$ is compact null. The set $C$ is perfect and retains every marked point. Every nonempty relatively open part contains the descendants of a component, hence has upper box dimension one by the separated sets at scales $d_j$. By the countable-cover characterization of packing dimension this gives packing dimension one. Indeed in every countable cover by bounded sets, one closure contains a relatively open part by Baire, and taking closure preserves upper box dimension.

A subsequential weak limit of $f_j(t)\,dt$ is supported on $P$ with mass at least $3-\sum_j e_j>2$. The interval bound $r+W(r)\sum_j e_j$ passes to open intervals by weak convergence, applying (9) on their closures. For closed intervals one may instead first deduce atomlessness by shrinking open intervals, since $W(r)\le\sqrt r$ for small $r$, and then use convergence on continuity sets. The same argument applies at the outer endpoints using relative intervals. After normalization this gives the required bound $rG(r)$ for sufficiently small $r$.

For fixed $x\in[0,1]$, $c\in C$ and $\sigma\in\mathcal F$, take a subsequential weak limit of $f_j(x-cs)\,d\sigma(s)$. Its mass is between $1-\sum e_j$ and $1+\sum e_j$ since $x-cs\in[-2,1]$, and it is supported on (2) by nesting. For each $k$ the mass of a relative open interval in $[0,1]$ of length $r$ is at most
$$
 \|f_k\|_\infty M_\sigma(r)+h(r)\sum_{j>k} e_j
$$
by (8) and weak convergence. Divide by $h(r)$, let $r$ decrease to zero, then let $k$ tend to infinity. This gives uniform $o(h(r))$, also for closed intervals by atomlessness. Normalization preserves this estimate. Every set of finite $\mathcal H^h$ measure therefore has zero outer mass by covering, proving the first assertion.

Finally remove from $[0,1]$ the relatively open tests
$$
 \|\lambda v y\|<4/q\qquad(v\in V_j)
$$
at all sufficiently late stages, with the data of that stage. Their total cost per stage is at most $16|V_j|/q$ by counting periods, so the remaining compact $E$ has the required length.

Fix a sequence, an array, $x\in\mathbb R$ and $c\in C$. At a stage assigned to that sequence let $v$ mark the component containing $c$. For $t=x-cs\in P$ choose a label satisfying (6). For $|s|\le j$ we have
$$
 \lambda v (b+s a_{k_i}+z_{k_i})
 = \lambda v(b+s a_*)+\lambda v z_{k_i}
   +\lambda u_i x-\lambda u_i t+\lambda (v-c)s u_i .
$$
Round the first term to the grid element $w$ and the sum of the next two to $v_i$. If $d_{ri}=v_i+w$, (6), (10) and rounding put the observation inside the open test. Thus simultaneous survival requires one of at most $L$ labels by (4). The exceptional label intervals in $t$ pull back to intervals of length at most $\delta$ in $s$ because $c\ge1$. Their total gauge cost at the stage is below $2^{-j}$. Eventual survival requires membership in infinitely many such covers, which proves (3) by summation. $\square$
