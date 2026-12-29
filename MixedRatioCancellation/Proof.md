# Mixed ratios and cancellation of duplicated arrays

For $d\ge3$ let $A$ be an array on nonempty finite alphabets $X_1,\ldots,X_d$ with all entries in $K^\times$, for a field $K$. Keep the modes labelled. Write $A\sim B$ for equivalence by independent relabellings and multiplication by a product of nonzero one-variable functions. In $A\boxtimes B$ pair corresponding alphabets and multiply values.

For two distinct letters at one mode, divide their slices entrywise. Say that **mixed ratios separate the letters** if, for every such pair in every mode, the resulting function of the remaining letters has a two-coordinate rectangle on which the products across the two diagonals differ. The two varying coordinates may depend on the pair. For three modes this asks that no quotient of distinct slices have rank one. For signs, a rectangle with an odd number of minus signs suffices.

Duplicate every mode by forming
$$
 \Delta A=\sum_{x} A(x)
 \bigotimes_{i=1}^d(e_{x_i}\otimes e_{x_i}).
$$
For ordinary tensors $\simeq$ allows separate invertible maps on the $2d$ labelled legs, with products again grouped leg by leg.

**Theorem.** Let mixed ratios separate the letters of $A$ and $B$. For every positive integer $m$ and every nonzero finite-dimensional tensor $C$ of order $2d$ over $K$,
$$
 (\Delta A)^{\boxtimes m}\boxtimes C
 \simeq
 (\Delta B)^{\boxtimes m}\boxtimes C
 \quad\Longleftrightarrow\quad A\sim B .
$$
Over the complexes and for equal corresponding alphabet sizes, the result still holds if one product belongs to the Zariski closure of the other's orbit.

**Box cancellation theorem.** Let $K=\mathbb C$. Assume again that all entries of $A,B$ are nonzero and mixed ratios separate the letters of both. For the unduplicated tables, the following are equivalent.

1. For some $m\ge1$ and some nonzero complex table $E$, the tables $A^{\boxtimes m}\boxtimes E$ and $B^{\boxtimes m}\boxtimes E$ simulate each other in box experiments.
2. After relabelling, $B$ is obtained from $A$ by multiplication by a product of one-variable functions with values in the roots of unity.
3. For every $m\ge1$ one can choose a nonzero complex table $E$ so that the two products are identical after relabelling.

In particular this classifies catalytic box equivalence for separated sign tables by ordinary sign switches and permutations. The sign assertion follows by comparing each tuple to a base tuple one coordinate at a time.

For example $A(x,y,z)=(-1)^{xyz}$ on three binary alphabets satisfies separation. The proof retains the torsion of $K^\times$, including when working in positive characteristic.

## 1. Three-variable differences

Write $L_i=\mathbb Z[X_i]_0$ for the free integral combinations of letters of total coefficient zero. At distinct modes $i,j,k$ and every setting $a$ of the other letters form
$$
 t_{ijk,a}(u,v,w)
 =\prod_{x,y,z} A(x,y,z,a)^{u_x v_y w_z}.
$$
Here $x,y,z$ occupy the indicated positions. These maps are triadditive into the multiplicatively written abelian group $K^\times$. They are unchanged by one-variable factors. Divide each $L_i$ by the common kernel in its slot of all maps involving it, obtaining $V_i$. The induced family has zero common kernel in each slot.

Choose a base letter $b_i$ and map $x$ to the image of $[x]-[b_i]$ in $V_i$. Its image is a finite subset $P_i$ containing zero and generating $V_i$. Changing the base letter just translates it. We call an array separated when mixed ratios separate its letters, and full when all its entries are nonzero. The separated condition means precisely that each of these maps is injective, since pair differences generate the other two augmentation groups.

For **any** two full arrays $A,D$, separated or otherwise, the groups for the product are
$$
 V_i(A\boxtimes D)=V_i(A)\oplus V_i(D),
 \qquad P_i(A\boxtimes D)=P_i(A)\times P_i(D)
