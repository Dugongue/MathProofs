# Binary multiplicities with arbitrary Jordan lengths

**Research draft.** We give an algorithm for the previously unmarked case of filtered tensor transport. We use two earlier results, the scalar and small-group algorithm of [Tensor transport with arbitrarily many nonabelian factors, Theorem B](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md) and the projective descent steps of [Tensor transport over large binary factors, §§1–4](../MatrixMultiplicationUnitTargetsAndTensorIsomorphism/Transport.md). We specify the inputs to both below.

**Theorem.** Let $F=\mathbb F_q$ be any finite field of characteristic $p$. On each of an arbitrary list of spaces let $S$ be a supplied linear operator. Assume that for each irreducible polynomial $f$ and each $j$, the elementary divisor $f^j$ occurs at most twice. Allow a list of dense tensors of orders at most three in these spaces and their duals, with shared occurrences of the same group allowed. Under the product of the full centralizers of the operators, transport of one such list to another can be decided and the transporters counted in Las Vegas expected polynomial bit time. This is deterministic polynomial time in fixed characteristic.

Sections 1–6 prove the theorem for $p\ge5$ and $q>5$. Section 7 treats $q=5$ and introduces the finite groups used in §8. Section 8 replaces the representation-theoretic argument in characteristics two and three. The proof does not cover unrestricted multiplicities or general witness recovery without field root extraction.

In particular the same holds for products of isometry groups of nonsingular bilinear forms $B$ with $S=B^{-1}B^{\mathsf T}$ satisfying the stated multiplicity condition. Every isometry commutes with $S$, and we impose the forms as additional tensors. This addresses [Chen, Grochow, Qiao, Tang and Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). The Jordan lengths, residue degrees, field size and number of binary factors may all be large. There is no input promise of a line or line pair detected by the initial graded tensors.

The main point is to restart the comparison when a special linear action first ceases to stabilize the data modulo the unipotent group. Its failure on a layer is an affine displacement. We extract an ordinary binary tensor from it, retaining covariance even when the translation space is defined only over the prime field.

## 1. Groups and layers used during the comparison

Write $J$ for the radical of the product of commuting algebras. The group has kernel $1+J$ and a complementary product of $\mathrm{GL}_{m}(K)$ for $m=1,2$ over the residue fields $K$. Indeed reduce the equal-length blocks modulo $f$. In the kernel, steps between blocks of nondecreasing length gain at least one power of $f$, and strictly decreasing runs have bounded length. This gives nilpotence. The quotient is semisimple and a section results by lifting a root of $f$ modulo $f^j$ by Newton iteration and acting by constant matrices on the copies. These constructions and all filtrations below use ordinary module coordinates.

We describe successive restrictions of the allowed comparisons. Fixed left and right changes on the residue modules are absorbed into the target and source, respectively, using the section. The residual parameter group has the following data.

* Each original binary position belongs to a cluster with parameter $Z$ over a field $k$ embedded in its original field $K$. Its matrix has the form $\lambda_i\iota_i(Z)$ with a separate $\lambda_i\in K^\times$. Initially each cluster is a singleton over its own field. Each cluster parameter ranges over the full $\mathrm{GL}_2(k)$ until marked.
* Marking means restricting $Z$ to a line stabilizer or unordered pair stabilizer, after changes of bases. The line gives a triangular group. A pair gives a diagonal group with swap, or for conjugate points the units of a quadratic field with conjugation. Scalar matrices still belong. Keep all original unary factors and independent scalars.
* Include the kernel $1+J$ and the additive shears of the line stabilizers together in $U$. This is a unitriangular group in suitable coordinates, normalized by all remaining parameters. Its generators are given by prime-field bases for the shears and for successive quotients of radical powers, using lifts $1+x$ for the latter. Write $P$ for the product of $\mathrm{SL}_2(k)$ on the still free clusters. The complement to $U$ normalizes $P$, as a group of parameters. In particular diagonal parameters of already marked groups commute with $P$.

One may keep redundant parameters. The fiber of the map from the parameters to the allowed original matrices has size $\prod_{\text{clusters}}(|k|-1)$, because the projective matrix of any member determines the projective cluster parameter, and after choosing its scalar the individual scalars are forced. This remains true for a triangular group including its shear. Fixed outside changes do not affect this count.

On each natural space filter by the powers of $J$ first. Split compatibly with the whole original residue algebra by matrix units and field-linear complements. Refine each graded piece into individual copies of original residue modules, splitting a triangular plane first along its invariant line. The shears act simultaneously on the copies, so $U$ acts trivially on each resulting layer. The remaining parameters preserve the splitting. Use the reversed dual filtration on duals. Give the successive summands successive integer degrees, with unitriangular errors raising degree. Use total degree on tensor words, breaking ties by individual summand words, and treat the list by direct sum. Thus a layer $E$ is one word of length at most three. A marked pair stays together. At most three swaps or conjugations can act on $E$. The number of layers is polynomial.

## 2. A first obstruction on one side

