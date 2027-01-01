# Large local linear groups and arbitrarily many permuted summands

Consider a finite simple graph on $n=p^d$ vertices with full group primitive affine $G=V\rtimes K$, $V=\mathbb F_p^d$, $K$ irreducible. Neither generators nor coordinates are given. For a maximum length $K$-permuted decomposition $V=\bigoplus_{i=1}^t W_i$ put $e=d/t$, $N=p^e$, and let $L_i$ be the group induced on $W_i$ by its setwise stabilizer in $K$. All $L_i$ are conjugate by transports and linearly primitive.

Use the constants of [Large](../GraphPrimePowerActions/Large.md) and [Structure, Lemma 2](../GraphTranslationRecovery/Structure.md). Thus for a sufficiently large absolute integer $c_0$, when $|L_i|>N^{c_0}$ there are normal quasisimple subgroups $D_i$ acting on repeated natural classical or fully deleted alternating modules with
$$
 [L_i:D_i]\le N^5,\qquad |D_i/Z(D_i)|>N^6,\qquad
 \dim_{\mathbb F_p}{\rm End}_{D_i}(W_i)\le 2e.
$$
They correspond under transport by uniqueness from the order gap. Write $K_0=K\cap\prod_i D_i$, $B=K_0'$. Say the projection condition holds if $K_0$ maps onto each $D_i$.

We prove two separate promise results. In each, full group recovery has a unique successful polynomial-time transcript, and likewise for the whole comparison coset including emptiness on two promised graphs. Hence comparison on each promise is in ${\rm UP}\cap{\rm coUP}$.

* **Theorem A.** Fix an integer $u\ge1$. Assume $t!\le n^u$ and $|K|>n^C$ with $C>2u+16+c_0$ fixed. The local order and projection conditions follow automatically.
* **Theorem B.** Assume $t\ge e$, $|L_i|>N^{c_0}$ and the projection condition for some maximum system. No factorial bound or proposal order bound is needed.

The verifiers differ. The order test of A cannot simply be imposed on a proposal for the union of the promises. The common argument in Sections 1 and 4 works for **all** $t$ under the local order and projection conditions, once a test has forced $B\le J$ on the witnessing system, where $J$ is the proposed linear group.

## 1. Projecting to the natural groups

Guess only the canonical pair $H,V'$ of subgroup tables in [Recovery, Section 1](../GraphPrimePowerActions/Recovery.md). Require $H$ primitive preserving the graph and $V'$ elementary abelian regular normal in $H$. The fixed point argument there forces $V'=V$. Thus $H=V\rtimes J$ with $J\le K$ irreducible in deterministically chosen coordinates. Use [SmallOrder](SmallOrder.md) to enumerate all $J$-permuted direct sum systems. These include every true $K$-system even if the two maximum lengths differ.

On the true system with the indicated large local orders,
$$
                   [K:K_0]\le t!\,N^{5t}=t!\,n^5 .
$$
Each projection of $K_0$ is normal in $L_i$. If the projection condition fails, all projections are central in $D_i$ by transitivity and quasisimplicity, so $|K_0|\le N^{2t}=n^2$.

In this failure case even the kernel $F$ of the position action centralizes each $D_i$ in projection. Indeed each projection $F_i$ is normal in $L_i$. If it contains $D_i$, the simple group $D_i/Z(D_i)$ is a section of $F/K_0$ since $K_0$ has central projection. But $F/K_0$ embeds in $\prod_j L_j/D_j$. Every simple section of a subgroup of this product has order at most $N^5$, by intersecting with the successive coordinate kernels. Thus $F_i\cap D_i$ is central. Commutators with each element of $F_i$ define a homomorphism of $D_i$ into its center, trivial by perfectness. Consequently $D_i/Z(D_i)$ must occur as a section of a subgroup of the symmetric group on $t-1$ letters, by the position action of the stabilizer of $W_i$.

Assume now the projection condition. By [Strips, Section 2](../GraphPrimePowerActions/Strips.md), $B$ is a direct product of quasisimple groups on disjoint supports, called strips. Each such group projects onto the $D_i$ of its support with central kernels and is trivial elsewhere. The strips are permuted transitively by $K$ and have common size $s$. We have $K_0=BZ(K_0)$ and $[K:B]\le t!\,n^7$.

In natural coordinates try all block diagonal maps acting in position $i$ by a common $I+R_i$ on every copy of the natural module, with rank of $R_i$ over the vector field at most an absolute constant $r$. Require every invertible trial preserving the input to lie in $J$. These tests force $B\le J$. Indeed in one simple diagonal factor take two noncommuting members of the union of smallest nonidentity classes, lift to $K_0$, and take the commutator. In the classical case Structure, Lemma 2 bounds the rank distance from identity in every coordinate of the support, since class sizes are intrinsic. Off that support the commutator is identity. The same works for all conjugates. In the alternating case use three-cycles, preserved across the diagonal by the centralizer calculation of [Bounded, Section 2](../GraphPrimePowerActions/Bounded.md). The layer there is centerless. Thus the trials lying in $K_0$ generate onto each simple diagonal factor separately and hence onto their product. By the central kernel argument the generated subgroup contains $B$. Rank factorization costs at most $N^{2r}$ per position and $n^{2r}$ simultaneously, even for unbounded $t$.

