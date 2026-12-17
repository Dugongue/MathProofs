# Odd-characteristic comparison and determinant counts

[Project index](README.md)

We extend the determinant comparison theorem of Ganz to finite fields of odd characteristic. Orthogonal components contribute correlated signs. After Smith reduction, a binary rank measures exactly how much these signs enlarge the determinant image. This gives deterministic feasibility and exact counting, and reduces unrestricted construction in both directions to root extraction with a binary exponent. The bounds are polynomial in the input length and the characteristic. A separate conditional corollary removes the root oracle.

## 1. Statement and conventions

Let $k=\mathbb{F}_q$, $q=p^n$, with $p$ odd, presented by an irreducible polynomial over $\mathbb{F}_p$. Use explicit bases and dense data, counting all space dimensions in the input size. A diagram has named spaces, linear arrows, bilinear pairings between any two spaces, homogeneous quadratic forms on individual spaces, vectors and covectors. A comparison $X\to Y$ is a family of invertible linear maps transporting all entries in order. Thus $a_jC=C'a_i$ for an arrow and $a_i^TB'a_j=B$ for a pairing. Subspaces and quotients may be named via inclusions and projections, whose induced maps are unique. There is no permutation or mixing of labels.

Write $\mathrm{Root}_k(D,a)$ for the task of finding $z\in k^\times$ with $z^D=a$ or reporting failure, for $a\in k^\times$ and a positive binary integer $D$. Throughout, efficient means deterministic bit complexity polynomial in the input length and $p$. Oracle statements use the same bound, hence ordinary polynomial time for each fixed $p$ as $n$ varies.

### Theorem 1

For $h$ selected named spaces the attainable determinant tuples are either empty or an efficiently computable coset with a polynomial-size description. For any prescribed tuple, feasibility and the exact number of comparisons are efficiently computable. For fixed $h$ one can also construct a comparison efficiently. For variable $h$ construction and $\mathrm{Root}_k$ reduce efficiently to each other by deterministic oracle reductions over the same field. The reverse reduction uses identical diagrams of linear arrows in dimensions at most three.

This is the odd-characteristic counterpart of [G, Thm. 9.1]. We use the paired primal and dual spaces of [G, §2] and the algebra decomposition of [IQ, Thm. 18]. Sections 2–6 prove Theorem 1 independently of any discrete-logarithm claim.

## 2. The comparison algebra and its radical

Reject dimension mismatches. Replace $Q$ by $(Q(x+y)-Q(x)-Q(y))/2$, which recovers $Q$ on the diagonal. Add a common line $L$ with pairing $xy$ and encode vectors and covectors as arrows from and to $L$. Temporarily allow either isometry of $L$. An extended comparison acts there by $\epsilon=\pm1$. Multiplying every component by $\epsilon$ normalizes it to the identity on $L$. Each original comparison has exactly two extended lifts, opposite to each other. We therefore use the normalized coordinates

$$
\delta_j(a)=\det(a_j)\epsilon^{\dim V_j}
$$

and divide extended counts by two. These coordinates multiply under composition, including for comparisons between different diagrams in the chosen bases.

On $X\oplus Y$ take block sums of arrows and orthogonal sums of pairings. Form the matrix algebra $A$ of tuples $(a_i,b_i)$ on the spaces and their duals satisfying

$$
a_jC=Ca_i,\quad b_iC^T=C^Tb_j,\qquad
 b_iB=Ba_j,\quad b_jB^T=B^Ta_i .
$$

These linear equations are closed under products and under the involution $(a_i,b_i)^*=(b_i^T,a_i^T)$. The projections $e,f$ onto $X,Y$ and their duals are complementary self-adjoint idempotents. Extended comparisons are in bijection with $u\in fAe$ such that $u^*u=e$, $uu^*=f$. Indeed these equations force $b_i=a_i^{-T}$ on the corresponding source and target blocks, and substitution gives exactly the transport conditions.

Put $J=\operatorname{rad} A$. It is stable under $*$, since it is the largest nilpotent ideal. By [IQ, Thm. 18] we can compute $J$ and a surjection onto $A/J$ as a product of full matrix algebras over explicit extensions of $k$, with linear preimages. The involution descends and is computed on a basis.

### Lemma 2

