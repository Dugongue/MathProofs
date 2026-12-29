# Determinant comparison with a hidden classical form

Fix a finite field $k$. Two systems consist of named based vector spaces and explicit bounded-order tensors on those spaces and their duals. A comparison uses one linear isomorphism per name simultaneously. On a designated $n$-space $V$ require determinant $\delta\in k^\times$. This includes prescribing one determinant on an ordinary three-tensor. Write $H\le\mathrm{GL}(V)$ for the projection of the automorphism group of the **source** before imposing the determinant. Each member of $H$ has some lift acting on all the other spaces.

**Theorem.** There is a deterministic polynomial-time many-one reduction to one ordinary three-tensor comparison over $k$ under the promise that $H$ satisfies at least one of the following conditions. Neither the group, a form, nor a choice of condition is supplied.

1. $H=\mathrm{GL}(V)$.
2. $\mathrm{Sp}(B)\le H\le\mathrm{GSp}(B)$ for a perfect alternating form $B$.
3. In characteristic two, $[\mathrm O(Q),\mathrm O(Q)]\le H\le\mathrm{GSp}(B)$ where $B$ is the perfect alternating polar form of a quadratic form $Q$.
4. In odd characteristic, $\mathrm O(B)\le H\le\mathrm{GO}(B)$ for a perfect symmetric form.
5. Over a square field, $\mathrm U(B)\le H\le\mathrm{GU}(B)$ for a perfect Hermitian form, where the upper group here means all linear similitudes.

