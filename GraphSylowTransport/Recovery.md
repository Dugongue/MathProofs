# Sylow recovery by using the orbits already recovered

Let $\Omega$ be the disjoint union of named sets $X_i$, put $n=|\Omega|$, and let $G\le\prod_i \operatorname{Sym}(X_i)$ be arbitrary. Write $G_i$ for its projections, $S$ for a Sylow $p$-subgroup of $G$, and $N\ge n$ for ambient input length. Logs are binary. The loss
$$
        t=\max_i \big(v_p(|X_i|!)-v_p(|G_i|)\big)
$$
can be read from $S$, since its projections are Sylow in the projections of $G$.

**Theorem 1.** For any fixed $C$, suppose
$$
                   \log^3(2p(t+1))\le C\log(N+2).               \tag{1}
$$
Given $S$, there is a deterministic polynomial-time procedure recovering $G$ with the following access to the object defining $G$. It asks for generators of $G\cap D$ for explicitly constructed products of tree automorphism groups. Maximum branching is $2^{O_C((\log(N+2))^{1/3})}$. All queries and all work apart from answering them take polynomial time in $N$. Answers guide later queries. There is no restriction on the number of conjugacy classes in a Sylow group, on color refinement, on the number of named sets or on how their actions are coupled.

For graphs and explicit fixed-arity relation tables these intersections are polynomial-time string problems using the manuscript inputs in Section 6. The condition for some prime in a fixed polynomial list is recognizable in UP with one successful transcript giving the full group. Comparison on two inputs satisfying the condition is in promise $\mathsf{UP}\cap\mathsf{coUP}$, with exact counts.

At fixed $p$, the earlier [projected Sylow argument](../CanonicalLabelCertificates/Sylow.md) permits loss $O(\sqrt{\log N})$ per named set. Here it can be $2^{O((\log N)^{1/3})}$, including every fixed polylogarithm. The previous result allows larger primes in some ranges. We use the group already recovered to see a whole primitive action on children once a normal subgroup acts nontrivially there. Before that happens we target bases or individual cycles.

## 1. Enumerating systems of blocks

Put $f(b)=v_p(b!)=(b-s_p(b))/(p-1)$ where $s_p$ denotes digit sum in base $p$. A permutation group of loss at most $u$ on $b$ points has at most $(p-1)u+s_p(b)$ orbits by the product of the orbit factorials. Each projection to an orbit has loss at most $u$. For a transitive group preserving a partition into $a$ parts of size $b_0$, the action on the parts and the action of a part stabilizer inside one part also have loss at most $u$. The order divides the product of the top group order and the $a$ local orders, whose factorial counterparts multiply to $a!(b_0!)^a$, a divisor of $(ab_0)!$.

**Lemma 2.** A transitive group of degree $b$ and loss at most $u$ has at most
$$
          1+\log b + 2^{O(\log^2(2p(u+1)))}
$$
invariant equivalence relations. They can be listed with polynomial overhead per relation.

**Proof.** If two different minimal nonsingleton equivalences exist, their meet is equality. Make a bipartite graph on their classes with the $b$ points as edges. It is simple with valencies $a_1,a_2\ge2$ on its two sides. The action on the two sets of classes together is faithful. Unless $a_1=a_2=2$, its order has $p$-valuation at most
$$
               f(b/a_1)+f(b/a_2)\le 5b/(6(p-1)).
$$
In the remaining case the graph is a union of even cycles, all of the same length $h\ge4$ by transitivity on edges. The side-preserving group on one cycle has order $h$. With $r=b/h$ cycles the valuation is at most $r v_p(h)+f(r)$. Since $(p-1)v_p(h)\le h/2$ this is at most $3b/(4(p-1))$. For $p=2$ use $2^{h/2}\ge h$ for even $h\ge4$, and for odd $p$ use $p^{v_p(h)}\le h/2$.

