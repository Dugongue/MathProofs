# One linear constraint across many elliptic completion blocks

A single observed linear combination of matrix entries behaves differently from separate observations. We give binary rank-two completion patterns in which the degree of a dynamic Polynomial Calculus refutation grows with the number of coupled blocks up to a cutoff at the characteristic. Static Nullstellensatz degree continues to grow beyond that cutoff. An exact support formula measures how much of the nonreduced completion algebra is visible to the observation.

Let $F$ have characteristic different from two. Use $p=\operatorname{char}F$ in positive characteristic and $p=\infty$ in characteristic zero. Take $r,s\ge1$. The construction uses a square matrix of order $O(rs)$ with zero and one pins, and marks $r$ free entries $z_i$. Work over $F(\lambda_1,\ldots,\lambda_r,t)$ with independent parameters and append the single axiom

$$
L-t=0,\qquad L=\sum_{i=1}^r\lambda_i z_i.
$$

The pin is an extra equation. The underlying partial matrix itself uses only binary pins.

**Theorem.** Write $D=4^s$ and $d=D/2$. The following results hold both for the quadratic coordinate equations described below and for the full three-by-three minors with every free matrix entry available.

* For fixed $s$, the minimum dynamic Polynomial Calculus degree is $\Theta_s(\min(r,p))$, uniformly in $r$ and the field.
* The minimum static Nullstellensatz degree is $\Theta(rs)$ with absolute constants.
* At unrestricted degree the exact minimum number of monomials in the multiplier of $L-t$ is given by the following expression.

$$
d^r\sum_{j=0}^{\min(r,p-1)}\binom rj .
$$

Here the upper limit is $r$ in characteristic zero. The unmarked algebra has dimension $D^r$ and $d^r$ geometric points. In characteristic zero the support minimum is its entire dimension. At fixed finite $p$, the ratio to that dimension is at most a polynomial in $r$ times $2^{-r}$.

## A general support theorem

Let $A$ be a nonzero finite-dimensional quotient of a polynomial ring over $F$ by any unmarked axioms. Let $z_1,\ldots,z_r$ be the classes of marked variables. They need not generate $A$. A static certificate is an identity $1=\sum_f M_f f$ using the given axioms and $L-t$. Count distinct monomials in the original variables after collecting terms of $M_{L-t}$, treating parameter functions as scalars.

Call an exponent vector $a$ admissible if its components add without carries in base $p$. In characteristic zero all vectors are admissible. Put

$$
V=\operatorname{span}_F\{z_1^{a_1}\cdots z_r^{a_r}: a\text{ admissible}\}\subseteq A.
$$

**Support theorem.** The exact minimum support is $\dim_F V$. In particular adjoining further variable names cannot reduce this minimum if it preserves the algebra and the marks.

**Proof.** The marked multiplier represents $(L-t)^{-1}$ in the scalar extension of $A$. This inverse exists since multiplication by $L-t$ has determinant with leading term $(-t)^{\dim A}$. Let $W$ be the $F$-span of the images of all monomials in a proposed multiplier. Project the Laurent expansion

$$
(L-t)^{-1}=-\sum_{n\ge0} L^n t^{-n-1}
$$

to $A/W$. Every coefficient vanishes there. By independence of the $\lambda_i$, the space $W$ contains $z^a$ whenever the corresponding multinomial coefficient is nonzero. In positive characteristic write $n=\sum_j n_j p^j$. The identity

$$
\left(\sum_i Y_i\right)^n=\prod_j\left(\sum_i Y_i^{p^j}\right)^{n_j}
$$

shows that these are precisely the admissible exponents. Each digit expansion has coefficients nonzero modulo $p$ and produces a unique set of digits. This gives $V\subseteq W$.

Conversely every power of $L$ lies in the scalar extension of $V$. The inverse is a polynomial in $L$ over the parameter field by its characteristic equation. Expand it in a basis of $V$ chosen among the admissible monomials. The residual polynomial belongs to the extended unmarked ideal, hence has a certificate in the original axioms. $\square$

