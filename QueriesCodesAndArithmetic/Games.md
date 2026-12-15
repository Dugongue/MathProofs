# Sending at Shannon capacity while locating the last write

An encoder can use almost the entire zero-error rate of a channel to send a message while playing the Gilmer–Koucký–Saks game on the very same coordinates. Even the values written by the adversary can be hidden from the encoder. The key is a simultaneous bound on the decoder's list size and the number of changes the game makes to a prescribed codeword.

## Model and theorem

Fix a finite simple graph $G$. Input letters are vertices. An output at a position is any clique containing the input there. Thus two letters can give the same observation precisely when they coincide or are adjacent. Call two distinct nonadjacent letters *separated*. A zero-error code of length $n$ requires a separated coordinate for each pair of distinct words. Let $\alpha_n(G)$ be its maximum size, the independence number of the strong power, and put

$$
\Theta(G)=\sup_{n\ge1}\alpha_n(G)^{1/n}.
$$

Alice knows a message. An adversary presents the $n$ positions once each in any adaptive order and specifies the writer on arrival. Alice chooses the input on her turns. The adversary writes arbitrary letters on at most $r$ turns including the last. Alice sees neither these letters nor any channel outputs. Bob gets the indexed output cliques without the order or writer identities. He must recover the message exactly and give a list of at most $K$ positions containing the last arrival. There is no secrecy requirement.

**Theorem 1.** For every noncomplete $G$ and every integer sequence $1\le r=n^{o(1)}$, there are deterministic schemes with

$$
K=n^{o(1)},\qquad \log M=n\log\Theta(G)-o(n),
$$

where $M$ is the number of messages. No larger asymptotic rate is possible. For one adversarial write the list can satisfy

$$
\log K\le (3^{2/3}/2+o(1))U,\qquad
U=(\log n)^{2/3}(\log\log n)^{1/3}.
$$

Logarithms are natural unless marked otherwise. A complete graph permits the same output everywhere, forcing one message and a list of size $n$.

**Theorem 2.** For the disjoint union of the Petersen graph and its complement the rate in Theorem 1 is $\log(13/2)$, although every finite power gives strictly less per symbol. For one adversarial write and any fixed $0<a<3^{1/3}$ one can attain

$$
\begin{aligned}
\log K &\le (1/a+a^2/6+o(1))U,\\
n\log(13/2)-\log M
&\le n\exp\bigl(-(1/a-a^2/3+o(1))U\bigr).
\end{aligned}
$$

The same bounds hold with $13/2$ replaced by $2$ for a noiseless binary channel. For either example and any fixed $0<\beta<1$, a list of at most $\lfloor n^\beta\rfloor$ suffices with redundancy at most $n^{1-\beta+o(1)}$.

