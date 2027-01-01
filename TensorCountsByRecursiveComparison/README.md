# Exact tensor comparison with repeated hidden frames and operator spaces

Informal mathematical proof. The result uses the stated earlier chart, component and connected-order algorithms. It gives a sufficient family, with no claim about unrestricted tensor isomorphism or priority.

## 1. Result

Fix positive integers $m,b,c_0$. Work with dense three-tensors on three named spaces of positive dimensions over explicitly represented finite fields. The action is covariant. A comparison uses three invertible matrices. Write $\delta$ for their three determinants. One may impose any finite list of equations
$$
                 \prod_{i=1}^3\delta_i^{a_{ji}}=u_j
$$
with signed binary exponents and specified nonzero field values. Ordinary comparison uses an empty list. Special-linear comparison prescribes all three determinants to be one.

Use the following terminal cases over the current field.

* Zero, full slice space, or a mode of dimension at most $m$, as in [rational images](../DeterminantsAndCountsForTensorIsomorphism/Images.md).
* A concise tensor passing the [operator criterion](../SpectralBandsAndTensorFrames/Operators.md) with bound $b$. In some ordering take one of the intrinsic spaces $S$ in [the chart construction](../TensorIsomorphismByComponentProfiles/Operators.md). With $D$ its commutant and $A$ the first image of the transfer algebra on the first two slots, require $\dim S,\ \dim D-\dim(D\cap A)\le b$.
* A cube of side $n\ge 2c+2$ with an [unprovided full-spark presentation](../SpectralBandsAndTensorFrames/Frames.md) over the algebraic closure of length $n+c$, for $1\le c\le c_0$. Every $n$ columns in every slot must be independent. Weights may repeat.

Use the following recognizable source domain. Fix all tie rules by slot and test index. Stop at a terminal. Otherwise remove unused dimensions. On concise inputs first allow an early stop if a chain of strictly decreasing complementary-space steps leads directly to a terminal, requiring concision before each step. Use the first success. If this fails, split by primitive centroid idempotents and pass to their intrinsic fields if this changes anything. Require success on every child. If there is no such change, take one strictly decreasing complementary-space step if possible, and fail otherwise. Restart after each change. A complementary step replaces an injective slice space of dimension $a$ in a product of dimension $de$ by its annihilator when $0<de-a<a$. Full space is terminal for an injective flattening with $a=de$. The early test is polynomial since on a positive concise format with all modes at least two at most one side exceeds half the product of the other two. Indeed two such strict inequalities would force the square of the third dimension to be less than four.

**Theorem.** On this domain against any target the exact number of rational comparisons satisfying the equations belongs to total $\mathsf{FUP}$, with zero on a failed source test. It is computable in deterministic polynomial time at polynomially bounded characteristic. Both bounds charge the dense bit length including field presentations and constraints. In particular the two comparison languages intersected with the source domain belong to $\mathsf{UP}\cap\mathsf{coUP}$.

The proof gives the ordinary count and a compact representation of the entire rational determinant coset. Taking the determinant-one count separately inside each summand would lose solutions.

## 2. Information returned by a terminal comparison

Write $k=\mathbb F_Q$ and $D_k=(k^\times)^3$. The empty comparison has ordinary count zero. Otherwise, a comparison is a translate of the ordinary source stabilizer, so its determinant image is a coset of a subgroup of $D_k$. Return an offset times a monomial image of a product of cyclic subgroups of $k^\times$ specified by their orders. The parameters need not be independent in the output image.

We use the following precise consequence of [Images, Sections 3 and 4](../DeterminantsAndCountsForTensorIsomorphism/Images.md). Suppose a nonempty determinant image is given as a polynomial list of cosets of a common parametrized subgroup $L$ contained in its homogeneous subgroup. Keep one representative as offset. Ratios of all other representatives to it generate the homogeneous group modulo $L$. Each ratio has order modulo $L$ at most the list length because the whole image is one coset. The bounded-order adjoining construction there incorporates these ratios with polynomially many parameters, using only finite-field polynomial factorizations in addition to deterministic polynomial-time operations. This observation applies even when the individual ratios have much larger order in $D_k$.

The old bounded-mode, zero and full-space terminals have the required output by [Images](../DeterminantsAndCountsForTensorIsomorphism/Images.md) and [Counts, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). We verify the two additions.

