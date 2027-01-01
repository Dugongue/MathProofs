# Strong Lefschetz for arbitrary point supports in high degree

**Scope.** We prove an explicit uniform strong Lefschetz theorem for forms of bounded Waring rank and apply it to Artinian complete intersections with a high-degree final equation. The other equations in the application cut out a reduced projective complete intersection, with an extension to certain nonreduced schemes. These are special cases of the strong Lefschetz conjecture for complete intersections. The proof is informal.

## The theorem for point supports

Work over an algebraically closed field $k$ of characteristic zero. Let $p_1,\ldots,p_N$ be distinct projective points in $\mathbb P^{n-1}$, with $N\ge 2$. Choose representatives normalized by a common linear form $z$ so that $z(p_j)=1$. Define

$$
V_i=\{(g(p_j))_{j=1}^N:g\in k[x_1,\ldots,x_n]_i\},\qquad
\rho=\min\{i:V_i=k^N\},\qquad B=\binom{N}{\lfloor N/2\rfloor}.
$$

The spaces are nested by multiplication by $z$. Products of linear forms separating a single point from each of the others show $\rho\le N-1$.

**Theorem 1.** For arbitrary nonzero weights $w_j$ and any integer

$$
s\ge 2\rho-1+B(B-2),
$$

the apolar algebra of the form

$$
F(X)=\sum_{j=1}^N w_j(p_j\cdot X)^s
$$

has the strong Lefschetz property. Thus one linear form acts by every positive power with maximal rank between the corresponding graded pieces. In particular, for $s\ge 2N-3+B(B-2)$ the conclusion holds for every nonzero degree-$s$ form of Waring rank at most $N$, in any number of variables.

## A Wronskian bound

Let $u_1,\ldots,u_N$ be distinct scalars. For fixed $r$ and $m>B(B-2)$, the polynomials

$$
P_I(T)=\prod_{j\in I}(T-u_j)^m,\qquad |I|=r,
$$

are linearly independent.

Indeed, suppose a minimal dependent family has size $b\ge 2$. Cancel the factors common to all its members. The residual index sets have empty intersection and common size $H\ge 1$. The Wronskians obtained by omitting any one member are nonzero and proportional, by multilinearity and minimality. Here independent polynomials have nonzero Wronskian in characteristic zero by changing to a basis of distinct degrees and using the Vandermonde determinant of the degrees in the leading coefficient.

At $u_j$, omit a member whose residual index set misses $j$. Each remaining column containing the factor $(T-u_j)^m$ contributes order at least $m-b+2$, since at most $b-2$ derivatives occur. Thus the order at $u_j$ is at least $m-b+2$ times the number of residual sets containing $j$. We may choose a different omission at every point because the Wronskians are proportional. Summing over the distinct points and bounding the degree from above gives

$$
(m-b+2)bH\le \deg W\le (b-1)mH.
$$

It follows that $m\le b(b-2)\le B(B-2)$, a contradiction.

## Proof of Theorem 1

Set $S=k[x_1,\ldots,x_n]$, acting on forms in $X$ by differentiation. The apolar algebra $A=S/\operatorname{Ann}(F)$ has perfect pairings between degrees $i$ and $s-i$ induced by $(g,h)\mapsto (gh)(\partial)F$. Indeed a nonzero derivative is detected by a further derivative of complementary degree. Dividing by $s!$ gives the pairing

$$
\sum_{j=1}^N w_j g(p_j)h(p_j).
$$

In particular $F\ne 0$ since $s\ge\rho$. For $i\le s/2$, we have $s-i\ge \rho$, so $A_i$ identifies with $V_i$ by evaluation.

Choose $u$ linear with distinct values $u_j=u(p_j)$ and put $L=Tz-u$. For $m=s-2i$, multiplication by $L^m$ from degree $i$ to degree $s-i$ is invertible exactly when the matrix

