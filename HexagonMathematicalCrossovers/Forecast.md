# Undecidable forecast maximization in a reversible 1-dependent process

## Theorem

For every integer $k\ge 1$ and every $\varepsilon>0$, there is a stationary process $(Z_i)_{i\in\mathbb Z}$ on a finite alphabet $\mathcal A$ with these properties.

1. $Z_i$ is a deterministic function of two adjacent samples from a finite iid source. In particular, the process is 1-dependent, so collections on sets of sites at distance at least two are independent. Each word has positive probability.
2. It is time-reversible. Every collection of at most $k$ distinct times has the iid product law of the one-site marginal $p$. A collection of $k+1$ adjacent sites fails that equality.
3. The law of the next symbol given any finite observed history is within $\varepsilon$ in total variation of $p$.

There are distinct fixed symbols $s,a,q$, a further symbol $d$, and a fixed nonempty set $\Gamma$ of other symbols with $p_q=1/2$. Put $h_t=s d^{k-1}a^t$ for $t\in\mathbb N$. For the standard computably enumerable complete halting set $K$, the quantity
$$
M_t=\sup_{w\in\Gamma^*}\Pr(Z_{|h_tw|+1}=q\mid Z_1\cdots Z_{|h_tw|}=h_t w)
$$
is greater than $1/2$ exactly when $t\in K$, and equals $1/2$ otherwise. The supremum is attained by a finite word exactly when $t\in K$. The reals $M_t$ are uniformly computable. Specifically, given $t,L\in\mathbb N$, the rational number
$$
\max\left(\{1/2\}\cup\left\{\Pr(q\mid h_t w):w\in\Gamma^*,\ |w|\le L\right\}\right)
$$
is within $2^{-L}$ of $M_t$. Thus each computably enumerable language reduces by a computable many-one reduction to the same strict forecast question for this single process. In each such reduction only the observed history changes.

## Proof

By the Davis–Putnam–Robinson–Matiyasevich theorem, fix an integer polynomial $U$ such that $t\in K$ if and only if $U(t,n_1,\ldots,n_m)=0$ for some $n_i\in\mathbb N$. We may take $m\ge1$. Define
$$
f(t,n)=1-2U(t,n)^2 .
$$
Fix the row $v(y)$ of monomials of total degree at most $\deg f$, where $y=(t,n_1,\ldots,n_m)$. For $i=0,\ldots,m$ let $T_i$ be the integer matrix with $v(y)T_i=v(y+e_i)$. The binomial theorem gives this identity on every coordinate. These matrices commute by the polynomial identities for coordinate translations and linear independence of the monomials. If $b$ is the integer coefficient column of $f$, then $v(y)b=f(y)$.

We work with rational row vectors in a dimension $N$ to be fixed. Write $\pi=N^{-1}\mathbf1^{\mathsf T}$ for the uniform row and $J=\mathbf1\pi$. Thus $xJ=(x\mathbf1)\pi$. Choose $r=k-1+\dim v$ and $N=2(r+1)$. Write $E=\mathbb Q\pi$, let $F$ consist of rows supported in the first $r+1$ coordinates with coordinate sum zero, and let $R$ consist of the corresponding rows in the second half. The three spaces are pairwise orthogonal for the usual dot product. The remaining one-dimensional orthogonal summand is spanned by the row that is $1$ on the first half and $-1$ on the second half. Let $V=V^{\mathsf T}=V^{-1}$ be the permutation matrix exchanging the two halves. It fixes $E$ pointwise. A basis $e_j-e_{r+1}$ in the first half identifies $F$ with $k-1$ one-dimensional spaces $F_0,\ldots,F_{k-2}$ followed by a space $F_*$ with the same dimension as $v$. These spaces inside $F$ may be nonorthogonal. Their orthogonality is not needed.

