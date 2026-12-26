# A translate-cover bound on the iterated logarithm scale

For a finite real list $y_1,\ldots,y_N$ write $C_N(y;E)$ for the minimum number of translates of $E$ covering it. Use natural logarithms and let $\log^* N$ be the number of logarithm iterations needed to reach a value at most one.

**Theorem 1.** Prescribe any countable list of probability laws of real sequences $Y=(Y_i)$ for which every difference $Y_i-Y_j$, $i\ne j$, has an atomless law. For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ such that for each of these laws and every deterministic real sequence $z$,
$$
 \liminf_{N\to\infty}
 C_N(Y+z;E)\frac{\log(\log^* N)}{\log N}\ \ge\ 1
 \quad\text{almost surely}. \tag{1}
$$
The null set may depend on $z$. In particular for **any distinct real sequence** $a_i$ one may use $Y_i=t a_i$ for any prescribed atomless slope law, even singular. Arbitrary translations of that law are then allowed by changing $z$. No independence between the $Y_i$ is needed.

**Theorem 2.** For the slope application, the same set may also serve uncountably many laws chosen afterwards. Fix a countable dictionary of affine maps $x\mapsto rx+c$ with $0<|r|<1$. Take any finite alphabet from the dictionary and any stationary ergodic source $\omega$ on it. Write $G_n=f_{\omega_1}\circ\cdots\circ f_{\omega_n}$ and $t=\lim_n G_n(0)$. It suffices that
$$
 s=\lim_n H(G_n)/n>0,
$$
where entropy counts distinct affine maps, identifying all exact coincidences. The constant in (1) is independent of $s$. In particular this includes every positive-entropy stationary ergodic digit source in any integer base when the digit maps are in the dictionary, since different equal-length digit words give distinct maps.

This strengthens the all-prefix scale in [mixed differences](../MixedDifferenceAvoidance/README.md) for one coordinate and [positive-entropy slopes](../SimilarityDynamics/Proof.md) for individual processes. Compare [Yi Yu's selected-prefix result](https://aixiv.online/abs/2612.00808). The main step makes one deletion serve a range from $A$ to $\lfloor\exp(A^\xi)\rfloor$. Uniformity over offsets uses [Talagrand's convex distance inequality](https://arxiv.org/abs/math/9406212) after trimming a small set of heavily used cells. We give informal proofs. An individual exceptional slope can still survive.

## 1. One deletion over a long range

Fix $0<\epsilon<1/2$, put $\xi=\epsilon/3$, let $A$ be a large integer and set $B=\lfloor\exp(A^\xi)\rfloor$. Take $0<p<1/10$ and
$$
 k=k_N=\left\lfloor(1-\epsilon)\log N/\log(1/p)\right\rfloor,\qquad A\le N\le B .
$$
We use the lemma when $k_A\ge1$. Fix $0<c<1$ and take $m=\lceil B^{100/c}\rceil$. Work on the circle. Suppose a random list of phases $X_1,\ldots,X_B$ satisfies
$$
 \Pr\{X_i-X_j\in I\}\le m^{-c}\quad(i\ne j) \tag{2}
$$
for every arc $I$ of length $10/m$. We claim there is an open set $U$ of length at most $8p$ such that for every $N$ in the range and every phase list $v_i$, the probability of
$$
 \exists\, b_1,\ldots,b_k\quad
 \forall i\le N\quad\exists j\le k: \quad X_i+v_i-b_j\notin U \tag{3}
$$
is at most $\beta=m^{-c/8}$. The open arcs used below make this a measurable event by compactness of the circle.

### Discrete requests

Mark each residue modulo $m$ independently with probability $p$. For offsets $v$ and shifts $b$ on the grid $m^{-1}\mathbb Z/\mathbb Z$, a test at $i$ succeeds if all residues
$$
 \lfloor m(X_i+v_i-b_j)\rfloor\bmod m,\qquad 1\le j\le k
$$
are marked. Take $U$ to be the union of open arcs of radius $2/m$ around the midpoints of the marked cells. Rounding both arbitrary offsets and shifts to nearest grid points changes any phase by at most $1/m$. Thus (3) implies that for the rounded offsets some grid shifts give zero successful tests.

Fix $N$ and one grid offset list $v$. Call a marking good if, except on a set of samples of probability at most $\beta/2$, every grid shift tuple gives at least $N p^k/(2k^2)$ successful tests. A random marking is good with probability at least $1/2$ for large $A$.

Indeed the residues $\lfloor m(X_i+v_i)\rfloor$ are distinct except with probability at most $N^2 m^{-c}$ by (2). With distinct residues and fixed shifts, each test shares a residue with at most $k^2$ tests counting itself, by taking differences of the shifts. Greedy selection gives at least $N/k^2$ disjoint tests. Each succeeds with probability at least $p^k$. A binomial lower tail bound and union over shifts give expected exceptional mass at most
$$
 N^2m^{-c}+m^k\exp(-Np^k/(8k^2))=o(\beta).
$$
Here $Np^k\ge N^\epsilon$, $k\le\log N$ and $\log m=O_c(A^\xi)$. Markov's inequality proves the assertion.

### Trimming the influential cells

Suppose a marking $x$ admits zero successes on a set of samples of probability greater than $\beta$, with shifts allowed to depend on the sample. Condition on this bad set and choose a witnessing grid tuple measurably, for instance the first in a fixed order. Give each residue $a$ weight $w_a$ equal to the conditional expected number of tests requesting it divided by $N$, counting once per test. Thus $\sum_a w_a\le k$.

Every good marking $y$ differs from $x$ on residues of weight at least $p^k/(4k^2)$ in total. Indeed at least half the conditional samples have the required successes for $y$ with the very same witnessing tuple. Each successful test there requests at least one changed residue.

Let $R=\lfloor m^{c/4}\rfloor$. For any set $D$ of $R$ cells,
$$
 \sum_{a\in D}w_a
 \le k/N+k^2 N R^2 m^{-c}/\beta . \tag{4}
$$
For each one of the $k$ shifts, if two indices request cells in $D$ via that shift, their phase difference including offsets lies within $1/m$ of a grid difference from $D-D$. The shift cancels even though it is chosen adaptively. By (2) the conditional probability of any such pair is at most $N^2 R^2m^{-c}/\beta$. Off that event at most $k$ incidences with $D$ occur. On it at most $Nk$ occur. This proves (4), even allowing an extra factor $k$ for a union over shifts.

The right side is $o(p^k/k^2)$ uniformly since $Np^k\ge N^\epsilon$ and $B\le m^{c/100}$. Drop the $R$ largest weights. The remainder has squared norm at most $k^2/R$, since each remaining weight is at most $k/R$. Against every good marking the remaining changed weight is at least $p^k/(8k^2)$. Consequently the convex distance of $x$ to the good markings is at least
$$
 p^k\sqrt R/(8k^3).
$$
Here convex distance is the supremum over nonnegative unit Euclidean weight vectors of the minimum weighted disagreement with a good marking. The weights can depend on $x$.

By Talagrand's inequality the probability of such a bad marking is at most
$$
 2\exp(-p^{2k}R/(256k^6)).
$$
This remains negligible after summing over at most $B m^B$ choices of length and offset list: $p^{2k}\ge B^{-2}$ and $R\ge B^{25}/2$. With probability at least $1/2$ at most $2pm$ cells are marked, so some marking works simultaneously and gives $|U|\le8p$. This proves the claim.


## 2. Prescribed laws

Use $c=1/10$. For each finite range choose real $\lambda>1/p$ with $X_i=\lambda Y_i\bmod1$ satisfying (2). For any pair let $D,D'$ be independent samples of its difference. Averaging over $\lambda$ uniform on $[T,2T]$, the probability of $\|\lambda(D-D')\|\le10/m$ tends to $20/m$ by direct integration and atomlessness. Here $\|\cdot\|$ denotes distance to an integer. At a given frequency this collision probability dominates the square of any arc mass in (2). Markov's inequality and $B^2m^{2c-1}=o(1)$ give the choice.

