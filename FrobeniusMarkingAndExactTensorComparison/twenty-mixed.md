# Mixed field and matrix factors with an arbitrary radical

Let $k=\mathbb F_3$. All groups in this note are finite groups of rational points. Consider diagrams of based spaces, pins and linear and bilinear maps. Work inside a reference coset $rR^\times$ as in [the radical theorem](twenty-radical.md). Write $J$ for the radical. Suppose a decomposition is available
$$
R=S\oplus J,\qquad S=\prod_j E_j\times\prod_a M_{d_a}(L_a),
$$
with finite extension fields of $k$ and $d_a\ge2$. Put
$$
m=\max\big(\{1\}\cup\{|\mathrm{GL}_{d_a}(L_a)|:a\}\big).
$$

**Theorem.** There is a deterministic algorithm, polynomial in the explicit input size and $m$, to count all comparisons in $rR^\times$, also with any prescribed list of determinant products. It finds the actual matrices when the specified fiber is a singleton. Fields $E_j$ of arbitrary degrees and the small matrix groups can occur **together in the same tensor entry**. There is no restriction on their number, on the product of the group orders, or on the length or dimensions of the radical filtration. No isomorphism oracle or generators of large field multiplicative groups are needed.

In particular the theorem gives polynomial cost whenever $d_a^2[L_a:k]=O(\log N)$ for every noncommutative factor, in terms of input length $N$. The scalar fields are exempt from this bound. The restriction on the noncommutative factors remains significant for rigid comparison.

## Preparation

Pull back by $r$. Set
$$
P=1+J,\qquad T=\prod_j E_j^\times,\qquad F=\prod_a\mathrm{GL}_{d_a}(L_a),\qquad R^\times=P\rtimes(T\times F).
$$
Store $F$ faithfully by permutations on the disjoint union of the individual groups, acting by left multiplication. Each table is obtainable in cost polynomial in $m$ by matrix enumeration. The action on the entire product need never be listed.

Use the data filtration from the radical theorem, now splitting the steps $S$-linearly. On a matrix block one uses matrix units and chooses bases on the first diagonal corner. The graded data are sums of local tensor products of at most three simple modules or their duals. Each scalar slot acts by a field multiplier or its inverse. Split the tensor product of the scalar fields of each term into field factors. The remaining vector slots extend scalars to each such field. Thus one can process the data one summand $W$ at a time, with the following properties.

* The part of $P$ acting on the new entry with earlier entries fixed acts by translations. In detail, at a fixed earlier prefix the new entry changes by a vector depending only on the prefix and the element of $P$. The strict raising rule proves this even when summands at equal level are taken in sequence.
* $W$ is a vector space over a local field $E$, meaning here a finite extension of $k$ obtained from the indicated scalar slots, or $k$ itself. The diagonal action on it is $\lambda(t)\rho(f)$ where $\lambda$ is a product of at most three embedded field characters with signs in the exponents, and $\rho(F)$ is an explicitly enumerable group of $E$-linear maps of size at most $m^3$.

To impose sign products append one scalar summand per requirement, with entry one at the source and the corrected target sign at the target. The actions are the corresponding products of norms on $T$ and the given determinant bits on $F$. Here the scalar character may have long support, with values in $k^\times$, and the matrix image has size at most two. The [field equation method](twenty-arithmetic.md) allows these rows, including their use in constant-ratio tests. Indeed in the coprime order decomposition all norm characters are trivial off the block for two. On that block with common order $M$, a variable parametrized as $y_i^{M/m_i}$ contributes $y_i^{M/2}$ to its norm, since the discarded part of the original field order is odd. No embedding of the entire variable field into the norm output field is needed. The group $P$ acts trivially on them.

We will use the following version of the radical theorem on prefixes. For a **specified** $f\in F$, solve the prefix comparison with projection $f$. Apply $f$ first, then use the $PT$ algorithm. Equivalently the solution, if present, has representatives
$$
u_y^{-1}t f u_x,\qquad t\in C_f ,
$$
with known $u_x,u_y\in P$ and a nonempty torus coset $C_f$ given by field equations. Conjugate the source normalization by $f$ to put it on the right as displayed. The remaining ambiguity at a fixed $t$ is left multiplication by the pure $P$-stabilizer of the target prefix. The algorithm only needs the processed summands, because the data action on any prefix is well defined. All normalization and field calculations apply unchanged to this representation of $PT$.

