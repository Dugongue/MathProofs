# Recovering determinant signs by aligning Sylow subgroups

Work over $k=\mathbb F_3$ with a dense system of named tensor spaces and tensors of bounded arity, allowing dual slots. A comparison is a tuple of invertible maps on the named spaces respecting all data. Denote the source and target self-comparison groups by $H_x,H_y$ and the set of comparisons by $X$. Use the ordinary, unrestricted groups throughout. Write $\delta$ for the joint determinant on any selection of named spaces or products of their signs, in the specified bases.

We give a sufficient condition for recovering **the whole set $\delta(X)$ and representatives** by deterministic polynomial-time Turing reduction to ordinary tensor isomorphism (TI). It applies even when there are exponentially many Sylow subgroups and the auxiliary permutation groups have exponential order. In the self case this decides orientation reversal. In the cross case it includes fixed-sign comparison and all simultaneous special-linear conditions. A specified nonsingular form can be retained among the data. Sections 1–5 start with the defining prime. Sections 6–7 extend the method to every prime, including two.

## 1. The signs survive arbitrary Sylow choices

Choose any Sylow $3$-subgroups $P\le H_x$ and $Q\le H_y$. Then
$$
 \delta(X)=\delta\{g\in X:gPg^{-1}=Q\}.
$$
Indeed for $g\in X$ both $gPg^{-1}$ and $Q$ are Sylow in $H_y\cap\ker\delta$, since its index is a power of two. Conjugate the first to the second by an element of this kernel and left multiply $g$ by that element. The same argument works for any homomorphism to a group of order prime to three.

Consequently any restriction lying between exact Sylow alignment and unrestricted comparison gives all signs. In particular
$$
 \delta(N_{H_x}(P))=\delta(H_x).
$$
The normalizer may be much smaller than the full group. There is no need to identify a privileged Sylow subgroup or produce a uniform distribution on them.

## 2. An effective criterion

Fix a polynomial-time rule assigning to a matrix-generated $3$-subgroup $D\le H_z$ a polynomial-size set $L_z(D)$ of block operators on the named spaces. Operators are tuples, one endomorphism per space. The rule may report failure. Require equivariance under comparisons carrying $D$ by conjugation, including agreement on failure. In particular $N_{H_z}(D)$ acts setwise on $L_z(D)$. Its elements may permute the operators arbitrarily. Write
$$
 E(L)=\prod_v \{a\in\operatorname{End}(V_v):a\ell_v=\ell_v a\quad(\ell\in L)\}.
$$
At each step require that every simple factor of $E(L)/\operatorname{rad}E(L)$ have $k$-dimension at most a fixed constant. The number of factors, vertex dimensions and radical dimensions are unrestricted.

**Theorem.** Start on each side from any given or deterministically obtained $3$-subgroup, for instance the intersection of $H_z$ with the standard upper unitriangular group. Form $L=L_z(D)$ and check the bound. With ordinary TI decisions obtain generators of
$$
 K=\{h\in H_z:h L h^{-1}=L\}
$$
and of a Sylow $3$-subgroup $S$ of $K$. If $|S|>|D|$, replace $D$ by $S$ and repeat. Otherwise retain $D$ and its labels. If both runs finish without a failed test, the joint determinant comparison problem reduces to ordinary TI. The output can be one comparison and a basis of the self sign image with matrix lifts, or an emptiness answer. On failure the procedure is inconclusive.

**Proof of the stopping argument.** We have $D\le N_{H_z}(D)\le K$. If $D$ is properly contained in a $3$-group $R\le H_z$, then $N_R(D)>D$. Indeed $D$ acting by left multiplication on $R/D$ fixes the identity coset and hence at least three cosets by reduction modulo three. Every fixed coset comes from $N_R(D)$. Thus equality of orders certifies that $D$ is Sylow in $H_z$. Strict growth occurs only polynomially many times, by the logarithm of the ambient group order. The new subgroup need not contain the old one. If only generators of the initial subgroup are supplied and its order is unknown, always replace it by the first computed Sylow subgroup, whose order is supplied by the construction below. This costs at most one extra step. In the equal-order case the two subgroups are conjugate in the setwise stabilizer, so by equivariance the label test still succeeds, with conjugate stabilizer and unchanged order. On the next step equality is detected. This convention applies also in Section 6.

The standard initial intersection is available by [bounded-width comparison, Lemma 3](../UnambiguousTensorComparison/structure.md) using the kernel on complete flag grades.

