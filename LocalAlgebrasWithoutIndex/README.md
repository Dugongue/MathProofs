# Removing the global group index in local algebra canonization

Consider an associative unital algebra $A$ over a fixed coordinatized finite field $F$ of order $q$ and characteristic $p$, with radical $J$ and $A/J=F$. The input is the multiplication table. The preceding [intrinsic initial algebra argument](../IntrinsicInitialAlgebras/README.md) paid an index for grade actions whose commutator groups are not $p$-groups. We remove that index entirely. We also allow arbitrary socle degrees in the initial algebra, including ones strictly below other socle degrees.

Here is the parameter. Use the intrinsic initial multigraded algebra $B$ defined below. For every degree $\alpha$ supporting a nonzero element of its two-sided socle let
$$
 d_{\alpha i}=\operatorname{rank}\left[B_{e_i}\longrightarrow
         \operatorname{Hom}_F(B\otimes B,B_\alpha),
 \quad x\longmapsto (a\otimes b\longmapsto (axb)_\alpha)\right].
$$
Set
$$
 R=\max\left(1,\ \max_\alpha\sum_{i: \ d_{\alpha i}>1} d_{\alpha i}^2\right).
$$
Treat $A=F$ directly.

**Main theorem.** A canonical ungraded multiplication table, an isomorphism to it and generators of the full ungraded automorphism group are obtainable deterministically in $q^{O(R)}N^{O(1)}$ time for explicit input length $N$. No grading or splitting is required. The dimensions of the individual tangent layers, the Loewy length, and the number of socle degrees are unrestricted.

The group argument combines small images on successive linear quotients, as in [local permutation actions](../LocalOrbitSubspaces/README.md), with a possibly large kernel on those quotients. That kernel is retained faithfully on matrices. In particular no faithful permutation action of small degree on the entire group is required.

## 1. Group operations for small images with a unitriangular kernel

Let $G$ be given faithfully by generators on one or several explicitly based spaces over $F$. Assume an invariant filtration on each, with image order at most $M$ on each successive factor. Choose bases adapted to the filtrations. These bounds hold for every subgroup considered below.

**Lemma 1.** Membership with lifts, generator reduction and normal closure of a supplied list inside a supplied subgroup take deterministic time polynomial in $M$ and the written size. Products used for lifts may be stored as straight-line programs.

*Proof.* For a subgroup $K$ enumerate each factor image of $K$ by its generators. Use the regular action of each image on itself. This gives the simultaneous image $P$ on a disjoint union of polynomially many points in the stated bound. For membership of a candidate matrix first require filtration preservation and check that each factor matrix is in its respective image. The kernel of $K\to P$ is a subgroup of an upper unitriangular group in adapted coordinates, using a block direct sum if necessary.

We recall how to describe this kernel without enumerating $P$. Use deterministic polynomial-time permutation group stabilizer chains, keeping lifts of strong generators and transversals by tracking products. The following explicit relations suffice. Use the successive point stabilizers $P=P_0\ge P_1\ge\cdots\ge P_m=1$. At level $i$, let $S_i$ be strong generators for $P_i$ including those at later levels, with inverses allowed. For each point in the orbit of the next base point take a transversal $t$ in $P_i$ carrying that base point there, using the identity for the base point. For $s\in S_i$ express
$$
 st=t'w,
$$
where $t'$ has the new image and $w\in P_{i+1}$ is expressed in the later generators by sifting. Use these relations on the chosen matrix lifts, putting the defects $st(t'w)^{-1}$ on a list. Include discrepancies between each input generator and a product of the chosen lifts with the same image. One can include the original generators in $S_0$. Transversals are words in strong generators at their level, with corresponding product lifts. If two lifts for an identical permutation are retained, include their quotient.

Take the normal closure of these defects in $K$. Modulo it, every word in the generators at a level is a transversal followed by a word at the next level, by using the relations from right to left. Thus the quotient has size at most the product of the transversal counts, namely $|P|$. All defects belong to the kernel, so the closure is exactly the kernel. The number of relations is polynomial in the permutation degree and the number of input generators.

