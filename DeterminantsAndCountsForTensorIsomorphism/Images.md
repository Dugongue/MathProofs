# Rational determinant images and recursive comparison

## 1. What can be recovered

Fix $m\ge1$. Over an explicitly presented finite field $k=\mathbb F_q$ use three named spaces and **covariant** tensor maps. A comparison sends $T$ to $T'$ by $g_1\otimes g_2\otimes g_3$. The determinant image is the set of all determinant triples of rational comparisons. It is empty or a coset in $D(k)=(k^\times)^3$.

**Theorem 1.** If one dimension is at most $m$, the full rational determinant image can be computed in total $\mathsf{FUP}$. More precisely, return emptiness or a point of the coset and a monomial parametrization of its subgroup, as specified below. The time is deterministic polynomial with complete finite-field polynomial factorization, in particular at polynomially bounded characteristic.

**Theorem 2.** The same conclusion holds on the following recursively recognizable family. All three original dimensions may grow. Use the indicated priority, breaking ties by slot index.

1. Stop successfully at zero or when some dimension is at most $m$.
2. Remove any unused dimensions by passing to the smallest supporting spaces.
3. For a concise tensor, split over the ground field by the primitive centroid idempotents, then pass in each block to the intrinsic centroid field. Take this step if there is more than one block or a field degree greater than one. Require success on all resulting tensors.
4. If a dimension $a$ exceeds half the product $bc$ of the others, replace the corresponding slice space by its annihilator, of dimension $bc-a$, and continue. A full slice space is a successful terminal case.
5. In every remaining case the test fails.

Restart after every change. Return a distinct failure symbol on failed membership. On this family, **arbitrarily many equations** on the determinants with signed binary exponents and prescribed values are allowed at the root, with decision in $\mathsf{UP}\cap\mathsf{coUP}$, including ordinary and special-linear comparison. Use rejection outside the family. We do not assert a count of the maps realizing a triple.

The proof of [fixed-slice decision](Determinants.md) gives neither explicit rational isomorphisms nor generators of the field's multiplicative group. To avoid trying every determinant triple we distinguish whether one monomial takes finitely or infinitely many **geometric** values.

## 2. The geometric dichotomy

For Theorem 1 let $a,b,c$ be the dimensions and let $X$ be the ordinary comparison transporter. Use [fixed-slice decision](Determinants.md) to detect $X(k)=\varnothing$. Henceforth assume a rational comparison exists. Write $G$ for the ordinary source stabilizer with reduced geometric structure and $D=\mathbb G_m^3$. The geometric determinant image of $G^\circ$ contains the connected two-dimensional scalar torus

$$
               (s^a,t^b,(st)^{-c}),\qquad s,t\in\bar k^\times .
$$

The displayed torus equals $\ker w$ for the primitive character with exponent vector

$$
              w=(bc,ac,ab)/\gcd(bc,ac,ab).
$$

The image of $G^\circ$ either equals that torus or is all of $D$, by closedness of algebraic group images. Thus $w$ on $\det X$ has finite image or takes all nonzero geometric values.

To distinguish the cases use Section 6 of [Determinants](Determinants.md) with the three determinant values replaced by variables, retaining the same three rows for the strict units. Invert the three variables. The proof of geometric surjectivity works point by point, so adjoining a variable $u=w(\det g)$ gives a fixed-dimensional affine system projecting onto precisely the geometric values of interest. All exponents are polynomial. Regard $u$ as transcendental and test for the unit ideal in the other coordinates over $k(u)$ by bounded ideal membership. A proper ideal means the projection is dense, hence the second case. In the first case, clearing denominators of a certificate gives a nonzero polynomial in $u$ vanishing on the entire image. Its degree is polynomial by Cramer's rule in the bounded linear system. Factor it and keep all its roots in $k^\times$ as candidates. Extraneous values will be removed by decision tests.

## 3. Polynomially many cosets suffice at a leaf