The game comes from Gilmer, Koucký and Saks, [*A communication game related to the sensitivity conjecture*](https://doi.org/10.4086/toc.2017.v013a007). We adapt the shadow construction and balancing argument of Lance Fortnow, *The Gilmer–Koucký–Saks Game Has Subpolynomial Cost* (December 2026), keeping track of Hamming weight and removing the need to see hostile values. The capacity calculation uses the complementary diagonal code of [Alon](https://www.cs.tau.ac.il/~nogaa/PDFS/shann3.pdf) and the mixed-power argument of *A graph with rational nonintegral Shannon capacity*. We include the calculation and its distance refinement below.

## 1. Sparse binary play

First play without a message over noiseless bits. We require the strategy to ignore hostile values and bound the weight of **every** resulting word by $W$. For positive integers $b_0,\ldots,b_k$ let $N=\prod_{i=0}^k b_i$, $L\ge\lceil\log_2(N+1)\rceil$ an integer, and $r_i=rL^i$. At level $i<k$ split each current block into $b_i$ equal children. The final leaves have size $b_k$. Suppose each child at level $i$ has size at least $r_i$. Then for $n\le N$ one can attain

$$
K\le \sum_{i=0}^{k-1} b_i\prod_{h=0}^i r_h
       +b_k\prod_{h=0}^{k-1}r_h,\qquad
W\le \frac{N}{b_k}\sum_{i=0}^k r_i. \tag{1}
$$

We prove this first for $n=N$. The leaf protocol writes only zeros on Alice's turns and lists every position. Its weight is at most $r_k$.

Consider a level with write budget $s=r_i$. In each child of length $m$ take a binary matrix $H$ with $m$ columns, rank at most $sL$, and every subset of at most $2s$ columns independent. Indeed, in the field of size $2^L$ take distinct nonzero points $x_j$ and expand the columns $(x_j,x_j^3,\ldots,x_j^{2s-1})$ in a binary basis. A vanishing nonempty sum would have zero power sums through degree $2s$ by squaring. On a subset of size $d\le 2s$ the matrix of powers $1,\ldots,d$ is invertible by Vandermonde and the nonzero points, a contradiction.

Within the child Alice simulates the next protocol on an auxiliary binary word $c$. She keeps the sum of columns already assigned a one in the span of the unseen columns. If the arriving column lies in the span of the columns still unseen after this arrival, either bit preserves the invariant. She uses the simulated Alice's bit. Otherwise exactly one bit works, by taking the quotient by that remaining span. She supplies this bit as a hostile write to the simulation. This uses exactly $\operatorname{rank} H$ hostile writes, by counting span dimension drops, and includes the child's last turn because all columns are nonzero. Thus the simulation is legal with budget $sL$, and $Hc=0$ at completion. The simulation runs even on turns when the real adversary writes.

When Alice physically writes she copies $c$ except that she flips it on the child's final $s$ arrivals if no hostile turn has yet occurred in this child. The discrepancy set $D$ between the resulting word and $c$ has size at most $s$. If there was a hostile turn before the final $s$, all discrepancies are hostile. Otherwise they lie among the final $s$. In a child with no hostility all $s$ deliberate flips occur. Bob can recover $c,D$ uniquely since two explanations would give a dependence on at most $2s$ columns.

When $|D|=s$, the child's last position lies in $D$. Indeed $D$ is either the entire final segment in arrival order or a set of $s$ hostile positions exhausting the parent budget, hence including the parent's last arrival. In this case Bob uses $D$. Otherwise he applies the simulated decoder to $c$. This second case occurs in at most $s$ children since each such child has a hostile write. Bob takes the union across children. If the next protocol has bounds $K',W'$, the parent bounds are $sb_i+sK'$ and $b_i(W'+s)$. No decision by Alice used an actual hostile bit. Iteration gives (1), since at most $N/b_k$ children occur at any level. For $n<N$ simulate $N-n$ extra positions first with Alice writing, so Bob can reconstruct their fixed bits and discard their indices.

## 2. Carrying an independent message

Take any collection of length-$n$ words with at least $2W+1$ separated coordinates per pair. We can assume each letter used has a separated partner. Indeed, a vertex adjacent to all others never witnesses separation, so replacing all such occurrences by a fixed letter with a partner preserves every separation.

Use the message word as the sequence of letters for bit zero and a fixed separated partner at each site for bit one. Alice plays the binary protocol using this convention. At most $W$ sites differ from the message word, since we can count every hostile turn as a one without affecting Alice's play. Bob finds the unique message word belonging to the received cliques in all but at most $W$ places. Two candidates would have a separated coordinate outside both exceptional sets and could not both lie in that clique.

Knowing the message, Bob reads each clique as the corresponding bit if one of the two letters is present, and zero if neither is present. A clique cannot contain both letters. This gives exactly Alice's bits on her turns, and some legal choice of bits on the other turns. The binary decoder therefore works. This last step explains why ignoring hostile values matters.

For fixed $t$ put $q=\alpha_t(G)\ge2$, $m=\lfloor n/t\rfloor$, and

$$
V_q(m,d)=\sum_{j=0}^{\min(m,d)}\binom mj(q-1)^j.
$$

Greedily select a length-$m$ code over $q$ symbols by deleting each selected word's Hamming ball of radius $2W$. Replace each symbol by its length-$t$ independent codeword and pad any unused positions. Distinct blocks give at least one separated site each. Consequently

$$
\frac{q^m}{V_q(m,2W)}\le M_{\rm opt}\le\alpha_n(G), \tag{2}
$$

where the optimum uses the list allowance from (1). For the upper bound fix the same order, writer schedule and hostile letters for all messages. Since Alice sees no channel outputs, each message has a fixed input word under this schedule. Two such words without a separated site could produce identical observations.

When $W=o(n)$ the logarithm of the ball size is $o(n)$ for fixed $q,t$, by $\binom mj\le(em/j)^j$ for $j>0$. Taking the lower limit first and then the supremum over fixed $t$ gives the full rate. This argument requires no effective convergence bound for unrestricted graph capacity.

## 3. Choosing the levels

Write $u=\log n$, $v=\log u$, $L=\lceil\log_2(2n+1)\rceil$. For general $r=n^{o(1)}$ choose $k\to\infty$ so slowly that $k^2\log L+k\log r=o(u)$. Take every $b_i=\lceil n^{1/(k+1)}\rceil$. Then $N\le 2n$ eventually since $(k+1)n^{-1/(k+1)}\to0$. Also $\log((k+1)r_k)=o(u/(k+1))$, so all size requirements hold and (1) gives $W=o(n)$ and $\log K=o(u)$.

