# Sylow thresholds on line graphs of biregular bipartite graphs

Let $B$ be a finite simple bipartite graph with degrees $d\ge3$ on the left and 2 on the right, and let $H=L(B)$. Such a $B$ is automatically 2-degenerate. Every subgraph containing a right vertex has a vertex of degree at most two, and the other subgraphs are edgeless. Write $a(X)=|\operatorname{Aut}(X)|$. For a prime $p\le |V(H)|$ and integer $e\ge0$, the test is $v_p(a(H))\ge e$. This valuation is the logarithm to base $p$ of the **order** of a Sylow subgroup.

**Theorem.** With $d$ variable the following are equivalent.

1. The threshold language belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
2. Its restriction to connected graphs with $e=1$ and $p>d$ belongs to $\mathsf{coUP}$.
3. Graph nonisomorphism belongs to $\mathsf{UP}$.
4. Graph isomorphism belongs to $\mathsf{UP}\cap\mathsf{coUP}$.

For any single fixed prime, the version of 1 restricted to that prime and connected graphs, with $e$ variable, is also equivalent. For each fixed $d$ the answer is **yes**, even in deterministic polynomial time.

## Recovering the multigraph

Suppress the right vertices of $B$ to obtain a loopless $d$-regular multigraph $M$ on the left vertices. Conversely subdivide each edge of such an $M$ separately, including parallel copies, to obtain a simple $B$. A vertex of $H$ represents an incidence of a multigraph vertex with an edge. The incidences at each vertex form a $d$-clique. The two incidences of each edge are joined by a matching edge between cliques.

The edges lying in triangles are exactly the clique edges. A matching edge cannot have a common neighbor at its two ends. Thus the cliques and multiplicities $m_{uv}$ of matching edges between them are intrinsic. This also tests the input family in polynomial time. Check for equal-sized clique components of size at least three among the triangle edges, and a perfect matching across components on the remaining edges. These conditions reconstruct a valid $B$. The other restrictions can be tested directly, including primality by trial division after the size bound. We may reject invalid inputs or work on the stated domain.

Write $\Gamma(M)$ for the permutations of vertices preserving all multiplicities. Every such permutation lifts to $H$ by choosing bijections between the corresponding bundles of matching edges. In the kernel these choices are independent permutations of the bundles. Hence

$$
a(H)=|\Gamma(M)|\prod_{\{u,v\}}m_{uv}!.
$$

Each unordered pair is taken once.

## A single query with threshold one

Start from simple graphs $X,Y$ on $n\ge3$ vertices. Unequal sizes and smaller inputs can be decided directly and mapped to fixed instances by using a fixed equal or unequal pair on three vertices.

Make a block $D(X)$ consisting of two copies of the vertex set. Within each layer the multiplicity between distinct $i,j$ is $1+\mathbf 1_{\{i,j\}\in E(X)}$. Between layers only corresponding vertices are joined, with multiplicity

$$
t_i=n+3-\deg_X(i)\ge4.
$$

The internal degree is $n-1+\deg_X(i)+t_i=2n+2$. Edges of multiplicities 1 and 2 recover the two complete layers. The heavier bundles identify corresponding vertices. Two blocks are isomorphic exactly when their source graphs are, and their vertex permutation groups have order $2a(X)$, from a simultaneous automorphism and an optional layer swap.

Put $d=14n+2$. Choose a prime $d<p<2d$ by Bertrand's postulate and trial division. Place $p-1$ blocks of type $D(X)$ and one of type $D(Y)$ around a cycle of length $p$. Between each pair of neighboring blocks add multiplicity 3 between every pair of vertices across the blocks. There are no other interblock edges. The degree is now $2n+2+2(2n)3=d$. Both the multigraph and the line graph of its subdivision are connected, have polynomial size, and the latter has $2npd$ vertices.

Deleting the bundles of multiplicity 3 recovers the blocks. The induced group on blocks is exactly the type-preserving symmetry group of the cycle. All such symmetries lift by independent block isomorphisms. The kernel on multigraph vertices has order the product of the internal vertex group orders. These are prime to $p$ because $p>n$ and $p>2$. All bundle factorials are also prime to $p$. The quotient has order $2p$ when $X\cong Y$, and order 2 otherwise, from fixing the exceptional position. Thus

$$
v_p(a(H))=\mathbf 1_{X\cong Y}.
$$

This proves 2 implies 3. The implication from 1 to 2 follows by the polynomial-time restriction test.

## Unambiguous verification and the upper reduction

Suppose graph nonisomorphism has a unique accepting certificate on every yes instance and none otherwise. For isomorphism, guess a permutation in a canonical encoding and verify it. For every position and every smaller unused image at that position, certify that the current earlier prefix followed by that smaller choice has no extension. This is nonisomorphism of two graphs with paired distinct colors on the prescribed vertices. To remove colors numbered $c\ge0$, append $\left(c+1\right)(n+1)$ leaves to each vertex of color $c$ in an $n$-vertex graph. The old vertices are recognizable and their leaf counts recover their colors. Use polynomially many colors and handle empty inputs directly.