### Hidden frames

Take first $c=1$. Use the normalization of [Frames, Sections 2 and 3](../SpectralBandsAndTensorFrames/Frames.md). Write $a=s_1s_2s_3$ for the common weight scale, $d$ for the determinant of a matching on the label algebra, and $f_i$ for the three fixed nonzero basis ratios there. For each $a,d$ occurring, the exact set of determinant triples is
$$
 (f_1d,f_2d,f_3d\,a^n)\,
 L_n,\qquad
 L_n=\{(s^n,t^n,(st)^{-n}):s,t\in k^\times\}.
$$
Indeed choose $s_1=s,s_2=t,s_3=a/(st)$. These exhaust the scalar choices independently of the particular matching.

There are at most $(n+1)^2$ rational scales. List them by factoring the polynomial of distinct rational ratios from [Orientation, Section 5](../SpectralBandsAndTensorFrames/Orientation.md). Test each matching profile there. At any successful scale there are at most two possible determinants, with both present exactly in the two-sign case of that proof. In that case factor the degree-two equation for the determinant. In the one-sign case use the determinant computed there. Thus the list of cosets has polynomial length even with factorially many permutations. The ordinary count comes from Frames, counting **all** matchings with their scalar choices, regardless of collisions of cosets.

For $c\ge2$ use the polynomial-size étale algebra in [Frames, Section 4](../SpectralBandsAndTensorFrames/Frames.md) for projective comparisons modulo the two scalar parameters. Retain rational points by its Frobenius equations and split the resulting algebra by factoring minimal polynomials of basis elements successively. Its primitive factors are copies of $k$. Evaluate the representatives there. Each gives one offset times the same $L_n$, by the two free scalars. Use the ordinary count from that section. In both cases the common-subgroup argument above gives the required compact description. The extra factorization here is for returning a coset, while the fixed-triple frame count itself is deterministic in arbitrary characteristic.

### Operator spaces

The ordinary count comes from [the two bounded groups](../SpectralBandsAndTensorFrames/Operators.md). Suppose it is nonzero. Denote the dimensions by $a_1,a_2,a_3$ and put
$$
 w=(a_2a_3,a_1a_3,a_1a_2)/\gcd(a_2a_3,a_1a_3,a_1a_2).
$$
Use $w$ also for the corresponding character. Write $G$ for the reduced geometric ordinary stabilizer and $F$ for Frobenius. Opposite scalings show that the determinant image of $G^\circ$ contains the two-dimensional torus $\ker w$. It is therefore that torus or the full three-dimensional torus.

All geometric data required in the next paragraph are available for these terminals. The [operator charts](../TensorIsomorphismByComponentProfiles/Operators.md) keep the actual determinant values including both unit corrections. They project onto the geometric determinant image and preserve components also with determinant constraints. The variables are bounded in number and degrees are polynomial for the character $w$ and for the three determinant-one equations. Thus the fixed-variable projection calculation of [Operators, Section 4](../SpectralBandsAndTensorFrames/Operators.md) detects the dimension and gives equations in one nonzero coordinate ranging over all values of $w$ on the comparison set in the finite-image case. Concretely keep that value and its inverse in the projection and substitute the reciprocal in the equations, clearing denominators. If the image is finite some resulting univariate polynomial is nonzero, with polynomial degree. The [component algebra](../TensorIsomorphismByComponentProfiles/Profiles.md) gives the geometric component count of the determinant-one stabilizer, polynomial in magnitude by the same chart bounds.

In dimension two, list the rational roots of that polynomial. Take as $L$ the rational scalar image
$$
           \{(s^{a_1},t^{a_2},(st)^{-a_3}):s,t\in k^\times\}.
$$
Each listed fiber of $w$ has polynomially many cosets of $L$. The two nonzero Smith diagonals of the exponent matrix have product bounded by a nonzero two-row minor. The remaining coordinate is $w$ up to inversion. Use the power transversals of [Images, Section 3](../DeterminantsAndCountsForTensorIsomorphism/Images.md).

In dimension three put $K=\ker(\delta|_G)$ on geometric points and $M=|\pi_0K|$. Take $L=D_k^M$. To see its inclusion, lift any $u\in D_k$ to $x\in G^\circ$. Then $F(x)x^{-1}\in K$. Conjugation by $G^\circ$ fixes each component of $K$ by connectedness. The product of the $M$ conjugate factors in $F(x^M)x^{-M}$ is therefore trivial modulo $K^\circ$. By Lang on $K^\circ$ a left correction there makes $x^M$ rational, with determinant tuple $u^M$. There are at most $M^3$ cosets to test.

