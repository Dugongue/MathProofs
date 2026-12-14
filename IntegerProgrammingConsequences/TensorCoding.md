# Gaussian compression with modulo side information

Let $L$ be a Euclidean lattice of rank $n$ whose Harder–Narasimhan blocks have more than one normalized covolume. Write $\mu,\sigma$ for the mean and standard deviation of the logarithms of those covolumes with rank multiplicity. Fix a real $z$ and put

$$
D=L^{\otimes m},\quad N=n^m,\quad a=m\mu+\sigma\sqrt m\,z,\quad
t=e^a,\quad \beta=1-\Phi(z)
$$

with $\Phi$ the standard normal distribution function. The source is $X\sim N(0,I_N)$. In addition to a message describing $X$, the decoder observes

$$
Y=\frac{X}{\sqrt{2\pi}\,t}\pmod{D^*}.
$$

This exact continuous side observation leaves countably many possible inputs. Its effect on optimal compression admits a simple description at exponential precision.

**Coding theorem.** Fix a rate $R>0$ in nats per dimension and a squared-error tolerance $d>0$ per dimension. Let $p_m$ be the supremum of the success probability $\Pr(\|X-\widehat X\|^2\le Nd)$ over measurable encoders with at most $\lfloor e^{NR}\rfloor$ messages and decoders using the message and $Y$. Define

$$
d_*=\beta e^{-2R/\beta},\qquad
A=d/d_*,\qquad J(u)=(u-1-\log u)/2 .
$$

Then

$$
\boxed{\begin{aligned}
\lim_{m\to\infty}-N^{-1}\log p_m
&=\begin{cases}\beta J(A)&A<1,\\0&A\ge1,\end{cases}\\
\lim_{m\to\infty}-N^{-1}\log(1-p_m)
&=\begin{cases}0&A\le1,\\\beta J(A)&A>1.\end{cases}
\end{aligned}}
$$

