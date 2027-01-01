# Prime-sized orbits and rigid graph nonisomorphism

All graphs here are finite, simple and possibly vertex-colored. An orbit means a vertex orbit of the full color-preserving automorphism group unless otherwise specified. The integer 1 is not prime.

**Theorem 1.** The following two statements are equivalent.

1. On graphs with every orbit of prime size, generators of the full automorphism group can be computed by a polynomial-time nondeterministic transducer with exactly one accepting path.
2. Nonisomorphism of two rigid graphs is in promise UP.

Neither side assumes the orbits are given. The implication from 1 to 2 needs only orbit sizes in $\{2,3,5\}$. The converse works for all primes, arbitrary orbit counts and even a correctly specified number of singleton orbits of unknown location. In fact, the unambiguous group computation in 1 can be replaced by unambiguous computation of just the group order.

**Theorem 2.** The group computation in 1 holds unconditionally if the allowed primes belong to a specified polynomial-time recognizable set in which no member is a sum of two or more members, repetitions allowed. Examples include a single prime or the odd primes in $[m,3m)$, where the lower endpoint may depend on the input. Another sufficient condition allows all primes and excludes just the large synchronized symmetric actions specified in Section 4. Each result gives promise UP for graph isomorphism with the condition on the source alone.

All claims are about polynomial time. For function problems on a promise, require one accepting path with the correct output on each promised input. For a decision require exactly one on promised positives and zero on promised negatives. The proof uses the classification of finite simple groups. It separates recovery after proposing the orbits from the problem of ruling out a proper refinement.

## 1. Nonuniform adjacency between orbits

Guess the partition $\Pi$ in the unique encoding by cell minima, checking monochromatic cells, allowed prime sizes and the required singleton count (zero by default). Let $K$ denote the group preserving every cell setwise as well as the input graph and colors. We seek to verify that the cells are exactly the $K$-orbits.

Join different nonsingleton cells if their adjacency is neither empty nor complete. Require all singleton-to-cell adjacencies to be uniform. When the cells are $K$-orbits, each nonsingleton cell carries a primitive action since its degree is prime. By [Coupled, Section 1](Coupled.md), each connected component of this auxiliary graph gives an independent factor $F$ acting faithfully on each of its cells. This applies to the graph with the proposed cells as additional colors. All cells of that component have the same prime size $p$. Indeed if two sizes satisfy $p>q$ then $p$ divides $|F|$ by transitivity, whereas $|F|$ divides $q!$ by faithfulness.

Check equality of sizes on each component and distinctness of neighborhoods on both sides of every edge. Given a permutation on any one cell, extension preserving the cells of the component is forced, if possible, by matching neighborhoods along a spanning tree. Verify the extension directly, using the identity outside. This gives a deterministic polynomial-time test on every proposal.

## 2. Structure on a component

Assume for this section that the cells really are the orbits of the group being considered, which is the full group with cell colors imposed. We call the component **synchronized** if its cells can be written as rows of $p$ columns with every simultaneous permutation of the columns available. In that case $F$ is exactly the diagonal copy of $S_p$, by faithfulness. Entries within and between rows depend only on the rows and equality of the columns.

Choose a minimal nontrivial normal subgroup $T$ of $F$. It is transitive on every row since the orbits of a normal subgroup form blocks and all actions are faithful. In particular $p$ divides $|T|$. It is a direct product of isomorphic simple groups. Since $p^2$ does not divide $p!$, there can be only one factor. If $T$ is abelian, it is cyclic of order $p$ and $F$ embeds in the normalizer of a regular cycle, the affine group on the prime field. Its Sylow $p$-subgroup is unique. Nonidentity affine maps fix at most one point on any row.

