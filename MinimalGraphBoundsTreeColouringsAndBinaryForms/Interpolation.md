# Weighted polynomial interpolation and sums of powers of binary forms

Let $K$ be an algebraically closed field of characteristic $p>0$.

**Binary consequence.** For $k\ge2$ and $p\equiv1\pmod k$, every binary form of degree $kd$ is a sum of $k$ powers $G_i^k$ of degree-$d$ forms for every $d\ge1$. For cubes the conclusion holds in every characteristic other than three. For $d\ge k-1$ the bound is sharp even for the generic form.

For $p\equiv1\pmod k$ and prescribed constant coefficient one in an affine coordinate, one can fix the constant terms of the $G_i$ so every target has a finite scheme of ordered representations of length

$$
\frac{(kd)!}{(d!)^k}.
$$

For a general target in that affine space the representations with these fixed constant terms are distinct. The length assertion holds for cubes in characteristic two as well, without the distinctness assertion.

[Brosch and Shapiro, Section 7](https://arxiv.org/pdf/2612.09441#page=7) use logarithmic Kodaira dimension for the complex binary problem. We replace that step by an obstruction to covering a smooth affine variety by polynomial curves, including inseparable covering families. Compare [Patakfalvi and Zdanowicz](https://arxiv.org/abs/2006.04692) for a projective non-uniruledness result. We then apply the graded coefficient argument to simultaneous weighted equations. This treats a binary case left aside by the earlier argument for sums of powers in three or more variables.

## 1. A divisibility obstruction for affine varieties

Let $Y$ be smooth affine of pure dimension $n>0$ over $\mathbb F_q$. Suppose that over an algebraic closure each geometric component is covered densely by a finite-type family of nonconstant morphisms from the affine line. Then

$$
q^a\ \text{divides}\ \#Y(\mathbb F_{q^a})\qquad(a\ge1).
\tag{1}
$$

More precisely every geometric Frobenius eigenvalue on compactly supported cohomology is divisible by $q$ as an algebraic integer.

Use étale cohomology with $\mathbb Q_\ell$ coefficients, $\ell\ne p$, on geometric base changes. Work componentwise after finite extension. For each component choose a dominant family $B\times\mathbb A^1\to Y$ with $B$ integral. We may take $B$ smooth affine of dimension $n-1$ and the map generically finite. Here is the slicing detail. Shrink to an affine parameter space. The line coordinate is algebraic over the compositum of the parameter and target function fields inside $K(B)(t)$, using here the algebraic closure of the finite field as ground field. Indeed some target coordinate is nonconstant in $t$. Choose $\dim B+1-n$ regular functions from the parameter algebra giving a transcendence basis over the target field. The map to the product of the target with this affine space is dominant generically finite. Over a dense open it is finite and surjective after shrinking the source if necessary. Specialize these functions to general constants. Some component of the parameter fibre times the line still dominates the target and is generically finite over it, by restriction to this open. Pass to its reduced parameter component and shrink to a smooth affine open. All choices descend after finite extension.

Pullback of $H^n(Y)$ to $B\times\mathbb A^1$ is zero by homotopy invariance and Artin vanishing. It follows that restriction $H^n(Y)\to H^n(V)$ vanishes for some dense open $V$ of $Y$. Indeed over an open one can restrict the source to a finite cover factoring as a finite radicial surjection followed by a finite étale cover. Take the maximal separable subextension in the generic field extension, normalize, and shrink to identify the source model and clear denominators of purely inseparable relations. Pullback on this open is injective by invariance under universal homeomorphisms and the étale trace. This argument never requires separability of the original family.

By duality the map $H_c^n(V)\to H_c^n(Y)$ is zero, so localization injects $H_c^n(Y)$ into $H_c^n(Y\setminus V)$. By [Deligne's divisibility theorem, SGA 7, Exposé XXI, Theorem 2.1](https://grothendiecksga.com/read/sga7/en/21-2.html), eigenvalues on $H_c^i(Z)$ for $i>\dim Z$ are divisible by the field size to power $i-\dim Z$. This applies to the complement in degree $n$ and to $Y$ in higher degrees. The lower compactly supported degrees vanish by smooth duality and Artin vanishing. If the argument used an extension of degree $b$, integrality of $(\alpha/q)^b$ implies integrality of $\alpha/q$. The trace formula now gives (1).

## 2. Simultaneous lifting

Give variables $z_1,\ldots,z_N$ positive integer weights $d_i$. Let $P_1,\ldots,P_s$ be polynomials of weighted degrees at most $e_1,\ldots,e_s$, with $e_j>0$,

$$
N>s,\qquad \sum_i d_i=\sum_j e_j.
$$

Suppose $Y=\{P_j=a_j\text{ for all }j\}$ is nonempty smooth of pure dimension $N-s$, and assume the coefficient

$$
H=[(z_1\cdots z_N)^{p-1}]\prod_j P_j^{p-1}
$$

is nonzero.

**Weighted theorem.** For every integer $b\ge1$ there is a single $c\in Y$ such that every list of polynomials $F_j(t)$ of degree at most $be_j$ with $F_j(0)=a_j$ admits simultaneous representations

$$
F_j(t)=P_j(G_1(t),\ldots,G_N(t)),\qquad
\deg G_i\le bd_i,\quad G_i(0)=c_i .
$$

The coefficient map with these constant terms is finite free of rank

$$
\frac{\prod_j (be_j)!}{\prod_i (bd_i)!}.
\tag{2}
$$

In particular this is the scheme length of every fibre. The point $c$ can depend on $b$ and is chosen before the targets.

First take all data over a finite field of definition $\mathbb F_q$ with $q=p^u$. Count the points of $Y$ modulo $p$ by summing

$$
\prod_j \big(1-(P_j-a_j)^{q-1}\big)
$$

over all inputs. Only monomials having every exponent a positive multiple of $q-1$ can survive. By positivity and the weight balance the only possible exponent vector has all entries $q-1$, coming solely from the product of all the top terms. Its coefficient up to sign is

$$
\prod_{h=0}^{u-1} H^{p^h}.
$$

Indeed factor $\prod_j P_j^{q-1}$ into the Frobenius powers of $\prod_j P_j^{p-1}$. In the lowest digit every exponent must be $p-1$ modulo $p$. The weighted degree bound forces equality in every coordinate. Divide the remaining exponents by $p$ and repeat. Thus the point count is nonzero modulo $p$.

By Section 1 the nonconstant polynomial curves of the specified coordinate degrees cannot cover $Y$ densely on every component. Their coefficients and the condition of nonconstancy define a finite-type parameter space. Hence there is a point $c$ through which no such curve passes. For arbitrary algebraically closed $K$ the same conclusion holds. For fixed weights and $b$ the hypotheses and failure of existence of such a $c$ are constructible conditions on the coefficients and $a$ over $\mathbb F_p$, by the Jacobian criterion and elimination of quantifiers for algebraically closed fields. Any nonempty failure locus would contain a closed point over a finite extension.

Write $G_i=c_i+\sum_{l=1}^{bd_i}x_{il}t^l$ and give $x_{il}$ weight $l$. Each coefficient of $t^l$ for $1\le l\le be_j$ in $P_j(G)$ is homogeneous of weight $l$. The common zero set of these coefficient functions consists only of the origin by the choice of $c$. Their number equals the number of variables. They form a homogeneous system of parameters in the polynomial ring, hence a regular sequence. The ring is finite over their subalgebra by lifting a basis of the quotient by the parameters and inducting on weight. The parameters are algebraically independent by dimension. The homogeneous basis lifts freely, since the Hilbert series obtained by multiplying the quotient series by the parameter-ring series equals the original series by regularity. Taking the ratio of Hilbert series at one gives (2). This proves surjectivity and the multiplicity statement. The same graded proof applies whenever such a point $c$ is available, independently of the coefficient test.

## 3. The Fermat level and cubes

Take $N=k$, $s=1$, $d_i=1$, $e_1=k$, $P=\sum_i z_i^k$, $a=1$, and $b=d$. For $p\equiv1\pmod k$ the coefficient in Section 2 is

$$
\frac{(p-1)!}{(((p-1)/k)!)^k}\ne0\quad\text{in }K .
$$

Smoothness follows from $p\nmid k$. The point $c$ can be chosen with every coordinate nonzero because no component is contained in a coordinate hyperplane, by dimension. In characteristic two for cubes the coefficient test fails. The smooth affine surface $Y$ is the complement of a smooth plane cubic $D$ in the smooth projective Fermat cubic surface $X$. By weak Lefschetz $H^1(X)=0$, so localization embeds $H^1(D)$ into $H_c^2(Y)$. Over a finite field of definition the determinant of geometric Frobenius on this two-dimensional space $H^1(D)$ is $q$ by duality. Both eigenvalues cannot be divisible by $q$. Section 1 again supplies the required obstruction, and the same bounded-curve conclusion holds after base change. This proves the length formula also in this case.

For any nonzero binary target choose coordinates giving nonzero value at $(1,0)$, normalize this value to one, and apply the polynomial assertion with $t$ the second coordinate on the chart where the first is one. Homogenize and undo the normalization, taking a $k$th root of the scalar. Zero has a trivial representation. For $d\ge k-1$ the space of $k-1$ summands has dimension $(k-1)(d+1)<kd+1$, proving sharpness.

For $p\equiv1\pmod k$ the fixed-constant coefficient map is generically étale. Evaluate its derivative at $G_i=c_i(1+\lambda_i t^d)$ for pairwise distinct $\lambda_i$. Variations in coefficient $l$, $1\le l\le d$, give the span of

$$
t^l(1+\lambda_i t^d)^{k-1},\qquad 1\le i\le k ,
$$

up to nonzero column scalars. For each $l$ these form a basis on the corresponding exponents $l,l+d,\ldots,l+(k-1)d$ by Vandermonde and $p>k$. The blocks partition all positive output exponents. The non-étale locus thus has proper closed image by finiteness and dimension, proving distinctness for general targets.

## 4. General forms beyond the Fermat case

For every $k\ge2$ with $p\nmid k$ a nonempty Zariski open set of homogeneous degree-$k$ polynomials $P$ in $k$ variables has the following property simultaneously for all $d$. Every binary form of degree $kd$ is a substitution $P(G_1,\ldots,G_k)$ with homogeneous degree-$d$ inputs.

Indeed the coefficient test is open and nonempty by the monomial $z_1\cdots z_k$. In addition the level $P=1$ is smooth by Euler's identity and nonempty for nonzero $P$. Apply the weighted theorem and homogenize as above. There is no congruence condition on $p$ in this general-form assertion beyond $p\nmid k$. The argument does not assert that the Fermat polynomial belongs to this open set in other characteristics.
