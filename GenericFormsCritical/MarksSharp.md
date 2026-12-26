# Quantitative marked sets and Koszul exactness beyond twice the degree

Write $\log$ for the natural logarithm. All implied constants are absolute.

**Theorem.** For each $r\ge 2$ there is an integer
$$
 2\le D=D(r)\le \exp\big(O(r^2\log^6(2r)\log^2(2\log(2r)))\big)
$$
with the following property. Let $k$ be any infinite field, $r<2^m$, $R=k[x_0,\ldots,x_m]$, and $q\ge1$ an integer. For general forms $f_1,\ldots,f_r$ of arbitrary prescribed degrees $d_i\ge Dq$, every sublist has vanishing positive Koszul homology in all total degrees
$$
 T<(2D+1)q.
$$
Consequently the Hilbert series of the quotient by the list agrees through this interval with
$$
 \frac{\prod_i (1-z^{d_i})}{(1-z)^{m+1}},
$$
also after positive truncation at the first nonpositive coefficient.

For example, with $d=\min_i d_i\ge6D^2$ take $q=\lfloor d/D\rfloor$. Then $(2D+1)q>2d+d/(2D)$. Thus the assertion extends past the first possible Koszul degree with a margin depending only on $r$. In particular if $r^2\log^6(2r)\log^2(2\log(2r))=o(\log d)$, with $m,r$ allowed to grow under $r<2^m$, the interval extends to at least $2d+d^{1-o(1)}$ for sufficiently large $d$.

D. Ganz, [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/pdf/2612.06320v1), Sections 7–9, proves the qualitative interval in the subcritical case using marked exponents, coefficient differentiation and power substitution. Our quantitative step is a bound on the product of the shorter side lengths of a box modeling a set of small doubling. It permits simultaneous avoidance of a finite family of integer matrices, without enumerating the additive relations in every projected set. We give all steps from marked exponents to the interval below. The result does not settle the full series for arbitrary lists.

## A coordinate box from a small sumset

Set $H=\log^6(2r)\log(2\log(2r))$. We give the box construction used for a hypothetical failure of (2). The initial progression covering the set need not be proper. We recover coordinates preserving pair-sum relations by taking integer linear functionals on the box of formal coefficients.

Suppose $A\subset\mathbb Z^m$ is finite, $|A|\ge r$, and $|A+A|<r|A|-\binom r2$. Let $sA$ denote an $s$-fold sumset with $0A=\{0\}$. We use the following facts.