Every comparison modulo $J$ lifts efficiently. For $R=eAe$, $I=eJe$ and $U(R)=\{g\in R^\times:g^*g=e\}$, the kernel of $U(R)\to U(R/I)$ has order $q^s$, where $s=\dim_k\{x\in I:x^*=-x\}$, and has trivial determinant coordinates.

**Proof.** Take any lift $x$ projected into $fAe$. If $r=x^*x-e\in J^a$, replace $x$ by $x(e-r/2)$. The new error is $-3r^2/4+r^3/4\in J^{2a}$. Since $J^{1+\dim A}=0$, iteration gives $u^*u=e$. Then $f-uu^*$ is a nilpotent idempotent, hence zero. The argument applies also with both corners equal to $e$. The Cayley map $x\mapsto(e-x)(e+x)^{-1}$ bijects the indicated skew subspace with the kernel, with inverse $g\mapsto(e-g)(e+g)^{-1}$ since $2$ is invertible. Every kernel element acts unipotently on every space, including $L$.

## 3. Constructive comparison in the quotient

We detail the field operations to avoid assuming a generator or a factorization of $q-1$. Over any explicit field $E$ used here, roots of polynomial-degree polynomials are easy to list. Take the gcd with $X^{|E|}-X$ by modular powering. Split the resulting squarefree product by taking gcds with $\mathrm{Tr}_{E/\mathbb{F}_p}(bX)-c$ for a prime-field basis of $b$'s and $c\in\mathbb{F}_p$, computing traces modulo each factor. Nondegeneracy of the trace pairing separates every two roots.

### Lemma 3

For an explicit extension $K/E$ of degree $d$, a preimage under $\operatorname{N}_{K/E}$ of any $a\in E^\times$ is efficiently computable.

**Proof.** Follow [G, §9.3]. Put $m=|E|-1$, $M=|K|-1$. Trial-divide $d$ and separate from $m$ the full prime powers $\ell^v$ for primes dividing $d$. Split $a$ accordingly by Chinese remainder exponents (one on the selected modulus, zero on the others). On the remaining modulus $m_0>1$, coprime to $d$, raise its component to $d^{-1}\bmod m_0$ in $E$. For each separated prime put $u=v_\ell(M)$. Starting with a nonidentity $\ell$th root of unity in $K$, repeatedly take $\ell$th roots until obtaining $z$ of order $\ell^u$. Cyclicity guarantees each step and $\ell\le d$. Then $w=z^{M/m}$ has order $\ell^v$. For the selected component $b=w^t$, after recovering $t_0=t\bmod\ell^j$, compare $(bw^{-t_0})^{\ell^{v-1-j}}$ with the $\ell$ powers of $w^{\ell^{v-1}}$ to get the next digit. Use $z^t$ and multiply all preimages. There are at most $\log_2 M$ digits or lifting steps per prime.

The involution permutes the central primitive idempotents. On an exchanged pair choose in the first factor any isomorphism between the images of $\bar e,\bar f$ if their ranks agree, extended by zero on the complementary space. The second component is the adjoint of the inverse corner map. Unequal ranks preclude comparison.

On a fixed $M_t(K)$ let $\sigma$ be the induced center automorphism. Solve $X^{\sigma T}H=HX^*$ on a $k$-basis. Composing $*$ with conjugate transpose gives a $K$-automorphism, inner by Skolem–Noether, so solutions form a $K$-line with invertible nonzero members. Since $H^{\sigma T}$ lies on this line, take the nonzero sum or difference with $H$ to obtain a Hermitian or skew-Hermitian matrix. For nontrivial $\sigma$ multiply a skew matrix by a nonzero $b-\sigma(b)$ to make it Hermitian. Thus the images of the two self-adjoint projections are nondegenerate and comparison amounts to an isometry of the restrictions, extended by zero on the orthogonal complement.

## 4. Classical factors and determinant characters

Use symplectic bases for alternating forms. For symmetric and Hermitian forms diagonalize by orthogonal elimination. A nonzero diagonal value can be found by testing basis vectors and $v_i+bv_j$ for basis scalars $b$ over the fixed field, by polarization and trace nondegeneracy. Normalize Hermitian entries by Lemma 3 over the fixed field. In the symmetric case scale each diagonal entry to $1$ or a common nonsquare $\nu$ chosen from the entries, testing ratios by square roots. A pair $\nu,\nu$ is equivalent to $1,1$ via columns $(x,y),(-y,x)$ with $x^2+y^2=\nu$. If $i^2=-1$ in the field take $x+iy=\nu$, $x-iy=1$; otherwise use the quadratic norm. Thus matching dimensions and, in the symmetric case, matching determinant square classes suffice and are necessary. This constructs an initial comparison $u_0$ by Lemma 2, or proves emptiness.