Consequently two such relations force $b\le6((p-1)u+s_p(b))$. Using $s_p(b)\le(p-1)(1+\log b)$ gives $b\le O(p^2(u+1)^2)$ by $\log b=O(\sqrt b)$. Above this size there is a unique minimal nonsingleton relation, all others apart from equality coarsen it, and the quotient has the same loss bound. Iterate at most $\log b$ times. At remaining degree $v$ every partition corresponds to a subgroup between a point stabilizer and the transitive group. It is generated over the stabilizer by at most $\log v$ representatives from a fixed transversal, by doubling orders. This proves the count.

Start with equality. From each relation try adjoining one pair and closing under equivalence and the given generators. Keep distinct outcomes and process each once. Closure takes polynomial time and repeated joins reach every invariant equivalence. $\square$

The lemma applies on all orbits of every intermediate group containing $S$. It also applies to orbits of subgroups $A\le S$ with $[S:A]\le n$, using $u=t+\lceil\log(n+1)\rceil$. Indeed the index on any projection is at most the initial index. Put
$$
         L=\log(N+2),\qquad
         b_*=\lceil\log(2p(t+2+\lceil\log(n+1)\rceil))\rceil.
$$
Then $b_*^3=O_C(L)$. The number of orbits on any **one named set** in these applications is $2^{O(b_*)}$, and each has $2^{O(b_*^2)}$ invariant partitions.

## 2. Intersection queries and lists

For each selected $R\le S$ ask for $G\cap D_R$, where $D_R$ contains the normalizer of $R$ in the product of the named symmetric groups. Here are details of the construction from [the earlier normalizer cover](../CanonicalLabelCertificates/Sylow.md).

On each named set the loss of $R$ is at most $u=t+\log[S:R]$. Use the orbits as first branches. On each transitive orbit of size $v>1$, take the central elements in the induced group with $z^p=1$. They form a nontrivial elementary abelian group of order $w$ acting freely. Use their orbits as fibers and recurse on the induced action on the fiber set. The kernel on fibers restricts to translations inside each fiber since it centralizes the regular action. As $v,w$ are powers of $p$,
$$
     f(v)=(v/w)f(w)+f(v/w),\qquad
     (v/w)(f(w)-\log_p w)\le u.
$$
Thus $w=O(p(u+1))$. For $w=p^e$, $e\ge5$, use $f(w)\ge 2e$, and for $e\le4$ use $w/p\le f(w)\le u+4$. The quotient has loss at most $u$. The resulting tree has the original points as leaves. Allow all tree permutations within each named set. Every normalizer element respects the construction. Branching is $O(p(u+1+\log(n+1)))$. To compute the centers, a commuting permutation on a transitive orbit is determined by the image of one point, propagated by the generators. Check membership and the power condition. Generators for the tree group come from child interchanges between equal rooted types in fixed ordered models.

Start with $H=S$. Keep adjoining all intersection answers, including the answer for $R=S$, until a round makes no change. Use fixed orders of operations and shorten generator lists by membership tests. There are at most $\log(n!)$ strict rounds. We describe the lists for a round with current group $H$. All constants $K$ in cutoffs below may be taken sufficiently large and fixed, as justified in Sections 3–5. Skip any subgroup with
$$
                   [S:R]> n^{10}\,2^{K b_*^2}.                 \tag{2}
$$
This leaves the claimed branching bound. Handle degree zero or one directly.

**List I.** For each $S$-orbit, enumerate every part of every invariant partition and take its setwise stabilizer $A$ in $S$. Include $A$, and include intersections of at most eight such stabilizers. For each $A$ also take, on the same named set, all invariant partitions on every $A$-orbit. From partitions with at most $2^{K b_*}$ parts, collect the stabilizers in $A$ of individual parts. Include intersections of up to $K b_*$ such stabilizers for the same $A$ and named set, including the empty intersection $A$. Intersections here are successive point stabilizations on explicit sets of parts. The pool for one $A$ and set has size $2^{O(b_*^2)}$. Hence this costs polynomial overhead on $2^{O(b_*^3)}$ choices, polynomial by (1). The initial eightfold intersections have only a fixed exponent on the total list.

**List II.** For each $H$-orbit use all nested pairs of $H$-invariant partitions on that orbit. For a part $U$ of the coarser partition, take $H_U$ and its action on the $c\ge2$ finer parts inside $U$. Write $J$ for this image, $A=S\cap H_U$ and $\psi:A\to J$ for the induced map. Compute $A$ by acting on the coarse parts. Use only $c\le2^{K b_*}$. We add subgroups of $A$ in two ways.

