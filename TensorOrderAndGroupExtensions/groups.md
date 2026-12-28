# Lifting quotient isomorphisms and matching perfect factors

All groups are finite and given by Cayley tables. Write $n$ for an upper bound on either order. An isomorphism coset is specified by a representative and generators for the automorphisms on its source, with an empty answer allowed. Logarithms are binary. The algorithms below are deterministic.

We refer to [Grochow and Qiao, *Algorithms for Group Isomorphism via Group Extensions and Cohomology*](https://arxiv.org/pdf/1309.1776) as GQ. Here are the precise targets.

* **Problem 8.1, first goal.** For arbitrary abelian radicals, we obtain the full coset in $n^{c\log\log n+O(1)}$ time with $c=1/\log 60$. The bound is polynomial if the radical quotient has $O(\log n/\log\log n)$ minimal normal subgroups. The fixed quotient map theorem below also answers the question following Corollary 1.5 of [Skresanov](https://arxiv.org/pdf/2602.15497) about removing the generator bound in his Theorem 1.1. The ultimate polynomial bound for all abelian radicals remains open here.
* **Theorem 7.1 and Problem 8.3.** We remove the elementary abelian condition in both cases of Theorem 7.1. We obtain the full polynomial bound for central radicals when every orbit on the simple factors of the socle of the radical quotient has bounded size. This includes $G=\operatorname{Pker}(G)$, where every orbit has size one. Section 5 gives the unrestricted permutation kernel argument. Section 3 gives simpler methods under extra hypotheses, including a result with arbitrary orbits and a prescribed map above the socle.
* **Problem 8.4.** Given a list of radical isomorphisms, the analogues of Theorems 6.1 and 7.1 hold with a linear factor for the length of the list. For two-step solvable radicals we give an explicit reduction to a listing oracle for automorphisms of two-step solvable groups. We charge for reading the list. A polynomial bound in the group order alone would require further work when the list is superpolynomial.

The arguments retain extension data throughout. The key to the first result is to put the scalar, the module homomorphism and the section correction in one additive group. To recover cosets for repeated simple factors, we use all cyclic images of a central extension class at once.

## 1. Fixed quotient maps with arbitrary abelian kernels

**Theorem 1.** Let $A_i\triangleleft G_i$ be specified abelian normal subgroups. Given an isomorphism $G_1/A_1\to G_2/A_2$, find the full coset of lifts carrying $A_1$ to $A_2$ in polynomial time. There is no bound on the number of quotient generators.

Identify the quotients with $Q$ via the prescribed map. Take normalized sections. Write the multiplication in $G_i$ as

$$
(a,x)(b,y)=(a+x b+f_i(x,y),xy).
$$

Here $x b$ is the action on the relevant module. For a normalized function $t:Q\to A_j$ write $\delta t(x,y)=t(x)+x t(y)-t(xy)$. Set $m$ to the least common multiple of the exponents of the two kernels and $D=\mathbb Z/m\mathbb Z$. When both kernels are trivial the quotient map itself suffices.

Form four additive groups $L_{ji}$ of triples $(u,s,t)$ from $i$ to $j$, with $u:A_i\to A_j$ a $Q$-module homomorphism, $s\in D$, and

$$
                      u f_i-s f_j=\delta t .
$$

Composition is bilinear. With the rightmost triple applied first it is

$$
             (v,r,w)(u,s,t)=(vu,rs,vt+s w).
$$

Indeed applying $v$ to the first relation and adding $s$ times the second gives the required relation. Associativity follows by expansion, and the identities are $(1,1,0)$. Thus the two by two block matrices with entries in $L_{ji}$ form a finite ring $B$, with diagonal idempotents $e_i$ for these identities.

For scalar one the triples are precisely homomorphisms over $Q$, by the formula $(a,x)\mapsto(u a+t(x),x)$. Invertibility of a triple in the two-object system forces both $u$ and $s$ invertible. Conversely, for such $u,s$ the inverse has entries $(u^{-1},s^{-1},-s^{-1}u^{-1}t)$. Multiplying a triple by the inverse scalar therefore converts any isomorphism to an isomorphism over $Q$. This normalization respects composition. Nonunits among the allowable scalars cause no problem because normalization occurs only after finding a two-sided inverse.

The right $B$-modules $e_1 B$ and $e_2 B$ are isomorphic precisely when the required invertible triple exists. Indeed a right module map is left multiplication by the image of $e_1$, belonging to $e_2 B e_1=L_{21}$. Applying this description to an inverse gives both inverse identities. Use the deterministic constructive [finite module isomorphism theorem of Ciocănea-Teodorescu](https://arxiv.org/abs/1512.08365), passing to the opposite ring for left module conventions. For the automorphisms use [Skresanov, Theorem 1.6](https://arxiv.org/pdf/2602.15497#page=4) on $e_1 B e_1$ with its own identity. Normalize each unit generator. This gives all kernel-preserving automorphisms inducing the identity on $Q$, since every such automorphism already has scalar one.

For size bounds, use cyclic coordinates for each kernel, obtainable, for instance, from the abelian presentation on the elements with the multiplication relations. The action and sections are explicit. Each $L_{ji}$ is the solution subgroup of a polynomial system of linear congruences on the generator images, one scalar and the values of $t$. Smith form gives additive coordinates, and composition gives the multiplication and module tables on the additive generators. The logarithms of all ring and module orders are polynomial in $n$. All prime divisors of the additive orders divide $m$, hence are at most $n$, as required for the unit algorithm. This proves the theorem.

**Consequences.** Given $L$ quotient isomorphisms covering all possibilities, the full coset for the specified subgroups takes $(1+L)n^{O(1)}$ time. Choose a first successful representative. Include its kernel generators and the differences between it and every successful representative, expressed as source automorphisms. This generates all differences. In particular one can extend GQ Theorem 6.11 whenever the quotient comparisons can be listed. For abelian radicals the quotient has trivial solvable radical. Apply the listing results of Babai, Codenotti, Grochow and Qiao as stated in [GQ, Theorems 5.5 and 5.6](https://arxiv.org/pdf/1309.1776#page=30) to get the bounds above. The radical is characteristic and can be found by generating from the elements whose normal closures are solvable. The same proof works for any given characteristic abelian kernel with a quotient comparison list.

## 2. A criterion using all cyclic images

For a central extension let $f$ denote its normalized factor set and $[f]\in H^2(Q,A)$ its class. After an initial abelian group isomorphism test, identify both kernels with $A$. For each distinct prime power cyclic summand type $C$ in an elementary divisor decomposition of $A$, set

$$
             U_C(f)=\{[\lambda f]:\lambda\in\operatorname{Hom}(A,C)\}.
$$

There are at most $|A|$ homomorphisms for each $C$, by the cyclic decomposition. The sets can be formed by enumerating their generator images with the required orders. All cohomology coordinates used here can be found by solving the cocycle and coboundary equations on the tables with Smith form.

**Lemma 2.** A quotient isomorphism lifts, allowing arbitrary kernel isomorphism, exactly when it pulls all target sets $U_C$ back to the source sets.

Necessity follows by composition. For sufficiency identify the quotients by the given map. The rows of $[f_2]$ in the cyclic coordinates can be chosen independently from $U_C(f_1)$, so some endomorphism $u$ of $A$ sends $[f_1]$ to $[f_2]$. Similarly obtain $v$ in reverse. For sufficiently large $d$ use the stable image and kernel decompositions for $(vu)^d$ and $(uv)^d$. For example, the stable image of $vu$ is mapped bijectively to itself by $vu$, hence has zero intersection with the stable kernel, and counting gives their direct sum. The map $u$ identifies the two stable images, since it intertwines the composites, is injective on the first image, and the second image lies in the image of $u$ applied to the first by $(uv)^{d+1}=u(vu)^dv$. Their complements are isomorphic by cancellation for finite abelian groups. The two classes are supported on the respective stable images, since the composites fix the classes and cohomology is additive in coefficients. Extend the stable restriction of $u$ by any isomorphism of the complements. This automorphism matches the classes, so a section correction gives a lift. For the actual coset use Theorem 1.

## 3. Central extensions above a perfect product

Let $Q=G/A$ for $A=\operatorname{Rad}(G)=Z(G)$. Consider a characteristic subgroup $S$ of $Q$ with $C_Q(S)=1$ of either of the following forms.

1. $S=\operatorname{Soc}(Q)$, the direct product of nonabelian simple groups.
2. $S=Q$ is a direct product of perfect groups of bounded order.

In the second case refine into directly indecomposable groups. They are centerless because $Q$ has trivial radical. Direct factors in this decomposition are unique up to order by the Krull–Remak–Schmidt theorem in its central automorphism form. To find them one may enumerate all bounded-size subgroups $T$ and test $Q=T\times C_Q(T)$ and indecomposability. In the first case minimal normal subgroups of $Q$ are found among normal closures of single elements. Within their product find the minimal normal subgroups again to obtain the simple factors. The socle centralizer is trivial since any nontrivial normal subgroup contains a minimal normal subgroup, whereas the socle has trivial center.

Write $S=\prod_i T_i$, and $Y=Q/S$. Conjugation identifies $Q$ with the full preimage of $Y$ under $\operatorname{Aut}(S)\to\operatorname{Out}(S)$, since it contains $\operatorname{Inn}(S)$. Isomorphisms of the quotients correspond exactly to isomorphisms of $S$ transporting these outer subgroups, by conjugation. Use common models for isomorphic factors. All factor isomorphisms can be listed in polynomial time in the factor orders, by two-generation of nonabelian simple groups and by bounded size in case 2. In particular the product of the orders of the factor automorphism groups is $n^{O(1)}$.

**Theorem 3.** Given the map between the groups $Y$ as an isomorphism, find the entire coset of group isomorphisms inducing this map in polynomial time.

### Reducing to permutations of identical orbits

Identify the two copies of $Y$. Its actions on the factors break them into transitive orbits. For a pair of orbits list the equivariant identifications of their products that respect the outer actions. These permute isomorphic factors and choose a local automorphism on each. A transitive $Y$-set map is determined by the image of one point. Test the outer compatibility for every $y$ directly on the action between the factors, up to inner maps. For an orbit $I$ the list size and the number of trials are bounded by

$$
                    |I|\prod_{i\in I}|\operatorname{Aut}(T_i)|.
$$

Classify orbits on the two sides together by existence of such an identification. If multiplicities disagree reject. In each type choose a common model with fixed identifications. Every possible comparison consists of one internal identification change per source orbit followed by a permutation of the orbits of each type. The product of the internal list bounds is polynomial since $\prod_I |I|\le 2^{\sum_I |I|}$. Enumerate these changes, absorbing them into source coordinates. We are left with pure permutations of identical model orbits.

### Encoding one cyclic extension class

For each model orbit and $y\in Y$, choose a representative of the prescribed outer action on its product. Use identical choices on identical orbits and use identity for $y=1$. Together these give a section $y\mapsto q_y$ in the quotient $Q\subseteq\operatorname{Aut}(S)$. Its defects

$$
             q_y q_z=\bigg(\prod_i h_i(y,z)\bigg)q_{yz},
             \qquad h_i(y,z)\in T_i
$$

are fixed in these coordinates under all the remaining block permutations.

Represent a class in $U_C$ by the central extension $E$ of $Q$ by $C$ using its cocycle. On each $T_i$ record the restriction class $b_i\in H^2(T_i,C)$. Choose a common normalized cocycle for each local class on each fixed factor model. In $E$ there is exactly one section $x_i:T_i\to E$ with this cocycle. Existence follows by a coboundary correction, uniqueness from $\operatorname{Hom}(T_i,C)=0$. Preimages of distinct factors commute because their commutators lie in the central kernel and induce homomorphisms from perfect factors to it. Choose any normalized lifts $u_y$ of $q_y$. Record $d$ from

$$
                 u_y u_z=d(y,z)\bigg(\prod_i x_i(h_i(y,z))\bigg)u_{yz},
                 \qquad d(y,z)\in C .
$$

Keep $d$ modulo coboundaries of functions $Y\to C$. It need not itself be a cocycle. This residue is independent of the lifts. It serves as a color which stays fixed under permutations of identical orbits.

These data are complete. After transporting by a candidate permutation the local sections match whenever the $b_i$ agree, and the $u_y$ can be adjusted to match $d$ exactly when its residues agree. Conjugation by $u_y$ from the preimage of $T_i$ to that of $T_{y i}$ is determined by its action on the quotient and on $C$. Two choices would differ by a homomorphism $T_i\to C$. Thus multiplication of the unique normal forms $a\prod_i x_i(t_i)u_y$ agrees, giving an extension isomorphism fixing $C$ and inducing the prescribed quotient map. Conversely, such an isomorphism preserves these data by uniqueness of the local sections and the freedom of changing $u_y$. This proves completeness and equivariance.

### The size of a block

For each $C$ one needs only $O(\log |T_i|)$ bits for $b_i$. Here are details for uniformity. Write $C=C_{p^a}$. For simple $T_i$ the bound of Guralnick, Kantor, Kassabov and Lubotzky in [GQ, Theorem 5.3](https://arxiv.org/pdf/1309.1776#page=30) gives $\dim H^2(T_i,C_p)\le 18$. For bounded factors use the constant bound $|T_i|^2$. For every $a$, the kernel of multiplication by $p$ on $H^2(T_i,C_{p^a})$ is the image of $H^2(T_i,C_p)$. Indeed reduction to $C_{p^{a-1}}$ followed by inclusion into $C_{p^a}$ is multiplication by $p$, and inclusion induces an injection in degree two because $H^1(T_i,C_p)=0$. Exactness proves the assertion. The group is killed by $|T_i|$, as seen by summing the cocycle identity over the last argument. Its order is thus at most $|T_i|^{O(1)}$, by the bound on its $p$-torsion rank.

### Matching and recovering the coset

For each $C$ encode all elements of $U_C$ by their strings of local class bits, partitioned into the orbit blocks, and by their residual colors. Give each local position the maximum width it needs across the different $C$, using zero padding. The resulting total number of positions is $O(\log n)$. The color includes the type $C$ and the residue of $d$. There are polynomially many colors actually used, even when the ambient residue space is huge. Assign consistent identifiers across both sides. By Lemma 2 the desired block permutations are exactly those preserving this family of colored strings.

For clarity this is ordinary [hypergraph isomorphism in singly exponential time in the vertex count, by Luks](https://doi.org/10.1145/301250.301427). Use one vertex per bit position, one per block and $O(\log n)$ fixed markers for color bits, tags and position indices. Each string gives an edge consisting of the one positions and its color markers. Give blocks their type and tie each position to its block with its within-block index, using additional tagged edges with binary labels. Distinguish each vertex role by tagged edges. All tags can be separate fixed markers. To realize fixed markers with uncolored hypergraphs use the only two-element edges to form a rigid tree on the marker vertices, for example a tripod of distinct arm lengths. Pad other edges by three fixed markers. The same construction permits individual pins with binary labels. Hence decision also supplies the full permutation coset by successively pinning images, and finding representatives for the possible images of each next point under the preceding pointwise stabilizer. The vertex count remains $O(\log n)$.

Each resulting coset of quotient comparisons can now be lifted by Theorem 1. Lift a representative and its products with a generating set of the source subgroup and include the kernel generators. Combine successful branches by taking differences from one successful lift, as in Section 1. Their union is exactly the transporter inducing the given $Y$ map, so the resulting generators suffice. This proves Theorem 3.

**Consequences.** For $Y=1$ this gives both alternatives of [GQ, Theorem 7.1](https://arxiv.org/pdf/1309.1776#page=40) with arbitrary central radicals. For general $Y$ multiply the bound by one plus the length of a list of the possible isomorphisms of $Y$. In particular the result is polynomial for boundedly generated $Y$, even with arbitrary factor permutations. The case $Y=1$ with elementary abelian radicals also has stronger parallel bounds in [*Parallel Algorithms for Group Isomorphism via Code Equivalence*](https://doi.org/10.4230/LIPIcs.SWAT.2026.30).

**Theorem 4.** Suppose $G=\operatorname{Pker}(G)$ in GQ notation, so $Y$ preserves each simple factor. If $H^2(Y,A)=0$ with trivial action, the full coset can be found in polynomial time with no list of $Y$ maps. Coprimality of $|Y|$ and $|A|$ suffices.

Indeed restriction to the simple factors is injective on $H^2(Q,C)$ for each cyclic summand. An extension split on every factor splits uniquely over $S$ by commutation and perfectness. The image of this splitting is normal by uniqueness. Dividing it out yields an extension of $Y$ by $C$ which splits since $H^2(Y,C)=0$ by additivity. The original extension is its pullback, as seen by mapping into the fiber product and checking kernel and order. Coprimality suffices by annihilation by $|Y|$.

Enumerate only the internal automorphisms on individual simple factors and allow all permutations between factors of equal type. Use the local bits above without the residual color. Add a separate family of strings consisting of the elements of $Y$ in $\prod_i\operatorname{Out}(T_i)$, transported by the internal choices. These require another $O(\log n)$ positions, tied to the same blocks since $|\operatorname{Out}(T_i)|\le |T_i|^2$. Matching this family exactly enforces quotient compatibility. Restriction injectivity then proves that the remaining tests are exact by Lemma 2. Recover the full coset as before.

## 4. Radicals given by an isomorphism list

**Theorem 5.** Let $R_i=\operatorname{Rad}(G_i)$, and suppose a list of all $L$ isomorphisms between the radicals is given.

1. With a list of all $M$ isomorphisms of the radical quotients the full group comparison coset takes $(1+L)(1+M)n^{O(1)}$ time.
2. If the radical quotients are direct products of nonabelian simple groups or direct products of perfect groups of bounded order, the time is $(1+L)n^{O(1)}$, without any list of quotient maps.

These conclusions allow arbitrary derived lengths. The restriction to two-step solvable radicals in [GQ, Problem 8.4](https://arxiv.org/pdf/1309.1776#page=51) matters for the scope of the listing oracle.

**Fixed maps.** Fix a radical comparison and quotient comparison, identifying the radicals with $R$ and the quotients with $Q$. Choose normalized sections. The conjugation maps on $R$ must coincide in $\operatorname{Out}(R)$. Test this by searching $R$ for an inner adjustment of each target section value. After adjustment the actions $\theta_x$ coincide exactly. The factor sets $f_i(x,y)$ then differ by elements of $Z(R)$ since they implement the same inner automorphism $\theta_x\theta_y\theta_{xy}^{-1}$. Further section changes preserving the actions are exactly maps $t:Q\to Z(R)$, normalized at the identity. The equality to solve is

$$
          f_1(x,y)f_2(x,y)^{-1}
             =t(x)\theta_x(t(y))t(xy)^{-1}.
$$

It is linear on the abelian center with its genuine $Q$ action. A solution gives a lift by matching sections and the homogeneous solutions give all differences by pointwise multiplication. This proves the first bound.

**Perfect factors.** Fix only the radical comparison. Decompose the quotients as in Section 3 into centerless directly indecomposable perfect factors $T_i$. For each factor record the image of its outer action in $\operatorname{Out}(R)$, testing equality via inner adjustments. Distinct factors have commuting images. A nontrivial image is perfect, so cannot coincide with another image in the same quotient. Consequently all factors acting nontrivially in the outer group have forced partners or the comparison fails. For their products, enumerate the internal comparisons, at most $n^{O(1)}$ possibilities, and apply the fixed maps test to the preimages of these products.

For each of the remaining factors let $D_i$ be the centralizer of $R$ in its preimage. It maps onto $T_i$ with kernel $Z(R)$ since the action is inner. Put $W_i=D_i'$. Since $T_i$ is perfect, $D_i=W_i Z(R)$, so $W_i$ is perfect and surjects onto $T_i$. The preimage of the complementary product centralizes $W_i$. Indeed it normalizes $W_i$ and acts trivially modulo $W_i\cap R\le Z(R)$. For each conjugating element the displacement on $W_i$ is a homomorphism into this central subgroup of $W_i$, hence trivial.

For these remaining factors make a bipartite graph. Accept an edge if some internal factor isomorphism lifts on the single-factor preimages with the prescribed radical map. Each edge is testable by the fixed maps argument. A perfect matching together with a successful comparison on the nontrivially acting part is sufficient. In fact the matched maps carry the $W_i$ to the corresponding $W'_j$ by their definitions. Multiply the maps on the active preimage and all these commuting $W_i$. The product maps are well defined because every relation between pieces projects to the identity in each separate quotient factor, so reduces to a relation inside $R$, where all maps agree. The resulting homomorphism is bijective by its restrictions to the kernel and quotient. Necessity follows by restriction of any isomorphism.

For a full coset one need not enumerate matchings. For fixed radical identification the edge relation is equality of isomorphism types of the preimages with their radicals marked pointwise. Thus its nonisolated components are complete bipartite graphs. Choose one matching and one successful map per pair. Transpositions of copies within each source type, implemented by a marked isomorphism in one direction and its inverse in the other, generate all possible matching changes. Include also all local automorphisms fixing $R$ pointwise, computed by listing the internal factor maps and using the first part. These extend by identity on the other pieces by the gluing argument. Once permutations are removed, any difference on the remaining factors restricts to these local automorphisms. On the active preimage use its fixed-radical comparison coset obtained by enumeration. Combining across radical identifications gives the asserted bound.

### From automorphism listings to radical listings

To specify exactly what the list cost means, suppose the oracle streams the automorphisms of a requested two-step solvable group without repetition, signals exhaustion and permits the caller to stop reading. The groups queried below, including a direct product, are themselves their radicals. A list of radical comparisons can be obtained in time polynomial in $n$ and $a=|\operatorname{Aut}(R_1)|$, counting every record read. It is enough to bound the number of records needed from the product even on negative inputs.

**Lemma 6.** For any finite group $R$ of order $r$ with $a$ automorphisms,

$$
               |\operatorname{Aut}(R\times R)|\le r^6 a^6 .
$$

First $h=|\operatorname{Hom}(R,Z(R))|\le r a$. For such a homomorphism $f$, the map $g\mapsto g f(g)$ is an endomorphism fixing the derived group pointwise. It is invertible if its induced map on the abelianization $B$ is invertible. To count these, choose $f$ by freely specifying the image of each cyclic primary generator of $B$ in the allowed torsion subgroup of $Z(R)$. For each prime $p$ consider the matrix of the induced endomorphism on $B_p/pB_p$ of dimension $d_p$. Each column ranges independently and uniformly over an affine subspace containing the corresponding identity column. At least a fraction $(1-1/p)^{d_p}$ of choices make the determinant nonzero. Indeed, start with all identity columns and vary the columns in succession, retaining a nonzero determinant with unvaried columns at their identity values. At each stage the determinant is affine linear in the new column and nonzero for at least its identity choice. Invertibility modulo $p$ implies invertibility on the primary group by successive lifting. The product of the fractions is at least $\prod_p p^{-d_p}\ge 1/r$. Distinct $f$ give distinct endomorphisms, proving the bound.

Choose a decomposition of $R$ into directly indecomposable nontrivial factors, with $m_j$ copies of each type $F_j$. By the classical Krull–Remak–Schmidt theorem any automorphism of the square is a product of a central automorphism and a permutation of factors with factor isomorphisms. This uses the form of the theorem carrying one indecomposable decomposition to another by a central automorphism. There are at most $h^4$ central automorphisms since their displacements are maps from the square to its center. The remaining choices number at most

$$
\prod_j(2m_j)!\,|\operatorname{Aut}(F_j)|^{2m_j}
\le 4^{\sum_j m_j}\left(\prod_j m_j!\,|\operatorname{Aut}(F_j)|^{m_j}\right)^2
\le r^2 a^2 .
$$

The last product inside parentheses counts actual automorphisms of $R$. This proves the lemma.

List $\operatorname{Aut}(R_1)$, then inspect $\operatorname{Aut}(R_1\times R_2)$ for an automorphism carrying the first coordinate subgroup onto the second. Such an automorphism exists precisely when the radicals are isomorphic, since an isomorphism and its inverse give a swap. If the product stream exceeds $|R_1|^6 a^6$ records, reject by Lemma 6. A successful restriction composed with the first list gives exactly the required radical comparisons.

This is a polynomial reduction with the radical automorphism list length as an explicit parameter. For example, it is polynomial in $n$ in part 2 whenever the radical has polynomially many automorphisms and listings are available at unit cost per record. Even an elementary abelian radical can have superpolynomially many automorphisms. Neither a generator list alone nor a promise of free access to individual records justifies discarding the list-length factor in Theorem 5.

## 5. The permutation kernel problem

**Theorem 7.** Fix $b\ge 1$. Suppose $A=\operatorname{Rad}(G)=Z(G)$, and the action of $Q=G/A$ on the simple factors of $S=\operatorname{Soc}(Q)$ has orbits of size at most $b$. The full isomorphism coset between two such groups is computable in polynomial time. This answers [GQ, Problem 8.3](https://arxiv.org/pdf/1309.1776#page=50) by taking $b=1$. It allows arbitrary central radicals, arbitrary upper quotient $Y=Q/S$ compatible with this action, and nonsplit extensions.

We use [Schweitzer and Wiebking, Theorem 17](https://arxiv.org/pdf/1806.07466#page=23). On $k$ atoms, objects formed from nested finite sets and tuples have canonical labeling cosets computable in $2^{O(k)}N^{O(1)}$ time. Here $N$ measures the finite representation by a directed acyclic graph with sharing of subobjects. The dynamic programming in the cited proof is essential here. We use the theorem only with $k=O(\log n)$ and $N=n^{O(1)}$. Comparing canonically labeled objects and composing their labeling cosets yields the full set of isomorphisms. Rigid constants and integers of polynomial magnitude can be represented by tagged tuples of empty sets, with distinct constructors encoded by fixed tags.

The challenge is to encode one central extension class equivariantly in this model. A cocycle is easy to encode, but its arbitrary section is invisible in the problem. Listing all section changes could be far too expensive. We will use a small family of generating sets and normalize only the lifts of generators.

### 5.1. The outer coordinates

Use the conjugation description from Section 3. Take one atom $i$ per orbit of simple factors, called a block here. Each block of $d_i\le b$ isomorphic factors has a fixed ordered model $T_i^{d_i}$, with $T_i$ now denoting one simple factor of this block. Reject differing multisets of block types. Isomorphisms necessarily carry blocks to blocks. Enumerate on the source the internal changes of coordinates for all blocks. The product of $d_i!\,|\operatorname{Aut}(T_i)|^{d_i}$ is polynomial in $n$ by bounded $b$ and two-generation. For each choice transport all source data to those new coordinates. It remains to test pure permutations of atoms of equal block type, acting identically inside the models.

We have

$$
        Y\ \le\ \prod_i K_i,\qquad
        K_i=\operatorname{Out}(T_i)^{d_i}\rtimes\operatorname{Sym}(d_i).
$$

Use the same tables, labels and representatives for identical block types. By Stefan Kohl, *A bound on the order of the outer automorphism group of a finite simple group of given order*, Theorem 1, $|\operatorname{Out}(T_i)|\le \log |T_i|$. In particular,

$$
            \sum_i (\log |K_i|)^2=O_b(\log n),\qquad
            \prod_i |K_i|=n^{O_b(1)} .
$$

Indeed $(1+\log\log t)^2=O(\log t)$ and $\prod_i |T_i|^{d_i}\le n$. All tables required can be found by enumerating the factor automorphisms and taking inner cosets. Encode $Y$ as a set of words, each word a set of pairs of atoms and local symbols. Include the atom types as well. A pure permutation matching this object carries $Q$ to the target quotient since $Q$ is the full preimage of $Y$. Every element of $Q$ also has a word of this kind using local automorphisms and permutations. Choose a representative $q(y)\in Q$ for each $y\in Y$ by fixed local sections of the outer quotients.

### 5.2. A family of generating sets

**Lemma 8.** There is a nonempty family of polynomially many generating sets $X$ of $Y$, computable in polynomial total time and equivariant under pure block permutations carrying $Y$ to another such subgroup. For each $X$ and each prime $p$,

$$
                       \prod_{x\in X} |x|_p\le n^{O_b(1)},
$$

where $|x|_p$ is the $p$-part of the order of $x$.

Process the block types in decreasing order of $|K_i|$, breaking ties by fixed type labels. Starting at $H=Y$, work on one type until the projections of the current subgroup on that type are all trivial, then proceed to the next. In a round for this type take $P_i$ to be the projection of $H$ at each still nontrivial position of this type. Select a simple quotient $P_i\to F_i$ by a rule depending only on the local labeled subgroup, for instance the first maximal proper normal subgroup in a fixed order. This can be done in polynomial time here. In detail, there are at most $|K_i|^{O(1+\log |K_i|)}$ generator lists of length at most $\lceil\log |K_i|\rceil$ and each subgroup has such a list. Use common labeled models and quotient maps for equal local data.

Let $H^+$ be the kernel of the combined map from $H$ to the product of the $F_i$, and replace $H$ by $H^+$ after the round. The image is a subdirect product of simple groups. Some subset of positions gives an isomorphism onto the full product at those positions. To see this, induct on the number of positions, projecting away the last. The kernel in the last factor is normal there by surjectivity. If trivial, keep just the earlier selected positions. If it is the full factor, adjoin the last position. This proves the assertion also for cyclic simple factors.

Try all such successful subsets in every round, testing by projection and order. Each participating position has its subgroup order at least halved, so there are at most $\sum_i\log |K_i|$ position occurrences over all rounds. The chain of subgroups is independent of these subset choices. The total number of choice sequences is at most $\prod_i |K_i|$. Trying all subsets, with unsuccessful trials discarded at each round, also costs polynomial time.

For a fixed sequence use the selected quotient coordinates as digits. For an arbitrary local element $g_i\in K_i$ at a selected position in a round, write $g_i=r_i u_i$ with $u_i\in P_i$ using a fixed representative $r_i$ of $g_iP_i$, choosing identity for $P_i$. Its digit is the image of $u_i$ in $F_i$. Right multiplication by an element of the current $H$ multiplies these digits on the right by the selected quotient coordinates and leaves earlier digits unchanged. In each coset $gH$ the digits for the round thus specify exactly one coset of $H^+$. Induction shows that every full digit assignment specifies exactly one element of $Y$.

At each selected position choose a fixed generating list of $F_i$ of length at most $\log |F_i|$ by successively adding an element outside the subgroup already generated. For each generator take the element of $Y$ with this one digit and all other digits identity. These elements generate, since those for a round lie in its $H$ and generate modulo $H^+$. The entire family is equivariant because every subset choice is included, with all other choices internal to a fixed labeled local model. Digit representatives can be found even by scanning $Y$.

For a generator from position $i$, every earlier type has become trivial in $H$, so the $p$-part of its order is at most $|K_i|$ by the least common multiple formula. At this position the sum of $\log |F_i|$ over its rounds is at most $\log |K_i|$, since each next projection has order at most $|P_i|/|F_i|$. The product in the assertion is bounded by $2^{\sum_i(\log |K_i|)^2}$, proving the lemma.

### 5.3. Encoding an extension by a cyclic group

Fix $C=C_{p^a}$ and a class in $U_C(f)$. Construct its central extension $E$ of $Q$ by the labeled group $C$. For every simple factor take the normalized local section from Section 3, using a fixed cocycle for each restriction class. Products give a section $s:S\to E$ independent of the order of the factors by commutation. These choices are respected by every isomorphism of extensions inducing a pure block permutation and fixing $C$. This follows from uniqueness on each perfect factor and the use of identical local coordinates. All the restriction and section calculations are on explicit tables of polynomial size.

For each $X$ from Lemma 8 and $x\in X$, put $m_x=|x|$. A lift $v_x$ in $E$ of $q(x)$ satisfies

$$
           v_x^{m_x}=a_x\,s(q(x)^{m_x}),\qquad a_x\in C.
$$

As the lift varies, $a_x$ runs through a single coset of $m_x C$ with each value attained $|C[m_x]|$ times. Require the first value of that coset in the fixed order of $C$. The surviving set of choices is equivariant. All joint choices can be listed since

$$
                   \prod_{x\in X}|C[m_x]|
                    \ \le\ \prod_{x\in X}|x|_p\ \le\ n^{O_b(1)} .
$$

The normalization uses the order in $Y$, even if $q(x)$ has much larger order in $Q$.

For a joint choice, label a generating alphabet for $E$ by the following disjoint types of symbols.

* For every $c\in C$ use its fixed label to name its central element.
* For every $t\in S$ use its coordinate word to name $s(t)$.
* For every $x\in X$ use its outer word to name $v_x$.

Include an identity symbol. The alphabet generates because it covers $C$, projects onto $S$ in the preimage of $S$, and generates modulo that preimage. The alphabet names use only atoms and fixed constants. The elements of $E$ themselves will require no new atoms.

Write $g_z$ for the value of a letter $z$. For $e\in E$ let $D_0(e)$ be a fixed truth bit indicating $e=1$, and put

$$
          D_{j+1}(e)=\{(z,D_j(e g_z^{-1})):z\text{ in the alphabet}\}.
$$

These objects encode the words of length $j+1$ ending at $e$ by their last letters. Because the identity can pad a word and a finite generating alphabet generates as a monoid, every element has a word of length exactly $|E|$ (a shortest path has length at most $|E|-1$). Consequently $D_{|E|}(e)$ are distinct for distinct $e$. Under a letter correspondence they match whenever a group isomorphism carries the named generators accordingly. There are only $O(|E|^2)$ objects before counting their entries, with earlier objects shared. No list of all words is formed.

With $D=D_{|E|}$ record the multiplication table as the set of triples $(D(e),D(e'),D(ee'))$ together with the dictionary of pairs $(z,D(g_z))$. Matching these records forces an actual isomorphism by distinctness of the labels, the table and the dictionary. In particular it fixes $C$ and acts by the prescribed pure permutation on $Q$, since $S$ and the $q(x)$ generate $Q$. Conversely an extension isomorphism carrying the chosen alphabet values to their mates matches the records by induction.

Take the set of all these records over the generator family and the normalized lift choices. This is an invariant of the extension class under pure coordinate permutations. If two such sets match, any one record and its mate witness an extension isomorphism over that permutation. The converse uses equivariance of the whole family and of the power normalization and applies also to the inverse isomorphism. This gives a complete encoding of a cyclic extension class.

### 5.4. Assembly

For each cyclic summand type put the encodings of the distinct classes in $U_C(f)$ into an unordered set, tagged by $C$. Combine these sets with the outer subgroup words and block types. The representation still has polynomial size, since there are at most $|A|$ classes per type, the generator and lift lists have polynomial length, and $|E|=|Q||C|\le n$. If needed, identical subobjects in the directed acyclic graph can be identified from the bottom up, comparing tuple entries in order and sets by sorted distinct child identifiers. Those identifiers are used only for sharing.

The atoms are just the blocks, at most $\log n$ of them. By Lemma 2 and the completeness proved above, the isomorphisms of the resulting objects are exactly the pure block permutations admitting lifts. Compute this coset by the cited canonization theorem. Lift its representatives and generators using Theorem 1 and combine across the polynomially many internal choices as in Section 3. The argument does not enumerate the automorphisms of $Y$ and imposes no vanishing condition on $H^2(Y,A)$. This proves Theorem 7.
