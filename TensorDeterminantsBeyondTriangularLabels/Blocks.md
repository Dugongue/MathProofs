# Tensor transport with bounded diagonal blocks

**Theorem.** Fix a finite field $k=\mathbb F_q$ of characteristic $p$ and an integer $b\ge1$. Let $H$ be any subgroup of block upper triangular matrices on $V$, specified by generators in one known block basis, with every diagonal block of dimension at most $b$. For arbitrary $k$-linear tensors $A,B:V\to\operatorname{Hom}_k(X,Y)$ and a prescribed coset of $H$ on the label mode one can determine, in deterministic polynomial time, the full set of determinant triples of maps satisfying
$$
 hA(x)g^{-1}=B(fx).
$$
For each attainable triple a transporter is computable. The unconstrained transporter coset within the specified label restriction is given constructively by a representative and lifted parameter generators together with a kernel algebra.

There is no bound on the number of blocks, and their diagonal actions may include arbitrarily many copies of nonabelian finite simple groups. All constants and polynomial exponents may depend on $k$ and $b$. For example, a known flag with successive dimensions increasing by at most $b$ is allowed, with the full groups of the quotients and all upper block shears. The theorem does not give such a flag on arbitrary tensors.

The argument uses the affine comparison of [Triangular.md](Triangular.md), Sections 1–2 and 5–6. We detail exactly which parts of that proof change. The main new step is to find smaller invariant pieces in a space of multiplicities, even when a group acting on that space has exponentially many projective images. Looking only at the number of simple algebra factors does not detect those pieces.

## 1. Group operations and primitive permutations

Write $L_*= \mathrm{GL}_b(k)$, $c=|L_*|$. Each smaller diagonal group embeds in $L_*$ by adjoining an identity block. For every subgroup $H$ encountered, let $P$ be its intersection with the block unitriangular group. This is a normal $p$-group and $H/P$ embeds in a direct product of copies of $L_*$. In particular its exponent divides $c$. The kernels of the first $j$ diagonal block actions form a chain
$$
 H=H^{(0)}\ge H^{(1)}\ge\cdots\ge H^{(r)}=P
