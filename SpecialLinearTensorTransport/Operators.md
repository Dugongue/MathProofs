# Three adjoint algebras and simultaneous tensor determinants

**Written proof.** Fix a finite field $k=\mathbb F_q$. All bounds below are deterministic polynomial bit bounds, with ordinary three-tensor isomorphism (TI) decision queries over $k$. The results concern sufficient classes in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). They leave unrestricted special-linear TI open.

Use trilinear forms with the convention $T'(fx,gy,hz)=T(x,y,z)$. The output is the entire set of triples $(\det f,\det g,\det h)$ on a **single comparison**. Inverting coordinates converts conventions. The all-one test decides special-linear isomorphism.

## 1. A test on raw tensors

First pass to the concise quotients by the contraction kernels. If corresponding dimensions disagree, reject. Fix splittings at both ends and include the determinants of the basis changes. A comparison of the quotients lifts with arbitrary isomorphisms on the three kernels, independently. A nonzero kernel makes its determinant coordinate free. Zero tensors are immediate. We henceforth assume positive dimensions and concision.

For an oriented pair of modes put
$$
 A_{XY}=\{(a,b)\in\operatorname{End}X\times(\operatorname{End}Y)^{op}:
 T(ax,y,z)=T(x,by,z)\}.
$$
Use the other two pairs as well. Orientation reversal gives the opposite algebra. Compute these unital algebras by linear equations. Each projection is faithful by concision. At each mode the two incident actions commute. Indeed moving an operator at $X$ to $Y$ and another to $Z$ gives the same result in either order, and concision separates operators at $X$. Thus $X$ is a module for
$$
 B_X=A_{XY}\otimes_k A_{XZ}.
$$
Use the appropriate orientations at the other modes. The actions of the tensor products may have kernels.

Compute $A_e/\operatorname{rad}A_e=\prod_i M_{r_i}(E_i)$ for each edge $e$. Indices include the edge. The fields $E_i$ are finite extensions of $k$. We use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), including its deterministic fixed-characteristic bound and explicit quotient maps. Opposite factors use transpose. The radical $J_X$ of $B_X$ is the sum of the two tensor ideals from the edge radicals. This sum is nilpotent and the quotient is semisimple, since the fields are separable. Filter $X$ by $J_X^aX$. On each successive quotient the simple components of the acting algebra have the form
$$
 M_{s}(K),\qquad s=r_i r_j,\qquad K\ \text{a field factor of }E_i\otimes_k E_j.
$$
We use $i,j$ from the two incident edges. Each nonzero isotypic part of a layer is thus a copy of
$$
 K^s\otimes_K K^m. \tag{1}
$$
Count distinct field factors and distinct layers separately. Record the multiplicity $m$ **over $K$**. Matrix units give these coordinates by taking the image of the first diagonal matrix unit and applying the first column of units. All these operations have polynomial cost. The same holds at $Y,Z$.

**Theorem 1.** Let $N$ be the input length and fix $C$. For every part (1) on every mode require either

* $m\le C\log_2(N+2)$, or
* $s$ is divisible by $q-1$.

Then the simultaneous determinant set reduces to TI in polynomial time. More generally, in the second alternative it suffices that the subgroup of triples with the chosen mode varying over $(k^\times)^s$ and the other coordinates one be contained in the explicitly computable subgroup $D$ of Section 2.

The test requires no matched directions, projective operators or generators of the unknown automorphism group. In particular the extension degrees, numbers of factors and lengths of the radical filtrations may all grow. Section 5 gives a different test needing good multiplicity data on only one mode.

## 2. Genuine corrections and their determinant subgroup

A unit $(a,b)$ of $A_{XY}$ gives the actual automorphism $(a,b^{-1},1)$. Units of the other edges give analogous automorphisms. The three groups commute by the calculation above. Their conjugation actions on their own edge algebras are the corresponding inner automorphisms, and they act trivially on the other edge algebras.

