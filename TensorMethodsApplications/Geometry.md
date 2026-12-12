# Row degrees alone recover the exponent

Take a nonzero weighted $N$ by $N$ matrix $W$ of rank $r$ over a fixed field. As [in the finite support comparison](../TensorMethodsRefinements/Geometry.md), count the minimum number $C(W)$ of terms $AXB$ or $AX^\top B$ representing $X\mapsto\operatorname{Diag}(W\operatorname{diag}X)$ for all $X$. Write $P(p,q)=C(J_{p,q})$ for the rectangular all-ones matrix. Rectangular weights map $q$ by $q$ inputs to $p$ by $p$ outputs. Selecting, padding, permuting or scaling diagonal coordinates on either side is free when implemented by weighted partial permutations. Such operations preserve each allowed term type.

## A histogram instead of a cover search

Sort the row support sizes as $d_1\ge\cdots\ge d_N$. Skip zero degrees. Define

$$D=\max_{p:d_p>0}P(p,d_p),\qquad L=1+\lfloor\log_2 N\rfloor.$$

**Finite theorem.** Over every field,

$$\boxed{D/r\ \le C(W)\le LrD.}$$

**Lower bound.** Keep the first $p$ rows. Repeatedly take and remove a basis of the remaining row vectors, until no rows remain. Every basis has at most $r$ rows, and all $p$ rows are nonzero, so there are at least $\lceil p/r\rceil$ groups. Pick a row $v$ from the final group. Every earlier group spans $v$.

Form $p$ copies of $v$ using up to $r$ copies from each successive basis. The coefficient matrix sending the selected rows to these copies is a sum of $r$ weighted partial permutations. Within each group, number its output copies and its basis rows starting from zero. Put the coefficient from basis row $b$ to copy $a$ into layer $(a-b)\bmod r$. Each layer uses a given input or output at most once because groups have disjoint inputs and outputs. This costs at most $rC(W)$. Retain any $d_p$ nonzero columns of $v$ and scale them by their reciprocals. The resulting matrix is $J_{p,d_p}$.

**Upper bound.** For $p=1,2,4,\ldots$ up to $N$, group row positions $p$ through $\min(2p-1,N)$. Choose a basis **from the actual rows** of the group. Each basis row has support at most $d_p$. Expanding the group in this basis gives at most $r$ outer products, each supported on a rectangle with at most $p$ rows and $d_p$ columns. Each costs at most $P(p,d_p)$ by scaling and padding an all-ones instance. Sum over the $L$ groups.

The argument is symmetric under exchanging input and output (take the adjoint for the entrywise bilinear pairing, without conjugation). One may therefore take the larger of the row and column bounds below and the smaller above.

### Consequence for fast estimation

For $N\ge2$ define the numerical statistic

$$E(W)=\max_{p:d_p>0}\sqrt{(\log_N p)^2+(\log_N d_p)^2}.$$

The [Euclidean tensor geometry preprint, Corollary 6.2](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf) gives $\log_N P(p,q)=\sqrt{(\log_N p)^2+(\log_N q)^2}+o(1)$ uniformly for dimensions up to $N$, by the monotone sandwich and boundary argument of the linked support comparison. Hence for **every** family of rank $N^{o(1)}$,

$$\log_N C(W)=E(W)+o(1).$$

Only this asymptotic consequence uses the crossing theorem. Computing the degree histogram and the integer candidate pairs takes $O(N+\operatorname{nnz}(W))$ operations from a list of distinct nonzero positions. Scan degrees in descending order and take the cumulative count as $p$ at each occupied degree. The formula does not require knowing the weights once the low-rank hypothesis is supplied. It does not estimate the unspecified asymptotic error at a given finite size. The histogram need not recover the entire cover profile. A permutation matrix has $d_p=1$ for all $p$ and the same histogram as a single filled column, yet its support survives deletion of almost half the rows and half the columns simultaneously.

## A convex alternative with a rank-independent dimension guarantee

For the earlier two-sided profile, a pair $(p,q)$ is admissible if no cover of the support uses fewer than $p$ rows and fewer than $q$ columns simultaneously. Let $\mathcal B$ contain the integer pairs $1\le p,q\le N$ for which there is a probability distribution on nonzero positions with every row mass at most $1/p$ and every column mass at most $1/q$. The feasible set is convex in the reciprocal coordinates.

**Rounding theorem.**

$$\text{admissible }(p,q)\quad\Longrightarrow\quad(p,q)\in\mathcal B
\quad\Longrightarrow\quad(\lceil p/2\rceil,\lceil q/2\rceil)\text{ admissible}.$$

Build a network with source-to-row capacities $q$, column-to-sink capacities $p$, and row-to-column capacities $pq+1$ on the support. A flow of value $pq$ gives exactly the desired distribution on dividing by $pq$. A cut below $pq$ cannot cross a support edge. Rows outside its source side and columns inside form a cover with counts $a,b$ satisfying $a/p+b/q<1$, contradicting admissibility. The first implication follows from [max-flow min-cut](https://ocw.mit.edu/courses/18-200-principles-of-discrete-applied-mathematics-spring-2024/mit18_200_s24_lec11-12.pdf). Conversely any cover has $a/p+b/q\ge1$ by the mass bounds. If $a<\lceil p/2\rceil$ and $b<\lceil q/2\rceil$, both ratios would be strictly below one half.

The simultaneous factor two is sharp. For even $N$, put ones in the first $N/2$ rows and first $N/2$ columns, taking the union. The matrix has rank at most two. A matching exchanging the halves supplies $(N,N)\in\mathcal B$, while the two indicated halves cover the graph. No pair with both coordinates above $N/2$ is admissible.

The downward-closed frontier needs at most $2N$ max-flow tests by scanning $p$ upwards and $q$ downwards. For $M$ the maximum $P$ over admissible pairs and $K$ its maximum over $\mathcal B$, one has $M\le K\le4M$ by splitting both axes into halves and summing the costs of four rectangles. These comparisons hold for arbitrary ranks. The flow computes the frontier, not the unknown finite values of $P$.

**Context.** [Separate-budget bipartite vertex covers](https://pmc.ncbi.nlm.nih.gov/articles/PMC7254907/) and flow duality are established tools. The specific transfer investigated here is their comparison with weighted crossing costs, followed by the simpler one-sided histogram argument. A targeted search on weighted crossing tensors, support ranks and vertex covers did not establish priority.
