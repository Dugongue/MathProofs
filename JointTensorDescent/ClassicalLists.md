# Polynomial lists of correlated classical actions

Fix a finite field $K$ of order $q>2$ and put $R=\mathbf Z/(q-1)$. Use explicit named systems of bounded-order tensors over $K$, including vectors, arrows, forms, duals and marked subquotients. A comparison uses one simultaneous map on each space. We measure determinants in $K^\times$, or their exponents in $R$ for a fixed generator. All complexity bounds are deterministic. The case $q=2$ needs no determinant conditions.

The [earlier correlated projection theorems](../ClassicalTensorDeterminants/Correlated.md) handle a fixed number of hidden, correlated classical actions, or polynomially many independent actions with the indicated forms supplied. Here the number, the hidden forms and the correlations can all be unrestricted. We distinguish two rounds of ordinary comparisons from reduction to one instance.

## 1. Conclusions

Let $N$ denote input length. Allow as many measured spaces as the input can specify. Each has dimension at most $C\log_2(N+2)$ for a fixed $C$, or satisfies the following hypothesis on the **projection of the ordinary source automorphism group**. It contains at least one of these groups in a natural realization.

* The special linear group.
* The symplectic group of a perfect alternating form.
* The derived orthogonal group of a quadratic form with perfect polar form.
* The special unitary group of a perfect Hermitian form for an order-two involution.

The projection need not be the whole specified group. Neither the choice of type nor the forms, links, lifts, or group generators need be given. Other spaces can have arbitrary dimension and action. Include any further characters already read by ordinary line marks extending every comparison, with homogeneous values on source automorphisms. Test arbitrary simultaneous products of powers of the measured determinants and these characters against prescribed scalars. The small spaces and readable characters may be correlated with the large ones.

**Theorem 1.** The problem reduces to polynomially many parallel ordinary TI decisions followed by **one** further ordinary TI decision. The first round only uses self-comparisons with boundedly many vector matches and an ordinary comparison of the original objects. On a nonempty pair the second instance has exactly the requested projection on the attainable determinant tuples, in the sense that its recorded line values range over precisely the achievable tuples satisfying the tests. Its projection onto original comparisons need not keep their particular determinants.

**Theorem 2.** There is a deterministic polynomial-time **many-one** reduction to ordinary TI when every large dimension is a multiple of $2(q-1)$. More sharply, it suffices that $q-1$ divide each large dimension, and also divide half the dimension whenever its actual classical type uses the alternating Pfaffian test. This includes the even-characteristic orthogonal type with alternating polar form. In particular, for nonsingular symmetric roles in odd characteristic with the indicated orthogonal projection, divisibility by $q-1$ suffices. Over $\mathbf F_3$ this permits any number of correlated even-dimensional orthogonal roles, and over $\mathbf F_4$ it permits arbitrary linked unitary roles of dimensions divisible by three.

**Theorem 3.** Without divisibility, a single instance still suffices when the variation in the hidden multiplier contributions has bounded rank, as specified in Section 6. For fixed individual determinant prescriptions we give a second condition in terms of the support of relations. These conditions need only hold as promises. No rank witnesses or supports are supplied.

These are projection hypotheses on actual automorphisms, not descriptions of which maps are allowed before the tensor equations. For instance the presence of a form on a role cannot guarantee a large group acts there. The theorems apply also with much larger unmeasured data, including in cases where a tensor on each small selection of measured roles would not specify the global comparison.

## 2. Exact equations with hidden coefficients

Use small exterior powers to read dimensions up to $C_0\log_2(N+2)$ with $C_0$ a sufficiently large constant, chosen at least $C$. Record these and the other readable values as $z(g)$. The rest are called large. Denote the exponent vector on the large roles by $d(g)$.

We recall the group description and the short-frame facts of [Simultaneous determinants with hidden classical actions, §§2–6](../ClassicalTensorDeterminants/Correlated.md). Use the original system **before** imposing determinant targets. These facts will be used locally with at most two large roles at a time.

