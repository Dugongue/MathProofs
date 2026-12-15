# Real measurements and competing certificates for a full matrix

One of two matrices has a high entry in every row. In the other matrix at least half the rows have only low entries. The verifier hears two competing certificates and can take arbitrary dense, adaptive real linear measurements of both matrices. With constant measurement precision and $N$ rows and columns, even a randomized verifier using at most $N^{1/3}$ readings needs certificates of length $\Omega(\sqrt{N\log N})$. In particular this holds for single readings that mix **all** entries with arbitrary signed coefficients of total absolute value at most one.

The question is motivated by the symmetric decision trees in Lance Fortnow, *A Relativized World Where ZPP^NP Is Not Contained in S2P* (December 2026), and the compact observation model of *The real complexity of adaptive observation*. We extend the covering and recovery argument to real observations. There need be no single coordinate probe to record. We use the distribution of an experiment on a partially erased input to give weights to possible locations, then count reconstructions with those weights.

## 1. Model and bound

Fix $M$ rows, $N$ columns and $1\le m\le M$. In a pair of real matrices, every entry is low in $[0,1/4]$ or high in $[3/4,1]$. One matrix has a high entry in every row. The other has at least $m$ entirely low rows. The answer is the index $0$ or $1$ of the matrix with a high entry in every row. These are disjoint compact unions of full-dimensional rational boxes.

There are at most $2^q$ certificates on each side, for an integer $q\ge 1$. The verifier for each pair $(y,z)$ is a randomized adaptive policy giving a bit, with acceptance meaning bit one. All probabilistic operations are measurable. For some fixed $0<\gamma\le 1/2$ we require

* on each input with answer one, some $y$ gives acceptance probability at least $1/2+\gamma$ against **every** $z$,
* on each input with answer zero, some $z$ gives acceptance probability at most $1/2-\gamma$ against **every** $y$.

A scalar observation evaluates a function $f$ of all entries and adds fresh independent uniform noise in $[-\epsilon,\epsilon]$, with $\epsilon>0$. Functions may depend on the entire past. A stronger requirement of success for every bounded noise process implies this one. The verifier can compute with the reported real values exactly. It need only be defined on the whole range of possible transcripts, extended arbitrarily with the same resource bounds off the promise.

At each step take nonnegative weights $a_i$ indexed by the entries of both matrices such that

