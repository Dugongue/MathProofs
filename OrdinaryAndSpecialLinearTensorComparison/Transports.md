# One mode with a flag over a growing finite field

Let $k=\mathbb F_q$, $q=p^a$, be explicit in a polynomial basis. Use the pencil convention
$$
 A:V\longrightarrow\operatorname{Hom}_k(X,Y),\qquad
 hA(v)g^{-1}=B(fv).
$$
All maps $f,g,h$ are invertible. A determinant condition can be any list of product equations in their three determinants, with signed binary exponents and specified nonzero right sides. This includes special-linear comparison.

**Result.** A complete flag on the label mode, when supplied and required to match, suffices to count all comparisons satisfying the determinant conditions. There is no rank hypothesis on the pencil and no requirement on the determinants attainable at fixed labels. The other two mode dimensions are unrestricted. The count is computable in deterministic polynomial time at polynomially bounded characteristic. Over arbitrary explicit finite fields the same argument gives both a Las Vegas expected polynomial-time algorithm and a total unambiguous polynomial-time function. These matched-flag results need no tensor isomorphism oracle.

More generally the flag may be replaced by a coset $f_0\Lambda^\times$ where $\Lambda\subseteq\operatorname{End}_k(V)$ is any given unital algebra with commutative quotient by its Jacobson radical. Such algebras are called basic here. One may use matched lists of subspaces even over different polynomial-degree extensions if the algebra preserving all of them is basic. In particular a complete flag over a polynomial-degree extension suffices.

For a polynomial-size **unordered** intrinsic list, ordinary three-tensor decision over the same field suffices in addition to the preceding arithmetic. The permutations of the list are unrestricted. The list may consist, for example, of projective lines spanning just one mode. This gives a polynomial-time Turing reduction in small characteristic. It gives the same reduction with univariate finite-field polynomial factorization available in arbitrary characteristic. We require intrinsic lists to be recoverable in the stated resources, and to be carried bijectively by every ordinary transporter. Without this hypothesis the matched case counts comparisons with the specified markings.

The argument combines the earlier [basic label algebra calculation](../TensorDeterminantsBeyondTriangularLabels/Basic.md) with a change to its cyclic scalar step and a determinant calculation retaining large-order weights. The former proof is used as a mathematical input, in particular its residual-layer and two-sided group recursions. We give the details of the changes below. The [one-flag noncommutative-rank result](../DeterminantsAndTensorCancellation/OneFlag.md) gives a different trade-off, with a deterministic many-one reduction for arbitrary characteristic under both a rank and a correction hypothesis. The result here leaves [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) open on general tensors.

## 1. Using the earlier symbolic calculation

First allow univariate polynomial factorization over the explicit finite fields used in the proof. Section 4 explains its cost. Absorb $f_0$ into $B$ and record its determinant. Write $J=\operatorname{rad}\Lambda$. Use a semisimple section of $\Lambda/J$, a product of fields $E_i$ of degrees $d_i$ over $k$. Write
$$
 \Lambda^\times=(1+J)\rtimes(T_s\times T_l).
$$
Here $T_s$ is the part of $\prod E_i^\times$ supported on primes at most a cutoff $b$, and $T_l$ the complementary part. Choose $b$ polynomial in the input length, greater than the dimensions, center degrees, weight orbit lengths and local scalar-test dimension bounds of [Basic, Sections 1–7](../TensorDeterminantsBeyondTriangularLabels/Basic.md). Count the dimensions also after restriction to the prime field, and in the scalar tests include the dimensions after extending to the field of commuting endomorphisms of a single layer. These are polynomial bounds before any arithmetic decomposition. Auxiliary fields used to hold bounded products of projector entries do not increase the dimensions in the recursion. Crucially $b$ need not exceed $q$.

Here is the exact intermediate output we use from those sections. A failed computation reports emptiness. Otherwise the comparisons are
$$
 \{g_0\rho(t)y:t\in C,\ y\in G_s\}.
$$
The notation abbreviates triples, including their label map.