$$
E^{\mathsf T}\operatorname{diag}_j\big(w_j(T-u_j)^m\big)E
$$

is nonsingular, where the columns of $E$ are any basis of $V_i$. This follows by composing with the perfect pairing. For $i\ge\rho$ it holds whenever $T$ avoids the $u_j$. For $i<\rho$, we have $m\ge s-2\rho+2>B(B-2)$. Writing $r=\dim V_i$, Cauchy–Binet gives the determinant

$$
\sum_{|I|=r}\det(E_I)^2\left(\prod_{j\in I}w_j\right)P_I(T),
$$

where $E_I$ denotes restriction to the indicated rows. At least one coefficient is nonzero by full column rank. The Wronskian bound therefore shows that this polynomial is nonzero.

Choose $T$ simultaneously avoiding the finitely many zero sets. The resulting central isomorphisms imply maximal rank for every power. For $i\le j$ with $i+j\le s$, the central isomorphism starting at $i$ factors through degree $j$, giving injectivity. If $i+j\ge s$ and $j\le s$, the one ending at $j$ factors through $i$, giving surjectivity. Degrees above the socle cause no issue.

Finally a minimal Waring decomposition uses distinct projective points with nonzero weights. The stated uniform bound follows by monotonicity and $\rho\le N-1$. Rank one gives a univariate truncated polynomial algebra.

## Complete intersections

**Theorem 2.** Let $g_1,\ldots,g_{n-1}$ of positive degrees $d_1,\ldots,d_{n-1}$ cut out a reduced zero-dimensional projective complete intersection of $N=\prod_j d_j\ge 2$ geometric points in $\mathbb P^{n-1}$. Put $a=\sum_j(d_j-1)$ and use $B$ as above. For **every** form $f$ not vanishing at any of the points and of degree

$$
d\ge a+B(B-2),
$$

the algebra $S/(g_1,\ldots,g_{n-1},f)$ has the strong Lefschetz property. This holds over every field of characteristic zero.

**Proof.** Work first over the algebraic closure. The projective coordinate ring $R=S/(g_1,\ldots,g_{n-1})$ identifies degree by degree with the spaces $V_i$ by evaluation, since the ideal is saturated and defines reduced points. Multiplication by $z$ is regular and $R/(z)$ has Hilbert series $\prod_j(1+t+\cdots+t^{d_j-1})$. Therefore $\rho=a$, and $V_{a-1}$ is a hyperplane in $k^N$.

The Artinian complete intersection $A=R/(f)$ has socle degree $s=a+d-1$ and top piece $k^N/fV_{a-1}$, using coordinatewise multiplication by the values of $f$. A nonzero functional on this top piece pulls back to a row of weights $w_j$ on $k^N$. All these weights are nonzero. Indeed, if $w_j=0$, the $j$-th coordinate vector belongs to $fV_{a-1}$, hence also to $V_{a-1}$ since $f$ is nonvanishing. Let $b\le a-1$ be the least degree in which that vector occurs. It represents a nonzero class in $(R/(z))_b=V_b/V_{b-1}$, with $V_{-1}=0$. Multiplying by any linear form gives a scalar multiple of the same vector, hence zero in $V_{b+1}/V_b$. This contradicts the fact that $R/(z)$ has socle only in degree $a$.

The form of Theorem 1 with these weights has apolar algebra $A$. In fact differentiation in degree $s$, divided by $s!$, gives exactly the chosen top functional on $S_s$. An element of degree $i\le s$ is in the defining ideal of $A$ precisely when all its products with degree $s-i$ have zero top functional, by the perfect pairing of an Artinian complete intersection. This also characterizes the annihilator of the form. Both ideals contain every degree above $s$.

Now $s\ge 2a-1+B(B-2)$, so Theorem 1 applies. Descent follows since the product of the central determinants in bases defined over the original infinite field is a nonzero polynomial in the coefficients of a linear form. $\square$

