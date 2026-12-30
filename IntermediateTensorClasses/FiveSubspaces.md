# Five subspaces for three determinant signs

Over the fixed tensor field $\mathbf F_3$ we construct a family $D_S$ with
$$
                P_2\ \le_m^p\ D_S\ \le_m^p\ P_3 .
$$
Here $P_j$ requires determinant one on the first $j$ modes. The index $S$ ranges over finite sets drawn from an infinite list. We prove the following statements about [affine profile processing](AffineComparison.md), allowing finite disjunctions.

* The order on this family is exactly subset inclusion.
* Every nonempty member is incomparable with **every** member of the earlier [four-subspace family](../TensorDeterminantComparisons/FourSubspaces.md), including the independent conjunction $P_2\wedge P_1$.
* For a member using degree $d$, a round trip through slots of dimension strictly less than $3d$ is impossible, regardless of their number. The ordinary three-bit upper bound $P_3$ uses a one-way reduction.

All affirmative inclusions are actual single-instance reductions. The incomparabilities concern the specified information restriction. No separation of unrestricted complexity classes is inferred.

## 1. The five labels

Work with determinant bits over $k=\mathbf F_2$ and $V=k^3$. Use coordinate forms $f_0,f_1,f_2$ and put
$$
           f_3=f_0+f_1,\qquad f_4=f_0+f_2,\qquad U=\ker f_0 .
$$
Include one plain slot on $U$. For each additional slot let $W$ be a nonzero finite-dimensional $k$-space, and let $A,B$ be operators on it such that
$$
              A,\ B,\ I+A,\ I+B,\ A+B
$$
are invertible. In $E=W^3$ use the following five subspaces.
$$
\begin{aligned}
 K_0&=W\oplus0\oplus0,\qquad K_1=0\oplus W\oplus0,\qquad K_2=0\oplus0\oplus W,\\
 K_3&=\{(u,u,u):u\in W\},\qquad K_4=\{(v,Av,Bv):v\in W\}.
\end{aligned}
$$
Any three form a direct sum equal to $E$. With two axes this follows by projecting onto the remaining axis. With one axis and the two graphs use respectively $A+B,I+B,I+A$ after projection off that axis.

Define
$$
       \mathcal P=\{P:E\to V:f_i P K_i=0\ (0\le i\le4)\}.
$$
Choose a nonzero functional $\lambda$ on $W$ and take the distinguished map
$$
          L(x,y,z)=(\lambda y,\lambda x,\lambda(Ax)).
$$
Substitution gives $L\in\mathcal P$ and $f_0L\ne0$. In particular the total offset is onto in the presence of the plain plane. This slot with profile $x+H$ contributes $Lx+\mathcal P H$ to the final test for zero. Its $3\dim W$ bits come from one simultaneous comparison on named spaces. Only three bits are tested after adding all contributions, as in [Affine comparison, §1](AffineComparison.md).

**Lemma 1.** For $0\ne w\in E$ we have
$$
 \mathcal P w=\begin{cases}
                 \ker f_i&w\in K_i,\\
                 V&w\notin\bigcup_i K_i .
              \end{cases}                                                       \tag{1}
$$

**Proof.** The annihilator of $\mathcal P$ is the span of $f_i\otimes K_i$ in $V^*\otimes E$. Its row triples have the form
$$
 (x_0+u+v,u+Av,u+Bv),\qquad
 (u,x_1+u,u),\qquad
 (v,Av,x_2+Bv).
$$
To detect $\delta\mathcal P w=0$, set these rows equal to the three components of $\delta\otimes w$. If the third row vanishes then $v=x_2=0$. Comparing the other two rows gives only the first on $K_0$, only the second on $K_1$, or equal rows on $K_3$. If the second vanishes then $u=x_1=0$. Only the first gives $K_0$, only the third gives $K_2$ by invertibility of $A$, and equality gives $K_4$. For just the last two rows equal and nonzero, the first must vanish, forcing $u=Av=Bv$, hence $u=v=0$ and then equality forces zero. For three equal rows the last two give $u=v$ by their first entries and the first two give $Bv=0$ by their third entries. Again this yields zero. This exhausts the seven forms and proves (1). $\square$

## 2. Indices and chains

