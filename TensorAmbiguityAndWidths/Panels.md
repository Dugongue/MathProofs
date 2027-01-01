# Choosing one pair of flags without enumerating Sylow subgroups

Let $k=\mathbb F_q$ have characteristic $p$. Use dense tensors $X\in A\otimes B\otimes C$ on three named finite-dimensional spaces over an explicitly presented common field. Use the ordinary stabilizer $H_X$, and denote its first two projections by $G_1,G_2$. Assume conciseness in the third slot, i.e. the induced map $C^*\to A\otimes B$ is injective.

**Theorem 1.** Assume that **each** of $G_1,G_2$ contains a Sylow $p$-subgroup of the corresponding full linear group. No subgroup, flag or order is supplied. Neither a direct product assumption on their joint image nor a complete reducibility assumption is made.

* The class of such tensors has a UP recognition test.
* On a pair in this class, the exact number of isomorphisms, either ordinary or with all three determinants prescribed, is computable with one successful polynomial-time transcript. This includes zero. In particular both GL and SL comparison belong to promise UP intersect coUP in this class.
* Requiring both inputs to lie in the class and then testing either polarity gives two total languages in UP. For the positive comparison verifier alone it suffices that the source lie in the class.

There are no field-size or dimension bounds. Any specified pair of modes can play the first two roles. The proof uses the unique arithmetic transcripts for triangular sections described below. For polynomial-size fields only deterministic computations on prescribed flags are necessary.

The issue is that a single Sylow subgroup can be specified by flags but there may be very many correct flags. We prove that it suffices to change one subspace in each flag at a time, even when the two projections are coupled. The procedure locates one particular pair of flags independently on each side.

## 1. Two prescribed flags

A complete flag $F$ on a space of dimension $d$ has subspaces $F_i$ of dimension $i$, from zero to the whole space. Write $U_F$ for the upper unitriangular group in an adapted basis, equivalently the elements preserving $F$ and acting trivially on its one-dimensional grades. Its order $q^{d(d-1)/2}$ is the full $p$-part of the general linear order. Its unique invariant complete flag is $F$, by taking fixed vectors and iterating on the quotient. Thus its normalizer is the upper triangular group.

For two flags $F,G$ on $A,B$, use the lexicographically ordered pairs of their basis vectors to filter $A\otimes B$ by initial segments of the product basis. These subspaces are independent of the choices of adapted bases, since upper triangular changes preserve them. Intersect with the image of $C^*$ and delete repetitions. This induces a complete flag on $C^*$, dualized in reverse order on $C$. Every comparison carrying one prescribed pair to another must carry the induced flags as well, by equivariance of contraction. Its third matrix is determined by the first two.

We use the following operations.

* Count comparisons carrying one prescribed pair to another, with any required determinants.
* In the stabilizer of a pair count those elements also fixing one chosen alternate subspace at a specified cut of each of any subset of the two flags. At cut $i$ an alternate replaces $F_i/F_{i-1}$ by another line in $F_{i+1}/F_{i-1}$.
* Compute generators of the strict kernel, the stabilizer acting trivially on all grades. It is enough to impose triviality in the first two spaces since it then follows on the third.

For a proof within this collection use [Dimension, Sections 3 and 5](Dimension.md) with one-dimensional grades and one independent ground-field variable per grade. Every successive tensor coordinate then transforms by a single monomial modulo earlier coordinates in the triangular order. Diagonal membership equations, including the determinants, are precisely the monomial equations treated there. The strict calculation also gives the generators for the third operation by taking the final ordered generating list. Alternatively, for the first operation use [arithmetic and graded sections, Sections 1–3](../FiniteFieldTensorEPAudit/circuits.md) on the three flags with the product of independent ground-field scalars on the grades. We use its count including both the liftable scalar choices and the number of strict lifts. For a comparison across adapted bases retain the corresponding determinant corrections.

For the second operation take an adapted basis with vector $i+1$ projecting to the specified alternate. Its stabilization is the single zero at entry $(i,i+1)$. The strictly triangular matrices with these zeros are an algebra, normalized by all diagonals. The section argument applies unchanged. In detail, start the strict calculation with elementary additions at the allowed positions, which generate by superdiagonal elimination. All displacements still strictly raise levels, the successive images are additive and the scalar group normalizes the restricted ambient strict group. These are the properties used in computing the displacement spaces and the scalar fiber equations. Equivalently, in that calculation all strict lifts and their kernels are taken in this smaller group from the outset.

The strict kernel uses just the triangular displacement calculation, with polynomial-time generator reduction over the prime field as in the same reference. To compute the order of a projection, stay in the original strict kernel and impose zero on the projected upper entries, one prime-field digit at a time in increasing superdiagonal order. Each digit is additive after the earlier ones vanish. The ordered-list kernel update in [Dimension, Section 3](Dimension.md) gives the resulting kernel order. Divide the original order by this order. Projecting the original generators supplies generators of the image. For polynomial-size $q$ all three operations can instead be carried out deterministically by the [flag algorithm](Widths.md), with width one. The extra zeros are imposed in the initial generators.

