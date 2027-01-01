# Hidden chains of invariant partitions with large Sylow loss

Use colored graphs or fixed-arity relation tables on $n$ points with explicit input length $N\ge n$. Colors give named sets. Write $G$ for the full automorphism group. Logs are binary, size conventions invariant, and constants fixed in advance. Put
$$
 L=\lceil\log(N+2)\rceil,\qquad w=A\lceil\sqrt L\rceil,\qquad W=2^w
$$
for a positive integer $A$. Fix a polynomial cap $B=(N+2)^a$.

## 1. A promise without any Sylow condition

For a group $J$ transitive on each named set $X$, consider chains of $J$-invariant equivalences on $X$ including equality and the universal relation. They give rooted trees with the individual parts as nodes and points as leaves. The width of an interval is the number of finer parts per coarser part, constant by transitivity. Successive widths multiply to $|X|$. Call a chain short if it has at most
$$
             2+4\lfloor\log |X|/w\rfloor
$$
strict steps. Let $b(J)$ be the product over the named sets of the numbers of short chains. A singleton contributes one.

**Theorem 1.** Suppose $G$ is transitive on each named set, $b(G)\le B$, and on each set some $G$-invariant chain has all successive widths at most $W$. Then a polynomial-time transducer has exactly one successful word returning generators for $G$. On pairs satisfying the promise one obtains a canonical representative of each, comparison in promise $\mathsf{UP}\cap\mathsf{coUP}$ and the exact comparison count. With the promise only on the source, positive comparison is in promise UP.

For boundedly many named sets, $2^{O(\sqrt L)}$ invariant partitions per set suffice for the chain bound with a suitable cap, since there are $O(1+\sqrt L)$ steps. Polynomially many maximal chains per set also suffice. Each has at most $\log |X|$ steps and every chain extends to one.

**Compression.** In any chain mark all steps of width greater than $W$. Leave each marked step alone. In each intervening run combine steps from the beginning until their product reaches or exceeds $W$, then start again. Keep the final remainder if nonempty. Every combined width is at most $W^2$. The number of marked steps plus completed batches is at most $\lfloor\log |X|/w\rfloor$. There is at most one remainder per run, so the resulting chain is short.

**Proof.** Guess $H\le G$ encoded as the table of least permutations for each next point image at successive prefix stabilizers, with blanks for absent images. Check the permutations, regenerate the table from their group by stabilizer chains and greedy coset minimization, and check equality. The table generates by cancellation and has only one encoding by [standard permutation algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). Check transitivity on each set.

List invariant partitions on each set, starting from equality and adjoining one point pair at a time, closing under equivalence and the generators. Every invariant equivalence occurs by adjoining pairs inside it. With duplicates suppressed there is polynomial work per partition. Reject past the cap, since every partition occurs in a short chain. List short chains by successive choices of comparable partitions, keeping room to append the final endpoint. Every visited prefix extends, giving polynomial overhead per chain. Reject if $b(H)>B$. Try the Cartesian product of the lists.