**Local formula.** Suppose

$$
A=\bigotimes_{i=1}^r F[z_i]/(G_i)
$$

with each $G_i$ nonconstant. Over a splitting field, for each tuple of roots $\alpha$ let $e_i$ be the multiplicity of $\alpha_i$ in $G_i$. Then

$$
\dim V=\sum_\alpha \#\{a:0\le a_i<e_i,\ a\text{ admissible}\}.
$$

The sum counts each tuple of distinct root choices once.

Indeed dimensions are unchanged on extending scalars. At each tuple use local variables $\epsilon_i=z_i-\alpha_i$ with $\epsilon_i^{e_i}=0$. In positive characteristic the binomial expansion of an admissible monomial contains only admissible local exponents, by digitwise containment. Conversely choose a power $Q$ of $p$ exceeding every multiplicity and every allowed local exponent. Each $z_i^Q$ is constant on each local factor, and its values separate the distinct roots of $G_i$. Interpolation in these powers gives the idempotent of each tuple. Multiplying this idempotent by $\epsilon^a$ for an admissible local exponent gives a combination of admissible global monomials. Indeed the interpolation uses exponents divisible by $Q$ in each variable. To avoid carries among these high digits when several variables are involved, use **different** powers $Q_i$ in the separate interpolations. Choose them successively so that the base-$p$ digit positions of $jQ_i$ for $0\le j<\deg G_i$ are in disjoint intervals above the low digits. This proves the reverse inclusion. In characteristic zero the entire algebra is spanned and the formula follows from its dimension.

In particular a product of $r$ algebras with $d$ distinct double roots apiece has local exponents zero or one. The allowed subsets have size below $p$, yielding the support count in the theorem.

## Binary completion blocks

The construction uses the doubling map on $y^2=x^3-x$. Squaring its tangent slope and subtracting $2x$ gives the new abscissa $(x^2+1)^2/(4x(x^2-1))$. For one block start with $(A_0,B_0)=(z,1)$ and repeat

$$
A_{j+1}=(A_j^2+B_j^2)^2,\qquad B_{j+1}=4A_jB_j(A_j^2-B_j^2).
$$

Fix the terminal abscissa to $1$. The polynomial $G=A_s-B_s$ is monic of degree $D$, since $A_j$ is monic of degree $4^j$ and $\deg B_j<4^j$. The homogeneous pair has no common projective zero in characteristic different from two. Hence $A_j,B_j$ remain coprime. In $F[z]/(G)$ the elements $A_s=B_s$ are units, and the recurrence backwards shows that all earlier $A_j,B_j,A_j^2+B_j^2,A_j^2-B_j^2$ needed in the circuit are units.

Over the algebraic closure the last preimages of $1$ are the two roots of $x^2-2x-1$, each double, since

$$
(x^2+1)^2-4x(x^2-1)=(x^2-2x-1)^2.
$$

Neither is $0$ or $\pm1$. Every finite target $c$ outside $0,\pm1$ has four distinct preimages outside those three values. Indeed the derivative of the quotient has numerator $4(x^2+1)(x^2-2x-1)(x^2+2x-1)$ before cancellation. Its finite nonpole zeros map to $0,1,-1$, respectively, and infinity is fixed. Pulling back through the remaining $s-1$ stages gives exactly $d$ geometric roots, each double.

Here is the matrix implementation. Use a pinned identity block $I_2$. Every other row and column is described by its two coordinates against the opposite anchors. Numeric coordinates are pins. A prescription $PQ=b$ fixes the single intersection of row $P$ and column $Q$. The minor using both anchors and this intersection makes it the coordinate dot product. Conversely filling all intersections by dot products ensures all three-by-three minors vanish by factorization through two coordinates. The coordinate list keeps only free anchor coordinates and equates dot products to the pinned intersections. The full list retains every free entry and every three-by-three minor. The two lists present isomorphic algebras.