In either case test a representative of every candidate coset by the earlier prescribed-triple decision. A successful test retains the whole coset since $L$ consists of actual homogeneous determinants. Completeness follows from the coverings just proved. This supplies the second new terminal.

## 3. Recursion and constrained counts

For clarity, here are the assembly steps, using [Images, Sections 5–7](../DeterminantsAndCountsForTensorIsomorphism/Images.md) and [Counts, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md).

1. Restriction to support of dimension $r$ in dimension $h$ contributes $Q^{r(h-r)}|\mathrm{GL}_{h-r}(k)|$ to the ordinary count. Multiply the determinant by the recorded target-to-source basis ratio and allow a free coordinate factor when $r<h$. A complementary step bijects ordinary comparisons, with a calibrated monomial change of determinants by the block triangular matrix calculation in [Reflections](../TensorIsomorphismByComponentProfiles/Reflections.md). Such changes compose, reducing exponents modulo $Q-1$.
2. At a centroid split use [the field and trace construction](../TensorIsomorphismByComponentProfiles/Blocks.md). For each pair of rational blocks sum the ordinary counts over field identifications extending the parent identification. The sum is disjoint since a comparison acts on the intrinsic field by a uniquely determined isomorphism. Take field norms of the linear determinant cosets, multiplying by the determinant of the coordinatewise field identification in each space. A parameter of order $s$ above an extension of degree $e$ becomes one of order $s/\gcd(s,(Q^e-1)/(Q-1))$. Every successful identification gives a coset of the same subgroup, from the field-linear source automorphisms. The successful union is a coset by composition. Use Section 2 to consolidate it.
3. Require equal numbers of blocks within every rational isomorphism type. A type occurring $r$ times contributes $r!A^r$ to the ordinary count, where $A$ is the common comparison count for any matched pair in that type, by composition. Multiply the cosets on one fixed matching, including all basis and ordering factors. Adjoin the homogeneous signs $((-1)^{h_i})_{i=1}^3$ for any repeated type of rational dimensions $h_i$. A swap and inverse comparison on the two blocks realize exactly these signs. Swaps generate all remaining permutations. This gives the full image and counts each ordinary comparison once.
4. At the root, for an image $d_0\psi(C)$ with parameter product $C$ and ordinary count $B$, return
$$
 B\frac{|\{z\in C:d_0\psi(z)\text{ satisfies all equations}\}|}{|C|}.
$$
Every determinant tuple in the coset has the same number of comparison lifts, and every tuple has the same number of parameter lifts. These two fiber sizes need not coincide. The fraction is computed by the integer normal form test in Images, Section 4, and Counts, Section 5. In particular with the parameter order equations included, compatibility is checked by the integer relations on the exponent rows modulo $Q-1$. When compatible the numerator is the size of the homogeneous kernel, obtained by Smith form. This also handles redundant parameters.

All tests are invariant under coordinate changes and field identifications. Use the same intrinsic choices on transported data, and reject an incompatibility such as a different support dimension. A different choice of annihilator basis just changes coordinates. A failed early chain test requires only a polynomial number of terminal tests, with no recursive branching on the discarded chain. Along each actual branch the dimension sum over the current field decreases. The sum over children of dimension sums weighted by degree over the initial field is at most the parent weight. Thus both decomposition trees have polynomial size. Cache comparisons for pairs of nodes including pairs on the same side, indexed by identifications over the initial field. There are only polynomially many identifications per pair. Norms and substitutions preserve parameter counts. At a matching one retains one description per disjoint paired child and polynomially many additional parameters, giving polynomial length by summing over the source subtree.

Use fixed ordering rules and complete sorted factorization transcripts as in Images, Section 7. The factorization lists are uniquely checked by irreducibility, product, multiplicity and order. No choice of a matching, a root or a successful test is left as free nondeterminism. The computations thus have exactly one completed transcript, also for zero and domain failure. At polynomially bounded characteristic the cited deterministic factorization algorithms apply. Splitting the transcript by positivity proves the two decision assertions. $\square$
