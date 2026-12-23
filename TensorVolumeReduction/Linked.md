# An indecomposable family with exponential orbits and logarithmic quotient search

Fix $k=\mathbb F_q$, $r\ge 8$, $d=\lfloor r/2\rfloor$, $U=k^r$. Put
$$
 Y=\bigoplus_{j=0}^{d-1}\bigwedge^j U,\quad
 Z=\bigoplus_{j=1}^{d}\bigwedge^j U,\quad M=Y\oplus Z^\vee .
$$
Write $v_i=(y_i,z_i)\in M$ and $u_i$ for the degree-one part of $y_i$. On three copies of $M$ take the trilinear form
$$
 A(v_1,v_2,v_3)=\sum_{i\in\mathbb Z/3} z_{i+2}(u_i\wedge y_{i+1}).
$$
Indices are cyclic. Here the argument providing the first exterior factor in one term also provides the second factor in another term.

**Theorem.** The form is concise and admits no nontrivial direct sum decomposition, even geometrically. On each mode every stabilizer-invariant filtration needs a superpolynomial equivariant spanning set on some layer. Nevertheless, given any scrambled copy of this form and any target, deterministic polynomial time with ordinary TI decisions suffices for witnesses, generators and exact counts at all three prescribed determinants. Only the source is promised to belong to the family. No distinguished subspaces are supplied.

## Exposing the hidden quotients

Write $D_i=\{v_i:u_i=0\}$ and put $Y'=\bigoplus_{0\le j<d,\ j\ne1}\bigwedge^j U$. Thus $D_i=Y'_i\oplus Z_i^\vee$. The rank of contraction by a vector in $D_i$ is at most $2r$, since the two surviving terms each factor through an argument of dimension $r$ on one side. For $u_i\ne0$ restrict the other two arguments to $D_{i+1},D_{i+2}$. Only the displayed term starting at $i$ survives. Even its degree-two input gives rank $\binom{r-1}{2}>2r$ by taking $u_i$ as the first basis vector. This characterizes $D_i$ by rank over any extension.

Given a membership test for a subspace of codimension $r$, scan an ambient basis, keeping a list of independent representatives modulo the subspace. For each next basis vector subtract all combinations of the current representatives and test membership. A successful difference is recorded as a kernel vector. Otherwise append the basis vector as a new representative. The successful differences are independent by their last basis positions and span the subspace by dimension. This takes at most $q^r$ tests per basis vector. Here $q^r$ is polynomial in dense input length since $\dim M$ grows as $2^{\Theta(r)}$. The format determines $r$ by monotonicity. Ask ordinary TI first, so that the rank rule is valid on the target whenever it is needed.

With both other arguments restricted to $D$, the surviving map has the form
$$
 U_i\times D_{i+1}\times D_{i+2}\longrightarrow k,\qquad
                 (x,v,w)\longmapsto z_w(x\wedge y_v).
$$
The kernels in its last two arguments are respectively $K_{i+1}=Z_{i+1}^\vee$ and $L_{i+2}=Y'_{i+2}\oplus(\bigwedge^2 U)_{i+2}^\vee$. Indeed multiplication by all $x$ jointly detects $Y'$, and its products span every degree of $Z$ except two. Thus in every slot we recover $E_i=K_i\cap L_i=(\bigwedge^2 U)_i^\vee$. All spaces are intrinsic. A vector in the radical of a slot must belong to $D_i$, then to both kernels $K_i,L_i$, and finally vanish because the products of two degree-one arguments span degree two. This proves concision.

## Indecomposability

It suffices to rule out nontrivial centroid idempotents since any direct sum splitting supplies such projections. A centroid triple consists of endomorphisms whose three separate applications to the arguments of $A$ give the same form. Each preserves $D_i$ because it cannot increase contraction rank, as seen by moving the action to another argument. It then preserves the two restricted kernels and their intersection.

On the restricted map above pass to $M_i/D_i$, $D_{i+1}/K_{i+1}$ and $D_{i+2}/L_{i+2}$. These spaces give the concise exterior multiplication on $U,Y'$ and the dual of the product span. A centroid element acts there by a common scalar $a_i$. Indeed, in the equation $(a x)\wedge y=x\wedge p(y)$ use $y=1$ and compare degree one to see that $a$ is scalar, then use concision. With the third argument in $E_{i+2}$ the full form factors through the two degree-one quotients and is the pairing with $u_i\wedge u_{i+1}$. This forces $a_i=a_{i+1}$ and gives the same scalar on $E_{i+2}$. Consequently the common scalar acts on all graded pieces for $0\subset E_i\subset D_i\subset M_i$, since $D_i/E_i$ is the direct sum of the two indicated quotients under the natural projections. For an idempotent the scalar is zero or one. In the first case the idempotent is nilpotent and vanishes. In the second case apply this to its complement. The argument is unchanged over an algebraic closure.

