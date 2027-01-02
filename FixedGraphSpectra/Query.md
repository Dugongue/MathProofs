# Selective quantum direct products for relations, with the exact success exponent

## 1. Statements

Let $R\subseteq X\times Y$ be a finite relation, with $X$ any nonempty promise set of strings of length $n$ over a finite alphabet, and at least one valid answer on each input. Let $Q(R)$ be quantum query complexity at worst-case success $2/3$. The standard answer-register addition oracle in a Fourier basis has finitely many active labels $j$ with diagonal phase matrices $S_j$ indexed by $X$. For binary input these phases are signs. An inactive label has phase one. A query to a list of inputs addresses **one** position in one string, allowing superpositions over all positions and all strings. We count ordinary queries, allow unlimited input-independent computation and impose no round bound.

Of $m\ge k$ inputs the algorithm chooses $k$ distinct indices and reports an answer for each. It succeeds if at most $\lfloor k\delta\rfloor$ of those answers are invalid, where $0\le\delta\le1$. Denote its optimal worst-input success with $\lfloor kb\rfloor$ queries by $p_{k,m}(b,\delta)$.

**Theorem 1 (uniform strong selective direct product).** For every finite relation with $Q(R)>0$, a single distribution $\nu$ on $X$ works for every $m\ge k\ge1$. With at most $kQ(R)/512$ queries the average probability of answering all $k$ selected instances correctly under $\nu^{\otimes m}$ is at most $\exp(-k/512)$.

**Theorem 2 (exact rate).** For every sequence $m=m(k)\ge k$,
$$
 \lim_{k\to\infty} k^{-1}\log p_{k,m}(b,\delta)
 =\inf_{t>0,\ s\ge0}\{tb+s\delta+\log F(t,s)\}. \tag{1}
$$
When $\delta=0$ drop $s$ and use exact correctness payoffs below. Logarithms are natural. The one-instance value $F$ is given by a fixed-size semidefinite program in §2. Even a superexponential pool of instances has the same worst-case success exponent as $m=k$. For $m=k$ under any fixed iid input distribution $\mu$ the same formula holds with $F_\mu$ from §2. Moreover for each $(b,\delta)$ **one** prior attains the worst-case exponent for every pool sequence. Under this iid prior the finite-$k$ optimal average success is at most $\exp(k\Lambda)$ for every $m\ge k$, where $\Lambda$ is the right hand side of (1). Theorems 1 and 2 concern selection of distinct instances, not list decoding.

**Theorem 3 (sharp threshold).** A one-instance optimization $C_\delta$ in §5 separates exponential decay for $b<C_\delta$ from success $1-\exp(-\Omega(k))$ or better for $b>C_\delta$. At equality the exponent in (1) is zero. For perfect recovery, $C_0$ is the infimum of the worst-input total active query mass over exact one-copy algorithms.

