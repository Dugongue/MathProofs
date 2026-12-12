# A rank threshold for one bilinear equation in prime logarithms

Consider the single equation
$$
 X^{\mathsf T}M_pY=c_p
$$
in two vectors of **ordinary integers**. Here $p$ is a prime, and the entries and right side are rational functions over $\mathbb Q$ in finitely many normalized $p$-adic logarithms of rational primes. Inputs specify these expressions exactly. Rank means matrix rank over $\mathbb Q_p$.

**Informal theorem.** Assume OpenAI's [*The conjectures of Leopoldt and Gross–Kuz'min*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/paper.pdf) from the December 12 release.

1. Solvability for rank at most one is decidable uniformly in the prime, the dimensions and the expressions.
2. A single fixed matrix formula of rank exactly two and a right side $c_p(t)=c_{p,0}+t c_{p,1}$ already give a computably enumerable complete set of inputs $t\in\mathbb N$. The entries of the matrix and both coefficients of $c_p(t)$ are integer polynomials of degree at most two in the logarithms. The formula works at **every prime**. Even the set of integral solutions at fixed $t$ is independent of $p$.
3. Write $N$ for the total number of scalar unknowns in this fixed equation. For every $p$, $e\ge1$ and $t$, there are exactly
$$
 (p^e-p^{e-1})p^{e(N-2)}
$$
solutions modulo $p^e$. Each lifts to a smooth $\mathbb Z_p$ solution. All the local solution spaces, with their reduction maps, are isomorphic as $t$ varies.

The construction transfers the linear constraints on a rank-one matrix in an integral bilinear system to a single scalar equation of rank two. Exact scalar equality captures the entire system. All finite congruence counts in part 3 discard the parameter.

## Rank one

Use $\log_p p=0$. The cited input states in particular that the $\log_p\ell$ for distinct rational primes $\ell\ne p$ are algebraically independent over $\mathbb Q$. Substitution thus identifies their field with a rational function field $F=\mathbb Q(T_1,\ldots,T_s)$. We can check denominators and rank symbolically, rejecting undefined expressions. Zero right side has the zero solution, and a zero matrix cannot attain a nonzero value.

In the remaining rank-one case, factor the matrix over $F$ as a column times a row using a nonzero pivot. Clearing denominators and rational constants turns the equation into
$$
 A(X) B(Y)=C
$$
in $\mathbb Z[T_1,\ldots,T_s]$, where $C\ne0$ and both factors are linear forms in the indicated vectors with polynomial coefficients. There are effectively only finitely many ordered factorizations $C=DE$ in that ring. For an elementary procedure, bound each variable degree of both factors by its degree in $C$, since degrees add in an integral domain. Use a mixed-radix substitution $T_i\mapsto U^{w_i}$ with weights the successive products of the preceding degree bounds plus one as radix in each position. This injects the whole coefficient box into $\mathbb Z[U]$. Factor the resulting nonzero univariate polynomial over the integers, including the content and both signs. Decode each ordered factor pair and check the product before retaining it. Constant polynomials need only integer factorization.

For each retained pair, the equations $A(X)=D$ and $B(Y)=E$ are independent integer linear systems by coefficient comparison. Smith normal form decides them. This proves part 1.

## Independent coordinates at every prime

Fix distinct primes $\ell_0,\ldots,\ell_{2m}$ once and use
$$
 T_i=\log_p \ell_i-\log_p\ell_0,\qquad 1\le i\le 2m .
$$
The tuple is algebraically independent for every $p$. When $p$ lies outside this list the differences are independent linear forms in independent variables, and when $p=\ell_0$ they are the other prime logarithms. If $p=\ell_j$ with $j>0$, the coordinate $T_j=-\log_p\ell_0$ recovers the omitted common term, so the transformation of the remaining logarithms is invertible. Also every $T_i$ belongs to $p\mathbb Z_p$. Indeed the normalized logarithm kills powers of $p$ and roots of unity, and on principal units its series has values in $p\mathbb Z_p$ (use the sign and $1+4\mathbb Z_2$ at $2$).

Let $\alpha=(1,T_1,\ldots,T_m)$ and $\beta=(1,T_{m+1},\ldots,T_{2m})$. For an integer matrix $P$ of size $m+1$ define
$$
 \Phi_p(P)=\sum_{i,j=0}^m P_{ij}\alpha_i\beta_j .
