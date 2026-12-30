# Arbitrarily many linked unitary roles over the four-element field

Let $k=\mathbf F_4$, with $\bar x=x^2$. Consider polynomially many named spaces with ordinary explicit tensors of bounded order, with natural or dual occurrences. A list of active spaces $V_i$ has specified perfect Hermitian forms, with ordinary maps required to be isometries. On other spaces allow arbitrary ordinary comparisons by invertible linear maps. Prescribe determinants on the active spaces, for instance all equal to one.

Write $G$ for the ordinary automorphism group of the source **fixing all other spaces pointwise**. The active projections of $G$ need not be independent.

**Theorem.** Suppose the projection of $G$ onto every active space contains the special unitary group of that space. Then simultaneous determinant comparison reduces deterministically in polynomial time to one ordinary three-tensor comparison over $k$. If all spaces are active and of sufficiently large dimension in terms of the order bound, the entire problem is decidable in deterministic polynomial time by linear algebra and scalar equations.

The list can have arbitrary length in the explicit input. In particular this permits unboundedly many correlated special unitary requirements in dimensions prime to three, where scalars themselves have nontrivial determinants. The condition on projected automorphisms is essential to the argument. Just requiring a unitary comparison does not imply it.

In the proof, the Hermitian forms are retained separately from the tensors. In particular we never apply a differentiation argument to a Frobenius condition.

## 1. Two invariant tensor lemmas

In dimensions $n>2d+8$ consider a tensor of order at most $d$ on a space $V$ of dimension $n$ and its dual. Arbitrary factors on which the action is trivial can be treated as coefficient spaces. A matching tensor pairs all natural occurrences bijectively with the dual occurrences, using the identity tensor at every matched pair.

**Lemma 1.** Every tensor fixed by $\operatorname{SU}(V)$ is a linear combination of matching tensors. In particular it is fixed by $\operatorname{GL}(V)$ acting naturally and contragrediently.

Use an orthonormal basis. Consider a component of the tensor with a particular ordered list of coordinate indices. For each index let its excess be its number of natural occurrences minus its number of dual occurrences. The diagonal unitary matrices of determinant one force every excess to be zero modulo three for a nonzero component. Indeed one may use an unused index for the compensating scalar. All permutations of the basis have determinant one here, so renaming indices preserves the component.

We show that the excesses must vanish as integers. Induct downwards on the number of distinct indices, considering a component with some nonzero excess. If an excess is positive it is at least three, unless the component is already zero. Split the occurrences of that index into three groups, two containing one natural occurrence each and the third containing the rest. For a negative excess do the same with two dual occurrences. Give these three groups distinct indices, using the old index and two fresh ones. The new component vanishes by the diagonal test.

Apply on these three coordinates the matrix
$$
 U=(\omega^{ij})_{0\le i,j\le2},\qquad k^\times=\langle\omega\rangle .
$$
It is unitary by the geometric sum and $3=1$ in $k$. On dual occurrences the matrix is $\bar U$. Correct its determinant on one further unused coordinate. Expand the vanishing component using invariance. Terms with at least two distinct indices on the changed positions have a nonzero integer excess somewhere, since the sum of their excesses on those positions is unchanged. They vanish by the induction on distinct indices. Each of the three remaining terms is the original component times one. Indeed the three output groups have excesses congruent to $1,1,1$ or to $-1,-1,-1$ modulo three, and each column product of $U$ is one. Thus their sum is the original component, proving its vanishing.

If the numbers of natural and dual occurrences agree, subtract a linear combination of matching tensors to make zero all components where every index used occurs once on each side. Such a component determines precisely one matching and the coefficient is independent of renaming. Now use downward induction on distinct indices again. For any remaining balanced component choose an index occurring at least twice on each side, split off one natural-dual pair using a fresh index, and leave the rest on the original index. This component with one more distinct index vanishes. Apply $U$ to the two indices and a third fresh index. Terms with more distinct indices vanish, and each constant-index term has coefficient one because both output groups are balanced. This proves the claim, including the case of zero occurrences by the empty matching. $\square$

**Lemma 2.** Suppose all traceless matrices kill the tensor by the infinitesimal action, meaning the sum of their individual actions on the slots, with minus transpose on dual slots. The conclusion of Lemma 1 still holds.

For a component with positive integer excess at $i$, change one natural occurrence of $i$ to a fresh $j$. Read this changed component of the infinitesimal action by $E_{ji}$. The natural contribution is exactly the old component. Each dual contribution comes from a component having a dual $j$ as well as the new natural $j$, splitting a pair away from $i$. It has more distinct indices and still has a positive excess at $i$. If no dual $i$ occurred the sum of these contributions is empty. Downward induction gives zero. For negative excess exchange the two sides.

