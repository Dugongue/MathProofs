# Linearly many exceptional degrees in Fröberg's series

Let $k$ be an infinite field of any characteristic. Fix a real number $\kappa>0$.

**Theorem.** There is a positive integer $C=C(\kappa)$ with the following property for all integers $m\ge2$, $l\ge1$, $H=Cl$, all $H\le d\le\kappa(m-1)$ and all positive $a_1,\ldots,a_l$. Put

$$
R=k[x_1,\ldots,x_l,y_1,\ldots,y_m],\qquad
B=R/(x_1^{a_1},\ldots,x_l^{a_l}).
$$

For general forms $f_i$ of any finite list of degrees $d_i\ge d$, the maps

$$
\bigoplus_i B_{T-d_i}\longrightarrow B_T,\qquad (g_i)\longmapsto\sum_i f_i g_i
$$

have maximal rank simultaneously for $T\le2d-H$. The same holds with the pure powers replaced by general forms of the corresponding degrees. If at $T_0=2d-H$ we have $\sum_i\dim B_{T_0-d_i}\ge\dim B_{T_0}$, the entire Hilbert series after adjoining the $f_i$ is

$$
\left[\frac{\prod_j(1-z^{a_j})\prod_i(1-z^{d_i})}{(1-z)^{m+l}}\right]_+ .
$$

Truncation starts at the first nonpositive coefficient. Thus up to a small positive multiple of $d$ generators can have arbitrary degrees, including degrees far below the others. The dimension test is sufficient. In particular the theorem does not cover arbitrary lists extending past the first possible relations among the $f_i$.

**Powers and successive quotients.** Each exceptional generator can also be a prescribed positive power of a general form, independently of the others, with the corresponding total degree $a_j$. In the common degree case under the ambient count below, there is a single general tuple of $f_i$ for which adjoining any sequence of powers of the successive variables $x_1,\ldots,x_l$ gives maximal rank at every step, for all exponent choices simultaneously.

We prove this by extending the [filtered urn estimate](Layers.md) from an interval to a product of chains. All estimates below are uniform in the side lengths of that product.

## Graded layers

Let $\mathcal B=\prod_{\alpha=1}^l[0,a_\alpha-1]$ on integers. Use $|i|=\sum i_\alpha$ and order the box by total degree then lexicographically, writing $\prec$ for this total order and $\le$ for coordinatewise order. Set $N(j)=\binom{j+m-1}{m-1}$ for $j\ge0$ and zero otherwise. The layer indexed by $i$ in degree $e$ is $x^i S_{e-|i|}$ where $S=k[y_1,\ldots,y_m]$.

Fix an active degree $d'\in[d,T]$, $e=T-d'$ and $h=d'-e\ge H$. A functional $\lambda$ in $B_T^*$ induces a pairing on $B_e\times B_{d'}$. Put
$$
u_i=N(e-|i|),\quad v_b=N(T-|b|),\quad
U=\sum u_i,\quad V=\sum v_b,\quad M=V/U,\quad R_0=N(T)/N(e).
$$
Row and output indices always have positive respective weights. The ratios $N(T-s)/N(e-s)$ increase with $s\le e$ by cancellation, so $M\ge R_0$.

Stratify by the ranks of all restrictions of the pairing to tails of the two ordered lists of layers. Do this simultaneously for all active degrees. Let $k_i$ be the rank drop when the first row layer of the tail starting at $i$ is removed, with all columns retained. Write $z_i=k_i/u_i$. Then $0\le z_i\le1$ and $\sum k_i$ is the full pairing rank $q$. We claim that the affine stratum dimension is at most $Mq$. If $e=0$ this follows immediately since a nonzero functional has rank one. Assume $e>0$.

For each $b$ let $v_b c_b$ be the maximum dimension of possible components $\lambda_b$ on this stratum with all later components fixed. The stratum dimension is at most $\sum_b v_b c_b$ by successive fiber bounds. For a split $i+j=b$ put $s=|i|$, $E=e-s$, $D=d'-|j|$. Assume $i,j$ are valid row and column indices. The pairing on tails starting at $i,j$ depends only on $\lambda_b$ and later components. This follows from additivity of graded lex order, with products outside the box zero. Only the first pair of layers sees $\lambda_b$.

