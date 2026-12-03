# Equal multiplicities for two symmetry-characterized graphs

See also: [GrochowFurtherClosures/Graphs.md](../GrochowFurtherClosures/Graphs.md) answers the same Grochow–Urisman Question 1.8, with Golay graph pairs and modulo complementation.

## Grochow–Urisman Question 1.8

Both parts of [Question 1.8, version 2](https://arxiv.org/html/2606.26244v2#S1.SS3) have negative answers. The 243-vertex Berlekamp–van Lint–Seidel graph and its Delsarte dual are symmetry-characterized and have identical full multiplicity data in the sense of [Theorem 6.5](https://arxiv.org/html/2606.26244v2#S6.SS3). The two graphs remain nonisomorphic when either may be complemented.

### Affine duality preserves the permutation cycle index

Let $V$ be a finite-dimensional vector space over a finite field, $V^*$ its linear dual, and $H\leq\mathrm{GL}(V)$. Write $H^\vee\leq\mathrm{GL}(V^*)$ for the contragredient group. Then the affine permutation actions of $V\rtimes H$ and $V^*\rtimes H^\vee$ have identical cycle indices.

Fix bases of $V$ and $V^*$. Since inversion permutes $H$, in these bases $H^\vee=\{A^{\mathsf T}:A\in H\}$. For each $A$, select an invertible map $P_A$ from the coordinates of $V$ to those of $V^*$ with $P_A A P_A^{-1}=A^{\mathsf T}$. This exists because a square matrix over any field is similar to its transpose, for instance by equality of the invariant factors of $tI-A$ and $(tI-A)^{\mathsf T}$. The affine map $x\mapsto Ax+b$ is therefore permutation-conjugate to $u\mapsto A^{\mathsf T}u+P_A b$. For each $A$, the corresponding translation vectors run bijectively over both fibers. Summing over $A$ gives a cycle-type-preserving bijection between the elements of the two permutation groups.

### The graphs and their full groups

Let $C$ be the perfect ternary Golay code of length 11. The Berlekamp–van Lint–Seidel graph $G$ is on $V=\mathbb F_3^{11}/C$, with edges defined by differences represented by weight-one vectors. This is the 243-vertex graph of valency 22. Its full automorphism group is the affine group $V\rtimes H$, where $H\cong 2\times M_{11}$ has two nonzero orbits on $V$, of sizes 22 and 220. The Delsarte dual graph $G^\vee$ has valency 110. Its full automorphism group has order $243\cdot |2\times M_{11}|$, and has rank 3. These are the two distinct degree-243 rows of the [full affine rank-3 automorphism table](https://arxiv.org/html/2406.04559v1#S3). The original construction and identification of the dual are documented in [Berlekamp, van Lint and Seidel](https://pure.tue.nl/ws/files/2157517/593575.pdf), [van Lint and Schrijver, p. 72](https://ir.cwi.nl/pub/9913/9913D.pdf), and [Brouwer and Van Maldeghem, §§7.1.3 and 10.55](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf).

To check that the identified full groups are the particular affine actions required by the lemma, let $D$ be the set of differences defining adjacency in $G$, and identify $V^*$ with the additive character group by $u\mapsto (x\mapsto \exp(2\pi i u(x)/3))$. The Delsarte dual is the Cayley graph on $V^*$ whose connection set is the 110-element nontrivial level set of the character sum $\sum_{d\in D}\exp(2\pi i u(d)/3)$. The sum is invariant under the contragredient action of $H$, since $H$ permutes $D$. Thus $V^*\rtimes H^\vee$ acts on $G^\vee$. Its size is exactly the published order of the full automorphism group, so this inclusion is equality.

Each of the two rank-3 groups is transitive on ordered adjacent pairs and on ordered distinct nonadjacent pairs. Any simple graph invariant under that group is a union of its corresponding two unordered pair orbits. These unions are the empty graph, the complete graph, the starting graph and its complement. This proves the required symmetry characterization for each graph. The valencies of the graphs and their complements are, respectively, $22,220$ and $110,132$, so the two complement-pairs are disjoint up to isomorphism. By affine duality their full automorphism groups have equal cycle indices. Grochow–Urisman Theorem 6.5 therefore proves equality of their multiplicities in every irreducible. The same pair answers both clauses of Question 1.8.

For a complementary structural consequence, suppose an affine rank-3 graph and its Fourier dual have full automorphism groups $V\rtimes H$ and $V^*\rtimes H^\vee$. If the unordered pair of nontrivial valencies differs from the unordered pair of nontrivial eigenvalue multiplicities, the dual has different valencies even after complementation. Such a pair always gives a negative instance of Question 1.8. The hypothesis on the full groups matters, since enlarging one group can change its cycle index.

## Verification and scope

This is an informal proof using previously published graph constructions and automorphism determinations. The cycle-index comparison implies the claimed answer directly. The equality concerns the full, unfiltered orbit representations. Equality of the multiplicities in each degree cutoff is a separate question.
