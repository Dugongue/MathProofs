# Causal lists have the same scaling exponent as successive cancellation

Mondelli, Hassani and Urbanke [1] distinguish successive cancellation list decoding (SCL) from MAP lists and genie help and raise the scaling question for SCL. We give a fixed-channel comparison for growing lists. We combine observation hiding [2,3] with a fluctuation bound for dependent decoding blocks.

Use base-two logs. Fix any binary-input memoryless symmetric (BMS) channel $W$ with uniform-input mutual information $0<I(W)<1$. Symmetry means a measurable involution exchanges the two output laws. Use the Arıkan transform at $N=2^n$, recursive order, deterministic information set, independent fair information bits and prescribed frozen bits. At information positions extend surviving paths by both choices and retain the $L$ most likely prefixes (all if fewer). At frozen positions insert the prescribed value. Use full prefix likelihoods averaging future bits uniformly, choose a most likely survivor at the end and break ties symmetrically, e.g. by uniform random orders. Let $G_n(L,e)$ be capacity minus the largest feasible rate under this decoder for block error at most fixed $0<e<1$.

Write $W_m$ for the random channel after $m$ independent fair choices of minus and plus and put $M_m=\mathbb E[I(W_m)(1-I(W_m))]$.

**Theorem.** There are positive constants $c_e,C_e$ such that for all sufficiently large $n$ (depending also on $W$), simultaneously for integers $L\ge1$ with $1+\log L\le N^{1/16}$,
$$
 \frac{c_e M_n}{1+\log L}\le G_n(L,e)\le C_e(1+n)^2 M_n. \tag{1}
$$
Consequently if $1+\log L=N^{o(1)}$, the lower and upper logarithmic rates of the gap agree separately with those of ordinary SC at every fixed block error target. In particular the infimum of $u>0$ for which the gap is $O(N^{-1/u})$ is identical. This includes lists of size $2^{(\log N)^a}$ for any fixed $a>0$.

The converse applies even to final list inclusion. It holds for any decoder with at most $L$ prefixes requiring survival at each cut, provided that in the all-fair experiment it uses only observations, frozen locations, frozen **values** through the cut and independent coins, and has the same success probability as for the prescribed frozen vector. Ordinary SCL has this symmetry. Translating the input acts by channel symmetries on observations and translates all ranked prefixes, preserving likelihoods and the distribution of tie breaking. Thus one may take all bits fair and reveal frozen values in order. Pruning using future frozen values and unrestricted MAP decoding are outside the claim.

## Variance on arbitrary coordinates

For any invertible binary linear transform of $r$ fair bits sent through independent uses of $W$, write $U$ for the ordered transformed bits and $Y$ for observations. Put $S_i=-\log P(U_i\mid U_{<i},Y)$ at the realized bits and $S_D=\sum_{i\in D}S_i$. We need
$$
 \operatorname{Var} S_D\le16r,\qquad
 \operatorname{Var}\sum_i a_i S_i\le64r\quad (|a_i|\le1). \tag{2}
$$
Here $D$ is deterministic. Following [2,3], hide observation $j$ and denote the reduced transition probabilities by $Q_i$, the full ones by $P_i$. Set $B_D=\sum_{i\in D}\log(P_i/Q_i)$. Conditional on $Y$, the expectation of $2^{-B_D}$ is at most one by summing path weights with just those transitions replaced. Null histories cannot increase the sum. Also $B_D+B_{D^c}=\log(2P(X_j\mid Y_j))\le1$ for physical input $X_j$, by independence. Thus $\Pr(|B_D|>1+s)\le 2\cdot 2^{-s}$ for $s\ge0$, giving $\mathbb E B_D^2\le16$ by integration. The reduced sum $S_D+B_D$ does not depend on $(X_j,Y_j)$ since changing the hidden input translates the word by a fixed column and preserves reduced prefix masses. Its martingale difference at step $j$ in the filtration of independent physical pairs vanishes. Orthogonality of differences and their contraction in $L^2$ give the first inequality. Integrate subset indicators over positive and negative levels of $a$ and use the triangle inequality in centered $L^2$ for the second.

## Joint upward fluctuation