The explicit hypothesis on the full orthogonal group in case 4 supplies a determinant correction. No assertion about overgroups or automatic enlargement of a projected special group is needed. These are sufficient conditions for the [special-linear comparison problem](https://arxiv.org/pdf/2306.03135#page=10) on a single role.

The argument uses positive pointed comparison tests to recover the normalized form inside one ordinary comparison. In particular it does not assume a routine extracting a form from an adjoint algebra. The sign of a symplectic comparison in odd characteristic is determined by an exact Pfaffian, evaluated by guarded linear equations.

## 1. Guarded arithmetic

A guard asserts that two ordinary named systems, possibly with marked vectors, have a comparison. A marked vector is a linear map from the fixed scalar line $k$, fixed by naming its multiplication. We use constructions in which a field variable $x$ is required to vanish **unless** a specified guard holds. No algorithm for evaluating the guards is invoked.

Use a private label set $k$ on each side for each variable. Naming all translations requires the comparison to be a translation, say by $x$. Linear equations with a bounded number of variables are imposed by taking the kernel of a linear functional as a relation on the source sets and its prescribed level set on the target. Translation carries the first relation to the second precisely when the values satisfy the equation. Use intermediate sums for longer equations.

To guard $x$, on each side decorate label zero by a copy of the first system of the guard, and every other label by a copy of its second system. A zero shift always works and a nonzero shift works exactly when the guard holds. Different guards have independent decorations. Each label set is implemented by its coordinate algebra, a product of copies of $k$ with coordinatewise multiplication. Isomorphisms permute the primitive idempotents. Use a coordinate algebra for the records of each relation and linear maps sending their idempotents to the position labels. For decorated spaces take direct sums over labels and name the coordinate algebra action by projections. This forces the summands to move with their labels. Use the direct sum of each required tensor, supported on matching summands of all its factors, so the equations on the summands are exactly independent copies. This works also for linear maps, marked vectors and dual spaces.

We use polynomially many alternative branches. Give each branch an activity variable $u$ and impose that their sum is one. Within a branch guard $u$ by each mandatory test. An input scalar $c$ to the arithmetic is described by a list of guards with attached values $c_j$. For an active branch require some guard on the list to hold by
$$
 \sum_j u_j=u,\qquad u_j\text{ guarded by test }j .
$$
In a sound active branch all successful guards for an entry will have the same value $c$. To enforce $y=c x$ use fresh variables with
$$
 x=\sum_j x_j,\qquad y=\sum_j c_j x_j,\qquad x_j\text{ guarded by test }j .
$$
For a nonempty list of successful guards of common value $c$ this realizes exactly the required relation. Thus a directed acyclic graph summing products of edge entries along paths, an arithmetic branching program, is evaluated by linear equations. Start with $u$ and at each later vertex sum the incoming propagated values. The final value is the desired path sum times $u$. We use zero tests on such results. A branch with zero activity always admits the all-zero assignment. One passing branch can take activity one with every other branch zero.

## 2. Short frames and tests

For $n<80$ enumerate maps on $V$ of the required determinant and mark the images of a basis. This is a constant number of branches for fixed $k$. Assume henceforth $n\ge80$. Take the form on column vectors as $B(x,y)=x^* D y$ with $*$ transpose or conjugate transpose. In the Hermitian case conjugation is the order-two field automorphism. For both symmetric and quadratic types use the polar form of $Q$, taking $Q(x)=B(x,x)/2$ in odd characteristic.

Here are three facts about short frames.

* A space with perfect defining form of dimension at least ten contains four orthogonal hyperbolic planes. Indeed an alternating space splits into planes. For Hermitian spaces orthogonalize and use surjectivity of the norm to obtain an isotropic vector in dimension at least two. A nonsingular vector for orthogonalization exists by testing $x+t y$ for all scalars if necessary, using the nonzero trace functional. For a quadratic form in at least three variables over a finite field a nonzero zero exists. For example the count of zeros, evaluated in $k$ as the sum of $1-Q(x)^{|k|-1}$, vanishes since every monomial has degree less than $|k|-1$ in at least one variable. The zero vector already gives one solution. A nonzero isotropic vector has a partner pairing to one and adding a multiple of the first vector makes the partner isotropic, using the trace map in the Hermitian case. Split off the plane and continue.
* Such four planes can be chosen inside the span of at most twelve vectors of the input basis. Start from the zero subspace and extend a perfect coordinate restriction by one or two basis indices until its dimension reaches at least ten. On the orthogonal complement, the residual coordinate projections span. Some projected basis vector has nonzero self-pairing, or two with zero self-pairings pair nontrivially and span a perfect plane. Adding their indices gives the requisite enlarged coordinate restriction. Thus enumeration of all such short ordered frames costs polynomial size. The common nonzero pairing on the four hyperbolic pairs may be prescribed by scaling, and is taken in the fixed field for Hermitian frames.
* The lower isometry groups in cases 2–5 can realize every isometry between subspaces of dimension at most eight, preserving $Q$ when it is used. For the full groups this follows from [Sprehn and Wahl, Witt's lemma, Theorem 3.4](https://arxiv.org/pdf/1811.12219#page=13). For case 3 enclose the two subspaces in a common polar-nondegenerate space $W$ of dimension at most 32 by adjoining partners to a radical basis of their sum. Extend by Witt's lemma within $W$, obtaining $h$. Its orthogonal complement in $V$ contains an isometric copy $W'$ of $W$ by the hyperbolic splitting argument. To check the dimension, if $\dim W=t\le32$, split off hyperbolic planes of $W$ until at most two dimensions remain. That last quadratic plane embeds in two hyperbolic planes by writing its coordinates as $x_i$, its quadratic polynomial as $\sum_i x_i L_i(x)$ and taking the graph of the linear forms $L_i$. Hence at most $t/2+1$ planes suffice. Now extend $h$ by identity. Its commutator with the isometry swapping $W,W'$ agrees with $h$ on $W$ and has determinant one.

Use a branch for each of the following templates and each ordered pair of short independent eight-frames, one at each end. Write the frame as $(a_1,\ldots,a_4,b_1,\ldots,b_4)$. There is always a mandatory **cross** guard asking for an ordinary comparison mapping $a_1,b_1$ to $a'_1,b'_1$. Within each endpoint impose mandatory **self** guards on the entire frame, each asking for an automorphism mapping that frame to its prescribed transform. The permitted transforms in the tests are as follows.

* For the linear template test all elementary transvections on the eight-frame.
* For the other templates, test all transformations $\operatorname{diag}(M,M^{-*})$ for elementary transvections $M$ on four coordinates. Here $*$ is taken in the **template** convention. Test also the shear $\left(\begin{smallmatrix}I&C\\0&I\end{smallmatrix}\right)$ with $C$ as in the table. Use the indicated template Gram matrix $D_0$.

| Template | $C$ | $D_0$ |
|---|---|---|
| Alternating, odd characteristic | $E_{11}$ | $\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)$ |
| Symmetric, odd characteristic | $E_{12}-E_{21}$ | $\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)$ |
| Alternating polar, characteristic two | $E_{12}-E_{21}$ | $\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)$ |
| Hermitian, square field | $\gamma E_{11}$ for nonzero $\gamma$ of trace zero to the fixed field | $\left(\begin{smallmatrix}0&I\\I&0\end{smallmatrix}\right)$ |