Remove from $[0,1]$ the points with $\lambda x\bmod1$ in $U$, costing at most $8p+1/\lambda<9p$. A cover by $k$ translates of the compact remainder implies (3) with $v_i=\lambda z_i\bmod1$ and scaled translating parameters. For any fixed infinite offset sequence the chance of any such cover in the range is at most $B\beta$.

Fix $\epsilon$ and use
$$
 A_{j+1}=\lfloor\exp(A_j^\xi)\rfloor,\qquad p_j=c_0 j^{-1-\epsilon}.
$$
Take $c_0$ small for the budget and $A_1$ sufficiently large. The size conditions hold eventually and the bounds $B\beta$ are summable. Moreover $\log^* N=j+O(1)$ throughout range $j$. Indeed for $T_{j+1}=\exp(T_j)$ with $T_1$ large, taking $A_1$ sufficiently large gives $A_j\ge T_j^{2/\xi}$ by induction since $\lfloor\exp(T_j^2)\rfloor\ge\exp(2T_j/\xi)$. For the other direction compare with ordinary iterated exponentials starting at $A_1$.

Intersect the compact remainders. By Borel–Cantelli the covering numbers eventually exceed $k_N$ throughout each range almost surely. Since $\log(1/p_j)=(1+\epsilon)\log j+O(1)$, this proves (1) with constant $(1-\epsilon)/(1+\epsilon)$. Intersect over $\epsilon$ tending to zero and countably many laws with summable budgets.

## 3. Information of products

Let a stationary ergodic finite alphabet drive products $G_n$ in any countable semigroup. Write $p_n(g)=\Pr(G_n=g)$. We claim
$$
 -n^{-1}\log p_n(G_n)\longrightarrow s=\lim_n H(G_n)/n\quad\text{almost surely}.
$$
The entropy limit exists by subadditivity. Give a segment of length $n$ and product $g$ cost $-\log(c_1 n^{-2}p_n(g))$, choosing $c_1>0$ so that $\sum_n c_1n^{-2}<1/2$. Let $K(n,g)$ be the minimum total cost among concatenations representing length $n$ and product $g$. Summing over all nonempty lists of segments gives $\sum_{n,g}e^{-K(n,g)}\le1$. Thus by relative entropy and the one-segment representation,
$$
 H(G_n)\le\mathbb E K(n,G_n)\le H(G_n)+O(\log(n+1)).