## 2. The orbit of a full unitriangular subgroup

Let $L\le\mathrm{GL}_d(k)$ contain $U_F$, and put $B_L=\operatorname{Stab}_L(F)$. At cut $i$ the $q+1$ flags obtained by varying just $F_i$ form a panel. Call a cut mobile if its whole panel occurs in the orbit. We need three facts.

1. The orbit consists of **all** complete refinements of one partial flag obtained by deleting the mobile cuts.
2. For a mobile cut $i$, $L$ contains $\mathrm{SL}_2(k)$ on the adjacent adapted coordinates $i,i+1$.
3. The subgroup interval $[B_L,L]$ is Boolean on the mobile cuts. Its atoms are the subgroups stabilizing every cut except one mobile cut.

Here and below the orbit can be identified with the Sylow subgroups of $L$ by conjugation.

**Proof.** Use upper unitriangular row and column operations to reduce any element of $L$ to a monomial matrix in $L$. Pivot on the bottom nonzero entry of the first column, clear above it and to its right, and continue with the remaining rows and columns. If the permutation of this matrix crosses a cut, some inversion has output values $b>a$ with $a\le i<b$. Conjugating upper root groups gives the full lower root group at $(b,a)$. Commuting with upper elementary matrices gives every adjacent lower root group from $a$ through $b-1$. Indeed one can first shorten the row index using $(j,b)$ and then increase the column index using $(a,k)$, keeping row greater than column. Together with the upper roots these give the indicated special linear groups.

Thus at every cut moved by any element, the whole panel is available. The adjacent groups generate special linear groups on the successive intervals between fixed cuts by elementary operations. They realize all refinements there, since an adapted basis can have its determinant corrected by rescaling a column. This proves the first two facts. Apply the same argument to every intermediate subgroup. Its orbit is determined by its mobile subset, and it consists precisely of those elements of $L$ sending $F$ into that orbit since it contains $B_L$. Every subset is attained by stabilizing the complementary cuts. This proves the third fact. $\square$

The following deterministic convention selects one flag within the orbit. Fix the ambient reference flag $E$ of initial coordinate spaces. On any subquotient $D/C$ use the induced flag
$$
                    ((E_j\cap D)+C)/C
$$
with repetitions removed. At a mobile cut require the present line in the two-dimensional quotient to equal its first induced line. There is exactly one refinement satisfying all these requirements.

To see this, inside an interval between fixed cuts, label each step by the index in the induced reference flag at which the new line first appears modulo the preceding steps. The labels are a permutation. Indeed the dimension jumps in the intersections of a given flag space with the reference flag occur at a subset of indices, nested as the given flag space increases. At a two-step interval the induced line test says exactly that the two new labels appear in increasing order. Thus all labels on this interval are sorted, forcing the reference refinement. The induced filtration on a subinterval agrees with the one obtained directly from $E$, by intersection and quotient. This also proves existence.

## 3. Why changing two cuts is enough

Identify $H_X$ with its image $H$ in $G_1\times G_2$ by third-slot conciseness. Let $P$ be Sylow in $H$, with projections $U_F,U_G$ in the two factors. These are full unitriangular groups by the hypothesis and the fact that surjections send Sylow subgroups onto Sylow subgroups. We have
$$
                P=H\cap(U_F\times U_G).
$$
The stabilizer $B_*$ of the pair in $H$ is $N_H(P)$. It projects onto the two full individual flag stabilizers. In general for a surjection $\pi:L\to J$ the normalizer of a Sylow subgroup $S$ maps onto $N_J(\pi S)$. Lift a normalizing element and conjugate its image of $S$ back to $S$ inside $\pi^{-1}(\pi S)$ by Sylow conjugacy. This conjugator can be taken in $\ker\pi$, since the preimage is $(\ker\pi)S$ and the $S$ factor can be placed on the outside.

Write $H$ as a fiber product over $J$ via maps $\pi_i:G_i\to J$. Indeed divide each factor by the subgroup occurring with identity on the other side. The image of $H$ in the two quotients is the graph of an isomorphism. A pair of flags from the two individual orbits belongs to the joint orbit precisely when the images of its two Sylow groups in $J$ coincide. Necessity follows from the projection of a Sylow subgroup of $H$. Conversely the fiber product of such Sylow groups has order $|U_F||U_G|/|J|_p$, the full $p$-part of $|H|$. It realizes the given pair.

Put $S=\pi_1(U_F)=\pi_2(U_G)$ and $B_0=N_J(S)$. Consider a mobile cut of $F$ with panel stabilizer $L_1$ in $G_1$ fixing all other cuts. Let $B_i$ be the individual flag stabilizers. Then $\pi_i(B_i)=B_0$ by the normalizer observation.

* If $\pi_1(L_1)=B_0$, any alternate at the first cut is attainable with $G$ unchanged.
* Otherwise $\pi_1(L_1)$ is an atom of the interval $[B_0,J]$. Indeed the preimage of this interval is the upper interval above $\pi_1^{-1}(B_0)$ in $[B_1,G_1]$. Joining an atom to a member of a Boolean lattice leaves that member unchanged or covers it. The join in question is $\pi_1^{-1}(\pi_1(L_1))$. In the second factor the same upper-interval description supplies an atom $L_2$ of $[B_2,G_2]$ with the same image. Thus $L_2$ is a single panel stabilizer.

