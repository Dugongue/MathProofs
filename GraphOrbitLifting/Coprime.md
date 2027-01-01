# Pair transport with growing color classes and unrestricted Sylow primes

Write $\widehat\Gamma_t$ for groups all of whose composition factors embed in $S_t$, **including** the cyclic factors. Take $t\ge5$. Write $L$ for the total explicit input size, including group degrees, generators and the objects on which they act. Put
$$
                     F(t,L)=2^{O(\log^2(t+2))}L^{O(1)}.
$$
The exponents are absolute. We use the complete string transporter of [Ye, Chu and Zhang, Section 3](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf), which relies on [Ye, Corollary 24.12](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). We take this preprint input as stated. It handles a generated group in $\widehat\Gamma_t$ acting on an explicit domain, returning a representative and stabilizer generators in time $F(t,L)$, or emptiness. No excluded-minor hypothesis is used for this subroutine. We keep a faithful domain alongside any induced action and restore its kernel.

We give a reduction that permits a large prime outside this bound. In the application, separate reductions at different primes use the **same** evolving correspondence on the names of orbits. No full automorphism group, orbit count or order will be supplied in the unambiguous application.

## 1. A normal prime-power kernel

**Theorem 1.** Suppose $U$ is an explicit permutation group with a given normal $p$-subgroup $N$ and $U/N\in\widehat\Gamma_t$. Complete string transport inside a coset of $U$ takes time $F(t,L)$, with no bound on $p$ in terms of $t$.

**Proof.** Use left actions and pull the target back through the given coset representative. When $N=1$ or $p\le t$, the cited theorem applies by extension closure. Otherwise $p$ is at most the faithful degree, and $U/N$ has order prime to $p$. Impose color indicators successively, keeping a representative times the entire source stabilizer after each step. Any remaining subgroup $B$ has normal Sylow subgroup $B\cap N$, with quotient embedding in $U/N$. Thus it suffices to transport one indicator vector $v$ to $w$ in the permutation module $M=\mathbb F_p^\Omega$ of the explicit action.

Form the $U$-stable filtration
$$
 M_0=M,\qquad M_{i+1}=\sum_{g\in N}(g-1)M_i .
$$
Generator differences suffice by telescoping words. Stability follows from normality. Every nonzero $M_i$ has a nonzero $N$-invariant functional, since counting orbits on its dual modulo $p$ gives a multiple of $p$ fixed vectors including zero. Such a functional kills $M_{i+1}$. Hence there are at most $|\Omega|$ strict steps to zero, and $N$ acts trivially on each successive quotient.

Suppose $uB$ is precisely the solution modulo $M_i$, starting with $U$. On the affine fiber
$$
              v+M_i/M_{i+1}
$$
the group $B$ acts and the new target is $u^{-1}w$ modulo $M_{i+1}$. The normal Sylow subgroup $R=B\cap N$ acts by translations with image the subspace
$$
           W=\{rv-v+M_{i+1}\mid r\in R\}\le M_i/M_{i+1}.
$$
Conjugation makes $W$ invariant under the linear parts of $B$. Compute it on generators. Products of generator powers lift any translation by linear algebra. Its kernel in $R$ is also computable by the homomorphism to the additive group of $W$, represented by disjoint $p$-cycles for basis vectors.

After factoring by $W$, the affine action factors through $B/R$ and has a fixed point by averaging any point over this group of order prime to $p$. Find one by solving the generator equations. Use it as origin. The resulting vector space is
$$
                       V=(M_i/M_{i+1})/W.
$$
Take a complement $C$ to $R$ in $B$, as justified below. The quotient $M_i\to V$ has a $C$-equivariant linear section by averaging a section over $C$, or by Maschke's theorem. Find it by linear equations for a right inverse intertwining the generators. Thus transport between the two translated vectors in $V$ is exactly transport of their section images in $M$ by $C$. These images are ordinary strings of field elements on $\Omega$, and $C\cong B/R\in\widehat\Gamma_t$. Only one call to the cited string algorithm is needed at this stage.

