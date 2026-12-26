# Strong Lefschetz maps and prescribed hypersurfaces at proportional degrees

Let $R$ be a polynomial ring in $n=m+1\ge3$ variables over any infinite field. Put $P(j)=\binom{j+m}{m}$ and $N(j)=\binom{j+m-1}{m-1}$ for $j\ge0$, and zero otherwise. Let $f_i$ be general forms of arbitrary degrees $d_i\ge d\ge1$ and $A=R/(f_i)$. Fix any nonzero homogeneous form $G$ of positive degree $a$ before choosing the tuple. Write $B=R/(G)$ and $B(j)=P(j)-P(j-a)$.

**Theorem.** Suppose $d/(n-1)$ tends to a fixed $\kappa\in(0,\infty)$ as $n$ grows. There is an integer $H$ depending only on $\kappa$ such that for all sufficiently large $n$ and every $T\le2d-H$ the map

$$
\bigoplus_i B_{T-d_i}\longrightarrow B_T,\qquad (g_i)\longmapsto\sum_i f_i g_i
$$

has maximal rank. This holds simultaneously for any prescribed finite list of forms $G$, separately on each hypersurface. Neither the degrees of these forms nor the number or degrees of the generators require any further bound.

Multiplication by each prescribed $G$ from $A_{T-a}$ to $A_T$ has maximal rank in this interval. If $\sum_i B(2d-H-d_i)\ge B(2d-H)$, then $A/GA$ has the full Hilbert series

$$
\left[\frac{(1-z^a)\prod_i(1-z^{d_i})}{(1-z)^n}\right]_+,
$$

where truncation begins at the first nonpositive coefficient. The **strong Lefschetz property** of $A$ in common degree follows for

$$
r\ge \left\lceil P(2d-H)/P(d-H)\right\rceil.
$$

This sufficient count is $O_\kappa(P(2d)/P(d))$, exponentially smaller than $2^{n-1}$ in this regime.

## A finite test

For integers $1\le L\le H\le d$ put $w_*=d-H$ and define

$$
F=\max_{0\le w\le w_*}\frac{P(2w+L+1)}{N(w)},\qquad
J=2\sum_{E=1}^{w_*}\sum_{D=E+L}^{2d}\frac{N(E+D)}{N(D)}.
$$

All conclusions about ranks and series above hold in finite dimensions provided

$$
2(1+d/m)^2\left(\frac{d}{d+m-1}\right)^L\le1,
\qquad F+J\le\frac{N(2d-H)}{N(d-H)}. \tag{1}
$$

We combine the [Pólya urn argument](Urn.md) with the [filtered pairing construction](Strong.md). The two kernels after reduction modulo one variable can have different codimensions. We bound the cost of that difference using only indices beyond the first layer below a given threshold.

## Projected kernels

Work first over the algebraic closure with $G=x^a$ for one variable $x$, writing $R=S[x]$. Allow $a>T$ by using $a=T+1$ in all computations up to $T$. Take $d\le T\le2d-H$. For one active generator of degree $d'\le T$ set $e=T-d'$ and $h=d'-e\ge H$. For $\lambda\in B_T^*$ write $\lambda_b$ for its restriction to $x^b S_{T-b}$, $0\le b<a$. Stratify by all multiplication pairing ranks $p_{ij}$ on $x^iR_{e-i}\times x^jR_{d'-j}$ under $\lambda$, for all active generators simultaneously. Put

$$
I=\min(e,a-1),\quad k_i=p_{i0}-p_{i+1,0},\quad
u_i=N(e-i),\quad z_i=k_i/u_i,\quad v_b=N(T-b)
$$

for $0\le i\le I$, using rank zero for an empty row space. Then $0\le z_i\le1$ and $\sum k_i=p_{00}$.

With components above $b$ fixed, bound the dimension of possible $\lambda_b$ by $v_b c_b$, taking $c_b$ to be the supremum of these fiber dimensions divided by $v_b$ over the fixed stratum. Use any index in the interval

$$
J_b=\{0\le i\le\min(e,b): \ h+2i-b\ge L\text{ or } i=e\}.
$$

The upper endpoint $\min(e,b)$ is eligible since $h\ge L$. Set $j=b-i$, $E=e-i$, $D=d'-j$. These are nonnegative, and $D-E\ge L$ unless $E=0$.

The pairing for $p_{ij}$ depends only on components at and above $b$. Reduce its two kernels in $R_E,R_D$ modulo $x$ to subspaces $U,V$ of $S_E,S_D$. As in [the layer proof](Strong.md), the tangent variation annihilates $UV$ by differentiating bordered minors. Hence $c_b$ is bounded by the relative codimension of $UV$ using any uniform upper bound valid on the stratum. Restriction of columns can only decrease the contribution of a row layer modulo the remaining row space. Thus