In the coordinates of §1 fix either input $x$. Process layers in order. The test at a prefix is whether **every** $a\in P$ admits a lift $ua$, $u\in U$, fixing the prefix of $x$. This is a subgroup test, so it suffices to take elementary transvections with coefficients from prime-field bases. We use only transport in a unitriangular group. For clarity, this transport corrects one successive layer by the translations coming from the stabilizer of the previous prefix. Their values form an additive homomorphic image found by linear algebra. Updating kernels and lifts uses the unitriangular subgroup algorithm of [Theorem B, §2](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md), which sifts along superdiagonals and closes the generator tables under powers and commutators. This requires polynomial time in the representation dimensions and field bit lengths.

Suppose the test has succeeded up to the preceding prefix. On $E$ let $R_x$ be the translations from the unipotent prefix stabilizer. For $a\in P$ choose a lift fixing the preceding prefix, and let $d_x(a)$ be the displacement of the current coordinate modulo $R_x$. The subgroup $R_x$ is a prime-field subspace invariant under $P$, by conjugating the unipotent prefix stabilizer by such lifts. The displacement is independent of lift and
$$
                d_x(ab)=d_x(a)+a d_x(b).
$$
Indeed a lift acts affinely with linear part $a$. The new test fails precisely when this cocycle is nonzero. Its values on generators are available by prefix transport.

An actual transporter from $x$ to $y$, written $u h$ with $h$ in the complement, identifies the tests on both sides. With $h_E$ the linear action on the layer, conjugating lifts gives
$$
         h_E R_x=R_y,\qquad d_y(hah^{-1})=h_E d_x(a).
$$
The affine offset cancels because displacement is measured from the given point on each side. Reject different first failures. When both pass all layers, defer to §6.

## 3. Removing the affine ambiguity

We prove two facts for this layer as a module over the prime field. It is semisimple for $P$ and every cocycle of $P$ in any quotient of it has the form $a\mapsto av-v$.

Extend scalars from the prime field to a finite field $M$ containing the at most three original word fields and any quadratic fields needed for marked pairs. Its degree is bounded by the product of the relevant degrees, so it is polynomial. Restriction of scalars splits into the summands for all prime-field embeddings. On marked pair planes use the eigenbasis for the scalar subgroup. Every resulting block is a tensor product of at most three natural binary modules for $P$, with twists by field embeddings. Duals are identified with natural modules via the standard alternating matrix, incurring only determinant scalars for general linear actions. Combine equal twists for one factor by the usual tensor decompositions
$$
 V^{\otimes 2}=\operatorname{Sym}^2 V\oplus\det V,\qquad
 V^{\otimes 3}=\operatorname{Sym}^3 V\oplus(V\otimes\det V)^{\oplus 2}.
$$
These splittings respect general linear changes. In the second identity the two placements of an alternating pair in positions $(1,2)$ and $(2,3)$ are disjoint since an everywhere alternating three-tensor on a plane is zero. The sum is the kernel of symmetrization. All factorials used are units. Choose the placements in a fixed order.

Each resulting block is absolutely irreducible for $P$. Indeed on any one factor with field size $Q=p^e$, the upper transvections act by polynomials in their parameter with exponents $\sum_{i=0}^{e-1} n_i p^i$, $0\le n_i\le d_i$ for the symmetric degrees of its twists, $\sum d_i\le3$. These exponents are distinct and below $Q$. Interpolation isolates the first raising operator on each individual twist, and lower transvections give the lowering operators. Their commutator has distinct weights $d_i,d_i-2,\ldots,-d_i$ there, so polynomial projections and the nonvanishing adjacent coefficients give all matrix units. Products give the full endomorphism algebra. In particular all quotients split over $M$ and are sums of these same simple types.

It suffices to prove the cocycle assertion on one such simple type. For a trivial module it follows from perfectness, since transvections are commutators with a diagonal element of square different from one. If a factor acts in odd total degree its central $-I$ acts by $-1$, and comparison of the two evaluations on commuting this element past $a$ gives the assertion by division by two. The only remaining nontrivial possibility has degree two on one factor. All other factors contribute zero by perfectness.

Normalize the cocycle on that factor to vanish on the diagonal torus by averaging, permissible because its order is prime to $p$. On the upper transvections write its value as $b(t)$. Then $b(c^2 t)=\operatorname{diag}(c,c^{-1}) b(t)$. If the residual cocycle on this subgroup is nonzero, project to the last nonzero coordinate in a weight basis ordered so that upper transvections are upper unitriangular. That coordinate is additive by the cocycle law. It is a sum of powers $t^{p^r}$ with $0\le r<e$, since these span the prime-linear functions by independence and dimension. Therefore the corresponding weight must satisfy
$$
                2p^r\equiv \pm p^i\pm p^j\pmod{Q-1}
