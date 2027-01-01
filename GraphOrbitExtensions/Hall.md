# Point colors, normalizers and nilpotent normal subgroups

Let $X$ be a finite graph with $n$ vertices and full automorphism group $G$. Named vertex colors are allowed. Fix any polynomial-time isomorphism-invariant coloring of the **vertices** with common names across inputs, refining any named input colors. Also fix an isomorphism-invariant polynomial-time rule specifying a set $\pi$ of primes at most $n$. It can, for example, specify all primes at most $n$. Write
$$
 A=O_\pi(G),\qquad |U|_\pi=\prod_{p\in\pi}p^{v_p(|U|)}.
$$
Here $O_\pi$ is the largest normal subgroup whose order has no prime divisor outside $\pi$. Its existence follows from closure under normal products. None of the graph applications supplies group generators, orders, or orbit partitions.

Take integers $t=t(n)\ge5$ with $\log^2(t+2)=O(\log(n+2))$, computable in polynomial time. All logarithms are binary. We give two tests on the orbits of a nilpotent group, allowing either test separately for each orbit type. The first permits large color multiplicities. The second permits larger linear groups.

### Orbit data and tests

For each orbit $B$ of a nilpotent group $H$ use its prime coordinates. For each $p\mid |B|$, let $B_p$ be the set of orbits on $B$ of the product of the other Sylow subgroups. The map $B\to\prod_p B_p$ is a bijection, since the point stabilizer is a product of its Sylow intersections. Indeed taking powers of an element isolates its prime components. The image of the Sylow $p$-subgroup acts transitively on $B_p$.

On a nonsingleton prime coordinate take the center $Z$ of that transitive permutation image. Replace the coordinate by the set of $Z$-orbits and repeat with the faithful induced group until the set is a singleton. Each center is nontrivial and acts freely, since a central element fixing one point fixes all points. Write the successive centers by their abelian invariants
$$
                        Z\cong\prod_{e\ge1}(C_{p^e})^{m_e}.
$$
Use as the type of $B$ its vertex color and these ordered sequences of invariants indexed by the primes. A singleton has empty sequences. Every graph comparison conjugating the given groups respects all these data, by characteristicity and passage to permutation images.

Fix positive constants $a,c$. For each type let $u$ count its orbits. Require at least one of the following two tests to pass.

1. We have $u\le t$. At every center for $p\le t$ require $p^{m_e}\le t$ for each $e$. For $p>t$ require $m_e\le1$ for each $e$.
2. We have $u\le a\log(n+2)$. Over all centers in the prime coordinates of **one** orbit of this type require
$$
                    \prod_Z \bigl(|Z|\cdot|\operatorname{Aut}(Z)|\bigr)
                       \ \le\ (n+2)^c,                       \tag{1}
$$
where the product takes both factors at each center.

Call the resulting condition the point-orbit test. Its first option uses [Tower, Theorem 1](Tower.md), hence the string algorithm of [Ye, Chu and Zhang, Section 3](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf). One may instead use only the second option throughout, without this dependency. There is no pair-color condition. In particular, with constant vertex coloring and just one orbit the second option works whenever the centers each have at most a fixed number $s$ of cyclic factors. Then $|\operatorname{Aut}(Z)|\le |Z|^s$ and $\prod_Z|Z|=|B|$. Both options allow arbitrarily many center layers.

**Theorem 1.** Suppose $A$ is a nilpotent normal Hall $\pi$-subgroup (nilpotent with $|G/A|_\pi=1$) and $A$ passes the point-orbit test. Then the full group and its order have an unambiguous polynomial-time recovery procedure. On two promised inputs, the entire comparison coset, including emptiness, has such a procedure. Thus isomorphism on this promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$.

In particular this applies to nilpotent full groups passing the point-orbit test. With a restricted set of primes the quotient $G/A$ need not be solvable. Sections 3 and 4 relax the Hall assumption, including a single-prime case with no bound on the order of the Sylow subgroup in the quotient.

## 1. A polynomial comparison containing every conjugator

**Lemma 2.** Given generators of nilpotent subgroups $H\le\operatorname{Aut}(X)$ and $H'\le\operatorname{Aut}(Y)$ passing the point-orbit test, one can compute a coset of graph comparisons, possibly empty, containing every comparison conjugating $H$ to $H'$. On self-comparison with the same group this produces a subgroup $L$ such that
$$
                         N_G(H)\le L\le G.                    \tag{2}
$$
It need not compute the normalizer itself.

