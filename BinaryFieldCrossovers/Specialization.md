# Exceptional parameters in bounded-degree Polynomial Calculus

A family of quadratic equations depending linearly on one parameter can have exactly $2^s$ exceptional fibers after $s$ independent multiplication steps. We give a determinant bound that attains this count and applies whether the generic system has a refutation or lacks one. The same example over fields of odd or zero characteristic separates dynamic Polynomial Calculus from static Nullstellensatz in degree and monomial count.

## A single determinant for a degree cap

Let $F$ be a field, $t$ an indeterminate, $K=F(t)$, and $x=(x_1,\ldots,x_n)$. Take finitely many axioms in $F[t][x]$, initially of $x$-degree at most $D$. Ordinary Polynomial Calculus (PC) permits linear combinations over the coefficient field and multiplication of a line by one variable $x_i$. Every line, including each axiom used, must have $x$-degree at most $D$. A refutation derives $1$. The parameter belongs to the coefficient field throughout.

Work first over $K$. Start with a basis of the axiom span selected from the input rows. Write $r$ for its size and $H_0$ for the sum of its row degrees in $t$, taking the maximum coefficient degree within each row. For a current span $S$ let

$$
U=K[x]_{\le D-1},\qquad U=0\ \text{if }D=0.
$$

Adjoin one new independent row $x_i v$ with $v\in S\cap U$ at a time. Require $v$ to be an $F[t]$-linear combination of the current rows of parameter degree at most the **sum** of their row degrees, where the bound applies to $v$ itself. The proof below shows that this is always possible if any extension exists. Stop when $1\in S$ or no extension exists. The latter condition gives precisely the full degree-capped derivable space, since the span contains the axioms and is closed under all allowed steps. Write $k$ for the number of extensions. Then $k\le\binom{n+D}{D}-r$.

**Theorem.** There is a nonzero $\Delta\in F[t]$ of degree at most $H_0 2^k$ such that for every extension field $E/F$ and every $a\in E$ with $\Delta(a)\ne0$, the system at $t=a$ over $E$ has a degree-$\le D$ refutation exactly when the generic system does. Thus at most $H_0 2^k$ distinct geometric parameters change the answer. If all input coefficients have parameter degree at most $\delta$, one can use $r\delta$ for $H_0$.

**Proof.** Write the current independent rows as a polynomial coefficient matrix $B$ in the monomial basis through degree $D$. Let $H$ be the sum of row degrees. Let $P$ be the block of columns of $x$-degree exactly $D$. Choose a nonsingular maximal square submatrix $P_{I,J}$, with determinant $p$. Use the empty determinant $1$ at rank zero. For each row index $h$ outside $I$, form

$$
v_h=p B_h-P_{h,J}\operatorname{adj}(P_{I,J})B_I .
$$

At rank zero take $v_h=B_h$. The selected columns span the columns of $P$, so the entire degree-$D$ part cancels identically. These rows span $S\cap U$ over $K$ by elimination. Each coordinate of $v_h$ is a bordered determinant with rows $I$ and $h$, hence has parameter degree at most $H$. If an extension is possible, some $x_i v_h$ is independent of the current rows. Append that row, increasing the sum of row degrees to at most $2H$.

Every appended row remains derivable after *every* specialization. Its low-degree predecessor is a polynomial linear combination of earlier rows and the cancellation is a polynomial identity, even when an intermediate pivot vanishes. Consequently the final matrix $B$ has $R=r+k$ rows with total parameter degree at most $H_0 2^k$, and its specialized span always lies inside the specialized derivable space.

If $1$ belongs to the generic final span, take any nonzero $R$-minor of $B$ as $\Delta$. Off its zeros, $B$ retains rank $R$. All larger minors after adjoining the row $1$ vanish identically, so the specialized span still contains $1$.

Suppose instead that $1$ is absent. For $D=0$ the generic span is zero, every axiom is identically zero, and $\Delta=1$ works. For $D\ge1$ deleting the constant column leaves rank $R$, since the span contains no nonzero constant. First choose independent columns spanning the final degree-$D$ block, then complete them to $R$ independent nonconstant columns. Let $\Delta$ be their determinant.

