# Special-linear tensor isomorphism with a bounded number of slices

## Theorem

Fix $k_0$. For explicit three-tensors with one mode of dimension at most $k_0$, special-linear isomorphism is decidable

* over varying finite fields in deterministic bit time polynomial in the dense input length and $\log q$, using a polynomial basis presentation of $\mathbb F_q$ with characteristic and modulus supplied,
* over algebraically closed fields in deterministic polynomially many field operations and equality tests.

The other dimensions are unrestricted. The same proof permits independently replacing any of the three special-linear groups by general linear groups. In particular this covers all matrix pencils over finite fields, including singular pencils. The result is decision only. It gives a many-one reduction to ordinary tensor isomorphism by outputting a fixed yes or no pair over the input field.

We use standard structure theorems for finite-dimensional algebras, the weak Nullstellensatz, affine Bézout and Lang's theorem for connected algebraic groups over finite fields. The [component lemma](Descent.md) supplies the required deterministic geometric algorithm. There is no assumption of an oracle for module isomorphism, group components, or points of varieties.

## 1. Fixing the small action

Write the tensors as $k$ matrices $A_i,B_i:K^n\to K^m$, with $k\le k_0$. Put $A_i(X)=\sum_j X_{ij}A_j$ for a variable invertible $k$ by $k$ matrix, imposing $\det X=1$ when required. Seek invertible pairs $U=(P,Q)$ satisfying

$$
P A_i(X)=B_i Q\quad(1\le i\le k).
$$

The covariant maps on the large modes are $P,Q^{-T}$. Either requested determinant condition is exactly a determinant-one condition on the corresponding member of $U$.

Let $E$ be the algebra of endomorphism pairs of $B$, with componentwise composition. It acts faithfully on the sum of the two vertex spaces. Write $J$ for its Jacobson radical and $S=E/J$. Over an algebraic closure, $S$ is a product of matrix algebras. The input fields here are perfect, so the radical commutes with this extension. We first give the needed effective details.

## 2. Radical and determinant weights

Work geometrically for the proof. In the regular representation of $E$ let $m_j>0$ be the composition multiplicity of the simple module of block $j$. Every simple occurs because the regular module surjects onto it. The characteristic polynomial of an element is the product on composition factors by a block triangular basis.

In characteristic zero the radical is the left kernel of $(x,y)\mapsto\operatorname{Tr}(L_{xy})$, where $L$ denotes regular multiplication. Indeed modulo the radical this is the sum of the nondegenerate matrix trace pairings weighted by $m_j$. In characteristic $p$, start with $I_0=E$. If $I_h$ is the preimage of the sum of blocks for which $p^h$ divides $m_j$, then for $x\in I_h,y\in E$ the coefficient of $u^{p^h}$ in $\det(1+uL_{xy})$ is

$$
\left(\sum_{p^h\mid m_j}(m_j/p^h)\operatorname{tr}(x_j y_j)\right)^{p^h}.
$$

This follows by taking the $p^h$-th power out of the factors still present. Take the inverse Frobenius on basis entries of this pairing and use the left kernel to obtain $I_{h+1}$. Once $p^h>\dim E$ the remaining ideal is $J$. The finite-field inverse is obtained by field powering.

For the algebraically closed field-operation model no root operation is needed. Store each completed table at a common Frobenius power, meaning entry $a$ is represented by $a^{p^l}$. To take a $p^h$-th root of a table at shift $l$, raise every other retained table by $p^h$ and interpret the unchanged table at shift $l+h$. Field arithmetic and equality respect the shifts. The sum of the shifts used here is polynomially bounded in $\log(\dim E+1)$, and $p$ for the radical step need only be found if it is at most $\dim E$, by testing small integers in the field. A larger characteristic uses the characteristic-zero trace argument. At the end one may simply work on the uniformly Frobenius-transformed input, which has the same answer.

Write $S_{\bar K}=\prod_j M_{d_j}(\bar K)$. For each vertex $i$ let $m_{ij}$ be the multiplicity of the $j$-th simple in its module. Only the distinct columns $w_j=(m_{1j},m_{2j})^T$ are needed. Compute the radical filtration of each vertex and its associated graded $S$-module by linear algebra. Over the center $Z$ of $S$, the geometric fiber dimensions of $S$ and of the two graded modules are $d_j^2,d_j m_{1j},d_j m_{2j}$. This follows by decomposing the graded modules into simples. Thus these dimensions recover the columns.

