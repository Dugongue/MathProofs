# Three simultaneous determinants with one hidden classical projection of arbitrary relative dimension

Fix a finite field $k$ of order $q$. Write an explicit three-tensor comparison as
$$
 T'(P x,Q y)=R\,T(x,y),\qquad T:X\times Y\longrightarrow Z .
 \tag{1}
$$
For a covariant tensor take duals in the first two modes and invert those determinant prescriptions. Any one of the three modes can serve as the distinguished role $X$, by changing conventions. The natural classical groups below are stable up to choice of form under inverse transpose.

Let $H\le\operatorname{GL}(X)$ be the projected source automorphism group for (1) **before** determinant restrictions. Thus each of its elements lifts, possibly in many ways and with different determinants on the two other spaces.

**Theorem.** Suppose that in some basis $H$ contains one of the following natural groups.

* The special linear group.
* The symplectic group of a perfect alternating form.
* In odd characteristic, the special orthogonal group of a perfect symmetric form.
* In characteristic two, the commutator subgroup of the orthogonal group of a quadratic form with perfect polar form.
* Over a square field, the special unitary group of a nonsingular Hermitian form for the involution of order two.

Then (1), with all three determinants prescribed simultaneously, reduces by a deterministic polynomial-time many-one reduction to one ordinary explicit three-tensor comparison over $k$. There is **no size restriction** relating the other modes to $X$. Neither the type, form nor any generator of $H$ is supplied.

All comparisons and final witnesses are over $k$. The promise is on a projection of the actual source group. An action on another space constructed from a mode, for example a hyperbolic action on the sum of that mode and its dual, does not imply the indicated containment. The result does not settle the unrestricted question.

## 1. The fixed-map tests

We use *Variable targets in quiver isomorphism by arithmetic branching programs*. The quiver in its opening example gives polynomial-size arithmetic branching programs for both of these tests in the entries of an arbitrary matrix $P$.

1. Does $P$ lift to a source automorphism?
2. Does $P$ give a comparison with the target realizing all three determinant prescriptions?

In each case require invertibility on $X$. In the second include the determinant test on $P$ itself. The other variables occur by treating the arrows $T(x,-)$ for basis vectors $x$ as fixed and the arrows $T'(P x,-)$ as variable. There is no need to choose $Q$ and $R$ separately. This is essential to keep their joint determinant profile.

The argument also works for ordinary bounded-order named systems on which these two fixed-map tests are available by such programs, for any specified simultaneous determinant conditions on the maps. For example one may have arbitrary many arrows between other named vertices, with the target arrows given by programs in $P$, provided the fixed-map comparison is exactly the resulting quiver problem. Here one may test a fixed number of products of vertex determinants together with $\det P$. The ordinary comparisons without prescriptions must form the usual groupoid of isomorphisms, allowing the pointed comparisons below. All programs and instances must be constructible in deterministic polynomial time.

Assume equal format. For $q=2$ there are no nontrivial determinants. Put $n=\dim X$. If $n<256$, test all $P$ directly by the second test, a bounded list for fixed $k$. Suppose $n\ge256$. Check first whether every elementary transvection on $X$ lifts, using the first test on the standard matrix units with all parameters. This decides whether $\operatorname{SL}(X)\le H$ by elimination. In this case use just one matrix $P$ of the prescribed determinant in the second test.

Indeed the special linear group is perfect, since each elementary matrix is a commutator using a third index. For the projection of the ordinary source group $\mathcal H$, we have
$$
 [\mathcal H,\mathcal H]\longrightarrow [H,H]\quad\text{surjectively}.
 \tag{2}
$$
Every map in that commutator subgroup has **all** determinants one. Any other matrix with the prescribed determinant differs on the right by an element of the special linear group and thus admits exactly the same determinant profile for its lifts.

From now on $H$ does not contain the special linear group. By the rank-one commutator argument of Section 2 of *Classical projections of tensor stabilizers without supplied forms*, $H$ preserves the relevant perfect alternating, symmetric or Hermitian form $B$ up to a scalar. For a quadratic group in characteristic two take the polar form. That overgroup argument uses only inclusion of the small root transformations in the promised groups, and has no bound on the auxiliary dimensions. In unitary type scalars for the Hermitian form are in the fixed field. A successful ordinary comparison transports the same geometry to the target. We will first recover normalized forms using positive ordinary comparisons and then produce a bounded list of possible $P$ using the resulting scalar entries.