* By T. Sanders, [On the Bogolyubov–Ruzsa lemma](https://arxiv.org/pdf/1011.0107), Theorem 1.1 with both sets equal to $A$, there is a proper symmetric generalized arithmetic progression $Q\subset 2A-2A$ with $O(\log^6(2r))$ axes and $|Q|\ge e^{-O(H)}|A|$. The finite subgroup is trivial in $\mathbb Z^m$. Properness here means that each choice in the defining integer box has a distinct image.
* The Plünnecke–Ruzsa inequality gives $|aA-bA|\le r^{a+b}|A|$ for nonnegative integers $a,b$. See G. Petridis, [New Proofs of Plünnecke-type Estimates for Product Sets in Groups](https://arxiv.org/abs/1101.3507).
* A finite set $X$ of affine dimension $h$ in integer coordinates satisfies $|X+X|\ge(h+1)|X|-\binom{h+1}2$. This follows from Freiman's dimension lemma, Proposition 1.5 in B. Green and T. Tao, [Compressions, convex geometry and the Freiman–Bilu theorem](https://arxiv.org/pdf/math/0511069). The Freiman dimension is at least the affine dimension by projecting to independent coordinate functionals on the affine span. The displayed bound increases until $h+1=|X|$.

Starting from $Q_0=Q$, at each step take a maximal $B_j\subseteq A$ of size at most $2r$ whose translates $b+Q_{j-1}$ are disjoint for $b\in B_j$. If the size is $2r$, set $Q_j=B_j+Q_{j-1}$ and continue. After $s$ such steps,
$$
 (2r)^s|Q|=|Q_s|\le |(s+2)A-2A|\le r^{s+4}|A|.
$$
Hence we stop with $s=O(H)$ and $|B_{s+1}|<2r$. Maximality gives
$$
 A\subseteq B_{s+1}+Q_s-Q_s
 = B_{s+1}+\sum_{j=1}^s(B_j-B_j)+Q-Q .
$$
Represent the final set $B_{s+1}$ by unit vectors on a block of axes, and each difference of two elements of $B_j$ by a difference of unit vectors on its own block. The set $Q-Q$ uses the original axes of $Q$ with side cardinalities at most twice the original ones. Thus we have an integer box of dimension $b=O(rH)$ and side cardinalities $l_1,\ldots,l_b$ with
$$
 \prod_i l_i\le 3^{O(rH)}|Q|\le \exp(O(rH))|A|
$$
mapping by a linear map onto a set containing $A$. For each $a\in A$ select one such lift $z_a$ using the indicated unit vectors and differences. Each lift has at most $O(H)$ nonzero entries because $Q$ is symmetric, and we take its difference box centered at zero.

Before continuing, project onto a subset of coordinate axes giving a linear isomorphism on the linear span of the selected lifts. This is possible by choosing independent coordinate functionals there. It can only decrease box volume and support sizes and we still have a linear map taking the lifts to their original points. Keep the same notation for the selected axes. Now the lifts span $\mathbb R^b$.

Let $W$ be the real span of all $z_a+z_b-z_c-z_d$ with $a+b=c+d$ in $A$ (here the letters index points). Set $D_0=\operatorname{diag}(l_1,\ldots,l_b)$ and $\Lambda=W^\perp\cap\mathbb Z^b$. The scaled lattice satisfies
$$
 \det(D_0\Lambda)\le \left(\prod_i l_i\right)
             (C\sqrt H)^{\dim W} . \tag{1}
$$
Here determinant means covolume in the linear span. Indeed choose an integer basis of $\Lambda$ as the rows of $U$ and a real basis of $W$ among the indicated integer relation vectors as the rows of $V$. The maximal minors of $U$ have greatest common divisor one, since the integer kernel is saturated and hence extends by a basis of a free complement in $\mathbb Z^b$. The maximal minors of $V$ are a common nonzero scalar times the signed complementary minors of $U$ by orthogonal complementarity (equivalently, by taking the Hodge dual of the row wedge). This scalar is an integer by primitivity. Thus Cauchy–Binet bounds the row covolume of $UD_0$ by $\det(D_0)$ times that of $VD_0^{-1}$. The latter is at most $(C\sqrt H)^{\dim W}$ by Hadamard's inequality since each relation uses $O(H)$ coordinates and the scaled entries have absolute value at most two. The same formula uses empty minors of value one in rank zero.

Put $p=b-\dim W$. The linear map taking $z_a$ to $a$ annihilates $W$, so $p>0$. By Minkowski's second theorem there are $p$ independent $u_i\in\Lambda$ with
$$
 \prod_i\|D_0 u_i\|_2\le p^{p/2}\det(D_0\Lambda).
$$
Indeed the Euclidean unit ball in the span contains a cube of side $2/\sqrt p$ in orthonormal coordinates. Map a lift $z$ to the integer coordinates $(u_i\cdot z)_i$. This map has kernel $W$, so it preserves additive relations of pairs on the chosen lifts and introduces none on $A$, since the map back to $A$ factors through these coordinates. It is injective on the lifts for the same reason. Each coordinate takes values in an integer interval of cardinality at most $1+\sqrt b\|D_0 u_i\|_2\le 2\sqrt b\|D_0 u_i\|_2$.

Project the new points onto $h$ axes giving an affine isomorphism on their affine span of dimension $h$. This preserves all pair-sum data because differences of pair sums belong to the space of differences. Hence $h\le r-2$ by the dimension lemma and the assumed violation. Write $X$ for the resulting set. We still recover $A$ by an affine map on $X$. Since the lifts span $\mathbb R^b$, their images under the rank-$p$ map span $\mathbb R^p$ linearly. Thus $p\le h+1\le r-1$. Our volume estimate and (1) give a box containing $X$ of volume at most
$$
 (2\sqrt b)^p p^{p/2}\det(D_0\Lambda)
 \le E|A|,\qquad E=\exp(C' r H\log(2H)).
$$
This construction in particular avoids any assumption identifying a progression's number of axes with the affine dimension of the original set.

## Quantitative marks

Put $t=\lceil\log_2(r+1)\rceil\le m$. There exist distinct points $p_1,\ldots,p_r\in\mathbb Z_{\ge0}^m$ with only the first $t$ coordinates used and with coordinate sums at most $\exp(O(r^2 H\log(2H)))$ such that every finite set $A\subset\mathbb Z^m$ containing them satisfies
$$
 |A+A|\ge r|A|-\binom r2. \tag{2}
$$

To see this, suppose (2) fails and take the model $X$ above with box side cardinalities $L_1\ge\cdots\ge L_h\ge1$. Translate the box to start at zero. Compress $X$ along each axis, replacing each nonempty fiber by an initial interval of the same size. This preserves closure under decreasing coordinates already treated, since nested fibers remain nested. It cannot increase doubling. In a fiber of the sumset, any pair of input fibers of sizes $a,b>0$ gave at least $a+b-1$ points by an increasing path. After compression they contribute an initial interval of exactly that size, and the union takes the maximum. We get a downset $Y$ of the same size with $|Y+Y|<r|Y|$.

For each $y\in Y$, all points $2y-v$ with $v$ zero or one on each positive coordinate and zero elsewhere belong to $Y+Y$. The choices for different $y$ are disjoint by rounding each half-coordinate up. It follows that
$$
 \sum_{y\in Y}2^{|\operatorname{supp} y|}<r|Y|.
$$
At least $2^{-t}|Y|$ points have support size at most $t-1$, since $r\le2^t-1$. Each such support contributes at most $\prod_{j\le u}L_j$ points for $u=\min(h,t-1)$, and there are at most $2^h$ supports. Comparing to box volume gives
$$
 \prod_{j>u}L_j\le 2^{h+t} E\le B:=2^{2r}E. \tag{3}
$$

We can now choose marks in advance. Let $\mathcal S$ consist of all integer matrices with $r-1$ columns and $0\le b\le r-2$ rows for which some positive integers $M_1,\ldots,M_b$ satisfy $\prod M_j\le B$ and row $j$ has entries of absolute value at most $M_j$. For fixed $b$ there are at most $B^b$ choices of lengths. Each gives at most $(3^bB)^{r-1}$ matrices. Hence
$$
 |\mathcal S|\le \exp\big(O(r^2\log^6(2r)\log^2(2\log(2r)))\big).
$$
Choose a $t$-by-$(r-1)$ matrix $P$ with nonnegative integer entries so that for every $S\in\mathcal S$ the restriction $P|_{\ker S}$ has rank $\min(t,\dim\ker S)$ over $\mathbb Q$. For each $S$ choose a basis matrix for its kernel. A maximal minor of its product on the left by a variable $P$ can be chosen nonzero as a polynomial, by extending linear functionals from the kernel. Multiply these polynomials and factors requiring the first-row entries to be nonzero and pairwise distinct. The resulting nonzero polynomial has degree at most $t|\mathcal S|+r^2$. It cannot vanish on a grid having one more choice in each variable than this degree, by successive univariate interpolation. Use the grid starting at zero. Take $p_1=0$ and the columns of $P$ padded by zeros for the remaining points. Their coordinate sums have the stated bound.

If a violating $A$ contained these marks, form the matrix $S$ of their coordinate differences from the first mark in the last $h-u$ axes of $X$. By (3) it lies in $\mathcal S$. The affine recovery map from $X$ to $A$ shows that $P(\ker S)$ has dimension at most $u$, since only the first $u$ axes can contribute. Yet
$$
 \dim\ker S\ge r-1-(h-u)\ge u+1,\qquad t\ge u+1.
$$
This contradicts the choice of $P$ and proves (2).

## The degree-$2D$ test

Let $D$ be the larger of $r$ and the maximum coordinate sum of the marks. The choice in the first $t$ coordinates makes this independent of $m$. Write $V=R_D$. For a general list of $r$ forms in $V$, every subspace $U\subseteq V$ containing the list satisfies
$$
 \dim U^2\ge r\dim U-\binom r2, \tag{4}
$$
where $U^2$ means the span of products. Indeed first specialize the forms to monomials with exponents $p_i$ on the last $m$ variables, padded to degree $D$ by $x_0$. In any monomial order the pivot monomials of a basis in echelon form are exactly all possible leading monomials of elements of $U$. Their exponents after dropping the $x_0$ coordinate therefore form a set $A$ containing the marks. For each distinct point of $A+A$ take one realizing product. Distinct leading monomials give independence, proving (4).

For each fixed dimension of $U$, the incidence of tuples and containing subspaces violating (4) is closed in the product of tuple space and the Grassmannian. Containment is given by vanishing in the universal quotient and the violation by rank minors. Projection to tuple space is closed by projectivity of the Grassmannian. The monomials avoid the finite union of these images, so (4) holds at independent generic coefficients, including for subspaces over their rational function field.

Let $K$ be this rational function field over $k$, let $F_i$ be the generic forms and write $V_K=V\otimes_k K$. Put
$$
 W=\langle F_i\rangle,\qquad I=WV_K,\qquad U=\{a\in V_K:aV_K\subseteq I\}.
$$
In particular $W\subseteq U$. For arbitrary $v_i\in V_K$ there is a $k$-derivation of $K$ with $\partial F_i=v_i$, a linear combination of the partial derivatives in the independent coefficients with values in $K$. Extend coefficientwise to polynomials, fixing the variables.

If $\sum F_i g_i=0$ with $g_i\in V_K$, differentiating yields $\sum v_i g_i\in I$ for every choice of the $v_i$. Thus $g_i\in U$ for every $i$. Also if $a,b\in U$ write $ab=\sum F_i g_i$. Differentiation again gives $\sum v_i g_i\in I$, since $(\partial a)b+a(\partial b)\in I$. Thus $U^2=WU$. Consequently the kernel of $(g_i)\mapsto\sum F_i g_i$ on $V_K^r$ is the kernel on $U^r$, of dimension
$$
 r\dim U-\dim U^2\le\binom r2 .
$$
The generic forms are independent and the arrays $g_i=\sum_j h_{ij}F_j$ from alternating scalar matrices are therefore independent as a linear family of dimension $\binom r2$. Here $h_{ii}=0$, $h_{ji}=-h_{ij}$ in every characteristic. This proves that all relations in total degree $2D$ are uniquely of this form. The same holds on a nonempty open by the rank minors and independence.

## Transfer to arbitrary degrees

Choose distinct $a_i\in k$. In variables $Y_0,\ldots,Y_m$ choose $F_i$ passing the degree-$2D$ test and restricting independently to each of the hyperplanes $Y_0=a_i^qY_1$. Such restriction is surjective on forms, and the target has dimension $\binom{D+m-1}{m-1}\ge r$ since $m\ge2$ and $D\ge r$. Thus each additional condition gives a nonempty open. The finitely many opens meet over the infinite field. There are no relations below $2D$, since multiplying such a relation to degree $2D$ by a positive power of one hyperplane equation would give a scalar alternating relation vanishing coefficientwise on that hyperplane, forcing its matrix to be zero.

Put
$$
 G_i=F_i(x_0^q,\ldots,x_m^q),\qquad
 b_i=d_i-Dq,\qquad \ell_i=x_0-a_i x_1,\qquad f_i=\ell_i^{b_i}G_i.
$$
First consider a homogeneous relation $\sum_i G_i u_i=0$ in total degree $T<(2D+1)q$. The polynomial ring is free over the subring generated by $x_j^q$, with basis $x^\alpha$ for $0\le\alpha_j<q$. In each such component the relation becomes one among the $F_i$ of total degree $(T-|\alpha|)/q$ when this is integral, and has zero coefficients otherwise. Only degree $2D$ can contribute, giving a unique expression
$$
 u_i=\sum_j H_{ij}G_j
$$
with $H$ alternating and its entries homogeneous of degree $T-2Dq<q$. We use zero spaces in negative degree. Uniqueness follows componentwise because every monomial of that degree already has all exponents below $q$.

A relation $\sum_i f_i g_i=0$ yields this expression with $u_i=\ell_i^{b_i}g_i$. In row $i$ every $H_{ij}$ is divisible by $\ell_i^{b_i}$. Indeed, if $b_i>0$ reduce the row modulo $\ell_i$. The $G_j$ become the restricted forms in the $q$th powers of $x_1,\ldots,x_m$. As each coefficient has degree below $q$, its monomials have distinct residue vectors. In each component independence of the restricted forms forces the scalar coefficients to vanish. Thus $\ell_i$ divides each entry. Divide the row by $\ell_i$ and repeat. By alternation each off-diagonal entry is also divisible by $\ell_j^{b_j}$. The different linear forms are coprime, so
$$
 H_{ij}=\ell_i^{b_i}\ell_j^{b_j}B_{ij},\qquad
 g_i=\sum_j B_{ij} f_j
$$
for a unique alternating matrix with entries of degree $T-d_i-d_j$. This is exactly surjectivity onto cycles of the second Koszul differential and its injectivity. Higher terms vanish since $T<3Dq$.

For a sublist the same proof works. In the degree-$2D$ test extend any relation by zeros, and independence forces the omitted rows and hence columns of its matrix to vanish. Finally exactness at a positive degree of a complex of fixed dimensions is open by adjacent rank minors. The special tuple just constructed witnesses the finitely many conditions simultaneously, proving them for general tuples. Euler characteristics now give the Hilbert series claim. Vanishing of a graded quotient piece persists in higher degrees by standard gradedness, so positive truncation makes no change through this interval.
