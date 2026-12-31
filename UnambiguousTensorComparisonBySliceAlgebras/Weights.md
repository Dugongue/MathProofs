# Two filtrations with independently moving field structures

## 1. Statement

Let $k=\mathbb F_q$ have characteristic $p$. A three-tensor will be written as a bilinear map $T:X\times Y\to Z$. Dualizing a space just inverts its determinant character. We specify two ordered filtrations on $X$ and $Y$, one on each. On each successive quotient choose an identification with a finite extension $E_i/k$ as a $k$-space. The graded maps allowed between corresponding quotients are

$$
                     z\longmapsto t_i z^{q^{b_i}},
            \qquad t_i\in E_i^\times,\quad b_i\in\mathbb Z/[E_i:k].
$$

In particular one-dimensional grades over $k$ require no additional structure. All off-diagonal blocks allowed by the filtrations are free. All maps on $Z$ are free. The twists $b_i$ may vary independently, or be constrained to a specified coset in their product group. At the two ends choose common field models and include any changes of basis in the determinants.

**Theorem 1.** For dense inputs over arbitrary explicitly given finite fields, the exact number of comparisons

$$
                      T'(a x,b y)=c T(x,y)
$$

under these restrictions, including zero, is in total $\mathsf{FUP}$. Any list of simultaneous determinant products with signed binary exponents and prescribed nonzero targets is allowed. In polynomially bounded characteristic this is deterministic polynomial time. With complete flags over $k$ the algorithm is deterministic polynomial time in the bit length even at arbitrary characteristic. No bound is imposed on the degrees of the graded fields, the lengths of the flags, the incidence of coefficients or the product of the numbers of twist choices.

[Section 6](#6-an-intrinsic-test-on-ordinary-tensors) gives a total recognizable family of ordinary tensors with this conclusion for the full GL and SL actions. The theorem on given filtrations alone concerns comparisons preserving those data. In particular the two-sided conclusion $\mathsf{UP}\cap\mathsf{coUP}$ for the underlying unrestricted actions is asserted on the recognizable family.

The main task is to handle the choices of graded maps without finding any particular solution of a general multiplicative system. In characteristic $p$ the translations encountered during elimination can be proper additive subgroups that are not $k$-spaces. Treating them as $k$-spaces would invalidate the scalar tests. For related methods see [filtered unipotent actions](../FilteredOrbitCanonization/README.md) and [two filtered modes over fixed fields](../FilteredTensorComparison/Filtered.md). The distinction between ordinary and special-linear comparison is raised in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135).

### Arithmetic conventions

Use the compatible field models and complete polynomial factorizations of [Selection, Section 4](../TensorStabilizersByFlagsAndWeights/Selection.md). Each displayed finite extension used in a single arithmetic operation has polynomial degree. Individual factorizations have one verifiable sorted transcript, with deterministic polynomial time in small characteristic. Products of finite fields given by structure constants can be split successively by adjoining algebra generators to the field already generated on each piece, splitting by the distinct irreducible factors of the next minimal polynomial. This works because the algebras used here are commutative and reduced. The sum of the degrees at any stage is at most the original dimension.