For $r=1$ take $k=\lfloor a(u/v)^{1/3}\rfloor$ and set

$$
p_i=L^{i(i+1)/2}\quad(0\le i<k),\qquad
p_k=p_{k-1},\qquad T=(n\prod_{i=0}^k p_i)^{1/(k+1)},
\qquad b_i=\lceil T/p_i\rceil.
$$

These are the coefficients of the list bound in (1). Summing their exponents gives $\log T=u/(k+1)+(k-1)k(k+4)\log L/(6(k+1))$. Thus

$$
\log T=(1/a+a^2/6+o(1))U,\quad
\log(T/p_k)=(1/a-a^2/3+o(1))U .
$$

For fixed $0<a<3^{1/3}$ the latter coefficient is positive. Rounding increases the product by a factor at most $(1+p_k/T)^{k+1}=1+o(1)$, and $\log((k+1)r_k)=o(U)$. This proves the size conditions and gives $K\le2(k+1)T$ and $W/n\le\exp(-(1/a-a^2/3+o(1))U)$. Taking $a$ up to $3^{1/3}$ sufficiently slowly gives Theorem 1. Explicitly use an increasing sequence of fixed $a$'s tending to that endpoint, switching to the $j$th choice only past a strictly increasing threshold where $W/n\le 1/j$ and the list coefficient exceeds its stated upper estimate without the error term by at most $1/j$ for all subsequent $n$.

For the polynomial list claim fix $k$ with $(1-\beta)/k<\beta$. Take $b_k=\lfloor n^\beta/(2p_k)\rfloor$ and each earlier $b_i=\lceil(n/b_k)^{1/k}\rceil$. Again $N/n\to1$. The leaf term in the list bound is at most $n^\beta/2$, every earlier term is $o(n^\beta)$, and $W\le n^{1-\beta+o(1)}$.

## 4. A nonintegral rate with quantitative redundancy

Write $A$ for the intersection graph on two-element subsets of a five-element set, $B$ for its complement, and $G=A\sqcup B$. For $A$ assign the unit vectors $(e_i+e_j)/\sqrt2$ to the pairs. Distinct nonneighbors are orthogonal and squared inner products with the constant unit vector equal $2/5$. For $B$ its adjacency matrix $P$ has row sum three and satisfies $P^2=2I-P+J$ by counting common neighbors, with $J$ all ones. On the orthogonal complement of constants its eigenvalues are therefore among $1,-2$. Hence $I+P/2$ is a Gram matrix of unit vectors orthogonal on distinct nonedges. The normalized sum of these vectors has squared inner product $1/4$ with each, from the row sum $5/2$.

Fix a pattern of $i$ positions in $A$ and $n-i$ in $B$. Tensoring these vectors across positions gives an orthonormal family on any independent code of that pattern. Project the tensor of the indicated reference unit vectors onto that family. Bessel's inequality bounds its cardinality by

$$
w_i=(5/2)^i4^{n-i}.
$$

For $i\le n/2$ pair each $A$ site with a different $B$ site and use the ten identical-pair choices across each pair of sites. Any two different choices are separated on at least one of the two sites. Use the four pairs containing a fixed point on every unpaired $B$ site. The number of choices is exactly $10^i4^{n-2i}=w_i$.

Summing the upper bounds gives $(13/2)^n$ and the independence number is strictly smaller by integrality. Patterns with $i\le n/2$ carry at least half of that sum, by pairing heavier-$A$ patterns with their complements. We can retain large distance as follows.

1. Repeatedly select a remaining eligible pattern of largest weight $w_i$ and delete all within Hamming distance $2W$. The retained weight is at least $(13/2)^n/(2V_2(n,2W))$. Different selected patterns already differ in more than $2W$ components, ensuring separation there.
2. Within each retained pattern perform greedy deletion at radius $2W$ on the independent choices of ten or four symbols above. Each deletion removes at most $V_{10}(n,2W)$ words. Differing choices on distinct factors supply separated coordinates in disjoint sets of sites.

Applying the message construction now gives

$$
M\ge\frac{(13/2)^n}{2V_2(n,2W)V_{10}(n,2W)} .
$$

The binary case already follows from (2) with $t=1$. Each logarithmic loss is $O(1+W\log n)$, giving both redundancy estimates in Theorem 2. The two stages of deletion keep the rate quantitative even though there is no finite block length attaining the capacity of this graph.

## 5. How much cut entropy does distance protection cost?