Use standard polynomial-time permutation group operations, including Sylow subgroups, centers, induced groups, restrictions, membership words and order, as in [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf). A center as above can be listed explicitly by transitivity and freeness. Abelian coordinates can also be found directly. For a maximum-order element of order $p^e$ construct a retraction onto its cyclic subgroup by extending a map initially given there by the identity. At any step if $y^{p^j}$ is the first positive power of a new element in the subgroup already treated, its image has order at most $p^{e-j}$, so it has a $p^j$-th root in the cyclic target. Such a root defines the extension because all relations with the preceding subgroup are generated by this first power relation. Recurse on the kernel. All work is polynomial in the listed size.

For each center use a fixed common abelian model in these coordinates. Endomorphisms are block matrices with entry from exponent $e$ to exponent $f$ arbitrary modulo $p^f$ subject to divisibility by $p^{\max(f-e,0)}$. Such an endomorphism is invertible exactly when each diagonal block is invertible modulo $p$. Indeed modulo $p$ the matrix is block triangular, and surjectivity modulo $p$ implies surjectivity by successively lifting through powers of $p$. Thus there is an onto homomorphism
$$
                  \operatorname{Aut}(Z)\longrightarrow
                  \prod_{e:m_e>0}\operatorname{GL}_{m_e}(p)
$$
with a $p$-group kernel, by counting free entries. This computes the order by the independent-column count. For generators lift elementary row operations on the diagonal blocks. Include single-entry shears off the diagonal, and single-entry changes divisible by $p$ on each identity diagonal block. For the kernel first clear all off-diagonal blocks modulo $p$ by block unitriangular elimination, lifting each elementary operation. For a map equal to identity modulo $p^j$, $j\ge1$, clear its discrepancy modulo $p^{j+1}$ one entry at a time by multiplication with identity plus a single allowed entry divisible by $p^j$. Cross terms vanish modulo $p^{j+1}$. Continue up to the largest exponent. All these generators act on the explicit center.

### A tree group for one orbit

In one prime coordinate the successive quotients form a tree. At each level the children of each parent are a free transitive set for the same center $Z$ at that level. Identify the children with $Z$ by choosing an origin at every parent and using one fixed identification of the center for the level. A conjugating bijection induces a single isomorphism of the centers on the level. Consequently it acts between corresponding child sets by
$$
                            z\longmapsto v_D+\alpha(z),
$$
with one $\alpha\in\operatorname{Aut}(Z)$ for the level and translations $v_D$ depending on the parent $D$. Allow all such choices independently between levels. This is closed under composition and inversion. Generators consist of independent translations at individual parents and the common automorphism generators at each level, leaving all remaining path labels unchanged. The homomorphism recording all common linear parts has a $p$-group kernel by the successive level actions on children. It is important here to use **common** linear parts on each level.

Take the product over prime coordinates to give a group on $B$. Use the same identified model on all orbits of the type, and allow arbitrary permutations among these orbits. Check equality of type multiplicities on both sides, using a common assignment of the option if both pass. Different multiplicities preclude conjugating comparisons. The resulting product over all types, or the coset between the two inputs using these identifications, contains every required map before intersection with the graph.

### Testing adjacency

For the first option the product of all large-prime coordinate groups, taken separately on every orbit at primes $p>t$, is normal. It is solvable and has a Sylow tower in decreasing prime order. In one such coordinate the kernel to all the diagonal linear groups is a $p$-group, and the quotient is abelian of exponent dividing $p-1$ by the multiplicity bound. Thus its Sylow $p$-subgroup is normal and the remaining primes are smaller. The towers combine in a direct product by inserting trivial factors. The quotient by this whole large-prime product belongs to $\widehat\Gamma_t$, the class in which every composition factor embeds into $S_t$. Indeed the position actions have degree at most $t$, and the other coordinate groups have $p$-group kernels with $p\le t$ and linear factors acting faithfully on at most $t$ vectors.

For any current subgroup projected to the first-option types this conclusion persists. Intersect the normal product with the subgroup and project that intersection when necessary. The tower property passes to subgroups and quotients by intersecting or projecting its normal series. The class $\widehat\Gamma_t$ is closed under sections. For example, any simple quotient of a subgroup of $S_t$ acts faithfully in degree at most $t$ by first restricting to a minimal subgroup still surjecting and using the proper image of a moved point stabilizer. Thus [Tower, Theorem 1](Tower.md) handles any string on these points or their ordered pairs, in time $2^{O(\log^2(t+2))}$ times a polynomial. Keep the point domain alongside the strings for faithfulness.

For a second-option type, view its vertices as leaves under a position set of size $u$ indexing the orbits. In each position expand the prime coordinate trees one after another, repeating the next tree below each previous leaf. Every allowed map preserves this expansion. Local actions below a position lie in the holomorphs of the centers, the groups of maps $z\mapsto v+\alpha(z)$. By (1) their orders multiply to at most $(n+2)^c$ down a path.