Where $\Delta$ survives, the span still excludes $1$, has rank $R$, and has the same rank on its degree-$D$ block. All input rows remain inside by vanishing of the augmented $(R+1)$-minors. To see closure, choose pivot rows on the selected top-degree columns with determinant nonzero at the given parameter. The preceding bordered determinants now span the entire specialized low-degree part. Their variable multiples belong to the generic final span by closure, hence to the specialized span by the same augmented-minor argument. Thus the specialized span is closed and no refutation exists. In both cases the determinant degree is bounded by the sum of the row degrees. $\square$

**Exact minimum degree.** For an arbitrary cap $D$, omit any axiom of generic degree above $D$ and multiply the certificate by one nonzero coefficient of a monomial of degree above $D$ from each omitted axiom. This charges at most $\delta$ per omitted axiom and ensures that none becomes available unexpectedly. If the generic minimum refutation degree is finite and equal to $d>0$, the product of the certificates for $d$ and $d-1$ preserves that exact minimum. For $d=0$ the cap-zero certificate alone suffices. The count of exceptional points is bounded by the sum of the corresponding degree bounds.

## A sharp quadratic family

Fix $s\ge1$, put $N=2^s$, and take $F$ of characteristic different from two. Use variables $x_0,\ldots,x_s$ and axioms

$$
x_0-t,\qquad x_i-x_{i-1}^2\ (1\le i\le s),\qquad x_s-1.
$$

These rows are independent with $H_0=1$. At cap two, write $c=t^{2^{i-1}}$. Given $x_{i-1}-c$, multiply by $x_{i-1}$, add $c(x_{i-1}-c)$, and add the $i$th quadratic axiom to obtain $x_i-c^2$. This uses one multiplication per stage. The product row is independent of the preceding span because only the $i$th quadratic axiom has its square term and no other preceding row can cancel the resulting linear $x_i$ term for $i<s$. At $i=s$, independence follows since otherwise the preceding span would contain $1$ already. Indeed, before the last multiplication the span is annihilated by the linear functional assigning $1$ to the constant, assigning $t^{2^j}$ to $x_j$ for $j<s$ and $1$ to $x_s$, and assigning to each $x_j^2$ the value assigned to $x_{j+1}$ for $j<s$. Other monomials may be assigned zero. The same functional excludes early termination.

The displayed recurrence forms each low row by polynomial combinations of available rows. After $i$ stages the sum of row degrees is $1+\sum_{j=0}^{i-1}2^j=2^i$, precisely the parameter degree of the next low row $x_i-t^{2^i}$. Thus each extension satisfies the hypothesis of the theorem.

At the end the linear rows give $1-t^N$. The generic minimum PC degree is two since the linear axioms alone are consistent. Exactly the $N$ distinct roots of $t^N=1$ admit solutions, given by $x_i=t^{2^i}$. Thus the exceptional count attains $H_0 2^s$. For the opposite direction replace $x_s-1$ by $(x_s-1)y-1$. This system has a solution whenever $t^N\ne1$. At each root the derived line $x_s-1$ can be multiplied by $y$ to give a degree-two contradiction with the new axiom.

### Exact static cost

For the original family over $K$, a static Nullstellensatz certificate is an identity $1=\sum_f A_f f$ with polynomial multipliers. Its degree is the largest $\deg_x(A_f f)$ for nonzero terms. The minimum is **$s+1$**, and the multiplier of $x_0-t$ needs at least **$2^s$ monomials** at any degree.

Indeed map $x_i$ to $z^{2^i}$ in $K[z]/(z^N-1)$. All axioms except $x_0-t$ vanish. Its multiplier must map to

$$
(z-t)^{-1}=\frac{\sum_{j=0}^{N-1}t^{N-1-j}z^j}{1-t^N}.
$$

Every residue occurs, while each monomial maps to just one residue. In particular some monomial represents $N-1$. Its degree is at least $s$, since carrying powers of two and discarding multiples of $N$ cannot increase the binary digit sum. Multiplying by $x_0-t$ adds one degree.

