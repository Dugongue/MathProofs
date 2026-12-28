# Unique frames for classical components in defining characteristic

## Statement

Let $\mathbf G$ be split simply connected simple over $\overline{\mathbb F}_p$. Put $q=p^f$, $F=\gamma\,\mathrm{Fr}_q$, $L=\mathbf G^F$ and $S=L/Z(L)$. Use types $A_r,B_r,C_r,D_r$, allowing the ordinary twists $\,{}^2A_r,{}^2D_r$. Use $C_r$ for the common finite type $B_r=C_r$ at $p=2$. Include $A_1$ and start $D_r$ at $r=4$. Take models with $L$ perfect and $S$ nonabelian simple, subject to the finite exceptions of the [frame verification theorem](../FiniteFieldTensorEPAudit/algebra.md). Triality, special twists and exceptional types are outside this statement.

For a fixed model and fixed embedded quasisimple matrix group $J$ in defining characteristic, suppose $Z(J)$ has order prime to $p$, $J/Z(J)\simeq S$ and $J$ acts semisimply on the designated grades. A frame is a surjection $\theta:L\to J$ encoded on the fixed model generators.

**Theorem.** A polynomial-time verifier can retain exactly one frame of $J$, with exactly one binary transcript. There is no restriction on weights, multiplicities, occurrence of the natural module, rank or field exponent. From a valid frame one can also compute the retained one using uniquely verified coordinates.