For clarity, that normal closure can be computed **inside the unitriangular kernel**. Use the unitriangular pivot algorithm of [filtered linear actions](../FilteredOrbitCanonization/README.md), Theorem 1. The elementary principle is to order strict upper entries by increasing superdiagonal and refine by prime-field coordinates. For elements vanishing in all earlier positions, the next coordinate is additive. Keep at most one normalized pivot per position and reduce by powers of the pivots. Add missing pivots, also testing pivot $p$th powers and conjugates of later pivots by earlier ones. Powers move strictly later or become identity, and conjugation preserves the leading entry of a later pivot. At closure the ordered pivot products with exponents below $p$ form the subgroup, by downward induction on the positions. This supplies membership and products with polynomially many pivots using binary powering. Adjoin conjugates of the current kernel generators by input generators and inverses whenever they enlarge the subgroup. All remain unitriangular by normality of the ambient kernel of the factor action. At most $\log_2|K|$ strict enlargements occur, a polynomial bound from the matrix dimensions and field bit length.

For general membership first sift the image in $P$ and apply the residual test in the kernel. Generator lists may be shortened by retaining only elements enlarging the generated subgroup. Normal closures in arbitrary subgroups now use this full membership test and the same strict enlargement bound. None of the kernel calculations invoked full membership circularly. $\square$

## 2. Dense tensors under triangular block actions

**Lemma 2.** For a group as in Lemma 1, an affine action $x\mapsto L_g x+d_g$ on an explicit space with linear image of order at most $T$ admits deterministic point canonization, a witness and full stabilizer generators in time polynomial in the written size, $M$ and $T$. The group data and ambient coordinate conventions are fixed for comparison.

*Proof.* Enumerate the linear image with representatives and generate the kernel $P$ by Schreier generators. On $P$ the displacement is additive. Take a prime-field basis of the displacement image from these generators and retain lifts. Its kernel is normally generated in $P$ by the differences between generators and their prescribed products of basis lifts, together with commutators and $p$th powers of basis lifts. Indeed modulo the resulting normal subgroup the quotient is elementary abelian on at most as many generators as the dimension of the image, so its order cannot exceed the image order. Lemma 1 implements the closure. Keep all original matrix generators along with their affine actions during these operations.

For each image representative apply it first and reduce the point modulo the additive image of $P$ by fixed row elimination. Every such translation is realized, and the successful movements in this trial form a coset of the displacement kernel. Take the least result and combine all winning cosets. After translating by the inverse of a winner their union is the entire stabilizer, so adjoining their generating sets and translated representatives suffices. $\square$

**Theorem 3.** Suppose $G$ acts simultaneously on a list of explicit dense mixed tensors of order at most $l$, using the given spaces and duals in any repeated positions. A canonical list, a movement and generators of the full stabilizer take $(M^l N)^{O(1)}$ deterministic time, where $N$ includes the group data and explicit dense arrays.

*Proof.* For a primal slot take an adapted basis, for its dual take the reversed dual basis so the actions are upper block triangular. Split the tensor into blocks indexed by one grade per slot. Order them lexicographically so the action is upper block triangular. Every diagonal block has image order at most $M^l$ as an image of a subgroup of the product of the corresponding grade images. Process the last block first and then move backwards. Under the group preserving the processed suffix, the next block transforms affinely, with translations coming from the fixed suffix. Apply Lemma 2, carry the other data along and pass to the whole target stabilizer. Any two choices of a winner leave the pending data in one orbit under this group. The affine canonization step is independent of its generating list since it chooses the least among the fixed-coordinate reductions modulo the intrinsic translation image over the full linear image. At completion the retained stabilizer is exact.

Process lists in order. The number of tensor blocks is at most the dense length after zero-dimensional factors are omitted. All representations required for testing the affine action are computed from the current matrices and the normalized suffix. $\square$

## 3. Producing the intrinsic layers

