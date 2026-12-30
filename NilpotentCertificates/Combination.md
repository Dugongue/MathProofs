# Combining local groups without bounding the number of choices across cells

Let $X$ be a finite simple graph with a partition of its vertices into cells $C_1,\ldots,C_s$. All permutations sought here preserve each cell setwise. One may refine vertex colors into cells provided the permutations one needs to detect respect the refinement.

## The combination theorem

Fix a constant $a\ge1$. For each $i$ let $\mathcal L_i$ be a nonempty list of permutation groups on $C_i$, given by generators. Suppose each listed group has all its nonabelian composition factors of order at most $a$. In particular the lists can consist entirely of solvable groups.

**Theorem 1.** In deterministic time polynomial in the graph and the total size of the lists one can construct generators of a group $G$ of cell-preserving automorphisms of $X$ such that

$$
 \left\{g\in\operatorname{Aut}(X)\ \middle|\quad
      gC_i=C_i,\quad g|_{C_i}\in\bigcup_{E\in\mathcal L_i} E
      \text{ for every }i\right\}\subseteq G .
$$

The result is allowed to include further genuine automorphisms. There is no bound on the number of cells, the multiplicities of identical neighborhoods, the pattern of edges between cells, or the nonabelian composition factors of the accumulated group $G$.

The key point is that a permutation of the new cell, if compatible with the previous cells, determines its action on their classes of identical neighborhoods into the new cell. We will obtain this induced action using the original local lists, even after those lists have been merged into a much larger group.

### Permutation group tools

The condition on composition factors is inherited by subgroups, quotients and direct products. For subgroups, intersect a composition series with the subgroup and refine the resulting series. Each section before refinement is a subgroup of an original factor. A nonabelian simple factor of order at most $a$ embeds by its regular action into $S_a$.

We use two results of Luks as stated in [Luks and Miyazaki, Polynomial-time normalizers, Theorem 3.7(i) and (ii)](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=10). In a group satisfying the factor bound one can compute the set stabilizer of a specified subset. One can also intersect such a group with **any** permutation group on the same set in polynomial time. Only the first group in this intersection needs the factor bound. A binary relation can be stabilized by using the induced action on ordered pairs and pulling the stabilizer back.

We also use [Theorem 3.1(iv)–(ix) of the same reference](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=7) for general permutation groups. In particular membership, kernels, inverse images and lifts under permutation representations specified on generators are polynomial operations. The composition factor bound itself is testable by a composition series and group orders, testing commutativity modulo the next term. Shorten generating sets by retaining a generator only when it strictly enlarges the subgroup already generated. On $n$ points this leaves at most $\log_2(n!)$ generators.

### The partitions to preserve

For distinct $i,j$ let $\mathcal P_{ij}$ be the partition of $C_i$ by equality of neighborhoods in $C_j$. For $A\in\mathcal P_{ij}$ let $N_j(A)\subseteq C_j$ be that common neighborhood. The map $A\mapsto N_j(A)$ is injective, regardless of the sizes of the parts.

In each group of $\mathcal L_i$ impose the internal adjacency relation on $C_i$ and the equivalence relations of all $\mathcal P_{ij}$. This restricts to permutations carrying parts to parts. A cell-preserving automorphism of the full graph satisfies these restrictions, so no required permutation is lost. These operations use set stabilizers under the factor bound. Continue to write $\mathcal L_i$ for the restricted lists. Write $\rho_{ij}$ for the induced permutation action on $\mathcal P_{ij}$ of any group on $C_i$ preserving this partition.

### A new cell determines the old neighborhood classes

Fix $j$ and one group $E\in\mathcal L_j$. For each $i<j$ and $F\in\mathcal L_i$ compute

$$
     S(F,E)=\{(f,e)\in F\times E\mid\quad
              (f,e)\text{ preserves adjacency on }C_i\times C_j\}.
$$

This is a set stabilizer calculation under the factor bound. Take the group

$$
 D_i(E)=\left\langle
       (\rho_{ij}(f),e)\ :\ (f,e)\in S(F,E),\ F\in\mathcal L_i
               \right\rangle
      \le \operatorname{Sym}(\mathcal P_{ij})\times E .
$$

Use the images of generators in forming this group. Every $(r,e)\in D_i(E)$ satisfies

$$
                      N_j(rA)=eN_j(A)
                  \qquad(A\in\mathcal P_{ij}),
$$

since the identity holds for the generators and is preserved by products and inverses. Injectivity of $A\mapsto N_j(A)$ makes $r$ unique for a given $e$. Thus projection to $E$ identifies $D_i(E)$ with a subgroup $T_i(E)\le E$. The first coordinate defines a homomorphism

$$
              \sigma_i:T_i(E)\longrightarrow
                     \operatorname{Sym}(\mathcal P_{ij}).
$$

In particular one need never enumerate the orbit of a subset of $C_j$ under $E$.

