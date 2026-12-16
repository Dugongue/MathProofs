# Joint switching and a composite count with cancellation of the exceptional term

Use the **second row** of the [signed sieve](Prior_Signed.md), with
$$
a=0.095,\qquad b=0.35,\qquad \theta=0.499,\qquad \sigma=0.375.
$$
The first and second divisor weights, and hence $A,B$, stay fixed throughout. The new cutoff $u$ below affects an ordinary upper sieve only. We keep track of composite summands accepted by one switch but rejected by the other.

**Pointwise criteria.** For every sufficiently large even $X/2<n\le X$, either of the following conditions suffices for a prime pair in $I=[X/8,5X/8]$.

* $2A-B<0.060M+2(N_3(t)+N_5(t))$, with $t=\sigma/2$.
* Either row of this table holds, using just the two composite counts indicated.

| $u$ | Upper bound on $A$ | Lower bound on $N_2(u)+N_3(u)$ |
|---:|---:|---:|
| $0.15$ | $0.15M$ | $1.73JM$ |
| $0.1175$ | $0.23M$ | $2.68JM$ |

The first criterion retains the same signed sums as before and adds a nonnegative correction. Each row in the table gives a separate sufficient condition. The table trades a larger allowance for $A$ against an explicit composite count. It does not subsume every case of the [previous unsigned bound](Prior_Switched.md).

**Typical composite supply.** Both lower bounds in the last column hold simultaneously, unconditionally, except at
$$
O\big(X\exp(-c(\log X)^{1/3})\big)
$$
targets for some absolute $c>0$. **No progression is removed** for a possible real zero. We achieve this by combining counts with opposite exceptional terms. The exceptional-set estimate makes no assertion about the last column at an individual omitted target, and the upper bounds in the middle column remain separate requirements.

## 1. A common switching set

Write $L=\log X$, $H=|I\cap(n-I)|$, $M=\mathfrak S(n)H/L^2$ with the Goldbach singular series of the signed sieve. Let $R$ count ordered prime pairs in $I$. All switching counts are on the same set of pairs $j+m=n$, $j,m\in I$, where
$$
m=p_1p_2p_3,\qquad X^a\le p_1\le X^b<p_2<p_3
$$
with prime factors. Write $U$ for the count with $j$ prime and $N_k(v)$ for the count with $j$ a product of $k$ primes each at least $X^v$, allowing repetitions. Define
$$
J=\int_a^{1-2b}\frac{\log((1-b-s)/b)}{s(1-s)}\,ds.
$$
Denote by $V$ the first-side constant in equation (4) of the signed sieve. For a sufficiently fine fixed mesh that proof gives
$$
R\ge (V-\varepsilon)M-A/2-U/2 \tag{1}
$$
for all sufficiently large targets, with any preassigned small $\varepsilon>0$.

Call $j$ $v$-rough when each prime factor is at least $X^v$. The two indicators on the switching set are
$$
s=\mathbf1_{j\ t\text{-rough}}\mathbf1_{\Omega(j)\ \mathrm{odd}},\qquad
v=\mathbf1_{j\ u\text{-rough}}\mathbf1_{\Omega(j)\notin\{2,3\}},
\qquad t=0.1875 .
$$
Both retain every prime. Set $S=\sum s$, $T=\sum v$, $\Delta=\sum|s-v|$. Then
$$
U\le (S+T-\Delta)/2,\qquad
\Delta=N_3(t)+\sum_{k\ge4}N_k(u)-N_5(t).
$$
Indeed $s=1$ allows only one, three or five factors, and the intersection consists precisely of primes and the five-factor terms at $t$. This is the pointwise intersection identity from the finite engine. In particular, if $S_*,T_*$ are upper bounds on $S,T$, then
$$
R\ge (V-\varepsilon)M-A/2
-\frac14\min\{2S_*,2T_*,S_*+T_*-\Delta\}. \tag{2}
$$
The last option gains $(\Delta-|S_*-T_*|)/4$ over the better separate option whenever this difference is positive. Any lower bound on $\Delta$ suffices for that option.

