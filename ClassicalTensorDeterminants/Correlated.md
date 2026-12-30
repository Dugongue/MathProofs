# Simultaneous determinants with hidden classical actions

## 1. Results and scope

Use a fixed finite field $K$ and polynomially many named vector spaces with explicit tensors of bounded order, allowing duals and marked subquotients. The ordinary comparisons use one invertible linear map per role, carrying the source data to the target data. Write $G$ for the group of ordinary source automorphisms. We seek prescribed determinants on specified roles. In particular one can pass from general linear to special linear, orthogonal to determinant-one orthogonal, and unitary to special unitary. In these last two problems include the forms in the ordinary data. All conditions on $G$ below are **after** the ordinary data have been imposed.

**Theorem 1.** On a fixed number of measured roles assume the projection of $G$ on each role contains one of the following groups in its natural representation, in some basis.

* The special linear group.
* The symplectic group for a perfect alternating form.
* The derived group of the orthogonal group for a quadratic form with perfect polar form.
* The special unitary group for a perfect Hermitian form with respect to the field involution of order two.

Then the simultaneous test reduces deterministically in polynomial time to one ordinary explicit three-tensor comparison over $K$. The types and forms need not be supplied. No independence or information about correlations among the projections is required.

The result also allows polynomially many further measured roles of dimension at most $C\log(L+2)$, where $L$ is the explicit input length before adding determinant marks and $C$ is fixed. These further roles need no group hypothesis.

**Theorem 2.** A polynomial number of large measured roles is permitted with the following additional assumptions.

* On a role of linear type require special linear containment. For each other role supply a perfect alternating, symmetric in odd characteristic, or Hermitian form at each end, carried up to a scalar by ordinary comparisons including source automorphisms. Require containment for that geometry in the list of Theorem 1. In characteristic two the alternating form may be the polar form for the orthogonal hypothesis.
* The indicated groups on these roles lift **independently**, meaning that their product is contained in the joint projection. It suffices that the perfect classical subgroups used in Section 2 lift independently.

These theorems concern projections of ordinary automorphisms. Merely prescribing the groups allowed in the comparison does not imply a single containment listed above. For example a nonzero distinguished vector prevents full special linear containment in large dimension. In particular the theorems give sufficient conditions for universal classical comparison with determinant restrictions. They do not settle unrestricted special-linear tensor isomorphism.

We use *Determinant comparison with a hidden classical form* for the ordinary implementation of guarded arithmetic, and *Classical projections of tensor stabilizers without supplied forms* for forcing lifts. The main issue is that a lift changing one determinant can change others at the same time. We will recover the missing relative equations between linked projections.

## 2. Independent corrections

The field of order two is immediate. Write $q=|K|>2$. Determinants on dimensions at most $C_0\log(L+2)$ can be imposed by naming the successive exterior products and the desired map on the top line. Choose the fixed threshold $C_0$ sufficiently large throughout. Use the zero-dimensional determinant convention $1$. A determinant requirement leaves every commutator of ordinary source automorphisms liftable on the source, since it acts with determinant one. The extra small roles in Theorem 1 can use their own threshold.

We recall the following consequences of the classical lift argument. In large dimensions let $S$ be the special linear, symplectic, derived orthogonal or special unitary group. These groups are perfect. Suppose all of $S$ lifts on one role in a system of bounded order. Then one has the following additional lifts.

* In linear type one has every determinant.
* In odd orthogonal type one has an isometry of determinant $-1$. On a diagonal subspace of at least half the dimension rescaled to equal square classes the alternating permutations belong to $S$, since they are commutators of permutations of these axes. Temporarily mark the subspace and fix the other axes pointwise. The parity extension of Section 1 of *Classical projections of tensor stabilizers without supplied forms* applies.
* In unitary type one has all norm-one determinants by isometries, using special linear actions on a hyperbolic half paired with the conjugate dual on the other half, and then the general linear extension on this half.

These are existence results. They hold with extra ordinary marks whenever $S$ still lifts and the size condition of that argument holds. More precisely the largest auxiliary dimension must be less than $2^{\epsilon n}$ for some sufficiently small fixed $\epsilon>0$ depending on field and arity, with $n$ the dimension in question. The temporary marks internal to the argument have polynomial cost in $n$.