Here are the specific preparations for the main theorem. First recover $J$ as the kernel of the unique character to $F$. On the dual regular module intersect the current subspaces with each eigenspace for left multiplication by successive basis elements, starting with the whole dual. Distinct patterns give a direct sum, so there are at most $\dim A$ nonzero spaces at a time. A simultaneous eigenfunctional $v$ satisfies $v(xy)=\lambda(x)v(y)$ for all $x,y$, where $\lambda$ extends the eigenvalues linearly. Thus $v/v(1)=\lambda$ is a character for nonzero $v$. All characters kill the radical and the residue map is a character. This takes polynomial time in $qN$.

Use the distinct members of
$$
 \left(\{x\in J:xJ^h=0\}+J^2\right)/J^2,\qquad h=0,1,\ldots
$$
as a descending flag on $J/J^2$, ordering from the full space to zero. Lift a basis of each successive quotient. Give words in these lifts the multidegree counting the successive colors. Use increasing length and then, for equal lengths, the larger entry first at the first difference. The tails of this order on words span an intrinsic multiplicative filtration. Indeed replacing a lift introduces terms of the same color, later colors and terms in $J^2$, all of which preserve tails by additivity of the order. The words span by the successive radical powers. The algebra of the filtration quotients is the connected multigraded initial algebra $B$, generated by its unit degrees.

Construct it by selecting basis words in each $J^l/J^{l+1}$ greedily from later to earlier degrees. At the next length try only retained prefixes followed by single generators. Replacing a discarded prefix by its combination of retained prefixes of the same or later degrees, modulo the next radical power, proves the rule inductively for every tail. Products in the associated algebra keep the component at the sum degree. The nilpotency index is at most $1+\dim A$, so this construction has polynomial cost.

For $\alpha$ as in the main theorem define
$$
 I_\alpha=\{x\in B:(a x b)_\alpha=0\text{ for every }a,b\in B\},
 \qquad C_\alpha=B/I_\alpha .
$$
These are homogeneous ideals by taking homogeneous multipliers. The intersection of **all socle-degree** ideals here is zero. A nonzero ideal meets the two-sided socle by multiplying on both sides by radical powers with maximal surviving total exponent. No nonzero socle element can be in the intersection, since taking both multipliers to be one already detects a nonzero component. This also explains why one may use socle degrees that are not maximal. Each $C_\alpha$ is generated by the spaces $W_{\alpha i}=(C_\alpha)_{e_i}$ of dimensions exactly $d_{\alpha i}$.

We need a canonical graded table for $B$ with a witness and generators of its graded group $H$. The [socle support method](../SocleSupportCanonization/README.md) applies in time $q^{O(R)}N^{O(1)}$. We spell out the adjustments.

1. Take a basis in each $W_{\alpha i}$. With ordered generating lists the quotient table has a canonical basis by retaining independent words starting from one and right multiplying retained words by all generators in queue order. Include the generating lists in these coordinates. Each table is normalized by enumerating changes on the generator spaces of dimension greater than one at that top. Each one-dimensional generator change acts by a scalar on every multidegree, so it is automatically a graded automorphism and must be retained in the group without enumerating their combined choices. Keep all winning movements. For each top the number of trials is at most $q^R$.
2. For each $i$ retain the simultaneous image of $B_{e_i}$ in the direct sum of the corresponding $W_{\alpha i}$. Those maps are injective by the intersection argument. Normalize this list of subspaces under the product of the table stabilizers, acting in a correlated way at the different degrees. The small-block operation of [compressed tensor canonization, Theorem 2](../RecursiveTensorRealizations/README.md) costs $q^{O(R)}N^{O(1)}$ since block dimensions are at most $\sqrt R$. Briefly, normalize each successive prefix projection by its kernel on the new block and a map from the old projection to the quotient of the new block. Extend that map arbitrarily to the old sum and adjoin translations vanishing on the old projection. On restrictions to each old block only $q^R$ possible maps occur. Normalize the ordered tuple by point stabilizers and project out the translations, which correct precisely the ambiguity of extensions.
3. Reconstruct the subalgebra in the product of the quotient tables generated by the resulting images in reduced basis order. This gives a canonical graded table with its isomorphism. Grade-preserving automorphisms induce simultaneous movements on all quotient generator spaces. Conversely table symmetries preserving the images restrict to symmetries of the generated algebra. The group on the original generator spaces is faithful on the entire algebra by generation. This gives generators of $H$. Fix the generator procedure on the canonical graded table.