**Extension.** One can add any number of variables $y_1,\ldots,y_l$, impose arbitrary powers $y_j^{e_j}$ with $e_j\ge 1$, and replace $g_1,\ldots,g_{n-1},f$ by arbitrary homogeneous lifts of the same degrees reducing to them modulo $(y_1,\ldots,y_l)$. The same degree bound suffices without dependence on the exponents $e_j$.

Indeed, the resulting quotient is an Artinian complete intersection, since its only geometric affine zero is the origin and the number of equations equals the number of variables. It is a free extension of $C=k[y_1,\ldots,y_l]/(y_1^{e_1},\ldots,y_l^{e_l})$ with fiber $A$. Homogeneous lifts of a basis of $A$ generate over $C$ by graded Nakayama, and the complete-intersection length formula gives dimension $(\dim C)(\dim A)$, proving freeness. The monomial complete intersection $C$ has the strong Lefschetz property in characteristic zero. The result follows from the Harima–Watanabe free-extension theorem, since both factors have symmetric Hilbert functions and the strong Lefschetz property.

## Context

- The point-supported higher Hessian expansion is related to N. Altafi, [Hilbert functions of Artinian Gorenstein algebras with the strong Lefschetz property](https://arxiv.org/abs/2007.10684), §4.
- The separation argument uses high-power divisibility of Wronskians as in N. Kayal, P. Koiran, T. Pecatte and C. Saha, [Lower bounds for sums of powers of low degree univariates](https://perso.ens-lyon.fr/pascal.koiran/Publis/sum_of_powers.icalp2015.pdf).
- For the free-extension theorem see T. Harima and J. Watanabe, [The strong Lefschetz property for Artinian algebras with non-standard grading](https://www.sciencedirect.com/science/article/pii/S0021869307000270), and A. Iarrobino, P. Macias Marques and C. McDaniel, [Free extensions and Jordan type](https://doi.org/10.1016/j.jalgebra.2020.01.003).

The next argument lowers the threshold in several cases.

## A smaller degree bound via reciprocal powers

**Theorem 3.** Under the geometric hypotheses of Theorem 2, suppose only $d\ge a$. Put $s=a+d-1$. For a general linear form $L$, the maps $A_i\to A_{s-i}$ given by $L^{s-2i}$ are isomorphisms for $i=a-1$ and, when $a\ge2$, for $i=a-2$. In particular, **if $a\le 4$, the entire algebra has the strong Lefschetz property for every $d\ge a$**. This includes four quadrics cutting out sixteen reduced points in $\mathbb P^4$ and every final equation of degree at least four nonvanishing there. The preceding free-extension argument applies unchanged.

### A rational matrix lemma

Let $p_j$ be nonzero pairwise nonproportional columns spanning $k^b$, and write $l_j(x)=p_j^{\mathsf T}x$. For $c_j\ne 0$ and integer $m\ge2$, the rational matrix

$$
H(x)=\sum_j\frac{c_j p_j p_j^{\mathsf T}}{l_j(x)^m}
$$

is generically invertible.

Indeed, $H$ is the Jacobian of $G(x)=\sum_j c_j p_j l_j(x)^{1-m}/(1-m)$. Suppose it were singular over $k(x)$. By the characteristic-zero Jacobian criterion the coordinates of $G$ satisfy a nonzero polynomial relation $P(G)=0$. Choose $P$ of least degree, so $v=(\nabla P)(G)\ne 0$. Differentiating and using symmetry gives $Hv=0$. Consequently the derivation $D=\sum v_i\partial_{x_i}$ kills $G$, and therefore also $v$. Taylor expansion over $k(x)$ now gives $G(x+tv)=G(x)$ as rational functions in $t$. In fact the coefficient of $t^r$ is $D^rG/r!$, since $Dv=0$.

Some $l_j(v)$ is nonzero by spanning. Group the indices with $l_j(v)\ne0$ according to the common value $\alpha=l_j(v)/l_j(x)$. For each group the corresponding summands in $G(x+tv)$ are their original sum times $(1+\alpha t)^{1-m}$. Different groups have different poles in $t$, so each such original sum must vanish identically. This is impossible, since in the variables $x$ each of its summands has a pole along its own distinct hyperplane. This proves the lemma.

### Complementary evaluations

The proof of Theorem 2 through the apolar description used only $d\ge a$. Retain its weights $w_j$ and write $\mu_j=w_j f(p_j)$. Then $\sum_j\mu_j v_j=0$ for every $v\in V_{a-1}$. For $0\le i<a$, ordinary orthogonality in $k^N$ gives

$$
V_i^\perp=\operatorname{diag}(\mu_j)V_{a-1-i}.
$$

Inclusion follows by multiplying evaluations. Equality follows from $\dim V_i+\dim V_{a-1-i}=N$ by the symmetry of the Hilbert series of $R/(z)$.

For $m=s-2i$ and $L$ avoiding the points, put $D_L=\operatorname{diag}(w_j L(p_j)^m)$. The form with matrix $D_L$ restricts nondegenerately to $V_i$ exactly when the form with matrix $D_L^{-1}$ restricts nondegenerately to $V_i^\perp$. Indeed multiplication by $D_L$ identifies the two radicals. Thus the central determinant is nonzero exactly when the diagonal form with entries

$$
\frac{\mu_j^2}{w_j L(p_j)^m}
$$

is nondegenerate on $V_{a-1-i}$.

For $i=a-1$, this is the sum of the displayed entries, generically nonzero by distinct poles since $m=d-a+1\ge1$. For $i=a-2$, the test space is $V_1$. In coordinates on the linear span of the points the matrix is precisely the rational matrix of the lemma, with $m=d-a+3\ge3$. This proves both assertions about central maps.

### Completing the case $a\le4$

Degree zero is automatic because $F$ is a nonzero form. Degrees $i\ge a$ up to $s/2$ were handled in the proof of Theorem 1 by full evaluation. For $a\le4$ the only possible remaining degree is $i=1$ when $a=4$. Eliminate linear equations among the $g_j$. There are then at most five variables because each remaining $d_j-1$ is positive. The points span the resulting projective space and $A_1=V_1$, so the apolar form $F$ is concise, meaning no nonzero directional derivative vanishes identically.

The central determinant in degree one is a nonzero scalar multiple of the Hessian determinant of $F$ evaluated at the coefficients of $L$, by differentiating its power-sum expression. We may check nonvanishing over $\mathbb C$ by embedding the finitely generated field of coefficients into $\mathbb C$. For at most four variables the [Gordan–Noether theorem](https://doi.org/10.1007/s00029-023-00882-7) gives the assertion. In five variables, if the Hessian vanished identically, the [five-variable classification, Theorem 4.1 in de Bondt](https://doi.org/10.1007/s13366-017-0358-2) would give linear coordinates in which

$$
F=\sum_r b_r(X_1,X_2)
\big(a_1(X_1,X_2)X_3+a_2(X_1,X_2)X_4+a_3(X_1,X_2)X_5\big)^r
$$

for polynomials $b_r,a_j$. The polynomials $a_1,a_2,a_3$ are linearly independent by conciseness. For any positive $r$ with $b_r\ne0$, each coefficient $b_r a_j^r$ of $X_{j+2}^r$ in the last three variables is homogeneous of degree $s-r$, so each $a_j$ is homogeneous of the same degree, by comparing lowest and highest degrees of the products. Three independent binary forms of that degree require degree at least two. Thus $3r\le s$, and $\lfloor s/3\rfloor+1<d$ since $d\ge4$ and $s=d+3$. A nonzero linear differential operator raised to this power annihilates $F$. This contradicts $A_i=V_i$ for $i<d$, since evaluation of a power of any nonzero linear form is nonzero on a spanning set. The Hessian is therefore nonzero, completing the proof.
