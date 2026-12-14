# When tensor rank can exceed a flattening rank by only one

Research note. The rational undecidability statements use the external arithmetic input specified in §6. Priority and independent review remain open.

## 1. The question and the answer

Given independent matrices $M_1,\ldots,M_r$ over a field $k$, does their span have a basis of rank-one matrices? Equivalently, for the order-three tensor with these slices, is tensor rank equal to the third flattening rank? This was the unresolved SPAN-R1 question in our tensor restriction notes. MMG asks whether one tensor can be obtained from another using two arbitrary linear maps and an invertible change of slice coordinates. Permuting modes gives GMM.

**Theorem A.** From any polynomial system one can construct in polynomial time a tensor $T$ with the following properties over every field to which its coefficients specialize.

* Its third flattening rank is a known $r$. In the supplied list of independent slices, $r-1$ are explicit outer products and the last has rank two.
* Its rank is $r$ if the system has a solution in the field, and $r+1$ otherwise.
* The rank-one points outside a specified hyperplane, normalized to have one entry equal to one, form the original affine solution scheme. Every decomposition of length $r$ yields a solution.

**Theorem B.** Over any integral domain, polynomial feasibility reduces to MMG with a source whose slices are rank-one zero-one matrices. The source depends only on the sizes of the normalized system. The converse reduction is polynomial as well. Over the integers this gives unconditional undecidability even for a fixed source and an affine pencil of targets.

**Theorem C.** Rational polynomial feasibility reduces to the same two consecutive possibilities for **integral** tensor rank, with the same slice promise. It also reduces to testing either generation by integral rank-one elements or existence of an integral rank-one basis in a saturated matrix lattice.

Tensor rank over a ring is the minimum number of decomposable summands with factors over that ring. A matrix lattice is saturated if the ambient free abelian group modulo it has no torsion.

## 2. A linear section of the Segre variety with a controlled hyperplane

Reduce to degree at most two, giving every intermediate arithmetic operation its own variable and equation. Powers use repeated squaring. The new variables are uniquely determined by the old ones, also over rings. Write $n$ for the resulting number of variables. Use two copies of the variables, with ordinary index set $I=\{u,1,\ldots,n\}$, in which $u$ denotes a unit coordinate. Make bilinear forms $B_1,\ldots,B_m$ as follows.

1. Include $x_i y_u-x_u y_i$ for all $i=1,\ldots,n$.
2. In each quadratic equation replace $1,z_i,z_i z_j$ by $x_u y_u,x_i y_u,x_i y_j$, respectively.

Write $B_h(x,y)=\sum b_{hij}x_i y_j$ and let $B_h[M]$ be the corresponding linear functional on the ordinary block of a matrix. Adjoin a distinguished index $0$ and a separate set $S=\{s_1,\ldots,s_m\}$ on both sides. Define $K$ by the homogeneous linear equations

$$
 t=M_{00},\qquad M_{u0}=M_{0u}=t,\qquad
 M_{s_h0}=M_{0s_h}=0,\qquad
 M_{s_hs_h}=-B_h[M].
$$

All other entries are free. This is a split free submodule, and its rank stays constant after any change of coefficients. Put $K_0=\ker(t|_K)$. The special slice
$D=E_{00}+E_{u0}+E_{0u}$ splits $K=K_0\oplus R D$. Its $0,u$ minor has determinant $-1$, and it is the sum of two outer products.

**Affine chart.** On the section of the rank-at-most-one locus by $K$ and $t=1$, the minors through $00$ give $M_{ij}=M_{i0}M_{0j}$ for every pair. Thus $M$ is the outer product of two vectors with distinguished and unit coordinates one and slack coordinates zero. The tie equations identify the variable lists and the remaining equations are exactly the input. Conversely each solution gives this matrix. These substitutions are inverse polynomial maps over every commutative coefficient ring. Projectively this is the standard open chart $t\ne0$ of a linear section of the Segre variety.

**The hyperplane at infinity.** A basis of $K_0$ consisting of outer products is as follows.

* Use the units $E_{i0},E_{0i}$ for $1\le i\le n$.
* Use every unit in $(I\cup S)^2$ involving a slack index except for the slack diagonal.
* For each $(i,j)\in I^2$ use
$$
 P_{ij}=\left(e_i+\sum_h e_{s_h}\right)
 \left(e_j-\sum_h b_{hij}e_{s_h}\right)^{\!T}.
$$

The ordinary block of $P_{ij}$ is $E_{ij}$ and its slack diagonal is exactly the required one. Subtract these matrices with the coefficients of the ordinary block. Only the listed free units remain, with uniquely determined coefficients. This gives an integral basis without division. In particular
$r=1+2n+(n+1+m)^2-m$.

The affine chart retains all of the input. At infinity no input solution is necessary to span the entire hyperplane.

## 3. Returning to tensor rank

Use the displayed basis of $K_0$ followed by $D$ as slices. Flattening gives the lower bound $r$ and splitting $D$ gives $r+1$ as an upper bound. Over a field a length-$r$ decomposition expresses the slice list as a square matrix of combinations of $r$ outer products. Independence forces that matrix to be invertible, so the products form a basis of $K$. One has $t\ne0$. Dividing it by $t$ gives the desired solution by §2. Conversely a solution supplies a rank-one replacement for $D$ differing from it by an element of $K_0$, completing the basis. This proves Theorem A.

