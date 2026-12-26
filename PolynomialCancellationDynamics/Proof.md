# Polynomial-time cardinal cancellation by half-turns, interval parity and prefix refinement

For a language $A$ of binary words, write $dA$ for $d$ tagged copies of $A$. A p-equipollence is a bijection computable in polynomial time in both directions on the indicated inputs. [Grochow's Open Question 4.38](https://arxiv.org/pdf/2301.07123#page=21) asks whether $dA\simeq_p dB$ implies $A\simeq_p B$ for each positive integer $d$.

We give sufficient conditions on a witness to the premise. In particular, for two copies we treat finite components by jumps to an antipode and infinite components by jumps constrained to a length cut. We do not require efficient search for canonical orbit representatives or any membership tests in the languages. For arbitrary $d$ we also give a separate criterion producing a matching **along edges** for prefix-respecting tables. We leave unrestricted cancellation open.

## 1. Statements

Use the given bijection as a bipartite multigraph. There are $d$ ports at each vertex on each side, and a left port and its right image give one edge. The incident ports at either end can thus be read from the other in polynomial time. All constructions pair vertices internally to each connected component, so they work simultaneously on arbitrary unions of the components.

With two ports, each component is a finite cycle or a double ray. A directed walk starts by taking a specified port, then always exits a vertex by its other port. On left ports define $R$ by taking two steps and returning the next outgoing port. A cycle with $m$ left vertices has length $2m$, including the parallel pair for $m=1$. Each left port on it has period exactly $m$ under $R$.

**Theorem 1.** Two copies cancel under either of the following conditions, or on a mixture of the two kinds of component with a polynomial-time test for the kind.

* All components are finite. Given a left port, one can compute a positive multiple of its period in binary in polynomial time, and one can apply $R^k$ in time polynomial in the input length including the binary length of $k$.
* All components are infinite. Given a vertex and starting port, a binary step count $k$ and a unary bound $N$, one can in polynomial time give the vertex and continuation port after $k$ steps if all vertices visited (including both ends) have size $2+|x|\le N$, and otherwise report overflow.

**Theorem 2.** Two copies cancel if in polynomial-time coordinates $R$ acts on finite words by an invertible Mealy automaton of polynomial activity. More generally, products of such automata, allowed to vary as in Section 3, suffice.

**Theorem 3.** For every $d$, copies cancel if the table extends to a length-preserving p-equipollence of the full tagged word sets with the following property in **both** directions. For each fixed length, input port and $i$, the first $i$ letters of the output word depend only on the first $i$ input letters. The returned port may depend on the entire word.

In particular Theorem 3 allows arbitrary component restrictions of that full table. In Theorem 1 even a whole interval of exponential size will require only polynomially many operations.

## 2. Allocating by a symmetry

Here is a useful construction for any $d$. Suppose we can partition each side into finite cells within components, with the cell of any vertex listable in polynomial time from it. Assume that the number $e(X,Y)$ of edges between any left cell $X$ and right cell $Y$ is a multiple of $d$. Reserve $e(X,Y)/d$ vertices of $X$ for $Y$, and the same number of $Y$ for $X$. These reservations exactly use up each cell by regularity. Sort cells by least element in length-lexicographic order and assign consecutive blocks in cell order, sorting within each cell as well. Pair the two blocks by rank. It suffices to list the current cell, its incident edges and neighbouring cells to locate the opposite cell, then do the same at that cell. This gives both directions in polynomial time by a constant depth of polynomially bounded calls.

For example, one can use the orbits of a group of order $d$ acting freely on vertices by side-preserving multigraph automorphisms within components, provided the orbits can be listed as above. Each edge orbit has size $d$ since fixing an edge fixes both endpoints.

Now consider a finite cycle of Theorem 1. From any left port, take the given multiple $M$ of $m$. While $M$ is even and $R^{M/2}$ fixes that port, halve $M$. The final $M/m$ is odd. Each test has polynomial cost and the number is bounded by the initial bit length. A query starting at a right vertex can use any neighbouring left port for this step.

Walking $M$ individual edges now effects the half-turn of the cycle, independently of direction and of the particular multiple obtained. Starting on the left uses a power of $R$ and possibly a final step. Starting on the right uses a first step to the left, then the same algorithm for $M-1$ steps with the designated continuation. For odd $m$ the half-turn itself pairs opposite sides. For even $m$ it gives a free symmetry of order two preserving sides. Allocate by its two-element orbits. This includes $m=2$, where both neighbouring vertices on a side have the same orbit. The even case can pair nonadjacent vertices. This proves the finite assertion.

## 3. Computing powers from sections

An invertible Mealy automaton on a fixed alphabet acts letter by letter, applying a permutation at each state and updating the state from the input letter. It gives a rooted tree automorphism $g$. Its section $g|_u$ at a prefix $u$ acts on the suffix, so
$g(uv)=g(u)\,g|_u(v)$.
Polynomial activity here means that at most polynomially many words $u$ at each depth have nonidentity section, with the polynomial in the depth. This is the section count convention. We use the return sections studied as the orbit-signalizer by [I. Bondarenko, N. Bondarenko, Sidki and Zapata](https://arxiv.org/abs/1011.2227). We need a bound on the word lengths of the sections used along one computation, without assuming the orbit-signalizer finite.

More explicitly, suppose a left port is encoded as $(z,w)$ with a polynomial-time inverse on valid data. Under $R$ the parameter $z$ is fixed and $w$ changes by an automorphism $g$ given by a product of automaton states computable from $(z,|w|)$ in polynomial time. We allow any product from a fixed finite list of polynomial-activity states, with repetitions. Writing $b$ for the alphabet size and $n=|w|$, the period divides $(b!)^n$ since extending a prefix by one letter multiplies its period by a cycle length of a permutation of $b$ letters. In particular the component is finite.

We give the power computation. Let $p(u)$ be the orbit length of $u$ and put
$$
h_u=(g^{p(u)})|_u.
$$
If $g$ has $s$ factors, $h_u$ can be kept as a list of at most $sP(|u|)$ states for a common polynomial activity bound $P$ with $P(0)\ge 1$. Indeed expand it as the sections of the $s$ successive factors at the appropriate intermediate words for each point of the orbit of $u$. For each fixed factor position these intermediate words are distinct, since the preceding product is injective. Discard every identity section. The states representing the identity can be premarked by checking whether any reachable state acts nontrivially on the first letter.

To evaluate $h_u^k$ on a suffix $av$, let $\ell$ be the orbit length of $a$ under $h_u$, and write $k=\ell q+r$ with $0\le r<\ell$. Apply $h_{ua}^q$ to $v$ recursively, prepend $a$, then apply $h_u^r$ directly. This works because $p(ua)=p(u)\ell$ and
$$
h_{ua}=(h_u^\ell)|_a.
$$
To build the next list take at most $b$ copies of the current list, taking their successive sections at the running letter and dropping identities. This produces the expanded list just bounded, since an omitted identity at an earlier level has only identity sections. Begin with $h_{\varnothing}=g$, and stop at the empty suffix. There is only one recursive call per level. This proves the polynomial running time and Theorem 2. In fact the proof works when the polynomial count per factor holds just along the intermediate orbit lists in this argument. The binary adding machine already has periods $2^n$ and activity one.

## 4. Double rays

Write $s(x)=2+|x|$ and choose a constant integer $c\ge2$ so that neighbouring sizes are bounded by each other's $c$th powers. Let $t_0=2$ and $t_{j+1}=t_j^c$. Take the induced subgraph on sizes at most $t_j$ at stage $j$. Its components are finite intervals, allowing singletons. At each stage call newly admitted vertices new. Every interval endpoint is new because it has a neighbour outside the cut, and a vertex of size at most $t_{j-1}$ cannot have such a neighbour. At stage zero all admitted vertices are new.

Order each interval along the ray from the lesser endpoint to the greater in a fixed ordering of tagged words. Take the list of vertices still unpaired in this interval and pair consecutive entries, leaving the last entry if the list is odd. Indeed, the intervals of the immediately preceding cut contained in the current one were each completely paired except possibly for their last endpoint. Thus each earlier interval contributes a deleted consecutive block of even size, possibly empty, and at most one surviving vertex. Deletions preserve alternating sides. The unique survivor when the current interval has odd length is its last endpoint, since this endpoint is new. This proves the invariant by induction, and every vertex is paired by the stage after its admission.

Here are the local computations to implement this infinite schedule.

1. At cut $N=t_j$ find the endpoints and the index of a given vertex by binary searching from it in each of the two directions for the largest nonoverflowing step count. A bound of $2^{N+2}$ suffices by counting tagged words and using that the walk on a double ray has no repetitions. The two distances give the size of the interval. The endpoints specify the order and hence the index from zero.
2. Test at the vertex's admission stage whether it is the last endpoint of an odd interval. If so use the next stage for its pairing. Otherwise use the admission stage itself. In either case it belongs to the surviving list at the chosen stage and will be paired there.
3. Even deletions mean the parity of its index equals its index parity in that list. For even index take the next survivor and for odd index the previous survivor. Inspect the immediate neighbour in the required direction. If new, it is the answer. Otherwise find its interval at the preceding cut using step 1. In the direction of travel from the neighbour inclusive, take the old interval's sole survivor if present and on that segment. Otherwise jump to the exit endpoint of the old interval and take one more step. This gives a new vertex, since different old intervals are separated by new vertices. Existence of a partner guarantees this step stays in the current cut. This procedure also works when the querying vertex was itself the old survivor and the neighbour is in its old interval.

For input of size $s$ the largest cut required is at most $s^{c^2}$. The binary search uses $O(N)$ calls of polynomial cost, with only a bounded number of interval queries and no recursion through earlier pairing stages. This proves Theorem 1.

For example, take the binary integers in canonical notation indexed by $\mathbb Z$ with a fixed-width sign and alternating sides by parity, joining successive integers. The clipped query uses only addition and the size test at the two extrema of the integer interval. A cut may contain exponentially many vertices.

## 5. Refining a matching

Fix the length in Theorem 3. For prefixes $u,v$ at the same level on opposite sides let $a(u,v)$ be the number of ports from any one extension of $u$ leading into the cylinder of $v$. By the forward hypothesis this is well defined. By the inverse hypothesis there is a corresponding reverse count. The two are equal, by counting the edges joining the cylinders and using their equal sizes. All counts can be computed by filling any remaining positions with zeroes and trying the $d$ ports.

Match the empty prefixes. Given a pair $u,v$ already matched with $a(u,v)=r>0$, make the matrix with entries
$$
a(ui,vj), \qquad i,j\in\{0,1\}.
$$
Each row sums to $r$ by counting from a left extension. Each column sums to $r$ by counting from a right extension. Therefore either both diagonal entries are positive or both off-diagonal entries are positive. Use the diagonal when possible and the off-diagonal otherwise. This gives a matched pair for each child and keeps the count positive. At the final level all selected pairs are actual neighbours.

Each side replays exactly one path of matched pairs using its own letters. The cost is polynomial and the terminal pairing restricts correctly on the original languages since every incident edge of a designated vertex belongs to the original table. This proves Theorem 3.

More generally one can use synchronized partitions on both sides refining down to singletons, starting from one pair of cells. Suppose counts from each vertex into any opposite cell at that level depend only on its cell, and the counts agree in reverse. Suppose also that the depth, the numbers of children, and the costs of reading the child lists, the child containing the given input and all needed counts are polynomially bounded in the original query size in both directions. Each refinement now gives a nonnegative integer matrix with common positive row and column sum $r$. The matrix must be square. Every $k$ rows meet at least $k$ columns by comparing $kr$ with the column capacities, so a perfect matching exists on the support. Use deterministic augmenting paths with fixed orderings to choose one in polynomial time. This gives the same edge conclusion.