Call a configuration the five subspaces with their five functional labels. Allow changes of basis in $E$ and a common invertible change on $V$ carrying the five functional labels to themselves in some order, transporting the subspaces in the corresponding order. For each $d\ge2$ put $K=\mathbf F_{2^d}$ and choose a generator $\alpha$ of $K$ over $k$. Start with $W=K$ and multiplication by $\alpha,\beta$, where $\beta\in K\setminus\{0,1,\alpha\}$. Select one representative per configuration isomorphism class from this list. Use $a$ to denote an index of this selection, with degree $d(a)$.

There are at least $\lceil(2^d-3)/8\rceil$ such indices of degree $d$. Indeed a map preserving all labels takes the three axes to themselves, and the diagonal forces the three component maps to be the same. The fifth condition then requires simultaneous intertwining of both operators. Commuting with multiplication by $\alpha$ makes the map $K$-linear, so two distinct $\beta$ cannot give a label-preserving isomorphism. The order of the group preserving the label set is eight. The two missing nonzero forms are $f_1+f_2,f_0+f_1+f_2$. They are independent. One can exchange them and one has four choices for a third basis image off their span. This proves the bound by orbit size.

For a height $h>0$ use the same slot over the $k$-space
$$
        W_h=K[t]/(t^h),\qquad A=\alpha,\quad B=\beta+t
$$
acting by multiplication. All five invertibility conditions persist by taking residues. Fix any nonzero $k$-linear functional on $K$ for each index and use it on the coefficient of $t^{h-1}$ to define $\lambda_h$. For a finitely supported function $\mathbf h$ from indices to nonnegative integers let $D_{\mathbf h}$ have the plain plane and one such slot per positive height. The subset notation $D_S$ uses height one on $S$ and zero elsewhere. Empty support gives $P_2$.

**Order theorem.** If $\mathbf h\le\mathbf h'$ coordinatewise there is a deterministic polynomial-time many-one reduction $D_{\mathbf h}\le D_{\mathbf h'}$. The condition is necessary in the affine model even with disjunction. For nonempty support a round trip in that model requires an intermediate slot of dimension at least
$$
                        \max_a 3d(a)\mathbf h(a).
$$

**Forward proof.** For $h\le s$ inject $W_h$ into $W_s$ by multiplication by $t^{s-h}$, on all three coordinates. This intertwines both operators, pulls back each subspace exactly, and preserves the stated coefficient functional. The distinguished map is therefore preserved and (1) shows equality of all corrections. Give the new slots trivial zero profiles. Repeated independent slots of one index can also be combined at their maximum height by adding the embedded lists of bits on disjoint copies of the systems. Conversely use one slot of largest height and zero profiles in the others. For the upper bound $P_3$ combine the offsets and independent correction copies directly. $\square$

## 3. Maps forced by the tests

We give the converse for nonempty source and target first. Take a branch accepting the zero singleton profiles. By [Affine comparison, §3](AffineComparison.md) it has zero final slack and offset $MF$ for an invertible $M:V\to V$. Every relative occurrence $C:E_i\to E'_j$ satisfies
$$
           \mathcal P'_j C v\subseteq M\mathcal P_i v,\qquad
           \sum_{j,C} L'_j C=M L_i .                                            \tag{2}
$$
The sum is over relative occurrences from slot $i$. A plain slot cannot feed a five-subspace slot nontrivially, by (1) since a plane cannot fit in a line. For plain to plain the map on vectors in $V$ must equal zero or $M$ on the source subspace. Indeed it sends every $v$ into $kMv$, and one uses sums of basis vectors. It follows that $MU=U$, hence $f_0M=f_0$.

Fix a source slot of height $h$ and degree $d$. Restrict (2) to the second axis on $t^{h-1}K$ and apply $f_0$. The right side is nonzero there and the plane contributes nothing. Some occurrence into a five-subspace slot must therefore be nonzero on that layer.

The dual action $f\mapsto fM^{-1}$ sends each of the five source labels to a target form. By (1), $C$ sends $K_i$ into the correspondingly labeled target subspace, or kills $K_i$ if that label is missing. If even one $K_i$ is killed then $C=0$. Indeed take three other indices. In the relation expressing an element of the killed subspace in their direct sum, each component ranges over its full subspace, by complementarity of any three and equality of dimensions. The three images are independent as subspaces whenever present. Thus all three restrictions vanish, proving the assertion. A nonzero map therefore permutes the five labels.

