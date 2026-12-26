# Exact decision complexity of joint attainment and NPA convergence

Consider finite two-player games with rational probabilities and private verifier coins. Write $c,t,u$ for classical, finite-dimensional tensor and commuting values, respectively. Record three additional bits.

* $f$ means a finite-dimensional strategy attains $t$.
* $s$ means a normal spatial strategy attains $t$.
* $e$ means some finite full-word projective NPA level attains $u$.

Spatial strategies allow infinite-dimensional tensor factors. The spatial supremum equals $t$ by finite-dimensional approximation of the state and compression of local measurements. Thus $f\le s$.

**Theorem.** For every $m,l\ge 1$ there are explicit rational lists $t_0<\cdots<t_{m-1}=u_{l-1}<\cdots<u_0$ given below. On games promised to have values in the two lists, every Boolean question about $(t_i,u_j,f,e,s)$ has the following exact computable many-one classification. It remains sharp with $c$ fixed to the rational constant below.

Order states $(i,f;j,e)$ by the product of the two lexicographic orders on $(i,f)$ and $(j,e)$ with false before true. At $f=1$ only $s=1$ is admissible.

The general rule allows any computable nondecreasing state path per input starting at the least state and any single independent $\Sigma^0_2$ predicate $B$. Evaluate the Boolean question at the limit state with $s=f\lor B$. The question is complete for exactly the predicates so obtained. Two useful simplifications follow.

1. If the answer ignores $s$, let $k$ be the largest number of answer changes on any chain. The question is complete for predicates with a computable approximation starting at the answer at the least state and changing at most $k$ times. For $k=0$ this just gives a constant.
2. Otherwise mark only the states where the answer depends on $s$, with sign $+$ if the answer is $s$, and $-$ if the answer is $\neg s$. Let $k$ be the largest number of sign changes on a chain of marked states. If all chains with $k$ changes have the same first sign, the question is complete for the following class. Choose a single $\Sigma^0_2$ predicate and a computably approximated sign changing at most $k$ times. Output the predicate for final sign $+$ and its complement for $-$. Start with the common first sign. When both starting signs occur, use the general rule.

In particular the parity of $f,e$ is complete for $(2m+2l-2)$-c.e. predicates, even under the extra promise $s=1$. The test $s\ne e$ on $f=0$ is complete for the second class with initial $+$ and $2l-1$ sign changes. Even at one fixed pair of equal values this last problem is neither $\Sigma^0_2$ nor $\Pi^0_2$. These are promise classifications. Membership means a total separator of the indicated complexity, and hardness reductions always land inside the promise. They do not assert unrestricted $\Sigma^0_2$-hardness of $e$ alone.

## Upper bounds and strictness

