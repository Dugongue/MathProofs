# Reading intrinsic determinants by weighted pair reversals

A permutation on coordinates preserving a linear code has two different determinants. The sign of the coordinate permutation need not be the determinant on the code itself. We give a positive reduction to ordinary three-tensor comparison for the latter, on the domains below. The input need not list the codewords, group elements, bases of the represented matroid or any auxiliary lifted matrices.

The key formula uses a Pfaffian to read a weighted sum of signs of **all maximal minors**, then replaces the determinant on the code by a permutation sign on a set of directed pairs. A bounded number of pointed conditions suffices even if the first aggregate vanishes.

## 1. The setting

Fix an odd finite field $F$ of order $q$ and an odd positive integer $m$ with $2m\mid q-1$. Fix a primitive complex $m$th root $\zeta$ and put $R=\mathbb Z[\zeta]$. Fix a reduction to $F$ by sending $\zeta$ to a primitive $m$th root there. On the group
$$
 \mathcal U=\{\pm\zeta^i:0\le i<m\}
$$
this is injective. Use $m=1$ over $\mathbf F_3$.

A system has a finite set of labels and is compared by permutations, with any list of the following data, in a fixed maximum arity.

* Colors, relations and scalar arrays on tuples of labels.
* Subspaces of coordinate permutation spaces on such tuples, and tensors on these spaces. One may take direct sums, invariantly specified subquotients, their duals and tensors on those subquotients. The total number of label positions per tensor entry is bounded before passing to subquotients. Include all the data defining the subquotients.
* In particular a fixed number of specified codes on ordered coordinate sets, with a row basis of each supplied. Coordinates may be designated label subsets or tuple lists. The determinant to be prescribed is that of the induced **restriction** from the source code to the target code, in the supplied frames.

Here and below the tuple lists, tags and position maps are explicit. They must also match. We can use copies of tuple objects with their own labels and projection relations. As a result, we take each code coordinate set to be a label subset. The permitted comparison group on all labels and its induced coordinate actions are unchanged up to this bookkeeping. No additional arbitrary hidden linear group is allowed in this description. Section 6 explains how to apply the result to more general tensor comparisons.

For each tested code choose any information set, meaning a square invertible submatrix of its row basis, and normalize those columns to the identity by row operations. Denote the resulting generator by $A$. Use the following two promises at each end.

1. The normalized generator has a lift $\widehat A$ over $R$ with identity in those columns and every maximal minor in $\{0\}\cup\mathcal U$. In particular zero minors lift to zero. Such a lift is supplied by the entries themselves, since every nonidentity-column entry is up to sign a one-column exchange minor. The promise is independent of the chosen information set. Pivoting on any other one divides maximal minors by a unit and again yields the uniquely prescribed entry lifts.
2. Reduce $\widehat A$ to a finite field $k$ of characteristic two by sending $\zeta$ to a fixed primitive $m$th root. This too is injective on the $m$th roots. Write $\bar A$ for this reduction. The corank of the **bilinear** Gram matrix $\bar A\bar A^{\mathsf T}$ is at most a fixed constant $b$. There is no conjugation in this Gram matrix. Changing the information set does not affect the corank.

For ternary codes the first condition is the totally unimodular lift condition in systematic form. Every square minor of the nonidentity part is a signed maximal minor of the whole matrix by adjoining identity columns. The second is a bound on the bicycle dimension of the binary reduction, since the Gram kernel represents its intersection with its orthogonal complement. For $F=\mathbf F_7$ one may take $m=3$, allowing the six Eisenstein units. All algorithms below are promise reductions, with no need to recognize the first condition on arbitrary arrays.

**Theorem.** Under the two code promises, comparison with prescribed nonzero determinants on the tested codes reduces by a deterministic polynomial-time many-one reduction to one ordinary three-tensor comparison over $F$, in any of these cases. Fix constants for all bounds. Write $G$ for the pointwise stabilizer of some tuple of bounded length in the source permutation automorphism group **before** determinant tests. The tuple need not be given.

