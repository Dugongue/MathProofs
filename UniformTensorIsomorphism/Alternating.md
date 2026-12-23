# Isomorphism of constant-rank alternating spaces with identical proper restrictions

Use the [three-mode convention and oriented reflections](Reflections.md). All arguments work over every field, including characteristic two. By congruence we mean the action by a common basis change on both arguments of alternating forms together with a free change of slice basis.

**Theorem 2.** Ordinary TI reduces by one polynomial-size construction to each of the following comparisons on the same output pair.

* Ordinary TI or TI_SL with independent endpoint changes.
* Congruence with a general or special linear change on the underlying space and a general or special linear change of labels, independently.

The outputs are concise alternating spaces of order $s+t$, with $m\ge3$ slices and $t>(m-1)s$. Every nonzero combination has rank $2s$ geometrically. Every ordered set of $d<m$ independent combinations has a common congruence normal form depending only on $(d,s,t)$, even using determinant-one congruence. Thus every proper slice restriction can be matched while the global comparison still encodes arbitrary TI.

There is a polynomial-time recognizable class over the rationals and over each fixed finite field with these properties on which ordinary and special-linear TI coincide, even after independent scrambling. Both comparisons on this class are polynomial-time many-one equivalent to unrestricted ordinary TI. Recognition is described below.

## A rectangular triple with unrestricted determinant image

Compress both input tensors to supports. A support mismatch rejects and zeros are immediate. Choose a mode as source and write its supported column as a linearly independent family of matrices in $L^\vee\otimes V$ of dimensions $\ell$ by $b$. Choose $D>\max(\ell,b)$. Enlarge the two matrix sides by $D$ each, and adjoin one extra source direction mapped to the identity matrix on the two new blocks, all cross blocks zero. Call this the distinguished direction. Add two unused label coordinates and one unused target coordinate, leaving the source column injective.

The seed comparison is exactly ordinary TI. The subspace of source vectors with matrix rank less than $D$ is precisely the old source, since a nonzero new component has a rank-$D$ diagonal block. Restricting there and taking supports recovers the original supported tensor. Conversely a comparison extends blockwise. This also gives witness recovery. The seed stabilizer has **all three determinants independently arbitrary**. Scale the distinguished source by $u$ and its target block by $uI_D$, contributing source determinant $u$ and target determinant $u^D$. Correct the target by scaling the unused coordinate. The unused label coordinates permit an unrelated label determinant. This supplies the full determinant image over the ground field.

Apply three oriented reflections as in the deficient-label case of Theorem 1. The result $T:L'\to\operatorname{Hom}(P,Q)$ has dimensions $(m,s,t)$ as stated. Formula (1) there gives all three stabilizer determinants independently, and every nonempty transporter has the same property. All constructions take polynomially many field operations and polynomial bit time over rational inputs and explicitly given finite fields.

## Alternating enlargement and recovery

For any tall triple $T$ as above, on $P\oplus Q^\vee$ form

$$
 B_T(x)=\begin{pmatrix}0&-T(x)^\vee\\T(x)&0\end{pmatrix}.
$$

The rank statement follows from slice injectivity. Surjectivity of the combined row of $T$ and slice injectivity imply that the common right and left kernels vanish. The labels are independent. On $d<m$ directions choose the images of the $d$ copies of $P$ as the first $ds$ coordinates of $Q$. The resulting forms pair one copy of $P$ with $d$ separate dual copies, with $t-ds>0$ unused directions. Scale one unused direction to correct the determinant of the matching basis change.

Even a comparison by independent endpoint changes recovers the original tall triple. In the domain of $B_T$ let $K$ be the sum of the right kernels of any two independent slices. These kernels are the annihilators in $Q^\vee$ of two disjoint image spaces, so $K=Q^\vee$. In the target put $J=B_T(x)K$ for any nonzero $x$. Then $J=P^\vee$. The quotient triple from the domain modulo $K$ to the target modulo $J$ is $T$. These prescriptions are intrinsic under arbitrary three-mode comparisons. This proves reflection of isomorphism and gives explicit witness recovery.