First specify rational matrices acting on rows by forward operations. Each is zero on all unspecified summands. Their labels are $\mathcal L=\{s,d,a,q,g_1,\ldots,g_m\}$.

- $C_s$ sends $\pi$ to the basis row of $F_0$ if $k>1$, or to $v(0)$ in $F_*$ if $k=1$.
- $C_d$ sends each $F_j$ basis row to the next $F_{j+1}$ basis row, and sends the final basis row to $v(0)$ in $F_*$. For $k=1$ this map is zero.
- $C_a,C_{g_i}$ act on $F_*$ by $T_0,T_i$, respectively.
- $C_q$ sends a row $y$ in $F_*$ to $(y b)\pi$.

Set $B_x=C_x+V C_x^{\mathsf T}V$ for $x\in\mathcal L$. Each $B_x$ acts by the specified forward operation within $E\oplus F$ plus the reflected adjoint on $E\oplus R$. To see the exact support, the reflected term for $s$ is $R\to E$, that for $q$ is $E\to R$, and every other reflected term acts within $R$. Consequently, starting with $\pi$ and reading $s d^{k-1}a^t w$ with $w\in\{g_1,\ldots,g_m\}^*$ stays in the forward summand after the initial $s$, reaches $F_*$ after the $k-1$ copies of $d$, and never enters $R$. Reading $q$ then lands in $E$, so
$$
\pi B_s B_d^{k-1} B_a^t B_w\mathbf1=0,\qquad
\pi B_s B_d^{k-1} B_a^t B_w B_q\mathbf1=f(t,n(w)),
$$
where $n_i(w)$ counts $g_i$ in $w$.

More generally $\pi B_{x_1}\cdots B_{x_j}\mathbf1=0$ for each $1\le j\le k$. For the first return to $E$, the forward path must depart with $s$, traverse $k-1$ delay operations, and return with $q$. Simulation letters can only lengthen this path. The reverse path has the same minimum length. A reverse path starts in the reflected copy of the adjoint image of $C_q$, and a reflected $s$ closes it. Reflecting and transposing a product of intervening maps makes the path coefficient a forward coefficient with the intervening labels reversed. A reverse first return of length at most $k$ would therefore give a forward first return of that length. This first-return argument can be read as an expansion with orthogonal projections on $E,F,R$ between consecutive matrices. These projections introduce no new operations on the forward path inside $F$, so the argument does not require the individual delay spaces within $F$ to be orthogonal.

The visible alphabet takes two symbols $x_+,x_-$ per $x\in\mathcal L$. We identify unadorned symbols with their $+$ copies. Choose positive rational masses $p_{x_\pm}$ summing to one, with $p_{q_+}=1/2$. For a positive rational $\delta$ set
$$
A_{x_\pm}=p_{x_\pm}J\pm\delta B_x .
$$
Choose $\delta$ small enough that every entry is positive, $\delta\max_x\|B_x\|_\infty<\varepsilon/|\mathcal L|$, and $\delta\|B_x\|_\infty\le p_{x_\pm}/2$ for all $x_\pm$, where the matrix norm is the maximum absolute row sum. All these conditions can be met by a rational $\delta$. The matrices sum to $J$.

To obtain the process, choose iid uniform hidden states $X_i$ in $\{1,\ldots,N\}$. On edge $i,i+1$ use the probability $N A_\alpha(X_i,X_{i+1})$ to emit $\alpha$. These probabilities sum to one and are strictly positive. A single independent uniform mark at each left endpoint, with a common finite denominator for all these probabilities, realizes the rule deterministically. This constructs the claimed factor of iid and proves stationarity, 1-dependence and full support. Its cylinder probabilities are $\pi A_{\alpha_1}\cdots A_{\alpha_\ell}\mathbf1$, by summing the hidden states on the $\ell+1$ vertices. Since $V A_\alpha^{\mathsf T}V=A_\alpha$ and $V\mathbf1=\mathbf1$, these probabilities agree with those of the reversed word, proving time reversibility.