Approximate $t$ from below by the optimum in local dimensions bounded by the stage and $u$ from above by the corresponding [NPA bound](https://arxiv.org/abs/0803.4290). Finite comparisons are decidable over real closed fields. Take the greatest $i$ for which the lower bound strictly exceeds $t_{i-1}$, allowing $i=0$ unconditionally. Set the bit at that index when the bound reaches or exceeds $t_i$. Dually take the greatest $j$ for which the upper bound is strictly below $u_{j-1}$, allowing zero unconditionally, and set its bit when the bound is at most $u_j$. This path is nondecreasing even off promise. Start at the least state before seeing the first bounds. On promise its limit is exactly $(i,f;j,e)$.

By [Douglas and Mghirbi, Section 8](https://arxiv.org/pdf/2611.10481), spatial attainment of the tensor supremum is $\Sigma^0_2$. Track signs only at marked states, retaining the last sign elsewhere. If all longest alternating chains start with the same sign, starting there costs at most $k$ switches.
Use as the $\Sigma^0_2$ predicate the spatial bit at marked limits, and at unmarked limits the prescribed answer or its complement according to the final sign. All these cases are selected by limit-computable conditions, closed under complement and contained in $\Sigma^0_2$. This proves the upper bounds.

The fixed-start sign classes are strict. For fixed $k$ and start, there is a universal predicate in the class. Enumerate pairs of $\Sigma^0_2$ formulas and programs producing sign streams, simulating each program in order by bounded stages and ignoring changes past the budget. Evaluating the universal predicate on the diagonal and complementing gives a member of the opposite-start class outside the original class. Each smaller budget, with either fixed start, fits either start at the next budget by spending at most one initial change. The same argument with constant true in place of the formula works for ordinary fixed-start bit approximations. All classes are closed under computable precomposition.

It remains to realize arbitrary paths and $B$. This implies the two simplifications by following one maximally alternating chain, advancing on each change and jumping directly from the least state to the first chain point at initialization. For ordinary bit changes one may prepend the least state. For signs the initial jump can pass through unmarked states. For the example restricted to $f=0$, use only states with $f=0$ in both arguments, suppressing the $f$ approximation. Parity alternates on every cover of the full grid. For $s\ne e$ with $f=0$ signs alternate along the entire second coordinate.

## Ingredients

We give the constructions in detail. Use the following inputs.

* [Ji et al., Theorems 12.6 and 12.10](https://arxiv.org/pdf/2001.04383) give games $P_A$ for c.e. events $A$, with a perfect finite strategy if $A$ holds and $t\le1/2$ otherwise, and a fixed $F$ with $u=1,t\le1/2$. The perfect finite strategy uses the completeness construction in the proof of Theorem 12.6. Fix also a game $J$ with a perfect finite strategy and $c\le1/2$. Such a halting output must exist since otherwise testing $c>1/2$ decides halting.
* [Lin, Theorem 1.1](https://arxiv.org/abs/2510.07162) gives $H_A$ with $u=1$ if $A$ fails and $u<1/2$ otherwise.
* [Douglas and Mghirbi](https://arxiv.org/abs/2611.10481) give games $K_B$ of tensor value one with perfect spatial play exactly for $B$, for arbitrary $\Sigma^0_2$ predicates. Fix one yes instance $W$ having no perfect finite strategy. Otherwise finite-dimensional search would enumerate a $\Sigma^0_2$-complete set. Fix also a no instance $N$.

Here and below fixed finite witnesses obtained by contradiction can be hardwired. The reductions are existence proofs, with no effective extraction of those constants claimed. Write $\land$ for simultaneous play on independent question pairs requiring both wins. Values lie between the product and the minimum by independent play and ignoring a game. A perfect strategy induces a perfect one on either factor by fixing suitable extra questions. Public mixtures with positive weights average values and attain an optimum precisely when all terms do, using tensor products for simultaneous access to the separate strategies.

The same averaging holds at each full-word NPA level $d$. Use moments through length $2d$ positive on squares through degree $d$, with projection, completeness, orthogonality and inter-party commutation relations at available degrees. One can restrict to each public branch, or tensor the moment vectors, interpreting unused factors as identities. Inner products multiply and preserve all relations. Hence $e$ for a mixture is the conjunction of its component bits. Moment optima exist by compactness from projection contractivity on word vectors. We can omit $d<3$. Conditioning by a Bob projection $Q$ gives feasible moments one level lower by sandwiching with $Q$ and normalizing. If the mass is zero, subsequent joint event vectors vanish by contractivity. We write $\psi$ for the empty word vector. All estimates with event norms use direct sums over questions and outcomes weighted by square roots of test probabilities. The same arguments hold for actual strategies using local projective dilations. For commuting POVMs one can perform each dilation on a fresh party-local ancilla using the column of square roots $V$ and the unitary block matrix with rows $(0,V^*)$ and $(V,I-VV^*)$, so the two parties still commute.

## A selector with exact equality conditions

Take active games $G_h$ and a fallback game $R$. Draw independent question pairs for all games, give Alice all her questions and ask her to answer all and choose a label, either active $h$ or fallback. With probability $10/11$ Bob receives only an anchor question asking for her label and agreement wins. Otherwise he answers all his questions. Pay the selected game on active labels and $3/4+bR$ on fallback, where $0\le b\le1/4$ and $R$ denotes the realized payoff. Write $\delta$ for anchor disagreement.

Suppose each active value in the model under consideration is at most $9/16$, using level $d-1$ for a level $d$ estimate. For label $h$ let $p_h$ be Alice's probability, $Q_h$ Bob's anchor projection, $a_h$ its mass, and $\delta_h$ disagreement of the two indicators. Active success for this label is at most
$$
 (\sqrt{9a_h/16}+\sqrt{\delta_h})^2
 \le 3a_h/4+4\delta_h\le 3p_h/4+19\delta_h/4.
$$
Split the state into $Q_h\psi$ and its complement. On the first drop the label restriction and condition, fixing then averaging the extra question pairs. On the second the label mass is at most $\delta_h$. Use the triangle inequality. Since $\sum_h\delta_h\le2\delta$, the increment over paying fallback everywhere on the main test is at most $19\delta/2$, strictly covered by the anchor cost for $\delta>0$. Thus the optimum is exactly
$$
 (10+3/4+b\,\mathrm{val}(R))/11.
$$
Always choosing fallback gives the lower bound. With $b>0$, attainment implies attainment for $R$ by ignoring labels and fixing extra question pairs. If some active game has value one the selector has value one. When fallback pays strictly below one, perfect play implies perfect play on an active game. Indeed $\delta=0$, and conditioning on a positive-mass active anchor outcome preserves Alice's matching label with certainty. All failure vectors on that branch vanish since Alice's label projection on $\psi$ equals the anchor projection on $\psi$, and the label is part of her measurement. This preserves finite or normal spatial strategies as applicable.

## The tensor coordinate

Encode a nondecreasing path by its final indices $i,j$ and bits $f,e$. For $0\le h<m$ let $A_h$ mean the first coordinate ever reaches or passes $(h,1)$, and $D_h$ mean it passes index $h$. Both are c.e.

Build $Z_h$ by the selector with $b=0$ and active games
$$
 J\land P_{A_h},\qquad J\land W\land K_B,\qquad J\land N.
$$
Its classical value is $z=(10+3/4)/11$, its tensor and commuting values are one, finite perfection is equivalent to $A_h$, and spatial perfection to $A_h\lor B$.


Let $X_0=Z_0$. For $1\le h<m$ form $X_h$ by the selector with fallback $X_{h-1}$, $b=1/8$ and active games $F,J\land P_{D_{h-1}}\land Z_h$. Put $a(v)=(10+3/4+v/8)/11$. Each step applies $a$ to the classical value and keeps commuting value one. Through index $i$ each new step has tensor value one, and its attainment bits are precisely those of $Z_h$ because $F$ has low tensor value and the other two factors alongside $Z_h$ have perfect finite strategies. Above $i$ the active games both have low tensor value, so each step applies $a$ to the tensor value and preserves the two attainment bits of the fallback. Consequently $X=X_{m-1}$ has
$$
 c=a^{m-1}(z),\quad t=a^{m-1-i}(1),\quad u=1,
 \qquad (f,s,e)=(f,f\lor B,1)
$$
where powers denote iteration. Nesting ensures that advancing to a higher value discards the old attainment requirement.

## A fixed-value NPA switch

We detail the obstruction needed to control the opposite coordinate. From [Fanizza et al., Definition 4.1 and Theorems 4.2 and 4.4](https://arxiv.org/pdf/2510.04943), for each machine there is a constraint game with loss $L$, a distinguished Bob outcome of probability $D$ and an effective positive integer $C$. On nonhalting machines $D\le CL$ for commuting strategies. On halting machines $L=0,D>0$ is possible. Fix a nonhalting machine for which $D-4CL$ has strictly positive optimum at every finite moment level. Otherwise finite-level comparisons would enumerate nonhalting. Sample $D$ by asking Bob his identical distinguished question and Alice a dummy question.

For a c.e. event $A$ draw questions for $H_A$ and independently an equal mixture of the constraint test and distinguished test. Alice answers both systems and reports an active bit. With equal probabilities Bob receives the bit anchor, the constraint-system question alone without a test tag, or the $H_A$ question alone. Let $D_a,L_a$ be the distinguished success and constraint loss restricted to active Alice conditional on the respective tests. Write $L_H$ for the active contribution to failure conditional on the $H_A$ round. With $\delta$ again the anchor disagreement, use payoff
$$
 1/2+\frac{D_a-4CL_a-(12C+42)\delta-8L_H}{1000(C+1)} .
$$
This defines $R_A$ by scaling each signed adjustment by the reciprocal of its round probability, at most six, keeping realized payoffs in the unit interval.

On the unnormalized vector obtained with Bob's active anchor projection write $D_Q,L_Q$ for the two active contributions. Conditional disagreement on either constraint-system test is at most $2\delta$. The event norm triangle inequality gives $D_a\le2D_Q+4\delta$ and $L_Q\le2L_a+4\delta$. Dropping the flag restriction costs at most $2\delta$ in loss on the projected vector. Conditioning and averaging out the extra questions therefore give $D_Q\le C(L_Q+2\delta)$ for commuting strategies. Hence $D_a\le4CL_a+(12C+4)\delta$ and $c=t=u=1/2$ by inactive play.

When $A$ holds, eventually the preceding NPA level bounds $H_A$ by $9/16$. For active probability $p$, the one-label estimate gives $p-L_H\le3p/4+19\delta/4$. Thus $D_a\le2p\le8L_H+38\delta$, proving finite convergence. Otherwise play actively, combining a perfect commuting strategy for $H_A$ with the positive finite-level obstruction independently. Both penalties $\delta,L_H$ vanish, so every level strictly exceeds $1/2$. This proves $e(R_A)=A$.

## Assembly

For $0\le h<l$ let $E_h$ mean the second coordinate reaches or passes $(h,1)$ and $I_h$ mean it reaches index $h$. Use $Y_0=R_{E_0}$. For $h>0$ use a selector $Y_h$ with one active game $F\land H_{I_h}$, fallback $R_{E_h}$ and $b=1/4$. Its classical and tensor values are $q=87/88$, attained classically. For $h>j$ its commuting value is one with automatic finite convergence. For $h\le j$ its commuting value is $q$ and eventually its level bounds equal the affine fallback formula since the preceding active bound is eventually at most $9/16$. Thus finite convergence there is equivalent to $E_h$. The same bit rule applies at zero. Exactly the current index can obstruct convergence since all earlier events $E_h$ hold.

Mix $X$ with weight $1/2$ and each $Y_h$ with weight $1/(2l)$. Put $r=(1/2+(l-1)q)/(2l)$. This gives the promised lists and fixed classical value
$$
 t_i=\tfrac12 a^{m-1-i}(1)+r,\qquad
 u_j=\tfrac12+r+\frac{(l-1-j)(1-q)}{2l},\qquad
 c=\tfrac12 a^{m-1}(z)+r .
$$
The lists are strict in the stated directions since $a$ is strictly increasing and $a(1)=q<1$. Tensor attainment comes entirely from $X$, and NPA convergence entirely from the second coordinate. This realizes every prescribed path limit with the independent spatial predicate and proves the theorem.
