# Linear comparison with triangular changes of the copy coordinates

Let $k=\mathbf F_q$ be fixed of characteristic $p$ with $q>2$. Let $H$ be a subgroup of an upper triangular group over $k$, specified by generators. Take a based space $W$. Each condition supplies a polynomial-dimensional representation $D$ of $H$ by matrices on the generators and a pair of subspaces
$$
                      K,K'\ \le\ D\otimes_k W .
$$
We require a common $h\in H$ and $S\in{\rm GL}(W)$ with $(D(h)\otimes S)K=K'$ for every condition. Different conditions may use different representations. The notation $D$ denotes both space and representation. We assume the generator matrices describe genuine representations. We do not require them to be faithful.

**Theorem.** There is a deterministic polynomial-time algorithm finding a comparison or certifying failure, and generators of the projected source stabilizer in $H$ with a lift of each. No restrictions are needed on the indecomposable decomposition, radical layers or orbit sizes of the associated linear diagrams.

The result strengthens the [scalar comparison theorem](GroupRestrictions.md). It can be used in place of the module step of [Triangular parameters and arbitrary orthogonal residual spaces](OrthogonalRestrictions.md). It removes the projectivity and orbit hypotheses from that step. The front action still has to be given in triangular coordinates. This is a restriction on the inputs for the tensor applications.

## 1. Why two sections suffice

Use the triangular group operations of [Triangular parameters, §2](OrthogonalRestrictions.md), including generator compression and operations on small permutation orbits. Carry all other generator matrices along with every group operation. Every subgroup of $H$ has a normal $p$-subgroup given by the kernel on the diagonals, with abelian quotient of exponent dividing $m=q-1$. Every primitive permutation image of a subgroup has degree at most $q$ by the argument there.

Maintain the group $G$ of pairs satisfying the current source conditions, with known projection $\Delta\le H$ and lifts of generators. We can restrict $\Delta$ to a subgroup at any time, keeping all lifts of the retained parameters. The kernel $N$ is the group of units of the unital algebra
$$
 A=\{a\in\operatorname{End}_k(W)\mid (1\otimes a)K_i\subseteq K_i
                                      \text{ for all current marks }K_i\}.
$$
It is given by linear equations. For a fixed parameter, testing for a lift with any imposed source or relative conditions is ordinary quiver isomorphism. Pull the target marks back by $D(h)^{-1}$ on the copy coordinates, and force the remaining maps to be direct sums of $S$ by marked projections. Use [Variable targets, §§1–3](../ClassicalTensorDeterminants/VariableQuiver.md) for witnesses. Initially all lifts are unrestricted. When a target comparison is already known, pull new target marks back by it so that further comparisons are sought inside $G$.

Every invariant subquotient of the current ambient $D\otimes W$ is an $A$-subquotient since $A$ is spanned by its units. The span and unit lifting arguments are given in [Scalar comparison, §2](GroupRestrictions.md). Compute invariant subspaces by generating the matrix algebra of $G$ on the subquotient from the chosen lifts and a basis of $A$. Use the simplicity test of that note, §4.

To impose one new subspace mark, first choose a composition flag of $D\otimes W$ under $G$. The flag remains invariant after further restrictions. For a step $F_i<F_j$ transport
$$
                     K_{ij}=F_i+(K\cap F_j)
$$
to its target analogue in order of increasing $j-i$. The target flag is the image under the comparison before this mark. Its steps are forced for all possible comparisons. On an adjacent interval this is a subspace comparison in one section. On a longer interval work in the quotient
$$
               E=K_{i+1,j}/K_{i,j-1},\qquad
               B=(F_{i+1}+K_{i,j-1})/K_{i,j-1}.
$$
After pulling back by the current witness, the two subspaces being compared are complements to $B$ in $E$. Indeed $K_{ij}$ has intersection $K_{i,j-1}$ with $F_{i+1}+K_{i,j-1}$ and together they span $K_{i+1,j}$. The intersection follows by intersecting $K\cap F_j$ with $F_{i+1}\le F_{j-1}$. The target has the identical property by the earlier interval matches and the flag. These are subquotients of the original ambient space. Every added subspace condition on a subquotient is stored by taking its preimage in the numerator. The ambient list never needs to be enlarged recursively.