$$
for the two twists $i,j$. As $4p^{e-1}<Q-1$ this is equality of integers. Reduction by the lowest power of $p$ shows that only $i=j=r$ with both signs positive works. In that case the module is a twisted symmetric square, and only its highest coordinate can occur. The term $\alpha t^{p^i}e_1^2$ is the coboundary on this subgroup of $\alpha e_1e_2$ in symmetric polynomial coordinates. Thus the affine action has a point fixed by the upper transvections. Averaging its orbit with multiplicities over the cosets of this subgroup gives a global fixed point because the index $Q^2-1$ is prime to $p$. This proves the claim. Both module splittings and solutions of the linear coboundary equations descend when needed by linear algebra.

For a nonzero displacement find a representative $v_x\in E$ satisfying
$$
                  d_x(a)=a v_x-v_x\bmod R_x
$$
on the generators. Its ambiguity is exactly
$$
           L_x=\{v\in E:(a-1)v\in R_x\ \text{for all }a\in P\}.
$$
The class $v_x+L_x$ is nonzero. For any actual transporter we now have $h_E L_x=L_y$ and $h_E v_x-v_y\in L_y$. The whole construction works also if $R_x$ fails to be an $F$-subspace. The scalar extension of these equations must then start over the prime field.

## 4. Extracting a covariant block

In the splitting over $M$ of §3 each block is acted upon by embedded free binary matrices on its natural indices and by an overall scalar, which includes the determinant factors. A symmetric power is viewed as the corresponding symmetric subspace of a tensor power. All other actions on the splitting are permutations by the marked pair swaps. Let $A$ denote the elementary abelian group of formal swaps occurring on the word, of order at most eight. Use the same bases for the free indices regardless of the marked pair labels. Swaps permute labels without changing any free index or its embedding.

Choose an ordering of all simple blocks and use also its translates by $A$, indexed by $\gamma\in A$. In each order reduce $v_x$ using $L_x$ extended to $M$ to make the longest initial sequence of blocks zero. At the next block its value is uniquely determined. In fact the projection of elements of $L_x$ with the preceding blocks zero is a $P$-submodule of this simple block, hence either zero or the whole block. The latter would allow one more zero. This selected nonzero value lies in a nontrivial simple block because $L_x$ contains all invariant vectors. These operations require only linear algebra.

For each order record the selected block label, pulled back by $\gamma^{-1}$, and its nonzero projective tensor. Also record the flattening ranks on the natural indices. If the swap part of a transporter acts by $\delta\in A$, then order $\gamma$ for $x$ corresponds to order $\delta\gamma$ for $y$. The pulled-back labels and ranks agree, and the projective tensors correspond by the free matrices on their indicated embedded indices. This follows from the transformation rule for $v_x+L_x$ and the maximality of the zero prefix. It does not require an equivariant complement to an arbitrary translation space.

Reject unless the two finite arrays of labels and ranks agree up to translation in $A$. Choose one matching translation to reindex the target array. Any remaining translation belongs to the subgroup $D\le A$ preserving the source array of labels and ranks. Use just the positions indexed by $D$ on both aligned sides. The free indices, embeddings and ranks there are identical across these positions. We have obtained two arrays of nonzero projective tensors on $l$ natural indices, $1\le l\le3$, to be matched by the same free matrices up to translation by an element of $D$. Since the original word has length at most three,
$$
                          |D|\le 2^{3-l}.
$$
Indeed each swap needs a marked occurrence, and each surviving natural index needs a free occurrence. Repeated occurrences can only reduce the number of independent swaps.

## 5. Turning a block into a strict restriction

We recall two elementary operations from [the binary projective descent argument](../MatrixMultiplicationUnitTargetsAndTensorIsomorphism/Transport.md).

* A line or an unordered pair of lines in an extension, with a required image of the same kind under $Z\in\mathrm{GL}_2(k)$, gives either rejection or a necessary rational line or rational unordered pair correspondence over $k$. In brief, use conjugates under $|k|$-Frobenius. For a single point of orbit size two take the pair, and for a longer orbit three points force the projectivity. For a noninvariant pair, its union with its next conjugate has at least three points. Trying the at most four assignments on the two pairs gives a coset of at most four rational projectivities after checking the original match. A nontrivial subgroup of that size is abelian and preserves the eigenline set of any nonidentity element. A singleton coset allows any source line and its forced image. Invariant pairs are already usable, with split type checked on both sides.
* An invertible matrix block $[X P_0 Y^{\mathsf T}]=[Q_0]$ on two embedded free indices gives $[Y]=[C X D_0]$ using the alternating matrix identity. For distinct free clusters this either rejects, gives a mark, or merges their projective parameters into one over the intersection of the embedded fields. For a loop it either rejects, gives a mark, restricts the parameter to a proper subfield up to constant changes, or holds identically. To recall the reduction, for distinct clusters impose Frobenius invariance of the right side over the field of $Y$. In a loop compare the two embeddings. Both yield $[X^\tau]=[A_1 X A_2]$ on the field of $X$. Applying the Frobenius fixing that field first forces a projective conjugation constraint, giving eigenline marks unless the outside factors are projectively rational. Iterating around $\tau$ gives a second such constraint. When both products are scalar, rescaling and matrix Hilbert 90 give $[X]=[U_1 Z U_2]$ over the fixed field of $\tau$. The rescaling, rational frames on both ends and bit bounds are detailed in §§3–4 of the cited proof.

