# The full directed path polytope projects onto the cycle cover polytope

We answer the cycle cover alternative of [Jukna’s question in Grochow, Open Question 5.3](https://arxiv.org/pdf/1510.08417#page=10) affirmatively. Use the complete directed graph, and let $P_m$ be the convex hull of incidence vectors of **all simple directed paths** between fixed distinct vertices $s,t$ on $m$ vertices. As in [Grochow, §2](https://arxiv.org/pdf/1510.08417#page=5), the cycle cover polytope $C_n$ includes loops, so its vertices are the $n\times n$ permutation matrices. Extension means surjectivity of an affine map on the entire source polytope.

**Theorem.** For every $n\ge1$ the polytope $P_{2n+1}$ is an extension of $C_n$. The map can be taken with half-integral coefficients. Every permutation matrix already has a Hamiltonian path as a preimage, while the images of shorter paths also belong to $C_n$.

## A cycle on symbols

Take a set $V$ of $2n$ distinct symbols. Each symbol $u$ has a row label $a(u)$ and a column label $b(u)$. Use the pairs

$$
(i,i),\qquad(i,i+1)\qquad(1\le i\le n),
$$

where $n+1$ is read as $1$. For $n=1$ the two symbols are still distinct. Each row label and each column label occurs twice. The bipartite graph of the pairs, with row and column labels on separate sides, is connected.

Choose one symbol $z$ and split it into $s,t$. The source graph has vertex set $(V\setminus\{z\})\cup\{s,t\}$. Identify $s,t$ back to $z$ to turn a path into a cycle, and give every omitted symbol a loop. This produces a permutation matrix $Y$ on $V$, affinely in the input path vector $x$. Explicitly, writing $W=V\setminus\{z\}$, take

$$
\begin{aligned}
Y_{uv}&=x_{uv} &&(u,v\in W,\ u\ne v),\\
Y_{zv}&=x_{sv},\qquad Y_{vz}=x_{vt} &&(v\in W),\\
Y_{zz}&=x_{st},\\
Y_{uu}&=1-x_{ut}-\sum_{v\in W\setminus\{u\}} x_{uv} &&(u\in W).
\end{aligned}
$$

In particular the direct path gives the identity on $V$.

Now send $Y$ to

$$
F(x)_{ij}=\frac12\sum_{\substack{u,v\in V\\a(u)=i,\ b(v)=j}}Y_{uv}.
$$

Each path gives a nonnegative matrix whose row and column sums are all one. More explicitly, $2F(x)$ records a bipartite multigraph of degree two on the row and column labels. Its components are even cycles, allowing doubled edges. Alternation on each cycle decomposes $2F(x)$ into two permutation matrices, so $F(x)\in C_n$. Affineness gives $F(P_{2n+1})\subseteq C_n$.

## Lifting any cycle cover

Let $\pi$ be any permutation of $[n]$, with arbitrary cycle structure. Make a directed multigraph on the column labels with one arc for each symbol $u$, going from

$$
b(u)\ \longrightarrow\ \pi(a(u)).
$$

Each indegree and outdegree is two. The underlying graph is connected, since it is obtained from the connected bipartite graph of pairs by identifying row $i$ with column $\pi(i)$. Hence it admits an Euler circuit. Indeed, following unused arcs until stuck closes a circuit by balance, and connectivity permits splicing in further such circuits until no arc remains.

Read the symbols along this circuit, rotating to start at $z$. Consecutive symbols $u,v$, including the final wraparound, satisfy $b(v)=\pi(a(u))$. Splitting $z$ back into $s,t$ gives a simple Hamiltonian path of the source graph. Its two transitions out of symbols bearing any given row label $i$ both contribute to column $\pi(i)$. Its image is exactly the permutation matrix of $\pi$. Thus all vertices of $C_n$ occur and convexity proves surjectivity.

## Size and scope

The linear order of growth is necessary. On $m$ vertices the number of simple directed paths is

$$
\sum_{k=0}^{m-2}\frac{(m-2)!}{(m-2-k)!}<3(m-2)!.
$$

Every vertex of an affine image must be the image of some vertex of the source. For $n\ge3$, $m\le n+1$ therefore gives fewer than $n!$ possible images, forcing $m\ge n+2$.

The use of all cycle covers is essential to the stated image. An Euler circuit of symbols can encode a permutation with several cycles. The traveling salesman alternative in Question 5.3 remains separate.