No socle maximality enters this reasoning. We next use the quotient tables a second time, on **all degrees**, not only on generators.

## 4. The small-image filtration and the proof of the main theorem

For a fixed degree $\beta$ there is an equivariant injection
$$
 B_\beta\longrightarrow \bigoplus_\alpha (C_\alpha)_\beta .
$$
On a single summand the image of $H$ has order at most $q^{R+1}$. Indeed a quotient automorphism is determined by its generator actions. At most $q^R$ choices occur on the generator spaces of dimension greater than one. Two automorphisms with the same such actions differ by scalars on the one-dimensional spaces. Every word of degree $\beta$ receives the same product of these scalars, and the words span the summand. This gives at most $q-1$ possibilities for the difference on this degree, even when the degree is large.

Order the tops by degree. Intersect in $B_\beta$ the kernels of the projections to successively more summands. This gives an $H$-invariant descending filtration ending at zero whose factors embed into single summands. Their image orders are at most $M=q^{R+1}$. This is the step that avoids paying for the simultaneous action on all top quotients.

Identify the filtered space of $A$ with the graded vector space of the canonical table by lifting the graded witness along the chosen tails. Write $\mu$ for its transported product. Use the group $G=UH$, with $U$ all block unitriangular maps preserving the tails and inducing identity on each degree. Use elementary shears with coefficients in a prime-field basis of $F$ for generators of $U$. The group $H$ acts block diagonally. Refine each degree tail by the filtration just constructed in its quotient. The resulting flag is preserved by $G$ and every factor action has order at most $M$, since $U$ is trivial on each original degree. The refined flag, its adapted coordinates and $G$ can all be chosen from the canonical graded table alone.

An ungraded algebra isomorphism respects the intrinsic word tails and induces a graded isomorphism on the initial algebras. After alignment it lies in $UH$ by factoring off that graded map. Conversely a movement of the product tensor is an algebra isomorphism. Apply Theorem 3 to $\mu\in A^*\otimes A^*\otimes A$, with $l=3$. The time is $q^{O(R)}N^{O(1)}$. The resulting tensor is an actual canonical multiplication table, with the witness and generators transported back to input coordinates. This proves the main theorem. $\square$

### Why the former index can be large

Let $q$ be odd. For distinct integers $d_i\ge4$ take a commutative local algebra with generators $y_i,x_{i1},x_{i2}$. Products between different indices vanish. Within each index use
$$
 y_i^{d_i+1}=0,\qquad x_{ia}y_i^2=0,\qquad
 x_{ia}x_{ib}=\delta_{ab}y_i^{d_i}.
$$
A basis consists of one, the indicated positive powers up to $d_i$, the $x_{ia}$ and the $x_{ia}y_i$. Indeed these span by the relations, and multiplication on their formal basis by those rules is associative. A triple containing two $x$ factors and another positive-degree factor vanishes in either order, while triples with fewer $x$ factors obey ordinary truncated multiplication.

The $x$ vectors enter the intrinsic tangent chain at $h=2$, and each $y_i$ at $h=d_i$, as tested by products with $y_i$ and its powers. The initial algebra drops the positive right sides of the quadratic relations, since they have higher total degree. The remaining basis gives all its components. The socle degrees are the degrees of $x_{ia}y_i$ and of $y_i^{d_i}$. At each top of the former kind two $x$ directions and one $y$ line contribute. Thus $R=4$ independently of the number of indices. Each pair of $x$ directions can be moved in the initial algebra by its own full $\mathrm{GL}_2(F)$. These images have commutator groups that are not $p$-groups, as the upper and lower elementary additions lie in the commutator group by conjugation with diagonal scalings and generate a group containing $-I$. The simultaneous index in the earlier method therefore grows exponentially.

The example is nonsplit. In the initial algebra the subspace of radical elements killing the square of the radical has zero square, while in the displayed algebra it contains the $x_{ia}$ with nonzero squares. Thus the improved estimate applies even when the graded comparison alone is insufficient.