Here brackets mean projective classes. The embeddings in each selected word agree on $F$ because its original tensor products are over $F$. Although the absolute splitting uses all prime-field embeddings, each individual block has one common restriction to $F$. Undo this common twist by a Frobenius power on the block before descent. Thus any resulting subfield still contains $F$, and in §3 every $Q$ is at least $q$. Use the following cases.

**Three indices.** There is no swap ambiguity. A rank-one flattening marks a line. If all are concise, each contraction pencil has nonzero determinant polynomial since two singular basis matrices spanning only singular matrices would share a row or column support. Its one or two projective roots on a dual index give a mark by taking annihilators.

**Two indices.** There are at most two positions. Rank-one blocks give a line or a pair on the first index by taking the union over positions. For invertible matrices, if there is one projective value on the source there must be one on the target. Use the single matrix operation above. Otherwise the unordered pair $P_1,P_2$ of distinct projective values gives a mark on the first index by the eigenlines of $P_1P_2^{-1}$. Interchanging the two values inverts the product and preserves its eigenlines. Under comparison the product transforms by conjugation up to a scalar.

In the single invertible case an identically satisfied loop cannot occur. It would give a projective line in this simple module fixed by its special linear factor, even after accounting for the two different constant coordinate frames on the source and target. Indeed all $Z$ would take the source line to one target line, so taking $Z=I$ makes this line invariant. Perfectness forces a trivial action on the line, contradicting the selection of a nontrivial simple block. Equivalently when the twists agree the alternating invariant was separated out in §3.

**One index.** We have an array of at most four lines. A union of size at most two already gives a mark. Otherwise enumerate the translations by $D$. For each, three distinct lines determine at most one projectivity, which is checked for rationality over the free field and agreement on the array. The resulting set, if nonempty, is a coset of a group of order at most four. Indeed the source-to-source projectivities with their compatible translations form a subgroup of the direct product, and the projection to the translation group is injective by uniqueness. The small-coset argument above gives a mark.

In every case we either reject or make a strict restriction necessary for every true transporter. In particular choosing one initial array alignment did not guess the swap in a solution.

## 6. Restart, termination and counting

After a restriction, restart at §1 on the complete original transport conditions with the accumulated changes. For a mark on $Z$, use constant changes over its current field $k$ taking the required correspondence to a standard stabilizer, and apply these in each original position through its embedding. For a merger or subfield descent, substitute the new projective parameter with its two outside changes in each affected position. Any lost scalar is absorbed by that position's $\lambda_i$. We may discard the previous parameter descriptions and keep just the new cluster fields, embeddings, and accumulated outside matrices over the original fields. This describes exactly the new projective restriction with arbitrary original scalars. It is sufficient even if the mark used was a weakening of a more specific condition. At all stages all actual transporters are retained and the original tensor tests are still imposed. The unipotent kernel $1+J$ is normalized by the section, so the outside changes do not impose additional restrictions on it.

The sum of the degrees over $F$ of the still free cluster fields strictly decreases at a restart. A mark removes a field, a merger replaces two by a common subfield, and the remaining strict case decreases a field degree. Hence there are only polynomially many restarts.

If both sides pass all layers, every element of $P$ has a lift in $U P$ fixing the full target. We can now restrict each remaining free $Z$ to $\operatorname{diag}(t,1)$ without loss for decision. In fact in the parameter group the combined determinant maps on free factors admit this diagonal section, and the free matrix coordinates decompose uniquely as a special linear tuple times their diagonal representatives. For every fixed special linear tuple $a$, multiplication on the left by a target stabilizer lift $u_a a$ gives a bijection between transporters in the diagonal restriction and those with this special linear part $a$. The lift need not be chosen homomorphically.

For the diagonal restriction use the solvable transport lemma [Theorem B, §§2–6](../TensorProofComplexityRestrictionAndIsomorphism/Forms.md). Its input is a unitriangular group acting trivially on successive layers, an extension-field scalar group acting by monomials on each layer, and a subgroup of a product of explicitly small groups normalizing the scalars, with small image on each layer. The latter two groups preserve the splitting and normalize the unitriangular group. It computes decision and the exact parameter count without extracting roots of unbounded order. Section 1 verifies these hypotheses for $U$ and the small group of swaps, whose layer image has order at most eight. The scalar parameters are the original field lines, individual $\lambda_i$, new diagonal entries and marked torus coordinates. The restricted embeddings are allowed in monomials. The scalar decomposition uses the trace duality and finite-field tensor product splittings of §3. Let $N$ be the count so obtained. The answer is
$$
         N\ \frac{\prod_{\text{free clusters}}|\mathrm{SL}_2(k)|}
                     {\prod_{\text{all clusters}}(|k|-1)} .
$$
The numerator restores the special linear choices just proved. The denominator removes exactly the scalar redundancies in §1. In particular one should not multiply the count by separate historical corrections for previous mergings.