$$
\operatorname{codim}U=p_{ij}-p_{i+1,j}\le k_i,\qquad
\operatorname{codim}V\le p_{ij}\le p_{i0}=\sum_{t=i}^I k_t.
$$

If $i=e$ then $c_b\le z_e$, since either $k_e=1$ or the pairing vanishes and both kernels are full. For $i<e$ put $y=\operatorname{codim}V/N(D)$ and replace $U$ by a subspace of codimension $k_i$. The two-split estimate of [the urn proof](Urn.md) gives, with $\eta=m/(m+E)$,

$$
c_b\le z_i-\eta z_i(1-z_i)+2y(1-z_i).
$$

Indeed after simultaneous compression, a uniform simplex draw followed by blocks of $E,E,D-E$ samples gives two success events of probability at least $(1-z_i)(1-y)$ each, with intersection probability at most $(1-z_i)^2+(1-\eta)z_i(1-z_i)$. This calculation uses no equality between the two codimensions.

Since $E+L\le d$ we have $N(E)/N(D)\le(d/(d+m-1))^L$. As $P(E)=(1+E/m)N(E)$, (1) implies $2P(E)/N(D)\le\eta$. Consequently

$$
2y\le \eta z_i+\frac{2}{N(D)}\sum_{t>i}u_t(z_t-z_i)_+,
\qquad
c_b\le z_i+\frac{2}{N(D)}\sum_{t>i}u_t(z_t-z_i)_+. \tag{2}
$$

## Summing without losing the dimension threshold

Write $U_*=\sum_i u_i=B(e)$, $V_*=\sum_b v_b=B(T)$ and $M=V_*/U_*$. Since $v_i/u_i=N(T-i)/N(e-i)$ increases with $i$ by the product formula, we have

$$
 M\ge N(T)/N(e)\ge N(2d-H)/N(d-H)\ge F+J .
$$

The middle inequality follows from $d'\ge d$, $e\le d-H$ and monotonicity of $N(e+d)/N(e)$ in $e$.

For each $b$ choose $i_b$ minimizing $z_i$ over $J_b$. We claim $\sum_b v_b c_b\le M\sum_i u_i z_i$. Integrate the right sides of (2) using thresholds $s\in[0,1]$, with the extra sum omitted at $i_b=e$. Put $A_s=\{t:z_t>s\}$. The first term charges $v_b$ exactly when $J_b\subseteq A_s$. Separate the components of $A_s$ into maximal consecutive intervals.

* For the component starting at zero, if present, this charge is at most $M$ times its $u$-mass. For a proper prefix ending at $q<I$ only $b\le q$ contribute. The increasing ratios above give the assertion, and for the full interval it follows by definition.
* For each other component starting at $p>0$, any contributing interval has $p-1$ ineligible although $p-1<\min(e,b)$. Thus $T-b\le2(e-p)+L+1$. Its total charge over all such $b$ is at most $P(2(e-p)+L+1)\le F u_p$.
* Each positive part in (2) charges $u_t$ only for $z_{i_b}\le s<z_t$. Thus $t$ belongs to a component other than the prefix, since $i_b<t$ is missing. The total coefficient charged to this $u_t$ is at most $J$. Indeed $2v_b/N(D)=2N(E+D)/N(D)$ and the pairs $(E,D)$ for these $b$ are distinct since $E+D=T-b$. They are included in the defining sum for $J$.

Combining the three estimates and integrating proves the claim. The dimension of the affine stratum is at most the sum of the successive fiber bounds, hence at most $M p_{00}$.

## Incidence

Let $q_i$ be the full pairing ranks for the active generators, $U_i=B(T-d_i)$, and let $c$ be the dimension of the nonzero affine stratum divided by $B(T)$. The argument gives $q_i\ge cU_i$ for every active index. Holding a projective annihilator fixed imposes $\sum_i q_i$ independent linear conditions on the tuple. With tuple space dimension $a_0$, the incidence dimension on the stratum is at most

$$
 a_0-1+c\left(B(T)-\sum_i U_i\right).
$$

If the parenthesis is nonpositive this excludes a general projective annihilator. If positive, $c\le1$ and the fiber dimension theorem bounds the general projective annihilator dimension by $B(T)-\sum_i U_i-1$, proving injectivity. There are finitely many strata. Degrees below $d$ are automatic.