$$
All these monomials are distinct, so $\Phi_p$ is injective on integer matrices. In contrast, modulo $p$ it reads only $P_{00}$.

## From quadratic equations to a fixed rank-two matrix

Choose a computably enumerable complete set containing $0,1$, for example $\{0,1\}\cup(2+K)$ with $K$ the halting set. The Davis–Putnam–Robinson–Matiyasevich theorem gives a fixed integer polynomial system accepting exactly these inputs, using four squares for natural variables. Introduce an integer variable $x_1=t$ and keep the parameter only in this equation. Name intermediate products so that every remaining equation is at most quadratic in $x_1,\ldots,x_m$ with fixed coefficients. Include a last dummy coordinate $x_m=0$ used nowhere else.

For $v=(1,x_1,\ldots,x_m)^{\mathsf T}$ write the system as linear conditions
$$
 \mathcal L(P)=d_0+t d_1
$$
on $P=vv^{\mathsf T}$. Include $P_{00}=1$, $P_{i0}=P_{0i}$ for all $i>0$, and $P_{10}=t$. Use $P_{i0}$ for linear terms and $P_{ij}$ for quadratic ones. In particular the dummy condition is $P_{m0}=0$ and the entry $P_{mm}$ is unused. All coefficients here are integers.

Find integer matrices $P^{(0)},P^{(1)}$ solving the linear conditions at inputs $0,1$ by Smith normal form. They exist by construction and need no rank restriction. Thus
$$
 P_*(t)=P^{(0)}+t(P^{(1)}-P^{(0)})
$$
solves the linear conditions for every integer $t$. Compute a $\mathbb Z$-basis $K_1,\ldots,K_s$ of the integral kernel of $\mathcal L$. Every $K_\nu$ has zero entry at $(0,0)$, and the kernel contains the matrix supported on $(m,m)$ with entry one.

Use integer variables $X=(a_0,\ldots,a_m,z_1,\ldots,z_s)$ and $Y=b=(b_0,\ldots,b_m)^{\mathsf T}$. The promised equation is
$$
 \left(\sum_i a_i\alpha_i\right)\left(\sum_j b_j\beta_j\right)
 +b_0\sum_{\nu=1}^s z_\nu\Phi_p(K_\nu)
 =\Phi_p(P_*(t)).
$$
This is a sum of two products of linear forms. Its row space contains $\beta$ from the $a_0$ row and a nonzero multiple of $(1,0,\ldots,0)$ from a kernel row. Injectivity guarantees the latter is nonzero. These two rows are independent, proving exact rank two.

For integral variables the equation is equivalent to the matrix identity
$$
 ab^{\mathsf T}+b_0\sum_\nu z_\nu K_\nu=P_*(t).
$$
In particular $a_0b_0=1$, so $a_0=b_0=\eta\in\{1,-1\}$. Applying $\mathcal L$ and using the symmetry conditions in the first row and column gives $a_i=b_i$. Therefore $ab^{\mathsf T}=vv^{\mathsf T}$ for $v=\eta a$, and the original quadratic equations hold. Conversely each solution $v$ yields $a=b=\eta v$ for either sign, then a unique vector $z$ by expansion of $\eta(P_*(t)-vv^{\mathsf T})$ in the integral kernel basis. The correspondence is exactly two to one over the original solution set. It does not depend on $p$.

## The complete local count

The right side is $1$ modulo $p$ and the left side reduces to $a_0 b_0$. Hence $b_0$ must be a unit. Given any such $b_0$ and arbitrary remaining coordinates other than $a_0$, the coefficient of $a_0$ is $\sum b_j\beta_j$, a unit. Solve this linear equation uniquely for $a_0$ over either $\mathbb Z/p^e\mathbb Z$ or $\mathbb Z_p$. This proves the count and compatibility under reduction. Arbitrary lifts of the free coordinates give a lift of every solution, and the unit derivative in $a_0$ proves smoothness. Equivalently, rescaling the whole left vector $X$ by the ratio of the two right sides identifies any two parameter fibres locally.

For a small instance of the same mechanism take $\alpha=T_1$ and $\beta=T_2$ as scalars and consider
$$
 (a+x\alpha)(b+y\beta)+bz(\alpha+\beta)=1+t\alpha\beta .
$$
Coefficient comparison forces $ab=1$, $x=y=-z$ and $xy=t$. The integral parameter set consists of the squares, while all local counts agree for all $t$. The full construction replaces the single square condition by the fixed universal quadratic system.