This is a separate reduction from the direct recovery in *Recovering a hidden classical action by small changes of the labels*. It uses no search algorithm in subgroups of triangular matrices.

## 2. Choosing the geometry

Use the notation and short frames of Sections 2–3 of *Determinant comparison with a hidden classical form*. We give details of the interface since in even characteristic the same polar form may be used in two cases. An ordinary guard asks for comparison with given vector matches and no determinant tests.

In each branch guess a form template and two ordered independent eight-frames, one at either end. Use all frames lying in the span of at most twelve basis vectors at their respective ends, with arbitrary entries there. Write the frame as $(a_1,\ldots,a_4,b_1,\ldots,b_4)$.
 Require an ordinary cross comparison matching the pair $a_1,b_1$. Require self-comparisons at each endpoint on the whole frame for the following transformations.

* Use $\operatorname{diag}(M,M^{-*})$ for every elementary transvection $M$ of size four, where $*$ is transpose or conjugate transpose for the template.
* Use the upper shear with off-diagonal block $C$. Take $C=E_{11}$ for alternating odd type, $C=E_{12}-E_{21}$ for symmetric odd type and for alternating type in characteristic two, and $C=\gamma E_{11}$ with $\gamma\ne0$ of trace zero for Hermitian type.

For each ordered basis pair $e_i,e_j$ at each end require some self-comparison
$$
 (a_1,b_1,e_i,e_j)\longmapsto(a_1,b_1,u,v)
$$
for $u,v$ in that frame span. Index all these guards explicitly. Repeated indices are allowed.

On any branch meeting these demands the restriction of $B$ to the frame is nonzero, by the basis-pair demands. The listed frame transformations have characteristic-power order, so act on the restriction with similitude multiplier one. As in the cited short-frame proof, the diagonal block tests force zero diagonal Gram blocks and scalar off-diagonal blocks. Indeed each diagonal block vanishes by invariance under elementary transvections. The upper right block intertwines the actual and template transposed elementary groups. Parameter one forces it to be scalar, and arbitrary parameters then give equality of the involutions since this scalar cannot be zero. The shear forces the ratio of the lower left scalar to the upper right to be $-1$ in alternating odd type and $1$ otherwise. The restriction is thus a scalar $c\ne0$ times the template Gram matrix, normalized to have upper right identity. In Hermitian type $c$ is in the fixed field. As the pair is matched across, the scalar is the same for the form and its transport by that comparison.

Each successful basis-pair guard therefore gives the same value for $B(e_i,e_j)/c$, by evaluating the template on $u,v$. The matched pair forces multiplier one. These are our normalized matrices $D,D'$.

If an ordinary comparison exists, a branch of the appropriate type succeeds. Here is why the lower groups suffice without assuming the full isometry group. As in the short-frame argument, every isometry between two spaces of dimension at most eight extends first within a common perfect space of dimension at most 32 by Witt's lemma, then to an element of the derived isometry group by using an orthogonal isometric copy in the complement. An isometry $h$ on the first space times $h^{-1}$ on the copy is the commutator of the single $h$ with the swap. This derived group is contained in the promised lower group in every case. In quadratic type use isometries preserving the quadratic refinement.

A perfect coordinate subspace of dimension ten or eleven can be obtained by enlarging one or two coordinates at a time using the orthogonal projections to the complement of the current perfect subspace. The projected coordinates span, so a nonsingular vector or a pair forming a perfect plane is available. Such a subspace contains four hyperbolic planes by finite-field Witt decomposition. Choose these frames in the source form and its transported target form with pairing one. The preceding short isometries give all frame demands, including the cross guard after adjusting the target. Projecting $e_i,e_j$ away from the first plane leaves a space of dimension at most two which embeds into the remaining three planes. Indeed a perfect envelope has dimension at most four and splits into hyperbolic planes and a residual part of dimension at most two. A quadratic form on two coordinates written as $\sum x_iL_i(x)$ embeds by the graph of the linear forms $L_i$ into two hyperbolic planes. A Hermitian form embeds by the same argument using a matrix $L+L^*$ and trace surjectivity. Restoring the first-plane components yields the required basis-pair guards.

## 3. Deciding whether the polar form suffices

Only characteristic two needs this step. Suppose first that $H$ contains $O(Q)'$ for a quadratic refinement $Q$ of its perfect alternating form. We show
$$
 H\le\operatorname{GO}(Q)\quad\text{or}\quad
 \operatorname{Sp}(B)\le H .
 \tag{3}
$$
Here $'$ on a group denotes its derived group.

