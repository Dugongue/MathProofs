# Diagonal values of coherent tensor functionals over finite fields

Suppose a linear functional is specified on tensors supported in small subspaces, and these specifications agree under restriction. How large a polynomial degree can occur on the diagonal? We give a sufficient range in which the diagonal comes from a single global tensor functional. In this range we determine the exact dimension needed to generate the linear equations on the diagonal values.

The main step is an interpolation argument on two formal directions. The Frobenius map lets us use the information at all $q+1$ rational points of a projective line. In characteristic two with $q=2$ the resulting range includes the exponential example in *Short tests with common lifts can require exponential rank*.

## 1. Statements

Fix $E=\mathbb F_q$ with $q=p^f$, an integer $t\ge1$, and $b\ge r+1$ with $r\ge1$. All spaces and tensors are over $E$. For a finite-dimensional space $V$ put

$$
M_{r,t}(U)=\sum_{\substack{A\le U\\ \dim A\le r}} A^{\otimes t}
\ \subseteq\ U^{\otimes t}.
$$

A coherent family consists of linear functionals $\lambda_U$ on $M_{r,t}(U)$ for all $U\le V$ of dimension at most $b$, agreeing under restriction for every inclusion of such subspaces. Its diagonal is the function

$$
h(v)=\lambda_{Ev}(v^{\otimes t}),\qquad h(0)=0.
$$

Let $\mathcal C_{r,b,t}(V)$ be the space of these diagonals. Let $\mathcal H_t(V)$ be the functions obtained by evaluating homogeneous polynomials of degree $t$ on $V$. Equivalently they are evaluations of global linear functionals on the pure powers $v^{\otimes t}$. Thus $\mathcal H_t(V)\subseteq\mathcal C_{r,b,t}(V)$.

Define

$$
T_1(b)=(b-1)(q-q/p)+1,\qquad
T_r(b)=qT_{r-1}(b-1)-q+2\quad(r\ge2).
$$

Equivalently,

$$
T_r(b)=q^{r-1}(b-r)(q-q/p)+1+\frac{q^{r-1}-1}{q-1}.
$$

**Theorem 1.** For every $V$ and $1\le t<T_r(b)$,

$$
\mathcal C_{r,b,t}(V)=\mathcal H_t(V).
$$

This conclusion concerns the diagonal. We do not require all the given functionals themselves to be restrictions of the same global functional.

For an equation on the values indexed by $V\setminus\{0\}$, its support rank is the dimension of the span of its nonzero coefficient indices. Define

$$
d=t+q-1,\qquad
B_q(t)=\max_{0\le i<f}
\left\lceil\frac{\lfloor d/p^i\rfloor}{q/p^i-1}\right\rceil.
$$

**Theorem 2.** For $\dim V\ge d$, the least support rank sufficient to generate $\mathcal H_t(V)^\perp$ by linear equations is $B_q(t)$. Thus the same exact formula holds for the coherent diagonal when $t<T_r(b)$. For a prime field this rank is $1+\lceil t/(q-1)\rceil$. Over the binary field $T_r(b)=2^{r-1}(b-r+1)$ and $B_2(t)=t+1$.

The threshold $T_1(b)$ is sharp at its first excluded degree. For larger $r$ we prove sufficiency and leave the optimal threshold open.

## 2. Reduced polynomials and pullbacks

Represent a function on $E^m$ by its unique polynomial with every individual degree below $q$. Existence follows by interpolation, and uniqueness by applying the univariate root bound in succession. Reduction uses $z^q=z$, so a positive exponent decreases by multiples of $q-1$ and remains positive.

For $h(0)=0$ satisfying $h(av)=a^t h(v)$, every monomial of the reduced polynomial has positive degree congruent to $t$ modulo $q-1$. Indeed this follows by scaling the variables simultaneously and comparing reduced coefficients. Such a function belongs to $\mathcal H_t$ exactly when its reduced degree is at most $t$. To homogenize, increase a positive exponent in each monomial by a suitable multiple of $q-1$.