The minimum expected squared error per dimension tends to $d_*$. Thus the rate-distortion threshold, the reliability exponent and the strong-converse exponent are all those of an ordinary Gaussian source with $\beta N$ dimensions to leading order. For the classical memoryless Gaussian reliability function see [Ihara and Kubo](https://globals.ieice.org/en_transactions/fundamentals/10.1587/e83-a_10_1891/_p).

The underlying geometric statement is stronger than a mean-square estimate. A fraction $1-\beta$ of the coordinates, in a suitable orthogonal decomposition, can be recovered **exactly on every fixed multiple of the typical ball** with $o(N)$ additional bits. On the other coordinates, even conditioning the decoder on the entire first component cannot improve the exponents. Section 5 gives a recovery bound robust to arbitrary changes of prior with sublinear relative entropy.

## 1. Two theta bounds

Use the [tensor theta theorem](TensorTheta.md) and the [modulo observation framework](TensorModulo.md). Their inputs include [Chen and Yuan on tensor filtrations](https://arxiv.org/abs/2611.28474) and [Letwin, Reis and Rothvoss on torus entropy](https://arxiv.org/abs/2610.29238) and [lattice covering](https://hexagonmath.org/2612.01564v1).

Let $U$ be the initial primitive filtration member of $D$ comprising all log block scales below $a$, and let $S=D/U$ be its orthogonal quotient. Denote the projection to $\operatorname{span}U$ by $P$ and put $k=\operatorname{rank}S$. The input estimates we need are

$$
\frac kN=\beta+O_L(m^{-1/2}),\qquad
\log\Theta_{tU^*}(b)+\log\Theta_{S/t}(b)=O_{L,b}(N/\sqrt m)
\tag{1}
$$

for every fixed $b>0$, where $\Theta_M(b)=\sum_{v\in M}e^{-\pi\|v\|^2/b^2}$. Indeed the empirical log scale distribution of $D$ is the $m$-fold convolution of that for $L$. Berry–Esseen gives the rank estimate, and each unit interval has mass $O_L(m^{-1/2})$. The log scales of $tU^*$ are $a-a_i$ for $a_i<a$, and those of $S/t$ are $a_i-a$ for $a_i\ge a$, where $a_i$ are the log scales of $D$. For the first assertion use the reversed dual filtration, whose blocks are the duals of the original blocks by primitive lattice duality. All these new log scales are nonnegative. Apply the local bound (2) of the tensor theta theorem at $\log b$ and sum over unit intervals. Only boundedly many intervals contribute positive-part main terms and the error tails are summable. This proves (1).

## 2. Exact recovery of the first component

Write $X_1=PX$, $V=(I-P)X$. Projecting $Y$ gives $X_1/(\sqrt{2\pi}t)$ modulo $U^*$, since projection of $D^*$ onto $\operatorname{span}U$ is $U^*$. For fixed $B>0$ list the compatible $X_1$ of length at most $B\sqrt N$. Differences between any two such vectors lie in $\sqrt{2\pi}\,tU^*$ and have length at most $2B\sqrt N$. Thus for every fixed $b>0$ the list size is bounded by

$$
\exp(2B^2 N/b^2)\,\Theta_{tU^*}(b).
$$

This bound is uniform over observation values. Take the upper limit of its logarithm divided by $N$, then let $b$ tend to infinity. By (1) the list cardinality is at most $\exp(o(N))$. Ordering the possible lifts by fixed lattice coordinates lets the encoder send the exact index, using an extra symbol outside the ball. These operations can be made Borel by choosing half-open fundamental parallelepipeds and enumerating integer vectors in a fixed order.

Conversely, if $X_1$ is supplied to the decoder in full, then subtracting this contribution from $Y$ leaves exactly

$$
Y_2=\frac{V}{\sqrt{2\pi}\,t}\pmod{S^*},
$$

since $D^*\cap(\operatorname{span}U)^\perp=S^*$. Given $X_1$, this is equivalent to observing $Y$. The Gaussian $V$ is independent of $X_1$.

## 3. Converse on the remaining component

For any real $\alpha>0$ and any code, write $\mathcal E$ for success and $d_k=Nd/k$, taking $m$ large enough that $k>0$. We claim

$$
\Pr(\mathcal E,\ \|V\|^2\ge k\alpha)
\le e^{NR}e^{k(1-\alpha)/2}d_k^{k/2}
\Theta_{S/t}(1/\sqrt{d_k}).
\tag{2}
$$

Give the decoder $X_1$ and fix its value. For any one message the reconstructed last component is a measurable function $w(Y_2)$ of the wrapped observation. Success implies $\|V-w(Y_2)\|^2\le k d_k$. On the event in (2) the Gaussian density factor satisfies

$$
e^{-\|V\|^2/2}\le e^{k(1-\alpha)/2}
e^{-\|V-w(Y_2)\|^2/(2d_k)}.
$$

Integrate the right side over the entire space with normalization $(2\pi)^{-k/2}$. Periodize in $Y_2$. On each fiber $w$ is constant, so the periodized density of variance $d_k$ is bounded by its maximum at zero. Its Fourier series has positive coefficients $e^{-\pi d_k\|v\|^2/t^2}$, $v\in S$, giving the theta factor. The remaining normalization is $d_k^{k/2}$. Summing over messages and averaging over $X_1$ proves (2). The proof also bounds randomized strategies by conditioning on their independent randomness.

Since $d_k\to d/\beta>0$, the theta term costs $e^{o(N)}$ by (1) and monotonicity. The upper exponential rate per $k$ on the right of (2) is

$$
\tfrac12(1-\alpha+\log A)=-J(\alpha)+\tfrac12\log(A/\alpha).
\tag{3}
$$

Recall that $\|V\|^2/k$ has lower-tail exponent $J(\alpha)$ for $0<\alpha<1$ and upper-tail exponent $J(\alpha)$ for $\alpha>1$, per dimension $k$. This follows by optimizing the Gaussian moment generating function $(1-2s)^{-k/2}$ and using the matching lower estimate by changing variance to a value just beyond $\alpha$ and applying the law of large numbers.

For $A<1$ take $\alpha=A$ in (2) and add the lower-tail probability. The resulting upper bound on success has exponent at least $\beta J(A)$ per $N$. For $A\ge1$ take any $\alpha>A$. Then (3) is strictly below $-J(\alpha)$, so successful outcomes above this threshold constitute an exponentially small fraction of that upper tail. Failure has exponent at most $\beta J(\alpha)$. Let $\alpha\downarrow A$.

## 4. Attaining the exponents

For every fixed $0<\alpha<A$ we construct codes succeeding throughout

$$
\|X_1\|\le B\sqrt N,\qquad \|V\|^2\le k\alpha
\tag{4}
$$

for any fixed $B$. Use Section 2 for the first component. For the second component choose $0<\rho<1$ satisfying

$$
e^{-2R/\beta}<1-\rho^2<d/(\beta\alpha).
$$

The sphere in $\mathbb R^k$ has a set of directions such that every unit vector has inner product at least $\rho$ with one of them, and the log cardinality per $k$ is strictly below $R/\beta$ for large $k$. Indeed choose $\rho'>\rho$ still satisfying the left inequality. A cap of threshold $\rho'$ has probability $\exp(\frac k2\log(1-(\rho')^2)+o(k))$ by integrating the spherical coordinate density proportional to $(1-u^2)^{(k-3)/2}$. Choose exponentially many independent directions at a rate strictly between the negative of this exponent and $R/\beta$. The miss probability for a fixed point is doubly exponentially small, so a union bound covers a Euclidean $(\rho'-\rho)$-net of size at most $(1+2/(\rho'-\rho))^k$ and hence the sphere at threshold $\rho$.

Send the selected direction $w$ and the norm $\|V\|$ rounded to mesh $1/k$ on the allowed interval. Reconstruct as $\rho$ times the rounded norm times $w$. Before rounding the error squared is at most $(1-\rho^2)\|V\|^2$ by the inner product bound. Rounding costs $o(k)$ in squared error on (4). The strict inequality above ensures error at most $Nd$ for all sufficiently large $m$. The case $V=0$ is immediate. The direction rate has strict slack, and all other messages together require only $o(N)$ nats, including any overflow symbol. Hence the code fits the prescribed budget.

For $A\le1$, the independent events in (4) give a success exponent at most $\beta J(\alpha)$ for $B$ large. Take $\alpha\uparrow A$. For $A>1$ take $1<\alpha<A$ and choose $B$ so large that the first component's overflow exponent exceeds $\beta J(\alpha)$, by the Gaussian upper tail. Failure has exponent at least $\beta J(\alpha)$. Taking $\alpha\uparrow A$ and using Section 3 proves both exponent formulas, including the boundary.

For any $d<d_*$ the success bound gives a limiting lower bound $d$ for mean distortion. For any $d>d_*$ the construction can output zero on overflow, whose contribution to expected normalized squared error tends to zero by Cauchy–Schwarz and the Gaussian fourth moment. Taking $d$ to the threshold proves the expected-error assertion.

## 5. Robustness to changes of prior and additional information

Let the source now have any law $\mathcal P$ of finite relative entropy to the standard Gaussian $\mathcal G$ in dimension $N$. Allow arbitrary extra side information $B_0$ in a standard Borel space. Put

$$
\Delta=D_{\rm KL}(\mathcal P\|\mathcal G)+I_{\mathcal P}(X;B_0).
$$

For finite $\Delta$, write $M=\mathbb E_{\mathcal P}[X\mid Y,B_0]$. We have the nonasymptotic bound

$$
\mathbb E_{\mathcal P}\|M-PX\|^2
\le C\left(\Delta+\log\Theta_{tU^*}(\sqrt8)+\log\Theta_{S/t}(1)\right).
\tag{5}
$$

In particular this gives $O_L(m^{-1/2}+\Delta/N)$ normalized mean-square error for approximating the projected input by the posterior mean. No coordinate independence under $\mathcal P$ is required. The uniform law on the ball of radius $\sqrt{N+2}$ is an example with Gaussian relative entropy $O(\log N)$ by the ball volume formula and Stirling's estimate.

For the first component take $\widehat X_1$ to be the shortest compatible lift of the projected observation. Under $\mathcal G$, the event that $X_1-\widehat X_1=v$ for a fixed $v\in\sqrt{2\pi}\,tU^*$ implies $\langle X_1,v\rangle\ge\|v\|^2/2$, hence has probability at most $e^{-\|v\|^2/8}$. It follows that

$$
\mathbb E_{\mathcal G}\exp(\|X_1-\widehat X_1\|^2/16)
\le\Theta_{tU^*}(\sqrt8).
$$

The entropy inequality $\mathbb E_{\mathcal P} f\le D_{\rm KL}(\mathcal P\|\mathcal G)+\log\mathbb E_{\mathcal G}e^f$, by Jensen or exponential tilting, bounds the mean squared error under $\mathcal P$. The conditional mean $PM$ does at least as well. Finite second moments also follow from the same entropy inequality.

For the last component give the observer $X_1$ as well, and denote the enlarged data by $T=(X_1,Y_2,B_0)$. As a comparison use the joint law $\mathcal Q$ of an independent standard Gaussian source and an independent copy of the marginal of $B_0$. The divergence of the actual joint law from $\mathcal Q$ is $\Delta$. Under $\mathcal Q$, conditional on $T$, the moment generating function of $V$ equals

$$
\mathbb E_{\mathcal Q}[e^{\langle u,V\rangle}\mid T]
=e^{\|u\|^2/2}
\frac{p(Y_2-u/(\sqrt{2\pi}t))}{p(Y_2)},
$$

where $p$ is the wrapped standard Gaussian density on the last torus. This is completion of the square in the fiber sum. Its numerator density is bounded by $\Theta_{S/t}(1)$. Apply the entropy inequality conditionally to $\langle u,V\rangle$ and optimize over $u$. Writing $\mathcal P$ also for the joint law when conditioning, we obtain

$$
\tfrac12\|\mathbb E_{\mathcal P}[V\mid T]\|^2
\le D_{\rm KL}(\mathcal P_{V\mid T}\|\mathcal Q_{V\mid T})
+\log\Theta_{S/t}(1)-\log p(Y_2).
$$

After averaging, the first and last terms together are at most $\Delta$. Indeed the chain rule subtracts $D_{\rm KL}(\mathcal P_T\|\mathcal Q_T)$ from $\Delta$, and adding $\mathbb E_{\mathcal P}\log p(Y_2)$ to this subtracted divergence simply replaces the wrapped factor of $\mathcal Q_T$ by Haar probability. The resulting divergence is nonnegative. Finally $(Y,B_0)$ is a function of $T$, so conditional Jensen gives the same upper bound on $\tfrac12\mathbb E_{\mathcal P}\|(I-P)M\|^2$. Adding the two orthogonal errors proves (5).