**Context.** [Beame, Kornerup and Whitmeyer](https://arxiv.org/abs/2609.26678), Definition 1.1 and §4, establish strong selective direct products for functions and give adversary criteria for relations. [Ben-David and Ebtehaj](https://arxiv.org/abs/2610.06835), Theorem 9.8, prove an ordinary distributional direct product theorem for search problems. For Boolean functions with $m=k$ and $\delta=0$, [Blanchi, Theorem 1](https://lucablanchi.it/ai-math/amortized-quantum-query-complexity) studies finer asymptotics in the critical window. Our selective bound covers all finite relations directly in terms of their bounded-error complexity. We use the catalyst method of [Belovs and Yolcu](https://arxiv.org/abs/2301.02003) and the cost-sector argument of [Pooled quantum queries](../BoundaryProfilesAndQueries/ChainsRates.md), building on [NuShen, Appendix C](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Computer-Science/Alternation-Rank/paper.pdf). The proof combines a stationary attenuated Gram program, its normalization on unselected coordinates, and recovering its full exponent with hard query caps. Background includes [Špalek](https://arxiv.org/abs/quant-ph/0703237) and [Lee and Roland](https://arxiv.org/abs/1104.4468).

## 2. An unbounded number of rounds in one finite program

Write $e(x,y)=1_{(x,y)\notin R}$. For $\delta>0$ use $h_y(x)=\exp(-s e(x,y))$, and for $\delta=0$ use $h_y(x)=1-e(x,y)$. Let $J$ be the all-ones matrix. Take positive semidefinite matrices $P_y,U_j$ indexed by $X$, one $U_j$ per active label. With $a=\exp(-t)$ put
$$
 F(t,s)=\max\min_x\sum_y h_y(x)(P_y)_{xx},\qquad
 \sum_y P_y+\sum_j(U_j-a S_j^*U_j S_j)=J. \tag{2}
$$
The fixed-prior value $F_\mu$ instead maximizes the $\mu$ average. Both values lie in $[1/|Y|,1]$ by uniform guessing and the diagonal constraints. For $t>0$ the feasible region is compact because
$$
 \sum_y(P_y)_{xx}+(1-a)c_x=1,\qquad c_x=\sum_j(U_j)_{xx}. \tag{3}
$$

Imagine an attenuated oracle multiplying the amplitude of each active label by $\sqrt a$ in addition to its phase. Do not renormalize. The payoff uses the resulting squared amplitudes. A finite algorithm gives feasible matrices by summing the pre-query Gram matrices in each active label over time. Indeed each query changes the state Gram matrix by $\sum_j(a S_j^* U_{j,\mathrm{step}} S_j-U_{j,\mathrm{step}})$, and the terminal Gram splits over answer sectors after purifying the algorithm.

Conversely factor $U_j$ as the Gram of vectors $u_{j,x}$ and stack them in orthogonal active labels to form $u_x$. Factor and stack the $P_y$ as answer vectors $v_x$ in the same way. Write $O_x$ for the undamped query on the active space. Equation (2) gives an input-independent isometry on the indicated span,
$$
 |0\rangle\oplus\sqrt a\,O_xu_x\ \longmapsto\ v_x\oplus u_x ,
 \tag{4}
$$
by equality of Gram matrices. Extend with workspace. For a positive integer $l$, distribute a unit input over $l$ orthogonal time slots, each with amplitude $1/\sqrt l$. At each step query the memory with attenuation, leaving untouched slots inactive, and apply (4) to the next slot and memory. Store the answer in that slot and recycle the memory. With initial memory $u_x/\sqrt l$ the final slots are $l$ copies of $v_x/\sqrt l$ in direct sum and the memory returns unchanged. This is an ideal vector identity. Starting with zero memory instead is physical in the attenuated model and changes the final vector by at most $\sqrt{c_x/l}$ by contractivity. The first query on empty memory can be omitted. Thus finite-round weighted values increase to (2). The same isometry argument applies at $a=1$ for any given feasible point with finite $c_x$.

## 3. A dual that pays only for selected instances

For prior $\pi$ the dual minimizes $\operatorname{Tr}(JB)$ subject to
$$
 B\succeq\operatorname{diag}(\pi h_y)\quad(\forall y),
 \qquad B\succeq a S_j B S_j^*\quad(\forall j). \tag{5}
$$
The primal is feasible and bounded, and a sufficiently large scalar matrix is strictly dual feasible. Minimax over $\pi$ gives the worst-case value. One can attain the combined dual minimum. Restrict the input set to distinct oracle strings. Products of the phases applied to the all-ones vector span the whole input space by finite Fourier inversion. Iterating (5) bounds the $B$-quadratic form on each of these finitely many spanning vectors by a constant times $\operatorname{Tr}(JB)$. Since $B\succeq0$, every objective sublevel is bounded, proving attainment.

Restrict a minimizing pair to the support of $\pi$, putting $D=\operatorname{diag}(\sqrt\pi)$ there. For this restriction we first ensure that $B$ vanishes off that support. Dropping rows and columns alone might increase its objective. Instead use the positive form on the support obtained by minimizing the full quadratic form over the complementary coordinates. This is the Schur complement with the Moore–Penrose inverse, equivalently the squared distance of the retained Gram combination to the span of the discarded Gram vectors. It still dominates each diagonal payoff there, and satisfies the phase inequalities since every diagonal phase permutes the choices of complementary coordinates bijectively. Its objective on the all-ones vector cannot increase. Extend by zeros if needed. Hence this is also optimal.

On that support put $A=D^{-1}BD^{-1}$. Then $A\succeq\operatorname{diag}(h_y)$ for each $y$, so $A\succeq I/|Y|$ by summation. Its least eigenvalue $\lambda$ is at most $F(t,s)$, by the Rayleigh quotient at $\sqrt\pi$. For a unit eigenvector $z$ at $\lambda$, set $\nu(x)=|z_x|^2$ and
$$
 C=\operatorname{diag}(z)^*(A/\lambda)\operatorname{diag}(z)
$$
extended by zeros. We obtain
$$
 \operatorname{Tr}(JC)=1,\quad C\succeq \operatorname{diag}(\nu),\quad
 C\succeq \lambda^{-1}\operatorname{diag}(\nu h_y),\quad C\succeq a S_j C S_j^* .
 \tag{6}
$$
In fact $\lambda=F(t,s)$ since $\lambda C$ with prior $\nu$ is feasible in (5).

Use $C^{\otimes m}$ as a potential, paired by trace with the current Gram matrix. It starts at one. One ordinary query multiplies it by at most $e^t$, by (6) on the addressed component and summation over orthogonal address sectors, including inactive sectors. An answer specifying any $k$ distinct indices and corresponding labels has product payoff on those indices. The potential matrix dominates the diagonal prior $\nu^{\otimes m}$ times that payoff times $F^{-k}$, by tensoring the two different terminal bounds of (6). Sum over all answer sectors. Consequently the probability of at most $\lfloor k\delta\rfloor$ mistakes averaged over this prior obeys
$$
 \Pr[\mathrm{success}]\le e^{tT+sk\delta} F(t,s)^k \tag{7}
$$
for $T$ queries. The term in $s$ is absent for exact recovery. In the fixed-prior case with $m=k$ use $B^{\otimes k}$ directly in (5), starting at $F_\mu^k$. No change of prior is needed.

**A single hard distribution.** Take prices approaching the infimum in (1). The corresponding priors $\nu$ in (6) have a convergent subsequence, chosen without reference to $k,m$ or an algorithm. For each fixed algorithm with $T\le kb$ its success probability under the iid prior is continuous in the prior. Passing to the limit in (7) gives the bound $\exp(k\Lambda)$ simultaneously for all such algorithms and pool sizes. Since optimal average success is at least optimal worst-input success, the matching lower bound on the exponent in §4 also proves the assertion for this hard distribution.

**Uniform constants.** Take $q=Q(R)\ge1$, $t=1/q$ and exact payoffs. If $F\ge1-1/256$, (3) gives $c_x\le 2q/256$ since $1-e^{-1/q}\ge1/(2q)$. Use (4) with $l=q$, zero initial memory and the first call omitted. The attenuations can be implemented with ordinary queries by writing loss into permanent failure sectors and leaving them inactive thereafter. Correct amplitude on the surviving sectors is at least $\sqrt{255/256}-\sqrt{2/256}$, whose square exceeds $2/3$. This contradicts $q$, even for $q=1$. Hence (7) proves Theorem 1.

## 4. Recovering the exponent with a hard budget

It remains to match (7). Ignore all but the first $k$ inputs. Write $F_l(t,s)$ for the supremum of the one-copy attenuated payoff in $l$ steps, allowing inactive queries. Use the worst-input payoff, or its fixed-prior average throughout for the distributional version. Allow $t=0$. This function is continuous at finite prices by telescoping the difference of the contractions in any fixed plan, uniformly over plans. Define
$$
 \Lambda_l=\inf_{\theta\ge0}\{\log F_l(t,s)+\theta\cdot w\},\qquad
 \theta=(t,s),\quad w=(b,\delta).
$$
As before discard the second coordinate when $\delta=0$.

**A finite block.** Fix a block size $d$ and an input type $\alpha$ (multiplicities summing to $d$). Average over its uniform type class. For the fixed-prior assertion simply use $\mu^{\otimes d}$ instead. For integer caps $c=(u,v)$ with $0\le u\le ld$, $0\le v\le d$, let $P(c)$ be the supremal average probability of making at most $v$ errors with $u$ ordinary queries. Use $v=0$ when the second coordinate is dropped. All $P(c)\ge |Y|^{-d}$.

Tensor a near-optimal one-copy plan $d$ times. Its averaged payoff approaches or exceeds $F_l^d$, by pointwise domination in the type case and independence for the product prior. Expand the final amplitude by the exact number of active labels at each of the $l$ steps and the final number of errors. There are at most $L=(d+1)^{l+1}$ histories. The error projection depends on the input only in the analysis. A history with active counts summing to $u$ and $v$ errors carries the scalar $\exp(-\theta\cdot c/2)$ after weighting the terminal amplitudes by square roots of payoffs. For exact recovery retain only zero-error histories.

After removing the scalar, its mean squared norm is at most $P(c)$. Indeed, project onto the prescribed active count before each ordinary batch, flagging a failure permanently on a miss. Within the retained subspace, reversibly sort the active addresses into the specified number of query registers, query them and undo the sorting. This uses exactly the count of ordinary queries in that step. A failed branch may give arbitrary answers. At the end the event of exactly $v$ mistakes on the retained branch is contained in the required success event. Cauchy–Schwarz over histories therefore gives
$$
 F_l(t,s)^d\le L^2\max_c e^{-\theta\cdot c}P(c).
$$
By finite linear programming duality there are mixture weights $\rho_c$ with
$$
 \sum_c \rho_c c\le dw,\qquad
 \sum_c \rho_c\log P(c)
 =\inf_{\theta\ge0}\{\theta\cdot dw+\max_c(\log P(c)-\theta\cdot c)\}
 \ge d\Lambda_l-2\log L.
$$
The left objective is taken at a maximizing feasible mixture. Among $M$ blocks assign $\lfloor M\rho_c\rfloor$ to each plan and fill leftover blocks with uniform guesses at zero caps. Rounding loses at most a constant depending on $d,l,Y$. On independent blocks the probability of simultaneous success has logarithm at least
$$
 M(d\Lambda_l-2\log L)-O_{d,l,Y}(1)
 \tag{8}
$$
in the supremum. Total caps are bounded componentwise by $Mdw$. For a fixed prior use $M=\lfloor k/d\rfloor$ and guess the remainder. Taking first $k$ and then $d$ to infinity proves a lower exponent of $\Lambda_l$.

**Uniformity over inputs.** A plan for a type can be symmetrized by a random permutation. Mixing the symmetrized plans uniformly over the polynomially many types costs $o(k)$ in log probability relative to the least of their optimized type averages. Choose these least favorable types $\tau_k$ along a subsequence realizing the lower limit of their normalized log values. Pass to a further subsequence with $\tau_k/k\to\eta$.

For each sufficiently large fixed $d$ round $d\eta$ to a type $\alpha$ supported exactly on the support of $\eta$, with bounded rounding errors. Put
$$
 M=\min_{x: \alpha_x>0}\lfloor\tau_k(x)/\alpha_x\rfloor,\qquad r=k-dM .
$$
Then $dM/k\to f_d=\min_{\eta_x>0}d\eta_x/\alpha_x$, and $f_d\to1$. Under a random permutation the probability that each of the first $M$ blocks has type $\alpha$ is
$$
 \frac{\binom{d}{\alpha}^{M}\binom{r}{\tau_k-M\alpha}}{\binom{k}{\tau_k}} .
$$
Its normalized log has lower limit at least $f_d d^{-1}\log\binom{d}{\alpha}-H(\eta)$, tending to zero as $d\to\infty$ by the multinomial entropy estimate. Conditional on this event the blocks are independently uniform within their type. Apply (8) and guess the $r$ remaining answers, losing at most $r\log|Y|$ in log probability. The total integer caps fit the original floors. Dividing by $k$ and then taking the two limits again gives the lower exponent $\Lambda_l$.

**Removing the step limit.** For positive $b$ the minimizing prices lie in a common compact box because $F_l\ge1/|Y|$ and every retained coordinate of $w$ is positive. The increasing continuous objectives have minima converging to the infimum of their pointwise supremum. Indeed take a convergent subsequence of minimizers and bound from below by each fixed earlier objective there. By §2 this supremum uses $F$ for $t>0$, and at $t=0$ it has payoff one by reading the whole input. Reading the input also gives $F(t,s)\ge e^{-nt}$, so the boundary $t=0$ adds no smaller value.

For $b=0$ let $G(s)$ be the optimal payoff of guessing without any queries. Both $F_l$ and $F$ dominate $G$. As $t\to\infty$, (3) bounds all variables uniformly, and every limiting feasible point satisfies $\sum_yP_y\preceq J$. Each $P_y$ is then a nonnegative multiple of $J$, so the payoff cannot exceed $G$. Thus both infima use the same guessing value at every fixed $s$. This proves (1) in all cases, and its fixed-prior version with $F_\mu$.

## 5. A one-instance threshold

Use the feasible region of (2) at $a=1$. For such a point let
$$
 d_x=\sum_y e(x,y)(P_y)_{xx}.
$$
Define
$$
 C_0=\inf_{d_x=0\ \forall x}\max_x c_x,\qquad
 C_\delta=\sup_\pi\ \inf_{\sum_x\pi_xd_x\le\delta}\sum_x\pi_xc_x
 \quad (0<\delta\le1),
 \tag{9}
$$
where $\pi$ ranges over input distributions and both infima use this undamped feasible region. Reading all symbols witnesses finiteness.

**Turning the program into actual expected costs.** The active mass of a step on a fixed input is the squared norm of its projection onto all active query labels. The sum over steps is the total active mass, even if these projections are never measured. Every ordinary algorithm yields its mass and error profiles in (9) by Gram telescoping. Conversely each feasible point can be realized with errors at most $d_x$ and total active masses at most $c_x+\varepsilon$ simultaneously for any $\varepsilon>0$.

Indeed fix $B\ge\max_x c_x$ with $B>0$. Prepare the $l$ time slots of §2 with amplitude $1/\sqrt{l+B}$ each and a separate branch of squared norm $B/(l+B)$. On this branch read the input coherently, prepare memory $u_x/\sqrt{l+B}$ and orthogonal spare amplitude $\sqrt{(B-c_x)/(l+B)}$, then uncompute the input. These are absolute amplitudes in the whole state. The controlled preparation exists by normalization on the branch and uses at most $2n$ queries active only there, with inverse queries implemented by reversing Fourier frequencies. Use (4) at $a=1$ for $l$ steps. The exact seed keeps the active mass at each step equal to $c_x/(l+B)$. Finally solve the input exactly on the memory and spare sectors of total mass $B/(l+B)$, leaving answer slots untouched. Thus the error is $ld_x/(l+B)$ and the total active mass is bounded by
$$
 \frac{l c_x+3nB}{l+B}.
$$
Taking $l$ large proves the assertion, in particular the operational interpretation of $C_0$.

**Below the threshold.** Suppose $0<\delta<1$ and $b<C_\delta$. Choose $\pi$ making the inner value in (9) larger than $b$. As a function of the allowed mean error this inner value is finite, convex and nonincreasing on $[0,1]$ by mixing feasible points. A supporting slope $-\beta\le0$ at $\delta$ gives
$$
 \inf_{a=1}\max_x(c_x+\beta d_x)>b+\beta\delta.
 \tag{10}
$$
Indeed the same lower bound holds with the maximum replaced by the $\pi$ average. Here $\inf_{a=1}$ means an infimum over the undamped feasible points.

Set $s=\beta t$. At positive $t$, define $d_x$ by the same diagonal sum on the attenuated matrices. Then
$$
 1-F(t,\beta t)=\min\max_x\big((1-e^{-t})c_x+(1-e^{-\beta t})d_x\big).
$$
By reading the input this is $O(t)$, so at minimizers all $c_x$ stay bounded as $t\downarrow0$. All matrices therefore stay bounded. Taking subsequential limits gives undamped feasible points, and the lower limit after division by $t$ is at least the left side of (10). Hence the exponent in (1) is strictly negative. For $\delta=0$ replace the second term inside the maximum by $d_x$. Then $d_x=O(t)$ at minimizers, and the corresponding lower limit is at least $C_0$. For $\delta=1$ the threshold is zero.

**Above the threshold.** If $b>C_0$ a single finite exact plan has worst-input total active mass strictly below $b$. For $0<\delta<1$ and $b>C_\delta$, for each distribution $\pi$ take a feasible point with mean cost strictly below $b$ and mean error at most $\delta$. Mix in a sufficiently small positive fraction of exact learning to give strict slack for both means. The realization just proved gives a finite plan still satisfying strict inequalities. These inequalities hold on a neighborhood of $\pi$. By compactness finitely many plans suffice on the simplex with common positive slack, say $4\gamma$, in the two means. In the exact case choose $4\gamma$ as cost slack only. Pad all plans with inactive steps to common finite length $h\ge1$.

Given any input tuple of length $k$, estimate its empirical distribution by sampling $\lfloor\epsilon k\rfloor$ uniformly chosen indices with replacement and reading the strings there, where $n\epsilon<\gamma$. The probability of an $\ell^1$ error above $\gamma/h$ is exponentially small by Hoeffding's inequality on the finite alphabet of strings. Use a plan for the estimate, applied to **all** $k$ coordinates. In the exact case the sampling still sets the step caps, even though the plan is fixed.

For step $i$ let $a_i(x)$ be the active mass on $x$ in the ideal one-copy plan. Cap the number of simultaneous active addresses at
$$
 \left\lceil k\left(\sum_x\widehat\pi_x a_i(x)+2\gamma/h\right)\right\rceil
$$
using the estimate $\widehat\pi$. The caps plus estimation fit $\lfloor kb\rfloor$ for large $k$ by the slack. Project onto each cap and pack active addresses coherently as in §4, padding with inactive queries and flagging violations. Conditional on any good estimate and the fixed input tuple, the ideal tensor state at each step has an active count distributed as a sum of independent Bernoulli variables, with mean at least $k\gamma/h$ below the cap. Hoeffding gives exponentially small squared norm of the discarded part. Telescoping the effect of the $h$ contractions on the ideal trajectory gives exponentially small final norm error on the retained branch. The ideal number of mistakes is zero in the exact case and otherwise a sum of independent indicators with mean at most $k(\delta-3\gamma)$. The same concentration bound and the norm estimate prove exponentially small failure uniformly. For $\delta=1$ no queries are needed.

Finally (1) is upper semicontinuous as a function of $b$ since it is an infimum of affine functions. It is nonpositive and zero above threshold, so it is zero at equality too. This completes Theorem 3. No assertion about a limiting probability at the critical point is needed.