On the new summand these representatives have affine formula
$$
w\longmapsto c_y+\lambda(t)\rho(f)(w+c_x). \tag{1}
$$
Here $c_x$ is the translation caused by $u_x$ at the source prefix, and $c_y$ that of $u_y^{-1}$ at the normalized target prefix. Both are known, since just before applying $u_y^{-1}$ the earlier entries already equal the normalized target. The unspecified remaining ambiguity adds any vector from $D_y$, the translation space induced by the pure $P$-stabilizer there in the original target coordinates. We write $D_x$ for the analogous space at the source. These are $k$-subspaces, computed by the ordered lists in the radical theorem. Every linear part in (1) sends $D_x$ onto $D_y$ by conjugation.

## Induction and the scalar homomorphism

Maintain generators of the projection $B\le F$ of the source prefix stabilizer $H$, and one feasible cross-projection $f_0$. All cross-projections are $f_0 B$. Initially $B=F$ and $f_0=1$. At a step put
$$
B_0=B\cap\ker\rho,\qquad H_0=\{h\in H: \operatorname{pr}_F h\in B_0\}.
$$
List the at most $\max(2,m^3)$ cosets of $B_0$ in $B$. We will solve the new comparison separately over each coset $fB_0$ in the cross-projection, and do the same for self-comparison. This requires no branching through future steps.

Set $Z=W/D_x$. The group $H_0$ acts on it by affine maps with scalar linear parts in $E^\times$ preserving $D_x$. Let
$$
A=\lambda(C_1^{\rm self})\subseteq E^\times
$$
be the scalar image for source prefix automorphisms whose $F$ coordinate is identity. We know $A$ by field equations and can test whether it is trivial by constant-value extraction. The map
$$
\theta:B_0\longrightarrow E^\times/A,\qquad h\longmapsto\lambda(C_h^{\rm self})
$$
is a homomorphism, writing a scalar coset as an element of the quotient. Indeed all lifts of the same projection differ by an automorphism above identity. When $A=1$ we can read the actual scalar of any such element by the constant-value procedure. Put $N_0=\ker\theta$.

Here are details of the group calculations with implicit scalars. One can test whether the $j$th power of the ratio of two specified scalar cosets is identity by solving the simultaneous field equations for the two cosets and requiring the $j$th power of the ratio of their values to equal a value in $A$. A coset can also be multiplied by a known constant, or inverted. This is an ordinary multiplicative system involving a constant number of copies of prefix data. In particular tests do not depend on choices of representatives.

Use $L=|F|$ as a factored multiple of the order of $\theta(B_0)$, by factoring the individual polynomial-size group orders by trial division. For a target coset $q$ first require $q^L=1$. Starting with exponent $L$, divide by one prime $p$ at a time until exponent one. The subgroups
$$
\{h\in B_0:\theta(h)^j=1\}
$$
form a descending chain with index at most $p$ at each division, since the target group is cyclic. Test membership by the preceding power tests. Coset traversal and Schreier generators therefore compute $N_0$. To solve $\theta(h)=q$, carry a representative satisfying the equation at each current power and try the at most $p$ refinements at the next power. If no refinement works there is no solution. This computes the full preimage as empty or one coset of $N_0$.

## Nontrivial scalar ambiguity

Suppose $A\ne1$. Apply normalization on the source prefix against itself with $f=1$, using the same choices on both sides. In normalized coordinates the lifts in $PT$ act on the new quotient by pure scalars $A$ because the remaining pure translations disappear modulo $D_x$. Thus this subgroup has a unique fixed point $o$ on $Z$. Indeed any nonidentity $\alpha\in A$ has $\alpha-1$ invertible on the quotient, since it preserves $D_x$ and is invertible on $W$. In original coordinates the fixed point is represented by the negative of the normalizing translation. Every member of $H_0$ preserves $o$ by normality of the subgroup with identity projection.

For a chosen cross-representative $f$ use (1). The source normalization in that formula also gives $o=-c_x\bmod D_x$. To see this, conjugate the source $PT$ prefix stabilizer by $u_x$. Every diagonal projection in that stabilizer acts purely on the normalized prefix by the normalization invariant, applied on the source side alone. Equivalently, the representatives in (1) for two choices of $t$ give a source automorphism $u_x^{-1}t_1^{-1}t_2u_x$, and the ratios of their scalar values exhaust $A$. The unique fixed point is therefore as stated.