Compute $T=\bigcap_{i<j}T_i(E)$ by successive intersections, starting from $E$. On the tagged disjoint union $\mathcal P=\bigsqcup_{i<j}\mathcal P_{ij}$ combine the restrictions of the $\sigma_i$ into the action $\sigma$ of $T$. For each generator of $T$ lift its image in $T_i(E)$ to $D_i(E)$ to read off the corresponding first coordinate. This specifies $\sigma$ in polynomial time. Its image satisfies the factor bound as a quotient of a subgroup of $E$.

### Adding the cell and merging every choice

Maintain a group $G_{j-1}$ on the first $j-1$ cells. It preserves those cells, their induced graph and all partitions $\mathcal P_{i\ell}$ on them, including partitions defined by later cells. It contains the restriction of every full automorphism in the set displayed in Theorem 1. Start with the trivial group on the empty set.

The group $G_{j-1}$ acts on $\mathcal P$ by an action $\rho$ combining the $\rho_{ij}$. For the fixed choice $E$ above compute

$$
   L_E=\{(g,e)\in G_{j-1}\times T\mid \rho(g)=\sigma(e)\}.
$$

To do this, intersect $\sigma(T)$ with $\rho(G_{j-1})$. The first group satisfies the factor bound and the second is unrestricted. Lift each generator of the intersection on both sides and pair the lifts. Include the kernels of the two actions separately. These generators give $L_E$, since after cancelling any common image only the two kernels remain. For the first cell the common action is trivial and $L_E=E$.

Each member of $L_E$ preserves all old adjacencies, those within $C_j$ and every old-to-new rectangle by the neighborhood identity. It preserves the required partitions as well. A full automorphism being tracked whose restriction to $C_j$ belongs to $E$ has its old restriction in $G_{j-1}$. For each $i<j$ its restrictions on $C_i,C_j$ occur together in some $S(F,E)$, using a local choice for $C_i$. Hence the new restriction lies in $T$ and all the induced actions agree. This proves that the combined restriction lies in $L_E$.

Now take

$$
                      G_j=\langle L_E:E\in\mathcal L_j\rangle .
$$

Every required restriction survives, and every element of $G_j$ preserves the graph and partitions already imposed. This proves the induction. The group $G_j$ can have large nonabelian composition factors. At the next stage we use its image only as the unrestricted group in the intersection, and return to the original lists for all the two-cell calculations. The theorem follows with $G=G_s$.

There are only pairwise products of list lengths in the calculations. All representation degrees are polynomial in the graph size, and generating sets are shortened after each merge. The procedure uses no enumeration of the elements of $G_j$ or of global choices of list entries.

## Application to nilpotent subgroup recognition

Let $K=\operatorname{Aut}(X)$ with the given vertex colors. Suppose the proposed nontrivial nilpotent group $H\le K$ has passed tests guaranteeing the following implication. If $H<K$, for some prime $q\le n$ there is a $q$-group $Q\le K$ satisfying

$$
      H\le N_K(Q),\qquad [Q,H_q]=1,\qquad
      Q\not\le H,\qquad Q/(Q\cap H_q)\text{ elementary abelian}.
$$

Here $H_q$ is the Sylow $q$-subgroup of $H$, trivial if necessary. The [orbit argument](../OneVertexKernels/Orbits.md) records two sets of hypotheses giving this implication. In particular the normalizer and fusion conditions of the [minimal extension theorem](../OneVertexKernels/Extension.md) suffice.

