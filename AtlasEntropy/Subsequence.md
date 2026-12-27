# A finite entropy formula for the upper tail of random subsequence length

For independent uniform words of length $n$ on $\sigma\ge2$ letters let $L_n$ denote their longest common subsequence length. Write
$$
 \gamma=\lim_n \mathbb E L_n/n,\qquad I(x)=-\lim_n n^{-1}\log\Pr(L_n\ge nx),\quad 0\le x\le1 .
$$
Both limits exist by concatenation and Fekete's lemma, using ceilings for the second. The case $\sigma=1$ is deterministic. Logs are natural.

We give finite concave optimizations for $I$ with uniform additive error $2\log(4(h+2))/h$, including at the endpoints. Their zero thresholds decrease to $\gamma$ with an explicit error. This characterizes the constant by stationary flows. It does not evaluate the constant in closed form or improve the numerical records here.

For background see [Lueker's automata and convergence analysis](https://mathematicaster.org/teaching/lcs22/lueker_lcs.pdf) and [Tomar's certified binary bounds](https://hexagonmath.org/pdf/2611.00467v2). We use local uniqueness of a chosen alignment. The reverse estimate takes one stationary flow, recovers its pair of emitted words and charges the entropy lost at cuts. No independence between pieces of an optimal alignment is assumed.

## The finite optimization

An alignment reads the two words from left to right. It can discard one letter from either word, or read two equal letters together for a point. Select the lexicographically first maximum-score sequence of moves under any fixed ordering of the three move types. Record the letters read as labels. Every consecutive stretch of whole moves is itself the selected alignment of the words it reads. Otherwise replacing it improves the score or the first differing move.

Use tokens $X_a,Y_a$ for the discards and **two successive tokens** $D_a,E$ for a point on letter $a$. A full encoding has length equal to the sum of the word lengths. Define $\mathcal W_h$ to consist of the length-$h$ factors of all selected encodings, $h\ge2$. Enumerate pairs of total length between $h$ and $h+2$ and take the length-$h$ factors of their selected encodings. This suffices because completing the two possible partial boundary moves of any factor gives a selected stretch.

Build the directed graph whose edges are $\mathcal W_h$, from the length-$(h-1)$ prefix to the length-$(h-1)$ suffix. Take nonnegative edge masses $\mu$ of sum one with incoming and outgoing masses equal at every vertex. Write $\pi$ for the vertex masses, $d$ for the probability of a first token of type $D$, and
$$
 H_c(\mu)=H(\mu)-H(\pi)
$$
for the conditional entropy of the last token given the prefix. Here $H$ is Shannon entropy with $0\log0=0$. This is continuous and concave by the perspective formula for entropy. Stationarity gives the same token distribution in every position and equal probabilities for $D$ and $E$.

Set
$$
 J_h(x)=2\log\sigma-2\max_{2d\ge x} H_c(\mu),
 \qquad U_h=\max_{H_c(\mu)\ge\log\sigma}2d.
$$
The score constraint is always feasible by a periodic all-match path. The other feasibility follows below. The factor two converts token units to word length.

**Theorem.** Putting $\epsilon_h=2\log(4(h+2))/h$, we have
$$
 J_h(x)\le I(x)\le J_h(x)+\epsilon_h,\qquad
 U_h-\sqrt{\epsilon_h}\le\gamma\le U_h .
$$
In particular $I(x)=\sup_{h\ge2}J_h(x)$ and $\gamma=\inf_{h\ge2}U_h$. The $J_h$ increase and $U_h$ decrease in the weak sense. Indeed project to the first $h$ tokens from a stationary $(h+1)$-block distribution and use conditioning to bound its old conditional entropy by the projected one.

## From high scores to a flow

Let $N_n(x)$ count successful ordered pairs. Encode a uniform such pair. Its token string has entropy $\log N_n(x)$ by injectivity. Average the window distributions over all $2n-h+1$ starts. Any subsequential limit is stationary by telescoping, and its first-token $D$ mass is at least $x/2$, since dropping the boundary loses at most $h-1$ occurrences. By the chain rule, forgetting history older than $h-1$ and using concavity, we get
$$
 \log N_n(x)\le (h-1)\log(3\sigma+1)+(2n-h+1)H_c(\mu_n)
$$
for this averaged distribution $\mu_n$, using prefix masses even before stationarity. Divide by $n$ and pass to a convergent subsequence to get $J_h(x)\le I(x)$.

## From a flow to actual word pairs

First let the flow be rational. Draw a block with law $\mu$. Delete a leading $E$ if present and append $E$ if the block ends with $D_a$. These operations give complete moves of a selected stretch, since one can perform them in a witnessing full encoding. Write $(A,B)$ for the emitted pair. The expected total length is $h$, since the two boundary corrections have equal probabilities. The expected score is $hd$ since no $D$ is lost. Furthermore $H(\mu)\ge h H_c(\mu)$ by the chain rule, stationarity and conditioning.

Let $r$ run over multiples of a common denominator. Take every ordering of the multiset containing $r\mu(w)$ copies of each block. Independently do this a second time. Concatenate the emitted pairs from the first ordering, then those from the second with the two strings exchanged in each pair. The two final lengths are both $rh$ exactly. The score is at least $2rhd$. The log number of choices of the two orderings is $2rH(\mu)+o(r)$ by the multinomial formula.

Given the resulting strings, for each block record just the two correction bits and the length of its first emitted word before exchange. There are at most $4(h+2)$ possibilities per block. This determines both lengths. Hence all substrings are known, including their order before exchange. Their selected encodings recover every corrected block, and reversing the boundary operations gives the original ordering. Thus the log number of distinct outputs is at least
$$
 2rH(\mu)-2r\log(4(h+2))+o(r).
$$
Dividing by $rh$ proves $I(x)\le 2\log\sigma-2H_c(\mu)+\epsilon_h$ whenever $2d\ge x$.

For $x<1$, mix in an arbitrarily small amount of all-match flow if needed to make the inequality strict, then approximate by rational flows using the rational circulation polytope. For $x=1$ approximate inside the rational face $2d=1$. Continuity gives the full claim.

## Locating the threshold

Changing any one of the $2n$ letters changes $L_n$ by at most one. Bounded differences give $I(x)\ge (x-\gamma)^2$ for $x>\gamma$ and $I(x)=0$ for $x<\gamma$. Hence each such smaller $x$ has $J_h(x)\le0$ and $U_h\ge x$. Compactness gives $U_h\ge\gamma$. Since $J_h(U_h)\le0$, the other inequality follows from $I(U_h)\le\epsilon_h$. This proves the theorem.

There is an equivalent infinite formulation. Among stationary token processes supported on locally selected alignments at every length, the maximum possible entropy rate is $\log\sigma$. Among those attaining it, the maximum probability of a diagonal start is exactly $\gamma/2$. Indeed each fixed block distribution is a circulation. Its conditional entropy is at most $\log\sigma+\epsilon_h/2$ by the bound at zero. Conversely take limits of the optimizing circulations for $U_h$ on all fixed windows by diagonal extraction. The consistent stationary marginals define a process, and every finite conditional entropy is at least $\log\sigma$ by conditioning. Its diagonal mass is the limit of $U_h/2$. This last maximization matters since the process consisting only of independent uniform first-word discards has maximal entropy but no matches.


## Two-sided certificates with integer checks

The bounds can be made independent of the numerical accuracy of an entropy optimizer. Let $A_h(z)$ be the adjacency matrix on the same graph weighting an edge by $z$ if it begins with $D_a$ and one otherwise. Sum parallel entries. For rational $0<x<1$,
$$
 \gamma<x\quad\Longleftrightarrow\quad
 \exists h,\ z\in\mathbb Q,\ z>1,\ v\in\mathbb Q_{>0}^{\,|V_h|},\quad
 A_h(z)v<\sigma z^{x/2}v
$$
componentwise, where $V_h$ is the vertex set. In the other direction
$$
 \gamma>x\quad\Longleftrightarrow\quad
 \exists h,\ \text{rational circulation }\mu,\quad
 2d>x,\qquad
 2\log\sigma-2H_c(\mu)+\epsilon_h<(2d-x)^2 .
$$
The first check uses integer powers after clearing the denominator of $x/2$. For the second one can also replace the right side by $\log(1+(2d-x)^2)$, which gives an entirely integer check after clearing denominators of rational log coefficients and exponentiating. This replacement preserves completeness because the slack for $x<\gamma$ can be taken fixed while $\epsilon_h$ tends to zero.

For the first equivalence, the log spectral radius of $A_h(e^t)$ is the maximum of $H_c+td$ over circulations. To see this, decompose a circulation among strongly connected components, since no positive flow crosses components. In each component carrying a cycle use a positive right Perron vector $v$ with eigenvalue $\lambda$. The outgoing edge probabilities given by edge weight times $v_{\rm end}/(\lambda v_{\rm start})$ sum to one. Nonnegativity of conditional relative entropy against these probabilities gives the upper bound $\log\lambda$ by cancellation of the vertex terms. Their stationary Markov flow gives equality.

If $\gamma<x$, take $h$ with $J_h(x)>0$. The function $g(y)=\max_{2d\ge y}H_c$ on $[0,1]$ is concave and nonincreasing by mixing, with $g(0)\ge\log\sigma$ and $g(x)<\log\sigma$. A supporting line at $x$ has slope $-t/2<0$. Hence $H_c+td\le g(x)+tx/2$, giving a strict spectral inequality. Continuity permits a rational $z$ near $e^t$. For a nonnegative matrix of radius below $a$, the vector $(aI-A)^{-1}\mathbf1$ is positive by the convergent geometric series and gives strict inequality. Approximate it by a rational vector. Conversely the strict vector inequality bounds the radius strictly by the weighted maximum norm and gives $J_h(x)>0$. Then $U_h<x$ by compactness.

The second equivalence follows from the upper estimate for $I(2d)$ and bounded differences. For completeness when $\gamma>x$, take the flows attaining $U_h\ge\gamma$ and approximate them sufficiently closely by rational circulations. The entropy penalty tends to zero and $2d-x$ stays bounded away from zero. Thus either strict comparison has a finite witness whenever true. This construction leaves equality to a proposed exact value unresolved.
