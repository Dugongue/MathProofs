# Determinant recovery at bounded three-sided slice rank

**Theorem.** Over $k=\mathbb F_3$, the full determinant coset of transporters between two trilinear forms of the same format, including detection of emptiness, is recoverable deterministically in
$$
3^{O((1+s)^4)}\operatorname{poly}(N)
$$
where $N$ is input size and $s$ is the larger slice rank. No slice decompositions are required. Thus all three modes can grow, and slice rank $O((\log N)^{1/4})$ costs polynomial time. The bound leaves the unrestricted case open.

Here slice rank is the least sum of codimensions of three subspaces on whose product the form vanishes. This equals the slice definition by taking common kernels in one direction and expanding along complements successively in the other. We use the trilinear convention $T'(f x,g y,h z)=T(x,y,z)$.

## Recovering canonical subspaces

Try bounds $s$ in increasing order. In each mode call a vector low if its contracted matrix has rank at most $s$. Process a basis greedily, retaining representatives. If a vector minus a combination of representatives is low, retain that difference as a residual, otherwise make the vector a new representative. Try all combinations. With a witness to slice rank at most $s$, each witness subspace consists of low vectors. Thus the representatives are independent modulo it and number at most $s$ per mode.

For any three spaces $P_i$ spanned by low vectors with codimensions at most $s$, the restriction to their product has mode ranks at most $s+2s^2$. Indeed in the first space restrict further to its intersection with the first witness space, losing at most $s$ dimensions. The contractions there vanish on the product of the other two intersections. Thus they are determined by evaluation against at most $s$ low representatives in the second space modulo its intersection, and likewise in the third. Each evaluation has rank at most $s$. The argument is symmetric. Consequently taking the three kernels in the restricted form yields spaces $X_i\subset P_i$ of codimension at most $d=2s+2s^2$ in the original modes on whose product the form vanishes.

Apply this first to the residual spans. Now recover the exact spans of **all** low vectors as follows. In the first mode enumerate cosets modulo $X_1$. The contraction on $X_2\times X_3$ is fixed in a coset, so discard ranks above $s$. Take its two radicals as tails, with complementary heads of dimensions at most $d+s$. The full matrix in this coset has shape
$$
\begin{pmatrix}C&A\\ B&0\end{pmatrix}.
$$
Enumerate $C$ and subspaces $D,E$ of the small head coordinate spaces containing the column space of $A$ and the row space of $B$, respectively. Keep choices satisfying
$$
\dim D+\dim E+\operatorname{rank}(C\bmod(D,E))\le s
$$
where the last matrix is projected on both sides modulo those spaces. For exact spaces the left side is the full rank by pivot elimination. Enlarging either space by one drops the projected rank by at most one, so containments suffice. Each retained choice gives linear affine conditions on the vector. Take the span of all solution sets. Repeat in the other modes.

Apply the restriction-kernel construction again with these intrinsic spans. The new $X_i$ are canonical. Abort a trial on exceeding any stated dimension bound or failing the vanishing test, proceeding to the next bound. Once both sides succeed, the intrinsic spaces are valid even if the current bound was smaller than slice rank. All enumerations so far cost $3^{O((1+s)^4)}$ times a polynomial.

## The two upper layers

Enumerate all isomorphisms on the three small quotients and absorb them into target bases, retaining determinants. For a fixed choice use identical quotient labels on the two sides. Write $X_i$ for the tails and fix heads with bases indexed by these labels. The all-tail block vanishes. The terms involving exactly two tails are bilinear forms $B_{ij,a}$ on distinct tails, indexed by a head vector of the third mode. Include their transposes as well. The terms with one tail are covectors $L_{i,bc}$ indexed by the two other head labels. Denote the all-head array by $C$.

A shear $z$ assigns a tail vector to each head basis vector of its own mode. Let $D_B z$ be the array of one-tail covectors obtained by replacing either of the two head arguments by its assigned vector and summing the two contributions from $B$. For example in mode one it is
$$
(D_B z)_{1,bc}(x)=B_{12,c}(x,z_{2,b})+B_{13,b}(x,z_{3,c}).
$$