1. In large dimension each projection either contains the special linear group or is in the corresponding form similitudes and contains the indicated perfect subgroup. Use the linear description when available. In even orthogonal type use the perfect polar pairing. For the orbit arguments keep the quadratic refinement when required.
2. The stable derived group projects on the large roles as a product of diagonals of the perfect classical groups. A linked class has a common dimension, with semilinear and possibly dual identifications. The perfect actions on distinct classes lift independently. On each class, after the identifications, arbitrary automorphisms act by the common map up to individual scalars. This follows by passing to projective simple quotients, taking the subdirect product there and then using perfectness to remove the central discrepancies. All of this concerns the projection on the listed roles only.
3. A non-linear role has a perfect form $B_i$ unique up to scalar for the perfect action, using the indicated polar form in even characteristic. For each linked pair there is at least one perfect mixed pairing
$$
         B_{ij}(x,y)=(x^\theta)^t D_{ij}y,\qquad
                  x\in V_i,\quad y\in V_j^{(\eta)} ,
$$
where $\eta=1$ means the space itself and $\eta=-1$ its dual. Here $\theta$ is a field automorphism. In linear type use the choice pairing natural with contragredient. For the form types either orientation admits a pairing with suitable twist. Such pairings are fixed by the stable derived action and their lines are preserved by all automorphisms. For fixed orientation the pairing and twist are determined up to the scalar on the pairing, by the short-frame tests recalled below. There is no such pairing between distinct classes.

For the proof take a nonempty comparison set. Choose forms and mixed pairings in source and target frames, with arbitrary independent normalizations, related projectively by transport. For an ordinary comparison $g$ write $\lambda_i(g),\lambda_{ij}(g)$ for the multipliers in
$$
     B_i'(g_i x,g_i y)=\lambda_i(g) B_i(x,y),\qquad
     B_{ij}'(g_i x,g_j^{(\eta)}y)=\lambda_{ij}(g)B_{ij}(x,y).
$$
The notation $g_j^{(-1)}$ denotes the inverse transpose. These multipliers are ordinary line characters once the normalized matrices have been recovered. A form can take values in its own moving scalar line. To realize $x\mapsto x^\theta$ use the subspace of pure basis powers in the appropriate symmetric power, of bounded degree for fixed $K$.