* $C$ is a coset in $T_l$ specified by monomial equations. The label projection followed by projection to $T_l$ returns $t$.
* $\rho$ is a rational representation given by geometric characters with projector matrices. The representative $g_0$ is explicit. The algorithm need not find a point of $C$.
* The label projection $U$ of $G_s$ is an explicit subgroup of $(1+J)\rtimes T_s$, with lifted generators. Its kernel is $R^\times$, where $R$ is the algebra of pairs $(u,v)$ satisfying $vA(x)=A(x)u$ for all labels $x$.

More precisely, this is the terminal form of the invariant of Basic, Section 2, at zero residual space, before Section 8 discards certain determinants. The projection property makes the parameter fibers disjoint. The following checks allow that calculation to be used when $q$ grows.

**The large part.** Use [character arithmetic and descent, Sections 1–3](../TensorDeterminantsBeyondTriangularLabels/Descent.md). On primes above $b$ the factors of $q^{d_i}-1$ separate by the order $r$ of $q$ at the prime. Indeed a prime first occurring at $q^r-1$ has the same valuation in $q^{d_i}-1$ when $r\mid d_i$, by the geometric sum congruent to $d_i/r$ at that prime. The cyclic orders $M_r$ used there are obtained by removing the small primes from the cyclotomic values $\Phi_r(q)$. Thus $T_l=\prod_r \mu_{M_r}^{a_r}$ for known multiplicities $a_r$, with coprime orders for different $r$. A nontrivial character on an $r$-part, even on a subgroup, has Frobenius orbit length $r$. This includes $r=1$, which may now be nontrivial. The extension of characters, linear operations on projectors, and averaging on prime-to-characteristic groups all work for $r=1$ as written. One tests character triviality on the group itself, since a nontrivial character can now have orbit length one. For the twists into a scalar field in Basic, Section 5.2, the same geometric sum argument applies to the degree of that field over the subfield generated by the scalar image. This uses the bound on the absolute degrees.

**Explicit groups.** The prime indices in [subgroup sifting, Section 1](../TensorDeterminantsBeyondTriangularLabels/Subgroups.md) on $1+J$ may be large. A quotient coordinate here is an additive entry over $\mathbb F_p$ obtained from $J^i/J^{i+1}$. Normalizing a pivot and eliminating a coordinate use a modular inverse and a matrix power, with bit cost polynomial in $\log p$. The tail checks use conjugation and the prime-index power, again by binary powering. They never enumerate a full additive quotient. The chain length is bounded by $a\dim_k J$ plus the bit length of the multiplicative orders. A graph of an additive homomorphism is treated by putting the additive coordinates first. The explicitly traversed primitive permutation images in Section 2 have size at most the square of the block count. Their bound uses a normal $p$-subgroup with abelian quotient, irrespective of $p$.

The multiplicative part $T_s$ only requires prime indices at most $b$. Primary coordinates for these groups can be read using [the cyclic arithmetic of Section 1](../TensorDeterminantsBeyondTriangularLabels/Smooth.md), using the polynomial factorization primitive. In the cohomology correction in Basic, Section 5.1, the class image has size bounded by the fourth power of the order of a subgroup of a product of two Galois groups. The central field units used for this correction are restricted to their small-prime parts. The $p$-group in the kernel has already been removed from the adjusted linear action there, so $p>b$ causes no extra multiplicative coordinates. The affine computation uses linear equations over the prime field and the [joint eigenvalue bound](../TensorDeterminantsBeyondTriangularLabels/Affine.md), which counts eigenspaces, independent of the size of the alphabet.

**Cyclic scalar step.** The call from the affine calculation to [the single cyclic calculation, Sections 4–6](../TensorDeterminantsBeyondTriangularLabels/Smooth.md) needs a modification. In the notation of that calculation let $Q$ be the local field size, $m$ the small-prime cyclic order dividing $Q-1$ and $L$ the commuting operator left after the center and inner corrections. Its order is supported on primes of $m$ and divides $Q^{v_0}-1$ for $v_0$ at most the dimension of the layer. The previous scalarizing exponent uses $v_0(Q+1)_2$ with $(Q+1)_2$ the largest power of two dividing $Q+1$. This power can be too large to enumerate.

When $Q\equiv3\pmod4$ and $m$ is even, split the order-two part off the cyclic group **at the start of this cyclic call**. Test its two values independently, absorbing the selected action into the target, retaining the odd-order subgroup and the large part. This is just two instances of the split cyclic problem. For odd primes $\ell\mid m$,
$$
 v_\ell(Q^{v_0}-1)=v_\ell(Q-1)+v_\ell(v_0).