For a contiguous word of length at most $k$, expand the matrix product in $J$ and $B$ terms. Each run of $B$ terms is bracketed by uniform rows and sums because $J=\mathbf1\pi$. The short first-return calculation kills each nonempty run. Thus the cylinder equals the product of the $p_\alpha$, which also proves $p$ is the one-site marginal. For arbitrary selected sites at most $k$, summing out unobserved positions inserts $J$, which splits the cylinder into its contiguous runs, proving the same product identity. The word $s d^{k-1}q$ of length $k+1$ has exactly one nonzero nonconstant term in its expansion. It equals $\delta^{k+1} f(0,0)\ne0$, proving the claimed failure of $(k+1)$-wise independence.

For any history the normalized row $u$ after its matrix product is a probability row, so the next-symbol law at $\alpha=x_\pm$ differs from $p_\alpha$ by $\pm\delta u B_x\mathbf1$. Summing absolute differences and dividing by two gives the asserted uniform total-variation bound.

For the special past $h_tw$, every $B$ term except the full run in the numerator and the all-$J$ term vanishes. In detail, $s$ injects into $F$ and every letter in $d^{k-1}a^t w$ preserves total sum zero and cannot seed a centered row from $E$. A $J$ within the history kills the centered row. No $B$ product within the history alone returns to $E$. Appending $q$ extracts the forward score, and the reverse injection from $E$ under $q$ contributes zero to the terminal sum. Therefore
$$
\Pr(q\mid h_t w)=\frac12+
\frac{\delta^{|h_tw|+1}}{\prod_{j=1}^{|h_tw|}p_{(h_tw)_j}}\ f(t,n(w)).
$$
Each natural $m$-tuple occurs as $n(w)$. The square is integral, so all these differences are strictly negative on no instances and at least one is positive on yes instances. There are no finite equality cases.

For the error bound, after any fixed $h_t$, write the normalized row as $\pi+z$ with $z\mathbf1=0$ and $\|z\|_1\le2$. Each payload letter $g_i$ has $B_{g_i}\mathbf1=0$ and $\pi B_{g_i}=0$, so updates $z$ to $(\delta/p_{g_i})z B_{g_i}$ exactly. Each update contracts the row $\ell^1$ norm by at least a factor $1/2$. As $\pi B_q\mathbf1=0$, the next-symbol difference is at most $2\delta\|B_q\|_\infty 2^{-|w|}\le 2^{-|w|}$, uniformly in $t$. In the no case the supremum is $1/2$ by taking $|w|\to\infty$, and no finite word attains it. In the yes case, fix one positive difference $a>0$. All words beyond a sufficiently large finite length have difference less than $a$, so the supremum is attained among the finitely many shorter words. The displayed error bound also yields the stated uniform rational approximation. Exact finite-word computation gives an enumeration of the strict-cutpoint instances, and the formula reduces $K$ to them. This proves the theorem.

## Reversible state-observation models

**Corollary.** For $k\ge2$, these processes have no state-emitting realization from a stationary reversible Markov chain. This holds for deterministic observation and for observations sampled independently given the hidden states, with a fixed distribution at each state.

To prove this, let $P$ be the reversible transition operator on $L^2$ of the hidden stationary law. For each visible symbol $x$, put $h_x(u)=\Pr(Z_i=x\mid X_i=u)-p_x$. Lag-two independence implies
$$
\langle h_x,P^2h_x\rangle=\|Ph_x\|_2^2=0.
$$
Thus the conditional probability of $Z_{i+1}=x$ given the hidden state $X_i$ is $p_x$ almost surely. The Markov property and the state-emission hypothesis give the same conditional probability given all earlier observations. Applying this to each symbol yields the iid law. The process in the theorem fails $(k+1)$-wise independence, so no such realization exists. In particular, this rules out stationary observations of a reversible continuous-time Markov chain sampled at any fixed positive interval, since its sampled transition operator is self-adjoint.