The same calculation splitting a pair from a repeated balanced index proves the balanced part after subtraction of matching tensors, provided the coefficients on the simple matched tuples are independent of the indices. For such a tuple the calculation with its sole natural occurrence of $i$ gives equality of the old component and the component obtained by moving the whole pair to the unused $j$, since there is precisely one dual contribution. Such moves suffice for arbitrary relabeling by using a spare index. This proves Lemma 2 directly, without an integration assumption on Lie algebra actions. $\square$

## 2. The original diagonal classes

Use orthonormal bases at both ends, accounting for their determinants in the prescribed values. These bases are obtained by ordinary Hermitian elimination. If every diagonal entry vanishes, test sums with scalar multiples of another basis vector to obtain nonzero norm by the trace pairing. All nonzero norms are one.

Treat as small the active roles of dimension at most a sufficiently large constant $n_0>2d+8$. Move these to the list of other spaces, retaining the form and determinant requirements by ordinary tensor constructions. For determinant marks use the successive exterior products ending in the top line. We justify that upon fixing all small roles pointwise we still have the full projection promise on the remaining active roles. Write $G_1$ for this kernel in $G$. In dimension $n>n_0$ the image of $G_1$ is normal in the original projection. If it does not contain $\operatorname{SU}_n(2)$, the quotient has $\operatorname{PSU}_n(2)$ as a section, by projective simplicity and perfectness. Here the parameter $2$ denotes the fixed field size. This is impossible in a section of a subgroup of the product of the smaller unitary groups. Indeed intersect with successive coordinate kernels to bound each simple section by the order of one factor. For $n>n_0$ the order of $\operatorname{PSU}_n(2)$ exceeds all these orders by the unitary order formula
$$
 |\operatorname{U}_m(2)|=2^{m(m-1)/2}\prod_{j=1}^m (2^j-(-1)^j),
$$
since the projective special group loses a factor at most nine. For ordinary comparisons we still allow the small spaces to move subject to the imposed marks.

On the remaining roles the stable derived group of $G_1$ acts by a product of linked classes. On each class it is a single special unitary group, acting after isometric identifications of the spaces by its natural or dual action in each occurrence. Recall the argument from Section 3 of *Simultaneous determinants with hidden classical actions*. Modulo centers, the projection is subdirect in a product of nonabelian simple groups. Adding one projection at a time, its kernel over the earlier product projects either onto the new simple group or trivially. In the latter case the new simple group is a quotient of one earlier factor, giving a diagonal link. Projectively linked dimensions are equal. Projective unitary automorphisms in these ranks are induced by semilinear similarities, by Kleidman and Liebeck, *The Subgroup Structure of the Finite Classical Groups*, Theorems 2.1.3–4 and Table 2.1.B. A similarity here has multiplier one, and the only nonidentity field automorphism is conjugation, acting on unitary matrices by inverse transpose in the orthonormal bases. Thus there are just the natural and dual choices. Scalar discrepancies on the perfect group are trivial characters. The projection onto one representative per class covers the product modulo centers, and therefore contains the full product by taking commutators. This proves the description.

By Lemma 1 every original tensor, upon aligning the roles in a class in this way, is invariant under the entire diagonal general linear action for that class. This statement only concerns the ordinary mixed tensors, **before packing any active form as additional tensors**. It follows in particular that all traceless matrices acting simultaneously on a class, with minus transpose on opposite roles, infinitesimally kill these tensors. Indeed they kill the matching tensors by direct cancellation.

## 3. Finding the links by linear equations

Solve the following linear system over $k$. Use one endomorphism for each remaining active name, zero on all other spaces, and require the infinitesimal action to kill each ordinary mixed tensor. Let $\mathfrak l$ be the solution space. It is a Lie algebra, since the sum-of-slots actions respect commutators. Take successive derived algebras, replacing the space by the linear span of all brackets until stable, and denote the resulting perfect algebra by $\mathfrak p$. All these operations cost polynomial time by dimension. This algebra is intrinsic and is carried to the corresponding target algebra by conjugation under any ordinary comparison.

Each projection of $\mathfrak p$ is the full $\mathfrak{sl}_n$. Indeed commutators have trace zero, and the diagonal traceless algebras from Section 2 are perfect by the matrix unit relations, hence survive every step. We record why the quotient of $\mathfrak{sl}_n$ by its scalars is simple here. A Lie ideal containing a nonscalar diagonal matrix contains an off-diagonal matrix unit by a bracket. For a matrix with a nonzero off-diagonal entry, bracket with traceless diagonal matrices to isolate an unordered off-diagonal pair. More explicitly the operators of bracketing with $E_{aa}-E_{bb}$ are commuting diagonalizable operators with eigenvalues zero and one in characteristic two. The joint eigenvalue list of an off-diagonal unit specifies its unordered pair, since membership differences of a two-element set determine it up to complementation and $n>4$. These projections preserve the ideal. A further bracket with a matrix unit using a third index isolates a nonzero multiple of one matrix unit. Its brackets generate the traceless algebra, proving the assertion.

