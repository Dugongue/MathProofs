# Group isomorphism with explicitly listed radical automorphisms

Grochow and Qiao's Open Problem 8.4 asks for the extensions of Theorems 6.1 and 7.1 to metabelian radicals with an oracle for listing radical automorphisms. Both extensions hold in the explicit-list model. The construction works with arbitrary solvable radicals if the oracle is available for them. It also works with explicitly listed isomorphisms between the two radicals in lieu of the corresponding oracle queries. [Grochow–Qiao, Theorems 6.1 and 7.1 and Open Problem 8.4](https://arxiv.org/pdf/1309.1776#page=51)

**Theorem.** Let $E_1,E_2$ be finite groups given by Cayley tables, with solvable radicals $R_i$ and quotients $Q_i=E_i/R_i$. Suppose the algorithm has access to an oracle that explicitly lists the automorphisms of the radical of any input group with metabelian radical. If $R_1,R_2$ are metabelian, the algorithm decides isomorphism and, on acceptance, gives one isomorphism and permutation generators for the source automorphism group in the following two bounds.

1. If $\operatorname{Aut}(Q_1)$ can be enumerated in time $t$, the postprocessing time is $t$ times a polynomial in the input table sizes and the total size of the radical oracle outputs.
2. If $Q_1$ is a direct product of nonabelian simple groups, or a direct product of perfect groups of bounded order, the postprocessing time is polynomial in the input table sizes and the total size of the radical oracle outputs. In particular there is no factor for enumerating $\operatorname{Aut}(Q_1)$ in this case.

This is an output-sensitive use of the oracle's explicit lists. A compact oracle supplying only generators for radical automorphisms poses a further problem.

## 1. Preliminaries

