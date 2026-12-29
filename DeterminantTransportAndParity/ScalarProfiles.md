# Three simultaneous determinant characters up to the scalar actions

Fix any field $K$. Consider a bounded-order system of explicit tensors with named based spaces, as in [the cubic and balanced constructions](../DeterminantCharacterReductions/Markers-v2.md). Given three determinant characters
$$
 \chi_i(g)=\prod_j(\det g_j)^{w_{ij}}
 \qquad(i=1,2,3),
$$
choose arbitrary positive integers $r_1,r_2,r_3$.

**Theorem.** There is a deterministic construction of concise covariant three-tensors with side lengths $Lr_1,Lr_2,Lr_3$ whose transporter determinant triples are exactly
$$
 \left\{
 \big(t_i^{Lr_i}\chi_i(g)\big)_{i=1}^3:
 g\text{ a single system comparison},\
 t_i\in K^\times,\ t_1t_2t_3=1
 \right\}.
 \tag{1}
$$
Every system comparison lifts, and every output comparison yields the indicated data over $K$. All sizes, including $L$, are polynomial in the explicit input length, $\sum_{ij}|w_{ij}|$ and $\sum_i r_i$. In fact the same construction works for every sufficiently large $L$ divisible by an explicit polynomially bounded even integer.

This is exact up to the ambiguity forced by scalar transformations, since the triples $(t_i I)$ with product of the $t_i$ equal to one preserve every tensor. In particular, when those scalar actions have determinant one the construction records all three characters exactly. For a different construction specifically over finite fields see [the three-character algebra](../DeterminantCharacterReductions/ThreeCharacters.md).

We use a rectangular family of matrix subspaces for the extra coordinates. Each family has a very narrow range of nonzero ranks and a trivial simultaneous stabilizer after one coordinate is fixed. We include the proof, since both features matter for the determinant statement.

## 1. Centers, leaves and grouped markers

Use [Section 1 of the cubic construction](../DeterminantCharacterReductions/Markers-v2.md) with three ordered lists of arguments. Thus the data are trilinear terms in centers $x$, with at least one positive and one negative center per name in every list. Distinct occurrences have separate centers. Pair all opposite signs of one name in different lists by labeled evaluation pairings. Add at least two dual leaves for every center, in lists other than that center's list, with separate evaluation labels. Write $y$ for the leaves and $T(x)$ for the sum of the data terms. Every pairing $B_e(x,y)$ belongs to the missing list, namely the one not used by the pairing.

Choose the leaves so that on passing from a system comparison $g$ to the intended changes on centers and leaves the total determinant in list $i$ is $\chi_i(g)^{-1}$. This is possible for every name and list individually. A leaf inserted in list $i$ changes just that list's exponent of the relevant name, and either sign of the change is available from a center outside list $i$. The inversion here accounts for the convention that tensor comparisons are covariant while our argument changes are substitutions. Add a leaf of the fixed scalar name if necessary to make the total dimension $d$ of centers and leaves even. The scalar name acts as the identity by its multiplication tensor.

Take $k$ labels in each list, adding zero pairings. Its value will be specified later. For each label $e$ in list $i$ introduce a group of marker coordinates $z_e$ in that list. Choose an ordering $b,c$ of the other two lists, and positive integers $w,h$ depending on $e$, with $h\ge2$. The marker group has $w+2$ coordinates. For this label use private arguments $X=(X_1,\ldots,X_w)$ with $w$ vectors of length $h$ in list $b$ and one vector $Y$ of length $h$ in list $c$. Define
$$
 P_e(z_e,X,Y)
 =\sum_{j=1}^w z_{e,j} X_j^t Y
       + z_{e,w+1} X_1^t J Y
       + z_{e,w+2} X_1^t J^t Y ,
 \tag{2}
$$
where $J$ has ones just above the diagonal and zero elsewhere.

For every nonzero $z_e$ this pairing has rank either $h-1$ or $h$. If some identity coefficient at $j\ge2$ is nonzero, the corresponding block alone has full column rank. Otherwise the nonzero tridiagonal block has rank at least $h-1$, by taking the upper or lower shifted minor when an off-diagonal is nonzero. All the pairings together have zero common radical on either side.

Suppose a change of $X,Y$ fixes the pairing for every $z_e$. The $w$ identity blocks force the same inverse transpose of the $Y$ change in all $X$ blocks and no mixing. The $Y$ change then commutes with $J,J^t$, so is scalar. Indeed it preserves the first coordinate line, the kernel of $J$, and commutes with $J^t$, which generates the other basis vectors from the first. Thus fixing any one nonzero functional on $X$ forces both changes to be identity.

## 2. The tensor

Use the trilinear form
$$
 T(x)+\sum_e \left[z_{e,1} B_e(x,y)+ P_e(z_e,X_e,Y_e)\right]
       +\sum_e C_e+R(z).
 \tag{3}
$$
The extra terms are as follows.

* For the label $e$ of (2), choose a different label $f$ in its own list $i$ and a label $g$ in list $c$. Set
$$
 C_e=z_{f,1} z_{g,1}\ell_e(X_e),
