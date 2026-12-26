# Universal dynamics and infinite paths at two consecutive ranks

Assign unit vectors in dimension six to the columns of a matrix, minimizing the supremum of the norms of the row combinations. Let $Z$ be the Gram matrices of the minimizers with the product topology. A column map takes $G$ to $(G_{\pi(i),\pi(j)})_{i,j}$ for one function on column indices and carries $Z$ into itself. These maps are continuous and cannot increase rank.

Words in two column maps $L,R$ act in reading order. Set $P_n=L^nR$ for $n\ge0$. An analytic set is a projection of a closed subset of the product with Baire space $\mathbb N^{\mathbb N}$.

**Theorem 1.** A single countable matrix with unit columns, minimum $1/4$, entries in a fixed finite set of nonnegative rationals, at most two nonzeros per row and at most 67 per column, admits two column maps $L,R$ with all the properties below. The only ranks on $Z$ are five and six. Let $X$ be any nonempty compact metrizable space.

1. For any closed $F\subseteq X$ and sequence of continuous self-maps $f_n$ preserving $F$, there is an embedding $e:X\to Z$ with $P_n e=e f_n$ for all $n$, and rank five precisely on $e(F)$ within $e(X)$.
2. A pair of subsets $A,B$ of $X$ admits an embedding $e:X\to Z$ satisfying both tests below exactly when $A$ is $F_\sigma$ and $B$ is analytic.
   * $x\in A$ if and only if some iterate of $L$ on $e(x)$ has rank five.
   * $x\in B$ if and only if some infinite word containing infinitely many letters $R$ keeps rank six at every finite prefix on $e(x)$.

In particular the infinite test is analytic-complete. Allowing all infinite words gives only a $G_\delta$ test, since survival to each finite length suffices by finite branching. For a finite matrix the semigroup of column maps is finite. Then eventual rank at most five is closed, and either version of infinite survival in rank six is open. Indeed only finitely many sets of prefix transformations can occur, each giving a finite intersection of open conditions.

## A universal compact pair

Use Theorem 2 of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix*. Its two-stage case realizes an arbitrary nonempty closed subset of a compact metrizable space as the dimension-five Gram space inside the dimension-six Gram space, both at the stated minimum and with the claimed sparsity and normalization. The construction forces a five-column orthonormal frame. Countable diagrams of continuous maps preserving the pair are realized by column maps.

Take all arrays on finite binary words in $L,R$, including the empty word, with entries in $[0,1]^{\mathbb N}\times[0,1]$. Call the last scalar a mark. Take as closed subset the face on which all marks vanish. Shifting by a word $w$ returns at $v$ the old entry at $wv$. Apply the geometric theorem to this pair with the countable diagram of shifts. A prefix gives rank five exactly when its entire subtree has zero marks. One may record an embedding $h$ of $X$ in the Hilbert cube at the root, for instance distances to a countable dense subset in a bounded metric of diameter at most one.

For part 1 take a continuous $d:X\to[0,1]$ vanishing exactly on $F$. Parse each word as complete blocks $L^nR$ followed by a possibly empty string of letters $L$. Starting at $x$, apply $f_n$ for each complete block in order, obtaining $y$. Enter $(h(y),d(y))$ at that word. This is continuous coordinate by coordinate, embeds by the root and intertwines all block maps. Preservation of $F$ gives the rank assertion.

## Independent tests on two subtrees

Once a prefix reaches rank five, all its extensions are trapped. Run the infinite search below $R$ and the eventual test below $L$. Put mark one at the root, recording $h(x)$ in its other coordinates. Use zero for all unspecified entries.

Write $A$ as the union of increasing closed sets $K_n$ for $n\ge1$. At $L^n$ for $n\ge1$ put a continuous mark with zero set $K_n$. This gives precisely the eventual test.

Write $B$ as the projection of a closed $C\subseteq X\times\mathbb N^{\mathbb N}$. For a nonempty finite sequence $s$ of naturals let $D_s$ be the closure of the projection of points of $C$ whose second coordinate extends $s$. Define
$$
U_s=\{x : \operatorname{dist}(x,D_s)<2^{-|s|}\},
$$
using the empty set when $D_s$ is empty. These open sets shrink along extensions. A branch $\alpha$ with $x\in U_{\alpha|n}$ at every positive length exists exactly when $x\in B$. In the reverse direction take points of $C$ with first coordinates within $2^{-n}$ of $x$ and second coordinates extending $\alpha|n$. Their limit is $(x,\alpha)$.

Put mark one at $R$. Below it encode $s$ by concatenating the blocks $P_{s_i}$. At each such completed word put a continuous mark positive exactly on $U_s$, using distance to the complement or one for empty complement. At completed blocks rank is six exactly on the associated open set, by nesting. Survival at all completed blocks gives survival at intermediate letters by monotonicity. A word starting with $L$ cannot survive its first $R$. This proves the simultaneous assertion using a single continuous embedding.

Conversely the eventual test is a countable union of closed sets, since rank at most five is closed by minors. The infinite test asks for a sequence of block lengths along which rank stays six. These are countably many open conditions in the product with Baire space. For each add a natural number selecting one of an increasing sequence of closed sets covering the open set from within. The combined condition is closed and two sequences of naturals interleave. This proves analyticity. $\square$

## Stopping ranks

**Theorem 2.** For this same pair of column maps the trees of surviving block sequences include every rooted tree on $\mathbb N$. Among points with no infinite surviving block sequence the root ranks attain every countable ordinal.

Put mark one precisely at the words of complete blocks for nodes of the given tree, including the root. Prefix closure and unique parsing give exactly the desired tree. The assignment is continuous on rooted trees. On well-founded trees define
$$
\rho(s)=\sup\{\rho(t)+1:t\text{ an immediate child of }s\}.
$$
Leaves have rank zero. A root of countable successor rank needs one child of the preceding rank. At a countable limit attach children of cofinal smaller ranks. This recursion gives the assertion. $\square$

For background see [Kechris, Classical Descriptive Set Theory](https://link.springer.com/book/10.1007/978-1-4612-4190-4). The shift coding and tree tests are elementary. The geometric conclusion is their simultaneous realization by two reindexings on one sparse correlation space.

For example take the compact space of pairs of binary languages. By Theorem 2 of *The lattice generated by circuit ideals and the exact complexity of having a meet*, having a meet under unrestricted polynomial-size nonuniform oracle reductions is $F_\sigma$-complete. It can therefore be tested by eventual rank five while an independently prescribed analytic relation on those same pairs is tested by infinite survival. These are topological representations. No effective bound on the input encoding or the search is asserted.