Let $D\subseteq(k^\times)^3$ be their joint determinant image. Radical units act unipotently. For a matrix factor $M_{r_i}(E_i)$ oriented from $X$ to $Y$, define
$$
 c_{X,i}=\sum_{\text{parts at }X\text{ using }i} [K:E_i]\,r_j m.
$$
Compute $c_{Y,i}$ at the other end in the same way. A matrix $P$ on this factor contributes
$$
 \big(u^{c_{X,i}},u^{-c_{Y,i}},1\big),\qquad
 u=N_{E_i/k}(\det_{E_i}P).
$$
Indeed its action on (1) is repeated $r_jm$ times over $K$, and the opposite endpoint uses inverse transpose. Determinants on a filtration multiply. Every $u\in k^\times$ occurs by surjectivity of the field norm. The quotient units all lift because the kernel ideal is nilpotent. These formulas and their permutations compute $D$ by finite group arithmetic of constant size.

This gives a useful normalization. Every comparison induces isomorphisms of the three edge algebras. First prescribe the bijections of their simple factors and the field identifications of their centers. Once these are fixed, choose on each matched pair of matrix factors the reference isomorphism acting on entries by the prescribed field identification. Every other such isomorphism differs by an inner automorphism, as follows directly by transporting matrix units. Precompose the comparison by the three edge-unit corrections to obtain exactly the reference isomorphisms on the semisimple quotients. This works on all edges at once. Only a factor of $D$ has been lost in its determinant tuple. Conversely every determinant tuple obtained after normalization can be multiplied by every element of $D$ on the original tensor.

## 3. Decision queries, finite choices and common witnesses

We detail two devices used throughout.

**Encoding.** Ordinary TI can test isomorphism of polynomial-size diagrams of named spaces, vectors, linear and bilinear maps over $k$, with the original trilinear comparison retained. To keep the number of tensors constant, take a direct sum of all named spaces, making separate linked copies of the input and output spaces for each map occurrence. Force preservation of each summand by the diagonal action of $k^t$ with its multiplication, first coordinate idempotent and forward shift marked. These fix every idempotent. One linear map imposes the links by identity blocks between corresponding copies. A separate linear map and one bilinear map store the individual maps on disjoint occurrence blocks, with zero elsewhere. One vector on separate copies stores all markings. Duality can be imposed by evaluation into a fixed line. This gives a constant number of tensors of order at most three, so [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) has polynomial size here. Extension fields are fixed by marking a basis, and their actions are bilinear over $k$.

In particular an induced endomorphism-space map is forced by evaluation. A subspace and a quotient are exposed by an inclusion and a projection. These operations expose both adjoint coordinates, the semisimple quotients, the specified maps on their centers or entire matrix factors, and any of the invariant layers. A specified matrix on an exposed space can be imposed by marking a source basis and the requested target vectors. Nothing in these operations independently chooses a second comparison.

**Stabilizer chains.** Query unmarked feasibility first. On the source, order the primitive central idempotents of the semisimple edge quotients, with one field generator for each factor. Fix their images successively. Each step has polynomially many possible images, since a field identification has at most its degree many choices. These are listed by factoring the minimal polynomial over the target in fixed characteristic. At each step the source maps fixing the preceding marks form a group. For each feasible next image in a source self-comparison start a task with that image and the earlier fixed marks. Complete each task by choosing any feasible continuation using decision queries. Do the same for one source-to-target task. There are a sum of orbit sizes many tasks, each with polynomially many tests. Include the fully fixed source subgroup.

The tasks supply one representative modulo the next stabilizer for each orbit point. Determinant tuples from these representatives together with the image of the last stabilizer generate the full source image by induction. A single source-to-target tuple translates this image. The procedure needs only one attained tuple per representative, or its class modulo $D$ since $D$ occurs and fixes the centers. It does not require the matrices themselves. Normalizing as in Section 2 retains every chosen center image. For fixed center data, all normalized comparisons, if nonempty, form a torsor under the source subgroup acting identically on the semisimple edge quotients. The normalized source stabilizer therefore suffices together with $D$ at the last step.