Project the two kernels of this restricted pairing onto the first layers to obtain subspaces $A\subset S_E$, $C\subset S_D$. As in [the one-variable filtration](Strong.md), tangent variations of $\lambda_b$ annihilate $AC$ by the bordered minors. Indeed one can bound the fiber inside the locally closed locus of the given restricted rank. The codimension of $A$ is the first row rank drop with these columns, at most $k_i$ since restricting columns takes quotients of row images. The codimension of $C$ is at most the restricted rank, hence at most $\sum_{t\succeq i}k_t$.

Put $\alpha=\kappa/(1+\kappa)$ and $\beta=2\kappa/(1+2\kappa)$. Consecutive ratios $N(j-1)/N(j)$ are bounded by $\alpha$ through $d$ and by $\beta$ through $2d$. Choose $0<\sigma<1$ small as specified below and put $L_s=L+\lfloor\sigma s\rfloor$ for a large fixed integer $L$. A split is eligible when
$$
0\le s\le e,\quad i\le b,\qquad D-E=h+2s-|b|\ge L_s .
$$

For every eligible split, uniformly in $i,b$,
$$
\frac{2\sum_{t\succeq i}u_t}{N(D)}
\le 2\beta^{L_s}\sum_{j\ge0}\binom{s+j+l-1}{l-1}\alpha^j
\le C_1(1+s)^{l-1}\beta^{L_s}.
$$
The last quantity is below any chosen $\epsilon>0$ by taking $L$ large enough, as well as below $m/(m+E)$. Apply the two-split calculation in [Layers](Layers.md) to $A$ shrunk to codimension $k_i$ and to $C$. With $\eta=m/(m+E)$ and $y=\operatorname{codim}C/N(D)$ this gives
$$
 c_b\le z_i-\eta z_i(1-z_i)+2y(1-z_i)
 \le z_i+\frac{2}{N(D)}\sum_{t\succ i}u_t(z_t-z_i)_+ . \tag{1}
$$
For $E=0$ the same bound follows directly. If $z_i=1$ it is automatic and if $z_i=0$ the first kernel projects onto all constants, giving $c_b\le y$.

Eligibility at total degree $s$ is equivalent to $s\le\min(e,|b|)$ and $|b|\le h+2s-L_s$. Every such degree is realized by a divisor of $x^b$. The upper bound on $|b|$ increases with $s$. Hence for $H>L$ an output has no eligible split only when $|b|>T-L_e$. In this case $|b|\ge e$ and one can still split at $s=e$, since $h\ge H$ and $\lfloor\sigma e\rfloor\le e$. If all rank drops at $s=e$ vanish then all those row layers pair to zero, which forces $\lambda_b=0$ by this split.

## Integrating indicators

Choose $i_b$ minimizing $z_i$ among eligible splits when they exist. For $0\le y<1$ let $A_y=\{i:z_i>y\}$. (This $y$ now denotes a threshold.) For an eligible output use the cost
$$
g_b(y)=\mathbf1_{i_b\in A_y}
+\mathbf1_{i_b\notin A_y}\frac{2}{N(D)}
 \sum_{t\succ i_b,\ t\in A_y}u_t
$$
with $D$ from the chosen split. For an output without eligible splits use the indicator that some row of degree $e$ belongs to $A_y$. Those rows have weights one, so their $z$ values are zero or one. Thus in every case $c_b\le\int_0^1 g_b(y)\,dy$. We show at each threshold
$$
\sum_b v_b g_b(y)\le M\sum_{i\in A_y}u_i . \tag{2}
$$

Write $c_j'$ for the number of box indices of total degree $j$. We have $c_{s+j}'\le c_s'\binom{j+l-1}{l-1}$ whenever $s$ is in the support, by splitting a vector into degrees $s,j$.

### When the zero index belongs to the high set

