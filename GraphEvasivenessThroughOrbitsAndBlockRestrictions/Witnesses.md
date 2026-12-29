# Evasiveness from spanning matchings, cycles and long linear forests

Let $P$ be an increasing isomorphism-invariant property of simple graphs on $n$ vertices, with $P(\varnothing)=0$ and $P(K_n)=1$. Write $M$ for a matching of size $\lfloor n/2\rfloor$, with any uncovered vertex isolated. Smaller graphs in a test are padded with isolates. The conclusions below are for arbitrary such properties. The accepted graph in a hypothesis need not be the sole minimal witness or even a minimal witness.

## Results

* At every even order, acceptance of $M$ suffices for evasiveness. At every odd order $n\ge7$, acceptance of $M$ and rejection of $K_{n-3}$ suffice. In the odd case one can replace rejection of $K_{n-3}$ by acceptance of the spanning star.
* For $n$ a product of two primes, **every** such property accepting the spanning cycle is evasive. In particular the property may accept disconnected graphs or graphs with cut vertices without any other restrictions.
* At $n=q+2$ with $q$ a prime power, the first query imposes two paired equalities and an exclusive choice, given below. For example acceptance of both $M$ and the complete bipartite graph $K_{q,2}$ with its size-two side made adjacent suffices.
* At all sufficiently large orders, a single bipartite witness with components of order at most $o(\log n)$ and covering any fixed fraction less than one of the vertices suffices. Quantitative versions include every property accepting a matching of size at most $n/2-n/\log n$ for all sufficiently large $n$.
* In another direction there is an absolute $c>0$ such that acceptance of one linear forest on at most $n-n^{1-c}$ nonisolated vertices with each path of order at most $n^c$, together with rejection of $K_{\lceil n/2+n^{1-c}\rceil}$, suffices for all sufficiently large $n$. This includes the individual containment problem for **every** such linear forest, with no extra hypothesis.

Apply the statements also to the dual $P^*(G)=1-P(\overline G)$, since complementing answers and the output preserves depth. These are sufficient conditions. They do not settle the unrestricted conjecture.

## 1. The signed test

If a tree saves an adjacency query on every input, every reachable fixed query prefix with free coordinates left has a tree saving a query on that remaining ground set. Remove repetitions first. For any group $G$ preserving the restriction, with a normal prime-power subgroup and cyclic quotient, necessarily
$$
                   \sum_{X\text{ rejected}}(-1)^{o(X)}=0,                 \tag{1}