$$
Thus for odd $m$, $L^{v_0}$ has order dividing $Q-1$. In the other cases $Q$ is even or $Q\equiv1\pmod4$, so $(Q+1)_2\le2$. The required power is now always at most $2v_0$. An element whose order divides $Q-1$ in the commuting field is a base scalar. The additional orbit-length multiplier preceding this power in the cyclic calculation is still polynomial, being a product over at most two incident factor orbits. This restores the enumeration bound of Section 5 there.

When the two runs are needed their union gives the whole feasible scalar coset. Each nonempty branch gives an equation $x^d=c$ in the full cyclic field group, with $d$ the size of the homogeneous subgroup of that branch. This form follows by raising to the subgroup order in the monomial description. If both pass they have equal $d$ and together form a coset of size $2d$, given by $x^{2d}=c^2$ from either branch. This uses the fact that the original scalar comparison set is a coset under composition and that the two branches are its intersections with the two sign classes. The cyclic calculation is local and never calls the interval recursion. Hence this split does not compound along the layers.

These checks keep the dimension-based recursion bound in Basic, Section 7. The only prime-index progressions needed with possibly large index are the explicit additive ones. In particular the argument does not use enumeration of the base field when it is large.

## 2. Retaining the determinant and counting

Let $D$ denote the triple of determinants. If the final set is nonempty, its cardinality before determinant restrictions is
$$
 |C|\,|U|\,|R^\times|.
$$
Indeed each label above a fixed $t$ has one kernel fiber. The first factor is obtained by Smith reduction of the monomial system on each cyclic order, and the second by multiplying the occupied indices in a sifted chain. For $R/\operatorname{rad}R=\prod_i M_{s_i}(F_i)$ the third is
$$
 q^{\dim_k\operatorname{rad}R}\prod_i\prod_{j=0}^{s_i-1}
 (|F_i|^{s_i}-|F_i|^j).
$$

In the large part the only contributions to $D(\rho(t))$ come from $r=1$, since the target has exponent $q-1$. For each of the three mode representations, sum its geometric character vectors with coefficients equal to the ranks of their projectors. This gives an explicit monomial on the $M_1$-coordinates. Equivalently one can sum on the subgroup carrying the representation and extend by Smith reduction. A changed extension off that subgroup does not affect the values where it is used. Large-order determinants cannot in general be discarded.

For each simple factor $i$ of the kernel quotient let $\alpha_i,\beta_i$ be the multiplicities of its column module in $X,Y$ respectively. Compute these on the layers of the radical filtration by taking the dimensions on the corresponding central summand and dividing by $s_i[F_i:k]$. The entire image of $R^\times$ is the product of the subgroups
$$
 \{(1,z_i^{\alpha_i},z_i^{\beta_i}): z_i\in k^\times\}.
$$
Indeed the radical acts trivially on those layers, and the determinant on a column module is the field norm of the matrix determinant. All units lift through the radical, and determinants and finite-field norms are surjective.

The quotient $D(G_s)/D(R^\times)$ is a quotient of $U$. Its exponent divides $q-1$. Because $U$ has a normal $p$-group with quotient supported on primes at most $b$, the same prime bound holds on the determinant quotient. For each lifted generator keep only the small-prime projection of its determinant triple. This is a common power equal to one in the exponent on the small part and zero on the complementary part, found by the Chinese remainder theorem. The omitted projection lies in $D(R^\times)$. Adjoining all the retained triples as generators to the kernel image therefore recovers $D(G_s)$ exactly.

Consequently $D(g_0)$ times the product of the large monomials, kernel monomials and small generator powers gives the full determinant coset. For the small factors one has ordinary linear congruences in the cyclic coordinates. For the $M_1$-factor use monomial equations, with right sides explicit field elements. They admit Smith reduction by integral row and column operations. A row $u^d=c$ over $\mu_M$ has $\gcd(d,M)$ solutions if $c^{M/\gcd(d,M)}=1$ and none otherwise. This also treats zero rows. For an image description, retain the three output coordinates as parameters on the right and eliminate all other variables by this same test. No choice of a root on the large part is necessary.