Use probability distributions on total degrees
$$
\mu_s=c_s'N(e-s)/U,\qquad \nu_s=c_s'N(T-s)/V.
$$
If there is no positive row degree, the right side of (2) is $V$ and the assertion follows from $g_b\le1$. Otherwise for every $p\ge1$ with $\mu_p>0$,
$$
\mu([p,\infty))\le(1-\delta)\nu([p,\infty))
$$
for a constant $\delta>0$ depending only on $\kappa,l$. Indeed $\mu_s/\nu_s$ decreases so the largest tail ratio occurs at one.

The ratio at one is at most $\mu_1/\nu_1$ for the single atom. Subtracting the tail ratio from one therefore gives at least
$$
\mu_0\left(1-\frac{e(T+m-1)}{T(e+m-1)}\right)
\ge (1-\alpha)^l/(2(1+\kappa))=: \delta
$$
using $T\ge2e$ and the binomial series bound on $U/N(e)$.

For $s$ in the row support let $b_s$ be the fraction of rows at $s$ outside $A_y$, with $b_0=0$. A uniform point of the box at total degree $j$ admits a random divisor uniform at any lower degree $s$. Here is a proof. The rank numbers of a product of chains are log-concave with interval support by convolution. Indeed the Toeplitz matrix $(a_{j-i})$ of any such sequence has nonnegative two-row minors by decreasing successive ratios. Convolution corresponds to matrix multiplication, so Cauchy–Binet proves the claim starting from interval indicators. To couple neighboring ranks, the first coordinate at rank $s$ has weights proportional to $c_{s-i}''$ on its allowed interval $0\le i\le b$, where $c''$ counts the remaining coordinates. At rank $s+1$ the likelihood ratio increases with $i$ and both support endpoints weakly increase, so the new coordinate is stochastically larger by single crossing. It is also stochastically at most the old coordinate plus one since those weights are identical on the overlap and restricted to $[0,b]$ instead of $[1,b+1]$. Common quantiles couple them with difference zero or one. The remaining sums then differ by zero or one, allowing induction on the number of coordinates. The one-coordinate case is immediate. Compose the couplings.

At output degree $j$, the fraction having an eligible divisor outside $A_y$ is consequently at least the maximum of $b_s$ over eligible degrees (zero for an empty list). Such outputs cost at most $\epsilon$. To integrate this maximum take any $0\le z<1$ and let $p$ be the first rank with $b_p>z$, ignoring empty tests. Then $p\ge1$ and every output rank from $p$ through $h+2p-L_p$ has maximum above $z$. Its total probability over these ranks is at least
$$
\nu([p,\infty))\left(1-\sum_{j>H-L}\binom{j+l-1}{l-1}\beta^j\right)
$$
because $h+p-L_p\ge H-L$ and $\nu_{p+j}/\nu_p\le\binom{j+l-1}{l-1}\beta^j$. Choose $\epsilon<\delta/3$ and $H-L$ large enough that the tail sum is below $\delta/3$. Multiplying by $1-\epsilon$ then gives at least $\mu([p,\infty))$. Integration over $z$ proves that the expected saving from unit cost is at least $\sum_s\mu_s b_s$, which is (2).

### When the zero index is outside the high set

For eligible outputs the coefficient of any $u_t$ in the second term of the total cost is at most
$$
 2\sum_{b\text{ eligible}}\frac{N(T-|b|)}{N(D_b)}
$$
where $D_b=d'-|b|+|i_b|$. For $|b|\le h-L$ the denominator is at least $N(e+L)$, giving a bound $2(1-\beta)^{-l}\beta^L R_0$ on this part.

For $|b|=h-L+j$ with $j>0$, we have $s=|i_b|\ge j/2$. Put $w=e-s$. Then
$$
\frac{N(T-|b|)}{N(D_b)}\le Q(w)=\frac{N(2w+L)}{N(w+L)}
\le\theta^s Q(e),\qquad \theta=1-(1+2\kappa)^{-2}.
$$
The first inequality uses $D_b\ge w+L$. The second follows from the ratio calculation for $Q$ in [Layers](Layers.md), since $e+L\le d$. Also $Q(e)\le R_0\beta^{h-L}\beta^L$. Summing over $j$ gives a bound $C_2\beta^L R_0$ since
$$
\sup_{u\ge0,\ u\text{ integer}}
 \beta^u\sum_{j\ge1}\binom{u+j+l-1}{l-1}\theta^{j/2}<\infty .