All extended comparisons now form $u_0U(R)$. The quotient $R/I=\bar e(A/J)\bar e$ is semisimple, so $I=\operatorname{rad} R$. Retain its nonzero matrix factors $M_{d_\alpha}(K_\alpha)$, computed by restricting to the projection images. Its unitary group is the product of one $\mathrm{GL}$ per exchanged pair and the isometry groups of the restricted forms on fixed factors. Write $P$ for its order. For clarity the standard finite classical group orders [T] are given below, with $Q$ the field size (fixed field size for unitary groups) and $F_r=\prod_{i=1}^r(Q^{2i}-1)$.

$$
\begin{aligned}
|\mathrm{GL}_d(Q)|&=\prod_{i=0}^{d-1}(Q^d-Q^i),&
|\mathrm{Sp}_{2r}(Q)|&=Q^{r^2}F_r,\\
|\mathrm U_d(Q)|&=Q^{d(d-1)/2}\prod_{i=1}^d(Q^i-(-1)^i),&
|\mathrm O_{2r+1}(Q)|&=2Q^{r^2}F_r,\\
|\mathrm O^{\pm}_{2r}(Q)|&=2Q^{r(r-1)}(Q^r\mp1)F_{r-1}.
\end{aligned}
$$

The plus type has $(-1)^r\det H$ square for the restricted symmetric matrix.

For each primal space $V_j$ of $X$, including $L$, compute the multiplicity $m_{j\alpha}$ of the natural simple module by summing over $I^aV_j/I^{a+1}V_j$ the dimension of its $\alpha$-central summand over $k$ divided by $d_\alpha[K_\alpha:k]$. Lifts act independently of choice on these layers. Put $n_{j\alpha}=m_{j\alpha}+(\dim V_j)m_{L\alpha}$ for the prescribed rows. Block triangularity and restriction of scalars give

$$
\delta_j(g)=\prod_\alpha \operatorname{N}_{K_\alpha/k}(\det \bar g_\alpha)^{n_{j\alpha}} .
$$

Indeed each layer is a sum of natural modules, and the determinant over $k$ on one copy is the product of the conjugates of its determinant over $K_\alpha$.

## 5. Signs, counting and construction

