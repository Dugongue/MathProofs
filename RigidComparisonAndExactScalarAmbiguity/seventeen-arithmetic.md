# Rigid comparison after removing an odd central stabilizer

Work over $k=\mathbb F_3$ with based diagrams of finite-dimensional spaces, linear and bilinear maps, and vector pins. A rigid diagram has trivial automorphism group. We use an oracle for the sign of a designated map between **isomorphic rigid diagrams**. Ordinary comparisons with pins reduce to three-tensor isomorphism by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). As usual, lists can be encoded by projections onto named summands, index spaces fixed pointwise by a shift and first vector, and separate output copies tied by identity maps.

**Theorem.** Suppose a pair has a fixed designated sign, meaning every rational source automorphism has positive sign. Suppose the geometric automorphism groups on points are supplied as explicit lists of bounded length, with the source center of order coprime to six. Then the sign reduces in deterministic polynomial time to ordinary tensor decisions and one rigid diagram sign query. Only the center needs to have odd order. Noncentral involutions are permitted.

More generally, the list hypothesis can be replaced by matched auxiliary linear operators obtained by ordinary queries, provided a rational comparison remains, and the geometric stabilizer after marking is a known finite abelian group of bounded order prime to six. The result does not require either a base-field transporter or a geometric transporter as input.

## Making the central comparison

First test ordinary equivalence. For the list version, try bijections of the geometric automorphism lists, asking whether there is a rational transporter intertwining each listed operator with its proposed partner. Over a common splitting field, expand each matrix in a ground-field basis and mark the resulting coefficient operators separately. A rational comparison induces some successful bijection. Keep any successful one. Since Frobenius permutes a bounded list, the entries lie in an extension of bounded degree, and representations in a common such field suffice.

The marked geometric source stabilizer on points is exactly the center. Indeed commuting with the coefficient operators implies commuting with every group element. Conversely the coefficient operators are linear combinations over the splitting field of the Frobenius conjugates of the listed operators, by invertibility of the embedding matrix of a separable basis. All those conjugates are in the list. The target statement follows by transport. This argument does not assume smoothness of an automorphism scheme.

Write $K$ for the identified residual group of order $m$. Markings ensure that every remaining comparison intertwines $K$ elementwise. In the more general version include these marks as well using the given matching. The case $m=1$ is already rigid.

## A bounded invariant diagram

Combine the spaces into one direct sum $V$ with its vertex projections. Include all original linear data as endomorphisms, all vectors as pins, and bilinear maps by extending them by zero on unrelated input summands. Over a bounded splitting field write
$$
V=\bigoplus_{a\in I} U_a
$$
for the nonzero character spaces of $K$, indexed by occurring characters, including the trivial one if present. The splitting is obtained by simultaneous eigenspaces since $K$ is abelian of order prime to three. The index set has size at most $m$. Use letters $U_a$ and $U_a^*$ of weights $a,-a$ in the character group. A word is their tensor product. Call it neutral when its total weight vanishes.

Form a new diagram containing all ordered neutral words of length at most $D=4m^2+6$ and a fixed scalar line for the empty word. Include the following data.

* Mark the algebra structures on $U_a\otimes U_a^*=\operatorname{End}(U_a)$, and their actions on every individual letter position in every neutral word. Use the transpose action on dual positions.
* Include concatenation when both words are neutral and the result fits, permutations of letters as tensor reorderings, and all evaluations contracting matching dual letters.
* Pin the components of the original data tensors in the corresponding neutral words. A linear operator has two positions, a vector one and a bilinear map three. Every nonzero component is neutral by $K$-invariance.

The resulting diagram has polynomial size for bounded $m$. No individual nonneutral letter needs to be a vertex.

**Lifting lemma.** Over the algebraic closure every isomorphism of these new diagrams comes from one of the marked original diagrams.

To prove this, each matrix-algebra map is conjugation by an invertible $g_a:U_a\to U'_a$, by the matrix unit description. On each neutral word the given map is the tensor product of the indicated $g_a$ and inverse duals times a scalar $c_w$. Indeed the individual slot actions together generate the full endomorphism algebra on that word. The scalars multiply on concatenation, are insensitive to reordering and are unchanged by contracting a matching pair. The contraction identity uses surjectivity of evaluation, so there is no division by the dimension of a space.

