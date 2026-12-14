# Real tensor spectra by three quadratic feasibility reductions

## 1. Questions and conventions

We use polynomial-time many-one reductions, rational arrays in binary and **real** solutions. Write $\exists\mathbb R$ for the complexity class of existential real feasibility and $\operatorname{co}\exists\mathbb R$ for its complement class. Our starting problem is to find a **nonzero** common zero of integer homogeneous quadrics $q_i(x)$ in $n\ge1$ variables. This is $\exists\mathbb R$-complete even for $n$ equations. See [Schaefer, Cardinal and Miltzow, A6 and A27](https://arxiv.org/pdf/2407.18006#page=47) and [Schaefer and Štefankovič](https://arxiv.org/abs/1612.04338). Clearing denominators costs polynomial bit length.

Here are the proposed classifications for symmetric three-tensors. The open items refer to the [compendium, A27](https://arxiv.org/pdf/2407.18006#page=47) and [A-Open10 and A-Open11](https://arxiv.org/pdf/2407.18006#page=85). The latter refers to multiple possible conventions in [Hillar and Lim, Definition 6.1](https://arxiv.org/pdf/0911.1393#page=21). The normalization changes the answer.

| Decision question | Complexity |
|---|---|
| Is zero an eigenvalue of a fully symmetric tensor? | $\exists\mathbb R$-complete |
| Does a real unit eigenvector with specified eigenvalue one exist? | $\exists\mathbb R$-complete |
| Is one a singular value using three Euclidean unit vectors? | $\exists\mathbb R$-complete |
| Is one a singular value using coordinate **squares** on the right in the three equations (21)? | $\exists\mathbb R$-complete |
| Is a given **positive** number a singular value using (20) with only nonzero vectors and no normalization? | In P, exactly the nonzero tensors |
| Does the Euclidean spectral norm reach or strictly exceed one? | Both are $\exists\mathbb R$-complete |
| Is one an upper bound for the Euclidean spectral norm? | $\operatorname{co}\exists\mathbb R$-complete |

The unconditional problem of exact norm equality to one is complete for the class of intersections of one existential and one co-existential language (§5). With the promise that the norm is at most one, testing equality is $\exists\mathbb R$-complete on that promise.

A-Open10 as printed quantifies *both* the purported approximation and the actual eigenvector. Its literal feasibility question is answered in §2. We do not count this as a separate breakthrough in approximation algorithms. We also give an answer if the centre of the ball is part of the input. These are decision problems.

## 2. A vanishing derivative that eliminates every unwanted variable

From the quadrics make the cubic
$$
 F(x,y,z)=\sum_i y_i q_i(x)+ z\sum_i y_i^2 + z^3/3 .
$$
Take the rational symmetric tensor $T$ with $F(w)=T(w,w,w)$. Then $3T(w,w,-)=\nabla F(w)$ using Euclidean coordinates. At a critical zero of the gradient the last derivative forces $z=0$ and all $y_i=0$ by real positivity. The $y$ derivatives now impose $q_i(x)=0$ and all remaining derivatives vanish. Conversely every such $x$ gives a critical point. In fact projection is an exact bijection of the two real solution cones. Polarization costs only rational factors at most six in the denominators. This proves the zero-eigenvalue result including the symmetric restriction, with or without unit normalization.

Under the wording of A-Open10, given any eigenvector choose the purported approximation equal to it. Conversely a purported approximation must have an actual eigenvector witness. Thus the zero-eigenvalue instances in the preceding paragraph give completeness for every fixed positive tolerance, using the usual nonzero-vector convention. If the centre is supplied, centre zero and radius two work also for unit vectors. Even with a prescribed **unit** centre and a fixed small radius, the unit-vector version is hard. Add a scalar $a$ and one more quadratic equation $\|x\|^2=c^2 a^2$ before the reduction, with any small fixed positive rational $c$. A nonzero solution has $a\ne0$, and the normalized representative with $a>0$ is at distance $\sqrt{2-2/\sqrt{1+c^2}}$ from the $a$-axis unit vector. Choose $c$ to make this smaller than the radius. This also works with a rational tolerance supplied in binary by taking $c=\min(1,\varepsilon/2)$. Neither wording asks to compute an approximation under a promise of existence.

## 3. Singular values with coordinate squares

On the original coordinates $x$ use the diagonal tensor with ones on the diagonal. For every $q_i$ introduce two new coordinates $p_i,m_i$. Define a symmetric tensor by the cubic
$$
 \sum_j x_j^3+3\sum_i(p_i-m_i)q_i(x).
$$
For the three contractions impose
$$
 T(-,v,w)=u^{\circ2},\qquad
 T(u,-,w)=v^{\circ2},\qquad T(u,v,-)=w^{\circ2}.
$$
Here the exponent denotes entrywise squaring. In each equation the two left coordinates for a pair are opposites. The right coordinates are nonnegative, so all auxiliary coordinates of all three vectors vanish. In the original block at each coordinate we have $vw=u^2,\ uw=v^2,\ uv=w^2$ for three real scalars. Multiplication by $u,v,w$ respectively shows their cubes agree. Thus the three vectors coincide, and the pair equations impose exactly the starting quadrics. A solution conversely gives a triple of equal vectors with zero auxiliary part. Common rescaling even permits a unit norm constraint, in particular unit $\ell_3$ norm.

This proves completeness at positive value one for equation (21), even for symmetric arrays. It also proves the corresponding eigenvalue assertion with the right side $u^{\circ2}$. We use exactly the algebraic square in that definition. Replacing it by $u|u|$ gives a different system.

## 4. Euclidean singular values

For unit vectors, the equations instead read
$$
 T(-,v,w)=\sigma u,\quad T(u,-,w)=\sigma v,\quad
 T(u,v,-)=\sigma w .
$$
At a maximum of the trilinear form on the product of three unit spheres these equations hold with $\sigma$ equal to that maximum by Lagrange multipliers and contraction. For any nonzero real tensor the maximum is positive by varying signs. If no normalization is imposed, multiplying all three maximizing vectors by the positive scalar $\sigma_{\rm desired}/\sigma$ gives a solution for any desired positive value. A zero tensor cannot do so. This resolves the literal unnormalized version in the positive case. The analogous scaling applies to the symmetric eigenvector equation by maximizing its nonzero cubic on the sphere.

For the normalized version identify the space of real matrices with Euclidean space by its entries. Let $P$ be the orthogonal projector onto the kernel of the equations $\langle Q_i,X\rangle=0$, where $q_i(x)=x^tQ_ix$ with $Q_i$ symmetric. The projector has rational entries of polynomial bit size by ordinary rational elimination on an independent list. Then
$$
 \max_{\|x\|=1}\|P(xx^t)\|\le 1
$$
with equality precisely for a nonzero simultaneous zero. Throughout, the norm on matrices is the Frobenius norm.

**A rational cubic transfer.** For any rational linear map $D$ on matrices with Euclidean output space put
$$
 A(D)=\max_{\|x\|=1}\|D(xx^t)\|,\qquad
 F_D(x,y_1,y_2,y_3)=\tfrac32\sum_{j=1}^3\langle y_j,D(xx^t)\rangle .
$$
The symmetric tensor of this cubic has spectral norm exactly $A(D)$. Indeed for $\|x\|=a$ on the full unit sphere the largest possible value is $(3\sqrt3/2)a^2\sqrt{1-a^2}\,A(D)$, by Cauchy–Schwarz and alignment. Its maximum is $A(D)$ at $a^2=2/3$. The factor three in the number of copies keeps the coefficients rational. The maximum on the diagonal equals the maximum over three independently varying unit vectors by the real symmetric multilinear norm theorem of Banach, also [Hillar and Lim, Theorem 10.1](https://arxiv.org/pdf/0911.1393#page=28).

Apply this to $P$. The norm is at most one, and reaches one precisely on YES instances. At equality a diagonal maximizer gives a unit eigenvector with value one, and also a singular triple. Conversely either such witness forces the norm to reach one by contraction. This proves all three reductions, including the norm equality promise. The existential upper bounds follow directly from the displayed equations and, for the weak threshold, a unit triple giving a value at least one.

## 5. Strict inequalities and exact equality without a promise

A weak test at the maximum is not automatically a strict comparison. Here is an explicit polynomial reduction to a strict comparison with **no equality case on the image**. Compare [Majumdar, Theorem 6.1 and Remark 6.7](https://arxiv.org/pdf/2605.00917#page=17) for order four. The following argument for order three is self-contained given homogeneous quadratic feasibility and Banach's theorem.

### An elementary gap bound

Put
$$
 H(x)=\sum_i q_i(x)^2+(\|x\|^2-1)^2.
$$
This integer quartic tends to infinity at infinity. Compute $L\ge2$ an integer bounding the sum of absolute coefficients of $H$ and of each of its partial derivatives, separately. Write $D_0=5^n$, $b=4n+4$, $C=(6L)^{b+2}$. If the minimum $h$ of $H$ is positive, then
$$
 h\ \ge\ (D_0! C^{D_0})^{-1}\ \ge\ 2^{-B},\quad
 B=D_0\big(3n+(b+2)\operatorname{bits}(6L)+1\big).
$$
Only $B$ in binary is needed. Here $\operatorname{bits}$ is binary length.

To prove the bound minimize $H+t\sum_j x_j^6$ for $t>0$. At a minimizer the replacements
$$
 x_j^5\longmapsto -\partial_j H/(6t)
$$
are valid. For each of the $D_0$ monomials $M$ with individual exponents below five, reduce $HM$ by these replacements until every term is in the list. Every branch has at most $b$ steps by total degree. At any such minimizer the resulting matrix $R(t)$ of rows of coefficients has eigenvalue $H(x)$, since the evaluation column includes one. No assertion of a quotient basis is required. Each entry of $(6t)^b(\lambda I-R(t))$ is integral polynomial in $t,\lambda$ with coefficient absolute sum at most $C$. Indeed multiplying through the initial row costs at most $L$, each replacement multiplies that bound by at most $L$ in the numerator, and unused denominator factors contribute at most $6^b$. The identity term also fits. The determinant is nonzero by its leading $\lambda$ coefficient and has coefficient absolute sum at most $D_0!C^{D_0}$. Divide by its largest common power of $t$ and set $t=0$. This gives a nonzero integer polynomial in $\lambda$ vanishing at $h$, since the values of $H$ at the perturbed minimizers tend to $h$ by comparison with a fixed minimizer of $H$. Remove any powers of $\lambda$. For $0<h<1$ the absolute constant coefficient is at least one and at most $h$ times the coefficient absolute sum. This proves the bound, and $h\ge1$ needs none.

### Encoding a small positive tolerance with a short list

Take $m=\operatorname{bits}(B)+2$ and homogenize the following polynomial to degree four with a fresh coordinate:
$$
 p(x,y)=\frac{y_m^2(1-y_m^2)}{4096}
 -H(x)-(y_0-1/4)^2-\sum_{i=0}^{m-1}(y_{i+1}-y_i^2)^2.
$$
At infinity the leading part is strictly negative away from zero. Indeed the terms $-\|x\|^4,-y_i^4$ for $i<m$, and $-y_m^4/4096$ occur along with nonpositive terms. If $h=0$, use a minimizer and $y_i=4^{-2^i}$ to get a positive value. Conversely if $p\ge0$, then $0<|y_m|<1$, since at either endpoint exact recurrence would be required and would contradict that endpoint. Write $e=|y_m|/64$. Every recurrence error and the initial error have magnitude at most $e$. Induction gives $|y_i|\le 0.27$ throughout. For $a_i=4^{-2^i}$ the next deviation is at most $e+0.52|y_i-a_i|$, so all deviations are at most $3e$. In particular $|y_m|\le2a_m$. Hence $H(x)\le e^2<2^{-B}$. The gap bound forces $h=0$. Thus the homogeneous quartic has positive maximum on the sphere in the YES case and strictly negative maximum in the NO case.

### Transferring the sign to a rational tensor

For the homogenized quartic $p(w)$ write $p(w)=z^tGz$ for $z=w\otimes w$ using a rational symmetric coefficient matrix $G$, by splitting each monomial into two quadratic monomials. Choose rational $s>0$ with $s\sum|G_{ij}|<1$. The matrix $I+sG$ is a sum of rational outer products computable in polynomial time. For each off-diagonal pair use $s|G_{ij}|$ times the outer square of $e_i+\operatorname{sign}(G_{ij})e_j$. The residual is positive diagonal. Every nonnegative rational multiplier $a/b'$ is a sum of polynomially many rational squares by expanding $ab'$ in binary, splitting each odd power of two into two equal squares, and dividing their square roots by $b'$. Consequently we have $D^tD=I+sG$ over the rationals at polynomial cost. Now
$$
 A(D)^2=1+s\max_{\|w\|=1}p(w).
$$
Use §4. This proves strict spectral threshold completeness and complementary completeness of upper bounds, already at one, with no need for a numerical promise on the gap. A claim of existential completeness for the **upper bound** direction would therefore imply equality of the existential and co-existential classes.

### Equality

Let $\mathcal D=\{U\cap V: U\in\exists\mathbb R,\ V\in\operatorname{co}\exists\mathbb R\}$. Exact equality to one belongs to $\mathcal D$ by the conjunction of a weak lower bound and an upper bound. Reduce a pair of instances asking that the first have a solution and the second have none. This pair language is complete for $\mathcal D$ by separate reductions. Use the projector tensor of §4 for the first and the strict tensor of §5 for the second. Their orthogonal direct sum has norm the maximum of the two norms. Indeed each cubic on its block is bounded in absolute value by its norm times the cube of the block length, and the cubes of the lengths sum to at most one on the full sphere. Either block alone gives the corresponding lower bound. Hence the combined norm equals one exactly for the required pair of answers. This proves $\mathcal D$-completeness, even for symmetric three-tensors.

## 6. Other direct consequences of the same source

**Linear spaces in quartics.** For quadrics $q_i(x)$ introduce $M$ new variables $y_{ij}$, one per equation and original coordinate, and form
$$
 F(x,y)=\sum_{i,j}y_{ij} x_j q_i(x).
$$
There is a linear space of dimension at least $M+1$ on this hypersurface precisely when the source has a nonzero common zero. One direction uses its line times the entire $y$-space. Conversely let $U$ be the projection of such a space onto $x$, of dimension $d\ge1$. Its pure $y$ kernel has codimension at most $d-1$ in the $y$-space. Translating by that kernel shows that the functions $x_jq_i(x)$ on $U$ span dimension at most $d-1$. If a single $q_i$ restricts nontrivially, multiplication by that polynomial injects the linear functions on $U$ into their span, a contradiction since the coordinate functions span dimension $d$. Thus every nonzero member of $U$ works. This gives $\exists\mathbb R$-completeness for quartic slice rank at most $n-1$ on these inputs, where slice rank counts linear times cubic products. Setting the linear factors to zero gives one direction of the linear-space characterization. For the converse use coordinates adapted to the space and collect monomials by a vanishing variable. Existence of the product decomposition is existential. This also describes the linear-space problem directly, without conflating slice rank with strength allowing arbitrary degrees.

**Cubic variant over algebraically closed fields.** Here use just $F(x,y)=\sum_{i=1}^m y_i q_i(x)$. With $M=m$ the preceding kernel argument gives at most $d-1$ independent quadrics on $U$. The height theorem now gives a nonzero common zero over the algebraically closed field. Conversely use the line as before. Thus cubic strength counting linear times quadratic products at threshold $n-1$ realizes projective quadratic feasibility there. The dimension step alone would not work over the reals. To see NP-hardness over the complex numbers directly, use a variable $a$ and three indicator variables per graph vertex, each satisfying $b(b-a)=0$. At each vertex impose the square of the difference between the indicator sum and $a$ (that is, $(\sum b-a)^2=0$). For every edge impose that the corresponding same-color products vanish. A nontrivial solution has $a\ne0$ and normalizes to a proper 3-coloring, and every coloring works. This last indicator argument uses characteristic zero.

These consequences are additional reductions. We do not count them as answers to named open questions.