For such a map its kernel in the source is $D^3$ for some $A,B$-invariant subspace $D\le W_h$. In the target take the images' three prescribed axes in label order, namely the three subspaces assigned to the source axes. They form a direct sum. Normalize the fourth prescribed subspace to the diagonal by identifying each axis with it by projection. Every projection is an isomorphism by complementarity. The first four conditions on $C$ now give three copies of a single map $P$. The fifth prescribed subspace is a graph over the first of these axes, so $Px=0$ forces $PAx=PBx=0$. This proves the kernel claim. The argument also works with the roles of two configurations interchanged when a map is invertible.

Since $A$ generates the scalar field $K$ and $B-\beta=t$, the subspace $D$ is an ideal of $K[t]/(t^h)$. Any nonzero ideal contains $t^{h-1}K$ by taking a lowest-order element and multiplying by powers of $t$ and units. Our selected occurrence is therefore injective.

Restrict $C$ to $(t^{h-1}K)^3$ in the source. In a target of height $s$ choose the greatest $l$ with this image contained in $(t^l W_s)^3$, and project modulo $(t^{l+1}W_s)^3$. This is a nonzero map between height-one configurations with the given label permutation. Each graph intersects the indicated layer in its graph on that layer, and reduction sends $\beta'+t$ to $\beta'$. The kernel argument shows that this map is injective. It is also surjective. Normalize instead the **source** using the three axes and diagonal prescribed by the inverse permutation. The image then consists of three copies of a common subspace in the native target coordinates. The fifth graph condition makes this subspace invariant under both target operators, hence under the target field, so it is the whole space. Thus the height-one configurations are isomorphic and by the representative choice have the same index. Injectivity of the original $C$ gives $h\le s$.

If the source has nonempty support and the target has empty support the rank-three singleton offset cannot factor through two bits, by the same kernel argument as for (2). This proves the necessity in all cases. For a round trip compose the branches by substitution. Each individual relative occurrence is a composition through one intermediate slot. The injective occurrence just proved has rank $3dh$, so some intermediate slot has at least that dimension. This works for every positive source index, proving the bound. $\square$

## 4. Comparison with four subspaces

The old family has a plain plane $U'$ and a plain line $ke$ outside it. In each further slot exactly four functional labels $g_i$ have nonzero exceptional subspaces, with any two of the four subspaces complementary. The four forms sum to zero and one is the annihilator of $U'$. Every nonzero vector gives a plane or the whole final space, as proved in [Four subspaces, §2](../TensorDeterminantComparisons/FourSubspaces.md).

No old member can map to a nonempty new one by affine mixing. Its two plain slots would have to send all their offset through the single new plain plane by (2), impossible for a spanning pair. This also excludes the full three-dimensional plain slot, so the new family is below $P_3$ strictly in this model. In fact no spanning family of plain slots can map to a nonempty new member.

Conversely suppose a nonempty new member maps to an old one. Again (2) forces $M U=U'$ because a whole plain plane cannot transfer through a line. For a new five-subspace slot, contributions through $U'$ vanish modulo $U'$. Contributions through $ke$ vanish identically. In fact $v=M^{-1}e$ has $f_0(v)=1$, so exactly three of the five forms are nonzero at $v$, one being $f_0$ and one in each of the pairs $\{f_1,f_3\},\{f_2,f_4\}$. The occurrence must kill all three corresponding subspaces by (2), and they span. Thus some nonzero occurrence into an old four-subspace slot is necessary.

If at least two of the five transported labels are missing in that slot, the occurrence kills their two subspaces. Each of the other three subspaces projects onto the full quotient by those two. Thus each has image equal to the entire image of the occurrence. This is impossible for a nonzero image because missing labels force zero and distinct old exceptional subspaces intersect trivially. So four transported labels must coincide with the four old ones. Their sum must be zero. But the sum of all five new forms is $f_0$, so the only way to have sum zero on four is to omit $f_0$. Its transport is the annihilator of $U'$, necessarily one of the four old labels. This contradiction proves the incomparability. $\square$

The construction uses both operators through their common invariant subspaces. The extra label, together with the choice of the plain plane, prevents the erasure of a single axis from turning these comparisons into the earlier four-subspace tests. The extension fields enter only in the fixed linear operations on binary signs.
