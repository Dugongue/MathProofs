# Determinant descent for three-tensor isomorphism over the field of three elements

Let $k=\mathbb F_3$. The question is whether ordinary tensor isomorphism under three independent general linear groups suffices to decide isomorphism under the three special linear groups in deterministic polynomial time. We give sufficient theorems for unmarked tensors. **The unrestricted containment remains open.** These are written proofs without formal verification.

For two dense tensors of matching format let $\Delta$ be the set of determinant triples of their transporters. The desired decision is whether $(1,1,1)\in\Delta$. We compute the entire set in each of the following cases.

* Two invertible pairings on quotients and a simultaneous sign reversal suffice. This applies in every cubic format of side at least four to the family in Section 2.
* Two distinguished channels between field modules suffice under the tests of Section 3. Both field degree and relative matrix rank can grow arbitrarily. Even-length nilpotent chains are allowed.
* A quadratic field involution and a Hermitian hyperplane give a different reduction in Section 4, with all three dimensions unbounded.

All recognition and query constructions use the tensors in the given bases. The restrictions concern the source. A target failing an invariant test necessary for ordinary equivalence can be rejected. Alternatively first query ordinary equivalence and continue only on a positive answer. The reductions are polynomial-time Turing reductions. No query has to return a witness.

## 1. How to ask for compatible scalars

