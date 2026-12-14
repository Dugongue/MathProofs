# Tensor powers, rank over extensions and returned catalysts

This note uses [Real](Real.md), Sections 1–4. The same tensor that makes real border rank hard retains its gap at every positive power. A second construction represents arbitrary rational polynomial systems over all characteristic-zero fields simultaneously. A common argument gives the precise cost of returning an auxiliary tensor in either construction.

## 1. Border rank at every power

For the tensors of Real, write $r$ for the number of slices. At **every** positive integer $a$, grouping corresponding factors, we have the following dichotomy.

* On yes instances the exact real rank of $T^{\otimes a}$ is $r^a$.
* On no instances even its real Euclidean border rank exceeds $r^a$.

In both cases its complex rank is $r^a$ and its real asymptotic rank is $r$. Indeed tensor the supplied Gaussian decomposition and take real parts. Each complex simple tensor gives at most four real simple tensors by expansion. Thus the real rank lies between $r^a$ and $4r^a$. Taking $a$-th roots proves the limit.

Here is the tangent argument. The slice space at power $a$ is $W^{\otimes a}$ of dimension $r^a$. Each matrix is symmetric and fixed under the interchange of its row and column indices in any one position. In a projective square chart write the matrix as $zz^{\mathsf T}$ with $z_{\alpha}=1$ for some word $\alpha$. The interchange in position $j$ gives
$$
 z_\beta=z_{\beta[j\gets\alpha_j]}\ z_{\alpha[j\gets\beta_j]} .
$$
Iteration gives $z=\bigotimes_j z^{(j)}$, with $z^{(j)}_k=z_{\alpha[j\gets k]}$. Fixing the other row and column letters at $\alpha$ shows $(z^{(j)})^2\in W$. These are identities on the chart, valid also over real dual numbers. A first-order variation comes entirely from first-order variations of the individual normalized points. Each vanishes on a no instance.

Thus there are $(\dim B)^a<r^a$ real projective points on a no instance and all have zero tangent. Section 1 of Real applies. Tensoring the real decomposition proves the yes case. For every fixed $a$ the array is still polynomial in the input, so real border rank is $\exists\mathbb R$-complete even on such powers at their flattening threshold.


## 2. One integer tensor for every field of characteristic zero

Let $X$ be any finite rational polynomial system, given even by arithmetic circuits. We construct in polynomial time an integer three-tensor $T$ with $r$ independent symmetric slices. For **every** characteristic-zero field $k$ and positive $a$,
$$
 \operatorname{rank}_k(T^{\otimes a})=r^a
 \quad\Longleftrightarrow\quad X(k)\ne\varnothing.
$$
The construction keeps a copy of the entire solution scheme times a split torus on an open part of the projective rank-one section. The border-rank conclusion of Section 1 is specific to the bounded construction.

Introduce variables for all arithmetic gates so equations are quadratic. Replace each equation $F_i=0$ by $s_i=0,\ s_i^2=F_i$ with its own fresh variable. This preserves the scheme since eliminating $s_i$ recovers the original equations. Let the resulting variables be $X_j$, including the $s_i$.

As in Real use $(t,u,v,z)$ with $tz_{ij}=u_i v_j$. At $t=1$ use two coordinates per variable on each side and impose
$$
 X_j=u_{j,+}^2-u_{j,-}^2=v_{j,+}^2-v_{j,-}^2.
$$
Here $X_j$ is only shorthand. Replace linear terms by the first difference. For $X_j X_k$ use the product of the first and second differences, replacing each square product by the corresponding $z^2$. Homogenize to degree two. There is no bound equation. Apply the construction of Real, Section 3.

The linearized space projects onto the entire first row even for an inconsistent system. Prescribe that row, put its $tz$ entries in the required $uv$ slots, and take all $uu$ and $vv$ entries zero. The linearized $s_i=0$ and matching equations hold. All $zz$ entries can be set to zero except for the unique positive-positive diagonal entry representing the first term of each $s_i^2$. Use it to satisfy the corresponding equation. These entries occur nowhere else.


Given a point, for either pair with prescribed difference of squares $x$, put
$$
 (u_+,u_-)=\tfrac12(\lambda+x/\lambda,\lambda-x/\lambda).
$$
Any nonzero $\lambda$ outside $\lambda^2=\pm x$ gives nonzero coordinates. Choose independently for every pair, possible over any infinite field. Interpolation gives exact rank $r$. In scheme terms on the open where each pair sum is invertible, the pair sum recovers $\lambda$ and the formula is its inverse, with one torus coordinate per pair. The chart identification is scheme-theoretic because the rank-one pivot equations eliminate every matrix entry and the intersection in Real is an equality of linear subspaces.

Conversely any rank-one basis of the power space must have a member with nonzero all-$t$ diagonal entry since that functional is nonzero there. Normalize at that entry. Restricting the other positions to the pivot gives a square in $W$ with $t=1$, recovering the solution. This proves the equivalence.

For instance, rational rank at the flattening bound in this class is many-one equivalent to Hilbert's tenth problem over $\mathbb Q$ by the reverse polynomial equations for the decomposition. One may even supply an optimal real decomposition over $\mathbb Q(\sqrt2)$. Before compiling, replace the input equations $F_i=0$ by
$$
 b^2=b,\qquad b F_i=0,\qquad y^2=2(1-b).
