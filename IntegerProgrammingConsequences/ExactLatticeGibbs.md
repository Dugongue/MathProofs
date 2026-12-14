# Exact lattice Gibbs sampling with infinite support

**Discrete Gaussian theorem.** Given an invertible rational $d\times d$ matrix $B$, a rational center $c$ and any positive rational squared width $s^2$, one can return $Bx$ with probability exactly

$$
\frac{\exp(-\pi\|Bx-c\|_2^2/s^2)}
{\sum_{y\in\mathbb Z^d}\exp(-\pi\|By-c\|_2^2/s^2)}
\qquad (x\in\mathbb Z^d)
$$

in expected $2^{O(d)}\operatorname{poly}(L)$ bit operations, where $L$ is the binary input length. The result uses the integer-search theorem of [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1) and deterministic Euclidean closest vector. There is no width restriction and the output has the full infinite support.

Here and below exactness means equality of probability laws with fair random bits. The bound allows very rare, very long computations. It does not give a competitive constant in the exponent. For context, [Brakerski, Langlois, Peikert, Regev and Stehlé, Lemma 2.3](https://arxiv.org/abs/1306.0281) give polynomial-time exact sampling under a basis-dependent width condition. [Stephens-Davidowitz](https://arxiv.org/abs/1506.07490) uses sparsification and lattice-ball sampling in reductions for discrete Gaussians. We use finite exact sampling and account for infinitely many outer levels by a single integer multiplicity.

## General theorem

Let $E \colon \mathbb R^d\to\mathbb R\cup\{+\infty\}$ have compact convex sublevel sets at nonnegative rational thresholds. Assume the following.

* On $\mathbb Z^d$, the minimum of $E$ is zero and finite values are rational. We can evaluate it there, including detecting infinity, in polynomial time.
* There is a deterministic polynomial-time strong separation oracle for each such sublevel set, with the threshold supplied in binary.
* Known integers $A\ge1$ and $q\ge1$ satisfy

$$
\{E\le t\}\ \subseteq\ [-A(t+1)^q,A(t+1)^q]^d
\qquad(t\ge0).
$$

Take $q$ in unary and $A$ in binary. For $\beta\in[1,4]$ computable to $n$ bits of absolute precision in time polynomial in $L+n$, there is an exact sampler on $\mathbb Z^d$ with mass proportional to $\exp(-\beta E(x))$ in expected time $2^{O(d)}\operatorname{poly}(L)$. Here $L$ includes the description of the energy and all supplied bounds, and the polynomial costs are uniform over the stated family. The normalization of the lattice minimum is a substantive hypothesis.

For the Gaussian theorem, find $m=\min_{y\in\mathbb Z^d}\|By-c\|_2^2$ by the [deterministic Euclidean closest-vector algorithm of Micciancio and Voulgaris](https://dblp.org/rec/journals/siamcomp/MicciancioV13.html), clearing denominators. Use

$$
E(x)=(\|Bx-c\|_2^2-m)/s^2,\qquad \beta=\pi.
$$

Subtracting $m$ leaves the law unchanged. The quadratic sublevels admit separation by their gradients at exterior points. Since $m\le \|c\|_2^2$, one may take $q=1$ and $A$ any integer at least $1+\|B^{-1}\|_\infty(2\|c\|_1+1+s^2)$, using the maximum row-sum matrix norm. These data have polynomial bit length. In particular we require no certification of optimality from randomized integer search.

## An infinite envelope with a finite description

Define

$$
P(k)=(2A(k+1)^q+1)^d,\quad
C=d\lceil\log_2(2A+1)\rceil+dq+10,\quad J=16C^2.
$$

For integers $k\ge J$, $\log_2 P(k)\le C(1+\sqrt k)\le k/2$, using $\log_2(k+1)\le\sqrt k$ in this range. Consequently $\sum_{k>J}2^{-k}P(k)\le1$.

Write $\alpha=\beta/\ln 2$. Choose a rational $a$ with $1\le a\le\alpha$ and $\alpha-a\le 1/(J+1)$ by certified approximation from below. For $k=0,1,\ldots$ use the set $S_k=\{x\in\mathbb Z^d:E(x)\le k/a\}$. Its bounding box of integer radius $A(k+1)^q$ contains $P(k)$ integer vectors. The sum of the masses $2^{-k}$ contributed to a finite-energy point over all its levels is

$$
w(x)=\sum_{k:x\in S_k}2^{-k}=2^{1-\lceil aE(x)\rceil}.
$$

This dominates $2^{-\alpha E(x)}$. The sum over $x$ is finite by the box bound.

To sample, form a finite set of labels of two kinds.

1. For $0\le k\le J$ include $(k,x,r)$ for $x\in S_k$ and $1\le r\le 2^{J-k}$.
2. Include $D$ distinct auxiliary labels where

$$
D=\sum_{k>J}2^{J-k}P(k).
$$

In fact $D$ is a positive integer of polynomial bit length. Put $f(h)=P(J+1+h)$, $u=dq$ and $c_i=\Delta^i f(0)$ for forward differences. Newton's formula gives $f(h)=\sum_{i=0}^u c_i\binom hi$. Each $c_i$ is a nonnegative integer since $f$ has nonnegative integer coefficients and differencing preserves that property. Now

$$
\sum_{h\ge0}2^{-h-1}\binom hi=1,\qquad D=\sum_{i=0}^u c_i.
$$

The identity is the total probability that the $(i+1)$st head in fair coin tossing occurs at some toss $h+1$. Finite differences compute $D$ in polynomial time, and $D\le 2^J$ by the tail bound.

Draw a perfectly uniform label from this finite set by the lemma below. For a label of the first kind take its $(k,x)$. For an auxiliary label, draw $i$ with probabilities $c_i/D$ and then take $h+1$ to be the toss on which the $(i+1)$st head occurs. Set $k=J+1+h$ and draw $x$ uniformly in its integer box. Reject the attempt if $x\notin S_k$. All auxiliary labels use the same rule. Integer draws use fair bits and rejection from the next power of two.

Let $M$ be the total number of finite labels. For every $k$ and every $x\in S_k$ this procedure reaches $(k,x)$ with probability $2^{J-k}/M$. For the outer levels this follows from the conditional probability $2^{-h-1}P(J+1+h)/D$ of $h$ and the uniform box draw. In particular no truncation has occurred.

Finally accept the proposed $x$ with probability

$$
2^{-\alpha E(x)}/w(x)
=2^{\lceil aE(x)\rceil-1-\alpha E(x)} .
$$

This can be done exactly by comparing a fresh uniform binary fraction with successively refined certified intervals for this probability. At precision $n$ use intervals of width at most $2^{-n}$ for both numbers. The probability of still overlapping is at most $4\cdot 2^{-n}$. Computing the threshold to this accuracy costs polynomial time in $L,n,k$. Indeed $0\le E(x)\le k$, the ceiling is rational arithmetic, and the exponential on an argument of magnitude $O(k+1)$ can be evaluated by range reduction and the Taylor series. The negative-binomial draw has polynomially bounded moments of every fixed order in $u+1$, as a sum of at most $u+1$ independent geometric waiting times. Thus these operations have polynomial expected cost.

The accepted mass at $x$ in one attempt is exactly $(2^J/M)\exp(-\beta E(x))$. There are at least $2^J$ labels at level zero, since a minimizer exists, and at most $2^J$ auxiliary labels. On all levels $k\le J$ the final acceptance probability is at least $1/4$ because $(\alpha-a)E(x)\le J/(J+1)$. Hence success has probability at least $1/8$. Restart independently after every rejection.

## Finite sampling lemma and its implementation

Here is a proof of the finite sampler so that the infinite-support argument is self-contained apart from its stated search inputs.

Encode labels by distinct integers $z\in[0,2^b)$ with $b$ polynomial in $L$. Use separate fixed-width fields for the two kinds, level, shifted coordinates and replica index, padding unused fields with zeros. At each fixed level the code is integral affine in $(x,r)$, and for auxiliary labels it is affine in the index. Fix one auxiliary label $z_0$ for fallback.

At level $\ell=0,\ldots,b+3$ of a separate hashing procedure, let $p=2^{-\ell}$ and $U=2^{b+\ell}$. With $v,w$ independent uniform residues modulo $U$, keep exactly labels for which

$$
(vz+w)\bmod U < 2^b.
$$

This [multiply-add-shift hash](https://arxiv.org/abs/1504.06804) keeps labels with probability $p$ pairwise independently. Indeed $vz+w$ modulo $U$ is uniform independently of $v$. For two codes the difference of their residues is uniform on the multiples of the largest power of two dividing their difference, which divides $2^b$. Every interval of length $2^b$ contains equally many such multiples. To condition on keeping $z$, pick $v$ as usual and $w=r'-vz\bmod U$ for independent uniform $0\le r'<2^b$.

One primitive draws the hash and seeks a kept label. Loop through $k=0,\ldots,J$ and the auxiliary class, stopping at a verified answer. For fixed $k$ append to the sublevel and replica bounds the two inequalities

$$
0\le vz+w-Ut\le 2^b-1,\qquad 0\le t\le2^b
$$

with an extra integer $t$. These encode precisely the hash condition. The auxiliary class simply uses its index and $t$. All sets are compact and convex with efficient separation and outer radii of polynomial bit length. By [Letwin, Reis and Rothvoss, Theorem 1.1](https://hexagonmath.org/2612.01564v1), search in at most $d+2$ variables with fixed error $1/8$ suffices. If any label survives, the first nonempty class alone gives success probability at least $7/8$. Verify every answer and treat all other outcomes as failure. Use a known time and fair-bit bound $T\ge b+4$ for one primitive, with $T=2^{O(d)}\operatorname{poly}(L)$, padding tapes to length $T$.

Write $\lambda=Mp$ and let $s$ be the probability the primitive returns any label. The survivor count has mean $\lambda$ and second moment at most $\lambda+\lambda^2$, giving $(7/8)\lambda/(1+\lambda)\le s\le\lambda$ by Cauchy–Schwarz. Let $m$ be the least power of two at least $4(T^2+b+8)$. At each hash level independently estimate $s$ with $512m$ trials. Choose the first level with estimate at most $1/4$, defaulting to the last. Except with probability $2(b+4)e^{-m}$, all estimates are within $1/32$ by Hoeffding's inequality. On this event the last level passes, no level with $\lambda\ge1/2$ passes, and the preceding failed test gives $\lambda>7/64$ at the chosen level.

Let $u_z$ be the probability that a fresh primitive returns $z$ conditional on its survival. Whenever $\lambda<1/2$, a union bound on all other labels conditional on survival of $z$ gives $u_z\ge7/16$. For each attempt run an unconditional primitive and reject on failure. Given a return of $z$, draw $j$ uniformly from $0,\ldots,m-1$. Accept $z$ if none of $j$ independent fresh primitives conditioned on keeping $z$ returns it. The unconditional probability per attempt is exactly

$$
A_z=\frac{p u_z}{m}\sum_{j=0}^{m-1}(1-u_z)^j
=\frac p m\bigl(1-(1-u_z)^m\bigr).
$$

Try $64m^2$ times independently at the chosen level, taking the first acceptance and falling back to $z_0$ if necessary. On a successful calibration each attempt accepts with probability at least $7/(128m)$ and the law conditional on acceptance is bounded above pointwise by $1/(M(1-(9/16)^m))$. Thus the resulting bounded procedure has output probabilities $Q_z$ satisfying

$$
M Q_z\le (1-(9/16)^m)^{-1}
+2^b(2(b+4)e^{-m}+e^{-7m/2})\le1+2^{-T^2}.
$$

The last bound follows from $(9/16)^m\le2^{-m/2}$ and the choice of $m$.

Apply the residual-mixture method of [Göbel, Liu, Manurangsi and Pappik](https://arxiv.org/abs/2410.00882), also used in OpenAI's *Exact Uniform Sampling of Contingency Tables with Arbitrary Margins* (September 2026). With probability $1-\rho$, $\rho=2^{-T^2}$, run this bounded procedure. Otherwise sample from the nonnegative distribution $(1/M-(1-\rho)Q_z)/\rho$. The mixture is exactly uniform.

For this rare branch enumerate the $2^T$ tapes of just **one primitive** per hash level. Its output frequencies give $s$ and $p u_z$. The last level has $\lambda\le1/8$, so every label occurs there, determining $M$. Recover the choice probabilities of levels by binomial sums and independence, and at each level put $A=\sum_z A_z$. Its conditional output law is

$$
A_z\sum_{j=0}^{64m^2-1}(1-A)^j+
\mathbf 1_{\{z=z_0\}}(1-A)^{64m^2}.
$$

Averaging gives $Q_z$ exactly. The dyadic denominators throughout have polynomial bit length in $T$ since all repetition counts are polynomial in $T$. A further common denominator factor $M$ suffices for residual probabilities. Sorting frequencies, computing this law and drawing from the common denominator take $2^{O(T)}$ expected time on the rare branch. Its probability $2^{-T^2}$ makes the full expected cost polynomial in $T$, proving the lemma and the two theorems.
