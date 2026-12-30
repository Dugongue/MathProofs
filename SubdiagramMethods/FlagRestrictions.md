# Reading all three determinants from restrictions of a bilinear map

Fix a finite field $K$ of order $q$. An ordinary comparison of two bilinear maps is a triple of invertible linear maps satisfying

$$
                T'(f_X x,f_Y y)=f_Z T(x,y).
$$

All spaces have specified bases. The goal is to prescribe the three determinants simultaneously. Dualizing two roles turns an ordinary three-tensor into this problem, with the corresponding determinants inverted. Write $N\ge 2$ for the explicit input length. Constants in logarithmic bounds and tuple lengths are fixed. All many-one reductions below are deterministic, run in polynomial time, and output one pair of ordinary three-tensors over $K$.

The first result extracts flags from an unmarked input. Two input layers of dimension logarithmic in $N$ can give an output layer of dimension quadratic in $\log N$. We refine it using ranks on individual vectors. A second result uses orbit information and reads the determinant even when a point stabilizer still acts on the output. The integer used there is a count of orbits on the source. We do not establish the required bounds for unrestricted tensors.

## 1. Two intrinsic filtrations

Regard $T$ as a linear map $X\otimes Y\to Z$ and put $L=\ker T$. If the two ranks differ, reject. An ordinary comparison forces an isomorphism on the image. When the image is proper in $Z$ its extension has free determinant, since a single complementary vector can be rescaled. Thus we may use the image as output, omitting its determinant requirement in this case. The following formulas apply to a surjective map.

Define the unital stabilizer algebras

$$
 A_X=\{D\in\operatorname{End}(X):(D\otimes 1)L\subset L\},\qquad
 A_Y=\{D\in\operatorname{End}(Y):(1\otimes D)L\subset L\}.
$$

These are given by linear equations. A comparison conjugates each algebra onto its counterpart, since $f_X\otimes f_Y$ carries the kernel to the kernel. Take the powers of the Jacobson radical acting on the corresponding space, in reverse order and with repetitions removed. These are transported flags, obtained in deterministic polynomial time by the finite-algebra procedures recalled in [Variable targets, §2](../ClassicalTensorDeterminants/VariableQuiver.md). Zero spaces can be omitted.

Use the notation

$$
  0=X_0<X_1<\cdots<X_s=X,\qquad E_i=X_i/X_{i-1}
$$

and similarly $Y_j,F_j$. The following argument also works with any polynomially constructed flags transported by every comparison. In particular they may come from a subdiagram obtained by forgetting constraints. For surjective $T$ extra tensors can remain in the comparison. If $T$ is not onto, the free complementary determinant argument requires the complement to be unconstrained.

Filter $Z$ by the images of $X_{i-1}\otimes Y+X_i\otimes Y_j$ in lexicographic order. Its successive quotients $W_{ij}$ carry surjections

$$
                 T_{ij}:E_i\otimes F_j\longrightarrow W_{ij}.
$$

Indeed the preceding step is the image of $X_{i-1}\otimes Y+X_i\otimes Y_{j-1}$. This gives the quotient map independently of lifts. A comparison transports each of these smaller maps. This is the product filtration of [Pointed comparisons, §4](../JointTensorDescent/SignDescent.md).

Assume both input flags have maximum layer dimension at most $c\log N$. On each $E_i$ list **all vectors**, coloring a vector $u$ by

$$
              \big(\operatorname{rank} T_{ij}(u,-)\big)_j .
$$

Do the same on $F_j$ with the inputs reversed. Order the colors lexicographically. Take the spans of all vectors up to each color, retaining just dimension increases. These give transported refinements. One may instead use any polynomial-time colors transported by the comparisons, or refine the displayed colors by such data. For instance one can record the numbers of vectors of each color on the opposite side producing zero with a given vector. Iterated refinement using the two systems together and a common ordering of color names preserves all comparisons.