We describe a transporter procedure on a single section and a second one on two sections. A success gives one element taking the first subspace to the second and generators of the projection of the source stabilizer with lifts. The entire set of solutions is the corresponding coset. On failure of the relative calculation one may obtain the source subgroup by running the self-comparison separately. This is done at the top level only. All recursive calls need the stabilizer only in the event of success.

## 2. Splitting the transporter problems

For the first procedure the input is a subspace comparison in an invariant section $E$. If $E$ has a proper nonzero invariant subspace $B$, first match the intersections with $B$, then the images in $C=E/B$, using the first procedure recursively. After each success pull the next target back by the current witness and restrict to the source stabilizer obtained so far. The remaining problem is to match two complements. Specifically take the inverse image of the common image in $C$ and quotient by the common intersection in $B$. The bottom and top sections now have dimensions at most $\dim B,\dim C$. Use the second procedure below. Zero sections are immediate.

For the second procedure the input is an exact sequence of invariant sections $0\to B\to E\to C\to0$ and two complements to $B$. If $0<B_1<B$ is invariant, match the complements first modulo $B_1$. Their common inverse image after pullback is an extension of $C$ by $B_1$. Match the two original complements there. If $0<C_1<C$ is invariant, first match the restrictions over $C_1$, then quotient by that common matched subspace and match the induced complements over $C/C_1$. In each case the two new problems are again of the second kind, and the previous match and the new one together are equivalent to the old problem. These splits require no branching. At each call test reducibility for the **current** group.

It remains to handle a simple section or a pair of simple boundary sections. Their restriction to $A$ is semisimple. Indeed the radical of $A$ is normalized by $G$, so its image on a simple section is invariant and cannot be the whole space by nilpotence. The isotypic parts for $A$ are permuted transitively by $G$, through $\Delta$. Obtain them by the central primitive idempotents of $A/\operatorname{rad} A$, using [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18).

Whenever one of these sections has more than one isotypic part, choose a maximal proper invariant partition of the parts. Its number of classes $l$ satisfies $2\le l\le q$. Split $\Delta$ into at most $l!$ cosets of the kernel on those classes. In each coset pull the desired target back by the chosen representative lift. The sums over individual classes on that section are now invariant and each has dimension $1/l$ times the old dimension. Apply the splits above using these sums. A successful branch represents a whole coset of solutions within its restricted group. Combine all successful branches by taking one witness, their projected direction subgroups, and the projections of the differences from that witness. These generate the full projected stabilizer since every such difference belongs to it and all solutions have been included. Reconstruct lifts by the fixed-parameter procedure, retaining the original marks and the subspace just matched. Conditions needed only inside a branch are discarded when merging.

It suffices, therefore, to solve the case of one or two simple sections each **isotypic** over $A$. We give the time bound after the terminal procedure.

## 3. The cost on the two boundary sections

Write $P$ for the kernel of the diagonal projection on $\Delta$. Let $U_1,U_2$ denote the simple sections at a terminal call, omitting one for a single section. Put $n=\max(1,\dim(D\otimes W))$. We show that the index of the image of $N$ in the image of $G$ on their direct sum is polynomial. This concerns only the action on the sections, before accounting for translations between them.

Take one such section $U$. Its $A$-action factors through one matrix algebra $M_a(F)$, with $F$ a finite extension of $k$. Write $U=F^a\otimes_F F^b$ in these coordinates. Every element of $G$ normalizes the matrix algebra, hence acts in the form
$$
                        (L\otimes R)\sigma ,
$$
where $\sigma$ acts on the coordinates by an automorphism of $F/k$. Indeed after removing the field action the automorphism of the matrix algebra is inner, as seen by transporting matrix units. The remaining operator commutes with the algebra and acts on the multiplicity space. The pair $L,R$ is unique up to reciprocal scalars. The projective semilinear action $( [R],\sigma)$ factors through $\Delta$ since units of $A$ act on the first tensor factor alone.