If the answer in $C$ is $c_0D$, lift $c_0$ to $r_0 c_0$ sending the original source to the target in the fiber, using the translation discrepancy in $W$. For each generator $d$ of $D$, lift $d$ to $r_d d$ fixing the original source by the same operation. Together with the translation kernel in $R$ these generate the full fiber stabilizer, by projection to $B/R$. Multiply the new representative on the left by $u$. This establishes the induction, with emptiness propagated at any stage.

### Finding the complement without listing a vector space

Use standard constructive permutation group operations for kernels, Sylow subgroups, membership words and polynomial presentations. See [Kantor and Luks, Computing in quotient groups](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=3). In particular the unique Sylow subgroup $R$ can be found directly in $B$. Words may be given by straight-line programs. We detail why the splitting step needs only linear equations.

Take the characteristic series from $R$ to $1$ obtained by replacing each $J$ by $J'J^p$ (commutators and $p$th powers). This is proper at every nontrivial step by the Frattini theorem. It is computed by adjoining the powers of generators to the derived group. All layers are elementary abelian and normal in the ambient action. For a layer $J/K$, start with $T\le B$ such that $TR=B$ and $T\cap R=J$, initially $T=B$. Express $J/K$ in basis coordinates by successively adjoining independent generators modulo $K$ and collecting exponents by membership in the preceding subgroup. At most $p$ trials per coordinate suffice.

The extension of $T/J$ by $J/K$ in $T/K$ splits by Schur–Zassenhaus. In particular there exists a crossed homomorphism
$$
 z(st)=z(s)+s z(t),\qquad z(j)=jK\quad(j\in J)
$$
to $J/K$ with its conjugation action. Indeed use the first coordinate of a semidirect decomposition. Solve for its values on generators of $T$ by setting the values on defining relators to zero and prescribing those on generators of $J$. These are linear constraints, since the action is known. The relators suffice by the semidirect product multiplication law. For each generator $s$ choose $j_s\in J$ representing $z(s)$. The elements $j_s^{-1}s$ together with $K$ generate the kernel of $z$, since they map onto $T/J$ and the kernel meets $J$ in $K$. Replace $T$ by that kernel and continue. The final $T$ is the required complement.

All domains and intermediate generator lists can be kept polynomial in the original size by strong generator compression. The filtration and the colors require only polynomially many calls on domains of polynomial size, with no nesting of the string algorithm. This proves the time bound. $\square$

### Simultaneous removal of all large normal Sylow subgroups

**Theorem 1a.** Theorem 1 holds with an arbitrary normal nilpotent subgroup $N$ in place of a normal $p$-subgroup. In fact it suffices that all Sylow subgroups at primes $p>t$ be normal and that the quotient by their product belong to $\widehat\Gamma_t$.

**Proof.** The latter hypotheses follow from the former since all primes dividing $|U/N|$ are at most $t$ and nilpotent groups have characteristic Sylow subgroups. Write $P_p$ for the normal Sylow subgroups at the large primes dividing $|U|$. They commute pairwise. For any subgroup $B\le U$, its large Sylow subgroups are $B\cap P_p$. Its quotient by their product embeds into $U/\prod_p P_p$, since subgroups of a nilpotent group split as products of their Sylow subgroups.

After pulling back the target, impose the strings one original $U$-orbit $\Lambda$ at a time. Keep the previous solution coset, pulling back through its representative. The new group is a subgroup of $U$ and need not be transitive on $\Lambda$. On this domain the original $P_p$-orbits all have the same size $m_p$ by normality. An orbit of $\prod_p P_p$ has size $\prod_p m_p$, because its point stabilizer is the product of the individual stabilizers. Consequently
$$
                          \prod_p m_p\le |\Lambda|.
$$
We keep the original faithful representation for all subgroup operations, even when some $m_p=1$.

Fix an ordering of the large primes. For the next prime, use the argument of Theorem 1 on the current subgroup and its normal Sylow subgroup. At this step only the fact that the complement has order prime to this prime was needed for the splitting, averaging and section arguments. Replace the one string call for each section by recursion on the complement with the remaining primes. The complement, as a subgroup of $U$, has none of the primes already processed. If the current Sylow subgroup is trivial, simply continue. At the end the group embeds in $U/\prod_p P_p$, so the cited string theorem applies.

