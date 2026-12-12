# Compact certificates for all integral matrix pencils

**Theorem.** Isomorphism of integral $2\times r\times s$ tensors with ordered modes under the three unimodular groups is in NP, with $r,s$ variable. Some isomorphism on every yes instance has entries of bit length at most $2^{\mathrm{poly}(L)}$, where $L$ is dense binary input length. This includes singular pencils and arbitrary elementary divisors. In every fixed square format $2\times n\times n$, $n\ge 2$, there are examples with irreducible determinant form requiring $2^{\Omega(L)}$ bits in one entry.

This extends the field-multiplier arguments in *Compact Certificates for Integral Pencil Isomorphism* and *Compact Certificates for Integral Cube Isomorphism*. Here we must also handle matrix groups over fields, radical terms, the moving two-dimensional mode and lattices that do not split along rational summands.

We write $P(x)=x_0P_0+x_1P_1$ as maps $V\to W$. The equation is $C P(x)=P'(g x) A$. A quantity called small has polynomial **bit length** in $L$, including the cost of listing all its coordinates. We give existence proofs for short certificates. None requires an algorithm to find the long witness.

## 1. Field multipliers with verifiable residues

Use a degree $d$ number field $K$ with an order $O=\mathbb Z[\theta]$ given by a small monic integral polynomial. Degrees and the number of fields are polynomial. Fix a small integer $D\ge2$. Bounds $D^{\pm b}$ on denominators below mean containment in $D^{-b}O$ with $b$ polynomial. The same notation applies entrywise over $\mathbb Q$. We can enlarge $D$ by small factors.

**Lemma 1.** Suppose $\delta,\delta^{-1}\in D^{-b}O$. Up to multiplying by a unit of $O$ congruent to 1 modulo $D^hO$, for any polynomial $h$, one may assume all $|\log|\sigma\delta||$ are at most $2^{\mathrm{poly}(L)}$. Such a $\delta$ admits a polynomial certificate from which one can verify its exact signed norm and the residue of $D^b\delta$ modulo any given small positive integer. The verifier certifies that the represented $D^b\delta$ belongs to $O$.

**Proof of the bound.** For archimedean places use weights 1 or 2. Write $H$ for the hyperplane of weighted sum zero. For each $t\in H$, Minkowski's convex body theorem in the real and complex embeddings gives a nonzero $y\in O$ with

$$
 \log|\sigma_v y|\le t_v+c,\qquad c=\log(2\sqrt{|\operatorname{disc}O|}).
$$

Indeed use intervals and complex disks of radii $\exp(t_v+c)$. Since $|Ny|\ge1$, the errors in both directions are bounded by $dc$, and $|Ny|\le e^{dc}$. Only $2^{\mathrm{poly}(L)}$ different lattices $yO$ can occur, by counting integral Hermite forms of this bounded index. Call an upper bound $B$.

For a Euclidean unit direction in $H$, take $B+1$ equally spaced points along it at distance $4d^2(c+1)$ apart. Two give the same ideal. Their ratio is a unit whose log has nonzero projection onto that direction and norm at most $2^{\mathrm{poly}(L)}$. Taking directions successively perpendicular to the span already found gives a real basis of $H$ from units. Raising each to the order of the finite group $(O/D^h O)^\times$ costs a factor at most $D^{hd}$ in the log bound. Reduce the centered log vector of $\delta$ in the parallelepiped of this basis. Its mean is already small in absolute value since $D^{-bd}\le |N\delta|\le D^{bd}$. This proves the bound, including the zero-rank case.

**Proof of verification.** Put $x=D^b\delta$. Its norm has polynomial bit length. Center its log vector to weighted mean zero, obtaining $t$. Choose polynomial $k\ge1$ with $\|2^{-k}t\|_\infty\le1$. Use the same Minkowski construction at $2^{j-k}t$ for $0\le j<k$, giving $y_j$, and take $y_k=x$. Then

$$
 y_0,\qquad c_j=y_j/y_{j-1}^2\quad(1\le j\le k)
$$

are small. Indeed all their conjugates are bounded in modulus by $2^{\mathrm{poly}(L)}$ by cancellation, and the denominators of $c_j$ divide $N(y_{j-1})^2$. The inverse embedding matrix has entries bounded by $2^{\mathrm{poly}(L)}$ by the root bound and its nonzero discriminant. These facts bound the numerators as well.

