# When do noisy observations have a greatest common circuit degree?

A random table can be observed in several ways. If two observers make the same determination of a whole truth table using small circuits, what is the strongest information available to both? We give an exact criterion for independent rows of a table with a law varying across input lengths. There need not be a strongest common language, even for two nearly identical copies of a fair bit.

## Model and theorem

For $n\ge1$ put $N=2^n$. At each of the $N$ addresses of length $n$ sample a letter independently with law $\mu_n$ on $M_n$ letters of positive probability. Take different lengths independent, with $M_n\le(n+2)^c$ for a fixed $c$. There is no lower probability bound. Each observer chooses a partition of the alphabet at each length and sees its label at every address. Label classes by their least elements. The observation language at length $2n$ tests a proposed label in the last $n$ bits at the address in the first $n$ bits, rejecting invalid names. Ignore finitely many lengths where names do not fit and reject other formats. Supply a fixed arbitrary binary language $B$ to each observer by tagged union, choosing the branch by the first bit and rejecting empty input.

We use three nonuniform circuit models with gates querying an oracle on an ordered list of wires. At input length $m$ a budget $k\ge1$ bounds size by $(m+2)^k$, counting inputs, gates and wires. Allow constants and negation.

* Polynomial size uses binary AND and OR without depth restriction.
* Bounded-round NC¹ uses these gates, depth at most $k\lceil\log_2(m+2)\rceil$ and at most $k$ oracle gates per path.
* TC⁰ allows unbounded AND, OR and majority at depth at most $k$.

All gates cost one in depth. Reduction means computing a language with the given oracle at some fixed budget, with separate circuits by length. Substitution preserves each model after increasing the budget. Mutual reduction defines degrees. Consider all languages, including undecidable ones.

For any finite list of observers form a graph at each length. Two different letters are adjacent when **at least one** observer identifies them. Write $p_u=\mu_n(u)$. For distinct connected letters set
$$
w(u,v)=\max_{\text{paths from }u\text{ to }v}\ \min_{\text{letters }z\text{ on the path}}p_z .
$$
Include the endpoints. Define the number
$$
D_n=\max_{u,v}\ \min\left\{2^n w(u,v),\frac{\min(p_u,p_v)}{w(u,v)}\right\}
$$
over such pairs, using zero for an empty maximum.

**Theorem 1.** Fix $B$ and the laws. Almost surely the following dichotomy holds simultaneously in all three models for **every nonempty finite list of observation sequences**, even lists chosen after seeing the random tables.

1. If $D_n$ is polynomially bounded, the degrees have a greatest common lower bound in the entire order. Choose $P_n=(n+2)^d$ eventually bounding $D_n$. Delete letters of probability at most $P_n/2^n$ from the graph. Reading the surviving connected component at every address, with a default value on deletions, together with $B$, gives this meet.
2. Otherwise the common lower degrees have no countable cofinal family. More precisely, given any countable list of common languages there is another common language which reduces to none of them.