If some element fails to preserve $Q$ up to scalar, by conjugating and rescaling there is another refinement $Q_1$ with the same polar form and with $O(Q_1)'\le H$. We have $Q_1=Q+\ell^2$ for a nonzero linear form $\ell$ since the field is perfect. Choose nonzero $u$ totally singular for $Q$ in $\ker\ell$ with $B(u,-)$ not proportional to $\ell$, possible by intersecting a large totally singular subspace with $\ker\ell$. It is singular for both forms. For $v\in u^\perp$ the map
$$
 E_Q(u,v)x=x+B(v,x)u+B(u,x)v+Q(v)B(u,x)u
$$
lies in $O(Q)'$. Direct substitution proves preservation of $Q$, and multiplication adds the parameters $v$. Adding multiples of $u$ to $v$ does not change the map. Thus one may take $v$ in the complement of a hyperbolic pair starting at $u$. Conjugating by an isometry scaling $u$ by $t\ne0,1$ and its partner by $1/t$ replaces $v$ by $tv$. Taking commutators gives all parameters. The same holds for $Q_1$.

The product of the two transformations for the same $v$ is the transvection $I+\ell(v)^2u B(u,-)$. Thus $H$ contains all symplectic transvections on this line. By the short isometry argument this holds on every singular line. Every nonsingular vector is a sum of two singular vectors pairing nontrivially. Indeed choose a singular vector pairing nontrivially with it and subtract a suitable multiple. Singular vectors span since any vector in a Witt core can have its value canceled by adding a vector of a hyperbolic plane. Conjugating the transvections on one summand by a transvection on the other gives every remaining direction.

For completeness these transvections generate the symplectic group. They send any nonzero vector to any other by using the difference as direction when the pairing is nonzero, and an intermediate vector outside the two perpendicular hyperplanes otherwise. After matching the first vector in a hyperbolic pair, the same operation matches its partner while fixing the first vector. The two partners have pairing one with the fixed vector, so their difference is perpendicular to it. If an intermediate partner is needed, add a nonzero multiple of the fixed vector to the first partner when the partners pair to zero. Continue in the orthogonal complement. This proves (3).

Use the first fixed-map program on two distinct nonzero parameters of the transvection $I+t e_1D(e_1,-)$, where $D$ denotes the normalized polar pairing. If both lift, use the symplectic case. If either fails, use the quadratic case. This rule is exact on the promise. Each transvection has polar multiplier one and preserves a specified quadratic refinement only if $t Q(e_1)=1$ in the corresponding normalization, so at most one nonzero parameter works there. Both necessarily work in the symplectic case. These two acceptance bits are computed by programs in already determined entries, so both positive and negative values can be tested.

In the quadratic case the same basis guards also give the normalized values of $Q(e_i)$ at both ends. The frame transformations must preserve this refinement on the frame, since its multiplier is the polar multiplier. Invariance under the elementary diagonal block tests forces each pure frame vector to have quadratic value zero, by adding it to a different vector in the same totally isotropic half for the polar form. Thus the normalized quadratic form on the frame is exactly $\sum x_i y_i$. The successful basis guards now read its values on the images of each $e_i$. Together with $D$ these determine the entire quadratic form. Use this data **only** in branches required to have the quadratic outcome of the preceding two program tests. In particular all these scalar inputs are unique on the branches where this data is used.

## 4. Isometries by branching programs

We need an actual matrix mapping two based forms, with the extra requirement that its entries be available by arithmetic branching programs. A general polynomial-time classification procedure would not suffice here. We describe a construction with a bounded number of substitutions of polynomial-size programs.

All rank, solve and determinant operations below are those of Section 1 of *Variable targets in quiver isomorphism by arithmetic branching programs*. Finite-field tables of fixed arity use equality indicators. Permutations described by predicates and order statistics are also available. For example the number of earlier indices satisfying a predicate can be tracked by a layered path program with a polynomial range of states. At each step use the predicate bit on the increment edge and its complement on the other edge. Thus sorting indices into a fixed number of classes and pairing consecutive indices within a class uses polynomial-size programs, also when the characteristic is small.