The word fields needed in each pass have polynomial degree since we combine at most three original fields, adjoining at most quadratic extensions for marked pairs. Interpolation in §3 was a proof of irreducibility and requires no enumeration of the field. The tests on generators, the prime-field linear systems, the constant number of orderings per layer and the projective operations are all polynomial in the input length. Standard finite-field factorization suffices in Las Vegas expected polynomial time, or deterministic polynomial time in fixed characteristic. The latter follows by splitting squarefree algebras with the prime Frobenius fixed space and testing the $p$ possible values of each basis vector. The same qualifications hold in both imported arguments. This completes the proof. $\square$

**Where the argument changes.** At $Q=5$ the negative weight $-2$ coincides with $2$ modulo $Q-1$, so the cocycle argument in §3 would lose its exclusion of the lowest coordinate. For characteristics two and three even the symmetric splitting or weight isolation needs reconsideration.

## 7. Removing the field-size exception in characteristic five

We now extend the theorem to **all** finite fields of characteristic at least five, including $F=\mathbb F_5$. Only the latter case requires work. We avoid applying the cocycle calculation to $\mathrm{SL}_2(5)$.

**An additional cluster type.** We allow an explicitly listed projective subgroup $G\le\mathrm{PGL}_2(k)$ of order at most 120 in place of a free parameter, with arbitrary scalar as before. Move any free parameter over the field of five elements into this type, initially and after each restart. Its full projective group has order 120. Such clusters are excluded from $P$. Each remaining free field has size at least 25, so §§2–3 apply without change. The natural modules of a listed cluster remain whole in the splitting of §1. Over the splitting field in §3 take arbitrary bases for their multiplicities as trivial $P$-modules. Thus the simple blocks for $P$ are as before, although the extra projective groups can mix copies.

Here are the details needed to handle that mixing and to keep the bound 120 independent of the number of restarts.

**Ordering and bases.** On a word let $A$ now be the product of the occurring formal swaps and the occurring listed projective groups. Its order is at most $120^3$. Use one factor per distinct acting cluster. In the initial decomposition split listed planes into coordinate lines, keeping their labels, and order the blocks. For each $\gamma\in A$ use the decomposition and order obtained by applying a lift of $\gamma$ on those planes and the swaps on the marked pairs. The lift choices only rescale blocks. More precisely, on a listed plane each embedding of a scalar multiplies both of its coordinates by one scalar. Each resulting tensor summand has its own scalar, which suffices for the projective comparisons.

Run the longest-zero-prefix procedure of §4 in all these bases and pull back the selected labels and projective tensors by the same changes. A transporter with finite part $\delta$ still matches the array at $\gamma$ with that at $\delta\gamma$. Indeed after pulling back, each listed matrix has become scalar in the corresponding field component. Marked swaps behave as before. The independent scalar parameters act by scalars on each block in every translated basis. Thus the same proof works without any commutativity of $A$. Align the target by a single matching left translation on the labels and ranks. The remaining translations lie in the stabilizer subgroup $D\le A$ of the source labels and ranks. Restrict to positions in $D$ as in §4. Its order here is bounded by $120^{3-l}$, where $l$ counts surviving free indices.

**Extracting restrictions from longer arrays.** With three free indices use §5. With one free index take the resulting array of projective lines. With two free indices of rank one use the array of first-factor lines. With invertible two-index matrices all having the same projective value, use the single matrix operation of §5, including rejection for incompatible target data. Otherwise, at every ordered pair of positions $i,j$ with distinct projective matrices form the unordered eigenline set of $P_i P_j^{-1}$ on the first factor. Preserve the equality pattern as a condition on translations. An actual transporter acts on this array of sets of one or two points by its first projectivity and a translation in $D$, because the second factor cancels. The indices use the same embeddings within the array, as guaranteed by the label alignment.

In each line or eigenline case we have an indexed family of nonempty sets of size at most two. If their union has size at most two we have a mark. Check the corresponding target size as well. Otherwise enumerate the projectivities matching the family with a permitted translation, using three distinct points, testing rationality over the parameter field and checking all assignments. All points can be viewed in a common quadratic extension of the word field. This finite list either rejects or is a coset of the source group $G$ preserving the family with some permitted translation. This follows by composing matches and their inverses, including the translations.

**Why the list stays small or gives a mark.** Let $\Gamma\le D\times G$ be the group of compatible translations and projectivities on the source. Its kernel on projecting to $D$ embeds in a product of order-two groups by action on the individual sets, since at least three points occur. The projection to $G$ is onto. Every nonabelian simple composition factor of $G$ therefore has order at most 120. Indeed for any subgroup of a product of groups of order at most 120 one may project to successive factors and take kernels. The same bound passes to quotients and to extensions by abelian groups.