At depth $m$, let $r=2^m$, $B=2^{n-m}$. Its $r$ nodes correspond to consecutive intervals of $B$ final bits. Write $S(g)$ for the sum of final surprisals over group $g$, and $\mu_g=\mathbb E S(g)$. Jointly,
$$
 (S(g))_{g\le r}=\sum_{b=1}^{B}(S^{(b)}_g)_{g\le r}, \tag{3}
$$
where the vectors are independent copies of the ordered surprisals at length $r$. Indeed apply the first $m$ stages to $B$ independent blocks, then an invertible transform within each group of corresponding coordinates. Revealing previous full groups reveals exactly the earlier coordinates in every block. The conditional probability of the entire current group is the product over those blocks, unchanged by the group's bijection. This gives (3) by the chain rule. In particular $\mu_g=B(1-I_g)$ for node capacity $I_g$.

**Lemma.** Fix $0<\delta<1/2$. Let $J$ be a deterministic set of $j$ groups with $\delta\le I_g\le1-\delta$. For every $\eta>0$, if $j/\sqrt r$ and $B$ are sufficiently large depending only on $\delta,\eta$, then
$$
 \Pr\left\{\sum_{g\in J}(S(g)-\mu_g)_+\ge c_\delta j\sqrt B\right\}\ge1-\eta . \tag{4}
$$

**Proof.** Coordinate variances in one copy are bounded below by a positive constant on this range. Indeed the law of the smaller posterior mass $p$ is a probability measure on $[0,1/2]$. Its first three surprisal moments integrate the continuous bounded functions $p(-\log p)^a+(1-p)(-\log(1-p))^a$, $a=1,2,3$, with the zero convention. Zero variance forces a constant surprisal, possible only for a perfect or a useless channel. Compactness gives the claim and a uniform bound on absolute centered third moments.

Write $X$ for the centered single-copy vector on $J$, $Z$ for a centered Gaussian of the same covariance, possibly singular. Fix a smooth nonnegative function $\psi$ supported inside $(1,2)$, positive on a subinterval and bounded by $x_+$. Put $F(x)=j^{-1}\sum_{g\in J}\psi(x_g)$. Then $\mathbb E F(Z)\ge a_\delta>0$, since the standard deviations lie in a compact subinterval of $(0,\infty)$. By Gaussian Poincaré and (2),
$$
 \operatorname{Var} F(Z)\le\mathbb E[\nabla F(Z)^T\operatorname{Cov}(Z)\nabla F(Z)]
 \le 64r\|\psi'\|_\infty^2/j^2 .
$$
For the first inequality write $Z=AU$ with $U$ standard Gaussian and expand $F(AU)$ in normalized Hermite polynomials. Each nonconstant squared coefficient enters the gradient integral multiplied by its degree.

Take a smooth cutoff $\chi$ between zero and one, equal to one below $a_\delta/2$ and zero above $3a_\delta/4$. For $H=\chi\circ F$ the chain rule and Hölder give
$$
 |D^3H(x)[v,v,v]|\le C_\delta j^{-1}\sum_g |v_g|^3 .
$$
Replace each independent summand $X_b/\sqrt B$ by $Z_b/\sqrt B$ in turn. Conditional on all other summands, Taylor terms through order two cancel in expectation. The displayed bound and coordinate third moments make the total error $O_\delta(B^{-1/2})$. Hence
$$
 \Pr\{F(B^{-1/2}\textstyle\sum_b X_b)\le a_\delta/2\}
 \le O_\delta(r/j^2+B^{-1/2}).
$$
This proves (4) with $c_\delta=a_\delta/2$.

## Frozen-bit accounting

For any deterministic interval $D$ of final positions with $f_D$ frozen positions, success $E$ implies a prefix on the list at its end. Condition on $Y$, the true prefix before $D$, and the independent coins. For each of $2^{f_D}$ frozen strings on $D$, at most $L$ strings on $D$ could survive, since no later frozen values enter. Their conditional probabilities are $2^{-S_D}$ in the all-fair experiment before revealing the frozen string. Thus
$$
 \Pr(E,\ S_D>f_D+\log L+t)\le 2^{-t},\quad t\ge0. \tag{5}
$$
For any deterministic family of $h$ intervals put $A=\sum_D(S_D-f_D-\log L)_+$. Integration gives $\mathbb E[1_E A]\le h/\ln 2$.