**Theorem 1.** Under the logarithmic input layer bound, suppose the images of the lexicographic product filtration for the refined input flags have all successive dimension increases $O(\log N)$. Then simultaneous prescriptions of all three determinants reduce to ordinary tensor isomorphism. In particular it suffices if the product of the maximum refined input widths is $O(\log N)$. No supplied markers or group information are needed.

**Proof.** All lists used in the refinement have polynomial size. A mismatch of the transported flag dimensions excludes any ordinary comparison. Mark the flags by inclusions and quotient projections. Every comparison lifts with the actual maps on the successive quotients. For a quotient of dimension $a$ attach its graded exterior algebra, with multiplication by elements of degree one. These products span the higher degrees, so the induced top line carries the determinant. The full dimension is $2^a$, polynomial under the bound. Concatenating ordered lifts of the graded frames gives a matrix $V$ in the original basis and similarly $V'$ at the target. Multiply the quotient determinants by $\det V'/\det V$ to read the determinant in the original bases, by block triangularity. Tensor products and duals of lines implement any desired products with fixed exponents. For a prescribed scalar use a marked nonzero vector with that ratio on the two sides. The [ordinary packing](../DeterminantCharacterReductions/ThreeCharacters.md) with trivial characters completes the reduction. $\square$

The proof permits different refinements on $E_i,F_j$ for each $W_{ij}$. In that version refine the images inside the individual $W_{ij}$ by the corresponding local product flags. Only the resulting dimension increases must be logarithmic.

## 2. An unmarked family with large output layers

Take $d\ge3$, $m=2^{d^2}$, and $r=\sum_{a=1}^d(d+a)$. Use $m$ groups of input spaces on each side,

$$
          X=\bigoplus_{i=1}^m\bigoplus_{a=1}^d X_{ia},\qquad
          Y=\bigoplus_{j=1}^m\bigoplus_{b=1}^d Y_{jb},
          \qquad \dim X_{ia}=\dim Y_{ia}=d+a .
$$

Keep the summand $X_{ia}\otimes Y_{jb}$ precisely when $i<j$ or when $i=j$ and $a\ne b$. Let $Z$ be the direct sum of the kept summands and $T$ the projection. Use just this map with no extra data.

For each $X$-summand let its neighbors be the $Y$-summands with which it is kept. An endomorphism belongs to $A_X$ exactly when every nonzero block maps into a summand whose neighbors are a subset of the original neighbors. Indeed test on a discarded pure tensor and project the result to individual summands. The converse follows by linearity. Within each group of index $i$ the neighbor sets are incomparable. Every neighbor set at $i+1$ is strictly contained in every one at $i$. Thus $A_X$ has full endomorphisms on each individual diagonal summand, every block into a later group, and zero elsewhere. Its radical consists of the strictly group-triangular blocks, since they form a nilpotent ideal with semisimple quotient. The $k$th power acting on $X$ gives exactly the groups after the first $k$, by factoring elementary maps through intervening nonzero summands. The situation on $Y$ is reversed.

Hence the input layers are precisely the groups of dimension $r=\Theta(\log N)$ on both sides. Here $\log N=\Theta(d^2)$ since the dimensions and explicit array length are polynomial in $m,d$ and at least $m$. Index the resulting layers by their original group names. For $i=j$,

$$
                      \dim W_{ii}=r^2-\sum_{a=1}^d(d+a)^2
                                  =\Theta(\log^2 N).
$$

A nonzero vector in this input layer supported on a single summand $a$ has rank $r-(d+a)$ on the matching output layer. A vector supported on at least two summands has rank $r$, since the map then has zero kernel on each opposite summand and these images are independent. All other layer ranks are constant on nonzero vectors. Thus the rank colors separate the individual summands on both sides before the vectors of mixed support enter. The refined widths are at most $2d$, proving Theorem 1 applicable.

No bounded tuple of input layer vectors has stabilizer acting trivially on $W_{ii}$ throughout this family. The ordinary group contains independent general linear groups on every individual summand with the resulting actions on the kept products. On any chosen $X_{ia}$ the projections of a tuple of length less than $d$ leave a nonidentity linear automorphism fixing them pointwise. It acts nontrivially on the tensor product with any $Y_{ib}$ for $b\ne a$. This distinguishes the rank refinement from requiring a bounded tuple to determine the entire map of the original output layer.