By the finite subgroup classification for projective lines, for example [Faber, Theorem D](https://arxiv.org/pdf/1112.1999#page=5), a finite subgroup of $\mathrm{PGL}_2(k)$ in characteristic five of order greater than 120 either preserves a point or unordered pair over the algebraic closure, or is a subfield group of type $\mathrm{PSL}_2(5^j)$ or $\mathrm{PGL}_2(5^j)$ with $j\ge2$. The latter contains the simple normal factor $\mathrm{PSL}_2(5^j)$ of order greater than 120 and is impossible here. In the former case a mark is available effectively. For a fixed point use the eigenlines of a nonidentity element to find a common line. For a preserved pair use the eigenlines of a nonidentity element of the kernel on that pair. Such an element exists by the order bound, fixes two distinct lines and is semisimple. Trying all elements and checking preservation therefore suffices. Apply §2 of the earlier projective descent argument to rationalize the mark and its image. If $|G|\le120$ absorb a coset representative as a constant change and make this a listed cluster instead. Both operations retire a free parameter. Thus the same decreasing sum proves termination.

**Lifting the finite part for counting.** To implement a listed $G$ as a genuine small matrix group take the inverse image in $\mathrm{GL}_2(k)$ with determinant confined to the Sylow two-subgroup of $k^\times$. It maps onto $G$, since one can remove the odd part of a determinant by scalar multiplication using the inverse of two modulo the odd order. Its scalar kernel has order $b=2^{v_2(|k|-1)}$. For $|k|=5^j$, $b=4\cdot 2^{v_2(j)}\le4j$, by factoring successive differences of squares. Enumerate the kernel by successive square roots as in the projective descent argument. This lifted group has polynomial size, normalizes $U$, and commutes with the separate original scalar parameters. Thus in §6 include the lifted groups in the small-group algorithm. At most three occur on a word, so their combined layer image still has polynomial order. In the denominator of the count use $b$ in place of $|k|-1$ for each listed cluster, since there are exactly $b$ representative lifts of a projectivity and the individual scalars absorb the ambiguity. All other factors are unchanged.

This proves the stated extension, deterministic in characteristic five.

## 8. Small characteristic via the displacement itself

We give a second extension, removing the restrictions on the characteristic as well. This part replaces the splitting and coboundary step of §3. We first pass the **cocycle**, rather than a vector representing it, to a simple subquotient. The two extra kinds of cocycle that can survive have binary forms attached to them.

**Theorem (all characteristics).** The decision and exact counting assertion of the opening theorem holds over every finite field, with the same multiplicity and order bounds. The time is Las Vegas expected polynomial in general and deterministic polynomial in fixed characteristic.

For this part take $p=2$ or $3$. Keep §§1–2 and the listed groups of §7. Use the prime field as the common field for parameter descent. A cluster field need only embed into each of its original fields as a prime-field extension. Retire to listed groups all parameters of field size at most 9. Their projective orders are at most 720. Hence every still free field has size $Q=p^e$ with $e\ge4$ for $p=2$, $e\ge3$ for $p=3$. All these special linear groups are perfect, by the transvection commutator argument of §3. A descent to a subfield is measured by degrees over the prime field. We give the details of the new steps.

### 8.1. Equivariant filtrations on the split layer

Split the layer over a common word field $M$ as in §§3 and 7. The original scalar and tensor operations over $F$ remain in force. Each occurrence of a free parameter now has its own prime-field embedding, including any twists produced below. Write $V_i$ for the natural module twisted by the $p^i$-power map of one free field, with $i$ read modulo its degree $e$. Work up to determinant characters, which act as scalars. There is an explicit filtration of each tensor block of at most three free indices stable under the full free general linear factors. Its factors for each special linear group have the form
$$
                    \bigotimes_i \operatorname{Sym}^{d_i} V_i,
             \qquad 0\le d_i<p,\quad\sum_i d_i\le3 .
             \tag{8}
$$
The total number of surviving natural indices across groups is still at most the original number. Here and below a symmetric power in a quotient is in the polynomial convention, with basis the commutative monomials.

For characteristic two and two equal twists, the map to the symmetric square has kernel the alternating line. In the quotient, the squares form the next twist of the natural module and the remaining quotient is the determinant line. Tensor these filtrations with any remaining index and repeat if the new twist coincides with another. For characteristic three, two equal twists split as in §3. For three equal twists use first the map onto the symmetric cube. Its kernel is the direct sum of the two alternating-pair placements, by their disjointness and dimension. In the symmetric cube the pure cubes form the next twist. The remaining plane is the natural module times the determinant, by sending $X^2Y,XY^2$ modulo cubes to $X,-Y$ times the determinant basis. This follows on diagonal, swap and elementary shear matrices. These constructions give the asserted filtrations by refining tensor products factor by factor. In the final factors all symmetric powers have degree below the characteristic, so they embed in ordinary tensor powers by symmetrization.

The factors are absolutely simple for $P$. The interpolation proof of §3 still separates each twist, because the digits are strictly below $p$. For $p=3$ the weights of each individual symmetric degree $0,1,2$ under the raising-lowering commutator are distinct modulo three. For $p=2$ the only nonconstant degree is one, and the two elementary raising and lowering matrices already generate the matrix algebra. The argument applies also to products. Trivial factors are permitted.

### 8.2. Selecting a nonzero cocycle in a simple factor

Use the translated decompositions from §7. Within each block refine the ordering by the preceding filtration, reading quotients first. Thus each order gives a descending chain
$$
 E_M=E_0\supset E_1\supset\cdots\supset E_b=0
$$
of $P$-submodules with simple successive quotients. The chain for $\gamma$ is carried to the corresponding chain for $\delta\gamma$ by a transporter whose listed and swap part is $\delta$. This follows because each refinement inside a free tensor block is equivariant for the full general linear factors, and the listed coordinate bases were translated before refinement.

For input $x$ put $R=R_x\otimes_{\mathbb F_p}M$. Find the last $j$ for which all values of $d_x$ lie in $(E_j+R)/R$. Testing generators suffices by the cocycle law. Since the displacement is nonzero, $j<b$. The natural map
$$
       E_j/E_{j+1}\ \longrightarrow\ (E_j+R)/(E_{j+1}+R)
$$
is a nonzero surjection, hence an isomorphism by simplicity. Projecting the values gives an ordinary nonzero cocycle in the explicitly identified simple factor. A trivial factor is impossible by perfectness. Every operation here uses linear systems, including taking representatives modulo $R$. No invariant complement to $R$ is required. Transport covariance is exactly that of §2 on the new quotient, with the actions of the indicated embedded free matrices and an overall scalar.

### 8.3. Cocycles on the simple factors

Let $c$ be the selected cocycle in a nontrivial simple factor $V$. If it has the form $c(a)=av-v$, then $v$ is unique because $V^P=0$. Find it by linear equations on generators. This gives the projective tensor used in §§4–5. We classify what to do when these linear equations fail.

If at least two different special linear groups act nontrivially, every cocycle is inner. To see this, restrict to one factor $G$. Its space of cocycles modulo inner ones with coefficients in the tensor product is the analogous space for its own module tensored with the other modules, by linearity. The restriction class is fixed by every commuting factor, since for commuting $a,b$ one has
$$
                 (b-1)c(a)=(a-1)c(b).
$$
Another nontrivial simple factor has no invariants, so the restriction class vanishes. Subtract an inner cocycle to make the restriction zero. The same identity forces the other values to be $G$-invariant, hence zero. Trivially acting groups make no contribution by perfectness.

We are left with one $G=\mathrm{SL}_2(\mathbb F_Q)$. Normalize $c$ to vanish on the diagonal torus by subtracting an inner cocycle, possible by averaging. On $u(t)=\left(\begin{smallmatrix}1&t\\ 0&1\end{smallmatrix}\right)$ put $b(t)=c(u(t))$. As in §3,
$$
          b(s^2 t)=\operatorname{diag}(s,s^{-1}) b(t).
$$
An additive coordinate is a linear combination of $t^{p^r}$, $0\le r<e$, and a nonzero coefficient requires weight $2p^r$ modulo $Q-1$. If the restriction to the upper group is inner, the full cocycle is inner by averaging the orbit of an affine fixed point over its cosets, of index $Q^2-1$. The normalizations and averages here are for the proof only.

**Characteristic two.** The nonempty set $I$ of distinct twists has size at most three. Index the tensor basis by $S\subseteq I$, putting the lower vector $Y$ in the positions of $S$, the upper vector $X$ elsewhere. If $b$ is nonzero take a nonzero coordinate $b_S$ with $|S|$ maximal. It is additive since $u(t)$ only moves downwards in subset size. Take a nonzero term $\alpha t^{2^r}$ in it.

Suppose $j\in S$ and put $T=S\setminus\{j\}$. From $u(t)^2=1$ we have
$$
                0=\sum_{i\in I\setminus T}t^{2^i} b_{T\cup\{i\}}(t)
$$
in coordinate $T$, since larger subsets give zero. Each coordinate on the right is additive. Exponents $2^i+2^s$ for $0\le i,s<e$ are distinct for distinct unordered pairs and at most $Q$. They remain distinct as functions on the field, since they lie in $[2,Q]$, a complete interval of distinct residues modulo $Q-1$. Therefore $r\ne j$ and cancellation requires $r\in I\setminus S$. The torus weight condition now says
$$
            \sum_{i\in I\setminus S}2^i-\sum_{i\in S}2^i
                         \equiv 2^{r+1}\pmod {Q-1}.
$$
Moving the positive $2^r$ across leaves a signed sum of distinct powers, one for every member of $I$, equal to zero modulo $Q-1$. Its absolute value is smaller than $Q-1$ since $|I|\le3<e$, and it is nonzero by uniqueness of binary expansion. This contradiction leaves only $S=\varnothing$.

The highest coordinate has weight $\sum_{i\in I}2^i$, which can be congruent to a single cyclic binary digit only when $I$ is a singleton $\{i\}$. In this case the upper value is $\alpha t^{2^{i-1}}X$ in the twisted natural module, with the exponent index read cyclically. Realize $V_i$ as the pure squares in $\operatorname{Sym}^2 V_{i-1}$. The upper value is the displacement of $\alpha XY$ in this larger module. Subtract this displacement, which takes values in $V_i$ on the whole group since the quotient is trivial on $G$. The remainder is inner in $V_i$ by the upper-group argument. Thus **every non-inner cocycle here is the displacement of a binary quadratic** in $\operatorname{Sym}^2 V_{i-1}$.

**Characteristic three.** Odd total degree is inner by commuting with the central $-I$. For degree two the module is either one symmetric square or two distinct twists. Take a basis making the upper subgroup upper unitriangular and consider the last nonzero coordinate of $b$. It is additive. A term $t^{3^r}$ requires
$$
                 \pm3^i\pm3^j\equiv 2\cdot3^r\pmod {Q-1}.
$$
Rotate the exponents by multiplying by the inverse of $3^r$ modulo $Q-1$. The left side now has absolute value at most $2Q/3<Q-3$, so equals 2 as an integer. The only possibilities are $1+1$ and $3-1$, by divisibility by three. In the equal-twist case only the top coordinate can occur and its term is the displacement of a multiple of $XY$ as in §3.

In the other case the two twists are $r,r+1$ cyclically. For $e\ge3$ only one such orientation occurs. The relevant weight space is $Y\otimes X$ in that order of factors. Order the basis as $X\otimes X,Y\otimes X,X\otimes Y,Y\otimes Y$. The normalized cocycle therefore has upper values supported on the first two positions, with second coordinate $\alpha t^{3^r}$. Identify the module with the four-dimensional subspace of $\operatorname{Sym}^4 V_r$ spanned by $X^4,X^3Y,XY^3,Y^4$, by multiplying a linear form by a cube. The quotient is trivial on $G$, since $X^2Y^2$ is fixed modulo this subspace by the elementary generators. Its upper displacement is
$$
                  2t^{3^r}X^3Y+t^{2\cdot3^r}X^4.
$$
Subtract $\alpha/2$ times that displacement. The remainder still vanishes on the diagonal torus and can have only a highest coordinate on the upper group. Its weight does not pass the digit test above, so it vanishes there. Thus **every non-inner cocycle here is the displacement of a binary quartic** in the indicated larger module.

In either exceptional situation the representing form in the larger module is unique. The only torus-invariant line there in the sense of pointwise invariants is the middle monomial line, by the field-size bounds and invertibility of the twist modulo $Q-1$. The displayed upper action does not fix that monomial. Consequently no invariant vector gives ambiguity. Find the form directly by solving the displacement equations on generators in the larger module. The embeddings by squares and by products with cubes are equivariant for general linear changes, up to the scalar characters already discarded projectively. Uniqueness now implies that under any transporter the resulting projective form transforms by the corresponding twisted general linear action. The distinction between inner and non-inner is also preserved.

### 8.4. Completing the comparison

Record the selected quotient label, the inner or non-inner type and, for inner tensors, the flattening ranks in each translated order. Align these data as in §7. For inner tensors use the preceding array procedure, using every surviving index with its actual prime-field embedding. For non-inner values use the sets of projective roots of the forms, taking annihilators to obtain lines on the natural plane. Undo the known Frobenius twist. Each set has between one and four points. All roots needed for an array lie in an extension of the word field of degree dividing 12, since each irreducible degree is at most four. Keeping just the sets gives necessary conditions, which suffice because the original tests remain imposed.

If their union has at most two points use a mark. Otherwise try three-point assignments and compatible translations as in §7. The kernel on the translation side now embeds in a product of groups of degree at most four, so is solvable. The same composition-factor argument bounds every nonabelian simple factor of the resulting projective group by 720. By the same finite subgroup classification a subgroup of order above 720 without a preserved point or pair would have to contain a simple subfield factor of type $\mathrm{PSL}_2(2^j)$ or $\mathrm{PSL}_2(3^j)$ of order greater than 720. Indeed the first field sizes above 9 here are 16 and 27, and all the smaller projective groups already have order at most 720. Hence one obtains a mark or a listed cluster of order at most 720. For a preserved pair, the kernel element fixing both points can be chosen nonidentity as before, also in characteristic two. This reasoning applies equally to the arrays of inner tensors with the enlarged bound.

For $p=2$ a listed projective group lifts uniquely to determinant one by scalar adjustment. For $p=3$ the Sylow two-subgroup lift in §7 has scalar kernel of order at most $4j$ when $|k|=3^j$, by factoring differences of squares (order two for odd $j$, and $2^{2+v_2(j)}$ for even $j$). The size and counting arguments remain polynomial. The subfield and matrix descent operations use the prime field in place of $F$. The linear map on an original module is still linear over its own field, since its entries are obtained by embeddings into that field. The original tensor product over $F$ still splits into word fields as before. On each field coordinate the scalar actions are monomials of prime-field embeddings, precisely the hypotheses of the scalar lemma with prime base field. All representation dimensions over that base remain polynomial. In particular no assertion that a new twist fixes $F$ is necessary.

Every restart decreases the sum of the free parameter degrees over the prime field. At termination the counting correction in §§6–7 applies without change. This proves the all-characteristics theorem. $\square$
