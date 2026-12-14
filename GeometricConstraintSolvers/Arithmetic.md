# Entire tensor restriction spaces over arbitrary rings

## The result

For a source list of matrices $S_1,\ldots,S_r$ and a target list $T_1,\ldots,T_r$, write $\mathcal W(S,T)$ for the affine scheme of triples $(A,B,C)$ with $A,B$ arbitrary linear maps on the two factor modules, $C\in\mathrm{GL}_r$, and

$$
 T_j=\sum_i C_{ij} A S_i B^{\mathsf t}.
$$

This is tensor restriction with one invertible mode, also called MMG. We keep the actual witnesses.

**Product theorem.** Over any commutative base ring $R$, let $X$ be any affine scheme of finite presentation. There are such lists with a natural isomorphism over $R$

$$
 \mathcal W(S,T)\simeq X\times\mathbb A^b\times
 \mathbb G_m^{a}\times\prod_{\nu}\mathrm{GL}_{n_\nu}.
 \tag{1}
$$

All source slices are outer products of zero-one vectors. Both lists are split independent, meaning the matrix of vectorized columns has a left inverse. All but one target slice are explicit outer products and the exception has a unit order-two minor and splits into two products. Thus over any field the target rank is between $r$ and $r+1$. The source, sizes and extra factors in (1) depend only on the presentation shape. The target entries are affine linear in the coefficients of a quadratic presentation. Arithmetic circuits give such presentations with polynomial overhead. All dimensions grow polynomially in the circuit presentation. The isomorphism commutes with every change of base, including nonreduced tests.