Take a row $H=(1,1)$ and column $W=(1,w)$ with $HW=0$. For each scalar wire $x$ introduce fresh rows $(x,1),(a,b)$ denoted $R_x,D_x$, and columns $(u,0),(0,v),(1,h)$ denoted $U_x,V_x,C_x$. Pin

$$
R_xU_x=D_xU_x=D_xV_x=1,\qquad D_xW=R_xC_x=0.
$$

These force $w=-1$, $x$ invertible, $a=b=x$, $u=v=x^{-1}$ and $h=-x$. For each gate take a fresh row $P$ with the following pins.

| Equation | Pins | Resulting row |
|---|---|---|
| $xy=q$ | $PV_x=1,\ PC_y=0,\ PU_q=1$ | $(q,x)$ |
| $x+1=q$ | $PV_x=1,\ PW=1,\ PU_q=1$ | $(q,x)$ |
| $x-1=q$ | $PU_x=1,\ PW=1,\ PV_q=1$ | $(x,q)$ |

Pin one wire to $1$ and form $2=1+1$, $4=2\cdot2$. Beginning with $x_0=z$, impose fresh wires for each $0\le j<s$ according to

$$
a=x_j^2,\quad b=a+1,\quad c=a-1,\quad u=b^2,\quad
v=4x_j,\quad h=vc,\quad h x_{j+1}=u ,
$$

taking $x_s$ to be the constant wire $1$. Letters in this display denote wires local to a stage. In $F[z]/(G)$ the choices $x_j=A_j/B_j$ validate every unit condition by the backwards argument. Conversely the equations imply $A_{j+1}=B_j^4 u$, $B_{j+1}=B_j^4 h$ inductively, forcing $G=0$ and reconstructing every variable. Thus this block has exactly the asserted coordinate algebra, including multiplicities.

Repeat the pattern $r$ times with disjoint wires, sharing only the two anchors. Leave all cross-block intersections free. Pad to a square by rows or columns with zero anchor coordinates. Dot products uniquely fill all new entries. The resulting algebra is exactly the tensor product of the $r$ individual algebras, with $z_i$ the initial wire of block $i$. This proves the asserted support count by the local formula.

## Static degree

The degree of a static certificate is the maximum degree of any product of a multiplier and its axiom. If the marked multiplier has degree $b$, replace every unpinned intersection by its dot product. Its monomials then lie in the image of polynomials of degree at most $2b$ on $M=O(rs)$ anchor coordinates. This image contains $V$ by the lower-bound argument above. Hence

$$
2^{rs}\le d^r\le\dim V\le\binom{M+2b}{2b}.
$$

The logarithm of the last term is at most $2b\log(e(M+2b)/(2b))$ for positive $b$. This is $o(rs)$ along a sequence with $b=o(rs)$, proving the linear lower bound.

In each block the stage relation

$$
(x_j^2+1)^2-4x_j(x_j^2-1)x_{j+1}=0
$$

is an ideal consequence of one fixed finite set of gate equations. The wire elimination above works in the quotient by those local equations over $\mathbb Z[1/2]$. Choosing ideal representations for the finitely many templates, including the terminal case, thus costs a uniform constant degree. Use these relations to replace $x_j^4$ by lower powers of $x_j$ involving only $x_j,x_{j+1}$. Each replacement decreases lexicographic order with earlier wires first, without raising total degree. The monomials in the $rs$ nonterminal stage inputs with exponents at most three span, because they suffice to reduce every polynomial in the marks. They number $D^r$ and hence form a basis.

Lift $(L-t)^{-1}$ on this basis, multiply by $L-t$ and subtract one. Reduction gives zero by independence of the basis. Recording the reductions and substituting the local expressions gives degree at most $3rs+O(1)$. This bound and the unrestricted support minimum are separate statements.

## Dynamic degree

Ordinary Polynomial Calculus (PC) uses linear combinations and multiplication by a single variable. The degree cap applies to every line used. A static certificate gives a PC refutation at the same cap by forming the monomial multiples separately. This already gives an $O_s(r)$ upper bound.

### Keeping the degree bounded in small characteristic