Let $\Delta_0$ fix $F$ pointwise. Its index is at most $[F:k]$. The projective image of $P\cap\Delta_0$ on the multiplicity space is trivial. In fact this image is a normal $p$-subgroup of the projective semilinear image. In its linear preimage it has a unique lift of $p$-power order as a subgroup. A Sylow $p$-subgroup maps isomorphically onto it and together with the central scalar group gives the whole linear preimage, proving uniqueness. Its common fixed space on $F^b$ is nonzero by the orbit count on vectors in characteristic $p$. It is invariant under the full semilinear action by uniqueness of the lift. Tensoring with $F^a$ gives an invariant subspace of $U$, so simplicity forces the whole space to be fixed. This proves the assertion.

The linear projective image $J$ of $\Delta_0$ is therefore abelian of exponent dividing $m$. We claim $|J|\le b^3$, allowing $F$ to have arbitrarily large degree. Commutators of representative matrices define an alternating bicharacter on $J$. Its radical $R_0$ has index at most $b^2$ since representatives for different cosets are simultaneous eigenvectors for conjugation with different eigencharacters in the matrix space.

Representatives of $R_0$ commute and are diagonalizable over the algebraic closure, as each has $m$th power scalar. Consider their joint eigenspaces. The full semilinear action extended to the algebraic closure, together with field automorphisms over $F$, permutes the joint eigenspaces transitively. Indeed conjugation by any parameter acts trivially on $J$ projectively since commutators with elements of $\Delta_0$ lie in $P\cap\Delta_0$. A sum over an orbit descends to $F$ by Galois invariance, for instance by uniqueness of row echelon coordinates. A proper orbit would thus contradict simplicity of $U$.

On the joint eigenspaces record the eigenvalue of a representative of $r\in R_0$, divided by its value at one reference space. The resulting function takes values in $k^\times$ since its entries are $m$th roots of unity. Every permutation just described carries this function to a scalar multiple of itself, by projective commutation and the fact that the field maps fix $k$. Distinct $r$ give distinct normalized functions. In a transitive permutation representation an eigenfunction with a given character is determined by its value at one point. Hence these functions have distinct characters and are linearly independent. There are at most $b$ of them, proving the claim.

Thus on each simple section, at cost at most $[F:k]b^3\le n^4$ in index, the action is realized by a unit of the matrix algebra. For two different factors of $A$ these units lift simultaneously. For the same factor, the two implementing matrices on the natural space induce the same inner automorphism, so differ by a scalar in $F^\times$. This ratio is a homomorphism on the remaining group, trivial on $N$. Its image has order at most $m$, since the target has order prime to $p$ and the parameter group has abelian diagonal quotient of exponent dividing $m$. Setting this ratio to one suffices for a simultaneous lift. We have proved the bound $m n^8$.

Let $\Delta_*$ be the parameters admitting a lift equal to the identity on the indicated sections. Membership can be tested by taking any lift and checking whether its actions on the sections lie jointly in the linear image of $A$. An invertible action in that image lifts to a unit by the unit lifting property. One constructs the lift by matching the surviving simple factors modulo the radical and taking identities on omitted factors. On the sections the radical acts by zero. Enumerate the polynomially many cosets of $\Delta_*$ by generator paths with this membership test. Obtain generators of $\Delta_*$ by the path differences and lifts with both section maps equal to the identity.

For a single section this completes the transporter test. In each coset pull back the target by its representative and test for a lift at the identity parameter. If any member works then so does that parameter because multiplying on the right by an appropriate lift acting trivially on the section does not change the subspace image. Every successful branch therefore contains the entire parameter coset. Merge branches as in Section 2.

## 4. Translations between the boundary sections

Consider the comparison of complements in $0\to B\to E\to C\to0$ for simple isotypic boundaries. Enumerate cosets as in Section 3, pulling the target back by the representative of each. Inside one branch we now use $\Delta_*$. Let $G^0$ consist of the lifts acting trivially on both boundaries. It projects onto $\Delta_*$ and the group above $\Delta_*$ is $N G^0$. Elements of $G^0$ act by translations on complements, viewed in a choice of splitting as graphs of maps in
$$
                          V=\operatorname{Hom}_k(C,B).
$$
The translation subgroup coming from $G^0\cap N$ is the linear space $I$ of off-diagonal blocks of elements of $A$ acting as zero on both boundaries. Indeed each such element acts on $E$ by a square-zero block. Adding the identity gives a unit on $E$, liftable to a unit of $A$, and conversely every kernel translation has this form.

