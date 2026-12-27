# An exact coupled game at grades three and five with endpoint agreement

We solve a constrained Gaussian problem retaining the interaction between the first, third and fifth grades and the endpoint. We then derive an inequality for the unrestricted optimizer. The numerical comparison with the full problem uses an external preprint bound explicitly identified below.

## 1. Definitions and results

Use countably many independent standard Gaussian inputs of positive integer grades. Write $\Pi_j$ for projection onto Hermite products of weighted degree $j$. Oddness means changing sign when all odd-grade inputs are negated. For odd real tests $f,g$ bounded in absolute value by one write
$$
 u=(f+g)/2,\quad v=(f-g)/2,\quad
 c_j=\|\Pi_j u\|_2^2-\|\Pi_j v\|_2^2,\qquad h=\mathbb E[fg].
$$
Thus $h=\sum c_j$ and $c_j$ is the coefficient of $t^j$ in the correlation when corresponding inputs of grade $r$ have correlation $t^r$. Let $X$ be a unit grade-one axis chosen so that $\Pi_1u=mX$, $m\ge0$. If the projection vanishes choose any such axis. Let $Z$ denote the unit direction of the projection of $v$ onto **linear combinations of grade-three inputs**. Pad with independent inputs as needed. Write $H_j$ for the probabilists' Hermite polynomial divided by $\sqrt{j!}$. Set
$$
 d=\mathbb E H_3(X)u,\quad e=\mathbb E H_5(X)u,\quad
 y=\mathbb E Zv\ge0,\quad z=\mathbb E H_2(X)Zv,
$$
$$
 R_3=\|\Pi_3 v-yZ\|_2^2,\qquad R_5=\|\Pi_5u-eH_5(X)\|_2^2 .
$$
Here $R_3$ includes any nonlinear third-grade terms even if they avoid $X$. This restriction is stronger than removing only the cubic terms involving $X$.

**Theorem 1.** The maximum of $c_1$ over single pairs satisfying
$$
 R_3=R_5=0,\qquad c_3\le0,\quad c_5\ge0,\quad h=c_1                    \tag{1}
$$
is a number $t_*$ with
$$
 0.561869<t_*<0.561872.
$$
The same maximum holds with $c_3=c_5=0$. It is attained by signs on just $X,Z$ of grades one and three. No constraints are imposed on the higher coefficients individually.

Here is an exact specification. Put $p=(l,w,s)$ and
$$
 F_p(x)=x+lH_3(x)+wH_5(x),\qquad M_p(x)=l+wH_2(x),
$$
$$
 G(p)=\mathbb E\max\{|F_p(X)|-s,\ |M_p(X)Z|+s\}.
$$
Let $C$ be the closed cube of radius $1/25$ in the maximum norm about $p_0=(0.329759,0.137370,0.009900)$. The unique zero in the stated interval of
$$
 \min_{p\in C}\{G(p)+s t\}-\sqrt t                                       \tag{2}
$$
is $t_*$. For any minimizing $p$ at the zero, choose
$$
 (u,v)=
 \begin{cases}
 (\operatorname{sgn}X,0),& |F_p(X)|-s>|M_p(X)Z|+s,\\
 (0,\operatorname{sgn}Z),&\text{otherwise},
 \end{cases}
 \qquad f=u+v,\quad g=u-v.                                               \tag{3}
$$
Values on null sets can always be chosen to respect oddness almost everywhere.

**Theorem 2.** Write $K$ for the real Grothendieck constant and $I=1/K$. In any exact linear mixture of pairs with averaged correlation $It$, put bars and variances over the choice of the pair. Then, provided $I\ge0.56189$,
$$
 \boxed{\displaystyle
 \operatorname{Var}(m)+\operatorname{Var}(y)+\operatorname{Var}(e)
       +\overline{R_3}+\overline{R_5}>1/200000 .}                       \tag{4}