Process the adjacency strings on ordered pairs of types successively in the current coset. Where both types use the first option apply the preceding string procedure. Otherwise, reduce each second-option endpoint to one leaf, in turn, as follows.

* To reduce the position set, split it into halves and branch by the image of one half. In each branch process the two halves successively. At a subset of size $s$ there are at most $2^s$ branches. Enumerate by subset orbit traversal in the current group, retaining the subset stabilizer and transporters. Each child call has a fixed target subset. The source subgroup stabilizes the current subset as a set. The sum of subset sizes on any path is $O(u)$.
* Below one position, at a node with specified image, branch by its entire induced child bijection. Enumerate this image coset by traversal and use its kernel in each branch, processing all children successively. The product of branching bounds on a path here is at most $(n+2)^c$.
* When all second-option endpoints are fixed, the test is either an individual bit or a string on the remaining first-option type. Use the first-option algorithm for the latter.

At every step keep the full current subgroup, including prior couplings. To use a projection, retain the kernel and lift the returned representative and generators by membership words. Each recursive task sends a specified domain of pairs to its specified image domain and tests the strings there. Right subgroups preserve the source domain setwise. The successful maps thus form a coset when nonempty. One can reunite the branches by keeping one representative, all constituent right stabilizers and the differences of the representatives, compressing generators by stabilizer chains. There are polynomially many domain nodes, each visited at most the product of the two path bounds including $2^{O(u)}$ for positions. This is polynomial since $u=O(\log(n+2))$. This argument extends the path count of [Hierarchy, Section 2](../GraphTranslationRecovery/Hierarchy.md). All genuine conjugating comparisons survive, and the final coset preserves all edges and colors. This proves Lemma 2.

## 2. Certifying the normal Hall subgroup

Propose $H$ by one canonical subgroup table in the vertex order. For each prefix stabilizer record the possible images of the next vertex and the lexicographically first realizing element for each image, using fixed slots and blank markers. These generate by successive cancellation. Recompute the whole table from the generated group by orbit computations and greedy successive image restrictions inside cosets. Require equality in a fixed encoding. Test graph preservation, nilpotence, order supported on $\pi$ and the point-orbit test.

Use Lemma 2 on the proposal against itself and require $|L|_\pi=|H|$. On the promise of Theorem 1, every $\pi$-subgroup lies in $A$, by projection into $G/A$. If $H<A$, then $N_A(H)>H$ by the normalizer condition in a nilpotent group. Indeed the first term of its upper central series not contained in $H$ normalizes $H$ because its commutators with $H$ lie in the preceding term. Now (2) contradicts the order check. For $H=A$ normality gives $L=G$ and all tests pass. This proves uniqueness and recovery. On two promised inputs all comparisons conjugate their respective subgroups $A$ because the rule for $\pi$ is invariant. Lemma 2 therefore gives the exact coset, after returning empty for different degrees or prime sets. Testing either outcome after the unique recoveries proves Theorem 1.

## 3. A bounded factor in the quotient

**Theorem 3.** Fix an integer $q\ge1$. Assume $A=O_\pi(G)$ is nilpotent and $|G/A|_\pi\le q$. Require that every normal subgroup of $A$ of index at most $q$, including $A$, passes the point-orbit test. The conclusions of Theorem 1 hold.

Here it suffices to impose the test on those subgroups in this statement containing the stabilizer in $A$ of some tuple of length $2q$. The subgroup lists used below do not require an enumeration of all normal subgroups. One sufficient example for the second option is at most $a\log(n+2)/q$ orbits of $A$ per vertex color and a constant bound on the ranks of elementary abelian subgroups of the induced action of $A$ on **each individual orbit**. Each orbit splits into at most $q$ orbits of a subgroup of index at most $q$. Each new center is a section of such a local action, so its cyclic generator count stays bounded by the section bound in [Rank, Section 3](../GraphOrbitLifting/Rank.md). This gives (1) for a suitable constant.

**Proof.** Propose the canonical table of $K\le G$, intended to be $G$. Use [Kantor and Luks, problem P16(i)](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=7) to compute the largest normal $p$-subgroup for each $p\in\pi$. Let $H$ be their product, the largest normal nilpotent $\pi$-subgroup of $K$. Then
$$
         D=K\cap A=H\cap A\trianglelefteq H,
         \qquad [H:D]\le q .
$$
Indeed $K\cap A$ is nilpotent and normal in $K$, and $H/D$ embeds in $G/A$.