Two details keep this recursion polynomial apart from the single parameter factor.

* Encode all colors at once by distinct unit vectors over the current field, using the union of the two palettes. The permutation module is now a direct sum of at most $2|\Lambda|$ copies of the original module on $\Lambda$. The argument with the translations and the section applies unchanged. An image in this direct sum is one string of vector colors on $\Lambda$. Before descending, replace equal vectors by equal names across the two strings and distinct vectors by distinct names. The next level can therefore re-encode its colors from scratch. The domain and the number of colors do not grow.
* The filtration splits over the copies and, inside each copy, over the current Sylow orbits. Its length is the maximum of the lengths on these summands, each bounded by the summand dimension. Every current Sylow orbit lies in an original $P_p$-orbit. There are at most $m_p$ recursive calls from a node at prime $p$, even when the current subgroup has many orbits.

Thus each depth has at most $\prod_p m_p\le|\Lambda|$ calls. The number of primes, the cost of nonrecursive work per node and the sizes of the compressed inputs to leaf calls are polynomial in the original input size. Summing over the original $U$-orbits proves the stated bound. $\square$

## 2. Nilpotent groups and variable pair labels

The labels of a group $A$ on $X$ are its orbits on $X$ and on $X^2$, in separate sorts. A group is 2-closed when every permutation fixing each pair label setwise belongs to it.

**Theorem 2.** Given 2-closed nilpotent permutation groups $A,A'$ and a coset of allowed label bijections with source group $P\in\widehat\Gamma_t$, one can compute in time $F(t,L)$ the full coset of point bijections inducing such a label bijection, including emptiness. There is no bound on primes of $A,A'$.

Every solution conjugates $A$ onto $A'$ by 2-closedness. This lets us impose constraints respected by conjugators throughout. The reverse implication will be checked from the actual pair incidences.

**Sylow coordinates.** Check equality of group orders. Write $A=\prod_p A_p$ and similarly on the target. On each point orbit $D$ take $D_p$ to be its quotient by the orbits of $\prod_{q\ne p}A_q$. There is a natural identification
$$
                         D=\prod_p D_p,
$$
since a point stabilizer is also the product of its Sylow subgroups, obtained by taking powers of its elements. The action of $A_p$ on the disjoint union $X_p$ of the $D_p$ is faithful and is transitive on each summand. A pair label between $D$ and $E$ is exactly the product of the projected pair labels between $D_p$ and $E_p$. Every projected label is attained, by surjectivity of the coordinate maps. These statements also hold on the target.

First require preservation of the sorts and the two endpoint orbits of every pair label. For each prime require preservation of equality of projected pair labels as a relation on pairs of original labels. The allowed bijections now act on all projected labels by passage to quotients. Retain the original labels throughout. These tests are transports of explicit relations, viewed as strings on Cartesian powers of bounded arity. The same convention applies below to subsets, incidence and quotient tables. When a new domain is a quotient of an invariant subset, check preservation of the subset and its equivalence relation before passing to the quotient. Keep the action on all old data.

**Single-prime transport.** Fix $p$ and the current coset on original labels. We compute the subcoset admitting point lifts on $X_p$. On each transitive summand construct a tree with the summand at the root and its points at the leaves. For any nonsingleton transitive quotient, take the orbits of the center of its faithful image and recurse on the resulting quotient. Each step strictly reduces the degree, since a nontrivial transitive $p$-group has nontrivial center and a central permutation fixing one point fixes every point. The children of a parent are the members of one such central orbit. The induced group of the parent stabilizer on its children is regular abelian. Indeed the center induces a transitive abelian group there, and its centralizer on that orbit is that very regular group. The entire construction is invariant under conjugating bijections. For unequal heights check the height on each root and continue singleton leaves by unary levels as needed.

Root images are prescribed by the original orbit data. Proceed from the roots toward the leaves. Project the pair labels on $X_p$ to ordered pairs of nodes at the next level by the ancestor map. The images are orbits, being equivariant images of orbits. Require preservation of the resulting equality relation on labels. Restrict to projected labels within a common parent and impose incidence with the particular parents at which they occur.

