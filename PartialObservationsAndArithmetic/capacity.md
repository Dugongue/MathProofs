# Zero-error codes with identical tensor cut ranks

Take any finite list of noncomplete finite simple graphs $G_i$, each on at most $n$ vertices. A word $w=i_1\cdots i_k$ specifies the strong product $G_w$. Two distinct strings are nonadjacent in this product exactly when some coordinate is a pair of distinct nonadjacent vertices. A zero-error code is an independent set. Write $a_w=\alpha(G_w)$.

**Theorem.** For every nonempty word there is a binary three-way tensor $T_w$. At fixed length $k$, all these tensors have the same format, the same number of ones and identical cut prices, even across different input lists with the same bound $n$. If $N,M$ are the first and third flattening ranks, then

$$
a_w=N+M-\operatorname{rank}_{\mathbb Z}(T_w)
=N+M-\operatorname{rank}_{\mathbb C}(T_w)
=N+M-\underline{\operatorname{rank}}_{\mathbb C}(T_w).
$$

Integral rank counts sums of simple tensors with integral factors. The construction uses only graph operations and can be performed in polynomial time in the explicit padded product size. It builds a tensor **after** taking the graph product. No multiplicativity of tensor rank or identification with a power of one tensor is required.

## Common dimensions without changing the code sizes

Enlarge each input to exactly $n$ vertices by adding vertices adjacent to every other vertex. Join this graph to two cliques of size $n$ each, making every original vertex adjacent to every new clique vertex. If the enlarged input has $e$ edges, omit exactly $e$ of the $n^2$ possible edges between the cliques and retain the rest. Call the result $H_i$. Its order and size are

$$
v=3n,\qquad b=2n^2+2\binom n2+n^2=4n^2-n .
$$

The original graph embeds as an induced subgraph. In the reverse direction fix two nonadjacent original vertices. Fix all original vertices pointwise, send each clique constantly to a different one of the two vertices and send the added universal vertices to either. Every distinct nonadjacent pair maps to a distinct nonadjacent pair. Applying these maps coordinatewise is injective on every code, even in the presence of any additional unchanged factors. Thus $\alpha(H_w)=a_w$. This argument preserves code sizes in both directions, without asserting equal numbers of codes.

The product $H_w$ has no isolated vertices. Counting ordered pairs that agree or are adjacent in every coordinate gives

$$
N=v^k,\qquad M=((v+2b)^k-v^k)/2 .
$$

## The rank calculation

Here is a proof of the graph formula of [David Ganz, *Constant-factor hardness of complex tensor border rank*, Sections 2–3](https://hexagonmath.org/pdf/2612.02657v1), specialized to the ranks used here.

Orient the edges of $H_w$ arbitrarily. Use variables $x$ indexed by vertices, private variables $y_j$ indexed by edges, and one shared variable $z$. Output for edge $j=(a,b)$ the bilinear form

$$
(x_a+x_b)y_j+x_bz.
$$

Its coefficient tensor has $3M$ ones. Every vertex variable is recoverable from the coefficients of the private and shared rows in incident columns, so the first flattening has rank $N$. The private rows are independent by their disjoint supports, and the shared row belongs to no linear combination of them since $x_b$ is not proportional to $x_a+x_b$. The output slices are independent by their private variables. Hence the other ranks are $M+1,M$. All nontrivial bipartition prices are the base-two logarithms of these three ranks.

Let $S$ be a minimum vertex cover. Compute $x_sz$ for $s\in S$. Each edge then costs one further product, either the private term when $b\in S$, or $(x_a+x_b)(y_j+z)$ followed by subtraction of $x_az$ otherwise. This gives integral rank at most $M+N-a_w$ by complementing the cover.

For the lower bound write the tensor as an $(M+1)\times M$ matrix of linear forms in $x$. At the vector $u$ of all ones its top block is invertible. By constant row operations normalize the value at $u$ to an identity block over a zero row. Denote the resulting top block by $B(x)$ and last row by $f(x)$.

If complex border rank is at most $M+t$ with $0\le t<N$, there is a subspace $L$ of dimension $N-t$ on which

$$
f(x)B(y)=f(y)B(x)\qquad(x,y\in L).
$$

Indeed, first take an actual decomposition with $s\le M+t$ terms whose first forms are nonzero at $u$. Absorb their evaluations into the other factors. Then $B=P D(x) Q$ and $f=pD(x)Q$ with $D$ diagonal, $D(u)=I_s$, $PQ=I_M$, $pQ=0$. The projection $I_s-QP$ has rank $s-M$, so $x\mapsto pD(x)(I_s-QP)$ has kernel of codimension at most $t$. On this kernel $pD(x)=f(x)P$, giving the identity by commutation of diagonal matrices. For a border decomposition take a convergent sequence of sums, perturbing the first forms by arbitrarily small amounts to avoid vanishing at $u$. Over the complex numbers the Euclidean and Zariski closures of the constructible rank locus coincide. Normalization varies continuously near the limit by inversion of the top block. Orthogonal projections onto the chosen $(N-t)$-planes have a convergent subsequence with limit a projection of the same rank. Projecting each test vector onto the approximating planes passes the identity to the limit.

For our tensor $B$ has diagonal entries $(x_a+x_b)/2$ and $f$ has entries $(x_b-x_a)/2$. The identity makes the two endpoint coordinates dependent on $L$ for every edge. Choosing a basis of $L^*$ among the coordinate restrictions therefore gives an independent set of size $N-t$. Thus $t\ge N-a_w$. Flattening already gives the lower bound $M$, and $t\ge N$ is trivial. This proves the theorem.

## Consequences

For a repeated letter put $d_k=N+M-\underline{\operatorname{rank}}_{\mathbb C}(T_{i^k})$. Then $\Theta(G_i)=\sup_k d_k^{1/k}$ by the definition of Shannon capacity. Length $h$ attains capacity exactly when $d_k^h\le d_h^k$ for every $k$. In particular, any first improvement over a product code is exactly a first strict **decrease** below the rank benchmark $N+M-d_1^k$. These statements also apply to repeated blocks of mixed letters.

Take the five-cycle and two disjoint edges. Both have independence number two. For two disjoint edges, the sequence of component labels bounds every code by $2^k$, attained by choosing a representative per component. In the square of the five-cycle the five pairs $(j,2j)$ modulo five form a code because every nonzero difference becomes $\pm 2$ in at least one coordinate. Thus equal cuts at all lengths and equal ranks at length one coexist with a strict rank difference at length two and distinct limiting rates.

More generally, for any graph with independence number $R\ge2$ and first improvement at $h$, include the edgeless graph on $R$ vertices as a control. At every length below $h$ the two tensors agree on all three ranks as well as their cuts. At $h$ their ranks separate while the cuts still agree. Applied to the delayed gains reported in [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*](https://hexagonmath.org/2612.02558v1), this transfers the entire delay with no rescaling of block length. That family is an external preprint input. The transfer itself is unconditional.

This encoding uses exact subtraction. Since $d_k\le n^k$ and $M=((8n^2+n)^k-(3n)^k)/2$, even the full range of possible deficits is exponentially small relative to $M$ as $k$ grows. A fixed relative error guarantee for rank alone gives no corresponding precision guarantee for this subtraction. The construction also makes no claim to preserve the Lovász or fractional Haemers values numerically under padding. The large gaps reported in [Ganz, *Universal inequalities for zero-error codes, Shannon capacity and field bounds*](https://hexagonmath.org/2612.03090v1) concern tightness of upper bounds. The exact ranks here encode one finite code size at a time.
