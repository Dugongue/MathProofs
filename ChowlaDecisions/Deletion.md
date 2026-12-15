# When do hidden renewal times preserve evidence of dependence?

Sample a stationary sequence at successive positive independent gaps, with the times hidden and the gap law known. A single complex function determines whether this experiment separates exponentially mixing sources. When separation fails, **a dependent binary source can give exactly the same trace law as independent fair signs**. The source can have finitely many hidden states, positive transitions and nonzero correlation already at lag one.

For gaps $1$ and $m$ with $m\ge 2$, the sharp threshold is particularly simple. If the long gap has probability at most $1/(m+1)$, the trace law determines **every** stationary source. Above this probability the binary counterexample applies. Under the affine Chowla hypothesis, the same distinction holds for deterministic arithmetic sampling of a class of deterministic sequences. Even a single fixed clock obtained from Liouville signs can turn a nonnormal sequence with positive adjacent correlation into a normal one.

## 1. The sampling theorem

Let $D$ be a positive integer random variable and set

$$
g(z)=\mathbb E z^D,\qquad |z|\le 1.
$$

Take a stationary process $X$ on a finite alphabet. Write $S_0=0$ and $S_k=D_1+\cdots+D_k$ for independent copies of $D$, independent of $X$. The law $T_g X$ of $(X_{S_k})_{k\ge0}$ is stationary by translation invariance and independence. It determines the two-sided stationary trace law. Equality of sources below means equality in law. No moment assumption on $D$ is needed.

Call a source exponentially mixing if for all cylinder events $A,B$ on sites $(-\infty,0]$ and $[n,\infty)$ respectively, the absolute covariance between their indicators is at most $C r^n$, for constants $C<\infty$ and $0<r<1$ depending only on the source. This is exponential strong mixing. A univalent function is a one-to-one holomorphic function.

**Theorem 1.** The following statements are equivalent.

1. $g$ is univalent on the open unit disk.
2. $T_g$ is injective on exponentially mixing sources over every finite alphabet.
3. Among stationary binary finite hidden Markov sources with positive hidden transitions, the only source having a fair independent trace is the fair independent source.

If $g$ is injective on the **closed** unit disk, $T_g$ is injective on all stationary sources. In this case every fixed input word probability can be approximated to arbitrary uniform accuracy by a finite linear combination of trace word probabilities, with coefficients independent of the source.

The open-disk criterion is exact for the indicated mixing class. We make no general necessity claim for the closed-disk condition.

### Recovering the gaps

Fix symbols $x_0,\ldots,x_k$ and write $u(n_1,\ldots,n_k)$ for the probability of seeing them at positions starting at zero with positive gaps $n_1,\ldots,n_k$. Trace probabilities at gaps $h_1,\ldots,h_k$ average $u$ independently in coordinate $i$ against the law of $S_{h_i}$. This is because the sums of gaps use disjoint sets of independent increments. Knowing contiguous trace laws suffices by marginalization.