## 4. Proof of Theorem 1 and examples

In a normalized task use the specified isomorphisms to identify the simple factors at the endpoints, including the field factors of their tensor products. At the target order the layers and choose coordinates using these identifications. All changes of basis and order, including transported field bases, have known $k$-determinants. On each part (1) the map is exactly $1_s\otimes L$ for some $L\in GL_m(K)$ by commutation with matrix units. Its determinant contribution in these coordinates is
$$
 N_{K/k}(\det_K L)^s. \tag{2}
$$
When this contribution is discarded under the second alternative of the theorem it changes the answer only by $D$.

For the other parts expose the first matrix-unit summand, with comparison $L$. Introduce the exterior powers over $K$ of orders $0$ through $m$, with order zero fixed and the wedge maps by degree one. Surjectivity of their linear spans forces the exterior maps and every $L$ has these lifts. The total dimension over $K$ is $2^m$, polynomial even with the conversion to $k$-coordinates. On the top exterior line the multiplier is $\det_K L$. Multiplication on new copies of $K$ along a binary exponentiation chain forces its power with exponent $s(|K|-1)/(q-1)$, using polynomially many bits. The resulting multiplier belongs to $k$ and is read on a $k$-line by inclusion. Products over the parts of each mode are imposed by bilinear multiplication of lines. The constant basis determinants are restored at the end.

Test the constantly many possible output triples by the diagram encoding with the original comparison and all normalizations in place. This obtains the exact normalized tuples modulo $D$. Section 3 and the attainable corrections of Section 2 prove the theorem.

**A family with arbitrarily long radical filtrations.** Put $R=k[t]/(t^a)$ and let $T$ be the coefficient of $t^{a-1}$ of any $R$-trilinear form on three free modules of ranks at most $C\log_2(N+2)$, assuming the resulting $k$-form is concise. The same scalar multiplication by $R$ occurs on each incident edge. It is central there because its action also comes from the other incident edge and the projections are faithful. Thus multiplication by $t$ comes from the radical, so $tJ_X^bX\subseteq J_X^{b+1}X$. Each $R$-submodule of $R^d$ has at most $d$ generators by the elementary divisor theorem, lifting first to $k[t]^d$. Consequently each layer has $k$-dimension at most $d$. This works on all three modes. For instance use the sum of coordinate products, which is concise by the nondegenerate top-coefficient pairing. Since $t^{a-1}$ acts nontrivially, the filtration has at least $a$ nonzero layers. No presentation over $R$ is required by the algorithm.

**A family with large multiplicities.** Tensor an arbitrary concise form with the trace of a cyclic product of rectangular matrices of inner dimensions $u,v,w$. At a shared matrix index of size $u$, inserting an arbitrary $u$-by-$u$ matrix in the product gives a copy of $M_u(k)$ or its opposite inside the corresponding adjoint algebra, with the same identity. Each simple factor at this edge has size divisible by $u$, since the diagonal matrix units act with equal ranks summing to the factor size. The same holds for the other two indices. If $q-1$ divides each of $uv,vw,wu$, every part passes the second test regardless of the original form. Arbitrarily large multiplicities occur, for example by using an original family with scalar adjoint algebras. To see this explicitly take $T(x,y,z)=x^t(\sum z_i P_i)y$ with slices $I$, the forward nilpotent shift and its transpose, in side $n\ge3$. The $XY$ adjoint is scalar by simultaneous commutation. At $XZ$ the transpose of a possible $X$ operator must left-multiply the slice span into itself. Applying it first to $I$ and then to each shift forces both shift coefficients to vanish by the second diagonals. The $YZ$ argument uses right multiplication. For tensor products of concise forms the pair adjoint spaces are the tensor products of the respective pair adjoint spaces. Indeed the adjoint is the intersection of the two one-mode endomorphism images in the tensor space, each injected by concision. For the product these images are tensor products, and intersections of such subspaces distribute over tensor product by choosing adapted bases in both factors. With the rectangular dimensions fixed, the resulting layer multiplicities on the growing modes are unbounded.

