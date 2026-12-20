# Compatible determinant tests for three-tensors over the field of three elements

Let $k=\mathbb F_3$. For two dense tensors of the same format, write $\Delta$ for the set of triples of determinants of all invertible changes of bases carrying the first to the second. Testing $(1,1,1)\in\Delta$ decides special linear isomorphism.

We prove three deterministic polynomial-time Turing reductions for computing $\Delta$ using ordinary three-tensor isomorphism decisions over $k$. They apply to unmarked tensors with a triangle of perfect pairings, a compatible system of singular maps, or an even-length centroid filtration as specified below. The examples have unbounded dimensions in all three modes. These are mathematical proofs without formal verification. **The unrestricted containment remains open.**

In all cases an initial negative ordinary decision gives the empty set. On a positive decision the target inherits the intrinsic structures used on the source. No search oracle is needed. A determinant in adapted frames is multiplied by the determinant of the target basis matrix divided by that of the source basis matrix to return to the input coordinates. Dualization preserves signs over $k$.

## Query conventions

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

## 1. A triangle of arbitrary nonsymmetric pairings

**Theorem.** Suppose each mode has dimension $n\ge4$. In some bases the tensor is a sum of a multiple of $e_0\otimes e_0\otimes e_0$ and three terms with just one distinguished factor $e_0$. In the term with distinguished factor $i$ the other two factors carry an arbitrary invertible $(n-1)$-square matrix $B_i$ in increasing order of modes. Then $\Delta$ is computable with at most eight constrained decisions after the initial ordinary decision. The three matrices need satisfy no symmetry or simultaneous normalization assumption.

### Recovering the data

For slices along each mode, intersect the span of all polynomial three-row, three-column minors with the span of the coordinate cubes. Use formal coefficients, since evaluation over $k$ could lose information. Writing the first slice coordinate as $a$, the complementary block is $aB_i$. At $a=0$ the slice has rank at most two, so each minor is divisible by $a$. A complementary minor gives a nonzero multiple of $a^3$. Since cubing linear forms is $k$-linear, the intersection recovers exactly the cube of the distinguished line. Cauchy–Binet shows that this procedure respects every change of bases.

Choose generators of the recovered lines and arbitrary sections of the quotient spaces. The term with no distinguished factor vanishes. Adjust each section by a functional times its line generator to eliminate all components with exactly two distinguished factors. This is a linear system since every original summand already has at least one line factor. It is soluble by hypothesis. Verify the resulting form and ranks, giving a recognition test. Uniqueness of the splitting is unnecessary.

For each possible triple of line multipliers $a_i\in k^\times$ pin them by naming the generators with the proposed target multiples. A positive trial gives quotient maps $G_i$. Put $C_i=a_i^{-1}B_i'$ in target frames. We have
$$
G_1B_3G_2^t=C_3,\qquad G_1B_2G_3^t=C_2,\qquad G_2B_1G_3^t=C_1.
$$
Writing $H=G_1^{-1}$, these equations are equivalent to
$$
H^t B H=C,\qquad B=B_3^{-t}B_1B_2^{-1},\qquad C=C_3^{-t}C_1C_2^{-1},
$$
with $G_2=C_3^t H^t B_3^{-t}$ and $G_3=C_2^t H^t B_2^{-t}$. Thus one sign determines all three quotient signs. The original signs in adapted frames are $a_i\det G_i$.

A quotient isometry need not by itself account for lower components of an arbitrary transporter. Here every automorphism of the source quotient triangle extends by the identity on the distinguished lines and with zero off-diagonal blocks, because the two-line components vanish. Consequently a negative-determinant isometry of $B$ changes all three signs of any feasible lift without changing its line multipliers. It remains to detect this possibility or compute the unique sign.

### The Gram calculation

On the space of $B$ put $A=B^{-1}B^t$. It preserves $B$. Split off the generalized $+1$ space $U$ and the complementary image $W$ of a sufficiently high power of $A-I$. They are orthogonal in both orders since the adjoint of $A$ is $A^{-1}$ and $A-I$ is invertible on $W$. All isometries respect the split. Use the analogous split for $C$.

On $W$, $B-B^t=B(I-A)$ is nonsingular alternating. The determinant of the map from the corresponding part of $C$ to $W$ is the Pfaffian of the source alternating form divided by that of the target, by the Pfaffian congruence identity. Pfaffians are computable by simultaneous row and column elimination into alternating two-dimensional blocks, tracking basis determinants.

On $U$ put $S=B+B^t$ and $D=(A-I)(A+I)^{-1}$. Here $S$ is nonsingular symmetric and $D$ is nilpotent and skew-adjoint for $S$, by $A^t S A=S$. Preserving $S,D$ preserves $B$ because $B=S(I+A)^{-1}$ and $A$ is recovered from $D$.