In the **finite case** use as a known subgroup $H\le\det G(k)$ the displayed scalar parametrization with $s,t\in k^\times$. For each candidate value $u$ enumerate a representative of each coset of $H$ in the fiber of $w=u$. Indeed the integer matrix of the scalar parametrization has two independent columns. Smith reduction changes the two source and three target coordinates by invertible monomials, bringing this parametrization to $(s^{d_1},t^{d_2},1)$ with positive $d_1d_2$ bounded by a nonzero two-row minor in absolute value. The third coordinate is $w$ up to inversion. Thus the lists needed in the first two coordinates are just representatives modulo powers with polynomial exponents.

In the **dense case** let $K$ be the geometric kernel of $\det:G\to D$. Compute
$$
                           M=|\pi_0(K)|
$$
by summing the cycle lengths with multiplicity for special-linear comparison of the source with itself in [Determinants](Determinants.md). In particular $M$ has polynomial **magnitude**. We claim that one can use
$$
                       H=D(k)^M\ \subseteq\ \det G(k).
$$
Given $d\in D(k)$, choose a geometric $x\in G^\circ$ above $d$. Then $F(x)x^{-1}\in K$ for $q$-Frobenius $F$. Conjugation by the connected $G^\circ$ acts trivially on the components of $K$, since the orbit of each component in a finite set is connected. Expanding $F(x^M)x^{-M}$ as the product of $M$ conjugates therefore puts it in $K^\circ$ by Lagrange's theorem. Lang's theorem in $K^\circ$ allows multiplication of $x^M$ on the left by a member of $K^\circ$ to obtain a rational point. This proves the claim. Enumerate representatives modulo $M$th powers in each coordinate.

For clarity, a transversal to $d$th powers for polynomial $d$ uses only primes dividing $\gcd(d,q-1)$. Find these by trial division of the small integer. For each such prime $\ell$ find a generator of the full $\ell$-primary subgroup of $k^\times$ by factoring the prime cyclotomic polynomial and then taking successive $\ell$th roots to the required order. Use powers with exponents from zero through $\gcd(d,q-1)_\ell-1$, with the subscript meaning the $\ell$-part. Multiply the primary choices independently. The cost is polynomial even when the full primary order is large. No generator is required on the other primes.

In either case call the deterministic prescribed-triple decision for each representative. The accepted entries give **exactly** the determinant image as a union of full $H$-cosets. Take one as the offset. Ratios to it generate the homogeneous image together with $H$, and have order modulo $H$ at most the number of accepted cosets.

## 4. A compact description stable under products and field norms