**Extraction on a proposed system.** In the images of the summand stabilizers of $J$, apply Large, Section 2, testing quasisimplicity, normality, the three local bounds above and transport by $J$. Denote the extracted groups by $D_i'$. Compute
$$
                             T=(J\cap\prod_i D_i')' .
$$
First take the kernel of the position action by fixing the added positions pointwise in the graph of this action, using polynomial permutation group algorithms. Then impose each local preimage condition by coset traversal at index at most $N^5$, as in Strips, Section 1. This does not enumerate the image on positions. Require $T$ normal in $J$, perfect and projecting onto each extracted group. Skip failing systems. Once $B\le J$, extraction succeeds on the true system. Its local images contain $D_i$ and lie inside $L_i$, so the order gap forces the same extraction $D_i'=D_i$. The intersection contains $B$ and lies inside $K_0$, hence $T=B$.

## 2. Forcing the base in Theorem A

Since $|K|\le t! |L_i|^t$, the local order threshold holds. Also $|K_0|\le n^2$ is impossible by the index bound, giving the projection condition. Let $m$ be natural dimension, $a$ the number of copies, $q=p^f$ the vector field size, so $e=afm$. The parameters can be taken identical by transport. Since $K_0/Z(K_0)\cong B/Z(B)$ and there are $t/s$ simple diagonal factors,
$$
               n^C<|K|\le n^{u+7}\,q^{m^2t/s},
               \qquad m>(C-u-7)as .
$$
There are no $B$-intertwiners between different strips since one factor acts nontrivially without fixed vectors on its own natural modules and trivially elsewhere. Inside a strip each ordered pair of summands contributes at most $fa^2$ dimensions of intertwiners by the identical-copy description and the commutant calculation of Large. Therefore
$$
                \dim_{\mathbb F_p}{\rm End}_B(V)\le ts f a^2\le d .
$$
The strip size, rather than the total number of summands, is essential in this estimate.

Require $|J|>n^C$. Before applying any rank test, run the system extraction of Section 1 on the proposal alone. Require at least one success with
$$
       |T/Z(T)|>n^{u+5},\qquad
       \dim_{\mathbb F_p}{\rm End}_T(V)\le d.
$$
The center can be found by enumerating commutant elements and testing membership after the dimension check. For $J=K$ the true system passes since $T=B$ and $|K|\le n^{u+7}|B/Z(B)|$.

Fix any such success. Then $T\le K_0$ on the **true** system. Indeed $T\cap K_0$ is normal in $J$. Its image in $T/Z(T)$ is a product of a subset of simple factors. These are permuted transitively by $J$, by transitivity on the producing summands and the diagonal description. If the subset were empty then $[T:T\cap K_0]\ge |T/Z(T)|>n^{u+5}$, contrary to $[K:K_0]\le n^{u+5}$. Thus $T=(T\cap K_0)Z(T)$, proving the assertion by perfectness.

For each system on which $T$ fixes all summands setwise, the commutant on the first summand embeds by extension by zero in ${\rm End}_T(V)$. Try all pairs of elements of this local commutant, generating their unital algebras and retaining full matrix algebras over finite fields as in Large, Section 2. On the true system this includes ${\rm End}_{D_1}(W_1)$, since the projection of $T$ is in $D_1$ and this algebra has two generators. Transport each trial algebra to the remaining positions by elements of $J$ and use the simultaneous rank test in its matrix coordinates. For the correct trial the transports give all the required commutants since $J\le K$. This forces $B\le J$.

Repeat the extraction and use each successful system with length satisfying the factorial bound. Apply Strips to its derived intersection, trying every matching in self-comparison. Impose membership in $J$ on every preserving representative. On the true system $T=B$, and $K$ normalizes $B$ and permutes those summands. Consequently every element of $K$ is covered modulo $B\le J$, forcing $J=K$. For two recovered groups try all pairs of such systems and matchings. A comparison made linear by a target translation transports a maximum system to another maximum system, and transports the extracted groups by uniqueness. This completes A, alternatively using Section 4 below.

## 3. Forcing the base in Theorem B

For each proposed system with $t\ge e$, try on its first summand all identifications with $a$ copies of $\mathbb F_{p^f}^m$ for positive $a,f,m$ satisfying $afm=e$. This takes at most polynomially many parameter choices and $p^{e^2}\le n$ basis choices. Transport **one** such identification to the other summands by elements of $J$. On the true system some first choice gives natural coordinates for $D_1$, and every such transport gives natural coordinates for the corresponding group. The rank test now forces $B\le J$ without any lower order or structural bound on $J$. In particular this works against a small proper proposal.

Perform the extraction of Section 1. On every successful system of the indicated lengths apply the self-comparison of Section 4, imposing membership in $J$ for all resulting preserving maps by the generator tests there. On the true system $T=B$ so this forces $J=K$. For two recovered groups try all pairs of successful systems in this range. Any actual linear comparison transports the system witnessing the promise, including its projection condition. Thus consideration of all pairs suffices.

## 4. Comparing strips without enumerating position permutations

**Lemma.** For two systems with their perfect subdirect products and the natural groups of Section 1, suppose the given source and target subgroups preserve their respective graphs and act transitively on the positions, normalizing their respective perfect products. One can deterministically find a graph comparison carrying the positions and conjugating the products if one exists. For self-comparison one can test whether every such comparison fixing the origin lies in a supplied linear subgroup containing the perfect product. Both tasks are polynomial in $n$, with no restriction on $t!$.

Here and in the proof comparisons are linear in the translation coordinates. The comparison problem for arbitrary graph isomorphisms reduces to such maps on the two affine promises by uniqueness of the translation group as in Recovery.

Write $B,B'$ for the products being compared. Use Strips, Section 2 to recover their strip decompositions. A position bijection must respect these decompositions since full versus proper two-coordinate projections detect the supports. Require equal dimensions, number of positions and common strip size $s$. Use the given target transitive group to identify each target strip with a fixed reference strip by a transport taking the reference strip to it. This simultaneously fixes labels for its positions and bases for their natural prime-field spaces. In these coordinates the target strip groups are identical.

Write $Y$ for the group on the reference target strip. Partition its $s$ positions by isomorphism of their representations of **this same group** $Y$. Compute this by solving the intertwining equations on generators. If an invertible solution exists the space of solutions has dimension at most $2e$, since division by such a solution gives the local commutant. Thus larger dimensions can be skipped and all other spaces enumerated. Use one invertible intertwiner per position to choose coordinates in which equivalent representations have identical matrices for every element of $Y$. This alignment depends only on the target. Copy it to each target strip by the fixed transports. Assign each target position its representation class as a color.

For a source strip with group $X$, fix a distinguished position $i$. Try a target position $i'$ in the reference strip, and use Large, Sections 3–4 to list conjugators of these projected groups modulo the source projection. For each representative $c_i$, any desired strip comparison inducing that coset may be adjusted by $X$ to induce precisely $c_i$. This uses surjectivity of $X$ on the distinguished position. Such adjustments are independent on different strips and preserve the graph.

Use the commutator lifting argument of Strips, Section 3. In detail, take generators $w_j=[x_j,y_j]$ of $X$ retaining their arguments, obtained by normal closure of the original generator commutators. Conjugate the distinguished projections of the arguments by $c_i$ and lift each to $Y$ by successive transport of a basis. Write $z_j$ for their commutator in $Y$. This is independent of the choices by centrality of the kernel at $i'$. In any adjusted comparison to this target strip the $w_j$ must map to these $z_j$. Require that the $z_j$ generate $Y$, which is necessary for a true comparison.

At each other source position $k$ solve the intertwining equations
$$
                u_k (w_j)_k=(z_j)_{k'}u_k
                \qquad\text{for every }j
$$
for one reference target position $k'$ of each color. At most one color can admit an invertible solution, since the $z_j$ generate $Y$. Require one and assign it to $k$. Every position of that color has **identical** right side matrices, by the target alignment. As before there are at most $p^{2e}=N^2$ candidate maps to enumerate when an invertible one exists. Choose one per source position. Give $i$ the color of $i'$ and the map $c_i$, valid for every target position of that color. Thus no individual target position or strip has to be reserved in advance.

For each source strip the number of trials is at most $s N^{O(1)}N^{2(s-1)}$. Across strips the total is polynomial, since $N^t=n$ and $s^{t/s}\le 2^t$. For each combined trial one now has fixed maps of the source positions into the reference coordinates and assigned colors. Every color-respecting position permutation taking whole strips to whole strips gives a linear map conjugating $B$ onto $B'$ by the generator equations. Conversely the combined trials cover every desired comparison modulo right composition by $B$.

**Filtering by the graph.** Compute the Boolean adjacency table from the origin to each vector, in the transformed coordinates on the source and the aligned coordinates on the target. Translation invariance makes equality of these tables exactly the graph condition on a linear comparison. We need the position permutations respecting colors and strips and mapping one table to the other.

Use the single-exponential hypergraph isomorphism algorithm of [Luks, STOC 1999](https://doi.org/10.1145/301250.301427). Encode each coordinate value by $\ell=\lceil\log_2 N\rceil$ bits in a common convention. Introduce one vertex per position with its assigned color, one per strip with a separate color and two vertices for each bit in each position colored by bit index and bit value in a disjoint palette. Use ordinary edges to join each position to its strip and to all its bit vertices. Add one special vertex in its own color. For every vector with table value one insert the hyperedge consisting of that vertex and the selected bit vertices in every position. Hyperedges through the special vertex are thus distinguished even for small dimensions. The resulting isomorphisms are precisely the required position permutations. Partial position matches can also be imposed by additional colors.

There are $O(t\log N)$ vertices and at most that many colors after compressing the palette. To remove colors put singleton edges on all existing vertices and add a disjoint rigid tree of ordinary edges with three arms of lengths $1,2,k+3$ at its center for $k$ colors. Assign the colors to distinct tree vertices, joining each old vertex to its assigned color vertex. The singleton edges distinguish the original set, so the induced tree fixes the palette. This costs only $O(t\log N)$ vertices in total, giving time $2^{O(t\log N)}=n^{O(1)}$.

By extending partial position matches one at a time, find one transporter if possible. The same tests on a table against itself, fixing each prefix pointwise and trying every possible next image, give generators for the source position automorphisms by a stabilizer chain. The successful position maps in this trial are the transporter times that group. For self-comparison check membership in the supplied linear group on the map lifted from the transporter and on the lifts of its products with each such generator. Indeed all lifts have form $D^{-1}\pi C$ for fixed source and target coordinate changes $C,D$. Division by the first lift gives the source generators conjugated by $C$, so the test handles the entire coset. The adjustment by $B$ costs no further tests since the supplied group contains $B$. This proves the lemma.

Throughout these algorithms run subsidiary lists with their stated polynomial cutoffs, skipping unsupported systems or trials. Test actual graph preservation on returned representatives. On a true system every required trial satisfies its hypotheses. For self-comparison every preserving map, from any system, belongs to the full linear stabilizer, so no such membership test can reject the full group. All work after the canonical subgroup tables is deterministic. Once both full groups are recovered, one comparison and the source group give the entire coset, and failure across all trials certifies emptiness. With the source promise alone, positive comparison is unambiguous by requiring the lexicographically least comparison modulo the recovered source group.


## 5. A test when the projections are central

Here is a separate result for the alternative in Section 1. It also applies to an intermediate group rather than the full group.

**Theorem C.** Suppose an irreducible $J\le {\rm GL}(V)$ is given, preserving a graph in translation coordinates. Assume all translations preserve the graph and use linear comparisons between recovered full linear groups. Fix one of its systems. There is a polynomial-time test with these properties.

* If $J$ is the full linear stabilizer of the graph it passes.
* If a graph-preserving $X$ containing $J$ permutes this system, its local $L_i$ are linearly primitive of order greater than $N^{c_0}$, and $X\cap\prod_iD_i$ fails the projection condition, passing forces $X=J$.

Neither $X$ nor its induced position group is given. There is also a polynomial-time comparison algorithm when the groups have been recovered and the two systems correspond. It finds a comparison conjugating the groups and matching the systems if one exists under these local hypotheses. Thus one may enumerate systems and use this test throughout, adding the corresponding promise to either verifier above so long as the other tests admit the true group. The test here uses no lower bound on $|J|$.

### 5.1. Local coordinates and available time

Use deterministic transports in $J$ to align all summands with the first. Write $\Omega$ for the $t$ positions, $x$ for the first position, $L$ for the true local group there and $D$ for its layer. Each local map induced by any $g\in X$ belongs in these coordinates to $L$. Put $S=D/Z(D)$. We know from Section 1 that
$$
           N^6<|S|\le (t-1)!,\qquad |D|\le M:=\min(N^e,N^2t!).
$$
In particular $t!$ need not be enumerated. Both $M$ and $|S|$ are polynomial in $n$. Indeed if $e\le t$ use $N^e$, and otherwise use $\log(t!)\le t\log t\le te$. All logarithms here are binary.

List the possible $D$ in actual coordinates as follows. The classification constructions and cyclic extension algorithm in [Small, Section 3](../GraphPrimePowerActions/Small.md) list all simple $S$ and their quasisimple central extensions by cyclic kernels up to order $M$ in $M^{O(1)}$ time. In this use the kernel is cyclic by the scalar center in the natural representation, and the cohomology bound is the simple multiplier bound there. Take all repeated copies of one simple prime-field module giving total dimension $e$ by the same group-algebra algorithm. Keep faithful models with commutant dimension at most $2e$, testing the stated order bounds. These include the actual layer. For each model the normalizer $R$ in ${\rm GL}_e(p)$ has order at most $|S|^2 N^2$ and can be listed in polynomial time in $M,N$. Try all automorphisms of $S$ by two generators. Each has at most one lift to $D$, since two lifts differ by a homomorphism into the center and $D$ is perfect. For an explicit lift use generators that are commutators with known arguments, as in Strips, Section 3. Lift the prescribed images of the arguments modulo center arbitrarily, then take their commutator and check the resulting prescription. Solve the linear intertwining equations. If an invertible solution exists the solution space has dimension at most $2e$, so all possible normalizers are found.

To obtain the actual placements of a model it is enough to place its normalizer above the known local image $A$ of $J$. For $e\le t$ try all changes of basis. For $e>t$, use [Monomial, Section 4](Monomial.md). Skip the trial if $|A|>|R|$. Otherwise a fixed nonzero vector has cyclic orbit span under a list of $O(\log(e+1))$ elements of $A$. Try their images in $R$ and the vector image. This costs
$$
               N\, (N^{O(1)}(t!)^2)^{O(\log(e+1))}=n^{O(1)}.
$$
In fact $t!\ge N^6$ implies $t\ge\log(e+1)$ up to a constant, and $\log t\log(e+1)=O(e)$ here. Keep each resulting layer normalized by $A$, in the given basis. Within each trial use its own normalizer $R$.

For self-comparison the aim is to cover all elements of $X$ by lists of possible linear maps, rejecting any preserving map outside $J$. Extra linear maps are harmless. For comparison between recovered groups choose systems of equal parameters, fixing the first position on each side. By a target group element we can arrange that the first positions correspond. Their actual layers correspond by the order gap. Try matching abstract models and placements on the two sides with a common identification of the first summands, including all possible first-component conjugators between these layers by the normalizer algorithm. This is polynomial and we can assume the true first component is identity after identification. Use transports on both sides. Each remaining component of a genuine comparison lies in $R$, since it conjugates the corresponding layers. We seek a single successful map. Check final maps on the graph, and in the comparison of supplied full groups any such graph comparison automatically conjugates the groups. If a chosen system matching is required, restrict position permutations accordingly.

### 5.2. Alternating layers

For $D=\operatorname{Alt}(l)$ on repeated deleted modules one can handle all of $R^t$ followed by arbitrary position permutation. Include the standard deleted models explicitly in the list. Use $N^{O(1)}$ coset representatives modulo $D$ per position, since the kernel on $S$ in $R$ has size at most $N^2$ and $|{\rm Out}(S)|\le 2\log |S|$ by [Kohl](https://stefan-kohl.github.io/preprints/outbound.pdf). Enlarge the alternating action to all letter permutations.

For each choice of the representatives act by them first and then seek arbitrary letter permutations within positions and arbitrary position permutations. Encode a deleted vector by its sum-zero representatives, taking all lifts modulo the constants when necessary. Each copy uses $l$ field entries with $\lceil\log p\rceil$ bits each. The total number of bits is $O(t e\log p)$, since each copy has dimension at least $l-2$. Expand the graph table to all such lifts, with value zero on invalid words. The encoding commutes with the letter permutations, which act simultaneously across copies. In the hypergraph construction of Section 4 add a letter vertex for each letter in each position. Join each letter to its position and to its bit vertices, colored by copy, bit index and value. This permits exactly the required position and letter permutations. Use the same time and membership arguments, running the stabilizer chain and the partial matching tests on **all letter vertices as well as positions**, so that letter permutations fixing every position are included. Lift their actions through the deleted quotient. The bit colors distinguish the bit within a field element and the copy, with no absolute letter labels.

We can therefore concentrate on nonalternating $S$. For clarity, the large natural classical groups here cannot give alternating simple quotients of arbitrarily large degree. Their $p$-part is at least the fifth root of the order for large natural dimension by the estimates of [Recognition, Section 1](../GraphPrimePowerActions/Recognition.md), whereas for an alternating group of degree $l$ its $p$-part is at most $2^l$ and the order is $l!/2$. Increase the constant threshold to avoid bounded exceptions.

### 5.3. The group on positions

Let $P\le {\rm Sym}(\Omega)$ denote the unknown position image of $X$, and $P_0$ the known transitive image of $J$. Conjugation on $S$ gives a map $\rho:R\to{\rm Aut}(S)$ with kernel of size at most $N^2$, by perfectness and the commutant bound. Its image contains the inner group, identified with $S$. Section 1 shows that the kernel of $X\to P$ acts trivially on every such simple quotient. Therefore if $C=P_x$, the local conjugation map induces
$$
                    \theta:C\longrightarrow {\rm Aut}(S),
                    \qquad \theta(C)\supseteq S.
$$
Its restriction to $(P_0)_x$ is known from the supplied transports and generators. Check that this restriction is well-defined on the position image by forming the graph of the homomorphism and comparing orders, skipping failed trials. Automorphisms of $S$ are explicit permutations of its table.

Choose $a_i\in P_0$ carrying $x$ to $i$, arising from our chosen transports, with $a_x=1$. In these coordinates the induced automorphism of $S$ at source position $i$ of an element inducing $g\in P$ is
$$
                          \theta(a_{gi}^{-1} g a_i).             \tag{1}
$$
We may freely choose new deterministic transports as the trial proceeds, changing the graph table coordinates with them. For a comparison inducing $g: \Omega\to\Omega'$ with first local map identity, the corresponding formula is
$$
                      \theta'((a'_{gi})^{-1}g a_i g^{-1}),      \tag{2}
$$
where primes refer to the target. Indeed the normalized comparison conjugates $P$ to $P'$ and identifies the two local maps on point stabilizers. These formulas are used to prove coverage. They do not require knowing $P$ in the self-test.

Take in the proof a chief series of $P$ and the first step $H\triangleleft F$ up the series for which $\theta(C\cap F)\ne1$. Thus $\theta(C\cap H)=1$, and $\theta(C\cap F)$ contains $S$, since every nontrivial normal subgroup of an almost simple group contains its socle. Write $F/H=T_1\times\cdots\times T_k$ for isomorphic nonabelian simple groups. The abelian chief case cannot give this image. Let $Y$ be the $H$-orbit of $x$. Then $P_Y=CH$, and $\theta$ extends to $\tau:CH\to{\rm Aut}(S)$ by killing $H$, since $CH/H\cong C/(C\cap H)$. The restriction to $F\cap CH$ is onto a group containing $S$.

All partitions used below are invariant under the transitive $P_0$, hence are listed by the point-stabilizer enumeration in SmallOrder, Section 2. The chief series itself is never guessed. We use two possible ways in which the restriction just obtained can arise.

### 5.4. How to use an extension on a block

We record details common to both cases. Suppose $\theta$ extends to $\tau$ on the stabilizer $P_Y$ of a block $Y\ni x$ of size $h$. We can guess the restriction of $\tau$ to $(P_0)_Y$ by adjoining at most $\log h$ generators to $(P_0)_x$, since the index is $h$. Try all images in ${\rm Aut}(S)$ and verify by the graph test. This costs $|S|^{O(\log(2h))}$, polynomial in $n$ by $|S|\le\min(N^e,t!)$. Indeed if $t\le e^2$ use $\log^2(2t)=O(e)$ and the factorial bound. Otherwise use $e\log(2t)=O(t)$ and the linear group bound.

For each block $Z$ choose $a_Z\in P_0$ carrying $Y$ to $Z$, and write $a_i=a_Z b_i$ for $i\in Z$, with $b_i\in(P_0)_Y$. Then (1) has the form
$$
             \tau(b_{gi})^{-1}\,\beta_Z\,\tau(b_i),\qquad
             \beta_Z=\tau(a_{gZ}^{-1}g a_Z).
$$
For (2) use $\tau'(b'_{gi})^{-1}$ on the left and
$\beta_Z=\tau'((a'_{gZ})^{-1}g a_Zg^{-1})$.
Here the target extension and partition are obtained by transport along the comparison, so $\tau'(g b_i g^{-1})=\tau(b_i)$. We try both sides' partitions and restrictions independently.