For MMG with source $\sum_{i=1}^r e_i\otimes e_i\otimes e_i$, the first two maps supply precisely the outer products, and the last map supplies the invertible matrix of combinations. This proves the field version with the unit tensor.

Over $\mathbb Z$ the same equivalence between rank $r$ and a rank-one **basis** holds for these slices. The columns obtained by vectorizing the slices have an integral left inverse because they form a basis of a split submodule. If the column matrix factors as $P C$ with $C$ square of size $r$, then $C$ also has an integral left inverse, hence determinant $\pm1$. But a basis whose $t$ values generate the unit ideal need not have any single $t$ value equal to a unit. We address two consequences of this issue below.

## 4. Forcing one integral witness by the two free maps

Let $U,V$ be the left and right coordinate modules in §2. Let $U_*,V_*$ omit coordinate zero, each of rank $d=n+1+m$. Adjoin new left and right coordinate modules $L,W$ each of rank $d+2$. Use as target slices the basis from §3 plus the coordinate units of the two new blocks in

$$
 \mathcal H=K\oplus(U_*\otimes W)\oplus(L\otimes V_*)
 \ \subseteq (U\oplus L)\otimes(V\oplus W).
$$

Assign all target slices except $D$ as follows.

* Assign the old basis of $K_0$ except the $E_{0i}$, and all units of $U_*\otimes W$, to a left group. Their left factors are fixed zero-one vectors in $U_*$.
* Assign the $E_{0i}$ and all units of $L\otimes V_*$ to a right group. Their right factors are fixed coordinate vectors in $V_*$.

For each left-group source slice use its fixed left factor in a common copy of $U_*$, paired with its own private right coordinate vector. For each right-group slice use its own private left coordinate vector paired with its fixed right factor in a common copy of $V_*$. For the special slice use one private coordinate vector on each side. All private coordinates are disjoint from the common ones. This specifies two source modules and a list of slices without using the coefficients of the equations.

If the input has a solution, include the two common modules by their coordinate maps and send the private vectors to the required factors, using the solution matrix in place of $D$. This list is a basis of $\mathcal H$, so an invertible slice change gives the target.

Conversely suppose the source reaches the target. Before the invertible slice change the image slices span exactly $\mathcal H$ over the domain $R$. Pass temporarily to its fraction field. The common modules map to subspaces $A,B$ of dimensions at most $d$. Write the distinguished image as $a\otimes b$. There is a nonzero functional on $W$ annihilating the projections of $B$ and $b$, since $\dim W=d+2$. Extend it by zero on $V$. Right contraction kills the right group and special slice and sends all remaining slices into $A$. Yet contraction of $U_*\otimes W$ gives all of $U_*$. Thus $A=U_*$ over the fraction field. Left contraction using $L$ likewise gives $B=V_*$.

Hence every group slice has $t=0$ already over $R$, by injectivity into the fraction field. Since the span over $R$ contains $D$, the special slice alone must have $t$ a unit. Project it onto $U\otimes V$ and divide by this unit. The result belongs to $K$, is an outer product and has $t=1$. Section 2 recovers an $R$-solution. In the opposite direction MMG is polynomial feasibility by adjoining an inverse to the slice change and writing out the tensor identity. This proves Theorem B.

## 5. Two coprime denominators for the unit tensor over the integers

We give a different construction for Theorem C. Start with a system over the rationals, clearing coefficients. Construct an auxiliary system $Y$ with the following two properties.

1. It always has a point with coordinates in $\mathbb Z[1/5]$.
2. It has a point with coordinates in $\mathbb Z_{(5)}$ (denominators prime to 5) exactly when the input has a rational point.

Use a selector $e^2=e$. In the branch $e=0$ require $5w=1$. In the branch $e=1$ require the homogenizations of the input equations with common denominator variable $q$ and numerator variables $p_i$, together with
$$
 qv=1+z^2.
$$
Multiply the first branch equation by $1-e$ and the second branch equations by $e$. Homogenization may be done after quadratizing the input first. Quadratize again after the branching.

The first property follows with unused variables zero. A point integral at 5 must use $e=1$, and $q\ne0$ because $-1$ has no rational square root. Conversely take integer numerators and a positive common denominator $q$ for a rational solution. Pick an integer $z$ with $z^2=-1\bmod 5^{\operatorname{ord}_5(q)}$. Start with 2 modulo 5 and lift one digit at a time using the invertible derivative $2z$, with no constraint at exponent zero. Then $v=(1+z^2)/q$ is integral at 5. All arithmetic gate values preserve the indicated rings.

Construct $K$ for $Y$ as before, then add one completely free row and column indexed by $f$. Add their coordinate units to the basis of $K_0$. This keeps the lattice split and increases the rank $r$ accordingly. The $t=1$ chart now has two additional free factor coordinates. Write $c=M_{ff}$. Among the prescribed hyperplane basis elements, only $E_{ff}$ has $c\ne0$.

