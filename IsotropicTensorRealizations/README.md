# Canonization with isotropic flags and degenerate supports

Let $F$ be a finite field of order $q$ with a fixed coordinate ordering. At a site take a finite-dimensional space $V$ with a nondegenerate form $b(x,y)=x^*Jy$. The star denotes transpose or conjugate transpose as appropriate. We allow the following types, independently at different sites.

- Alternating bilinear forms in any characteristic.
- Symmetric bilinear forms in odd characteristic.
- Hermitian forms for a specified nontrivial field involution.

Write $J^*=\epsilon J$, using $\epsilon=-1$ for alternating forms and $1$ otherwise. The allowed group consists of linear isometries preserving a fixed flag $0=E_0<E_1<\cdots<E_t=E$ where $E$ is totally isotropic. The empty flag $E=0$ is allowed. We refer to this group as the flag group. A vector slot uses the natural action, a covector slot the ordinary inverse transpose, including in the Hermitian case.

Our objective is to handle large spaces reused by many small tensor supports. Their span may be large, degenerate, and in arbitrary relative position with the flag. Besides distinguishing orbits, the method reconstructs representatives and generates stabilizers. The classical ingredients are Witt extension and [the filtered linear extension argument](../FilteredTensorRealizations/README.md). We provide details of the isometry algorithms used here.

## 1. The local diagram

Let $P:D\to V$ be an ordered array of vectors interpreted as a linear map. Define
$$
 A_j=P^{-1}(E_j),\qquad B_j=P^{-1}(E_j^\perp),\qquad H=P^*JP .
$$

**Theorem 1.** With fixed source coordinates, $(A_j,B_j,H)$ is a complete invariant for the flag group. From a realizable invariant one can reconstruct a canonical map into the given based space and obtain a movement to it from any realization in time polynomial in $q$ and the written dimensions.

*Proof.* The information on the source quotient $U=D/A_0$ specifies the form of $pU$, where $p:U\to V$ is the injection induced by $P$. It specifies $C=p^{-1}E$ and all $C_j=p^{-1}E_j$ inside it. Introduce the linear map
$$
 l:E\to U^{\vee},\qquad l(z)(u)=b(pu,z),
$$
where the codomain consists of conjugate-linear functionals in the Hermitian case and ordinary functionals otherwise. Its image $Z_j=l(E_j)$ is the annihilator of $B_j/A_0$, by the double annihilator identity. Its composite with $p|_C$ is given by the known form on $U$.

These are exactly the data for the filtered pair $C\to E\to U^{\vee}$. Concretely, at level $j$ put first the new prescribed images of a basis adapted to $C_j$, then lifts of representatives of a basis of
$$
 Z_j/(Z_{j-1}+l(p C_j)),
$$
then enough kernel vectors to finish the level. The first list is independent modulo $E_{j-1}$ by definition of $C_{j-1}$. Applying $l$ proves independence of the next list modulo the old span and the first list. The span now maps onto $Z_j$, so completion in the kernel is possible. The resulting matrices in this adapted basis are fixed by the data for deterministic choices in the known spaces.

Build the abstract sum of $U$ and this model of $E$ identifying $C$ with its prescribed image in $E$. Give it the known form on $U$, the zero form on $E$ and the cross values prescribed by $l$ and conjugate symmetry with sign $\epsilon$. This is consistent, since the data are realizable. It models $pU+E$ as a space with a possibly degenerate form and a marked flag.

Embed this abstract space in $V$ deterministically by the construction below. Carry the image of its distinguished $E$ onto the given $E$ by the prescribed map of adapted bases and extend that map by Witt extension. The composite gives the canonical realization. Conversely any two realizations admit an isometry on their indicated sums sending each marked vector to its counterpart and each flag space to its counterpart. Witt extension gives the required ambient witness. All data are invariant by inspection. $\square$

### Effective extension and complements