$$
[Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477) give existence of exact mixtures. The hypothesis on $I$ follows from the upper bound $K<1.779706143292$ reported in [Ali Uyar, Theorem 1.1](https://www.aliuyar.dev/papers/math/real-grothendieck-constant-bounds.pdf?v=9a17403f). That external numerical certificate has not been reproduced here. Theorem 1 and the implication in Theorem 2 are independent of it.

The variance terms matter. In a mixture the cancellation of higher coefficients need hold only on average. Also a general third-grade projection need not itself be Gaussian. Thus (4) still permits a single pair with large residuals, or a mixture with sufficient variation in its component moments. We do not obtain an exact value of $K$.

## 2. Support inequality

For $p\in C$, $M_p(x)>0$ and $F_p(x)>0$ for $x>0$. Indeed $M_p(0)>0.16$ and $F_p(x)/x$ is a quadratic in $x^2$ with constant term above $0.67$, linear coefficient above $-0.046$ and quadratic coefficient above $0.008$. These follow by inserting $H_3=(x^3-3x)/\sqrt6$ and $H_5=(x^5-10x^3+15x)/\sqrt{120}$. We have
$$
 m+l(d+y)+w(e+z)-s h\le G(p).                                          \tag{5}
$$
To verify this pointwise, maximize $F_p u+M_p Zv-s(u^2-v^2)$ under $|u|+|v|\le1$. Take the signs aligned with the two linear terms. If $s\ge0$ increase $|v|$ until the sum is one. For $s<0$ increase $|u|$ instead. On the edge the expression is affine in $|u|$, giving the maximum at a vertex. Equality holds for (3).

We use elementary estimates showing that $m$ large forces $d<0$ and $e>0$. With $A=\sqrt{2/\pi}$,
$$
 -d\ge\frac{A-3(A-m)}{\sqrt6},\qquad
 e\ge\frac{3A-15(A-m)-56A\exp(-5)}{\sqrt{120}} .                        \tag{6}
$$
Compare $u$ with $\operatorname{sgn}X$ and write $D=1-u\operatorname{sgn}X\in[0,2]$. Then $\mathbb E |X|D=A-m$. For the third moment use $3-X^2\le3$. For the fifth use $X^4-10X^2+15\le15+(X^4-10X^2)_+$ and integrate the excess using $D\le2$ and the substitution $t=X^2/2$. The signs of the reference moments follow from the half-normal moments $A,2A,8A$ of orders one, three and five. At $m\ge0.74$ the bounds give $-d>0.25$ and $e>0.10$. These same bounds hold for the averages if $\bar m\ge0.74$.

## 3. Attainment and optimality

Section 5 certifies that (2) changes sign from positive to negative at the two ends of the bracket, and that throughout this interval every minimizer lies in the interior of $C$. The expression is continuous by compactness and strictly decreasing there, since $s<0.05$ and the derivative of $\sqrt t$ exceeds $1/2$. This gives the root.

At a minimizing $p$ for the root the two alternatives in (3) tie with probability zero by independence and $M_p>0$. Differentiate under the expectation, dominated by integrable polynomials. The three derivative equations are
$$
 d+y=0,\quad e+z=0,\quad h=t_* .
$$
For (3), $u$ is odd in $X$ and even in $Z$, and $v$ is even in $X$ and odd in $Z$. In the first five grades their only possible nonzero coefficients are precisely $m,d,e$ and $y,z$, respectively. They have $m>0$, $y>0$ by (3) and the positive probability of each region. Equality in (5) now gives $m=\sqrt{t_*}$. This proves attainment with both coefficients zero.

Conversely if $t=c_1\ge t_*$ for a pair satisfying (1), then $m\ge\sqrt t>0.74$. We have $|d|\le y$ from $c_3\le0$, and $e\ge |z|$ from $c_5\ge0$ and (6). At the same supporting $p$, (5) gives
$$
 \sqrt t\le G(p)+s t=\sqrt{t_*}+s(t-t_*).
$$
Since $t\le1$ and $s<1/2$, this forces $t=t_*$.

## 4. The unrestricted comparison

For an exact linear mixture we have $\bar h=\bar c_1=I$ and $\bar c_3=\bar c_5=0$ by uniqueness of coefficients. Denote the sum on the left of (4) by $L$ and suppose $L\le1/200000$. Then $\bar m^2\ge I-\operatorname{Var}(m)$, so $\bar m>0.74$ and $\sqrt I-\bar m\le\operatorname{Var}(m)$. Also
$$
 \bar d^2\le \bar y^2+\operatorname{Var}(y)+\overline{R_3},\qquad
 \bar z^2\le \bar e^2+\operatorname{Var}(e)+\overline{R_5}.
$$
These follow by keeping only one orthogonal component on one side of each averaged equality. By (6) and factoring differences of squares,
$$
 \bar d+\bar y\ge-4(\operatorname{Var}(y)+\overline{R_3}),\qquad
 \bar e+\bar z\ge-10(\operatorname{Var}(e)+\overline{R_5}).
$$
For the second inequality only $\bar z<-\bar e$ needs consideration. Apply (5) at $p_0=(l_0,w_0,s_0)$ and average. We get
$$
 \sqrt I-G(p_0)-s_0 I\le1.4 L.
$$
But the upper check in Section 5 gives $G(p_0)+s_0 t_+<\sqrt{t_+}$ for $t_+=0.561872$. Thus the left side exceeds $0.49(I-t_+)\ge0.49\cdot0.000018$, larger than $1.4/200000$. This proves (4).

## 5. Rational certification of the root

The [standard-library checker](coupled12.py) uses integer and rational operations for every decision. We detail the inequalities to make the proof reproducible.

### Upper and lower affine estimates

Use the half-normal density $\gamma(x)=A\exp(-x^2/2)$ on $x\ge0$. At a fixed $x$ the rule (3) for parameter $p$ is specified by the threshold
$$
 T=(F_p(x)-2s)_+/M_p(x),\qquad
 U=\int_0^T\gamma(z)\,dz,\qquad V=\gamma(T).
$$
Then $U$ is the probability of the first alternative and $V$ is the expectation of $|Z|$ on the second. With these choices fixed, the conditional score evaluated at any other parameter $p'=(l',w',s')$ is
$$
 xU+l'(H_3(x)U+V)+w'(H_5(x)U+H_2(x)V)+s'(1-2U). \tag{7}