If the original system has a rational solution, take the two points of $Y$ above. Clear denominators of their normalized vector factors on **each** side by $d_1$ and $d_2$ respectively, with $d_1$ a power of 5 and $d_2$ prime to 5. This gives integral outer products with $t_i=d_i^2$. The two added entries of the factors may be set to $1,c_i$ after clearing, independently for each product. Choose integers $c_i$ with
$$
 d_1^2 c_2 - d_2^2 c_1=1.
$$
Together with all hyperplane basis elements except $E_{ff}$, the two products form a lattice basis, by the displayed determinant on the quotient with coordinates $(t,c)$.

Conversely if integral rank-one elements generate the lattice, some such element has $5\nmid t$ since $D$ belongs to the lattice. Normalize by $t$ over $\mathbb Z_{(5)}$ and read off a point of $Y$ from the first row and column. This gives the rational solution. Thus generation, a rank-one basis and tensor rank $r$ are equivalent here. The rank in the negative case is $r+1$ by §3. This proves Theorem C.

## 6. Complexity, dependence on earlier results and scope

All constructions have polynomial dimensions and coefficient bit lengths. Even the larger MMG source can be written densely in polynomial time. For a fixed field in a standard effective presentation the reverse reduction for SPAN-R1 introduces outer-product factors and an invertible coefficient matrix, with polynomial equations for an inverse. Thus the field problems have the complexity of polynomial feasibility over the same field with the same allowed constants.

* For every fixed finite field the two decision problems are NP-complete. A basis or the tensor maps constitute polynomial certificates. Boolean circuit satisfiability embeds via $z(z-1)=0$, multiplication for AND and $1-z$ for NOT.
* Over the reals with rational input they are complete for the existential theory of the reals. Strict positivity is expressible by $x y^2=1$, weak positivity by $x=y^2$, and nonzero by $xy=1$ with existential auxiliary variables. Negations can be pushed to atoms. Boolean selectors impose conjunctions and disjunctions with polynomial overhead.
* Over the integers Theorem B and the Davis–Putnam–Robinson–Matiyasevich theorem give recursively enumerable complete MMG, unconditionally. Enumeration supplies the upper bound. Use a polynomial for a fixed recursively enumerable complete subset of the nonnegative integers, with four squares for nonnegative variables. Introduce the input parameter $a$ only through $z_a-a=0$ before making the quadratic system. Thus the source is fixed and the target has the form $T_0+aT_1$. Indeed the only variable coefficient of a bilinear equation occurs linearly in the right factor of $P_{uu}$.
* Over the rationals Theorem A gives equivalence to Hilbert's tenth problem over $\mathbb Q$ without any recent arithmetic input. Taking the Diophantine definition of $\mathbb Z$ in $\mathbb Q$ asserted in [Bhargava and Burungale, arXiv:2611.16130v2](https://arxiv.org/abs/2611.16130v2) as an external hypothesis gives recursively enumerable completeness, again for a fixed format and an affine pencil. Add the fixed definition for each integer variable of the universal polynomial, treating the parameter as above. Theorem C then gives the same conditional completeness for integral tensor rank at the flattening bound, integral rank-one generation and integral rank-one bases. These integral existence questions have enumerable certificates. For generation one may list finitely many products, their lattice coordinates and expressions of the lattice basis in them. The auxiliary system in §5 can also use a separate parameter variable with $z_a-a=0$ outside the branches.
* In the two consecutive rank constructions the negative case still admits a decomposition just one term longer. With the stated arithmetic hypothesis, no computable bound in the bit length of the instances can bound the least witness size on all positive rational instances. Such a bound would give a finite decision procedure. The same conclusion for the integral MMG instances in Theorem B is unconditional.

Theorem B does not by itself establish unconditional undecidability for **unit** sources over $\mathbb Z$. The common coordinate spaces there impose extra constraints.

## 7. Comparison and a small test

The basis equivalence in §3 appears in [Nakatsukasa, Soma and Uschmajew, Appendix A, Proposition 8](https://ora.ox.ac.uk/objects/uuid%3Af4079a45-2be7-4240-a5fb-3cb13a4b770f/files/mde60a8ab5c1844ade8f1d84ad1a9b916). See [Shitov, Theorem 2](https://arxiv.org/abs/1611.01559) for general tensor rank over integral domains, and [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338) for field complexity. A general rank threshold alone does not prove hardness at the flattening bound. Here the extra information is the explicit split hyperplane of outer products, the one-term gap and the integral constructions. The reductions are self-contained and no priority assertion is needed.

For $z^2=2$ one may use $B_1=x_1y_u-x_u y_1$ and $B_2=x_1y_1-2x_u y_u$. The resulting tensor has format $5\times5\times17$. It has rank 18 over $\mathbb Q$ and rank 17 over $\mathbb R$, $\mathbb F_2$ and $\mathbb F_7$. In characteristic two the chart also retains the nonreduced equation $z^2=0$. The companion checks enumerate small finite fields, test an integral two-denominator basis, and verify the shared-coordinate construction on an example. These checks supplement the proofs.