We now quantify a resource of the underlying **message code** in the tensor model of *Computing sufficient budgets from finite mixed codes*. We impose a minimum separated distance $d$, meaning at least $d$ separated sites per pair. The result measures the cost of this sufficient protection strategy. It makes no lower-bound claim for schemes that use another way to locate the last write.

Let $n$ be a power of two. Arrange the sites in order at the leaves of the balanced binary tree. For a code $C$, put amplitude $1/\sqrt{|C|}$ on its words and zero elsewhere. At a nonroot node $S$ flatten this array into a matrix $F_S$ with rows indexed by words inside $S$ and columns by words outside. Its charge is the entropy in bits of the squared singular values, which sum to one. Write $B(C)$ for the sum of the charges over all nonroot nodes divided by $n$, and $R(C)=\log_2|C|/n$.

**Theorem 3.** Fix $2\le d\le n$. On any graph, every code with minimum separated distance at least $d$ satisfies

$$
B(C)\ge R(C)\lceil\log_2 d\rceil .
$$

For the 20-vertex graph in Section 4, put $R_*=\log_2(13/2)$. There are codes with that distance and

$$
R(C)\ge R_*-O(d\log n/n),\qquad
B(C)\le R_*\log_2 d+O(\log\log n).
$$

In particular, for $d=n^{\gamma+o(1)}$ with $0<\gamma<1$, the optimal leading coefficient of $B(C)/\log_2 n$ among codes of rate tending to $R_*$ is exactly $\gamma R_*$. Setting $d=2W+1$ with the weight allowance of (1) in the polynomial-list construction gives $\gamma=1-\beta$ and retains its redundancy estimate.

**Lower bound.** At size $t<d$ the complement determines the entire codeword, so distinct rows of $F_S$ have disjoint supports. Its squared singular values are the probabilities of the restrictions of a uniformly chosen codeword. At each such dyadic size, the nodes partition the sites. The sum of their restriction entropies is at least $\log_2|C|$ by subadditivity. There are $\lceil\log_2 d\rceil$ such sizes.

**Upper bound.** We replace greedy deletion by linear checks that can be split across any cut. Choose a dyadic block length $b$ of order $\log n$, with a sufficiently large constant, dividing $n$ for all large $n$. Use the full code of Section 4 on each block, retaining all patterns with at most $b/2$ letters of type $A$. The block size in words lies between $(13/2)^b(1-n^{-2})$ and $(13/2)^b$. Indeed, the lost weight fraction is the probability that a binomial variable with parameters $b,5/13$ exceeds $b/2$. Markov's inequality on $(8/5)$ raised to that variable gives the upper bound $(2\sqrt{40}/13)^b$. Fix the pairing deterministically for each block pattern. Take the Cartesian product of these block codes.

Encode each word by the $n$ pattern bits followed by five bits per vertex, using a fixed injection on vertices. Apply separate binary linear checks to the two parts, detecting all nonzero differences of bit weights less than $d$ and $10d$, respectively. The combined check length $h$ can be taken $O(d\log n)$. For an input length $m$ and threshold $s$, fewer than $(m+1)^s$ nonzero vectors have weight below $s$ by encoding their support lists with padding. A uniform binary matrix with $z=\lceil s\log_2(m+1)\rceil+1$ rows kills each fixed nonzero vector with probability $2^{-z}$, so a suitable matrix exists by a union bound.

Take a largest fiber of the combined checks. This costs at most $h$ bits in log cardinality, proving the rate estimate. Distinct patterns in the fiber give distance at least $d$. For identical patterns, distinct words differ at $10d$ or more encoded bits, hence at $2d$ or more vertices. The fixed pairing groups the vertices into factors of size at most two, and every changed factor gives a separated site. This again yields distance at least $d$.

For a dyadic node of size $t\ge b$ there are at most $(13/2)^t$ possible rows with nonzero entries. Moreover its cut rank is at most $2^h$. Indeed the two sides each consist of whole blocks. For each possible partial syndrome on the inside, pair the indicator vector of all eligible inside strings having that syndrome with the indicator vector of all eligible outside strings having the complementary syndrome. The sum of their outer products equals the cut matrix up to normalization. Thus its entropy is at most $\min(R_*t,h)$ by the entropy bound for a distribution of given support size.

Nodes of size $t<b$ cost at most $t\log_2 20$ each by row count, contributing $O(\log\log n)$ after summing levels and dividing by $n$. Sizes $b\le t\le h$ contribute at most $R_*\log_2 d+O(\log\log n)$ since $h=O(d\log n)$. The remaining larger levels cost at most $\sum_{t>h}h/t\le2$ over dyadic sizes. This proves the upper bound.