The signed upper sieve in Section 3 of the signed argument applies to the entire sifted odd population, so
$$
S\le S_*=(J/\sigma+\varepsilon)M-B/2.
$$
The ordinary upper sieve in the [unsigned switching argument](Prior_Switched.md) gives
$$
T\le T_*=(G(u)J+\varepsilon)M-N_2(u)-N_3(u),
\quad
G(u)=\frac2\theta\left(1+\int_2^{\theta/u-1}\frac{\log(w-1)}w\,dw\right).
$$
Indeed in both applications the same triple population has the required ordinary distribution through $X^\theta$ and hence through $X^\sigma$. Omitting sieve primes dividing $n$ can only increase the upper counts. For both $u$ we have $3<\theta/u<5$, the displayed branch of the [linear upper sieve](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3). Subtracting $N_2(u)+N_3(u)$ removes disjoint subsets of genuine survivors.

We may also use the exact equality $U=S-N_3(t)-N_5(t)$. In (1) it gives
$$
R\ge 0.015 M-A/2+B/4+\tfrac12(N_3(t)+N_5(t)),
$$
using the original numerical margin with the same mesh tolerance. In particular this improvement needs no assumption about the sign of $B$. For the two table rows write $d$ for the required multiplier of $JM$. The [rational checks](Prior_Programs.md) give, in order,
$$
2V-(G(u)-d)J>0.1514,\qquad 2V-(G(u)-d)J>0.2341.
$$
Substitution of $T_*$ into (1) proves the table after making $\varepsilon$ sufficiently small. All uses of the first-side bound are compatible with a single fixed choice of fine mesh.

## 2. Canceling a possible exceptional term before estimating the error

Put
$$
C_2=\log((1-u)/u),\qquad
C_3=\frac13\int_u^{1-2u}\frac{\log((1-u-s)/u)}{s(1-s)}\,ds,\qquad
Z(n)=\frac{C_3}{C_2}N_2(u)+N_3(u).
$$
For each listed $u$ we have $0<C_3<C_2$ and $2C_3>d$. We prove
$$
Z(n)=(2C_3+o(1))JM \tag{3}
$$
outside the stated exceptional set. Since $Z\le N_2+N_3$, this suffices. The weights in (3) depend on $u$ only. They are chosen by the continuous volumes of the two factor regions.

Write $e(x)=e^{2\pi i x}$. Let $F$ be the exponential sum of the specified triple population on $I$, and $D_k$ that of the $k$-factor population in the first switched position at cutoff $u$. Write $D=(C_3/C_2)D_2+D_3$. The desired count is the coefficient at $n$ of $FD$. For the proof we can use ordered prime factors for $D_k$, dividing by $k!$, and count both orders of the large primes for $F$, dividing by 2. Repeated factors in these replacements affect $O(X^{1-\min(a,u)})$ integers by summing $X/p^2$ over the possible repeated prime. Since coefficients are bounded, the resulting error per target is negligible.

Use $Q=\exp(L^{1/3})$ and the disjoint arcs $\alpha=h/q+\gamma$, $(h,q)=1$, $q\le Q$, $|\gamma|\le Q/X$. Outside these arcs the [bilinear bound in Section 1](Prior_Arcs.md) gives $|F|\ll XL^6/\sqrt Q$. It applies since the arcs used here include the arcs of radius $Q/(qX)$. Also $\int |D|^2\ll X$ by Parseval. Thus the squared minor-arc coefficients sum to $O(X^3L^{12}/Q)$. Apart from $O(XL^{18}/Q)$ targets their magnitudes are at most $X/L^3$.

On the arcs use the [character expansion and prime estimate](Prior_First.md) with the possible primitive exceptional character $\chi$ of conductor $r\le Q$ and real zero $\beta>1-c_0/\sqrt L$. All factors have size at least $X^{\min(a,u)}$ and are units. The [classical prime estimate with exceptional term](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) applies at every factor scale since $\log Q=o(\sqrt L)$. A real zero left of this threshold contributes at most a relative $O(\exp(-c_1\sqrt L))$ at these scales for some $c_1>0$.