$$
of subgroups normal in **all** of $H$, with successive indices at most $c$. Every permutation image of $H$ has bounded nonabelian composition factors. Indeed the chain above has bounded factors and the remaining normal group is a $p$-group. Thus a primitive permutation image on $s$ points has order at most $s^{C_0}$, with $C_0$ fixed by $k,b$, by [Babai, Cameron and Pálfy](https://www.sciencedirect.com/science/article/pii/0021869382903234).

For clarity, the elementary sifting of [Subgroups.md](Subgroups.md) extends to the new setting. In the whole ambient block triangular group first use one quotient for each successive diagonal block, then use the unitriangular part of the original chain on the permitted entries. The successive quotients are explicit of bounded order. At a noncyclic level store a representative for each encountered quotient value, with the identity representing the trivial value. Sift an element by removing matching representatives on the left. At the first missing value insert the remainder as its representative. Besides sifting the input generators, check the products and inverses of representatives within each level and the conjugates of all deeper representatives by each earlier one in both directions. Repeat upon insertions. Each insertion fills one previously empty slot, so there are polynomially many. By descending induction each deeper tail is normalized by all the next representatives and the newer cosets form a group modulo that tail by the product and inverse checks. This proves membership testing, generator compression, and generation of intersections with every level of the ambient chain. Store straight-line products to carry actual lifts.

For an action of polynomial orbit size take a point stabilizer by tracing the orbit and forming Schreier generators. Likewise enumerate a polynomial-size image and retain lifted words and the kernel. Whenever an additive image over $\mathbb F_p$ need not have polynomial cardinality, sift the graph of the homomorphism in the product of the additive and original groups, with the additive coordinates first. This gives the kernel and preimages as in the cited subgroup calculation. These operations also work for the subgroups in all the recursive calls.

## 2. The residual comparison

Use the setup in Sections 1–2 of the triangular argument. In particular the affine action at a recursive call is
$$
 F_g(x)=U_g(x)+c_g
$$
on an $R$-bimodule $M$. The group projects to the current $H$ with kernel $R^\times$, which acts by ordinary conjugation. The lifts normalize $R$, their linear parts respect the two actions via conjugation, and $c_g$ commutes with $R$. The initial algebra is $\operatorname{End}_k(X)\times\operatorname{End}_k(Y)$, with the initial action on tensors given by changing the three bases. The preliminary label map in the given coset is absorbed into the target.

Recall why the first reduction applies to any such group. For the current residual space $N$ take a simple combined quotient $Z=N/N'$ first killing $JN+NJ$ for the radical $J$ of $R$. The two actions on $Z$ now factor through $S=R/J$. The derivation $r\mapsto [rA-Ar]$ in this quotient either maps $J$ onto $Z$, in which case radical units correct the representatives by linear equations, or vanishes on $J$. In the latter case the derivation is inner by separability of $S$. The implementer $a$ gives the comparison of Section 2 of [Triangular.md](Triangular.md) on $Z$,
$$
 \widehat F_g(a)=a+[B-A],\qquad
 \widehat F_g(z)=U_gz+[F_g(A)-A]-(U_g a-a).
$$
The extra term is a central cocycle, zero on the kernel. None of this uses an abelian quotient of $H$. The new source stabilizer has kernel algebra $\{r\in R:[rA-Ar]=0\}$. We need to solve the affine comparison on $Z$ and return the full solution coset to the outer call.

The following two ways of splitting this comparison will be used.

* If there is a transitive permutation action on a direct decomposition of $Z$ into more than one $S$-subbimodule by the linear maps of the lifts, kernel units preserve each summand. Take a maximal proper invariant equivalence relation on the summands as in Section 2 of [Subgroups.md](Subgroups.md). On the resulting $s\ge 2$ blocks enumerate the primitive image, of order at most $s^{C_0}$. For each representative, pull back the target by its inverse affine map and restrict to the preimage of the permutation kernel. All blocks have equal dimension.
* If a subgroup of index at most a constant $C_1=C_1(k,b)$ in $H$ preserves each of $s\ge2$ equal-dimensional $S$-subbimodules in a direct decomposition, enumerate its cosets instead. This also takes at most $s^{C_2}$ branches with $C_2$ fixed.

In either situation process the $s$ summands successively by the full recursive problem. Project the translations to the relevant summand. Projections along the others are bimodule maps and the linear actions of the restricted group preserve all summands. After each success carry forward the entire returned source stabilizer, using the inverse of the successful representative on the remaining target. The new kernel algebra is contained in the previous one so the required bimodule conditions persist. Finally merge the branches by their stabilizers and the differences of their representatives. This is exactly the coset argument of Section 3 of the triangular proof. In particular these steps do not assume that the origin is fixed.

## 3. Passage to a multiplicity space

Apply the first splitting rule to the nonzero summands $e_i Z e_j$ for the rational central primitive idempotents of $S$, unless there is only one. Transitivity follows from simplicity for the combined actions. From now on there is only one ordered pair of incident factors, and each is preserved by all lifts.

Form the algebra
$$
 \mathcal B=\operatorname{End}_{S\text{-}S}(Z)
$$
commuting with both actions. It is semisimple. Indeed the bimodule algebra $S\otimes_k S^{\rm op}$ is semisimple over the finite field and the commutant is a product of full matrix algebras over division rings, here finite fields. Its primitive central idempotents give another transitive decomposition permuted by the lifts via conjugation on $\mathcal B$. Use the first rule again if there are several. All these algebras and idempotents can be computed by finite algebra structure algorithms as in [Torus.md](Torus.md).

We are left with $\mathcal B=\operatorname{End}_K(U)$ for a finite field $K$ over $k$ and a multiplicity space $U$. The group $H$ acts by algebra automorphisms on $\mathcal B$, since kernel units act trivially on this commutant by conjugation. These automorphisms are implemented on $U$ by semilinear maps over $K$, unique up to $K^\times$. One computes such a map by composing out the action on the center and using the images of matrix units to implement the remaining inner action.

There is no nonzero proper $K$-subspace of $U$ invariant under all these semilinear maps. Indeed a subspace $U_0$ would give the right ideal of all endomorphisms with range in $U_0$. The sum of its images on $Z$ is a stable subbimodule. It is nonzero and proper when $U_0$ is, because $Z$ as a left module for $\mathcal B$ is a direct sum of copies of $U$. This contradicts simplicity. This argument applies to any larger coefficient field inside $\mathcal B$ normalized by $H$ if the subspace is linear over that larger field.

## 4. The first projectively nontrivial layer

Maintain a subfield $L\subseteq\mathcal B$ containing $K$, normalized by $H$. Start with $L=K$. This makes $U$ an $L$-space. Let $H_0$ be the kernel of the action on $L$, of index at most $[L:k]$. Compute its generators using the explicit field automorphisms. **No branch is taken at this index.** Each semilinear implementer on $U$ is $L$-semilinear since it normalizes the embedded field. On $H_0$ we obtain a projective representation
$$
 \pi:H_0\longrightarrow\mathrm{PGL}_L(U).
$$
The ambiguity by $K^\times$ is harmless since $K^\times\subseteq L^\times$.

The image of $H_0\cap P$ by $\pi$ is trivial. In fact its full inverse image under $\mathrm{GL}_L(U)\to\mathrm{PGL}_L(U)$ is a group with central kernel $L^\times$ of order prime to $p$ and a $p$-group quotient. Its Sylow $p$-subgroup maps bijectively onto the quotient. It is unique since together with the central scalars it generates the group. Thus it is normalized by every semilinear implementer of $H$, using normality of $H_0\cap P$. A finite $p$-group acting on a nonzero finite space in characteristic $p$ has a nonzero fixed vector by counting orbits. This fixed space is $L$-linear and stable under all the semilinear implementers, so is the entire space by Section 3. This proves the claim.

If $\pi$ is trivial, go to Section 6. Otherwise in the chain
$$
 \pi(H_0\cap H^{(0)})\ge \cdots \ge\pi(H_0\cap H^{(r)})=1
$$
choose the last nontrivial group $N_0$. It has order at most $c$ because the next image is trivial and the index is bounded. Every chain term is normalized by the semilinear action of **all** of $H$. The groups in the chain need not be enumerated. Sift $H_0$ by the ambient diagonal levels and test the resulting generators for scalar action over $L$. Only $N_0$ needs enumeration, which uses projective matrices normalized up to $L^\times$.

Let $\mathcal A$ be the $L$-span in $\operatorname{End}_L(U)$ of linear representatives of $N_0$. It is a unital algebra of dimension at most $c$ over $L$ because the representatives multiply up to $L^\times$. It contains $L$ properly and is normalized by all semilinear implementers of $H$. Its radical annihilates $U$. Indeed the image of the radical on $U$ is stable under $H$, and nilpotence precludes it being all of $U$. Irreducibility therefore forces that image to be zero. Since the action is faithful, $\mathcal A$ is semisimple.

If $\mathcal A$ is a field, replace $L$ by $\mathcal A$ and repeat Section 4. Each such enlargement at least doubles the degree, and $[L:K]\le\dim_K U$. If it has several simple factors, their central primitive idempotents act on $Z$ and give a direct decomposition into subbimodules. They are permuted transitively by simplicity. Use the first splitting rule of Section 2. It remains to deal with a single matrix factor of size greater than one.

## 5. A single noncommutative matrix factor

Suppose $\mathcal A=M_a(L')$ with $a>1$. The action of $H$ on $\mathcal A$ has image $\Gamma$ in its group of $k$-algebra automorphisms, with kernel on the center denoted by $\Gamma_0\le\Gamma$. We claim
$$
 |\Gamma_0|\le c!\,c^c .
$$
Indeed the at most $c$ distinct $L$-lines given by representatives of $N_0$ are permuted by $\Gamma$ and span $\mathcal A$ over $L$. An element fixing all these lines and fixing $L'$ pointwise multiplies each representative by a scalar in $L^\times$. These scalars form a homomorphism $N_0\to L^\times$, by applying the automorphism to products of representatives and cancelling the unchanged multiplication scalar in $L^\times$. The homomorphism determines the automorphism on the span. There are at most $c^c$ such homomorphisms since all their values are roots of unity of order dividing $|N_0|$. The action on lines costs at most $c!$.

The image $\Gamma_P$ of $P$ acts faithfully on the center $L'$. Indeed if $x\in P$ fixes the center it fixes $L$ and hence $\pi(x)=1$ by Section 4. Its action on $U$ is then by an $L$-scalar and it centralizes $\mathcal A$. Thus $\Gamma_P$ is cyclic as a group of field automorphisms. The quotient of the center action of $\Gamma$ by that of $\Gamma_P$ is cyclic of exponent dividing $c$, since it is an image of $H/P$. It follows that
$$
 |\Gamma|/|\Gamma_P|\le c\,c!\,c^c .
$$
The whole image can be enumerated in polynomial time since $|\Gamma|\le c!\,c^c [L':k]$. All tests use automorphisms on the explicit algebra.

There are matrix units for $\mathcal A$ fixed by $\Gamma_P$. To see this, put $L_0=(L')^{\Gamma_P}$ and $\mathcal A_0=\mathcal A^{\Gamma_P}$. The action on the algebra as a vector space is semilinear for the faithful field action. Hence
$$
 L'\otimes_{L_0}\mathcal A_0\simeq\mathcal A .
$$
For a direct verification, the invariant vectors span over $L'$ since the vectors $\sum_{\gamma\in\Gamma_P}\gamma(\alpha x)$ are invariant for every $\alpha\in L'$ and $x\in\mathcal A$. A linear functional over $L'$ killing all these sums kills every $x$ by independence of the distinct field automorphisms as functions of $\alpha$. A basis selected from invariant vectors then has coefficients in $L_0$ for every invariant vector. This also proves the isomorphism of algebras. Thus $\mathcal A_0$ is central simple over $L_0$, since a proper nonzero ideal or larger center would persist after extension. Finite division rings are fields, so $\mathcal A_0=M_a(L_0)$. Find its fixed vectors by linear equations over $k$ and its matrix units by finite algebra decomposition.

The diagonal matrix units in $\mathcal A_0$ give $a$ equal-dimensional summands of $Z$. They commute with both $S$ actions as elements of $\mathcal B$, and the off-diagonal units identify the summands. The preimage of $\Gamma_P$ in $H$ preserves each summand, at constant index. Apply the second splitting rule. The descent step avoids branching on the possibly large degree of a center field when splitting a matrix factor.

## 6. Terminal scalar case

We have reached a field $L$ for which $\pi(H_0)=1$. Every $h\in H_0$ acts on $\mathcal B$ by conjugation by a member of $L^\times$. The centers of the two incident rational factors of $S$ act on $Z$ by elements of $K$, since their actions belong to $\mathcal B$ and are central there. Both center maps are faithful on their incident fields. Thus $H_0$ fixes those centers. Correct a chosen lift of $h$ by a kernel unit implementing the inverses of its two inner automorphisms on the incident factors, as in Section 4.1 of [Triangular.md](Triangular.md). If the two factors coincide, use the single implementing element for that factor.

The resulting linear map on $Z$ belongs to $\mathcal B^\times$ and still induces on $\mathcal B$ the same conjugation as an $L$-scalar, since all kernel units centralize $\mathcal B$. Two such implementations differ by $K^\times$. Therefore the corrected map itself is in $L^\times$. The possible corrected maps for the same parameter differ precisely by
$$
 C=\operatorname{Ad}(Z(S)^\times)|_Z\ \subseteq K^\times.
$$
Thus $H_0$ maps homomorphically to $L^\times/C$. This is a cyclic group of order prime to $p$, so $H_0\cap P$ maps trivially. The image has order at most $c$ by the exponent bound on $H/P$.

Membership in $C$ needs no field generator. For an element $T$ under test solve $c_i z=(T z)c_j$ for all $z\in Z$ with $c_i,c_j$ in the incident center fields, requiring equality of these unknowns if $i=j$. A nonzero solution exists precisely for membership and supplies the desired central lift, since a nonzero field element acts invertibly and neither coordinate alone can vanish. This gives equality testing in the quotient. Enumerate the bounded image on corrected generators, take its kernel in $H_0$ and correct the resulting word lifts by central units to make the linear action the identity.

We have thus obtained a subgroup $H_1$ of index at most $c[L:k]$ in $H$, with lifts acting by pure translations on $Z$. This polynomial index is incurred only at a terminal comparison on $Z$ and never multiplies a recursive branching factor. Solve that comparison by Section 5 of [Triangular.md](Triangular.md). Explicitly the translations of the chosen words give an additive homomorphism on $H_1$ because words representing the same element differ by a kernel map acting linearly as the identity. Enumerate the cosets of $H_1$ and pull the target back along the representative. A zero central-vector space leaves just a fixed bimodule isomorphism problem. Otherwise the central vectors generate the combined simple module, so it is a sum of ordinary matrix bimodules on one factor. The possible central shifts are the simultaneous eigenvalue tuples of the linear maps $s\mapsto B_j s-s A_j$ in those matrix coordinates. Successive intersections with eigenspaces give at most the dimension of the matrix space many nonzero joint eigenspaces. Require a unit in each candidate by simultaneous module isomorphism and test the shift by the additive subgroup calculation, retaining all solutions. Merge the successful cosets.

## 7. Complexity and determinants

Take an integer $C$ bounding the exponents in the two splitting rules. On a simple residual quotient of dimension $z$ split into $s$ pieces, there are at most $s^{C+1}$ recursive calls of dimension $z/s$. For $D_0=C+2$, the sum of their $D_0$-th powers is at most $z^{D_0}/2$. In each call the dimensions of all the processed residual quotients sum to at most the module dimension. The same geometric decrease therefore holds over successive depths of the recursion. The total number of calls is polynomial. Field enlargement incurs no branching, and each extension degree is bounded by the dimension of a multiplicity space over the original field. Even if a subgroup of polynomial index was calculated during enlargement, the actual branches for a nonterminal split use only the two bounds in Section 2, relative to the full group of that step.

All operations in one call have polynomial cost by the subgroup, linear and finite-algebra calculations. The final kernel algebra and lifted generators give the determinant subgroup exactly as in Section 6 of the triangular proof. Its image is of bounded size since $k$ is fixed. Restoring the preliminary label change gives the prescribed-determinant test and witnesses, proving the theorem.

**Consequence.** If a polynomial-time intrinsic construction produces polynomially many candidate pairs of matching label flags with increments of dimension at most a fixed $b$, covering every genuine transporter, this gives a deterministic polynomial-time solution on those inputs. Indeed for each matching the allowed label maps are a coset of such a block triangular group. Tests imposing the actual tensor equality ensure soundness even for spurious candidates. On this class a same-field many-one reduction to ordinary tensor isomorphism follows by outputting a fixed yes or no pair after the decision.