Let $D_0$ denote the image algebra of $A$ on $B\oplus C$. It is the product of the two matrix factors if distinct and one common factor otherwise. The space $I$ is a $D_0$-sub-bimodule of $V$ by multiplication on either side. We choose a splitting of $E$ such that every member of $A$ has off-diagonal block in $I$. To see this, start in any splitting. Modulo $I$ the off-diagonal block defines a derivation $d$ from $D_0$ into $V/I$ by block multiplication. This derivation is inner. Indeed $D_0\otimes_k D_0^{\rm op}$ is semisimple, since its field tensor products split as products of fields over a finite field. Multiplication $D_0\otimes_k D_0\to D_0$ therefore has a bimodule section. For the image $\sum u_i\otimes v_i$ of one, set $z=\sum u_i d(v_i)$. The section identity gives $a z=z a+d(a)$ for every $a$. Changing the splitting by a lift of $-z$ gives the claim. This choice is found by linear equations.

In this splitting, modulo $I$ the kernel $N$ acts on complements by the ordinary bimodule rule $x\mapsto a_B x a_C^{-1}$. Moreover the translation class of a lift from $G^0$ depends only on the parameter, giving a homomorphism
$$
                    \tau\colon\Delta_*\to (V/I,+).
$$
Every such class commutes with $D_0$. Conjugating the lift by a member of $N$ leaves its parameter and identity boundary maps unchanged. Thus its class is fixed by all units of $D_0$, which span $D_0$. Compute $\tau$ on generators using their identity-boundary lifts.

If the two factors are distinct, a central class must vanish, by the idempotent on one factor. When they coincide, identify the common factor with $M_a(F)$. Use a bimodule section $V/I\to V$, available by the same semisimplicity or by linear equations. In the chosen coordinates of the boundaries this identifies a central class with a rectangular array of blocks each equal to $c_j 1_a$ for some $c_j\in F$. Indeed such a block intertwines the full matrix algebra. The tuple $(c_j)$ determines the class injectively.

Let $x,y\in V/I$ be the two graph maps modulo $I$. For success at parameter $h$ we need
$$
                    y=a_B x a_C^{-1}+\tau(h)
$$
for some unit of $D_0$. This is sufficient too because the entire space $I$ is available for correction. When the factors coincide, take the indicated equivariant lifts of $x,y$ to $V$. In each block project a $k$-linear map $F^a\to F^a$ onto its $F$-linear part. This projection is equivariant for the two matrix actions. Separate the summand where left and right scalar multiplication agree in the decomposition for $F\otimes_k F$. Denote the projected matrices by $X_j,Y_j$. A necessary condition for success is simultaneous similarity
$$
                    Y_j=L X_j L^{-1}+c_j(h)1_a
                      \qquad\text{for all }j,                         \tag{1}
$$
with the **same** $L\in{\rm GL}_a(F)$. We use only the necessity. Final verification still tests all blocks and all earlier conditions.

## 5. Bounding the number of translations that must be tried

For a tuple $X_j\in M_a(F)$, the additive shifts $c$ for which $X_j\mapsto X_j+c_j1_a$ respects every algebra relation form a group of order at most $a^2$. Indeed the resulting maps $\alpha_c$ on the generated unital algebra $R$ are onto since one can subtract constants. Choose an $F$-linear functional $f$ on $R$ with $f(1)=1$. As $w$ ranges over words, the functions
$$
                           c\longmapsto f(\alpha_c(w))
$$
span all polynomial functions of the shift coordinates on the group. For the word indexed by $j_1,\ldots,j_r$, its value is $c_{j_1}\cdots c_{j_r}$ plus terms of lower degree. Use induction, starting at the empty word. Polynomial functions on a finite subset of $F^s$ give every function by interpolation. Yet these functions come from the linear map on $R$ sending an element to its evaluations under $f\alpha_c$. Hence their span has dimension at most $\dim_F R\le a^2$.