The group $A$ is 2-closed. The group preserving each $A$-orbit on ordered pairs lies in $G$, is normal there and is nilpotent with primes in $\pi$ by [Rank, Section 1](../GraphOrbitLifting/Rank.md). Briefly, the prime coordinates split all pair orbits as products, so the closure is a product of closures of $p$-groups. On each transitive summand a saturated block chain for a $p$-group has regular cyclic actions of degree $p$ on children. The closure preserves that chain and acts at each node through the same cyclic group since it preserves all pair differences on the children. Hence the closure on each prime coordinate is still a $p$-group. Maximality of $A$ gives the assertion.

It follows that $H$ acting on the set of $A$-orbits of ordered pairs has kernel exactly $D$. This action exists since $A$ is normal in $G$. Its image has order at most $q$. Greedily choose at most $q$ points of that action whose common stabilizer is the kernel, by strictly decreasing the order while possible. Taking a representative pair at each chosen point gives a tuple $\beta$ of length at most $2q$ with $H_\beta\le D$. This is an existence argument and requires no knowledge of $A$ in the verification.

List subgroups from $H$ alone as in [Pairs, Lemma 7](../GraphOrbitLifting/Pairs.md). For each such tuple generate $H$ over $H_\beta$ by adding at most $2q\log n$ generators, since the index is at most $n^{2q}$ and each addition doubles the order at least. Require identity images on $H_\beta$ and try all images in $S_q$ on the added generators. Test that these define a homomorphism by requiring the generated graph in $H\times S_q$ to have order $|H|$. Compute kernels by fixing the auxiliary domain, keeping indices at most $q$. This polynomial list includes $D$ by the regular action of $H/D$ padded to degree $q$.

For **every** entry require the point-orbit test and compute (2), requiring $L\le K$. For the entry $D$, if $D<A$ then $N_A(D)>D$ would lie in $K\cap A=D$. Thus $D=A$, so (2) gives $G\le K$. Conversely $K=G$ has $H=A$ and passes all checks. The full group is recovered uniquely. Use Lemma 2 with the recovered $A$ on both sides to compare as before. This proves Theorem 3.

## 4. An unbounded Sylow quotient

**Theorem 4.** Take one specified prime $p$ and put $A=O_p(G)$. Fix a positive integer $r$. Suppose that every elementary abelian $p$-subgroup of $G/A$ has rank at most $r$, and that on each individual orbit of $A$ the same bound holds for the induced permutation group of $A$. Require $A$ to pass the point-orbit test. Then the conclusions of Theorem 1 hold. No bound on $|G/A|_p$ is required.

The point-orbit test is automatic with the second option for suitable $c$ when at most $a\log(n+2)$ orbits of $A$ have each vertex color, by the section argument in Theorem 3. There is no bound on total rank across orbits. A Sylow $p$-subgroup of $G$ need not be normal.

**Proof.** Propose $K\le G$ as in Theorem 3, now with $H=O_p(K)$. Test the local rank condition on $H$ and require its point-orbit test. Use (2) for $H$ and require $L\le K$. This already forces
$$
                                A\le H .
$$
Indeed $AH$ is a $p$-group since $A$ is normal. Moreover $AH\cap K=H$ since $A\cap K\le H$. If $H<AH$, the strict normalizer in $AH$ would be contained in $K$ by (2), impossible.

We use the elementary bounds of [Rank, Section 3](../GraphOrbitLifting/Rank.md). On the stated elementary rank condition, every subgroup of the relevant $p$-group has at most $s=r+3r^2$ generators. Every faithful permutation action of such a group has a base of length at most $s$. In particular the local rank test above takes polynomial time. Each induced orbit group has order at most $n^s$ if it passes, so reject larger orders. Otherwise enumerate its elements and test for $r+1$ commuting elements of order $p$ generating a group of order $p^{r+1}$.

As in Theorem 3 the action of $H$ on the $A$-orbits of ordered pairs now has kernel $A$. Its image is isomorphic to a $p$-subgroup of $G/A$, so admits a base of size at most $s$. Representatives give a tuple $\beta$ of length at most $2s$ with $H_\beta\le A$.

Try every such tuple and restrict $H$ to the union of the orbits of its entries. The image has order at most $n^{2s^2}$ by the local order bounds. Every subgroup of this image has at most $2s^2$ generators. Indeed project successively to the individual orbits and pass to the kernel after each projection, lifting at most $s$ generators at each step. List every subgroup by generator tuples and take full preimages in $H$. This is polynomial and includes $A$ since the restriction kernel for the correct tuple is contained in $H_\beta\le A$.