## 3. Conditional relations on a moving set

A **value test** for a bit is a pair of ordinary comparisons, indexed by zero and one, of which precisely the one indexed by the bit succeeds. We require this property only when the underlying ordinary comparison is possible, which we impose separately. A fixed finite value is handled with one test per possible value. The tests are on independent copies. All finite sets and tests used have polynomial size.

**Lemma 2.** Suppose $A,B$ are sets of records carried by the actual comparison $f$. For every fixed source name $z$ in $A$ and fixed target name $w$ in $B$ there are value tests for $a_z,b_w$ respectively. Ordinary attachments can impose

$$
                         a_x=b_{fx}\quad(x\in A)
$$

on that same $f$, retaining every $f$ satisfying these equations.

**Proof.** It suffices to compare bits. Encode sets by coordinate algebras with primitive idempotents permuted, and record tuples by sets with projections. A copy of an auxiliary comparison over each record is made by direct sums with the coordinate algebra acting by projections. Sum the tensors of the copies within the corresponding positions. Isomorphisms are then independent at matched positions. Use binary shifts over moving records, with addition relations as in [Pointed comparisons, §1](../JointTensorDescent/SignDescent.md). To enable a shift by an independent test, place its two objects over zero and one identically on both sides. If the shift is nonzero these objects must match and any such match suffices with its inverse.

For each fixed $z$ prescribe a shift $s_{x,z}$ above each moving $x$ by distinguishing position $[x=z]$ at the source and zero at every target. For each fixed $w$ use zero at every source and position $[y=w]$ over each target $y$. Thus the shifts are

$$
             s_{x,z}=[x=z],\qquad t_{x,w}=[fx=w].
$$

Split $s_{x,z}$ into two shifts summing to it, allowing the one of index $i$ to be nonzero only if $a_z=i$. The index-one part is exactly $a_z s_{x,z}$. Do likewise for $b_w t_{x,w}$. Equate the two sums over the respective fixed names. This gives the assertion. In particular we never need to infer that a given pointed match is the one used by $f$. $\square$

The same construction reads a source value at $x$ or target value at $fx$ as a shift in any fixed cyclic group. Use the corresponding shifts equal to zero or one, with the source pin negated to obtain a positive source indicator. Multiply by the fixed residue corresponding to each enabled value and add. Addition interweaves these shifts with fixed-name shifts pulled back over the records.

**Arithmetic convention.** Polynomial-size arithmetic branching programs over fixed finite fields on inputs with value tests again supply value tests, for any bounded number of successive program stages. Additive path sums use shifts in the additive group. For a transition multiplying $s$ by an input $v$, split $s=\sum_i s_i$ with $s_i$ enabled only if $v=i$, and send $\sum_i i s_i$ to the next vertex. A specified sink value tests the result. Fixed group operations use their graphs, with constants imposed by changing designated positions at the endpoints. Polynomial disjunctions use binary shifts of sum one enabled separately by the alternatives. Path length does not increase the nesting of independent copies.

We use the rank, ordered column basis and linear solve constructions of [Variable targets, §1](../ClassicalTensorDeterminants/VariableQuiver.md). For example, basis membership follows from all prefix ranks. The order of a polynomial list with variable keys and fixed tie breaks can be obtained by counting smaller entries using a layered program tracking an integer between zero and the list size. Each transition uses the corresponding comparison bit or its complement. Thus fixed-length tables, sorted lists, selected columns, frame determinants, and dimensions in polynomial ranges are available from value tests in a bounded number of stages.

## 4. Flags that depend on an anchor

Let $V$ be a role, possibly a transported subquotient with fixed frames, with vectors $v_z$ indexed by moving labels $z$ spanning it at each endpoint. Every comparison carries vectors at their labels. Let $x$ range over an additional polynomial set of moving records called anchors. Assume that at both ends the following tables have value tests in the sense of Section 3.

