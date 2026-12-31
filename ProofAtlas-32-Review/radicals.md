# 493 · Moment obstructions and sums of radicals

## An exact fourth-moment threshold

For a symmetric real random variable $T$ with variance one set $L_{u,a}(f)=\mathbb E f(u+iaT)$, where $a\ge0$. A mixture $L$ has Hankel matrix $H_r=(L(X^{j+k}))_{0\le j,k\le r}$. Positive definiteness means $L(p^2)>0$ for each nonzero real polynomial of degree at most $r$.

**Theorem.** No convex mixture of two such lines has $H_2$ positive definite if each standardized fourth moment is at most 5. This constant is sharp even for two copies of the same law.

**Proof.** A single line or coincident centers fail on a centered linear polynomial. Otherwise normalize the centers to 0 and 1 by a real affine change. Write the weights $w,t>0$ with $w+t=1$, put $P=wt$, and let $B=wa_1^2,C=ta_2^2,s=B+C$. Positive variance requires $s<P$. For $s=0$ take $p=X(X-1)$. Otherwise put $x=B/s$, $\delta=3x-1-w$ and $J=x^2/w+(1-x)^2/t$.

Every monic quadratic is $p=X(X-1)+h(1-X)+kX$. Set $m=wh+tk$ and $z=k-h$. Expansion at the centers gives, with $\kappa$ an upper bound on the fourth moments,

$$
L(p^2)\le m^2-2sm+(P-s)z^2+2s\delta z-s+\kappa s^2J.
$$

Indeed the variance corrections are $-B((z-1)^2+2h)-C((z+1)^2+2k)$ and the fourth moments contribute at most $\kappa(B^2/w+C^2/t)$. Taking $m=s$ and $z=-s\delta/(P-s)$ leaves an upper bound of

$$
s^2\left(\kappa J-1-\frac1s-\frac{\delta^2}{P-s}\right).
$$

Cauchy gives $1/s+\delta^2/(P-s)\ge(1+|\delta|)^2/P$. Write $b=1-2w$. Then $PJ=P+(b+\delta)^2/9$ and

$$
5PJ-P=4P+\tfrac59(b+\delta)^2
 \le 1-b^2+(|b|+|\delta|)^2\le(1+|\delta|)^2.
$$

This disproves positive definiteness for $\kappa\le5$. Conversely take equal weights and equal scales with $1/(\kappa-1)<s=a_1^2=a_2^2<1/4$ for any actual fourth moment $\kappa>5$. Then $J=1$, $\delta=0$, the expansion is exact and the minimum over monic quadratics is positive. Linear polynomials pass by positive variance. Such a law exists by placing total probability $1/\kappa$ equally at $\pm\sqrt\kappa$ and the rest at zero.

## Arbitrarily many lines with nearby radii

Here use the semicircle density $2\sqrt{1-t^2}/\pi$ on $[-1,1]$, with variance $1/4$ and standardized fourth moment 2. Its even moments are $\mathrm{Cat}_k/4^k$ by beta integration. The operator at radius $a$ is $\phi(aD)$ with $D=d/dX$ and

$$
\phi(z)=\frac{2J_1(z)}z
 =\sum_{k\ge0}\frac{(-z^2/4)^k}{k!(k+1)!}
 =\prod_{j\ge1}(1-z^2/\lambda_j^2),
$$