$$
Over the rationals $b=1$ is forced. Over the quadratic field take $b=0,y=\sqrt2$ and the original variables zero. To keep the witness short for circuit input, first convert the input to explicit quadratic equations and apply this switch to each equation including the gates. The switched equations have degree at most three, so their auxiliary products have polynomial bit length on this point. Each pair parameter can be chosen from $1,2,3$. Use the polynomial list of signed squares of Real and linear algebra over this fixed quadratic field. This corollary does not require a resolution of the rational decision problem.


## 3. Exact auxiliary dimensions

Let $\Delta_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i$. A restriction applies one linear map in each of the three grouped modes. For Section 2 over any characteristic-zero field, or the bounded construction over the reals, fix the field $k$ and let $d$ be the least finite extension degree giving a point on the normalized chart. For Section 2 it is exactly the least degree giving a point on $X$. For the bounded real construction over $\mathbb R$ it is one on yes instances and two on no instances.

For every $a>0$ the componentwise minimum of the three flattening ranks of a nonzero catalyst $C$ permitting
$$
 \Delta_r^{\otimes a}\otimes C\longrightarrow T^{\otimes a}\otimes C
$$
is $(d,d,d)$. One catalyst works for all powers. If no finite degree works there is no catalyst. The proof uses symmetric slices to extract commuting operators. It also explains why arbitrary operations mixing the power and catalyst indices give no advantage.

**Upper bound.** For Section 2 a point over a minimum extension $E$ supplies the rank decomposition there. For the bounded construction over the reals this follows from Section 4 of Real. Take the multiplication tensor in $E\otimes E^*\otimes E^*$, all three supports of dimension $d$ by the unit. Lift the three restriction matrices over $E$ by replacing each scalar with its multiplication matrix on the first mode and the transpose on the other two. Evaluating on two inputs shows that multiplication by scalars on the three factors acts on this tensor by multiplication by their product on the first. Summing the identities of the given restriction proves the desired conversion over $k$.

**Lower bound.** Let $P$ be the third slice space of $C$ and $s$ the minimum rank of a nonzero matrix in $P$. Reuse the returned catalyst to pass to a multiple $A\ge s^2$ of $a$. The first two maps take the block diagonal space of $r^A$ independent copies of $P$ onto $W^{\otimes A}\otimes P$. Indeed the third map gives containment of the target in the image, and dimensions agree. The map on these spaces is injective.


Let $P_0$ span the rank-$s$ members. Single-block generators of the copies of $P_0$ map to matrices of rank at most $s$, hence all their blocks belong to $P_0$. Intersecting with the target space and using dimensions gives precisely $W^{\otimes A}\otimes P_0$ as image. The all-$t$ diagonal block projects that space onto $P_0$. Choose a single-block generator whose image has this block nonzero. Its rank and the rank of that block are both $s$.

Compress every block by the same row and column maps making the pivot block $I_s$ via an invertible minor. Denote the compressed slice space of the catalyst by $P'$. Block elimination at the pivot shows that the compressed matrix has blocks
$$
 Z_{\alpha\beta}=R_\alpha Q_\beta,\qquad
 R_\alpha=Z_{\alpha o},\quad Q_\beta=Z_{o\beta},\quad o=(t,\ldots,t).
$$
All blocks are in $P'$. Slice symmetry in individual positions identifies $R_\alpha=Q_\alpha$, and full symmetry in the word indices shows the $R_\alpha$ commute. For a letter $i$ in position $j$ write $L_i^{(j)}=R_{o[j\gets i]}$. Swapping just this position between $\alpha$ and $o$ gives
$$
 R_\alpha=R_{\alpha[j\gets t]}L_{\alpha_j}^{(j)}.
$$
In a single position, the block column of the pivot on all other letters therefore gives commuting coordinates with $L_t^{(j)}=I_s$. The products $L_i^{(j)}L_h^{(j)}$ satisfy the linear defining equations of $W$. In particular the auxiliary coordinates vanish by the mixed equations, and the original quadrics hold by $W\cap\operatorname{Sym}^2(k\oplus D)=A_{\rm lin}$, the linearized space called $A$ in Real. Linear equations here apply entrywise to matrix blocks.


Let $V_j$ span products selecting a letter at each of the first $j$ positions. They lie in $P'$ by the swap formula and are increasing because the pivot letter acts as identity. Starting in dimension one, they must have $V_{j-1}=V_j$ for some $1\le j\le A$. Stability under multiplication at that position implies that $V_{j-1}$ contains the entire commutative unital algebra generated by the $L_i^{(j)}$. A simple quotient of the natural module of dimension $s$ over this algebra is a residue field. The coordinates reduce to a point there, so its degree is at least $d$. Thus $s\ge d$, and $\dim P\ge\dim P'\ge d$ by the contained algebra. The first two flattening ranks of $C$ are at least $s$ since they support a matrix of that rank. The third is $\dim P$, proving the claim.

For the bounded construction over $\mathbb R$ this also gives a fixed test for the complexity of cancellation. Every instance converts with the two-dimensional complex multiplication tensor returned intact, yet deciding if it can be cancelled at even one positive power is $\exists\mathbb R$-complete on this family.