1. Its image on the union of the tested coordinate sets has odd order.
2. $G$ is abelian on all labels. Its order may be divisible by the characteristic of $F$.
3. $G=P\times B$ with $B$ of odd order and $P$ a two-group having a central series of bounded length with elementary abelian factors.

The conclusion and the promised group may depend on the ordinary marked data. None of the groups is computed. Without these group hypotheses, the determinant still has the pair-reversal description proved in Sections 2–3. In particular, at Gram corank zero the reduction of this determinant to a permutation sign, with ordinary data and a computable offset, needs no group hypothesis.

## 2. Summing orientation data without listing bases

Work with one code of dimension $r$. All minors use the displayed coordinate order. Write $\Delta_J=\det\widehat A_J$ for $|J|=r$. For nonzero $\Delta_J$ uniquely write
$$
 \Delta_J=(-1)^{s_J} z_J,\qquad z_J\in\langle\zeta\rangle,\quad s_J\in\{0,1\}.
$$
Set $z_J=s_J=0$ for a zero minor. For a coordinate subset $H$ of bounded size put
$$
 W_H=\sum_{J\supseteq H} z_J,\qquad N_H=\sum_{J\supseteq H}s_J z_J .
$$
These are elements of $R$. Write a bar for their reductions to $k$.

**Computability.** Let $\sigma$ be the ring automorphism $\zeta\mapsto\zeta^2$, which exists since $m$ is odd. Then
$$
 W_H=\sigma^{-1}\left(\sum_{J\supseteq H}\Delta_J^2\right),\qquad
 N_H=\frac{W_H-\sum_{J\supseteq H}\Delta_J}{2}.
 \tag{1}
$$
The second division is performed exactly over the integers in a fixed integral basis, before reduction. By inclusion-exclusion, requiring the chosen columns in $H$ costs at most $2^{|H|}$ versions of each sum with columns omitted. For an unrestricted sum of squares use the determinant of $\widehat A\widehat A^{\mathsf T}$ by Cauchy–Binet.

For the sum of minors assume first $r$ even. Let $J_0$ be the skew matrix of column size with ones strictly above the diagonal. Its principal Pfaffians in increasing order are all one. Indeed expansion along the first row gives an alternating sum of an odd number of ones by induction, starting with the empty Pfaffian. Consequently
$$
 \operatorname{Pf}(\widehat A J_0\widehat A^{\mathsf T})=\sum_{|J|=r}\Delta_J .
$$
To see this, in the exterior algebra take the two-form $\sum_{i<j} e_i\wedge e_j$, raise it to the $r/2$ power and divide by $(r/2)!$ over the number field. Its coefficients are those principal Pfaffians by grouping the matching terms. Applying the exterior map of $\widehat A$ gives the identity. For odd $r$ append a last row and column by direct sum with $[1]$, forcing the new last column in every nonzero maximal minor. This leaves the desired sum unchanged.

All computations here take polynomial bit length for fixed $m$. For example use skew elimination with simultaneous row and column interchanges, pivoting on a nonzero off-diagonal entry and removing the resulting two-dimensional block by congruence. Track interchange signs and the product of these pivot entries. The Schur complement entries are ratios of minors by block elimination, with polynomial bit lengths by determinant expansion over the fixed number field. Multiplication of polynomially many such pivots also has polynomial bit length, and an all-zero remaining block of positive size gives Pfaffian zero.

**Finding a nonzero weight.** There exists $H$ with $|H|\le b$ and $\bar W_H\ne0$. Indeed, writing $v_j$ for the columns of $\bar A$ and $M=\bar A\bar A^{\mathsf T}$, the coefficient of $\prod_{j\in H} t_j$ in
$$
 \det\left(M+\sum_j t_j v_j v_j^{\mathsf T}\right)
$$
is $\bar W_H^2$ by Cauchy–Binet and Frobenius. If $M$ has nullity $u$, choose $u$ columns whose functionals on $\ker M$ form a basis of the dual there. They exist because $\bar A$ has full row rank. In coordinates by congruence splitting off the radical, the degree-$u$ coefficient for these columns is the nonzero determinant on a complement times the square of the determinant of their restrictions to the radical. Indeed the last $u$ rows must all use the perturbation and the first rows must use the original nonsingular block at this degree. Take this set for $H$, or simply search the bounded subsets by (1). This includes $H=\varnothing$ when $M$ is nonsingular.

