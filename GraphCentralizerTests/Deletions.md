# Bounded orders and a bounded number of orbits per cell

Let $G=\operatorname{Aut}X$ have trivial solvable radical. Write $N=\operatorname{Soc}G=\prod T_i$ and let $H=\prod U_j\le G$ be a proposal. All factors are nonabelian simple of order at most a fixed $M\ge 60$. They can be of different types. All logarithms are binary.

**Lemma 1.** Suppose a partition $E$ is fixed cell by cell by both products. Within each cell each product has at most $m$ orbits, for a fixed $m\ge 1$. For every $T_i$, all but at most $d=d(M,m)$ of the proposed factors centralize $T_i$.

The statement concerns arbitrary proposals. Neither containment in $N$ nor normalization of any individual true factor is assumed. It is useful even when a factor acts on many cells at once.

## 1. Bounding the motion of true factors

Choose an orbit $B$ of $N$ on which the factor in question acts nontrivially. Inside the cell containing $B$, take $H_0$ to be the kernel of the permutation action of $H$ on the true orbits there. This action exists by normality of $N$. The kernel has index at most $m!$, is a subproduct, and has at most $a=m\cdot m!$ orbits on $B$. Indeed each of at most $m$ proposed orbits in the cell splits into at most $m!$ orbits of the kernel.

Use just the active true factors on $B$, those not fixing it pointwise. Their product acts faithfully and transitively on $B$. Let $D$ be its stabilizer of $x\in B$ and $D_i$ the projection to $T_i$. Changing $x$ conjugates $D$ by the product. The distinction between proper and full projections is therefore intrinsic and $H_0$ respects it. The same holds for the partition of the full projections into diagonal blocks. In fact the projection of $D$ to the full coordinates is a product of diagonals on disjoint blocks, by the [subdirect product argument](../GraphSimpleFactors/Activity.md). Two distinct full coordinates belong to the same block exactly when their joint projection is the graph of an isomorphism.

For any $H_0$-orbit $U$ of $r$ active true factors, split $H_0$ as the product moving the names in $U$ and the kernel fixing them. The former consists of the simple factors acting nontrivially on $U$. It acts transitively and faithfully there, hence has at most $\log r$ factors by [the local index bound](../GraphSimpleFactors/Activity.md). Its order is at most $r^{\log M}$. The name kernel commutes with this transitive group. In its conjugation action on $\prod_{i\in U}T_i$, the automorphism of one coordinate therefore determines all others, by transport along the moving group. Its image has order at most $M!$. We now bound $r$ independently of the number of cells and the degree.

### Proper projections

For each $i\in U$ let $\Gamma_i$ be the orbits on $B$ of the product of the other active true factors. This is the coset action on $T_i/D_i$ and has size between $2$ and $M$. The map
$$
                 B\longrightarrow \prod_{i\in U}\Gamma_i
$$
is onto. Each coordinate can be changed independently by its own factor. The map is equivariant for $H_0$ acting by transport on these partitions. As above, the kernel on names acts on the product by permutations determined by one coordinate, now of $\Gamma_i$. Since there are at most $a$ orbits on the image,
$$
                       2^r\le a M!\, r^{\log M}.
$$
This also treats trivial projections.

### Full projections with a diagonal mate

Pick $i\in U$ and a distinct mate in its diagonal block. Let $V$ be the orbit of the mate under $H_0$, possibly $U$ itself. Write $W=U\cup V$, $w=|W|$. Every diagonal block meeting $W$ meets it at least twice, by transporting this pair from either of its members.

Take the quotient of $B$ by the orbits of all active factors outside $W$. The product $T_W$ on $W$ acts transitively there with stabilizer the projection $D_W$. It is a product of diagonals each of length at least two. The degree is at least $2^{w/2}$, since a block of length $l$ contributes $|T_i|^{l-1}$. The stabilizer is self-normalizing in $T_W$. After identifying the coordinates of a block by the diagonal maps, a normalizing tuple must give the same inner automorphism in each coordinate and hence have equal entries by centerlessness. Thus the centralizer of $T_W$ on this quotient is trivial. Indeed the possible images of the base coset under a commuting bijection are indexed by the normalizer modulo the stabilizer.

The $H_0$-action on the quotient is consequently determined by conjugation on $T_W$. The name action has order at most $w^{2\log M}$ by the two orbit bounds. Its kernel commutes with the complementary subproduct, which is transitive on each of the at most two name orbits. Hence its conjugation image has order at most $(M!)^2$. We get
$$
                    2^{w/2}\le a(M!)^2 w^{2\log M}.
$$

### Full singleton blocks

These require care for mixed types. Suppose $i$ is a singleton among the full projections. There is some proper coordinate $j$ such that on $D$ the value at $j$ determines the value at $i$.

