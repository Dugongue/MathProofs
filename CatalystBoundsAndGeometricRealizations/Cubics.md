# Every projective scheme inside the second multiplication at a unique shortest cubic scheme

One rational cubic can have a unique shortest complex spanning scheme, with an incidence ring whose maximal ideal has cube zero, and still encode an arbitrary projective scheme defined over the rationals. The decoder below uses only the abstract local algebra. No distinguished subspace, basis, system of equations or projection accompanies it. The encoded scheme can have arbitrarily large nilpotence order even though the parameter algebra has only three graded pieces.

The starting points are [Ganz on finite tests and cubic rank](https://hexagonmath.org/2612.05202v1), the [infinitesimal incidence theorems](../IncidenceAndCatalystLaws/Infinitesimal.md), and the problem of realizing projective schemes by [invariant subspaces of pairs](../InvariantSubspaceCrossovers/ProjectiveSchemeUniversality.md). For arithmetic compare [Ganz on bilinear universality](https://hexagonmath.org/2612.00484v2). Here the distinction between the parameters of a scheme and an algebra constructed from those parameters matters throughout.

## An intrinsic construction

For a finite local algebra $A$ with residue field the ground field of characteristic zero, put $V=\mathfrak m/\mathfrak m^2$, $D=\mathfrak m^2/\mathfrak m^3$ and let $\mu$ be their symmetric multiplication $V\times V\to D$. Over the algebraic closure set
$$
 W=\langle v\in V\mid \operatorname{rank}\mu(v,-)\le1\rangle,\qquad
 H=\{x\in V\mid \mu(x,W)=0\}.
$$
Here the span uses geometric points. Both subspaces descend by Galois invariance. Define
$$
 Z(A)=\{[x]\in\mathbf P(H):\mu(x,x)=0\}
$$
with the indicated quadratic **scheme** structure. This construction respects algebra isomorphisms. Elements of $V$ are cotangent classes, not tangent vectors.

**Theorem 1.** Given a list of rational quadratic forms $q_i$ on a finite-dimensional space $E$, there is a commutative graded algebra $A$ with $\mathfrak m^3=0$ presented solely by squares of linear forms, for which $H$ identifies with $E$ enlarged by two coordinates. The scheme $Z(A)$ is exactly the given projective zero scheme under the linear embedding setting those coordinates to zero. The presentation and multiplication table have polynomial size and bit complexity.

**Proof.** Write $E'=E\oplus\langle z,w\rangle$ using coordinate names also for the new axes. To the list, extended by zero on these axes, append the products of $z$ and $w$ with every coordinate of $E'$, omitting the duplicate $zw$. Call the resulting forms $Q_1,\ldots,Q_s$. Use
$$
 V=E'\oplus\bigoplus_i\langle u_i,v_i\rangle,\qquad D=\bigoplus_i k d_i.
$$
The algebra is $k\oplus V\oplus D$ with $D$ annihilating the positive degrees and multiplication determined by
$$
 \mu((x,a,b),(x,a,b))=\sum_i (Q_i(x)-a_i b_i)d_i.
$$
Here $a_i,b_i$ are coordinates on the $i$th pair of axes. Associativity follows from vanishing triple products. Each $d_i=-2u_iv_i$, so the specified spaces agree with the intrinsic ones.

We verify the presentation. In $\operatorname{Sym}^2 V$, let $R$ be the span of squares of rational vectors with zero product. It contains all products among auxiliary basis vectors except the paired products $u_i v_i$, by squaring sums. For any rational $x\in E'$ and nonzero rational $t_i$, the vector
$$
 x+\sum_i(t_i u_i+Q_i(x)t_i^{-1}v_i)
$$
has zero product. Subtract the analogous vector's square with the signs of both coefficients on pair $i$ reversed. Modulo the auxiliary relations this gives
$4x(t_i u_i+Q_i(x)t_i^{-1}v_i)$ in $R$. Taking $t_i=1,2$ shows $xu_i\in R$ and also $xv_i\in R$ if $Q_i(x)\ne0$. Interchanging the roles of the axes gives the latter even for zero value. Thus reducing the original square gives
$$
 x^2+2\sum_i Q_i(x)u_iv_i\in R .
$$
It suffices to take basis vectors and pairwise sums for $x$, all unspecified parameters one. These relations reduce degree two to at most the $s$ paired products, which are independent by multiplication. Each paired product kills every generator modulo the relations, so no further relations are needed. This finite list uses only polynomially many rational vectors of polynomial bit length.

Every auxiliary basis vector gives rank one. If $x\ne0$, the restriction of multiplication to $E'$ already has rank at least two. Indeed when $z=w=0$ at $x$, the two appended products with a nonzero old coordinate give independent differentials. When $z\ne0$, use $z^2,zw$, and similarly for $w\ne0$. Thus $W$ is precisely the auxiliary space, and pairing against its axes forces $H=E'$. On each projective coordinate chart the appended products force both new coordinates to vanish scheme-theoretically, proving the assertion. $\square$

## Passage to one cubic

**Theorem 2.** Every projective scheme $X$ of finite type over $\mathbb Q$ is $Z(A)$ for the local algebra of the shortest-scheme incidence of a concise rational cubic. There is precisely one shortest scheme over $\mathbb C$, and the same parameter algebra works for both symmetric and three independent slots. It has $\mathfrak m^3=0$. For input already given by projective quadrics, the construction, rank, unique witness and multiplication table have polynomial bit complexity.

**Proof.** First pass to a quadratic presentation. Choose a projective embedding and take the Veronese of degree $d\ge1$ at least the largest degree of a homogeneous ideal generator. Its ideal is generated by quadratic exchanges of factors between degree-$d$ monomials. Indeed exchanges sort any grouping of the same multiset into any other, and the kernel in each monomial fibre is spanned by binomial differences. In the Veronese impose all degree-$d$ multiples of the generators as linear equations. They generate the required ideal sheaf on the original projective charts since a chart coordinate is invertible there. Multiplying each linear equation by every ambient coordinate replaces it by quadrics without changing the scheme. This preliminary embedding need not have polynomial size.

Apply Theorem 1. Name each square relation's linear form by a new variable with a linear defining equation. The forms span $V$, since otherwise quotienting by their span would give a positive-dimensional polynomial algebra as a quotient of $A$. Thus one may work with only the new variables, imposing their linear dependencies and the squares of the variables. This linear presentation is obtained by rational elimination.

Apply [Infinitesimal, Theorems 2 and 3](../IncidenceAndCatalystLaws/Infinitesimal.md) to those dependencies. Specifically the five-index block construction gives a zero-diagonal symmetric matrix $Q$ of minimum completion cost $b$ with no minimizing deletion, the prescribed completion algebra, pairwise independence on the kernel, and at least two neighbors per row. For $m$ rows the cubic
$$
 \sum_{i=1}^m X_i^3+3Z X^tQX+3Z^2Y
$$
has ordinary and symmetric border rank $m+2+b$, and the two incidences are the completion scheme. The construction and the canonical witness using the quotient by the completed matrix kernel are rational at the zero displacements. The identification is defined over the rationals by the canonical family, since it becomes an isomorphism after extension to the complex numbers. The coefficients of $ZY,X_i^2,Z^2$ in a vanishing directional derivative force the direction to be zero. All constructions after the quadratic presentation use polynomial-size rational linear algebra and the polynomial bounds in the cited theorems. $\square$

## Two kinds of counting with fixed numerical data

**Theorem 3.** On these supplied-rank, supplied-witness cubics, deciding nonemptiness of $Z(A)$ is NP-hard, and counting its geometric points is #P-hard by a parsimonious reduction, even for finite reduced $Z(A)$. For each circuit format with fixed input and gate counts the Hilbert function of $A$ can be fixed throughout.

**Proof.** Use Boolean circuits with NAND gates, input variables and a variable for each gate, with homogenizer $h$. Impose $x^2=hx$ for every bit, $hz=h^2-xy$ for a gate with inputs $x,y$ and output $z$, and $ho=h^2$ for the output $o$. No geometric point has $h=0$, so the chart $h=1$ contains the whole scheme. There the bit equations alone give a product of copies of the ground field by the Chinese remainder theorem. Gate and output equations retain exactly the accepting assignments with unique internal values. This construction counts arbitrary polynomial-time Boolean witness tests by compiling their deterministic verifier into a circuit. Theorems 1 and 2 apply. The Hilbert function is $(1,\dim E+2+2s,s)$, depending only on the numbers of coordinates and equations. $\square$

**Theorem 4.** Even when both the original incidence and $Z(A)$ have exactly one geometric point each and both points are given, computing the length of $Z(A)$ is #P-hard under polynomial-time Turing reductions. Deciding whether its maximal ideal has nonzero $k$th power is NP-hard. The length can be exponential in the embedding dimension of the original incidence while the original incidence length is linear in that dimension.

**Proof.** For a simple graph use projective coordinates $h,x_1,\ldots,x_n$ and the equations $x_i^2=0$ and $x_i x_j=0$ on edges. Again the whole scheme is on the chart $h=1$, now with just the point at the origin. Its ring has basis the squarefree monomials indexed by independent sets. Degree counts give the length and the maximum nonvanishing power, so the classical counting and decision problems for independent sets give the assertions (see also [Infinitesimal, Theorem 5](../IncidenceAndCatalystLaws/Infinitesimal.md)). With no edges there are $2^n$ basis elements and only linearly many coordinates and equations. The Hilbert function in Theorem 3 gives the claim about original size. $\square$

## Arithmetic with the cubic held fixed

**Theorem 5.** There is one rational cubic as in Theorem 2 and one fixed integral lattice in $H$ with two fixed coordinate forms $h,p$ such that the set of nonnegative integers $n$ for which
$$
 x\in H_{\mathbb Z},\qquad \mu(x,x)=0,\qquad h(x)=1,\qquad p(x)=n
$$
has a solution is computably enumerable complete. Only the one prescribed coordinate value varies.

**Proof.** By the Davis–Putnam–Robinson–Matiyasevich theorem choose an integral polynomial with a nonnegative existential presentation of the halting set in one parameter $p$. Replace each nonnegative witness by a sum of four integral squares by Lagrange's theorem. Use one variable per arithmetic gate and homogenize each defining equation to degree two with $h$, including the final zero test. At $h=1$ the auxiliary values are forced, with integral solutions precisely as required. Apply Theorems 1 and 2 directly and take the lattice in their displayed coordinates on $E'$. The two appended axes vanish whenever $h=1$ by the appended product equations. Enumeration of integral tuples proves membership. This arithmetic assertion requires the specified lattice and normalization, whereas the projective scheme construction itself is intrinsic. $\square$

**Theorem 6.** Real feasibility of a normalized square-zero class $x\in H$ with $h(x)=1$ is complete for the existential theory of the reals under polynomial-time reductions when given the multiplication table, a rational basis for $H$ and the normalizing form, even restricted to the cubic incidences of Theorem 2 with their rank and witness supplied.

**Proof.** Membership follows by writing the displayed constraints in the supplied basis. For hardness, put a quantifier-free real formula into negation normal form. Write its atomic tests using equations and existential witnesses, using $f=t^2$ for nonnegativity, $ft^2=1$ for positivity, and $ft=1$ for nonvanishing, with sign changes as needed. Replace conjunction by summing squares of the two residuals and disjunction by their product, using separate witnesses for the subformulas. Over the reals an unused branch admits arbitrary witness values. Evaluate by an arithmetic circuit, homogenize the gate equations and final test as in Theorem 5, and apply Theorems 1 and 2. On the supplied chart all and only real solutions survive. The use of circuit gates keeps the size polynomial. $\square$

The hard questions here concern the multiplication decoder. The actual border rank, the number of shortest schemes and even the vector-space length of their incidence are explicit throughout.