For an integer matrix $A$ put $[A]\left(z\right)_j=\prod_i z_i^{A_{ji}}$, so $[AB]=[A]\circ[B]$. Form an integer matrix $M$ with one column $n_{\bullet\alpha}-n_{\bullet\alpha'}$ per exchanged pair and a binary matrix $S$ with one column $[K_\beta:k]n_{\bullet\beta}\bmod 2$ per orthogonal factor. If these have $b,c$ columns respectively, the attainable tuples are exactly

$$
\delta(u_0)\,[M]((k^\times)^b)\,(-1)^{S\mathbb{F}_2^c}.
\tag{1}
$$

Indeed the paired determinants have inverse norms, as the identification of centers fixes $k$. Any norm is realized by inserting a preimage from Lemma 3 in one diagonal position. Symplectic determinants are one (by the Pfaffian identity), and unitary determinants have norm one to the fixed field, hence to $k$. Orthogonal determinants are signs, both realized by identity and negation of one orthogonal basis vector. The norm of $-1$ is $(-1)^{[K_\beta:k]}$. Independent choices lift by Lemma 2, proving both inclusions.

Compute a Smith form $UMV=\Delta$ with unimodular multipliers [KB] and positive diagonal $d_1,\ldots,d_r$ followed by zeros. Reject zero target coordinates. For target $t$ put

$$
a=[U](t/\delta(u_0)),\quad B=US\bmod 2,\quad
 e_i=(q-1)/\gcd(q-1,d_i)\quad(i\le r).
$$

In the transformed coordinates the equations are $w_i^{d_i}=a_i(-1)^{(By)_i}$ for $i\le r$, with left side $1$ for $i>r$. The power subgroup has order $e_i$, so an even $e_i$ requires just $a_i^{e_i}=1$. An odd $e_i$ requires $a_i^{e_i}=(-1)^{(By)_i}$. For $i>r$ require $a_i=(-1)^{(By)_i}$. In the latter two tests reject values outside $\{\pm1\}$ and solve the resulting binary system.

Let $B_*$ retain the odd-$e_i$ rows and all rows beyond $r$. Modulo the power image, the sign map has kernel $\ker B_*$ by the same tests with $a=1$. Thus the image size is $2^{\operatorname{rank}_{\mathbb{F}_2}B_*}\prod_{i\le r}e_i$. Each feasible target has exactly

$$
\frac{q^s P}{2\cdot 2^{\operatorname{rank}_{\mathbb{F}_2}B_*}\prod_{i\le r} e_i}
$$

original comparisons by equal fibers, Lemma 2 and normalization on $L$. Empty products are one. For example a single square coordinate with an independent sign doubles its image over $\mathbb{F}_7$ but leaves it unchanged over $\mathbb{F}_5$.

## 6. Search and the conditional consequence

Given a feasible sign vector, query $\mathrm{Root}_k$ on each nonzero Smith coordinate, complete $w$ to length $b$ with ones and take $z=[V]\left(w\right)$. Then $[U][M]\left(z\right)=[\Delta](w)$. Realize these norms and the signs as in (1), lift, compose on the right of $u_0$ and normalize on $L$. For fixed $h$ and $r>0$, $\prod_{i\le r}d_i$ divides any nonzero $r$-minor, hence is at most $r!\max(1,\|M\|_{\max})^r$. The multiplicities are bounded by space dimensions. Thus for fixed $h$ the root polynomials have polynomial degree and Section 3 suffices without an oracle.

Conversely use Ganz's construction [G, §9.4]. A line carries an unknown scalar $x$. A direct sum with the coordinate inclusions from input lines forces the diagonal action of their scalars, including for repeated inputs. Determinant one on a sum of two lines enforces inverse scalars. To enforce $z=xy$ introduce $z'$ inverse to $z$ and prescribe determinant one on the sum for $x,y,z'$. Repeated squaring and multiplication compute $x^D$ with $O(\log(1+D))$ such gates. Prescribe $a$ on the output line. The two diagrams are identical and every root extends uniquely. This proves the reverse reduction.

All algebra dimensions, radical lengths and field degrees over $\mathbb{F}_p$ are polynomial in the input size. Fixed fields are kernels of $\sigma-1$ and bases over them follow by linear algebra. Section 3 uses only polynomial-degree arithmetic and loops polynomial in $p$ and these dimensions. Smith multipliers have polynomial bit length and their action uses binary powering. Counts have polynomial bit length since even all families of matrices number at most $q^{\sum_j(\dim V_j)^2}$ over all vertices. This completes Theorem 1.

### Corollary 4

Assuming the Candidate Theorem of [D], unrestricted construction takes deterministic polynomial time for each fixed odd characteristic.

**Proof.** Shoup's small-characteristic candidate set [S] contains a primitive element $\gamma$, identified by the assumed exact order algorithm. For $a\ne0$ the assumed logarithm algorithm gives $t=\log_\gamma a$. Solve $Dx\equiv t\bmod(q-1)$ by the Euclidean algorithm and return $\gamma^x$, or report failure. Apply Theorem 1.

## References

- **[D]** Anonymous. [Deterministic Polynomial-Time Discrete Logarithms in Finite Fields of Fixed Odd Characteristic: With Large Constants](https://hexagonmath.org/pdf/2612.02168v3). Hexagon 2612.02168v3, p. 1.

- **[G]** D. Ganz. [Isometry of quadratic tuples in characteristic two](https://hexagonmath.org/pdf/2612.01549v1). Hexagon 2612.01549v1.

- **[IQ]** G. Ivanyos and Y. Qiao. [Algorithms based on $*$-algebras, and their applications to isomorphism of polynomials with one secret, group isomorphism, and polynomial identity testing](https://arxiv.org/pdf/1708.03495). arXiv:1708.03495.

- **[KB]** R. Kannan and A. Bachem. Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix. SIAM J. Comput. 8 (1979), 499–507.

- **[S]** V. Shoup. [Searching for primitive roots in finite fields](https://shoup.net/papers/primroots.pdf). Math. Comp. 58 (1992), 369–380.

- **[T]** D. E. Taylor. The Geometry of the Classical Groups. Heldermann, 1992.