where $\lambda_j$ are the positive zeros of $J_1$. See [DLMF 10.21.15](https://dlmf.nist.gov/10.21.E15). On polynomials every operator series truncates.

**Test.** Normalize the smallest of $r$ positive radii to 1 by scaling centers as well. Define $q_k(y)=[z^{2k}]\phi(\sqrt y z)/\phi(z)$ and a functional $M_y$ through degree $2r-2$ by

$$
M_y(X^{2j})=-(2j+2)!\,q_{j+1}(y)/(y-1),\qquad M_y(X^{2j+1})=0
$$

for indices in range, using removable values at 1. If $M_y$ is positive semidefinite on squares through degree $r-1$ at each squared radius $y>1$, every positive mixture fails positive definiteness of $H_r$.

Indeed $g=\prod_i(X-u_i)$ and $f=\phi(D)^{-1}g^2$ give a nonzero nonnegative polynomial. Each reciprocal product factor acts as averaging translations by a centered Laplace variable of rate $\lambda_j$, and the finite products converge coefficientwise by the product formula. At center $u_i$ write $g(u_i+X)=Xh_i(X)$. The line evaluation is exactly $-(y-1)M_y(h_i^2)$ by expansion. Thus $L(f)\le0$, whereas a nonnegative real univariate polynomial of degree $2r$ is a sum of squares of polynomials of degree at most $r$ by real factorization. For equal radii all evaluations are zero, even allowing signed weights.

This gives a **computable strictly positive window for each order**, with no search over centers. Differentiating the product at $y=1$ gives $M_1(X^{2j})=(2j+2)!\sum_l\lambda_l^{-2j-2}$. This is integration against the sum of the centered Laplace laws weighted by $X^2$, a finite positive measure with full support. Hence all leading minors at 1 are positive. To produce a rational window, expand each leading minor as $\sum_k c_k(y-1)^k$ by formal series division using the factorial coefficients above. Take the minimum of 1 and $c_0/(2\sum_{k>0}|c_k|)$ over nonconstant minors. This radius in $y$ keeps every minor positive by the triangle inequality. In order two the exact test has $q_2(y)=(y-1)(y-2)/192$, so it even includes $y=2$.

**Application.** With $M$ large the Catalan generating function gives

$$
\sqrt{(M-u)^2+a^2}-(M-u)=\frac{a^2}{2}\mathbb E\frac1{M-u-iaT}.
$$

For negative excess $-b^2$ replace $iaT$ by $bT$ and the prefactor by $-b^2/2$. In a fixed positively weighted sum having $r$ positive excesses and at least one negative excess, cancellation against the linear parts through $M^{-(2r+1)}$ would identify the moments through degree $2r$ of the vertical mixture and a positive mixture supported on real intervals. The latter is strictly positive on nonzero squares. Thus in every regime just proved, including arbitrary radii for $r\le2$, the absolute remainder is at least a family-dependent positive constant times $M^{-(2r+1)}$ eventually.

## Short intervals of input values

Suppose $j$ independent radicands are uniform on possibly different intervals of $H$ consecutive positive integers bounded by $N$, independent of the remaining inputs. At any fixed location an interval of width less than $(2j\sqrt N)^{1-2^{2j-1}}$ catches the sum with probability at most

$$
j^j\,2^{j-1}H^{-(j+1)/2}.
$$

Condition on all other inputs. Distinct sums of $j$ roots differ by at least the displayed width. Group a nonzero difference into at most $2j$ distinct squarefree parts, dropping zeros, and multiply its formal sign variants with the first sign fixed. No factor vanishes by linear independence of distinct squarefree radicals (the basis of the multiquadratic field of their prime factors). With at least two parts the product is invariant under changes of radical signs, hence a nonzero rational integer. Each other factor has absolute value at most $2j\sqrt N$. One part is immediate.

Thus there is at most one attainable sum in the interval. Its squarefree parts and coefficient totals are fixed uniquely. Assigning a part to each slot costs at most $j^j$ choices. For each used part fix all but the last coefficient, which is forced by the total. In an interval of length $H$ there are at most $1+\sqrt H$ multiples of a given squarefree part by a square. This gives the bound after division by $H^j$. It works even for $H$ much smaller than $N$, but its precision exponent grows exponentially in $j$.

## Evidence boundary

The claimed order-three subdivision into 4,907 regions lacks the leaf certificates needed for a fresh verification. The separate spread-radius argument requires exact factorization of transition operators and control of multiplicities at every step. The near-radius proof above assumes neither claim. The numerical windows, high-order radical identities, extremal searches and proposed all-order combination of the tests are not used as established bounds here. An asymptotic lower estimate with a family-dependent constant cannot exclude a minimizer at any fixed finite input size. Neither argument decides polynomial-time solvability.
