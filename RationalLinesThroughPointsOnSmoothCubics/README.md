# Rational lines through points on smooth cubics and the solubility of cubic forms

Write $\mathcal C_m$ for the problem of testing whether a rational homogeneous cubic form in at most $m$ variables has a nonzero rational zero. Write $\mathcal L_N$ for testing whether a smooth cubic hypersurface in $\mathbb P^N_{\mathbb Q}$ contains a rational line through a given rational point of the hypersurface.

**Theorem.** Suppose every rational cubic form in at least $M$ variables has a nontrivial zero, and every smooth complete intersection of a quadric and cubic in at least $S$ variables over $\mathbb Q$ has a rational point whenever it has a real point. For the pairs $(M,S)$ in the table below,

1. For every $N\ge S+M-2$, the problem $\mathcal L_N$ is computably many-one equivalent to $\mathcal C_{M-1}$. The upper reduction is uniform in $N$.
2. In these dimensions, if the second fundamental form at the given point is indefinite, the line problem is decidable. The only residual problem is a cubic on the radical of a semidefinite form.
3. For every sufficiently large $N$, there is a **single fixed smooth cubic** in $\mathbb P^N$ on which varying the rational mark alone gives the same equivalence. The marks can be restricted to one fixed Veronese variety in the cubic.

| Arithmetic inputs | $M$ | $S$ | First ambient $N$ in part 1 | Remaining cubic variables |
|---|---:|---:|---:|---:|
| Heath-Brown and Browning–Dietmann–Heath-Brown | 14 | 29 | 41 | 13 |
| Bonolis–Browning–Glas–Wang and Browning–Dietmann–Heath-Brown | 10 | 29 | 37 | 9 |
| Bonolis–Browning–Glas–Wang and Molla | 10 | 28 | 36 | 9 |

The last two rows use recent preprints. None of these equivalences decides solubility of arbitrary small cubic forms. The dimension bounds are sufficient, with no claim of optimality.

## 1. Singular directions of the tangent section

Use rational coordinates $[s:y:u]$ putting the marked point at $[1:0:0]$ and its tangent hyperplane at $u=0$. Write $n=N-1$ for the number of $y$ coordinates. The section has equation

$$
 T(s,y)=s q(y)+c(y)=0
$$

for a quadratic form $q$ and cubic form $c$. A line through the mark has to lie in the tangent hyperplane. Its direction $[y]$ lies in

$$
 D=V(q,c)\subset\mathbb P^{n-1}.
$$

Conversely each such direction gives a line. The geometric singular locus of $V(T)$ is finite. Otherwise a positive-dimensional projective component would meet the zero set of the remaining quadratic derivative in $u$, giving a singular point of the smooth ambient cubic.

Let $R$ be the radical of $q$ and $r=\dim R$. On $D$ outside $\mathbb P(R)$, linear dependence of the gradients is equivalent to $\nabla c=-s\nabla q$ at some representative $y$ and scalar $s$. Then $[s:y]$ is singular on $V(T)$. Consequently at most finitely many directions outside $\mathbb P(R)$ have dependent gradients. No restriction on the size of the singular locus inside $\mathbb P(R)$ is assumed.

## 2. The reduction to a small cubic

If $q$ is positive or negative semidefinite, including the zero form, its rational zeros form exactly $R$. For $r=0$ the answer is no. For $r\ge M$ the answer is yes. Otherwise return the cubic $c|_R$ in a rational basis.

Assume now $q$ is indefinite. If $r\ge M$ again the answer is yes. If $r=M-1$, a nondegenerate rational complement of $R$ has dimension $n-r\ge S-2\ge5$ and is indefinite. By Meyer's theorem it contains a nonzero rational isotropic vector. Adjoin this vector to $R$ to get an $M$-dimensional space on which $q$ vanishes. The first arithmetic input gives a nontrivial zero of $c$ there.

We may now take $r\le M-2$. If $r>0$ and $c|_R=0$ identically, return yes. The rank of $q$ is at least $S-1$, so $q$ is geometrically irreducible. It cannot divide $c$, since then infinitely many directions outside the radical would have dependent gradients. Hence $D$ is a complete intersection. Its singular locus has dimension at most $\max(0,r-2)$ by Section 1 and the equation $c|_R=0$ on the projectivized radical.

If $D$ has a smooth real point, take a general rational linear section of codimension

$$
 k=\max(1,r-1).
$$

It can be chosen smooth and with a real point. Indeed, a general section avoids the singular locus by the dimension bound and is transverse on the smooth locus by Bertini. A real linear subspace of this codimension through a smooth real point can be chosen transverse there since $k\le\dim D$. The implicit function theorem preserves a real intersection for every nearby subspace. The good Zariski open meets this real open, and rational points are dense in the real Grassmannian by its affine charts. The resulting smooth complete intersection uses $n-k\ge S$ variables. The second arithmetic input gives a rational point.

If there is no smooth real point, then $r=0$. In fact, when $r>0$ choose $z\in R(\mathbb R)$ with $c(z)\ne0$. The nondegenerate indefinite complement of $R$ contains infinitely many projective real isotropic directions $[v]$. For each, $c(v+t z)$ is a real cubic in $t$ with nonzero leading coefficient, hence has a real zero. These solutions project to distinct $[v]$ and lie outside the radical. Only finitely many can be singular. This proves the assertion.

