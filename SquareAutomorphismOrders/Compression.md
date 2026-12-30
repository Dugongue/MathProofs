# A single quotient controlled by every prime

Write $a(X)=|\operatorname{Aut}X|$ for an explicitly given simple graph on $n\ge1$ vertices. Colors, if present, are fixed. For a prime $p$ put

$$
 d_p=\nu_p(n!/a(X)),\qquad s_p(m)=\text{sum of the base-}p\text{ digits of }m .
$$

Thus $d_p$ measures how many factors of $p$ are missing from the largest possible group order, counting multiplicities. It can be small even when the ordinary index is huge.

## Theorem 1

One deterministic polynomial-time construction, independent of $p$, gives a colored graph $R$ with $t$ vertices and a positive integer $M$ such that

$$
 a(X)=M a(R),\qquad
 t\le 2p d_p+s_p(n)-s_p(2d_p)-\sum_{i=1}^t(s_p(b_i)-1)
 \quad\text{for every prime }p.
$$

Here $b_i$ is the number of original vertices represented by final vertex $i$. Isomorphism is preserved and reflected if colors are assigned jointly on two inputs. In particular the same quotient works for the full order, the square test and graph comparison. It has no automorphism consisting of a single cycle of prime length with all other vertices fixed.

### Step 1. Contraction

A module is a vertex set seen uniformly from each vertex outside it. Two vertices are twins here if they have the same color and form a module. Including equality gives an equivalence relation, since the corresponding transpositions generate all transpositions in a connected set of such pairs. Its classes induce cliques or independent sets.

Simultaneously contract the following sets, leaving remaining vertices as singletons.

1. All nonsingleton full twin classes.
2. All monochromatic modules of prime size whose induced graph is vertex-transitive and neither empty nor complete.

To justify the second rule, a vertex-transitive graph on a prime number of vertices has a full cycle by orbit-stabilizer and Cauchy's theorem. In the nonconstant case it and its complement are connected, since components would have equal sizes dividing the prime. Such a graph has no proper nonsingleton module. Indeed its maximal proper modules partition it. If two overlap without containment, their union is a module by the outside-neighbor test, so maximality forces the union to be everything. The three parts given by intersection and the two differences have all cross edges present or all absent, by applying the module condition from each difference. This contradicts connectivity of the graph or its complement. The partition is invariant, so its part sizes divide the prime and must be one.

A module of the second kind cannot overlap another module without containment. Otherwise both its intersection with and difference from the other module would be modules within it. For the difference, a vertex in the intersection sees the difference as does a fixed vertex of the other module outside the first, by the two module conditions. The intersection and difference are both nonempty and one has size at least two. This proves the assertion. Containment between distinct second-kind modules is impossible by the preceding paragraph. A twin class and such a module cannot contain one another either. The rule is therefore disjoint and invariant.