Verify $I_0=y_0O,\ I_j=c_j I_{j-1}^2$ by lattice products and Hermite reduction. Require every $I_j$ to be integral of full rank, with small index. By induction $I_j=y_jO$, so this certifies integrality at every step. The sign and value of the norm follow by the same recurrence on rational numbers. For residues write $c_j=a_j/b_j$ in $O$ coordinates with positive integer denominator. To obtain $y_k\bmod M$, start modulo $M\prod b_j$, square and multiply by $a_j$, then divide the coordinates and the running modulus by $b_j$. This is exact because the true intermediate values are integral. The bit losses **add** at the divisions. This observation permits verification on a lattice with arbitrary gluing between constituents. All size tests can use polynomial cutoffs, rejecting oversized purported data. $\square$

## 2. Matrix factors

Use proximity $X\equiv Y\bmod D^hO$ to mean their difference has entries in $D^hO$, even for matrices with denominators.

**Lemma 2.** Suppose $B,B^{-1}\in D^{-b}M_m(O)$, and put $\delta=\det B$. To any polynomial precision $h$ one can replace $B$ by

$$
 E_1\cdots E_t\operatorname{diag}(\delta',1,\ldots,1)
$$

congruent to it modulo $D^hO$. Here $t$ is polynomial, the $E_j$ are small elementary transvections over $O[1/D]$, and $\delta'$ is certified as in Lemma 1 with the same signed norm as $\delta$.

**Proof.** Take $D$ divisible by 3 throughout. Apply Lemma 1 with a sufficiently high precision, for example $h+b+1$, to change the first column by a unit congruent to 1. Its norm is $1$ since it is $\pm1$ and congruent to 1 modulo 3. After stripping off the first-column determinant, the matrix
$S=B\operatorname{diag}(\delta^{-1},1,\ldots,1)$
has determinant one. Its entries and those of its inverse are in $D^{-c}O$ for $c=(m+1)b$. It suffices to approximate $S$ to precision $h+mb+1$. For $m=1$ this is immediate.

Here are details ensuring polynomial cost for this approximation. At each prime ideal of the maximal order over a prime dividing $D$, use the discrete valuation ring of the completion. The Smith decomposition there gives $S=U\operatorname{diag}(\pi^{a_i})V$ with $|a_i|\le c\,v(D)$, $\sum a_i=0$, and $U,V$ integral invertible. Move a diagonal unit through the middle to make both determinants one. Each integral special-linear matrix is a product of $O(m^2)$ integral elementary matrices by choosing unit pivots, signed swaps, eliminating and distributing diagonal units. For the last operation and for the middle diagonal use two-coordinate factors

$$
 \operatorname{diag}(u,u^{-1})=w(u)w(-1),\qquad
 w(u)=e_{12}(u)e_{21}(-u^{-1})e_{12}(u).
$$

Thus all coefficients have valuation at least $-c\,v(D)$. Concatenate the lists for all such primes, setting each coefficient to zero at the other primes. Their total length $t$ is polynomial because there are at most $d\log_2 D$ primes.

Include $|\operatorname{disc}O|$ as a factor of $D$, so $D O_K\subseteq O$. Multiply the coefficient tuples by $D^c$, apply the Chinese remainder theorem in $O_K$ modulo $D^aO_K$, then divide back by $D^c$. Small representatives exist since $O_K\subseteq D^{-1}O$ and one may reduce coordinates modulo $D^aO$. For $a=h+mb+ct+4$ the product agrees with $S$ to at least $h+mb+2$ powers of $D$ in the maximal order at those primes, by telescoping the product. Away from $D$ it is integral. Hence the difference lies in $D^{h+mb+2}O_K\subseteq D^{h+mb+1}O$. This proves the approximation. No local factorization, maximal-order data or prime list is needed in the certificate. The verifier just uses the displayed transvections, checking determinant one by their form. $\square$

## 3. Rational block models and changes of variables

We spell out which facts about rational pencils are needed. Use the classical Kronecker canonical form over $\mathbb Q$. Each singular block is multiplication by the variable linear form $x_0 X+x_1 Y$ from homogeneous degree $j-1$ to $j$ in two variables, or the transpose of that pencil, including size zero at the small end. After a common small change of coordinates avoiding infinity, a regular block is multiplication by

$$
 x_0+x_1(\theta+z)\quad\text{on }K[z]/z^e,
$$

where $\theta$ is a root of the corresponding separable irreducible factor. This is the ordinary primary cyclic block, since the minimal polynomial of $\theta+z$ is the $e$-th power of that factor. Use a power basis of an integral multiple of $\theta$ for the order in Lemmas 1–2.

These models and rational basis changes can be supplied with small coordinates. To see the size assertion, the product of elementary divisors divides any nonzero maximal normal-rank minor in the affine variable, by Smith theory. The minor has small coefficients by determinant expansion and its factors have small coefficients by the ordinary polynomial root bound and Gauss's lemma. A direction avoiding the finitely many regular roots is available among a linear number of integral directions. For fixed models an intertwining pair is in the kernel of a small linear system, with a small rational basis by minors. The determinant product on it is nonzero somewhere and hence on the grid of integers from zero to its degree in each coordinate. This gives small invertible basis changes with small inverses. A verifier checks the supplied identities, dimensions and irreducible factors (polynomial-time rational polynomial factorization suffices).

We first choose a small rational comparison $g_0,A_0,C_0$ matching the action of an existing integral comparison on the geometric regular roots. With at least three roots its projective substitution is unique for the prescribed images of three. The compositum of those six individual root fields has degree at most the product of their degrees, polynomial here. The three linear equations for projective substitution give small ratios by minors. More explicitly the entries formed from these six roots by a bounded number of operations have all conjugates and common integral denominators bounded by $2^{\mathrm{poly}(L)}$, using norms for nonzero divisions. Rational ratios thus have small bit length. For two or one roots the matching equations are rational linear conditions by expanding in the common quadratic field or in $\mathbb Q$. A conjugate pair and its prescribed image generate the same field because the matching map is rational invertible. A small invertible solution exists by the grid argument. With no roots use the identity. In every case matching the elementary-divisor labels suffices by Kronecker theory, and the same grid argument produces $A_0,C_0$.

Compose with the inverse of this small comparison. It remains to describe rational self-comparisons on the source block model whose outer substitution $g$ fixes each regular root. The original witness and its inverse were integral, so all three resulting matrices and inverses have denominators dividing a small common integer. In the following descriptions powers of that integer of polynomial exponent are harmless.

* At least three roots force $g$ scalar. For two rational points choose a small rational basis on their lines, making $g$ diagonal. For one rational point it is triangular in such a basis. The diagonal entries and reciprocals have bounded denominators, so these entries are themselves small. A possibly large triangular off-diagonal entry may be replaced by a small congruent rational at any polynomial precision, preserving the determinant.
* With no roots use Lemma 2 over $\mathbb Q$ for the whole $g$, whose determinant is a small rational. With two conjugate nonrational roots the pointwise stabilizer is a quadratic field's multiplicative group in its two-dimensional representation. Indeed diagonalize in a conjugate pair of eigenvectors. The eigenvalues are $\eta,\bar\eta$, recovered by small linear maps, and $\det g=N\eta$. Apply Lemma 1 to $\eta$ with precision increased for the fixed basis changes. In all cases the determinant of $g$ is preserved.

### Lifting the outer map

For a singular multiplication block take the two symmetric powers induced by $g$ in degrees $j-1,j$. On the transpose block take the corresponding inverse transposes in reversed order. Their determinants are powers of $\det g$ by the two eigenvalues formula, valid also by polynomial identity. A zero-dimensional space contributes determinant one.

Write $g x=(a x_0+b x_1,c x_0+d x_1)$. On a regular block put $T=\theta+z$, $u=a+cT$ and $s=(b+dT)/u-\theta$. Fixing the root means $b+d\theta=\theta(a+c\theta)$ with $u_0=a+c\theta\ne0$. Use

$$
 A_g(f(z))=f(s),\qquad C_g(f(z))=u f(s).
$$

These are invertible since $s$ has zero constant term and linear coefficient $\det(g)/u_0^2$ in the formal expansion. They satisfy $C_g P(x)=P(gx)A_g$. Triangularity gives

$$
 \det A_g=N_{K/\mathbb Q}(\det(g)/u_0^2)^{e(e-1)/2},
 \qquad \det C_g=N_{K/\mathbb Q}(u_0)^e\det A_g.
$$

Here $u_0$ is the eigenvalue on a fixed covector line. For rational roots it stays fixed under our replacement of $g$. For a conjugate pair its norm is $\det g$. With at least three roots the scalar is unchanged. Both determinants are therefore preserved. The reciprocal of $u_0$ is obtained on the same covector using $g^{-1}$. Expanding the truncated inverse of $u$ by the geometric series uses only polynomial-degree expressions in $g,g^{-1}$ with small rational data. Inverse lifts have the same bounds by using $g^{-1}$.

## 4. The fixed-variable endomorphism algebra

After stripping off the lifts, an automorphism with $g=1$ is a unit in the algebra of intertwining pairs $(R_V,R_W)$, $R_W P(x)=P(x)R_V$. Group the indecomposable blocks by type, including the length $e$ for regular blocks. For multiplicity $m_i$ the corresponding residue factor is $M_{m_i}(K_i)$, with $K_i=\mathbb Q$ on singular blocks. The quotient map keeps equal-type blocks and takes constant terms on the regular ones. It has a section acting by constant matrices on the copies.

Indeed a singular block has scalar endomorphisms by comparing the two shifts on successive monomials. In a regular block commuting with the cyclic operator gives precisely $K[z]/z^e$. Thus each endomorphism ring is local. A composition through a different indecomposable cannot be a unit on the original block, as that would split it off from the other block. These facts give multiplicativity of the quotient. Its kernel $J$ is nilpotent. In any long path of component maps in the kernel, a type visited repeatedly accumulates nonunits in its local endomorphism ring between successive visits, identifying copies. After $e$ returns this product vanishes on a regular type, or after one on a singular type. Pigeonholing types proves the assertion for all long paths.

Consequently each unit has form

$$
 (1+j)\,\operatorname{section}((B_i)_i),\qquad j\in J,\quad B_i\in GL_{m_i}(K_i).
$$

The first factor has determinant one on both spaces. For the second multiply the powers of $N\det B_i$ with exponents the dimensions over $K_i$ of the corresponding block spaces. This holds for both spaces separately even when one is zero.

The projections, sections and a basis of the kernel with coordinate extraction are small rational linear maps by the explicit models and linear algebra. Hence $B_i,B_i^{-1}$ and the coordinates of $j$ have bounded denominators, by projection on the unit and its inverse followed by one multiplication for $1+j$. Apply Lemma 2 to each $B_i$. Replace each coordinate of $j$ by a small congruent rational, retaining membership in $J$. All approximations preserve both determinants exactly.

## 5. Assembly and verification

1. Choose $D$ divisible by 3, the order discriminants, and the denominators of the fixed rational data and their indicated inverses, including basis conversions. This is a product of polynomially many small integers. The transformed integral comparison has denominator dividing a fixed power of $D$, as does its inverse. The lift formulas, their inverses and the coordinate extractions in §4 use polynomial degree and polynomial denominator exponents. In particular the coefficients of a truncated reciprocal are $(-c)^i/u_0^{i+1}$. The determinant and inverse-determinant bounds for the $B_i$ follow from minors of $B_i$ and $B_i^{-1}$.
2. View the final three matrices as expressions in the outer entries, the radical coordinates and the $B_i$, restoring all small fixed maps in the proper order. Use the adjugate divided by the fixed determinant for $g^{-1}$, enlarging $D$ by the numerator of that determinant if necessary. It is fixed by the small outer comparison and the original unimodular sign. All expressions now have polynomial total degree $l$ and coefficients in $D^{-a}\mathbb Z$ for polynomial $a$, in order coordinates. If variables have denominators dividing $D^b$, replacement to precision $h>a+bl$ changes each output entry by an integer. This follows by telescoping each monomial, and applies also in the fixed order bases. Use this precision simultaneously. This proves integrality of the new comparison. Its determinants are still $\pm1$ by §§3–4.
3. A certificate supplies the small comparisons, rational models and their basis changes, the indicated choices for the outer group, radical coordinates, elementary factors and the certified field elements. Check all small rational identities directly. In the quadratic outer case use the field representation on the two conjugate lines, so no identity test on enormous rational entries is needed. In the other cases the outer map is explicit and small. The nonzero norm checks of Lemma 1 and the determinant formulas above certify the three unimodular determinants after restoring basis changes. Membership of radical coordinates is checked by the kernel conditions.
4. To check integrality expand conceptually in the **integral** compressed variables $D^b\delta$ and $D^b\eta$, using the quadratic conjugate divided by the verified norm for inversion when needed. All other factors are explicit and small. Clear a small denominator $M$ for each resulting matrix, keeping its numerator as an arithmetic expression with integer coefficients. Give entries in each matrix a common denominator, multiply denominators at products, and use common multiples at sums. Use the direct power and truncated-series formulas of §3, with polynomially many factors per term. Products of the polynomially many small elementary matrices can first be performed exactly. This yields polynomial bit lengths for the denominators and polynomial-size evaluation circuits for the numerators. Evaluate modulo $M$ using Lemma 1 and require zero in every entry. This checks integrality without assuming that either original lattice is a direct sum of block lattices.

For soundness every accepted string defines actual field elements by the verified recurrences, rational invertible maps by the block identities, and integral unimodular maps by the last tests. For completeness the replacement argument applies to any existing integral comparison. All constructions have polynomial size in the binary input, and each compressed element has archimedean log sizes at most singly exponential. Polynomial-degree expressions and small denominators give the stated plain bit bound.

## 6. Irreducible pencils with exponentially long entries

Fix a degree $n\ge2$ field $K$ of positive unit rank, its integers $R$, an integral primitive element $\theta$, a nontorsion unit $u$ and an odd prime $p$. Put $f=p^k,\ O_f=\mathbb Z+fR,\ \alpha=f\theta$. For $v\in R^\times$ compare

$$
 (a,b),y\longmapsto(a+b\alpha)y
$$

using $O_f$ for both large lattices on one side and $vO_f$ for both on the other. Each determinant form is $N(a+b\alpha)$, irreducible by primitivity. The pairs are isomorphic via multiplication by $v$. Both lattices contain $fR$ and lie in $R$, so Hermite bases and the multiplication matrices have $O(k)$-bit entries with constants depending on the fixed data.

**What a witness must contain.** Write its outer substitution as $g(a,b)=(ra+sb,ta+wb)$. Then $C=(r+t\alpha)A$ and

$$
 A(\alpha y)=\frac{s+w\alpha}{r+t\alpha}A(y).
$$

Applying this to powers of $\alpha$ gives $A=\lambda\phi$ with $\phi$ a field automorphism and $\lambda=A(1)$. As $\phi$ preserves $O_f$, necessarily $\lambda\in vO_f^\times$. This includes degree two. Converting the witness between the chosen bases and a fixed basis of $R$ costs only $O(k)$ extra bits.

**Existence proof.** Some positive power of $u$ is $1\bmod pR$. In a basis starting with 1 its nonscalar coordinates are not all zero, since a rational unit is torsion. Write this power as $a+p^s b$, with $a$ an integer prime to $p$, $s\ge1$, and $b$ nonscalar modulo $p$. Raising to the $p$-th power increases the exact common $p$-valuation of the nonscalar coordinates by one, by the binomial theorem for odd $p$. Raising to any positive power prime to $p$ preserves that valuation. A unit scalar modulo $fR$ has inverse scalar there too. Thus powers of $u$ represent at least $p^{k-s}$ distinct cosets modulo $O_f^\times$.

By discreteness of the unit log lattice only $O((1+T)^r)$ units have all absolute log coordinates at most $T$, where $r$ is the unit rank. Take $T=p^{k/(2r)}$. Some coset avoids all those units. Use it for $v$. The product formula forces one embedding of every possible $\lambda$ to have modulus at least $\exp(T/n)$. The basis bound forces $\Omega(T)$ bits in a witness entry. Since $L=O(k)$ for fixed $n$, this proves the lower bound. The argument applies in every fixed positive-rank field, hence in each degree by taking a totally real field.

### Explicit choice in each degree

Choose a prime $\ell\equiv1\bmod 2n$ and the degree $n$ subfield of the $\ell$-th cyclotomic field. It is totally real and abelian. Fix an odd $p\nmid n$, fundamental units $u_1,\ldots,u_{n-1}$ and take

$$
 v=u_1^{p^{\lfloor k/2\rfloor}}.
$$

Here we use the [abelian case of Leopoldt's conjecture](https://link.springer.com/article/10.1007/s40993-026-00717-2), due to Ax and Brumer. Its precise use is injectivity of the $p$-adic log map on the free unit lattice tensored with $\mathbb Q_p$.

If $w\in O_f^\times$, it is scalar modulo $p^kR$ with scalar a $p$-adic unit. Its $p$-adic log is therefore scalar modulo $p^k(R\otimes\mathbb Z_p)$, by the convergent log on principal units. Its trace is zero by the norm, so $p\nmid n$ makes this log zero modulo $p^k$. A fixed left inverse to the fundamental-unit log matrix has bounded denominators. Hence the exponents of $w$ are all divisible by $p^{k-C}$ for a fixed $C$. The first exponent in $vO_f^\times$ has absolute value at least $p^{\lfloor k/2\rfloor}$ for all sufficiently large $k$. Real log independence gives the lower bound. One needs only $v\bmod fR$ to specify $vO_f=\mathbb Z v+fR$, so the definition uses no long input entries. The preceding existence argument is independent of the $p$-adic theorem.