In the second case each panel maps bijectively onto the orbit of $S$ under the common image. Indeed its stabilizer of the projected point is $L_i\cap\pi_i^{-1}(B_0)=B_i$ by the atom property. Hence there is a unique paired alternate in this second panel for every first alternate. The pairing is equivariant under $B_*$ since the two quotient actions agree there.

## 4. Finding a paired alternate over large fields

To test mobility of a first cut, choose any one alternate $L$ by a fixed rule. First test its attainment alone, by comparing the tensor to itself with the indicated flags. Then try each second cut. For $q\le3$ test every second alternate. For larger $q$ proceed as follows.

Let $B'$ be the subgroup of $B_*$ also fixing $L$. Its action on the second panel fixes the original line and hence acts by affine transformations of the remaining $q$ points. If this is the paired panel of Section 3, the action fixes the paired alternate and is nontrivial. Indeed, $B_*$ projects onto $B_1$, which on the first panel contains the upper triangular part of the adjacent special linear group. In coordinates where the two fixed lines are the coordinate axes, a diagonal element with entries $t,t^{-1}$ and $t^2\ne1$ acts nontrivially. Lifting to $B_*$ and using the equivariant pairing proves the assertion about $B'$.

The following tests leave exactly one candidate when the action is nontrivial with a fixed affine point.

1. Compute $|B'|$ and the orders fixing respectively two distinct explicit affine points of the second panel, using Section 1. If both equal $|B'|$, the action is trivial. Skip this cut.
2. If the index of the first point stabilizer is divisible by $p$, skip this cut. In fact an affine group with a nontrivial translation subgroup has all orbit lengths divisible by $p$, and one without translations embeds in $k^\times$.

3. In the remaining case the nontrivial image has order prime to $p$. Averaging any orbit gives a fixed affine point, unique because a nonidentity affine map cannot fix two points. Guess this one point in unique coordinates, and verify that its stabilizer has order $|B'|$. Test whether the desired simultaneous move to $L$ and this alternate is realized.

Accept mobility if any comparison test succeeds. Execute the whole list in order, with no guess about which comparison works. The argument of Section 3 proves completeness for a mobile cut. All successful comparisons certify actual mobility. The arithmetic and point selections give one transcript for either answer.

After the first flag has been fixed, the possible second flags are the orbit under the projection of the subgroup fixing the first flag. This projection still contains $U_G$ since $P$ preserves the first flag. Thus the second mobility tests now require just a move at a single second cut with the first flag fixed. The reference convention of Section 2 applies to this orbit too.

## 5. Verification and counts

Guess the two flags on one tensor in unique echelon encodings. Compute the strict kernel and require its projections to have the full unitriangular orders. This test forces the input into the required class. Moreover this kernel must be Sylow in $H$, since any larger containing $p$-group would still project into the same two full unitriangular groups. Conversely any actual Sylow on a qualifying input supplies a pair that passes. Thus the pairs passing this first step form exactly one orbit.

Use Sections 2–4 to require the unique reference refinement for the first orbit and then the unique reference refinement within the second fiber. There is exactly one surviving pair. The number $m_X$ of all pairs before the two selections is also known. For each interval of dimension $b$ between fixed cuts multiply by
$$
                      \prod_{i=1}^b\frac{q^i-1}{q-1}
$$
in both selections. This is the number of complete flags there by choosing the first line and proceeding on the quotient. Every fiber over the first orbit has the same size.

Run this procedure on each side. The number of requested comparisons is $m_Y$ times the number carrying the selected source pair to the selected target pair, available by Section 1. Indeed any comparison carries a valid pair to a valid pair. The homogeneous determinant kernel is normal of index prime to $p$, hence contains every Sylow $p$-subgroup and is transitive on them by its own Sylow conjugacy theorem. Consequently the fibers over all target pairs have equal size even with prescribed determinants. If there is no comparison, every fiber is empty. This proves Theorem 1.

## Examples

The tensor of the inclusion of the space of upper triangular matrices into $k^d\otimes(k^d)^*$ has the required property, since upper triangular changes on the left and inverse upper triangular changes on the right preserve that space. Its two projected groups preserve proper subspaces when $d\ge2$. Indeed the rank-one matrices supported on column $j$ permit images in the first $j$ coordinates, and for a fixed nonzero column factor with first nonzero coordinate $j$ this is precisely the space of possible left factors. The nested dimensions recover the two flags. Thus these representations need not be completely reducible.

For a coupled example use the tensor of the perfect pairing $k^d\times k^d\to k$. The first two ordinary projections are full, but the second comparison is determined by the first up to a scalar and inverse transpose. The flags are paired by annihilators. Already over $k=\mathbb F_2$ there are at least $2^{d(d-1)/2}$ choices of a first flag. Both examples have arbitrarily large dimensions in the first two slots and require no identified adapted bases as input.