The graph is related to the common part in [Gács and Körner](https://cs-web.bu.edu/faculty/gacs/papers/commoninf.pdf) and [Witsenhausen](https://doi.org/10.1137/0128010). The distinction here concerns exact nonuniform computation with access to observations at other lengths. We use an entropy inequality related to [Beigi and Gohari's correlation measures](https://arxiv.org/abs/1611.01335) and an adaptation of transcript conditioning from *Lattice universality from agreement on random tables*. We include the details because the probabilities and observations can vary without a uniform positive lower bound.

## 1. An agreement bound with explicit dependence on the law

Let a probability law $\mu$ on $M$ letters have minimum mass $\alpha>0$ and let $X_1,\ldots,X_r$ be the observed labels of a letter. Suppose the graph is connected and every pair $u,v$ admits a path of mass at least $\min(p_u,p_v)/K$ at every vertex, with $K\ge1$. For any other law $\nu$ on the letters, relative entropy with natural logarithms satisfies
$$
\sum_{i=1}^r D(\nu_i\Vert\mu_i)
\le (r-\delta)D(\nu\Vert\mu),\qquad
\delta=\frac{1}{8M^3 K(2+\log(1/\alpha))},
$$
where subscripts mean pushforward to an observation.

Indeed put $g=\sqrt{\nu/\mu}$. The loss of relative entropy on passing to $X_i$ is at least
$\mathbb E_\mu\operatorname{Var}(g\mid X_i)$.
To see this, on each fibre write $a=\mathbb E(g^2\mid X_i)$. Use
$z\log(z/a)-z+a\ge(\sqrt z-\sqrt a)^2$
with $z=g^2$, taking zero on fibres of zero mass under $\nu$. The inequality follows from $t\log t-t+1\ge0$ for $t=\sqrt{z/a}$. The mean minimizes squared deviation.

Write $L$ for the sum of these expected conditional variances. On an edge with endpoints of mass at least $h$, their squared difference in $g$ is at most $2L/h$, by retaining just their terms about the common fibre mean. Using a simple path of at most $M$ edges gives
$$
(g(u)-g(v))^2\le 2M^2 KL/\min(p_u,p_v).
$$
Sum against $p_up_v/2$ and use $\sum_{u,v}\max(p_u,p_v)\le2M$. Thus $\operatorname{Var}_\mu g\le2M^3 KL$. Also
$$
D(\nu\Vert\mu)
\le (2+\log(1/\alpha))\mathbb E_\mu(g-1)^2
\le 2(2+\log(1/\alpha))\operatorname{Var}_\mu g.
$$
For the first inequality expand $s^2\log s^2-s^2+1$ at one, bounding its second derivative from above for $0<s\le1/\sqrt\alpha$, and use continuity at zero. For the second use $\mathbb E g^2=1$. These estimates imply the claim including the trivial one-letter case.

For independent letters with possibly different laws, a common lower bound on $\delta$ works for the product with each observer reading its entire side. Apply the one-letter inequality successively to the conditional law under $\nu$ given the full past, relative to the next reference marginal. By convexity, conditioning only on the observed past gives no larger average relative entropy on that side. The chain rule proves the product inequality.

Let $F_i$ be functions of the respective sides with outputs in one finite set. Denote their marginal probabilities of output $h$ by $a_{ih}$. Condition the reference product on the event all outputs equal one prescribed $h$, of probability $b_h>0$. Its relative entropy is $\log(1/b_h)$ and each observed side has relative entropy at least $\log(1/a_{ih})$. Consequently
$$
b_h\le\left(\prod_i a_{ih}\right)^{1/(r-\delta)}.
$$
For any $T>0$, Hölder's inequality gives
$$
\Pr(F_1=\cdots=F_r,\ a_{1,F_1}<2^{-T})\le 2^{-T\delta/r^2}.
\tag{1}
$$
Indeed factor out the excess exponent above $1/r$ on the first marginal and sum the products with exponent $1/r$. The output range can be the set of all truth tables on a length or on an entire finite prefix.

## 2. Existence of a meet

Fix the list size $r$ and exponent $d$. The expected number of deleted addresses at length $n$ is at most $M_n P_n$. Almost surely the actual number is polynomially bounded at all lengths, by Markov with an extra factor $(n+2)^2$ and summability. Thus each observer can recover the component labels. Hardwire the deleted addresses, and elsewhere a surviving label determines a unique component because its letter fibre is a clique. Label recoding and membership in polynomial lists use parallel comparisons. The result works in each model.

At a good level, meaning $D_n\le P_n$, two letters in a surviving component have $2^n w>P_n$. Their best path remains in that component and has mass at least $\min(p_u,p_v)/P_n$ at every step. Conditional on a component label, the mass ratios are unchanged and the minimum mass is at least $2^{-n}$. Thus the exponent in (1) loses at most a polynomial factor.

To make this simultaneous, fix also a cutoff $n_0$ and a budget $k$. At input length $m$ put $s=(m+2)^k$. Only levels $n\le s$ can be queried. Consider all lists of $r$ circuits of that budget and partition prefixes through $s$ satisfying the good-level condition from $n_0$ through $s$. Descriptions have polynomial length $q(m)$ including all the partitions, since $M_n$ is polynomially bounded. For a fixed description condition on all letters before $n_0$, on the deleted positions and their values, and on the component labels elsewhere. The remaining symbols are independent with the conditional laws just discussed. Thus a common $\delta$ in (1) is at least $1/Q(m)$ for a polynomial $Q$ depending only on the fixed bounds. If all letters are fixed, the output is deterministic.

Take $T=r^2 Q(m)(q(m)+2m+4)$. Apply (1) to whole output truth tables. After averaging over conditioning data and summing over descriptions, the probability of any agreement with conditional mass below $2^{-T}$ on the first side is at most $2^{-2m-2}$. Hence almost surely every such agreement at sufficiently late lengths has at least this mass. Intersect these probability-one events over the countably many integer bounds. In particular this holds for the reductions of any common language. No union over languages or infinite sequences was used.

### From a likely output to an exact circuit

Fix the conditioning data. Deleted symbols and positions through $s$ and the finite initial levels fit polynomial advice. The component table is the proposed oracle. Suppose the first circuit produces a particular whole table with probability at least $2^{-T}$. If it has success probability below $2/3$ at some input, evaluate it there, revealing the actual letter at each freshly queried address in topological order. The transcript determines the answer. Conditional on any transcript the unrevealed letters keep their product law. Some transcript giving the desired answer increases the conditional probability of the whole table by a factor at least $3/2$, by averaging. Pin all its revealed letters. There are at most $T/\log_2(3/2)$ such steps, each pinning at most $s$ letters.

Every input now succeeds with probability at least $2/3$. Use a prime between $2^{10s}$ and $2^{10s+1}$, and a random polynomial modulo it of degree below $s$ with independent uniform coefficients. Evaluate at distinct codes below $2^{3s}$ for level-address pairs. Interpolation makes any at most $s$ evaluations independent uniform residues. At each address select a letter from the distribution conditional on its component, rounding cumulative probabilities to the prime grid. Each level and component needs only polynomially many endpoints of polynomial bit length. Use advice for pinned positions instead. At most $s$ fresh adaptive queries are made on any input, so total error is at most $2s\max_{n\le s}M_n/2^{10s}$ by successive exposure. Thus for large $m$ success exceeds $3/5$. Exponential tails and a union bound over inputs give $O(m+1)$ fixed trials whose majority is exact.

Powers, sums, comparisons and reductions modulo a prime on these polynomial bit lengths use ordinary TC⁰ by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9). Component labels use parallel queries and the $B$ branch is forwarded. In bounded-round NC¹ the ordinary work per substitution has logarithmic binary depth, with only boundedly many substitutions per path. At most one oracle layer is used in each substitution. All size bounds are polynomial. Hardwire the finite exceptional lengths. This proves that every common language reduces to the component oracle.