Conversely lift each $z^j$ in the inverse to the squarefree product of $x_i$ indexed by the one-bits of $j$. Call the lift $A$. Reduce $(x_0-t)A-1$ using $x_i^2\mapsto x_{i+1}$ and $x_s\mapsto1$. No step raises degree, each subtraction records a monomial multiple of an axiom, and the remainder is zero because the reduced monomials map to distinct residues. This gives degree $s+1$. The number of square replacements summed over the $N$ terms multiplied by $x_0$ is the sum of their trailing-one counts, $N-1$. Thus the static certificate uses $O(2^s)$ multiplier monomials in total. The dynamic proof uses $O(s)$ monomial occurrences, counting elements of $K$ as individual coefficients throughout.

### Sharpness in characteristic two

In characteristic two keep the endpoints and use $x_i-x_{i-1}^2-x_{i-1}$ for the quadratic rows. Put $P_0(z)=z$ and $P_i(z)=P_{i-1}(z)^2+P_{i-1}(z)$. The generic linear consequences are now $x_i-P_i(t)$. Each follows by the preceding calculation with one additional copy of the preceding linear row. The same independence argument works with the functional taking $x_j$ to $P_j(t)$ for $j<s$, $x_s$ to $1$, and $x_j^2$ to the difference of the values on $x_{j+1}$ and $x_j$. The degree sums still double. Since $P_s$ is monic of degree $2^s$ and $P_s'=1$, the condition $P_s(t)=1$ gives exactly $2^s$ distinct geometric exceptions.

The static minimum remains $s+1$. Work modulo $P_s(z)-1$, sending $x_i$ to $P_i(z)$. The representative of the inverse of $z-t$ of degree below $N$ is

$$
\frac{P_s(z)-P_s(t)}{(z-t)(1-P_s(t))}.
$$

It has degree $N-1$. Every monomial of $x$-degree below $s$ maps to a polynomial whose exponents have binary digit sum below $s$, since each $P_i$ is a sum of powers $z^{2^j}$. For any binary digit $2^j$ with $j\ge s$, raise the relation $P_s(z)=1$ to the power $2^{j-s}$. This replaces $z^{2^j}$ by a linear combination of $1$ and smaller powers with one binary digit. Applied to a set digit in the exponent, each replacement strictly decreases the exponent and cannot increase the digit sum, even after carrying. Hence the exponent $N-1$ cannot occur from a multiplier of degree below $s$. In the other direction the squarefree products of $P_0,\ldots,P_{s-1}$ have distinct leading degrees from $0$ to $N-1$, so they span all representatives. Lift the inverse using these products. Reduce by $x_i^2\mapsto x_{i+1}-x_i$ and $x_s\mapsto1$ as before. Total degree never increases and the reduced monomials are independent in the quotient. This proves the upper bound too.

## Matrix diagrams and tensor isomorphism

For two parameterized representations of a directed diagram, put square unknown matrices $X_v,Y_v$ at each vertex of matching dimensions. Use $X_vY_v=Y_vX_v=I$ and, for every arrow $e$ from $u$ to $v$, use $X_v A_e(t)=B_e(t)X_u$. These equations express simultaneous change of bases. When the data are affine in $t$, only the arrow rows can contribute to $H_0$, by at most one per selected row. At every fixed cap $D\ge2$ the number of exceptional parameters is therefore at most $2^k$ times the number of selected arrow rows.

For three-way tensors use analogous inverse equations in each mode and $(X_1\otimes X_2\otimes X_3)T(t)=T'(t)$. At cap $D\ge3$ the same count holds with the selected tensor equations in place of arrow rows for affine data. In both applications the conclusion concerns bounded-degree PC. A failure to refute at one cap does not establish isomorphism.

## Source of the question

The specialization argument was prompted by the use of minors to control rank loss in §18.4 of Kaiyi Zhang, *A deterministic polynomial-time algorithm for discrete logarithms in binary fields*, manuscript v1.2, 14 December 2026. The [Hexagon record](https://hexagonmath.org/2612.02048v1) marks the manuscript withdrawn. The proofs here are self-contained and use no discrete-logarithm result.
