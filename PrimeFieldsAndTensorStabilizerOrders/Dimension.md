# Jets, stabilizer dimensions and Frobenius on selected modules

## 1. Results

Use a dense three-tensor over $k=\mathbb F_q$ with positive named dimensions $n_i$, $n=\sum_i n_i$, $a=\sum_i n_i^2$, $p=\operatorname{char} k$, and input bit length $N$. Write $\mathcal H$ for its ordinary or special-linear stabilizer scheme. Put
$$
   G=(\mathcal H_{\bar k,\mathrm{red}})^\circ,\quad
   d=\dim G,\quad \Gamma=\pi_0(\mathcal H_{\bar k}),\quad
   C(\mathcal H)=|\Gamma^F|,
$$
where $F$ is Frobenius. Let $C(T)$ denote this last quantity for the **ordinary** stabilizer.

**Theorem 1.** For $j\ge1$, let $r_j$ be the dimension of the space of first coefficients of based jets of $\mathcal H$ through degree $p^j-1$. For every $s\ge1$,
$$
              |\Gamma|\,p^{\sum_{j=1}^s(r_j-d)}
          \ \le\
   \begin{cases}
               3^{a-d} & \text{ordinary},\\
               n_1 n_2 n_3\,3^{a-3-d} & \text{special-linear}.
   \end{cases}                                                     \tag{1}
$$
The ranks are deterministic polynomial-time data when $p^s$ is polynomial in $N$. Without a hypothesis on characteristic this gives a deterministic interval for $d$ of length $O(1+a/\log(2+N))$. Moreover a list containing $\lfloor\log_2|\mathcal H(k)|\rfloor$ can be computed deterministically in polynomial time with length
$$
        O\left(\min\left\{a\log q,\ a+\frac{a^2}{\log(2+N)}\right\}\right).
                                                                    \tag{2}
$$
With the [full-order record result](../TensorUniqueMaxima/FullOrder.md), its frame arguments and structural dependencies, (2) bounds the numbers of smart Unique-SAT queries and globally unambiguous alternating blocks for either answer to comparison. The numerical results in (1) and (2) do not require that record result.

The second result gives a reduction to the **fixed component count alone**, on a domain specified below. Connected symmetry on two slots suffices to specify the domain. The third slot can be arbitrary.

**Theorem 2.** Suppose positive rational estimates of $C(Z)$ are in $\mathsf{FUP}$ to a factor
$$
                    2^{(\sum_i\dim Z_i)^{1-\epsilon}}
$$
in either direction for some fixed $0<\epsilon<1$, with $Z_i$ the three spaces of the queried tensor. It suffices to have the estimates on concise ordinary tensors with at most two distinct rational indecomposable types, in arbitrary bases.

* Ordinary comparison belongs to $\mathsf{UP}\cap\mathsf{coUP}$ on all inputs.
* On the two-slot domain of Section 3, the geometric dimension of the ordinary stabilizer is computable with one polynomial-time transcript. No stabilizer dimension, local exponent or smoothness information is needed. This part is independent of the maximum-certificate results.
* On this same domain the rational ordinary stabilizer order is in $\mathsf{FUP}$ and comparison with arbitrary simultaneous determinant prescriptions belongs to $\mathsf{UP}\cap\mathsf{coUP}$, using also the full-order and [successive determinant results](../DisconnectedStabilizersAndTensorComparison/counting.md). Thus this includes special-linear comparison.

The two-slot criterion concerns only the source. Intrinsic test versions use rejection on failed tests. Promised versions are promise results. The approximation hypothesis remains an assumption. The principal step is to force rationality on selected **quotient actions** while leaving an entire algebraic kernel in place. That kernel can be nonsmooth, disconnected, of unknown dimension and of arbitrarily large order.

## 2. Proof of the jet estimate

Work first over $\Omega=\bar k$. A based jet through degree $m$ is an $\Omega[t]/(t^{m+1})$ point reducing to the identity. First coefficients add on multiplication and scale by parameter substitution, so they form a linear space. This space descends to $k$. In fact rational jets give all its rational vectors. At each positive order the choices of a liftable jet through the preceding order and the choices of its lifts can be computed by the following elementary procedure.