In positive characteristic each univariate $G(z_i)$ can be derived in degree $D+O(1)$ by the same stage reductions, since its remainder is zero. Start with $L-t$. Repeatedly raise the current line to the $p$th power, then reduce each univariate term modulo $G(z_i)$. Raising a line $f$ to the $p$th power is legal by forming its multiples by the monomials of $f^{p-1}$ and taking a linear combination. The Frobenius identity eliminates all mixed terms from the resulting line. Each reduction uses ordinary monomial multiples of $G(z_i)$. Thus a cap of $p(D-1)+O(D)$ suffices.

After $a$ iterations the result is $R_a-t^{p^a}$, with $R_a$ the reduced form of $L^{p^a}$. Over $F(\lambda_1,\ldots,\lambda_r)$ the $R_a$ lie in a space spanned by $1$ and the $r(D-1)$ single-variable powers of exponents $1$ through $D-1$. A nontrivial linear dependence therefore gives a nonzero scalar line by transcendence of $t$. This proves the $O_s(\min(r,p))$ upper bound. It is a degree estimate and makes no assertion about the lengths of the displayed expansions.

### A restriction to one double point per block

Extend the coefficient field by adjoining the roots of $G$ as constants. This preserves any proposed proof. Choose one root $\alpha_i$ per block. Substitute each mark by $\alpha_i+\epsilon_i$ in

$$
B= \overline F(\lambda_1,\ldots,\lambda_r,t)[\epsilon_1,\ldots,\epsilon_r]/
(\epsilon_1^2,\ldots,\epsilon_r^2).
$$

The double roots make this a homomorphism from the unmarked completion algebra after base change. Each coordinate within a block becomes affine in its own $\epsilon_i$. Every cross-block entry has degree at most two by the dot product. The marked line maps, up to a nonzero scalar, to $\ell-1$, where $\ell$ is a linear combination of the $\epsilon_i$ with all coefficients nonzero.

**Injectivity fact.** Multiplication by $\ell$ is injective from degree $j$ to degree $j+1$ in $B$ whenever $2j<r$ and $j+1<p$.

Scale the variables to give all coefficients one. In the squarefree monomial basis a kernel vector $f$ assigns coefficients to $j$-subsets. Their sum within each $(j+1)$-subset is zero. The case $j=0$ is immediate. For distinct indices $a,b$ subtract the equations on $S\cup\{a\}$ and $S\cup\{b\}$ for every $j$-subset $S$ avoiding both. The differences

$$
f(T\cup\{a\})-f(T\cup\{b\})
$$

on $(j-1)$-subsets $T$ of the other $r-2$ indices lie in the smaller kernel. The hypotheses persist under $(r,j)\mapsto(r-2,j-1)$, so induction makes all differences zero. Single exchanges connect the $j$-subsets, making $f$ constant. Multiplication by $j+1$ then forces this constant to vanish.

Put $h=\min(\lceil r/2\rceil,p-1)$. In the image algebra consider

$$
W=(\ell-1)B_{\le h-1}.
$$

By injectivity on the highest homogeneous part, every nonzero $(\ell-1)g$ in this display has degree $1+\deg g$. Thus $1\notin W$. Moreover an element of $W$ of degree at most $h-b$ stays in $W$ when multiplied by any element of degree at most $b$, by multiplying its representative $g$.

If a full-minor proof had cap $k$ with $2k\le h$, every line would map into $W$. This holds for all axioms and is preserved by linear combinations. A nonzero line about to be multiplied by a variable has original degree at most $k-1$. Its image has degree at most $2k-2\le h-2$, and the variable image has degree at most two. The closure just proved applies. A final constant is impossible. In the coordinate system the same argument with degree-one variable images rules out $k\le h$. These lower bounds establish the theorem. $\square$

The coupled pin is essential to the comparison. With a value supplied separately for each mark, a single inconsistent block suffices. In that block the gate equations propagate each known input by substituting it into a quadratic product, a degree-two PC operation. A forced zero contradicts its unit equation, and otherwise the last endpoint test decides consistency.
