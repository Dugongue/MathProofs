# The geometry of choice with missing information

A finite problem has a nonempty finite state set $X$, binary observations indexed by $J$, a finite set of actions, and tests indexed by $I$. Every test has a truth value for each pair of a state and an action. Assume each state admits an action passing all tests. For required tests $R\subseteq I$ and visible bits $S\subseteq J$, partition the states by the observed word.

* In each nonempty fiber offer a list of actions. Every state in it must have at least one action on the list passing all of $R$ at that state. Write $m(R,S)$ for the least possible worst list length.
* In each fiber choose a probability distribution on actions. Maximize the minimum success probability across states and call its reciprocal $h(R,S)$.

The observer may use a different list or distribution for each observed word. The successful member of a list can depend on the hidden state. In particular $m=1$ asks for one rule based on the visible bits alone.

## Theorem 3. Exact joint realization

The possible pairs of arrays on finite $I,J$ are exactly those satisfying the following laws.

1. $m$ is positive integral, $h$ is rational, $1\le h\le m$, and $h=1$ exactly where $m=1$.
2. Both arrays $c$ equal one for empty $R$, increase weakly with $R$ and decrease weakly with $S$.
3. For each $j\notin S$,

$$
c(R,S)\le 2c(R,S\cup\{j\}).
$$

One problem realizes both arrays everywhere. Under the uniform law on states the observation bits can be independent fair bits, even jointly for all of $J$. Moreover if $m_t$ denotes the list cost for $t$ independent copies, with all $t$ observations supplied and success required in all copies, then

$$
\lim_{t\to\infty}m_t(R,S)^{1/t}=h(R,S).
$$

### Necessity

A uniform draw from a covering list succeeds with probability at least the reciprocal of its length. A distribution succeeding surely has a common successful action in its support, by finiteness. The optimum is rational by finite linear programming. Monotonicity is immediate. When one bit is hidden, concatenate the two lists or mix the two distributions equally. This proves the factor of two.

### A construction taking maxima

Take disjoint unions of state spaces with the same sensor and test labels. A global action is a tuple of component actions and only the component belonging to the actual state is used. Both costs are the pointwise maximum of the component costs. Restriction gives the lower bounds. For the upper bounds pad the lists for the same observed word to a common length and take tuples in matching positions, or take the product of the distributions. Empty component fibers impose no condition. Include a trivial component with every binary word once and every test passed.

### Prescribing the randomized costs

For each pair $(M,P)$ with $h(M,P)=a/b>1$ for positive integers $a,b$, fix the bits in $P$ to a given word and take all binary words on the rest, each repeated $a$ times as distinct states. Write $D=2^{|J\setminus P|}$. Allow two kinds of actions.

* For a chosen $i\in M$, pass every test except $i$ everywhere.
* For any subset of at most $Db$ states, pass every test on that subset and none off it.

If $M\not\subseteq R$, one action suffices. Otherwise a nonempty fiber has $Da/2^{|S\setminus P|}$ states. Partitioning it into groups of size at most $Db$ gives list cost $\lceil u\rceil$, where

$$
u=\max\{1,(a/b)2^{-|S\setminus P|}\}.
$$

No shorter list can cover it. A uniform subset of maximum permitted size within that fiber gives reciprocal success cost $u$, optimal by averaging over the fiber. The laws give $h(M,P)\le 2^{|S\setminus P|} h(M,P\cup S)\le 2^{|S\setminus P|}h(R,S)$ when $M\subseteq R$. Thus these costs never exceed the targets, and the randomized cost is exact at $(M,P)$.

### Raising the list costs independently

For each $(M,P)$ with $k=m(M,P)>1$, start with the previous construction using $a=k,b=1$. Its list cost is at most $m(R,S)$ everywhere by the same inequalities applied to $m$. To reduce its randomized cost, choose an integer $N\ge k$ so large that

$$
\frac{N}{N-k+1}\le \min\{h(R,S):h(R,S)>1\}.
$$

The minimum exists whenever a block of this type is needed. Replace each old state by copies indexed by all $(k-1)$-subsets $B$ of $[N]$, preserving all bits. Old actions ignore $B$. Add $N$ actions indexed by $j\in[N]$, passing all tests if $j\notin B$ and none otherwise.

At $(M,P)$ any list of fewer than $k$ actions fails. Choose one $B$ containing every new index on the list. On that copy of the original block fewer than $k$ old actions cannot cover its $Dk$ states. Conversely the old lists still work everywhere. Uniform choice among new actions meets every randomized target above one, and where the target is one the old list already has length one.

Include each type of block for every assignment to its fixed bits in $P$. This makes each full binary word occur equally often. Taking maxima as above proves simultaneous attainment.

### Repetition

Fix $R,S$ and write $h=h(R,S)$. Product distributions guarantee success at least $h^{-t}$ on every product fiber. Conversely, by finite minimax there is a distribution on the states of a worst fiber under which every action succeeds with probability at most $1/h$. Under its $t$-fold product every action tuple succeeds with probability at most $h^{-t}$. Thus any covering list there has length at least $h^t$.