For each listed entry **passing** the point-orbit test compute (2) and require $L\le K$. Entries failing the test are skipped. This differs from Theorem 3 because we already forced $A\le H$, so the required entry is $A$ itself and passes by hypothesis. For it, (2) forces $G=K$. Conversely $K=G$ passes all tests. The comparison argument with the recovered $A$ gives the conclusion. $\square$

All results here are promise statements. In particular these verification procedures do not assert uniqueness on inputs violating the group hypotheses, and give no general small vertex coloring for rigid graphs.


## 5. A nilpotent Hall subgroup need not be normal

**Theorem 5.** Suppose $G$ has some nilpotent Hall $\pi$-subgroup and $A=O_\pi(G)$ passes the point-orbit test. The conclusions of Theorem 1 hold on each of the following two promises separately. The parameters $c_0,b,r$ are fixed positive integers.

1. The number of normal subgroups of $A$ is at most $(n+2)^{c_0}$.
2. At most $b$ primes in $\pi$ divide $|G/A|$. For every $p\in\pi$, every elementary abelian $p$-subgroup of $G/A$ and of the action induced by $A$ on each individual orbit has rank at most $r$.

No Hall subgroup is supplied. The first condition puts no extra restriction on $G/A$. The second allows arbitrarily many independent orbits of large total rank.

**Proof.** Propose $K\le G$ as before and let $H=\prod_{p\in\pi}O_p(K)$. Require its point-orbit test and (2) with $L\le K$. Let $P$ be a nilpotent Hall $\pi$-subgroup of $G$, used for the proof alone. Since $AP$ is a $\pi$-subgroup, $A\le P$ and $A$ is nilpotent. For each $p\in\pi$ every $p$-element of $G$ is in a conjugate of $P$ by Sylow conjugacy. Each such conjugate contains $A$ and is nilpotent, so the element centralizes all the other Sylow factors of $A$. It follows that $AH$ is nilpotent. Indeed it is the product of the $p$-groups $O_p(A)O_p(H)$, commuting across different primes. As before $AH\cap K=H$, since $A\cap K$ is normal nilpotent in $K$. Thus (2) forces $A\le H$ by the strict normalizer condition in $AH$.

For each additional hypothesis separately we construct a polynomial list from $H$ containing the now established normal subgroup $A\trianglelefteq H$. The algorithm can reject when its enumeration bound fails, provided that this cannot happen at $K=G$. Keep entries passing the point-orbit test and for each of those require $L\le K$ in (2). The entry $A$ forces $G=K$ and the true group passes. This gives both recovery and exact comparison as in Theorem 3.

**First list.** Enumerate normal subgroups of $H$ starting at $1$ and stopping with rejection as soon as the stated cap is exceeded. From a normal subgroup $D$ already reached, successors are preimages of minimal normal subgroups of $H/D$. Every normal subgroup can be reached by such steps, taking a minimal normal subgroup inside the desired quotient at each stage. In a finite nilpotent group every minimal normal subgroup has prime order and is central. Indeed a nontrivial normal subgroup has nontrivial intersection with the center, by the class equation applied in a nontrivial Sylow component. Thus successors correspond to one-dimensional subspaces in the elementary abelian Sylow components of the socle of $H/D$.

Compute the preimage $C$ of $Z(H/D)$ using [Kantor and Luks, problem P14(iii)](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=7). For each prime $p$ compute the subgroup of $C/D$ killed by $p$. In detail, generate on two copies of the domain the pairs $(x,x^p)$ for generators of $C$, together with $D\times D$. Modulo $D\times D$ this is the graph of the power homomorphism since $C/D$ is abelian. Fix the second copy pointwise and project onto the first to obtain the preimage of the desired subgroup. For a Sylow component of dimension $d$ the number of lines is $(p^d-1)/(p-1)$, so reject immediately if that exceeds the cap. Otherwise the entire component has polynomial order since $p\le n$. Enumerate modulo $D$ by traversal and membership, and adjoin a lift for each line to $D$. Deduplicate the groups reached by equality tests. All computations are polynomial under the cutoff.

For example the first hypothesis holds when $A$ has at most a fixed number $l$ of orbits in total and the elementary rank bounds hold locally for all primes, with no assumption on the ranks in $G/A$. Indeed every Sylow subgroup of $A$ needs at most $ls$ generators even for its subgroups by successive projection, with $s$ as in Theorem 4. Its order is at most the product, over the orbits $B$, of $|B_p|^s$ by the local base bounds, using size one for missing coordinates. Hence $|A|\le n^{ls}$ by multiplication over primes. Every subgroup is the product of its Sylow intersections, so their generator tuples give at most $|A|^{ls}$ possibilities.