Adjust each $g_a$ by a scalar to make $c_{U_a^{\otimes m}}=1$, possible over the algebraic closure. The analogous dual powers also have scalar one by concatenation and contraction. Now set
$$
L=\ker\big((\mathbb Z/m)^I\longrightarrow \widehat K,\quad (n_a)\longmapsto\sum n_a a\big).
$$
For each element of $L$ take the positive word with multiplicities in $[0,m-1]$. Its scalar defines a character of $L$: concatenate two such words, reorder and remove batches of $m$ equal letters. Every intermediate length is at most $2m^2$. For any neutral word of length at most three its scalar is the value of this character on its signed multiplicity vector. Indeed replace a dual letter by $m-1$ positive copies by adjoining a positive batch of $m$ and contracting one pair. The degree bound accommodates all these changes.

Extend the character to $(\mathbb Z/m)^I$. To see this directly, when adjoining a generator whose order modulo the current subgroup is $h$, choose an $h$th root of the value on its $h$th multiple. This respects the order relation since $h$ divides $m$. Multiply each $g_a$ by the extended character on its coordinate generator. Now all pinned original tensors are carried correctly. The resulting original isomorphism induces the given maps on **every** neutral word: a neutral word factors after reordering into neutral pieces of length at most $m$, by repeated partial sums in the group of order $m$. On each such piece the same dual replacement and batch argument fits within $D$. Concatenating the pieces proves the assertion.

Every geometric automorphism of the original marked diagram belongs to $K$ and acts identically on all neutral words. The lifting lemma proves that the comparison diagram is geometrically rigid on points.

## Returning to ternary frames

All word data are Frobenius equivariant. To descend the named vertices, take their direct sum with descent action given by Frobenius permuting the words. Mark the descended coordinate algebra of the summand projections pointwise using a fixed ternary basis, and its action on the sum. After extending scalars this forces each word summand separately. Similarly collect each Frobenius orbit of arrows or pins using slots indexed by the orbit, marking the corresponding index spaces pointwise. Equivalently take the span of the orbit-indexed formal list and include all descended basis combinations of its zero-extended arrows. After scalar extension these span every individual listed arrow. This introduces no new moving maps. Descent bases are computable by linear equations for Frobenius fixed vectors in the bounded extension. An original rational comparison induces a rational comparison of these diagrams, whether or not the auxiliary $g_a$ in the lifting proof are rational.

## Retaining the sign without a determinant line of growing degree

Let $X_a$ be the character summand of the designated original vertex inside $U_a$, of dimension $n_a$. For each $1\le j\le m$ use the neutral subquotient
$$
Y_{a,j}=\bigwedge^j X_a\otimes\operatorname{Sym}^{m-j}X_a
$$
of $U_a^{\otimes m}$. Mark the relevant subspaces by inclusions and the quotients by projections. They are intrinsic to every lifted comparison. Include them in Frobenius orbits and designate the descended direct sum for **odd** $j$. The extra maps are uniquely determined. This uses quotient definitions of symmetric and alternating powers, valid even when factorials vanish.

For a matrix $g$ on $X_a$ the product of determinants on those odd terms agrees with $(\det g)^m$ modulo an even power of $\det g$. Here is the integral identity. With formal eigenvalues $x_i$, let $e_j,h_j$ be elementary and complete symmetric polynomials. Logarithmic differentiation of $\prod_i(1-x_i t)$ gives
$$
\sum_i x_i^m=\sum_{j=1}^m(-1)^{j-1} j e_j h_{m-j}.
$$
The exponent of any diagonal entry in a representation determinant is the sum of that entry's exponents over the weight list, obtained by differentiating its formal character at all ones. Thus the signed sum with coefficients $(-1)^{j-1}j$ of these determinant exponents is $m$. Reducing the coefficients modulo two retains precisely the odd terms. More precisely, if $d_a$ is the determinant on $X_a$, the odd-term product is $d_a^{m+2r(n_a)}$ for an integer depending only on the dimension. These character identities on diagonal matrices hold on general matrices by triangularization, or by multiplicativity and elementary shears.

Within a Frobenius orbit the dimensions coincide, so the extra square has ground-field square value when the determinants are taken in compatible coordinates. To account rigorously for frames, choose any rational auxiliary linear map between the two designated spaces matching character summands, without requiring it to preserve the original tensors. It exists by matching bases on one summand per orbit over its field of definition and extending by Frobenius. Compute its determinant and its induced determinant on the descended odd-term sum. For the ratio of an actual transporter to this reference the product of the $d_a$ in each orbit is rational, hence is a ternary sign. The extra even exponents disappear and $m$ is odd. Consequently the single rigid determinant answer, corrected by the two known reference determinants, is the original answer.

The odd-order condition matters for this construction. For example the forced scalar kernel of a nonzero unrestricted three-tensor over the ternary field contains the triples of scalar signs with product one. Its geometric scalar kernel contains a two-dimensional torus. Calling such a tensor rigid because this is the entire kernel would not satisfy the diagram hypothesis. No bounded geometric list or odd center for general fixed-sign problems is asserted here.