The spaces $\mathcal C_{r,b,t}$ are linear and closed under precomposition by arbitrary linear maps $L:V'\to V$. At $U\le V'$ use the functional $\lambda_{LU}\circ L^{\otimes t}$ on the indicated tensors. Their images belong to $M_{r,t}(LU)$. The same closure holds for the family of functions whose restriction to each subspace of dimension at most a fixed $s$ belongs there to $\mathcal H_t$.

**Monomial reduction.** In any such linear family closed under pullbacks, a monomial with nonzero coefficient in a reduced polynomial belongs to the family by itself. To select exponent zero in a variable, set that variable to zero. To select $a\in\{1,\ldots,q-1\}$, first subtract the specialization at zero in that variable and then average the substitutions $x_i\mapsto c x_i$ over $c\in E^\times$ with weights $c^{-a}$. The normalization $1/(q-1)$ exists in $E$. Apply these operations in all variables.

If some scalar-homogeneous function in the family vanishing at zero has degree greater than $t$, the family therefore contains a reduced monomial of degree exactly $d=t+q-1$. Indeed, select a monomial of degree at least $d$. While its degree exceeds $d$, identify a minimal set of variables whose exponents sum to at least $q$. Their sum lies between $q$ and $2q-2$. Identifying them and reducing subtracts exactly $q-1$ from the degree. This ends at $d$.

## 3. The exact rank of homogeneous polynomial tests

The span of all equations of support rank at most $s$ on $\mathcal H_t(V)$ has as annihilator the functions whose restriction to every subspace of dimension at most $s$ is in $\mathcal H_t$ there. This follows by ordinary finite-dimensional duality, since every polynomial on a subspace extends by a linear projection. Extend functions on the punctured space by zero at the origin.

Put $s=B_q(t)$. The tests on lines ensure scalar homogeneity. If the tests miss a violation of the global degree bound, monomial reduction gives a degree $d$ monomial passing all the tests, possibly after pullback to another space.

Split an exponent $a<q$ into powers of $p$ according to its base $p$ digits. This splitting is available inside the family. Replace the variable by a sum of fresh variables and select the monomial having the indicated powers on distinct variables. For $a=\sum_i a_i p^i$, the coefficient is $\prod_i a_i!$, nonzero by $a_i<p$. This follows by expanding the product of the $a_i$-th powers of the Frobenius sums. Apply this to all exponents.

We now have powers $p^i$ of total weight $d$. Place them in descending order in $s$ groups of capacity $q-1$ each. At a failure to place $p^i$, every group has already received a multiple of $p^i$ exceeding $q-1-p^i$, hence at least $q-p^i$. Including the failed item gives

$$
\lfloor d/p^i\rfloor\ \ge\ s(q/p^i-1)+1,
$$

contrary to the definition of $s$. Identifying the variables in each group gives a reduced monomial of degree $d$ on a space of dimension at most $s$. This contradicts its local test. The argument proves sufficiency in every ambient dimension.

Conversely suppose $s<B_q(t)$. Choose $i$ with $N=\lfloor d/p^i\rfloor>s(q/p^i-1)$, and write $a=d-Np^i$. In at most $d$ independent variables take

$$
x_1^{p^i}\cdots x_N^{p^i}y^a,
$$

omitting the final variable when $a=0$. This monomial is reduced and has degree $d$. On restriction to any $s$-space, each of the first $N$ factors expands into a sum of pure $p^i$-th powers of the new coordinates. Every resulting term places at least $q/p^i$ such powers on one coordinate. Reduction lowers its degree by at least $q-1$. Thus the restriction belongs to $\mathcal H_t$ by homogeneity. This proves Theorem 2.

For $r=1$ the space $M_{1,t}(U)$ is spanned by pure powers. The functions on $U$ coming from its dual are precisely $\mathcal H_t(U)$, and their values determine the functional uniquely. Hence the coherent diagonal at $r=1$ is exactly the family passing all $b$-space tests, including smaller spaces. The inequality $B_q(t)\le b$ is equivalent to

$$
d<\min_{0\le i<f}\{b(q-p^i)+p^i\}
=b(q-q/p)+q/p,
$$

