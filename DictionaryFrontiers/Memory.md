# Correlated deletions and channels with hidden state

Independent deletions are unnecessary for the seed threshold. The argument below allows burst deletions, bounded insertions, substitutions and hidden modes. It gives a uniform finite-block error bound and identifies the point where the exponent vanishes. State transitions must satisfy a positivity condition.

## Model

Let $S_i$ be a stationary Markov chain on $h$ states with strictly positive transition probabilities $K_{ij}$ and stationary law $\pi$. Independently take uniform binary inputs $X_i$. Given the state and input sequences, emit independent words $Z_i$ over a finite alphabet with laws depending only on $(S_i,X_i)$ and lengths at most $B$. Empty words are allowed. The observer sees only $Y_n=Z_1\cdots Z_n$, with neither boundaries nor states. A two-state chain emitting the input bit in one state and the empty word in the other gives correlated deletions.

Use the [list success probability](ListExponent.md) $V_j$, and write $P_m$ for the law of $(X_1^m,Y_m)$ in this model. Put

$$
l=\min_{i,j} K_{ij}/\pi_j,\qquad u=\max_{i,j} K_{ij}/\pi_j .
$$

Thus $0<l\le1\le u$. Logs are binary. Form the finite variational problem

$$
I_m(R)=\min_{Q\ll P_m}\left\{D(Q\Vert P_m)
+\left(H_Q(X\mid Y)-mR\right)_+\right\}.
$$

**Theorem.** For $R\ge0$ the limit

$$
\lambda(R)=\lim_{n\to\infty}-n^{-1}\log V_{\lfloor2^{nR}\rfloor}(X_1^n\mid Y_n)
$$

exists. Uniformly in $R$,

$$
\frac{I_m(R)-\log u}{m}\le\lambda(R)\le
\frac{I_m(R)+\log(Bm+1)-\log l}{m}.
$$

It is convex, nonincreasing and $1$-Lipschitz. Its first zero is

$$
H_*=\lim_{n\to\infty}n^{-1} H(X_1^n\mid Y_n).
$$

If $H_*>0$, the exact seed coefficient at target failure $N^{-c}$ with $\lfloor v\log N\rfloor$ additional interactive questions is the unique root $a$ of $a\lambda(v/a)=c$. No fixed constant deadline attains this infimum. If $H_*=0$, no $O(\log N)$ seed length meets that target. The dictionary model and feedback rules are those of [Theorem 2](ListExponent.md).

## Boundary costs

For $q$ whole blocks of length $m$ first give the observer the output split. Compare their joint law to $q$ independent copies of $P_m$. Before summing out the hidden paths, the density ratio is precisely the product over the $q-1$ cuts of $K_{ij}/\pi_j$, with $i,j$ the adjacent states. Thus every event probability, including success for any fixed list selector, lies between $l^{q-1}$ and $u^{q-1}$ times its independent-block counterpart. Taking maxima preserves the bounds. Guessing the split by independently guessing each output length loses at most $(Bm+1)^q$ in probability. The independent-block type argument of [Theorem 3](ListExponent.md) gives exponent $I_m(R)$ per block.

A remainder of fewer than $m$ symbols costs at most one further density-ratio factor. For the upper bound on success, reveal the remainder input and output in the product comparison. For the lower bound, guess the remainder input after guessing all full-block lengths. The list-size rounding and the input guess cost bounded factors for fixed $m,R$. The normalized lower and upper limits therefore lie in the stated interval, whose width tends to zero. Convexity and the other shape assertions follow by passage to the limit from $I_m(R)/m$ as in Proposition 4 of the companion.

## Why the first zero is the entropy rate

Write $H_m=H(X_1^m\mid Y_m)$. Revealing the split at a cut and conditioning on the hidden state there makes the two sides independent. Each side loses at most $\log h$ bits of conditional entropy by knowing this state. Thus $H_{m+n}\ge H_m+H_n-2\log h$. Superadditivity of $H_m-2\log h$ gives the limit $H_*$.

For $R>H_*$, large $m$ give $I_m(R)=0$ by taking $Q=P_m$. The upper bound on $\lambda$ and continuity give zero also at $H_*$. For the converse it is important to obtain an exponential estimate. A bound on mean entropy alone would not suffice.

Fix $R<H_*$. Take $m$ so large that $H_m-2\log h>mR$. Extend the stationary chain to time zero. In addition to all output boundaries between full blocks, reveal $S_0,S_m,S_{2m},\ldots,S_{qm}$ to the observer. Conditional on these states the blocks are independent Markov bridges, including their independent inputs and conditionally independent emissions. For one block put

$$
Z=-\log\Pr(X_1^m\mid Y_m,S_0,S_m).
$$

This variable is bounded on its finite support and $\mathbb E Z\ge H_m-2\log h$. Given the extra information the conditional surprise of the whole input is the sum of the block surprises $Z_i$.

Choose $mR<b<\mathbb E Z$. For $\theta\ge0$ use the strictly positive matrix

$$
F_\theta(i,j)=(K^m)_{ij}\,
\mathbb E[2^{-\theta Z}\mid S_0=i,S_m=j].
$$

Then $\mathbb E[2^{-\theta\sum Z_i}]=\pi^{\mathsf T}F_\theta^q\mathbf1$ with $\pi$ a column. The simple Perron root $\rho_\theta$ has $\rho_0=1$ and

$$
\left.\frac{d}{d\theta}\log_2\rho_\theta\right|_0=-\mathbb E Z .
$$

Indeed differentiate the eigenvector equation at zero using the right vector $\mathbf1$ and multiply by $\pi^{\mathsf T}$. The derivative of the eigenvector cancels, and the remaining expectation yields the formula. Simplicity gives differentiability by the implicit function theorem. A positive right eigenvector bounds $\mathbf1$ above by a fixed multiple of that vector. Hence for some small fixed $\theta>0$,

$$
\Pr\left(\sum Z_i\le qb\right)
\le C_\theta(2^{\theta b}\rho_\theta)^q
$$

decays exponentially. On the complementary event every candidate there has conditional probability below $2^{-qb}$, so even with all revealed data a list captures at most a further $2^{qmR-qb}$ in total probability. This proves positivity along multiples of $m$ and hence for the limit already established.

For burst deletions with both states of positive stationary mass, revealing the entire mask still leaves one bit of entropy for each deletion, so $H_*>0$. Finally the argument of [Theorem 6](ListExponent.md) uses only the exponent, continuity, convexity and positivity at zero. It gives the asserted root and strict deadline gap. When $H_*=0$ even one-guess success has exponent zero, which cannot decay like $N^{-c}$ with $O(\log N)$ input bits.