The assertion selects a frame within a model. Choosing the subgroup and model are separate problems. Use the digit, group and outer coordinates of [the frame proof, Sections 1–4](../FiniteFieldTensorEPAudit/algebra.md), including the central lifting theorem there. Thus the frames form a torsor under $\operatorname{Aut}(S)$ by precomposition, including all central kernels. Use the [fixed arithmetic rules](../FiniteFieldTensorEPAudit/circuits.md) for field models, complete sorted factorization, pivot choices and padding. The classical natural projective representation realizes $\mathbf G/Z(\mathbf G)$ on geometric points, with the spin covering in types $B,D$. For root and torus conventions see [Steinberg's lectures](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf).

## 1. Pull back a fixed basis

Work in pinned split coordinates over $E=\mathbb F_{q^{|\gamma|}}$ and the specified compositum $B$ with the input field. Let $\psi_i$ be the rational algebraic representation in digit $i$. Its differential
$$
       D_i : \mathfrak g(E)\to\operatorname{End}_B(V_B)
$$
is **$E$-linear**. Read the root vectors from the linear terms in the corresponding root polynomials and the simple coroots from brackets of opposite vectors with the fixed signs. The simple coroots are a basis of the torus Lie algebra by simple connectedness.

Choose the first digit with $D_i\ne0$. Such a digit exists. A nonzero restricted highest weight has some simple coroot coefficient $0<a<p$ and the associated differential acts as $a\ne0$ on a highest vector. All zero digit weights would make the representation trivial.

For $s\in S$ let $\theta'=\theta\circ\operatorname{Inn}(s)$, using the central lift of the inner action. For any lift $x\in L$ of $s$,
$$
       D_i'=D_i\circ\operatorname{Ad}(\mathrm{Fr}_p^i x).             \tag{1}
$$
Indeed the digit actions precomposed by those algebraic inner actions give the required finite tuple by the Frobenius diagonal formula. Their constituents remain restricted and the finite matrix span is unchanged, so digit uniqueness applies.

The first index $i$, the image of $D_i$ as an $E$-subspace and its ordered echelon basis are unchanged. Expand entries of $B$ in fixed $E$-coordinates for this echelon procedure. Pull that basis back to $\mathfrak g(E)$ by linear equations with free entries zero. Under (1) the resulting vectors transform by the inverse adjoint action, up to vectors in the differential kernel. Write $X_a$ for the natural Lie matrices of the pulled-back vectors.

## 2. The kernel in small characteristic

After scalar extension the kernel is invariant under the algebraic group, so decomposes under the split algebraic torus into a toral part and full root spaces. Algebraic characters distinguish the roots also at small primes. The Weyl group is transitive on each root length, so the missing root spaces come in entire lengths. They cannot all be missing by taking brackets of opposite vectors.

Thus in a simply laced type no root spaces are missing. In $B_r,C_r$ at odd $p$ neither length can be missing. Indeed a bracket between a long and a short root yielding a short root has coefficient $\pm1$, and a bracket between two short roots yielding a long root has coefficient $\pm2$, already in the rank-two subsystem. In $C_r$ at $p=2$ the first bracket still works, so only the short length can be missing.

**Symplectic type at $p=2$, including $A_1$ via $\mathrm{SL}_2=\mathrm{Sp}_2$.** Write $J_0$ for the standard alternating matrix with ones in partner positions. For a natural Lie matrix $X$, the matrix $XJ_0$ is symmetric. Put $\pi(X)=\operatorname{diag}(XJ_0)$ as a column. This is onto since the long roots give the coordinate columns. It kills the toral space and all short roots, so kills the full ambiguity of the pullbacks. In rank one the only root length survives and gives the coordinate columns. For $g\in\mathrm{Sp}_{2r}$,
$$
           \pi(gXg^{-1})=g^{[2]}\pi(X)
$$
where the superscript squares each entry. This follows by taking the diagonal of $g(XJ_0)g^t$ in characteristic two. Retain the first independent columns among the projected pullbacks until obtaining an invertible matrix $P$. Under (1) it changes to $g^{-1}P$ for $g$ the natural matrix of $\mathrm{Fr}_p^{i+1}x$.

**All remaining cases.** Every kernel vector is toral with zero root differentials by bracketing with the root vectors. Its natural matrix commutes with all natural Lie root matrices, which generate the full matrix algebra as shown below. Thus every ambiguity in the $X_a$ is scalar. Take the ordered tuple of all $X_a X_b-X_b X_a$. Its span contains all natural Lie root matrices. Indeed the pullbacks together with the kernel span the whole Lie algebra. At odd $p$ each root vector occurs in the bracket span by bracketing with its own coroot. At $p=2$ the remaining types are simply laced of rank at least two, where a bracket for two adjacent simple roots has coefficient $\pm1$ and Weyl conjugacy supplies all roots.

Here is the generation check. In type $A$ the off-diagonal units generate all matrices. In paired coordinates of $B,C,D$, write $\bar a$ for the partner of $a$. Each $E_{ab}\pm E_{\bar b\bar a}$ for positions from distinct pairs occurs with prescribed signs up to a nonzero factor. For three distinct pairs, multiplying the matrices at $ab$ and $bc$ gives $E_{ac}$. The remaining paired units follow by multiplication through a different pair. For just two pairs the long roots of $C_2$ give $E_{a\bar a}$ directly. In $B_2$ at odd $p$ square a short root Lie matrix to get a nonzero multiple of this unit. Their opposite products give the diagonal projections, isolating all cross-pair units. In $B$ there is one extra unpaired position. The short roots have nonzero entries from it to a paired position and from its partner back to it. Multiplication by the paired units isolates both directions.

## 3. Recover a projective basis

Use the natural coordinate space over $K=\mathbb F_q$, except for $\,{}^2A_r$, where $K=E=\mathbb F_{q^2}$. In $\,{}^2D_r$ the standard pinned diagram action on the natural representation is conjugation by the swap $R$ of the last pair. Use a fixed basis of vectors fixed by $v\mapsto Rv^{[q]}$. These include the earlier coordinate vectors and, on the final pair, $(t,t^q)$ for $t$ in a basis of $E$ over $\mathbb F_q$. In these coordinates the natural matrices of $L$ and of $\mathrm{Fr}_p^i L$ lie over $K$, and the quadratic form has coefficients in $K$. Conjugate the commutator tuple into these coordinates and then expand the matrices coefficientwise on a fixed $K$-basis of $E$. The resulting tuple over $K$ transforms by the same conjugation. It still generates the full matrix algebra, since scalar extension contains the original tuple. In the other commutator cases use the original tuple directly.

Let $d$ be the natural dimension. On the ordered tuple in $M_d(K)$ form a word basis starting with the identity, scanning successive right products by tuple entries in fixed order and retaining independent products until the span stops growing. The retained word positions and multiplication constants are invariant under simultaneous conjugation. In this **abstract based algebra** use the [fixed matrix-unit construction, Section 4](../FiniteFieldTensorEPAudit/circuits.md) to obtain a system of matrix units. Evaluate them in the original natural matrices. Take a first nonzero column of the first diagonal unit and apply the first column of matrix units to it to form an invertible matrix $P$. Any such starting vector differs only by a nonzero scalar. Thus $P$ is projectively equivariant even though the choice of starting vector need not be equivariant.

Combining both constructions gives
$$
      [P_{\theta\circ\operatorname{Inn}(s)}]
             = \iota(\mathrm{Fr}_p^j s)^{-1}[P_\theta],               \tag{2}
$$
where $\iota$ is the natural projective representation in the chosen basis, $j=i$ for commutators and $j=i+1$ for the symplectic projection. The field automorphism in (2) is applied in the pinned model **before** changing to a descended basis. It permutes $S$ bijectively since it commutes with $F$. The exponent $j$ is constant on each inner orbit.

## 4. Normalize the transported form

In split type $A$ put $P_0=I$. In the remaining cases use the standard form $h$ in the chosen coordinates. It is Hermitian in $\,{}^2A$ (rescale the antidiagonal form by a fixed scalar if necessary), alternating in $C$, and quadratic in $B,D$. On the column index space take the pullback $h_P$ along $P$. By (2), it is unchanged on each inner orbit up to a scalar norm in the Hermitian case, or a scalar square otherwise.

Normalize a Hermitian form by making its first nonzero diagonal value in a fixed spanning test list one. Such a list uses the basis vectors and $e_a+t e_b$ for $t$ in a basis of $K$ over $\mathbb F_q$, by nondegeneracy of the trace pairing. In the other cases normalize the first nonzero coefficient to one if it is a square and to a fixed nonsquare otherwise. In odd characteristic take a nonsquare by repeated square roots of $-1$ until impossible. This terminates at an element of full two-primary order. These rules produce an identical form $h_*$ on the entire inner orbit. It is isometric to $h$ since $h_*$ is the pullback along a scalar multiple of $P$.

Construct $P_0$ using only $h_*,h$ with $h_{P_0}=h_*$. Here are fixed-rule algorithms for the required isometries, by reducing both forms to common coordinates.

* For the alternating form split off hyperbolic pairs by linear solving. For the Hermitian form take orthogonal complements of norm-one vectors, using the test list and a scalar norm preimage. In the quadratic extension a square root of a base-field square in the base field suffices. For a nonsquare $c$, a square root upstairs has norm $-c$. Correct the sign by a power of an element of full two-primary order upstairs obtained as above. Its norm has full two-primary order downstairs by cyclicity.
* For odd characteristic quadratic forms diagonalize, normalize each coefficient to one or a fixed nonsquare $\nu$, and replace pairs of $\nu$ by pairs of ones. Indeed $x^2+y^2=\nu$ gives the required orthogonal change using columns $(x,y),(-y,x)$. Solve by linear factorization if $-1$ is a square, and by the preceding quadratic norm procedure otherwise. The parity of the nonsquare count is intrinsic by determinant.
* In characteristic two for type $D$ split the nondegenerate polar form into planes. In each plane choose a vector of value one by inspecting two basis vectors and their sum, then rescaling. Give it a partner of polar pairing one. The plane becomes $x^2+xy+b y^2$. Adding multiples of the first vector to the partner changes $b$ by $t^2+t$. By prime-field linear solving reduce it to zero or a fixed absolute-trace-one value. The zero case is hyperbolic. Two identical anisotropic planes contain a totally singular plane, the diagonal copy, so split into two hyperbolic planes. Explicitly give a first singular vector a partner pairing to one and adjust the partner by that vector to make it singular. Project the second independent vector of the totally singular plane to the orthogonal complement, where it stays nonzero singular, and repeat. The parity of the anisotropic count is intrinsic. For a nontrivial additive character $\chi$ the sum of $\chi(Q(v))$ is $q$ on a hyperbolic plane and $-q$ on an anisotropic plane, since all nonzero fibers have equal sizes by scalar squares and the zero fibers have sizes $2q-1$ and one respectively. These sums multiply on orthogonal sums.

Use first choices in fixed coordinates throughout. It follows that $P_0$ is constant on the inner orbit and
$$
                        C_\theta=[P_\theta P_0^{-1}]
$$
in the formed cases is projectively an isometry.

## 5. Remove inner and outer ambiguity

Let $\Delta$ be the $F$-fixed geometric adjoint group in natural projective coordinates. It contains $\iota(S)$. Use the fixed toral representatives $t_z$ of [the diagonal classes, Section 3](../FiniteFieldTensorEPAudit/algebra.md), projected into the same coordinates, to form a list $\mathcal D$ for $\iota(S)\backslash\Delta$. Indeed for any geometric lift $g$ of a point of $\Delta$, $g^{-1}F(g)$ is central, and changing the lift changes this element by a central coboundary. Conversely representatives of these central classes produce all cosets by solving $t_z^{-1}F(t_z)=z$. Their number is at most the order of the geometric center on points, polynomial in rank.

In split $A$, $C_\theta$ lies in $\Delta$ by rationality of the projective matrix. In unitary type the projective fixed condition is exactly preservation of the standard Hermitian matrix up to similitude. In type $C$ use the symplectic isometry. In odd-dimensional type $B$ adjust an orthogonal isometry by $-1$ if needed to make its determinant one. Thus these cases all lie in $\Delta$.

For type $D$ enlarge $\mathcal D$ by the list $\mathcal D[R]$, where $R$ swaps the last hyperbolic pair in split coordinates. It commutes with the defining semilinear map also in the nonsplit case. Over the closure the natural spin image is the identity component of the orthogonal group. To recall the dimension argument, the spin image is connected of dimension $d(d-1)/2$ by its finite covering kernel, while the orthogonal tangent space has precisely this dimension since the condition on $X$ is that $v\mapsto b(v,Xv)$ vanish identically for the nonsingular polar form $b$. This works in characteristic two. Any isometry normalizes the identity component. Conjugacy of maximal tori there reduces it, up to the component, to the normalizer of the standard diagonal torus. Its distinct weight lines are the paired coordinate lines. The resulting signed permutations all occur in the isometry group, and precisely the even sign changes occur in the connected component by the type $D$ Weyl group. The kernel on the lines is the diagonal torus. Thus the two components are distinguished by $R$, also in characteristic two. Scalar isometries lie in the identity component, so the two lists remain disjoint in projective coordinates. Multiplying by $[R]$ on the right when necessary puts $C_\theta$ in $\Delta$ by the rational structure used in Section 3.

Consequently in every case there is a unique pair
$$
                    C_\theta=\iota(\mathrm{Fr}_p^j s)\delta,
             \qquad s\in S,\quad\delta\in\mathcal D,
$$
using the enlarged list in $D$. Guess this pair and verify equality projectively with the unique positive Bruhat coordinates of $s$. Computing the natural matrix uses that same lift word evaluated in the natural representation. No test for nonmembership in a spin image is needed. By (2) the frame $\theta\circ\operatorname{Inn}(s)$ now has $C=\delta$. It is the only frame in its inner orbit whose $C$ belongs to this list, by disjointness of the cosets and faithfulness of $\iota$.

Finally run this inner normalization on the precompositions of $\theta$ by **every** fixed lifted outer representative, in fixed order. Each precomposition has unique digit data. Its first nonzero digit can differ from that of $\theta$. The resulting set consists of one frame for every inner orbit, independently of the starting frame. Retain the lexicographically first finite generator tuple and require equality to the submitted tuple. All intermediate pairs, lifts, precompositions and factorizations are unique. Thus the sole retained tuple contributes exactly one word.

The arrays used above have polynomial dimension. Field degrees arise from a bounded number of polynomial degrees at each operation, with the diagonal extensions bounded in the frame proof. Word closure stores products incrementally and takes at most $d^2$ basis additions. The list of outer representatives is polynomial. Fixed polynomial caps on all guessed data and deterministic padding give the claimed binary verifier. $\square$