It suffices to list possibilities for the tuple $(\beta_Z)_Z$ **indexed just by the source blocks**, with a polynomial bound on the whole list. Indeed write each target value $\tau'(b'_j)=o_j v_j$, with $v_j$ inner and $o_j$ a fixed outer coset representative. For self-testing use the same data on both sides. Rebase target coordinate $j$ by applying a lift in $D$ of $v_j$. The new induced automorphism at $i$ is then
$$
                         o_{gi}^{-1}\beta_Z\tau(b_i).
$$
Try all outer representatives at each source position, at cost $(2\log |S|)^t=N^{O(t)}$. Each resulting automorphism admits at most $N^2$ linear lifts in $R$, obtained from its list. Now the trial linear maps depend only on the source positions. Apply Section 4's table procedure for arbitrary permutations of the resulting positions, without strip constraints. This covers all required self-maps and comparisons, possibly testing additional maps as well. The membership test uses the representative and conjugated generators as in Section 4. Guessing outer parts instead of imposing target restrictions is harmless because every returned preserving linear map is a valid symmetry or comparison.

### 5.5. An invisible simple factor

Let $O$ be the $F$-orbit of $x$, viewed as a union of $\ell$ translates of $Y$. Let $R_0$ be the permutation group induced by $F/H$ on these $\ell$ blocks. Its kernel is a product of some factors $T_j$. This kernel lies in the stabilizer of $Y$, so $\tau$ acts on it. Suppose the action is nontrivial. Exactly one such factor has nontrivial image. In fact each image is normal in $\tau((F\cap CH)/H)$, using the map induced modulo $H$. Any nontrivial image contains $S$, and the factors commute. The nontrivial factor maps isomorphically to $S$ since it is simple. Denote the factor by $T_j$ and the isomorphism by $\eta$.