Let $w_x,w_y$ be the two actual next entries. For an element $fh$ with $h\in B_0$, extension to this entry is equivalent to the existence of a scalar $\gamma$ in the coset
$$
\lambda(C_f)\theta(h)
$$
such that
$$
\gamma\rho(f)D_x\subseteq D_y,\qquad
\gamma\rho(f)(w_x+c_x)=w_y-c_y\pmod {D_y}. \tag{2}
$$
In fact the source lift acts by a scalar about $o$, so composing it first in (1) gives exactly these equations on the quotient. Every scalar in the coset occurs by products of lifts and all required adjustments within $D_y$ are available. The first condition is automatic for such a scalar but useful for solving the equations.

If $w_x+c_x$ is in $D_x$, all of $fB_0$ works or none does, by the target membership test. Otherwise (2), viewed as a $k$-linear system on the scalar $\gamma\in E$, has at most one solution. Any nonzero difference of solutions maps $\rho(f)D_x$ onto $D_y$ by equal dimensions and invertibility, so cannot send the indicated vector outside $\rho(f)D_x$ into $D_y$ as well. Reject if there is no nonzero solution. For the unique candidate solve $\theta(h)=\gamma/\lambda(C_f)$ as above. This gives the permitted part of $fB_0$ as a coset with generators or the empty set.

## Trivial scalar ambiguity

Suppose $A=1$. Now (1) is an explicitly computable affine map on quotients for each prefix projection. The map depends only on that projection, since lifts above identity on the source give the identity on $Z$ by simultaneous normalization. In particular $B_0$ acts on $Z$ by known affine maps with scalar parts $\theta$. Its subgroup $N_0$ acts by translations. Extract their image $D\subseteq Z$ by taking the linear span of the translations of generators. The map $\tau:N_0\to D$ is additive. Obtain generators of its kernel by successively imposing each ternary coordinate, using at most three cosets at a step. A desired translation has a preimage by taking a product of generators to the powers supplied by linear algebra.

The ternary subspace $D$ is invariant under the scalar image by conjugation. We do not assume it is an $E$-subspace. On $\bar Z=Z/D$ the action factors through the cyclic group $\theta(B_0)$. If this group is trivial the action is identity and set $o=0$. Otherwise take a generator-list element with nonidentity scalar. Its affine action has a unique fixed point $o$ found by linear equations, since subtraction of identity from that scalar is invertible also on $\bar Z$. The entire cyclic image fixes $o$ by commutativity.

For the cross-representative $f$, pull the target entry modulo $D_y$ back to $Z$ using the explicit inverse of (1). Call the result $z'$ and put $z=w_x\bmod D_x$. Write bars for passage to $\bar Z$. We need
$$
\theta(h)(\bar z-o)=\bar z'-o .
$$
If $\bar z=o$, require $\bar z'=o$. Otherwise solve for the unique possible scalar by linear equations as in (2), requiring it to preserve the full preimage of $D$ in $W$, and test its preimage under $\theta$. A zero or missing scalar fails. Any success on $\bar Z$ gives a solution on $Z$ by left multiplying the chosen $h$ by an element of $N_0$ giving the required translation.

For clarity the stabilizer of $z$ in $B_0$ is also available. When $\bar z\ne o$ it is exactly $\ker\tau$, since every nonidentity scalar moves the nonzero difference on $\bar Z$. When $\bar z=o$, correct each generator of $B_0$ by a translation in $N_0$ to fix $z$. Those corrected elements together with $\ker\tau$ generate the stabilizer, since their images generate $B_0/N_0$. Thus in either case the solutions again give a coset with generators or the empty set.

## Finishing the induction

Use the self-comparison results to generate the new projected stabilizer. Take its intersection with $B_0$ and one successful representative for each feasible coset, which suffice by cancellation. For the cross-comparison retain one success only. All solutions there are its right translate by the new projected source group. If there is no success the original comparison fails. At no point is it necessary to choose large-field multipliers as witnesses for the retained permutations.

All the permutation-list operations used here have polynomial cost. To generate a subgroup of known polynomial index with a membership test, traverse the cosets from identity under generators of the parent, testing equality by membership of a quotient. The differences given by edges and chosen representatives generate the subgroup by telescoping a word. To prevent successive generator lists from growing, use ordinary permutation group stabilizer chains on the polynomial-size faithful domain. We give details for this last step.

