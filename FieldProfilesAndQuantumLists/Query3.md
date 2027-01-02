# Quantum lists from arbitrarily large pools

We determine a sharp universal list-size bound including distortion, then the exact success exponent for each fixed finite relation. The size of the output alphabet drops out of the universal threshold. [Beame, Kornerup and Whitmeyer, §6 of v3](https://arxiv.org/pdf/2609.26678v3#page=49) asks about larger output alphabets. Their [revision notice](https://arxiv.org/abs/2609.26678v3) already reports failure for some non-Boolean functions. We include a direct example under their Definition 5.1 to prove sharpness, with no priority claim for the negative answer.

## 1. The universal boundary

A query acts on one position of one input string, allowing superpositions over positions and strings. Use the addition oracle over a finite alphabet in its Fourier basis, with an idle label. Inputs belong to a finite promise set $X$. Computation between queries is free, with no round bound. Logarithms are natural.

For $m\ge k\ge1$ instances (arbitrary tuples in the worst-case problem), choose any $k$ distinct indices and give a list of at most $L\ge1$ candidate answer words on **those same indices**. A list wins if some word makes at most $h$ mistakes, $0\le h\le k$. Selection is part of the output. The list problem without selection takes $m=k$.

**Theorem 1.** For every nonconstant function $f$ let $D=\operatorname{Adv}^{\pm}(f)$ and put
$$
 A=\left[\log\frac{2^k}{L\sum_{i=0}^h\binom{k}{i}}\right]_+.
$$
There is a distribution $\nu$ depending only on $f$ such that the average success of every $T$-query algorithm on $\nu^{\otimes m}$ is at most
$$
 \exp\left(-\left[\sqrt A-2\sqrt{T/D}\right]_+^2\right). \tag{1}
$$
In particular this bounds worst-case success. By [Lee et al., Theorem 1.1](https://arxiv.org/pdf/1011.3020#page=2), $D=\Theta(Q(f))$ with universal constants for bounded-error quantum queries.

Let $h=\lfloor\delta k\rfloor$ and $L=\lfloor e^{kR}\rfloor$, and write $H$ for binary entropy in nats. For every fixed
$$
 R< R_*(\delta)=\log 2-H(\min(\delta,1/2))
$$
there is exponential decay in $k$ for a sufficiently small constant times $kQ(f)$ queries, uniformly in the range and pool sizes. For every fixed range size $r\ge3$ this boundary is sharp. At and above it, there are total surjective functions with $Q(f)$ arbitrarily large and only $O_r(k)$ queries giving at least inverse polynomial success. Strictly above it the success can tend to one. The same examples are hard even on the restriction to any pair of outputs.

**Proof of the bound.** We use a matrix observation also needed for the exact exponent. Let $g$ be a probability distribution on letters $y$, $K(x,y)\in[0,1]$, and $0<\lambda\le1$. Suppose
$$
 C\succeq\operatorname{diag}_x\!\left(\nu(x)\left(\sum_y g(y)K(x,y)\right)^\lambda\right)
 \quad\text{for every }g. \tag{2}
$$
Then the same domination holds for $C^{\otimes k}$, $\nu^{\otimes k}$ and the product kernel, for **every joint distribution** on words. Indeed use the first marginal in (2), tensor with the remaining copies of $C$, and work in the resulting diagonal blocks indexed by $x_1$. In that block reweight the joint distribution proportionally to $K(x_1,y_1)$ and marginalize to the last $k-1$ letters. The normalizer is the first marginal's kernel average. It cancels under the power $\lambda$ by induction. A zero normalizer gives a zero target block. If $C\succeq\operatorname{diag}(\nu)$, unselected coordinates can always be appended.

Take a Hermitian adversary $\Gamma$ vanishing on equal answers, of norm $D$, with $\|\Gamma\circ\Delta_i\|\le1$ for the position-disagreement matrices $\Delta_i$. For a random independent fair binary colouring of the output symbols erase entries of $\Gamma$ whose colours agree. The expected matrix is $\Gamma/2$, so some colouring gives norm $D'\ge D/2$. The filtered norms do not increase since erasing same-colour blocks is half the difference with conjugation by the colour sign. Divide by $D'$ to get an off-diagonal block matrix $G$ of norm one. It has a unit eigenvector $z$ of eigenvalue one by sign symmetry. Use $\nu(x)=|z_x|^2$. For $0<\lambda<1$ put
$$
 C=\operatorname{diag}(z)^*\frac{I-\lambda G}{1-\lambda}\operatorname{diag}(z).
$$
Thus $C\succeq\operatorname{diag}(\nu)$ and its quadratic form on the all-ones vector equals one.

For the kernel of equality to the binary colour we claim the stronger bound (2) with an extra factor $2^\lambda$ on the right. For colour probabilities $s/2,t/2$ with $s+t=2$, the contraction in the off-diagonal block of $G$ reduces this by Cauchy–Schwarz to
$$
 [1-(1-\lambda)s^\lambda][1-(1-\lambda)t^\lambda]\ge\lambda^2 .
$$
Both factors are nonnegative since $(1-\lambda)2^\lambda\le1$. Put $s=1+u,t=1-u$ with $0\le u\le1$. After subtraction and division by $1-\lambda$ the inequality is
$$
 1+\lambda+(1-\lambda)(st)^\lambda-s^\lambda-t^\lambda\ge0 .
$$
At zero there is equality. The derivative in the interior is
$$
 \lambda(st)^{\lambda-1}
 \left(s^{1-\lambda}-t^{1-\lambda}-2u(1-\lambda)\right)\ge0
$$
by convexity of $v^{-\lambda}$ averaged over $[t,s]$. This proves the claim, including endpoints by continuity.

For a diagonal phase $S$ of a query to position $i$,
$$
 \|G-SGS^*\|\le 2/D'
$$
since the difference uses only $G\circ\Delta_i$ and its conjugate. Thus
$$
 S C S^*\preceq \left(1+\frac{4\lambda}{(1-\lambda)D}\right) C .
$$
Pair $C^{\otimes m}$ by trace with the Gram matrix of algorithm states indexed by input tuples. This potential starts at one. Each query multiplies it by at most the displayed factor by decomposing into orthogonal address and phase sectors. Free isometries preserve the Gram matrix.

In each terminal output sector, colour every candidate word and include all binary words within radius $h$ of the results. If the original list wins, the true colour word belongs to this expanded list. Use its uniform distribution in the tensor bound from (2), with the extra factor $2^{\lambda k}$. Thus the potential dominates the prior-weighted success times $e^{\lambda A}$ when $A>0$. Empty lists need no bound. Summing gives success at most
$$
 \exp\left(-\lambda A+\frac{4T\lambda}{(1-\lambda)D}\right).
$$
Minimization including limiting values gives (1).

**Sharpness and the nonbinary question.** For fixed $r\ge3$ use a constant-length binary selector surjecting onto the unordered pairs of $r$ symbols. On the remaining $n$ bits take parity and use it to select one of the two elements in a fixed ordering. Fixing the selector embeds parity in every pairwise restriction. A bounded-error quantum algorithm needs at least $n/2$ queries, since its signed mean answer on the restriction is a polynomial of degree at most twice the query count, positively correlated with parity, which is orthogonal to every polynomial of degree below $n$. The degree bound follows by tracking amplitudes, increasing degree by at most one per bit query before squaring.

Read just the selectors on the first $k$ instances. A uniform word from the indicated pairs succeeds with probability $p=2^{-k}\sum_{i\le h}\binom{k}{i}$ on every input. With $L$ independent words success is at least $1-e^{-Lp}$. The binomial type estimate gives $p=\exp(-kR_*(\delta)+O(\log(k+1)))$, proving the stated boundary. At zero distortion $2^k$ words suffice with certainty.

In the notation of [Definition 5.1](https://arxiv.org/pdf/2609.26678#page=42) take $M$ instances and list size $r^{M-K}$, where $K=\lfloor(1-\log_r2)M\rfloor$. This list fits all $2^M$ words, padding if required. Hence certainty costs $O_r(M)$ queries while $KQ(f)=\Omega_r(Mn)$, ruling out the proposed uniform strong direct product. In contrast (1) supplies exponential decay when the saving $M\log2-\log L$ is positive and the query count is a small enough constant times that saving times $Q(f)$, including sublinear savings. For $r=2$ this recovers the full Boolean scale.

## 2. The exact exponent for an arbitrary relation

Now let $\mathcal R\subseteq X\times Y$ be a finite relation with at least one correct answer on every input. Write $e(x,y)=1_{(x,y)\notin\mathcal R}$. Fix $b,R\ge0$ and $0\le\delta\le1$. Take $\lfloor kb\rfloor$ queries, $\lfloor e^{kR}\rfloor$ words and $\lfloor k\delta\rfloor$ allowed mistakes. Denote optimal worst-case success by $p_{k,m}$.

Choose prices $t>0,\ 0<\lambda\le1,\ \beta\ge0$. An advice letter is a probability distribution $g$ of full support on $Y$. Its payoff on $x$ is
$$
 h_g(x)=\left(\sum_y g(y)e^{-\beta e(x,y)/\lambda}\right)^\lambda.
$$
For $\delta=0$ omit $\beta$ and use $K(x,y)=1-e(x,y)$ in place of the exponential. Write $J$ for the all-ones matrix and $S_j$ for each active diagonal query phase indexed by $X$ (one address and one nonzero Fourier frequency). Use positive semidefinite matrices indexed by $X$ and set
$$
 \begin{split}
 F(t,\lambda,\beta)&=\sup\min_x\sum_g h_g(x)(P_g)_{xx},\\
 \sum_g P_g+\sum_j(U_j-e^{-t}S_j^*U_jS_j)&=J.
 \end{split} \tag{3}
$$
Allow any finite choice of advice letters. For a given prior $\mu$ replace the minimum by the $\mu$ average to define $F_\mu$. These optimizations concern one input only. In fact $|X|^2+|X|+1$ letters suffice by preserving the sum of the $P_g$ and the payoff vector by Carathéodory's theorem, using trace-normalized nonzero letters. Zero entries of $g$ can be allowed by continuity.

**Theorem 2.** For every sequence of pool sizes $m=m(k)\ge k$,
$$
 \lim_{k\to\infty}\frac1k\log p_{k,m}
 =\Lambda:=\inf_{t,\lambda,\beta}
 \{tb+\lambda R+\beta\delta+\log F(t,\lambda,\beta)\}. \tag{4}
$$
One iid prior gives the finite bound $e^{k\Lambda}$ on average success for every $m\ge k$ at these budgets. For $m=k$ under any prescribed iid prior $\mu$, the optimal average success has exponent (4) with $F_\mu$. For functions at zero distortion the advice payoff is simply $g(f(x))^\lambda$. For relations it is essential to sum the masses of all valid answers before taking the power.

The one-input query program builds on [Selective quantum direct products, §§2–4](../FixedGraphSpectra/Query.md) and [Pooled quantum queries](../BoundaryProfilesAndQueries/ChainsRates.md), which grew from the phase representation in [NuShen, Alternation Rank, Appendix C](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Computer-Science/Alternation-Rank/paper.pdf). We include the details needed to pass from arbitrary correlated lists in the upper bound to independently drawn words in the lower bound.

### Upper bound

We recall the dual normalization briefly. For a finite letter set containing the uniform distribution, a prior $\pi$ gives the dual of (3)
$$
 \min \operatorname{Tr}(JB),\qquad
 B\succeq\operatorname{diag}(\pi h_g),\qquad
 B\succeq e^{-t}S_jBS_j^* .
$$
A large scalar identity gives strict dual feasibility. The diagonal equations bound the primal because $t>0$. Minimax over $\pi$ gives the worst-case value. These dual minima extend to all advice letters at once. Indeed take nested finite sets with dense union and bounded objectives. For fixed $t$ the phase inequalities bound the $B$ quadratic forms at products of phases applied to the all-ones vector by constant multiples of the objective. Finitely many such vectors span by Fourier inversion on the input strings. Positivity thus bounds $B$, so take a convergent subsequence, including the prior, and use continuity. Finite primal values increase to (3) by approximation.

For the optimizing prior, short $B$ to its support by minimizing its quadratic form over complementary coordinates. This preserves the inequalities since the phases are diagonal and unitary, and does not increase the objective. On the support let $D_\pi=\operatorname{diag}(\sqrt\pi)$, $A_0=D_\pi^{-1}BD_\pi^{-1}$. Its least eigenvalue $a$ is positive by the uniform advice and at most $F$ by the Rayleigh quotient at $\sqrt\pi$. For a unit least eigenvector $z$ put $\nu(x)=|z_x|^2$ and $C=\operatorname{diag}(z)^*A_0\operatorname{diag}(z)/a$, extending by zero. Then
$$
 \operatorname{Tr}(JC)=1,\quad C\succeq\operatorname{diag}(\nu),\quad
 C\succeq F^{-1}\operatorname{diag}(\nu h_g),\quad
 C\succeq e^{-t} S_j C S_j^* .
$$

In a terminal sector use the uniform law on the output list as the joint advice in (2). On every winning tuple its powered kernel average is at least $e^{-k(\lambda R+\beta\delta)}$ from just one successful word. By (2) applied with the factor $F^{-1}$ per selected coordinate, the same potential as in §1 gives the upper bound in (4) at these prices. For fixed $\mu$ and $m=k$ use $B^{\otimes k}$ directly with initial potential $F_\mu^k$. A subsequence of priors along minimizing prices converges on the finite simplex. For each fixed algorithm and finite $k,m$, average success is continuous in the prior, giving the single-prior assertion.

### Weighted queries

Replace each active phase by $e^{-t/2}$ times itself and keep the idle sector unchanged. Use unnormalized probabilities. The one-input weighted payoff optimized over finite query plans has supremum (3). Indeed the active-label Gram matrices summed over steps give $U_j$ by telescoping, and the output advice sectors give $P_g$. Conversely factor and stack the matrices in these sectors, obtaining vectors $u_x,v_x$ with the $U_j,P_g$ as respective component Grams. Let $O_x$ be the ordinary active query. Equality of Grams gives an isometry
$$
 |0\rangle\oplus e^{-t/2}O_xu_x\longmapsto v_x\oplus u_x.
$$
Feed $\ell$ fresh slots of amplitude $1/\sqrt\ell$ successively through this isometry, querying the recycled memory with attenuation before each step, and saving completed advice slots. With initial memory $u_x/\sqrt\ell$ the identity produces $\ell$ direct-sum copies of $v_x/\sqrt\ell$. Starting instead with zero memory is physical and costs norm at most $\|u_x\|/\sqrt\ell$ by contractivity. This proves the claim.

### Lower bound by types and random lists

Fix a finite advice set $\mathcal G$ of full-support distributions containing the uniform law, and a step limit $\ell$. Write $F_0$ for the weighted plan value with these restrictions, including $t=0$ and $\lambda=0$. At $\lambda=0$ use payoff one, the continuous extension for this finite set. Denote the corresponding infimum in (4) by $\Lambda_0$. Either worst-case or fixed-prior objectives can be used throughout this argument.

Use blocks of length $d$. Average over a uniformly permuted fixed input type on a block, or over $\mu^{\otimes d}$ for the fixed-prior result. A record consists of an ordinary query cap $0\le u\le\ell d$ and a joint count table $N=(N_{xg})$ of the inputs and output advice labels in that block. Write $P(u,N)$ for the supremal probability of that table using the cap. Ignore records with zero probability. These probabilities concern actual advice outputs, before any list is drawn. There are at most polynomially many records for fixed $\ell,\mathcal G,X$.

Tensor a near-optimal one-input weighted plan over the block. Its average payoff approaches or exceeds $F_0^d$. Expand the amplitude by the number of active queries at each step and by the terminal table. There are at most $B_d=(d+1)^{\ell+|X||\mathcal G|}$ histories. For each history the total active count $u$ gives amplitude factor $e^{-tu/2}$. After removing it the averaged squared norm is at most $P(u,N)$. Indeed project onto the prescribed active count at each step, flagging any miss permanently, and reversibly sort active addresses into the required number of ordinary calls, then undo the sort. A failed branch may output any advice. The final table test is used only for the analysis. Cauchy–Schwarz over histories yields
$$
 d\log F_0-2\log B_d
 \le\max_{u,N}
 \left\{\log P(u,N)-tu+\sum_{x,g}N_{xg}\log h_g(x)\right\}. \tag{5}
$$

For each table choose conditional probability vectors $W_{xg}$ on $Y$, supported on valid answers at zero distortion. Put
$$
 J_W=\sum_{x,g}N_{xg}\operatorname{KL}(W_{xg}\Vert g),
 \qquad E_W=\sum_{x,g,y}N_{xg}W_{xg}(y)e(x,y).
$$
The last sum in (5) equals $\max_W(-\lambda J_W-\beta E_W)$ by exponential tilting, also at $\lambda=0$ by choosing valid answers. At zero distortion use $E_W=0$ and omit $\beta$.

Take the compact convex hull of the tuples $(u,E_W,J_W,\log P(u,N))$ and use bars for mixture averages. Add $d(tb+\beta\delta+\lambda R)$ in (5) and minimize over prices. By the affine minimax theorem, compactness being needed only on the mixture side, some finite mixture satisfies
$$
 \bar u\le db,\quad \bar E\le d\delta,\qquad
 \overline{\log P}-[\bar J-dR]_+\ge d\Lambda_0-2\log B_d . \tag{6}
$$
Indeed the nonnegative unbounded prices enforce the first two constraints, and $\lambda\in[0,1]$ gives exactly the positive part. A feasible mixture exists by guessing uniform advice with zero queries and choosing valid $W$.

Use $M$ independent blocks with the same input law as above. Allocate $\lfloor M\rho_i\rfloor$ blocks to each mixture component of weight $\rho_i$. Fill the bounded number of leftovers by guessing answers, using them identically in every word. Run the designated advice algorithms separately. The event that all designated tables occur has log probability at least $M\overline{\log P}-O(1)$ in the supremum. Conditional on any such inputs and advice, draw $\lfloor e^{MdR}\rfloor$ words independently, using $g$ at each designated site with advice $g$, independently over sites.

For a single drawn word, group the sites by mixture component, $x$ and $g$. In each group of size $n'$ require a conditional type approximating $W_{xg}$. Round counts $n'W_{xg}(y)$ down and put the remainder on a valid answer. The total number of mistakes on the designated sites is then at most $Md\delta$ by (6). Each group has probability at least
$$
 (1+n')^{-|Y|}\exp(-n'\operatorname{KL}(\widehat W_{xg}\Vert g))
$$
by the multinomial type bound, where the hat denotes the rounded vector. The finitely many groups give a combined lower bound $\exp(-M\bar J-o(M))$ by full support and continuity. This test uses $x$ only in the proof. Consequently the conditional probability of some such word is at least $\exp(-M[\bar J-dR]_+-o(M))$ by $1-(1-p)^L\ge(1-e^{-1})\min(1,Lp)$. Guessing all leftover answers correctly costs only a constant factor. Thus the achieved log probability is at least
$$
 M(d\Lambda_0-2\log B_d)-o(M). \tag{7}
$$
All integer query caps fit the original budget. For a fixed prior take $M=\lfloor k/d\rfloor$, guessing any remaining answers. Let $k$ and then $d$ tend to infinity.

For worst-case inputs, use only the first $k$ coordinates of the pool. Symmetrization gives each input type its optimal average guarantee throughout the type. Mixing uniformly over the polynomially many types costs $o(k)$ in log probability. Take least favourable types $\tau_k$ along a subsequence realizing the lower limit of the least optimized log probabilities divided by $k$. Pass further so $\tau_k/k\to\eta$.

For large fixed $d$ round $d\eta$ to a count vector $\alpha$ with the same support and bounded rounding errors. Use
$$
 M=\min_{\alpha_x>0}\lfloor\tau_k(x)/\alpha_x\rfloor,\qquad r=k-dM .
$$
Then $dM/k\to f_d=\min_{\eta_x>0}d\eta_x/\alpha_x$ and $f_d\to1$. Upon randomly permuting the $k$ inputs the probability of type $\alpha$ in each of the first $M$ blocks is
$$
 \left(\binom d\alpha\right)^M\binom r{\tau_k-M\alpha}\bigg/\binom k{\tau_k}.
$$
Its normalized log has lower limit at least $f_d d^{-1}\log\binom d\alpha-H(\eta)$ by the multinomial estimate, with $H$ here the entropy of the full vector. This tends to zero. Conditional on that event the blocks are independently uniform within their type. Apply (7) and guess the remaining $r$ answers in common across the list, losing at most $r\log|Y|$ in log probability. First taking $k\to\infty$ and then $d\to\infty$ gives the lower bound $\Lambda_0$.

### Removing the restrictions

For $b>0$, use increasing step limits and nested finite advice sets with dense union. The objectives of the price minimizations are continuous on compact price boxes by uniform continuity of the finite-step contractions and payoffs, uniformly over the plans at any fixed step limit. Their minima lie in a common compact box since $F_0\ge1/|Y|$ and the coefficients of $t$ and any retained $\beta$ are positive. They increase to the minimum of the pointwise supremum by taking a convergent subsequence of minimizers and bounding from below by each earlier objective. For positive $t,\lambda$ the supremum uses exactly (3). At $\lambda=0$ or $t=0$ the unrestricted weighted value is one by guessing or reading the entire input and approximating deterministic advice. These endpoints cannot reduce the infimum since (4) is at most zero. For $b=0$ use just zero-query plans. Their value is the limit of (3) as $t\to\infty$ at fixed $\lambda,\beta$. Indeed the diagonal bounds give bounded matrices at large $t$, using the uniform bound on the number of letters. Any limiting feasible point has $\sum P_g\preceq J$, making each $P_g$ a nonnegative multiple of $J$ and any unused probability free to assign. The same compact minimization argument now applies with $t$ omitted. This completes the proof of (4).

## 3. The information threshold for lists

The zero set of the exponent has a second description. For each full-support prior $\pi$ on $X$ use the **undamped** constraint in (3), setting $t=0$ and replacing advice by any finite labels $z$. Write
$$
 \Pr(Z=z\mid X=x)=(P_z)_{xx},\qquad
 c_x=\sum_j(U_j)_{xx}.
$$
Choose an arbitrary classical conditional law of $Y$ given $X,Z$. In this section the letters $X,Y$ also denote random variables in the corresponding sets. Let $\mathcal C_\pi$ be the upward region of triples
$$
 \left(\sum_x\pi_x c_x,\ I_\pi(X;Y\mid Z),\ \mathbb E_\pi e(X,Y)\right)
 \tag{8}
$$
over these choices. The conditional law using $X$ is a mathematical witness. The decoder sees only advice.

**Theorem 3.** The exponent in (4) is zero exactly on $\bigcap_{\pi}\mathcal C_\pi$. Outside, success decays exponentially. From any point in the intersection, increasing the query budget per selected input strictly, and increasing each positive list rate and positive distortion allowance strictly, gives worst-case success $1-\exp(-\Omega(k))$ or better. Zero list rate and zero distortion may stay zero. Distortion at least one is trivial. In the function case at zero distortion the information coordinate reduces to $H_\pi(f(X)\mid Z)$.

**Separation.** For fixed $\pi$ the region is convex by randomizing the choice and retaining that choice in $Z$. It is closed. Indeed bound the cost on a convergent sequence, which bounds the matrices $U_j$ by full support. Reduce the number of labels by preserving the sum of $P_z$, the error and the conditional information using trace-normalized nonzero letters. Both scalar contributions are homogeneous and continuous by the finite entropy formula, taking zero contributions on zero masses. Carathéodory and compactness give the claim.

For a point outside this region, strict separation gives nonnegative $u,v,w$ with
$$
 ub+vR+w\delta<
 \inf\left(u\sum_x\pi_x c_x+vI_\pi(X;Y\mid Z)+w\mathbb E_\pi e(X,Y)\right).
$$
We may increase $u,v$ slightly to make them positive. For any fixed advice channel the infimum of the last two terms over conditional laws is the average over $Z$ of the conditional minimum, over distributions $g$ on $Y$, of the conditional mean of
$$
 d_g(x)=-v\log\sum_y g(y)\exp(-w e(x,y)/v).
$$
Indeed the mean relative entropy of the conditional laws given $X,Z$ against $g_Z$ is minimized by the $Y$ marginal given $Z$, giving the conditional information. Minimizing first over the conditional laws instead gives the formula by tilting.

Use prices $(t,\lambda,\beta)=\epsilon(u,v,w)$ for small positive $\epsilon$, retaining the soft exponential kernel **even at zero distortion** for this upper bound. The argument of (2) still applies. The single-input payoff is $\exp(-\epsilon d_g(x))$. For the prior-average program,
$$
 1-F_\pi=\min\left((1-e^{-\epsilon u})\sum_x\pi_x c_x+
 \sum_{x,g}\pi_x(1-e^{-\epsilon d_g(x)})(P_g)_{xx}\right).
$$
The left side is $O(\epsilon)$ even by guessing, so the minimizing matrices are uniformly bounded. Use the same finite label bound as in (3). Passing to subsequential limits after division by $\epsilon$ gives an undamped feasible point with objective at least the separated infimum, since $0\le d_g\le w$ uniformly. The worst-case program satisfies $F\le F_\pi$. The selective upper bound therefore has strictly negative exponent at these prices.

**Achieving the region with slack.** Use the finite-plan realization of [Selective quantum direct products, §5](../FixedGraphSpectra/Query.md) for an undamped feasible point. To recall the construction, take $B>\max c_x$, feed $\ell$ slots of amplitude $1/\sqrt{\ell+B}$ through the isometry above and prepare the exact starting memory $u_x/\sqrt{\ell+B}$ from a separate branch of squared norm $B/(\ell+B)$ by reading and uncomputing the input. Use spare orthogonal amplitude to complete this branch. Finally read the input on memory and spare sectors, recording a separate fully informed label. The output channel is the desired one with probability $\ell/(\ell+B)$ and fully informed otherwise, with the branch recorded. The total active query mass on $x$, the sum of the probabilities of occupying active addresses just before each query, is at most $(\ell c_x+3nB)/(\ell+B)$ for strings of length $n$. On the fully informed branch take a correct answer. Thus cost increases arbitrarily little, while neither of the other coordinates increases.

Fix the enlarged budgets $b',R',\delta'$. For **every** input distribution $\sigma$, including boundary distributions, one can obtain a finite plan with strict slack in cost and in each positive allowance, preserving any required zeros. To see this take a full-support prior $\pi=(1-\eta)\sigma+\eta\,\mathrm{Uniform}(X)$ for small $\eta>0$. For any fixed plan and conditional answer law each of the three coordinates at $\sigma$ is at most its value at $\pi$ divided by $1-\eta$. For the information this follows by concavity in the input law, writing it as $H(Y\mid Z)-H(Y\mid X,Z)$. Use the preceding realization at $\pi$. For this plan take $g_z$ to be the conditional marginal of $Y$ given $z$ under $\pi$. Then the mean relative entropy against $g_z$ at $\pi$ equals the information and the same multiplicative estimate holds at $\sigma$ by linearity. All relevant relative entropies are finite by full support. Any zero error or zero relative entropy holds pointwise on possible input-label pairs.

These strict linear inequalities with the chosen $g_z$ hold on a neighbourhood of $\sigma$. By compactness choose finitely many plans with a common positive margin, valid on a cover of the simplex. Pad to a common finite length $s$. On the first $k$ inputs estimate the empirical input law by reading a sufficiently small constant fraction of $k$ randomly chosen strings with replacement. This spends less than a quarter of the cost slack, and yields arbitrarily small fixed total variation error with exponentially high probability by Hoeffding. Choose a plan valid for the estimate. By finiteness the mean constraints retain slack at the true type if the estimate is sufficiently accurate.

Apply the plan independently to the $k$ inputs. At each step cap simultaneous active addresses at the ceiling of $k$ times the estimated mean active mass of that step plus $k$ times a small common margin. Choose this margin less than a quarter of the cost slack divided by $s$ and estimate finely enough that the true mean is below each cap by a constant times $k$. These caps and sampling fit $\lfloor kb'\rfloor$ for large $k$. In the ideal tensor plan the number of active addresses at each step is distributed as a sum of independent Bernoulli variables. Projecting onto each cap and packing addresses as in §2 loses exponentially small final norm by Hoeffding and telescoping the $s$ contractions on the ideal trajectory.

In the ideal output, temporarily sample independent answers from the witness laws given each input and label. With exponentially high probability the error count fits the allowance and, if $R'>0$, the sum of the log likelihood ratios against the corresponding $g_z$ is at most $k(R'-\gamma)$ for some $\gamma>0$. This uses Hoeffding for finitely many bounded random quantities on their supports and the strict mean inequalities. A required zero error holds surely. For all but exponentially small probability of the labels, the conditional probability of this event is at least one half. A word drawn using just the $g_z$ therefore succeeds with probability at least $\tfrac12 e^{-k(R'-\gamma)}$ on such labels by change of measure. Independent list draws prove the desired guarantee. If $R'=0$, the witness laws agree with $g_z$ on all possible pairs and a single draw already suffices with exponentially small failure. Returning to the capped algorithm changes these probabilities by exponentially little.

Finally at the original budgets run the slack construction on $\lfloor(1-\epsilon)k\rfloor$ inputs and guess the remainder uniformly in common across the whole list. When $b>0$ choose all enlarged positive allowances small enough to fit after this reduction. If $b=0$, the undamped plans at full-support priors have $U_j=0$ and every $P_z$ proportional to $J$. Thus $Z$ is independent of $X$ and it may be dropped by averaging the answer law over $Z$, since $I(X;Y)\le I(X;Y,Z)$. For $R>0$ concatenate independent sublists for the finitely many plans of the cover, each at a strictly intermediate positive rate, using no estimation or queries. This fits the enlarged rate and one sublist always works. For $R=0$ the condition gives, for each full-support prior, an input-independent answer distribution with expected error at most $\delta$. By continuity and finite minimax one distribution works on every input, so independent guessing works at enlarged positive distortion or exactly when $\delta=0$. Hence in every case the loss in normalized log success at the original budgets is at most $\epsilon\log|Y|$ in the limit. Let $\epsilon$ decrease to zero. This proves Theorem 3.