Conjugation by $C$ preserves this factor by uniqueness. On $C$ its action on $T_j$, transported by $\eta$, is precisely $\theta$, by equivariance of $\tau$ and the faithful action of ${\rm Aut}(S)$ on $S$. Hence $\theta$ extends to the entire stabilizer in $P$ of $T_j$, by this same conjugation rule. The map $g x\mapsto g T_j g^{-1}$ is well-defined and equivariant. Its fibers form a partition of the positions. They contain entire $F$-orbits since $F/H$ fixes every factor under conjugation.

Apply Section 5.4 with **these fibers** as blocks. For a fiber of size $h_*$ we have $|S|\le h_*!$. Indeed $F$ embeds in the product of symmetric groups on its orbits of common size $|O|\le h_*$, and $T_j$ is a simple section of $F$. Thus
$$
                \log |{\rm Aut}(S)|=O(h_*\log N).
$$
Use $|S|\le h_*!$ if $h_*<e$ and $|S|\le N^e$ otherwise. Try every $\beta_Z$ independently in ${\rm Aut}(S)$, costing $N^{O(t)}$. This works even when the chief step has not changed the orbits at all.

### 5.6. A visible action

In the remaining case $\tau$ on $(F\cap CH)/H$ factors through the point stabilizer $U=(R_0)_Y$ of the transitive group $R_0=T^r$ on $\ell$ blocks. Write $\psi:U\to{\rm Aut}(S)$ for the induced map. Its image contains $S$, so $\ell>1$. We give a deterministic list of all required $R_0,\psi$ in their actual block coordinates in time $2^{O(\ell)}$ times a polynomial in the input length and $n$.