To count with restrictions, take uniform parameters on $C$, on all free kernel norm variables, and on independent exponents for the small generators modulo the small part of $q-1$. The map on this product is a translate of a homomorphism, so its fibers over its image have constant cardinality. The same is true of the determinant map on actual transporters by group translation. Thus multiply the unconstrained count by the exact fraction of parameter tuples passing the restrictions. The numerator and denominator are obtained from the same systems with and without the restrictions. The resulting count is an integer with polynomial bit length.

## 3. From matched flags to unordered lists

A mark is a subspace of $V\otimes_k K$ with a specified extension model $K/k$ and an optional color. In a matched pair the two models, colors and subspace dimensions agree. Compute $\Lambda$ by the linear equations over $k$ for preserving all source marks. The analogous equations for inclusion in the matched targets give a right $\Lambda$-module $Z$. If $f_0\in Z$ is invertible, then the inclusions are equalities and $Z=f_0\Lambda$.

To find such a map, require $\dim Z=\dim\Lambda$ and compare $Z/ZJ$ with the regular module of $\Lambda/J$ by checking the dimensions on its field factors. If the test passes, lift a regular generator. It generates $Z$ since the quotient by its span as a module satisfies $N=NJ$, whence $N=NJ^i=0$ for large $i$. Test the resulting map for invertibility. If any invertible map existed, every generator would be invertible by the formula $Z=f_0\Lambda$. This reduces the matched case to Sections 1 and 2. A complete flag over an extension makes the commutator ideal nilpotent by simultaneous triangularity there. A spanning set of lines over one extension gives diagonal action in a basis from that set. Either condition implies the required commutativity modulo the radical.

Suppose next the marks are distinct within each color and extension and form an intrinsic list of length $m$. An ordinary tensor transporter may permute the list, and by hypothesis it always does so compatibly. We need feasibility of partial pins specifying where some marks go. These are ordinary three-tensor decisions of polynomial size over $k$. Here are explicit packing details.

Take the direct sum $N$ of the pinned subspaces restricted to $k$. For each such summand use its inclusion followed by each coordinate of a fixed $k$-basis of its extension. Extend these maps $N\to V$ by zero on the other summands. For each summand the intersection of the kernels of the arrows belonging to all **other** summands recovers that summand. Thus intertwining all arrows forces exactly the pins, since the coordinates jointly recover the inclusions. Conversely a transporter respecting a pin restricts on its extension to the required map of that summand. Pack the arrows into one bilinear map $C_0\times N\to V$ indexed by the coordinate basis of $C_0$. A single Jordan shift and its first cyclic vector force the comparison on $C_0$ to be the identity. With the original pencil this is a constant-size system of low-order tensors on named spaces. Use [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14) to reduce this system to ordinary TI. Discard zero subspace pins after checking dimensions and omit the tuple for an empty pin set.

Construct a full matching greedily after checking ordinary isomorphism, each time retaining a feasible next image. Intrinsicness guarantees that every feasible partial choice extends. On the source alone construct generators of its permutation image $P$ in the same way. At step $i$ fix the earlier points, try all images of point $i$ and greedily complete each feasible option. These representatives generate by successive point stabilizers, and the product of the successive orbit lengths gives $|P|$. The queries need never return a transporter.

Apply the matched algorithm to the identity permutation, the generators, and the base matching. Let $K_0$ be the kernel of the action of the source automorphism group on the list. We now know $|K_0|$, $D(K_0)$, the determinant cosets modulo $D(K_0)$ of lifts of every generator, and the base determinant coset. The quotient of the full automorphism determinant image by $D(K_0)$ is an image of $P$. Increase $b$ in advance to exceed $m$, so this quotient has no large-prime part. The generator cosets may therefore be represented modulo $D(K_0)$ by their small projections alone. Choose any such small projection by solving the small congruences and adjoin those triples to $D(K_0)$. This gives the full image and enlarges the base coset by exactly the missing translations. In particular choices made in the greedy algorithm do not affect the answer.

The unconstrained count is now $|P||K_0|$. Multiply by the fraction of the enlarged determinant coset passing the constraints as in Section 2. Equivalently use the base-matching parameters and independent powers of the added generators. These again map onto the enlarged coset with constant fiber size.