Compute radicals from the raw tables. For instance, an element lies in the solvable radical precisely when its normal closure is solvable, which can be checked by forming commutator subgroups until the derived series stabilizes. The radical quotient is Fitting-free. Indeed, the preimage of any solvable normal subgroup of that quotient would be a solvable normal subgroup of the original group. In particular each quotient is centerless. In case 1, find one isomorphism of the quotients using Babai–Codenotti–Qiao, rejecting if none exists. Their twisted-code procedure yields a witness. Composing the witness with the listed quotient automorphisms supplies every quotient isomorphism. [Babai–Codenotti–Qiao, §§3 and 5](https://people.cs.uchicago.edu/~laci/papers/icalp12.pdf)

An oracle call on $E_1\times E_2$ lists $\operatorname{Aut}(R_1\times R_2)$ because the radical of a direct product is the product of the radicals. The query has polynomial table size, and the product radical is metabelian when both radicals are. An isomorphism $R_1\to R_2$ exists precisely when one of these automorphisms exchanges the two distinguished factors. In one direction a factor-exchanging map restricts to an isomorphism. In the other direction any isomorphism and its inverse define a factor swap. On finding one, compose it with the oracle's list of $\operatorname{Aut}(R_1)$ to get the full list of radical isomorphisms. All costs for reading the full radical lists are charged in the theorem.

## 2. Lifting a fixed pair

The following routine applies to extensions with arbitrary finite kernels, including the restricted preimages used below. Fix isomorphisms $\alpha:R_1\to R_2$ and $\beta:Q_1\to Q_2$. Use sections $s_i$ taking the quotient identity to the group identity. For each $q\in Q_1$, search the coset over $\beta(q)$ for a representative $t(q)$ whose conjugation on $R_2$ agrees with the conjugation by $s_1(q)$ transported through $\alpha$. If none exists, the pair cannot lift. The search merely compares permutations of the explicitly given kernel. Take $t(1)=1$.

Set $c_1(q,r)=s_1(q)s_1(r)s_1(qr)^{-1}$ and $c_2(q,r)=t(q)t(r)t(qr)^{-1}$. Agreement of the conjugations implies that
$$
d(q,r)=\alpha(c_1(q,r))c_2(q,r)^{-1}\in Z(R_2).
$$
Write $Z(R_2)$ additively and let $q$ act on it by conjugation by $t(q)$. This action is independent of the choice of coset representative because inner automorphisms of $R_2$ act trivially on its center. A possible lift sends $s_1(q)$ to $z(q)t(q)$ for $z(q)\in Z(R_2)$. The necessary and sufficient equations are
$$
z(q)+q\cdot z(r)-z(qr)=d(q,r),\qquad z(1)=0.
$$
Necessity follows by multiplying the images of $s_1(q)$ and $s_1(r)$. For sufficiency use normal forms $a s_1(q)$ with $a\in R_1$. The already matched conjugations and these equations show that the resulting map preserves the product, and the two specified isomorphisms make it bijective. Solve the equations using integer linear algebra on the finite abelian center. For example, write its primary cyclic decomposition and use Smith normal form for the resulting congruences. A solution gives the whole isomorphism table. The homogeneous system describes the kernel of the map from automorphisms to the pair of induced maps on kernel and quotient. An additive generating set of its solution group gives permutation generators of this kernel, since composition adds the central cochains when both induced maps are identities.

In case 1, run the fixed-pair test over the two lists of isomorphisms. To obtain automorphism generators, use the self-comparison of $E_1$ and store one lift for every valid pair. These lifts together with the homogeneous generators give the advertised coset representation.

## 3. Perfect direct products in the quotient

Compute an indecomposable direct product decomposition of each quotient by the Cayley-table algorithm of Kayal and Nezhmetdinov. Under either promise every factor is centerless and perfect. Each isomorphism between the quotients permutes their directly indecomposable factors. To see this, project one indecomposable direct product decomposition onto a factor of the other. The projected subgroups commute and generate that factor. Each intersects the product of the others inside the center, so their product is direct. Indecomposability therefore leaves exactly one nontrivial projected subgroup. Each factor in the first decomposition consequently covers its assigned factors in the second decomposition and is trivial on the rest. Together the two decompositions generate the entire group, so each assigned subproduct is exactly the corresponding first factor. Indecomposability again makes the assignment one-to-one. [Kayal–Nezhmetdinov, *Factoring groups efficiently*](https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/groupFactoring.pdf)

The quotient induces an outer action $\Omega_i:Q_i\to\operatorname{Out}(R_i)$. One can compute and compare its values without computing the full outer automorphism group. Represent each action value by the lexicographically least permutation of $R_i$ in the coset modulo inner automorphisms. The coset can be scanned using all elements of $R_i$. Fix a candidate radical isomorphism $\alpha$, and transport the first outer action to $\operatorname{Out}(R_2)$ using $\alpha$.

Call a quotient factor active when its image under the outer action is nontrivial. Images of distinct factors commute, and each image is perfect. Hence two nontrivial images cannot be equal, since an equal pair of commuting images would be abelian and perfect. The active factors therefore have a uniquely forced possible matching, obtained by comparing their image subgroups exactly. All abstract isomorphisms between each matched pair can be enumerated in time polynomial in the factor orders, with a common exponent. For a nonabelian simple source, try the images of two generators. For bounded-order factors, try all bijections. One may first reject quotient types that differ by matching their individual table isomorphism types. The product of the numbers of isomorphisms for the active matched pairs is at most $|Q_1|^{O(1)}$. Assemble each choice as a map $\beta_A$ on the product $Q_A$ of active factors.

Apply the fixed-pair test to the preimages of the active products, with $\alpha$ and a candidate $\beta_A$. This simultaneously checks any interactions across active factors. It produces an actual isomorphism of preimages on acceptance. Empty active products give the radical itself.

## 4. Trivial-action factors and assembly

For a factor $Q_j$ whose outer action is trivial, write $\pi:E\to Q$ for the quotient map and put
$$
X_j=C_E(R)\cap \pi^{-1}(Q_j),\qquad P_j=[X_j,X_j].
$$
Trivial outer action ensures every element of $Q_j$ has a lift centralizing $R$, so $X_j$ is a central extension of $Q_j$ by $Z(R)$. As $Q_j$ is perfect, $\pi(P_j)=Q_j$ and $X_j=P_jZ(R)$. Taking the derived subgroup of this equality gives $P_j=[P_j,P_j]$.

Let $E_A$ be the preimage of the active product. Each $x\in E_A$, or in the preimage of any different quotient factor, normalizes $P_j$ and induces the identity on its image in $Q_j$. Thus the map
$$
P_j\longrightarrow Z(R),\qquad y\longmapsto xyx^{-1}y^{-1}
$$
is defined and is a homomorphism. Indeed the values are in the kernel of $X_j\to Q_j$, which is central in $X_j$, and the commutator identity proves multiplicativity. Perfectness of $P_j$ makes this homomorphism trivial. Hence all the $P_j$ commute with $E_A$ and with one another. They generate $E$ together with $E_A$, as is clear on the quotient and $E_A$ contains $R$.

Construct a bipartite graph on the trivial-action factors. Join a source factor $Q_j$ to a target factor $Q_{j'}$ when some factor isomorphism lifts between $X_j$ and $X_{j'}$ with the specified map $\alpha|_{Z(R_1)}$ on their centers in the kernels. This is decidable by enumerating the polynomial number of local quotient isomorphisms and using the fixed-pair test with kernel $Z(R_i)$. Store a witness for each accepted edge. Test for a perfect matching.

If a matching and an isomorphism on the active preimages both exist, restrict the stored local witnesses to the perfect groups $P_j$. Along with the active lift, they induce an isomorphism of the whole groups. In detail, the multiplication homomorphism from $E_A\times\prod_j P_j$ onto $E$ has kernel given by the tuples $(a,(z_j)_j)$ with $z_j\in P_j\cap Z(R)$ and $a\prod_j z_j=1$. Projection to the quotient forces each component of a kernel tuple into its stated kernel subgroup. All local lifts act there by the same $\alpha$. The product of the lifts therefore carries this kernel bijectively onto the target multiplication kernel and descends to an isomorphism. Conversely, an actual isomorphism induces the forced matching of active factors, a successful active extension test, and a matching of the trivial-action factors with valid local witnesses.

## 5. The full isomorphism coset without listing permutations of factors

Run the algorithm on the self-comparison of $E_1$. First fix the radical map to the identity. On the active factors all valid quotient maps have actual lifts, and their list has polynomial length. Lift each with identity on the trivial factors. On the trivial factors the fixed-center tests define an equivalence relation on the factor extensions $X_j$. Within an equivalence class choose one representative and one isomorphism from each member to that representative fixing $Z(R_1)$. These isomorphisms and their inverses produce swaps of any two factors in a class. Identity center action lets each swap extend to $E_1$ by the same multiplication-kernel argument. Include these swaps, and include one lift for each extendible internal automorphism of each trivial factor. There are polynomially many such internal maps per factor. Any permissible quotient action on the trivial factors is a composition of these swaps and internal maps. Therefore the resulting witnesses generate the projected quotient action of the kernel of the restriction-to-radical map. Add the homogeneous cochain generators from §2 to generate the kernel itself.

Finally run the tests on every listed radical automorphism. For each one admitting a lift, take one witness using the matching algorithm and the active test. These witnesses and the generators of the restriction kernel generate $\operatorname{Aut}(E_1)$. Together with one isomorphism when the groups are isomorphic, this is a compact coset description.

The algorithms for perfect quotient products involve polynomially many local tests and polynomially many tested active maps for each radical map. Every group and action used in those tests is supplied by the input tables or computed from them without increasing their sizes beyond a polynomial. This proves the second time bound and completes both explicit-list extensions.

**Verification.** Informal proof. The fixed-pair test is the standard extension comparison specialized to central differences. The additional argument separates the active factors, for which the matching is forced, from the trivial-action perfect factors, which can be matched independently. A targeted literature and portfolio check found the earlier abelian-kernel extension results and the source oracle question. Publication priority for the oracle solution has not been established.