$$
Thus choosing $L$ large makes the combined second-term coefficient at most $R_0/3$.

For the first term, let $s$ be the least eligible total degree for an output of degree $j$. To contribute, all eligible divisors must be high, so $s\ge1$ and
$$
h+2s-1-L_s\le j\le h+2s-L_s .
$$
The lower inequality follows from failure at $s-1$ and $L_{s-1}\le L_s$. By the uniform divisor coupling the fraction contributing is at most the high fraction at $s$. Thus, writing $w=e-s$, the coefficient per high row weight at $s$ is at most
$$
 2\binom{h-L+s+l}{l-1}\frac{N(2w+1+L_s)}{N(w)}. \tag{3}
$$

## Geometric decay with variable padding

We justify the choice of $\sigma$ and bound (3). Set $F(w)=N(2w+L+1)/N(w)$ and $F_0(w)=N(2w)/N(w)$. For $1\le w\le e$,
$$
\frac{F_0(w-1)}{F_0(w)}
=\frac{2w(2w-1)(w+m-1)}{(2w+m-1)(2w+m-2)w}
\le \frac{4w(w+m-1)}{(2w+m-1)^2}
\le \min(\theta,C_3e/(m-1))
$$
with $C_3=4(1+\kappa)$. Replacing $F_0$ by $F$ increases each ratio by a factor at most $(1+(L+1)/w)^2$ by the same formula with the two numerator and two denominator factors involving $2w$ shifted by $L+1$. Multiplying over $w=e-s+1,\ldots,e$ costs at most $\binom{s+L+1}{L+1}^2$ since the factors are decreasing.

Write $x=e/(m-1)$, $s=e-w$ and $u=\lfloor\sigma s\rfloor$. Raising the numerator argument by $u$ costs at most
$$
\frac{N(2w+L+1+u)}{N(2w+L+1)}
\le\left(\frac{6(1+1/x)}{\sigma}\right)^{\sigma s}.
$$
For $s\le e/2$ this follows from the consecutive factors bounded by $1+1/x$. Otherwise the quotient is at most $N(u)$ by monomial factorization. For $u>0$ use $\binom{m-1+u}{u}\le(\mathrm e(1+(m-1)/u))^u$, increasing as a function of $u$ on the right, and $\sigma s>\sigma e/2$. The case $u=0$ is immediate.

Choose $\sigma$ sufficiently small that
$$
\sup_{0<x\le\kappa}\min(\theta,C_3 x)
  (6(1+1/x)/\sigma)^\sigma\le\theta_1<1.
$$
Indeed on $x\le\theta/C_3$ the expression increases and on $x\ge\theta/C_3$ it decreases, and the value at their junction tends to $\theta$ as $\sigma\downarrow0$. Consequently
$$
\frac{N(2w+1+L_s)}{N(w)}\le \binom{s+L+1}{L+1}^2\theta_1^s F(e)
 \le \binom{s+L+1}{L+1}^2\theta_1^s\beta^{h-L-1} R_0. \tag{4}
$$
The last inequality in (4) uses $h\ge H>L$.

Now (3) is at most $R_0/3$ for $H-L$ sufficiently large by exponential decay in both $h-L$ and $s$. Outputs without eligible splits have total weight at most
$$
 \binom{T+l}{l} N(L_e+1).
$$
They cost nothing unless at least one degree-$e$ row is high. In that event the high row mass is at least one. Apply (4) with $s=e$, $w=0$. Since $T=2e+h$, the displayed bound is also at most $R_0/3$ for $H-L$ sufficiently large. Together these estimates give (2) since $M\ge R_0$.


## Uniform choice of constants