## 3. Escaping all proposed common bounds

We prove the second assertion even when common languages use unrestricted polynomial size and the escaping language must reduce to each observer in TC⁰ and bounded-round NC¹ as well. Fix $n$ and a pair $u,v$ in the formula for $D_n$. Write
$$
M=M_n,\quad p=\min(p_u,p_v),\quad w=w(u,v),\quad
D=\min(Nw,p/w).
$$
We will use only pairs with $D$ large. In the graph on letters of mass **strictly greater** than $w$, the component of $u$ excludes $v$. Let $f$ indicate that component, using zero on all other letters. Each observer can read $f$ correctly except possibly on letters of probability at most $w$, since its label classes are cliques.

Partition the addresses into consecutive blocks of length $\lfloor1/w\rfloor$, allowing a shorter last block. There are at most $3Nw$ blocks when $Nw\ge1$. In any one block the expected number of exceptional addresses is at most $M$. Almost surely all blocks for all these choices at all sufficiently large lengths have only polynomially many exceptional addresses. Indeed the count $J$ is a sum of independent indicators with $\mathbb E 2^J\le e^M$. There are at most $N M$ choices of a block and a weight at a given level, since $w$ is a letter mass and the exceptional set only depends on $w$. A bound such as $4M+4n+10$ therefore suffices by summability.

Consequently, for any choice of at most one such block per length, the language that reads $f$ inside the chosen block and is zero elsewhere is common in all three models. At input length $n$ hardwire the two endpoints of the address interval, the label test and exceptions. This remains valid for choices depending on the full sample.

### A common output cannot recover all blocks

Fix budgets $k,l$ and the number of observers. Consider reductions computing a common language $H$ from all observers with budget $k$. To compute any one of the block languages at length $n$ through $H$ with budget $l$, only the prefix through length $s=(n+2)^l$ of $H$ can be used. A description of all observer circuits computing that prefix and the relevant partition sequences has polynomial length in $n$. Include the two letters and a simple path attaining $w$. Let $q(n)$ bound the length of this description and also that of a single budget-$l$ block circuit. Increase it for delimiters as necessary. It is essential here that a whole circuit family through a polynomial length has polynomial description even though its output tables can be much larger.

