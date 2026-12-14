# A parity split for greedy edge cover and a circuit formula

## Statements

Consider a walk which takes a uniformly random unused incident edge whenever possible and otherwise moves to a uniformly random neighbor. Start at any fixed vertex. Let $C_E$ be the time all edges have appeared and $R=C_E-|E|$ the number of steps along already used edges.

We address [Orenshtein and Shinkar, *Greedy Random Walk*, arXiv v4](https://arxiv.org/pdf/1101.5711v4), [journal publication](https://doi.org/10.1017/S0963548313000552). Numbering below refers to that arXiv text. Their Theorem 2.2 gives an overhead upper bound of order $n\log n$ on the clique. Remark 2.3 proposes a linear upper bound for odd $n$. Conjecture 4.2 and §4.3 question 1 ask for order $n$ without an explicit parity restriction, in a discussion motivated by even degrees.

**Theorem 1.** For $K_n$ the answer depends on parity.

* For even $n$, $\mathbb E R=\Theta(n\log n)$. In fact a part of the overhead alone has expectation $\frac{n-1}{2}H_{n/2-1}$, where $H_j=\sum_{a=1}^j1/a$.
* For odd $n$, $R/n$ converges in law and in every positive moment to a variable $Z$ with
$$
 \Pr(Z\le t)=\exp\left(-\sum_{\ell=3}^\infty\frac{e^{-\ell t}}{2\ell}\right),\qquad t>0.
$$
In particular $\mathbb E R\sim cn$, where $0<c=\int_0^\infty \Pr(Z>t)\,dt<\infty$.

Thus the all-orders formulation fails, and the odd-order conjecture holds with a limiting law. These are two sides of one clique problem.

**Theorem 2.** For the nearest-neighbor torus $(\mathbb Z/L\mathbb Z)^d$, fixed $d$, $N=L^d$ and $L\to\infty$,
$$
 \mathbb E C_E =
 \begin{cases}
 N &d=1,\\
 (4/\pi+o(1))L^2\log^2 L &d=2,\\
 \Theta_d(N\log N)&d\ge3.
 \end{cases}
$$
In dimension two the normalized convergence also holds in probability. This gives matching orders for the torus example in §4.3 question 2, which asks for upper bounds on additional graph families. Logarithms are natural throughout.

The useful representation is by a random partition into closed trails. It keeps the vertex sets of the trails and discards their internal order. This extends the return observation in the original paper and uses the same local pairing idea as its mirror model discussion. Related results on [even degree expanders](https://doi.org/10.1002/rsa.20504) and [fixed odd-degree random regular graphs](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.APPROX-RANDOM.2018.45) involve different graph assumptions. No priority claim is made.

## 1. The parity clock

Call a maximal run of fresh edges an excursion. It ends at a vertex with zero remaining degree. Between excursions write $o$ for the number of vertices whose unused degree is odd. If a fresh excursion has distinct endpoints, the last vertex had odd unused degree at the start of the excursion. Only the endpoints change parity. If it is closed, its first vertex had even unused degree. Consequently starting at an odd vertex always decreases $o$ by two, and starting at an even vertex leaves it unchanged. This holds for every choice of fresh edges.

On an even-order clique the first excursion takes $o$ from $n$ to $n-2$. At every repeated step the walker is at an exhausted vertex, so the conditional probability of jumping to an odd vertex is $o/(n-1)$. Any intervening excursion started at an even vertex leaves that count unchanged. While $o>0$ the walk cannot finish. Thus the numbers of repeated steps at the successive positive levels $o=n-2,n-4,\ldots,2$ are independent geometric variables on the positive integers with parameters $o/(n-1)$. Indeed the conditional survival probabilities multiply even given the full history up to entry at each level. Their expectations sum to the claimed harmonic lower bound.

For completeness if $a$ vertices still have unused edges, the expected wait until another excursion is $(n-1)/a$. At least one of those vertices is exhausted by that excursion, and exhausted vertices stay exhausted. This gives the upper bound $(n-1)H_n$ without restrictions on the fresh-edge rule.

## 2. The representation on even-degree graphs

On a connected finite simple graph of positive even degrees, independently sample at each vertex a uniform perfect matching of its incident edges. These pairings decompose the edge set into circuits, meaning cyclic trails in which consecutive edges are paired at their common vertex. A circuit can revisit a vertex. Let $S_C$ be its vertex set. Independently start a simple random walk $Y$ at the prescribed initial vertex. Then
$$
 R\ \stackrel{\rm law}=\ \max_C\min\{j\ge0:Y_j\in S_C\}.                 \tag{1}
$$

To prove this, start a fresh excursion at $v$ and temporarily ignore all pairings at $v$. This cuts every circuit meeting $v$ into paths between incidences at $v$. From $v$ choose a uniform unused edge, follow the pairings elsewhere until returning, and repeat until $v$ is exhausted. This consumes exactly all circuits meeting $v$, regardless of the order of departures. The procedure has the required law. At each arrival away from $v$, the arriving edge is unmatched in the exposure so far and its partner is uniform among the other unused incidences there. The remaining matchings stay uniform conditionally on these exposures. At $v$ all departures are sampled independently of its pairing, which becomes irrelevant once the excursion ends. This proves the same description inductively for subsequent excursions. The intervening repeated steps use exactly the independent simple walk, since each excursion returns to its starting point. The last circuit is consumed when its support is first hit by this simple walk. This proves (1).

## 3. Odd-order cliques

Use a continuous clock for $Y$ on $K_n$ with total jump rate $n-1$. Equivalently run independent rate-one Poisson clocks at each vertex, jumping to the ringing vertex and ignoring rings at the current position. Put $T$ equal to the time all circuits have been hit. Given the discrete skeleton and pairings, $T$ is a sum of $R$ independent exponentials of rate $n-1$. For any circuit avoiding the start, survival at time $t$ is precisely absence of rings on its vertices up to time $t$. Hence the survival probability given the pairings is $e^{-t|S_C|}$. For circuits meeting the start it is zero.

### Short circuits

For any fixed $\ell\ge3$ there are $(n)_\ell/(2\ell)$ candidate simple cycles of length $\ell$, where the numerator is the falling factorial. Each is a circuit with probability $(n-2)^{-\ell}$. For any fixed finite list of lengths their counts converge jointly to independent Poisson variables of means $1/(2\ell)$. Indeed a tuple of distinct vertex-disjoint cycles of prescribed lengths $\ell_i$ contributes in total
$$
 (n)_{\sum_i\ell_i}(n-2)^{-\sum_i\ell_i}\prod_i (2\ell_i)^{-1}
$$
to the corresponding joint factorial moment. Distinct realized circuits cannot share edges. With $b$ distinct vertices and $e$ edges, any overlapping tuple of such cycles has $b<e$, contributes at most $O(n^b)$ choices and needs $e$ prescribed incidence pairs at probability $O(n^{-e})$. At a vertex with $k$ prescribed pairs this probability factor is $\prod_{j=1}^k(n-2j)^{-1}$. There are only finitely many patterns for fixed lengths. This proves the moment assertion and the Poisson limit by the factorial moment criterion. The same count excludes nonsimple circuits of bounded length with probability tending to one. Cycles through the initial vertex likewise have vanishing probability. For a fixed cutoff all surviving short circuits therefore arise by independent thinning with probabilities $e^{-t\ell}$, up to an event of probability tending to zero.

### Uniform tail estimates

Fix an oriented edge and follow its circuit by exposing partners until it closes. For $3\le\ell\le h=\lfloor n/8\rfloor$, to close at length exactly $\ell$ requires arriving at the original tail on edge $\ell$ and then matching that arrival to the initial incidence. Each of these two choices, conditional on the previous exposures and survival, has probability at most $2/n$ for large $n$. The graph is simple and at most $2h$ incidences have been paired at any vertex. Summing over oriented edges and dividing by $2\ell$ bounds the expected circuit count at length $\ell$ by $2/\ell$. Every circuit has $|S_C|\ge\sqrt{2\ell}$ by simplicity of the graph.

For lengths greater than $h$, with probability at least $1-e^{-\Omega(n)}$ every circuit visits at least $\eta n$ vertices, for example $\eta=1/1024$. Indeed, for a fixed oriented edge and a set of size $\lfloor\eta n\rfloor$, the chance of surviving and staying in the set for the first $h$ edges is at most $(2\eta)^{h-1}$. Sum over fewer than $n^2$ edges and at most $2^n$ sets, using $2(2\eta)^{1/8}<1$.

Consequently for each $t>0$ the chance some circuit longer than $B$ is still unhit is bounded, for $n$ sufficiently large relative to $B$, by
$$
 \sum_{\ell>B} (2/\ell)e^{-t\sqrt{2\ell}}+
 n^2 e^{-t\eta n}+n^2 e^{-\Omega(n)}e^{-3t}.
$$
Taking $n$ and then $B$ to infinity proves the stated limit for $T$. The bound with $B=2$ also gives a uniform exponential tail for $t\ge1$ and hence convergence of every positive moment. Finally $\mathbb E (T-R/(n-1))^2=\mathbb E T/(n-1)$, and by conditional Jensen all moments of $R/(n-1)$ of order at least one are bounded by the corresponding moments of $T$. This transfers both distribution and moment convergence to $R/n$.


## 4. The torus

For $d=1$ a single fresh circuit suffices. Suppose $d\ge2$. By (1), the overhead is bounded above by the vertex cover time of simple random walk. Every unit square in the first two coordinate directions has probability $(2d-1)^{-4}$ of being a circuit, and the events for vertex-disjoint squares are independent of each other and of the simple walk.

### Green function estimates

Here are the elementary hitting estimates used below. For the lazy walk with holding probability one half and transition matrix $P$, put
$$
 G_L(x,y)=\sum_{j\ge0}(P^j(x,y)-1/N).
$$
Fourier diagonalization gives eigenvalues $\lambda_k=1/2+(1/(2d))\sum_i\cos(2\pi k_i/L)$ with $k$ in a centered box of residue representatives. They lie in $[0,1]$ and $1-\lambda_k\ge c_d |k|^2/L^2$. Hence each summand in absolute value is bounded by
$$
 N^{-1}\sum_{k\ne0} e^{-c_d j |k|^2/L^2}\le C_d j^{-d/2}\qquad(j\ge1).
$$
For $j\le L^2$ compare the Gaussian sums with one-dimensional integrals. For $j>L^2$ extract a factor $e^{-c_d j/(2L^2)}$ and bound the remaining sum by a constant before dividing by $N$. In particular $\sup|G_L|$ is $O(\log L)$ for $d=2$ and bounded for $d\ge3$.

The simple walk's mean hitting time from $x$ to $y$ equals
$$
 h(x,y)=\tfrac12 N(G_L(y,y)-G_L(x,y)).
$$
Indeed the expression without the half solves the lazy hitting equations by telescoping, and laziness doubles the mean. A maximum mean point hitting time $M$ gives expected vertex cover time $O(M\log N)$ and second moment $O((M\log N)^2)$ by Markov's inequality in successive blocks of $\lceil2M\rceil$ steps and a union bound over targets. This proves the needed upper bounds and uniform integrability at the stated scales.

### Dimension two

We use [Dembo, Peres, Rosen and Zeitouni, Theorems 1.1, 1.2 and §4](https://arxiv.org/pdf/math/0107191#page=13). Their vertex cover theorem gives the upper constant. For the lower bound we need a whole missed region. We give the deduction from the strong approximation used there.

Fix $0<a<4/\pi$. Take $0<\gamma<1$ so small that $a/2<2(1-\gamma)^2/\pi$. Through step $\lfloor aL^2\log^2 L\rfloor$, couple the lifted simple walk divided by $L$ with standard Brownian motion at times $j/(2L^2)$ with maximal discrepancy at most $L^{\gamma-1}$ with probability tending to one. This is precisely the strong approximation in their §4, with Brownian scaling accounting for step covariance $I/2$. Projection modulo one cannot increase the torus distance. Their Brownian covering theorem says that with probability tending to one some open disk of radius $2L^{\gamma-1}$ on the unit torus is still missed by the Brownian path up to $(a/2)\log^2 L$. Indeed the cover time for radius $\epsilon$ divided by $\log^2(1/\epsilon)$ tends to $2/\pi$.

Thus the simple walk leaves a disk of lattice radius $L^\gamma$ unvisited with probability tending to one. Select a missed disk using the walk alone, shrinking the radius by a factor two and using a lattice center to make the selection finite. It contains order $L^{2\gamma}$ disjoint candidate squares. The independent pairings make the conditional probability of no circuit among them tend to zero. By (1) this proves the matching lower bound in probability. Uniform integrability gives convergence of the means. The deterministic $2N$ fresh steps are lower order.

### Dimensions at least three

For large $L$ there are constants $b>0$ and $D<\infty$ depending only on $d$ with $G_L(x,y)\ge 2b$ at graph distance at most two, and $|G_L(x,y)|\le b$ at distance greater than $D$. Indeed the summable uniform tail estimate permits truncating the Green series at fixed large $D$. A walk can reach a vertex at distance at most two in two lazy steps with probability bounded below, while beyond $D$ all terms through $D$ are just $-1/N$. This proves the claim by taking $L$ sufficiently large.

Choose order $N$ unit squares at pairwise distances greater than $D$, by greedy packing. With high probability at least a fixed positive fraction are circuits by independence. Condition on these pairings. For two different such squares, $x$ on one and $y$ a fixed corner of the other $Q$, the strong Markov property gives
$$
 \mathbb E_x T_Q\ge h(x,y)-\max_{z\in Q} h(z,y)\ge bN/2.
$$
For clarity, order the $k$ marked squares uniformly at random independently of the walk. Let $U_j$ be the time by which the first $j$ in that order have all been visited. For $j\ge2$ the $j$th is unvisited at $U_{j-1}$ with probability $1/j$, by symmetry of which square has the latest first visit among these $j$. On this event the walk is on one of the other squares at $U_{j-1}$. Thus $\mathbb E(U_j-U_{j-1})\ge bN/(2j)$ by the strong Markov property. Summing yields the desired lower bound by (1). This is the permutation argument for the Matthews lower bound applied to disjoint targets.

## Checks and scope

[Check.py](Check.py) compares exact expected overhead by direct recursion against the circuit formula on small even-degree graphs. It checks the parity clock up to the disappearance of odd degrees on small cliques. These finite identities are diagnostics for the proof. No claim is made about the exact leading constant on even-order cliques, or about general graphs with odd degrees.


[Return probabilities on infinite graphs](Return.md) applies the local pairing method to question 12.