For each product fiber draw $\lfloor t\log |X|\cdot h^t\rfloor+1$ action tuples independently from the guaranteeing product distribution. The expected number of uncovered states is at most $|X|^t$ times the exponential of minus the list length divided by $h^t$, strictly less than one. A covering list exists. Taking roots proves the limit.

## Every diagram as a certainty condition

Use the order complexes $K_p$ of [Theorem 1](README.md). Take their common vertex ground set as tests and let the sensors be indexed by the poset $P$. At visible set $S$ allow the union of the face families $K_p$ for which $\downarrow p\subseteq S$, always including the empty face. Set both target costs to one for allowed sets and two elsewhere. These tables satisfy the three laws. At $S=\downarrow q$ the allowed family is exactly $K_q$, with the original inclusions. Thus a single finite experiment exhibits the whole diagram up to the natural equivalence proved there.

In fact this last conclusion has a sharp state bound. For any increasing family of downsets $K_S$ containing the empty face, use just the zero word and the unit words $e_j$ on $J$. For each pair $(R,S)$ with $R\in K_S$ supply an action passing exactly $R$ at zero and at every $e_j$ with $j\notin S$, and nothing elsewhere. For each $R\in K_J$ add an action passing exactly $R$ on every nonzero state and nothing at zero. The zero observation fiber for visible bits $T$ contains zero and precisely the $e_j$ with $j\notin T$. A nonempty test set can pass uniformly there exactly when it belongs to $K_T$. Other fibers are singletons and the added actions suffice there. If $I\in K_J$, this already gives pointwise solvability for all tests. Otherwise duplicate the zero state once, with the same word and behavior. Add two actions, each passing every test on one of the two zero states and failing all tests elsewhere, and one action passing every test just on the nonzero states. No new action covers both zero states for a nonempty test set. Now every individual state admits a solution, using $|J|+2$ states in all. These bounds concern certainty alone, without the uniformity requirement on the bits.

The bound $|J|+1$ is necessary in the worst case even with pointwise solvability. Require one test that admits a certain response only with every bit visible. For each $j$ some pair of state words must differ exactly in bit $j$, since otherwise deleting that bit leaves the full partition unchanged. Their differences span $\mathbb F_2^J$, so the affine span of the state words has dimension $|J|$, requiring at least $|J|+1$ states.

For the general bound add a second test that has no certain response even with every bit visible. Pointwise solvability now forces two different states with identical words. Together with the first test this requires at least $|J|+2$ states, as claimed.

## A sharp cost for nearly certain answers

Consider a single fiber of $n$ states with minimum list size $k\ge 2$ and optimal worst failure probability $\delta$. Define $b_0=1$ and $b_{i+1}=\lceil b_i/\delta\rceil$. Then $n\ge b_{k-1}$. Every list of length $k-1$ misses at least one state. If every list of length $s+1$ misses at least $b_i$ states, append an optimal independent random action to a list of length $s$ missing $u$ states. The expected number still missed is at most $\delta u$ and at least $b_i$. Induction down to the empty list gives the bound.

For every prime power $q$ put $N_j=(q^j-1)/(q-1)$. Take as states the hyperplanes of $\mathbb F_q^k$ and as actions the one-dimensional subspaces. An action passes when it lies outside the hyperplane. A covering list must span, so exactly $k$ actions are necessary and sufficient. Each side has $N_k$ objects and each object is incident with $N_{k-1}$ on the other side, by counting nonzero vectors or linear forms up to scalar. Uniform play and averaging over states give $\delta=N_{k-1}/N_k$. Now $1/\delta=q+1/N_{k-1}$, so $\lceil N_j/\delta\rceil=N_{j+1}$ for $1\le j\le k-1$. The bound is attained.

At these parameters equality forces a symmetric design among the optimal actions. Write $n=N_k$, $u=N_{k-1}$ and $v=N_{k-2}$. The induction gives at least $u$ failures per action and at least $v$ common failures per pair (for $k=2$ the latter is trivial). An optimal lottery therefore has exactly $u$ failures for every supported action and failure probability $u/n$ at every state, by averaging. Its vector of probabilities of failure lies in the convex hull of the supported incidence vectors in the hyperplane of coordinate sum $u$. By Carathéodory it can be obtained using at most $n$ actions.

For a supported action of probability $p$ in this reduced lottery, intersect its failures with those of a random draw. The expected intersection size satisfies

$$
u^2/n\ \ge\ p u+(1-p)v .
$$

Since $u(u-1)=v(n-1)$, we get $p\le 1/n$. Thus exactly $n$ actions occur, uniformly, and distinct failure sets intersect in exactly $v$ states. Their square incidence matrix $D$ has all row and column sums $u$, and $DD^\top=(u-v)I+v\mathbf 1\mathbf 1^\top$. This matrix is invertible and commutes with $D$, so $D^\top D$ has the same formula. Thus every pair of states lies in exactly $v$ of these failure sets. For $k=3$ this gives the incidence axioms of a projective plane of order $q$. Additional unused actions are allowed.

For related rigidity results for intersecting hypergraphs see [Frankl and Füredi, *Finite projective spaces and intersecting hypergraphs*](https://www.renyi.hu/~furedi/PUBS3/furedi_056_frankl_1986_finiteProjectiveSpaces_and.pdf).