## 3. Changing frames and taking ordered pairs

Let $\pi$ be an ordinary comparison, $\Pi e_i=e_{\pi i}$ its permutation matrix on this coordinate set, and $g$ the induced comparison in the normalized row frames, so that
$$
 \Pi A^{\mathsf T}=(A')^{\mathsf T}g .
$$
If $A=C A_{\rm in}$ and $A'=C'A'_{\rm in}$, the determinant to be required in these normalized frames is the input prescription multiplied by $\det C/\det C'$. We always calibrate this way.

In the tensor field the nonzero maximal minors give
$$
 \Delta_J = (-1)^{e_J(\pi)}\det(g)\,\Delta'_{\pi J}
$$
after reduction, with $e_J(\pi)$ the parity of the bijection of $J$ to its image in the displayed orders. This is the minor equation obtained by reading the target rows in the order of the source. Hence $\det(g)$ lies in the image of $\mathcal U$. Write its unique lift as $(-1)^e z$ with $z\in\langle\zeta\rangle$. Injectivity on $\mathcal U$ makes the minor equality exact for the lifts over $R$. In particular
$$
 z_J=z z'_{\pi J},\qquad
 s_J=e+e_J(\pi)+s'_{\pi J}\pmod 2
 \quad(\Delta_J\ne0).
 \tag{2}
$$
The first identity also holds at zero. This common factor is essential when the units are not just real signs.

Reject a normalized prescription outside the permitted image. For the odd-order factor $z_{\rm req}$ of the lifted prescription, include the ordinary color tests
$$
 \bar W_H=\bar z_{\rm req}\bar W'_{\pi H}\qquad(|H|\le b).
 \tag{3}
$$
This means naming the target colors after multiplication by $\bar z_{\rm req}$, encoding unordered subsets by all orders of their distinct entries. By (2) and the existence of a nonzero weight these tests are equivalent to $z=z_{\rm req}$ for actual comparisons. There is no additional sign test at this step.

Fix a source $H$ with $\bar W_H\ne0$. Choose once and for all a binary linear functional $\lambda:k\to\mathbf F_2$ with $\lambda(1)=1$. Put
$$
 u_H=\lambda(\bar N_H/\bar W_H),\qquad
 w_H(i,j)=\lambda(\bar W_{H\cup\{i,j\}}/\bar W_H)
 \quad(i\ne j).
$$
Use the corresponding definitions on the target. The symmetry of $w_H$ makes it the indicator of an undirected graph. For any ordinary comparison,
$$
 w_H(i,j)=w'_{\pi H}(\pi i,\pi j),\qquad
 e=u_H+u'_{\pi H}
   +\sum_{i<j,\ \pi i>\pi j} w_H(i,j)\pmod 2 .
 \tag{4}
$$
Indeed divide the signed sum in (2), weighted by $\bar z_J$, by $\bar W_H$. The factor $\bar z$ cancels since $\bar W_H=\bar z\bar W'_{\pi H}$. A reversed pair contributes precisely the sum of the weights of bases containing it and $H$. Applying $\lambda$ gives (4).

Form an ordered set of arcs by taking both orders of each edge of this graph. Keep the two arcs together in the list, first the increasing order, then the decreasing order. The permutation sign between the source and target arc sets is exactly the inversion sum in (4). Permuting two-element blocks is even, and within each block a reversal gives one swap. The order of blocks can be arbitrary.

In particular when $H=\varnothing$ works, these arcs supply an ordinary permutation mark, with one endpoint correction on each side. In general we use one fixed chosen $H$ on the source per tested code and allow its image to vary. The target weights and its endpoint bit are available for all possible images of $H$ by (1).

## 4. Pointed tests over the tensor field

Include (3). For each tested code select a suitable $H$ in the source. Enumerate all ordered image lists of these sets jointly, rejecting branches with zero target weight. There are polynomially many branches because the number of codes and $b$ are fixed. In each branch fix the indicated point matches, include the arc sets with both position maps, and require their permutation signs given by (4). This retains exactly the requested comparisons over the union of the branches. It remains to explain the reduction of these permutation signs.

We use *Signed graph comparison by sums of pointed matches* and *Prescribed signs with bounded central series*. Here are the precise interfaces. An action on labels is $d$-closed if every permutation agreeing on each ordered tuple of length at most $d$ with some element of the group belongs to the group. This is equivalent to being the automorphism group of the relations given by all such tuple orbits. The relations need not be available if pointed tests can instead be encoded directly. For each branch let $U$ be the group on all labels after the added ordinary conditions and fixing the promised extra anchor, before testing arc signs. Treat an arc as a label equipped with its two position maps.

Use weights on matches of ordered tuples up to constant length in $\mathbb Z/2^e\mathbb Z$, taking $2^e$ at least the enlarged label count and at least two, minimal subject to these bounds. Require weight one on the empty match. Require invariance under simultaneous reindexing of positions. Extending a match at one more position with the source point fixed, the sum over all target points must give the original weight, and likewise with the sides exchanged. Unsupported matches receive zero weight. A match is supported when some **ordinary** branch comparison realizes it. The bit for each mark is the sum modulo two of weights on pairs of marked labels in increasing order sent to marked pairs in decreasing order. An actual comparison supplies all these weights.

The cited proofs show conversely that the resulting joint vector of bits is attainable in each of the following cases.

* $U$ has odd-order image on the union of the marks.
* $U$ is abelian and $d$-closed, for a fixed $d$.
* $U=P\times B$ as in case 3 of Section 1, with $U$ $d$-closed.

Indeed, the nonempty set of ordinary permutations is a coset. Conditioning on all possible images of the unknown bounded anchor in the **proof**, the weighted arrays centered at a true comparison in each nonempty branch have support only on matches by the pointwise stabilizer. Their masses sum to one. The proofs for odd-order actions use only coherent orientations of the marked pairs. The closed-action cases apply to the relations given by tuple orbits through arity $d$. They use only the marginal equations, support and those source group hypotheses. One includes the anchor length in the tuple bound, with the remaining bound from the cited proofs for arity $\max(2,d)$. In particular the actual algorithm does not need to select that anchor or discover these orbit relations.

The support constraints can be realized by ordinary three-tensor comparisons over $F$. Markings of labels are markings of primitive idempotents in the coordinate algebras. Subspaces are specified by inclusions, quotients by quotient maps, and tuple actions by their position maps. All ordinary tests are thus bounded-order systems of named linear and bilinear maps and marked tensors. Use the cyclic translation encoding of linear equations from *Signed graph comparison by sums of pointed matches*. For each weight use its own directed cycle on $2^e$ points with the addition relations required for the linear tests. To enforce support make the same decoration on both sides of this cycle. At position zero use the pointed source system and at every other position the pointed target. Use disjoint direct sums of the corresponding spaces with the cycle's coordinate algebra acting by its coordinate projections, and mark the sums of the corresponding tensors supported within single positions. The idempotents force exactly independent comparisons in the indicated positions. Thus a nonzero shift is allowed precisely when the pointed comparison is true. A zero shift always works. This step uses no oracle answers.

For completeness the polynomial disjunction over the image lists is also ordinary. For each resulting ordinary pair create a two-position comparison with a swap available precisely if the pair is isomorphic, using the same decoration rule. Pin the sum modulo two of these independent swaps to one. A zero contribution is always available, so the condition detects at least one success. A format mismatch can be made an immovable pair and an empty disjunction is a fixed negative instance. All systems pack over $F$ using, for example, the ordinary packing in *Determinant products on permuted labels from equations on bounded tuples*. No change of the tensor field or of the class of witnesses is necessary.

## 5. The mixed-characteristic issue

We give the extra argument needed for codes and subquotients in cases 2 and 3. In both cases write the promised automorphism action as the direct product of its two-part and its odd part. After imposing (3), fixing the chosen labels of $H$, adjoining the arcs and fixing the promised anchor, the new group $U$ is still a direct product $P\times B$ of that kind. Indeed a subgroup of such a product splits into its intersections with the two factors by taking powers. Subgroups of a group with the stated central series inherit one by intersection. In the abelian case $P$ may have unbounded exponent.

We claim first that a permutation locally agreeing with $P$ on all tuples of a sufficiently large fixed length preserves every ordinary datum. Since $P$ is a two-group and the characteristic of $F$ is odd, each $P$-invariant subspace in a tuple permutation module is cut out by an equivariant projection. Average any projection onto that subspace over $P$. Its matrix entries are constant on $P$-orbits of pairs of coordinate tuples. The locally agreeing permutation commutes with that projection, hence preserves the subspace. Equivariant splittings also realize each specified subquotient and its dual as a summand of the corresponding ambient tuple spaces or their duals. Nested subquotients may equally be represented by numerator and denominator subspaces in the original module, using full preimages. In this description all the defining subspaces are preserved. The resulting lifts of the ordinary tensors are $P$-invariant arrays and are preserved by local agreement on tuples covering each entry. The equivariant identifications by the projections are respected by the same pair-of-tuples argument. Thus it suffices to take $d$ bounding all relation arities, all such pairs and all positions per lifted entry. These projections are needed only in the proof.

Each transitive $U$-orbit on labels is $Z_i\times Y_i$ with $P$ on $Z_i$ and $B$ on $Y_i$, by applying the same coprime splitting to a point stabilizer. Each $Y_i$ has odd size. On $Z=\bigsqcup_i Z_i$ the induced $P$ action is $d$-closed. Indeed a permutation locally agreeing with that action on $Z$ extends by the identity in the $Y_i$ coordinates to a permutation locally agreeing with $P$ on the full labels. By the preceding paragraph it belongs to $U$ and therefore its action on $Z$ comes from $P$.

Now apply the direct product argument of Section 7 of *Prescribed signs with bounded central series*. That argument needs closedness on $Z$ only. Explicitly, after conditioning, the array on the full set descends to one on $Z$ by taking row sums over each target fiber, independently of the chosen source representatives. The analogous column sums are equal to those row sums by using the marginal on both tuples together. Double the post-conditioning tuple bound for this step. The mark signs on $Z$ give the original ones since the odd fiber sizes count each cross-fiber contribution oddly and the $B$ action allows coherent orientations inside fibers. The induced action on $Z$ is abelian in case 2, so the abelian part of *Signed graph comparison by sums of pointed matches* applies there. In case 3 use the bounded central series theorem. This proves the claimed reduction.

Averaging over the entire group $U$ would be unjustified if its order were divisible by the tensor characteristic. The proof averages over $P$ alone.

## 6. Application to tensor comparisons and limitations

Consider ordinary bounded-order tensor systems with a label action specified by a coordinate algebra. Arbitrary further linear maps, bilinear maps and auxiliary spaces may be present. Suppose the modes with prescribed determinants are identified, in known frames, with the codes above as subspaces of the coordinate spaces, and the comparison identifies those inclusions. Then (1)–(4) remain exact, and the pointed tests are still ordinary comparisons. One can use Section 4 directly, assuming its hypotheses **on the projected permutation group** in each branch, including bounded-arity closedness where required. The kernel on all the unlabelled roles can be arbitrary, since the tested determinants factor through the projected action. In the odd-image case even the closedness assumption is unnecessary. For general auxiliary tensor data the automatic closedness argument of Section 5 need not apply.

For example, given a raw pair of three-tensors, suppose in each mode one can attach a polynomial-size ordered list of covectors spanning its dual, such that every ordinary transporter on the pair extends to the lists and all self-transporters do also. Include the injection sending a vector to its evaluations at those covectors. The three mode images are exactly the codes to be tested. The original tensor is an element of the product of those subspaces and can be marked there. Thus the theorem gives a same-field reduction for this class, assuming polynomial-time attachment, the two code conditions and one of the indicated group properties. Covectors here are actual vectors in the dual, not merely projective lines.

This does not establish that such lists exist on all inputs or that arbitrary listed codes have the lift and Gram properties. Even when a permutation description is present, a general projected permutation group need not satisfy one of the hypotheses. The unrestricted comparison of special-linear and ordinary tensor isomorphism remains open in this argument.