Let $D$ be a nonsingular Gram matrix with $D^*=\epsilon D$, using transpose or conjugate transpose, and $\epsilon=1$ except in alternating odd type. Temporarily write the pairing as $B(x,y)=x^* D y$. For each $i$ let $w(i)$ be the first $j$ at which the rank of the northwest $i\times j$ rectangle exceeds the rank for $i-1$ rows. This increase stays one from then on since independence modulo earlier rows persists on more columns. Thus the rectangle ranks count $l\le i$ with $w(l)\le j$. The last-row counts equal $j$ by nonsingularity, proving $w$ is a permutation. Symmetry of ranks under transpose makes $w$ an involution, by taking successive differences of the counts.

Independently for all $i$ choose
$$
 f_i=e_i+\sum_{l<i}c_{il}e_l,\qquad
 B(f_i,e_j)=0\quad(j<w(i)).
$$
The systems are feasible by definition of the rank increase. Solve for the conjugated coefficients when needed. The $f_i$ form a basis and $B(f_i,f_j)=0$ if either $j<w(i)$ or $i<w(j)$. Order the indices as $i<w(i)$, then fixed indices, then $i>w(i)$. The Gram matrix takes the form
$$
 \begin{pmatrix}
 0&0&C\\
 0&D_0&F\\
 \epsilon C^*&\epsilon F^*&H_0
 \end{pmatrix},
$$
with $C$ invertible and $D_0$ invertible diagonal by the zero conditions and nonsingularity. In alternating type there are no fixed indices. Orthogonalize the last block against the middle by subtracting columns using $D_0^{-1}F$. Normalize $C$ to identity by a basis change on the last block. Adding columns of the first block times a matrix $L$ to the last changes the last diagonal block by $L^*+\epsilon L$.
 Choose $L$ entrywise to kill this block, solving off the diagonal in one triangular half. On the diagonal use trace surjectivity for Hermitian type, division by two for odd symmetric type and the zero diagonal in alternating type. This gives hyperbolic pairs and the diagonal middle part.

The following final basis changes involve only fixed-dimensional tables and the sorting just described.

* For alternating forms use the standard hyperbolic basis. For Hermitian forms diagonalize each plane separately and normalize every nonsingular entry to one by norm surjectivity.
* For odd symmetric forms diagonalize each plane and scale each diagonal coefficient to one or to a fixed nonsquare. A pair of nonsquares becomes two ones. Indeed every nonzero element is a sum of two squares by intersecting the set of squares with a translate of its negative, and the two vectors $(a,b),(-b,a)$ have equal squared norm $a^2+b^2$. Thus at most one nonsquare remains. Its presence is determined by the square class of the determinant.
* For even quadratic type evaluate the given quadratic refinement on each vector of the symplectic basis. This gives independent quadratic planes $a x^2+xy+b y^2$. Any isotropic plane is hyperbolic. An anisotropic plane can be normalized to $x^2+xy+c y^2$ by reciprocal rescaling and then changing $x$ by a multiple of $y$, where $c$ is a fixed element outside the image of $t^2+t$. Indeed the latter image has index two, and precisely the outside class yields anisotropy. Two copies of that plane give two hyperbolic planes, since the diagonal is a totally singular subspace of half dimension. Thus at most one anisotropic plane remains. These two outcomes differ, for instance, in their numbers of zeros. A hyperbolic plane has $2q-1$ zeros versus one in the anisotropic plane. Adding another hyperbolic plane to any space $V$ with $z$ zeros gives $qz+(q-1)|V|$ zeros, so the distinction persists.

All these operations have a bounded number of layers since each rank test and solve within one stage uses the original data of that stage. Parallel cases over intermediate dimensions and ranks increase size only polynomially. The resulting basis matrices and the equality test for the two normal forms are therefore available as claimed.

## 5. A bounded list modulo the second derived group

Let $K$ be the full isometry group of the geometry now selected, on the source. For a quadratic refinement in characteristic two use the full orthogonal group. We have $K'\le H$ in every case, so $K''\le [H,H]$ and (2) applies to its elements.

**Lemma.** In the normal basis from Section 4, choose any perfect coordinate subspace $U$ of dimension 32, using whole planes in paired cases. Every element of $K$ is equal modulo $K''$ to an isometry supported on $U$, acting as identity on $U^\perp$.

**Proof.** Decompose the ambient space orthogonally into nonsingular lines or perfect planes. The group $K$ is generated by transformations supported on perfect subspaces $W$ of dimension at most eight. Indeed align the images of the successive summands one at a time. Once the preceding summands agree, in their common complement the next two spaces span dimension at most four. Enclose this span in a perfect space of dimension at most eight and apply Witt's lemma there to match the whole indicated map. Such an envelope exists by adding partners to a basis of the radical of the restricted pairing. To see this, split off a perfect complement of the radical inside the span, then choose dual partners to the radical basis in the orthogonal complement of the split part. The resulting pairing is nonsingular. Use the polar pairing for quadratic spaces.