Conversely a transporter $(g,p,q)$ of $T$ lifts by $p\oplus q^{-\mathsf T}$ on the underlying space. The identity
$$
 (p\oplus q^{-\mathsf T})^{\mathsf T} B_{T'}(gx)(p\oplus q^{-\mathsf T})=B_T(x)
$$
shows that a special-linear tall transporter suffices for all stated comparisons. For the framed triples any ordinary comparison can be corrected to such a transporter. Moreover the doubled stabilizer under independent endpoint changes also has arbitrary determinant triple. With $g=I$ one can transform the two off-diagonal blocks independently, using a strict stabilizer of $T$ on the lower left and identity on the upper right. This realizes both endpoint determinants arbitrarily. A congruence lift supplies any desired label determinant before that correction.

The enlargement is related to the hyperbolic method of [Ganz](https://hexagonmath.org/2612.06535v1). Here the sum of just two kernels recovers the quotient triple, and the volume corrections are part of the construction.

## What volume data suffice without the frame?

For **any** tall output of Theorem 1, with its original ordered bases, the square construction also gives an exact version of TI_SL with one extra volume. Give the intrinsic space $K=Q^\vee$ its dual basis volume. Require a congruence $S$ with determinant one, preserving this volume on $K$, and a label map with determinant one. This comparison is equivalent to TI_SL of the tall triples. Indeed $S$ induces $p$ on the quotient by $K$, and its restriction to $K$ is $q^{-\mathsf T}$ by the pairing of $P$ with $Q^\vee$ in the displayed forms. More explicitly, the target map $S^{-\mathsf T}$ on the quotient by $J$ is the inverse dual of the restriction to $K$. Thus $\det S=\det p/\det q$ and the extra constraint gives $\det q=1$. The diagonal lift proves the converse. The same proof works with any prescribed three determinants by translating them to the label, ambient and kernel volumes.

This extra volume matters. Over an algebraically closed field, any congruence lift with special-linear labels can be made special linear on the ambient space by composing with $\lambda I_P\oplus\lambda^{-1} I_{Q^\vee}$, whose determinant is $\lambda^{s-t}$. For example over $\mathbb C$ start with $A(x)=\operatorname{diag}(x_1,x_2,x_3)$ and $2A$. They admit a transporter with identity labels. A special-linear transporter would require $8\prod_i(gx)_i=\prod_i x_i$. Unique factorization forces a monomial $g$ whose determinant is $\pm 1/8$, a contradiction. Four reflections preserve this failure and preserve identity labels for the ordinary witness. The two alternating enlargements then admit special-linear congruence with identity labels, and no such congruence preserving the extra volume.

## Recognizing scrambled inputs

The following test characterizes the ordinary three-mode saturation of the framed construction with the stated freedom in $D$. It uses no isomorphism oracle. For the rectangular stage undo three reflections by taking kernels of the combined rows with the required positive dimensions. Test surjectivity at each stage. The inverse identifications in Theorem 1 guarantee that reflecting the result recovers the given triple up to ordinary equivalence.

For the resulting seed require full source support and label and target deficiencies exactly two and one. Pass to supports. Test for a direct summand of dimensions $(D,1,D)$ where $D$ is strictly larger than both complementary label and target dimensions. Require positive complementary dimensions. The complement can be any concise tensor. This is sufficient because the distinguished matrix is invertible on its supports and can be put in identity form. Necessity follows from construction. Here is an explicit polynomial test.

On the supported tensor in its three covariant spaces solve the linear equations for triples of endomorphisms whose single-slot applications to that tensor agree. This gives the centroid. Every such triple preserves each of the two blocks of a direct sum with concise summands. Indeed a component moving from the first block to the second in one slot leaves the other two slots in the first block. Applying instead in another slot cannot produce this component, and concision then kills the off-diagonal map. The same holds in reverse. On the proposed distinguished block all three operators are a common scalar since one slot has dimension one.

For each basis triple find the unique eigenvalue of its target operator with algebraic multiplicity more than half the supported target dimension. Reject if there is no such ground-field eigenvalue. This is polynomial by rational polynomial factorization, or by testing all elements of a fixed finite field. If the summand exists, its scalar is necessarily this eigenvalue. Intersect the generalized eigenspaces at the selected scalars on each of the three spaces separately. Take as complements the sums of the images of the corresponding shifted operators raised to the ambient dimension of the slot. Check the direct splittings, dimensions, vanishing of all mixed tensor components and concision of both pieces explicitly. These tests recover the required summand whenever it exists, since the projection onto that summand belongs to the centroid. In detail, on the complementary block a linear combination of the shifted basis operators is the identity up to sign. They commute there. To see commutativity of any two centroid elements in one slot, move the two applications to two different other slots in either order, commute there and use concision. If all their specified powers kill a vector, a sufficiently high power of that linear combination kills it too by the pigeonhole principle. The dual argument gives the assertion on sums of images. Thus no other part is retained.

On an independently scrambled square input first compute $K$ from the first two slices, compute $J$ from the first slice, and verify that every slice takes $K$ into $J$. Form the quotient triple $T$ and apply the rectangular test. Check the dimensions $s,t$, including $\dim K=t$ and $\dim J=s$. In splittings by these spaces, the blocks from $K$ to $J$ give a triple $R$. Test strict equivalence of $R$ to $-T^\vee$ with **fixed** labels by module isomorphism. Encode the two vertex spaces by complementary projections on their direct sum and the arrows by matrices supported from the first vertex to the second. Simultaneous module isomorphisms for these generators are exactly strict equivalences. Over finite fields use [Brooksbank and Luks, Testing isomorphism of modules](https://ix.cs.uoregon.edu/~luks/ModIso.pdf), which uses a polynomial number of field operations.

For a rational bit bound, clear denominators and compute an integral basis of the rational intertwining space by pivot elimination and clearing the resulting denominators. Here a basis need only span over the rationals. Exclude primes dividing the input denominators or one nonzero maximal pivot minor of the integral system. For every other prime the same pivot computation works, using the pivot minor as common denominator, so the reduced basis spans the modular intertwining space. An isomorphism found there lifts by lifting the basis coefficients, since its determinant stays nonzero modulo that prime. Conversely if a rational isomorphism exists, the determinant polynomial of the general basis combination has a nonzero integral coefficient. For matrices of order $r$, with $l$ basis elements of entry size at most $H$, each coefficient has absolute value at most $r!(lH)^r$. Thus among polynomially many small primes larger than $r$ one avoids both the excluded divisors and the divisors of that coefficient. It suffices to try more primes than the sum of the binary lengths of the bound and the excluded product. The reduced determinant polynomial then has a nonzero evaluation by the degree bound. All minors have polynomial bit length and these primes can be enumerated by sieving. A zero-dimensional intertwining space rejects for positive order.

Finally test whether the sequence splits as a representation. With domain ordered as complement and $K$, and target as $J$ and complement, the blocks are

$$
 \begin{pmatrix}F_i&R_i\\T_i&0\end{pmatrix}.
$$

The desired splitting is precisely existence of two common matrices $X,Y$ with $F_i+R_i X=Y T_i$ for every $i$, a linear system. Necessity follows by transporting the standard splitting along any three-mode equivalence, with the same label action on both blocks. Sufficiency follows by changing complements and applying the strict equivalence. This proves recognition. For inputs required to be alternating up to congruence, Theorem 2 concerns the displayed outputs. The scrambling test concerns the independent three-mode action.

For completeness, zero or mismatched input cases can use fixed framed yes and no pairs. Use twice the diagonal triple of order three for yes, or that triple versus the alternating triple of order three for no, with the same padding sizes.

**Scope.** The framed family has full stabilizer determinant image. The reduction here starts from ordinary TI. For arbitrary TI_SL the separate rectangular reduction of Theorem 1 retains both endpoint determinants without the framing step. Neither assertion proves the unrestricted reverse reduction from TI_SL to TI.