The same subdirect argument as for groups applies to these simple Lie quotients, with commuting ideals in place of commuting normal subgroups. The resulting Lie classes refine the original classes because the original separate diagonal Lie actions belong to $\mathfrak p$. Within an original class, use the aligned coordinates of Section 2, converting dual actions back by negative transpose. A Lie link modulo scalars must now be the identity since the entire ordinary diagonal traceless algebra acts. The scalar difference in such a link vanishes on brackets and hence on all of $\mathfrak p$. Projection onto the representatives of the Lie classes is surjective modulo scalars, hence surjective by bracketing. Thus each Lie class has a full independent diagonal traceless action.

There is actually no proper refinement. By Lemma 2 an independent Lie class acts by a full diagonal general linear group on the ordinary mixed tensors. Its unitary subgroup also preserves all the active forms, by the isometric identifications of Section 2, and fixes every other space. Its special unitary subgroup therefore lies in $G_1$ and survives to the stable derived group by perfectness. Splitting a linked pair would contradict the original diagonal description.

To read this structure without the identifications used in the proof, test pairs of equal dimension by solving both systems
$$
 A_j C=C A_i,\qquad\text{or}\qquad A_j C=-C A_i^t
 \qquad (A\in\mathfrak p).
$$
Here $C$ goes from $V_i$ or $V_i^*$ to $V_j$ respectively. Separate classes give zero in both systems by independent actions. A linked pair gives a line of isomorphisms in the correct system, meaning that every nonzero solution is invertible. Indeed the centralizer of the traceless matrices is scalar by the matrix units. The other system gives zero, since no nonzero bilinear form is infinitesimally preserved by all traceless matrices on the natural module. In the latter assertion use $E_{ab}$ and pair the changed basis vector with any unchanged vector, using a third index as needed. Every nonzero solution on the line is an isometry since every nonzero scalar of $k$ has norm one.

## 4. The determinant equations

Perform the calculation at both ends. Check that the indicated classes and orientations agree, that the calculated lines have isometric generators, and that the other systems are zero. Failure on the target implies no ordinary comparison because all the linear calculations are transported by any such comparison. Choose a representative $i$ per class and generators $C_j,C'_j$ of the lines to every other member $j$, with orientation $\epsilon_j=1$ for natural and $-1$ for dual. Then any ordinary comparison satisfies
$$
 g_j C_j = c_j C'_j g_i^{(\epsilon_j)},\qquad
 g_i^{(1)}=g_i,\qquad g_i^{(-1)}=g_i^{-t}
$$
for unique $c_j\in k^\times$, by transport of the corresponding line of solutions. Record these equations by ordinary tensor marks using one free scalar line per $j$. For example as a map from the representative or its dual into $V_j$, the tensor $C_j$ is carried to $c_j C'_j$, so tensor it with the dual of the free scalar line.

Require
$$
 c_j^{n}\,(\det C'_j/\det C_j)\,\delta_i^{\epsilon_j}=\delta_j .
$$
These ordinary scalar constraints use the requested determinants in the working bases. They are necessary. Conversely any comparison passing them has ratios $\delta_j/\det g_j=(\delta_i/\det g_i)^{\epsilon_j}$. The independent diagonal unitary actions from Section 3 have arbitrary determinant on their representative, by scaling a nonsingular basis vector. Precomposing with these actions gives all the desired corrections simultaneously.

To finish the reduction, record the actual Hermitian forms by pairing the square twist with the original role, using the pure basis squares in the symmetric square, as in *Classical tensor actions and the remaining determinant question*. Mark all the scalar constraints by multiplication and prescribed constants. Pack this ordinary bounded-order system by *One three-tensor carrying three arbitrary determinant characters* with zero character weights. The size is polynomial and all unknown maps remain over $k$.

If all spaces are active and large, use the same equations but first set each representative map to the identity. Every ordinary comparison can be brought to this form by precomposition with the independent unitary actions, without changing the $c_j$. Then each other map is just $c_j C'_j C_j^{-1}$. For each ordinary mixed tensor, under the fixed matrices without these scalars check proportionality to the target, including zero tensors. For nonzero tensors the required ratio gives one monomial equation on the $c_j$, with dual occurrences contributing inverse scalars. Together with the determinant equations these are linear equations in exponents modulo three. A solution gives a comparison and the same final determinant corrections as above. This proves the decision assertion.

A general special unitary tensor comparison need not have the assumed projected automorphisms. In particular a tensor placed in one isotropic half of a Hermitian double has a proper invariant support there when that support is nonzero. The theorem does not establish the unrestricted reduction from special-linear tensor isomorphism.