$$
where $X$ ranges over invariant free assignments and $o$ counts chosen free edge orbits. Indeed the rejected complex of a nonconstant restriction is collapsible and the fixed realization has Euler characteristic one. Its faces are the allowed sets of free orbits. Constant restrictions give cancellation directly. See [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140) and [Miller, Theorems 2.1 and 4.11](https://arxiv.org/abs/1306.0110). Equivalently this is the [signed test for the Hamiltonian problem](../GraphEvasivenessTheorems/CombHamilton.md).

One elementary variant will help. If a commuting permutation of odd prime order $p$ preserves the restriction, one may impose invariance under it as well and use (1) modulo $p$. It permutes the original invariant assignments in cycles of length one or $p$, preserving their signs. On fixed assignments the number of selected old orbits and that of selected new orbits agree modulo two.

## 2. A transitive action with perfect matchings in every orbit

At even order $m=2u$ make $u$ pairs. Use independent flips of the pairs and a cyclic rotation of the pairs. The flips are a normal 2-group with cyclic quotient. The single within-pair orbit is a perfect matching. Between pairs each orbit is a cyclic distance on the $u$ pairs, with all four edges on each link. A distance component of length at least three supplies a perfect matching by matching the second vertex of each pair to the first of the next one around the component. In a two-pair component take any perfect matching in the complete bipartite graph. This also covers $u=1$ by the within-pair orbit alone.

Thus at every even order acceptance of a perfect matching leaves only the empty invariant input rejected, contradicting (1). With one additional vertex fixed, all nonempty internal choices already supply $M$. The remaining orbit is a star, giving the claimed two-witness test at odd order.

Now take $n$ odd, $m=n-3\ge4$, and suppose $P(M)=1$, $P(K_m)=0$. Use the same action on $m$ points, with a commuting rotation of the three extra points. Use (1) modulo three. Denote the internal choices on the even block by $A$, the extra triangle by the bit $B$, and the full cross by the bit $C$.

* If $A\ne\varnothing$ and $B=1$ the input contains $M$. The same holds if $A\ne\varnothing$ and $C=1$, by matching two extra vertices to the ends of a single edge of a perfect matching on the block.
* With $C=0$ and $A=\varnothing$, both choices of $B$ are rejected, by the clique bound. They cancel. For $A\ne\varnothing$ and $C=0$ only $B=0$ is rejected. This contributes $-1$.
* With $C=1$ only $A=\varnothing$ remains. Its two $B$ choices contribute $0$ or $-1$, by monotonicity.

The total is $-1$ or $-2$, impossible modulo three. In particular this covers **every** property lying between near-perfect matching existence and having at most two isolated vertices.

## 3. The first edge at order $q+2$

Assume that neither the single edge is accepted nor the complete graph minus an edge rejected. Otherwise the property is an OR or an AND by symmetry and monotonicity. Fix the first queried edge, and let $D_i$ be the graph on its endpoints with $i$ edges. Put
$$
    a_i=P(K_q+D_i),\qquad b_i=P(\overline K_q*D_i)
$$
where $+$ denotes disjoint union and $*$ complete join. A tree saving one query forces
$$
                  a_0=a_1,\qquad b_0=b_1,\qquad a_0+b_0=1 .             \tag{2}
$$

Indeed, on the remaining vertices use translations of $\mathbb F_q$ and multiplication by a generator of $\mathbb F_q^\times$. At odd $q$ let this generator simultaneously swap the two endpoints. Its order is even, so translations still form a normal subgroup with cyclic quotient. At even $q$ use an independent swap, included in the normal 2-subgroup along with the translations. The two free orbits are all internal pairs of the field and the complete cross. On each prefix $i$ the two extremal assignments give different answers. Thus (1) requires $a_i+b_i=1$. Monotonicity in $i$ forces (2). When $M$ is accepted we have $a_1=1$, which proves the example. In the exceptional OR case the example is immediate and in the AND case its hypotheses fail.

## 4. Orders with two prime factors

Let $n=pq$ with distinct primes and suppose $P(C_n)=1$. Form $q$ equal cells labelled by $\mathbb F_p$, with independent additive translations inside them. Rotate the cells in a cycle, multiplying by a primitive field element on wrapping around. The $q$th power acts simultaneously by that multiplier. Thus there is one internal orbit consisting of $qK_p$. Each cross orbit is a cyclic distance on the prime number $q$ of cells with all edges on each link. It contains a spanning cycle. For $q>2$ go around the cell cycle $p$ times, using one new vertex per cell on each lap. For $q=2$ use $K_{p,p}$. This group has normal translation subgroup of prime-power order and cyclic quotient. Hence (1) forces $qK_p$ rejected, since otherwise only the empty input is rejected. Interchange $p,q$ to force $pK_q$ rejected as well.

Next apply (1) to regular cyclic translation on $n$ points. A difference of order $n$ already supplies a spanning cycle. If no such difference occurs but differences of both prime orders occur, their edges include a spanning cycle in the Cartesian product of the two cyclic factors. To see this explicitly, take $p\ge3$ as the row length. In consecutive rows splice their row cycles along the same horizontal edge by deleting its two copies and joining corresponding ends vertically. Alternate two distinct horizontal edges in consecutive splices, so the next required edge is still present. This works also with just two rows.

Every other invariant graph is contained in $qK_p$ or $pK_q$ and is rejected. The two families are full simplices on the differences of the respective prime orders, each nonempty, with only the empty assignment in common. Their signed sum is $0+0-1=-1$, a contradiction. For equal primes the affine field action on $p^2$ vertices is already transitive on unordered pairs and gives the conclusion directly.

In fact the same proof works when $P$ merely accepts every connected circulant of order $pq$. The graphs from the cell rotations can be labelled as circulants by indexing vertices modulo $pq$ and taking the cells modulo $q$.

## 5. Nearly spanning bipartite witnesses

For any prime power divisor $q\ge2$ of $n$, use $n/q$ cells of size $q$, independent field translations, and the same twisted rotation as in Section 4. In each edge orbit one can find $n/q$ vertex-disjoint copies of $K_{h,h}$ with $h=\lfloor q/2\rfloor$.

For the internal orbit split each clique into halves. For a cross orbit the cell graph is a union of cycles or disjoint links. In a cycle assign one half of a cell to each of its two incident links. In a two-cell component take two disjoint copies of $K_{h,h}$ between the cells. Each orbit consequently contains a matching of size $(n/q)h$. Acceptance of this matching, or a smaller one, suffices by (1).

More generally let $F$ be a bipartite graph with no isolated vertices and component orders at most $d\le h$. It suffices that
$$
             |V(F)|\le (n/q)(2h-3d).
$$
Indeed pack components successively into a copy of $K_{h,h}$ while there is space. Orient the larger color class toward the less occupied side. The imbalance stays at most $d$. If a component fails to fit, the fuller side has fewer than $d$ vacancies and the other fewer than $2d$, so more than $2h-3d$ vertices have already been packed. Start a new copy. The bound ensures success, so acceptance of $F$ padded to order $n$ forces evasiveness.

Choose the largest prime power divisor $q$. Then $n$ divides $\operatorname{lcm}(1,\ldots,q)$, whose logarithm is at most $2q$ for all sufficiently large $q$ by the prime number theorem. Thus $q\ge(\log n)/2$ for all sufficiently large orders. In particular, acceptance of a matching with $\lfloor n/2-n/\log n\rfloor$ edges suffices. Components with $d=o(\log n)$ allow the order of $F$ to approach $n$ with a relative loss $O((d+1)/\log n)$.

## 6. Linear forests on almost all vertices

Here we use two sides, but test the **union** of a nonempty orbit on each side. This makes a difference when a single side is too small to hold the prescribed witness.

We recall the splitting argument from [the earlier linear-forest criterion](../EvasivenessBeyondHomomorphisms/Forests.md). For an absolute small $c>0$ and all sufficiently large $n$ there are integers $a,b$ summing to $n$, each within $n^{1-2c}$ of $n/2$, and a group with a normal 2-subgroup and cyclic quotient having the following orbits.

1. There is one complete cross orbit.
2. Each internal orbit on either side supplies a partition of that side into paths on at least $n^{3c}$ vertices.

For clarity, put $z=n^{3c}$, take $B=1$ for even $n$ and otherwise the least power of two at least $z$. Choose $t$ with $|Bt-n/2|\le n^{1-2c}$ so $t,a=n-Bt$ are coprime and have no prime factor at most $z$. The two-residue-class lower sieve in the cited criterion gives $\gg L/(\log z)^2$ choices avoiding all those factors in an interval of length $L\gg n^{1-5c}$, since only one residue is forbidden at two and $c$ can be taken small enough for the fixed sieve exponent. Discard the $O((L/z+1)\log n)$ choices with a common factor above $z$, by summing over the prime factors of $n$. Put $b=Bt$. Rotate the $a$ points cyclically and simultaneously rotate the $t$ cells of size $B$ on the other side. For $B>1$ include independent field translations in each cell and multiply by a primitive element on wraparound. Otherwise these steps are unnecessary. Coprimality gives the cross orbit. Each cyclic distance on the $a$ points or the $t$ cells gives cycles of length greater than $z$. In cycles of cells traverse the cycle repeatedly with fresh vertices, then delete one edge. The within-cell orbit, if present, consists of cliques of size $B$. These verify both assertions.

Now suppose $P$ rejects $K_{\lceil n/2+n^{1-c}\rceil}$ and accepts a linear forest on at most $n-n^{1-c}$ nonisolated vertices with each path of order at most $n^c$. The complete cross contains such a forest by alternating across the sides along one path of order $2\min(a,b)$. If each side has a nonempty internal choice then select one orbit from each. The union accommodates the forest along its partition into at most $n^{1-3c}$ paths. Packing the desired paths consecutively wastes fewer than $n^c$ vertices per available path before progressing to the next one. The total loss is at most $n^{1-2c}$, which fits the slack.

With no cross and only one side present, the graph is rejected by the clique hypothesis. Thus rejection is exactly the union of the two full internal simplices with only the empty assignment in common. Its signed sum is $-1$. This proves the claim by (1).

### Closing the middle interval for a single forbidden forest

If $v$ counts the nonisolated vertices in the containment problem, the clique condition is automatic when $v>\lceil n/2+n^{1-c}\rceil$. If $v\le n/2-n^{1-c}$ the same two-sided action works since every individual orbit already accommodates the entire forest, as in the earlier criterion. A third side deals with all remaining $v$.

More generally suppose
$$
              n/2-n^{1-c}<v\le \lceil n/2+n^{1-c}\rceil
$$
and suppose only that $P$ accepts the forest and rejects $K_{\lceil n/3+n^{1-c}\rceil}$. This last condition is automatic for the individual containment question. We obtain three sides of sizes $Bt,u,w$ within $2n^{1-2c}$ of $n/3$, where $t,u,w$ are pairwise coprime and have no prime factors up to $z$. Here take $B=1$ for **odd** $n$ and for even $n$ take the least power of two at least $z$.

First select $t$ in $|Bt-n/3|\le n^{1-2c}$ by the same sieve with just the zero residue excluded for each small prime. Then choose $u$ in $|u-n/3|\le n^{1-2c}$ with $u,w=n-Bt-u$ both avoiding the small primes. Since $n-Bt$ is even, two again excludes only one residue class. Discard values for which a prime above $z$ dividing $t$ divides $u$ or $w$, or one dividing $n-Bt$ divides $u$. As before these exclusions cost only $O((L'/z+1)\log n)$ choices in an interval of length $L'$, negligible for sufficiently large $n$. This ensures pairwise coprimality.

Use simultaneous rotation on all three sides with the same field action on the first when $B>1$. There is one complete cross orbit for each pair of sides, and the internal path partitions work as before. Every cross orbit alone or two nonempty internal sides suffice to contain the forest, since $2n/3-O(n^{1-2c})>v+n^{1-2c}$ for large $n$. Rejection is now the union of **three** full simplices meeting pairwise only at the empty face. The signed sum is $-2$, completing the proof.

The same reasoning applies whenever a property accepts one such witness and cannot hold on a graph with all its edges confined to any one side. For instance it treats containment of any member of a varying family of linear forests, ignoring members of order above $n-n^{1-c}$ or those with long paths provided the member minimizing nonisolated support still satisfies the stated bounds. Other additional witnesses can even be arbitrary graphs with no smaller nonisolated support.
