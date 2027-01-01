# Unambiguous graph comparison with a large central subgroup

Let $X$ be an explicitly given graph on $n\ge 2$ points. We allow arbitrary named vertex colors and a table of named colors on ordered pairs. Vertex colors can be incorporated into the diagonal of this table. Write $G=\operatorname{Aut}(X)$ for the full group. Logs are binary.

Our main setting is **transitive nilpotent** $G$, without any supplied generators. One obstacle in the [central series argument](../GraphActionsBeyondPrimitivity/Affine.md) is that a central elementary abelian subgroup of rank $d$ over $\mathbb F_p$ can force enumeration of up to $p^{d(d+1)}$ affine transformations. At $n=p^d$ this is quasipolynomial. Here are two ways to avoid the enumeration.

* Sections 1–3 give an unconditional theorem for arbitrary pair colors under an arithmetic or group-theoretic promise. In particular an additive constant estimate of the central rank suffices when the remaining tower has polynomial cost. The central subgroup itself need not be given.
* Sections 4–6 use [Qiao and Zhang, Theorem 8.10](https://arxiv.org/pdf/2612.33273#page=97) as an external preprint result. No estimate of the central rank is needed. Conditions on the pair colors, including polynomial functions of degree at most three or sparse tables after removal of periods, allow large affine actions. This also works in characteristic two.

Full recovery below means a polynomial-time transducer with exactly one accepting path on promised inputs, outputting generators of the whole group. In particular GI is in promise UP on these sources, since the least comparison modulo a recovered full group can be guessed and checked. All results are informal mathematical arguments.

## 1. Coordinates and costs

For a transitive nilpotent permutation group $P$ of degree greater than one, take the smallest prime $p$ dividing its degree. Every prime dividing $|P|$ divides the degree. Indeed a normal Sylow subgroup contained in a point stabilizer would fix all points. Thus
$$
        V(P)=\{z\in Z(P):z^p=1\}
$$
is nontrivial by the direct product decomposition of a finite nilpotent group and the center theorem for $p$-groups. It is elementary abelian. It acts freely, since a commuting permutation fixing a point fixes every point. Write $d(P)=\dim_{\mathbb F_p}V(P)$. On each of its orbits choose an origin and coordinates by translation by a basis of $V(P)$. Use the same basis throughout. A permutation normalizing $P$ induces an affine map between corresponding orbits, with the same linear part on all orbits.

Let $\overline P$ be the induced permutation group on these orbits, taking the full kernel of this action in forming the image. Repeat until one point remains. If the successive parameters are $(p_i,d_i)$ set
$$
     B(P)=\sum_i d_i^2\log p_i.
$$
Set $B(1)=0$ on one point. This gives a rooted tree from coarse to fine, whose last level has child sets of size $p^{d(P)}$. Every normalizing permutation respects the tree and acts affinely between corresponding child sets. This follows by induction on the quotient action. The assertion also holds for a permutation conjugating two such groups and their trees.

Given generators these data take polynomial time. The centralizer of a transitive group can be listed by trying each image of one point and propagating by commutation with the generators. Check that the resulting maps are permutations and commute with those generators. Membership in the given group gives the center. Independent generators for an elementary abelian central subgroup are found by enlarging the subgroup one element at a time.

We recall two algorithmic facts used below.

1. Use a unique permutation group record. For each vertex in input order, and each possible image, give the lexicographically least element of the group attaining it and fixing earlier vertices, or a blank. These representatives generate the group by successive cancellation. They are found using orbits and successive point stabilizers, choosing each next image greedily subject to feasibility. Verify a guessed group by checking its entries as automorphisms and regenerating this entire record from them. Use unique encodings. The same operations find the least map in a given coset. We use standard [permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). Nilpotence can for instance be tested by computing the lower central series until it reaches the identity or stops decreasing. Commutator subgroups with the ambient group are computed by normal closure of generator commutators.
2. Given two trees of the same profile, allow independent affine maps on their child sets. Before imposing the graph, the tree bijections form a coset, generated on the source by local affine maps extended by retaining all descendant coordinate labels. For pairs of nodes at the same depth consider the tree whose children are all ordered pairs of children. A comparison call on a node pair has a coset mapping it to a fixed target pair, hence a right subgroup fixing the source pair. Split by the image of this subgroup on the child pairs, of size at most $p_i^{2d_i(d_i+1)}$. For each such action impose the child comparisons successively in the remaining coset, checking actual colors at the leaves. The union over branches is empty or a coset, since any two solutions differ on the right by a member of the incoming subgroup preserving the subtree colors. From surviving representatives $f_j$ and right subgroups, choose a survivor $f$ and generate the right group by those subgroups and $f^{-1}f_j$. It is precisely the desired group by the coset property.

Each pair node receives at most the product of its ancestor bounds in calls, since a branch calls each child at most once. The full product is at most $2^{4B(P)}$. All list sizes of generators are kept polynomial by stabilizer chains. Thus $B(P)\le C\log(n+1)$ suffices for polynomial total cost for fixed integer $C$. There are only $O(n^2\log(n+1))$ pair nodes. One may use a different last level if there is a polynomial-time procedure imposing its entire ordered rectangle in any given coset, without splitting by all allowed bottom maps.

## 2. Estimating just the rank

**Theorem 1.** Suppose $G$ is transitive nilpotent, $B(\overline G)\le C\log(n+1)$ and an interval of at most $c+1$ consecutive integers containing $d(G)$ is given or computable in polynomial time, where $C,c$ are fixed nonnegative integers. Then full recovery holds for arbitrary graph colors. In particular this applies with no rank datum if
$$
        v_p(n)-d(G)\le c
$$
where $p$ is the smallest prime dividing $n$, and also when any other available estimate has constant additive error. The quotient cost condition still applies.

There is also a version requiring neither the interval nor an estimate. Retain the transitivity, nilpotence and quotient cost assumptions. It suffices that for every transitive subgroup $A\le\overline G$, every elementary abelian $p$-subgroup of $Z(A)$ has rank at most $c$. In particular this condition holds if a Sylow $p$-subgroup of $\overline G$ is cyclic, even with unbounded $p$-part of its order.

**Proof.** Guess a transitive nilpotent $J\le G$ by its unique record. Require $B(\overline J)\le C\log(n+1)$ and the rank interval check when applicable. List the centralizer of $J$ on the vertices. Require every listed permutation preserving the graph to lie in $J$. In particular
$$
                     V(G)\le V(J),
$$
since true central elements commute with $J$. Both use the prime determined by $n$.

Put $V=V(J)$. List every subspace $W\le V$ of codimension $k\le c$, by intersecting kernels of at most $c$ linear forms. The list costs at most $(c+1)n^c$ trials. For one such $W$ let $\mathcal D$ be its orbits and $A$ the action of $J$ on $\mathcal D$. The image $U$ of $V$ in $A$ is elementary abelian central of rank $k$. Indeed $V$ acts regularly on each of its orbits, so an element preserving every $W$-orbit is in $W$. The $U$-orbits on $\mathcal D$ correspond exactly to the $V$-orbits on vertices.

In the version with an interval, $W=V(G)$ occurs by the two rank checks. In the other version consider $W=V(G)$ temporarily without a bound on $k$. The group $A$ above is a transitive subgroup of $\overline G$. The rank hypothesis bounds its central subgroup $U$, so again $W$ occurs.

**Testing possible images of the extra directions.** For each listed $W$ enumerate all central elementary abelian $U'\le A$ of rank $k$, by trying $k$ generators from the center of $A$. Each $U'$ acts freely. On $\mathcal D$ use the following pair of trees.

* In the source, first use the tree of $\overline J$ on the $U$-orbits, followed by their internal affine coordinates from $U$.
* In the target, use the tree of the induced action of $A$ on the $U'$-orbits, followed by their internal affine coordinates from $U'$.

Skip a comparison if the ordered profiles of primes and dimensions disagree. A trivial additional level can be omitted. Finally below each point of $\mathcal D$ use the $W$ coordinates on its vertices, allowing only translations with the same fixed basis of $W$ on the two sides. Compute all graph-preserving maps between these trees. Require that each belongs to $J$, testing a representative and subgroup generators in a nonempty result.

These tests are polynomial. The upper part meets the budget on $J$. The additional affine level contributes at most $p^{2k(k+1)}\le n^{2(c+1)}$ and the translation level at most $|W|^2\le n^2$ to the product along a path. The table of $G$ passes all tests, including any using subspaces unrelated to the true center.

To prove uniqueness take $W=V(G)$, put $P=\overline G$, and let $\pi:G\to P$ be the quotient action. Every element of $\pi^{-1}(N_P(A))$ induces a normalizer element on $\mathcal D$. It sends $U$ to some $U'$ on the list. It transports the upper trees by conjugation and induces affine maps inside the $U$-orbits. Finally it centralizes $W$, so acts by translation between $W$-orbits in their common coordinates. Thus
$$
                 \pi^{-1}(N_P(A))\le J.
$$
In particular $N_P(A)=A$. In a nilpotent group every proper subgroup is strictly contained in its normalizer. The first term of the upper central series outside the subgroup supplies a normalizing element outside, since its commutators lie in the previous term. Hence $A=P$, and the displayed containment forces $G=J$.

This argument only pays for the rank difference. A single arbitrary identification of the extra directions on both sides would not justify the inclusion of the normalizer. The test through all $U'$ handles this point. $\square$

The conclusion gives promise UP for positive comparison. The proof uses that elements of the full group centralize their own center. A comparison between different graphs may induce a general linear change of basis on the central subgroup, so this theorem alone does not give the negative verifier.

## 3. A solvable quotient

**Theorem 2.** Fix a prime $p\le n$ given with the input or selected deterministically from $n$. Suppose $G$ is transitive and let $W_0$ consist of all central elements whose $p$th powers are the identity. Assume a constant-width interval for $\dim W_0$ as above. Suppose the induced group $P$ on the $m$ orbits of $W_0$ is solvable and
$$
              L_3(m)=\sum_{r\text{ prime}}v_r(m)^3\log r
                         \le C\log(n+1).
$$
Then full recovery holds. The group $G$ need not be nilpotent. No rank information is needed if $v_p(m)$ is bounded by a fixed constant, since $\dim W_0=v_p(n)-v_p(m)$.

Guess the same transitive table $J$ without a nilpotence test and use the same centralizer test, now with $V$ the elementary abelian central subgroup for the selected prime. Again $W_0\le V$ and we enumerate all $W\le V$ of codimension up to the interval width, requiring $\dim V$ in the interval. For each $W$ use the induced group $A$ of $J$ on its orbit set, skipping if the number of orbits violates the arithmetic bound or $A$ is nonsolvable.

Use the polynomial list of upper affine trees from [Affine, Sections 1–3](../GraphActionsBeyondPrimitivity/Affine.md). We recall why the required containment works. At the true $W_0$, $A\le P$ is transitive solvable. All $A$-invariant partition chains are enumerated there in polynomial time under the displayed bound. They include a maximal chain of $P$, with primitive solvable, hence affine, child actions.

On $r^e$ children in such a chain a Sylow $r$-subgroup of the transitive local action of $A$ is transitive. At most $e$ of its generators suffice for transitivity by successive orbit enlargement. Trying their affine images and one child image costs at most $r^{3e^3}$ and includes all affine labelings of the true action. One node per level suffices by transport using $A$. Thus one upper trial allows all of $P$.

Append independent translations inside the $W$-orbits with the common $W$ basis. Require the graph-preserving group of each trial to lie in $J$. The correct trial at $W_0$ allows all of $G$, since it centralizes $W_0$. The true table passes every check. This proves the theorem.

For example one may take $n=p^d m$ with $p$ coprime to $m$, all prime multiplicities in $m$ bounded, and center containing $p^d$ commuting translations of exponent $p$, under the solvability assumption. There is no bound on $d$.

## 4. Transport on one affine space

The rest of the argument uses [Qiao and Zhang, Definition 25 and Theorem 8.10](https://arxiv.org/pdf/2612.33273#page=97), specifically their deterministic transporter for invariant subquotients of tensor modules of degree at most three. Given a group with specified linear representations over $\mathbb F_p$, let $D$ be the sum of the dimensions of the original representations, including the group encoding. The stated cost is $p^{O(D)}$ times a polynomial in the input length. Fixed summand labels, duals and repeated uses of the same underlying spaces do not count as new representations. Output is emptiness or a representative and generators of the source stabilizer. We use linear actions, i.e. the zero cocycle case. We treat this as an external theorem without independently verifying its proof.

Let $E=\mathbb F_p^e$ with $p^e\le n^2$ and $e\ge1$. For a table $f:E\to\mathcal C$ with named colors let
$$
        R_f=\{v\in E:f(x+v)=f(x)\ \text{for all }x\in E\}.
$$
It is a vector subspace, found by direct comparisons of entries. Let $F$ denote the resulting table on $E/R_f$. For a fixed integer $a\ge1$ consider the following sufficient tests on $F$, with arbitrary linear coordinates on this quotient.

1. There is a surjective affine map $\lambda$ to $\mathbb F_p^k$ with $0\le k\le a$ such that, on each fiber, each named color indicator is a polynomial function of degree at most three.
2. All but at most $ae$ entries have one common color.
3. For each named color, take the space of polynomial functions of degree at most two vanishing on its color class. The classes under consideration are cut out exactly by these spaces of functions, and each space has dimension or codimension at most $ae$ in the degree-at-most-two function space. One color may be omitted and taken by complementation.

Passing any one test suffices. All are intrinsic under affine bijections, and each can be checked in polynomial time. In the first test enumerate the at most $p^{a(e+1)}$ maps per value of $k$. Polynomial function spaces here always mean spans of monomial **evaluations**, with all polynomial identities on field points respected. Use exact linear algebra to find bases and vanishing spaces. Try all choices of omitted or common color where needed. Constant tables are immediate.

**Transport lemma.** Suppose $f$ passes. For any subgroup $H\le\operatorname{AGL}(E)$ given by generators and any target table $f'$, the complete transporter
$$
                   \{g\in H:f'(gx)=f(x)\text{ for all }x\in E\}
$$
can be computed in polynomial time. An initial coset is also allowed by pulling back the target.

**Proof.** Encode affine permutations on the homogeneous column $(1,x)$ by matrices of size $e+1$. Here and in every subproblem the total charged dimension is $O_a(e+1)$, so the preprint bound is polynomial. To transport a subspace of dimension $r$ in a representation $S$ of tensor degree at most two, take its basis injection $b : \mathbb F_p^r\to S$. Compare it to the target injection $b'$ under the enlarged group with an independent $\operatorname{GL}_r(p)$, acting by
$$
                     (h,u)b=h b u^{-1}.
$$
This is a tensor of degree at most three, with the same quotient construction if $S$ is a subquotient. For $r=O_a(e)$ the cost bound applies. Project the answer to the first factor. It gives the full subspace transporter since such a $u$ exists exactly when $h$ sends one span to the other. Different dimensions give failure. For small codimension pass to the annihilator in $S^*$, also a subquotient of tensor degree at most two.

First require the linear part of $g$ to map $R_f$ onto $R_{f'}$, using the subspace construction in degree one. On success pull back by the representative and continue in the right subgroup, now preserving $R_f$ by its linear parts. The induced maps on $E/R_f$ are affine. One may keep the original group encoding and add this one homogeneous quotient representation. The two tables are now constant on period cosets, so imposing the quotient comparison suffices.

For the first test fix one suitable source map $\lambda$. Enumerate all affine target maps $\mu$ to the same $k$-space. Require $\mu g=\lambda$ on the quotient, by successively matching affine forms under inverse substitution. Every comparison occurs in one such trial, taking $\mu=\lambda g^{-1}$. After pullback the new right subgroup preserves each fiber individually.

On a fiber the space of degree-at-most-three polynomial functions is the image under evaluation of the tensor cube of the dual homogeneous space. Indeed the coordinate $1$ pads shorter monomials. The evaluation kernel is invariant under the current subgroup acting on functions by inverse substitution. Thus all named color indicators on that fiber can be matched in degree three as elements of the quotient. A target indicator outside the space gives failure. This step does not divide by $3!$, so it works even in characteristics two and three. Process the fibers and colors successively, always restricting the right subgroup and pulling back by the new representative. The union of successes over $\mu$ is a coset by the transporter property, computed as in Section 1.

For the second test choose a common color witnessing the condition and check the target multiplicities. Put the exceptional homogeneous points in columns ordered by color on each side. Match these matrices under the given subgroup on the left and an independent permutation group on the right permuting column indices within each color. This is degree two and the column space costs at most $ae$ additional dimensions. Projection to the first group gives exactly the required maps.

For the last test impose the vanishing spaces for the required colors by the subspace construction above. The ambient degree-at-most-two function space is the corresponding evaluation quotient in degree two. Check exactness of the zero sets on the target too, which holds for any actual match. The omitted color is then respected automatically. Each space may be processed in a fresh call, with at most $ae$ extra dimensions at a time. The original affine action on $E$ is faithful, so all outputs can be handled as permutations on explicit polynomial-size sets, with generator lists reduced after each step. This proves the lemma. $\square$

A further option costs no extra representation dimensions. For each color one may first impose the sum of $(1,x)^{\otimes3}$ over its points, since matching a table transports all these tensors. If the orbit of the original table in the resulting right subgroup has polynomial size, simple orbit traversal completes comparison. A representative for each reachable table and the standard stabilizer generators from traversal edges give the entire coset. This option can use a fixed polynomial cutoff.

## 5. Recovering hidden affine layers

**Theorem 3.** Under the external transporter theorem, suppose $G$ is transitive nilpotent with $B(\overline G)\le C\log(n+1)$. For each ordered pair of $V(G)$-orbits, including a repeated orbit, use their coordinates to read the graph rectangle as a table on $\mathbb F_p^{2d(G)}$. Suppose all such tables pass Section 4, with fixed constants. Then full recovery holds, with no rank estimate. If both inputs meet these hypotheses the entire comparison coset, including emptiness, is computable on a unique accepting path. This gives promise $\mathrm{UP}\cap\mathrm{coUP}$ and exact counts. For the optional moment test use the polynomial orbit cutoff under the full affine stabilizer of the moment data.

**Proof.** Guess the unique record of a transitive nilpotent subgroup $J\le G$. Build its tree and test the stated conditions with $J$ in place of $G$. Allow independent affine maps at every node and impose the graph by the recursion of Section 1. At the final layer one has a coset of maps carrying an ordered pair of orbits to another such pair. Project the right subgroup to its action on the source rectangle. This is a subgroup of the affine group on $2d(J)$ coordinates, including when both positions refer to the same orbit. Apply Section 4 to the pulled-back target rectangle within this subgroup. Lift the resulting coset by taking the kernel of the rectangular action and representatives for the output elements. The kernel is a pointwise stabilizer, and lifts are obtainable by successively prescribing point images. Restrict the incoming coset by these lifts.

This is a complete comparison at the bottom, with all correlations retained by the successive subgroup restrictions. For the moment option a smaller subgroup permits no more images of the source table than the checked full stabilizer. There is no $p^{d(J)^2}$ cost. The true group record passes. Require the recovered graph-preserving group inside the tree action to lie in $J$. This group contains $N_G(J)$ by Section 1. Nilpotence of $G$ forces $J=G$ by Section 2. After recovering both full groups, matching their trees gives the full comparison coset since any comparison conjugates the groups. Mismatched profiles rule out an isomorphism. $\square$

The same bottom comparison applies to **Theorem 2** under its original hypotheses, including the rank interval, whenever the true rectangles pass the tests for the central $p$-subgroup on both graphs. After the two exact recoveries this subgroup is known and matched by every isomorphism. Try all pairs of upper trees on the corresponding orbit sets, allowing independent affine bottom maps and imposing rectangles by Section 4. A true comparison transports a maximal chain and an affine labeling of every representative child set. These trials occur in both lists by the construction of Section 3. Different transports to other nodes differ only by affine group elements at the respective child sets. Hence some trial contains that comparison. Any one success gives all comparisons by the full source group. This also gives promise $\mathrm{UP}\cap\mathrm{coUP}$ here.

### A replacement for the upper budget

There is a version of Theorem 3 that permits several large ranks. At any pair of nodes above the bottom, color each ordered pair of children by the histogram of the colors of vertex pairs in their descendant rectangle. These histograms are necessary data under every tree comparison. At an internal node pair with parameter $(p_i,d_i)$ the permissible child group is the product of the two affine groups, or the diagonal affine group at a coinciding pair of nodes. Use the following cost.

* If the entire descendant rectangle is monochromatic, stop here and check its target directly. Charge one.
* At the bottom take the original Section 4 test and charge one, or, if it fails, charge the order of the permissible child group.
* Elsewhere, when the histogram table passes Section 4, charge the order of its stabilizer in the permissible child group. If it fails, charge the order of the entire permissible group.

Replace the two conditions on $B(\overline G)$ and the bottom rectangles by the single condition that every product of charges down a pair path is at most $(n+1)^C$. This is an effective condition given the proposed group, by the transport lemma, and depends only on the graph and action. It includes the earlier case after adjusting the constant.

In the recursion impose the histogram table before splitting whenever its test passes. The image of the surviving subgroup is contained in the histogram stabilizer, so at most the charged number of branches remain. When the test fails use the original splitting step, which is affordable by the bound. All full graph comparisons survive the histogram test. At a monochromatic node no internal split is needed, and at a successful bottom test the transporter gives an exact subcoset. The same call count and normalizer proof apply. In particular this version does not require independent choices or independent extensions on different rectangles.

## 6. A family with many large ranks

For every $d\ge25$ take a rigid triangle-free graph $H$ of minimum degree at least two on $d$ vertices, made by replacing the six edges of $K_4$ with internally disjoint paths of lengths $2,3,4,5,6,d-18$. The four branch vertices have degree three and the six distinct lengths fix each unordered pair of branch vertices. This forces every vertex to be fixed. The graph has $d+2$ edges.

On $E=\mathbb F_2^d$ form the simple Cayley graph $X_d$ with connection set
$$
          S=\{e_i\}_i\ \cup\ \{e_i+e_j:ij\in E(H)\},
$$
where $e_i$ are the standard basis vectors. Its full group consists of translations. To see this, the graph induced on the neighbors of zero contains $H$ on the basis vertices, with one further vertex joined to the two endpoints of each edge. There are no other edges. In particular two edge vectors with a common index would be adjacent only in the presence of a triangle of $H$. The extra vertices have degree two inside this neighborhood, and the basis vertices have degree at least four. The neighborhood is rigid. Every automorphism fixing zero fixes all its neighbors, and the same property at successive vertices proves triviality of the stabilizer by connectedness. Translations are indeed transitive.

The graph table is a function of $x+y$ and its support there has size $2d+2$. After removing all periods, there are at most that many nonzero entries, so the sparse test of Section 4 holds. This table can have high degree as a polynomial function. For example a nonzero binary polynomial function of degree at most three on $d$ variables has support at least $2^{d-3}$, already more than $2d+2$. The support bound follows by induction, splitting at the last variable. If the two restrictions agree, double the bound from the lower dimension, and otherwise their sum has degree at most two and its support is bounded by the sum of the two support sizes. The same induction uses degree $r-1$ for a degree $r$ input, with the constant case immediate.

Now iterate lexicographic products of any number of such graphs, with ranks $d_1,\ldots,d_s$ from outermost to innermost. The product replaces each outer vertex by a copy of the inner graph and puts the entire rectangle or no edges between two copies according to the outer edge.

At each step the full group is the wreath product in this action. Indeed no two distinct outer vertices agree in adjacency to all other outer vertices, since their transposition would be a nonidentity automorphism fixing a third vertex. If the inner order is $M$, two vertices of one copy differ in adjacency on fewer than $M$ vertices outside that pair. Vertices of different copies differ on all $M$ vertices of some third copy. This identifies the copies intrinsically and proves the group assertion by independent choices inside them.

Each resulting group is a transitive 2-group. Its center is the diagonal copy of the inner center. Any central element fixes the copies setwise by commutation with nonidentity elements supported on a single copy, acts centrally in each, and has equal actions there by transitivity of the outer group. Conversely such diagonal elements are central. Hence the tree of Section 1 is exactly the stated hierarchy. Factoring by the orbits of the center removes the innermost coordinate, leaving the shorter iterated action.

At each coinciding pair of nodes above the bottom, its child histogram distinguishes equality, adjacency and distinct nonadjacency in $X_{d_i}$. Equality gives a mixed rectangle and the other two give two different constant rectangles. This table again depends on a sum and has at most $2d_i+3$ exceptional entries modulo periods. Its stabilizer in the diagonal affine action has order $2^{d_i}$ by the neighborhood proof. Different nodes at the same depth have monochromatic rectangles. The bottom layer passes the sparse test. Thus the product of charges is at most $\prod_i 2^{d_i}=n$, whereas the former sum $\sum_i d_i^2$ can greatly exceed $\log n$. This example illustrates the scope of the criterion, without claiming other methods fail on this family.