Take a generating list over $k$ in order of increasing first nonzero degree after subtraction of the identity, with leading matrices independent over $\mathbb F_p$ within each degree. At degree one use a prime-field basis of the linearized equations. For extension from $m-1$ to $m$, lift by a zero coefficient and take the errors in the equations modulo the image of the differential at the identity. This gives an additive map because all lower errors vanish and each matrix reduces to the identity. Include determinant equations in this assertion, treating determinants as one-dimensional actions. The kernel consists exactly of liftable jets. From last generator to first, keep a generator corrected by powers of later ones precisely when its error is in the span of the later errors. The corrected generators have zero error, and their leading independence can be seen by triangularity on each degree. Products in the fixed order with individual exponents in $[0,p-1]$ give distinct elements by first differences. Their number equals the order of the kernel, by the rank of the error map. Solve the differential equations to lift them, and append a basis of the top-degree kernel. This is the [jet algorithm of Tori, Section 1](../UnambiguousTensorIsomorphismAndStabilizerCertificates/Tori.md).

For the descent assertion, the truncation kernel **inside the group of jets of a given final length** has a filtration by congruence subgroups whose reduced successive images are vector groups. Indeed in degree $i$ all first nonzero coefficients are closed under addition and multiplication by $\lambda^i$ by substitution, giving an $\Omega$-linear space. These are images of algebraic group morphisms, hence closed. The congruence subgroups are connected by descending induction since the top kernel is trivial and each quotient image is connected. Explicitly the images of the finitely many components are translates of the image of the identity component, so the latter already surjects onto a connected image. Then a connected kernel forces just one component. Thus any rational first coefficient lifts by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) on the connected reduced kernel. We have $r_j\ge d$ by smoothness of the reduction. The preceding algorithm therefore computes the claimed geometric ranks over the base field.

Choose a tangent basis of the first image adapted to the descending spaces for $j=1,\ldots,s$. For each vector $v$ take a jet of length $p^{e_v}-1$, where $e_v$ is its last index of membership in this list. Multiply these jets in separate variables, then translate to any chosen geometric point $x$. The resulting local homomorphism is onto
$$
           \mathcal O_{\mathcal H_\Omega,x}\longrightarrow
           B=\Omega[t_v:v]/(t_v^{p^{e_v}}:v).
$$
Indeed the chosen tangent vectors are independent, so the induced map on cotangent spaces is onto. Products then span successive ideal quotients and the target maximal ideal is nilpotent. In particular $\dim_\Omega B=p^{\sum_j r_j}$. Every element of its maximal ideal has $p^s$-th power zero.

Cut by $d$ generic affine hyperplanes in the ambient matrix entries. They meet each irreducible component in a nonempty finite set in the invertible locus, by general linear projection or by projective closure and avoidance of the lower-dimensional boundary. The components are disjoint translates. At a cut point the quotient of $B$ by the $d$ cut equations still has dimension at least
$$
                           p^{\sum_j r_j-sd}.
$$
In fact at each cut, multiplication by the equation on the current quotient has nilpotence index at most $p^s$. The dimension of its cokernel is at least the current dimension divided by $p^s$, by Jordan blocks. Thus the local **length** of the cut on the stabilizer is at least this large.