For precision, the following choices require only polynomial time in $q$ and dimension. Split a possibly degenerate formed space $S$ as $S_0\oplus R$ with $R$ its radical and $S_0$ nondegenerate. In the orthogonal complement of an embedded $S_0$, complete a basis of $R$ by vectors paired to it by the identity matrix. This is possible by nondegeneracy. Make those dual vectors totally isotropic by adding combinations of $R$. Indeed if their Gram matrix is $C$, the necessary correction solves
$$
 Z^*+\epsilon Z=-C .
$$
Choose off-diagonal entries in one triangle and solve in the other. On the diagonal use division by two for symmetric forms, surjectivity of the trace for Hermitian forms, and zero diagonal of $C$ for alternating forms. This splits off hyperbolic pairs, leaving a nondegenerate complement $W$.

In these types the isometry class of $W$ is determined by dimension and type, together with determinant square class in the symmetric case. For alternating forms use paired elimination. Hermitian spaces admit an orthogonal basis with nonzero diagonal by elimination, since a nonzero pairing produces a nonzero norm among linear combinations by the trace pairing. Scale to diagonal one by surjectivity of the finite-field norm. For symmetric forms diagonalize and scale to entries $1$ and a fixed nonsquare $v$. Two $v$ entries can be replaced by two ones since $a^2+b^2=v^{-1}$ is solvable by intersecting two sets of size $(q+1)/2$, and $(a,b),(-b,a)$ are orthogonal with the required norms. Scalar searches cost polynomial time in $q$.

Thus to embed a realizable abstract $S$, build the abstract orthogonal sum of $S_0$, the hyperbolic pairs for $R$, and a model of $W$ with the forced invariants. The determinant of the last factor in the symmetric case follows by division of square classes. Identify this sum with $V$ by the reductions just described. To extend an isometry of already embedded subspaces, choose the same bases of $S_0,R$ via that isometry, complete on both sides and match the resulting complements. This also proves the extension statement used above.

## 2. All lifts and their kernel

**Theorem 2.** Let a group of source movements $h\in\mathrm{GL}(D)$ preserve both chains and satisfy $h^*Hh=H$. Every such $h$ lifts to a flag isometry $g$ satisfying $gP=Ph$. Given any $h$ one can find such a lift. The kernel of the lifting problem, namely flag isometries fixing $P$ pointwise, has a generating list obtainable in polynomial time in $q$ and dimension.

*Proof.* The lift follows from Theorem 1 applied to $P$ and $Ph$. In the kernel, the possible restrictions to $E$ are precisely the filtered linear maps fixing $pC$ pointwise and satisfying $l g|_E=l$. Necessity follows by pairing with the fixed $pU$. Conversely such a map and the identity on $pU$ agree on the intersection and preserve the form of the sum, so lift by extension. The generators on $E$ are given explicitly in [filtered tensor canonization, Theorem 2](../FilteredTensorRealizations/README.md). They are general linear operations on the kernel completion lists and shears into the allowed kernel spaces at each level. Lift these generators.

The residual kernel fixes $S=pU+E$ pointwise. Split off its nondegenerate $S_0$ as above. In the remaining space use the order $R,W,R'$ of the radical, the nondegenerate complement and the paired dual space. The form has matrix
$$
 \begin{pmatrix}0&0&I\\0&J_W&0\\\epsilon I&0&0\end{pmatrix}.
$$
An isometry fixing $R$ pointwise preserves $R^\perp$ and acts identically on the last quotient by pairing with $R$. Its middle diagonal action is any isometry of $W$, realized separately. After removing it the remaining matrices have form
$$
 \begin{pmatrix}I&X&Z\\0&I&Y\\0&0&I\end{pmatrix},
 \qquad X^*+J_WY=0,\qquad
 Z^*+\epsilon Z=-Y^*J_WY .
$$
These equations follow by multiplication. Every $Y$ occurs, by the same triangular solution as before. Projection to $Y$ is additive. Lift a prime-field basis of that matrix space and adjoin a prime-field basis of the homogeneous $Z$ solutions with $Y=0$. These generate the entire unitriangular part by the kernel and image description.