For each prime $q\le n$ put $J=H_{q'}$ and $Y=\Omega/H_q$ on the vertex set $\Omega$. Each $y\in Y$ has a color and a transitive $H_q$-set type, holding the elements of $H_q$ fixed in comparing the sets. These labels are constant on $J$-orbits. The $J$-orbits on $Y$ correspond to the $H$-orbits on $\Omega$.

Form a graph on those $J$-orbits. Join two distinct orbits when their labels agree and a $J$-equivariant surjection exists from one to the other in at least one direction. All the comparisons are polynomial by choosing the image of a single point and propagating by generators. For each connected component take as a cell the union of all corresponding original vertices.

**Theorem 2.** Fix $k$. Suppose for each $q$ every component of this graph has at most $k$ vertices. Then after the preceding tests one can decide $K=H$ in deterministic polynomial time from $X$ and generators of $H$. In particular it suffices that each color contain at most $k$ orbits of $H$. There is no bound on the total number of comparable orbits or on interactions between the cells.

**Proof.** For the prime of a witness $Q$, the group $R=Q^Y$ is elementary abelian or trivial. Each nontrivial $R$-orbit has an origin fixed by its setwise stabilizer in $J$, by averaging in its affine translation space. Its $J$-translates give a surjection from each participating $J$-orbit to the orbit of the origin, sending a point to the origin of its block. All these orbits have the same labels by commutation with $H_q$. Thus the participating orbits belong to one connected component. It follows that $Q$ preserves every cell. The cells are also $H$-invariant.

For each cell $C_i$ apply the [bounded total construction](../OneVertexKernels/Bounded.md) to its induced graph and the image of $H$ on it. The image of $H_q$ is the Sylow $q$-subgroup of the restricted group, and the image of $J$ is its complementary product of Sylow factors. The restriction of the witness satisfies all hypotheses of that construction, including normalization and the elementary abelian action on the set of Sylow orbits. If $q>|C_i|$, simply use the trivial group on the cell, since a $q$-group acts trivially there.

The resulting local groups are $q$-groups. Indeed the construction uses independent elementary abelian translations on blocks of $H_q$-orbits. The kernel consists of independent equivariant permutations within individual $H_q$-orbits before adjacency is imposed. On a transitive $H_q$-set this equivariant group acts freely, since fixing one point forces the identity by equivariance. Its order therefore divides the size of the orbit, a power of $q$. Subgroups after imposing adjacency remain $q$-groups. Here we use the translation construction without its optional full symmetric groups on small components.

Apply Theorem 1 to these lists. The output $G(q)$ is a subgroup of $K$, since the cells refine the given colors. At the witness prime it contains $Q$, because every restriction of each of its elements is covered by a local list. Require $G(q)\le H$ for every prime, testing generators. If $K=H$ every test passes. Otherwise the witness contradicts one containment. This proves the theorem.

The same proof permits any polynomially constructed partition into $H$-invariant cells respected by every potential witness at that prime, with any polynomial lists covering the restrictions and satisfying the factor bound of Theorem 1. In particular a cell can contain unboundedly many $H$-orbits if its own bounded total construction counts at most $k$ participating orbits.

**Recognition consequence.** Fix a deterministic polynomial-time choice of preliminary tests and their budgets as in [the verification rules](../OneVertexKernels/Verification.md). Require their success on the full group, together with the component condition of Theorem 2 and nontrivial nilpotence. This total language belongs to UP. Guess the canonical group table, check all hypotheses on it and apply the containment tests. Every accepted table is full by Theorem 2. At equality the true table passes all checks on the stated language, and the canonical encoding makes it unique. The component condition concerns the proposed table and imposes no promise on graphs that are rejected.

## An example with many comparable orbits and large generated groups

Let $m=2^r$ with $r\ge3$. Take a directed cycle indexed by $x\in\mathbb Z/m\mathbb Z$, encoded by edges along paths

$$
                     A_x-L_x-R_x-A_{x+1}
$$

with separate colors for $A,L,R$. Add $m$ further colors $C_i$, each containing vertices $(i,t,x)$ for $t\in\{1,2,3\}$ and $x\in\mathbb Z/m\mathbb Z$. Give each such vertex precisely the two neighbors $A_x,A_{x+t}$ in the first color. Between distinct $C_i,C_j$ join corresponding vertices with equal $(t,x)$. There are no other edges.

Every automorphism acts on the directed cycle by a rotation. The unordered neighbor pairs in $A$ distinguish all vertices within a fixed $C_i$ since $m\ge8$. The full group is therefore the simultaneous rotation group $H=C_m$. Its Frattini quotient is detected by the sign on $A$, since an $m$-cycle is odd. Each color has at most three orbits, so the normalizer buckets in the translation calculation of the verification rules have size at most three. Thus the preliminary tests can be met with fixed budgets.

At $q=3$, each $C_i$ has three equal-sized regular $J=H$-orbits. There are $3m$ participating orbits in total. The interaction between the colors includes a matching for every pair. All point stabilizers in $H$ are trivial, so direct equivariant buckets in these colors have size $3m$. The divisibility components each have three orbits while their number grows with $m$.

To see what can happen during combination, process all $C_i$ before the cycle colors. In a single $C_i$ the bounded total construction permits any triple containing one vertex of each of the three orbits as a block. Indeed choose the first orbit as base and translate the other two by the shifts giving that triple. The stabilizer of the origin is trivial and the translations on the three-point block include either three-cycle, independently of the other blocks. The internal graph is empty. The neighborhood partitions toward all later colors are discrete or have one part, so this action also survives the partition tests.

For the first cell the generated group contains all such three-cycles. They generate the alternating group on the $3m$ points. For instance start with one triple and add a new point by choosing the two old points in the other two orbits. The alternating group on the old points is transitive on unordered pairs once there are at least three points. Conjugating the new cycle and taking inverses gives every three-cycle using the new point and two old points. Induction proves the assertion. On further $C_i$ the same cycles acting simultaneously on corresponding triples preserve the matchings and occur in compatible local choices. Thus a large alternating group can persist in the accumulated group until the cycle colors are processed. The unrestricted side of the intersection in Theorem 1 accommodates this growth.