More explicitly, for each product population $P$ with $k$ factors, let $g_P(x)$ be the density obtained by replacing each prime variable $p$ by $dp/\log p$, with the same product restrictions and ordering factors. Put
$$
J_P(\gamma)=\int_I g_P(x)e(\gamma x)\,dx,\qquad
K_P(\gamma)=\int_I x^{\beta-1}g_P(x)e(\gamma x)\,dx.
$$
Then for each fixed $T_0$ the expansion with error $O_{T_0}(XQ^{-T_0})$ is
$$
P(h/q+\gamma)=
\frac{\mu(q)}{\varphi(q)}J_P(\gamma)
+(-1)^k c(q,h)K_P(\gamma)
+O_{T_0}(XQ^{-T_0}), \tag{4}
$$
where $c(q,h)=\varphi(q)^{-1}\sum_{v\bmod q}^{*}\overline{\chi(v)}e(hv/q)$ when $r\mid q$, and zero otherwise or in the absence of $\chi$. The star denotes units. This follows by expanding the additive phase on units and applying the prime estimate in one variable at a time, exactly as in [Section 2 of the simultaneous bounds](Prior_Arcs.md). With other variables fixed the interval for a factor has endpoints of order $X$ divided by the product of those other variables when nonempty. Partial summation costs $O(1+Q)$, and reciprocal sums or integrals over the other prime scales are bounded. These losses and the $O(Q)$ characters are absorbed by the exponential saving in $\sqrt L$. For the exceptional twist each factor contributes the **negative** density $-p^{\beta-1}dp/\log p$, accounting for the sign in (4).

Uniformly on $I$ the densities for $F,D_2,D_3$ respectively satisfy
$$
g_P(x)=\frac{c_P+O(1/L)}L,\qquad (c_F,c_{D_2},c_{D_3})=(J,C_2,C_3).
$$
Indeed in the first $k-1$ factors set $p_i=X^{s_i}$ and determine the last by the product. This gives the integral of $\prod_{i<k}(ds_i/s_i)$ divided by $L(\log x/L-\sum_{i<k}s_i)$ with the ordering multiplier. The lower bounds on factor exponents keep the integrand smooth. Replacing $\log x/L$ by one changes the scaled integral by $O(1/L)$ including the boundary strip. Integrating one variable gives the displayed constants, as in the [composite mass calculation](Prior_Switched.md). The densities also have total variation $O(1/L)$ by the same integral or by fixing the first factors.

Consequently in $D$ the principal densities add to $(2C_3+O(1/L))/L$, while the exceptional densities have the difference
$$
x^{\beta-1}\left(\frac{C_3}{C_2}g_{D_2}(x)-g_{D_3}(x)\right)=O(1/L^2).
$$
The factor $x^{\beta-1}$ is common to both, even if $\beta$ varies with $X$. There is no assumption here of equidistribution of primes between the two signs of $\chi$.

## 3. Arithmetic of the arcs

The sums of integrated errors from (4) are $o(X/L^2)$ by taking $T_0>10$, since the arcs have total measure $O(Q^3/X)$ and the sums and main integrals are $O(X)$. In each product of main terms the integral over $\gamma$ can be extended to the line. All the transforms are $O(X/(L(1+X|\gamma|)))$ by bounded variation, also after multiplication by $x^{\beta-1}$. Hence the tails cost $O(X/(QL^2))$ before arithmetic factors. Fourier inversion gives the corresponding convolution of densities evaluated at $n$.