Here is a direct polynomial construction for the full isometry group of $W$, to avoid enumeration in its dimension. Split off hyperbolic pairs until the remainder is anisotropic. An isotropic vector exists in a nonzero alternating space, in every Hermitian space of dimension at least two by the norm map, and in a symmetric space of dimension at least three by the same two-square-set intersection applied to a diagonal ternary form. These are bounded-dimensional searches after reduction. Let $L$ be the span of the first vectors of all the pairs. The stabilizer of $L$ is generated by general linear changes on $L$ paired with inverse star on its dual, the isometries of the anisotropic remainder (enumerated in dimension at most two), and the preceding unitriangular generators with $R=L$. This follows by factoring off the diagonal blocks of an isometry preserving $L$.

Adjoin maps exchanging the two members of each hyperbolic pair, with the sign needed to preserve the form. To see sufficiency, any image $L'$ of $L$ intersects $L$ in a subspace of dimension $j$. An isotropic vector of $L^\perp$ is in $L$ by anisotropy of the remainder, so the pairing of $L$ with $L'$ has rank $\dim L-j$. Choose bases agreeing on the intersection and dual on the remaining parts. The sum then has the same form with marked subspaces as $L$ and the span obtained by exchanging the last $\dim L-j$ pairs. The resulting isometry of sums extends while preserving $L$. Thus the generators reach every possible image of $L$ and include its full stabilizer. This proves generation, including when $L=0$. $\square$

## 3. Mixed tensors and coupled graded volumes

**Theorem 3.** Consider an ordered family of mixed tensors with arbitrary repeated uses of the given sites. Supply tree networks on fixed labeled binary layouts. Let $r$ be the maximum of one and their actual edge flattening ranks including singleton cuts. For dense tensors one may use the optimum layout separately on each tensor. Under the product of the flag groups one can compute a canonical network representative, a witness and full stabilizer generators deterministically in
$$
 q^{O(r^2)}N^{O(1)}.
$$
Here $N$ counts the written arrays, bases, forms and flags. Both the dimensions of the supports spanned by different occurrences at the same site and the flag lengths are unrestricted.

*Proof.* Reduce each bond to its intrinsic cut support as in [compressed tensor canonization, Theorem 2](../RecursiveTensorRealizations/README.md). The root line is fixed. The internal node maps and leaf injections are unique up to changes of bond coordinates. Identify vector and covector slots by $v\mapsto b(v,-)$. In the Hermitian case this identification is conjugate-linear. For a covector leaf precompose its injection by coordinate conjugation on the bond before converting it to a vector-valued injection. This yields a linear map with bond movement $\bar h$ in place of $h$. The conversion intertwines the dual ambient action with the natural one since every allowed ambient map preserves $b$.

Collect all converted leaf maps at a site into one $P$ on the direct sum $D$ of the incident bond spaces. A bond reparametrization sends $P$ to $Ph^{-1}$ for the corresponding direct sum of natural or conjugated movements. Hence the chains transform by $h$ and the Gram matrix by inverse star and inverse. Normalize the ordered internal node maps by orbit enumeration. Normalize the ordered chains by the subspace operation of [compressed tensor canonization](../RecursiveTensorRealizations/README.md), which canonizes subspaces of arbitrarily many small blocks under a generator-given subgroup of their block product. Then normalize the individual Gram blocks in a fixed order. Retain the full group on all node vector sets after each step and carry every pending datum by the same winner. Conjugated actions are obtained by adjoining the images of generators. Each node map involves at most three small groups and each Gram block at most two, giving orbit sizes at most $q^{3r^2}$. Use a fixed line for a one-slot nonzero tensor and a flag for a zero tensor.

Reconstruct by Theorem 1 and undo the covector conversion. The node reparametrizations cancel under contraction, while the reconstructed leaf maps are reached by ambient flag isometries. Conversely an equivalence transports all intrinsic supports and induces node changes, so the construction is canonical. Lift generators of the node stabilizer in the input coordinates by Theorem 2. Such lifts stabilize the tensors by contraction, and the remaining kernel consists of the pointwise stabilizers computed there. This proves the bound by the small-domain permutation group operations in the cited argument. $\square$