**Second list.** For each prime $p\in\pi$ let $H_p$ be the Sylow subgroup of $H$. Require the local rank test of Theorem 4 on each of its orbits, rejecting the proposal on any failure. At $K=G$ this passes since the action on each such orbit identifies with a prime coordinate of an $A$-orbit. Try every set of at most $b$ exceptional primes in $\pi$. At all other primes retain the entire Sylow component of $H$. For each guessed exceptional prime $p$ use the tuple restriction list of Theorem 4 for $H_p$, and take all products of listed preimages over the exceptional primes together with the unchanged components. The number of products is polynomial for fixed $b,r$.

To check coverage, $A$ is 2-closed as in Theorem 3. The action of $H_p$ on the $A$-orbits of ordered pairs has kernel $A\cap H_p$ and its image embeds in $G/A$. Hence at an actual exceptional prime a tuple of length at most $2s$ suffices, exactly as in Theorem 4. At every other prime $H_p\le A$. Thus the products include $A$, completing the argument. $\square$

## 6. A variant using the internal graph of an orbit

Theorems 1, 3, 4 and 5 also hold with the point-orbit test replaced throughout by the following alternative. It allows many orbits even when their centers have repeated exponents at large primes. Use [Local, Theorem 1](Local.md). Its hypothesis concerns the orders modulo the Fitting subgroups of the **individual orbit images** of a solvable normal subgroup.

Let $H$ be the nilpotent group being tested. For each orbit $B$ let $P_{B,p}$ be the induced Sylow group on $B_p$ and $d_{B,p}$ its least generator number. Require
$$
                     \prod_{p\mid |B|} |P_{B,p}|^{d_{B,p}}
                          \le (n+2)^c .                         \tag{3}
$$
This holds, for example, under a uniform bound on elementary abelian subgroup ranks separately in every $H^B$, by the base and generator bounds used in Theorem 4. Each order is at most $|B_p|^s$ and each generator number at most $s$ in that case. Use the least generator number, computable by discarding redundant generators in a $p$-group by the Frattini property.

Give two orbits the same type if their vertex colors agree and a bijection between them simultaneously preserves their induced graphs and conjugates the induced permutation groups. Let $J_B$ be the group of these self-bijections of $B$. Require that each type has multiplicity at most $t$ and that $J_B$ has a solvable normal subgroup of index at most $t$. The tests concern $J_B$, which can be smaller than the full permutation normalizer because of the induced graph.

To compute all local comparisons, check the order and coordinate data and work prime by prime. In a prime coordinate try all images of a minimum generating tuple in the target group and all images of one point. Propagation by transitivity determines the point map if consistent. Check bijectivity and conjugation. Every conjugator between the transitive nilpotent actions acts coordinatewise, since it transports the other-Sylow orbit relations defining the coordinates, and the product description gives all points. Thus we need test only the products of these lists against the two induced graphs. Their number is bounded by $|B|(n+2)^c$ by (3). This also finds $J_B$ explicitly. Test its solvable radical index by computing the radical. For instance, in the listed group take the subgroup generated by the elements with solvable normal closure. It is solvable since products of solvable normal subgroups are solvable and contains every such normal subgroup.

Match all orbits of the same type arbitrarily using one local comparison for each match, and allow the full local self-groups and permutations of equal-type orbits in common model coordinates. This gives an ambient coset containing every required global conjugating comparison. Its source group has a normal solvable subgroup consisting of the direct product of the local radicals. On each of its orbits the image has polynomial order since it comes from just one $J_B$. The quotient belongs to $\widehat\Gamma_t$ by the local radical indices and position multiplicities. Apply Local on pairs to impose adjacency. This proves (2) for the new test, which is all the verification and comparison arguments need.

This version uses the actual orbit graphs. In Theorem 3 the variant test must be imposed on the specified subgroups themselves. The sufficient example there for passing the second option of the original test does not imply the new radical-index hypothesis.

## 7. Allowing larger linear groups at many positions

The following variant uses [Links, Theorem 1](Links.md). Keep the original types defined by vertex colors and center invariants. In one orbit call a block $(Z,e)$ exceptional when $m_e>0$ and $p^{m_e}>t$, with $Z$ at a particular layer for the prime $p$.

**Corollary 6.** In Theorems 1, 3, 4 and 5 one may replace the point-orbit test throughout by
$$
       u\le t,\qquad
       \prod_{(Z,e)\ \mathrm{exceptional}}
               |\operatorname{GL}_{m_e}(p)|\le(n+2)^c
$$
for every type. The product counts each layer once for one orbit of that type, regardless of the number of parents on the level. In particular, a uniform bound on the number of equal cyclic summands of any one order at any layer suffices for the product bound.