$$
using paired base letters. The two marginal maps of the augmentation group are jointly onto the direct sum, by varying one letter at a time. Each three-variable test is the product of the factor tests applied to those marginals, by distributing the exponents. Setting the other two arguments inside one summand detects its entire quotient. This proves the formulas and shows that separation passes to products and to their factors.

## 2. Intrinsic coordinates

Consider all tuples $p=(p_i)$ of group endomorphisms of the $V_i$ such that in every test moving $p$ from any one slot to any other preserves the result. They form a commutative ring, the simultaneous centroid. Indeed for $p,q$ in this set one can pass $pq$ from the first slot to the second either directly, obtaining $qp$, or with the first move via the third, obtaining $pq$. Explicitly,
$$
 t(pq u,v,w)=t(q u,pv,w)=t(u,qpv,w),
$$
$$
 t(pq u,v,w)=t(q u,v,pw)=t(u,qv,pw)=t(u,pqv,w),
$$
where the mode indices are implicit. The zero common kernels give commutation in every slot, and moving the product now proves closure. Addition and negatives follow from triadditivity.

Split the identity of this ring into orthogonal primitive idempotents. Such a splitting is finite since the sum of the groups $V_i$ is finitely generated abelian. An indefinitely increasing chain of partial direct sums of nonzero summands is impossible. More explicitly the number of summands is bounded by the free rank plus the number of prime factors with multiplicity of the order of the torsion subgroup. Commutativity gives uniqueness by multiplying two partitions of the identity together. Write $J$ for this intrinsic set of idempotents. It supplies coordinates $V_i=\bigoplus_{j\in J}j V_i$.

Under products $J$ becomes the disjoint union of the two sets. Indeed projections onto the two factors belong to the centroid by the test formula, so every centroid member respects the splitting. The restrictions satisfy all tests on the separate factors, and conversely any two members combine. These facts also cover the zero group, which contributes no coordinates.

## 3. Factoring a separated table

We work simultaneously with two equivalences, taking $L=K^\times$ over any field or $L=\mu_\infty$ (all roots of unity) over the complexes. Write $\sim_L$ for relabelling, a global nonzero scalar, and multiplication by one-variable functions valued in $L$. For $L=K^\times$ this is $\sim$.

For a partition of $J$, call it admissible if the following hold.

* In each mode $P_i$ is the full Cartesian product of its projections to the parts.
* Under this identification of letters, the table is a product of one table on each part, up to multiplication by a global scalar and one-variable factors valued in $L$ on the original modes.

The table belonging to a part can be obtained up to $\sim_L$ by freezing every other part at chosen base letters. Thus its class does not depend on the choices. Each such table is separated, by Section 1. Translations of the $P_i$ preserve admissibility.

Two admissible partitions have admissible common refinement. For the first condition, replacing on one part of a tuple its coordinates by those from a second allowed tuple preserves membership. Composing two such replacements, using the original tuple outside the second set, gives the replacement on the intersection. Repeated replacements give full Cartesian independence on the refinement.

For the second condition take the individual variables to be the projected letter of a single mode at a single refinement part. Fix their base values. Every nowhere zero function $f$ of these variables has the expansion
$$
 f(x)=\prod_{S} f_S(x_S),\qquad
 f_S(x_S)=\prod_{T\subseteq S} f(x_T,b_{T^c})^{(-1)^{|S|-|T|}} .
$$
This follows by cancelling exponents. For nonempty $S$, a factor missing any variable of $S$ contributes one to $f_S$. Thus a nontrivial $f_S$ involving more than one mode must lie within a single part of each original partition, and hence within a refinement part. When $S$ lies in one mode but crosses refinement parts, it crosses at least one original partition. For that partition only the one-variable scalings can contribute, so $f_S$ takes values in $L$. Such components can be absorbed into the one-variable scalings. Empty components contribute a global scalar. This proves the claim.