The same argument gives a positive separation on a single finite block. Let $w=s d^{k-1}$, let $P_0$ be the observation law in the theorem, and set
$$
\Delta=|P_0(wq)-P_0(w)P_0(q)|=\delta^{k+1}|f(0,0)|>0.
$$
For any stationary reversible state-emitting realization with observation law $Q$, let $c=Q(Z_0=q,Z_2=q)-Q(q)^2$. The self-adjoint identity gives $c=\|Ph_q\|_2^2$. If $X_{|w|}$ is the hidden state at the end of the observed block, the Markov and independent-emission hypotheses give
$$
|Q(wq)-Q(w)Q(q)|
=\left|\mathbb E_Q\!left[\mathbf 1_{\{Z_1\cdots Z_{|w|}=w\}}(Ph_q)(X_{|w|})\right]\right|
\le\sqrt{Q(w)c}.
$$
Let $\eta$ be the total-variation distance between the length-$(k+1)$ block laws of $P_0$ and $Q$. Both the lag-two joint event and the word $wq$ are visible in this block because $k\ge2$. Each probability of an event in the block changes by at most $\eta$, and each product of two marginal probabilities changes by at most $2\eta$. As $P_0$ has independent lag-two observations, $0\le c\le3\eta$, and hence $\Delta\le3\eta+\sqrt{3\eta}$. Since $\Delta\le1$, this gives $\eta\ge\Delta^2/12$. The bound holds independently of the size of the hidden state space.

## Scope and related work

The quantified construction works with any fixed integer polynomial in place of $U$. The monomial-count computation follows the commuting virtual branch in the existing matrix-product entanglement proof. Here the input is one observed cylinder of one fixed, projectively consistent stationary process. The dimensions and all emission probabilities stay fixed when $t$ varies. The detectable dependence is conditional across a fully observed block even though the unconditioned variables at its endpoints are independent. The time-reversal involution reflects the hidden directions while preserving the same visible symbol names.

Rote proves undecidable emptiness for a fixed positive finite automaton by varying the initial probability distribution, including a construction with positive doubly stochastic transitions. Bell proves undecidable cutpoint emptiness for commuting probabilistic automata in bounded-language settings. The construction here supplies an actual observed unary prefix in a fixed stationary source with iid underlying hidden states. It adds time reversibility, exact finite-order independence, and an undecidability classification for finite attainment of a uniformly computable supremum. [Rote, Theorem 1](https://doi.org/10.4230/LIPIcs.MFCS.2025.86) · [Bell](https://arxiv.org/abs/1902.09407) · [Boyle and Petersen](https://arxiv.org/abs/0907.1858) · [Holroyd and Liggett](https://doi.org/10.1017/fmp.2016.7) · [Jones](https://doi.org/10.2307/2273588)

Gao uses positive edge-emitting hidden Markov sources to study how much classical or quantum memory is required to approximate an entire conditional future. Monomials in posterior coordinates give a quantitative approximation in that work. Gao also obtains distinct forward and backward memory costs in other positive sources. Here a monomial lift computes an exact integer sign, and time reversal is imposed on the observation law itself. The computational question concerns a single exact comparison after a finite continuation in the fixed alphabet $\Gamma$. Petkov studies reversible observation laws and obstructions to equilibrium realization at a fixed continuous-time clock. The corollary above gives a lag-two independence obstruction for reversible state-emitting models in discrete time. [Gao, Conditional Future Generation](https://hexagonmath.org/2611.01320v1) · [Gao, Time Reversal and the Memory Cost of Prediction](https://hexagonmath.org/2611.00969v1) · [Petkov, Complete Positivity and Equilibrium Realizations](https://hexagonmath.org/2611.00658v1)

This is a written proof with a standard external Diophantine input. No full Lean formalization or peer review is claimed.