Over a field of size $Q$ use a point times a monomial image of independent parameters, each ranging over the whole multiplicative group or its subgroup of a specified order $s\mid Q-1$. For instance the two possible initial subgroups $H$ above have such descriptions. Reduce all exponents modulo $Q-1$. Products concatenate parameters, and monomial substitutions just change their exponents. Testing any simultaneous monomial conditions is polynomial by integer linear algebra. Include the equations on parameter orders and reduce over the cyclic group of order $Q-1$. For example for exponent matrix $L$ and right side $b$, find a basis of
$$
                  \{v\in\mathbb Z^{\#\mathrm{rows}}:
                                    v^t L=0\bmod (Q-1)\}.
$$
Require $b^v=1$ on the basis. Necessity is immediate and sufficiency follows from the perfect character pairing after choosing a generator for the proof. [Integer normal forms](https://doi.org/10.1137/0208040) compute the lattice by adjoining multiples of the modulus. This test uses no logarithms in the full group.

**Adjoining a point.** Given $v\in D(k)$ of order at most a polynomial bound $B$ modulo a represented subgroup, adjoin it to the subgroup by at most one parameter per prime $\ell\le B$ dividing $q-1$. For each such prime project the three coordinates of $v$ onto their $\ell$-parts by Chinese remainder exponents. Write the resulting triple as powers of the primary generator above. This uses polynomial time by reading exponents one base-$\ell$ digit at a time, canceling lower digits and powering into the subgroup of order $\ell$ for each trial. Use those three exponents on one parameter of the full primary order. These projected points are powers of $v$ and together recover $v$ modulo the old subgroup, since every other primary part lies in it. This proves the description asserted in Theorem 1, without giving or needing generators of the entire field group.

**Norms.** For $E/k$ of degree $e$, the coordinatewise norm maps a free multiplicative parameter onto a free one, and a parameter of order $s$ onto the subgroup of order $s/\gcd(s,(q^e-1)/(q-1))$. Apply the norm to the offset, carry along the exponents and use those new orders. Field identifications simply transport offsets.


## 5. Support and castling

We give the transformations in original coordinates. These extend the [annihilator calibration](../DeterminantCosetsByCastling/PROOF.md) to the image descriptions of Section 4.

For zero tensors all determinants on positive-dimensional spaces are free. For a zero-dimensional space use determinant one. Detect one-sided vanishing directly. The smallest support in each slot is the span of the contractions on the other two slots. All comparisons preserve it. Reject mismatched dimensions. Extend bases of the supports to full bases. Multiply each determinant returned for the supports by the target to source ratio of the full basis determinants and by a free parameter whenever there is a nonzero complement. Indeed any isomorphism on the support extends by an arbitrary isomorphism of the quotient, and the off-diagonal blocks do not change determinants.

Now suppose the $a$-slot flattening $f_X:V_X^*\to M$ is injective, where $M$ is the product of the other two spaces of dimensions $b,c$, meaning their tensor product. Write $I_X$ for the image and use the flattening columns as its ordered basis. Choose a basis of $I_X^\perp\subset M^*$ and take the new tensor with these slices. Complete the basis of $I_X$ by vectors dual to the chosen annihilator basis under the quotient pairing. Write $c_X$ for the determinant of this ambient basis, and use the same convention for the target.

For a comparison on the original tensor let the other two maps be $P,Q$ and let $h=P\otimes Q$. It maps $I_X$ onto $I_Y$. Write $H_1$ for its matrix there. The original first map is $H_1^{-t}$, since $h f_X=f_Y g_1^{-t}$. The comparison of the annihilator tensors has endpoint maps $P^{-t},Q^{-t}$ and first map $B^{-t}$, where $B$ is the matrix of $h^{-t}$ on the annihilators. The quotient matrix of $h$ is $B^{-t}$. Hence for the new first determinant $d'$ one has
$$
       (\det P)^c(\det Q)^b=(c_Y/c_X)\det H_1\, d',
       \qquad
       \det g_1=(c_Y/c_X)d'(\det P)^{-c}(\det Q)^{-b}.
$$
Conversely every annihilator comparison supplies exactly these original maps by duality. This is a monomial substitution with a fixed offset and reciprocation of the other two determinants. If the annihilator is zero take $d'=1$ and the other maps arbitrary. Castling here always decreases the chosen dimension.

## 6. Fields and summands

For this step use a trilinear form on the dual spaces. Comparison maps on the arguments of the form are inverse transposes of the covariant tensor maps, so reciprocate determinant coordinates at conversion in either direction.

We recall the [intrinsic centroid construction](../FrobeniusActionsAndTensorComparison/Centroid.md). The centroid consists of triples of endomorphisms having equal insertions on the three arguments. On a concise form these commute, since two insertions on one argument can be moved to another argument in either order using the third argument as intermediate. Conciseness gives equality of the resulting endomorphisms. The same insertion rule gives closure under multiplication. In this commutative algebra the image of a sufficiently large $q$-power map, with exponent at least the algebra dimension, is a product of finite fields mapping isomorphically to the quotient by the radical. Indeed the power kills the radical and is bijective on the quotient. Split this image by successive minimal polynomial factorizations of basis elements over the fields obtained so far. Its primitive idempotents are precisely the primitive centroid idempotents, since powering fixes idempotents. These give the intrinsic rational blocks, with cross terms zero by moving insertions.

On each block with field $E$ form the $E$-trilinear form $F$ characterized by
$$
            \operatorname{Tr}_{E/k}(\lambda F(x,y,z))=T(\lambda x,y,z)
                           \quad(\lambda\in E).
$$
Here $T$ denotes the argument form. Nondegeneracy of the trace pairing gives existence and uniqueness, and moving insertions gives trilinearity over $E$. Every comparison permutes the blocks, induces a $k$-field isomorphism on each matched pair and is semilinear for that same isomorphism on all three arguments. Testing the trace identity for every $\lambda$ shows that on matched blocks the new form values are exactly the old values transported by this field isomorphism. Conversely such comparisons give a comparison of the original forms by summing traces.

For a fixed field isomorphism $\sigma:E\to E'$ transport the source coefficients and compare recursively over $E'$. On returning to $k$ the determinants are the norms of the linear determinants times the determinants of coordinatewise $\sigma$ on the chosen $k$-bases. Indeed the determinant of restriction of scalars is the norm, as seen by geometric splitting. The coordinate changes are known from the chosen bases. Test all $[E:k]$ possible field isomorphisms between two fields of the same degree, using the usual field embedding and Frobenius powers. At fixed twist the homogeneous determinant subgroup after taking norms is the same for all successful twists, since two comparisons with that twist differ by a field-linear automorphism on the source.

If the pair of rational blocks is comparable, the union of the successful cosets is itself a coset by composition of semilinear comparisons. Keep the parametrization of the homogeneous subgroup for just one successful twist. Adjoin the ratios of the other successful offsets to the first offset by Section 4. The orders modulo that subgroup are bounded by the number of twists.

Partition all rational blocks of both inputs by this comparison relation and require equal multiplicities of each type. Choose any matching within each type. Combine the returned cosets by componentwise multiplication, including the target to source basis determinant ratios and the signs of the block reorderings on the three arguments. All other matchings are obtained by source automorphisms exchanging isomorphic blocks. Transpositions suffice. In each argument a transposition of blocks of rational dimension $d$ has determinant $(-1)^d$ when implemented by an isomorphism and its inverse. Any differences from these chosen exchanges are blockwise automorphisms already accounted for. Adjoin these triples of order at most two by Section 4. This proves exactness of the resulting image, including all permutation and twist effects.

## 7. Bounds and unambiguity

The recursion is on intrinsic shapes and subspaces. Basis choices may be fixed by elimination. Field twists commute with every test and construction up to coordinate change. In particular one can build the two decomposition trees once, before any comparison, using fixed bases at every node. When testing a twist, transport all the source-side coordinate data by the twist, including basis changes, and use the already constructed child spaces. This is valid by the insertion, annihilator and trace identities. No canonical form of a tensor is used.

Weight a node by its sum of dimensions times its field degree over the original field. Child weights sum to at most the parent weight. The sum of dimensions **over the current field** strictly decreases on each branch, including a step extending the field of a single block. Thus the trees have polynomial size and every field degree is polynomial. For comparisons within and between the trees cache the result for each pair of nodes and each isomorphism between their base fields over the original field. A child comparison enumerates only extensions compatible with the parent identification. A change of that identification acts on coefficients and coordinate data and can be composed along the branch. The number of such states is polynomial since finite fields of absolute relative degree $e$ have at most $e$ identifications over the original field. Equivalently, to partition children one may first map both parent fields to the same copy by the given identification. Within either side use all child isomorphisms over that copy. Across sides use all child isomorphisms extending the parent identification.

For output size, a chosen matching uses only disjoint source children. Only one child parametrization per matched pair is retained, plus polynomially many parameters from adjoining offset ratios, signs and free complement determinants. Field norms and castling do not increase their number. Thus each output size is bounded by a polynomial summed over a subtree. All entries use polynomially many bits by modular reduction. This also controls intermediate computations with the cached answers.

Field embeddings and arithmetic can follow the conventions in [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). A complete sorted factorization of a polynomial has a unique certificate by checking the product, multiplicities, ordering and finite-field irreducibility tests. Every use of a factor or root follows a fixed rule on this list. This yields one completed polynomial-time transcript on every input, including domain failures and empty images. At polynomial characteristic use deterministic factorization as in the cited reference. The decision for either answer bit accepts precisely its own completed transcript. This proves both theorems.

For example, take $r$ copies of any nonzero concise $3\times n\times n$ tensor with $m=3$. The resulting format is $3r\times nr\times nr$ and the test succeeds even after arbitrary changes of all three bases. Each primitive block lies inside one copy by commutativity of the centroid, and its dimensions over the intrinsic field can only decrease. The same argument allows mixtures with different small slots, or trace forms from unbounded extension degrees. There is no diagonalizability hypothesis.