The polar template in characteristic two serves both cases 2 and 3. Its tests even preserve the standard quadratic refinement $\sum x_i y_i$ on the hyperbolic pairs. Every transform listed for each form template preserves the standard form of that template.

For each endpoint and **every** ordered coordinate pair $(e_i,e_j)$, allowing equality, take a list of guards indexed by all ordered pairs $t,u$ in the span of its frame. A guard asks for a self-comparison sending
$$
 (a_1,b_1,e_i,e_j)\longmapsto (a_1,b_1,t,u).
 \tag{7}
$$
For each pair require at least one success by Section 1, even for the linear template. For a form template the attached value is $t^*D_0 u$ in frame coordinates.

## 3. Why the tests suffice

Suppose first that the source has a form as in cases 2–5. Whenever the cross guard succeeds, choose a comparison realizing it, with map $g$ on $V$. Transport the source form by $g$ to the target. The projection of the target automorphisms is $g H g^{-1}$, so it too lies in the corresponding similitude group. Use these forms just for the proof.

At either endpoint every active branch has a nonzero restriction of the actual form to the frame. If the restriction vanished, a nonzero coordinate entry would make all its guards (7) fail. Every mandatory frame transform therefore acts on the restricted form by a scalar. This scalar equals one because the transform has order a power of the characteristic, whereas the multiplicative group of the field has relatively prime order.

The linear template is impossible. Invariance under all elementary transvections forces every entry to be zero, by adding one frame vector to a different one while leaving a third one unchanged, and by pairing with the added vector for diagonal entries.

For the other templates, write $\theta$ for the actual involution, possibly trivial, and $\tau$ for the template involution. The block diagonal tests force both diagonal blocks of the form to vanish by the same transvection argument. Its upper right block $P$ satisfies
$$
 \theta(M)^t P=P\tau(M)^t .
$$
Taking elementary transvections with coefficient one makes $P$ scalar, since it must commute with all off-diagonal matrix units. Its scalar is nonzero by symmetry, alternating symmetry or Hermitian symmetry. Taking arbitrary coefficients now forces $\theta=\tau$. Write the off-diagonal blocks as $cI,dI$. The shear requires
$$
 c C^*+d C=0 .
$$
Thus $d=-c$ in the alternating odd template and $d=c$ in the other templates. In the Hermitian case $c$ is therefore fixed by the involution. This proves the correct type, with frame Gram exactly $cD_0$ in every active branch. In particular $B(a_1,b_1)=c\ne0$. Since the cross comparison maps this pair to the corresponding target pair, $c$ is the same at both ends in the transported forms.

Consequently every successful guard (7) has similitude multiplier one. It returns precisely the actual entry divided by $c$. Although the guards can use unrelated automorphisms, all the values from successful guards for a given entry agree. Write $D,D'$ for the resulting normalized full Gram matrices. They obey
$$
 g^*D'g=D .
$$
Thus the tests in Section 1 can use every entry as a genuine input scalar, without a separate computation of the form.