We shall repeatedly solve multiplicative equations on $t_i\in E_i^\times$ with right sides in individual extension fields. Work in a common algebraic closure with compatible embeddings. Include the rows $t_i^{|E_i|-1}=1$. For the resulting full-column-rank integer matrix, consistency means that all integral relations among the rows hold on the right sides. The number on success is the prime-to-$p$ part of the product of the Smith entries. Indeed unimodular substitutions and row operations give the diagonal equations over the closure, and the field rows impose precisely rationality in the indicated fields. Moreover if a monomial is constant on a nonempty solution set, its exponent vector belongs to the integral row lattice. The quotient by the lattice has exponent prime to $p$ by the field rows, and its characters into the closure separate points. Thus one can compute this constant by a product of known powers, via [integer normal forms](https://doi.org/10.1137/0208040).

For clarity, one can evaluate these products without constructing the compositum of the whole list, even when the result is needed in a specified field. Include the result field in the list. Let $L$ be the least common multiple of all multiplicative orders of the fields, meaning their sizes minus one. Partition $L$ into relatively prime pieces, assigning each entire prime power to a field whose order contains it. For unassigned part $R$ and a field order $m$ take the piece

$$
                       R/\gcd(R,(R/\gcd(R,m))^{1+\lceil\log_2 R\rceil}).
$$

Remove this piece and continue. Chinese remainder powers project all factors onto each piece. Each projected factor belongs to the intersection of its own field with the assigned field, by cyclicity of the roots of unity. Compute the product in the assigned field. If the result is known to belong to the specified field, each such product belongs to the intersection with that field, so transfer back and multiply. Equality to one is tested piece by piece. This is the field calculation of [Compression, Section 4](../TensorComparisonBeyondBoundedIncidence/Compression.md).

## 2. Subspaces and their coordinates

First suppose $T$ surjects onto $Z$ after linearization. Put $V=X\otimes_k Y$ and $S=\ker T$, with the analogous definition $S'$ for the target. It suffices to map $S$ onto $S'$. The output map is then forced on $V/S$. Determinants are addressed in Section 5.

Order the two flags so that maps are block lower triangular. Write $U$ for the product of the lower unitriangular block kernels on $X,Y$, $D=\prod_i E_i^\times$ for the scalars, and $B$ for the group of twists. Thus the ambient group is $U\rtimes(D\rtimes B)$, with $B$ abelian. An initial coset representative for twists can be applied to the source and its determinants recorded. The groups on the two sides can always use the same standard coordinates.

Decompose $V$ by pairs of grades in lexicographic order. Refer to a pair as an index $i$ in this ordered list, and to its space as $R_i$. It is a product of finite fields by the decomposition of the tensor product of two separable extensions. The action on this layer is an algebra automorphism from the twists followed by multiplication by a unit $r_i(t)$ whose field coordinates are monomials in the two parameters and their Frobenius conjugates. For a fixed orientation of the twists their action can be transferred to the target by its inverse. Each map on $V$ is block lower triangular in this order.

Let $L_i\le R_i$ be the projection of $S\cap\bigoplus_{j\ge i}R_j$ onto $R_i$. These subspaces are carried to the corresponding target subspaces. On a layer with twists already transferred, the initial test is

$$
                         r_i(t)L_i=L_i'.
$$

Assume equal dimensions. Compute the subalgebra $A_i=\{z\in R_i:zL_i\subseteq L_i\}$ and the linear space $M=\{z\in R_i:zL_i\subseteq L_i'\}$. A unit $\beta_i$ in $M$ gives $M=\beta_i A_i$, and the exact test is $r_i(t)\in\beta_i A_i^\times$. Find such a unit or certify absence as follows. The space $M$ is an $A_i$-module. On every primitive idempotent $e$ of $A_i$, require $eM$ to have dimension one over the field $eA_i$, and a nonzero basis element to be nonvanishing on every component of $eR_i$. The conditions are necessary by the displayed module form and sufficient by summing the basis elements. For equal subspaces choose $\beta_i=1$.

The condition on $r_i(t)$ is a list of monomial equations. Indeed each field of $A_i$ embeds in each of its assigned field components of $R_i$ by a specified embedding. Check membership in the subfield by a Frobenius power equation and agreement across the components by the indicated powers. On success each coordinate of $\beta_i^{-1}r_i(t)$ in a factor of $A_i$ is a constant times a monomial by reading it from one such component. No choice of $t$ is involved.

Choose an $A_i$-linear complement $C_i$ of $L_i$ and use $\beta_i C_i$ at the target. Such complements exist by the field decomposition. For pure scalar maps matching the layers these complements are carried exactly to each other. In these splittings write the subspace as the graph of

$$
               F\colon\bigoplus_i L_i\longrightarrow\bigoplus_i C_i,
                  \qquad F_{ij}=0\text{ unless }i>j .
$$

Indeed projection to the first direct sum is injective by the leading nonzero layer, and dimensions agree. Process the remaining blocks $F_{ij}$ in increasing order of $i-j$. Their transformations depend only on previous blocks and themselves. To see this, write a map carrying the graded subspaces as $\begin{pmatrix}a&b\\ c&d\end{pmatrix}$ in the two splittings, with all four entries lower triangular in the indices and $c_{ii}=0$. Its graph equation is

$$
                         F'(a+bF)=c+dF .
$$

The block $(i,j)$ therefore has linear part $z\mapsto d_{ii}z a_{jj}^{-1}$ and an additive term determined by earlier blocks. In particular a complete prefix through whole blocks is intrinsic to the chosen graded subspaces, independent of complements. A change of complements has the same triangular formula. Even a twist moving the chosen complements acts by this rule.

When twists are fixed on the two endpoint layers and have been transferred off them, identify the target through $\beta_i,\beta_j$. The linear part is multiplication on $\operatorname{Hom}_k(L_j,C_i)$ by field scalars from $A_i^\times$ on the output and inverses from $A_j^\times$ on the input. Decompose this Hom space into field coordinates using the product algebra $A_i\otimes_k A_j$, viewed on Hom by output and input multiplication. For each field factor choose a vector space basis over it. Every resulting coordinate is a finite extension field $E$ with linear action by a scalar $\lambda\in E^\times$, a constant times a monomial on the allowed diagonal parameters. Within a single block these coordinates can be processed in any fixed order. In particular for twists trivial on the endpoints the homogeneous linear part is an ordinary monomial there. For $U$ every such linear part is the identity.

## 3. The computation at a specified twist

Transfer the prescribed twist to the target by inverse action. This normalizes $U$ and $D$. We solve the comparison under $U\rtimes D$, returning a monomial system for **all** feasible diagonals and the common multiplicity of the lifts. We can stop at any complete block prefix of Section 2, or part way through the current block in fixed coordinates. In particular the computation can be repeated for other twists. For a partial block we use this only with twists trivial on its endpoints, so the same coordinates and prescribed complement choices there remain available.

First impose the graded subspace equations. For a prefix consisting only of graded subspaces one just stops at the appropriate equation. After all graded subspaces, maintain two versions of the inputs changed by explicit members of $U$ on their respective sides. Maintain the following property for the current prefix. Every diagonal in the monomial solution set takes the current source prefix exactly to the target prefix with no further correction. No other diagonal admits a lift. At these diagonals all remaining lifts differ by the source or target unipotent stabilizer of the prefix. Keep generators for both stabilizers. Initially the property follows from the graded tests, and the two stabilizers are $U$.

At the next scalar coordinate write $x,y\in E$ for the current values. The prefix stabilizers in $U$ act by translations on this coordinate. Compute their images $W_x,W_y\le(E,+)$ and keep lifts and kernels. The displacements are homomorphisms since the linear parts are identity and the prefix is fixed. All spaces of translations here use $\mathbb F_p$-linear arithmetic.

For the group operations one can use the following elementary procedure, as in [Filtered orbit canonization, Section 1](../FilteredOrbitCanonization/README.md). Embed $U$ in a unitriangular group, ordering entries by increasing distance from the diagonal and refining each by prime-field coordinates. For elements vanishing in earlier positions the next coordinate is additive. Sift by canceling pivots using powers, installing a new normalized pivot at the first missing nonzero position. Sift also the $p$-th powers of the pivots and the conjugates of every later pivot by every earlier one. Restart after every insertion. At termination the later pivots generate a subgroup normalized by the preceding pivot, with its $p$-th power in that subgroup, by backward induction. Hence the ordered products with exponents from zero through $p-1$ give exactly the subgroup, without duplication. Their number is $p$ to the number of pivots. To compute a homomorphism kernel and image lifts, include the additive image as a separate unitriangular block with entries in a single row, ordered first. The initial pivots give lifted image pivots and the tail generates the kernel. There are polynomially many insertions and operations, with binary powering even when $p$ is large.

For any surviving diagonal, conjugation transports the two stabilizers and thus $\lambda W_x=W_y$. A lift matches the new coordinate precisely if

$$
                             \lambda x-y\in W_y .                    \tag{1}
$$

If $x\in W_x$, this requires $y\in W_y$. In that case move both to zero by the two stabilizers. Otherwise $y$ must be outside $W_y$. Solve by linear equations over $\mathbb F_p$ for $z\in E$ satisfying

$$
                        zW_x\subseteq W_y,\qquad zx-y\in W_y.
$$

There is at most one solution. Any nonzero difference of solutions maps $W_x$ onto $W_y$ by dimension equality, and would take $x$ into $W_y$, impossible. If a solution exists it is nonzero. Impose the new equation $\lambda=z$ on the diagonal and move the target by its unipotent stabilizer to make its coordinate $zx$. In both cases retain the unipotent kernels. The stabilizers after a translation are those same kernels, since all these actions are by translations. Apply each chosen movement to the whole corresponding subspace. Choose identity for a zero correction.

These steps maintain the property, since a pure diagonal acts in the chosen splittings with no additive term. They also show that the source changes can be made independently of the target on every surviving comparison. The only source change occurs when a coordinate can be moved to zero. Fix the source complements and the order of coordinates deterministically. Emptiness at any step gives zero. At the end the number of lifts per diagonal is the order of the surviving unipotent stabilizer. The same proof applies with additional monomial tests on the diagonal as needed.

## 4. Keeping the full group of twists

The number of assignments of twists may be exponential. The following argument recovers the coset of all feasible twists without enumerating them. All explicit subgroups of $B$ are stored by generators in the product of its cyclic coordinates. Orders, kernels of coordinate projections, preimages and generator reduction are linear congruence calculations. We use Section 3 as a polynomial-time subroutine on **specified** twists, never on an unknown set of twists.

### A small cyclic image calculation

Suppose we know a subgroup $H\le B$ and an implicit homomorphism $\alpha:H\to E^\times/D_0$ for some subgroup $D_0$ of a finite field multiplicative group. Suppose for each prime $s$ dividing $|H|$ we can test equality of two image values on the $s$-part, and test equality there to a prescribed target class. Suppose also that the part of the target away from these primes can be tested for triviality. Then the fiber of the target is computable in polynomial time.

Indeed put $m=\max_i [E_i:k]$ for the original grades. All relevant primes are at most $m$. The image on each $s$-part is cyclic of order at most $m$, since the $s$-part of the exponent of $B$ is at most $m$. Enumerate the image at this prime by multiplying by the generators and keeping one lift per distinct value. Recover the kernel by taking differences between each generator step and the stored lift of its endpoint. These differences generate by following a word from the identity and telescoping. Intersect the resulting cosets by linear congruences. This recovers an entire fiber. A list of such tests can be imposed one at a time using intersections.

Here is our basic implementation. Suppose on an invariant prefix we know the subgroup $H$ of feasible homogeneous twists. For lifts of these twists let $\lambda$ be a multiplicative scalar on the lifts, and put $D_0$ equal to its image at twist zero. Thus each $h$ has an image class $\alpha(h)$ modulo $D_0$. At a fixed $h$ the possible diagonals of the lifts are exactly those of Section 3, converting from the transferred coordinates. For the $s$-part comparison against $zD_0$, write $R$ for $|E^\times|$ stripped of its entire $s$-part. Test feasibility with the extra equation $\lambda^R=z^R$. This works because a subgroup of a finite abelian group contains the primary projections of its elements. For equality between two images use their difference in $H$ with target one. Use the same method for target primes outside $|H|$ with twist zero and exponent the part of $|E^\times|$ supported on the primes dividing $|H|$. Only trial division through $m$ is needed. This also works on a comparison coset, with a multiplicative character on the source group and a scalar on comparisons transformed by that character. For a target outside the base class, the extra equation is then asked on the specified comparison twist itself, with the known scalar value on the right. It determines whether the desired primary class is attained. The kernel computation still uses the homogeneous group.

### Processing a block

Process one graded subspace, or one whole graph block $F_{ij}$, at a time. Always keep the coset of comparison twists that lift on the prefix. This is empty or a coset of the image of the source stabilizer. For a new block, split this coset **temporarily** by its action on the original grades entering the block. There are at most four such grades, so there are at most $m^4$ possibilities. The branches can be listed by projection with lifts. Choose a representative in each branch and transfer its twist to the target by inverse action. We now compare in a branch whose feasible prefix twists form a subgroup $H$ with zero twist feasible and all twists acting trivially on the indicated grades. At the end of the block undo the transfers, and combine the surviving cosets. Their union is a coset by the group action on the complete prefix. One representative, the internal subgroup generators and the differences of representatives suffice. At no point is a tree of past branches retained.

For a graded subspace, use the monomial tests of Section 2. Each left side is a character on lifts in the current branch because all its twists act trivially there. Use the small cyclic image calculation, one equation at a time. Earlier monomial tests within this branch are kept in every specified-twist call. This handles all graded subspaces.

For a graph block process its scalar coordinates one at a time. The complementary spaces at both endpoints are chosen once as in Section 2, using the same spaces for homogeneous tests. The processed data are intrinsic through earlier whole blocks. For the partially processed block they are specified in the chosen coordinates. The subgroup of twists in the branch fixes the endpoint grades, so that the affine rule of Section 2 respects those partial tests. For example, a pure twist on unrelated grades acts as the identity on the endpoints and has no off-diagonal terms, though a change of complements elsewhere can change coordinates through earlier data. A specified-twist call can always compute the transformed subspace in full, then take its prefix in the chosen charts. Earlier complete block tests are independent of any auxiliary complements used in that call.

At each scalar step one may transfer a feasible prefix twist to the target again to arrange that twist zero is feasible. Its local action is still identity. Apply Section 3 through the preceding prefix at zero twist, and work with the two resulting unipotently adjusted inputs. They still have the same feasible twist sets because each adjustment belongs to $U$. Every subsequent lift calculation can use these adjusted inputs, keeping their local charts. We may select the same source complements throughout, and when processing an already normalized source use the identity at every reachable zero. Thus the source needs no further changes when redoing the same prefix. The zero-twist prefix lifts now include pure diagonals taking the source prefix to the target prefix. Homogeneous zero-twist lifts are products of the unipotent prefix stabilizer $K$ and pure homogeneous diagonals.

Let $J$ be the full source prefix stabilizer with twists in $H$. Its twist projection is all of $H$. Indeed the comparison prefix includes a zero-twist lift and projects exactly onto $H$. Let $W$ be the translation image of $K$ at the next scalar coordinate $E$, and $W'$ the analogous target image. These are computed by Section 3. On this coordinate $J$ acts by affine maps $z\mapsto \lambda z+c$, and $W$ is invariant under all linear parts by normality of $K$. Let $D_0\le E^\times$ be the scalar image of the homogeneous zero-twist lifts. The zero-twist lifts act on $E/W$ by just the scalars $D_0$. We need not construct this group by generators. Triviality is equivalent to constancy of the scalar monomial on the homogeneous system, tested by row lattice membership. Let $x,y$ be the current source and target values.

**Case 1.** Suppose $D_0\ne1$. On $E/W$ every element of $J$ fixes the origin. In fact it normalizes the zero-twist action, whose common fixed set on $E/W$ is just zero. For $d\ne1$ in $D_0$ the map $d-1$ carries $W$ into itself and is invertible there by finiteness, so it induces an invertible map on the quotient. The comparison action between the two quotients likewise has no shift, since we can compose with a pure diagonal at twist zero.

Thus a comparison with scalar $\lambda$ succeeds precisely if $\lambda x-y\in W'$, with arbitrary corrections in $W'$ available. If $x\in W$ test $y\in W'$. Otherwise require $y\notin W'$ and compute the unique possible $\lambda$ by the linear equations in Section 3. Use the small cyclic image calculation with this prescribed scalar on comparison lifts. This gives the entire surviving twist coset.

**Case 2.** Suppose $D_0=1$. The affine action on $E/W$ now factors through the abelian group $H$. For each generator of $H$ we can compute the actual scalar $\lambda_h$ and the translation class $c_h+W$ without finding a diagonal solution. The linear part is unique because the scalar image at twist zero is trivial. Calculate it from the monomial system by the constant evaluation in Section 1.

For the translation, transfer the twist $h$ to the target of the homogeneous problem and use Section 3 at this fixed twist on the preceding prefix. At the two local layers the target graded subspaces equal the source ones, so choose the same complements. With the normalized source unchanged, the call gives an explicit unipotent adjustment $v$ of the transferred target. A lift on the prefix therefore has form
$$
                           h\,v^{-1}t
$$
where $h$ also denotes its pure twist action and $t$ is any surviving diagonal. At the local coordinate the pure diagonal acts by the known scalar and has zero shift. In particular its value at zero is zero. To compute $c_h$, apply $h\,v^{-1}$ to the adjusted target data with this coordinate set to zero, retaining the earlier coordinates. One may use the whole graph with just this entry changed. This computes the required value since the unknown later coordinates do not enter. Any other lift changes it by an element of $W$.

A zero-twist comparison lift has known nonzero scalar $\lambda_0$ by the same constant evaluation and no shift, with $\lambda_0 W=W'$. Thus we seek the elements of $H$ carrying $x+W$ to $y_0+W$, where $y_0=\lambda_0^{-1}y$. If every generator has scalar one, these are additive equations on a homomorphism $H\to E/W$, solved by linear congruences using the generator values. Otherwise choose $h$ with $\lambda_h\ne1$. Its affine map has the unique fixed class
$$
                         z_*+W=(1-\lambda_h)^{-1}c_h+W.
$$
All elements of $H$ fix that class by commutativity. Translate the origin there. Now require a scalar taking $x-z_*$ to $y_0-z_*$ modulo $W$. The zero-class test and the linear system in Section 3 apply. For a prescribed nonzero scalar use the small cyclic image calculation on the actual generator scalars. These steps again give the full twist coset.

The temporary zero-twist alignment uses a representative **only in the product of cyclic twist groups**, computable by the preceding steps. It never calls for a matrix witness for the full previous comparison. The calculation at each coordinate invokes Section 3 only on specified twists and previously tested prefixes, so recomputation has polynomial total cost. This completes the comparison of subspaces.

## 5. Determinants and exact counts

At a specified twist each determinant condition becomes a monomial test. On an original grade the determinant is the norm of $t_i$ times the known twist determinant. On $V/S$ take the product of the determinants induced on $R_i/L_i$. After transferring the twist to the target each of these is a known factor from the identification by $\beta_i$, times the product of norms of the field coordinates of $\beta_i^{-1}r_i(t)\in A_i^\times$ raised to the corresponding dimensions of the $A_i$-module $R_i/L_i$. This follows by choosing bases over the factors of $A_i$. Each norm to $k$ is just the power $(|E|-1)/(q-1)$. Include the determinants of all basis changes and transfers, in particular the identifications of the two quotients with the outputs by the tensors. There is no dependence on the free unipotent corrections.

For outputs that are not spanned, compare image dimensions first and use this argument for the maps on the images. For a common codimension $e>0$ and image dimension $r$, a map of images extends with any specified complementary determinant $d\in k^\times$ in

$$
                          q^{er}|\mathrm{GL}_e(k)|/(q-1)
$$

ways by a free rectangular block and the complement maps of that determinant. Use one extra variable for $d$ and multiply by the displayed number. Fix image and complement bases on both sides, including their determinant factors. For $e=0$ omit this variable and take multiplier one. The independent-column product gives $|\mathrm{GL}_e(k)|$.

If the subspace comparison failed, return zero. Otherwise let $H$ be the subgroup of feasible homogeneous twists and choose one representative of the comparison twist coset. Let $G$ be the full source group **before** determinant constraints, projecting onto $H$ with kernel $G_0$. Write $\chi$ for the homomorphism given by all determinant products into $A=(k^\times)^l$, where $l$ is the number of constraints. Lifting induces a homomorphism

$$
                             H\to A/\chi(G_0)
$$

and the comparisons give a translate of its image. Each primary image has at most $m^3$ elements. Its exponent is at most $m$ by the twist group, and it is a quotient of a subgroup of $(k^\times)^3$ through the three determinants, so has at most three generators.

Use the small cyclic image calculation of Section 4 with this bound in place of $m$. That calculation needed only the bound on each primary image, so it applies to this abelian image as well. Equality of two values at a prime $s\mid |H|$ is tested by asking for their difference twist on the source with each equation raised to the power $(q-1)_{s'}$ and right side one. To test attainment of a target class use a comparison twist with each equation and right side raised to the same power. All these are specified-twist tests of Section 3. Treat the remaining primes together by the complementary power. This gives the entire coset of successful twists or emptiness. Every successful twist contributes $|G_0\cap\ker\chi|$ maps, computable by the homogeneous count at twist zero. Multiplication by the coset size proves exactness.

All arithmetic dimensions are polynomial. Each pair of graded fields gives an algebra of dimension the product of their degrees and a Hom calculation uses only another pair of fields at a time. Neither the enumeration of twists nor a simultaneous compositum of all fields is needed. For complete flags every graded and scalar field is $k$, so no splitting is needed. In general the complete sorted factorizations give a single completed transcript, including for answer zero. This proves Theorem 1. $\square$

## 6. An intrinsic test on ordinary tensors

Require conciseness and form the adjoint algebra

$$
       A=\{(a,b)\in\operatorname{End}(X)\times\operatorname{End}(Y)^{\rm op}
                \mid T(ax,y)=T(x,by)\text{ for all }x,y\}.
$$

It is unital by moving the operators in reverse order. Its projections are faithful by conciseness. It acts on the left on $X$ and on the right on $Y$. Comparisons conjugate the algebras. Write $J$ for its Jacobson radical.

**Theorem 2.** Apply the following tests on each input.

1. $A/J$ is a product of fields.
2. On each successive grade of $J^iX$ and $YJ^i$ the dimension in each field factor is at most one over that field.
3. The factors have pairwise distinct profiles given by the degree over $k$ and the ordered lists of all dimensions from condition 2 on both sides.

These tests give a total $\mathsf{FUP}$ algorithm for recognition and for the full GL and SL comparison counts, including simultaneous determinant products, over arbitrary finite fields. The count is zero by convention outside the passing domain. The corresponding languages belong to $\mathsf{UP}\cap\mathsf{coUP}$. For polynomially bounded characteristic these algorithms are deterministic polynomial time. This holds also for the union obtained by allowing any of the three choices of mode pair.

**Proof.** Compute the algebra by linear equations. Here is a direct radical test, in the setting of [Rónyai's more general algebra algorithms](https://www.sciencedirect.com/science/article/pii/S074771710880017X). Take the two-sided ideal $I$ generated by the commutators of basis elements and test nilpotence by successive multiplication of subspaces. Under condition 1, $I\subseteq J$, so nilpotence is necessary. Conversely if $I$ is nilpotent then $A/I$ is commutative, and its radical is the kernel of the $q^j$-power map for $q^j\ge\dim A$, since that power kills nilpotents and is injective on the product of residue fields. Its preimage is $J$ by nilpotence of $I$. Split $A/J$ as in Section 1. The actions on the grades are well-defined independently of lifts from this quotient. Compute the dimensions and test the conditions. They are invariant under comparisons.

Order the factors by profile and refine each grade into its ordered nonzero field summands. In each choose a field basis vector. A true map induces matched field isomorphisms by condition 3. On each summand it acts semilinearly for the corresponding field map by the adjoint action, exactly as in Theorem 1. The enlarged flag group of that theorem contains every actual comparison. Conversely it tests the original tensor equation, so it produces no extras. The twists can even be allowed independently at repeated occurrences of a field. A genuine comparison will necessarily respect their consistency. Distinct twists cannot represent the same map on one summand, since its value at one gives the multiplier and then the field automorphism is determined. If several choices of pair pass use the first in fixed order, taking reciprocal determinant characters on dualized modes. This proves the assertion. $\square$

### Long flags over large fields in indecomposable tensors

Let $E/k$ be any finite extension, $n\ge 3$, $R=E[t]/(t^n)$ and $K=0$ or $K=k\cdot1$. Consider

$$
                 X=Y=R,\qquad Z=R/K,\qquad T(x,y)=xy+K,
$$

using the vector space quotient. All three dimensions grow with $n$ or $[E:k]$. The tensor is concise since $xR\subseteq K$ forces $x=0$ and products span the output. For $K=0$ the adjoint algebra is the multiplications by $R$, by setting the arguments successively to one. For $K=k\cdot1$ an adjoint $(f,g)$ satisfies

$$
              f(x)=xg(1)+u(x),\qquad g(y)=f(1)y+v(y)
$$

for $k$-linear functionals $u,v$ into $k$. Put $a=g(1)-f(1)\in k$. The adjoint identity becomes

$$
                    axy+u(x)y-v(y)x\in k .
$$

Taking $x=y=t$ gives $a=0$ by independence of $1,t,t^2$. For each $x$ outside $k$ choose $y$ independent from $x$ modulo $k$. Thus $u(x)=v(y)=0$. Exchanging which argument is fixed shows both functionals vanish outside $k$ and thus everywhere. The adjoint algebra is again $R$. Its radical is $(t)$ and all successive grades are single copies of $E$. There is just one field factor. In both cases a nontrivial rational direct sum would give a nontrivial idempotent of this local adjoint algebra by projecting both inputs to corresponding summands. This proves rational indecomposability. The subgroup $(x,y)\mapsto (u x,u^{-1}y)$ for $u\in1+(t)$ already has order $|E|^{n-1}$. The same conclusions hold for $K$ spanned by any unit, by rescaling an input and the output.

### Arbitrarily many independent twists in a geometrically indecomposable tensor

Take $r\ge 3$ rings $R_i=E_i[t]/(t^{n_i})$ with $n_i\ge 2$ and with pairwise distinct pairs $([E_i:k],n_i)$. Put $R=\prod_i R_i$, $K=k\cdot(1,\ldots,1)$ and use again $T(x,y)=xy+K$ on $R\times R$ with output $R/K$. No nonzero ideal is contained in $K$, proving conciseness. In the adjoint equation take $x$ supported on a single factor and $y$ supported on a single factor, possibly different. The difference $f(x)y-xg(y)$ has support on at most two factors. Membership in $K$ forces it to vanish. Bilinearity now gives the exact adjoint identity in $R$ on every pair, so setting each argument to one shows that the adjoint algebra is $R$. Grade profiles distinguish the factors by degree and length, and every nonzero component of each grade is one-dimensional over its field.

The centroid, the algebra of triples of endomorphisms whose insertion in any one slot has identical effect, is just $k$. Indeed the first two operators must multiply by the same $u\in R$ by the adjoint calculation. The output operator can exist exactly when $uK\subseteq K$, which by evaluation at one forces $u\in k\cdot1$. The same argument works after extension of scalars, or one can use that the centroid is a solution space of linear equations and commutes with base change. A geometric direct summand would give a centroid idempotent by the three projections. Thus these tensors are geometrically indecomposable.

Nevertheless the twists of the $E_i$ act independently, by applying each automorphism to the coefficients in its own truncated polynomial ring. These maps preserve $K$ and act simultaneously on both arguments and the quotient. There are $\prod_i[E_i:k]$ such choices. Even over a fixed field, taking degrees $2,\ldots,r+1$ and lengths all equal to two gives more than polynomially many choices in the dense input size. Taking the lengths large as well gives simultaneous unbounded depth, unbounded degree and unboundedly many factors. The actual automorphism group also contains every pair of opposite unit multiplications on the two arguments.

## 7. Hidden filtrations from only two projections

A different result does not require a thin adjoint algebra. It extends the complete-flag case of the [normalizer method](../TensorStabilizersByFlagsAndWeights/Fullness.md) to arbitrary fields and leaves the output completely free.

Suppose $T$ spans its output. Take $E_X=E_Y=k$, or use intrinsic extension fields acting on the two arguments. In the latter case the field structures must be computable from the input in total $\mathsf{FUP}$ and carried by every comparison to the corresponding structures, allowing field isomorphisms. One example, besides the base field, is the canonical residue field inside a local commutative adjoint algebra. The image of $q^j$-powering with $q^j\ge\dim A$ maps isomorphically onto that field because it kills the radical and induces an automorphism on the quotient. These choices require no supplied symmetry groups.

Let $H$ be the ordinary rational stabilizer, $H_*$ the subgroup acting linearly over the two fields, and $P=O_p(H_*)$ its largest normal $p$-subgroup. For a subgroup $L\le H_*$ and a stable space $M$ let $J_L M$ be the sum of $(g-1)M$ over $g\in L$. Take the flags of successive powers $J_P^i X,J_P^iY$.

**Theorem 3.** Suppose on both inputs that all nonzero successive grades of these two flags have dimension one over their respective fields. Then exact comparison counts including zero lie in promise $\mathsf{FUP}$, and both ordinary and special-linear comparison lie in promise $\mathsf{UP}\cap\mathsf{coUP}$. No filtration or generators are supplied. With the base field alone the verification after the guess is deterministic polynomial time in the bit length even at arbitrary characteristic.

**Proof.** The flags end at zero because every nonzero module for a finite $p$-group in characteristic $p$ has a nonzero invariant functional, by counting orbits on the dual. They are invariant under $H$ since $H_*$ is normal there and $P$ characteristic in $H_*$. The action on the two arguments is faithful by output spanning. Thus the subgroup of $H_*$ acting trivially on the two graded spaces is a $p$-group by triangularity. It contains $P$ and is normal, hence equals $P$. On the promise $H_*/P$ embeds in a product of multiplicative groups of fields. In particular every $p$-subgroup of $H_*$ lies in $P$.

Guess only the two complete field-linear flags, in unique reduced row coordinates in the original rational spaces. Test completeness, nesting and field stability. Compute the subgroup $K$ of $H_*$ acting trivially on these graded spaces and preserving the flags. This is the unitriangular subspace stabilizer in Section 3 with all scalars and twists equal to identity, restricting the strictly triangular blocks to field-linear maps on the respective arguments. These are generated by elementary shears with entries from prime-field bases of the fields. Equivalently use the translation calculation directly on the subspace coordinates, retaining the whole stabilizer. Only the two input projections need be kept, since they determine the output map. Compute the flags $J_K^iX,J_K^iY$ and require equality to the guesses. For a stable subspace generators suffice to compute the sums, by expanding products.

On the promise $K\le P$. If the inclusion were proper then $N_P(K)>K$ by the finite $p$-group normalizer condition. Indeed $K$ acts on the cosets of $K$ in $P$ with the number of fixed points divisible by $p$ and at least one, and fixed cosets come from the normalizer. This normalizer preserves the computed flags, and acts trivially on each one-dimensional field grade since it is a $p$-group. Hence it lies in $K$, a contradiction. Thus exactly the flags of $P$ pass, and they do pass by the kernel argument. Genuine comparisons transport these flags even if their actions on the fields are semilinear. Use Theorem 1 on the two recovered filtrations. The unique guesses on both sides and the unique arithmetic transcripts prove the assertion for both outcomes. $\square$

The width promise is used in the uniqueness proof and is not certified by a passing guess alone. Theorem 2 instead uses computable algebra tests. Neither theorem asserts that all tensors have the indicated filtrations.