## 5. A one-mode theorem without a determinant algorithm for the other modes

At just $X$ suppose that each occurrence (1) has either $m[K:k]\le C\log_2(N+2)$ or $m=1$. Call the former parts small and the remaining parts scalar. No smallness condition is placed on the sizes $s$. Use the orientations from $X$ to both of its neighbors.

For each scalar occurrence make an edge between its two incident simple-factor indices $i,j$, retaining parallel occurrences. Use only the vertices occurring here. Set
$$
 H=\prod_{e}K_e^\times,\qquad
 C_0=\operatorname{im}\left(\prod_i E_i^\times\longrightarrow H\right),
 \qquad (a_i)_i\longmapsto
 \big(\iota_{ie}(a_i)\iota_{je}(a_j)\big)_{e=ij},
$$
where the embeddings are the projections from $E_i\otimes E_j$ onto $K_e$. These actions are available by central units of the semisimple edge quotients, lifted as in Section 2. They preserve normalization and can alter the small parts.

**Theorem 2.** Under this one-mode assumption, suppose all prime divisors of $[H:C_0]$ are at most $(N+2)^c$ for a fixed $c$. Then the simultaneous determinant set reduces to ordinary TI. In particular this includes every input with only small parts at one mode. The scalar criterion holds with index one if the occurrence graph is a forest and in a leaf deletion order the field on each removed leaf maps onto its edge field.

**Checking the index.** In each connected component invert the variables on one side of the bipartition. The kernel conditions now equate the embedded values at adjacent vertices. A value at one vertex determines all others, if consistent, by injectivity. The space of consistent tuples in the additive product of vertex fields is computed over $k$ by linear equations. If its dimension is $h$, exactly $q^h-1$ tuples are nonzero at every vertex because a zero propagates throughout the component. Multiply these kernel sizes over components. The orders of the domain and codomain are explicit, hence so is the index. Trial division up to the cutoff and removal of the resulting prime powers check the condition. For the forest case assign values in reverse deletion order to realize arbitrary multipliers.

**Proof.** For each normalized task of Section 3, the scalar coordinates of $X$ in the transported bases belong to $H$. On the normalized source subgroup they are homomorphisms. For a field of order $Q+1$ write $Q=Q_sQ_l$, separating primes at most the cutoff from the others. The smooth coordinate of a multiplier $z$ is its component of order dividing $Q_s$. One can mark this component by a polynomial-index chain. Start with $z^Q=1$. Remove one small prime at a time from the current exponent, listing the at most that prime many roots of the current known value. Each choice is tested by the field multiplication diagram of Section 4. Stop at $z^{Q_l}$, which determines the smooth coordinate by inversion of $Q_l$ modulo $Q_s$ (trivial when $Q_s=1$). Factoring here is polynomial in fixed characteristic. The chain uses polynomially many tests even if $Q_s$ is exponentially large.

Use the representative procedure of Section 3 on these successive source marks and on each inhomogeneous task. The subgroup of $H$ of orders supported on primes above the cutoff is contained in $C_0$, since its image in $H/C_0$ is trivial. Thus central corrections can set the unknown large-prime components to one simultaneously without changing the marks. This is an existence argument on a nonempty task. The resulting exact target multipliers are already known. Although the corrections may change small parts, those parts have not yet been pinned. Corrections cost only $D$.