For $r=0$ the singular locus is finite, so if no smooth real point exists one need only test this finite locus for rational points. Real quantifier elimination decides existence of a smooth real point, and zero-dimensional polynomial solving on affine charts decides rational points of the singular locus. This completes the uniform algorithm. Decided branches may output the fixed yes and no cubics $z_1^3-z_2^3$ and $z_1^3$, respectively.

## 3. Every small cubic occurs

Let $f(z)$ be a cubic in $m\le M-1$ variables. Use $n-m$ variables $x$ and take

$$
 T(s,x,z)=s\sum_i x_i^2+f(z)+\sum_{i=1}^m x_i z_i^2+P(x)
$$

with $P$ a general cubic. There are at least $m$ variables $x$. Off $x=0$ the system generated by the unperturbed expression and the cubics in $x$ is base-point-free, so Bertini gives smoothness there. At $x=0$ the partials in the first $m$ coordinates of $x$ equal $z_i^2$. Thus the only singular point is the intended mark $[1:0:0]$.

Add a coordinate $u$ and a general term $uH_2(s,x,z,u)$ with $H_2$ quadratic and nonzero at the mark. Bertini gives smoothness off $u=0$, and on that hyperplane the new derivative removes the only singularity. All choices can be made effectively by enumerating rational coefficients and testing smoothness. Every rational line through the mark has $x=0$ by the quadratic coefficient, and the remaining cubic condition is exactly $f(z)=0$. This proves the converse for each indicated $N$.

## 4. One fixed cubic for all input forms

Set $m=M-1$. Use a parameter vector $a$ whose coordinates consist of a distinguished $a_0$, one coordinate $a_I$ per cubic monomial $I=(i,j,k)$ in $m$ variables, and $m$ additional coordinates $a_{e_j}$. For a form in $l\le m$ variables set $a_0=1$, use its coefficients for the $a_I$ (zero for missing monomials), and set $a_{e_j}=1$ if $j>l$, zero otherwise.

Mark this parameter space by the quadratic Veronese with redundant coordinates

$$
 x=(x_*,(x_{ih})_{i,h})=\left(\sum_i a_i^2,(a_i a_h)_{i,h}\right),
 \qquad g(x)=\sum_{i,h}x_{ih}^2-x_*^2 .
$$

Use variables $y_{ij}$ indexed by parameter rows $i$ and columns $1\le j\le m$. Define $A(x,y)$ by replacing products $a_i a_h$ by $x_{ih}$ in

$$
 \sum_{i<h,j}(a_i y_{hj}-a_h y_{ij})^2
   +\sum_{j=1}^m a_{e_j}^2 y_{0j}^2.
$$

Thus $A$ has bidegree $(1,2)$. Define the fixed cubic

$$
 C(y)=\sum_{I=(i,j,k)} y_{I,i} y_{0j} y_{0k}.
$$

List all the $x$ coordinates by $\alpha$ and all the $y$ coordinates by $\beta$. Introduce $U=(u_\alpha,v_\beta,\eta)$ with arbitrarily many padding coordinates $\eta$. Take the cubic

$$
 F=x_* g(x)+\sum_\alpha u_\alpha x_\alpha^2
 +\sum_\beta v_\beta y_\beta^2+3x_*\sum_\gamma U_\gamma^2
 + A(x,y)+C(y)+P(U)
$$

with $P$ a general cubic. It is smooth along $U=0$ by the derivatives in $u,v$, and smooth elsewhere by Bertini applied to the system spanned by the unperturbed expression and the cubics in $U$. Fix any such rational $P$. The marks lie on $F=0$ with $y=U=0$.

Normalize the mark $\xi$ to $\xi_*=1$. Put $x=\xi+\tau b$, $b_*=0$, $y=\tau d$ and $U=\tau h$. The coefficient of $\tau^2$ is

$$
 \sum_{\alpha\ne *}(b_\alpha+\xi_\alpha h_{u_\alpha})^2
 +3\sum_\gamma h_\gamma^2-\sum_{\alpha\ne *}\xi_\alpha^2 h_{u_\alpha}^2
 + A(\xi,d).
$$

All $\xi_\alpha^2\le1$ and $A(\xi,d)\ge0$. Consequently $h=b=0$ and $A(\xi,d)=0$. This last equality imposes $d_{ij}=a_i z_j$ with $z_j=d_{0j}=0$ for $j>l$. The coefficient of order three is now $C(d)=f(z)$, while the first-order coefficient vanishes. Nonzero directions up to scale therefore correspond precisely to projective zeros of $f$. Padding by $\eta$ gives every sufficiently large dimension.

## Arithmetic references

- D. R. Heath-Brown, [Cubic forms in 14 variables](https://doi.org/10.1007/s00222-007-0062-1), Theorem 1.
- T. D. Browning, R. Dietmann and D. R. Heath-Brown, [Rational points on intersections of cubic and quadric hypersurfaces](https://arxiv.org/abs/1309.0147), Theorem 1.3.
- D. Bonolis, T. Browning, J. Glas and V. Y. Wang, [The Artin–Davenport conjecture on cubic forms](https://arxiv.org/abs/2610.08226), preprint.
- E. A. Molla, [Rational points on intersections of cubic and quadric hypersurfaces in 28 variables](https://arxiv.org/abs/2612.04433), Theorem 1.1, preprint.

*Verification status.* Written mathematical proof using the indicated arithmetic results, without formal verification.