## The search

Use the quotient and exact pins and the stabilizer-chain procedure in [Adaptive.md](Adaptive.md). First prescribe each of the three quotient maps on $M_i/D_i$ one basis vector at a time, with at most $q^r$ images per vector. These pins use that $D_i$ is already mapped onto its target, without requiring any pointwise action there. Compute all subspaces by the preceding tests.

To bundle quotient pins in an ordinary comparison, enlarge the mode by a rigid coordinate space with basis $e_j$ indexed by the pins, fixed by a forward shift and its first vector. For a common modulus $D$ mark the single subspace spanned by $D$ and all $(v_j,e_j)$ on one side, and its prescribed counterpart on the other. The two inclusions force the direct sum action. One can also use separate marks for the pins by the [packing argument](Branch.md#packing-the-named-data).

For any fixed feasible quotient maps, the remaining maps on $E_i$ are uniquely determined by the two degree-one inputs, since their products span degree two. Solve the linear equations from these restricted forms. On $D_i/E_i$ use the intrinsic direct sum description above. The maps on the two summands come from strict comparisons of the restricted multiplication maps with fixed label action. We explain how to recover them in scrambled coordinates.

For each restricted multiplication write the target of the products as the dual of its last argument. With the label map $g$ fixed, solve the linear system for $(P,Q)$ given by
$$
                  B(gx,Py)=Q A(x,y),
$$
where here $A,B$ denote the restricted product maps. Obtain the corresponding algebra of strict self-endomorphisms by setting $g=1$ and using the source on both sides. Its action on $Y'$ has a complete invariant flag. Indeed if $y$ is a basis wedge indexed by $I$, then $P y$ is killed by multiplication by every basis vector indexed by $I$. Thus it is supported on supersets of $I$. Likewise $Q$ takes any product basis wedge to a combination indexed by supersets, by writing that wedge as a product. These are triangular actions with no mixing inside a degree. The same is true in reverse order on the dual spaces by transposition. In particular the action on the last argument has a complete invariant flag for the **reverse** self-comparison equations as well.

Compute such flags on the source in the actual bases by successively finding one-dimensional simple submodules on the quotients, as in [Adaptive.md](Adaptive.md). For the forward map on the last argument use transposes of the solutions for the product-space map of the reverse system with label map $g^{-1}$. For each of the two arguments the resulting linear space of possible maps is a translate by composition of its self-endomorphism space. Indeed any one actual comparison identifies the linear systems by substitution, with no requirement to know that comparison. For the last argument this uses transposition after reversing the comparison. Thus the resulting spaces acting on a next flag vector have image of dimension at most one modulo the already mapped part of the flag. All computations use linear systems, and the flag choices on the source are independent of the target.

Recover these vector images on $D_i/E_i$ by the same successive quotient pins, refining by one coordinate at a time within the already mapped subspace. For these tests include $E_i$ in the modulus. After both summands are settled, refine to actual images in $D_i$ by removing $E_i$ one coordinate at a time. The map there is already known, so the corresponding subspaces on the two sides are known. Finally recover lifts of the first quotient images modulo successively smaller subspaces of $D_i$ in the same way. At each refinement the earlier images guarantee transport of the modulus. All guessed maps must pass ordinary TI tests on the original trilinear form with the accumulated pins. This accounts for the coupling between the restricted systems. The resulting sequence works on every feasible prefix, including the identity prefixes needed for stabilizer generators. The orbit products and determinant calculation of [Adaptive.md](Adaptive.md) give the stated counts and witnesses.

Finally the simultaneous natural action of $\mathrm{GL}(U)$ on $Y$ and contragredient action on $Z^\vee$ in all three modes preserves the form. Each mode is semisimple for this subgroup and contains $(\bigwedge^d U)^\vee$. The transvection and shear argument in [Adaptive.md](Adaptive.md) gives a layer requiring at least $q^{d(r-d)}$ vectors for any invariant filtration of that mode. This proves the static separation even for these indecomposable tensors.