First $r\le\log\ell$ and $T$ has a faithful permutation action of degree at most $\ell$. For the rank bound, $U$ is core-free in $T^r$. Suppose $j$ of its projections are proper, the rest full. On the full coordinates its projection is a product of diagonal subgroups. This projection is independent of the proper coordinates. Indeed any common nontrivial quotient would have a simple quotient $T$, which cannot occur as a section of a subgroup of a product of proper subgroups of $T$. Here we used the elementary subdirect product fact that the two projections modulo their independent kernels are isomorphic, by pairing their images. No diagonal is a singleton, by core-freeness. Hence
$$
             \ell=[T^r:U]\ \ge\
             \prod_{i\text{ proper}} [T:U_i]\, |T|^{(r-j)/2}
             \ \ge\ 2^r .
$$

If $T$ is not alternating, pass to a smallest nontrivial coset action of $T$, which is faithful and primitive of degree at most $\ell$. [Maróti's primitive order bound](https://doi.org/10.1016/S0021-8693(02)00646-4) gives $|T|\le 2^{O(\log^2(2\ell))}$, including the finitely many exceptional groups. List the simple groups in that range by Small, Section 3, each $r$ in range, and $U$ by at most $\log |T^r|$ generators. These costs are $2^{(\log(2\ell))^{O(1)}}$, hence $2^{O(\ell)}$. Use the same bound for bounded alternating degrees.

If $T=\operatorname{Alt}(l)$ with $l\ge32$, some proper projection $U_i$ must map onto $\psi(U)$. In fact the kernels of the coordinate projections have trivial intersection. If all their images under $\psi$ were nontrivial they would all contain $S$, and the image of their intersection would contain $S$ too, by repeated commutators and perfectness of $S$. Thus $\psi$ factors through one projection, which cannot be full since $S$ is not alternating. Nor can this projection be a point stabilizer in $\operatorname{Alt}(l)$. The small-index theorem for alternating groups gives $[T:U_i]\ge\binom l2$, and every other proper projection has index at least $l$. See Dixon and Mortimer, *Permutation Groups*, Theorem 5.2A, also [Baumeister, Kielak and Pierro, Theorem 3.8](https://arxiv.org/pdf/1705.02885). The index bound above yields
$$
                   \ell\ge\binom l2\, l^{r-1},
                   \qquad w=rl=O(\sqrt{\ell}).
$$

All subgroups of $\mathrm{Sym}(w)$ can be listed with repetitions in $2^{O(w^2)}$ time. For each prime $z\le w$ choose a conjugate of a fixed Sylow $z$-subgroup, then a subgroup of that conjugate by at most $w/(z-1)$ generator choices since its order is at most $z^{w/(z-1)}$. A fixed Sylow group is given by the iterated cycles on the base-$z$ blocks in the expansion of $w$, or by direct construction of a subgroup with the factorial valuation. Combine the choices over all primes by generation. Every subgroup occurs by choosing its Sylow subgroups, since the generated subgroup has their full prime parts. The cost bound follows from the prime counting estimate $\pi(w)=O(w/\log w)$ and convergence of $\sum_{z\ge2}\log z/(z-1)^2$. Thus list $U$ in the displayed degree $w$ model of $T^r$ and filter. In both cases construct the degree-$\ell$ coset actions of index-$\ell$ core-free subgroups.

For each resulting model every automorphism of $T^r$ can be enumerated by matching factors and trying the images of a generating pair per factor. To list permutations conjugating one transitive model onto another, try each abstract isomorphism and one point image, propagating by the actions. This includes normalizers. The list and work cost at most
$$
                 \ell\, r!\,|T|^{2r}
               \le 2^{O((\log(2\ell))^3+\sqrt\ell\log(2\ell))}
$$
trials with polynomial table operations. Even raising this bound to $O(\log(2\ell))$ costs $2^{O(\ell)}$.

To place the model on the actual blocks, use the transitive group induced by $(P_0)_O$ on the blocks of $O$. It normalizes the required group $R_0$, since $F$ is normal in $P$. Choose $O(\log(2\ell))$ elements of this known transitive group generating a transitive subgroup. For a current orbit of size $z$, the mean intersection with a random translate is $z^2/\ell$ by transitivity. Find a translate attaining at most the mean deterministically, by exposing the images of the positions in sequence, always choosing a conditional mean no larger than the current one. For each remaining point the conditional image is uniform on a translated stabilizer orbit, computable by permutation group operations. Adjoin the selected permutation. The orbit grows to at least $2z-z^2/\ell$, hence by a factor $3/2$ up to half-size and subsequently by halving the deficit. Try images of the selected elements in the model normalizer and one initial point image, propagating to the whole set by transitivity. This places every required $R_0$ within the claimed cost.

The possible $\psi$ are listed by considering the perfect residual $U^{(\infty)}$, the last term of the derived series. It must map onto $S$, since ${\rm Out}(S)$ is solvable by the Schreier theorem and $S$ is perfect. Use the table epimorphism argument in Small, Section 1. At a minimal normal subgroup of the source, an epimorphism to a nonabelian simple group kills that subgroup or restricts to an isomorphism on it. Recurse in the quotient in the first case and try generating pairs in the second. Conjugation determines the extension uniquely by centerlessness. Then the map on $U^{(\infty)}$ likewise determines $\psi$ on $U$, since the centralizer of the inner group in ${\rm Aut}(S)$ is trivial. Check the maps on the tables. These operations cost polynomial time in $|R_0|,|S|$.

### 5.7. Transporting the visible information

Return to Section 5.4 with the original blocks of size $h=|Y|$. We also have the coarser $F$-orbits, each consisting of $\ell$ blocks. Try the nested partitions by the known transitive group. Transport the reference orbit $O$ to each such orbit $O_1$ by a fixed $d_{O_1}\in P_0$. For a block $Z$ in $O_1$ choose
$$
                     a_Z=d_{O_1} c_z ,
$$
where $z=d_{O_1}^{-1}Z$ and $c_z\in(P_0)_O$ carries $Y$ to $z$. Use corresponding choices on the target, identical choices for self-testing. For each source orbit independently try a permutation $\pi$ conjugating its reference $R_0$ to the target reference $R'_0$, from the transitive-model list above. It stands for the position map on the $\ell$ blocks induced by
$$
                    (d'_{gO_1})^{-1} g d_{O_1}.
$$
Every required map occurs, since $g$ transports the normal sections and our choices of transports do likewise. In comparing different groups we try on the target the transported chief data, which are among the lists because the conjugating comparison takes a chief series to a chief series. Only the enumerated partitions, groups and maps are needed.

For each $z$ in the source reference orbit the permutation
$$
                           \delta=(c'_{\pi z})^{-1}\pi c_z
$$
on blocks carries the distinguished block to its counterpart and conjugates $U$ onto $U'$. Here $c_z,c'_{\pi z}$ denote their induced permutations. There is at most one $\beta_Z\in{\rm Aut}(S)$ satisfying
$$
          \beta_Z\psi(v)\beta_Z^{-1}=\psi'(\delta v\delta^{-1})
                         \qquad(v\in U).
$$
Indeed the image contains the inner group. Find it by direct search and discard failures. In a required trial this is exactly the value in Section 5.4. To see this, lift $v$ to $F\cap P_Y$. The normalized transport $(a'_{gZ})^{-1}g a_Z$ sends that lift to a target element inducing $\delta v\delta^{-1}$. For self-testing this transport fixes $Y$ and the assertion follows by applying $\tau$ to conjugation. For comparison compose the transport on the right with $g^{-1}$, which identifies the two reference extensions, and apply $\tau'$. This proves the formula without needing the action of a guessed permutation on any fine position.

There are $t/(h\ell)$ source orbits and only $2^{O(\ell)}$ choices per orbit. Thus these trials together still cost $2^{O(t)}$ times polynomial overhead. The search in ${\rm Aut}(S)$ for each forced value is deterministic, without branching. Section 5.4 now gives the required source-indexed linear lists and the graph tests. This completes the visible case and proves Theorem C.

In particular, if a maximum system has $t\ge e$ and large primitive local actions, applying both B and C as universal membership tests removes the projection condition. In this combined test skip unsuccessful extractions in B, without demanding one. On the projecting system B gives completeness, on the central system C does, and neither test rejects the full group. For comparison try both lists. The two procedures add no guesses beyond the common canonical input tables.