Find each second-kind module as the least module containing a pair. Start at the pair and repeatedly add any outside vertex seeing both a neighbor and a nonneighbor inside. Every addition is forced. Any pair in a second-kind module generates the whole module by the absence of internal proper nonsingleton modules. Test prime sizes by [Muzychuk and Tinhofer's constructive recognition of prime circulants](https://doi.org/10.37236/1363), which finds a cyclic ordering when one exists. This suffices by the full-cycle observation. The two homogeneous cases require no recognition algorithm.

In cyclic coordinates, every automorphism of a nonconstant prime circulant is affine. Indeed a two-transitive action would force a constant edge relation. The prime-degree theorem of Burnside gives an affine action otherwise, with normal translation group, which must be the displayed order-$p$ subgroup by Sylow uniqueness. See [Müller's proof](https://arxiv.org/abs/math/0310200). Every isomorphism between two such graphs conjugates the translation groups and is also affine. Trying the affine maps gives both an isomorphism type (minimum adjacency string over these maps) and the exact automorphism order. For twin classes use the size, the internal bit and the factorial.

Color each new point by the old common color and the internal colored type, reserving a separate singleton tag. Put an edge between two points according to their uniform cross adjacency. Every original isomorphism respects the partition and every color-preserving quotient isomorphism lifts by independent choices inside the classes. Multiply the accumulated factor by all internal group orders. Repeat while a contraction occurs. There are fewer than $n$ contracting rounds. Intern color records by sorting to avoid repeated expansion. On paired inputs use joint dictionaries and retain singleton tags in both graphs at every synchronized round.

A single $p$-cycle in the remaining group would have monochromatic modular support, since all outside vertices are fixed. Its support would trigger one of the two rules. This proves the asserted terminal property. For the size proof one could alternatively test transitivity and types directly with GI on the small prime blocks for a single chosen small prime, using twins and just that prime's modules.

### Step 2. Counting missing rotations

Fix any prime $p$. Let $n_c$ be final color class sizes, $q_c=\lfloor n_c/p\rfloor$, $q=\sum_c q_c$, and put

$$
 Y=\prod_c S_{n_c},\qquad A=\nu_p(|Y|),\qquad
 e=A-\nu_p(a(R)).
$$

Inside a Sylow $p$-subgroup of $Y$ there is a bottom group $B$ of $q$ independent rotations of disjoint $p$-sets. For example, in each cell rotate the blocks, permute them by a Sylow group on $q_c$ letters and fix the remainder. This has the required order by the factorial valuation formula. Conjugate within $Y$ so the Sylow group contains a Sylow group $P$ of $\operatorname{Aut}R$. Then $U=B\cap P$ is a linear subspace of $\mathbb F_p^q$ of codimension at most $e$, by the index inequality.

Every nonzero coordinate functional on $U$ has a different nonzero coordinate proportional to it. Otherwise its coordinate can rotate independently in every projection onto that coordinate and one other coordinate, since two nonproportional nonzero functionals are independent. This suffices for a single rotation to preserve every edge and nonedge. For each pair of vertices one may use a different element of $U$ agreeing with the rotation there. The same holds for vertex colors. The rotation would be an automorphism, contrary to termination.

Grouping the nonzero functionals by proportionality now gives $\dim U\le q/2$, since the coordinates span the dual. In particular $q\le 2e$.

### Step 3. Keeping the full group order

The final partition into original blocks is invariant. Its action is exactly $\operatorname{Aut}R$ by the recorded types and repeated lifting. Equal colors have equal block sizes. The kernel acts within the blocks, so

$$
 \nu_p(a(X))\le\sum_i\nu_p(b_i!)+ A-e,\qquad e\le d_p .
$$

For the second inequality, the product of the within-block symmetric groups extended by independent permutations of equally colored blocks embeds in $S_n$. Its order is $|Y|\prod_i b_i!$. This step is important because replacing $Y$ by $S_t$ could charge symmetries exchanging blocks of different sizes.

Write $E=\sum_i(s_p(b_i)-1)$. Using $(p-1)\nu_p(h!)=h-s_p(h)$ gives

$$
 t\le s_p(n)-E+(p-1)d_p+(p-1)A-(p-1)e.
$$

Now $(p-1)A=pq-\sum_c s_p(q_c)$, and digit sums are subadditive. Since $q\le2e\le2d_p$,

$$
 t\le s_p(n)-E+(p-1)d_p+\tfrac{p+1}{2}q-s_p(q)
 \le s_p(n)-E+2p d_p-s_p(2d_p).
$$

The last step uses $s_p(q+1)-s_p(q)\le1$. This completes the proof.

## Consequences

* Fix any positive integer constant $C$. On graphs admitting a prime $p\le\lceil\log_2(n+2)\rceil^C$ with $d_p\le\lceil\log_2(n+2)\rceil^C$, the exact order and SquareAut are computable in deterministic polynomial time. The class itself is recognizable in polynomial time. Use the bound to reject excessive $t$ before calculating any unknown order. Otherwise use [Babai's quasipolynomial GI algorithm](https://arxiv.org/abs/1512.03547) on the polylogarithmic residual, computing orbit sizes by pinned comparisons. Polynomial expansion in $t$ for color elimination is harmless. Recover the order, then test the defining condition by trial division. Joint reduction also decides GI on this class.
* For a single prime valuation one may additionally fix every terminal color class of size less than $p$ pointwise. A Sylow $p$-group already does so. Delete these vertices and encode adjacencies to them as extra colors. There remain at most $(2p-1)q\le(4p-2)d_p$ points, with the same residual valuation. Along with $M$ this determines the original valuation.
* Maximal valuation $d_p=0$ is testable in polynomial time even for a varying prime. If any final color has at least $p$ points the bound on $q$ rules it out. Otherwise the terminal valuation is zero and one compares $\nu_p(M)$ to $\nu_p(n!)$. For $p>n$ equality is automatic.

## Two size checks

For $p\ge3$ take $m=2p-1$ disjoint copies of the star with $p^2$ leaves. The order is $(p^2!)^m m!$ and $n=m(1+p^2)$. The base-$p$ digits of $m$ and $mp^2$ occupy disjoint positions, giving $d_p=\nu_p(m!)=1$. After twin contraction the graph is a matching on two differently colored sides, with no single cycle supported in one side. No further contraction occurs. Hence $t=4p-2$, attaining both the valuation-only bound and the full bound since $s_p(n)=2p$ and $s_p(2)=2$.

For the digit term, replace the vertices of a path of length at least three by independent twin classes of distinct sizes $1,p,p^2,\ldots$ in sequence. The path has no twins. All quotient vertices acquire distinct types, $d_p=0$ by absence of carries, and $t=s_p(n)$. Thus even maximal valuation need not leave a bounded number of vertices when all other prime factors are retained.