With the scalar coordinates fixed completely, mark a $k$-basis of each small multiplicity space one vector at a time. The possible images have polynomial cardinality by the smallness condition. The induced maps on whole layers are now fixed, including the $s$ repetitions. This leaves the strictly triangular part of $f$. Choose ordered bases adapted to the filtration. On the current source group $f$ is upper unitriangular, and on a comparison task its diagonal blocks are known. Identify the endpoints by this block map. Fix the successive superdiagonals by increasing distance. For a given distance, after earlier ones have been fixed, the unknown entries can be tried one at a time in $k$. To impose an entry at $(u,v)$ mark the entire induced map on the interval from $u$ through $v$, namely the prefix through $v$ modulo the prefix through $u-1$. Every other entry of that interval has smaller distance. This is a genuine subgroup chain on the source because the current superdiagonal adds when all shorter positive ones vanish. All intervals are exposed by ordinary subspace and quotient maps.

At this point $f$ is an explicit fixed matrix. The two other maps are obtained as an ordered matrix-tuple equivalence. To see this, let $A_i$ be the matrices of $T$ on a basis of $X$ and $B_i$ those of $T'$ on its prescribed images. The equations are $P A_i=B_i h$ with $P=g^{-t}$. Use the module of this arrow diagram with its two vertex idempotents and its arrows as operators on the direct sum. A simultaneous equivalence is exactly a module isomorphism. One can compute a representative by [Ivanyos and Qiao, Theorem 10](https://arxiv.org/pdf/1708.03495), or the following finite algebra procedure. Form the endomorphism algebra of the direct sum of the two diagram modules. The two projections are conjugate by a unit if and only if the modules are isomorphic. In the semisimple quotient test equality of the ranks of the two idempotents in each matrix factor and construct a conjugator by bases. Lift this unit. If the resulting projection $e$ differs from the target projection $e'$ by a radical element then $e'e+(1-e')(1-e)$ is a unit congruent to one modulo the radical and intertwines the projections. Restrict the composite conjugator to the first summand. Finally all other solutions differ by units of the source endomorphism algebra. Compute their joint determinant image on the two vertices by its radical filtration and the norm formula of Section 2, inverting the $P$ determinant to obtain the $g$ determinant.

In this last ordered comparison keep the original tensor and the prescribed $f$. Drop **all** other marks and normalizations. This relaxation contains every required leaf, and every output is a genuine comparison of the original tensors. To justify using the larger sets, collect the full sets for the source representative tasks and last stabilizer, take their generated subgroup with $D$, and translate by any attained target tuple. Every generator used lies in the true source image. Conversely at each level the larger sets include a representative for every feasible image of the next mark, modulo the corrections already included in $D$. At normalization steps every pre-normalization tuple is an adjusted tuple times an element of $D$. Induction from the last stabilizer therefore includes the whole true image. The source-to-target case is a translate of that image. There are a fixed number of normalization stages. Within a stage the source chain is shared, with one greedy continuation per feasible orbit point. Hence the total number of tasks is polynomial.

## 6. Relation to unrestricted field multipliers

One can remove the index condition in Theorem 2 **using the additional result** that a comparison with one label restricted to a translate of the units of a basic algebra admits polynomial-time simultaneous determinant recovery. Here basic means that the semisimple quotient is a product of fields. Theorem 2 itself does not rely on that result.

Indeed omit the scalar chain entirely and pin the small multiplicity maps first. On $X$ the surviving matrices lie in a known translate of the upper block triangular algebra units with all strict upper blocks allowed, with one field of multipliers on each scalar part repeated $s$ times, and just $k$-scalars on each fully pinned part. Take the block diagonal translate from the prescribed small maps and transported scalar coordinates. The algebra has the stated semisimple quotient. Dropping all other marks now gives precisely the same two inclusions as in the last paragraph of Section 5. This implication needs the basic-algebra theorem only at this last step. It does not infer a general reduction by assuming that arbitrary tensors admit such label restrictions.

The tests can fail even for concise tensors. If every pair adjoint algebra is $k$, each mode has one layer with $s=1$ and multiplicity the full mode dimension. For $q>2$ and three large dimensions the general argument leaves the unknown determinant actions intact.