At termination, matching the two sets of labels is a restriction of exactly the kind in Section 1. Its self group is the last $K_x$ and its comparisons, if nonempty, are one right coset $gK_x$. Use Section 3 to obtain $g$ or certify emptiness. Evaluate $\delta$ on $g$ and generators of $K_x$, retaining the products for a basis by elimination over $\mathbb F_2$. This also constructs one comparison for any feasible prescribed vector. All determinants are taken on the original named spaces. There is no correction involving the sign of a label permutation. The remaining algorithmic assertions are proved below.

## 3. Recovering a setwise stabilizer and a comparison

Represent a set $L$ by the algebra $k^L$ with coordinatewise multiplication and, for each named space, the bilinear action table
$$
 (a,w)\longmapsto\sum_{\ell\in L} a_\ell \ell_v(w)
$$
where $\ell_v$ here denotes the block on $V_v$ and $w\in V_v$. No module identity is imposed. Algebra isomorphisms match the primitive coordinate idempotents, and these additional tables require exactly the prescribed conjugation of the operators. Pinning particular idempotents expresses a partial matching. The empty label set requires no auxiliary space.

These are ordinary TI queries. For clarity, a scalar line with its multiplication fixes scalars. A vector is a bilinear map from two such lines, and a linear map can use one scalar argument. Use evaluation to identify dual spaces. A fresh tensor product space with its universal bilinear table forces the product of the maps on its factors. This encodes every bounded-arity tensor as a vector with polynomial overhead. Apply the [typed bilinear-table construction, Sections 2–6](../DisconnectedStabilizersAndTensorComparison/matrix.md), adding the required dual pairs and scalar data. Only equivalence of existence is used here.

Given a positive partial matching, complete it one image at a time by these queries. In the self case, order the labels. For each prefix fixed pointwise and each possible next image, ask for feasibility and complete every positive choice. The resulting permutations generate the entire image by successive point stabilizers. This takes polynomially many queries. In the cross case a single successful complete matching suffices.

For each full permutation obtained, lift it to a matrix tuple by [the bounded-field centralizer procedure, Section 2](../DisconnectedStabilizersAndTensorComparison/circuits.md). In brief, solve the linear intertwining constraints for the ordered lists, choose an invertible reference intertwiner as there, and refine the radical grades of the source commutant to invariant flags of bounded width. Use the reference images as target flags. Every allowed intertwiner respects this pair of flags. Bounded-width comparison on the original tensors with the ordered operator lists adjoined retains a representative by keeping each successive coset representative. In the identity case it gives generators of the pointwise kernel $B=C_{H_z}(L)$ and its order. These generators together with the chosen lifts generate $K$. Neither arbitrary TI witnesses nor a list of every permutation in the image is needed.

All algebra decompositions here and below are in fixed characteristic. We use the deterministic version in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), including maps to the simple components and linear lifts.

## 4. Lifting Sylow subgroups through the operator stabilizer

The following step permits $D$ itself to move the labels. Put $E=E(L)$, $J=\operatorname{rad}E$ and $\bar E=E/J$. Every element of $K$ normalizes $E$ and $J$ by conjugation. Use the action
$$
 \rho:K\longrightarrow \operatorname{Sym}\left(L\ \sqcup\ \bigsqcup_i \bar E_i\right)
$$
on the labels and on the disjoint union of the sets of elements of the simple factors of $\bar E$. Tag the zeros by their factors. This permutation degree is polynomial by the dimension bound. The factors are permuted as simple two-sided ideals. Set $C=\ker\rho$ and $U=B\cap(1+J)$. Then
$$
 U\ \triangleleft\ C\ \triangleleft\ K,\qquad
 U\ \triangleleft\ K,\qquad
 C/U\hookrightarrow Z(\bar E)^\times.
$$
Indeed the kernel lies in $B\le E^\times$ and acts on $\bar E$ by inner automorphisms. The elements acting trivially have central residues. The group $U$ is a $3$-group by the filtration by powers of $J$. The group $A=C/U$ is abelian of order prime to three and embeds explicitly in a product of cyclic groups of bounded orders.

These kernels are accessible. Starting from the bounded-width generators of $B$, impose central residue in each factor successively to obtain $C$, and identity residue to obtain $U$. At each step the relevant image has bounded order. Use coset representatives and Schreier generators, compressing in the original bounded-width flag chain as in [Lemma 3](../UnambiguousTensorComparison/structure.md). For $A$ the residues of generators of $C$ suffice, and cyclic coordinates on each field unit group have constant cost.