Take the finest admissible partition. The multiset of classes of its part tables is intrinsic and determines $A$ up to $\sim_L$ by multiplication. An empty partition corresponds in the separated case to all alphabets singletons, giving the unit class. Under products of separated arrays the multisets add. Indeed the division into the two original coordinate sets is admissible by Section 2. The finest partition refines this division, and its restrictions are admissible on the factors by freezing the other coordinates. Conversely the two finest factor partitions can be used together.

## 4. A full scalar catalyst with hidden letters

We first show
$$
 A^{\boxtimes m}\boxtimes D\sim_L B^{\boxtimes m}\boxtimes D
 \quad\Longrightarrow\quad A\sim_L B
$$
for separated $A,B$ and any full array $D$, with no separation condition on $D$. Reuse the equivalence on one group of $m$ copies after another with the same $D$. Thus the displayed equivalence holds with $m$ replaced by every positive multiple $n$ of $m$.

For each $n$ the relabellings induce a bijection of primitive coordinates. Choose bases on the left and their images on the right, so that the sets of letter images correspond linearly. If $A$ has no coordinates, equality of the total coordinate counts implies the same of $B$, proving the assertion. Otherwise keep every whole $A$ copy none of whose coordinates map into the right catalyst. Write $k$ for the number kept. At most $|J(D)|$ copies are lost. The image $S$ of the kept coordinates is entirely in the $B$ copies and misses only a bounded number of their coordinates, independently of $n$.

On the left restrict every letter image outside the kept coordinates to zero, and on the right do the same outside $S$. These restrictions correspond because the linear maps respect the individual primitive summands. The remaining letter images on the left are precisely the letters of $A^{\boxtimes k}$. On the right they are the letters of a table $W$ given by the product of the $B$ copies with each restricted to the letters having zero image outside the selected coordinates of that copy. At least $n-O(1)$ whole $B$ copies remain. The remaining restrictions have bounded alphabet sizes. Injectivity for the separated factors is what allows us to identify letters with their images here.

On both sides there can also be many catalyst letters above image zero, independent of the displayed letters. Restricting $D$ to these fibres gives full arrays $D_0,D'_0$ on the two sides. The relabellings induce bijections $f_i$ on displayed letters and, for each such letter $x_i$, bijections of the catalyst fibres. Consequently for $F=A^{\boxtimes k}$ the equivalence reads
$$
 \left(\bigotimes_i L_{i,x_i}\right)D_0
 =\frac{W(f_1(x_1),\ldots,f_d(x_d))}{F(x)}D'_0,
$$
where the $L_{i,x_i}$ are invertible monomial maps on the fibre spaces, including all original one-mode scalings. We have put the global scalar into $D'_0$. The ratio is a product of one-variable functions. Indeed changing just $x_i$ acts on the common output line by $L_{i,x'_i}L_{i,x_i}^{-1}$ in that slot. Its eigenvalue on $D'_0$ is independent of all other letters. In the roots-of-unity case this eigenvalue is a root of unity, because each such monomial operator has finite order (take a power eliminating its permutation and then the finite orders of the diagonal entries). Varying the letters successively from a base tuple therefore proves $F\sim_L W$.

Now $W$ and all its factors are separated. The multiset from Section 3 for $F$ is $k$ times that of $A$. For $W$ it is the sum of the multisets of at least $n-O(1)$ whole $B$ copies and a bounded number of additional parts, since only finitely many restrictions of one $B$ are possible. Comparing each multiplicity and dividing by $n$ gives equality of the multisets for $A$ and $B$.

## 5. From arbitrary tensors to full scalar catalysts