For the groups of (4) write $d_g=f_g-\mu_g$. Keep as separate intervals just the groups of $J$ with $d_g\ge0$ and merge their complement in the full bit order into maximal intervals. **Also** include every remaining group of $J$ separately in the family for (5). There are at most $2j+1$ intervals, possibly overlapping. Write $D_0$ for the union of the complementary intervals. The following deterministic inequalities hold:
$$
 \sum_{g\in J}(S(g)-\mu_g)_+
 \le\sum_{g\in J}(d_g)_++j\log L+A ,
$$
$$
 f_{D_0}-\mathbb E S_{D_0}
 \ge S_{D_0}-\mathbb E S_{D_0}-(j+1)\log L-A .
$$
By (2) at length $N$, with probability at least $1-\eta$ the centered term in the second bound is at least $-4\sqrt{N/\eta}$. Take $\eta=(1-e)/4$. The intersection of success, (4), this centered bound and $A\le(2j+1)/(\eta\ln 2)$ has positive probability by Markov's inequality. Adding the resulting lower bounds on the two complementary frozen budgets gives, for rate $R$,
$$
 N(I(W)-R)=\sum_{g\in J}(d_g)_++f_{D_0}-\mathbb E S_{D_0}
 \ \ge\ c_\delta j\sqrt B-C_e j(1+\log L)-4\sqrt{N/\eta}. \tag{6}
$$
Here the equality uses total entropy conservation. Grouping the complement is essential to paying only $O(j)$ list charges.

## Interior mass and completion of the proof

For a channel $V$ write $v=I(1-I)$ and let $T$ average its two descendants. Represent the channel by the law of the absolute posterior bias $D=1-2p$. Binary entropy expansion with independent copies in the parity channel gives
$$
 I=\sum_{a\ge1} c_a\mathbb E D^{2a},\quad
 I^-=\sum_{a\ge1}c_a(\mathbb E D^{2a})^2,\quad
 c_a=1/((\ln 2)2a(2a-1)).
$$
These coefficients sum to one. Thus $I^2\le I^-\le I$, and $I^++I^-=2I$ gives
$$
 \tfrac34 v\le Tv=v-(I-I^-)^2\le v.
$$
We include the endpoint argument underlying the stationary branch entropy comparison. With $z=\mathbb E\sqrt{1-D^2}$ set
$$
 f=\frac{\sqrt{1-z}}{(1+\log(1/z))^2}
$$
with value zero at the ends. We have $z^+=z^2$ by multiplication of Bhattacharyya coefficients for repetition with the parity known. Also $z\sqrt{2-z^2}\le z^-\le2z-z^2$ by separate convexity of $\sqrt{x^2+y^2-x^2y^2}$ and the majorant $x+y-xy$, applied to independent copies of $\sqrt{1-D^2}$. The elementary binary entropy inequality $h_2(p)\le2\sqrt{p(1-p)}$ and the series above give $1-I\le z$, $I\le2(1-z)$ and $1-I\ge z^2$.

As $z\to0$ the ratio $Tf/f$ tends to $1/2+1/8$ and as $z\to1$ it tends to $1/\sqrt2$. Hence $Tf\le q f+C v$ for some $q<3/4$. Indeed away from the two ends $v$ is bounded below by the series and $1-I\ge z^2$. Iterating and using $M_{m+1}\ge(3/4)M_m$ gives
$$
 T^m f(W)\le q^m f(W)+C M_m/(3/4-q)\le C' M_m
$$
eventually at each fixed nontrivial $W$, with absolute $C'$. Since $v/f$ tends to zero at both ends, choose an absolute $\delta>0$ so the contribution to $M_m$ from outside $[\delta,1-\delta]$ in capacity is at most $M_m/2$. Here $I\to0$ forces $z\to1$ by the first series term, and $I\to1$ forces $z\to0$. The full interior group set therefore has
$$
 j\ge 2r M_m\ge 2v(W)(3/2)^m.
$$
In particular $j/\sqrt r$ grows exponentially in $m$.

Choose $B$ the next power of two at or above $K_e(1+\log L)^2$ with $K_e$ sufficiently large for (4) and to absorb the second term of (6). In the stated range $m=n-\log B$ tends uniformly to infinity. Since $j\sqrt B/\sqrt N=j/\sqrt r$, the last term is absorbed as well. Divide by $N$ and use $M_m\ge M_n$ to get the lower bound of (1).

