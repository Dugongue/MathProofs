# Isomorphism of group extensions from images in indecomposable coefficients

Let $G$ be given by a multiplication table, let $V$ be its solvable radical and assume
$$
 V\text{ is abelian},\qquad Q=G/V=\prod_{i\in D} T_i
$$
where each $T_i$ is nonabelian simple. Both the action and the extension may be nonsplit in the sense that the module can have nonsplit filtrations and the group need not be a semidirect product. We give a deterministic isomorphism and full automorphism algorithm with a parameter measuring repeated simple factors inside the support of **one indecomposable coefficient type at a time**. The algorithm allows arbitrary exponents.

The key invariant takes the extension class through every map to each indecomposable. This retains maps between inequivalent summands. It also permits the global encoding of all trivial coefficients through just one chain per prime, even when the fixed subgroup has no invariant complement.

## 1. Parameters and results

Decompose each $X=V_p$ into indecomposable modules for the conjugation action of $Q$. For each distinct isomorphism type $U$ in $X$ let
$$
 I_U=\{g_*c:g\in\operatorname{Hom}_Q(X,U)\}\le H^2(Q,U)
$$
where $c$ is the extension class projected to $X$. Define the augmented support $J_U$ as the union of

- the factors acting nontrivially on $U$,
- all remaining factors $T_i$ on which the restriction of $I_U$ to $H^2(T_i,U)$ is nonzero.

These sets are intrinsic up to quotient transport. For each isomorphism type $T$ of simple factors put $h_{U,T}=|\{i\in J_U:T_i\simeq T\}|$. Use the parameter
$$
 P(G)=\prod_p\prod_{\substack{U\text{ distinct in }V_p\\ Q\text{ acts nontrivially on }U}}\prod_T h_{U,T}!.
$$
In particular trivial coefficients have **no** support cost. All factorials for one $U$ can be bounded by $|J_U|!$.