Otherwise $T$ is nonabelian simple. Use [Guralnick's prime-power index theorem](https://doi.org/10.1016/0021-8693(83)90190-4) and the [prime-degree list of Jones and Zvonkin](https://doi.org/10.1016/j.exmath.2022.11.002). In prime degree the actions of $T$ are doubly transitive. Apart from degrees 11 and 23, inequivalent actions at the same prime degree are possible only for the point and hyperplane actions of a projective linear simple group in dimension $d\ge3$. The degree is then
$$
 p=(q^d-1)/(q-1)
$$
for a prime power $q$. Here equivalence means an equivariant bijection for the **same** abstract group. In this last case the stabilizer description in the index theorem gives the two actions in common coordinates. In particular $T$ has just the incidence and nonincidence orbits across the two types. This also follows by choosing adapted bases for the point and hyperplane, correcting determinants by a diagonal scaling.

Each row therefore induces an empty or complete graph. If every nonuniform rectangle between distinct rows is a matching or its complement, the component is synchronized. Indeed these matchings are equivariant bijections for $T$. Composing them around any loop gives the identity, because the centralizer of a doubly transitive group of degree greater than two is trivial. A commuting map must send every point to a fixed point of its stabilizer. Thus the matchings align all rows consistently, and every simultaneous permutation preserves the graph. Conversely in a nonsynchronized component there must be a nonuniform rectangle that is neither kind of matching. Outside degrees 11 and 23 it is projective incidence or its complement, since actions of the same type admit only equality and inequality after alignment.

**Motion lemma.** In every nonsynchronized component each nonidentity element moves more than half of every row.

In the affine case this follows above, with degree two necessarily synchronized. For projective incidence, view one side as points, the other as hyperplanes, using the dual space if necessary. Each row of this component participates in such a description, with the same two actions up to equivalence. It suffices to bound fixed points on the two sides of the one incidence rectangle just found.

Indeed an equivariant bijection for $T$ between rows remains equivariant for $F$, since conjugating it by any member of $F$ gives another such bijection by normality, and it is unique.

Lines are recovered as intersections of all hyperplanes containing two distinct points. Take a moved point $x$ with image $y$. Of the $(p-1)/q$ lines through $x$, each except $xy$ contains at most one fixed point, since two would force the line to contain $y$. The line $xy$ has at most $q-1$ fixed points. The total is at most $(p-1)/q+q-2$, strictly less than $p/2$. For $q=2$ this is immediate and for $q\ge3$ use $p\ge q^2+q+1$. Duality gives the same result on hyperplanes.

For $p=11,23$, start with a nonmatching rectangle as above. Every row is joined by a chain of nonuniform rectangles to it. Moving along a matching or complementary matching gives equivalent actions of $F$ on the two sides. It therefore suffices to prove the bound on each nonmatching nonuniform rectangle, taking the first such edge encountered from a given row. Complement if necessary so the common valency satisfies $2\le k\le(p-1)/2$. Distinct columns have a constant intersection size $\lambda$ by double transitivity. Counting gives $k(k-1)=\lambda(p-1)$. The prime $(p-1)/2$ must divide $k(k-1)$, so $k=(p-1)/2$. A nonidentity element moves some column, by faithfulness, hence moves all $2(k-\lambda)=(p+1)/2$ points of the symmetric difference of its old and new neighborhoods. Interchange the sides for the other bound.

## 3. Recovering the group with proposed cells

The following test returns only automorphisms preserving all proposed cells. At the end require that the generated group be transitive on each cell. Thus success itself implies that the full group $K$ with the extra cell colors has precisely these orbits. We now prove that in that situation the test has a unique success and gives the entire group.

Process components independently in deterministic order. Fix one root cell on each. For $p\le23$ test all root permutations by extension. Otherwise guess a canonical group table on the root as in [History](History.md), recompute it from its entries, check transitivity and require all its generators to extend. This specifies a subgroup of the full root action. Extract a $p$-cycle $c$ in that subgroup by [Kantor's Sylow algorithm](https://www.sciencedirect.com/science/article/pii/0022000085900522), since $p$ divides its order and $p^2$ does not divide $p!$.

Here is a polynomial list of permutations depending on $c$. Test all by extension and require that the successful ones together with the proposed generators generate exactly the guessed group on the root. This last equality is checked by ordinary permutation group membership.

* Test all transpositions. These suffice if the component is synchronized.
* Test the $p(p-1)$ normalizer elements of $\langle c\rangle$, the affine permutations in cycle coordinates. These include the full group in the abelian minimal normal case.
* For every $d\ge3$ and prime power $q$ with $p=(q^d-1)/(q-1)$ try the following projective coordinates. Fix a root vertex $x_0$. For every $\alpha$ in the multiplicative group of $\mathbb F_{q^d}$ whose image modulo $\mathbb F_q^\times$ has order $p$, label $c^i x_0$ by the line $[\alpha^i]$ over $\mathbb F_q$. In each such labeling test generators of the projective special linear group. For instance use elementary matrices with one off-diagonal entry. Retain the extensions of the successful permutations.

These loops are polynomial. One has $q^d=p(q-1)+1\le p^2$ and $d=O(\log p)$. A field in this size range can be presented by trying monic polynomials with trial division. The subfield consists of the solutions of $z^q=z$, and one can choose an ordered basis for the extension by successively extending independent sets. Elementary matrices generate by elimination.

For correctness in the projective case, the cycle $c$ lies in $T$ since $p$ divides $|T|$ and does not divide $[F:T]$. Take a linear representative of $c$ in the true root model (use the dual vector space for hyperplanes). It has no proper nonzero invariant subspace since the corresponding points would form a nonempty proper invariant subset of a single cycle. Hence the vector space is a simple module over $\mathbb F_q[z]$, with $z$ acting by the representative. It is the quotient by an irreducible polynomial of degree $d$, so in field coordinates the representative is multiplication by some $\alpha$. A scalar multiplication in this extension field lets the line of $x_0$ be $[1]$. Changing the vector-space basis preserves the projective special linear group since it is normal in the projective general linear group. Thus some trial includes generators of the true $T$.

Finally $F=T N_F(\langle c\rangle)$, since the conjugates of $\langle c\rangle$ in $F$ are Sylow subgroups of $T$ and conjugate there. The normalizer trials supply this last factor. Therefore in every case the guessed group must equal the full projection, irrespective of the cycle extracted from the proposal. Conversely the full canonical table passes. Lifting its generators gives exactly the component group by faithfulness. This proves uniqueness for the entire partition.

For comparison, [Muzychuk and Tinhofer](https://doi.org/10.37236/1363) give deterministic recognition of circulants of prime order. Here an individual row could induce just an empty graph while its action is constrained by the rectangles to other rows.

## 4. Which true orbits can split?

Write $G$ for the full group without the proposed colors. An accepted proposal so far refines the true orbits, since $K\le G$. Every actual singleton is forced, so an exact singleton count prevents any new ones. If the prime set admits no additive relation as in Theorem 2, no prime row can split either, proving the first unconditional claim. If all nonsingleton orbits have one common prime size, there is no need to supply that prime. Require just that all proposed nonsingleton cells have a common prime size, which must then divide the true prime size and equal it.

For arbitrary primes consider a true nonsynchronized component and a true row $U$ of size $p$ in it. The nonuniform components of the proposed cells are independent for the **full** group $K$ by Section 1.

If two of them met $U$, each would have an element acting nontrivially on $U$, supported there on its own portion. By the motion lemma each portion has more than $p/2$ points, impossible. Thus all cells inside $U$ have the same prime size by Section 1. This size divides $p$, forcing just one cell. Consequently Theorem 2 works without any restriction on the set of primes whenever no true synchronized component has prime size $p\ge5$ per row. Sizes 2 and 3 cannot split.

Consider now a true synchronized component. Each proposed refinement induces partitions of its $p$ column labels, one per row. Its factor of $K$ is exactly the product of symmetric groups on the parts of their common refinement, acting simultaneously on all rows. This follows because each part may be permuted arbitrarily, and preserving each named cell forces membership in every indicated part to be preserved. Since the cells are $K$-orbits, the parts are identical across rows. Each part gives one proposed nonuniform component. On a part of size at least two every formerly nonuniform pair of rows still distinguishes matching from nonmatching columns, and there are no nonuniform rectangles between different parts. This proves the assertion also for a single row.

## 5. Unconditional ambiguity bounds

Retain an exact singleton count. For every true synchronized component $C$ whose row size $p_C$ can split as an allowed sum, the number of choices on that component is bounded by
$$
 A(p)=\sum_{\mathcal B}\frac{p!}{\prod_{B\in\mathcal B}|B|!},
$$
where the sum ranges over set partitions of $p$ labeled columns into allowed prime sizes, including the unsplit choice. In fact the verifier so far, followed by guessing a comparison least modulo $K$, has **exactly** $\prod_C A(p_C)$ paths on positives. Every such splitting is realized by the indicated direct product, while a fixed partition contributes $[G:K]$ cosets. Every negative has zero paths. Lexicographic minimization and all group order operations are as in [History](History.md).

In particular let $s=\sum_C p_C\log_2 p_C$. The bound is $2^{O(s)}$ by encoding a partition by the least label of each part and using $p!\le p^p$. This gives promise FewP for $s=O(\log n)$ and quasipolynomial ambiguity for polylogarithmic $s$, regardless of the number of rows in these components or the sizes of the other components.

One may also supply an upper bound on the singleton count with additive error at most $b$, allowing any count up to that bound. Here assume synchronized components of row size at least five are absent. The ambiguity is at most $2^{O(b\log^2(n+2))}$, improving to $(n+1)^{O_d(b)}$ if each component group has order at most $n^d$ for fixed $d$.

Indeed every split component needs a new singleton by Section 4, so at most $b$ components split. In a nonsynchronized true component at most one proposed nonuniform component can act nontrivially. Each such action would move more than half of each true row by faithfulness and the motion lemma. All nonsingleton proposed cells there thus have one common prime size, say $q$. An element of order $q$ in their factor acts as a cycle on **every** one of these cells by faithfulness. Its cycles including fixed points determine the whole proposed partition there. If there are only singletons use the identity. Hence there are at most $|F|$ choices, and the index cost is also at most $|F|$. Moreover $|F|\le 2^{O(\log^2(n+2))}$ by Section 2 and the prime-degree list cited there. In the projective case one can also bound $|T|$ by $q_0^{d_0^2}$ in dimension $d_0$ over the field of order $q_0$, with $q_0^{d_0-1}\le n$, and $[F:T]\le p(p-1)$ by the normalizer argument. Synchronized components of degrees two and three have bounded order. Choosing the affected components gives the stated bounds.

## 6. Testing a possible exchange of two columns

Assume now a promise-UP verifier for nonisomorphism of rigid graphs. Return to an exact singleton count and allow all prime sizes. We give a polynomial list of additional tests for the proposed partition. It is essential that the tests on the true proposal are promised negatives of isomorphism and that every false surviving proposal has at least one test on a promised isomorphic pair.

Take two different proposed nonuniform components $C,D$ of respective prime row sizes $q,r$ with $r\ge3$. Try to display both as synchronized arrays. Always check any display by verifying the simultaneous transpositions as graph automorphisms supported in that array. Skip pairs if the following deterministic construction fails. For a split inside a true synchronized component at least one part is odd, since the total is odd. Therefore one may take that part for $D$.

In $D$ the matching between two rows joined by a nonuniform edge must be the minority relation, since $r\ge3$. Start with any deterministic column order on one row and propagate along a spanning tree. This recovers the true alignment up to a single permutation whenever the display exists. For each pair of rows of $D$, including a repeated row, write $T_D$ for the symmetric matrix of adjacency between **different** columns. If $q\ge3$, align $C$ in the same manner.

When $q=2$ a matching and its complement are indistinguishable by frequency. To resolve this write $B$ for the matrix between rows of $C$ and $D$, constant on each rectangle between these components. For each row $i$ of $C$ choose deterministically a row $u(i)$ of $D$ whose row in $T_D$ equals $B(i,\cdot)$. If any does not exist skip the test. Use
$$
 T_C(i,j)=T_D(u(i),u(j))
$$
as the proposed different-column value. Along nonuniform edges of $C$, align by the relation **different from** this value, again using a spanning tree. In a genuine split into parts of the same synchronized array, the corresponding row in $D$ is always one choice, and duplicate rows of $T_D$ are also duplicate columns by symmetry. Hence the computed values are correct even with repetitions. This recovers both arrays in the genuine split.

Choose one column $U$ in $C$ and one $V$ in $D$. Form the two induced graphs with vertex colors consisting of the original color and the adjacency vector to every specific vertex outside $U\cup V$ in input order. Use no proposed-cell colors. Require a successful certificate of rigid nonisomorphism on this pair. Run all indicated tests in deterministic order.

Here are the three checks justifying the promise.

* If the proposal is true, each column takes one point per distinct true orbit. A color-preserving automorphism of the induced graph on $U$ extends by the identity. Indeed its incidences to $V$ are already recorded via another column of $D$, since incidence across the two arrays is constant on row pairs. Thus it must be trivial. The same argument applies to $V$. This rigidity argument also applies to both chosen columns in the genuine split, since they too take at most one point per true orbit.

* If $w:U\to V$ is a color-preserving isomorphism, exchanging $U$ and $V$ by $w,w^{-1}$ and fixing their exterior is an automorphism. Only edges between the two columns need checking. Write $v'$ for the copy of $v\in V$ in another column of $D$, and $A$ for adjacency. For $i,j\in U$,
$$
 A(i,w(j))=A(i,w(j)')=A(w(i),w(j)')=A(w(i)',w(j))=A(w(i)',j)=A(w(i),j).
$$
The middle equality uses the simultaneous column swap in $D$. Such an exchange contradicts distinct true orbits if the proposal is true.
* In a false proposal surviving Section 4, choose a split synchronized component and two of its parts as above. The recovered columns admit exactly this exchange, a simultaneous column transposition of the original array. Thus at least one rigid isomorphic pair is tested, on which the nonisomorphism verifier has no accepting path. Its behavior on other pairs cannot save the proposal.

All tests on the true proposal have unique successes. This proves the direction from rigid nonisomorphism to full group recovery. A final guess of a comparison least modulo the recovered full group gives exactly one path on isomorphic pairs and zero otherwise.

**Further unconditional case.** In the sum parameter $s$ of Section 5 one can omit any synchronized component whose nonuniform graph on the rows has degree at most a fixed constant. Use just the tests described next, without the rigid nonisomorphism hypothesis, retaining an upper bound instead of the exact count.

For a displayed pair let $i'$ denote the copy of $i$ in a spare column of its array, using one fixed spare per array. The symmetric matrix $d_U(i,j)=A(i,j')$ on $U$ records the different-column values. Every bijection $w$ preserving the exterior colors preserves these matrices across $U,V$. Indeed
$$
 A(i,j')=A(w(i),j')=A(w(i),j)=A(w(i)',j)
        =A(w(i)',w(j))=A(w(i),w(j)').
$$

It suffices to compare the two exterior-colored graphs with edges at distinct pairs where $A$ and $d$ disagree. These edges give precisely the nonuniform graph on the rows in the correctly aligned split. When both degrees are bounded use [Luks's bounded-valence algorithm](https://doi.org/10.1016/0022-0000(82)90009-5), rejecting on isomorphism. Otherwise skip this test. The exchange argument proves that the true partition passes and every splitting of a component of the indicated kind fails. This gives UP when all potentially split synchronized components have bounded nonuniform degree, independently of the number or sizes of the nonsynchronized components.

## 7. The converse and a dichotomy for fixed sets of primes

Colored rigid graphs can always be encoded as connected uncolored rigid graphs. Add a universal vertex of fresh color. To each vertex including this one attach three pendant paths of lengths 1, 2 and $3+i$ for its color number $i$, using a common compressed palette. The old vertices and the hub are exactly those of degree at least three. Each path is fixed once its attachment vertex is fixed, and the lengths recover colors. Thus isomorphisms extend uniquely and restrict correctly.

For two rigid inputs $X,Y$ take their connected encodings. Form the disjoint union of two copies of the first and three of the second. Its orbits have size five if isomorphic and sizes two and three otherwise. Its automorphism order is $5!$ in the first case and $2!3!$ in the second. An unambiguous group order computation therefore gives rigid nonisomorphism in promise UP. Computing order from generators uses polynomial time. This finishes Theorem 1.

More generally fix any allowed prime set with a relation $p=q_1+\cdots+q_k$ among its members, $k\ge2$. Make $k$ rigid graphs, the $i$th consisting of $k$ distinctly tagged slots, with $X$ in slot $i$ and $Y$ in every other slot, using the same tags throughout. Encode each as a connected rigid graph. They are all isomorphic if $X\cong Y$, and pairwise nonisomorphic otherwise. Take $q_i$ copies of the $i$th.

The order is $p!$ versus $\prod_i q_i!$, distinct by the multinomial coefficient. The relation is fixed, so this is polynomial. Thus for every fixed polynomial-time recognizable prime set the no-sum case gives unconditional unambiguous group recovery and the other case gives exactly the equivalence in Theorem 1. No separation of these complexity possibilities is assumed.

**Graph Automorphism.** Equivalently, the condition in Theorem 1 is $\mathrm{GA}\in\mathrm{coUP}$, or $\mathrm{GA}\in\mathrm{UP}\cap\mathrm{coUP}$, where GA asks whether a graph has a nonidentity automorphism. This part uses the [smart reduction of Allender, Grochow, van Melkebeek, Moore and Morgan](https://pages.cs.wisc.edu/~dieter/Papers/gi-mktp-note.pdf). In one direction, the disjoint union of the two connected rigid encodings is rigid exactly for nonisomorphic inputs. For the other direction check the pointwise stabilizers of the prefixes of $1,\ldots,n$ in decreasing prefix length. The whole list has trivial stabilizer. When the prefix through $k$ has trivial stabilizer, test whether an automorphism fixes the earlier prefix and moves $k$. For each $i,j>k$, pin corresponding earlier vertices and require the two additional matches $k\mapsto i$, $j\mapsto k$ by fresh colors. Both graphs are rigid since both distinguish $k$. Every moving automorphism gives some such pair. Stop at the first yes, or continue to the next shorter prefix if all answers are no. Both answers on these queries have unique certificates under condition 2, since comparison of rigid graphs already has at most one isomorphism. This gives one accepting transcript for the correct decision and none for its opposite.

## 8. Coarse approximation on a restricted graph family

Fix $0<\varepsilon<1$. Each of the following unambiguous function tasks, restricted even to **3-connected graphs without nontrivial modules and with all orbits of prime size**, is equivalent to the conditions of Theorem 1. An approximation below is a positive rational with a polynomial-length encoding. A two-sided factor $f$ allows the interval $[v/f,fv]$ for actual value $v$.


* Approximate the automorphism order within two-sided factor $2^{n^{1-\varepsilon}}$.
* Approximate the number of vertex orbits, or separately the size of the largest orbit, by an upper estimate within factor $n^{1-\varepsilon}$. A lower estimate works as well.
* For either of the latter two statistics, use two-sided factor $n^{(1-\varepsilon)/2}$.

Exact recovery gives all these functions. For the converse take uncolored rigid inputs $X,Y$ of equal size $m$. Unequal sizes are immediate. Fix an integer $C>(1-\varepsilon)/\varepsilon$ and find an odd prime $P$ between $m^C$ and $2m^C$ by Bertrand's postulate and trial division. Bounded cases will be treated directly. Put $k=(P-1)/2$, $\ell=\lceil\log k\rceil$. For each of $k$ distinct binary words of length $\ell$, make a rigid graph of $\ell$ slots as above, using $X$ or $Y$ according to each bit. All connected uncolored encodings have the same size $N=O(m\ell^2)$ since the number of colors is $O(\ell)$. They are all isomorphic on yes instances and pairwise nonisomorphic on no instances. Form $Z$ using two copies of each except three of the last. The automorphism orders on yes and no instances are respectively
$$
 P!\quad\text{and}\quad 6\cdot 2^{k-1}.
$$
The orbit counts are $N$ and $kN$, and the largest orbit sizes are $P$ and $3$. Every orbit has prime size.

Take the complement of $Z$, which is connected, attach one private leaf to each vertex, and complement again to obtain $W$. The middle graph distinguishes originals from leaves by degree and forces the action on leaves, so $W$ preserves the orders and orbit sizes, doubling both orbit counts. The leaves form a clique in $W$ and each original is adjacent to all but its own leaf among them. Thus deletion of any two or fewer vertices leaves a connected graph for large $m$.

A module is a set seen uniformly by every outside vertex. Complementation preserves modules. In the middle graph a module containing two originals contains both private leaves, since each distinguishes the originals. Two leaves similarly force both owners. An original and a leaf of another owner force the original's own leaf. An owner together with its own leaf forces all adjacent originals, hence by connectivity the entire graph. This excludes all modules of sizes between $2$ and $|W|-1$.

Here $n=2PN$ and $n^{1-\varepsilon}=o(P)$ by the choice of $C$. The ratio for either orbit statistic is $\Theta(P)$, and the binary logarithm of the order ratio is $\Theta(P\log P)$, already by using the largest half of the factorial's factors. Thus the relevant approximation intervals are disjoint. One can distinguish the known alternatives by comparing the square of a two-sided estimate with the product of the alternatives, or a one-sided estimate with the appropriate exact endpoint. The finitely many remaining sizes can be decided directly. This gives the required unique certificate for rigid nonisomorphism.

The equivalence concerns recovery and approximation. It does not assert the reverse implication from a UP verifier for positive isomorphism on this family to unambiguous group recovery.