If an odd Jordan length $r$ occurs, the form
$$
(x,y)\longmapsto S(x,D^{r-1}y)\quad\text{on }\ker D^r
$$
is symmetric with radical $\ker D^{r-1}+D\ker D^{r+1}$. Indeed $D^{r-1}y$ must lie in $(\ker D^r)^\perp=\operatorname{im}D^r$, which gives this formula by taking a preimage. The quotient has one dimension per length-$r$ block by counting on Jordan chains. Choose $v$ with nonzero self-pairing by testing basis vectors and pairwise sums. The chain $v,Dv,\ldots,D^{r-1}v$ has nonsingular Gram matrix since the entries beyond the antidiagonal vanish and those on it are alternating signs times the nonzero self-pairing. Negate the chain span and act identically on its orthogonal complement. Both summands are $D$-stable, so this is the required negative isometry.

If all lengths are even, put
$$
L=\sum_{j\ge1}(\operatorname{im}D^j\cap\ker D^j).
$$
It is intrinsic and has half the dimension, by counting the terminal half of each Jordan chain. It is isotropic since for $i\le j$ the image of $D^j$ is orthogonal to the kernel of $D^i$. In bases beginning with $L$ the cross block $R$ of $S$ between $L$ and its chosen complement is invertible. An isometry has diagonal blocks $P,Q$ with $P^t R_{\rm target}Q=R_{\rm source}$. Its determinant is therefore the ratio of these cross determinants. Multiplying with the Pfaffian ratio and applying the basis corrections gives the unique sign of $H$. Empty summands contribute one. This proves the theorem.

## 2. Compatible singular maps

Use an injective slice parametrization with image $S\subseteq\operatorname{Hom}_k(V,W)$. A transporter acts by $X\mapsto P X Q^{-1}$, and this action gives the third sign in the input slice bases. Compute the left and right multiplier algebras $\{a:aS\subseteq S\}$ and $\{b:Sb\subseteq S\}$ by linear equations. Require both to be fields of degree $e$ over $k$. Identify them with $K=\mathbb F_{3^e}$. Try the at most $e^2$ pairs of field identifications with the target and enforce each pair by rigid coefficient actions. In matched coordinates $P,Q$ are $K$-linear.

Right multiplication by a field generator on the left $K$-space $S$ is annihilated by the generator's separable minimal polynomial. Its eigenspaces are the spaces of maps $X(av)=\tau(a)X(v)$, for Frobenius powers $\tau$. Assume each occupied eigenspace is a line and choose generators $X_i$ with target generators $Y_i$. A trial with mismatched dimensions is impossible. The actual multipliers $\lambda_i$ in $PX_i=\lambda_i Y_i Q$ are attached by line inclusions into the slice space. Their absolute norms multiply to the slice sign in these channel bases.

**Compatibility test.** Use a polynomial-size list of subspaces and quotients constructed from $V,W$ by sums, intersections, kernels, images and inverse images under these maps, with matching constructions on the target. Require every construction to be respected by the transporter. This holds automatically for the operations just listed on corresponding spaces since the scalar multipliers are nonzero. Use any natural short exact sequences from the list, and induced semilinear isomorphisms such as a quotient by a kernel onto the image. Fix bases for all nodes. Introduce a scalar $d_U\in K^\times$ for each induced determinant, including $d_V,d_W$.