For data $A=(B,L)$ and $A'=(B',L')$ define morphisms by tail maps $F_i:X_i\to X_i'$ and reverse maps $G_i:X_i'\to X_i$, together with two scalars $\lambda,\mu$. Write $G^t$ for pullback on covectors, using the appropriate mode in each entry. Require
$$
B'_{ij,a}(F_i x,y)=B_{ij,a}(x,G_j y),\qquad
G^t L-\lambda L'\in\operatorname{im}D_{B'},\qquad
F^t L'-\mu L\in\operatorname{im}D_B .
$$
These are linear. Compose forward maps forwards and reverse maps backwards, multiplying corresponding scalars. The equations are closed under composition because $G^t D_B z=D_{B'}(Fz)$ by the transposed adjoint equations. Swapping forward and reverse data, including scalars, gives an involution denoted by $*$.

An isometry (a morphism with inverse its involute) has $G_i=F_i^{-1}$ and $\lambda\mu=1$. Dividing by $\lambda=\pm1$ gives both scalars one. Such normalized isometries are precisely the possible tail maps preserving the two upper layers with quotient identity. In fact the two-tail equations are exactly preservation of $B$, and the one-tail equations are $G^t L=L'+D_{B'} z$. Solve for $z$ linearly. The reverse equation follows by applying the inverse. Thus neither arbitrary changes of complement nor degenerate bilinear forms require separate cases.

## The last layer is a translation

For any lift with tails $F$ and shear $z$ preserving the upper layers, pulling back the target head array gives $C'+\tau$, where $\tau$ is obtained by substituting the shifted head vectors into the target with head array zero. The coefficient of $C'$ is identity. Consequently on upper-layer automorphisms $\tau$ is an additive homomorphism. Jointly record it and the three determinant signs. Given one lift between the two tables, all lifts are obtained by precomposing with source automorphisms. Their allowed translations and signs are obtained from this joint image by fixing the translation to the required difference and multiplying signs by the known ones.

The shear kernel $\ker D_B$ contributes translations from a vector-space basis and no signs. For the rest we give explicit polynomial linear algebra for finding one lift and enough automorphisms to generate the joint image. This detail matters because the last layer may have dimension of order $d^3$ and enumerating it would worsen the bound.

## Isometry and image calculation

Take the algebra $R$ of two-by-two blocks of morphisms between the two objects, with involution given by transposing blocks and applying $*$. It has complementary self-adjoint object projections $e,e'$. All spaces and multiplication tables are given by linear algebra. Use the radical and explicit matrix quotient structure theorem of Rónyai in [Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf) on the regular representation. The radical $J$ is involution stable. Work first modulo $J$.

For clarity, the elementary semisimple steps are as follows. The involution permutes simple factors in orbits of length one or two. For exchanged matrix factors the second map is determined by the first, and a partial isometry from $e$ to $e'$ exists just when ranks match in the first factor. Choose any isomorphism of those image spaces and use its inverse under the exchange anti-isomorphism for the partner. On a fixed matrix factor the involution has the form $M\mapsto H^{-1}\bar M^t H$ by Skolem–Noether after removing transpose and the induced field automorphism. Solve the intertwining equations for $H$. Its conjugate transpose is proportional to $H$, so the form is symmetric, alternating or, after scaling in the nontrivial field case, Hermitian. The latter scaling is a linear equation over the fixed field, solvable since the proportionality factor has norm one. The projections give nondegenerate orthogonal summands. Compare their forms and construct an isometry by diagonalization or symplectic bases. This is exactly the condition for a partial isometry in this factor.

These operations are polynomial over extensions of the fixed field. For symmetric forms reduce nonzero entries to one or a common nonsquare by square roots, and replace equal nonsquare pairs by unit pairs using a representation of a nonsquare as a sum of two squares. If $-1$ is a square this follows by factoring the sum of squares into two linear factors. Otherwise use the norm from the quadratic extension, as also needed for Hermitian diagonalization. To solve a norm equation for $a$ over a finite field $E$ of odd order, a square target is immediate. A nonsquare norm is obtained by taking any nonsquare in the quadratic extension, since its norm is nonsquare by Euler's criterion. Correct the ratio by a scalar square root. A nonsquare in any such field is found by starting at $-1$ and repeatedly taking square roots while possible, doubling the order each time. Square roots use ordinary deterministic small-characteristic polynomial factoring.