For $h$ supported on such a $W$, embed $W$ isometrically into $U$. Indeed $U$ contains at least fifteen hyperbolic planes and at most eight suffice by the graph embedding of a quadratic or Hermitian form, or by hyperbolic decomposition in alternating type. There is an isometry $g$ carrying $W$ to that copy, supported on a perfect envelope $E$ of $W$ and the copy of dimension at most 32. No disjointness from $U$ is required of $W$. Now $g h g^{-1}$ is supported on $U$.

Take orthogonal isometric copies of $E$ and $W$ **in the complement of $E$**, disjoint from one another. There is ample room since this complement has dimension at least 224, and 40 hyperbolic planes suffice. Extend $g$ by its inverse on the first copy and $h$ by its inverse on the second, identity on the remaining pieces in each case. Each modified transformation belongs to $K'$ by the swap commutator. Their commutator is $[g,h]$ because the auxiliary actions have disjoint supports outside $E$. Thus $ghg^{-1}$ agrees with $h$ modulo $K''$. Multiplying over generators proves the lemma. $\square$

## 6. The final comparison

For each nonzero scalar $\mu$ (in the fixed field for Hermitian type) seek a map $P_0$ pulling the target form back to $\mu$ times the source form. In even quadratic type use the quadratic forms themselves. Apply Section 4 to these two forms. When their normal forms agree, use the target basis matrix times the inverse source basis matrix. When they disagree omit this scalar, implemented by an equality bit.

All maps with this multiplier form the set $P_0 K$. The source basis obtained for the scaled form is equally suitable for the support lemma, since scaling does not change the isometry group. Enumerate all isometries $h$ of the indicated 32-dimensional block in this basis, extending by the identity and conjugating back to input coordinates. This list has constant size at fixed $k$ and can be formed by enumerating all block matrices and testing the isometry equations, including the quadratic values in even quadratic type. Use the second fixed-map program in Section 1 at $P=P_0 h$ for each candidate, retaining only those with the required form tests. Require at least one success.

These are enough candidates even if many isometries do not lift. In fact a prescribed comparison has some multiplier because any two ordinary comparisons differ by a source automorphism. It has $X$ map $P_0 h u$ with $u\in K''$ by the lemma. By (2) we can precompose by a lift of $u^{-1}$ with all determinants one. This gives an actual joint solution at one of the tested $P$. Conversely a successful second fixed-map test supplies exactly a comparison with the required determinants.

For precision on the reduction, use the guarded arithmetic construction in Section 1 of *Determinant comparison with a hidden classical form*. Branches guess the frame type and the two frames and, for even polar type, also which outcome in Section 3 is to hold. In an active branch require every mandatory ordinary test of Section 2, and at least one ordinary success for each basis pair. The arithmetic inputs for $D,D'$ are now unique, so both fixed-map tests distinguishing the even outcomes have forced values. Require these values to give the guessed outcome. Use the potentially ambiguous quadratic inputs only in the branch requiring the non-symplectic outcome, where the proof of Section 3 makes them unique on any passing branch.

More explicitly, one activity variable per branch is summed to one over $k$. All path programs start with their branch activity instead of one, thus delivering their outputs times this activity. Substitution of programs is performed **before** applying this rule. A multiplication by an input with candidate values $c_j$ uses $x=\sum_j x_j$ and replaces $x$ by $\sum_j c_j x_j$, with $x_j$ forced to vanish unless guard $j$ succeeds. The same splits on the activity itself require a nonempty list of successes. Mandatory guards directly force zero activity on failure. Require each acceptance bit times the activity to equal the activity. On an inactive branch all variables may be zero. On any active branch the polar entries are forced first by the mandatory guards, then the quadratic entries if used, so the tests above apply without any assumption about simultaneous witnesses for the individual guards.

All inputs to these circuits other than the guarded entries are constants or entries supplied by earlier polynomial-size programs with bounded substitution depth. The construction uses only polynomially many branches. Guards and additive constraints pack into an ordinary comparison of named bounded-order data by the coordinate-algebra construction in the cited hidden-form result. Packing this by *One three-tensor carrying three arbitrary determinant characters* with weights zero gives the claimed single ordinary three-tensor comparison. Any cases decided during preprocessing can be represented by fixed positive or negative pairs. This proves the theorem.