* A nonempty subset of active anchors, transported under comparisons.
* For each active anchor $x$ a fixed number $s$ of nested subsets $C_j(x)$ of labels, starting with $C_0(x)=\varnothing$, ending in all labels. The subsets are carried to their counterparts at $fx$. They may repeat. Here $s$ can grow polynomially.

Let $V_j(x)$ be the span of the vectors with labels in $C_j(x)$. Assume the tables of vector coordinates are available explicitly or through value tests, and that every dimension increase is at most $B=O(\log N)$.

**Theorem 3.** Ordinary attachments can read the determinant on $V$ as a single named translation exponent on the actual comparison. Every comparison extends. The active anchors and individual flags need not be known.

**Proof.** At each active anchor on each side choose bases and lifts of successive quotients by taking independent columns greedily. This can be done simultaneously for all $j$ by ordering the vectors by first appearance, with fixed tie breaks. Put $a_j(x)=\dim V_j(x)-\dim V_{j-1}(x)$. Denote the concatenation of all lifts by $D(x)$ and its target version by $D'(y)$. For each $j,z$ with $z\in C_j(x)$ read the coordinates of its image in the quotient, with zero padding to $B$. Section 3 supplies value tests for all these data. Set the frame determinant to one and use zero dimensions on inactive anchors.

For each $j$ put an external copy of $K^B$ over each anchor at each end. All its vectors are labels tied to their values by mapping coordinate indicators to the vectors. Impose on records $(x,z,w)$ the following binary relation using Lemma 2. It holds precisely on active anchors when $z\in C_j(x)$ and $w$ is its padded quotient coordinate vector. On both ends also mark each individual standard basis vector of index greater than $a_j(x)$, using a separate relation for each possible index, again by Lemma 2. For $B=0$ omit the external spaces.

Since the specified quotient vectors span the first $a_j(x)$ coordinates, the external map above $x$ must be the actual quotient map with the identity on the padding. Conversely these exact maps transport every required relation. Read their determinant exponents $e_j(x)$ over the anchors by graded exterior multiplication as in Section 1. For clarity, these exterior constructions are performed separately on each fiber by direct sums with the anchor algebra acting by projections. This reads the top-line scalar per fiber without a permutation sign.

In exponents modulo $q-1$, require a single shared shift $t$ to satisfy

$$
 t=\log\det D'(fx)-\log\det D(x)+\sum_j e_j(x)+u(x)
$$

at every anchor. Here logarithms are taken in one fixed generator. The frame terms are supplied by Section 3. Introduce one extra line over each anchor with its nonzero vector labels, forcing the first vector fixed between corresponding lines on the active subset by Lemma 2. Its translation exponent $u(x)$ is thus zero there and arbitrary elsewhere. All active equations now force the actual determinant by block triangularity. They give the same answer for every active anchor, and all other equations can be met by choosing $u(x)$. The group of order one needs no tests. This proves the theorem. $\square$

The argument works simultaneously on polynomially many roles, even with shared moving labels or unrelated sets of anchors. In particular it does not require a bound on the base size of the action on all labels, or that fixing an anchor kill the character.

## 5. One count for all the orbit tables

Start with an ordinary comparison system carrying a polynomial list of finite label sets. Form their disjoint union with all tags preserved. We may use labels and tuples of bounded length, and repeat a set under distinct tags. Write $M$ for the source union size and $o$ for the number of orbits on it under the source automorphism group $G$. The lists include just the records needed. Require an ordinary comparison separately.

**Lemma 4.** Given $o$, all tests of membership in the same source orbit, and all tests of transport from a source record to a target record by *some* comparison, have value tests. Without $o$, it suffices first to take the sum of the answers to $M$ parallel ordinary source self-comparisons.

**Proof.** Order the source. Test whether a given position can move to any earlier position, by pointed comparisons and disjunction. Success means that the point is not its orbit minimum. Thus $M-o$ tests succeed. Given this total $t$, the failure of any one test is equivalent to at least $t$ successes among the others.