For arbitrary $G$ choose coordinates and scale so the coefficient of $x^a$ is one, then scale all other variables by a common parameter tending to zero. The special fiber is $x^a$. Maximal rank modulo $G$ is open by adjoining columns of multiples of $G$ to the ordinary multiplication matrix, since the rank of those extra columns is constant. Every nonzero parameter is equivalent by a coordinate change. Thus the required open is nonempty. The finitely many opens intersect and have points over the infinite ground field.

Surjectivity modulo $G$ gives $(A/GA)_T=0$. In the injective case, any equality $Gg=\sum_i f_i g_i$ in degree $T$ forces each $g_i$ divisible by $G$, giving injectivity on $A$ by cancellation. Through the tested interval the untruncated coefficients for the hypersurface quotient are $B(T)-\sum_i B(T-d_i)$ because $T<2d$. Vanishing persists, giving the stated full series. Taking $a>2d$ gives ordinary maximal rank, so the stated count forces $A_{2d-H}=0$ in common degree. Taking the finitely many relevant powers of a fixed linear form proves strong Lefschetz.


## Uniform explicit padding

In fact one choice works for all $d\le\kappa(m-1)$, with fixed $\kappa>0$, including when $d/m$ tends to zero. Put

$$
a_0'=\frac{\kappa}{1+\kappa},\qquad b_0=\frac{2\kappa}{1+2\kappa},\qquad
\theta=1-\frac{1}{(1+2\kappa)^2}.
$$

Choose integers $H>L\ge1$ satisfying

$$
2(1+\kappa)^2(a_0')^L\le1,\qquad
(1+2\kappa)b_0^{H-L-1}
+\left(2(1+2\kappa)+\frac4{1-\theta}\right)(a_0')^L\le1. \tag{3}
$$

These exist by first choosing $L$ and then $H$. For $m>2(L+1)+L(L+1)$ and $d\ge H$ the theorem holds with this padding. For $d<H$ the interval assertion is automatic since $2d-H<d$. The following argument proves the rank comparison directly, without requiring the second test of (1).

Fix an active degree $d'$ and $T$ as before, and set $R_0=N(T)/N(e)$. The first inequality of (1) holds. For the nonprefix components in the threshold argument, $w=e-p$ satisfies $0\le w< e$. The ratio $N(2w+L+1)/N(w)$ increases with $w$, since the step from $w-1$ to $w$ is nonincreasing exactly when $w(m-2(L+1))\le L(L+1)$ by cancellation. Thus
$$
\frac{P(2w+L+1)}{N(w)}
\le (1+2\kappa)\frac{N(2e+L+1)}{N(e)}
\le (1+2\kappa)b_0^{H-L-1}R_0 .
$$
Here $N(t-1)/N(t)\le b_0$ for $1\le t\le2d$.

For the extra charge use only the selected pair at each $b$ with $i_b<e$. If $b\le h-L$, then $D=d'-b+i_b\ge e+L$, so the combined coefficient is at most
$$
 2P(T)/N(e+L)\le 2(1+2\kappa)(a_0')^L R_0.
$$
For $b>h-L$ the smallest eligible index is $i=\min(e,\lceil(b-h+L)/2\rceil)$. If this equals $e$ there is no extra term. Otherwise replacing $i_b$ by $i$ can only increase $v_b/N(D)$. For each such $i$ there are at most two values of $b$, and the resulting ratio is at most
$$
Q(w)=N(2w+L)/N(w+L),\qquad w=e-i,
$$
since $N(w+j)/N(j)$ decreases with $j$, and $j$ here is $w+L$ or $w+L+1$. With $D'=w+L\le d$ and $l=m-1$,
$$
\frac{Q(w-1)}{Q(w)}
=\frac{(w+D')(w+D'-1)(D'+l)}{(w+D'+l)(w+D'+l-1)D'}
\le 1-\frac{l^2}{(2D'+l)^2}\le\theta
$$
for $w\ge1$, using $w\le D'$. The remaining coefficient is bounded by $4Q(e)/(1-\theta)\le4(a_0')^L R_0/(1-\theta)$. By (3) the nonprefix component bound and both extra charges together cost at most $R_0\le M$ per unit of nonprefix mass. The prefix argument is unchanged. This completes the uniform proof.

When $d/m\to\kappa>0$, bounded shifts change the sufficient count by bounded factors. The exponential comparison follows by Stirling's formula as in [the proportional estimate](Urn.md).


For a sequence with $d/m$ tending to a positive constant, use (3) with any strictly larger fixed constant, since eventually $d\ge H$ and $d/(m-1)$ is below that larger constant.
