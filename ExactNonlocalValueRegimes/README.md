# Two exact value regimes for nonlocal games and a hierarchy between them

For a finite two-player game with rational data write $c,t,u,v$ for its classical, finite-dimensional tensor, commuting-operator and nonsignalling values, in that order. Perfect means success one. Value one need not mean attainment in the tensor model. All reductions in this note are computable many-one reductions. A promise problem belongs to a class when a set in that class separates its yes and no instances.

[Lin, Section 1.3](https://arxiv.org/pdf/2510.07162#page=18) asks for a class on which the same gap decision is computable in one quantum model and uncomputable in the other. We give two classes defined by local simulations against fixed finite games. Each is decidable by rational linear feasibility and finite classical optimization. Neither is specified by a list of outputs of a machine reduction.

**Theorem 1.** Put $q=19/20$. There are decidable classes $U,D$ with the following properties.

* On $U$, $u=v$ identically. Deciding $t=1$ versus $t=q$ is RE-complete, even on games with $c=q$ and $u=1$.
* On $D$, $t=c$ identically. Deciding $u=1$ versus $u=q$ is coRE-complete, even on games with $c=t=q$.
* Both classes contain every game with $c=v$, including games of every rational value in the unit interval. Thus both outcomes of the easy decision occur. For either class the hard side remains complete with no-case value strictly below $24/25$.

The construction gives the same parameter for both directions. These are classes defined using a fixed separating game. No assertion about standard families such as all graph colouring games is needed.

**Theorem 2.** On $U$ the set of games with $c=q$, $u=1$, no perfect normal spatial strategy and $t<1$ is $\Sigma^0_2$-complete. Even with the first three conditions promised, distinguishing $t=1$ from $t<1$ is $\Pi^0_2$-complete.

**Theorem 3.** On rational rectangular grids specified below, ordered by increasing $t$ and decreasing $u$, every Boolean test on the pair of values has exact finite mind-change complexity given by its longest chain of alternations. The witnessing games all have the same classical value. In particular one can encode arbitrary independent c.e. and co-c.e. predicates in the two values of a single game.

## Inputs from the literature

* [Ji, Natarajan, Vidick, Wright and Yuen](https://arxiv.org/abs/2001.04383) give the halting reduction to $t=1$ versus $t\le1/2$. Their [Theorem 12.10](https://arxiv.org/pdf/2001.04383#page=196) gives a fixed game $F$ with $u(F)=1$ and $t(F)\le1/2$.
* [Lin, Theorem 1.1](https://arxiv.org/abs/2510.07162) gives the nonhalting reduction to $u=1$ versus $u<1/2$. We use this for commuting hardness and the joint realization. The strict upper cuts $u<a$ are c.e. by the convergent [Navascués–Pironio–Acín hierarchy](https://arxiv.org/abs/0803.4290), with each finite feasibility test expressible over real closed fields. The strict lower cuts $t>a$ are c.e. by finite-dimensional feasibility and enumeration of dimensions.
* [Mousavi, Nezhadi and Yuen](https://arxiv.org/abs/2110.04651) prove $\Pi^0_2$-completeness of $t=1$. [Slofstra](https://arxiv.org/abs/1703.08618) gives a game $N$ with $t=1$ and no perfect spatial strategy, including on infinite-dimensional tensor products.

For any two games $G,H$ let $G\land H$ ask independent question pairs and require both answers to win. Its value in each model is between the product and the minimum of the two values. Use independent strategies for the lower bound. For the upper bound sample the other pair of questions as shared randomness and discard its answers. Thus a perfect strategy for the conjunction induces one on each factor, also for normal spatial strategies. Shared classical randomness is available by direct sums.

Fix also a game $J$ with $t(J)=1$ and $c(J)\le1/2$. Such a game occurs among the halting outputs of the first reduction. Otherwise testing $c>1/2$ would decide halting. One may search for it among certified halting inputs since classical values are computable. Put $H=J\land N$, so $t(H)=u(H)=1$, $c(H)\le1/2$ and $H$ has no perfect spatial strategy.

## 1. An exact two-value transformation with one extra question

For a nonempty finite list $G_1,\ldots,G_m$ construct $Q(G_1,\ldots,G_m)$. Sample independent question pairs $(x_j,y_j)$ for all games and give Alice the tuple $x$. She outputs a label $j$ in $\{0,\ldots,m\}$ and an answer. Positive labels use the corresponding game's answer. Label zero uses a symbol in $\{1,2,3,4\}$.

* With probability $4/5$ give Bob just the anchor question. He outputs a label. Accept if the labels agree.
* With probability $1/5$ give Bob the tuple $y$ and an independent uniform symbol in $\{1,2,3,4\}$. He outputs answers for all games. If Alice selected a positive label, check that game only. If she selected zero, accept when her symbol differs from Bob's question symbol.

Alice cannot tell which round was sampled. Always selecting zero achieves $q$ classically. Always selecting a fixed game of value one gives value one. The substantive assertions for each of $c,t,u$ are:

1. If every listed value is at most $1/2$, the new value is **exactly** $q$.
2. The new value is one only if some listed value is one.
3. A perfect spatial strategy requires a perfect spatial strategy in one listed game.

For the proof take a vector strategy $\psi$. For the classical upper bound use deterministic responses represented on a one-dimensional space. Bob's anchor can be taken projective, with projections $B_j$. Indeed for effects $E_j$ the isometry column $W$ with entries $\sqrt{E_j}$ can be completed by the unitary block matrix with rows $(W,I-WW^\dagger)$ and $(0,W^\dagger)$, from the original space plus the target direct sum to the reversed sum. Conjugate the coordinate projections by this unitary, assigning the extra output summand to one label. Embed the state in the original summand and extend the other measurements by direct sums. All Bob entries commute with Alice in the commuting model by functional calculus. This preserves the model and the correlations. Mixed spatial states can be purified locally.

Write $A_j(x)$ for Alice's label effect. Put
$$
 u_j=\mathbb E_x\langle A_j(x)\rangle,\quad
 s_j=\|B_j\psi\|^2,\quad
 d_j=\mathbb E_x\langle A_j(x)(I-B_j)\rangle,\quad
 \delta=\sum_{j=0}^m d_j.
$$
Here brackets denote expectation in $\psi$ and $\delta$ is the conditional anchor error. Put $p=\sum_{j>0}u_j$ and $s=\sum_{j>0}s_j$. Then $s\le p+\delta$ by the joint label distribution on anchor rounds.

For a positive label let $V_j$ be the positive operator giving the contribution to test success from that label, averaged over all questions of the test. Then
$$
 0\le V_j\le \mathbb E_x A_j(x).
$$
If the corresponding game value in the model is at most $a$, then
$$
 \|V_j^{1/2}B_j\psi\|^2\le a s_j.
$$
Indeed on the normalized vector $B_j\psi/\sqrt{s_j}$ when $s_j>0$, use the test measurements, filling in arbitrary answers for Alice's other labels. The other question pairs and symbol can be sampled by shared randomness. This is a valid strategy for $G_j$ whose success dominates the contribution. Bob's test effects need not commute with his anchor. The argument changes the initial vector and never asserts this commutation.

The complementary vector contributes squared norm at most $d_j$ by the operator bound and commutation with Alice. The triangle inequality gives
$$
 \langle V_j\rangle\le(\sqrt{a s_j}+\sqrt{d_j})^2 .
$$
For $a=1/2$ this is at most $3s_j/4+3d_j$. The zero label contributes exactly $3(1-p)/4$ by independence and nonsignalling. Thus test success is at most $3/4+15\delta/4$. Including the anchor gives at most
$$
 (4/5)(1-\delta)+(1/5)(3/4+15\delta/4)\le q.
$$
This proves assertion 1.

If all values are bounded by a common $a<1$, the test bound by Cauchy–Schwarz is
$$
 3(1-p)/4 + a s+2\sqrt{a s\delta}+\delta .
$$
Along a sequence with overall success tending to one, $\delta$ tends to zero, so the test limsup is at most $\max(3/4,a)<1$. This proves assertion 2. At exact success, $\delta=0$, the zero label has probability zero, and every positive-weight label yields a perfect strategy on its normalized vector by the preceding argument with $a=1$. This proves assertion 3. Spatial strategies obey the tensor supremum bound by approximating their vectors with finite Schmidt rank and compressing local measurements.


## 2. Classes defined by local simulations

A one-use local simulation $W$ takes a correlation for a source game to one for a destination game. Using shared random coins, each player locally preprocesses a destination question into a source question, uses the correlation once, then locally maps the answer and the original question to a destination answer. These maps preserve all four models and are convex combinations of a finite list of deterministic maps. Write $G(P)$ for the score of a correlation $P$ in game $G$. All nonsignalling correlations here include probabilities on every question pair, even those not sampled.

Fix $F$ as above and $K=Q(F)$. We have $c(K)=t(K)=q$ and $u(K)=1$. Define the two classes as follows.

* $G\in U$ if there exists a simulation from $F$ to $G$ with $G(WP)=v(G)$ for every nonsignalling $P$ with $F(P)=1$.
* $G\in D$ if there exist a simulation from $G$ to $K$ and a real $\lambda>0$ such that for every nonsignalling $P$ for $G$,
$$
 K(WP)\ge q+\lambda(G(P)-c(G)).
$$

Both conditions are finite rational linear feasibility tests. Enumerate vertices of the respective nonsignalling polytope or face and use variables for the simulation weights. One may bound $\lambda$ by one by mixing with the classical score-$q$ strategy for $K$, and maximize it to test strict positivity. Both classes include all games with $c=v$ by ignoring the source and playing a fixed classical optimum in the destination. Every rational $a/b\in[0,1]$ occurs there by giving Bob a uniform residue modulo $b$ and asking Alice to name a translate of a fixed $a$-element set containing Bob's residue. Nonsignalling precludes any improvement.

The commuting optimum of $F$ is attained by compactness of commuting correlations. Its image witnesses $u(G)=v(G)$ on $U$. On $D$ every finite-dimensional strategy for $G$ maps to one scoring at most $q$ in $K$, hence $t(G)=c(G)$.

For arbitrary $G$ form
$$
 A(G)=Q(F,G\land H),\qquad B(G)=Q(F\land G).
$$
Both have classical value $q$. The first is in $U$ because one can always select $F$ and answer the anchor accordingly, achieving one with any perfect nonsignalling source. The second is in $D$ with $\lambda=1$. On questions of $K$ simulate $B(G)$ by supplying an independent extra pair of $G$-questions drawn as shared randomness, dropping Bob's extra question in the anchor round. Keep the fallback symbol and anchor label, and drop $G$-answers from positive-label responses. Every win before dropping the extra constraint remains a win. This proves the score inequality on all nonsignalling correlations.

The transformations have the following consequences.

* $u(A(G))=1$. Its tensor value is one exactly when $t(G)=1$, and exactly $q$ whenever $t(G)\le1/2$.
* $t(B(G))=q$. Its commuting value is one exactly when $u(G)=1$, and exactly $q$ whenever $u(G)\le1/2$.

These claims follow from Section 1 and the conjunction bounds. Applying the two halting reductions proves hardness in Theorem 1. The strict lower and upper cuts at an intermediate rational give membership for both gap conventions. This answers the class-existence question in Lin's formulation using a fixed resource and decidable simulation conditions.

Moreover $A(G)$ has no perfect spatial strategy for **any** $G$. Such a strategy would give one for $F$ or for $G\land H$, both impossible. Applying the value-one reduction of Mousavi, Nezhadi and Yuen now proves both hardness conclusions in Theorem 2. Membership follows because $t=1$ is a universal countable conjunction of c.e. lower cuts, $U$ is decidable, $c=q$ is decidable, and $u=1$ is co-c.e. When $t<1$ the spatial condition is automatic. This simultaneously forces the outer and inner restrictions without a self-referential reduction for every input.


## 3. Independent realization and exact finite mind-change degrees

Let $t_0<\cdots<t_a$ and $u_0>\cdots>u_b$ be any two finite rational lists with
$$
 q\le t_0\le t_a\le u_b\le u_0\le1.
$$
Order their grid by increasing index in **both** coordinates. This is the direction of increasing tensor lower bounds and decreasing commuting upper bounds.

**Realization.** A computable family of games with $c=q$ and value pairs on this grid can have index functions $(i(x),j(x))$ precisely when all the predicates $i(x)\ge h$ and $j(x)\ge l$ are c.e., for positive indices in range. The condition is necessary by strict cuts between adjacent entries. To prove sufficiency, for each c.e. predicate $P$ use the preceding transformations and the two halting reductions to obtain games of the following types, written as pairs $(t,u)$:
$$
 A_P=(q+(1-q)\mathbf1_P,1),\qquad
 B_P=(q,1-(1-q)\mathbf1_P).
$$
The classical value is always $q$. Games with constant pairs $(1,1),(q,1),(q,q)$ and the same classical value follow by taking constant predicates.

A publicly flagged mixture chooses a component by rational weights and tells both players its identity along with their questions. All three values average exactly. Restriction to each flag gives the upper bounds, and combining near-optimal component strategies on separate tensor factors gives the lower bounds, including in the commuting model. Mix the following games, dividing every displayed weight by $1-q$:

| Component | Weight before normalization |
| --- | --- |
| $A_{\{i\ge h\}}$, for each $1\le h\le a$ | $t_h-t_{h-1}$ |
| $B_{\{j\ge l\}}$, for each $1\le l\le b$ | $u_{l-1}-u_l$ |
| $(1,1)$ | $t_0-q$ |
| $(q,1)$ | $u_b-t_a$ |
| $(q,q)$ | $1-u_0$ |

The weights are nonnegative and sum to $1-q$. Telescoping gives the required pair. All constructions can be made without a perfect spatial strategy since every $A_P$ lacks one, every $B_P$ has tensor value $q$, and the constants may be obtained from these types.

**Classification.** Give the grid any Boolean colouring $f$. Let $s=f(0,0)$ and let $k$ be the greatest number of changes of colour along a chain starting at $(0,0)$. Consider deciding this colour on games promised to have values in the grid and $c=q$. For $k>0$ this promise problem is complete for sets admitting a computable Boolean approximation starting at $s$ and changing at most $k$ times per input. These are the $k$-c.e. sets for $s=0$ and their complements for $s=1$. When $k=0$ the problem is constant.

Indeed start at the bottom and advance each index to the greatest level certified so far by the c.e. cuts, retaining previous progress. The colour changes at most $k$ times even on invalid instances, and converges to the correct answer on the promise. Conversely, take any approximation of the specified kind and a chain attaining $k$, retaining only the starting point and the first point after each colour change. Advance along it once per change of the approximation. The resulting two index functions have c.e. upper-level predicates. Realization gives a reduction with the stronger spatial restriction as well.

For sharpness, enumerate partial candidate binary approximation programs. On input $e$, start at $s$, read program $e$ on input $e$ successively at stages $0,1,\ldots$ by simulation, and copy the opposite of each observed bit, stopping changes after $k$ switches. This is a computable approximation by bounded simulation at each external stage. Against any total program with at most $k-1$ changes, the initial adoption of the opposite bit and all later switches require at most $k$ changes, so the limits disagree. Hence fewer than $k$ changes cannot solve the promise problem, even allowing either initial bit.

For instance on a two-by-two grid the test that exactly one index has advanced is complete for differences of two c.e. sets. On an arbitrary grid the parity of $i+j$ needs exactly $a+b$ changes. With a singleton commuting list and a tensor list of length $k+1$, alternating tensor levels already give all finite mind-change degrees. These are statements about exact rational value promises, rather than complexity estimates for numerical approximations.