Recall the threshold construction of [Affine witnesses, §5](../JointTensorDescent/AffineWitnesses.md). The case $t=0$ is automatic. For $t>0$ take a binary field of size between $M+1$ and $2(M+1)$, with distinct elements $u_i$. Require that the last standard vector of length $t$ be a combination of the columns

$$
                   (1,u_i,\ldots,u_i^{t-1})^{\mathsf T}
$$

corresponding to the other successful tests. Any $t$ suffice and any smaller number have independent projections onto the first $t-1$ coordinates. Use binary additive shifts for the coefficient bits and enable each bit by its own test. The field operations here are addition and multiplication by fixed elements, hence binary linear. An irreducible polynomial of this degree can be found deterministically by trial division in polynomial size. The tensor field stays $K$.

For each source or target record there is exactly one source minimum reaching it, in the target case because all comparisons differ by source automorphisms. Test each candidate by its minimum condition and an ordinary pointed test. Equality or inequality of these unique minima gives positive tests in both directions. $\square$

One may use a larger group given by a subdiagram of the original system, as long as it still acts on the indicated labels and every genuine comparison extends to a comparison of that subdiagram. The tables then describe its orbits. In particular if its source generators on labels and one label transport to the target are available by deterministic polynomial-time preprocessing, these tables are available outright by orbit traversal. This dispenses with the integer. Failure of subdiagram comparison already excludes any genuine comparison.

For a source anchor $a$, the orbits of its stabilizer on vectors are obtained by looking at records $(a,u)$ for vectors $u$. If $x$ is in the orbit of $a$, the images of any such orbit under any transporter taking $a$ to $x$ are independent of the transporter. Indeed two choices differ by an element stabilizing $a$. These images at both endpoints are given by the same tuple tables, now comparing $(a,u)$ with $(x,v)$. All the tables can therefore be used in Theorem 3 with a single aggregate count over all anchor and vector tags.

## 6. Small constituents after individual point restrictions

Use the input flags of Section 1 with the logarithmic width bound, without the requirement on the *refined* widths. They may in particular be the intrinsic flags there. Let $G$ be the source automorphism group. Allow an additional polynomial set of moving labels from the ordinary data and include all vectors of every input layer, with layer tags. Vector labels are forced by the given spaces using the linear map on their coordinate indicators. For any tuple $a$ of at most $b$ labels including the empty tuple, write $G_a$ for its pointwise stabilizer, where $b$ is fixed.

For a group $J$ acting on $U$ write $s_J(U)$ for the largest dimension over $K$ of a simple composition factor. No semisimplicity is required.

**Theorem 5.** Suppose for each nonzero $W_{ij}$ there is some such $a$, depending on $i,j$, with

$$
                    s_{G_a}(E_i)\,s_{G_a}(F_j)\le C\log N .
$$

The simultaneous determinant problem reduces to one ordinary comparison given the single integer $o$ of Lemma 4 for the union of all anchor tuples and all anchor tuples extended by a vector from one layer. Without the integer, a parallel batch of ordinary source self-comparisons followed by one ordinary comparison suffices. The subdiagram alternative of Lemma 4 gives a many-one reduction without the integer when the indicated orbit data can be obtained there and its stabilizers satisfy the bound.

**A cyclic span calculation.** Let $J$ act on a finite-dimensional $K$-space $U$. Order all vectors $v$ by the dimension of

$$
                          U_v=\langle Jv\rangle
$$

in increasing order with ties arbitrary. Take the cumulative sums of the $U_v$. Every nonzero jump is simple. In fact, writing $D$ for the preceding sum, any proper submodule of $U_v$ is contained in $D$ because its vectors have strictly smaller cyclic span. Consequently if $U_v\not\subseteq D$, the quotient $U_v/(U_v\cap D)$ is simple. In particular all increases are at most $s_J(U)$.

