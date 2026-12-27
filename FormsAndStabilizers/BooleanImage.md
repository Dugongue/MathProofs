# Monomial count of a minimum-degree Boolean image equation in characteristic two

Let $k=\overline{\mathbb F}_2$, $n\ge1$, and consider the polynomial map

$$
y_i=x_i^2+x_i,\qquad z=1+\sum_{i=1}^n x_i y_i.
$$

This is the characteristic-two version of the first Boolean system in Kolin Huang's counterexample for geometric IPS, revision d1fa85ff4ff0facb5db49b76e52af41016f9d18d. We ask for an equation in the output variables that vanishes identically on this image and has value one at the origin. The usual certificate with the opposite normalization is obtained by adding one.

**Theorem.** There is a unique such equation of minimum total degree. Its degree is $3\cdot 2^{n-1}$. Its number $s_n$ of nonzero monomials satisfies

$$
n!\ \le\ s_n\ \le\
\left(2(n+1)+\frac{n^2(n+1)}2\right)(n+1)^n .
$$

In particular $\log_2 s_n=n\log_2 n+O(n)$, ruling out a lower bound $2^{c n^2}$ for any fixed $c>0$. This counts the expanded polynomial in the given coordinates, with all cancellations performed.

## A support formula for the Dickson polynomial

Use independent variables $Y_1,\ldots,Y_n$ and a further indeterminate $T$. Put

$$
D(T)=\prod_{\epsilon\in\mathbb F_2^n}
\left(T+\sum_{i=1}^n \epsilon_i Y_i\right).
$$

We give an elementary proof of the expansion used below. Sum, with coefficient one, all degree $2^n$ monomials in $T,Y_1,\ldots,Y_n$ for which the exponent of $T$ is a positive power of two (including $1$) and each other exponent is zero or a power of two. Call this polynomial $S(T)$. It is monic and additive in $T$ by Frobenius.

For any $i$ evaluate at $T=Y_i$. Terms where $T$ and $Y_i$ have unequal positive exponents cancel in pairs by interchanging their exponents. Those with exponents $(a,a)$ cancel against the terms with exponents $(2a,0)$. The only possible leftover has exponents $(1,0)$. But $2^n-1$ has $n$ ones in binary, so it cannot be the sum of at most $n-1$ powers of two. Thus $S(Y_i)=0$. By additivity $S$ has every binary linear combination of the $Y_i$ as a root. These are $2^n$ distinct elements of the fraction field, so $S=D$.

Write $D(T)=\sum_{j=0}^n a_j(Y)T^{2^j}$. We have $a_n=1$, and each $a_j$ is homogeneous of degree $2^n-2^j$ and has at most $(n+1)^n$ monomials. Indeed each $Y_i$ has possible exponents $0,1,2,4,\ldots,2^{n-1}$. For $a_0$ the bound improves to an exact count of $n!$. Expressing $2^n-1$ as a sum of at most $n$ powers of two requires all $n$ distinct powers shown, in any order. A repeated power would admit a carry and decrease the number of summands.

## The equation and its degree

Introduce the output variable $Z$ and form

$$
Q(Y,Z)=D(Z+1)+
\sum_{i=1}^n\sum_{j=1}^n\sum_{\ell=0}^{j-1}
 a_j(Y)Y_i^{2^j+2^\ell}.
$$

Its value at the origin is one. Substituting the output of the map and using additivity gives $D(z+1)=\sum_i D(x_i y_i)$ with the coefficients specialized at $Y=y$. Since

$$
x_i^{2^j}=x_i+\sum_{\ell=0}^{j-1}y_i^{2^\ell},
$$

the terms proportional to $x_i$ contribute $x_iD(y_i)=0$, and the other terms give the triple sum. Thus $Q(y,z)=0$.

The $y_i$ are algebraically independent since substitution doubles the degree of a nonzero polynomial in the $Y_i$ and preserves distinctness of its leading monomials. In the rational function field $k(x_1,\ldots,x_n)$, translations $x\mapsto x+\epsilon$ fix all $y_i$ and give $2^n$ distinct translates $z+\sum_i\epsilon_i y_i$ of $z$. Consequently every nonzero equation of the map has degree at least $2^n$ in $Z$. Indeed vanishing on all inputs over the infinite field $k$ is a polynomial identity, and all these translates are roots after substituting $Y=y$.

As $Q$ is monic of that degree in $Z$, division in $k[Y][Z]$ gives a remainder which is also an equation of the map and therefore zero. All equations are multiples of $Q$. Its leading homogeneous part is

$$
\sum_{i=1}^n Y_i^{2^n+2^{n-1}},
$$

since $D(Z+1)$ has degree at most $2^n$ and the terms of the triple sum have degree $2^n+2^\ell$, largest only when $j=n$ and $\ell=n-1$. Total degrees add under multiplication, proving the asserted minimum and uniqueness after normalization.

Finally the coefficient of $Z$ in $Q$ is exactly $a_0$, supplying $n!$ monomials. Each of the $n+1$ terms $a_j(Z^{2^j}+1)$ in $D(Z+1)$ contributes at most $2(n+1)^n$ monomials, and the $n^2(n+1)/2$ terms of the triple sum each contribute at most $(n+1)^n$. This proves both bounds.