We show that, almost surely for all sufficiently late $n$ and every such description with $D$ above a fixed polynomial, agreement on the prefix implies that at least one block is impossible at budget $l$.

For the fixed description, mark a sampled address independently given its letter by retaining mass $p$ on each endpoint of the path, mass $w$ at each internal letter, and zero elsewhere. This means dividing the retained mass by the letter's original probability to get the marking probability. The total marking probability $Z$ lies in $[2p,Mp]$. Condition on which addresses are marked, all unmarked letters, and all levels other than $n$. This auxiliary experiment is used only to bound probabilities for the original sample. Except with probability at most $\exp(-Np/4)$ there are at least $Np$ marks, by the binomial lower tail bound.

The remaining letters are independent on the path with smallest probability at least $w/Z\ge 1/N$. The endpoints each have mass $p/Z\ge1/M$. The path condition of Section 1 holds with $K=p/w$. We can therefore use $\delta^{-1}\le 8M^3(p/w)(2+n)$ in (1). Put
$$
T=8r^2 M^3(p/w)(2+n)(q(n)+2n+5).
$$
With conditional error probability at most $2^{-q(n)-2n-5}$, if the output prefixes agree then the first prefix lies in a list of at most $2^T$ possibilities, namely the outputs of first-side conditional mass at least $2^{-T}$. This list depends only on the conditioning data and description.

For each candidate prefix and one circuit per block, the predicted bits on the whole level are fixed. The true bits on marked addresses are independent, with each value having probability at least $1/M$ by the two endpoints. For at least $Np$ marks, a union bound on complete success gives
$$
2^{T+3Nw(q(n)+1)}\exp(-Np/M).
$$
There is a polynomial $P(n)$ such that for $D>P(n)$ this expression and the mark lower-tail bound are each at most $2^{-q(n)-2n-5}$. Indeed the ratios of $Np/M$ to $p/w$ and to $Nw$ are $Nw/M$ and $p/(Mw)$ respectively, both at least $D/M$. Also $Np\ge D^2$. These estimates absorb all polynomial factors.

Average over the conditioning data, then sum over fewer than $2^{q(n)+1}$ descriptions. The failure probabilities are summable. Taking the countable intersection over budgets and list sizes proves the assertion, uniformly over sequences of partitions. This argument counts all possible block circuits separately. It does not assume a single circuit recovers every block.

### Diagonal choice

If $D_n$ is not polynomially bounded, every fixed polynomial is exceeded at unboundedly many lengths. For a countable list of common languages schedule every member with each positive budget $l$. For each request fix a budget $k$ for its common reductions. Take a fresh large length with $D_n>P(n)$ as above and use a maximizing pair. The actual prefix reductions agree, so choose a block failing the proposed budget through that language. Use no block on unscheduled lengths. The resulting common language defeats every listed reduction budget. A finite list can be repeated. This proves Theorem 1.

## 4. Two noisy copies

**Corollary.** At length $n$ let the first observer see independent fair bits and let the second see their copies independently flipped with probability $\epsilon_n\in[0,1/2]$. A meet exists almost surely exactly when
$$
\min\{2^n\epsilon_n,\ 1/\epsilon_n\}
$$
is polynomially bounded, taking $1/0=+\infty$. When it exists it is the first observation restricted to lengths with $\epsilon_n\le 2^{-n/2}$, together with $B$. Otherwise there is no countable cofinal family of common lower bounds.

Indeed when $\epsilon_n>0$ the letter graph is the square of pairs of bits with adjacency by agreement on one bit. The two diagonal letters have mass $(1-\epsilon_n)/2$, and their best path has minimum mass $\epsilon_n/2$. Every other pair contributes at most one. At zero noise the support consists of two disconnected letters. In the polynomially bounded case, on the small-noise lengths the expected number of flips is polynomial, so deleting the off-diagonal letters changes only polynomially many entries almost surely. On the other lengths the flip probability is bounded below by an inverse polynomial and the graph stays connected. Increase the deletion polynomial if needed.

In particular noise $2^{-n/2}$ from length two onwards gives incomparable observations with common information escaping every countable list. For a fixed positive constant noise rate the only common degrees are at or below the base. In both cases the one-letter graph is connected at all large lengths. The difference is the cost of crossing it at the scale of the whole table.