For the alternating templates impose
$$
 \operatorname{Pf}(D)=\delta\,\operatorname{Pf}(D').
 \tag{8}
$$
The Pfaffian congruence identity gives $\det g=\delta$, also in characteristic two. The identity follows integrally by the top exterior product formula in characteristic zero and reduction. For symmetric and Hermitian templates impose
$$
 \det D=\theta(\delta)\delta\det D' .
 \tag{9}
$$
In the symmetric case this gives the required determinant up to a sign, which can be corrected by a reflection of the source in any nonsingular vector. In the Hermitian case the remaining ratio is a norm-one scalar, realized by scaling a nonsingular line and fixing its orthogonal complement. In both cases the correcting automorphism lifts by hypothesis. Composition uses this lift on the **whole system** and need no longer preserve the marked pair. If the actual projection was full linear, success of any branch already implies a comparison by the cross guard, and its determinant can be adjusted arbitrarily. These facts prove soundness.

For completeness start with a comparison of determinant $\delta$. With full linear projection choose the linear template and any short frames. All self guards required by the branch are available, since arbitrary independent partial frames can be matched, and one can adjust the cross comparison to match the first pair. There is no arithmetic condition on this branch.

In cases 2–5 transport the form and, when applicable, the quadratic refinement using the given comparison. Choose short hyperbolic frames for the appropriate template at both ends, with the same pairing value one **in these transported forms**. The enumeration includes every rescaling. Thus even if a different initial choice of target form would require a nontrivial multiplier, this choice is available. The given comparison can be adjusted at the target to realize the cross guard by the short isometry property. The self guards on the eight-frames also hold. For (7) project the two coordinate vectors along the first hyperbolic plane to its orthogonal complement. Their projected span of dimension at most two embeds isometrically into the remaining three hyperbolic planes of the frame. Indeed enclose it in a nondegenerate space of dimension at most four by adding partners to a radical basis. Split into hyperbolic planes and a residual part of dimension at most two. That part embeds by the graph construction above for quadratic spaces, or by realizing a Hermitian matrix as $L+L^*$ using trace surjectivity on the diagonal and taking the graph of $L$. An alternating space needs no residual part. Restore the first-plane components to the images and apply the short isometry property. This yields a successful guard for every coordinate entry at both ends. Since the initial determinant-$\delta$ comparison transported the forms, (8) or (9) holds, independently of which comparison realized the cross guard. This proves completeness.

## 4. Determinants and Pfaffians by guarded linear equations

Here is a direct polynomial-size path construction for the last arithmetic step. An earlier combinatorial path method for Pfaffians is due to [Mahajan, Subramanya and Vinay](https://eccc.weizmann.ac.il/report/1999/030/). We give the details for the present formal-variable version to cover all characteristics.

For a determinant use $A(t)=I+t(D-I)$, with blocks of size one. For a Pfaffian use
$$
 A(t)=J+t(D-J),\qquad J=\operatorname{diag}\left(
 \begin{pmatrix}0&1\\-1&0\end{pmatrix},\ldots,
 \begin{pmatrix}0&1\\-1&0\end{pmatrix}\right)
$$
with blocks of size two in the original coordinate order. Work modulo $t^{n+1}$. Every leading whole-block principal submatrix is invertible, since its constant term is invertible. To append the next block compute the Schur complement
$$
 W-Z P^{-1}Y,\qquad
 \begin{pmatrix}P&Y\\Z&W\end{pmatrix}
$$
using the preceding leading matrix $P$. For the first block just take $W$. The desired determinant polynomial is the product of the scalar complements. In the Pfaffian case each complement is alternating and the desired polynomial is the product of their upper right entries. Indeed eliminating the cross terms uses a block triangular congruence of determinant one and Pfaffians multiply on alternating direct sums in block order.

Write $P=P_0+tP_1$. Use
$$
 P^{-1}=\sum_{j=0}^n(-t P_0^{-1}P_1)^j P_0^{-1}.
$$
Each fixed power entry is a path sum on a layered graph of width at most $n$ and length at most $n+1$. Edges have constant weights or input entries, with possible single powers of $t$ and scalar coefficients. Affine sums can be represented with parallel edges. The two bordering matrices use just two more layers. Use disjoint alternatives for addition and concatenate for multiplication, so all complements and their product require polynomial size. Track total $t$-degree up to $n$ at each vertex by copies indexed by the degree, discarding higher degrees. The resulting determinant or Pfaffian is exact through its full polynomial degree. Summing the terminal coefficients evaluates at one and gives the desired answer on $D$. This last step is taken on the recovered coefficients, without specializing an inverse at a singular matrix.

The same applies to $D'$. Hence (8) and (9) each amount to one zero test as in Section 1. Every branch and every short guard is given explicitly, and all enumeration bounds are polynomial for fixed $k$. Finally pack the resulting named list by Theorem 1(2) of *A determinant character in a cubic and in a balanced three-tensor* with all character weights zero. Thus the entire comparison is a single ordinary three-tensor comparison over the original field.