**Proof of Theorem 5.** Treat one $W=W_{ij}$ at a time. For each candidate anchor $a$ use the orbit tables on $(a,u)$ to sort the source vectors $u$ in $E_i$ as above for $J=G_a$, using a fixed source order for ties. Do likewise in $F_j$. Each prefix of orbit unions in either list is $G_a$-invariant. Use the lexicographic product of these lists. More precisely at index $(k,l)$ use all vector pairs from the preceding first-layer prefix of length $k-1$ times the entire second layer, together with the prefix of length $k$ times the second-layer prefix of length $l$. Here each prefix includes the full orbits of its listed vectors. The vectors in $W$ are the images under $T_{ij}$ of the corresponding pairs. The span increase on this list is at most the product of the two individual increases, by the tensor product quotient formula. The list spans $W$ in the end.

Test all increases by ranks and choose the first $a$ for which none exceeds $\lceil C\log N\rceil$. The hypothesis and the cyclic span calculation ensure existence. This is selection inside the value tests, by taking all success bits and their ordered prefix products. No oracle decision is needed for the choice. The active source anchors are the whole orbit of this $a$ and the active target anchors all its possible images. Both are determined by Lemma 4. For any active $x$ at either end transport the two prefix lists from $a$ to $x$ by the tuple rule at the end of Section 5. In particular no sorting at $x$ using unrelated tie breaks occurs. These lists are well defined and every comparison carries the lists over $x$ to those over $fx$.

Every required bit uses only orbit tables, fixed finite operations, sorting and ranks on polynomial arrays. Thus the value tests use boundedly many stages as required in Section 3. Applying Theorem 3 to $W$ with vector labels given by all pairs and with the transported lists gives its determinant on the actual comparison. Now apply Section 1 on the input layers and assemble the output determinant with the frame correction. All bounds are polynomial, since the vector sets and the sets of pairs of vectors are polynomially bounded. No enumeration of the whole vector space $W$ is needed. This proves the theorem. $\square$

The proof also covers a single space $V$ spanned by any polynomial family of vectors at moving labels. For a candidate anchor, order the labels by increasing dimension of the span of their stabilizer orbit of vectors and take the cumulative orbit unions. It suffices that for at least one anchor the resulting span increases are logarithmic. This is a condition on the *listed* vectors. The cyclic span calculation used all vectors and cannot automatically be substituted for this condition on a sparse list.

For example, with the flag hypothesis in Theorem 5, it is enough that the two entire input layer actions at issue become triangular over $K$ after restriction to a common bounded tuple. More generally just one side may have bounded simple dimensions and the other arbitrary logarithmic dimension. The restricted action need not fix the output or have trivial determinant on it. In contrast, if no admissible filtration has been obtained, the count of orbits alone does not provide such a filtration by this proof.

## 7. Local colors in place of orbit tests

There is also a sufficient condition using no orbit data and no integer. For each candidate anchor, color the two layer vector sets by any deterministic polynomial-time rule equivariant under comparisons taking that anchor to another. Color names must be comparable across the endpoints. For example start with the layer names, zero, the individual anchor positions in the vector sets, and the ranks in Section 1. On the vector sets use the tables of addition and scalar multiplication and the relation $T_{ij}(u,v)=0$. Update the color of each element by its old color and the counts of records of each color pattern in which it occurs, distinguishing record types and positions. Assign common numbers to equal lists of counts in the two systems over all anchors, retaining previous colors in deciding equality. The updates respect every comparison by induction and terminate after polynomially many proper refinements.

Order the classes at an anchor by the dimension of the span of the class, using the common color names to break ties. Take cumulative unions and their product list as in Section 6. Declare the anchor active precisely when the increases on the resulting output list are at most the specified logarithmic bound. This is a direct rank test at each endpoint. Comparisons preserve the active subsets and the lists there, so all the tables of Theorem 3 are known.

Consequently if each nonzero output layer has at least one such active source anchor, **one ordinary instance suffices without the count**. This criterion uses the actual dimension increases, without asserting that color classes equal orbits. For a sufficient case linking the two results, suppose at a suitable anchor of Theorem 5 the classes coincide with the point-stabilizer orbits on the two vector sets. Then the cyclic span calculation proves the required increase bound for that anchor. Neither the success of such refinement nor the logarithmic size of the input layers follows for arbitrary tensors.