For Theorem 2 add form lines recording every similitude scalar $\lambda$, with convention
$$
 g^*D'g=\lambda D
$$
in endpoint bases, where $*$ uses the indicated involution and transpose. These are ordinary tensor conditions. In alternating type impose
$$
 \delta\operatorname{Pf}(D')=\lambda^{n/2}\operatorname{Pf}(D).
$$
For the other forms impose
$$
 \theta(\delta)\delta\det D'=\lambda^n\det D ,
$$
where $\theta$ is the relevant field involution or identity. These are necessary by congruence, and ordinary by multiplication of scalar lines, using powers for the field involution. In linear type impose nothing. The Pfaffian may be computed by elimination or the path construction of *Determinant comparison with a hidden classical form*.

In the homogeneous system all the independent perfect groups still lift. Indeed a surjection onto their product on the specified roles remains surjective there upon passing to the derived group, and scalar characters vanish on this group. An alternating role now has the correct determinant exactly. Each other discrepancy can be corrected by the preceding lifts with every other measured role of the product fixed pointwise, by temporarily marking their bases. The correction on a form role is an isometry. This proves sufficiency.

To be precise about dimensions, in Theorem 2 take the independent product hypothesis on all roles in its list. Any additional small roles of the kind in Theorem 1 use the separate fixed threshold $C\log(L+2)$ and are marked first. Choose $C_0$ large compared with $C$ and the other fixed parameters. Roles in the independent list below $C_0\log(L+2)$ can have their actual determinants enforced by exterior products. For the **proof of correction** on a large role omit those latter exterior marks and pin the other independent roles pointwise instead. The correction extends to all omitted marks. Thus only the polynomial size associated with $C$, independent of $C_0$, enters the lift size bound. This proves Theorem 2.

For Theorem 1 there are only a fixed number $a$ of roles in the classical list. Choose constants $C_0<C_1<\cdots<C_{a+1}$ with successive ratios sufficiently large. Among the $a+1$ intervals
$$
 (C_j\log(L+2), C_{j+1}\log(L+2)]
$$
some interval contains no dimension of that list. Add exterior marks at and below the left threshold, as well as those for the extra small roles. The remaining dimensions exceed the right threshold. For every remaining role the resulting largest dimension, even after the fixed polynomial overhead of the proof marks below, is less than $2^{\epsilon n}$ as required. We may take all thresholds above fixed lower bounds for the classical group arguments.

## 3. Which projections can be linked?

Work on the remaining list in Theorem 1, in the ordinary system after the small exterior marks. Denote its source group by $G_0$. Its projections still contain the promised perfect groups by the commutator observation. By Sections 1 and 2 of *Classical projections of tensor stabilizers without supplied forms*, on each role the projection contains the special linear group or lies in the similitude group of the relevant form while containing the corresponding perfect group. We use the linear description whenever possible.

There is one refinement in characteristic two. Suppose the projection contains $\Omega(Q)=[O(Q),O(Q)]$ and preserves the perfect polar form $B$ up to scalar. If it does not preserve $Q$ up to scalar, it contains also $\Omega(Q')$ for a transported form rescaled to have polar form $B$, with
$$
 Q'=Q+\ell^2,\qquad\ell\ne0.
$$
This uses bijectivity of squaring. Choose a nonzero $Q$-singular $u\in\ker\ell$ with $B(u,-)$ not proportional to $\ell$, by intersecting a large singular space with that kernel. For $v\in u^\perp$ the maps
$$
 E_Q(v)x=x+B(v,x)u+B(u,x)v+Q(v)B(u,x)u
$$
preserve $Q$, add under composition in the parameter $v$, and are unchanged on adding a multiple of $u$ to $v$, by expansion. They are commutators in $O(Q)$. Choose $v$ perpendicular to a hyperbolic partner of $u$ by this freedom. Scaling the pair reciprocally conjugates $E_Q(v)$ to $E_Q(tv)$, and a choice $t\ne0,1$ gives all parameters by commutation. Likewise for $Q'$ using its own partner.

Thus $E_Q(v)E_{Q'}(v)$ gives all symplectic transvections on $Ku$ since $\ell(v)^2$ runs through $K$. The derived orthogonal group is transitive on singular lines by Witt extension with a spare orthogonal copy, as in the cited classical result. Conjugating the transvections on one singular line by those on another gives every nonsingular direction as well. Indeed every nonsingular vector is the sum of two singular vectors pairing nontrivially, by subtracting a multiple of a singular vector paired nontrivially with it. The symplectic transvections generate the symplectic group. We therefore use the symplectic description in this case, and otherwise retain the quadratic geometry including its refinement.

In each description the group $S_i$ of Section 2 on role $V_i$ is perfect, projectively simple and normal in the projection with solvable quotient. We use standard classical group facts as in Kleidman and Liebeck, *The Subgroup Structure of the Finite Classical Groups*, Chapter 2, especially Theorems 2.1.3–4, Table 2.1.B and Section 2.9. At the large dimensions in use, among the geometries here over this one field, isomorphic projective simple groups have the same geometry, dimension and type. In particular the odd-dimensional orthogonal identification with symplectic in characteristic two does not occur because the quadratic polar form is required perfect. Every projective isomorphism is induced by a semilinear identification, with the contragredient also allowed in linear type. For non-linear types the identification respects the geometry up to scalar and field automorphism. The exceptional graph automorphisms in small dimensions are outside the range.

Take the stable derived subgroup of $G_0$ and project to the listed roles. Its image $P$ is perfect and projects onto precisely $S_i$ on each. On passing to projective groups it is a product of full diagonals over a partition into classes. For completeness, add one coordinate to a subdirect product already so partitioned. Its kernel over the earlier product is normal in the new simple factor and is either the full factor or trivial.
 In the latter case the new factor is a quotient of the earlier product, hence obtained isomorphically from one simple factor since their images are commuting normal subgroups.

Fix one representative in each class. After identifications of the indicated kinds, the action of $P$ on that class is **exactly** a common $S$ action. Indeed comparing two linked coordinates gives a scalar discrepancy which is a character of the perfect $P$, hence trivial. The actions on distinct classes are independent. The projection onto the product of representative groups surjects modulo its center, so together with that center generates the whole product. Taking commutators gives surjectivity since the product is perfect.

Because $G_0$ normalizes $P$, on each class the full action is common up to separate scalars, under these identifications. Indeed two induced actions give the same conjugation on $S$ and their ratio centralizes it. The centralizer consists of scalars by absolute irreducibility, also seen by the Witt-frame matrix units in Section 3 of *A large classical projection on a largest tensor mode*.

This description gives two kinds of necessary determinant equations for a comparison $g$. First on a non-linear role, with the form transported by $g$ to the target, the individual Pfaffian or determinant comparison of Section 2 has multiplier one. Second, on a linked pair $V_i,V_j$ there is a perfect mixed pairing
$$
 B(x,y)=(x^\theta)^t D y,\qquad x\in V_i,\quad
 y\in V_j^{(\eta)},\qquad \eta\in\{1,-1\},
 \tag{1}
$$
where $V_j^{(1)}=V_j$ and $V_j^{(-1)}=V_j^*$, and $\theta$ is a field automorphism. This pairing is invariant under $P$ and carried to scalar multiples by $G_0$. In linear type take the choice of $\eta$ giving opposite representations, hence the evaluation pairing. In all other types either choice works via the form. Apply a field automorphism to the values to make the second argument linear.

Write $D'$ for its matrix transported by $g$. The additional necessary equation on the desired determinants is
$$
 \theta(\delta_i)\delta_j^\eta\det D'=\det D.
 \tag{2}
$$
Here and below such an equation with forms transported by a particular $g$ is required when $g$ realizes the prescribed determinants. A different comparison need not preserve that normalization.

**Correction criterion.** Suppose one comparison $g$ has been found, and the requested determinants satisfy the individual equations with the forms transported by $g$ and equation (2) with one actual pairing per linked pair transported by this same $g$. Then the desired comparison exists.

Indeed put $\rho_i=\delta_i/\det(g_i)$. On a representative of each class, this correction is arbitrary in linear type, is $1$ in alternating and even quadratic types, has square one in odd orthogonal type, and has norm one in unitary type. Within a class every $\rho_j$ is forced by the representative's correction via
$$
 \theta(\rho_i)\rho_j^\eta=1 .
$$
To realize the whole correction act on one class at a time. Temporarily fix all other listed roles pointwise and impose the chosen mixed forms between the representative and the other members exactly on the source system. These are ordinary marks. For $\theta:t\mapsto t^{p^l}$, $p=\operatorname{char}K$, one may use the span of the pure basis powers inside the symmetric power of degree $p^l$, built by successive multiplications. The induced matrix there is the entrywise twist by $\theta$. The degree is bounded at fixed field.

Every representative $S$ action still lifts, by the description of $P$. The correction argument of Section 2 now gives the required representative determinant with these marks present. The mixed forms force all the other corrections in its class. Multiplication over the classes and precomposition of $g$ give the claim. This step explains why one needs more than separate tests of the individual determinants.


## 4. Sparse calibration

The remaining problem is to impose the equations without knowing any of the preceding identifications. We give details on short frames. A sparse vector below has boundedly many nonzero coordinates in its own displayed basis, including when a dual role is used. All bounds depend only on the field and the fixed number of roles. Hence enumeration of a bounded tuple of such vectors costs polynomial size. For ease of description all geometric dimensions are taken large compared with every constant in these constructions.

We record two facts for use in completeness.

* In one classical space equipped with arbitrarily many different coordinate frames, one can prescribe the mutual form entries of a **bounded** independent list, with the usual symmetry, and quadratic values in quadratic type. Each vector may be required sparse in a different given frame. Build the list in order. Pairings against earlier independent vectors can be assigned by a sparse solution of a full-row-rank linear system. It remains to adjust the self-value and ensure independence. In the subspace of vectors perpendicular to the previous list and to the current solution, find a large constant number of mutually orthogonal hyperbolic planes consisting of sparse vectors. Indeed, on any sufficiently large constant number of coordinate indices chosen to include a perfect coordinate restriction of sufficiently large constant dimension, the perpendicular conditions cost only bounded codimension. Such a restriction is obtained by growing a perfect restriction one or two indices at a time, using a nonzero diagonal entry or an invertible off-diagonal pair in the remaining Schur complement. Restricting a perfect space by codimension $s$ loses at most $2s$ in rank. Split off a perfect complement to the radical there, then split hyperbolic planes by the finite-field Witt argument. The same reasoning works for the polar form in quadratic type.
 In one such plane add a nonzero vector giving the desired change, using trace surjectivity in Hermitian type. There are more planes available than the dimension of the span of earlier vectors and the current solution, so one can make the addition outside that span. The argument also permits each frame to be transported by a semilinear identification, which only twists its coordinates.
* In the linear case one has natural vectors and dual vectors. Prescribe all evaluations between the two lists and require independence separately on each side. The same sequential construction uses just the linear equations against the earlier opposite vectors. Sparse vectors in the kernel outside a given bounded-dimensional span exist by taking a sufficiently large constant set of coordinate indices.

Lists of the same kind with the same data in one space are carried to one another by the perfect group $S$. For the form types use Witt extension. We need the extension inside the perfect group. Enclose the source and target lists in a small perfect subspace by adjoining partners to a radical basis. Extend there, and use the inverse action on a spare orthogonal isometric copy. This is a commutator of the first extension with the swap of the copies. The spare copy exists by Witt splitting in the large complement, or by embedding a bounded form into hyperbolic space by the graph construction in *Determinant comparison with a hidden classical form*. In linear type the assertion follows by extending bases. More explicitly, for the map taking vectors to their prescribed images, require also the corresponding equality of the two surjective evaluation maps to the space of dual-list coordinates. The map on the span of the vectors respects evaluation. Extend first on its kernel to the entire ambient kernel and then complete using preimages of a basis of the remaining evaluation coordinates. A spare direction in the target kernel outside the span of the prescribed vectors allows arbitrary determinant correction.

## 5. The ordinary tests

Use the guarded arithmetic of Section 1 of *Determinant comparison with a hidden classical form*. In particular an input scalar can be read from a polynomial list of guarded choices when at least one choice succeeds and all successes give the same value. In a test where values could differ, any prescribed selection of successful choices is feasible.
 A guard is just an ordinary comparison with additional marks. Determinants and Pfaffians of matrices with such inputs have polynomial-size arithmetic branching programs by Section 4 of that result. We may take conjunctions and polynomial disjunctions. Independent guards may use unrelated comparisons. One specified cross guard below will be shared by all tests.

For each role run the frame tests of Sections 2–3 of that result, with desired determinant $\delta_i$. Use the special linear case as the full linear alternative by Section 2 above. Each test uses one pair of short frames, one at each endpoint, and calls for a cross comparison matching their distinguished pair. Allow arbitrary bounded sparse supports for each frame vector. Require **one common cross comparison** with all those matches and the additional ones below. We recall why this version suffices for soundness. For an actual non-linear role, self-tests by transvections on the frame and guards compressing coordinate pairs into it force the correct type and its normalized Gram matrix. Thus for any comparison realizing the cross match, the recovered forms on the source and target equal the actual form and its transport, divided by the same nonzero scalar. The determinant or Pfaffian test therefore implies the individual equation required in Section 3. In linear type no individual equation is necessary. With true hyperbolic frames of the appropriate kind the self-tests succeed, by the cited proof. The linear template likewise works on independent frames for full linear action.

For every pair $i<j$ of equal dimension, and **both** choices of $\eta$, use one of the following two tests on $V_i,Y=V_j^{(\eta)}$. All vectors in $Y$ are marked with its indicated action. In particular marks on the dual are allowed. Either test is applied at both endpoints.

**Zero test.** Choose two independent eight-frames, one in each space, with sparse vectors. Require self-comparisons carrying the first frame by each elementary transvection and leaving the other fixed. Alternatively use each block diagonal transform $\operatorname{diag}(A,A^{-*})$ on the first frame for elementary transvections $A$ on four indices and the identity on the other frame, using either involution for $*$ as available. For each pair $x,y$ of coordinate basis vectors in the two spaces, require decompositions
$$
 x=x_1+x_2,\qquad y=y_1+y_2
$$
into sparse vectors, such that for each $u,v\in\{1,2\}$ a self-comparison takes $x_u,y_v$ into their respective frame spans.

The zero test cannot pass at the source if any actual mixed pairing (1) exists there. Indeed the frame restriction is preserved up to scalar by the indicated transforms. If the restriction is nonzero then each such scalar is one because the frame transform has order a power of the characteristic. There is no nonzero invariant functional of the indicated transformations on the first frame, even after any field twist. Thus the restriction must vanish. The decomposition tests then give vanishing on all coordinate pairs, a contradiction.

**Measurement test.** Fix at both ends the same field automorphism $\sigma$ and an invertible eight by eight matrix $D_0$ with $(D_0)_{1,5}=1$. Choose two sparse eight-frames at each end. Require the cross comparison to match the first vector of the first frame and the fifth of the second to their target counterparts. Denote these two vectors at either end by $a,b$.

Use a family of first-frame transforms $M$ of one of these kinds.

* All elementary transvections.
* The matrices $\operatorname{diag}(A,A^{-*})$ as in the zero test and a nonidentity shear $\left(\begin{smallmatrix}I&C\\0&I\end{smallmatrix}\right)$, for a chosen $C\ne0$. For example use the shears of the hidden classical form tests.

For each require a self-comparison acting on the two frames by $M,N$ where
$$
 (M^\sigma)^t D_0 N=D_0 .
$$
For every coordinate pair $x,y$ require decompositions as in the zero test and maps taking each pair of summands into its respective frame spans, this time **fixing $a$ and $b$**. Use as a possible value for the matrix entry at $x,y$ the sum over the four pairs of
$$
 (t^\sigma)^t D_0 u,
$$
where $t,u$ are the coordinates of their chosen images in the two frames. Each decomposition with all four image choices gives one guarded value, with the four guards conjoined. Require equation (2) on the two resulting matrices with $\sigma$ in place of $\theta$.

Here is the soundness of this measurement when an actual mixed pairing (1) exists. Use any one comparison $g$ realizing the common cross guard to transport it. The two frame restrictions of the pairing are nonzero by the decomposition tests as before. If the actual restriction at one end is written $X^tD_0$ in the frame coordinates, we get
$$
 X M^\theta=M^\sigma X .
$$
Indeed the possible similitude scalars equal one on restriction by the characteristic-power orders of $M,N$. For elementary transvections of coefficient one this equation forces scalar $X$ in the first template. In the second template take products of differences from identity of the block diagonal maps for transvections $ij,jl$ of coefficient one on distinct indices. This gives matrix units on the first half, zero on the second. Reversing the order gives matrix units on the second half alone. Thus $X$ is scalar on each half separately with no cross terms. Using all coefficients forces $\theta=\sigma$ in either template since some scalar is nonzero. The shear then forces equality of the two scalars.

The scalar multiplying $D_0$ is precisely the value on $a,b$, so is nonzero and the same at both ends under transport by $g$. Self-comparisons fixing $a,b$ have multiplier one. Consequently all successful choices for each entry read exactly the true entry divided by this scalar. The measured equation therefore gives (2) for the actual pairing. It is immaterial what happens on tests for which such a pairing was not asserted.

There are a bounded number of frames and templates to choose in one overall branch. Decompositions, images and guarded values for different coordinate pairs are handled **inside** that branch by separate local guards. This is polynomial size. Every linked pair has at least one orientation with an actual mixed pairing. The zero test is impossible there and measurement is sound there. Together with the individual tests the correction criterion proves soundness of the entire construction.

## 6. Completeness of the frames

Start with a comparison having the prescribed determinants. Transport the class identifications, geometries and pairings to the target using this comparison. All assertions about natural or dual vectors in this section use the common space of each class. A role vector becomes a vector in this common space, possibly with a field twist and, in linear type, possibly on the dual side. In the other types identify a dual with the common space using the form. Thus each role used in a test has its own coordinate frame for speaking of sparsity, exactly as allowed by Section 4.

For pairs from distinct classes use the zero test. Take ordinary independent eight-frames in linear type and four hyperbolic planes in each form type. The indicated transforms are realized on the first frame with identity on the second by independence of the perfect actions. Each coordinate can be carried into its frame span independently of the other coordinate, by extension on a single vector of the required value. Use the coordinate itself and zero as the two summands.

In a linear class use the zero test also when both arguments are on the same side, both natural or both dual. Choose the two eight-frames jointly independent in the common space or its dual. For any two input coordinates, split them so that each of the four resulting pairs is independent, and send them to independent frame vectors. For the other orientation use the measurement test.

### Choosing the cross matches

Take the individual tests with their true templates and all remaining mixed tests as measurements. In linear type put the distinguished pair for each individual test on the side of that role, and require the distinguished mixed pairs to have evaluation one, with all other evaluations among the chosen vectors and covectors zero. Take independent lists on each side. In the form types require every distinguished pair to be a hyperbolic pair and the pairs mutually orthogonal, again independent. For this prescription choose order and scaling as in the relevant individual or mixed frame, with pairing one, allowing inversion of the alternating sign if a dual convention reverses the order. For an individual test use the form in its own coordinates, normalized compatibly at the two ends by transport. All these choices are possible at both ends by Section 4 since only a bounded number of vectors are used.

Thus after the prescribed comparison, independent perfect actions on the target classes can match **all** these pairs at once. The actual prescribed comparison therefore gives a successful cross guard after adjustment by a lift with determinant one on every listed role. Each individual pair can be extended to its short frame independently of the other tests by Section 4. For the mixed measurements we describe suitable frame completions next. Only the distinguished pairs need a simultaneous match.

### Linear class, opposite sides

Choose sparse eight-frames with mutual evaluation matrix $D_0$ a permutation matrix with entry one at $(1,5)$, extending $a,b$. Use the actual twist $\sigma$ of the pairing. In common coordinates the evaluations are the ordinary ones. More explicitly, if the coordinates of the two frames are transported by field automorphisms $\alpha,\beta$, the ordinary evaluation on their linear combinations with coordinate columns $t,u$ is $(t^\alpha)^tD_0u^\beta$. Apply $\beta^{-1}$ to read (1), giving $\sigma=\beta^{-1}\alpha$. Each required simultaneous frame transform preserves evaluations and extends by Section 4.

Split the coordinate on each side into two summands each independent of the distinguished vector on that side. For each pair of summands we must realize their evaluations with $a,b$ and with one another. In the model frame pair take a vector outside the first distinguished line with the desired evaluation on the second distinguished vector. Then the two independent vectors on the first side allow the two required evaluations for the second-side vector, leaving room to choose it outside the second distinguished line. The partial map so specified extends by Section 4.

### Form class

Here we measure in both orientations. Write $B_0$ for the Gram matrix of four hyperbolic pairs in the common geometry, ordered with first and fifth vectors paired to one. For quadratic forms take also the standard quadratic values, zero on these vectors and on all hyperbolic basis vectors. Construct jointly independent sparse frames $U,W$ extending $a,b$ with Gram matrix on their union
$$
 \begin{pmatrix} B_0&B_0\\ B_0&B_0\end{pmatrix}.
$$
The prescribed form on this span is the pullback from the eight-dimensional model by addition of the two coordinate columns, also for the quadratic refinement. It is permitted to be degenerate. Section 4 provides precisely such independent frames.

Suppose the column twists into the common space are $\alpha,\beta$, and the first argument of the common form is twisted by $\iota$ (identity or Hermitian involution). Upon applying $\beta^{-1}$ to the values of this pairing we have (1) with $\sigma=\beta^{-1}\iota\alpha$ and $D_0=B_0$, whose entries are in the prime field.
Use the block diagonal transforms and a shear preserving this model on the first frame, including the quadratic refinement when present. Use $C=E_{11}$ for alternating geometry without a quadratic refinement and $C=E_{12}-E_{21}$ otherwise in the standard hyperbolic coordinates. Then in common coordinates the corresponding action on the second frame is the very same isometry, since it preserves the mixed pairing and that pairing is perfect on the frames. Acting by it on both parts preserves the indicated pullback. Hence the simultaneous frame transform extends.

Split the two coordinates into sparse summands such that $a,b$ together with any one summand from either side form an independent four-tuple. In the eight-dimensional model, first place $a,b$ at the first and fifth positions. The data of the next two vectors can be realized there with the prescribed pairings and self-values. Indeed their components along the first hyperbolic plane are determined. In the remaining three planes realize their residual two-dimensional table by two independent vectors. In coordinates on two planes one may use the graph of a linear map from the first singular half to the paired half. For quadratic data write the desired polynomial as $\sum_i x_i L_i(x)$, for Hermitian data write the matrix as $L+L^*$ by trace surjectivity, and for alternating data as $L-L^t$. Odd symmetric data use their half-quadratic form. Now take the modeled first new vector in $U$ and the second in $W$. The pullback guarantees all the required entries, with independence. Extension gives the required self-comparison fixing $a,b$.

All splittings used here admit bounded sparse choices. For a vector $x$ choose the first summand $z$ outside the prescribed span and its translate by $x$, so that both $z,x-z$ work. When choosing the second side, avoid the spans for both first-side choices and their translates. These are at most four affine spaces of bounded dimension. A constant-dimensional coordinate subspace containing more points than their union always suffices. This reasoning holds in every transported frame, including field twists.

The resulting measurement guards thus succeed at both ends. Their normalization is carried across by the prescribed comparison after the perfect adjustments, so all arithmetic equations hold. This proves completeness and finishes Theorem 1. The construction uses only a fixed number of layers of ordinary packing as in the hidden classical form result, finally giving an explicit three-tensor comparison over $K$.

## 7. Using the result with other conditions

One may impose ordinary equations on readable scalar lines first, as long as the original comparisons extend to the reading apparatus and every commutator still lifts on the source after imposing the equations. The perfect actions used above persist by taking commutators. In particular the single remaining determinant in *Combining one hidden classical action with simultaneous determinant constraints* can be replaced by a fixed list of remaining classical determinants. Branch over their possible values, replace the single columns by matrices, and apply Theorem 1 to each augmented ordinary system. The same correction subgroup inclusion for all the unmeasured entries suffices. The final correction concerns the original comparison alone.

The bounds above leave open polynomially many correlated large projections in general. They also leave open arbitrary projected stabilizers, even for a single determinant on one large role.
