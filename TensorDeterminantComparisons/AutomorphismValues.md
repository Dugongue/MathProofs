# When a prescribed automorphism value fits into a correction problem

This compares *Subspace coverage in determinant profiles* directly with the two-condition classification, the four-subspace family and the older plane arrangements. The tensor field $F$ is fixed. Sign or character coordinates are taken in $k=\mathbf F_p$ for $p\mid |F^\times|$ as in those notes.

Let $A_{r,1}$ ask if an automorphism profile $H\le k^r$ contains a specified nonzero $v$. This is equivalent to containing the line through $v$. Consider any target with $r$ total answer coordinates $V=k^r$, built from independent slots $E_i$ and $L_i\in\mathcal P_i\le\operatorname{Hom}(E_i,V)$ as in the two-condition classification. Require $\sum_i L_i(E_i)=V$. Thus one can set the offset to any constant using fixed marked lines.

Call a slot **exact on a copy of $V$** if it admits a map $J:V\to E_i$ with
$$
 \mathcal P_i J x=kx\qquad(x\in V).
 \tag{1}
$$
This does not require that its relative offset map be nonzero there. For example a slot carrying only a copy of the full stabilizer profile can meet (1).

**Theorem.** Let $r\ge2$. Except at $(r,p)=(2,2)$, $A_{r,1}$ reduces to this target by affine profile processing exactly when a slot satisfies (1). For $(r,p)=(2,2)$ the criterion is that at least two distinct lines occur among the one-dimensional spaces $\mathcal P_i y$.

All sufficiency statements are tensor many-one reductions. Necessity even allows a finite disjunction of affine branches. In each branch target profiles are fixed offsets plus independent linear images of copies of $H$ and fixed slack spaces. The branches use no other information about the source. This restriction is essential to the converse.

## 1. The offset forces an isomorphism

Choose a branch accepting $H=kv$. It tests, for a constant $z$ and slack $U$,
$$
 z\in U+\sum_{i,j}\mathcal P_i B_{ij} H,
$$
where $B_{ij}$ are the maps from individual copies of the input into slot $i$. Each branch must reject all negative profiles. In $V/U$ write the image of $z$ as $Bv$ where $B$ is a sum of projected maps from $\mathcal P_i B_{ij}$. This is possible by the acceptance at the line. The image of $z$ is nonzero because $H=0$ fails.

The map $B$ must be injective. Otherwise take nonzero $w$ in its kernel. The line through $v+w$ passes by the very same linear combination and does not contain $v$. Thus $U=0$ and $B$ is invertible. Let $\mathcal R$ be the span of the maps in all $\mathcal P_i B_{ij}$. In particular $B\in\mathcal R$ and $z=Bv$.

Every hyperplane $H$ missing $v$ must fail. Hence $\mathcal R H$ contains $BH$ but cannot be larger, or it would be $V$. It follows that every member of $\mathcal R B^{-1}$ preserves every hyperplane missing $z$.

## 2. The exception in dimension two

Choose a basis of dual vectors each taking value one at $z$, by adding a single such vector to the members of a basis of its complementary space of forms vanishing at $z$. For each endomorphism in $\mathcal R B^{-1}$ these basis vectors are eigenvectors of the dual. In odd characteristic any sum of two is again an eigenvector since its value is two, so all eigenvalues coincide. In characteristic two and dimension at least three use sums of three distinct basis vectors instead, with the same conclusion. Thus except in the stated case all members are scalar.

Since $B$ belongs to the sum, at least one $\mathcal P_i B_{ij}B^{-1}$ is nonzero and therefore exactly the scalar maps. This proves necessity of (1). Conversely feed the given self-comparison through $J$ and choose the total offset to be $v$. Its corrected direction is precisely $H$ by (1).

In the exceptional case every member of $\mathcal R B^{-1}$ still preserves the two distinct lines missing $z$. On each of these lines some individual occurrence acts nontrivially because the span contains the identity. The corresponding image $\mathcal P_i y$ is therefore precisely that line, proving necessity. Conversely choose a basis $u_1,u_2$ on the two available output lines, and choose source coordinates with $v=(1,1)$. Use independent self-copies mapped by the first coordinate times a vector giving the first line and by the second coordinate times a vector giving the second line. Put the total offset at $u_1+u_2$. Acceptance means both projections of $H$ are nonzero. A binary subspace of the plane has that property exactly when it contains $(1,1)$. This proves sufficiency. All these substitutions work also when both maps feed the same slot, by summing independent profile copies there.

## 3. Consequences for the other intervals

* In the two-condition table for $p=2$ the test $A_{2,1}$ fits exactly in the rows with $|D|\ge2$, regardless of the active lines or the ideal. This gives the comparison with all fifteen types in one step.
* For odd $p$ it fits exactly when $b=2$ in that classification. A scalar input slot cannot provide an injective $J$. In a shift block of size $n>2$, images of any three distinct projective directions under such a $J$ would be on three independent lines by the Vandermonde property. That is impossible for a map from the plane. Size two works even for zero distinguished offset. The normal-form reductions are affine in both directions, so the conclusion applies before decomposition as well.
* Over $\mathbf F_3$ the direction test $A_{3,1}$ does not reduce in this model to **any** of the four-subspace family, to any spanning arrangement of proper planes and lines, or to the cross-mode correction U2. The first family's nonplain slots have no one-dimensional corrections on nonzero vectors. Plain proper slots have dimension less than three. In U2 an injective map into the single three-dimensional slot would be onto, but vectors outside its specified plane generate two-dimensional corrections. In each case (1) fails.
* Conversely these relative tests cannot be expressed by affine direction-only processing of their input profiles. The direction-only target can depend on source directions and fixed slack but cannot see an offset change between two singleton profiles. Thus $A_{3,1}$ is incomparable with each of the indicated relative candidates in that model.
* The full $P_3$ comparison accepts $A_{3,1}$ by the self-comparison with the prescribed shift. The line coverage problem $W_{2,1}$ on relative profiles reduces to $P_1\wedge A_{2,1}$ by *Subspace coverage in determinant profiles*. It therefore reduces by actual tensor reductions to $P_1\wedge P_2$ and to every four-subspace comparison. These arrows use independent comparisons, so they do not require resolving the joint direction test $A_{3,1}$.

All failures above are for the stated operations on profiles. No lower bound on arbitrary algorithms inspecting tensor entries is claimed.