Lift a partial isometry to $x\in e'Re$. Then $x^*x=e+u$ with $u\in eJe$. Right multiply by the inverse square root of $e+u$ in the corner, constructed recursively as a polynomial in $u$ with constant term one by equating coefficients, dividing only by two. The result $y$ has $y^*y=e$ and $yy^*=e'$ since the complementary error is an idempotent in the radical. This also lifts all source isometries using $e'=e$ in the same argument. Normalize the scalars as above and solve for shears. Failure of the semisimple test excludes the quotient choice.

To compute the joint image it suffices to use the following lists. Normalization is a surjective group homomorphism onto the normalized group since the scalars are central signs. Modulo translations from the shear kernel, arbitrary choices of shear lifts therefore give a homomorphism on the unnormalized isometry group of the source corner.

* In the radical kernel take the filtration by $1+eJ^j e$. In successive layers choose a basis of skew elements modulo the next layer, lift to skew elements $v$ by antisymmetrization, and use $(e+v/2)(e-v/2)^{-1}$. These isometries realize each basis since their first terms are $e+v$. Conversely the first term of an isometry must be skew. The field is prime, so the lists generate the kernel.
* After quotienting out its joint image as well, the remaining homomorphism on the semisimple isometry group takes values in an abelian group of exponent dividing six. For exchanged factors one diagonal nonsquare suffices in the general linear group: elementary additions are commutators with a sign change and determinant classes modulo squares suffice.
* For orthogonal factors take a reflection. Reflections generate by successively matching orthogonal bases: for vectors of the same nonzero length one of the sum and difference has nonzero length, and a second sign change can correct the result. All reflections have the same image here. Indeed the original tail spaces and the scalar coordinate are modules over the source corner via the forward components. On a filtration by radical powers their determinants depend only on the field norms of the simple matrix determinants with multiplicities, by decomposition into simple modules. This includes the scalar used to normalize the tail maps. Reflections have matrix determinant $-1$, and their residual translations vanish since they have order two.
* For unitary factors the image is trivial. A unitary group is generated by transformations acting by a norm-one scalar on a nondegenerate line and fixing its orthogonal complement. To see this, for vectors $x,y$ of equal nonzero length use the line of $x-y$ when nondegenerate. Their perpendicular components coincide and the line components have equal nonzero length. Otherwise first replace $y$ by $-y$ and correct by a line sign. Induct on an orthogonal basis. Each such generator has order prime to three, and its matrix determinant has trivial norm down to the prime field. Thus both the residual translation and normalized determinant images vanish.
* For a symplectic factor use the transvections along one fixed nonzero vector with parameters in a prime-field basis of the factor field. All other directions are conjugate, and parameters add. For completeness transvections generate: two nonorthogonal nonzero vectors can be matched by a transvection along their difference, and otherwise an intermediate vector outside two hyperplanes suffices. After the first basis vector is fixed, match its symplectic partner in the affine hyperplane of prescribed pairing with the first vector. The same argument works there because differences are perpendicular to the fixed vector and each forbidden orthogonality equation cuts a proper affine hyperplane. Continue on the perpendicular complement of the pair.

Zero-dimensional factors are omitted. In each case use the indicated elements on the source projection, identity on the other factors, then lift, normalize and solve for shears. The lists give the entire joint image by successive quotients. Projection to the sign and translation components separates them because their exponents are coprime. Row spaces over the fields of two and three elements suffice for all membership and recovery tests.

Finally combine the answers over quotient choices, restoring the head determinants. These answers have union exactly the desired set by canonicity. This union when nonempty is a coset by the ordinary transporter identity. Only the rank-span searches and the quotient choices require enumeration, both bounded by $3^{O((1+s)^4)}$. The proof therefore covers genuine three-sided slice decompositions, with the constant block retained throughout.