For clarity, the upper bound by Bézout applies with these lengths. Start on the invertible open set with the ambient general or special linear group, smooth of dimension $a$ or $a-3$ and of closure degree at most one or $n_1n_2n_3$, respectively. Take the $d$ cuts, and then as many generic linear combinations of the tensor equations as the remaining dimension. At each step no positive-dimensional component in this open set is contained in all the tensor equations, by the finite intersection property. The combinations can therefore cut properly there. These are hypersurfaces of degree at most three. Successive proper intersections multiply the degree bound by at most their respective degrees, by projective hypersurface Bézout on the component closures and discarding contributions at the boundary. At each final point the ambient space is smooth and the system is a local complete intersection. Its intersection multiplicity is the local length, by the regular sequence formula for [proper intersections](https://stacks.math.columbia.edu/tag/0AZL). Imposing the remaining tensor equations can only lower that length. Summing the lower bound over one point per component proves (1).

For $p\le n$ choose $s$ least with $p^s\ge 2+N$. From (1),
$$
                 0\le r_s-d\le \frac{a\log 3+3\log n}{s\log p}.
$$
Enumerate the resulting dimension candidates. For each, use
$$
 (1-1/q)^n\le |\mathcal H(k)|/(C(\mathcal H)q^d)
                   \le (1+1/q)^n n!
$$
from [Tensor stabilizers, Section 6](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md). With (1) there are $O(a)$ possible dyadic bins for each dimension. For $p>n$ use the deterministic dimension algorithm and shorter list of [that theorem](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md). Intersect with the ambient list. This proves (2). Filtering the records by the resulting list and trying levels downwards gives the smart bound, since a proper divisor is at most half the true order. The same list works for the alternating game by the cited Section 6. The argument never ranks the leading coefficients of two order polynomials by divisibility.

## 3. The two-slot domain

Take the smallest supporting spaces first, given by the spans of the contractions on the other slots. This leaves a concise tensor unless zero. On returning to the original format a support of dimension $b$ in dimension $a'$ contributes
$$
                  q^{b(a'-b)}|\mathrm{GL}_{a'-b}(k)|
$$
to the ordinary order and $(a'-b)a'$ to the dimension, by upper triangular extension, including the zero case. Ordinary comparison is preserved after testing support dimensions.

In two chosen slots give flags and decompose each grade into an ordered sum of spaces
$$
           W \cong D_1\otimes_E\cdots\otimes_E D_l
$$
by given linear isomorphisms, where $E/k$ may be a different finite extension on each summand. A single factor over $k$ is allowed. Discard zero summands. All data are rational of polynomial explicit size. We require the following.

1. The connected geometric stabilizer preserves the flags and their grade summands. On each summand it acts $E$-linearly after extension of scalars, preserving each displayed factor algebra $\operatorname{End}_E(D_i)$ acting there, by conjugation.
2. For a fixed constant $A$, on each individual factor of dimension $b$ **over $E$**,
$$
                         \binom{b+p-1}{p}\le (2+N)^A .                \tag{3}
$$

We allow such data to be returned by a unique polynomial-time computation on the source, or to be supplied with the indicated promises. The full rational stabilizer can move this entire system. There is no marking compatibility assumption on comparisons. No numerical bound is used on the third slot.

One can also include, without either test, the domains where the ordinary stabilizer dimension is available directly, for instance $p>n$ by [Alternatives, Theorem 1](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md). We use this case separately below. Thus all constructions using (3) may assume $p\le n$.

**An intrinsic test.** Here is a way to obtain the data without a promise or a supplied flag. Use the Lie algebra of the ordinary stabilizer scheme, computed by the first derivative of the tensor equations. On each of the two spaces take the associative algebra $R$ generated by the projected Lie matrices and identity. Use the powers of its radical on the space as a flag. On each grade split by the central primitive idempotents of $R/\operatorname{rad}R$. A factor $\mathrm{Mat}_b(E)$ acting on a nonzero summand with multiplicity $m$ gives exactly
$$
                             E^b\otimes_E E^m
$$
by taking the first matrix-unit corner and transporting it with the other matrix units. Check (3) for $b$ and $m$ separately. There is no check of (3) for $bm$ or for $[E:k]bm$.

Indeed the geometric stabilizer normalizes the projected Lie algebra, the generated algebra and its radical. Finite fields are perfect, so the radical commutes with scalar extension. The connected group acts trivially on the finite set of geometric central primitive idempotents, hence trivially on the entire semisimple center. The first factor algebra on each summand is preserved and the second is its commutant in the $E$-linear endomorphisms. Thus condition 1 holds. The computations are deterministic for $p\le n$ by the radical and matrix unit algorithms of [Matrix factors, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Matrix.md) and [Projective generators, Section 2](../UnambiguousTensorComparisonBySliceAlgebras/Slices.md). Use the regular module to compute the radical. Try all three choices of two slots in fixed order. This gives an explicit test. Another valid test uses any one of the successive jet tangent spaces in Section 2 instead of the first Lie algebra, by conjugation invariance.

For fixed characteristic one can always take the trivial flags and a single factor per slot, since (3) then holds for a suitable fixed $A$. For varying $p$, (3) includes, for example, both ranks and primes of order $\log(2+N)$ simultaneously by the binomial bound $2^{b+p-1}$. The matrix factors, multiplicities and extension degrees are charged separately.

## 4. The component quotient

Fix data as above. All groups in this section can be taken with reduced geometric structure. Let $H$ be the ordinary stabilizer of the concise tensor, and let $H'$ be its subgroup preserving the flags and summands, acting $E$-linearly there and normalizing each indicated factor algebra. Since $G\subseteq H'$, the two identity components coincide. Write $K$ for the subgroup acting as identity on both sets of grades. It lies in $H'$.

Replace $H'$ by a group $L$ also recording invertible $E$-linear factor maps on each $D_i$ inducing the given maps on the grade summands. The map $L\to H'$ is surjective geometrically, with kernel
$$
                      B=\prod_W
                    (\operatorname{Res}_{E/k}\mathbb G_m)^{l-1}.
$$
To see this, split $E$ geometrically. In each field coordinate, conjugation on each full matrix factor is inner, so divide the given map by a tensor product of implementing matrices. What remains commutes with the full endomorphism algebra and is scalar. Absorb this scalar in one factor. The only ambiguity is changing the factors by scalars with product one. In particular $B$ is a connected torus and the map on rational points is surjective by Lang. This remains true after any finite extension of $k$, with the corresponding split or partially split algebra.

In $L$ impose the condition that **all factor maps have their matrix entries in $k$** in the original underlying $k$-bases. Denote this algebraic subgroup by $P$. Its rational points are precisely $L(k)$. Its image on the factors is finite geometrically, and the kernel there is $K$ since trivial factors give trivial grades. Consequently $P^\circ=K^\circ$. Twice applying Lang gives
$$
 \boxed{\displaystyle
      |H(k)|=
       \frac{C(H)}{C(H')}\,
       \frac{C(P)}{C(K)}\,
       \frac{|K(k)|}{|B(k)|}.}                                    \tag{4}
$$
The factor $C(H')$ can equally well be read as $C(L)$, since a surjection with connected kernel identifies component groups. Indeed its identity component maps onto the identity component by considering the finitely many translates, and the whole kernel is in the identity component. All four fixed-component numbers here can be evaluated on ordinary tensors.

**The triangular order in (4).** Inject the dual of the third slot by flattening into the product of the first two. The action on it is forced by the subspace image. Thus $K(k)$ is precisely the subgroup in the product of two flag unitriangular groups preserving a specified subspace of the tensor product. The [subspace argument of Free Mode, Lemma 1](../UnambiguousTensorComparisonBySliceAlgebras/FreeMode.md) is especially simple here. Order the grade pairs lexicographically and use lower triangular conventions. Take the leading subspaces of the given subspace in each successive block and use fixed complements. The subspace is a graph of strictly lower blocks from these leading spaces to the complements. On the stabilizer of the earlier graph entries ordered by increasing distance below the diagonal, the displacement in the next entry is additive. Indeed for a triangular transformation $g$ the new graph is the complement projection of $g(I+F)$ times the inverse leading projection, where $F$ is the graph matrix. The latter projection is lower unitriangular. In the transformed entry the old entry occurs with coefficient one and all other terms use shorter distances. Composition gives the assertion.

Start with elementary strict triangular generators using a prime-field basis. Taking kernels of these additive displacements uses the same ordered generator elimination as for jets, with leading positions now triangular entries in order of increasing distance. In more detail, keep independent successive leading pivots over the prime field, correcting a generator by later ones precisely when its displacement is in their span. Distinct ordered products with exponents below $p$ and the index of the displacement image prove that the kernel is exhausted. Thus the algorithm returns $|K(k)|$ deterministically in polynomial time, without a field-size bound. The order of $B(k)$ is just the product of $(|E|-1)^{l-1}$ over summands.

## 5. Encoding rationality only where needed

We explain the polynomial size in (4). Use diagrams of vector spaces, ordered linear and bilinear maps, a distinguished line with multiplication, duals forced by evaluation and tensor products forced by universal multiplication. Include the tensor as a selected vector in its tensor product. For the flags use inclusions and quotient maps and include the summand injections. For $L$ include the factor spaces with the linear maps for multiplication by a basis of $E$ and the indicated tensor product decompositions over $E$, imposed by balanced bilinear products. This realizes $L$ with no additional free maps. For $K$ instead fix the grades pointwise by all their basis vectors. For $P$ add the following to the diagram for $L$.

On a factor $D$ of dimension $b$ over $E$, take its $p$-th symmetric power **over $E$** using the ordered multiplications
$$
       D\otimes_k\operatorname{Sym}^{j-1}_E D
                   \longrightarrow \operatorname{Sym}^j_E D,
                           \qquad 2\le j\le p .
$$
These are bilinear maps of $k$-spaces. Their values span the targets, so every action is forced. They can be written on sorted monomials with coefficients from an $E$ basis. Condition (3) bounds all these dimensions after multiplication by $[E:k]$. In particular the full $p$-fold tensor power is never required.

Write $q=p^f$. Use copies of the factor with coefficient data twisted successively by $p$-powers in the underlying $k$-bases. On each copy impose the corresponding scalar multiplications and symmetric products. From the next twisted copy into the current symmetric power include the $k$-linear map sending the next basis vectors to the $p$-th powers of the current ones. This map is injective. Indeed on splitting $E$ over the closure, the $p$-power map on vectors into the symmetric power acts coordinatewise by Frobenius on a basis of each field block, followed by inclusion of the pure powers. It is injective as a semilinear map and hence injective after linearizing on the Frobenius twist.

By the binomial identity the next matrix must equal the entrywise $p$-power of the preceding matrix. Conversely this matrix works on all the twisted data. Identify the last copy with the first after $f$ steps. This gives exactly rationality of the first matrix. Over an extension field $k'$ of size $Q$ repeat the construction for $Q$ using the scalar algebras $E\otimes_k k'$, still finite étale. The same proof and dimension bounds apply. One may also factor these algebras first and use the separate field blocks.

To pass from diagrams to single ordinary tensors use [the typed block construction, Sections 3–4 and 6](../DisconnectedStabilizersAndTensorComparison/matrix.md). Only its ordinary part is needed. To specify the applicable form, dual partners can be added by evaluation. Use equal large sizes of the left and right vertex lists by adding anchor lines, the chorded even cycle and separated reserved positions of its Section 6. No target determinant dimensions or padding are needed. The private duplicate input positions for each multiplication and the identification links encode precisely the diagram equations after removal of the two anchor scalars. The recovery by edge rectangles in Section 4 uses no constant-group hypothesis on the diagram. It gives the diagram automorphisms times two free nonzero scalars. For (4) it suffices to have the isomorphism on reduced geometric varieties, since extracting block matrices and dividing by nonzero anchor entries are regular there. Thus the two extra scalar factors leave the fixed component count unchanged. This use of the block construction involves no characteristic-dependent tensor power other than the balanced symmetric products already described.

## 6. Recovering the dimension and the base order

By [the fixed-component amplification argument, Theorem 4](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md), the hypothesis of Theorem 2 gives ordinary comparison on all inputs as well as estimates of $C$ on arbitrary ordinary tensors within $17/16$ in either direction. We recall the two steps. For rational indecomposables $X,Y$ of matching format the statistic
$$
        \frac{C(X^{\oplus r}\oplus Y^{\oplus r})^2}
        {C(X^{\oplus 2r}) C(Y^{\oplus 2r})}
$$
is one on equivalence and $\binom{2r}r^{-2}$ otherwise. This is the [three-estimate identity](../TensorIsomorphismOneCoefficient/Amplification.md) using multiplicativity of the identity-component orders and the usual permutation factors on rational summands. A polynomial $r$ makes the alternatives disjoint under the assumed errors. Compare the rational blocks recovered by the centroid. To estimate each individual component count to a factor $1+1/\operatorname{poly}(N)$ use the $r$-th root after dividing out $r!$ in a pure power, increasing $r$ polynomially. Multiplication with the now known permutation factors gives the claimed constant precision. This procedure has one transcript also over the explicit extensions below.

Choose a prime extension of cardinality $Q$ as in [single-extension descent](Base.md), with
$$
                    Q> 32\,(3^a n^3) n!\, 2^{2n}.
$$
Only a polynomial lower bound on its degree is imposed. The single-extension construction uses polynomial space for the field coordinates and has one polynomial-time arithmetic transcript.

For the two-slot domain with $p\le n$, use (4) **over that extension**, constructing all rationality constraints afresh for the extension. Write $b$ for the order there. The four approximations give a number $b_*$ with
$$
                  (17/16)^{-4}\le b_*/b\le (17/16)^4 .
$$
We compute the dimension without any full-order record. Indeed
$$
                 \tfrac12\,2^{-n} Q^d
                  \le b_*\le 2\,(3^a n^3)2^n n!\,Q^d
$$
by Section 2. These intervals are disjoint by the choice of $Q$. Enumerating dimensions and checking rational inequalities recovers $d$. For $p>n$ simply use the deterministic dimension calculation already cited. This proves the dimension conclusion.

The interval for the order $b$ based on $b_*$ has endpoint ratio $(17/16)^8<2$. A full-order record is therefore forced by requiring the order label in that interval, since no proper divisor can lie there with the true order. If one has exact $C$ on ordinary tensors, (4) computes the order directly for $p\le n$ on the two-slot domain without any record. For $p>n$ use the available dimension and one $17/16$ estimate of $C$ with the narrow point-count interval in [Alternatives, Section 6](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md), again of ratio less than two for this $Q$.

Recover the exact base order by [Base, Theorem 1](Base.md). With approximate counts and the two-slot data one could equally force the record over $k$ directly by (4). The extension is useful for the dimension and for covering the separate large-characteristic case in the same argument. Adjust for supports. If ordinary comparison fails, stop with the negative answer to any further prescriptions. Otherwise impose the determinant conditions successively by [Alternatives, Corollary 3 and its last paragraph](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md). At each step the known homogeneous order permits computing the order $s$ of the next character image. The $s$-th power of that character takes one common value on the current coset, detected with the same homogeneous order. The requested value is attainable exactly when its $s$-th power agrees. This handles both decisions and completes Theorem 2.

## 7. A characteristic-free dimension test without the approximation hypothesis

There is an independent conclusion when the intrinsic test of Section 3 gives field lines. It need not distinguish the lines individually under the full rational stabilizer.

**Theorem 3.** Take a concise source. Require on the two slots of the intrinsic test that every nonzero summand has both $b=1$ and $m=1$ over its indicated field. Arbitrarily many summands can have the same dimensions and fields. The following conclusions hold.

* The geometric dimensions of both ordinary and special-linear stabilizers of the concise source are in $\mathsf{FUP}$, without a component-count assumption, deterministically at polynomially bounded characteristic.
* With the permutation subgroup score theorem, comparison in either action, including either decision, takes at most
$$
                 O(n)
$$
smart Unique-SAT queries or globally unambiguous alternating blocks. This part uses no full-order record theorem for tensors. The source can be compared against any target. The bound works also with arbitrary simultaneous determinant products and prescribed values for comparison.

Here one can run the Lie test at arbitrary characteristic using the factorization conventions of [Two filtrations](../UnambiguousTensorComparisonBySliceAlgebras/Weights.md). For higher jets use only polynomially bounded lengths. As a language one can reject failed tests. For this use of a test with a unique transcript, include the transcript in the level verifications below, or equivalently give a single dummy record at level zero on failure.

**Proof.** Work with the concise source in either homogeneous group. Within every grade the geometric primitive idempotents of the semisimple algebra now give a set of lines permuted by every automorphism. Indeed the flags and the action of the algebra on the grades are transported by conjugation. The total number of these lines on the two slots is at most $n$. The connected group fixes every line.

Over the base field refine each grade by ordering its field summands. Let $L$ be the group preserving the refined flags and acting by field multipliers on the refined grades, with no field twists. Within the actual stabilizer this is precisely the kernel of the permutation action on the geometric lines. To see this, the stabilizer acts monomially on the original grade after splitting the fields. Preservation of the refined flag forces every successive set of conjugate lines to be preserved, and field multiplication fixes each of these lines. Conversely a map fixing each line acts by scalars there, and Frobenius equivariance is exactly descent to field multiplication. Apply the same construction over any finite extension by splitting the corresponding étale algebras there.

The exact order $l$ of this kernel is available by [Two filtrations, Theorem 1](../UnambiguousTensorComparisonBySliceAlgebras/Weights.md), with the third slot completely free. Use dual flags when converting slots to the bilinear convention. This gives one polynomial transcript and is deterministic for polynomially bounded characteristic. Over the large extension of Section 6 the kernel lies between the full stabilizer and its identity component. Thus its order is between $2^{-n}Q^d$ and $(3^a n^3)2^n n!Q^d$ in the ordinary or special-linear case. The separated intervals recover $d$. Here the bound on fixed components is that of the **full** stabilizer, since the kernel contains its identity component. In the polynomial-characteristic range use deterministic finite field construction and factorization as in [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md).

For the query bound redo the same intrinsic construction on the target, at the **same jet length and in the same slots**. No choice of a successful trial on that side is needed. The spaces in the construction are functorial under comparison, including the unordered primitive summands, so any incompatible dimensions exclude comparison. Label the geometric lines by their respective occurrences on the successive grades. A comparison induces an actual bijection of the line sets commuting with Frobenius. This accounts for all lines on the two slots, even when distinct grades use the same field.

For any specified bijection one can test feasibility with one arithmetic transcript, including all the determinant equations. Reject unless it respects slots and the original grade indices and matches Frobenius orbits with their cyclic ordering. Order the corresponding field summands on the target by their preimages in the chosen source order. Each matched orbit prescribes one twist in the field coordinates, using common models separately by degree. Indeed a rational map between the two field lines carrying each geometric line to its specified mate is precisely a field multiplier followed by the indicated Frobenius power, by splitting the fields and imposing descent on the diagonal entries. Use [Two filtrations, Theorem 1](../UnambiguousTensorComparisonBySliceAlgebras/Weights.md) between the refined flags with these prescribed twists. Although this permits triangular terms between successive pieces of a single old grade, the original tensor equation forces a monomial map on that old grade. Preservation of the ordered refinements then leaves only the indicated permutation. Thus this test is exact. The orbit fields need not have a small common extension.

Let $\Pi$ be the permutation image of the homogeneous source group including the determinant restrictions. The feasible comparison bijections are empty or a single coset $\phi\Pi$. Test generators of a guessed subgroup $\Pi'\le\Pi$ by the preceding feasibility test in the homogeneous problem. Use the canonical permutation tables and least-coset test of [Games, Section 2](../TensorUniqueMaxima/Games.md). In detail, tables use the successive point stabilizers in a fixed order with lexicographically least representatives of their cosets, recomputed by permutation group operations from the generated group. There is exactly one table per subgroup. Attach one feasible comparison bijection, requiring it to be lexicographically least in its coset modulo $\Pi'$. The minimum can be checked greedily, one image at a time by orbits of the remaining point stabilizers. There is no guess of the linear maps.

Use the [permutation subgroup score, Theorem 1](../GraphAndTensorIsomorphismRecovery/Recovery.md), a polynomial-time integer invariant strictly increasing on proper inclusions and lying between zero and $\lfloor(3n-1)/2\rfloor$ on subgroups of $S_n$. At the full image the table is unique, as is the least comparison bijection if there is one. All arithmetic certificates accompanying that table and bijection are unique. On negatives no table can attach a feasible comparison. For smart queries try the tables with attachments by descending score. For the game give each table a bit, requiring the attachment exactly for bit one, and add the bit to the score. The optimum remains unique and gives the true bit. On the first move require the desired bit, and then challenge by arbitrary strictly higher scores. Any move below optimum allows a winning reply by the optimum. Thus wherever a winning move exists it is unique, also for prefixes of moves. Both bounds are linear. $\square$

For example this test permits full permutation groups on arbitrarily many lines in every characteristic. On $\sum_{i=1}^m e_i\otimes e_i\otimes e_i$ the first-order equations kill all off-diagonal entries, since their tensor positions have exactly two equal indices. For each index the three diagonal entries sum to zero. Each projected algebra is the entire diagonal algebra, so the grades give separate field lines. The ordinary automorphism group contains every simultaneous permutation.

The component estimate in Theorem 2 is a sufficient hypothesis. Its quotient calculation removes the need for a separate dimension input on that domain. Neither this calculation nor the unconditional jet bound establishes unrestricted two-sided unambiguity.