We use [Futorny, Grochow and Sergeichuk's fixed-signature result as stated in Grochow and Qiao, Theorem 10.3](https://arxiv.org/pdf/1907.00309#page=49). A fixed system of spaces with linear maps, bilinear maps and tensors of order at most three reduces in polynomial time to ordinary three-tensor isomorphism. Include the original tensor in every constrained query. Duals are tied by perfect pairings, subspaces by inclusion, quotients by projections and tensor products by the universal bilinear map in coordinates. A scalar line with multiplication is rigid. A named first basis vector and a shift through the basis rigidify an arbitrary coefficient space.

Here is a packing convention when polynomially many spaces or gates occur. Put the spaces in one direct sum with the coordinate projections specified by the action of a rigid label space. Thus changes of basis are block diagonal. A list of linear maps can be indexed by another rigid space acting on that sum. For bilinear gates first create separate copies of the input and output spaces for each gate, attached by the indexed linear identities. Put all gates on their separate copies into one bilinear map, zero on cross terms. The same construction treats marked vectors as maps from a rigid line. Consequently the signature stays fixed and the dense dimensions are polynomial whenever the sum of component dimensions is polynomial.

### Field computations

Represent finite fields over $k$ explicitly. A proposed commutative unital algebra is a field precisely when cubing is injective and its fixed space is one-dimensional. Indeed a reduced finite commutative algebra is a product of fields. Subfields and Frobenius eigenspaces used below are kernels of linear maps over $k$. Factoring univariate polynomials over these fields is deterministic polynomial time. On a squarefree quotient the fixed space of cubing separates the irreducible factors by the Chinese remainder theorem. Take gcds against the three possible values of each basis element. For repeated factors use derivative gcds, taking inverse Frobenius roots when the derivative vanishes.

A generator of a degree $e$ extension of $k$ can be chosen outside its maximal proper subfields. The sum of their sizes is less than $3^e$ even if one counts a subfield of every dimension below $e$. Fix coordinates one at a time minimizing the sum of conditional membership probabilities, evaluated by linear equations. At the end this sum is zero. Factoring a generator's minimal polynomial in another field of the same size gives all field identifications. There are only $e$.

### Scalar circuits

On a one-dimensional space over an explicit field $K$ force the transport to commute with the rigid coefficient action. It is multiplication by some $a\in K^\times$. Products of these unknowns are represented by the ordinary bilinear product between copies. Multiplying the target product by a fixed $c$ makes the output multiplier $cab$. Inversion is enforced by a product into a rigid copy, and an automorphism $\sigma$ by the $k$-linear map $x\mapsto\sigma(x)$ between copies. Identical source and target constants on the coefficient space fix its transport. Each relation is exact in both directions.

For an absolute norm bit use
$$
\chi_K(a)=N_{K/k}(a)=a^{(|K|-1)/2}.
$$
This is a square-class test. One can compute it with a repeated-squaring circuit and prescribe the result by a vector pin. Alternatively impose $a=cw^2$ with a fresh multiplier $w$ and a representative $c$ of the desired class. A nonsquare is obtained by starting from $-1$ and taking square roots until none exists. Each step doubles the order, hence costs only polynomially many field operations and factorizations in total. Products of many bits can be tested by mapping each norm multiplier to a $k$-line via the inclusion of $k$ in its field and multiplying on these lines. All the tests on a given branch constrain the very same transporter.

### Relative exterior powers

For an induced $K$-linear map between two $r$-dimensional spaces, its determinant can be read at cost polynomial in $2^r$ and $[K:k]$. Use the exterior powers over $K$ with the bilinear wedge maps from degree one and degree $j$ to degree $j+1$. The images span each next space and therefore force precisely the exterior powers. The last line has multiplier $\det_K$ in the chosen bases. In particular $r=O(\log N)$ suffices for input length $N$, independently of the extension degree. This is used only on auxiliary spaces below.

Every determinant computed in auxiliary coordinates is converted back to the original bases. If the columns of $B,B'$ are the chosen bases in original coordinates, the conversion multiplies by $\det_k B'/\det_k B$. For extension-field coordinates first restrict scalars using the same ordered field basis. Inversion and duality preserve signs over $k$.

## 2. Arithmetic descent to a quotient of three signs

In equal format $n\times n\times n$, suppose intrinsic lines $L_i$ in the three primal modes $V_i$ have been found. Put $U_i=V_i/L_i$. Suppose that the tensor projects to zero in $U_1\otimes U_2\otimes U_3$. Projecting just modes $j,k$ now gives an element of $L_i\otimes U_j\otimes U_k$. Require at least two of these matrices $B_i$ in chosen frames to be invertible.

Pin the three line multipliers $a_i\in k^\times$ in all eight combinations by ordinary queries. For a positive trial with quotient maps $G_i$,
$$
\det B_i'/\det B_i=a_i^{n-1}\det G_j\det G_k.
$$
Two such equations leave exactly the common sign flip as ambiguity for the three quotient signs. The original signs in adapted bases are $a_i\det G_i$. If a source automorphism reversing all three original signs is known, each positive trial contributes both possible triples to the unpinned answer, since precomposition realizes the other one. This correction need not preserve the pins. Their union is exact. It suffices to construct one such correction in polynomial time.

### An unmarked application

For $n\ge4$ take, in some bases, the tensor
$$
e_0^{\otimes3}+\sum_{i=1}^{n-1}
(e_0\otimes e_i\otimes e_i+e_i\otimes e_0\otimes e_i+e_i\otimes e_i\otimes e_0).
$$
A slice is $\left(\begin{smallmatrix}a&v^t\\v&aI\end{smallmatrix}\right)$. Intersect the span of its polynomial three-row, three-column minors with the span of the coordinate cubes. Every minor vanishes identically at $a=0$ and $a^3$ occurs. The intersection is exactly $ka^3$. Cubing is linear on linear forms over $k$, so this recovers the primal line $ke_0$ in each mode without a choice of presentation. Cauchy–Binet proves invariance of the span.

Choose arbitrary complements and generators of the three lines. Change the lifts of quotient vectors by adding linear functionals times the chosen generators. Require all three components with exactly two line factors to vanish in the resulting expansion. These are linear equations in the lift changes because the component with no line factors is zero. In the displayed bases the homogeneous system is $f_2+f_3=f_1+f_3=f_1+f_2=0$ after the standard identifications. Its kernel is zero in odd characteristic. Thus the unique splitting so obtained is the displayed splitting, independently of the initial complements. In these complements the three invertible tensors give maps $B_3:U_2^*\to U_1$, $B_2:U_3^*\to U_1$ and $B_1:U_3^*\to U_2$. The matrix $B_3 B_1^{-t} B_2^t$ on $U_1^*$ is symmetric and nonsingular, as seen in the displayed bases and by change of basis. Take a reflection for this form on $U_1^*$ and its inverse transpose on $U_1$. A nonisotropic vector is found among basis vectors and pairwise sums by polarization. Transport the reflection on $U_1^*$ to $U_2,U_3$ via $B_3^t,B_2^t$. These are the same orthogonal reflection in the displayed coordinates. Acting identically on the lines gives the required sign reversal. All proposed corrections can also be checked by direct substitution.

### Why individual subspace tests can miss this family

Over the algebraic closure consider any finite collection of subspaces of one mode permuted by all geometric tensor automorphisms. Simultaneous rotations in any coordinate plane of the complement preserve the tensor. Use the matrices with columns $(c,s)$ and $(-s,c)$ where $c=(1-t^2)/(1+t^2)$ and $s=2t/(1+t^2)$, omitting poles. Each member of the collection is fixed individually by this family. Indeed one image occurs infinitely often, so the polynomial inclusion conditions after clearing denominators hold identically. At zero the image is the original member. At one we obtain signed swaps, and squaring gives pair sign flips. For at least three complementary coordinates the pair sign flips distinguish every axis including the first axis. Their order is prime to three, so projecting to character spaces shows that an invariant subspace is a sum of axes. The swaps then force all complementary axes to occur together or none. Thus the algebra preserving the collection member by member contains the full matrix action on the complement. More precisely it is the full matrix algebra, a two-block triangular algebra or the block diagonal algebra. Its semisimple quotient always has a matrix factor of size at least $n-1$ acting with multiplicity one. A test requiring every odd-multiplicity factor to be a field fails here.

## 3. Field extensions and a Frobenius descent equation

View a tensor as an injectively parametrized matrix space $S\subseteq\operatorname{Hom}_k(V,W)$. A transporter gives $X\mapsto P X Q^{-1}$ on slices. The resulting map of slice spaces gives the third sign using the input parametrizations, since taking the inverse dual preserves signs. Require the two algebras
$$
K_W=\{a:aS\subseteq S\},\qquad K_V=\{b:Sb\subseteq S\}
$$
to be fields of the same degree $e$ over $k$. They are obtained by linear equations. Suppose $V,W$ have equal dimension $s$ over their respective fields. Identify both fields with $K=\mathbb F_{3^e}$. A transporter conjugates the two fields onto their target counterparts. Enumerate the at most $e^2$ pairs of identifications, enforcing them by rigid coefficient actions. In matched frames $P,Q$ are $K$-linear.

Split $S$ into its channels
$$
S_\tau=\{X\in S:X(av)=\tau(a)X(v)\text{ for all }a\in K\},
$$
indexed by the Frobenius automorphisms of $K/k$. This is a direct sum because right multiplication by a field generator on the left $K$-space $S$ is annihilated by its separable minimal polynomial, whose roots are the conjugates. The matched maps respect each channel.

**Sufficient test.** Require all channel dimensions over $K$ to be at most $C\log_2 N$ for a fixed constant $C$, and two distinct one-dimensional channels with generators $X_0,X_1$. Require $X_0$ invertible and $\sigma=\tau_1\tau_0^{-1}$ of even order. On $W$ put $D=X_1X_0^{-1}$, a $\sigma$-semilinear endomorphism. On its nilpotent part require that for each odd length $j$ there be at most $C\log_2 N$ chains of length $j$. The dimensions of $V,W$ over $K$ and the numbers of even-length chains are unrestricted. All tests are invariant under rescaling the generators, since powers of a scalar multiple of $D$ are scalar multiples of its powers. A change of field identifications just relabels the channels. Thus the choice of qualifying channels can be made on the source.

Read the third sign by the product of the norms of the channel determinants, using Section 1 and the ordered channel bases. Write $Y_i$ for matched target generators and $D'=Y_1Y_0^{-1}$. The actual line multipliers $\lambda_i$ satisfy
$$
P X_i Q^{-1}=\lambda_iY_i,\qquad P D=\lambda D' P,\qquad
\lambda=\lambda_1/\sigma(\lambda_0).
$$
The first relations are attached by inclusions into the transported slice space. It suffices to obtain the sign of $P$, since
$$
\det_k P\det_k X_0=\chi_K(\lambda_0)^s\det_k Y_0\det_k Q
$$
in the chosen frames. All these equations use maps between the actual spaces. Channel determinants and line multipliers are never taken from independently selected transporters.

### Invertible part

The spaces $\operatorname{im}D^s$ and $\ker D^s$ give a direct sum by stabilization, respected by $P$. On the first space, of dimension $r$, write $D=A\sigma$ and $D'=A'\sigma$ in chosen bases. If $r>0$ the determinant $\delta$ of the restricted $K$-linear map satisfies
$$
\delta/\sigma(\delta)=\lambda^r\det A'/\det A.
$$
Include a fresh multiplier $w$ satisfying this equation in place of $\delta$. Existence follows from the actual determinant. Every solution differs from it by a member of the fixed field. That field's nonzero elements have absolute norm one from $K$, since the relative degree is even. Thus $\chi_K(w)$ is the desired sign. This is the multiplicative coboundary calculation. It avoids extracting a determinant in dimension $r$ by exterior powers.

### Singular part

Restrict to the nilpotent summand. For each $j\ge1$ use the primitive quotient
$$
P_j=\ker D^j/(\ker D^{j-1}+D\ker D^{j+1}),\qquad b_j=\dim_K P_j.
$$
Write $A_j$ for the induced map to the target quotient. The kernels, images and quotients are determined by linear algebra over $k$ and are $K$-spaces. The sign on the nilpotent part in chain bases is
$$
\chi_K(\lambda)^{\sum_j b_j j(j-1)/2}
\prod_{j\text{ odd}}\chi_K(\det_K A_j).
$$
Indeed choose lifts of bases of $P_j$ and apply $D$ successively down each chain. On $\ker D^l/\ker D^{l-1}$ the map from the next layer given by $D$ is injective and semilinear, with cokernel $P_l$. Descending induction gives the claimed bases. The successive images of higher layers give a filtration on each layer. On the part from a chain of length $j$ after $a$ applications, the map is
$$
\left(\prod_{h=0}^{a-1}\sigma^h(\lambda)\right)\sigma^a(A_j)
$$
by iterating the intertwining identity. Absolute norm is Frobenius invariant. Multiplying the determinants for $0\le a<j$ gives the formula. Only the odd-length primitive determinants need exterior powers. The maps $A_j$ are forced by the inclusions and projections for these quotients. Empty summands contribute one.

For each field trial and each of the eight proposed triples, impose the resulting sign equations by Section 1. Every actual transporter extends to the auxiliary data. Conversely the computed signs equal those of the transporter in any positive query, including the known basis changes. The sum of all exterior dimensions is polynomial by the stated tests.

### Examples with unbounded relative rank

Take any even $e$, the involution $\sigma$ of $K$ and
$$
S=KI+KD\subseteq\operatorname{End}_k(K^s),\qquad D=(I+E_{12})\sigma,\qquad s\ge2.
$$
Both multiplier fields are precisely $K$. Each multiplier must lie in $S$ since $I\in S$, and a nonzero coefficient of $D$ would force $D^2$ into $S$. But $D^2=I+2E_{12}$ is linear and nonscalar, whereas the linear part of $S$ is $KI$. The two channels are lines and the nilpotent summand vanishes. Alternatively take $D=J_s\sigma$ for one nilpotent Jordan block of even size $s\ge4$. Its square is again nonscalar and the single chain has even length. Both families have format $(es,es,2e)$, so even the smallest mode can grow faster than the logarithm of the input length.

## 4. Quadratic twisting and Hermitian hyperplanes

Let $k=\mathbb F_3$, $F=\mathbb F_{3^e}$ and $K=\mathbb F_{3^{2e}}$ for any $e\ge1$. Write $*$ for transpose followed by the nonidentity involution of $K/F$. For $s\ge3$ use the matrix space
$$
S=\{A\in M_s(K):A=A^*,\ \operatorname{tr} A=0\}
$$
as a $k$-space of maps $V\to W$, where $V=W=K^s$. The tensor is the inclusion of $S$ in $\operatorname{Hom}_k(V,W)$, of format $(2es,2es,e(s^2-1))$. No frame, field action or subspace marking accompanies the input. The following reduction recovers all determinant triples under arbitrary changes of the three $k$-bases, even against an arbitrary target. It works equally for the nonsingular hyperplane test described below.

### Recovering coordinates

Require injectivity of the slice parametrization. Compute the algebra
$$
\{(a,b)\in\operatorname{End}_k(W)\times\operatorname{End}_k(V):aA=Ab\quad(A\in S)\}.
$$
In the displayed family it consists of identical $K$-scalars. Indeed the off-diagonal Hermitian matrices with entries $1$ at $ij,ji$ show that $a$ preserves every coordinate pair and $b$ preserves every complementary coordinate subspace. Intersections show that both are diagonal in $k$-linear blocks. The equations identify $a_i=b_j$ whenever $i\ne j$, hence all blocks coincide. Using entries $z,\bar z$ now shows that the common block commutes with every multiplication on $K$.

Require this algebra to be a field of even degree $2e$, and choose $K$-bases on its two modules. The slices are now $K$-linear. For an arbitrary presentation compute the space of $K$-matrices $X$ such that $XA$ is Hermitian for every slice. These are linear equations over $F$. In the displayed family this space is $F I$. Indeed an off-diagonal pair at $ij,ji$ forces columns $i,j$ of $X$ to be supported on that pair. Intersecting forces diagonality. Then $X_{ii}=\overline{X_{jj}}$ whenever $i\ne j$, giving the claim. Require a line with an invertible generator $X$.

Compute the Hermitian matrices $Y$ satisfying $\operatorname{tr}(YXA)=0$ for all slices. Require a line with an invertible generator $Y$, and verify that $XS$ is the entire $F$-hyperplane annihilated by $Y$. In the displayed family $Y=I$ works since the trace pairing is nondegenerate on the Hermitian matrices. This follows on the diagonal from ordinary multiplication and on each off-diagonal pair from the quadratic field trace pairing. In particular the test also works in characteristic dividing $s$.

### The quadratic twist

Choose a nonzero $z$ with $\bar z=-z$, obtained by subtracting the conjugate of an element outside $F$. Multiplication by $z$ interchanges Hermitian and skew-Hermitian matrices and commutes with congruence. The two spaces split the full matrix space over $F$ by the projections $A\mapsto(A\pm A^*)/2$. In particular a Hermitian basis over $F$ becomes a basis of all matrices over $K$. This decomposition is what lets us compute the sign on the large Hermitian space by a determinant over the quadratic extension.

### Reading the signs

Any transporter acts by $A\mapsto P A Q^{-1}$ from the source to target slices. It intertwines both recovered field actions through one field isomorphism. Try the $2e$ isomorphisms and pin the corresponding field actions by rigid multiplication tensors. Choose matched coordinates in each trial so $P,Q$ are $K$-linear. Recompute the primed data in these coordinates. Then
$$
Q^* X'P=cX,\qquad Q^{-1}Y' Q^{-*}=dY,\qquad c,d\in F^\times.
$$
Indeed the first left side times every source slice is Hermitian by congruence. The second annihilates the source hyperplane by the first equation and cyclicity of trace. These identities also show that the recognition tests are invariant under arbitrary changes of presentation. For each field trial use the original tensor in every query.

Test both square classes of $c$ and $d$ jointly. The first equation says the sesquilinear pairing $v^*Xw$ transforms by $c$. The second says that $v^*Y^{-1}u$ transforms by $d^{-1}$, where $v,u\in V$ and $w\in W$. Include these as two $k$-bilinear maps to separate copies of $K$. Force each output map to be multiplication by a $K$-scalar by commuting with the rigid $K$-action. Include the $F$-subspace in each output and on it apply the square test. Explicitly, a second $F$-space with rigid coefficient action maps by multiplication by $w_0\in F^\times$. Include the bilinear product on this second space into the first $F$-line, with target product multiplied by a chosen square-class representative $r$. This forces the multiplier to be $r w_0^2$. Conversely all transporters with the specified classes extend. The signature is fixed.

Put $n_Q=N_{K/F}(\det_K Q)$ and define $n_P$ similarly. Taking determinants gives
$$
n_Q=\frac{\det Y'}{d^s\det Y},\qquad n_P=\frac{c^{2s} N_{K/F}(\det X/\det X')}{n_Q}.
$$
Only square classes are needed. To compute the slice sign use the coordinates $C=XA$. On the full Hermitian space the induced map is $C\mapsto cQ^{-*}C Q^{-1}$. Its $F$-determinant is $c^{s^2}n_Q^{-s}$ because after extending to $K$ the Hermitian space is the full matrix space, and independent left and right multiplication have the usual determinant powers. On the quotient identified by $C\mapsto\operatorname{tr}(YC)$ the multiplier is $cd$. Thus in hyperplane bases extended by any vector of trace pairing one, divide the full determinant by $cd$ and include the known ratio of the adapted basis determinants. Finally take norms to $k$ and include all known source and target coordinate changes, using the original slice parametrizations. Dualizing leaves signs unchanged over $k$. The norm to $k$ is exactly the square character of $F^\times$. Every positive trial therefore contributes a single well-defined triple and all transporters occur. No enumeration of the elements of $F$ or $K$ is required.

## Scope

These constructions use only ordinary tensor decision queries over the original field. The simultaneous sign correction, the two distinguished field channels and the Hermitian hyperplane are separate sufficient structures. No argument here guarantees any of them for an arbitrary tensor.
