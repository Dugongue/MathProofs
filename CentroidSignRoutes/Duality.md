# Determinant transfer through intrinsic subquotients and duality

The problem is to recognize a prescribed sign of an isomorphism between raw, based multiplication tables over F = F3. Taking opposite signs on the same table tests for odd self-automorphisms. Taking sign +1 tests relative orientation on the promise of ordinary isomorphism and all-even self-automorphisms. For a scalar-residue commutative local ring D with radical J and J³ = 0, put V = J/J², W = J², and write b for the surjective symmetric multiplication bimap V × V → W. The character to compute is det(g_V)det(g_W), calibrated in the raw input frames. A choice of lifts to J changes the isomorphism only by a determinant-one shear. Thus a signed bimap test solves the ring test.

## Five routes and their closest precedents

| Route | What the prior method supplies | Result here and remaining scope |
| --- | --- | --- |
| 1. Detect an intrinsic thin quotient by a multiplication-rank gap, then pair tangent and output directions | Efficient characteristic refinements for group tensors use adjoints and filters. Bounded-rank matrix-space theory supplies compression models, with field-size qualifications in some results. Our earlier principal-ideal test used Jordan factors of a characteristic endomorphism. [Maglione](https://arxiv.org/abs/1607.01344) · [Atkinson](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A2F2D9825F53DD6601C3A15DEFED391E/S144678870001795Xa.pdf/primitive_spaces_of_matrices_of_bounded_rank.pdf) | Theorem 1 recognizes a different, rank-defined filtration from the raw table and proves sign cancellation across it. General bimaps need not have the stated rank gap. |
| 2. Split the adjoint into exchanged idempotents and use only mixed products | Adjoint duality is a published bimap construction. The prior project’s Hermitian-quotient reduction uses a field with nontrivial involution in the adjoint center. [Wilson](https://arxiv.org/abs/1007.4329) | Theorem 2 treats the split involution F × F. It tracks the determinant of exchanging the two factors and needs only the mixed relation space. An arbitrary bimap need not have this adjoint. |
| 3. Pair complementary grades over a higher-dimensional socle | Macaulay duality and inverse systems describe Artinian level algebras and their Gorenstein quotients. The prior project used a one-dimensional socle for Gorenstein annihilator cancellation. [Iarrobino](https://arxiv.org/abs/math/0412361) | Theorem 3 gives a sign reduction for odd socle type, allowing non-Gorenstein rings. Odd socle degree excludes the general cube-zero hard case. |
| 4. Transfer the sign through an internal-degree Koszul strand | Determinant functors transfer alternating determinants through homology. The prior complete-intersection result uses the full Koszul Euler product and the very special Koszul homology of complete intersections. Work on compressed resolutions supplies comparisons but does not make Betti cancellations automatic. [Knudsen–Mumford](https://www.dam.brown.edu/people/mumford/alg_geom/papers/1976b--DetDiv%2BKnudsenSequel-GT.pdf) · [Migliore, Miró-Roig, and Nagel](https://arxiv.org/abs/math/0403045) | Theorem 4 uses a single fixed strand of an arbitrary cube-zero ring. Its logarithmic homology-width hypothesis is directly checkable. Arbitrary rings need not pass it. |
| 5. Embed into a Gorenstein algebra while retaining the sign in a marked quotient | Trivial extension by the dual is the classical Gorenstein idealization. For the evident lift of f to D ⊕ D*, the product of the two determinants is 1. [Fossum](https://doi.org/10.1090/S0002-9939-1973-0318139-1) | One would need an additional intrinsic subquotient carrying the sign or a different sign-preserving extension. The standard doubling identity gives no general signed query. |

The primary literature search covered these five mechanisms and the bounded tensor-system compiler. The canonical project and Mathlib source search covered adjoint idempotents, exact-sequence determinant characters, socle pairings, and Koszul homology. The federated DAG search returned historical checked types for the order of a character forced by a twist intertwiner in TISLHolonomyCarrierBound and source hits for determinant and Koszul infrastructure. The directly relevant previous project material was the written Hermitian quotient, relation spaces, principal ideals, Gorenstein, and complete-intersection proofs. Historical checks and source hits do not certify the present reductions. I found no exact statement for the four sufficient reductions below in the sources examined. Publication priority remains unverified.

## Common sign compiler

All tensor systems below retain the original multiplication or bimap and enough inclusion, quotient, evaluation, or multiplication maps to force the action on each auxiliary space. The polynomial dimension of a small volume factor follows by constructing the full exterior algebra of an O(log M)-dimensional space, where M is the explicit input size. Its degree-one inclusion and all exterior multiplication determine the action on its top exterior line. To combine a fixed number of sign factors, use one-dimensional tensor products via bilinear maps and mark the resulting line with a specified nonzero volume at each endpoint. In F3 each nonzero determinant equals its inverse, so dual lines and signs have the same scalar. A zero-dimensional factor uses the trivial line. Whenever several bases are used, the ratio of the source and target changes of frame is computed by Gaussian elimination. The signs from these frame changes are incorporated by selecting the target marked volume.

Every system used below has a fixed number of linear, bilinear, and vector tensors for fixed structural parameters, so it compiles to one ordinary ternary TI pair with polynomial size. This is the tensor-system theorem of [Grochow, Qiao, Tang, and Zhang, Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). Mismatched intrinsic dimensions can return a fixed ordinary NO instance.

## Theorem 1. Sign cancellation from a raw multiplication-rank gap

Fix an odd positive integer k. Let r(v) = rank(b(v,−)). Suppose a codimension-k subspace Y of V satisfies the following check. Put C = span(b(Y,Y)), L = V/Y, and B = W/C. For every nonzero ℓ in L, the map Y → B given by y ↦ b(v,y) mod C for a lift v of ℓ has rank greater than dim C + k. The map is independent of the lift. Let K and E be the kernel and cokernel of the induced linear map L ⊗ Y → B. If dim K + dim C + dim E = O(log M), the prescribed-sign isomorphism problem on this class reduces to one ordinary TI comparison. No chosen Y is supplied with the input.

**Proof of raw recognition.** For every y in Y, the image of b(y,−) on Y lies in C, and extending the domain from Y to V increases rank by at most k. Thus r(y) ≤ dim C + k. Every vector outside Y has larger rank by the check. This proves that Y is exactly the rank sublevel set at the stated threshold. Any two sublevel sets at different thresholds are nested. Two qualifying codimension-k subspaces therefore agree.

Enumerate the vectors supported on at most k + 1 elements of the given V basis. For every rank threshold, form the span of the surviving vectors and keep only candidates of codimension k, then verify the check on the 3^k − 1 nonzero classes of V/Y. This finds the desired Y. In fact take k of the given basis vectors mapping to a quotient basis. Subtracting their linear combinations from each remaining basis vector gives a spanning set of Y with support at most k + 1. Thus for fixed k the entire recognition is polynomial. Verification proves Y is intrinsic on all accepted inputs.

**Proof of sign transfer.** Write U for the image of L ⊗ Y → B. Natural short exact sequences give, in coherent frames,
\[
\begin{aligned}
\det g_V&=\det g_Y\det g_L,\\
\det g_W&=\det g_C\det g_U\det g_E,\\
\det g_U&=(\det g_L)^{\dim Y}(\det g_Y)^k(\det g_K)^{-1}.
\end{aligned}
\]
The last identity uses the tensor-product determinant and the kernel sequence. As k is odd, the Y factor cancels. The remaining determinant is
\[
\det g_C\det g_E(\det g_K)^{-1}(\det g_L)^{\dim Y+1}.
\]
All calibrated factors are named subquotients computed in polynomial time. Their maps come from the bimap and the tensor product via a bilinear universal map. The common compiler gives exactly the required signed query. The cokernel E has dimension at most k(k+1)/2 because modulo C and mixed products the output is generated by products of k lifted basis vectors.

**An unbounded sign-rigid family.** Take m odd with m > k + 2, and set V = L ⊕ Y of dimensions k,m, and W = (L ⊗ Y) ⊕ C with C two-dimensional. Set b(ℓ,y) = ℓ ⊗ y, b(L,L) = 0, and let b(Y,Y) be the two diagonal bilinear forms y₁z₁ and y₂z₂ + y₃z₃ + y₄z₄ in the C coordinates. It follows that K = E = 0, the rank-gap check holds, and the L exponent is even. Among the four projective slice lines in C*, ranks one and three pick out the two coordinate lines uniquely. A self-isomorphism fixes each of these slice lines and its scalar must be +1. Indeed, its action on the corresponding nonsingular odd-dimensional quotient is a similitude, and the determinant equation in F3 makes the odd power of its multiplier equal to the square of a nonzero determinant, hence +1. So det g_C = +1. The family is sign-rigid, while reflecting the raw basis of one copy gives relative sign −1.

The common radical of this bimap is zero. Its centroid is the scalar field. For a centroid endomorphism p on V, the identity b(pℓ,ℓ) = 0 for ℓ in L forces p(L) ⊂ L. For independent y,z in Y, comparing the mixed components of b(py,z) and b(y,pz) gives p(Y) ⊂ Y, by choosing z independent of each nonzero y. On L × Y the identity (pℓ) ⊗ y = ℓ ⊗ (py) then makes both actions one common scalar. Surjective b forces its output action to be the same. The ring has even dimension (k+1)(m+1)+2, and both radical layers and the dimension of the full symmetric-square kernel grow with m.

## Theorem 2. Sign transfer through split adjoints

Suppose b has zero common radical and its adjoint algebra is F × F with the adjoint involution exchanging the two primitive idempotents. Let V = X ⊕ Y be the induced unordered decomposition. Suppose both dimensions are odd, and let K be the kernel of the surjection X ⊗ Y → W. If dim K = O(log M), the prescribed-sign problem on this class reduces to one ordinary TI comparison. The full kernel of Sym²V → W may have quadratic dimension.

**Proof.** Compute the adjoint algebra by solving b(px,y) = b(x,qy). The common-radical assumption makes either projection injective, and symmetry supplies the involution by exchanging p,q. In dimension two, checking the split algebra and its idempotents can be done by enumerating its nine elements. The image of an idempotent e is totally isotropic, since b(ex,ey) = b(x,e*ey) and e*e = 0. Thus b is spanned by mixed products and every isomorphism either preserves the factors or exchanges them.

Order the factors by dimension when they differ. In aligned frames, for a preserving map the product of the determinants on V and on X ⊗ Y is +1, because both dimensions are odd and each of the two input determinants occurs to an even power. For equal dimensions d, a swap contributes (−1)^d on V and (−1)^{d(d−1)/2} on X ⊗ Y. The latter follows by counting the d(d−1)/2 pairs of off-diagonal tensor basis vectors exchanged by transpose. The ordinary block maps again cancel. Passing through the kernel K gives the calibrated sign as det(g_K)^{-1}, multiplied when applicable by the swap character to the power d(d+1)/2. To align the kernel sequence, choose a basis of K and lifts of the chosen W basis in X ⊗ Y and compute its determinant relative to the paired product basis.

For the compiler, encode the two idempotents as the primitive idempotents of F × F with their projector action on V. Do not mark either idempotent in the equal-dimensional case. Their swap character acts on the line spanned by their difference. Realize the mixed tensor product as the mixed symmetric subspace and attach the surjective map
\[
 (u,v)\longmapsto (eu)\odot((1-e)v)+((1-e)u)\odot(ev)
\]
into that space, which is unchanged on interchanging e and 1−e. Attach its multiplication quotient to W and the kernel. The common compiler on the kernel and, if needed, the idempotent-difference line gives an exact one-query reduction. In particular the test keeps valid exchange maps.

**Scope and examples.** Start with b given by the full rectangular product X × Y → X ⊗ Y and its symmetrization. If both side dimensions are at least two, its adjoint algebra is precisely the split algebra above. To see this, let p and q be a putative adjoint pair in block form. Testing vectors both in X gives identities of the form v ⊗ C u = u ⊗ C' v for the off-diagonal blocks. Independent u,v force both blocks to vanish. The same argument in Y gives the other off-diagonal blocks zero. Testing one vector from each space then gives A u ⊗ v = u ⊗ D'v and forces both diagonal blocks in that equation to be the same scalar. The other diagonal pair similarly shares its scalar. The involution exchanges the two scalars. Quotienting the mixed product by a K containing no nonzero matrix of rank at most two does not change this calculation. For each input pair from fixed summands the tested difference has matrix rank at most two, so equality modulo K is equivalent to equality before quotienting. The common radical remains zero, since each nonzero homogeneous vector has a nonzero rank-one product. The minimum-rank condition is directly testable in polynomial time for logarithmic K by enumerating its vectors.

For K = 0 and unequal odd dimensions, the family is sign-rigid and has both large radical layers. For K = 0 and equal odd dimension d, a swap really exists, so an odd self-isomorphism exists exactly when d ≡ 1 mod 4. The full symmetric-square kernel includes the two entire pure squares regardless of K.

## Theorem 3. Odd-type level pairing

Let D have scalar residue, and assume its associated graded algebra A has fixed odd socle degree s, with all its socle in S = A_s of odd dimension c. For 0 ≤ i ≤ (s−1)/2 let E_i be the cokernel of the multiplication adjoint
\[
 A_{s-i}\hookrightarrow A_i^*\otimes S.
\]
Suppose the sum of the dimensions of these cokernels, plus dim S if the sum of the dimensions of the A_i over the same range is odd, is O(log M). Then prescribed-sign isomorphism of D reduces to one ordinary TI comparison.

**Proof.** Any nonzero homogeneous x generates a graded ideal meeting the socle, by multiplying until the last nonzero degree. Since the socle is all in degree s, x has a nonzero product with a complementary degree element. This proves injectivity for each displayed map. Put a_i = dim A_i. The determinant of the action on A_i* ⊗ S is (det g_{A_i})^{-c}(det g_S)^{a_i}. Passing through the cokernel and multiplying by det g_{A_i} eliminates the first factor because c is odd. The determinant on D is therefore, with endpoint frame calibrations,
\[
 (\det g_S)^{\sum_i a_i}\prod_i(\det g_{E_i})^{-1}.
\]
Pass from D to its characteristic radical quotients by storing their inclusions and projections. Encode dual and tensor spaces by the evaluation pairing and tensor-product bilinear map. Their induced actions are forced. The cokernels and all checks are computed by Gaussian elimination, and the common compiler applies because s is fixed and the sign spaces have logarithmic total dimension. This proves the reduction without assuming D is graded.

**An unbounded non-Gorenstein sign-rigid family.** Fix odd c ≥ 3 and take an odd prime p > c. Let X have 3p variables, indexed by A_i,B_i,C_i for i in Z/pZ. For c distinct shifts j, define a functional λ_j on the degree-three monomials by value 1 on the triples A_i B_{i+j} C_{i+2j}, and zero on other monomials. Each shift partitions the variables into triples. Each pair of variables occurs in at most one such triple over all shifts. This follows by reading the differences j,2j,j for the three choices of pairs of variable families, and using that 2 is invertible modulo p.

Form the graded apolar quotient by the ideal whose degree-d piece for 0 ≤ d ≤ 3 consists of elements annihilating all complementary products under all λ_j, and include every degree above three. Closure under multiplication follows by moving any new factor to the complementary product. The λ_j are independent. The map from quadratics to the dual of degree one tensored with the socle coordinates has rank 3pc, because for each pair of a variable and a shift its prescribed complementary pair is unique and disjoint from the coordinates of all other pairs. Thus there is no degree-one annihilator, the degree-two dimension is 3pc, and the graded Hilbert vector is (1,3p,3pc,c). All nonzero lower classes have a complementary product by construction, so the socle is exactly degree three. All the E_i vanish. Since 1+3p is even, the socle determinant disappears and every self-isomorphism is even. The even ring dimension is (1+3p)(1+c). This gives unbounded tangent and paired graded dimensions outside the one-dimensional-socle results.

## Theorem 4. Fixed Koszul-strand test on cube-zero rings

Fix j ≥ 2. Let n = dim V be even and w = dim W be odd, and assume the binomial coefficient binom(n,j−2) is odd. Let H' and H'' be the only potentially nonzero homology spaces of the following internal-degree-j Koszul strand of the associated graded algebra:
\[
 \bigwedge^j V \longrightarrow V\otimes\bigwedge^{j-1}V
      \longrightarrow W\otimes\bigwedge^{j-2}V .
\]
If dim H' + dim H'' = O(log M), the prescribed-sign problem reduces to one ordinary TI comparison. No complete-intersection assumption is needed.

**Proof.** The first map is the wedge comultiplication, whose image on each wedge basis element has a nonzero coefficient and disjoint support from the other such images. It is injective in every characteristic, even if j is divisible by 3. The second map is given by wedge deletion paired with multiplication b. Symmetry of b makes the composition zero. The determinant of the chain action, multiplied with alternating exponents, agrees with the corresponding homology determinant up to computable frame factors. One can choose bases of boundaries, lifts of homology and lifts of adjacent boundaries. The boundary determinants cancel in the alternating product.

Let α = det g_V and β = det g_W. In the chain product, signs are unchanged on inversion. The exponent of β is binom(n,j−2). The exponent of α is
\[
 \binom{n-1}{j-1}+\binom{n}{j-1}
   +n\binom{n-1}{j-2}+w\binom{n-1}{j-3}.
\]
Reduce modulo two using n even and w odd. Pascal's identities make the result binom(n,j−2), also with out-of-range coefficients interpreted as zero. Thus when that coefficient is odd, the chain product is exactly αβ. The calibrated sign is the product of the two homology determinants. For fixed j every chain term is polynomial-dimensional. Attach exterior powers sequentially by wedge product, the chain spaces by tensor-product maps, and the differential, kernel, image and quotient maps as named linear tensors. All induced maps are forced by the original transporter. The common compiler now yields the claimed single query. The j = 2 specialization recovers the earlier small symmetric relation test. For example j = 4 gives a different test at n ≡ 2 mod 4, checked by the fourth strand rather than the quadratic relation space. This claim does not assume that those higher-strand homology dimensions are small for all or generic inputs.

These are informal proofs. The four sufficient conditions do not settle arbitrary even-dimensional scalar-residue cube-zero centroid rings.