Write $a_i$ for the proposed determinant on $V_i$, and $n_i=\dim V_i$. Require the following rows when applicable.
$$
\begin{array}{ll}
 a_i \operatorname{Pf}(B_i')=\lambda_i(g)^{n_i/2}\operatorname{Pf}(B_i)
                                  &\text{alternating},\\
 \theta(a_i)a_i\det B_i'=\lambda_i(g)^{n_i}\det B_i
                                  &\text{symmetric or Hermitian},\\
 \theta(a_i)a_j^\eta\det D_{ij}'=\lambda_{ij}(g)^{n_i}\det D_{ij}
                                  &\text{mixed}.
\end{array}                                                               \tag{1}
$$
In the second row $\theta$ is the identity or the Hermitian involution. Use no individual row for linear type. Include both available orientations if desired. In exponents write (1) as
$$
                     A d=b(g).                                             \tag{2}
$$
The vector $b(g)$ consists of frame constants and powers of multipliers. In particular $b(g)=A d(g)$, irrespective of normalization.

**Exactness lemma.** With $g$ fixed, the determinant vectors realizable at the same $z(g)$ and $b(g)$ are exactly
$$
                           d(g)+\ker A .                                    \tag{3}
$$

Indeed take ratios of a proposed tuple to $\det g_i$. On a representative the correction is arbitrary in linear type, trivial in alternating type, a sign in symmetric type and a norm-one element in Hermitian type. The mixed rows determine every other correction in its class from that one, since $\eta=\pm1$. In each class mark all the mixed pairings in the source exactly and pin the other large classes pointwise. All representative perfect actions still lift by the diagonal description. The extension argument of the cited §2 supplies the required representative determinant in linear type, an orthogonal reflection sign in odd orthogonal type and all unitary norm-one values in unitary type. In these last two cases retain the representative form exactly. The alternating representative needs no change. The mixed rows propagate the adjustment, and $A$ of the resulting change is zero. Multiply the independent corrections and precompose $g$.

Here are details of the threshold and preservation of $z$. They avoid a gap assumption on the list of dimensions. Enlarge $C$, if necessary, to dominate the fixed lower rank thresholds of the group description. Keep the readable marks and the exterior marks only up to $C\log_2(N+2)$ during the proof of correction, requiring identity on their output lines. Commutators still lift. For dimensions strictly between this threshold and the large range, include the corresponding **intermediate** roles in the subdirect product argument of item 2. Their projections have the promised perfect subgroups. That argument needs just the simple group and overgroup descriptions, not extension from special to general linear or from special to full isometry for an intermediate role. In particular the rank-one overgroup argument of [Classical projections, §2](../TensorDeterminantDescent/ClassicalOvergroups.md) uses containment of the perfect group. For the odd orthogonal argument short isometries needed there extend in the derived group by the spare-copy construction. Equivalently one can enlarge $C$ at the outset enough for the ordinary lift arguments on the **original** input, before any exterior marks. Then use its stable derived image after imposing the output lines. The homogeneous line conditions retain that image, since all its elements lift.

Intermediate roles have different dimensions from any large class, so their perfect actions are in separate factors. Pin them pointwise for the proof of correction. Thus the controlling dimension for extension is polynomial in $N$ with exponent depending on $C$, the fixed field, arity and reading apparatus, independent of $C_0$. Pinning arbitrarily many bases and marking the pairings costs only fixed-degree polynomial size. Choose $C_0$ large enough for the exponential dimension thresholds of the extension argument on the large classes. Corrections fixing intermediate spaces extend across their omitted exterior marks, which are used in the actual test. This proves (3). In particular a dimension just below the exterior cutoff cannot absorb a correction by being secretly linked to a class just above the cutoff.

## 3. Recovering all rows in parallel

This step explains precisely how ordinary queries give the matrices used in (1). We give the details because detecting a possible mixed pairing in a linked class differs from computing the scalar by which a particular comparison carries it.

In the first batch include an ordinary comparison. If it fails, reject. At each endpoint ask all self-comparison questions matching bounded tuples of bounded-support vectors and covectors used in [the short-frame tests, §§4–6](../ClassicalTensorDeterminants/Correlated.md) on any one large role or any two of equal dimension. The field and arity are fixed. Only the constants for two roles are needed, so the total number of questions is polynomial. Include **all** syntactically possible frame, summand and image choices within these bounds. None of the queries depend on answers.

For an individual role, test short frames of eight vectors admitting elementary transvections or the block diagonal transforms and shear of [the hidden-form test, §§2–3](../TensorDeterminantDescent/Classical.md). Require every coordinate pair to be movable into the frame while the distinguished hyperbolic pair is fixed. On an actual form role the restriction is nonzero, since otherwise these moves force the entire form to vanish. Its multiplier for an elementary frame transform is one, by its characteristic-power order on the frame and nonzero restriction. Elementary transvections on the whole frame exclude a nonzero restriction. In the form test the two diagonal blocks must vanish and the cross block is scalar by elementary matrix units. Transvections with all coefficients determine the field twist and the shear fixes the opposite block. Consequently the distinguished pairing is nonzero, and moves fixing it read the normalized entries uniquely. Use the linear test first. It succeeds for the full linear group. Otherwise a correct hyperbolic frame exists by the sparse restriction and extension results cited above. This yields the actual form up to scalar.

For a pair of roles use both orientations, taking duals when appropriate. First test for an eight-frame on each on which the indicated first-frame transforms lift with the second fixed. Require also that each coordinate pair can be split into two summands on either side with each of the four resulting pairs movable into the two frame spans. Existence rules out a mixed pairing, since invariance under the first-frame transforms forces its restriction to be zero and the splittings would then force every entry zero. Conversely this test is available in independent classes, and on the same side of a linear class where no invariant pairing exists. Indeed in the latter case choose jointly independent frames and split the input pairs into independent pairs. In independent classes use separate Witt moves or separate linear moves.

Where the exclusion test fails there is an actual mixed pairing. Use two sparse frames with a candidate invertible mixed matrix $D_0$ normalized at position $(1,5)$. Check the simultaneous frame transforms $M,N$ with $(M^\sigma)^tD_0N=D_0$ from §5 of the cited test. Perform the splitting-and-moving checks fixing the distinguished first and fifth vectors. To recall why the values are unique, the true restriction is nonzero by splitting. Writing it as $X^tD_0$ gives $X M^\theta=M^\sigma X$ by the characteristic-power order of the transforms. Matrix units on each half and the shear force $X$ to be a nonzero scalar and $\theta=\sigma$. In the full linear template elementary transvections alone give this conclusion. Thus in every successful splitting the four modeled values add to the true entry divided by the distinguished scalar. Existence of these frames uses only the two-role case of the sparse construction. For linear duals use paired frames. For form types realize the pullback of a hyperbolic frame form by addition on two independent frames, and move split pairs by Witt extension. This yields the matrix in each endpoint's own bases up to scalar.

All frame tests here are local. We have dropped the simultaneous cross matches of the earlier proof. The separate endpoint matrices can consequently have unrelated normalizations. In particular equating their determinants without the multipliers in (1) would in general be incorrect.

## 4. The second round

For each recovered pairing use the ordinary line carrying its multiplier on the **same** comparison, as in Section 2. Introduce one free scalar line per proposed $a_i$. Tie the lines by the rows of (1), and impose the input equations on these proposed determinants and on the actual readable values $z(g)$. All are multiplicative equations with known constants. Use tensor products, powers, duals and based isomorphisms of lines. Pack the entire system by [three-character packing](../DeterminantCharacterReductions/ThreeCharacters.md) with zero output characters.

A true comparison lifts by taking its real determinant values. Conversely every accepted comparison gives $g$ and proposed determinants satisfying (2). By (3) a comparison realizing every proposed value with the same $z$ exists. This proves Theorem 1. If the required matrices were supplied with their transport property, only this one ordinary instance would be necessary.

## 5. Eliminating the first round

Suppose the powered multipliers in (1) are constant over the comparison set. A sufficient condition is the divisibility in Theorem 2. More generally it is enough that every homogeneous powered multiplier is trivial on the original source group. This statement is independent of normalization. Then $b(g)$ is constant. By (3) the attainable tuple set is
$$
                        \{d:Ad=b\}\ \times\ \{z(g)\}.                        \tag{4}
$$
Each row of $A$ uses at most two coordinates. Therefore the first set in (4) is determined by all its projections to at most two coordinates. Indeed membership in those projections guarantees each defining row, whether or not that row was discovered.

Keep one ordinary comparison to carry $z$. For each singleton and each pair of large coordinates and every prescription on them take the ordinary TI test of [the fixed-list theorem](../ClassicalTensorDeterminants/Correlated.md) ignoring the rest. Use no answers. For each such list $J$ and prescription $u\in R^J$, use variables $t_{Ju}$ in $R$ and impose
$$
      \sum_u t_{Ju}=1,\qquad d|_J=\sum_u t_{Ju}u,\qquad
      t_{Ju}=0\ \text{unless its test succeeds}.                             \tag{5}
$$
Successful prescriptions form a coset of an $R$-submodule. Every affine combination lies in that set and every member occurs. No division over $R$ is used.

Realize each variable by the shift between copies of $R$ with translations marked and use addition relations to impose linear equations. On both sides of a guarded variable place the first object of its test above position zero and the second above each remaining position. Any nonzero shift is possible exactly when the objects are isomorphic. Coordinate algebras, record sets and direct sums implement this by [guarded arithmetic](../TensorDeterminantDescent/Classical.md). Tie a shift to a line by mapping the coordinate idempotent at $r$ to $\omega^r e$ for generator $\omega$ and line frame $e$. Add the requested equations on $d,z$ and pack.

Every genuine solution lifts. Conversely (5) enforces all rows with their constant right side. Apply (3) to the main comparison without changing its $z$. This proves Theorem 2 without requiring compatible choices of representatives or frames in the independent short tests.

## 6. Varying multipliers with short obstructions

First impose arbitrary equations exclusively on the directly readable values. Keep that comparison mandatory. On a nonempty resulting pair use its restricted source group $G_0$ fixing these equations homogeneously. It retains the perfect actions in projection, since commutators satisfy the equations. Let $y(g)$ list just the readable combinations still used in the remaining mixed equations, possibly none. Write $b_0(h)=A d(h)$ on $h\in G_0$, with frame constants removed.

**Theorem 3, precise version.** Suppose the image
$$
                     H=\{(b_0(h),y(h)):h\in G_0\}
$$
is generated by at most $k$ elements, for fixed $k$. Then the problem reduces to one ordinary TI instance. In particular bounded rank of the powered multipliers suffices for any number of individual prescriptions or any number of tests using only large determinants. It also suffices with a bounded number of further readable combinations. The number of independently correctable large classes can be arbitrarily large.

**Proof.** On the restricted comparison set let $(b_*,y_*)$ be the values for one comparison, used only in the proof. By (3) the exact profile on $(d,y)$ consists of
$$
                       (Ad,y)\in (b_*,y_*)+H .                              \tag{6}
$$
Each left coordinate uses at most two entries of $(d,y)$. Some set of at most $k\,\omega(q-1)$ coordinates on the right is injective on $H$, where $\omega(m)$ counts distinct prime factors. Indeed for each prime $p$ choose coordinate restrictions separating $H[p]$, a vector space of dimension at most $k$, using the order-$p$ subgroup of $R$ as the scalar copy of $\mathbf F_p$. Take at most $k$ by choosing independent restrictions. The resulting common kernel on $H$ is zero since any nonzero finite subgroup contains an element of prime order.

A point outside the coset in (6) already fails on these coordinates or on adding one more coordinate. In the latter case the original selected coordinates determine a unique candidate in the coset and the extra coordinate witnesses the mismatch. Pulling back gives a failed projection of the profile on at most $2(k\,\omega(q-1)+1)$ positions of $(d,y)$. Thus use (5) on **all** lists up to this constant size, including specified values of $y$ as ordinary line tests, and impose the final equations. The fixed-list result applies in each guard to the enlarged polynomial input after readable conditions, since the projected groups still contain the perfect actions. It chooses its own thresholds. A guard for a specification on readable positions alone is already ordinary. This proves the assertion. $\square$

**Short relations.** More generally let $D$ be the direction subgroup of the profile of $(d,y)$ after the initial readable tests. If $D^\perp$ is generated by words of support at most a fixed $k'$, (5) on lists of length at most $k'$ suffices. Indeed $D^{\perp\perp}=D$ in $R^a$ by finite abelian character duality, and a violation of a generator is detected on its support. This applies the local-projection principle of [candidate flags](../BalancedCubeDeterminants/Implicit.md) to the measured classical roles themselves, without candidate flag data. It can apply at unbounded multiplier rank.

## 7. Why the multiplier qualification matters

Take two odd-dimensional linear roles of the same large dimension over $\mathbf F_3$ tied by a specified identification $V_1\otimes L\simeq V_2$ for a moving line $L$. A comparison satisfies $g_2=c g_1$ in model coordinates, where $c$ is the line scalar. Its determinant ratio is $c$. Take $t$ independent copies with a product constraint on the $t$ lines requiring product $-1$ by opposite vector markings on the product line. Every list missing at least one of the $2t$ large roles permits the all-positive prescription on the listed roles, but the entire prescription is impossible. Each large role has full linear projection on source automorphisms. Here the explicit lines make the constraint directly available. This example disproves an inference from local marginals alone. It gives no lower bound on arbitrary reductions.

**Applications and scope.** Apply the results to residual multiplicity spaces after a transported filtration, keeping frame ratios in the prescribed constants and ignoring multiplicities killed by the character order. Over the ternary field this treats arbitrarily many correlated even-dimensional orthogonal factors, without supplying the links, whenever the actual derived projections are large as above. The observation applies to products of determinants on the odd-length layers of [commuting isometries](../IntermediateTensorClasses/FilteredClasses.md) and to additional measured spaces recorded alongside an [order-two comparison](OrthogonalDescent.md), provided the full ordinary system has the required projections. On a general tensor no large-projection hypothesis follows just from an orthogonal, unitary or special-linear requirement. The two-round construction does not remove this hypothesis or prove an unrestricted many-one reduction.