$$
 |f(X)-f(X')|\le \sum_i a_i |X_i-X'_i|
$$

on the entire ambient cube. Use measurable weights and assume the sum of all weights over all steps is at most $B>0$ on every run, with a finite step bound. For $k$ normalized linear readings we may take $B=k$. The nonlinear model includes mixtures of coordinate functions with bounded slopes. The weight condition is important. A maximum of $N$ bits is Lipschitz in the sup norm but can detect a high entry anywhere in that row in one step, and requires total weight at least $N$.

**Theorem 1.** Every such protocol satisfies

$$
 q(q+1)+1 \ \ge\ (M-m+1)
 \log_2\left(\frac{2\epsilon\gamma N}{(q+1)B}\right). \tag{1}
$$

Indeed the bound holds under the weaker assumption that the expected total weight is at most $B$ on each promised input for each certificate pair. For the opening example set $M=N$, $m=\lceil N/2\rceil$ and fix positive constants $\epsilon,\gamma$. If $q\le N^{7/12}$ the logarithm is at least $(\log_2 N)/12-O(1)$, and larger $q$ already suffices for the lower bound.

For comparison there is a simple public challenge on each side. Pick a uniform row of the claimed full matrix and let its advocate name a column. One coordinate reading with $\epsilon<1/4$ detects its type by comparison to $1/2$. The correct side can always pass. The other side passes with probability at most $1-m/M$. Here the advocate sees the random challenge before responding, whereas the two certificates in (1) precede the verifier's randomness.

## 2. Charging an erased input

Write $p_{yz}(X)$ for the acceptance probability, including on auxiliary inputs outside the promise. Define

$$
 W_i(X;y,z)=\mathbb E_X\sum_t a_{t,i}.
$$

Then for an input $X$ in the promise and any other point $U$ in the cube,

$$
 |p_{yz}(X)-p_{yz}(U)|
 \le \frac1{2\epsilon}\sum_i W_i(X;y,z)|X_i-U_i|. \tag{2}
$$

To see this, fix shared random coins for all internal choices and pad stopped paths by zero functions of zero weight. Compare experiments using the first $t$ replies from $X$ and the rest from $U$, for consecutive $t$. Conditional on the first $t-1$ replies from $X$, the two next uniform intervals have total variation distance at most the shift of their centers divided by $2\epsilon$. The common continuation using $U$ changes the probability of any event by at most that amount, by integrating its conditional probability against the two laws. Sum these bounds and average the coins. The prefix always uses $X$, so the weights in (2) refer only to that input. This direction will let us perform a count without knowing the hidden entries.

The proof also works for any observation kernels whose conditional total variation distance is at most the weighted sum of coordinate changes divided by $2\epsilon$. With independent centered Gaussian noise of standard deviation $\sigma$, for example, one can substitute $\sqrt{2\pi}\sigma$ for $2\epsilon$ by integrating the derivative of the translated Gaussian density and taking half its $L^1$ norm.

## 3. Covering the opposing certificates

A base $U$ has exactly one unit in each row of each matrix, with the rest zero. Write $u^b(r)$ for the location in row $r$ of matrix $b$. For $|S|\ge m$, let $X(S)$ erase the units on rows $S$ of matrix zero. This input has answer one. Let $Y(S)$ be any fixed choice of its winning certificate, depending only on the resulting input. For $|T|\ge m$, let $X'(T)$ erase the units on rows $T$ of matrix one, and let $Z(T)$ be the corresponding winning certificate for zero, again chosen from the input alone.

For a given base call the pair $(Y(S),z)$ close on $S$ if

$$
 |p_{Y(S),z}(X(S))-p_{Y(S),z}(U)|<\gamma.
$$

Define closeness on $T$ for $(y,Z(T))$ by the analogous inequality with $X'(T)$. No pair can be close in both ways with these winning certificates, since this would require $p_{yz}(U)$ both above and below $1/2$.

Let $l=q+1$. For each base at least one of the following statements holds.

1. There is an ordered list of $l$ opposing certificates $z_i$ such that for every eligible $S$ some $(Y(S),z_i)$ fails to be close on $S$.
2. The same holds with the two sides exchanged.

Indeed, if the first statement fails, for each $y$ let $C_y$ consist of the $z$ for which some $S$ yields $y=Y(S)$ and closeness. Every ordered $l$-tuple of $z$'s lies in some $C_y^l$. On any nonempty remaining set $Q$ of columns,

$$
 \sum_y |C_y\cap Q|^l\ge |Q|^l.
$$

Thus one set covers at least a fraction $2^{-q/l}>1/2$. Greedily remove such sets until all columns are covered, using at most $l$ rows. If the second statement also fails, these rows, padded by repetition, are all close on a common $T$ against $Z(T)$. A row covering $Z(T)$ is then close in both ways, a contradiction.

## 4. Weighted reconstruction

Fix a list in statement 1 and the whole of $u^1$. We bound how many functions $u^0$ can make statement 1 true for this list.

Run the following randomized reconstruction. Begin with no rows of $u^0$ known. At each of $h=M-m+1$ steps take $S$ to be all the unknown rows. The erased input $X(S)$ can be constructed from what has been recovered, so its certificate $y=Y(S)$ and all the weights

$$
 L_{r,c}=\sum_{j=1}^l W_{(0,r,c)}(X(S);y,z_j)
 \qquad (r\in S,\ 1\le c\le N)
$$

are determined. The sum is at most $lB$. Guess a pair $(r,c)$ with probability $L_{r,c}/(lB)$, declaring failure on unused probability. Set $u^0(r)=c$ and continue. Finally fill the remaining $m-1$ rows independently and uniformly. No effective evaluation of these real probabilities is required for the counting argument.

Fix any target satisfying statement 1. Conditional on all guesses being correct so far, some listed certificate has acceptance discrepancy at least $\gamma$. By (2),

$$
 \sum_{r\in S}L_{r,u^0(r)}\ge 2\epsilon\gamma.
$$

So the probability of recovering this **particular** target is at least

$$
 (2\epsilon\gamma/(lB))^h\,N^{-(m-1)} .
$$

If the single-step bound exceeds one there are no such targets. Otherwise, summing over distinct complete targets gives a fraction at most $(lB/(2\epsilon\gamma N))^h$ among all $N^M$ functions. The count works regardless of the order of successful guesses. The second statement has the same bound on exchanging the matrices. The two sides and at most $2^{ql}$ lists per side cover every base. This proves (1).

## 5. Real proofs and compact implementations

Suppose now each certificate lies in $[-1,1]^d$. A certificate must remain winning at margin $\gamma$ if its coordinates change by up to $\eta$ in sup norm within the cube, against every opposing certificate. The verifier may still use the perturbed real coordinates exactly. Divide each axis into $\lceil 1/\eta\rceil$ equal intervals for $0<\eta\le1$ and retain their midpoints. Rounding a winning certificate and restricting the opponent to this same grid gives a finite protocol. Thus (1) applies with

$$
 q=\max\{1,\lceil d\log_2\lceil1/\eta\rceil\rceil\}.
$$

In the square example with constant measurement precision, a fixed number of certificate coordinates therefore requires exponentially small tolerance in $\sqrt{N\log N}$. Alternatively, if the acceptance probabilities are uniformly $L$-Lipschitz in each side's own certificate with $L>0$, ordinary pointwise winning at margin $\gamma$ suffices. Use $\eta=\min(1,\gamma/(2L))$ and margin $\gamma/2$ in the bound.

A different issue is whether exact observations can tolerate positive error at all. For finite certificate sets there is a topological characterization.

**Theorem 2.** Let the two label classes be disjoint compact metric spaces in a common metric space. Let a prescribed menu of scalar continuous observations be available. Fix finite certificate sets and depth $k$. The following conditions are equivalent for deterministic verifiers.

* There is a successful protocol with exact replies and **closed** subsets $A_y$ of label one and $B_z$ of label zero covering their respective classes, on which the indicated certificates win against all opponents.
* There is a successful protocol of the same depth and certificate sizes against all additive reply errors of some uniform positive radius. On each input the winning certificate is fixed before the errors are chosen.

In the second condition the observation trees may be taken finite with rational thresholds. If the observations have a uniformly dense subfamily on the union of the classes, that subfamily suffices. This includes rational settings for linear sensors depending continuously on a parameter in a cube.

**Proof.** For a given pair $(y,z)$ in the first condition, its tree must separate the compact sets $A_y,B_z$. We recall the compactness argument. On their union the two labels are relatively open. Inductively, any compact cell handled by an exact tree can be handled on a relatively open neighborhood by a finite robust tree with the same depth bound. A constant leaf works on its answer class. At an internal node with observation $f$ and cell $K$, each fiber over $t\in f(K)$ has a successful continuation. Induction gives a neighborhood $O_t$ of this fiber and a robust continuation there. The compact set $f(K\setminus O_t)$ misses $t$, so choose a bounded open rational interval about $t$ whose slightly enlarged closure still misses it. Finitely many original intervals cover $f(K)$. On a neighborhood of $K$ the observation lies a uniformly positive distance inside this union. Shrink that neighborhood by deleting, for each selected interval, points outside the corresponding $O_t$ whose observations lie in its enlarged closure. The deleted sets are closed and miss $K$. With a sufficiently small uniform error, selecting the first interval containing the reported value now leads to a valid continuation. Take the minimum of the finite error allowances. Empty cells are trivial. Uniformly close replacement observations consume at most half this margin. Finally take the minimum across the finitely many certificate pairs.

Conversely let the allowed radius be $\epsilon>0$. For each $y$ let $A_y$ be the closure within label one of the inputs where it wins against every $z$ and every error sequence. For any point of that closure and any opposing $z$, follow the exact path there. The finitely many observations used on that path are continuous. Some winning input for $y$ is close enough that all those path readings differ from its own by less than $\epsilon$. Admissible errors can reproduce the exact path on this winning input. Hence the exact output on the closure point must be one. Repeat on label zero. This proves both directions.

For deterministic normalized linear protocols on the matrix boxes, combining these results bounds the achievable error radius itself. With $k$ readings and $q$ bits per side, every uniform adversarial radius satisfies

$$
 \epsilon\le \frac{(q+1)k}{N}\,2^{(q(q+1)+1)/(M-m+1)} .
$$

Indeed take $\gamma=1/2$ in (1). Closed winning covers ensure the existence of some positive radius by Theorem 2, while the displayed inequality controls its size. Exact replies alone can be extremely informative. A normalized linear functional with distinct binary place values already separates all binary vertices of a cube. The argument above uses the specified uncertainty model and makes no assertion that arbitrary real certificates with unlimited precision are short bit strings.