To prove this, write $\pi_j$ for the projection of $D$ to coordinate $j$. If every $\ker\pi_j$ for $j\ne i$ maps onto $T_i$, their iterated commutator also maps onto $T_i$, by perfectness. It lies in their intersection $D\cap T_i$. With no other coordinate, take $D$ itself. But $D\cap T_i$ is normal in $T_i$ by full projection, and is trivial by activity since an entire factor in the stabilizer would fix $B$ pointwise. Thus some $\ker\pi_j$ has proper image, necessarily trivial by normality. This is precisely the asserted determination. A different full coordinate cannot determine $i$ by the singleton property.

The relation $\ker\pi_j\le\ker\pi_i$ is independent of the choice of $x$ and transported by $H_0$. One $j$ determines at most $\log M$ such singletons, since their joint projection is their full product and factors through $D_j$. Therefore $r$ is at most $\log M$ times the already bounded size of the orbit of $j$.

## 2. A constant deletion bound

For explicit constants put $p=\lceil\log M\rceil$ and let $b$ be the largest positive integer satisfying
$$
                     2^{b/2}\le a(M!)^2 b^{2p}.
$$
It exists and is finite by exponential growth. All three cases give $r\le bp$. Outside $H_0$ there are at most $\log(m!)$ proposed factors. Inside it at most $\log r$ move names in $U$, and at most $\log(M!)$ others act nontrivially by conjugation on that product. Indeed each surviving simple factor in a homomorphic image contributes its full order. Thus one may use
$$
                 d=\lceil\log(m!)\rceil+\lceil\log(bp)\rceil+
                       \lceil\log(M!)\rceil.
$$
This proves Lemma 1. The argument is an order bound for possibly intransitive products of mixed types. For transitive characteristically simple subgroups in product actions see the stronger structural conclusion in [Daldegan and Schneider, Theorem 1.1](https://arxiv.org/pdf/1901.07285#page=2).

## 3. Exact centralizers without refinement

**Theorem 2.** Under Lemma 1 the following polynomial tests accept exactly $H=N$. Write $K$ for the subgroup of $G$ fixing every cell of $E$ setwise. For every set $J$ of at most $d$ proposed factors, including the empty set, put
$$
                 L_J=\prod_{j\notin J} U_j,\qquad C_J=C_K(L_J).
$$
Require $C_\varnothing=1$ and $C_J\le N_K(H)$ for every test.

By Lemma 1 each true factor is contained in some tested group. Thus $N$ normalizes $H$. The intersection $N\cap H$ is normal in each, hence a subproduct of each. Its complementary subproduct in $N$ is $H$-invariant since $H$ permutes the true factors. Its commutator with $H$ lies both in this complement and in the intersection, hence is trivial. The complement lies in $C_\varnothing$ as $N\le K$. Thus $N\le H$, and a complementary subproduct in $H$ centralizes $N$, so is trivial by $C_G(N)=1$. Conversely the truth passes by normality and this same centralizer fact.

The verifier has no generators for $K$. Within each cell $L_J$ has at most $q=m M^d$ orbits since its index in $H$ is at most $M^d$. Try all permutations of those orbits, and for each source orbit all possible images of a chosen point. Propagate its image along each named generator of $L_J$, checking consistency and bijectivity. This lists exactly the commuting bijections of the cell in at most $q!\,n^q$ trials. The construction works for repeated equivalent orbits, including singleton orbits.

Start with the product of these explicit cell groups. Filter by vertex colors and adjacency on all ordered cell pairs, including the diagonal. At each pair enumerate the image of the **current** subgroup on the two cells with representatives. Its order is at most $(q!\,n^q)^2$. Keep the image subgroup preserving the rectangle and take its full inverse image, retaining the kernel. The answer after all pairs is precisely $C_J$. This uses ordinary permutation group operations and never multiplies the numbers of local choices over the cells. Test normalization by conjugating proposal generators and checking membership. The number of centralizers is at most $\sum_{s=0}^d\binom{\#\{U_j\}}s$.

## 4. Ways to supply the cells

* A fixed polynomial-time rule can supply a partition $E$ respected by isomorphisms. Promise that $N$ fixes each cell setwise and has at most $m$ orbits in it. Check both conditions on $H$. Cells can carry names, for instance input colors, or be permuted by $G$. With one cell this covers any fixed bound on the total number of socle orbits.
* Alternatively no cells need be supplied. Let $b_X(v)\ge1$ be a fixed polynomial-time isomorphism-invariant integer attached to a vertex. Promise $\operatorname{Orb}N=\operatorname{Orb}G$ and $b_X(v)\le |Gv|<2b_X(v)$. Require $|Hv|\ge b_X(v)$ on the proposal. Each $H$-orbit lies inside a $G$-orbit and has more than half its size. Thus **every** surviving proposal has exactly the true partition, and $E=\operatorname{Orb}H$ works with $m=1$. This allows arbitrarily many unnamed orbits even when the rule returns the same integer everywhere.

In both cases require bounded orders on the truth and on proposals. Guess only the canonical factor tables described in the [overview](README.md). Theorem 2 gives one recovery word. Its promise proof gives no uniqueness guarantee off the indicated domain.
