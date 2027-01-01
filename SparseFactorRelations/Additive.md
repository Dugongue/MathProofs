# A sparse right-hand side in positive characteristic

Fix a prime $p$, write $Y$ for any tuple of variables, and put $K=\mathbb F_p(Y)$. Let

$$
 F=A(Z^{p^a})-G(Y),\qquad
 A(T)=T^{p^t}+\sum_{i=0}^{t-1} a_i(Y)T^{p^i}.
$$

Assume $A$ separable, including $A(T)=T$ when $t=0$. Each coefficient $a_i$ is a polynomial with at most $b$ terms. Allow **arbitrary sparse** $G$. Let $d$ bound all individual degrees of $F$, and let $\ell$ be its sparse bit length.

**Theorem.** Complete factorization over $\mathbb F_p$ with multiplicities and division-free circuit output takes deterministic bit time

$$
 (2+b)^{f_p(d)}\ell^C
$$

for an absolute $C$. No hypothesis on additive relations of the exponents or the ratio of sparsity to dimension is needed. In particular this gives the individual-degree bound when $b$ is bounded by a computable function of $d$, even with unboundedly many terms in $G$.

## Sparse linear equations with Frobenius

We use the following observation with vector dimension bounded in terms of $d,p$. Solve over $K$ the system

$$
 x^{[p]}=C x+w
$$

where brackets mean entrywise powers. Suppose $C,w$ have a common polynomial denominator $E\ne0$. The denominator and matrix numerators have at most $B$ terms per entry, and the vector numerators at most $S B$. All individual degrees are bounded by a parameter $m$. The solution set can be given by affine linear algebra over $\mathbb F_p$ in time $(2+B)^{f(p,m,\dim x)}\operatorname{poly}(S,|Y|+1)$ with polynomial exponent absolute, including sparse representations of a particular solution and a basis.

Set $v=Ex$, obtaining $v^{[p]}=Pv+q$ with $P=E^{p-1}C$ and $q=E^p w$ polynomial. A pole of maximum order $l>0$ at any irreducible denominator gives order $pl$ on the left against at most $l$ on the right. Thus $v$ is polynomial. If $m'$ bounds individual degrees in $P,q$, an individual degree maximum $L$ in $v$ satisfies $pL\le m'+L$, so take $M=m'$ as a bound.

Let $u$ be any exponent in a component of $v$. Either $pu$ occurs in $q$ or $pu=u'+c$ for an exponent $u'$ of $v$ and a matrix exponent $c$. Follow one such contribution at each step for at most $J$ steps with $p^J>2M$. A chain ending in the forcing term determines $u$ exactly by reversing the equations. Otherwise

$$
 u=\sum_{i=1}^J c_i/p^i+u_J/p^J
$$

determines $u$ by coordinatewise nearest-integer rounding of the sum. Enumerate these lists using all matrix exponents and at most one forcing exponent, retaining integral candidates in the box. The list size is at most $(1+S)(2+B)^{f(p,m,\dim x)}$, since only the forcing term uses $S$. Coefficient comparison on the list is linear over $\mathbb F_p$. This proves the observation, including the homogeneous case.

## Splitting the small additive polynomial

Put $D=p^t$. Form the ordered-root algebra $R$ of $A$ over $K$ by adjoining a root of the monic polynomial, dividing by the corresponding linear factor, and repeating for every remaining root. The successive monic bases give dimension $D!$. Over an algebraic closure, evaluation at the orderings of the distinct roots identifies the algebra with a product of $D!$ copies of that closure by successive univariate splitting. Thus $R$ is a product of finite separable fields over $K$, each a splitting field of $A$. All multiplication tables and variable permutations of the roots use boundedly many operations in $d,p$ on the coefficients of $A$. Reduction by the triangular monic equations uses polynomial entries.

Let $M_R$ have columns the coordinates of the $p$th powers of the basis elements. It is invertible because their evaluation matrix is the entrywise $p$th power of an invertible matrix. The fixed elements under Frobenius solve $x^{[p]}=M_R^{-1}x$. They form exactly one copy of $\mathbb F_p$ per component. Use the preceding observation and enumerate this bounded finite space to obtain a primitive idempotent $e$ (a nonzero idempotent minimal under $e'e=e'$). Write $L=eR$, with unit $e$. The permutations stabilizing $e$ induce all automorphisms of $L/K$ since every automorphism permutes the ordered generating roots.

Call a rational table small here if its individual degrees after clearing denominators are bounded in $p,d$ and its term counts by $(2+b)^{f_p(d)}$. All tables so far are small by the observation with $S=1$, bounded determinants and ordinary sparse arithmetic. This remains true for boundedly many field operations in $L$ on small data. To invert a nonzero element in $L$, add $1-e$, invert its multiplication matrix in $R$, and project by $e$.

## Translation orbits

The roots $V$ of $A$ in $L$ form a vector space of dimension $t$ over $\mathbb F_p$. Find a basis by enumeration. For each linear functional $\lambda$ on $V$ interpolate an additive polynomial $B_\lambda(T)=\sum_{0\le i<t} b_i T^{p^i}$ agreeing with it. The square linear system on the basis is invertible since a nonzero such polynomial cannot vanish on all $D$ points. Then