Exactly the lexicographically first isomorphism survives. Its auxiliary certificates are unique in the fixed order of the tests. This proves 3 implies 4.

For any simple graph $H$ on $N$ vertices, individually fix the first $i-1$ vertices and test all possible images of vertex $i$ by colored isomorphism queries between two copies. The permitted images form its orbit under the pointwise stabilizer. Multiplying these orbit sizes for $i=1,\ldots,N$ gives $a(H)$ by orbit–stabilizer. All queries can be prepared in advance and $a(H)\le N!$.

A deterministic polynomial-time algorithm with an oracle in $\mathsf{UP}\cap\mathsf{coUP}$ can be verified unambiguously for either output. Guess the answer to each query and its unique certificate on the asserted side. Only the correct transcript survives, and the final deterministic output is checked. Fix certificate boundaries and reject superfluous padding. This proves 4 implies 1.

## Keeping the prime fixed

Fix any prime $p$, including 2. Use $p$ blocks as before, joining **every** pair of distinct blocks by the multiplicity-3 construction. This gives connected inputs of common degree $2n+2+6n(p-1)$. Let $H_j$ be the line graph of the subdivision when there are $j$ copies of $D(Y)$ and $p-j$ of $D(X)$. Set $V_j=v_p(a(H_j))$. Write $b_X,b_Y$ for the valuations of the internal block orders including their bundle factorials. All cross-block bundle factorials contribute the same

$$
C=\binom p2(2n)^2 v_p(3!).
$$

Permutations of equal blocks lift freely. The quotient on blocks therefore has order $p!$ for the two pure lists, and for $j=1$ has order $p!$ or $\left(p-1\right)!$ according as the two types agree or differ. Hence

$$
\begin{aligned}
V_0&=C+p b_X+1,\\
V_p&=C+p b_Y+1,\\
V_1&=C+(p-1)b_X+b_Y+\mathbf 1_{X\cong Y}.
\end{aligned}
$$

The identity

$$
pV_1-(p-1)V_0-V_p=p(\mathbf 1_{X\cong Y}-1)
$$

cancels every unknown internal valuation. For a graph on $N$ vertices, $v_p(N!)=\sum_{k\ge1}\lfloor N/p^k\rfloor<N$, so the thresholds from 1 to $N$ recover each valuation nonadaptively. The transcript argument gives the fixed-prime equivalence.

## Deterministic polynomial time with repeated multiplicities bounded

There is a positive case allowing arbitrarily large $d$. Suppose that for each $v$ and each positive $a$, at most a fixed constant $c$ neighbors $u$ have $m_{uv}=a$. Replace $v$ by a path with vertices $\left(v,1\right),\ldots,(v,d)$ colored by the second coordinate. Join $\left(u,a\right)$ and $\left(v,a\right)$ when $m_{uv}=a$. Edges between unequal colors recover the paths, and the colors fix the positions inside them. Thus the color-preserving group is exactly $\Gamma(M)$. The maximum degree is at most $c+2$.

Use the orbit calculation on this colored graph, refining the colors for each test. Colors can be removed at bounded degree by adding three pendant leaves and a pendant path of length at least two encoding the color at every old vertex. Old vertices now have degree at least four and all new vertices have degree at most two. Removing old vertices recovers the attached components and their lengths. Only existence of isomorphisms is tested on these augmented graphs.

[Luks's bounded-valence theorem](https://doi.org/10.1016/0022-0000(82)90009-5) gives polynomial time. Multiply by the bundle factorials to recover $a(H)$. Fixed $d$ is included by taking $c=d$.

## Two unconditional upper bounds for variable degree

The threshold belongs to $\oplus\mathsf P$. By [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002), GI belongs to $\mathsf{SPP}$ and hence to $\oplus\mathsf P$. For each proposed vector of oracle answers in the orbit calculation, multiply the accepting counts for its entries, adding one branch to each count whose answer is asserted negative. This product is odd exactly for the correct vector. Sum over vectors giving a positive output. Products and sums here are realized by successive guesses and by branching, respectively, in polynomial time.

The threshold also belongs to $\mathsf{NP}$. In $S_N$ fix a Sylow $p$-subgroup $W$ using the base-$p$ digits $N=\sum_j a_j p^j$. On a block of size $p^j$ use $W_0=1$ and $W_{j+1}=W_j^p\rtimes C_p$, cyclically rotating the $p$ equal subblocks and allowing independent internal actions. Take $a_j$ disjoint blocks of each size. Membership is tested recursively, and the order has valuation $\sum_j a_j(p^j-1)/(p-1)=v_p(N!)$.

Guess a relabeling of $H$. For each $i$ give $p^{k_i}\le N$ automorphisms in $W$ fixing all earlier vertices and sending $i$ to distinct targets, with $\sum_i k_i\ge e$. Orbit–stabilizer in $W\cap\operatorname{Aut}(H)$ proves soundness. By Sylow containment and conjugacy some relabeling puts a Sylow subgroup of $\operatorname{Aut}(H)$ inside $W$. Its stabilizer orbits have prime-power sizes and provide the required witnesses. At most $N^2$ permutations suffice. This last verifier may have many accepting certificates.