**Proof.** Use exactly the tree groups with common linear parts from Section 1, and let $W_B$ denote the resulting group on one orbit $B$. There is a homomorphism
$$
       \psi_B:W_B\longrightarrow\prod_{Z,e:m_e>0}
                    \operatorname{GL}_{m_e}(p)
$$
obtained by the common linear parts and the diagonal blocks modulo $p$. Its kernel $N_B$ is nilpotent. Indeed on each prime coordinate the translation kernel is a $p$-group and so is the kernel of reduction of the common automorphisms to the diagonal blocks. The different prime coordinates are independent.

Let $K_B$ be the kernel of the projection of $\psi_B$ to the **nonexceptional** blocks. It contains $N_B$ and $[K_B:N_B]\le(n+2)^c$. Generators are explicit. Use the translations, the common automorphisms in the diagonal-reduction kernels constructed in Section 1 and lifts of all exceptional block generators by the corresponding diagonal block alone. These generate because each block can be prescribed independently. The quotient $W_B/K_B$ lies in $\widehat\Gamma_t$ by the nonexceptional vector degrees.

Inside the full ambient permutation group $U$ of Section 1, take $K=\prod_B K_B$, with no permutations of positions. This is normal. Each $K_B$ is normal in $W_B$, and the position generators interchange corresponding copies **in the same model coordinates**, hence interchange their kernels. It follows that $U/K\in\widehat\Gamma_t$ by the position multiplicity bound. Each $K$-orbit $\Delta$ is contained in some $B$. The image of $N_B$ there is nilpotent normal in $K^\Delta$, so
$$
           [K^\Delta:F(K^\Delta)]\le [K_B:N_B]\le(n+2)^c.
$$
Apply Links on ordered pairs to test adjacency in the ambient coset. This proves (2) for the new test and supplies all comparisons required in the cited proofs.

Finally if $m_e\le s$ uniformly, then $|\operatorname{GL}_{m_e}(p)|\le p^{s m_e}$ and the product even over all blocks is at most $\prod_Z |Z|^s=|B|^s$. This proves the sufficient condition. $\square$


## 8. A generator bound in place of all center bounds

Use again the nilpotent group $H$ of the point-orbit test. Let $d_{B,p}$ be the minimum number of generators of the transitive image $P$ on $B_p$ as in Section 6. No bound is imposed here on generators of point stabilizers or arbitrary subgroups of $P$.

**Corollary 7.** Another replacement for the point-orbit test in Theorems 1, 3, 4 and 5 is the following. For every orbit $B$ require
$$
              \prod_{\substack{p\mid |B|\\ p^{d_{B,p}}>t}}
                    |\operatorname{GL}_{d_{B,p}}(p)|\le(n+2)^c
$$
and at most $t$ orbits per vertex color. A uniform bound $d_{B,p}\le d$ suffices for the product inequality with $c=d^2$. There is no bound here on the orders or center ranks of the transitive permutation images. The additional group hypotheses in the theorems remain in effect. In particular in Theorem 3 impose the new test on each stated subgroup separately. We make no inference of a generator bound on those actions from the generator numbers for $A$.

**Proof.** We give the replacement for Lemma 2. On one nontrivial prime coordinate use the lower exponent-$p$ central series
$$
      P_1=P,\qquad P_{i+1}=P_i^p[P_i,P],\qquad V_i=P_i/P_{i+1},
$$
where $P_i^p$ denotes the subgroup generated by $p$-th powers. Each $V_i$ is elementary abelian, with trivial conjugation action by $P$. The series is characteristic and reaches $1$. Indeed if $P_i\ne1$, the action of $P$ on the dual of $P_i/\Phi(P_i)$ fixes a nonzero functional by orbit counting. This functional annihilates $P_{i+1}$, so the step is strict. Here $\Phi$ denotes the Frattini subgroup. In particular $\dim V_1=d_{B,p}$.

For each step there are natural maps, using $[x,y]=x^{-1}y^{-1}xy$,
$$
  b_i:V_i\times V_1\to V_{i+1},\quad
       (\bar x,\bar y)\mapsto [x,y]P_{i+2},\qquad
  f_i:V_i\to V_{i+1},\quad \bar x\mapsto x^pP_{i+2}.
$$
Take a terminal zero space where necessary. The commutator map is bilinear. Modulo $P_{i+2}$ the commutators in question are central, so for fixed $x$ the map in $y$ is a homomorphism to an elementary abelian group and kills $P_2$. In the first variable it is a homomorphism killing $P_{i+1}$. The power map is well defined because $P_{i+1}$ is central of exponent dividing $p$ in that quotient. There we have
$$
                 (xy)^p=x^p y^p [y,x]^{p(p-1)/2}
                       \qquad(x,y\in P_i).
