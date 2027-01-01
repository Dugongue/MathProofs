# Hyperfinite unions from sparse scales of slow growth

We use [Elek and Timár, Theorem 1](https://hexagonmath.org/pdf/2701.00534v1), building on [Wang](https://hexagonmath.org/pdf/2701.00126v1). Their input says that a bounded-degree Borel graph is hyperfinite if for every $\epsilon>0$ it admits Borel probability rows supported in balls of a common finite radius with $\ell^1$ variation below $\epsilon$ along every edge. Call this the uniform row property. All conclusions using that input are conditional on the preprint.

**Theorem.** Let $G_i$ be increasing locally finite undirected Borel graphs on a standard Borel space. For each $i$ allow a countable menu of sequences $(r_k,b_k)$ of positive integers with $r_k\to\infty$ and $\log b_k=o(r_k)$. Suppose that for every $x,i$ some sequence in the menu for $i$ satisfies
$$
 |B_{G_i}(x,r_k)|\le b_k
$$
for all sufficiently large $k$. The connectedness relation of $\bigcup_i G_i$ is Borel hyperfinite.

Thus a pointwise $O_x(f_i(r))$ bound for **any** prescribed subexponential rate at each stage suffices, by absorbing the pointwise constant. The radii can have arbitrarily large gaps and the choice of sequence can vary across points and stages. Compare [Grebík, Marks, Rozhoň and Shinko](https://arxiv.org/abs/2608.22565) for a pointwise stretched exponential result. We require countable menus, and the growth is measured in nested graphs. This leaves the general increasing union problem for hyperfinite relations open.

## Passing from finite stages to one bounded-degree graph

First suppose $H_n$ increase, each has bounded degree and each has the uniform row property, with no common bounds required. Make a graph on $X\times\mathbb N$ with vertical rays. For each $n$ add a finite block of consecutive levels carrying the edges of $H_n$, one matching per level, and use successive disjoint blocks. Finite Borel edge colorings exist by coloring the bounded-degree line graph. For instance first use countably many colors by distinguishing each vertex from its neighbors by a finite initial string of its Borel code, then greedily recolor one color class at a time with degree plus one colors. After block $m$ insert $m$ blank levels. Replace each horizontal edge in block $m$ by a path of length $m$ with its own fresh interior vertices. Start at $m=1$. This fixes one Borel graph of degree at most three, independently of the requested error.

Choose integers $L>4/\epsilon$ and $n>3L$. Take rows for $H_n$ with variation below $\epsilon$ and put their mass at height zero. At every vertex $(x,j)$ through the last level $h$ of block $n$ use this same row for $x$. At height $h+t$ for $0\le t\le L$ give that row weight $1-t/L$ and the uniform law on the $L$ vertices of the same ray starting at $h+t$ weight $t/L$. Higher up use just the moving uniform law. On vertical edges consecutive windows differ by $2/L$, and changing the weights costs at most another $2/L$. In blocks through $n$ use the row at one endpoint along the interior of each added path. The last step has variation below $\epsilon$ by the row property of $H_n$. A bounded number of $H_n$ steps lifts to uniformly bounded paths, since all its matchings occur in block $n$. Hence the early rows have uniformly bounded support radius, including throughout the interpolation interval. In later blocks of length parameter $m>n$, extend the two endpoint laws along the path as follows. In the first $L$ steps interpolate from the starting ray law to a moving window, and reverse at the other end. Number the path from $0$ to $m$. At position $j$ let $W_j$ be uniform on the indices
$$
 \min(j,m-L+1),\ldots,\min(j,m-L+1)+L-1 .
$$
Use $W_j$ with weight $\min(1,j/L,(m-j)/L)$ and the nearer endpoint law for the remaining weight. Consecutive windows differ by at most $2/L$. The other weight changes by at most $1/L$, and is zero throughout the middle. The variation is at most $4/L$, with support radius at most $2L$. All choices are Borel, orienting paths by a Borel linear order. Elek and Timár apply to the resulting single graph. Restrict a hyperfinite exhaustion to height zero to obtain the desired exhaustion of the union.

## Adding edges near controlled vertices

At one stage let $H$ already have bounded degree and the uniform row property. Add edges to get $H'$ of bounded degree. Suppose all added edges touch a Borel set $S$ and, for a common sequence as above,
$$
 |B_{H'}(x,r_k)|\le b_k\qquad(x\in S).
$$
We claim $H'$ has the same property.

Choose an integer $L$ with $2/L<\epsilon/3$. Within distance $L$ of $S$ there are good local rows for $H'$. Indeed for small $a>0$ put weight $\exp(-a\,d(x,z))$ on the ball of radius $R=r_k-L$ about $x$ and normalize. On neighboring centers in this region, weights on the overlap differ by a factor at most $e^a$. Each unnormalized lost boundary has mass at most $b_k e^{-aR}$ since the entire ball lies in a controlled ball. The normalizing masses are at least one. Dividing the unnormalized difference by the larger mass and allowing a second copy of that error for normalization gives variation at most
$$
 2(e^a-1)+4b_k e^{-aR}.
$$
Choose $a$ small and then $k$ large to make this below $\epsilon/3$.

Mix these rows with the old $H$ rows of error below $\epsilon/3$, giving the new rows weight $(1-d(x,S)/L)_+$. At infinite distance this is zero. On old edges the two variations and the change of weight give error below $\epsilon$. On a new edge one endpoint uses only its new row and the other puts at most $1/L$ on the old one. This proves the claim. All finite ball operations are Borel by countable-section enumeration.

## Assembly

Include all tails of each sequence in the menus. For each $i$ and sequence let $S$ be the Borel set of points satisfying every bound. At stage $i$ these sets cover $X$. Add the edges of $G_i$ touching each such set as one layer. A layer has bounded degree even off $S$, since any incident vertex is within one step of a controlled vertex and one may use a listed radius at least two.

Enumerate all layers. For any finite prefix, **reorder just that prefix** by increasing $i$. During this auxiliary construction the graph after adding a layer is a subgraph of its $G_i$. Its balls at the controlled vertices therefore satisfy the required bounds. Starting with the empty graph, the preceding argument proves the uniform row property for the entire prefix. The actual prefix graphs in enumeration order increase and cover every edge. The bounded-degree construction finishes the proof.