At a parent $B$ the labels that occur on ordered pairs of its children are exactly the displacements of its regular abelian group. Indeed, any group element taking one such pair to another within this parent fixes the parent. Impose the relation
$$
       (B,\lambda(x,y),\lambda(y,z),\lambda(x,z))
$$
for all child triples, where $\lambda$ denotes the projected label. This is the addition table of displacements at $B$. It forces each remaining correspondence to give an isomorphism of the displacement groups there. The parent coordinate permits the same label to occur in several tables.

Choose one origin among the children of each parent on each side. Send origins to origins and transport the displacement from the origin by the prescribed table isomorphism. This lifts every remaining correspondence and respects composition when intermediate origins agree. All other lifts at this step are obtained by independent translations at the target parents. Hence one lifts the representative and the source generators with fixed origins, and includes the independent source translations. This generates exactly the coset at this stage. Any true conjugating solution remains possible.

At all times the kernel on original labels in the enlarged source group is a $p$-group. Initially it is trivial, the new kernel at a lifting step is a product of translation groups, and restrictions only take subgroups. The quotient is a subgroup of $P$. The kernel is obtained by pointwise stabilization of the original labels. Theorem 1 therefore applies at each relation test. Finally impose the label of **every** ordered pair of leaves in $X_p$, including pairs in different trees, by the incidence relation between two leaves and a projected label. Project the solution coset onto the original data. This keeps exactly the label correspondences surviving these tests with a simultaneous lift at this prime.

**Combination.** Repeat on the surviving original data for the next prime. The only shared choices are the original labels. For each surviving data map take the independent lifts in the stored cosets, using permutation group preimages, and form their coordinatewise product within each orbit. The endpoint conditions and the product description of pair labels show that this point map realizes all the original data. Conversely a desired point bijection is a conjugator, and supplies compatible coordinate maps at every step. For the trivial group the orbit sets are singletons, and the endpoint tests alone suffice.

Lift a representative and source generators of the final data coset in this way, using the stored source groups for the generators. Include $A$ as the kernel on labels by 2-closedness. The resulting coset is exact. All trees, tables, powers of bounded arity and lists of compressed generators have size polynomial in $L$. Only polynomially many sequential uses of Theorem 1 on such data occur. This proves Theorem 2. $\square$

## 3. Unambiguous recovery with no bound on Sylow primes

Fix a deterministic polynomial-time isomorphism-invariant coloring of ordered pairs, with common names on all inputs. Include equality and adjacency in these colors. For example, one may use any fixed number of rounds of canonical pair refinement. Fix a polynomial-time computable integer bound $t=t(n)\ge5$ satisfying
$$
                        \log^2(t+2)=O(\log(n+2)).
$$

**Theorem 3.** On the promise that the full automorphism group $G$ of an $n$-vertex graph is nilpotent and each color is a union of at most $t(n)$ of its ordered-pair orbits, full group recovery and its order are unambiguous polynomial time. On two such inputs the same holds for full comparison, giving promise $\mathsf{UP}\cap\mathsf{coUP}$ for isomorphism. No generators or orbit counts are supplied. In fact the recovery procedure is unambiguous on the whole nilpotent promise and has no accepting branch there if the color bound fails.