Compare [Shitov's reduction for tensor rank over integral domains](https://arxiv.org/abs/1611.01559). Here the invertible mode and prescribed shared vectors permit a description of the *whole scheme*. The distinction between MMG and ordinary tensor rank matters over rings.

## 1. A chart and a redundant set of equations

Give each circuit gate a variable and defining equation. This is a scheme isomorphism since the gate values are uniquely determined by substitution. Use an index $u$ representing one, and one index per variable. Duplicate each index once, including $u$. Let $I$ be the resulting index set, $k=|I|$, and write $i'$ for the involution interchanging copies. Use the following bilinear expressions $B_h(x,y)$ on two copies of $R^I$.

* Include $x_i y_u-x_u y_i$ for each $i\ne u$ and $(x_i-x_{i'})y_u$ for one representative of each pair.
* Replace constants, linear terms and quadratic monomials by their coefficients times $x_u y_u,x_i y_u,x_i y_j$, respectively, using original indices.
* **For every ordered pair** $(i,j)$ include $x_i y_j-x_{i'}y_{j'}$.

On the chart $x_u=y_u=1$ these equations represent exactly $X$. The last equations ensure that the simultaneous conditions $B_h(e_i,y)=0$ force $y=0$ for each fixed $i$, and similarly on the other side. This works even in characteristic two.

Let $J$ be a disjoint set of $m$ slack indices, one per expression. Use row basis $e$ and column basis $f$ on indices $\{0\}\sqcup I\sqcup J$, where $0$ is a new index. Let $E_{ij}=e_i\otimes f_j$. Define a split matrix submodule $K$ by

$$
 t=M_{00},\quad M_{u0}=M_{0u}=t,\quad M_{h0}=M_{0h}=0,\quad
 M_{hh}=-B_h[M]\quad(h\in J),
$$

where $B_h[M]=\sum_{ij} b_{hij} M_{ij}$ on the $I\times I$ block for $B_h=\sum b_{hij}x_i y_j$. All other entries are free. On $t=1$ the minors through $00$ require $M_{ij}=M_{i0}M_{0j}$ at every entry. Thus the outer products with $t=1$ are canonically $X$.

The matrix $D=E_{00}+E_{u0}+E_{0u}$ splits off the coordinate $t$ and equals $(e_0+e_u)\otimes f_0+e_0\otimes f_u$. A basis for $K_0=\ker t$ in $K$ consists of

* $E_{i0},E_{0i}$ for $i\in I\setminus\{u\}$,
* all units on $(I\sqcup J)^2$ touching a slack index except slack diagonal units,
* for $i,j\in I$, the products
$$
 P_{ij}=p_i\otimes\left(f_j-\sum_{h\in J}b_{hij} f_h\right),
 \qquad p_i=e_i+\sum_{h\in J}e_h .
$$

Indeed subtracting the $P_{ij}$ using the entries on $I^2$ leaves precisely the free units in the first two groups.

## 2. The lists

Use a common source on the left of rank $d=k+m$, identified in the target with $U_*=\langle e_i,e_h:i\in I,h\in J\rangle$, and a common source on the right of rank $k$, identified with $V_I=\langle f_j:j\in I\rangle$. Enlarge the target columns by a block $W$ of width $w=k+2$ and its rows by a block $L$ of height $\ell=d+2$. Add all units of $U_*\otimes W$ and $L\otimes V_I$ to the target basis. All blocks in the construction are disjoint unless explicitly identified.

Assign all target basis slices except $D$ to groups according to the following table. Slashes in the second column separate lists. Every vector in the first column is a label in the corresponding common source, on the side specified.

| Group | Assigned target products before adding private blocks |
|---|---|
| Left $e_i$, $i\in I$ | $E_{i0}$ if $i\ne u$ / $E_{ih}$ for all $h\in J$ / the row $e_i\otimes W$ |
| Left $e_h$, $h\in J$ | $E_{hj}$ for $j\in I$ / $E_{hg}$ for $g\in J\setminus\{h\}$ / the row $e_h\otimes W$ |
| Left $p_i$, $i\in I$ | $P_{ij}$ for all $j\in I$ |
| Right $f_j$, $j\in I$ | $E_{0j}$ if $j\ne u$ / the column $L\otimes f_j$ |

A row or column means its individual coordinate products. Number the groups starting at one. Let $N$ be the total number of preassigned products in the table. For group $\nu$ take $M_\nu=(N+1)\nu$. To every left label $v$ add a fresh column block $W_\nu$ of width $M_\nu$, assigning all products $v\otimes W_\nu$ to it. To every right label $v$ add a fresh row block $L_\nu$ of height $M_\nu$, assigning $L_\nu\otimes v$ to it. Let $n_\nu$ be the resulting group size. The target list is all assigned products and $D$, spanning a split direct sum $\mathcal H$ because each new label has a coordinate one in its own block.

For each left-group product use the common left label and a *separate private right basis vector* as source factors. For each right-group product use a separate private left basis vector and the common right label. For $D$ use two private basis vectors, one on each side. No private vector is used twice. This gives the promised split source. The sizes and labels are independent of the coefficients. Write $r=1+\sum n_\nu$.

## 3. The common maps are forced, even on nilpotents

Work over any commutative test algebra. The image products before the slice change must be a basis of $\mathcal H$, and this condition determines $C$ uniquely. Write $A_*,B_*$ for the common maps and $a_0',b_0'$ for the two vectors of the special product.

First work over a field. A functional supported on $W$ can be chosen nonzero and annihilating the images of $B_*$ and $b_0'$, since $w=k+2$. Right contraction therefore sends the span into $\operatorname{im} A_*$, and contracts $U_*\otimes W$ onto $U_*$. Dimension gives $\operatorname{im} A_*=U_*$. Contraction using $L$ gives $\operatorname{im} B_*=V_I$.

Over the test algebra these equalities hold in every residue field. Hence the projections of $A_*,B_*$ to $U_*,V_I$ are invertible, by their determinants. Their images are graphs. Let $P,Q$ project onto the complementary coordinate blocks along these graphs, acting identically on those complements. Under $P\otimes Q$ all group products die. Their span together with the special product maps onto a cyclic module generated by the projected special product. The $00$ entry of the projected $D$ is one modulo every maximal ideal, hence is a unit. Thus the projected special product has unit $00$ entry and the $00$ coordinate is injective on this cyclic module.

For $v\in U_*$ and a basis vector $w_0$ of $W$, the projected $v\otimes w_0$ has $00$ entry zero, so $P(v)\otimes w_0=0$. This proves $P(U_*)=0$. The same argument with $L$ gives $Q(V_I)=0$. The two common maps therefore have precisely the designated images over the test algebra itself.

We next prove that each label is preserved up to multiplication by a unit. Over every residue field, project the basis onto each private target block. For a left block its entries lie along its specified line. Only left groups can contribute since the right common vectors are in $V_I$ and the special product has unit $t$ and no private components. Indeed all group products have $t=0$, and all entries in row zero of the added column blocks and column zero of the added row blocks vanish. Thus the special factors have unit zero coordinates and their added coordinates vanish. These statements also hold over the full test ring.

Consequently each left label line has a preimage among the left labels, with exactly one such preimage by invertibility and pairwise distinctness over every field. Similarly on the right. A source group $\mu$ reaching block $\nu$ must satisfy $M_\mu+N\ge M_\nu$, forcing $\mu\ge\nu$. A permutation with these inequalities is the identity. To lift the label conclusion, localize at a maximal ideal. Some product from that same group has a unit private coordinate in its variable factor, by surjectivity modulo the maximal ideal. Since the corresponding column or row belongs to the prescribed target line, the common label image belongs to that line exactly, with unit multiplier. This holds at all maximal ideals and therefore globally. The coordinate labels make both maps diagonal. The $p_i$ labels force all left diagonal entries equal, as $J$ is nonempty. This leaves one left and $k$ right units.


## 4. The whole fibre

Absorb each common label multiplier into the corresponding private vectors. For a fixed label $v$, the allowed products in $\mathcal H$ with that fixed factor are exactly the span of its assigned group together with the following extras.

| Label | Extra products per source slice |
|---|---|
| Left $e_i,e_h$ | None |
| Left $p_i$ | $p_i\otimes W$ |
| Right $f_j$ | $E_{hj}$ for all $h\in J$ |

Here is the direct check. Other private target blocks contribute nothing because distinct same-side labels are independent as pairs over every ring, having an order-two unit minor, and opposite blocks lie outside the common image. For a fixed ordinary coordinate label all entries in the ordinary square must vanish by the redundant equations of Section 1, since the slack diagonal vanishes. The allowable zero and slack entries are now exactly those listed. For a slack label only its own diagonal and column zero need be suppressed in the original block. For $p_i$ its slack entries force column zero to vanish, and the slack diagonal determines every slack entry of the right factor from its ordinary entries, giving precisely the $P_{ij}$. In each case the fixed factor has a coordinate one, so the product determines the entire variable vector.

In the ordered basis with left coordinate groups first, the group products thus form a block triangular change of basis. The extra products live in the earlier coordinate groups. Each diagonal block is an arbitrary $n_\nu$ by $n_\nu$ matrix. The total list is a basis exactly when all diagonal blocks are invertible and the special $t$ is a unit. The extra parameters are free, of total number

$$
 b=w\sum_{\nu\text{ left }p_i}n_\nu
   +m\sum_{\nu\text{ right } f_j}n_\nu .
$$

The two zero coordinates of the special factors are arbitrary units. Divide the two factors by these units to obtain the normalized chart of Section 1, hence exactly a point of $X$. This gives (1) with $a=k+3$. Conversely all choices yield the private maps by dividing out the common multipliers, and the inverse basis matrix gives $C$. These are natural inverse constructions over arbitrary test algebras. They use only regular operations, including inversion on general linear groups. The proof includes base change where $X$ acquires new points or multiplicities. $\square$

The projection onto $X$ has an explicit section by taking zero and identity in the other factors. In particular existence, maps of witness sets induced by maps of input schemes via this projection and section, and lifting through any surjection with nilpotent kernel can all be used directly. For a given old witness the lifting obstruction is exactly that of its $X$ coordinate, since units and invertible matrices lift through nilpotent ideals. A map made by projection, then an input map, then the section acts as the corresponding map on the normalized sections. It need not preserve auxiliary coordinates on raw witnesses.

## 5. Arithmetic returns

**Exact counts.** For every finite commutative ring $A$ under the base, divide the number of restriction witnesses by

$$
 |A|^b |A^\times|^{k+3}\prod_\nu |\mathrm{GL}_{n_\nu}(A)|
$$

to recover $|X(A)|$. In a finite local ring with maximal ideal $\mathfrak m$ and residue field of size $q$, the general linear factor of size $s$ is $|\mathfrak m|^{s^2}\prod_{j=0}^{s-1}(q^s-q^j)$ by lifting arbitrary invertible residue matrices. Multiply across local factors in general. For instance the input $z^2=0$ gives one normalized witness over every finite field and $p^{\lfloor h/2\rfloor}$ over $\mathbb Z/p^h$. The normalized extension-field counts recover the entire Hasse–Weil zeta function through its defining exponential series.

Over any **fixed** nonzero finite commutative ring, counting the raw triples is $\#\mathrm P$-complete under polynomial-time metric reductions. Membership follows by guessing the entries in a unique encoding and verifying the equations and invertibility. Encode a Boolean circuit by idempotent inputs, multiplication for AND, subtraction from one for NOT, and output one. A local ring has only zero and one as idempotents. If the ring has $c$ local factors, the solution count is exactly the $c$th power of the number of satisfying assignments. Divide by the known factor above and take an exact integer root. The sizes of all counts in bits are polynomial. This proves hardness from counting satisfying assignments. The reduction can even use a fixed shape at a given size by using a universal circuit, with its programming bits supplied by equations setting designated variables to constants.

**All local tests can succeed on an undecidable family.** Start with a fixed integer polynomial system $F(t,z)=0$ whose solvable nonnegative integer parameters form a computably enumerable complete set, by the [Davis–Putnam–Robinson–Matiyasevich theorem and universal equations](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/universal-diophantine-equation/113EBF3D928DFC6011C52BECAE81A087), using four squares for nonnegative variables. Introduce a selector $e^2=e$ and impose

$$
 e F(t,z)=0,\qquad (1-e)(2v-1)(3v-1)=0 .
$$

Over $\mathbb Z$ the extra branch has no solution. Over every $\mathbb Z_p$, every field and every finite commutative ring this branch has a solution. In a local ring at least one of 2 and 3 is a unit, and a finite ring is a product of local rings. Thus (1) yields a fixed zero-one source and a single target pencil $T_0+tT_1$ with all these local and field witnesses for **every** input, while integral MMG along the pencil is computably enumerable complete. Insert the parameter only by a separate equation setting a variable equal to $t$, so only one target product needs to vary. All target ranks over fields are exactly the flattening bound, since the image of a list of $r$ products gives a decomposition. The two rings $\mathbb Z[1/2]$ and $\mathbb Z[1/3]$ already give MMG witnesses on a fixed Zariski open cover of $\operatorname{Spec}\mathbb Z$.

**Even a supplied optimal integral decomposition does not suffice.** In this same construction, after introducing the circuit variables add two unused free variables with distinct original indices $i,j$. This preserves all existence claims. For every parameter we can explicitly exhibit a length-$r$ decomposition of the target over $\mathbb Z$. In particular it is undecidable whether the shared maps exist even under this stronger promise.

Indeed take the two points on the extra branch with $v=1/2$ and $v=1/3$, all unused original variables zero for the moment, and the prescribed circuit values. Choose powers $d_1$ of 2 and $d_2$ of 3 clearing their respective gate and variable denominators. Choose $c_1,c_2\in\mathbb Z$ with $d_1^2c_2-d_2^2c_1=1$. At point $s\in\{1,2\}$ set the two free variables to $1/d_s,c_s/d_s$ respectively. No gate uses these variables, and the only new coordinates to duplicate are these values themselves. Multiply **each** factor of the normalized rank-one matrix by $d_s$, extending by zero in the added blocks. This gives integral products in $\mathcal H$ with coordinates $(t,M_{ij})=(d_s^2,c_s)$. Among the displayed basis only $D,P_{ij}$ contribute to those two coordinates. Replacing these two basis elements by the two products gives an integral basis by the determinant identity. The inverse basis change supplies the decomposition, which is optimal by the split flattening. The source too has rank $r$ by its displayed split list. The failure is entirely in imposing the source's shared factors over $\mathbb Z$.

**Conditional rational variant.** Assume the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ claimed in [Bhargava and Burungale, preprint](https://arxiv.org/abs/2611.16130). Impose that definition on every required integer variable of the first branch over $\mathbb Q$, and replace the extra equation's product by

$$
 (v^2-13)(v^2-17)(v^2-221).
$$

It has no rational root. It has real roots and a root in every $\mathbb Z_p$. For odd $p$ away from 13 and 17 this follows from the square classes of units and Hensel lifting. At 13 use $17\equiv 2^2$, at 17 use $13\equiv 8^2$, and at 2 use $17\equiv1\bmod 8$. Hence rational MMG on such a pencil would remain computably enumerable complete with all real, $p$-adic integral and finite-ring tests positive. For finite rings use their finite characteristic and reduction of the corresponding integral local roots followed by the Chinese remainder theorem. This paragraph alone uses the recent arithmetic preprint.

## 6. Classifying prime spectra

The following return works for *any* pair of fixed integral MMG lists, and indeed any fixed finite system of integral polynomial equations. It uses classical [Lang–Weil estimates](https://doi.org/10.2307/2372655) and Chebotarev. For related Frobenius methods see [Loughran and Smeets on local points in families](https://pure.manchester.ac.uk/ws/portalfiles/portal/47098561/Loughran_Smeets_Fibrations_with_few_rational_points.pdf).

There exist a finite Galois extension $E/\mathbb Q$ with group $G$ and a finite $G$-set $\Omega$ such that outside finitely many primes, simultaneously for every $f,h\ge 1$, the following are equivalent.

1. There is a witness over $\mathbb F_{p^f}$.
2. There is a witness over the ring of integers of the unramified extension of $\mathbb Q_p$ of degree $f$, or over its quotient modulo $p^h$.
3. $\operatorname{Frob}_p^f$ fixes a member of $\Omega$.

To prove this, take the reduced geometric generic fibre of the witness scheme. Remove from each irreducible component its singular locus and all intersections with the other components. Repeat on the reduced complement, which has smaller dimension. This gives finitely many disjoint smooth geometrically integral locally closed strata, permuted by Galois. They and their immersions are defined over one finite Galois field $E$. Use the set of those strata for $\Omega$. If the generic fibre is empty, only finitely many primes have any witnesses, by clearing denominators.

After removing finitely many primes, the strata over the localized ring of integers of $E$ are smooth with geometrically integral fibres, and remain disjoint and exhaustive on geometric points. Indeed one can spread the finite equations, open conditions and their Galois identities, then use openness of smoothness, generic geometric integrality of fibres and constructibility of the images of any remaining bad loci on the one-dimensional base. Use the original witness equations for the immersions, so the strata map into the original scheme even if it has nilpotents.

A residue point lies on a unique stratum, which must therefore be stabilized by the indicated Frobenius power. Conversely such a stratum descends to the unramified degree-$f$ integer ring by finite étale descent after passing to the compositum with a completion of $E$ at $p$. Indeed the corresponding cyclic subgroup is generated by that Frobenius power. The special fibre has a rational point by Lang–Weil for all sufficiently large $p$, uniformly in $f$ since the finitely many geometric presentations have bounded complexity. One may apply the estimate on a projective closure and subtract the lower-dimensional boundary, using the fixed ambient embedding. A zero-dimensional geometrically integral stratum gives one point directly. Smooth lifting yields an integral point. Reduction proves the remaining implications.

For fixed $f$ the prime density is therefore the fraction of $g\in G$ for which $g^f$ has a fixed point. Conversely **every finite $G$-set for every given finite Galois extension occurs** up to finitely many primes, simultaneously for all $f,h$. For each orbit $G/H$ take an integral primitive element of $E^H$ and its monic minimal polynomial. Use the product of these polynomials as a single zero equation, using 1 for the empty set. Repeated orbits only repeat factors and have no effect on existence. Away from the discriminants and ramification, the roots of each factor are permuted as $G/H$ and every residue root of that factor lifts. Apply (1). This classifies the possible prime spectra, with no assertion that all abstract finite groups occur over $\mathbb Q$.

For example $x^3=2$ gives density $2/3$ of successful primes, and success over $\mathbb F_{p^3}$ for all sufficiently large primes. The polynomial is Eisenstein at 2 with nonsquare discriminant $-108$, so the group is $S_3$ in its three-letter action. Four of the six elements fix a letter, and every cube of an element fixes one. For this example the target tensor rank itself detects the answer over fields. If the rank is $r$, the split flattening forces the $r$ outer products to form a basis of $\mathcal H$. At least one has nonzero $t$, and normalizing it recovers $X$ by Section 1. The converse follows from (1). More generally the same rank test holds over any nonzero commutative local ring because a generating list for the unit ideal contains a unit there, and a square matrix with a left inverse is invertible.