If the input is unmarked and the list consists just of one intrinsically ordered flag, there is no permutation step. Section 5 gives a raw example of this kind.

## 4. Arithmetic and uniformity

All dimensions, extension degrees and input bit lengths here are measured in the explicit presentations. The proof uses polynomial-time [integer normal forms](https://doi.org/10.1137/0208040), linear algebra, and univariate factorization over finite fields. The following details explain the arithmetic requirement in the invocations of the earlier calculations.

1. Use compatible finite fields as in [Section 4 on field models](../TensorStabilizersByFlagsAndWeights/Selection.md). Construct prime-power towers by successive prime degrees, using the trace construction at the characteristic and adjoining roots of unity and extracting roots otherwise. Take tensor products of relatively prime degrees as needed. The projector operations in [Descent](../TensorDeterminantsBeyondTriangularLabels/Descent.md) involve composita of bounded numbers of individual fields, with descent after each step. One never builds a field containing all eigenvalues of the input simultaneously.
2. For an algebra of dimension $d$ over a field of characteristic $p\le d$ use [Rónyai's finite algebra algorithms](https://doi.org/10.1016/S0747-7171%2808%2980017-X) in their deterministic polynomial-in-$p$ form, as stated in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). For $p>d$ the radical is the kernel of the trace form $\operatorname{Tr}(L_{xy})$ on the left regular module. Indeed a composition series expresses this trace as the sum of the matrix traces over the simple quotient factors, each followed by the field trace to the base and multiplied by its positive column multiplicity at most $d$. The resulting pairing on the quotient is nondegenerate by separability, since all multiplicities survive in the field.
3. For the semisimple quotient, the explicit [matrix-unit construction, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Slices.md) uses factorization only, in addition to polynomial-time arithmetic. In brief, split the center into fields, then extract nontrivial idempotents by factoring minimal polynomials of nonscalars, passing to a smaller centralizer if a proper intermediate field is found. In a maximal field of degree equal to the matrix size the cited construction normalizes a Frobenius implementer by a norm preimage. Only primes dividing that degree require primary coordinates. This gives a singular difference from the identity, hence a proper idempotent by a linear generalized-inverse equation. Recursion on complementary corners and linking the primitive idempotents gives the matrix units. Semisimple sections through successive radical powers use linear lifting equations, soluble by separability.
4. For ordinary module comparisons on specified arrows use the endomorphism algebra of the sum of the two representations. The two projections are conjugate by a unit exactly when the summands are isomorphic. This is equivalent to equal ranks in every matrix factor of the semisimple quotient. Indeed lift a conjugating unit from the quotient. For the transported first projection $e$ and the second projection $f$, the element $fe+(1-f)(1-e)$ belongs to one plus the radical and intertwines $e$ with $f$. This yields the explicit isomorphism when one is needed.

For a field of size $Q$, a complete ordered factorization is uniquely verifiable by the product, degrees and multiplicities, monicity, strict sorting of the distinct factors and the test on each degree-$d$ candidate
$$
 u\mid X^{Q^d}-X,\qquad
 \gcd(u,X^{Q^{d/r}}-X)=1\quad(r\mid d\text{ prime}).
$$
These conditions follow from the subfields of finite fields. Use a fixed encoding, fixed order and deterministic choices from the list at every call. Hence a sequential run with guessed and verified lists has exactly one successful transcript, including when the computed answer is zero. This gives the total unambiguous function for matched inputs, returning zero on failed format or algebra checks. The unordered version has the analogous guarantee relative to ordinary TI on its stated domain.

For small characteristic one may solve $x^p=x$ over $\mathbb F_p$ in the quotient algebra of the polynomial. The solutions take arbitrary prime-field constants independently on its primary factors, by reduction to their residue fields and uniqueness through nilpotents. A basis thus separates the primary factors using gcds with the $p$ constants. Within a primary factor take $p$-th roots for zero derivative, and otherwise divide by the gcd with the derivative to find the irreducible base. For large characteristic one can use randomized splitting instead. After squarefree and distinct-degree separation by derivatives and Frobenius gcds, a uniform residue on the degree-$e$ part gives independent uniform entries over the field of size $Q^e$. In odd characteristic, raising to $(Q^e-1)/2$ and testing equality to one separates two distinct factors with probability bounded below by a constant. In characteristic two use the absolute trace. A gcd implements the split and the factorization is verified. This proves the running-time claims.

## 5. An unmarked family outside both one-flag hypotheses

Let $k$ have odd characteristic, let $m\ge6$ with $m\equiv2\pmod4$, and put $S=k[z]/(z^m)$. Write $v_i$ for the coefficient of $z^i$ in $v\in S$. Consider
$$
 V=S,\qquad X=S\oplus(k^2\otimes k^2),\qquad Y=S\oplus k^2,
 \qquad A(v)(x,u)=\big(vx,\ ((v_0,v_1)\otimes I_2)u\big).
$$
Allow independent changes of basis in all three modes. No flag or decomposition is supplied.

For the ordered arrows this is a sum of a regular multiplication representation $T$ and two copies of the evaluation representation $F$ from $k^2$ to $k$. Its endomorphism algebra $R$ has block form
$$
 R=\begin{pmatrix}S&0\\ H&M_2(k)\end{pmatrix},
 \qquad H=\operatorname{Hom}(T,F^{\oplus2}).
$$
Indeed an endomorphism of $T$ commutes with multiplication by $z$ by using the arrows $1,z$, and is multiplication by its value at the unit. An endomorphism of $F$ is scalar by the same two arrows. For $F\to T$ they force the input map to be $(a,0)$ and then the output vector $a$ to vanish. For $T\to F$ the output is a functional $\ell$ annihilating $z^2S$ and the input map is $x\mapsto(\ell(x),\ell(zx))$. Conversely every such pair intertwines the arrows.

Thus $\mathfrak r=\operatorname{rad} R$ has diagonal $zS,0$ and lower block $H$. Its $j$-th power has diagonal $z^j S,0$ and lower block $Hz^{j-1}$ for $j\ge1$. On the input mode the latter block vanishes for $j\ge3$. Therefore
$$
 \{v:A(v)\mathfrak r^j X=0\}=z^{m-j}S\qquad(1\le j\le m).
$$
In fact the first summand requires the inclusion in the right side, and for $j=1,2$ this already kills the evaluation arrows. These spaces, with zero adjoined, give an intrinsic complete flag. The construction uses the ordered-arrow algebra, which is unchanged by reindexing the arrows invertibly and transformed by conjugation in the two matrix modes. Consequently it works in arbitrary bases, and every ordinary transporter respects the flag. In comparing such a source with any target one may reject if the same construction fails to yield the required flag dimensions.

Both hypotheses of the earlier [one-flag theorem](../DeterminantsAndTensorCancellation/OneFlag.md) fail. Write $a'=(m+4)/2$, $b'=(m+2)/2$. In every square blow-up by matrices of size $a'd$ by $b'd$, a subspace of dimension $4b'd$ maps into dimension $2a'd<4b'd$. Hence full noncommutative rank fails. Every ordered automorphism has a square determinant on $X$, since the regular block contributes an $m$-th power and the repeated evaluation block contributes a square. The required correction would include $c^{a'}$ for a nonsquare $c$, impossible because $a'$ is odd.

There is a genuine special-linear distinction even with arbitrary label changes. For every ordinary automorphism,
$$
 \det g/\det f\in(k^\times)^2 .
$$
To see this, the projection onto $F^{\oplus2}$ is carried by conjugation to an idempotent of $R$ with the same reduction modulo $\mathfrak r$, since $k$ and $M_2(k)$ are distinct simple factors. Its diagonal blocks must be zero and the identity by idempotence. Hence its image is still the evaluation summand. On the regular quotient write $g_T,h_T$ for the induced maps. Then
$$
 h_T(vx)=f(v)g_T(x),\qquad
 g_T(x)=f(x)g_T(1)/f(1).
$$
The two constant factors are units by surjectivity of $h_T$ on setting one argument to $1$. Thus $\det g_T/\det f$ is an $m$-th power. On the evaluation summand, writing $C$ for the map induced by $f$ on $S/z^2S$ and $h_F$ for the output map, the input map is $C^{-t}\otimes h_F$ by the evaluation equations. Its determinant is a square. Multiplying the two contributions proves the assertion. In particular a change on $X$ alone of nonsquare determinant gives ordinary equivalence without special-linear equivalence.