$$
where $\ell_e$ is the first coordinate functional. In particular neither marker in this term is from group $e$.
* For every triple of labels, one per list, put exactly one product of three nonzero linear forms into $R$, one form on each of the three corresponding marker groups. For a given group of dimension $a$, let the choice of its form depend on the index of the label in the cyclically next list. Include each of the $a$ coordinate forms and their sum, and repeat any of these as necessary. This is possible if $k\ge a+1$ for every group.

Thus if a change preserving each marker group separately preserves $R$, it acts by a scalar on each group. Indeed the restriction to each triple of groups is a nonzero decomposable trilinear form. Equality of two such products forces proportionality on every factor. The coordinate lines in the dual are therefore invariant, and their sum vector also spans an invariant line. Finally the scalar products must equal one for all triples, so the scalars are constant in each list with product one across lists.

We use parameters satisfying the following requirements, verified in Section 5. In a given list the lengths $h$ for distinct labels differ by more than $d+2$. Across all labels the largest $h$ plus $d$ is less than twice the smallest $h-1$. Also the smallest $h-1$ exceeds $d$ plus twice the total dimension of all marker groups.

## 3. Recovering the marker groups

Take substitutions on the three argument lists carrying the target form to the source form. In each list the subspace with all marker coordinates zero is intrinsic. Indeed contraction by such a direction has rank at most $d$ plus twice the total marker dimension. The data terms give rank at most $d$ and all other terms have a marker row or column. A nonzero marker component already gives rank at least $h-1$ on its two private spaces. Write $E$ for the direct sum of the nonmarker subspaces.

On the marker quotient in a given list, consider the minimum contraction rank over all lifts of a quotient element, restricting both other lists to $E$. The terms $C_e$ vanish in this restriction. If exactly one group $e$ is active, the rank lies between $h-1$ and $h+d$, because the private block is separate from the remaining data. The intervals are disjoint in each list. If at least two groups are active then the rank is above all intervals, by the direct sum of the active private blocks. Thus each marker group is individually preserved on the quotient. No rank minimization is required by the construction. The substitutions have the form
$$
 (z,u)\longmapsto (Dz,Au+Sz),\qquad u\in E,
 \tag{4}
$$
where $D$ acts separately on the groups and all maps respect the three lists.

We give the details of the nonmarker subspaces because a group may now contain many coordinates. On setting $z=0$, the map $A$ compares $T$ with $T'$. In particular it preserves the radical $E_0$ of the full polarization on $E$, which contains all private arguments and leaves. For a label $e$, write $\mathcal Q_e$ for the span of the bilinear forms on $E$ obtained by taking the marker coefficients in group $e$ of (3) and polarizing the resulting quadratics. Comparing the polarized forms with one marker argument, one in $E_0$ and one in $E$, we see that $A$ identifies the spans $\mathcal Q_e$ on $E_0\times E$. The coefficients transform by the invertible group map $D_e$. The term involving $T'$ and a shift vanishes by the radical condition.

For the label $e$ of a leaf attached to center $p$ consider
$$
 L_e=E_0\cap\bigcap_{f\ne e}\ \bigcap_{Q\in\mathcal Q_f}
                     \operatorname{rad} Q ,
 \qquad
 I_e=\operatorname{span}\{Q(v,-):Q\in\mathcal Q_e,\ v\in L_e\}.
$$
All center projections of $L_e$ vanish since every center has another leaf. All other leaves vanish there, as do the private arguments outside $e$ by (2). Precisely the indicated leaf and the two private spaces of $e$ remain. Hence $I_e$ consists of the dual center space and private functionals of $e$. Intersecting $I_e$ with the analogous space for another leaf of the same center gives exactly its dual space. In particular every center projection is preserved by $A$.

The common kernel $E_*$ of the center projections consists of leaves and private spaces. The common radical on $E_*\times E_*$ of all $\mathcal Q_e$ is the leaf space $Y_{\rm leaf}$. Each individual leaf is recovered by the kernels of all other groups on $Y_{\rm leaf}\times E$. On $E_*/Y_{\rm leaf}$ taking all other radicals recovers the two private spaces for any one label $e$, individually since they lie in different lists. This proves all the stated subspace identifications before $D$ is known.

## 4. Eliminating shifts and reading determinants

Compare terms quadratic in $z$ and linear in $u$ after (4). First take a direction $u$ in the leaf space. For a leaf of label $e$ the sole target contribution for that leaf is evaluation of its image on the shifted center multiplied by the first coordinate of $D_e z_e$. The source has no such term on leaves. Since the coordinate is a nonzero linear form and the leaf map is onto, the center component of $Sz$ must vanish. This holds for every center.

Now take $u$ in one of the private spaces of label $e$. Its image under $A$ lies in that private space plus leaves. Contributions from leaves vanish by the preceding step. From (2) the shift terms linear in $u$ all involve a marker from group $e$. The only other possible terms are from $C_e$ on either side. By design they use no marker from group $e$, even after substitution. Therefore these two types of terms agree separately.