Here is a way to obtain the simultaneous fiber dimensions without factoring. The center is finite étale. For each of the three $Z$-modules $M$ present it as a quotient of $Z\otimes_K M$ by the $Z$-span of $z\otimes v-1\otimes zv$ on bases. The quotient identifies with $M$ by multiplication, with inverse $v\mapsto1\otimes v$. Perform elimination on these presentation matrices over $Z$. When a pivot is neither zero nor a unit, split the current algebra into the kernel and image ideals of multiplication by that pivot. These are complementary factors since the algebra is a product of fields. Identities and inverses are obtained by linear systems. Continue on each part, refining for all three matrices. There are at most $\dim_K Z$ final factors. Ranks on each resulting factor are constant on its geometric points, as desired.

## 3. Polynomially many transporter charts

We construct a partition by equations and inequations in $X$ and a regular choice of unrestricted invertible pair on every successful piece, over the algebraic closure. Compute a basis $H_1,\ldots,H_l$ of the solution space $H$ of the linear pair equations, and a basis of the reverse intertwiner space $H'$. Use pivot minors, so coordinates on each rank chart are rational with a common nonvanishing denominator and polynomial degrees. Form $JH$ as the span of all products of basis elements. For $U\in H$ use the score

$$
s(U)=\dim(JH+\operatorname{span}\{UVU:V\in H'\})-\dim JH.
$$

If there is an invertible pair $U_0$, then $H=EU_0$ and $H'=U_0^{-1}E$. Writing $U=uU_0$ identifies the score with the dimension of $\bar u S\bar u$, where $\bar u$ denotes the image in $S$. Over the algebraic closure this is $\sum_j \operatorname{rank}(\bar u_j)^2$, by elementary row and column reduction. Invertibility is exactly full rank in every block since units lift through the nilpotent radical.

Start at zero. Try each direction $H_i$ in a fixed order and replace $U$ by $U+\lambda H_i$ if this strictly improves the score, restarting after each improvement. Use a list of more than $2\dim H$ distinct scalars. On an isomorphic input, if a block is deficient then some basis direction induces a nonzero map from its kernel to its cokernel. In bases displaying its rank, an enlarged minor along this line has nonzero linear coefficient. The other block ranks do not decrease generically. Thus some score increases generically, and a witnessing augmented rank minor of the score matrix has degree at most $2\dim H$ in $\lambda$. The list suffices. There are at most $\dim H$ improvements. Test the final pair directly for invertibility. On nonisomorphic inputs the test always fails, regardless of the score.

**Scalar lists.** For this step test integers through $2(m^2+n^2)+1$ to detect any characteristic that might prevent use of consecutive integers. Use a uniform list size $2(m^2+n^2)+1$. Finite fields of at least this size supply distinct elements from the given presentation. Over algebraically closed fields, small positive characteristic may prevent building that many distinct ground constants with field operations. In this case use a finite extension of the prime field of cardinality just above the list size, represented by an irreducible polynomial. It can be found by enumeration and trial division over the small prime field in polynomial time since the chosen extension size is polynomial. Work over the input algebra tensored with this extension, a finite product of copies of the algebraically closed field. Split nonunit pivots by kernel and image as above, and select any one final factor to interpret the answers, or keep the product representation during the geometric tests. More explicitly, one may work throughout on all factors in parallel with no factoring over the input field. In each factor the list is distinct, arithmetic is componentwise, and every factor must give the same final decision. The total factor count is bounded by the extension degree. In characteristic zero or large characteristic the prime subfield suffices.

**Chart size.** Entries of $U$ remain constant linear combinations of the original basis on each path. All pivot and rank tests can be made by minors of the original matrices for that step, including the augmented matrix of products defining the score. Their cleared degrees in $X$ are polynomial. Rank can be tested by growing a nonsingular minor one row and column at a time, testing all bordering choices. Paths use polynomially many tests and field operations. Rational formulas have denominators certified nonzero on their paths.

A binary zero-test tree of depth $L_0$ and degree bound $D$ in $k^2$ variables has at most $\binom{k^2+L_0D}{k^2}$ realizable leaves. Order zero children first. At a leaf take the product of the polynomials tested nonzero there. It vanishes on every earlier leaf by the first differing test and is nonzero on its own leaf. Evaluation on one point per leaf proves linear independence. Prune empty prefixes by the fixed-variable ideal membership test in [the component lemma](Descent.md), with a single inverse variable for all inequations. Every retained prefix has a realizable descendant, so the depth times the leaf bound controls the total work. This argument applies separately on each factor used for scalar lists. The successful leaves have regular sections $U(X)$ and are locally closed.

**Small finite fields.** If $q$ is too small for the list, enumerate $X$ over $K$ directly, a polynomial bound for fixed $k$ in this case alone. At each $X$ use the following list-free update. For the current $U$ solve linearly for $V\in H'$ with $UVU-U\in JH$. If impossible reject this $X$. Try

$$
U\longmapsto U+(1-UV)H_i(1-VU)
$$

for strict score improvement, stopping with the invertibility test if none works. In the isomorphic case a generalized inverse exists modulo the radical by matrix reduction. In each block $\bar u\bar v$ projects onto the image and $1-\bar v\bar u$ projects onto the kernel. The added map acts from the kernel to a complement of the image, so its rank adds, and some direction improves any deficient block. Again the number of improvements is polynomial.

## 4. Keeping exactly the determinant information

Keep only the requested rows of the columns $w_j$. Let $\Lambda$ be their integer span, with basis the columns of a matrix $B_0$ of rank $l_0\le2$. Use the actual lattice rather than its saturation. In rank two a Hermite basis has entries bounded by the index, at most the largest absolute two-column minor. In rank one use the primitive direction times the gcd of the coefficients. Thus the entries are polynomial in the dimensions. Write the weight matrix as $B_0 C_0$. The columns of $C_0$ generate $\mathbb Z^{l_0}$. For a matrix $M$ let $[M]$ denote the monomial map of tori with row exponents from $M$.

Over the algebraic closure map $E^\times$ to the torus of dimension $l_0$ by taking the determinants on the simple matrix blocks, then applying $[C_0]$. Call this map $\chi$. It is defined over $K$ since the columns for Galois-conjugate blocks coincide. In the finite-field case they are permuted by Frobenius, and identifications of full matrix algebras over the closure differ by inner automorphisms, which leave determinants unchanged. Composition series give the requested vertex determinants exactly as $[B_0]\chi$.

The map $\chi$ is onto with geometrically irreducible kernel and a regular section over the algebraic closure as varieties. Indeed the map to $S^\times$ has affine-space fibers and a linear lift of the underlying vector spaces takes units to units. Block determinants split by diagonal matrices with kernels products of special-linear groups. The final monomial map splits by an integer right inverse of $C_0$, with kernel a torus by integer basis change. These splittings also exhibit the full kernel as a product of irreducible varieties. The rank-zero convention gives the one-point target torus.

For small finite fields the image $\chi(E^\times(K))$ is the entire $K$-rational torus. Each Frobenius orbit of blocks descends to a matrix algebra over a finite field extension by the finite division ring theorem. Its determinant contributes through the field norm, which is onto, and the distinct columns still generate $\mathbb Z^{l_0}$. Units lift through $J$. Thus for each enumerated $X$ and successful pair $U$ one can enumerate the at most two torus coordinates and test the equations below.

## 5. Descent on the large-field charts

On each successful leaf make the locally closed set

$$
Y=\{(X,z): X\text{ on the leaf},\quad z\in(\mathbb G_m)^{l_0},
\quad [B_0]\,(z)=\det_{\rm req}(U(X))^{-1}\}.
$$

Here the right side is the tuple of inverse requested determinants. Clear denominators on their nonvanishing loci. This uses a fixed number of variables and polynomial degrees. In the algebraically closed case any nonempty $Y$ suffices, by surjectivity of $\chi$. This proves that part.

For finite fields let $\mathcal T$ be the full geometric transporter with all requested determinants imposed. Its part on a leaf maps to $Y$ by writing an actual pair as $uU(X)$ and taking $z=\chi(u)$. This map is defined over $K$. Geometrically the part is isomorphic to $Y\times\ker\chi$ by the section. Hence dimensions differ by a fixed constant independent of the leaf, and geometric components correspond Frobenius-equivariantly by projection, even though the chosen section need not descend.

If nonempty, $\mathcal T$ is a translate of the stabilizer in the product of the requested groups. Work with the reduced varieties over the perfect field. The geometric components are disjoint, irreducible, and of equal dimension, being translates of the identity component. The finite leaf partition meets each such component in exactly one dense locally closed piece of full dimension within that component. Indeed a finite locally closed partition of an irreducible variety has one piece containing a dense open and no other piece of full dimension. Thus the top components across the leaves of **globally maximum** dimension correspond bijectively by closure to the components of $\mathcal T$. Each leaf is defined over $K$, so this correspondence respects Frobenius.

A rational transporter lies on a fixed component. Conversely, on a fixed component choose a geometric transporter $g$. With $F$ denoting Frobenius, $g^{-1}F(g)$ belongs to the connected identity stabilizer of the source. By Lang's theorem choose $h$ there with $hF(h)^{-1}=g^{-1}F(g)$. Then $gh$ is fixed. Thus it suffices to apply the [component lemma](Descent.md) to each $Y$, accepting exactly if a top component on a maximum-dimensional leaf is fixed. Empty lists reject. All complexity bounds are polynomial for fixed $k_0$. This argument avoids assuming that a geometric solution has a rational lift.

## 6. Extension by supports and complementary dimensions

There is a deterministic recognition extension. Replace deficient modes by their intrinsic supports, the images of the opposite flattenings. Mismatched ranks reject, and a zero tensor is handled directly. A deficient mode then has group GL since a support isomorphism extends with any prescribed determinant on a nonzero complement. Full modes keep their original bases and groups. Thus the theorem also applies when a support has bounded dimension.

Before any change of groups, a concise SL mode of dimension $a$ against two SL modes of dimensions $b,c$ can be replaced by dimension $bc-a$ when $0<bc-a<a$. Indeed view the tensor as an injection into $W=K^b\otimes K^c$. Its ordered column wedge determines it up to the first SL action. The standard volume identifies $\bigwedge^a W$ with $\bigwedge^{bc-a}W^*$ equivariantly because the other two actions have determinant one on $W$. The complementary wedge is decomposable and represents the annihilator. Compute it without writing any large wedge by solving for an annihilator basis and scaling one column so a nonzero complementary minor agrees with the original minor including its permutation sign. This fixes the entire wedge. The two remaining dual actions still range over SL. At $a=bc$ directly compare the two flattening determinants. Recheck conciseness after each step, using support compression if deficient and stopping the SL-only complementary procedure then. Strict decreases keep the number of steps and sizes polynomial. This extends the decision theorem to every format reaching bounded width this way.

## 7. Real closed fields

The same fixed-width decision statement holds over real closed fields in the ordered field model, allowing arithmetic and sign tests. This requires a separate determinant image calculation. A geometric transporter alone need not give a real one.

Use the characteristic-zero radical and the center elimination of Section 2. Group the center factors by geometric block size $d$ and weight column $w$, using the recorded identities of the resulting ideals. In each group, regard the associated summand of $S$ as a semisimple algebra over the real closed field $K$. By the structure theorem for simple algebras over a real closed field, its simple factors are matrices over $K$, $K(\sqrt{-1})$ or the Hamilton quaternions. The split factors have size $d$, the complex ones have size $d$ over the quadratic extension, and the quaternionic ones have size $d/2$ over the quaternions.

The number $u$ of split plus quaternionic factors is the signature difference (positive count minus negative count) of the regular trace form on the corresponding center ideal. Each real center contributes one and each complex center zero. The signature difference of the regular trace form on the whole grouped algebra is $d(v-w_0)$, where $v$ and $w_0$ count split and quaternionic factors respectively. Indeed in the quadratic form $\operatorname{Tr}(L_{x^2})$, off-diagonal matrix entries pair into hyperbolic spaces. Each real diagonal entry contributes one, a complex entry contributes zero and a quaternionic entry contributes $1-3=-2$, since its form is a positive multiple of the real part of the square. Thus $v$ is determined from $v+w_0=u$. All signatures follow by symmetric elimination, without extracting individual field factors.

The image for column $w$ contains $s^w$ for every positive $s$, using coordinatewise exponentiation. Negative $s$ are also allowed if some split factor with that column exists. These generators give exactly the image. A split determinant is arbitrary, a complex determinant and its conjugate contribute their positive norm, and the determinant of a quaternionic matrix after splitting is positive and attains every positive value. For the latter assertion use elimination over the division algebra. Elementary transvections have determinant one, swapping two quaternionic rows exchanges two pairs of rows after splitting, and a nonzero diagonal quaternion contributes its positive squared norm. Positive scalars have square roots in $K$. Units again lift through the radical.

For positive magnitudes, the lattice basis monomial map $[B_0]$ on positive inputs suffices because $C_0$ admits an integer right inverse. For signs take the binary span of the split columns modulo two, with at most four possibilities. Thus on every chart impose the desired signed magnitude equations with at most two positive variables. The fixed-variable semialgebraic decision theorem (equivalently fixed-dimensional cylindrical algebraic decomposition) gives polynomial ordered-field cost for polynomially many polynomials of polynomial degree. Its univariate sign determinations can be made by signed remainder sequences. No representative in an algebraic extension is required as output. One can enumerate the geometric charts from Section 3 and test each by this real criterion. This proves the ordered-field assertion.