For each family of chains of widths at most $W^2$ compute all automorphisms respecting its forest, and require that they lie in $H$. Take the product of the rooted tree groups, with roots named separately. Local child interchanges using equal ordered models give generators. All composition factors embed in $S_{W^2}$ by the successive child actions. Intersect with the relations using the string theorem of [Ye, Chu and Lin, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf) as used by [Ye, Chapters 2 and 22](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Encode relations as strings on tagged tuple domains. The time is polynomial since $\log^2(W^2+2)=O(L)$. These are external manuscript inputs. The same algorithms permit transport in a forest comparison coset and canonization in an ordered forest model.

The full table passes on the promise. Every passing subgroup preserves all $G$-invariant partitions. Its search therefore includes a compressed true forest, whose preserving automorphisms comprise all of $G$. This forces $H=G$. The transducer guesses no forest. For canonization take the least canonical image over the nonempty list of bounded-width forests from the recovered group. The list is carried as a set by comparisons and every image really is a copy. Equality decides comparison and the count is then the group order or zero. With just the source promise guess the least isomorphism modulo its recovered group and verify by greedy minimization. $\square$

## 2. A total test allowing large alternating intervals

In Section 2 only take $w=A\lceil L^{1/3}\rceil$, redefining $W$ and $b$ accordingly. Use the larger cutoff $2^{2A\lceil\sqrt L\rceil}$ in test 2 alone. Fix a prime $p$. Define the following conditions on the full group $J=G$. The verifier will initially apply them to a proposed $H$.

1. Require transitivity on each named set and $b(J)\le B$.
2. Take a Sylow $p$-subgroup $S$ in $J$ by [Kantor's algorithm](https://doi.org/10.1016/0022-0000(85)90052-2). On each named set take its orbits as branches. On each transitive nonsingleton orbit use the orbits of the central elements killed by $p$ in the induced group as fibers and repeat on the quotient, putting all points of each fiber as children of its node. Require maximum branching at most $2^{2A\lceil\sqrt L\rceil}$. This forest is intrinsic to $S$. The conjugate choice of Sylow subgroup does not affect the test.
3. For each strictly nested pair of $J$-invariant equivalences in one named set let $C$ be a coarser part with $c$ finer parts and $D_J$ the induced action of $J_C$ on those parts. When $c>W$ require either
$$
          |D_J|>2^{K\lceil\sqrt c\rceil\lceil\log(2c)\rceil}
$$
for a sufficiently large fixed absolute $K$, or an invariant test exhibiting a proper nontrivial equivalence on the finer parts preserved by every automorphism fixing $C$ setwise and permuting its finer parts.

For a concrete invariant test take graphs on the finer parts joining pairs by prescribed edge counts between the parts in the original graph. Use connected components whenever their partition is proper and nontrivial. More generally use any fixed polynomial list of polynomial-time invariant relations for this interval with the same component test. The relation cannot depend on choices in a guessed generating list.

**Theorem 2.** These three conditions on the full group define a language in UP. On this domain the full group, canonical representative and exact comparison count can be obtained unambiguously. Comparison and noncomparison with membership of both inputs required are total UP languages.

### Forcing the Sylow subgroup

Run the table and chain budget checks and all three tests on $H$. The central subgroup in test 2 is nontrivial on a nonsingleton transitive $p$-orbit and acts freely, since a central element fixing a point fixes its orbit. Its elements are found by trying the image of one point, propagating by generators and checking membership, commutation and the power. Every normalizer element in the named product preserves the forest. Check that every automorphism preserving this forest belongs to $H$ by the same string algorithm. Hence $N_G(S)\le H$. If $S$ were properly contained in a larger $p$-subgroup of $G$, its normalizer there would be larger than $S$ by the normalizer condition. This contradicts maximality in $H$.

When $S$ itself is transitive on each named set, polynomially many of its invariant partitions bound these fiber sizes by $2^{O(\sqrt L)}$ at fixed $p$. If a fiber has size $p^e$, all subspaces of the central elementary abelian group of rank $e$ give distinct invariant orbit partitions by freeness. They pull back to the original set. Graphs of linear maps between complementary spaces of dimensions $\lfloor e/2\rfloor$ and $\lceil e/2\rceil$ give $p^{\lfloor e^2/4\rfloor}$ such partitions.

### A true forest in the list

Take a maximal chain of $G$-invariant equivalences on each named set. Each consecutive interval gives a primitive action of $G_C$ on children. Otherwise an intermediate system transports across translates of $C$ to a new invariant equivalence. These chains are $H$-invariant. At width $c>W$ test 3 forces $D_G\ge A_c$. Indeed the component witness contradicts primitivity, while $|D_H|\le |D_G|$. By [Maróti's primitive group theorem](https://www.renyi.hu/~maroti/primitive.pdf#page=2), apart from bounded exceptions and the case $\log |D_G|=O(\log^2(2c))$, the action embeds in $S_m\wr S_j$ on $j$-tuples of $k$-subsets of $m$ letters, with $A_m^j$ contained in the group. In nonnatural cases $jm=O(\sqrt c)$ by $k\ge2$ for $j=1$ taking $k\le m/2$, or $c\ge m^j$ for $j\ge2$. Thus the threshold bounds every nongiant order. Choose $K$ to absorb small degrees as well.

Compress retaining marked intervals. The true compressed forest occurs among the short chains tested on $H$. Every node of width greater than $W^2$ has full induced action containing the alternating group and width at least five.

### Final check

Use the group generation theorem of [Trees, Section 1](../GraphSylowTransport/Trees.md) and [Recovery, Sections 2–6](../GraphSylowTransport/Recovery.md). The precise input we use is a fixed explicit forest, generators of a Sylow $p$-subgroup of its full preserving automorphism group $P$ on the given table, and a bound $u$ on each local loss in $P$. Here the loss at a node $v$ with $c$ children is $v_p(c!)-v_p(|P(v)|)$ where $P(v)$ is the induced group of the node stabilizer. For $\log^3(2p(u+1))=O(L)$ those results compute $P$ in polynomial time, using the string manuscript inputs above. Named roots can either be handled separately in the forest construction or joined by a fixed auxiliary tree with distinguished children and binary branching.

Try every short forest of $H$. It is preserved by $H$, so $H\le P\le G$ and $S$ is Sylow in $P$. Compute the local losses using the images of $S_v$ instead. If all are at most
$$
                  u=W^2+1+\lceil\log n\rceil,
$$
apply that theorem and require $P\le H$. This is safe since the measured losses dominate the actual ones and $\log^3(2p(u+1))=O(L)$.

On the true compressed forest $P=G$. At a node with at most $W^2$ children the trivial factorial bound suffices. At every larger node the true loss is at most one since $A_c\le D_G$. Replacing $G_v$ by $S_v$ adds at most $\log n$ because
$$
           v_p([G_v:S_v])=\log_p |Sv|-v_p(|Gv|)\le\log n
$$
by orbit-stabilizer, and indices in images divide the original index. Thus this forest is tested, forcing $G=H$. Conversely the full table passes whenever the three hypotheses hold, since every group computed inside the verifier consists of genuine automorphisms.

For canonization take the ordered forest model of test 2. Any comparison can be adjusted by a target automorphism to conjugate the chosen Sylow subgroups, so canonizing inside the forest group gives the same result on isomorphic objects. Equality implies isomorphism since each output is a genuine copy. This proves Theorem 2. $\square$

### Example for the first theorem

The conditions of Theorem 1 allow arbitrary powers of a prime in a transitive degree. On the leaves of a complete rooted tree of prime branching $r$ color each pair by the depth of its least common ancestor. Then every partition by depth is invariant, and these are the only invariant equivalences. Indeed a related pair of distinct leaves forces every pair at that same depth by transitivity on such pairs, and transitivity of the equivalence then joins all leaves in the corresponding subtrees. Choose the shallowest occurring depth. To get a sparse group instead, color ordered pairs on a cyclic group of order $r^j$ by their differences. The group is regular cyclic and its invariant partitions correspond to subgroups, one at each depth. Its full-set loss at $r$ is $v_r((r^j)!)-j$, unbounded even for fixed $r$. In both cases there is just one maximal chain. These examples illustrate the parameters on easy objects. The arguments do not bound the chain count or force a suitable true chain on arbitrary inputs.
