# Alternating quotients with an odd-order kernel

Let $g_o(n)$ be the least order of a finite simple undirected graph whose full automorphism group maps onto $A_n$ with kernel of odd order. Write $b_o(n)$ for the corresponding minimum over structures with arbitrary unary and binary relations, allowing ordered pairs. Put

$$
s=\lfloor n/2\rfloor,\qquad B=\binom ns,\qquad D=2^n-2n-2.
$$

**Theorem.** For all sufficiently large $n$ the proposed exact values are

| $n\bmod 4$ | $b_o(n)$ | $g_o(n)$ |
| --- | --- | --- |
| 0 | $D$ | $D$ |
| 1 | $D$ | $D$ |
| 2 | $D+B$ | $D+B$ |
| 3 | $D$ | $D+2B$ |

The constructions have full group $A_n$ itself. In particular both minima are $(1+o(1))2^n$. The odd-order assumption rules out the central binomial scale. The lower bound comes from charging **every** subset size from two up to the middle. An orientation reversal above a missing size would give a forbidden automorphism in the kernel.

The question about odd kernels is from [Ganz, *Alternating quotients of graph automorphism groups*, Questions](https://hexagonmath.org/pdf/2612.09928v1), denoted by [G]. We use the support and orientation framework and the consistency theorem of that paper. We give the group arguments that change at this larger budget below.

**Comparison requiring review.** For trivial kernel, [G, p. 2] and [Babai, §16](https://arxiv.org/pdf/2110.08492) report a lower bound of $2^n-n-2$ attributed to [Liebeck](https://doi.org/10.1112/plms/s3-47.2.337). In residues zero and one our explicit graphs have $n$ fewer vertices than that quoted bound. The difference is material for the exact statement. Section 6 gives a direct check using ordered pairs without an extra layer of letters. We have not verified the wording in the original 1983 paper and make no claim about the source of this discrepancy. The asymptotic conclusion is unaffected.

## 1. Lifting through odd kernels

Write $L=[n]$, and for $S\subseteq L$ put $A(S)=\operatorname{Alt}(L\setminus S)$, acting trivially on $S$. All groups are finite. We use the following observation repeatedly. If a group surjects onto a perfect group and finitely many normal subgroups each surject, their intersection surjects. For two use their commutator subgroup, then induct.

**Lemma.** For sufficiently large $m$, a faithful permutation group of degree less than $3^{m-2}$ cannot surject onto $A_m$ with a transitive odd-order kernel.

Suppose otherwise and take the least counterexample degree for this $m$, writing $G$ for the group and $K$ for the kernel. If there is a nontrivial block system, let $H$ be the kernel of its action. If $H\le K$, pass to the faithful block action and use minimality. Otherwise $H$ maps onto $A_m$. On the $(K\cap H)$-orbits the actions of $K$ and $H$ commute, and $K$ is transitive. Thus the image of $H$ is semiregular, since a centralizing permutation fixing a point fixes all points. This image is a quotient of $A_m$ and there are fewer than $|A_m|$ orbits, so it is trivial. Consequently $K\cap H$ is transitive on each $H$-orbit. The kernel of the action of $H$ on at least one such orbit lies in $K\cap H$, since otherwise the intersection observation contradicts faithfulness. This orbit gives a smaller counterexample.

In the primitive case take a minimal nontrivial normal subgroup of $G$ inside $K$. It is elementary abelian by the odd-order theorem of Feit and Thompson, and regular since it is abelian and transitive. Write its order as $p^e$ with $p$ odd. The point stabilizer embeds by conjugation into $\operatorname{GL}(e,p)$ and still surjects onto $A_m$. We use the linear group bound $e\ge m-2$ as in [Babai, Lemma 8.2.4, Case 1](https://arxiv.org/pdf/1512.03547#page=61), citing Babai, Pálfy and Saxl, Proposition 1.22. This contradicts the degree bound. $\square$

Suppose a group $G^*$ as in the theorem acts on $M$ points, with $M$ less than the proposed minimum for the problem at hand. Hence $M\le 2^{n+1}$ for large $n$. Fix the given quotient and choose an inclusion-minimal subgroup $G$ still surjecting. Let $K^*$ and $K$ be the respective kernels. Call the kernel orbits fibres, using “original” for $G^*$ and “refined” for $G$. For both actions $A_n$ acts faithfully on the fibres. Otherwise it fixes every fibre by simplicity, and some fibre action still has the quotient by the intersection observation applied to the pointwise kernels. This contradicts the lemma on that fibre.

## 2. Labels

For either group the stabilizer $D_i\le A_n$ of a fibre $i$ has one of two descriptions.

* It preserves a unique subset $S$ of size strictly less than $n/2$ for which $A(S)\le D_i$. This is an ordinary label, or support.
* When $n=2s$ it preserves a partition into halves $J=\{S,S^c\}$ and contains $P_J=\operatorname{Alt}(S)\times\operatorname{Alt}(S^c)$. This is a partition label.

Here is a proof at our budget. A proper primitive stabilizer is excluded by Bochert's factorial index bound, as in the small-index results of [Dixon and Mortimer, *Permutation Groups*](https://doi.org/10.1007/978-1-4612-0731-3). A transitive imprimitive stabilizer with $\ell$ blocks of size $t$ has index at least $n!/(t!^\ell\ell!)$. For $\ell\ge3$ this exceeds $2^{n+1}$ eventually, uniformly. Indeed it is at least $(\sqrt{\ell}/e)^n$ using $t\ge2$, and for each fixed remaining $\ell$ it is $\ell^{n-o(n)}$ by Stirling. Two blocks give a partition into halves.

For an intransitive stabilizer without a majority orbit, apart from two equal halves, the product of the orbit factorials is at most $s!^2$ in odd degree and $s!(s-1)!$ in even degree. This follows by concentrating the parts subject to the size bound. The index is at least $n!$ divided by twice this product, which exceeds our budget. For a majority orbit of size $h=n-a$ with $1\le a<n/2$, the projection to that orbit contains $\operatorname{Alt}(h)$. Indeed otherwise the preceding transitive bounds on $h$ letters, including the two-block index, give index at least $\binom h{\lfloor h/2\rfloor}/2$ in the symmetric group. Thus the index of $D_i$ in $A_n$ is at least

$$
\tfrac14\binom na\binom h{\lfloor h/2\rfloor}.
$$

This exceeds the budget, since $\binom na2^{-a}\ge n/2$ for large $n$ by log concavity and the endpoint values. The pointwise stabilizer of the other $a$ letters projects onto a normal subgroup containing $\operatorname{Alt}(h)$, since a trivial projection would force the entire group to have order at most $a!$ and every nontrivial normal subgroup of the projection contains $\operatorname{Alt}(h)$. This gives the ordinary label. The full group has empty support.

For a partition label the relative index inside its stabilizer is at most $2M/B=O(\sqrt n)$. Both alternating factors act trivially on these cosets by simplicity and order, proving the claimed inclusion. They preserve no other partition into halves since each factor must fix both halves individually. The majority orbit likewise determines the ordinary label uniquely. Thus all labels are equivariant.

For an ordinary fibre on support $S$ of size $j$, the preimage of $A(S)$ induces on it exactly the group induced by the kernel. Indeed the fibre has size at most

$$
M/\binom nj\le 2^{n+1-j}<3^{n-j-2},
$$

where $\binom nj\ge2^j$ by choosing from disjoint pairs. The pointwise stabilizer of the fibre inside that preimage maps onto $A(S)$. Otherwise its image is trivial by simplicity, contradicting the lemma on the induced action. We refer to this as pointwise lifting.

A refined ordinary support contains the corresponding original support and cannot refine a partition label. This follows because the alternating group on its complement preserves the original label, and that complement has more than half the letters. A refined partition refines only the same partition or an empty support by the two alternating factors. There exists a nonempty original support or an original partition by faithfulness on the original fibres. On the orbit of such labels the symmetric action is faithful, since it is faithful on $A_n$ and the centralizer of $A_n$ is trivial.

## 3. Compatibility for small supports and independence for large ones

All labels in the constructions below are refined. Let $\sigma$ be odd. For each ordinary fibre $i$ with support $S_i$, define its target $\sigma i$ by any even permutation agreeing with $\sigma$ on $S_i$. This is independent of the choice by Section 2, and gives an action by equivariance.

**Small supports.** On ordinary fibres with $|S_i|\le d$ and $2d\le n-5$, one may choose bijections $i\to\sigma i$ such that on each pair of these fibres a single member of $G$ realizes the two maps and agrees with $\sigma$ on both supports in the quotient. We recall the application of [G, Theorem 3.2] because the degree budget here is larger.

For $|T|\le2d$, every element of $A(T)$ lifts fixing pointwise all fibres supported inside $T$. Indeed each individual pointwise stabilizer in the preimage of $A(T)$ is normal there and surjects by pointwise lifting, so their intersection surjects by perfectness. Write $H_i$ for the permutation group induced by $K$ on $i$. Fix a reference restriction $v_i$ of a lift on $S_i$. The choices on this fibre are $v_i\circ h_i$ for $h_i\in H_i$. For a pair the allowed choices of variables form a left coset of the joint image of $K$ on the two fibres. Take a lift on the union and use the preceding simultaneous lifting to remove any difference fixing that union. For every even permutation fixing $T$ pointwise the simultaneous lift transports all the joint images by conjugation and acts trivially on variables supported in $T$. These are precisely the homogeneous lifts required in [G, Theorem 3.2]. On at most $2d+2$ letters a single even completion works throughout. That theorem gives a solution on all small supports.

**Large labels.** The size of a label means the smaller block size, hence $s$ for a partition. We use cutoffs such that every label called large has size at least three, and the total number of points above each such label of size $j$ satisfies

* $O(\sqrt n)$ if $j>n/8$,
* at most two otherwise.

On each large label both block alternating groups fix the refined fibres individually and every element of either factor lifts fixing all points over the label. Indeed when $j>n/8$ the pointwise kernel of this action in the preimage of the factor must surject by simplicity and order. Otherwise a group on $O(\sqrt n)$ points would have that factor as a quotient. For $j\le n/8$ the kernel $K$ acts trivially on at most two points by odd order, and the two alternating groups have no nontrivial action on two points.

**Independence.** For two different labels, with the larger one large (either in a tie), the image of $K$ on any two corresponding fibres is $H_i\times H_j$.

Otherwise quotienting each coordinate by the elements occurring with identity on the other side gives an isomorphic nontrivial quotient on the two sides, with agreeing maps from $K$. This quotient is solvable by odd order. Composing with a simple abelian quotient gives a nonzero character $\chi:K\to C_p$ factoring through both fibre actions.

Conjugation acts on these characters through $A_n$. Both alternating groups on the blocks of the large label fix $\chi$ by pointwise lifting on that label. For an ordinary second label $T$, $A(T)$ also fixes it. For another partition both block alternating groups fix it. These groups generate $A_n$. Indeed the complement of the smaller ordinary support meets both blocks of the larger label by size and distinctness, and two different equal partitions cross. Alternating groups on intersecting sets of size at least three generate the alternating group on their union. For an overlap of two letters this follows by adding one new letter at a time using three-cycles. For an overlap of one, conjugate a cycle with two letters on one side and the shared letter by a cycle on the other side moving the shared letter, then apply the first case.

Consequently $G/\ker\chi$ is a central extension of $A_n$ by $C_p$. It splits over every alternating subgroup supported on at most eight letters. Translate the large label so one of its blocks contains all these letters. By invariance the character factors through the translated fibre. The pointwise stabilizer over the small alternating subgroup surjects and intersects $K$ inside $\ker\chi$, giving a section.

Here is a presentation argument for the global splitting. With $t_i=(i,i+1)$, $1\le i<n$, the generators $x_i=t_1t_i$ present $A_n$ with $x_1=1$ and

$$
(x_i^{-1}x_j)^{m_{ij}}=(x_ix_j^{-1})^{m_{ij}}=1\qquad(i\ne j)
$$

where $m_{ij}=3$ for adjacent indices and two otherwise. In fact simultaneous inversion of the generators preserves these relations. Adjoin an involution $z$ acting by this automorphism. The elements $zx_i$ satisfy the adjacent-transposition presentation of $S_n$ and generate the extension. This bounds the presented group's order by $n!/2$, giving equality by the natural surjection. Now lift each $x_i$ by a section on any six letters containing $1,2,i,i+1$. Sections there are unique by perfectness and centrality. Two such choices differing by one letter agree by restriction from their union. Connectivity by exchanges gives independence of the choice. Each relation holds in a common six-letter set. This proves the splitting, contradicting minimality of $G$ by taking the preimage of the section. Independence follows.

## 4. The middle layer

Call the labels of sizes $s-1,s$ large in odd degree, and those of sizes $s-2,s-1,s$ large in even degree. They satisfy Section 3 by dividing $M\le2^{n+1}$ by the number of labels of the given type, of order $2^n/\sqrt n$. On the remaining supports apply small-support compatibility with $d=s-2$ in odd degree or $d=s-3$ in even degree.

On each large ordinary label take a single lift of an even completion of $\sigma$ there, acting on all points over the label. For different ordinary labels with one large member, if at least two letters are left outside the union, lift an even completion on the union and adjust the point images independently by Section 3. On a single large label the chosen lift witnesses every pair. Throughout, a permutation realizing each pair by a group element preserves the structure. For undirected graphs realization in reverse order also suffices. Any such permutation acting on the original labels as $\sigma$ is impossible by faithfulness in Section 2.

For $n=2s+1$ only disjoint $s$-sets remain. On the fibres over each $s$-set the stabilizer action factors through the common sign on its two blocks by Section 3. Thus a fibre orbit gives one fibre per support, called plain, or two identified equivariantly with the two orientations, by the sign stabilizer. If either fibre is plain, correct parity inside that set and adjust both points independently. Hence an oriented orbit is necessary, costing at least $2B$. In the undirected case with $s$ odd at least two such orbits are necessary. If there were just one, exchange two disjoint supports by mutually inverse bijections matching their given orientations and fix the remaining letter. This is odd since $s$ is odd. Composing with $\sigma$ realizes the fibre images in reverse order by an even permutation, and independence realizes the two point images. This would again be impossible. Thus this case costs at least $4B$.

For $n=2s$ consider on each partition a product of two transpositions, one in each half. Its action on the fibres is independent of the transpositions by Section 3. If it were trivial, all even permutations preserving both halves individually would act trivially there. On each partition use a lift of $\sigma$ corrected to even by a transposition in one half. For distinct partitions correct in a common cell of size at least two. Against an ordinary support correct inside one half outside that support. The resulting fibre images agree and independence gives witnesses. By Section 2 these actions induce $\sigma$ on original labels, a contradiction. So the double transposition acts nontrivially. At least two fibres over each partition are necessary, costing $B$. If $s$ is odd, an even exchange of halves obtained by composing $s$ disjoint swaps with a transposition in one half squares to such a double transposition. Its action has order four since the double transposition has order two. This requires at least four fibres per partition, costing $2B$.

In every case we have forced a nontrivial action of a double transposition on fibres of size-$s$ labels. Denote the proved cost of this middle layer by $T$. These four costs give exactly the claimed minima on adding $2\sum_{j=2}^{s-1}\binom nj$.

## 5. Descending through every size

Induct downwards from $k=s-1$ to $k=2$. Suppose every ordinary size $j$ strictly between $k$ and $s$ already costs at least $2\binom nj$ points. At each step the total number of points per size-$k$ support, taking zero for an absent layer, is at most

$$
2\sum_{a=2}^k\binom na\bigg/\binom nk
$$

by subtracting the larger costs from our assumed budget. This ratio is $O(\sqrt n)$ uniformly. Indeed the ratio of a term $h$ steps below the top to the top is a product of $h$ consecutive ratios, each increasing with $k$ for the same offset. It suffices to bound the sum at $k=s$, using $2^n/B=O(\sqrt n)$. For $k\le n/8$ each consecutive ratio is at most $1/7$, so the displayed bound is less than three. The same estimates continue to hold for all previously treated layers.

Suppose size $k$ costs less than $2\binom nk$. Thus either the layer is absent or there is exactly one point per support. Call all labels of size greater than $k$ large, so Section 3 applies. For each large label take one lift of a double transposition, one transposition in each block, and use that lift on all points over this label. Fix all points of sizes at most $k$. Denote the resulting permutation by $u$.

We show $u\in G^*$. On one large label all pairs are witnessed by its lift. For two different large labels choose a diagonal or antidiagonal of their two-by-two intersection table with both entries at least two. Such a matching exists since each row and column has sum at least three and so contains an entry at least two. Transpose two letters inside each of the matched cells. This realizes the required fibre action on both labels by Section 3. Against a support of size below $k$, both large blocks contain at least two letters outside it. Use transpositions there to fix the smaller support pointwise. Against a support of size $k$, choose in each large block two letters on the same side of the smaller support. This preserves that support setwise, which suffices since it has a single point. Independent kernel corrections in Section 3 realize every prescribed pair.

This permutation preserves every original label. On a large refined label both block alternating groups fix each refined fibre, hence its containing original fibre. An original ordinary support there must be a union of blocks. For an original partition the factors fix the two halves individually, since both block sizes are at least three and alternating groups are generated by three-cycles. Thus these halves must themselves be unions of blocks. The selected double transposition preserves all such labels. All other points were fixed. Consequently $u\in K^*$ by faithfulness on original labels. But $u$ permutes the refined fibres with order two, by the nontrivial middle action of Section 4 and the fact that every chosen quotient element squares to the identity. This contradicts odd order of $K^*$.

This proves the induction step. At the end all required costs have been charged and the assumed budget is impossible.

## 6. Constructions without point vertices

Use signed orderings modulo the alternating sign rule for orientations, with wedge denoting concatenation on disjoint sets. Fix an orientation $\lambda$ of $L$. For $p$ in the support of $u$, the deletion $D_pu$ is the unique orientation with $p\wedge D_pu=u$. This convention commutes with all relabellings.

**Common part.** Take both orientations of every $j$-set for $2\le j\le s-1$. Join each orientation of size at least three to its one-letter deletions. On size two, identify orientations with ordered pairs. Join two distinct pairs if they have the same first coordinate or are reverses of one another.

The induced graph on ordered pairs has full group $S_n$. The rows of constant first coordinate are cliques of size $n-1$. Edges between different rows are a matching and lie in no triangle in this induced graph, so the rows are recovered. Between rows $i,j$ the unique edge has ends $(i,j),(j,i)$, determining all vertices from the row permutation. Conversely every letter permutation acts. Once the levels are distinguished, induction forces the same natural transport at every ordinary oriented level. The union of the deletion supports gives the support, and the two signs have different deletions at each fixed letter.

In each construction the ordered-pair vertices have degree $(n-2)+1+(n-2)=2n-3$. The first two terms count the row and reversal neighbors. The last counts extensions by one letter, with exactly one orientation per extension. We check that this degree is unique to the base. Then the level $j$ is determined by distance $j-2$ to that base, since edges change the level by at most one and every vertex has a deletion path. Unless otherwise specified the intermediate degrees are $j+(n-j)=n$.

### Odd degree

For $n=2s+1$ and $s$ even, add the ordinary oriented level $s$ with deletion edges. Join disjoint top supports with orientations $u,v$ when

$$
u\wedge v\wedge p=\lambda
$$

for the unique remaining letter $p$. The test is symmetric because $s$ is even. The top degree is $s+(s+1)=n$, since each possible leftover gives one passing orientation. The base and hence all levels are recovered. The test forces even sign, and all even letter permutations act. There are $2\sum_{j=2}^s\binom nj=D$ vertices.

For $s$ odd, one can use that same top level for a binary structure with the ordered test as a separate relation, naming the levels and the preceding edge relations. This again gives $D$ vertices. For a graph take two such top levels $U,V$, each with deletion edges. Make $U$ a clique, leave $V$ independent, and use the test between them in order $U,V$. The degree on $V$ is $n$, on $U$ it is $n+2B-1$, and on level $s-1$ it is $(s-1)+2(s+2)=3s+3$. None equals $2n-3$ for large $n$. The two copies are distinguished by degree. The deletion edges force the same letter permutation on both copies, and the test forces even sign. The count is $D+2B$.

### Even degree

Let $n=2s$. For an oriented half $u$ define its complementary orientation $Cu$ by $u\wedge Cu=\lambda$. Then $C^2u=(-1)^s u$ and $\sigma Cu=\operatorname{sgn}(\sigma)C\sigma u$.

For even $s$ take one top vertex for each unordered pair $\{u,Cu\}$. Give it the deletions of both orientations as neighbors. There are $B$ top vertices, of degree $2s=n$. Every oriented $(s-1)$-set has exactly $s+1$ top neighbors, one per extending support, giving it degree $n$. Thus the base and levels are distinguished. The deletion list at the top determines the unordered pair. Indeed the supports of the deletions within one half intersect one another, and those belonging to opposite halves are disjoint. This recovers the halves and each sign follows from its deletions. An odd letter permutation would take a paired set to $\{\sigma u,-C\sigma u\}$, which is not a paired set. Thus precisely $A_n$ acts and the count is $D$.

For odd $s$ use the $2B$ oriented halves as top vertices. Give $u$ all deletions of $u$ and $Cu$ as neighbors. Add exchange edges on the top, joining $u$ to $\tau u$ for any transposition $\tau$ exchanging one letter inside its support with one outside. The top degree is $n+s^2$. Each oriented $(s-1)$-set extends to $s+1$ oriented halves, and each occurs in exactly two top deletion lists. The two families of lists cannot overlap since the underlying halves in a single list are disjoint. Thus the penultimate degree is $(s-1)+2(s+1)=3s+1$. Again the base degree is distinctive.

Now $C^2=-1$, so the unordered pair $\{u,Cu\}$ recovered from deletions determines $u$ uniquely. The only other candidate $Cu$ would give $\{Cu,-u\}$. Even permutations act naturally. An odd $\sigma$ would have to take $u$ to $-C\sigma u$, the unique vertex with the transported deletion list. But for an exchange $\tau$ the image of $\tau u$ would be

$$
-C\sigma\tau u=(\sigma\tau\sigma^{-1})C\sigma u,
$$

the negative of the required exchange neighbor of $-C\sigma u$ on that support. The exchanged letter pair is unique from the two supports. This excludes every odd action, and the count is $D+B$.

All these upper bounds use trivial kernels. Together with the odd-kernel lower bounds this proves the formulas. This is an informal argument for independent review, with the numerical comparison at the beginning particularly important to check.