In particular the shift terms from (2) vanish. The shifted private argument in the opposite list depends only on the markers of that list, independently of $z_e$. Varying $z_e$ gives every form in the pencil, since $D_e$ is invertible. Their common radical on the opposite list is zero. Testing both sides thus kills both private shifts. This reasoning does not require the rectangular pencil to be square. It works with polynomial identities in independent variables over any field.

Only leaf components of $Sz$ can remain. Setting $u=0$ now gives $R(Dz)=R(z)$. By Section 2 the change $D$ is scalar on each list and the three scalars have product one. Divide the substitutions on their whole lists by those scalars, so that $D$ becomes the identity.

For these normalized comparisons the individual forms of each $\mathcal Q_e$ are preserved on $E\times E$, since the shift has no center component. Thus on the private quotient all the forms (2) are fixed separately. The already separated $C_e$ identities force preservation of $\ell_e$, hence both private quotient maps are identity by Section 1. On leaves the pairing identities give the inverse transpose of the associated center change. For a center-to-center pairing, leaves pair with nothing in its label. Pairing a center with arbitrary private arguments shows that the private components of its image contribute nothing in this label, by surjectivity on the private quotient. Thus the center pairings are preserved as well.

The center maps therefore give one original comparison $g$. The normalized determinants, using the preserved filtration with centers, private quotient and leaves, are $\chi_i(g)^{-1}$ on the argument lists. Conversely use the center and leaf maps from the prescribed $g$ with all other changes identity and no shifts. This gives a normalized comparison.

Return to covariant three-tensors by inverse transpose of the argument maps. Restoring the three scalar maps with product one gives exactly (1). The tensors are concise, since a direction killing the tensor would have no marker component and would lie in the common radical of all the pairing forms. The leaves test all center components, the centers then test all leaves and (2) tests all private components.

## 5. Exact side ratios

Choose $k$ even and at least eight, at least the number of pairing labels required in each list, and at least $4\max_i r_i+4$. In list $i$ take $k/2$ groups with ordering $b,c$ of the other two lists and $k/2$ with the reverse ordering. Among groups with a fixed ordering use
$$
 w=2r_b-1
$$
except on two of them, where the respective values are $1$ and $4r_b-3$. This preserves the sum of $w$ in that half of the list. All $w$ are positive and odd. The group dimensions $w+2$ are at most $k-1$. In each list reserve the two groups assigned $w=1$ by the exceptions, one for each ordering.

If every private length $h$ were $H$, the private contribution to the size of list $i$ would be exactly $2kH r_i$. Indeed each of the other two lists contributes $(k/2)(2r_i-1)H+(k/2)H$. To separate the ranks, increase the lengths of the nonreserved groups by distinct positive multiples of $d+3$, using the first $3(k-2)$ such multiples. Define $a_i$ to be the resulting excess above $2kH r_i$ in list $i$, including centers, leaves and markers. It is independent of $H$. Then $\sum_i a_i$ is even. The center and leaf total was made even, the number of marker groups is even and their dimensions odd, and each length increase contributes an even multiple to the sum since $w+1$ is even.

For each $i$ let $j,l$ denote the other indices and put
$$
 x_i=\frac{a_i-a_j-a_l}{2}.
$$
Change the two reserved lengths in list $i$ to $H+Y+x_i$ and $H-Y$. Here $Y$ exceeds ten times the sum of $d+3$, the largest earlier increase and $\sum_i |x_i|$. Since both reserved groups have $w=1$, their combined change contributes $x_i$ to each of the other two list dimensions and nothing to list $i$. Therefore the net correction to list $i$ is $x_j+x_l=-a_i$, as required.

Take $H$ larger than one hundred times the sum of $Y$, $d+3$ and the total marker dimension. The rank gaps and separation requirements in Section 2 hold, with all lengths positive. The choices up to these thresholds are polynomially bounded, and every larger $H$ works with $L=2kH$. Writing (3) now costs polynomial size as asserted.

## 6. Consequences and limitations

**Finite fields.** Choose $r_i=|K|-1$ for all three lists and reduce every weight modulo $|K|-1$. Then (1) is the exact three-character set with no further scalars. The sizes are polynomial in the field size and the system length.

**Torsion characters.** More generally suppose the group of roots of unity of $K$ is finite of order $m$, and the requested character values of every system comparison are roots of unity. Choose $r_i=m$. A determinant-one output comparison exists exactly when a system comparison has all three characters one. Indeed in (1) an element whose positive power is torsion must itself be torsion. Hence the powers $t_i^{Lr_i}$ that could correct a torsion triple are already one. This includes signs over the rationals.

**Preserving the side ratios of an input.** For an original three-tensor pair of dimensions $n_i>0$, take $\chi_i(g)=\det g_i$ and $r_i=n_i$. A determinant-one transporter of the original pair lifts. Conversely if the output has one, then (1) gives $t_i$ with product one such that $t_i^{Ln_i}\det g_i=1$. Multiplying $g_i$ by $t_i^L$ gives a special-linear transporter of the original pair without extracting any roots.

The construction retains the prescribed simultaneous characters up to exactly the central scalar action. It does not enforce their value in ordinary tensor isomorphism.