The relative version is empty or a coset of such a group by composing isomorphisms. To obtain the list efficiently, take the shift image of $\Delta_*$ as an additive group over the prime field. Include a fixed identity letter. Require the correspondence $X_j\mapsto Y_j-c_j1_a$ to respect all algebra identities in both directions. Apply the [word transport lemma, §3](OrthogonalRestrictions.md) on the formal letters, where adding the multiples of the identity is triangular. This can be done entirely over $k$. Represent each $F$-matrix on its underlying $k$-space, include a fixed multiplication letter for every element of a $k$-basis of $F$, and translate $Y_j$ by a linear combination of these fixed letters. The induced algebra maps are then $F$-linear, so the bound just proved applies. The parameter group for this test can be represented by the triangular translations themselves. Obtain a shift coset or failure. Enumerate its at most $a^2$ elements.

For each shift solve for one preimage in $\Delta_*$, and use the fixed-parameter comparison of Section 1 on the actual complements and all retained marks. The image of $\tau$ and preimages of its elements are found by prime-field linear algebra on generator images. To obtain generators for its kernel, impose vanishing one prime-field coordinate at a time, using the small orbit procedure on the corresponding additive group. All parameters with a given shift have the same feasibility, by the equation in Section 4. If the two factors were distinct there is only the zero shift to try. Each success therefore gives a coset of this kernel, and merging gives exactly the required answer.

This step is needed even though the action on the boundary sections has already been corrected. A group acting trivially on the two factors can have an exponentially large translation image. The dimension bound controls the surviving translations.

## 6. Polynomial cost and applications

For a single-section call use size $\dim E$, and for a complement call use size $(\dim B)(\dim C)$, dropping zero cases. In a complement call, unbranched splitting partitions the size additively. Branching makes at most $l!$ copies with a prescribed split into $l$ equal pieces in each. Thus a polynomial bounds the number of calls, by taking an exponent $d>1$ with $l!\,l<l^d$ for $2\le l\le q$. The prescribed split is retained in each branch as the group becomes smaller. In the single-section procedure the single-section children have the same additive or equal partition property. Each such node can also initiate complement procedures of at most squared size. For a prescribed split into $l$ classes, separate them in order and perform the needed complement comparisons as the subspaces are assembled. This costs at most $l-1$ additional complement procedures per branch. There is no recursion from complements back to single sections. The total is polynomial.

All marks used inside a branch are subspaces of the original ambient copy lists. Store only the imposed conditions, the current parameter generators with lifts, and the running witness. Nested comparisons append a bounded number of marks per step, discarding temporary marks at a merge. The triangular generator tables and the linear systems for witnesses therefore have polynomial size. The only other branch enumerations are at terminal calls. They have polynomial cost by Sections 3–5. This proves the theorem. $\square$

**Parameter and determinant profiles.** In the notation of [Triangular parameters, §1](OrthogonalRestrictions.md), take the graph of the whole coefficient map
$$
                    D\otimes W\longrightarrow W,\qquad
                       v\otimes w\longmapsto M(v)w
$$
in $(D\oplus k)\otimes W$. Its comparison says exactly $SM(v)S^{-1}=M'(hv)$. Include the projections onto the vertices as fixed letters. This provides the full ordinary parameter coset with lifts. The isometry correction and determinant argument of §5 of that note now apply directly. The word transport lemma used in Section 5 above is independent of module isomorphism and of this application.

Consequently a **single** mode of a bilinear map with a transported complete flag suffices for deterministic polynomial-time recovery of the three determinant profiles **jointly**, with arbitrary other dimensions and independent maps on the other two modes. For the orthogonal question over $\mathbf F_3$ allow any number of completely flagged parameter roles and arbitrary additional data with at most two residual indices in each tensor. The measured space may be among the residual roles. This places no restriction on the multiplicities of the doubled module. Neither statement supplies a flag on a general input.

**The binary field.** The linear comparison theorem also holds for $k=\mathbf F_2$. Extend all spaces and marks to $\mathbf F_4$ but keep precisely the given group of binary parameters on the copy coordinates. For a fixed binary parameter the resulting condition is ordinary quiver isomorphism over the extension. It is equivalent to its binary version. Restricting scalars gives an isomorphism of two copies of the source with two copies of the target, since all matrices of the fixed-parameter diagrams were binary. Krull–Schmidt gives the original binary isomorphism. Thus the projected parameter group and coset are unchanged, and the binary lifts can be recovered by the fixed-parameter test. This covers independent quiver coefficients. It makes no assertion about a general isometry correction in characteristic two.