First restrict each catalyst leg to its minimal support, the image of contraction on all other legs. This commutes with products since the flattening images tensor. In a chosen pair of legs $H,H'$ let $U\subset H\otimes H'$ be the image of contraction on the other pairs. Associate to this pair the algebra
$$
 \{(P,Q)\in\operatorname{End}(H)\times\operatorname{End}(H')^{\rm op}
 \mid (P\otimes1)u=(1\otimes Q)u\text{ for all }u\in U\}.
$$
Both projections are faithful by minimality. Its primitive central idempotents split both legs into matching blocks. There are no components on unequal blocks by the defining equation. Carry this out separately on each pair. We obtain an array of tensors $C_z$ whose labels in a mode are the paired blocks. All this is intrinsic under local isomorphisms, which conjugate the algebras, permute the blocks and act on them by invertible maps shared at each label.

Let $F$ be separated. Then in $\Delta F\boxtimes C$ the block labels are exactly $(x_i,z_i)$ and the entries are $F(x)C_z$. To see this, the paired image is spanned by the diagonal vectors of the columns of the mode flattening of $F$, tensored with $U$. At two distinct mode letters $r,s$ the matching requirement is
$$
 F(s,y)(P_{rs}\otimes1)u=F(r,y)(1\otimes Q_{sr})u
 \qquad\text{for every }y,u ,
$$
where $y$ ranges over the other modes. The two coefficient lists are linearly independent by separation. Both blocks vanish by minimality. At equal letters one recovers the original algebra separately at each letter. Its direct product over letters gives exactly the asserted central blocks.

Fix one nonzero $C_z$ as a reference tensor $R$ in its block spaces. In a block array call a grid, a product of nonempty subsets of the label sets, admissible for $R$ when invertible maps at its labels carry each entry to a nonzero scalar times $R$. Each map must be used throughout the grid at its label. The resulting scalar table is intrinsic up to $\sim$. Comparing two identifications gives transformations at the labels that take $R$ to the ratio times $R$. Varying a single label as at the end of Section 4 proves that these ratios are one-variable factors multiplied together.

Every inclusion-maximal admissible grid in $\Delta F\boxtimes C$ consists of all $F$ letters times a maximal admissible grid for $C$. In fact projecting a grid onto the catalyst gives an admissible grid there by choosing one preimage of each label in each mode and using its maps. Conversely the projected grid can be expanded by all $F$ letters, since they contribute only nonzero scalars. Its scalar table is then $F$ times the catalyst scalar table under $\boxtimes$.

There are $g\ge1$ maximal grids of $C$ for $R$ since the reference entry alone is admissible. Take the grouped product $D$ of their intrinsic scalar tables, choosing representatives arbitrarily. Equivalence in the theorem permutes the maximal grids, so
$$
 A^{\boxtimes mg}\boxtimes D\sim B^{\boxtimes mg}\boxtimes D.
$$
Section 4 finishes cancellation. Conversely the relabellings can be applied to both duplicate legs and the scalars to one leg of each pair.

For degeneration over $\mathbb C$, the two orbit dimensions agree. Indeed with minimal supports take the infinitesimal stabilizer equation that the sum of the single-leg actions on the tensor vanish. At one mismatched pair of letters the displayed off-diagonal equation above holds with a minus sign, after fixing the other matched letters and contracting their catalyst spaces. Again all off-diagonal blocks vanish. For matched letters $x$ the equation is the sum of the diagonal blocks acting on $C$, multiplied by $F(x)$, which is always nonzero. Hence these linear systems have equal dimensions for the two tables. This covers powers by separation of products. For unused catalyst dimensions maps from used to unused spaces must vanish by full support on the used spaces, and maps out of unused spaces are unconstrained. These contributions are equal as well. Over $\mathbb C$ stabilizer dimensions equal Lie algebra dimensions and proper orbit boundaries have smaller dimension, proving the assertion.

## 6. Unduplicated box experiments

In one experiment each mode receives a question and responds by selecting a subset of its letters, reusing the same response to that question in all joint queries. The reading is the sum of entries in the box of chosen subsets. One table simulates another when it realizes every table of readings realizable by the other, for the same question sets. Allow also arbitrary merging of modes before the experiment, with a merged mode using its product alphabet. The necessity proof uses just unmerged modes.

We give the edge argument explicitly. For a complex table $T$, in each mode form the real space spanned by the slices, with generators $v_x$ the individual slices. Contracting $T$ descends to a complex-valued real multilinear form on these spaces, since passing from a vector of coefficients to the corresponding linear combination of slices exactly kills that slot's kernel. This form has zero kernel in every slot. In each space keep the finite set of all subset sums of the generators.

Under mutual simulation, these real spaces are linearly isomorphic by maps preserving the multilinear form and the finite sets. Indeed ask for every subset simultaneously in each mode, choosing one representative for each distinct sum. The simulating answers give maps of finite sets preserving all joint evaluations. They are injective by the zero kernel property, since all other subset sums span. Reverse simulation gives bijectivity by cardinality. Any real linear relation among the sums now carries across, by evaluating against all sums in the other slots and using surjectivity and zero kernels. This proves the linear assertions.

The convex hull of each finite set is a sum of segments $[0,v_x]$. For each line containing generators choose one nonzero generator $v$ and write the others on it as $a_xv$, including $v$ itself. The displacement vectors of the one-dimensional faces are, up to sign, precisely $(\sum_x |a_x|)v$ for these lines. A functional maximizing on the sum leaves free just those segments in its kernel, and one can choose the kernel to contain a given generator line and no other such line. In dimension one use the whole segment. Evaluating the form on these displacements gives a nonzero array $Z(T)$, since they span the spaces. The preceding isomorphisms identify these arrays up to independent permutations and signs in each mode.

For separated $F$ no two slices in a mode are proportional even over the complexes. Hence for $F\boxtimes E$ each real line of nonzero slices comes from one letter of $F$ and one real line of slices of $E$. This uses proportionality of nonzero pure tensors only when the factors are separately proportional. The coefficients $a_x$ on such a line are just those from $E$. Thus
$$
 Z(F\boxtimes E)=F\boxtimes Z(E)
$$
up to the permutations and signs.

Under condition 1 the two products with common catalyst $Z(E)$ are therefore equal up to permutations and local signs. Take the maximal Cartesian grids of nonzero entries. These are precisely the full alphabets of the separated factor times the corresponding maximal grids of $Z(E)$. Multiplying over the grids, which are permuted by the equivalence, gives equality up to relabellings and local signs of
$$
 A^{\boxtimes r}\boxtimes D,\qquad B^{\boxtimes r}\boxtimes D
$$
for $r\ge1$ and some full $D$. Section 4 gives $A\sim_{\mu_\infty}B$. Its global scalar $\gamma$ is itself a root of unity. Indeed take the products of all entries in the last two arrays. They agree modulo roots of unity. Substituting the equivalence of $A,B$ into this comparison leaves $\gamma^{rN}$ equal to a root of unity, where $N$ is the common number of entries. This proves condition 2.

Conversely choose a finite group $H$ of roots of unity containing all the one-variable factors. Use the auxiliary array $E(h_1,\ldots,h_d)=\prod_i h_i$ on $H^d$. For any power, multiplication by the appropriate local factor merely permutes the $H$ coordinate in the corresponding mode, depending on the letter of that power. This gives condition 3, and relabellings simulate in both directions for every merging of modes. $\square$

## Mathematical context

The experiments use the weighted local observations and grouped products of the anonymous project *gln*, [Image](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) and [Classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean). Compare the paired block method in [Weighted cancellation](../StableTensorComparisons/Phases.md). Here the full grids allow consistent scalar comparisons, and the three-variable differences preserve finite-order information. These are informal proofs. They do not cover arbitrary sparse inputs or assert cancellation for unrestricted tensors.