$$
Thus $f_i$ is linear except possibly when $p=2$ and $i=1$. For $i\ge2$ the second argument in the commutator belongs to $P_2$. In the exceptional case $f_1(v+w)=f_1(v)+f_1(w)+b_1(w,v)$. Consequently all maps are determined by their values on basis vectors or pairs of basis vectors, also at $p=2$. Together their images span $V_{i+1}$ by definition of the series.

Retain one further subspace $W_i\le V_i$ for each step. On the $P_{i+1}$-orbits inside a single $P_i$-orbit, the transitive action of $V_i$ has common point stabilizer $W_i$. This subspace is independent even of the chosen parent orbit, since $P$ is transitive and conjugates trivially on $V_i$. Explicitly $W_i$ is the projection of $(P_i)_x$ for any point $x$. A member of $P_i$ carrying $x$ into $P_{i+1}x$ can be adjusted by $P_{i+1}$ to fix $x$. The children therefore form a regular set for $V_i/W_i$.

All data are computable in polynomial time. Obtain commutators by normal closure of generator commutators and then adjoin the powers of generators, since the quotient by those commutators centralizes $P_i$. In each elementary abelian quotient obtain a basis by successive membership tests over the denominator. Obtain coordinates by removing the last basis vector modulo the preceding span, testing the $p$ possible exponents, and repeating. The number of levels and the sum of the dimensions are at most $\log|P|$. Only the children of actual parent orbits are used as point sets. No enumeration of the vectors of an arbitrary $V_i$ is needed.

For two data sets at the same prime, require equal dimensions throughout. Try the linear bijections $\alpha_1$ of the first spaces by choosing successive independent columns. Each partial choice extends, so the number of partial choices at each length is bounded by the full list length. Where $p^{d_{B,p}}\le t$ the individual list size is at most $p^{d_{B,p}^2}\le2^{\log^2 t}$, polynomial in the graph size. All remaining lists are polynomial by hypothesis. Inductively determine the image of every spanning value in the next space by
$$
        b_i(v,w)\longmapsto b'_i(\alpha_i v,\alpha_1 w),
        \qquad f_i(v)\longmapsto f'_i(\alpha_i v)
$$
on basis arguments. Require a well-defined linear isomorphism $\alpha_{i+1}$ on these prescriptions and require $\alpha_i(W_i)=W'_i$ at every level. The preceding identities show that the prescriptions on bases enforce compatibility everywhere. They also show uniqueness for a given $\alpha_1$. The retained systems are closed under composition and inverse with matching domains. Every conjugating bijection gives such a system.

Make the tree with levels the orbits of $P_i$, including unary steps. Use arbitrary origins for the children of each parent. For one retained system allow every map of trees acting on each child set via the map of $V_i/W_i$ induced by $\alpha_i$ and an arbitrary translation. This includes all conjugators inducing that system. For self-maps, the translations alone form a normal $p$-subgroup of the allowed tree group by the successive child actions. More explicitly, a word with identity linear data at all levels acts by translations at every parent. Conjugating such a word by a system with common linear data at each level gives another such word. The index of the translation subgroup is at most $|\operatorname{GL}_{d_{B,p}}(p)|$, since any two systems with the same first map induce the same linear parts. This argument permits distinct systems inducing identical maps on children. Generators are obtained from independent translations and one lift of each retained first map.

Take products over primes, matching orbits with equal vertex color and isomorphic systems of data. These types and common coordinates can be found by the preceding enumeration. Only individual prime lists are needed. Use generators of their product and one compatible map per coordinate, without enumerating combinations. In the ambient coset allow permutations of equal types, lifting by the common coordinates.

For a coordinate with $p^{d_{B,p}}\le t$ the whole tree group belongs to $\widehat\Gamma_t$. Its quotient modulo translations is an image of a subgroup of $\operatorname{GL}_{d_{B,p}}(p)$, and the translations form a $p$-group with $p\le t$. Take $K$ to be the independent product of tree groups for the remaining prime coordinates on all orbits. This is normal in the source group since paired coordinates have the same data, and the quotient lies in $\widehat\Gamma_t$ by the position bound. On each $K$-orbit inside $B$ the image of the corresponding product of translation groups is nilpotent normal of index bounded by the displayed product. Thus [Links, Theorem 1](Links.md) gives the required adjacency test, exactly as in Section 7. Finally $|\operatorname{GL}_{d_{B,p}}(p)|\le p^{d^2}\le |B_p|^{d^2}$ under the uniform bound, and the prime coordinate sizes multiply to $|B|$. $\square$