**Theorem 4.** The same bound holds with an arbitrary generator-given subgroup constraint on the joint determinant vector of the actions on the quotients $E_j/E_{j-1}$ over all sites. The constraint concerns the isotropic grades. It is separate from restrictions on the determinant of a full orthogonal space.

*Proof.* We detail why the determinant step of [filtered tensor canonization, Theorem 3](../FilteredTensorRealizations/README.md) applies. At one site, let $h$ be the source movement of Theorem 2 and $a$ its induced action on $U$. The needed action on the pair $C\to E\to U^{\vee}$ is $a|_C$ on the first space and the contragredient action $f\mapsto f\circ a^{-1}$ on the last. This is forced by pairing with $pU$ and these actions preserve the two filtrations and composite. All filtered linear lifts to $E$ can occur because they agree with the required action on $pC$, and their cross pairings with $pU$ permit extension from the sum. The residual pointwise stabilizer of the sum contributes determinant one on every isotropic grade.

Thus at grade $j$ the determinant is the product of those on $C_j/C_{j-1}$ and $Z_j/(Z_{j-1}+l(p C_j))$, times an arbitrary nonzero scalar precisely when the kernel completion list at this level is nonempty. The free determinant is intrinsic as the determinant on
$$
 (E_j\cap\ker l)/\big(\ker l\cap(E_{j-1}+pC_j)\big).
$$
The prescribed factors give a homomorphism $\alpha$ of the node stabilizer. Write $T$ for the whole grade torus, $B$ for the subgroup supported on free grades and $D_0$ for the allowed subgroup. Compute the triples of node movements $h$, free vectors $u\in B$ and $d\in D_0$ satisfying $\alpha(h)u d^{-1}=1$. This is pointwise stabilization on copies of $F^\times$ with the indicated multiplication action, retaining faithful copies of the original actions. Lift their generators by choosing the indicated free determinants, then extending from the sum. Adjoin the determinant-one kernel on the completion lists, the allowed shears, and the pointwise stabilizer of the sum. This gives all restricted stabilizer generators by projection and kernel.

For an unrestricted normalization $gX=c$, let $A$ be the attainable grade determinant group of the stabilizer of $c$, namely the product of the corresponding $\alpha$-image and $B$. Take the least vector $t$ in $\delta(g)^{-1}AD_0$, where $\delta$ records the graded determinants. This coset is independent of the winner and invariant under the allowed input movements. A section $s(t)$ scales one adapted axis of each isotropic grade and applies the inverse star on the paired axes in a hyperbolic completion of $E$. It preserves the ambient form. Then $s(t)c$ is canonical and is attained by $s(t)kg$ for some stabilizer element $k$ of $c$, since $t\delta(g)\in AD_0$. Extract $k$ by prescribing the images in the same multiplication action as above, using the node group for $c$. Only polynomially many points beyond the earlier domains are needed. $\square$

## 4. Recursive application

In [recursive multilinear tree systems](../RecursiveTensorRealizations/README.md), equip each external space with a form and isotropic flag as above and impose any of the coupled graded constraints. Leave the internal state coordinates free. Then a canonical minimum realization of the external behavior, a witness and generators of the external symmetries have the bound of Theorem 3 with ranks measured **after** semantic minimization.

Indeed reachable spans modulo the annihilators of context functionals give the intrinsic state spaces. An equivalence of behaviors induces a state isomorphism by substitution on terms and contexts. The converse follows by evaluation. Use the unrestricted linear extension data of the compressed tensor theorem at state sites and the preceding isometry data at external sites. Both sets of data use the same node group and the same successive orbit and subspace operations. Only external lifts contribute grade determinants. Projection onto those sites therefore gives exactly the claimed movements. Minimality of the state dimensions and prescribed bond dimensions follows from the reachable quotient and the cut ranks, unchanged by the invertible slot maps.