Compute a Sylow $3$-subgroup $R$ of the permutation image $\rho(K)$ by [Kantor's polynomial-time Sylow theorem](https://www.sciencedirect.com/science/article/pii/0022000085900522). Lift a generating list $r_i$ for $R$ to $t_i\in K$ by permutation stabilizer chains, recording words as straight-line programs in the image generators and evaluating on the corresponding matrix generators. In $\rho^{-1}(R)/U$ we now need a section of the projection onto $R$ with kernel $A$. A section exists because a Sylow $3$-subgroup of this quotient maps isomorphically onto $R$.

Here are details of finding the section without iterating over $R$.

* Use a polynomial-size presentation of $R$ from a point stabilizer chain. One can use all nonidentity transversal representatives as generators, at each level for left cosets of the next point stabilizer. For each level, each generator from that or a deeper level, or its inverse, times each transversal representative at that level, record the relation rewriting their product as a transversal representative followed by a word from deeper levels. Sifting gives these words. By induction from the last level these relations reduce every word to one representative per level, so they present exactly $R$. Transversal representatives can serve as the $r_i$ above. For constructive sifting in a permutation group, build the successive orbit transversals using the available generators at each level. Sift Schreier generators through deeper levels, adding a remainder at a missing orbit point and rebuilding until all sift to identity. There are at most quadratically many orbit enlargements in the degree, and a finished chain is correct by Schreier's lemma. Products and inverses in this construction retain polynomial-size shared straight-line programs.
* Replace $t_i U$ by $a_i t_i U$ for unknown $a_i\in A$. Write each $a_i$ as a product of residues of the generators of $C$ with unknown integer exponents. Evaluating a relator gives a constant in $A$ from the uncorrected lifts, multiplied by products of conjugates of the unknown factors or their inverses. The conjugating prefixes may use the uncorrected lifts, since $A$ is abelian. Thus all relations become linear congruences in the exponents in the ambient cyclic coordinates. Conjugation coefficients are computed directly by conjugating the known matrix generators of $C$ and taking residues.
* These congruences have a solution by the section just proved to exist. Solve separately at the prime powers dividing the common bounded exponent, scaling rows of lower modulus to the maximum prime power. Over each such ring use a nonzero entry of least valuation as pivot, remove its unit part, and clear its row and column by divisibility. Solve the diagonal equations and combine by the Chinese remainder theorem. Lift the corrections by the same products in $C$.

The corrected matrices together with $U$ generate a group of order $|R||U|$, since modulo $U$ they realize a section. This is the full $3$-part of $|K|$. The lists have polynomial length regardless of the order of $K$. In particular each new subgroup order is available directly. No order of $H_z$ is required.

This proves the theorem. It extends the [successive flag procedure](../UnambiguousTensorComparison/structure.md) to setwise operator symmetries. The distinction is that only the pointwise kernel lies in a bounded-width flag group. The large quotient is handled by ordinary TI decisions and a permutation group algorithm.

## 5. A concrete rule and two families

One source of labels is the represented group algebra $M=k[D]$ on the direct sum $V$ of the named spaces. Decompose $V$ into indecomposable $M$-modules. For every isomorphism type $i$ that occurs, let $T_i\subset M$ be the subspace of operators acting by zero on all types other than $i$. Take the union of these subspaces as a set of operators, reporting failure if any subspace exceeds the fixed polynomial size allowance. The rule is equivariant. Acting by zero depends only on module isomorphism type, and the types are intrinsic.

For explicit details, close the generators under linear span and products with identity. Compute the quotient of $\operatorname{End}_M(V)$ by its radical in matrix coordinates. A complete set of diagonal primitive idempotents lifts to orthogonal primitive idempotents by working successively in complementary corners. An individual lift of an idempotent becomes idempotent on taking a sufficiently large power of three, since the error $a^2-a$ is nilpotent. A corner has radical the corresponding corner of the radical, by nilpotence and the semisimple quotient. Primitivity lifts since the radical has no nonzero idempotents. The images are indecomposable, and two such images are isomorphic exactly for primitive idempotents in the same simple quotient factor. Indeed matrix units between their residues lift in the two off-diagonal corners with both compositions invertible in the respective diagonal corners. Conversely an isomorphism and its inverse survive in the quotient. The same argument applies to any indecomposable summand since a nonprimitive residue would lift a splitting in its corner. This proves independence of the choice of summands. Compute $T_i$ by linear equations on $M$. The decomposition here is only used for finding the operator set, and individual summands need never be preserved by comparisons.

Consider the single named algebra
$$
 V=(\mathbb F_{27})^{4r}
$$
over $k$ with its multiplication tensor and the $r$ specified vectors given by sums of unit idempotents in successive groups of four coordinates. In one version also specify, for each quartet, the alternating four-tensor on its four unit idempotents. Use the signed sum of the distinct ordered tensor words, with no factorial normalization. The self group is
$$
 H=C_3^{4r}\rtimes W,\qquad
 W=S_4^r\quad\text{or}\quad W=A_4^r
$$
respectively. Primitive idempotents characterize the field factors, Frobenius generates each field automorphism group, and the alternating tensors impose even parity in each quartet. A block transposition on the underlying vector space has determinant $(-1)^3=-1$, whereas the Frobenius maps have determinant one. Hence the first family admits reversal and the second excludes it.

Use a basis in which each field Frobenius is upper unitriangular and keep the factors consecutive. Such a basis exists since the operator has order three in characteristic three. The initial intersection is exactly the base $D_0=C_3^{4r}$, since a block permutation preserving all initial block sums is trivial. For any intermediate $3$-group $D$ containing $D_0$, its permutation image has orbits of sizes one or three. The field factors in each orbit together form an indecomposable module of dimension at most nine. Its fixed space has dimension one, first taking base fixed points and then orbit invariants. Any nonzero module of a finite $3$-group over $k$ has nonzero fixed points by orbit counting on its vectors, so a decomposition is impossible. These orbit modules are pairwise nonisomorphic by their different kernels on $D_0$.

Consequently every $T_i$ has dimension at most $81$, since it acts faithfully on just one such module. For every individual field factor the operator given by its Frobenius minus identity, extended by zero elsewhere, is among the labels. Therefore $E(L)$ is contained in the commutant of the base. On each field factor Frobenius has a single Jordan block of length three because its fixed field has dimension one. The base modules are pairwise nonisomorphic indecomposables with endomorphism residue field $k$. By the idempotent argument above the commutant modulo radical is a product of copies of $k$. Every unital subalgebra also has this bound, by intersecting with the nilpotent radical and observing that a subalgebra of a product of copies of $k$ is reduced and split. Thus the criterion holds with simple factor dimension one throughout.

At the initial step $K=H$ by normality of the base. Its action on the indicated Frobenius differences already realizes $W$. Any replacement Sylow subgroup contains $D_0$ by normality, so the next step succeeds and terminates. There are $4^r$ Sylow subgroups in both versions. By contrast, any flag canonically determined just by the subgroup $D_0$ on $V$ and equivariant for its full linear normalizer must be preserved by all permutations of the $4r$ factors. This forces large grades. Indeed on the span of the unit idempotents the permutation module for the full symmetric group has every invariant subspace either contained in the constant line or containing the sum-zero hyperplane, by taking differences with transpositions. Intersecting the flag with this span therefore gives a jump of at least $4r-2$. This illustrates why replacing a single invariant flag by a set of operators can help.

## 6. The same criterion works at every prime

The characteristic of the tensor field is still three. Fix any prime $\ell\ne 3$, including $\ell=2$. In the theorem use $\ell$-groups instead of $3$-groups, with an appropriate starting subgroup. **All conclusions remain valid.** In particular one may start at $\ell=2$ with the intersection of the self group with the diagonal signs. This intersection is available by linear equations over $\mathbb F_2$, one equation for each nonzero tensor entry, since the inverse of a sign equals itself. Unlike a characteristic-three seed, this subgroup can be large even when the stabilizer has order prime to three.

First, Section 1 holds at every prime for any finite abelian image. Put $H=H_y$ and $N=H\cap\ker\delta$. Each Sylow $\ell$-subgroup of $H$ maps onto the unique Sylow $\ell$-subgroup of $\delta(H)$, by the index formula. Thus $gPg^{-1}$ and $Q$ are both Sylow in $NQ$, the preimage of this common image. A conjugator in $NQ$ can be written $qh$ with $q\in Q$ and $h\in N$. The element $h$ alone works because $q$ normalizes $Q$. In particular at $\ell=2$ the Sylow subgroup itself already realizes the whole self sign image, so self reversal can be tested directly on its generators.

The stopping argument uses reduction modulo $\ell$ instead of three. The label and centralizer procedures are unchanged. It remains to produce a Sylow $\ell$-subgroup of $K$. Retain $U,C,A,\rho$ from Section 4. Write $A=A_\ell\times A_{\ell'}$ for the primary and complementary parts, available by powering the given generators. Compute a Sylow $\ell$-subgroup $R$ of $\rho(K)$ and consider its preimage modulo $U$. First quotient further by $A_\ell$. This leaves kernel $A_{\ell'}$ of order prime to $\ell$, so the relation procedure of Section 4 produces a section of $R$ in this quotient, using the complementary projections of the cyclic coordinates. The preimage of that section modulo $U$ is an $\ell$-group $R_0$ of order $|A_\ell||R|$.

Use the following presentation for $R_0$. Choose cyclic direct factors for $A_\ell$ with explicit generators, obtained by elementary divisor operations on its bounded-exponent coordinates. More explicitly the ambient $\ell$-power cyclic factors embed as subgroups in copies of a common cyclic group of maximum order. Diagonalize the matrix of generating columns by least-valuation pivots as above. Column operations give new generators, and invertible row operations certify their independence after zero columns are discarded. Keep their power and commutativity relations. Adjoin the corrected lifts of the generators of $R$, their conjugations on these cyclic generators and the relations for $R$ with right sides equal to the actual products in $A_\ell$. These products are evaluated by taking residues. This presents $R_0$ because the specified abelian subgroup is normal of order at most $|A_\ell|$, the quotient has order at most $|R|$, and the displayed generators map onto $R_0$.

Lift this fixed presentation to matrices through
$$
 U=U_1\ge U_2\ge\cdots\ge 1,\qquad U_i=U\cap(1+J^i).
$$
Every layer is normal in $K$, with $U_i/U_{i+1}$ a vector subspace of $J^i/J^{i+1}$ under $1+a\mapsto a$. Compute basis lifts and kernel generators by imposing one coordinate at a time on the current group, each of index at most three, and compressing in the same flag chain. Given a copy of $R_0$ in $K/U_i$, the preimage in $K/U_{i+1}$ has elementary abelian $3$-kernel. A Sylow $\ell$-subgroup of this preimage maps isomorphically to the given copy. Thus the same matrix generators can be corrected by elements of $U_i$ to satisfy their relations modulo $U_{i+1}$. The equations for the corrections are linear over $k$, using conjugation by prefixes on the layer, exactly as in Section 4. The number of layers is bounded by the dimension of $E$, and the presentation does not grow between layers. The resulting matrix group has order $|A_\ell||R|$, the full $\ell$-part of $|K|$. This proves the extension.

### A family detected by the prime two

Take $V=k^{5r}$ in $r$ named quintets of basis vectors. For each quintet include two tensors
$$
 \sum_{i=1}^5 e_i^{\otimes 4},
 \qquad
 \sum_{w\in W}e_{w(1)}\otimes e_{w(2)}\otimes e_{w(3)}
                    \otimes e_{w(4)}\otimes e_{w(5)}.
$$
Choose $W$ to be the dihedral group of order ten on a pentagon or the affine group of the line over $\mathbb F_5$ on its five points. These are permutation actions on indices only. Tensor coefficients remain ternary.

Flattening the first tensor into two pairs shows that the span of the five $e_i\otimes e_i$ is preserved separately for each quintet. A nonzero square $v\otimes v$ in this span is supported on one coordinate, so the maps are signed permutations on each quintet. The second tensor enforces precisely membership of the permutation in $W$ by left translation of its support, and enforces product one on the five signs. Conversely these conditions suffice. Thus
$$
 H=D_0\rtimes W^r,\qquad D_0\cong (C_2)^{4r}.
$$
Its order is prime to three, and the two versions have opposite answers for reversal. A pentagon reflection swaps two pairs and a rotation is even. Multiplication by a generator of $\mathbb F_5^\times$ fixes zero and cycles the other four points.

The initial diagonal intersection is $D_0$. For every intermediate $2$-group containing $D_0$, the orbit submodules on coordinates are irreducible and pairwise nonisomorphic. Indeed all $D_0$-characters on the coordinates are distinct, and the character projections recover the individual lines. Each orbit has size at most four. The rule of Section 5 therefore has $\dim T_i\le 16$ and includes the individual coordinate projections in the represented group algebra. The commutant is diagonal. The initial setwise group is all of $H$ and every replacing Sylow subgroup contains $D_0$. Both versions have $5^r$ Sylow $2$-subgroups, since in either group on five points the Sylow $2$-subgroups are the five point stabilizers. This example has neither a useful characteristic-three seed nor a unique Sylow subgroup at the successful prime.

## 7. Arbitrary graph symmetries and unbounded irreducible degrees

Here is a second rule at the prime two. It allows very large simple factors of the **represented subgroup algebra**. The bound is on the commutant of recovered labels.

On one named space take the isotypic spaces of $D$ using the central primitive idempotents of $k[D]$. This algebra is semisimple by averaging, since $|D|$ is prime to three. For each ordered triple of distinct isotypic spaces $I,J,M$ for which
$$
 \dim_k\operatorname{Hom}_D(I\otimes J,M)=1
$$
choose a nonzero bilinear map $b$ on this line. Form the algebra
$$
 F_b=\{a\in\operatorname{End}(I):\exists c\in\operatorname{End}(J)
          \quad b(au,v)=b(u,cv)\text{ for all }u,v\}.
$$
It is obtained by linear equations and projection. It is closed under multiplication by using the reverse product on the second argument. When this algebra is a product of copies of $k$, include its primitive idempotents extended by zero on the remaining isotypic spaces. Take the union over all triples. This gives a polynomial-size equivariant rule. Scaling $b$ changes nothing and the isotypic spaces are permuted under subgroup transport.

Let $\Gamma$ be any graph on $m$ vertices. Take a single space with basis $u_i,v_i,w_i$ for its vertices and include the projections onto the three respective spans. Use the tensors
$$
 \sum_i (u_i^{\otimes4}+v_i^{\otimes4}+w_i^{\otimes4}),\qquad
 \sum_i u_i\otimes v_i\otimes w_i,\qquad
 \sum_{(i,j)}u_i^{\otimes2}\otimes u_j^{\otimes2},
$$
where the last sum runs over ordered adjacent pairs. As in Section 6, the first tensor enforces a signed permutation on each span. The second equates the permutations and makes the product of the three signs one independently at each vertex. The last imposes graph comparison. Therefore
$$
 H=D_0\rtimes\operatorname{Aut}(\Gamma),\qquad D_0=(C_2^2)^m.
$$
The determinant of every comparison is precisely the parity of the graph comparison, since its permutation acts in three copies and the product of the scalar entries is one.

Take the initial diagonal intersection $D_0$. For any intermediate $2$-group $D$ containing it, each orbit of its permutation image gives three irreducible summands, one in each span. This follows from the distinct characters of $D_0$ on all $3m$ lines. The summands are pairwise nonisomorphic. On an orbit, call the three summands $I,J,M$ in the indicated order. Equivariance for $D_0$ forces a bilinear map $I\times J\to M$ to vanish on unequal indices and send $(u_i,v_i)$ to a multiple of $w_i$. The orbit permutations force these coefficients to agree. Thus the line in the rule exists, and the same holds with the three roles permuted. For this map $F_b$ consists precisely of diagonal operators. Testing on unequal indices kills every off-diagonal entry, and every diagonal works by taking the same diagonal on the other argument.

It follows that the label set contains every individual coordinate projection, even for unbounded orbit lengths. Again the initial setwise group is the entire $H$, every Sylow $2$-subgroup contains $D_0$, and the rule succeeds throughout. For example, with the empty graph on a power of two vertices a Sylow subgroup can act transitively on the indices because a full cycle generates a $2$-group. In this case the simple factors on the three summands each have dimension $m^2$, as is also clear from the coordinate projections and transitive permutations in $k[D]$.

The graph presentation explains the determinant in this example directly. The additional point is that the second rule recovers the necessary labels from the subgroup representation alone. It requires no preassigned graph labels once the starting subgroup is given. The graph application is illustrative and gives no new complexity bound for graph isomorphism.

## 8. Scope

The criterion is local to the subgroups encountered. It includes inputs with no order information and no uniqueness assumption on Sylow choices. It does not imply that every tensor has a useful accessible seed. For example when the self group is trivial the only possible seed at every prime is trivial. On one large named space the rule of Section 5 then supplies only scalar operators and the rule of Section 7 supplies none. This leaves the full matrix algebra as commutant and can still require deciding a sign on a rigid transporter. The argument gives no unrestricted reduction there.

## 9. Projected unipotent subgroups and all three sign problems

Here is a separate criterion combining Sylow alignment, flag quotients and the designated orientation tests. It uses only the projection onto the measured spaces. In particular it can ignore the entire kernel on all other vertices, regardless of its order and composition factors. No full-order certificate is assumed.

Keep a list of measured vertices $V_i$ on a based diagram over $k=\mathbb F_3$. Retain all other vertices and constraints in every ordinary TI query. Denote the image of its true automorphism group in $\prod_i\mathrm{GL}(V_i)$ by $G$. For a $3$-subgroup $D\le G$, define
$$
 w_i(D)=\max\{\dim(B/C):C\subseteq B\subseteq V_i
         \text{ are }D\text{-stable and }D\text{ acts trivially on }B/C\}.
$$
This is monotone nonincreasing under enlargement of $D$ and unchanged by conjugating $D$. It is used for the proof only.

**Theorem 1.** Let $N$ be the explicit input length. Suppose on each side a $3$-subgroup $D\le G$ is supplied or obtainable with ordinary TI decisions, in polynomial time, with every $w_i(D)\le b$. Then one can determine the entire affine set of attainable determinant bits, and produce measured maps for any attainable vector, in time polynomial in $N+3^b$ with ordinary TI decisions. In particular $b=O(\log N)$ suffices. A self comparison needs only the source. The procedure can be run with a width cap and can succeed without this hypothesis.

A sufficient condition per measured vertex is that **some** element of the represented augmentation ideal on that vertex has nullity at most $b$. The elements need not be the same across vertices. For instance it suffices to have a unipotent element of the seed with at most $b$ Jordan blocks on that vertex. In fact, if $z$ is in that ideal and $B/C$ is trivial, then $zB\subseteq C$ and
$$
                \dim B/C\le \dim B/zB=\dim\ker(z|_B)\le\dim\ker z .
$$
One does not need to search the ideal to use the algorithm.

### Obtaining a seed without generators of the stabilizer

One possible seed is $G$ intersected with the product of upper unitriangular groups in any chosen bases. This is an intersection **on the image**, so it puts no triangular conditions on unmeasured maps. Enforce the complete flags on the measured spaces by named inclusions and fix their one-dimensional successive quotients by pins. On the resulting subgroup consider each basis column in turn. With previous columns fixed, test the possible images of the current column from its own position upwards one entry at a time. To implement a prefix, prescribe its image modulo the earlier flag subspace by a vector in the quotient. All such tests are ordinary diagram comparisons.

More explicitly, for each column run through the rows strictly above the diagonal from bottom to top, keeping previous deviations zero. The next deviation is an additive map on the current subgroup because all lower deviations on this column vanish and the diagonal is one. Its image is zero or $k$. For a nonzero image choose a lift with deviation one by a TI test, then complete all the remaining entries of the tuple by successive feasible prefix tests, trying just three field values at a time. This gives an actual element of $G$ on the measured spaces. Continue along the kernel where the deviation is zero. The chosen lifts generate the intersection by this subgroup chain, which ends at the identity on the measured spaces. The number of nonzero images also gives the logarithm of its order. The same argument recovers any nonempty coset of upper unitriangular maps imposed by the indicated flag and grade constraints.

### Recovering a flag subgroup of the image

Given $D$, let $J_D$ be the span of $d-1$ on the joint direct sum, $d\in D$. It is obtained by closing generator differences under linear combinations and multiplication. Form on each vertex the descending flag
$$
             V_i\supseteq J_D V_i\supseteq J_D^2 V_i\supseteq\cdots\supseteq0 .
$$
Every $3$-group in characteristic three is simultaneously unitriangular. For a direct proof, the number of fixed vectors on a nonzero space is divisible by three by the orbit formula, so a nonzero fixed vector exists. Induct on the quotient by its line. This proves termination. Each layer is a trivial $D$-subquotient and has dimension at most $w_i(D)$. Measure the actual layer dimensions and stop inconclusively on cap overflow. These flags are carried to one another under conjugation of the subgroups.

Let $K\le G$ preserve all these flags. It contains $N_G(D)$. Recover the permutation image of $K$ on the tagged disjoint union of **all vectors of all layers**. Its degree is at most the sum of $3^{\dim W}$ over layers $W$, ignoring zero layers. An image prescription is just a pin on a named quotient space. As in the [operator procedure](matrix.md), fixing a prefix of points, prescribing the next point and completing each feasible choice gives generators of the permutation image, with lifts. For a completed assignment of all layer maps, choose compatible adapted frames. Any lifting map is upper block triangular with specified invertible diagonal blocks. Absorb those blocks into the target frames. The remaining maps are upper unitriangular with identity diagonal blocks. Use the column procedure to complete one actual lift on the measured spaces. The pointwise kernel $U$ in $K$ has exactly these triangular conditions with the identity on the layers. It is a $3$-group and the same column procedure gives its generators and order. These operations also yield a projected representative for any nonempty flag comparison between the two inputs. No lift on an unmeasured vertex is needed.

### Certifying Sylow order and transferring the signs

Compute a Sylow $3$-subgroup of the permutation image using [Kantor's theorem](https://www.sciencedirect.com/science/article/pii/0022000085900522). Take the subgroup $S$ generated by lifts of its generators and $U$. It is Sylow in $K$, and its order is the product of the two known orders. If $|S|=|D|$, then $D$ is Sylow in $G$ by the normalizer argument of [Section 2](matrix.md). If $|S|>|D|$ replace $D$ by $S$. When the initial order is unknown, simply make the first replacement unconditionally. All later orders are available.

The key point is that $S$ contains a $K$-conjugate of $D$, so $w_i(S)\le w_i(D)$ for each $i$. Thus the initial sufficient condition protects **every** later width test. Strict growth lasts for polynomially many steps. This proves the cost claim for reaching terminal Sylow subgroups on both sides.

On a nonempty pair the projected comparisons are one coset of the projected source group. By Sylow alignment, every determinant vector still occurs on comparisons matching the two terminal subgroups, hence on comparisons matching the terminal flags. These latter comparisons are computable as above. Take the bits of a projected representative and add the span of the bits of generators of its source flag subgroup. Elimination gives the affine set and products of the generators give the requested projected maps. If no flag comparison exists the original comparison is empty. This proves Theorem 1. $\square$

For example the full tensor may have a designated free vertex of dimension $n$. Its triangular seed contains a single-block unipotent and the theorem works with $b=1$. Another example is the algebra $k[t]/(t^n)$ acting by multiplication on itself with $t$ marked as an operator. The self group on the module consists of invertible multiplication operators, since an intertwiner is determined by the image of $1$. In powers of $t$ ordered in reverse, multiplication by $1+t$ belongs to the seed and again gives $b=1$. Any further data preserving this seed may be imposed. The cost estimate makes no restriction on unmeasured symmetry groups. For a large rigid vertex the only seed is trivial, all of the vertex is one layer, and this guarantee fails.

## 10. Orthogonal comparison after alignment

Suppose the measured vertex has a preserved nonsingular symmetric form. If projected Sylow $3$-subgroups on both sides are already accessible, there is a potentially much smaller space than a full flag for the determinant question. This part requires no width hypothesis on the initial augmentation layers.

**Theorem 2.** For such subgroups $P$ on the source and $Q$ on the target, the following construction replaces the measured mode by a nonsingular quotient on which the corresponding subgroup acts trivially, while retaining every attainable sign up to a known correction. Logarithmic dimension of the final quotient gives an ordinary TI reduction. All terms of the constructed flags can be marked, even though they need not be invariant under the full automorphism group.

**Proof.** On the current orthogonal $P$-module $W$ let $J=J_P$ and set
$$
                     E=JW\cap W^P .
$$
By adjunction $(JW)^\perp=W^P$, since the adjoints of $g-1$ are $g^{-1}-1$. Thus $E$ is totally isotropic. If $JW\ne0$, it contains a nonzero fixed vector by the orbit formula, giving $E\ne0$. Replace $W$ by $E^\perp/E$ with its induced nonsingular form. Repeat until the action is trivial. Do this independently on the target. Every step uses linear algebra on the supplied generator matrices and strictly decreases the dimension if the action is nontrivial. The result is a trivial subquotient of the original module, hence has dimension at most $w_i(P)$.

Any isometry conjugating $P$ to $Q$ matches every step. Mark all inclusions and projections of the procedure on the two diagrams, rejecting incompatible dimensions. By projected Sylow alignment every attainable sign has a representative respecting these markings. Conversely the extra constraints retain only original comparisons. In adapted bases in the order $E,E^\perp/E,W/E^\perp$, choose the last quotient basis dual to the first. The two outer maps then have reciprocal determinant. The determinant on $W$ is the determinant on the middle quotient multiplied by the ratio of the target and source adapted basis determinants. Iterate these known corrections. When the last dimension is logarithmic, attach the successive exterior powers up to the top line and prescribe the corrected scalar there. Their total dimension is at most two to the power of that dimension. This gives an ordinary TI query, including the constant sign case of a zero final quotient. $\square$

For example take the hyperbolic space $M\oplus M^*$ with $\dim M$ even. Suppose a supplied Sylow subgroup is generated by the shear $(v,f)\mapsto(v+Bf,f)$ with $B:M^*\to M$ invertible and skew. Then $E=M$ is a maximal half, so the final quotient is zero even though the initial augmentation layers both have dimension $\dim M$. Such a projected group occurs, for example, by marking a basis of $M$, the form and endomorphism constraints restricting the shears to the line $kB$ as follows. Write the shear parameter as $C$. For every member $A$ of a basis of $\operatorname{End}(M)$ mark the block diagonal maps $(A,B^{-1}AB)$. Commutation gives $AC=CB^{-1}AB$ for every $A$, so $CB^{-1}$ is scalar, and every $C\in kB$ works. An isometry fixing $M$ pointwise has exactly the indicated skew shear form. This checks both the subgroup and the dimension claim.

The same proof allows any functorial family of further sign tests on the marked quotient, for example the [composition-factor test](counting.md). For a fixed-sign promise alone even an arbitrary pair of flags admitting some ordinary comparison suffices to retain the sign. Without this promise, the Sylow argument is what prevents the loss of a possible sign.