which is $t<T_1(b)$. The lower example at $t=T_1(b)$ proves sharpness in sufficiently large dimension.

## 4. Interpolating two directions

The next lemma uses polynomials over $E$ in four formal variables. Coefficients in an auxiliary variable $z$ are ordinary polynomial coefficients, so no factorials are inverted.

**Lemma 3.** Let $T\ge2$, $t\ge1$, $d=t+q-1\le qT$. There is no polynomial $P(A,B;X,Y)$ homogeneous of degree $t$ in $A,B$ and degree $d$ in $X,Y$ with all three properties below.

1. For every $(a,b')\in E^2\setminus\{0\}$ one has $P(a,b';X,Y)=(aX+b'Y)^d$ as formal polynomials.
2. For any such direction, any $(c,e)\in E^2$ and $0\le j<T$ with $j\le d$, the coefficient of $z^j$ in $P(a+cz,b'+ez;X,Y)$ is divisible by $(aX+b'Y)^{d-j}$.
3. One has $P(A,B;0,1)=B^t$ as a formal polynomial.

**Proof.** Consider the homogeneous polynomial

$$
F(X,Y)=P(-Y^q,X^q;X,Y)
$$

of degree $qt+d$. At $(X,Y)=(\alpha+z,1)$ with $\alpha\in E$, the first pair is $(-1,\alpha+z^q)$. Each term of order $j<T$ in the expansion in the second entry has order at least $qj+d-j$ in $z$ for $j\le d$, by property 2. Higher terms have order at least $d$ by $qT\ge d$, or by $j>d$. The same reasoning at $(X,Y)=(1,z)$ uses the first pair $(-z^q,1)$. Consequently each of the $q+1$ rational projective points is a root of multiplicity at least $d$. As $(q+1)d>qt+d$, we have $F=0$.

Over the fraction field $E(X,Y)$, homogeneity in the first pair now gives the factor $AX^q+BY^q$. It is primitive over $E[X,Y]$ since $X^q,Y^q$ are coprime. Therefore

$$
P=(AX^q+BY^q)Q
$$

with polynomial quotient $Q$. Write $P_j(X)$ and $Q_j(X)$ for the coefficients of $z^j$ after substituting $(A,B;X,Y)=(1,z;X,1)$. Then

$$
P_0=X^d,\qquad X^qQ_j+Q_{j-1}=P_j,\qquad Q_{-1}=0.
$$

For $1\le j<T$ and $j\le d$ we have $X^{d-j}\mid P_j$ by property 2. It follows successively, as long as the exponent is nonnegative, that the lowest term of $Q_j$ for $j<T$ and $j\le\lfloor d/q\rfloor$ is

$$
(-1)^j X^{d-q(j+1)}.
$$

Indeed the case $j=0$ follows from $P_0$. At step $j\ge1$, the lowest degree $d-qj$ of $Q_{j-1}$ is strictly below $d-j$. It cannot cancel in $P_j-Q_{j-1}$.

If $d<qT$, take $j=\lfloor d/q\rfloor<T$. The recurrence forces $P_j-Q_{j-1}$ to have lowest degree $d-qj<q$, contrary to divisibility by $X^q$. If $d=qT$, then $Q_{T-1}(0)=(-1)^{T-1}$. The recurrence gives $P_T(0)=Q_{T-1}(0)\ne0$. Property 3 gives $P_T(0)=0$ because $t=qT-q+1>T$. This proves the lemma. $\square$

## 5. Constructing the forbidden polynomial

We prove Theorem 1 by induction on $r$. Section 3 settles $r=1$. Suppose $r\ge2$ and put $T=T_{r-1}(b-1)$. Here $T\ge2$ since $b\ge r+1$. The inequality $t<T_r(b)$ implies $d=t+q-1\le qT$.

Suppose a coherent diagonal has reduced degree above $t$. The monomial reduction of Section 2 supplies a coherent family, on some $E^m$, with diagonal

$$
h(x)=x^\delta,\qquad
0\le\delta_i<q,\qquad \sum_i\delta_i=d.
$$

For each $x,y\in E^m$ form the polynomial in two formal variables

$$
G(A,B;x,y)=\lambda_{\langle x,y\rangle}
\big((Ax+By)^{\otimes t}\big).
$$

This is well defined coefficient by coefficient since $r\ge2$. Represent each coefficient function of $x,y$ by its reduced polynomial. Reduction applies only to the coordinates of $x,y$, leaving $A,B$ formal.

Fix $(a,b')\ne(0,0)$ and first take $(c,e)$ independent of it. Put $u=ax+b'y$ and $v=cx+ey$. In the coefficient of $z^j$ in $G(a+cz,b'+ez;x,y)$ each summand has $j$ slots occupied by $v$ and the other slots occupied by $u$. When $u$ is fixed and $1\le j<T$, each such summand as a function of $v$ is a diagonal in $\mathcal C_{r-1,b-1,j}$. Indeed for every $L$ of dimension at most $b-1$, insert the fixed $u$ in the indicated slots and apply $\lambda_{L+Eu}$. This gives a functional on $M_{r-1,j}(L)$ because inserting $u$ adds at most one dimension to a support. The functionals agree by coherence. The induction hypothesis gives reduced degree at most $j$ in $v$. For $j=0$ the coefficient is independent of $v$. Coefficients with $j>t$ are zero.

It follows that the reduced polynomial of this coefficient in the independent coordinates $u,v$ is a sum of monomials $u^\alpha v^\beta$ with $|\beta|\le j$ whenever $j<T$. To see this, write the polynomial in $v$ with reduced coefficient functions of $u$. Each coefficient above the bound vanishes at every $u$, hence identically.

Define a linear extraction on reduced polynomials in $x,y$ by

$$
\mathcal L(H)=
\sum_{\alpha+\beta=\delta}
[x^\alpha y^\beta]H\ X^{|\alpha|}Y^{|\beta|}.
$$

Here the equality in the sum is coordinatewise. Apply it to the coefficient functions of $G$ to form $P(A,B;X,Y)=\mathcal L(G)$. The two degrees are $t,d$. At rational $a,b'$ we have $G(a,b';x,y)=(ax+b'y)^\delta$. No reduction is needed in this product as each $\delta_i<q$. Thus $P(a,b';X,Y)=(aX+b'Y)^d$. Setting $X=0,Y=1$ selects $[y^\delta]G(A,B;0,y)=B^t$, as required in property 3 of Lemma 3.

We verify the divisibility in property 2. Consider a monomial $u^\alpha v^\beta$ as above and substitute $u=ax+b'y$, $v=cx+ey$. Reduction and the extraction factor over the coordinate pairs. If the extracted term is nonzero, for each $i$ we must have either

$$
\alpha_i+\beta_i=\delta_i
\quad\text{or}\quad
\alpha_i+\beta_i=\delta_i+q-1.
$$

Indeed both input exponents are below $q$, and every reduction lowers total degree by $q-1$. A positive degree cannot reduce to zero. In the first case the part of the required degree has no reductions and contributes

$$
(aX+b'Y)^{\alpha_i}(cX+eY)^{\beta_i}.
$$

In the second case $\beta_i\ge\delta_i$ because $\alpha_i\le q-1$, so we need no divisibility from this coordinate. Together the factors give at least $\sum_i(\delta_i-\beta_i)=d-|\beta|\ge d-j$ copies of $aX+b'Y$. This proves the desired divisibility for independent directions. If $(c,e)$ is proportional to $(a,b')$, homogeneity in $A,B$ gives the divisibility immediately.

All three properties of Lemma 3 hold, a contradiction. This completes the induction. $\square$

## 6. Scope

The formula in Theorem 2 describes linear equations in the values of a homogeneous polynomial. Theorem 1 identifies when these same equations describe the diagonal of the specified coherent systems. It gives no estimate for the complexity of general graph isomorphism. Its role in the binary example is to explain exactly how large a subspace is needed to see the output equations, even with the local functionals left unspecified.
