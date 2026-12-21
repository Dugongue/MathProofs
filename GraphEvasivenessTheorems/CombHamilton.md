# Every deterministic algorithm for Hamiltonian cycles or paths must inspect all pairs in the worst case

**Theorem.** For every $n\ge3$, deciding whether an undirected simple graph on $n$ labelled vertices contains a Hamiltonian cycle has deterministic adjacency-query complexity exactly $\binom n2$.

The same equality holds for the existence of a Hamiltonian path for all $n\ge2$. The issue is exact equality. [Gao](https://doi.org/10.1007/BF02669693) previously treated $n=p+1,pq,pq+1$ for distinct primes $p,q$. The argument uses a decision-tree prefix before applying a fixed-point theorem. Two missing edges keep a signed sum from cancelling. In the residual problem two large vertex blocks have to connect through those exact pairs, one per block.

## The fixed-point test

Let $U$ be a nonempty set of unqueried pairs after a prefix. Suppose completions both with and without Hamiltonian cycles are possible. If the branch can always be decided with fewer than $|U|$ more queries, the simplicial complex of non-Hamiltonian completions on $U$ is non-evasive and hence collapsible. This is the standard decision-tree lemma of Kahn, Saks and Sturtevant. If a group preserving the branch has a normal $p$-subgroup with cyclic quotient, the Euler characteristic of the fixed set is one by the Smith and Lefschetz fixed-point theorems. Indeed the fixed set of the normal subgroup is acyclic modulo $p$ by Smith theory, hence rationally acyclic by finite generation. On it the quotient generator has Lefschetz number one. After barycentric subdivision each invariant simplex is fixed pointwise, so the fixed Euler characteristic is exactly one over the integers. See [Miller, *Evasiveness of graph properties and topological fixed-point theorems*](https://arxiv.org/abs/1306.0110) and [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140).

Explicitly the fixed set is the realization of the complex whose vertices are allowed orbits of free edges and whose faces are orbit collections with non-Hamiltonian union after the prefix. Barycentric coordinates are constant on orbits. Thus the sum over non-Hamiltonian completions of $(-1)^{\#\text{ orbits selected}}$ is zero, including the empty selection. Since the total over all orbit selections is also zero, it suffices to exhibit a **nonzero** sum over Hamiltonian completions. The same test applies at the root.

## A connected block

For a finite abelian group $D$ acting regularly on a vertex block by translations, an invariant internal graph is specified by choosing pairs of nonzero differences $\{d,-d\}$, singletons when $d=-d$. It is connected exactly when the selected differences generate $D$. Every connected such graph has a spanning path and, for size at least three, a spanning cycle. To see the cycle assertion, start with a difference of order at least three, or with the square from two distinct involutions if all differences are involutions. Given a cycle on the current subgroup, add a generator outside it. Its successive cosets have translated cycles. Splice two consecutive cycles by deleting corresponding edges and inserting the two matching edges supplied by the generator. At each further step an unused edge on the last coset remains available. Size two has a spanning path directly.

The signed sum of connected internal choices is the subgroup-lattice Möbius number $\mu(0,D)$. Indeed the sum over choices generating a subgroup contained in $H$ equals zero for every nontrivial $H$ by toggling one difference pair, and equals one at the trivial subgroup. This number is nonzero if each Sylow group is elementary abelian. The subgroup lattice is then a product of subspace lattices, and for dimension $j$ over $\mathbb F_p$ the number is $(-1)^jp^{\binom j2}$. For completeness the recursion follows by setting $t=-1$ in
$$
 \sum_i {j\brack i}_p\,p^{\binom i2}t^i=\prod_{\ell=0}^{j-1}(1+p^\ell t).
$$
Here the Gaussian coefficient counts $i$-spaces. The identity follows by induction, separating subspaces inside a fixed hyperplane from those meeting it in dimension $i-1$.

If $n$ has at most one prime divisor occurring to exponent greater than one, use a product of elementary abelian Sylow groups of order $n$ acting regularly on all vertices. Removing its possibly noncyclic Sylow group leaves a cyclic quotient. Hamiltonicity here is connectivity, so the nonzero sum proves the theorem for these $n$.

## Two absent pairs

Consider a putative tree using fewer than $\binom n2$ queries on every input. Suppress repeated queries. Follow its first two queries with negative answers, calling the missing pairs $e,f$ and their union of endpoints $S$, of size $s=3$ or $4$. In the range now needed $n\ge36$, the tree cannot stop before these queries, and the residual problem is nonconstant. For example the vertices of $S$ can all be separated on a spanning cycle by other vertices.

Suppose
$$
 n-s=a+b,\qquad a>b+s,\qquad b>s,
$$
where neither $a$ nor $b$ has an odd prime square factor, and their odd parts are coprime. The existence of these sizes in all remaining cases is proved below. Divide the remaining vertices into $A,B$ of these sizes. On each take a regular abelian group with elementary abelian Sylow groups as above, acting independently. The direct product has normal Sylow 2-subgroup with cyclic quotient. Every free edge inside $S$ is an individual orbit. Between the two blocks there is one orbit, and each vertex of $S$ has one orbit of edges into each block.

For fixed choices of edges incident to $A$, write $X$ for the vertices outside $A$ adjacent to it. Each is joined to every vertex of $A$. If an available edge orbit lies wholly within $X$, its presence has no effect on Hamiltonicity. In fact a Hamiltonian cycle using an edge $uv$ of that orbit must contain an internal edge of $A$ since $a>n-a$. Remove the two edges and reconnect the two paths into one cycle using the appropriate two cross edges. This reduces the number of cycle edges inside $X$, so the whole orbit can be avoided. Toggling it in the graph cancels the signed contribution.

If $B\subseteq X$, an internal orbit of $B$ supplies such a toggle. Otherwise $X\subseteq S$. A Hamiltonian cycle requires at least two vertices in $X$, since a single attachment would be a cut vertex. The only possible surviving sets are exactly the endpoint pairs of $e$ and $f$, since every other subset of size at least two contains a free pair. Fix one choice, say $X=e$. In a spanning cycle the vertices of $A$ must then form a single path between the endpoints of $e$. Indeed the two arcs between these endpoints have interiors contained in separate sides of the cut, and each side is nonempty. Therefore the graph on $A$ must be connected. Conversely a connected choice supplies that path. The remaining problem on $B\cup S$ asks for a Hamiltonian cycle **required to use** a formal edge $e$, obtained by contracting the path through $A$.

Now write $Y\subseteq S$ for the vertices joined to $B$. The same cancellation applies to every free edge within $Y$, since $b>s$ and the exchange never removes the required edge $e$. Again $Y$ must have size at least two. It cannot equal $e$, since the path through $B$ would close with the required edge and leave out $S\setminus e$. Consequently only $Y=f$ survives. The internal choice on $B$ must be connected and can then be replaced by the required edge $f$.

On $S$ the cycle must now use both formal edges. For $s=3$ the one free edge must be present, giving signed sum $-1$. For $s=4$ one of the two perfect matchings between the two endpoint pairs must be present. Each individual matching condition sums to zero by toggling another edge, and their intersection has sign $+1$, giving $-1$ by inclusion-exclusion.

The four orbits of attachments have positive combined sign. Interchanging the assignments of $e$ and $f$ gives the same contribution. The resulting sum is
$$
             -2\mu(0,D_A)\mu(0,D_B)\ne0,
$$
contrary to the fixed-point test.

## The block sizes

Put $N=n-s$. If $n<94$ and two distinct primes occur to exponent at least two, then $n=36$ or $72$. For $s=3$ take $b=5$, and for $s=4$ take $b=6$ in both cases. The displayed conditions hold.

For $N\ge90$, let $p_1,\ldots,p_k$ be its distinct odd prime factors and set $\lambda=\prod_i(1-1/p_i)$. Among $1\le b<N$, count those coprime to the odd part of $N$ for which neither $b$ nor $N-b$ is divisible by an odd prime square. It suffices that the count exceed 13. Indeed at most eight choices have one part at most four, and at most five have difference at most four in absolute value. Order the surviving parts by size.

The initial coprimality count is at least $N\lambda-1$. The total over odd primes of $2/p^2$ is less than $0.47$ by summing even over all odd integers at least three. For $k\le5$, excluding all squares of odd primes not dividing $N$ thus leaves at least
$$
             N\left(\lambda+2\sum_i p_i^{-2}-0.47\right)-1 .
$$
For $k\le3$ use $\lambda\ge1-\sum_i p_i^{-1}$ and $2x^2-x\ge-1/8$, giving a lower bound $0.155N-1$. At $N=90$ this last bound alone is insufficient, but $90$ has only two odd prime divisors. For $91\le N$ the bound exceeds 13. For $k=4$ the same estimate gives $0.03N-1$, enough since $N\ge1155$. For $k=5$, if $3\mid N$ then $\lambda\ge(2/3)(4/5)(6/7)(10/11)(12/13)>0.38$ and the square sum contributes at least $2/9$. Otherwise $\lambda\ge(4/5)(6/7)(10/11)(12/13)(16/17)>0.53$. Both suffice.

For $k\ge6$, count the multiples of each odd prime square $p^2$ with $p\nmid N$ subject to coprimality with the odd part of $N$. By inclusion-exclusion their number is at most $N\lambda/p^2+2^k$. There are at most $\sqrt N/2$ odd primes up to $\sqrt N$. By reflection the remaining count is at least
$$
                     0.53N\lambda-1-2^k\sqrt N .
$$
Here $\sqrt N\lambda/2^k> 5/2$, since it is at least the product of $(p_i-1)/(2\sqrt{p_i})$ over the odd prime divisors, minimized at $3,5,7,11,13,17$ for $k\ge6$. The displayed lower bound therefore exceeds 13, completing the proof.

## Hamiltonian paths

The regular group argument at the root already proves the path assertion when $n$ has at most one repeated prime factor. For the other cases choose $n=a+b+1$ with $a>b+2$, $b\ge2$ and the same arithmetic conditions as before. The counting argument applies with $N=n-1$ for $n\ge94$. For $n=36,72$ use $b=2$ in each case. Use the two independent regular actions with just one remaining vertex $v$, now at the root without a query prefix.

The orbit between $A$ and $B$ cannot contribute. If present, any internal orbit of $B$ can be toggled without affecting existence of a Hamiltonian path. Indeed any spanning path has an internal edge of $A$ because $a>b+2$. If the path uses a forbidden internal edge of $B$, delete that edge and an internal edge of $A$. Reversing the middle segment permits reconnection by two cross edges to a spanning path with one fewer internal edge of $B$. Iterate to avoid the orbit. With the cross orbit absent, a spanning path must run through $v$ between the two blocks, visiting each block in a single path. Both orbits incident to $v$ are required. The two internal graphs must be connected, which also suffices. Thus the signed sum is $\mu(0,D_A)\mu(0,D_B)$, again nonzero.