$$
 B_\lambda(T)^p-B_\lambda(T)=c_\lambda A(T)
$$

by degree and vanishing. These are small data.

Take a root $r$ of $A(T)-G$. The extension $L(r)/L$ is Galois because all roots are $r+V$ and are simple. Its group acts by a subgroup $H\subseteq V$ of translations. We have

$$
 \lambda|_H=0\quad\Longleftrightarrow\quad
 u^p-u=c_\lambda G\ \text{has a solution in } L.
$$

Indeed $B_\lambda(r)$ is one solution in the extension, all solutions differ by prime-field constants, and a translation changes that value by $\lambda$ of its displacement. Solve in $R$ by the observation with $C=M_R^{-1}$ and $w=M_R^{-1}\operatorname{coord}(c_\lambda)G$, regarding $c_\lambda$ as supported on $e$. Any solution projects to one in $L$, and a solution there extends by zero. The large input occurs only once in the forcing term. Thus all solutions needed have small denominators and numerators with at most $(1+|\operatorname{supp}G|)(2+b)^{f_p(d)}$ terms per coordinate.

Recover $H$ and take a basis $\lambda_1,\ldots,\lambda_k$ of its annihilator with corresponding solutions $u_i$. The orbit polynomial

$$
 C_H(T)=\prod_{h\in H}(T-h)
$$

is additive. Adjoining one basis direction $v$ to a subspace replaces its polynomial $C$ by $C^p-C(v)^{p-1}C$, starting from $T$. If $H=V$ there is just one factor $A(T)-G$ over $L$. Otherwise $C_H$ has degree below $D$, and its restriction to $V$ is a linear map into $L$ killing $H$. Write this map as $\sum_i b_i\lambda_i$ over $L$ by linear algebra on the quotient. The interpolation uniqueness gives $C_H=\sum_i b_i B_{\lambda_i}$ with small $b_i$.

All monic irreducibles over $L$ of $A(T)-G$ are

$$
 C_H(T)-\sum_{i=1}^k b_i(u_i+\xi_i),\qquad \xi\in\mathbb F_p^k .
$$

Indeed the tuples $B_{\lambda_i}(r+v)-u_i$ run over all such $\xi$ as $v$ runs over $V/H$. The displayed polynomials are precisely the products over translation orbits. This also proves distinctness. Each coefficient has the same linear term-count bound in $1+|\operatorname{supp}G|$ as the solutions.

## Inseparable powers and descent

For each resulting separable prime $h(T)$ over $L$, find the largest $j\le a$ such that all coefficients have $p^j$th roots in $L$. For one root extraction in $R$ multiply the coordinate vector by $M_R^{-1}$ and test each rational entry for a $p$th root. For $P/Q$ this amounts to testing whether all exponents in $PQ^{p-1}$ are divisible coordinatewise by $p$, then taking the polynomial root and dividing by $Q$. This criterion follows because a rational function whose $p$th power is polynomial is polynomial. The root remains supported on $e$ by uniqueness. Denominators stay small and no products of two large numerators are required.

Write $h_0$ for the coefficientwise root obtained. Then $h(Z^{p^a})=h_0(Z^{p^{a-j}})^{p^j}$. The inner polynomial is irreducible. Indeed $h_0$ is separable and irreducible by raising coefficients of a putative factorization to $p^j$. If $a>j$ and a root $\beta$ of $h_0$ were a $p$th power in $L(\beta)$, its root would generate the same separable extension. The minimal polynomial of that root would have coefficientwise $p$th power equal to $h_0$, contradicting maximality. Thus adjoining a $p^{a-j}$th root of $\beta$ has full purely inseparable degree $p^{a-j}$, proving irreducibility by the tower law.

Group the resulting monic primes by the stabilizer permutations of $e$ using exact coefficient comparisons with small denominators. Each orbit product is irreducible over $K$ since a proper monic factor over $K$ would give a proper invariant subcollection. Multiplicities are constant on each orbit. Monicity of $F$ and integral closure of $\mathbb F_p[Y]$ put all orbit products in $\mathbb F_p[Y,Z]$, where Gauss's lemma finishes the factorization and there is no content to add.

Build each product by circuit multiplication in the basis of $R$, clearing the small denominators and keeping the large numerators unexpanded. To read a scalar in $Ke$ take any coordinate where $e$ is nonzero and divide by that fixed coordinate of $e$. This leaves a polynomial numerator circuit and a nonzero small polynomial denominator. Find a point avoiding the denominator by successive sparse specialization in a sufficiently large finite extension. The orbit product has total degree at most $(|Y|+1)d$ by degree additivity. The truncated inverse along the line from this point to the variables through that order therefore gives a division-free circuit, followed by projection to the base coordinate as in [the quotient construction, §3](../SparseFactorGeometry/Slices.md). Extension size polynomial in $|Y|+1$ times a function of $d,p$ suffices by the denominator degree bounds. All explicit operations on the large lists have fixed polynomial cost in their lengths. This proves the theorem.