We will repeatedly use the following approximation. For $0<R\le 1$ such that $g$ is injective on $|z|\le R$, every $z^j$, $j\ge1$, is a uniform limit there of $P(g(z))$ with $P$ a polynomial and $P(0)=0$. Indeed, $g$ is continuous up to the circle by absolute convergence. Its image of the closed disk is a closed Jordan domain by the Jordan curve theorem and the open mapping theorem. Its complement is connected. The inverse is continuous on the image and holomorphic in its interior. Apply [Mergelyan's theorem](https://encyclopediaofmath.org/wiki/Mergelyan_theorem) to the $j$th power of the inverse and subtract each approximant's value at zero.

Suppose first that $g$ is univalent on the open disk. Subtract the two candidate sources' arrays and hold all but one gap fixed, allowing the other gaps also to be averaged independently against any of the indicated laws. As a function of the free gap $n$ this difference has the form

$$
u_n=L+O(r^n),\qquad r<1,
$$

because each probability splits into left and right cylinder probabilities with error bounded uniformly by exponential mixing. The product term is independent of $n$, so averaging the other gaps preserves the estimate.

If $\mathbb E u_{S_h}=0$ for every $h\ge 1$, then $L=0$ since $S_h\ge h$. Choose $r<R<1$. On power series $F(z)=\sum_{n\ge1} f_n z^n$ continuous on the closed disk of radius $R$ and analytic inside, the functional

$$
F\longmapsto\sum_{n\ge1} f_n u_n
$$

is bounded in supremum norm by Cauchy's coefficient estimate and $\sum |u_n|R^{-n}<\infty$. It vanishes on every $g^h$, hence on every $z^j$ by the approximation. Thus $u_j=0$. Starting with equality of all sampled arrays, undo the averaging one coordinate at a time, keeping the previously recovered gaps fixed. This proves statement 2. The one-site marginal is already observed directly. Positive finite hidden transitions imply exponential mixing by coupling at a common transition of positive probability in every row, proving $2\Rightarrow3$.

If $g$ is injective on the closed disk, use a different argument. On the two-sided path space let $U$ be the unitary shift on $L^2$, let $M_i$ multiply by the indicator of symbol $x_i$ at zero, and let $\mathbf1$ be the constant function. Then

$$
u(n_1,\ldots,n_k)=\langle\mathbf1,M_0 U^{n_1} M_1\cdots U^{n_k} M_k\mathbf1\rangle.
$$

Replacing the powers by $g(U)^{h_i}$ gives the sampled array since $g(U)=\mathbb E U^D$ in operator norm. For each desired $n_i$ take the polynomial approximation above with $R=1$ and error $\delta$. The spectral theorem bounds $\|P_i(g(U))-U^{n_i}\|\le\delta$. Telescoping bounds the error after all replacements by $k\delta(1+\delta)^{k-1}$, independently of the source. Expanding the polynomials gives the asserted finite linear combinations. Taking real parts permits real coefficients. This also covers ordinary independent deletion at every survival probability $p>0$, for which $g(z)=pz/(1-(1-p)z)$.

### A collision erases all evidence of dependence

Suppose $a\ne b$, $|a|,|b|<1$ and $g(a)=g(b)$. We construct a stationary sign process for which every odd joint moment on distinct sites vanishes and every even one is

$$
\mathbb E\prod_{j=1}^{2k} X_{i_j}
=\prod_{j=1}^k c(i_{2j}-i_{2j-1}),\qquad
c(n)=\epsilon^2\operatorname{Re}\big(\overline{a-b}\,(a^n-b^n)\big),
\quad i_1<\cdots<i_{2k}.
\tag{1}
$$

Here $\epsilon>0$ will be small. In particular $c(1)=\epsilon^2|a-b|^2>0$. On sampling, the factors in (1) depend on disjoint increments. Each has expectation zero since $\mathbb E a^{S_h}=g(a)^h=g(b)^h=\mathbb E b^{S_h}$ for every $h\ge1$. All nonempty trace sign moments therefore vanish. Expanding the indicator of any trace word as a product of $(1+s_j X_{S_j})/2$ shows that the trace is exactly fair and independent.

Here are details ensuring that (1) is a genuine finite hidden Markov law. Regard $V=\mathbb C^2$ as real Euclidean space, and set

$$
T(x,y)=(ax,by),\quad v=\epsilon(a,b),\quad
u(x,y)=\epsilon\operatorname{Re}(\overline{a-b}(x-y)).
$$

On $\mathbb R\oplus V$ put $e=(1,0)$, $\ell(t,w)=t$, and

$$
A(t,w)=(t,Tw),\qquad B(t,w)=(u(w),t v),\qquad
M_s=(A+sB)/2\quad (s=\pm1).
$$

Choose a polytope $K$ contained in the closed unit ball and containing a centered ball of radius strictly greater than $\|T\|$. Such a polytope is the convex hull of a sufficiently fine finite net on the sphere, by the supporting hyperplane criterion. For all small enough $\epsilon$, both signs and every $w\in K$ have

$$
1+s u(w)>0,\qquad \frac{Tw+s v}{1+s u(w)}\in\operatorname{int}K.
$$

Indeed the norm of the quotient is at most $(\|T\|+\|v\|)/(1-\|u\|)$. Writing $w_i$ for the vertices, we can consequently choose strictly positive coefficients

$$
M_s(1,w_i)=\sum_j H_s(i,j)(1,w_j).
$$

An interior point admits positive weights on every vertex by first reserving a small weight for their barycenter. The matrix $H=H_++H_-$ is positive and row stochastic. From state $i$ output $s$ and move to $j$ with probability $H_s(i,j)$. A stationary distribution $\pi$ of $H$ has $\sum_i\pi_i(1,w_i)=e$ since the barycenter is fixed by $A$ and $\|T\|<1$. The resulting word probabilities are $\ell M_{s_n}\cdots M_{s_1}e$. This uses an emission on the transition. Equivalently, take states $(s,j)$ with transition probability from $(s,j)$ to $(s',j')$ equal to $H_{s'}(j,j')$, again strictly positive, and read the first coordinate.

Summing over an unobserved site inserts $A$, while weighting an observed site by its sign inserts $B$. Starting from $e$, two consecutive observed sites at distance $n$ give $BA^{n-1}Be=(u(T^{n-1}v),0)=c(n)e$. An unpaired final observation gives zero after applying $\ell$. This proves (1) and completes $3\Rightarrow1$ by contraposition.

**Corollary 2.** For $g(z)=(1-t)z+t z^m$, $m\ge2$, $0\le t\le1$, all stationary laws are separated precisely for $t\le 1/(m+1)$. Indeed for distinct $z,w$ in the closed disk,

$$
\left|\frac{z^m-w^m}{z-w}\right|<m.
$$

Equality would require both points to have modulus one and successive terms of the geometric sum to have equal argument, forcing $z=w$. This proves closed-disk injectivity up to and including the endpoint. Above it $g'$ has a zero in the open disk, impossible for a univalent function.

## 2. A deterministic Liouville clock

Take the following arithmetic hypothesis. For every fixed finite list of positive-slope integer affine forms with pairwise distinct rational roots, the ordinary mean of the product of their Liouville signs is zero. This is the Liouville case of `OrdinaryChowla.affine` in Vlado Vojdanovski's [Ordinary Chowla correlations of all orders](https://hexagonmath.org/2612.02033v2), revision `eb022d3b81880c295389e55757edebb56e03eb8d`, conditional on the primitive Dirichlet GRH specified there. Only fixed finite lists are used.

Let $D$ have bounded support in $\{1,\ldots,M\}$ and $\mathbb P(D=1)>0$. Use separate arithmetic tracks

$$
b_j(n)=\frac{1+\lambda(jn+1)}2,\qquad j\ge2,\quad n\ge1.
$$

Use even $j$ for the clock and odd $j$ for a source, in increasing order within each group. At time $n$, interpret the first $n$ bits of each group as a binary fraction with trailing zeros, giving $U_n,V_n$ respectively. Partition $[0,1)$ in order of increasing gap using lengths $\mathbb P(D=d)$. Let $d_n$ be the gap selected by $U_n$ using left-closed, right-open intervals. Define

$$
s_1=1,\qquad s_{k+1}=s_k+d_{s_k}.
$$

This fixes the clock independently of any choice of source. To produce a source sequence, take an arbitrary finite positive stochastic matrix $H$ and label each state by a symbol. Use $V_n$ to select the next state by intervals of lengths given by the current row of $H$, placing the same designated state first in every row. Output the label of the new state. The initial state is arbitrary. Call the resulting deterministic word $x$. An empirical law records limiting frequencies of all contiguous finite words, using every positive cutoff. Normality for signs means the empirical law is fair independent.

**Theorem 3.** Under the arithmetic hypothesis, all these words and their traces $(x_{s_k})_{k\ge1}$ have empirical laws. The following are equivalent.

* $g$ is univalent on the open unit disk.
* Equality of empirical trace laws implies equality of empirical input laws for every pair of these sources.
* For every such binary source, normality of its trace implies normality of its input.

In particular, for $D\in\{1,m\}$ with $\mathbb P(D=m)=t<1$ the threshold is exactly $1/(m+1)$. On the side above the threshold, **the same clock** reads normal signs both from $\lambda(n)$ and from an arithmetic word with strictly positive limiting adjacent correlation.

### Proof

For every finite array of distinct pairs $(j,h)$ with $h$ a nonnegative shift, the forms $j(n+h)+1$ have distinct rational roots $-h-1/j$. They also avoid the roots of $n+h'$. The arithmetic hypothesis on every nonempty subarray, followed by expansion of sign indicators, gives uniform joint bit frequencies, also jointly with any fixed window of $\lambda(n)$. Consequently every fixed finite window of $(U_n,V_n)$ has the limiting rectangle probabilities of independent uniform random numbers. First use a fixed number of leading digits, ignoring finitely many initial times. Then approximate each interval from inside and outside by dyadic intervals. Boundary error goes to zero with the mesh. In particular the growing digit convention imposes no uniformity requirement on Chowla estimates.

At an input site, the clock has a residual count from $0$ through $M-1$. A zero means sample now and set the next count to $d_n-1$, while a positive count decreases by one. A run of $M$ consecutive gap-one instructions brings every initial count to zero. Similarly any $V_n$ below the smallest entry in the designated column takes every possible source state to that designated state.

In an independent uniform two-sided driver, each reset occurs somewhere in the past almost surely. Thus starting the machines in the distant past defines stationary processes, independent between machines. The source has the stationary hidden Markov law $X$ for $H$. For any fixed window of both machines, initialize instead $L$ sites before the window. The answer can differ only if a reset is missing in the intervening $L$ sites. For the clock this probability is at most $(1-\mathbb P(D=1)^M)^{\lfloor L/M\rfloor}$, and for the source at most $(1-\min_i H(i,1))^L$ with the designated state numbered first. For each fixed $L$, all the truncated tests and reset failures are finite unions of rectangle events, so their deterministic frequencies agree with those probabilities in the limit. Sending $L$ to infinity proves joint empirical convergence for the two machines from any initial states. The same reasoning applies to the clock paired directly with $\lambda(n)$ by the joint bit frequencies above.

In the stationary model the chance of a sample at zero is positive since there is a sample in every $M$ consecutive sites. Conditional on this event, future gaps are independent with law $D$ because sampling at a site is decided before its uniform variable is read. They remain independent of $X$. A trace word of length $k$ starting at a sampled site is tested in an input window of length at most $1+(k-1)M$. Divide its joint frequency with a sample at the initial site by the positive sample frequency. This gives its probability under $T_g X$, including along cutoffs ending at the successive sample times. The empirical input law is $X$ itself.

Theorem 1 now gives the first implication, and the independent fair source belongs to the class by using a two-state matrix with both rows uniform. The binary witness in (1) belongs to this class too, by the positive matrix on states $(s,j)$. This completes the equivalence. The fair trace of $\lambda(n)$ follows from the same stationary calculation.

### A finite example using only fixed affine forms

Take $m=2$, $t=1/2$. The collision is $a=-1/4$, $b=-3/4$, since $g(a)=g(b)=-3/32$. Use the two real coordinates in the construction of (1), $\epsilon=1/16$, and four vertices $w_i=(x_i,y_i)\in\{-1,1\}^2$. Explicit transition and sign probabilities are

$$
H_s(i,j)=\frac18\left[
 (1+a x_i x_j)(1+b y_i y_j)
 +s\left(u(w_i)+v_1x_j+v_2 y_j\right)
\right].
$$

Summing over $j$ with weights $1,x_j,y_j$ gives exactly the three coordinates of $M_s(1,w_i)$. The unsigned product inside the brackets is at least $3/16$, while the perturbation is at most $2\epsilon=1/8$. Thus every transition is positive. All probabilities are multiples of $1/512$. A single clock bit and nine source bits per site therefore suffice, even with the transition label included in the state. Use the same fixed number of digits from the very first site. Under the arithmetic hypothesis the input has adjacent sign correlation $1/1024$, yet the trace assigns every length-$k$ word frequency $2^{-k}$.

## Context and limits

The motivation is the survivor-law argument in David Ganz's manuscript *The unique capacity-achieving stationary input of the binary deletion channel*. The proof here is independent of its capacity results. For related work on identifying a Markov transition matrix from observations at unknown random times, see [Barsotti, De Castro, Espinasse and Rochet](https://arxiv.org/abs/1405.0384). Here the gap law is given, the source may be non-Markovian and the observation is the full trace law. Recovery concerns the law, without a claim of recovering the individual missed symbols. The arithmetic result uses separate affine tracks and makes no assertion for arbitrary deterministic inputs correlated with the clock.