All these choices allow $H=C l$. To see this explicitly use
$$
\binom{p+q}{q}\le (1+\rho)^p(1+1/\rho)^q
$$
for every $\rho>0$ by the binomial theorem. Choose $\sigma$ first as above. Take $\epsilon=\delta/4$, so its reciprocal is at most exponential in $l$. In the eligibility bound before (1), apply the last binomial estimate with $p=s+j$, $q=l-1$ and $\rho$ so small that $(1+\rho)\alpha<1$ and $(1+\rho)\beta^\sigma<1$. The bound becomes $O_\kappa(1)^l\beta^L$. In the second-term estimate apply it with $p=h-L+j$ and $(1+\rho)\max(\beta,\sqrt\theta)<1$ to get the same type of bound relative to $R_0$. Thus $L=A l$ with a sufficiently large integer $A$ depending only on $\kappa$ suffices.

For (3) and the bound on outputs without eligible splits, after (4) the binomial factors are at most
$$
 2\binom{h+2s+l}{l}\binom{s+L+1}{L+1}^2
$$
(using $s=e$ in the latter case). Take $(1+\rho)^4\theta_1<1$ and $(1+\rho)\beta<1$. After multiplying by $\theta_1^s\beta^{h-L-1}$ we obtain a bound $K^l\gamma^h$ for constants $K$ and $\gamma<1$ depending only on $\kappa$. The same binomial estimate and geometric summation give $K^l\gamma^H$ for the tail sum in the first case, increasing $K,\gamma$ if needed. Take $C>A$ large enough that these bounds are at most $\delta/4$ for $h\ge H=Cl$.

## Incidence and consequences

Integration of (2) gives the asserted bound $Mq$ for every active degree. Work over the algebraic closure. For any nonzero stratum of affine dimension $cV$, each active rank is therefore at least $c\dim B_{T-d_i}$. The strata are conical. Over the projectivized stratum the incidence of tuples such that the functional kills all products $f_i B_{T-d_i}$ has dimension at most
$$
a-1+c\left(V-\sum_i\dim B_{T-d_i}\right)
$$
where $a$ is tuple space dimension, by independent linear constraints on the forms. If the sum is at least $V$, no such functional exists generically. Otherwise $c\le1$ gives generic projective fiber dimension at most $V-1-\sum_i\dim B_{T-d_i}$ by the fiber dimension theorem, giving injectivity. There are only finitely many strata and degrees to intersect, and infinite fields have dense rational points in affine space. Replacing the powers by general forms works by openness of maximal rank over the regular sequence locus, where graded dimensions are constant. Through $T_0$ there are no pair terms among the $f_i$ in the series expansion, and once a graded piece vanishes all subsequent ones vanish. This proves the theorem.

For common degree $d$ it suffices to take
$$
r\ge\frac{\dim R_{2d-H}}{\dim R_{d-H}}.
$$
Indeed $\dim B_j/\dim R_j$ decreases weakly with $j$ by the uniform divisor coupling applied to the ambient exponent vectors (cap every coordinate at $2d$), since the allowed monomials form a downset. For fixed $l$, when $d/(m-1)$ tends to a positive constant, the displayed threshold is within a constant factor of $\dim R_{2d}/\dim R_d$. For instance at $d=m-1$ this is of order $(27/16)^m$ by Stirling's formula.

Under this same sufficient count, omit the last power from the ideal. Then $x_l$ is a strong Lefschetz element on the resulting quotient. Indeed the base before adjoining the $f_i$ has $x_l$ regular. Its dimensions $P_j$ become $P_j-P_{j-b}$ after imposing $x_l^b$. Apply the theorem both without that relation (take $a_l>T_0$) and with it, for $1\le b\le T_0$. If $D_j=P_j-rP_{j-d}$, the unpowered quotient has dimensions $(D_j)_+$ through $T_0$, and the cokernel of multiplication by $x_l^b$ has dimension $(D_j-D_{j-b})_+$ there, with negative indices zero. Whenever $D_{j-b}<0$, the target is already zero. Otherwise the formula gives maximal rank directly. Higher targets vanish. All assertions hold simultaneously by finite intersection of open sets.

The same argument works at each step after imposing any powers of the preceding variables. Set unused exponents above $T_0$ and intersect the finitely many opens for exponents between $1$ and $T_0+1$, since larger powers have no effect. For powers of general forms with fixed base degrees, specialize the bases to the corresponding pure powers of distinct variables. The same openness argument on the regular sequence locus proves the assertion, including maximal rank at each successive quotient under the ambient count.