**Theorem 1.** On the indicated class, isomorphism of two tables of order $n$, a witness if one exists, and generators of the full automorphism groups are obtainable in
$$
 (P(G)+P(G'))n^{O(1)}
$$
deterministic time. The algorithm computes the parameters from the tables. Its claim concerns isomorphism cosets, without a claim of canonical forms.

**Corollary 2.** Suppose
$$
 V=V^Q\oplus [Q,V].
$$
For each nontrivial indecomposable $U$, its augmented support then consists precisely of its active factors. Each of the following separate hypotheses suffices for polynomial time.

1. The number of active factors of any one simple group type in each $U$ is bounded.
2. For some fixed $\epsilon>0$ every nontrivial $U$ over the prime $p$ satisfies $p\ge |J_U|^\epsilon$.
3. In each such $U$, the number of distinct supports of its simple composition factors is bounded.

The fixed direct summand can have arbitrary order and structure. In the absence of the direct sum assumption Theorem 1 still gives polynomial time, for example, whenever all augmented supports of nontrivial indecomposables have bounded size.

To situate the method, [Grochow and Qiao](https://doi.org/10.1137/15M1009767) develop module and cohomology methods for group isomorphism. We use the additive chain encoding of [arbitrary centers](../ArbitraryCenterTables/README.md) and extend the support method for [completely reducible radicals](../CompletelyReducibleRadical/README.md) to indecomposables. All arguments are informal.

## 2. Simultaneous images and a unit correction

Use normalized sections and additive coefficients. The multiplication in coordinates is
$$
 (u,x)(v,y)=(u+xv+c(x,y),xy).
$$
Here and below we use $c$ also for a representative. Associativity says
$$
 c(x,y)+c(xy,z)=x c(y,z)+c(x,yz),
$$
and replacing the section adds the coboundary $b(x)+x b(y)-b(xy)$. This gives the usual cohomology description over fixed kernel and quotient. In particular an intertwining coefficient isomorphism and quotient isomorphism lift precisely when they carry the class correctly. Solving the coboundary equation yields an actual lift. The kernel over identity maps on both parts is the additive group of crossed homomorphisms $b(xy)=b(x)+x b(y)$.

Fix one primary coefficient module $X$, put $E=\operatorname{End}_Q(X)$ and let $c,c'\in H^2(Q,X)$. The functor on cohomology is additive in coefficient maps, so this group is a left $E$-module.

**Lemma 3.** The classes are equivalent by an automorphism of $X$ if and only if all their $I_U$ agree for the distinct indecomposable types in $X$.

*Proof.* Precomposition with a unit permutes the coefficient maps. Conversely choose a decomposition of $X$. For each summand projection of $c'$ find a map from $X$ to that summand giving this value on $c$. Stack the maps to obtain $a\in E$ with $ac=c'$. The reverse inclusions give $b$ with $bc'=c$. Thus for the left ideal $L=\{e:ec=0\}$ we have $Ea+L=E$.

Reduce modulo the Jacobson radical $N$ of the finite ring $E$. In each matrix component of $E/N$ a left ideal consists of the matrices with rows in some subspace $Y$, by extracting and moving rows with matrix units. The rows of the image of $a$ span the row space modulo $Y$. The map taking row combinations to this quotient is surjective, with kernel of dimension $\dim Y$. Add to the row map a map with values in $Y$ so that on this kernel the adjusted map is an isomorphism onto $Y$. This makes the entire adjusted map invertible. The adjustments lift jointly to an element of $L$. A unit modulo a nilpotent radical lifts to a unit, so the adjusted $a$ is the required automorphism. $\square$

There is a useful independence in comparing two different modules. If a specific isomorphism $U\to U'$ carries the given image subgroup onto the target image subgroup, every module isomorphism over that same quotient identification does so. Indeed the target image subgroup is invariant under its coefficient automorphisms by postcomposition. After matching types with multiplicities we may thus stack arbitrary such isomorphisms and apply Lemma 3 once globally.


## 3. Effective algebra and the coefficient stabilizer

All additive calculations here have deterministic polynomial cost in $n$. An additive presentation of a primary group comes from generators indexed by its elements and the table relations. Use cyclic presentations over $\mathbb Z/p^a$ at a sufficient exponent and solve systems by repeatedly pivoting on entries of smallest valuation, normalizing the unit factor, then clearing the row and column by divisibility. Include relation generators as extra unknown columns when solving modulo a subgroup. This gives memberships, kernels, images and lifts also for cochains with polynomially many coordinates. Ring tables in additive coordinates are obtained by compositions of generators after solving the intertwining equations. The number of additive generators and their relation sizes stay polynomial, including for systems using the whole quotient table.

Here are details of the ring operations needed.

- The ideal $pE$ is nilpotent. Find the radical and explicit matrix factors of $E/pE$ by [filtered arrows, Lemma 2](../FilteredArrowSpecies/README.md), which takes deterministic polynomial time in $p$ and the table length. The preimage of the radical is $N$, by nilpotence and the semisimple quotient. The nilpotence index of $N$ is polynomial, since successive nonzero powers strictly decrease and the additive length of $E$ is polynomial.
- Lift a complete set of diagonal matrix units as orthogonal idempotents. An approximate idempotent $x$ can be replaced by $3x^2-2x^3$ since the new idempotence error is divisible by $(x^2-x)^2$. Continue inside the complementary corner, which still maps onto the corresponding complementary corner downstairs. Each lift $e$ is primitive because its corner has field quotient with nilpotent kernel. Thus the $eX$ are indecomposable and give a direct decomposition. Multiplicities and types are intrinsic by the Krull–Schmidt theorem for finite-length modules.
- To compare indecomposables $U,U'$ over the same group use the ring of $U\oplus U'$. Their projectors $e,f$ have primitive images modulo the radical by the same lifting argument. The summands are isomorphic precisely when the projectors lie over the same matrix component. Indeed an isomorphism and its inverse give mutual corner inverses. Conversely lift mutual corner inverses in the matrix quotient into $fEe$ and $eEf$ for this ring. Their products are units in the respective corners, giving an isomorphism. This test supplies a map and uses no canonical module basis.
- For the $L$ of Lemma 3 we want all units in $1+L$. Modulo $N$, in each component they are exactly the invertible matrices fixing the annihilator of the row subspace $Y$ pointwise in the column space. Generate them in an adapted basis by general linear generators on a complement and additive shears into the fixed subspace. Finite field elements can even be enumerated here. Each matrix component occurs on a simple subquotient of $X$ as left $E$-module, since the ideal annihilating all factors of a composition series acts by lowering that series and is nilpotent. Faithfulness on $X$ puts this ideal in $N$. Thus each field has size at most $|X|$. Lift the differences from the identity additively through $L$. All resulting lifts of the generators are units.
- The remaining kernel is $1+I$ with $I=L\cap N$ closed under multiplication. Compute successive additive powers by multiplying generators and reducing. The elements obtained by adding one to lifts of additive generators of $I^j/I^{j+1}$ generate the kernel, by cancelling through the powers. This also completes the constructive form of Lemma 3.

These operations require only the fixed quotient action for each comparison. In particular we never enumerate all coefficient automorphisms.

## 4. The local information for active types

Write $H$ for the product on $J_U$ and $K$ for the complementary product. The latter acts trivially on $U$. The following observation permits restriction even when fixed vectors are present.

**Lemma 4.** For a product $H\times K$ with $K$ a product of nonabelian simple factors acting trivially on $U$, a class restricting to zero on each individual factor of $K$ is inflated from its restriction to $H$. If $U^H=0$ the same conclusion holds for every class.

*Proof.* In the corresponding extension let $M$ be the preimage of $H$. Conjugation by a lift of $k\in K$ acts on $M$ fixing $U$ and inducing identity on $H$. Such automorphisms form an abelian group of crossed homomorphisms, as in Section 2. Modulo conjugation by $U$ we obtain a homomorphism from $K$ to an abelian group. It vanishes by perfection. Thus every $k$ has a lift centralizing $M$, and the group of these commuting lifts over $K$ is a central extension of $K$ by $U^H$.

If $U^H=0$ this already gives a commuting section. Otherwise, under the restriction hypothesis, on each simple factor choose a homomorphic section in the original extension. Its conjugation on $M$ is an actual homomorphism to the abelian automorphism group just described, hence trivial. Images of different sections commute because their commutators lie in $U$, central in the preimage of $K$, and give homomorphisms in either variable by the central commutator identity. This supplies a commuting section on the whole product. Using its product with a section on $H$ proves the assertion. $\square$

Consequently $I_U$ is completely recovered by inflating $\operatorname{res}_H I_U$. The latter is formed by first applying **all** maps out of the full $X$, then restricting. Restricting the domain of the coefficient maps to copies of $U$ could discard transfers.

For Corollary 2, $[Q,V]$ has no fixed vectors by the assumed direct sum. By Krull–Schmidt each active indecomposable is isomorphic to a summand of this part. Lemma 4 with $H$ the active product shows that all other restriction columns vanish.

To bound active supports, put $d=\log_p|U|$. The simple composition factors of $U$ are killed by $p$ and the sum of their dimensions is $d$. Every active group factor acts nontrivially on at least one of these simple factors. Otherwise its image is in the group of units equal to one modulo endomorphisms strictly lowering the composition series. More precisely, in the ring preserving the series the strict lowering ideal is nilpotent of additive $p$-power order, so these units form a $p$-group. The image of a perfect group there is trivial.

A simple constituent of dimension $e$ has support size at most $\log_2 e$, by [the simple support bound, Lemma 2](../CompletelyReducibleRadical/README.md). In brief, after scalar extension to an algebraic closure any simple constituent remains faithful on the original simple image algebra, and a simple module of a product over the closure is a tensor product of simples. Each active factor contributes dimension at least two. Thus the total active support size $h$ is at most $d$. Under hypothesis 1 of Corollary 2, $\prod_T h_{U,T}!\le C^h$ for a constant $C$. Under hypothesis 2, $h!\le h^h\le p^{d/\epsilon}$. Under hypothesis 3, $h\le C\log_2 d$, giving $\log(h!)=O_C(d)$. Since the product of the orders of one copy of each distinct indecomposable is at most $|V|$, all these bounds give the claimed polynomial cost.


## 5. The global information for trivial types

The trivial indecomposables are cyclic. Put $R=\mathbb Z/p^a$ with $p^a$ the exponent of $X$. Set
$$
 B=\operatorname{Hom}(X/[Q,X],R),\qquad S=H^2(Q,R),
 \qquad f:B\to S,\quad f(\lambda)=\lambda_*c .
$$
Use the chain $F_t=f(B[p^t])$ for $0\le t\le a$. For any $t\ge1$ up to $a$, the inclusion of $\mathbb Z/p^t$ as $p^{a-t}R$ takes the image subgroup for this trivial module onto $F_t$, since all equivariant maps to trivial coefficients factor through the coinvariants. The inclusion induces an injection on cohomology. Indeed a correcting cochain witnessing vanishing in $R$ maps modulo $p^{a-t}R$ to a homomorphism from perfect $Q$, which must vanish.

It follows that the whole chain is invariant, even at lengths absent as summands. Conversely chain matching gives every trivial-type equality needed by Lemma 3. The chain need not describe an independent direct factor of the extension.

We spell out the size and transport guarantees used from [arbitrary centers, Sections 2–5](../ArbitraryCenterTables/README.md). Decompose $S$ by restriction over the simple factors, with cyclic coordinates based separately on each simple group model. For a homomorphism from **any** finite abelian $p$-group $B$ of exponent dividing $p^a$, its chain $F_t$ has at most
$$
 \exp(2\log_p |B|+\log_p|S|)
$$
valid pivot histories, enumerable within a single exponential in these lengths times polynomial work. At step $t$, mark a basis of coordinate functionals on $F_t/F_{t-1}$ in the order-$p$ subgroup of $S/F_{t-1}$, giving priority to shorter current cyclic lengths. The canonical rows for those pivot coordinates and the pivot times recover the chain. Shortening the chosen cyclic coordinates by one gives the next quotient coordinates equivariantly. Thus a history is transported exactly by preserving the recorded rows and pivot subsets at all times. No choice of generators of $B$ is marked.

The cited length bound on simple group cohomology gives
$$
 \sum_p\log_p|S_p|\le C_0\log_2 |Q|,
 \qquad \sum_p\log_p|B_p|\le\log_2 |V|,
$$
where the subscripts indicate the constructions for different primes. Here one uses the uniform bound on $\dim H^2(T_i,\mathbb F_p)$ of [Guralnick, Kantor, Kassabov and Lubotzky](https://arxiv.org/abs/math/0602508) and annihilation by $|T_i|$ on each summand. Consequently all the histories together cost only polynomial time.

## 6. One small graph and all lifts

The solvable radical is found by testing solvability of normal closures of elements. In the quotient, minimal nontrivial normal closures are the individual simple factors. Indeed a normal subgroup projecting nontrivially to such a factor contains it by taking commutators there. These table tests, including checking the direct product and the abelian kernel, are polynomial. Use generating pairs to put each simple factor on a common model, taking the least table under first-word order from such pairs. See the [two-generation result of Kantor, Lubotzky and Shalev](https://www.sciencedirect.com/science/article/pii/S002186931100545X). Mark an identification of every factor with its model. Trying generating pairs gives all identifications since one fixed model pair can be pulled back under any identification. There are at most $|Q|^2$ simultaneous choices.

Additionally mark one history per prime as above, and order each augmented support of an active type by simple model with an arbitrary ordering within each model. This costs the stated $P(G)$. The choices attach to indecomposable **types**, without choosing particular summands. They transport under every group isomorphism.

For a marked comparison first check the primary exponents and multiplicities of all trivial types. Build the following colored graphs using common color classes.

- Record a vertex for each quotient factor colored by model.
- For each cyclic coordinate in Section 5 record its factor incidence, prime, local index, initial length and pivot times. Include edges for all nonzero row coefficients with time, value and direction as in [the chain graph construction](../ArbitraryCenterTables/README.md).
- For each active indecomposable type make a vertex with prime, multiplicity, list of ordered factor models in its augmented support and a label for the pair $(U,\operatorname{res}_H I_U)$ over that ordered product. Join it to each support factor with the position as edge label.

The last labels are **comparison colors**. Across the two graphs compare pairs by the fixed-group module isomorphism test of Section 3, transporting the restricted image subgroup by the resulting witness and testing equality. Any witness suffices by Section 2. This is an equivalence relation by composition and inversion, so it yields common colors by pairwise tests. All color comparisons, even on long cohomology data, take polynomial time.

There are at most $\log_2 |V|$ distinct indecomposables, and at most $\log_2|Q|$ support positions each. The length bounds of Section 5 keep the whole graph of size polynomial in $\log n$ after coding edge labels by colored subdivisions. Long labels are replaced by their joint color indices. [Babai's graph canonization theorem](https://par.nsf.gov/servlets/purl/10179675) therefore supplies polynomial time comparison in $n$, including witnesses and automorphism generators by individualizing vertices and constructing successive stabilizer transversals.

Every marked isomorphism gives a graph isomorphism. Conversely the graph map gives a single quotient identification. The ordered local comparisons extend to this identification since unsupported factors act trivially. By Lemma 4 they match the whole active image subgroups. The histories match all the trivial ones by Section 5. Stack coefficient isomorphisms matching the indicated summands. After this preliminary identification Lemma 3 gives the necessary unit correction on each primary part, and the cochain equations give the table isomorphism. This preserves the marks since the corrections fix the quotient and respect the intrinsic types.

Lift generators of the projected graph automorphism group by this procedure. The kernel over the identity quotient consists of the coefficient stabilizers of Section 3 lifted by the cochain equations, together with all crossed homomorphisms. All these maps preserve the marks. Thus a winning comparison gives a full marked coset.

Fix any marks on the source. Try all marks on the target. Every unmarked isomorphism sends the chosen marks to one of these trials. Hence the union of the marked cosets is exact. Translating the witnesses by the inverse of one winner and adjoining their source stabilizer generators gives the full source automorphism group. Self-comparisons give both groups even for nonisomorphic inputs. This proves Theorem 1 and completes Corollary 2. $\square$