We give bounds for the arithmetic factors to check this step and the uniformity near exceptional progressions. Write $c_q(n)$ for the Ramanujan sum. The principal product has factor
$$
\sum_{q\le Q}\mu(q)^2 c_q(n)/\varphi(q)^2.
$$
The full series is $\mathfrak S(n)$ by multiplication over primes, and its absolute series is $O(\mathfrak S(n))$ for even $n$. Indeed the factors at primes dividing $n$ are unchanged, and the ratios of the absolute to ordinary factors elsewhere are $1+O(1/p^2)$. To truncate, the sum of absolute tails over $n\le X$ is
$$
\ll X\sum_{q>Q}\tau(q)/\varphi(q)^2\ll XQ^{-1/2}
$$
since $|c_q(n)|\le\sum_{v\mid(q,n)}v$. Thus the tail is $\le1/L$ except at $O(XL Q^{-1/2})$ targets.

By [the primitive Gauss sum calculation](Prior_First.md) the exceptional coefficient vanishes unless $q=rs$ with $s$ squarefree and $(s,r)=1$, and then it is $\chi(h)$ times a constant of modulus $\sqrt r/\varphi(q)$. In a mixed product the principal factor forces $r$ squarefree as well. Summing the reduced numerators and using $|\sum_h^*\chi(h)e(-nh/q)|\le\sqrt r\,|c_s(n)|$ shows that the sum of the absolute values of the resulting factors over $q$ is
$$
\ll \frac{r}{\varphi(r)^2}\sum_{s\ \mathrm{squarefree}}\frac{|c_s(n)|}{\varphi(s)^2}
=o(\mathfrak S(n)).
$$
Here $r\to\infty$ whenever the shrinking exceptional region contains a zero, by nonvanishing at 1 for each fixed character. With two exceptional factors the bound becomes
$$
\frac{r|c_r(n)|}{\varphi(r)^2}
\sum_{\substack{s\ \mathrm{squarefree}\\(s,r)=1}}\frac{|c_s(n)|}{\varphi(s)^2}
\ll \mathfrak S(n).
$$
For each $p^e\parallel r$, its prefactor is at most $p/(p-1)$ if $p^e\mid n$, at most $p/(p-1)^2$ if $p^{e-1}\parallel n$, and zero otherwise. This follows from the prime-power Ramanujan formula. The first value is exactly the local absolute series factor for $p\mid n$, and the second costs at most a constant at 2 and at most one elsewhere.

Thus the tails from extending the integrals are negligible even relative to $M$. The mixed products contribute $o(M)$ by the mixed arithmetic estimate. The double exceptional product contributes $O(M/L)$ by the difference of densities in Section 2. Finally the principal convolution is $(2JC_3+O(1/L))H/L^2$ before its arithmetic multiplier. These statements prove (3), combining the two exceptional counts and taking a union over the two fixed cutoffs. For instance $c=1/3$ works for all sufficiently large $X$.

The proof uses no exceptional-set estimate for $A$. It shows that the indicated supply of composites has a uniform main term in the weighted combination, apart from a small numerical exceptional set. It does not give a lower bound on that supply at every target. Even the combined tests leave open individual failures of Goldbach.

## 4. Reproduction

Run **python -B l12.py** with the directory containing the finite engine's signed.py as its argument. If both files share a directory the argument may be omitted. The finite example has target 420, window $[140,280]$, integer thresholds $(3,6,5,3)$ and removed counts $(2,3)$. Both individual raw lower bounds equal $35/2$, and the joined bound equals 18. The program checks the gain identity on 933 additional instances. These tests use the finite engine's multiplicity convention, including repeated factors. The analytic estimates above use the original distinct-large-prime definition of the switching set.

The program also encloses the integral constants using 8,192 equal cells, with logarithms bounded by 64 terms of twice the inverse hyperbolic tangent series and a geometric upper tail. In the formula for $V$ in [Section 4 of the signed sieve](Prior_Signed.md) the increasing and decreasing factors are bounded at the appropriate endpoints. The $J$ integrand decreases. For $G$ use the right endpoint of the numerator and the left of the denominator. For $C_3$ bound the decreasing logarithm and both positive denominator factors separately at their extrema. All rounding is outward, including the integer grid for the logarithms. These checks give the strict inequalities used to absorb the sieve and mesh errors.