Keep a table for successive fixed points, with one permutation fixing the preceding points for each attained image of the next point, including the identity for the unchanged image. Sift a permutation by canceling its successive images with table entries, inserting the uncanceled remainder at the first missing image. Do this for all generators. Repeatedly close the tables by sifting the products of each representative on a level by each generator from the same or a deeper level, including inverses and acting on the left. When the image is known this sifts exactly the Schreier difference at the next level. Restart on any insertion. There are at most the square of the domain size many insertions and every inserted element belongs to the original group. At stability the images are complete for the group generated from each level down, and the Schreier differences belong to the group generated at the next level. Therefore the tables give both polynomially many generators and the order by the product of orbit sizes.

At the final step count the projected solutions by this order calculation. For one successful projection use the $PT$ method to count its lifts. Every projection has the same number by the group law, so multiply the counts. If the answer is one, use the unique solution procedure for $PT$ on that projection. This proves the theorem.

## Obtaining the decomposition

The abstract splitting need not be supplied when the matrix algebra is available. One can use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495) for Las Vegas preprocessing. Here are deterministic details in the stated size bound.

Compute the radical by the successive characteristic-coefficient calculation in *Finding split torus weights in the presence of a unipotent radical*. Briefly, over the closure let the multiplicities on a composition series of the faithful module be $m_j$ for the simple matrix factors. All occur since the kernel on all layers acts nilpotently as an ideal. At stage $a$ assume $x$ vanishes on factors with $3^a\nmid m_j$. On this space require the coefficient of $z^{3^a}$ in $\det(1+zxy)$ to vanish for all basis elements $y$ of the algebra. This coefficient is
$$
\left(\sum_{3^a\mid m_j}(m_j/3^a)\operatorname{tr}(x_j y_j)\right)^{3^a}
$$
by the composition series. It is ternary linear in $x$ there and linear in $y$. The nondegenerate matrix trace pairings give exactly the next space. After the power exceeds the module dimension the result is the radical. This argument commutes with extension from the perfect field.

Split the center of the quotient by the fixed space of cubing. Each simple algebra over its finite center is a full matrix algebra by the finite division ring theorem. In a noncommutative factor the whole algebra has size at most twice its unit group size by the product formula for the latter and $\prod_{j=1}^d(1-q^{-j})\ge1-\sum_{j=1}^d q^{-j}\ge1/2$ for $q\ge3$. Enumerate its elements and take a nonzero principal left ideal of minimum dimension. Left action there in a basis over the center supplies matrix coordinates. Field factors only need linear algebra.

Lift all diagonal matrix units as orthogonal idempotents by the corner method of the radical theorem. Within each block, writing $e_i$ for these lifts, lift the $(i,1)$ and $(1,i)$ units to $a_i\in e_i R e_1$, $b_i\in e_1 R e_i$. For index one take both equal to $e_1$. Since $b_i a_i$ is a unit in the first corner, correct $b_i$ on the left by its inverse to make $b_i a_i=e_1$. The complementary idempotent $e_i-a_i b_i$ is radical and hence zero. Lift the field in the first corner as in the radical theorem. The elements $a_i c b_j$ for $c$ in this field give the required matrix block. Different blocks have zero cross-products and their units sum to one. This supplies the splitting with the asserted costs.

The nonlinear outer category application of the radical theorem extends as well. If the forward cross-space is $gR$ for any true comparison $g$, seek a cross-map invertible on the associated graded of the radical filtration. A genuine comparison identifies the two filtrations and acts invertibly on their graded spaces. For each simple factor use its identity idempotent in the lifted complement and restrict the graded cross-space to the image of that idempotent on the graded source. For a field factor any nonzero restriction is injective in the positive case. For a matrix factor enumerate this **linear restriction space** and choose an injective member. Its cardinality in a positive case is at most the factor algebra size since the radical acts trivially there. Check this bound before enumeration. If a required condition fails the original comparison is empty. Combining the chosen cross-maps on the right with their respective idempotents gives a reference invertible in a positive case, since its ratio to $g$ is a unit modulo the radical. Test invertibility and retain all original equations throughout.

Consequently a fixed moment degree with the indicated small noncommutative factors suffices for deterministic exact counting, decision and rigid search. This condition can be tested independently of the size of the true stabilizer. It need not follow merely from the fact that the true transporter set has size one.