$$
The realized costs are subadditive by concatenation, so Kingman's subadditive ergodic theorem gives $K(n,G_n)/n\to s$ almost surely. Moreover $\Pr\{-\log p_n(G_n)>K(n,G_n)+\delta n\}\le e^{-\delta n}$ by the same exponential sum. Borel–Cantelli and the one-segment bound prove the claim.

The same limit holds for the conditional mass given the entire future after position $n$. Indeed for prefix word $W$ and remaining future $Y$, the logarithm of the likelihood ratio $\Pr(W\mid Y)/\Pr(W)$ is $o(n)$ almost surely. The unconditional information rate follows from the preceding result for the free semigroup. For the conditional rate the reverse chain rule gives a sum of shifts of the first-letter information given the infinite future. Its expectation equals the entropy rate by convergence of finite conditional entropies, so apply the ergodic theorem. For the product variable, the event
$$
 \Pr(G_n\mid Y)>e^{2\delta n}\Pr(G_n),\qquad
 \Pr(W\mid Y)\le e^{\delta n}\Pr(W)
$$
has probability at most $e^{-\delta n}$ by summing over the words in each product class at fixed future. The event $\Pr(G_n\mid Y)<e^{-\delta n}\Pr(G_n)$ also has probability at most $e^{-\delta n}$. This proves the conditional assertion.

For each rational $b>s$ a choice from a countable family of deterministic dictionaries of at most $\exp(bn+o(n))$ products contains almost every realized product eventually. Indeed fix $k$ with $H(G_k)/k<b$. Include products admitting a word for which at least one phase of disjoint consecutive length-$k$ blocks has empirical block-product entropy at most $kb$. The overlapping empirical distribution converges by ergodicity, and the weighted mean of the entropies over phases is bounded by the entropy of their mixture. Thus a phase works eventually. Only polynomially many types occur for fixed $k$ and each type on $r$ blocks gives at most $\exp(rkb)$ arrangements by the multinomial theorem. There are only $k$ phases and bounded end pieces. These dictionaries use only the alphabet, $b$ and $k$.

## 4. Process laws via a discrete table

Fix one alphabet, $k,b$ and rational $b'>b>0$. For each range use $c=1/10$ and
$$
 n=\lfloor\log m/(8b')\rfloor .
$$
Take all constant terms $f(0)$ of the length-$n$ dictionary, padding with distinct arbitrary real values to a table of size $\lceil m^{1/8}\rceil$. This is possible eventually since $b<b'$. For the uniform table variable $t$ take $X_i=\lambda a_i t\bmod1$. Some $\lambda>1/p$ separates the values of $\lambda(a_i-a_j)t$ for different table entries by more than $10/m$ modulo one for every $i\ne j$. Indeed each forbidden pair has limiting frequency proportion $20/m$ on expanding intervals, and $B^2 O(m^{1/4})/m=o(1)$. This proves (2). Use the same deletion as in Section 2. For each offset list and length in the range at most $\beta\lceil m^{1/8}\rceil$ distinct table entries permit a cover by $k_N$ translates.

Now consider a source with $s>0$. Choose $s<b<b'$ so close that $s/b'>1-c/2$, and the corresponding dictionary. Fix $\delta>0$ with $(s-\delta)/b'>1-c/2$. Retain prefixes whose products belong to the dictionary and have conditional product mass at most $\exp(-(s-\delta)n)$. Almost surely these restrictions hold eventually. Given the future the slope is $f(0)+r y$, where $y$ is the coded future and $r$ the linear part of $f$. There are at most $(n+1)^{|\mathcal A|}$ linear parts for alphabet $\mathcal A$ since scalar multiplication commutes. At fixed linear part absorb $a_i r y$ into the offsets. Distinct products in this class give distinct constant terms. Thus conditionally on the future, the probability of retention and a bad cover at any length in the range is at most
$$
 B(n+1)^{|\mathcal A|}\beta\lceil m^{1/8}\rceil e^{-(s-\delta)n}
 \le m^{c/100-c/16+o(1)} .
$$
This is summable over the tower. Eventual retention and Borel–Cantelli finish the proof as in Section 2. The intersection includes every alphabet, dictionary choice, rational $b,b'$ and accuracy. No choice of deletion used the law or offsets. $\square$

For perspective, if $y_i$ converges and $E$ has positive measure, $C_N(y;E)=o(\log N)$. At a density point take an interval with missing fraction below any fixed small $\rho>0$. All sufficiently late points lie in an interval of less than half its length. Translate this smaller interval uniformly inside the density interval. Each point misses $E$ with probability at most $2\rho$. Independent repetitions and a union bound cover the late prefix with at most $1+\lceil\log N/\log(1/(2\rho))\rceil$ translates, and the finite initial segment costs a constant. Let $\rho$ tend to zero. This does not determine the optimal slowly varying factor in (1).