1. When $|J|\le 2^{K b_*^2}$, enumerate its elements. For every subgroup $B$ generated by at most $K b_*$ of them, include $\psi^{-1}(B)$. For the preimage one can enumerate the image of $A$, keep lifts of all elements in $B$ that lie in the image and include the action kernel.
2. For every odd prime $r\le c$, take the normal closure $M$ of a Sylow $r$-subgroup in $J$. Use the map $A\to J/M$ when its image has order at most $2^{K b_*}$. Include the preimages of all subgroups of that image. Enumerate the image by orbit traversal modulo $M$, stopping if the cap is exceeded, using membership to compare cosets. Obtain the kernel by Schreier generators and enumerate subgroups by lists of at most $K b_*$ generators.

The first loop costs polynomial overhead on $2^{O(b_*^3)}$ choices and the second on $2^{O(b_*^2)}$ per prime. Normal closure is computed by adjoining generator conjugates until stable. We use [Kantor's Sylow algorithm](https://doi.org/10.1016/0022-0000(85)90052-2) and the [Furst–Hopcroft–Luks permutation algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). No arbitrary subgroup intersection algorithm is needed for making the lists.

## 3. Primitive actions to be considered

Build a conceptual forest for $G$ with roots its point orbits. At a nonsingleton node $C$ take a maximal proper invariant equivalence for the transitive action of $G_C$ on $C$, using equality when primitive. Its classes are the children. The group $D$ induced on the $c$ children is primitive, and each child stabilizer is transitive inside the child. Transport the choices across translates. They are well defined by invariance. The loss of each $D$ is at most $t$ by Section 1. This forest is only used in the proof.

By [Maróti's order theorem](https://www.renyi.hu/~maroti/primitive.pdf#page=2), one of the following cases applies.

* **Small order.** $\log |D|=O(\log^2(2c))$, absorbing bounded exceptions.
* **Alternating products.** In suitable coordinates the children are the strings of length $j$ on the $k$-subsets of $a$ letters, with
$$
      M=A_a^j\le D\le S_a^j\rtimes S_j,\qquad
      c=\binom ak^j,\quad 1\le k\le a/2 .
$$
We may assume $a>2j+4$. Otherwise $\log |D|\le j\log(a!)+\log(j!)=O(\log^2(2c))$ using $j\log a\le\log c$. The positions are permuted transitively by primitivity, since a proper nonempty invariant subset of positions would define an invariant equivalence by equality there. Thus $M$ is minimal normal in $D$, by the normal subgroup structure of a product of nonabelian simple groups. Its centralizer in the displayed wreath product is trivial. Hence every nontrivial normal subgroup of $D$ contains $M$.

Apart from the natural alternating case $j=k=1$ in the second alternative, we have
$$
                         \log(2c)=O(b_*).                      \tag{3}
$$
In the first case use $\lfloor c/p\rfloor\le t+\log |D|$ and $\log^2(2c)=O(\sqrt c)$ to get $c=O(p^2(t+1)^2)$. In the second use $v_p(|D|)\le j(a+1)/(p-1)$ and $j(a+1)=O(\sqrt c)$. The latter follows for $j=1$ from $k\ge2$, and for $j\ge2$ from $c\ge a^j$. The same argument gives (3).

Two bounds in the small-order case now have the needed size.

* There is a base of at most $O(b_*)$ children, meaning that the pointwise stabilizer of these children in $D$ is trivial. This follows from [Duyan, Halasi and Maróti on Pyber's conjecture](https://arxiv.org/abs/1611.09487) since $1+\log |D|/\log c=O(b_*)$.
* Every normal subgroup of $D$ has a generating tuple of length $O(b_*)$. Its composition length is at most that of $D$, which is $O(\log c)$ by [Glasby, Praeger, Rosa and Verret, Theorem 1.3](https://arxiv.org/abs/1712.05520). Lift at most two generators per simple factor, using [two-generation of finite simple groups](https://arxiv.org/abs/1010.5722).

## 4. Visible normal sections

Let $H$ be the group at termination. In particular
$$
                  N_G(R)\le G\cap D_R\le H
$$
for each retained $R$ in its final round. We prove $H=G$.

Pad the forest to equal depth by repeating singleton leaves. Take kernels of $G$ on the levels from leaves to roots, giving an ascending normal series from $1$ to $G$. In the interval between two consecutive level kernels the quotient embeds into the product of the child actions at the upper level. We refine the interval as follows.

On each orbit of upper nodes choose a chief series of the local primitive group and transport it across the orbit. This is well defined since the terms are normal in the local group. In the product increase the coordinates on one such orbit by one chief step at a time, from the identity product to the full product. Intersect with the embedded quotient and take preimages. All these groups are normal in $G$ by transport. Omit repetitions. This particular refinement keeps every nontrivial step visible in the local actions, including when there are relations between the coordinates.

Consider a step $E<F$ in this series and suppose inductively $E\le H$. Here $F$ fixes each node of the upper level. At each node $C$ of the current orbit let $\theta_C:G_C\to D$ be the child action. Write $D_0<D_1$ for the local chief step, and put
$$
       B_C=\theta_C(E)\le D_0,\qquad P_C=\theta_C(F)\le D_1.
$$
Both images are normal in $D$. The map from $Q=F/E$ to the product of $D_1/D_0$ over this orbit is injective by the intersection construction. Its projection to each factor is normal under $D$ and nontrivial by transport, so is onto. Consequently $Q$ is elementary abelian or a direct product of isomorphic nonabelian simple groups. For the latter fact, a subdirect subgroup of a product of nonabelian simple groups is a product of diagonal copies on disjoint sets of factors, with isomorphisms allowed in the diagonals. Project away the last factor and induct. The kernel in the last factor is normal there by surjectivity. A full kernel splits off that factor. A trivial kernel gives a surjection from the preceding product of simple groups to the last factor, using just one simple factor because their images commute and are normal.

Importantly the map
$$
              Q\ \longrightarrow\ \prod_{C} P_C/B_C             \tag{4}
$$
over the same orbit is also injective and subdirect. Its kernel lies in the preceding kernel because $B_C\le D_0$. Each factor in (4) is nontrivial. We use the actual $B_C$ instead of $D_0$ so that it is already present in the recovered group.

We first explain what the lists provide at a visible coordinate. The subgroup wanted is usually
$$
                   R_C=\{s\in S_C: \theta_C(s)\in B_C\}.        \tag{5}
$$

**When $B_C=1$ and $D$ has small order.** Each node and each child is a block for $G$. Intersect a block with any $S$-orbit meeting it. The intersection is a part of an invariant partition there, with setwise stabilizer in $S$ exactly that of the original block, since intersecting translates of a block coincide. Hence $A=S_C$ occurs. On each $A$-orbit inside $C$, intersect with the children. The resulting partition has at most $c$ parts, one for each child met, and their stabilizers in $A$ are the corresponding child stabilizers. Use the base of Section 3. List I includes the intersection giving the kernel in (5), with $[S:R_C]\le n |D|$.

**When $B_C\ne1$.** It is transitive by primitivity, so $H_C$ is transitive on the children because $E\le H$. Take any single $H$-orbit meeting $C$. It meets every child. The intersections of the nodes and their children with this orbit give nested invariant partitions, with the same setwise stabilizer of the intersected node as $H_C$ and exactly the original action on its children. In List II we therefore have $A=S_C$ and $B_C\le J=\theta_C(H_C)\le D$. In the small-order case (5) occurs by the generating bound of Section 3.

In the alternating product case $M\le B_C$. For $j=k=1$, if $P_C/B_C$ is nontrivial it has order two. When $p$ is odd take $S_C$ in (5), and when $p=2$ the elementary abelian layer is already covered by $S$ as explained below. Otherwise use (3). Choose an odd prime $j<r\le a$ by Bertrand's postulate, taking $r=3$ for $j=1,2$. Then $J/M$ has order dividing $2^j j!$ and so has order prime to $r$. The normal closure in $J$ of its Sylow $r$-subgroup is exactly $M$, since it contains a Sylow $r$-subgroup of each simple factor and is normalized by that factor. The image of $A$ modulo $M$ has order at most $2^{O(j)}$: the $p$-part of $j!$ is at most $2^j$. This gives (5) by List II, with $[S:R_C]\le n\,2^{O(j)}$.

**When $B_C=1$ and $D$ is an alternating product.** For a visible step $P_C=M$. In fact $P_C$ is an image of the characteristically simple group $Q$. It contains $M$ and cannot be abelian. In its decomposition as a direct product of simple factors the normal subgroup $M$ is a product of factors. The others would centralize $M$.

For every single three-cycle in one position we can take a subgroup $R\le S_C$ centralizing that cycle in the induced action and containing the kernel of $\theta_C$ in $S_C$. For each of the three letters choose two children differing just in that position by exchanging that letter for some letter outside the subset. Fixing the two children preserves the differing position and fixes the removed letter. Intersect the six child stabilizers. This intersection occurs in List I, with index at most $n^6$. If $p\nmid |M|$, then $p>a$, and fixing the position already makes the projected action of $R$ on that position trivial. This gives the whole simple coordinate centralizer needed in the coprime case.

## 5. Generation across coupled coordinates

Let $Y$ be the image of $H\cap F$ in $Q$. It contains a Sylow $p$-subgroup of $Q$, by intersecting $S$ with $F$ and passing to the quotient. Thus if $Q$ is an elementary abelian $p$-group, $Y=Q$.

We use the following lifting fact. Suppose $E'\triangleleft F$ is normalized by a retained $R\le S$ and $S\cap E'\le R$. If $x\in F$ satisfies $xRx^{-1}\le E'R$, then some $ex$ with $e\in E'$ lies in $H\cap F$. Indeed $S\cap F$ is Sylow in $F$ by normality, so $S\cap E'$ is Sylow in $E'$. Thus $R$ is Sylow in $E'R$. Conjugate $xRx^{-1}$ back to $R$ there. Discarding the left $R$-factor of the correcting element gives $e\in E'$ with $ex\in N_G(R)\le H$.

**Coprime layer.** Suppose $p\nmid |Q|$. For each selected local subgroup in Section 4 we have $S\cap E\le R$. The lifting fact for $E'=E$ shows that $Y$ contains the fixed subgroup $Q^R$: a lift of a fixed coset commutes with each member of $R$ modulo $E$.

If $Q$ is elementary abelian over $\mathbb F_\ell$ with $\ell\ne p$, (4) is a subspace of the product of the local vector spaces. Take an $S$-equivariant linear projection onto $Q$, by averaging any projection over $S$. The action here permutes the coordinates and transports their internal groups by conjugation. Every vector supported at $C$ is fixed by (5), which stabilizes $C$ and acts trivially on the corresponding quotient. Thus its projection lies in $Y$. The projections span $Q$.

If $Q$ is nonabelian, each local image in (4) is itself a product of nonabelian simple groups. Each simple factor of $Q$ maps isomorphically to some such local simple coordinate and is the unique factor mapping nontrivially there. A subgroup $R$ fixing that coordinate and acting trivially on it therefore fixes the corresponding factor of $Q$ pointwise. Use (5), or for the alternating product with $B_C=1$ the subgroup fixing one position from Section 4. This puts every factor inside $Y$.

**Nonabelian layer with $p\mid |Q|$.** At a node $C$ let $E'$ be the kernel of $F\to P_C/B_C$. Every local subgroup in Section 4 used for this node normalizes $E'$ and contains $S\cap E'$. For (5) this follows from the definition, and in the six-child case $B_C=1$ so every element of $S\cap E'$ fixes all children. For (5) take any element of $P_C/B_C$, and in the six-child case take the chosen three-cycle. Each is centralized by the chosen local subgroup in the induced action. A lift $x\in F$ therefore satisfies $xRx^{-1}\le E'R$, since $F$ is normal and the commutators have trivial image. The lifting fact shows that the local projection of $Y$ contains the element. The individual three-cycles generate the entire alternating product. This proves surjectivity at every coordinate.

Now $Y$ and $Q$ are both subdirect in the same product of copies of a nonabelian simple group $T$. Their orders are powers of $|T|$ by the diagonal description. A strict inclusion would make $p$ divide $[Q:Y]$, contradicting the Sylow subgroup in $Y$. This gives $Y=Q$ in the last case as well.

Since $E\le H$, this proves $F\le H$. The induction reaches $G$, proving Theorem 1. In particular the proof never assumes that local lifts of arbitrary generators are independent choices across the named sets. $\square$

## 6. The verifier and the missing restriction

For graphs take the named sets to be the color classes or any efficiently and invariantly named partition. Use any prime in a fixed polynomial list of polynomially bounded primes, including for instance all primes up to $n$. Use fixed integer cutoffs by taking ceilings on logs and fixing the constant in (1). Choose invariant size conventions on a comparison pair.

Guess the canonical table of a subgroup $H\le G$. For each successive point stabilizer in vertex order and each possible next image use the least permutation realizing that image or a blank. Check the listed permutations directly and regenerate the table from them by point stabilizations and greedy minimization. This gives one encoding per subgroup. Select the first prime for which the **table** satisfies (1), rejecting if none. Obtain $S$ by the polynomial-time Sylow algorithm in $H$. First check
$$
                          G\cap D_S\le H .
$$
The cover construction is valid using the measured losses of $S$ before any assertion about $G$. Now $N_G(S)\le H$, forcing $S$ to be Sylow in $G$: a strictly larger $p$-group containing it would have a strictly larger normalizer of $S$ inside that group by the normalizer condition. This would contradict Sylow maximality in $H$. Thus the measured losses are exact at this prime. Run Theorem 1 from $S$ and require equality with the table. Every passing table equals $G$ and the full table passes whenever any prime qualifies. This proves the total UP recognition assertion. At the level of (1), replacing logs by ceilings changes asymptotic constants only.

For the intersections in this argument a tree group with branching at most $d$ belongs to $\widehat\Gamma_d$, meaning that every composition factor embeds in $S_d$. This follows by the successive symmetric products on equal subtrees and closure under sections. For the latter, a simple section of $S_d$ is a quotient of a subgroup of smallest possible order surjecting onto it. A moved point stabilizer there has proper image of index at most $d$, giving a faithful coset action of the simple group. The same argument applies after refining a composition series intersected with any subgroup. Encode relations by strings on tagged tuple domains. For $d\ge5$ with $\log^2(d+2)=O(\log(N+2))$, we invoke the prescribed-target string bound of [Ye, Chu and Lin, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf) as used in [Ye, Chapters 2 and 22](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). These manuscript results are inputs to the algorithmic conclusions. The permutation generation theorem is independent of them.

For positive comparison the certified source table alone suffices: guess an isomorphism and require it to be least in its coset modulo the full source group. For both answers use the two certified tables. The same prime must be selected on isomorphic inputs. Build the two forests for the selected Sylow subgroups as in Section 2. An isomorphism, if present, can be adjusted by a target automorphism to conjugate the chosen Sylow subgroups, so some isomorphism matches the forests. Test the coset of forest isomorphisms by the same string algorithm, rejecting a mismatch of shapes. The comparison count is zero or the certified group order. Thus either decision and the count have exactly one successful transcript on the two-sided domain. Using the canonization result of Ye, Chapter 22 on a common ordered forest model also gives a canonical representative: after Sylow adjustment the transported strings lie in the same orbit, and conversely each image is obtained by a genuine relabeling.

On arbitrary pairs one can combine the numerical test with deterministically computed subgroups without guessing a choice of procedure. For example if a computed subgroup already meets (1), its Sylow subgroup need not be full. Instead start there, adjoin $G\cap D_S$ for its current Sylow subgroup, and repeat until stable. Loss can only decrease. Stability forces the Sylow subgroup to be full by the normalizer argument, and Theorem 1 then recovers $G$ deterministically. With a trivial initial group and no qualifying prime this says nothing about the true group. In particular one cannot add an unrestricted fallback guessing isomorphisms on a separate branch and retain the small ambiguity assertion. No uniform bound as in (1) is proved for all graphs.