**Proof.** Guess a subgroup $H$ by its unique prefix encoding. For each successive point stabilizer in the fixed input order record the attainable images of the next point and the lexicographically least group element for each such image. This table generates by successive cancellation. From the generated group recompute the table by orbit calculations and greedy point restrictions inside a coset. Require equality with the guess in a fixed encoding. Test nilpotence, containment in the graph group and the color bound on $H$-orbits. Require $H$ to be 2-closed, using the polynomial algorithm for [supersolvable groups](https://arxiv.org/abs/1912.10217), which applies to finite nilpotent groups.

Allow all permutations of pair labels within each color and of point labels within each corresponding diagonal color. This direct product lies in $\widehat\Gamma_t$. Use Theorem 2 with the same group on both sides. Its output on points is exactly
$$
                            N_G(H).
$$
Indeed each returned map preserves adjacency and conjugates $H$ to itself. Conversely every member of the normalizer induces a permitted label permutation by invariance. Require the result to equal $H$.

Every proper subgroup of a finite nilpotent group is strictly smaller than its normalizer. In the upper central series take the first term not contained in the subgroup. Its commutators with the subgroup lie in the preceding term, so it normalizes the subgroup. Thus on the promise the only possible successful guess is $G$. This group is itself 2-closed since adjacency is constant on its pair orbits. It passes precisely when its orbits meet the bound.

For two successful guesses of equal degree, match labels by sort and color, rejecting unequal multiplicities. Apply Theorem 2 to that coset. Each graph isomorphism conjugates the two full groups and preserves the colors, and every answer preserves adjacency. Thus the returned comparison is exact, including its possible emptiness. Unequal degrees and empty graphs are immediate. The bound on $t$ makes every step polynomial. $\square$

The argument neither assumes a largest allowed Sylow prime nor enumerates every permutation within a color. It does use the full-group promise in the normalizer test. Even among rigid graphs the color hypothesis requires at most $t(n)$ individual ordered pairs per color. No invariant with that guarantee on arbitrary rigid inputs is provided here.

## 4. Combining pieces with arbitrary edges between them

**Corollary 4.** Suppose a polynomial-time isomorphism-invariant rule supplies a rooted tree of vertex subsets. The root is the full vertex set, children partition the parent, and leaves are nonempty and partition the vertices. Children have invariant colors with common names. At every node at most $t(n)$ children have any one color, with the same growth bound as in Theorem 3. Arbitrarily many levels are allowed within polynomial total size.

Suppose each leaf induces a graph satisfying Theorem 3, with its internal pair-color bound allowed to be $t(n)$ in terms of the whole graph. Then full group recovery and comparison are unambiguous polynomial time on the promise. **All edges between different leaves are arbitrary**, subject only to the tree rule being invariant. No nilpotence or color bound on the whole graph is required.

For an ordinary-language version, require instead that each leaf have nilpotent group and the fixed color bound of [Pairs, Theorem 9](Pairs.md) at length $2b$. Then recognition of this domain and both comparison predicates within it are in ordinary $\mathsf{UP}$.

**Proof.** Use a common size parameter on the two graphs of equal order. Recover the internal groups of all leaves unambiguously. For the second version use the supersolvable case of Pairs and additionally check nilpotence. Obtain the exact internal comparison cosets, including emptiness, on all pairs of leaves within and between the two trees. Theorem 2 works with the recovered groups in the first version, and Pairs gives comparison in the second. Isomorphic leaf graphs now define a common type, computed by these comparisons. The computations after recovery are deterministic.

Require preservation of the colored tree with these additional leaf types. Compute the induced coset on leaves by bottom-up tree comparison. A node type consists of its color and the multiset of child types, with internal graph type added at leaves. For equal types choose one child matching by type and recurse. To generate the source group take the internal child groups and lifts of transpositions between equal-type children using the fixed tree comparisons. This is complete by projection onto each child permutation group. The tree group lies in $\widehat\Gamma_t$ by the multiplicity bound and extension closure. Incompatible root types give emptiness.

Lift the tree representative and generators to graph vertices by arbitrary computed internal comparisons between matched leaves. Adjoin the internal automorphism groups independently. This gives exactly the comparison coset ignoring cross edges. Its source group has a normal nilpotent kernel on leaves, the direct product of the internal groups. Its quotient is the induced tree group. Apply Theorem 1a to the adjacency string on ordered pairs. This imposes every cross edge at once and returns the entire graph comparison, since every true isomorphism was admitted by the invariant rule. A self-comparison gives the full group. Polynomially many unique group transcripts compose uniquely. In the ordinary-language version a failed leaf or tree condition leaves no accepting transcript for either in-domain predicate. $\square$

For instance the tree can have a single level of intrinsically colored parts, with at most $t(n)$ parts of each color. The quotient can then have nonabelian alternating factors of growing degree, while the leaf kernels can simultaneously have prime divisors larger than that degree.
