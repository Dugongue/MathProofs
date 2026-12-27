# Probing large projected groups by lines and planes

Let $X$ be a marked space of dimension $d\ge7$ over $k=\mathbb F_3$ in a polynomial diagram for ordinary tensor isomorphism. It can be a subquotient with its induced map. Denote the projected source automorphism group by $G\le\mathrm{GL}(X)$. Elements of $G$ need not lift coherently on other vertices.

**Theorem.** With polynomially many ordinary tensor decision queries one can recognize the following union, with no supplied form, and recover generators of $G$ and a projected transporter on this union whenever the diagrams are equivalent.

* $G$ contains $\mathrm{SL}(X)$.
* $G$ contains the symplectic group of some nondegenerate alternating form.
* $G$ contains the special orthogonal group of some nondegenerate symmetric form.

Thus one can read the sign on $X$ or reduce any joint sign question to prescribed maps on $X$. This includes the output quotient of [the cubic reduction](../JointDeterminantRecoveryAndASingleCubicKernel/ten-cubic.md).

## Small images of differences

For any specified line or plane $P$ compute generators of
$$
G_P^0=\{g\in G:(g-I)X\subseteq P\}.
$$
Pin the identity on $X/P$ by the quotient arrow and fixed basis. Extend the prescription one basis vector of $X$ at a time by trying all additions from $P$. For generators use point stabilizer transversals in this order, trying every feasible next image with the preceding vectors fixed and completing one representative for each. This costs polynomially many tests since each next image is in the given vector plus $P$. Only projected matrices are needed. In particular we know
$$
F(P)=\bigcap_{g\in G_P^0}\ker(g-I).
$$
All pins retain the original equations. Vector pins use a column map from a fixed space with shift and first vector. Inclusions and quotient arrows, with separate ports and coordinate projections on a direct sum, pack into a fixed signature as in [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

This procedure never enumerates the orbit of $P$. It uses pointwise fixation of its quotient on a single presentation.

## A group lemma

Suppose $G$ contains the indicated special orthogonal or symplectic group of $B$. Then either $G$ contains $\mathrm{SL}(X)$ or $G$ preserves the line of $B$.

Here are some details on the classical spaces used in the proof. Nondegenerate symmetric forms over $k$ of given dimension are classified by determinant, since two equal diagonal entries can both be negated by the sum and difference basis. Vectors of equal nonzero norm can therefore be matched by an isometry of determinant one using the complements and a reflection. Nonzero isotropic vectors can likewise be matched by completing to hyperbolic pairs and matching the complements. For alternating forms use symplectic bases.

On a nondegenerate symmetric space of dimension at least four the linear span of its special orthogonal group is the full matrix algebra. In an orthogonal basis the determinant-one diagonal signs separate the basis lines, so their span contains the coordinate projections by averaging against the distinct sign characters. Each basis vector can be carried to a vector of the same norm with nonzero entry in any other given position. For equal norms take the second vector itself. For opposite norms add to the second vector another of its norm if available, or two vectors of the first norm otherwise. Sandwiching by the projections gives every matrix unit.

For nonzero $x$ let $L_x$ consist of $y\in x^\perp$ with $I+x B(y,-)\in G$. It is a vector space since these matrices multiply by addition and the ground field is prime. It is invariant under the stabilizer of $x$ in the given classical group. If it contains a vector outside $kx$ then $L_x=x^\perp$. For nonisotropic $x$ use the full span on its complement. For isotropic $x$ split off a hyperbolic pair $x,z$ with $B(x,z)=1$ and complement $U$. The stabilizer acts irreducibly on $x^\perp/kx$ by the preceding span result or symplectic transitivity. It can also shift any nonzero $u\in U$ by arbitrary multiples of $x$. Indeed send $z$ to $z+w+c x$ and each $u$ to $u-B(u,w)x$ for $w\in U$, choosing $c$ to keep the norm of $z$ in the symmetric case. These maps preserve the form and have determinant one. Thus a nonzero projection gives the full space.

Once one such $L_x$ is full, conjugation gives all transvections along each direction in the orbit of $x$. That orbit spans by irreducibility. Choosing a basis from it gives every elementary shear and hence $\mathrm{SL}(X)$.

If $G$ does not preserve the form line it contains the corresponding classical groups for two nonproportional forms $B,B'$ of the same type. There is a vector $x$ with $B(x,-),B'(x,-)$ independent, since a linear map preserving every line is scalar. In the alternating case the two symplectic transvections on $x$ give the required $L_x$ immediately.

In the symmetric case choose a plane $P$ containing $x$ nondegenerate for both forms and with $P^\perp\ne P^{\perp'}$. To see existence, let $B'(v,-)=B(Av,-)$. Exclude the second vector from $\langle x,Ax\rangle$, ensuring distinct complements. For each form degeneracy excludes a third of all vectors when $x$ is isotropic. Otherwise degeneracy is zero norm on the nondegenerate complement of $x$. In dimension $j=d-1$ that fraction is at most $1/3+(2/3)3^{-j/2}$ by averaging the three additive characters of the norm. Each nontrivial character average has absolute value $3^{-j/2}$ by diagonalization and the three-term quadratic sum. The two exclusions and the plane together leave a positive fraction.

Both involutions acting by minus one on $P$ and identity on their respective complements lie in $G$. Their product is nonidentity, fixes $P$ pointwise and induces identity on $X/P$. Such maps in $G$ form an additive subspace of $\operatorname{Hom}(P^\perp,P)$ stable under right composition by the special orthogonal group of $P^\perp$. By the full-span result it contains all maps into some nonzero line $kx_0\subset P$, by composing a nonzero map with rank-one operators. Hence $L_{x_0}$ contains $P^\perp$, proving the lemma.

## Reading the hidden form

First test the elementary generators of $\mathrm{SL}(X)$ by exact matrix pins, handling success separately. Otherwise a promised group lies in the similitude group by the lemma. Every element of $G_P^0$ for a line or plane is then an isometry. A multiplier different from one would force its fixed space of dimension at least $d-2$ to be totally isotropic. For an isometry the fixed space is the perpendicular of the image of $g-I$.

For a symplectic group we have $F(kx)=x^\perp$ by the transvection along $x$. In the special orthogonal case we have $F(P)=P^\perp$ for **every plane**, including degenerate planes. On nondegenerate planes use the negative identity on the plane and identity on its complement. For a degenerate plane with basis $x,y$ set
$$
A=x B(y,-)-y B(x,-).
$$
It is skew-adjoint of rank two with image $P$. On $P$ it has trace and determinant zero by degeneracy, so $A^3=0$. The Cayley transform $(I+A)(I-A)^{-1}$ is a determinant-one isometry whose difference from identity has image $P$.

For each basis vector and each sum of two distinct basis vectors recover the line of $B(x,-)$. In the alternating case use the annihilator of $F(kx)$. In the symmetric case intersect the annihilators of $F(P)$ for two planes meeting in exactly $kx$. Use both routines as candidate tests. These lines recover the form up to a single scalar: impose by linear equations that each row lies on its prescribed line and each pair sum lies on the prescribed sum line. The basis rows of the true form are independent, so all row multipliers coincide. Reject an unsuccessful candidate, requiring a one-dimensional solution of the correct type and full rank.

Verify containment of the proposed classical group by exact generator tests. This makes recognition sound on arbitrary inputs. The group lemma then certifies the upper similitude bound. For completeness here are polynomial generating lists.

* In a symplectic basis take all symplectic transformations on at most two hyperbolic pairs extended by identity. These can compress any nonzero vector into one pair, merging two occupied pairs at each step by symplectic transitivity there. By conjugation they generate all symplectic transvections. Such transvections generate the group: match any two nonorthogonal vectors by a transvection along their difference, otherwise use an intermediate vector outside two hyperplanes. After fixing the first vector match its partner by the same argument inside the affine hyperplane of prescribed pairing. The forbidden equations cut proper affine hyperplanes there, and the differences are perpendicular to the fixed vector. Continue on the orthogonal complement.
* In an orthogonal basis use reflections on nonisotropic vectors supported on at most four coordinates. They generate the orthogonal group. Indeed in any nondegenerate symmetric space reflections suffice by matching nonzero-norm vectors of equal norm using their difference or their sum followed by a sign correction, and then inducting on the complement. For a vector with more than four occupied coordinates, if both diagonal signs occur, take two of one sign and one of the other. Their combined norm equals a single entry of the majority sign. If all signs agree take four, with norm equal to one entry. Compress within this coordinate space by reflections and repeat. Every reflection is thus conjugate under the generated group to a listed one. All pairwise products of listed reflections generate the special orthogonal group by determinant parity.

## Exact projection and adaptive use

In the special linear branch use the identity and a reflection as representatives for the two possible determinant classes between specified frames. In the form branches recover the form on each side. If ordinary equivalence holds, the transported form line is the detected line, by the explicit $F(P)$ procedure applied to the conjugate group. For each nonzero multiplier construct a comparison by diagonalization or symplectic bases when possible. In the symmetric case include also its composition with a reflection. This list covers the cosets modulo the verified source group of determinant-one isometries. In the alternating case every isometry is already special by generation. Each represented coset is entirely feasible or entirely infeasible, so one exact pin decides it. Self-comparisons give generators together with the verified subgroup generators. Cross-comparisons give a projected transporter.

For the cubic sign take $X=N=S^2V/Q$ and include the quotient product. Read the generator and transporter determinants with the fixed frame correction. This resolves the cubic test on the stated projection classes, including the [exponential marking-orbit example](eleven-geometry.md). No generator of the full diagram group was assumed available.

More generally one may pin a projected transporter, the identity, and each projected generator separately and continue with the remaining sign problem. This operation also works at polynomial depth interleaved with bounded-list markings. In a source chain pass from each group to the kernel on the next such space. Representatives of **generators** of the quotient suffice, since together with the kernel they generate the group. For each generator fix its image matrix and complete just one feasible continuation to terminal depth. On ordinary list steps take the usual point stabilizer transversals. With polynomial total diagram length and polynomially constructible successive choices, a polynomial number of greedy continuations suffices by descending induction. On each feasible continuation the marked target is isomorphic to the corresponding marked source, so the projection test transfers. This is the same kernel argument as in [Joint signs from bounded-degree transporter equations](../JointDeterminantRecoveryAndASingleCubicKernel/ten-joint.md), now allowing exponentially large projected actions.

The method recognizes a large classical **image**. A large simple matrix factor in a linear span does not imply such an image. An unrestricted reduction still needs to handle other groups and to locate useful subquotients when the full output projection fails these tests.

## An explicit test on the surviving factors

Here is a deterministic way to combine the result with the joint linear category without assuming that its matrix factors are independent. At a fixed truncation degree and with a positive ordinary comparison, use its partial isometry to match one occurrence for each odd surviving factor orbit. Use the whole underlying ternary space of that occurrence. Every isomorphism respects these matched subquotients. In transported bases their determinant product times the reference correction is the desired sign. Include the subquotients with their flags as forced vertices. This does not change the projected transporter set.

At the source, while an untreated large vertex passes the recognition test, fix it pointwise and remove it from the list. Scan in any fixed input order, testing again after each success. The new projection tests are on the **kernel** of all previous actions. If all remaining vertices have logarithmic dimension, or logarithmic matrix size with a forced coefficient-field action, this gives a polynomial algorithm. Otherwise it reports no conclusion. Indeed the partial isometry is used once to identify the original vertices. On every continued feasible branch the target partner of each vertex is already known. For removed vertices the prescribed matrices give their signs. For the rest use the exterior and norm tests on the original occurrences, retaining all exact pins. The preceding kernel argument now supplies the whole sign set. The scan takes at most one successful stage per occurrence and polynomially many failed membership checks, without searching for an optimal order.

A simpler case arises when the output itself passes recognition. No truncation or coefficient-field structure is needed. Conversely a large matrix factor over a proper extension seen on its underlying ternary space can fail this test. The [independent action test](eleven-arithmetic.md) can apply in that situation if a compatible ambient action is available. The [syzygy permutation test](eleven-algebra.md) gives another source of markings before the scan. These criteria make no assumption that separate large images remain large after the first pin.

## Extension fields when only a sign is needed

Let the vertex be linear over a specified extension $E/k$ of polynomial degree, in aligned frames. Assume the projected group contains $\mathrm{SL}_a(E)$, testable by pinning elementary shears with coefficients in a ternary basis of $E$. These generate by addition and elimination. There is a direct test for the sign on this vertex even if the determinant subgroup of $E^\times$ is unknown and the extension degree is large.

On a cross-comparison require the first $a-1$ basis vectors to go to their counterparts and the last line to the last line. Every feasible map $f$ can be changed to this form by precomposition with a lift of $f^{-1}\operatorname{diag}(1,\ldots,1,\det_E f)$. Thus the remaining multiplier has exactly the original determinant. Test its norm by iterating cubing and multiplying the conjugate line maps, then pinning the ground-field sign. Only polynomial dimensions are used. The sign of a known field identification must be restored if the aligned frames involve a twist.

The same normalization preserves **all** requested signs on other vertices for $a\ge2$. Each elementary shear has order three. Given any lift, its fourth power is still a lift of that shear and has positive sign on every vertex. Products supply simultaneous positive lifts of every special-linear matrix. This proves exactness with arbitrary other sign conditions still imposed. In particular on a list of matched extension-linear vertices one can do this successively if the next special-linear subgroup still projects from the source group fixing the previous vertices pointwise. That sufficient condition is checked by elementary pins. One keeps the earlier last-line multipliers variable throughout the actual query. If they are normalized first, pointwise fixation by each later correction preserves their values. All normalized determinant signs are then available in a single diagram without enumerating any field units. For $a=1$ only the norm test is needed.

This is a sign procedure, not a claim to recover a full projected generating set over arbitrary extensions. Its proof uses only the projection and positivity of lifts, without any bound on the tensor degree of the other actions.