* For $0\to U\to M\to Z\to0$ impose $d_M=c d_U d_Z$, where $c$ is the target-to-source ratio of determinants of the adapted bases in the chosen frames. This includes direct sums with their known change of bases.
* For a rank-$r$ induced isomorphism $A\tau:U\to Z$ from $X_i$ and corresponding $A'\tau$ impose
$$
d_Z=(\det A'/\det A)\lambda_i^r\tau(d_U).
$$
This follows by taking determinants of the actual intertwining equation.

Set all constants and $\lambda_i$ to one to form the homogeneous system. **If all its solutions have $\chi_K(d_V)=\chi_K(d_W)=1$, the list suffices to compute the full set of triples.** Indeed impose the original equations by scalar circuits, testing each proposed triple using the two indicated characters and the slice sign with frame corrections. Actual determinants always extend the transporter. For a positive query divide the formal solution by the actual determinants of its particular transporter. The quotient solves the homogeneous system, so the measured signs are exact. There is no need to realize every formal solution as a transporter.

To check the hypothesis, replace Frobenius $x\mapsto x^{3^a}$ by multiplication by $3^a$ in formal cyclic exponents modulo $3^e-1$. No discrete logarithms are computed. Only the part modulo $2^b$, the largest power of two dividing $3^e-1$, matters for parity, since any such solution combines with zero on the odd part by the Chinese remainder theorem. Diagonalize by row and column operations modulo $2^b$, always choosing a nonzero entry of least two-adic valuation and removing its odd unit. The resulting power of two divides every remaining entry, so the pivot row and column clear. For a pivot $2^j$ the corresponding kernel coordinate is generated by $2^{b-j}$, and a free coordinate by one. Undo the coordinate changes and check both parities on these generators. This takes polynomial time.

### Four singular maps with odd-order twists

Let $e\ge5$ be odd, $\tau$ cubing and $V=W=\bigoplus_{i=1}^4 U_i$ with each summand of the same arbitrary positive $K$-dimension. In fixed coordinates let $D_i$ send $U_i$ bijectively to $U_{i+1}$ by $\tau^i$ and kill the other summands, using indices cyclically. Set
$$
S=KI+\sum_{i=1}^4 KD_i.
$$
Both multiplier algebras are exactly $K$. A multiplier belongs to $S$ by the identity slice. Any nonzero arrow coefficient, multiplied by a neighboring arrow on the relevant side, gives a nonzero length-two block outside the allowed pattern. Thus the five distinct twists give five intrinsic lines. Use the invertible identity channel to identify the two vertex spaces, or equivalently include its induced isomorphism on each relevant subspace. The four image spaces form a direct sum, and the homogeneous relations on them are $d_{i+1}=\tau^i(d_i)$ after this identification. The four absolute signs agree and multiply to one. The identity channel equates the two total homogeneous determinants. This construction is intrinsic by taking the images of the singular channels and pulling them back under the invertible channel. It works with arbitrarily large kernels and without an even-order Frobenius automorphism.

## 3. Specialization through a local centroid

Use a bilinear presentation $T:S\times V\to W$. Compute the centroid of triples satisfying
$$
b_W T(a,v)=T(b_S a,v)=T(a,b_V v).
$$
Require a commutative local algebra $B$ with radical $J$ and residue field $F$. This can be checked by linear algebra. In a finite commutative algebra the kernel of a sufficiently high iterate of cubing is exactly the nilradical, since surviving field components have injective Frobenius. An exponent at least the algebra dimension suffices. Check that the quotient is a field.

For each of the three modules $M$, write $M_0=M/JM$ and $B_j=J^j/J^{j+1}$, with $J^0=B$. Require every natural multiplication map
$$
B_j\otimes_F M_0\longrightarrow J^jM/J^{j+1}M
$$
to be an isomorphism. Only layers up to nilpotence are needed. This condition holds for free modules and is tested by ranks. Put $h_j=\dim_F B_j$, $l=\sum_j h_j$ and $d_M=\dim_F M_0$.

**Theorem.** Suppose $l$ is even. Each of the following is sufficient to compute $\Delta$ without any restriction on the degree-zero tensor.

1. Every $d_M$ is even.
2. The radical is principal.
3. Each $h_j$ is at most $C\log_2 N$ for fixed $C$ and input length $N$.

Include the algebra with its multiplication and three actions in the original decision system. Every transporter induces the unique centroid map by conjugating the three components, so this loses no solutions. Include the radical filtration and the indicated quotients by inclusions and projections. Try each residue field identification, pinned by rigid coefficient actions. In matched $F$-frames let $H_0$ denote the map on $M_0$ and $A_j$ that on $B_j$. The map on layer $j$ is $A_j\otimes_F H_0$ in multiplication frames. Therefore in adapted bases the determinant is
$$
(\det_k H_0)^l\left(\prod_j\chi_F(\det_F A_j)\right)^{d_M}.
$$
Indeed each layer contributes the determinant of a tensor product, followed by the absolute norm. The off-diagonal blocks do not affect the result. The first factor disappears. In case 1 so does the second. In case 3 attach exterior powers over $F$ on each $B_j$ by bilinear wedge maps from degree one and degree $i$ to degree $i+1$. These maps span their targets and force the induced exterior powers. The top line gives the required multiplier at cost polynomial in the sum of $2^{h_j}$ and the field degree.

In case 2 choose $t$ generating $J$ by lifting a basis element of $J/J^2$. Indeed $J=(t)+J^2$ iterates to $J=(t)$ by nilpotence. The nonzero layers have bases $t^j$ and dimension one. If the centroid map sends $t$ to $u t'$ modulo the second radical power, the map on layer $j$ multiplies by $u^j$. Thus the second factor is
$$
\chi_F(u)^{d_M l(l-1)/2}.
$$
The square class on $J/J^2$ suffices. When four divides $l$ even this test disappears. In that case one ordinary decision suffices. To see independence of residue identifications, choose arbitrary fixed $k$-bases of $M_0$ and use their translates by $t^j$ in each layer. The base-field degree-zero map including any field twist repeats $l$ times, and the norm correction is one. In every case restore the known frame ratios before taking the union over positive trials.

### Examples

Extend any bilinear map with scalar centroid, zero kernels in the two arguments and spanning image to $k[t]/(t^l)$ for even $l$. Its centroid is exactly the extension ring. Indeed the three nondegeneracy conditions persist by coefficient comparison. Centroid triples commute, since their two products agree on outputs by applying one to each input, and input injectivity then forces equality on both inputs. Hence any centroid element commutes with ring multiplication. Its coefficient matrices in a ring basis belong to the original scalar centroid by evaluating on constant inputs. This proves the claim and works for any finite commutative extension algebra.

For a nonprincipal example use multiplication of even-size square matrices over $k$ and extend to $k\oplus U$ with $U^2=0$ and arbitrary odd $\dim_k U\ge3$. The original centroid is scalar by evaluating at the identity on either side and using the center of the matrix algebra. The three residue dimensions are even, and case 1 permits arbitrarily large radical width.

## Scope

The triangle, singular-map and filtration tests supply separate sufficient conditions. A general tensor need not come with these structures, and the proof does not produce them universally.