$$
For $p'=p$ this gives the exact integrand before multiplication by the density.

Use a grid on $[0,10]$ with spacing $1/N$, $N=2048$. The checker integrates (7) times $\gamma$ in two ways.

* For an upper bound at the center $p_0$, use the trapezoid sum at the grid vertices with their own optimal choices. At each fixed $|Z|$, interpolate the two density-weighted alternatives separately. The maximum of their interpolants is bounded by the interpolant of their maximum. Add the sum of the two interpolation errors.
* For a lower affine bound throughout $C$, choose a parameter $p$ and keep its midpoint threshold fixed throughout each cell. The midpoint sum of (7) gives an affine estimate after subtracting the error. This is a valid test against all $p'$ because the threshold choices are fixed. Outside the interval use the zero tests.

Both errors are bounded by $8/(8N^2)$ on the integration interval. Indeed on a cell of width $\Delta$ the integrated absolute interpolation error of a smooth function is at most $\Delta^2/8$ times the integral of its absolute second derivative, by the linear interpolation Green kernel. The same estimate for midpoint integration follows from Taylor expansion with integral remainder on both sides of the midpoint. In each case the total second derivative integral is bounded by adding the terms of $\gamma F,\gamma M$ and twice $|s|\gamma$, using $\mathbb E|Z|<1$. Since $(\gamma H_j)''=\sqrt{(j+1)(j+2)}\gamma H_{j+2}$ and the half-normal absolute mean of each normalized polynomial is at most one, the bound is
$$
 \sqrt6+0.37(\sqrt{20}+\sqrt2)+0.18(\sqrt{42}+\sqrt{12})+0.10\sqrt2<8 .
$$
The omitted upper tail is below $2\cdot10^{-11}$ by Cauchy–Schwarz, since the integrand before weighting has $L^2$ norm below three and $\mathbb P(|X|>10)\le A\exp(-50)/10$.

### Arithmetic errors

All scaled integers use $D=10^{44}$. The grid points and their squares are exact in these units. Integer square roots enclose the reciprocal square roots to $1/D$, and Machin's identity for $\pi$ with alternating arctangent bounds does the same for $A$. Thus the absolute errors in each $H_j$ used are at most $2\cdot10^5/D$ on the grid. Using $M>0.16$ and $|F|<10^4$ gives absolute error below $10^{-32}$ in a stored threshold, including integer division. Both $U,V$ are Lipschitz with constant one in that threshold.

For arguments $x\le10$, the routine for $\gamma$ uses the degree 24 exponential Taylor polynomial at $-x^2/128$ followed by six squarings. Before squaring the error is at most $1/25!+100/D$ by the alternating series and the nested recurrence with multipliers at most one. Both the exact and computed quantities stay between zero and one, so the absolute error after scaling by $A$ is below $10^{-21}$. For the series below we use the sharper relative bound $10^{-20}$ for $x\le9$. Before squaring the initial relative error is below $3(1/25!+100/D)$, and each squaring sends an error bound $r$ to $2r+r^2$ plus at most $10^{18}/D$ from rounding, since $\exp(-81/2)>10^{-18}$. This also covers final scaling with one further rounding allowance.

For $T<9$ evaluate
$$
 U=\gamma(T)\sum_{i\ge0}\frac{T^{2i+1}}{(2i+1)!!}
$$
by the positive recurrence, an identity obtained by differentiation. The tail after $i=160$ is at most $18(81/2)^{161}/161!<10^{-18}$. The initial relative error is multiplied by a total exact probability at most one. Rounding each term down adds at most $161\exp(81/2)/D$ in the sum, by comparing successive propagation factors to the exponential series. If a term rounds to zero the remaining integer recurrence is identically zero. For $T\ge9$, replacing $(U,V)$ by $(1,0)$ costs below $10^{-17}$ in each component by the Gaussian tail bound. Thus $10^{-16}$ suffices for the error of each component. All polynomials in (7) have absolute value below $2\cdot10^4$ here, the parameters have absolute value below one, and the interval has length ten. The accumulated arithmetic error is below $10^{-9}$, including density rounding and the trapezoid half weights.

### Decisions

The resulting common allowance is $1/3000000$. Write $U_0$ for the upper bound on $G(p_0)$ including that allowance and $t_-=0.561869$. The checker verifies $(U_0+s_0t_+)^2<t_+$. The affine lower test from the center, minimized on $C$ by subtracting the cube radius times the sum of absolute slopes after adding $s t_-$, gives a positive lower bound with square above $t_-$. This proves the endpoint signs in (2).

For the two faces in each coordinate direction, take lower tests at $p_0$ plus or minus the corresponding vector in the following list divided by $10^6$:
$$
 (2295,2098,-532),\quad(2098,5705,906),\quad(-1329,2265,2192).
$$
For each face, minimize its affine lower estimate plus $s t$ by fixing the face coordinate and minimizing each free coordinate separately. The result exceeds $U_0+s_0 t$ at both $t_-,t_+$. For intermediate $t$ the inequality follows by affinity in $t$ at every point of that face. This excludes boundary minima throughout the bracket and completes the certificate.