For the upper bound use every final position with $z_i\le e/N^2$ as information. At each cut consider the full posterior on prefixes given the observations and frozen values through the cut in the all-fair experiment. Its MAP error is at most that of ordinary SC through the cut, hence at most $\sum_{i\text{ selected}}z_i/2$ by the first-error union bound with the true past supplied. Indeed future bits are fair before revealing their frozen values and $p\le\sqrt{p(1-p)}$. If the true prefix fails to be the unique maximum then the probability of this event, conditionally on the posterior, is at most twice its MAP error (in a tie the maximum mass is at most half). A unique maximum at every cut survives SCL by induction, since conditioning on the known frozen values gives a common normalization on valid prefixes. Union over $N$ cuts gives error at most $e$, also for prescribed frozen bits by symmetry. Finally
$$
 I(W)-R\le\mathbb E[I(W_n)1_{\{z(W_n)> e/N^2\}}]
 \le 2(1+2n+\log(1/e))^2 T^n f(W).
$$
This proves (1). All gaps compared are eventually positive, and the factors in (1) have logarithm $o(n)$ in the asserted asymptotic regime. This proves the scaling statement.

## Variable lists and advice

A history-dependent Kraft bound, as in the coding approach of [Arellano, Section 4](https://hexagonmath.org/2701.01854v1), lets us replace worst-case list size by a cost paid only on successful paths. In particular the list accounting works even when a decoder chooses its effort from the observation. Here is the precise extension.

Allow a side message $M$ that can use the whole input and observations. Conditional on the observations and independent coins its possible strings must form a prefix-free code. They can encode a whole transcript, including any timing information. For each cut $i$, the decoder produces a finite list of prefixes from that message, the observations, the coins and just the frozen values through that cut. Let $L_i$ be its random size rounded up to at least one. As before the true prefix must be present at every cut for success. Work in the all-fair model with $\Pr(E)\ge 1-e$ and define
$$
 b=1+\max_i\mathbb E[1_E(|M|+\log L_i)] .
$$
Here $|M|$ is the realized code length. The lower bound in (1) holds with $b$ in place of $1+\log L$ if $b\le N^{1/16}$. Thus when $M_n=N^{-\beta+o(1)}$, improving the power by $\gamma>0$ requires cost at least $N^{\min(\gamma,1/16)-o(1)}$. The implication uses the indicated asymptotic for $M_n$ only if it exists.

Indeed for an interval ending at $i$, apply the counting argument of (5) to each possible message $m$ and frozen string. For that pair the decoder has a determined width $l\ge1$ after rounding. At most $l$ candidate substrings can succeed. A substring satisfying $S_D>f_D+|m|+\log l+t$ has conditional probability at most $2^{-f_D-|m|-t}/l$ before revealing either the message or the frozen string. Its joint probability with that message cannot be larger. Sum first over these substrings, then frozen strings, then messages using Kraft's inequality. This proves (5) with random charge $|M|+\log L_i$. Consequently
$$
 \mathbb E[1_E(S_D-f_D)_+]\le b-1+1/\ln 2.
$$
Use $A=\sum_D(S_D-f_D)_+$ in the same deterministic inequalities, now dropping their explicit list terms. Markov's inequality on $1_E A$ gives (6) with cost $C_e j b$. The rest is unchanged. In particular no fixed cap on the number of survivors on an individual successful path was needed.

## References

1. M. Mondelli, S. H. Hassani and R. Urbanke, [Scaling Exponent of List Decoders with Applications to Polar Codes](https://arxiv.org/abs/1304.5220).
2. L. Eriksson, [The concavity cutoff for polar codes and a two-sided scaling bound](https://airr.science/papers/ARR-2026-5MGBFNVDP88DF9XY/versions/v1/), Lemma 4 and equation (6).
3. Q. Peng and P. Wu, [Scaling Exponents of Binary Polar Codes under Successive Cancellation](https://hexagonmath.org/2701.01627v1), selected-entropy lemma and reference 13 on stationary branch entropy. The estimates used here are proved above.
4. E. Arıkan, [Channel Polarization](https://arxiv.org/abs/0807.3917).
