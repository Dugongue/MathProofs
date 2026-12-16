# One signed correlation suffices

Take $X/2<n\le X$ even, $I=[X/8,5X/8]$, $I_n=I\cap(n-I)$, $H=|I_n|$ and $L=\log X$. The ordered prime-pair count in this window is $R$. Use the normalization
$$
M=\mathfrak S(n)H/L^2,\qquad
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})
\prod_{p>2,\ p\mid n}(p-1)/(p-2)
$$
with prime indices. Put $a=0.115$, $b=0.357$. Call $m$ rough if all its prime factors are at least $X^a$, put $\lambda(m)=(-1)^{\Omega(m)}$, and let $k(m)$ count its prime factors in $[X^a,X^b]$, with multiplicity. Define the explicit sum
$$
D(n)=\sum_{\substack{p\in I_n\ {\rm prime}\\m=n-p\ {\rm rough}}}
  \lambda(m)\left(1-\frac{k(m)}2\right).
$$

**Pointwise estimate.** For every sufficiently large even target,
$$
R\ \ge\ 0.020 M-\tfrac12 D(n). \tag{1}
$$
There is also a divisor version. For the coefficients $c_d=O(1+\log L)$ specified below, depending on $X$ and fixed sieve parameters but independent of $n$, put
$$
A_*(n)=\sum_{p\in I_n\ {\rm prime}}\lambda(n-p)
       \sum_{d\mid n-p,\ d\le X^{153/256}} c_d .
$$
Then the same estimate holds with $D$ replaced by $A_*$. Thus **either** one-sided test $D<0.04M$ or $A_*<0.04M$ suffices. Neither uses the signed triple correlation of [the earlier two-sum test](Prior_Signed.md). No comparison of the numerical thresholds for different coefficients is intended.

The first sum uses actual divisibility and includes the prime-pair contribution $-R$. Its smallness cannot be taken for granted. The second uses a linear combination of progression sums whose mean square admits arbitrary logarithmic savings. Both tests work for almost all targets. Section 5 identifies exactly what is left open.

## 1. A change of modulus factorization

We use the distribution argument in [the complementary product calculation](Prior_Products.md), Section 2. That section establishes the input for ordinary primes by the three-pair Heath-Brown identity and for products by a direct bilinear estimate. Here we strengthen only the ordinary prime case. This lemma is independent of the numerical lower bounds later in that calculation.

Write $\theta=7/32$, $r_1=25/128$, $\tau=57/224$. For a distinguished prime divisor of the reflection of exponent $t$, use the remaining sieve level exponent
$$
d(t)=
\begin{cases}
(1-t)/2 & 0.1\le t\le r_1,\\
57/64-5t/2 & r_1<t<\tau,\\
1/2-t & \tau\le t\le b.
\end{cases} \tag{2}
$$
All limiting levels are approached from below. At the jump, one may use the ordinary last branch on a neighborhood shrinking to the jump. The full exponent $t+d(t)$ is at most $153/256$. For $t\ge\tau$ use ordinary Bombieri–Vinogradov on the combined modulus. For the earlier branches use compact subintervals below $\tau$, where $d(t)>t$. Set $D_0=d(t)-\xi>t$ with small fixed slack $\xi$. The modulus weight is the convolution of the prime interval and a well-factorable weight of level $X^{D_0}$, as specified in the companion argument.

Here is the split at the Type II step. On scale $x\asymp X$ write $N=x^u$, $3\epsilon\le u\le1/3+3\epsilon$. With $v_i$ the three modulus exponents, [Lichtman, Proposition 5.2](https://arxiv.org/pdf/2309.08522#page=20) requires
$$
\begin{aligned}
v_1&<u-\epsilon,\\
2u+v_2+2v_3&<1-8\epsilon,\\
u+v_1+5v_2+2v_3+
\max\{\theta(1+\epsilon),2\theta(u+v_3-v_2)\}&<2-15\epsilon.
\end{aligned}
$$
The large residue $n$ is allowed by the supremum in that proposition. Choose $\epsilon$ sufficiently small compared with the slack, then the exponent mesh sufficiently fine. Ignore $O(1/L)$ changes of scale in the following exponents, which are absorbed by the strict inequalities.

* When $u-2\epsilon\le D_0$, use $(u-2\epsilon,t,D_0-u+2\epsilon)$. The last two left sides are bounded by $2D_0+t+O(\epsilon)$ and $2D_0+5t+\theta+O(\epsilon)$. Indeed $u+v_3=D_0+2\epsilon<1/2$. These bounds save $2\xi$ before the error terms.
* When $u-2\epsilon>D_0$, put the distinguished prime into the **first** modulus factor. Set $C=t+D_0$ and use $(u-2\epsilon,C-u+2\epsilon,0)$. Split the remaining weight at exponents $u-2\epsilon-t$ and $C-u+2\epsilon$. Both are nonnegative since $D_0>t$ and $C>1/2$ for small enough slack. The last two left sides are now bounded by
$$
u+C+O(\epsilon),\qquad
5C-3u+\theta+O(\epsilon)\le5t+2D_0+\theta+O(\epsilon).
$$
The first is at most $1/3+153/256+O(\epsilon)<1-8\epsilon$. The second saves $2\xi$ before errors. The maximum again takes its first entry since $v_3=0$ and $u<1/2$.

Convolving the distinguished prime into the first factor costs a bounded multiple in the coefficient bound because only boundedly many primes $\ge X^{0.1}$ can divide a number of this size. The third factor is the mass at one. Each dyadic subdivision may use the upper size bounds in the original four inequalities, since all exponents in those monomials are positive or zero. One can choose support lengths using $X$ directly and leave the indicated $\epsilon$ margin on the first factor. Small increases in the upper endpoint of the distinguished interval are harmless after fixing $\xi$. The split is chosen anew for each Type II sum, leaving the original convolution unchanged. The other steps of the companion distribution argument require only the same coefficient bounds and total level below $0.60$. This proves the claimed replacement. The previous split kept the prime in the second factor even when the remaining level was smaller than the desired first factor.

## 2. The unsigned estimates

Write $S$ for the rough count with $p$ prime, $T$ for its sum of $k(m)$, and $U$ for the number with $m$ a product of three primes having exactly one marked factor. Then
$$
R\ge S/2-T/4-D/2-U/2. \tag{3}
$$
The first three terms select odd factor counts with weight $1-k/2$. A prime contributes one. An odd composite has at most two factors above $X^b$ since $3b>1$. It has nonpositive weight unless it is one of the triples in $U$, when it contributes $1/2$.

For $1<s\le5$ put
$$
G(s)=1+\int_2^{\max(2,s-1)}\frac{\log(v-1)}v\,dv,\qquad
F_0=4\left(\log4+\int_2^3\frac{\log(v-1)}v\log\frac4{v+1}\,dv\right).
$$
These are the normalized linear upper sieve function $sF(s)/(2e^\gamma)$ and the lower sieve constant $e^{-\gamma}f(5)/0.1$, respectively. The latter follows by integrating the equation for $sf(s)$, as in [the margin computation](Prior_Signed.md). Define
$$
S_0=F_0-\int_{0.1}^a\frac{2G(d(t)/t)}{td(t)}\,dt,\qquad
T_0=\int_a^b\frac{2G(d(t)/a)}{td(t)}\,dt,\qquad
J=\int_a^{1-2b}\frac{\log((1-b-v)/b)}{v(1-v)}\,dv .
$$

We have $\liminf S/M\ge S_0$, $\limsup T/M\le T_0$ and $\limsup U/M\le KJ$ with $K=3.4474$. For the first start with a lower sieve at $X^{0.1}$ and level approaching the square root from below. Remove shells indexed by their least prime from $X^{0.1}$ through $X^a$ by an upper sieve on the remaining factors using (2). For $T$ mark a prime in $[X^a,X^b]$ and sieve the remainder only through $X^a$. Here $1<d(t)/a<4$ throughout. The distinguished prime contributes $dt/t$ by reciprocal prime sums. The [product calculation](Prior_Products.md) gives the factorability and limiting steps for these linear sieves. On each narrow interval use a slightly smaller level than the infimum and round a moving cutoff down in an upper bound. The marked prime is then outside the sifting set. Repetitions cost $O(X^{1-a})$ for the marked sum by summing $X/r^2$ and using bounded multiplicity. On the last branch the combined modulus has only one prime at or above $X^a$, so ordinary absolute distribution suffices.

For $U$ integrate over the marked prime and either order of the two large primes with a factor $1/2$. The marked exponent is at most $1-2b=0.286<1/3$ and the remaining factors exceed $X^b$. The volume is $J$ by [the signed argument](Prior_Signed.md), equation (5). Apply the switched cap from Section 1 of [the product calculation](Prior_Products.md). Only its basic split is needed for this cap.

The [rational check](Prior_Programs.md) gives
$$
S_0>4.860784,\quad T_0<7.850266,\quad J<0.259426,\qquad
S_0/2-T_0/4-KJ/2>0.02065 .
$$
The slack absorbs all parameter losses by taking sufficiently fine meshes and then sufficiently large $X$. This proves (1).

## 3. A second certificate with a linear divisor weight

Use the same sieve bounds as pointwise weights on the individual summands before summing over $p$. Take a lower linear weight $L_0(m)$ at cutoff $X^{0.1}$ with level $X^{1/2-\delta}$, and upper weights for the removed and marked terms just described. Use the two-factor Buchstab construction of [the product calculation](Prior_Products.md), Section 3, with small fixed level losses, a fixed fine mesh, the exact prefix inequalities and its terminal Bonferroni weights. The ordinary levels below the square root may use the same construction. Keep all sieve primes in these definitions, including those dividing $n$. For $p\in I_n$ a prime below our cutoffs dividing $n$ cannot divide $m=n-p$ since $p\gg X$. Thus it is automatically absent in evaluation.

For a distinguished prime $r$ let $U_r(m/r)$ denote the appropriate upper weight on the remainder, with cutoff the lower mesh endpoint in the shell case and $X^a$ in the marked case. Form
$$
W(m)=L_0(m)
-\sum_{\substack{r\mid m\\X^{0.1}\le r<X^a}}U_r(m/r)
-\frac12\sum_{\substack{r\mid m\\X^a\le r\le X^b}} U_r(m/r)
=\sum_{d\mid m}c_d .
$$
The sums are over primes. The coefficients are $O(1+\log L)$ for fixed parameters. Each prefix is decreasing and the small-prime part is determined. The distinguished prime is the largest factor in those terms. There are $O(1+\log L)$ nonempty small-prime groups. Support is at most $X^{153/256}$ by (2) and the level slack.

For the unsigned sum of $W$, the preceding proof gives
$$
\sum_{p\in I_n}W(n-p)\ge (S_0-T_0/2-\eta)M
$$
with primes understood and arbitrarily small fixed $\eta>0$ by the same choices. For clarity, boundary boxes in the terminal estimates can be bounded absolutely. For a lower terminal weight use as majorant the upper product **plus** its nonnegative correction, the sum over groups of the difference between successive Bonferroni sums times the upper products on other groups. Its model mean has the same relative error bound as before. Such terms admit the same modulus factorization. Thus the boundary loss tends to zero at fixed terminal parameter as the mesh is refined.

Pointwise $W(m)\le\mathbf1_{\rm rough}(m)(1-k(m)/2)$ except possibly for repetitions of marked primes, which cost $o(M)$ in the sum even with divisor weights. This follows by subtracting upper bounds on the least-prime shells and on each marked count. Multiply by the nonnegative indicator $(1-\lambda(m))/2$, then subtract $U/2$. The resulting inequality is
$$
R\ge (S_0/2-T_0/4-KJ/2-\eta)M-A_*/2
$$
after absorbing vanishing errors. Fix the losses sufficiently small. This proves the divisor variant without needing a signed distribution theorem above the square root.

## 4. Typical size, the shorter weight and GRH

For every fixed $E>0$, $A_*(n)=O_E(X/L^E)$ off $O_E(X/L^E)$ targets. Indeed expand over $d$ as in [Section 5 of the signed proof](Prior_Signed.md). The Davenport estimate applies to the Liouville sum remaining after factoring $d$ out. Its scale is at least $X^{103/256}$ up to constants, and summing absolute weights with $1/d$ loses only logarithms. Multiplicative signs and the phase $d\alpha$ do not affect uniformity. Parseval after convolution with the prime indicator proves the assertion by using an arbitrarily large initial saving.

For the explicit rough sum we get, for each fixed $E>0$, off $O_E(X/L^E)$ even targets,
$$
D(n)/M=-\rho(1/a-1)+\frac12\int_a^b
 \rho((1-t)/a-1)\frac{dt}{t(1-t)}+o(1)<0.012
$$
eventually. Here $\rho=1$ on $[0,1]$ and $u\rho'(u)=-\rho(u-1)$ for $u>1$. To verify the formula, expand each rough integer into ordered prime lists of length $k$ with weight $(-1)^k/k!$. Only $k\le8$ arise. Repetitions cost $O(X^{1-a})$. Each list gives its limiting volume times $M$ by the [almost-all convolution calculation](Prior_Switched.md). One side here is always prime. For the minor arcs it suffices to apply the [prime exponential sum bound](Prior_Arcs.md) to that side and Parseval to the bounded remaining sequence. On the major arcs use the last-prime approximation for each list, including a one-element list with no fixed factors. For a marked position one may order it first and sum the multiplicities. Cutoffs at both endpoints are fixed exponent inequalities with negligible boundary.

To calculate the total signed volume at cutoff $1/s$, let it be $F_1(s)$, counting a single prime with volume $-1$. For $1\le s\le2$ this is the full answer. For larger $s$, isolating the smallest prime at exponent $t$ gives
$$
F_1(s)=-1-\int_{1/s}^{1/2}F_1((1-t)/t)\frac{dt}{t(1-t)}
=-1-\int_1^{s-1}F_1(v)\frac{dv}{v}.
$$
The factor $1/(1-t)$ comes from rescaling the remaining simplex. Hence $F_1(s)=-\rho(s-1)$. Isolating a marked prime instead gives the integral in the formula for $D$. The identity $u\rho(u)=\int_{u-1}^u\rho(v)\,dv$ for $u\ge1$ follows by differentiation and the value at one. It proves positivity by the first-zero argument, hence monotonicity and $\rho(u)\le\rho(u-1)/u$. Four iterations at $u=(1-b)/a-1$ suffice for the displayed upper bound.

**Shorter variant.** Cap the remaining level in (2) by $0.56-t$. This changes it only between $t=0.12$ and $t=(57/64-0.56)/(3/2)$. The split still works with $D_0>t$ in that range. The [numerical enclosure](Prior_Programs.md) gives a margin exceeding $0.00158$. Denote the new linear sum by $A_s$. Its coefficients stop at $X^{0.56}$. We get
$$
R\ge0.001M-A_s/2.
$$
Under GRH for Dirichlet $L$-functions the number of targets with $|A_s|>X/L^E$ is $O_{E,\epsilon}(X^{0.56+\epsilon})$ for every fixed $E,\epsilon>0$. This concerns an auxiliary sum and allows individual exceptions.

Here are details, since the divisor exponent now exceeds one half. Use $P,G_c$ from [the simultaneous estimates](Prior_Arcs.md) with the new coefficients. At each frequency use reduced $h/q$ with $q\le\lceil\sqrt X\rceil$, $|\gamma|=|\alpha-h/q|\le1/(q\lceil\sqrt X\rceil)$ and $R_0=1+X|\gamma|$. Under GRH the character estimate and Mellin argument of Sections 3–4 there give
$$
|P(\alpha)|\ll_\delta X^\delta\left(X^{3/4}+\frac X{qR_0}\right)
$$
for arbitrarily small fixed $\delta>0$. Indeed the error $X^{1/2+\delta}\sqrt{qR_0}$ has the required size. Where $qR_0>X^{0.44-\delta}$ use the resulting uniform bound $O(X^{3/4+2\delta})$. In the other region the numerator square estimate (5) there is
$$
\sum_{h\bmod q}^{*}|G_c(h/q+\gamma)|^2
\ll_\delta q X^{1.56+\delta}R_0.
$$
The only size condition needed in that proof is $dt_0\le X^{1-\delta}$ for $d\le X^{0.56}$ and $t_0\mid q$, which holds here. Use a smaller internal GRH loss to absorb the coefficient log factors. By Parseval $\int |G_c|^2\ll X L^{O(1)}$. The squared contribution from the uniform bound is $O_\delta(X^{2.5+5\delta})$. The second term costs at most
$$
O_\delta\left(X^{3.56+3\delta}\sum_{q\le\sqrt X+1}
\frac1q\int_{|\gamma|\le 2/\sqrt X}\frac{d\gamma}{1+X|\gamma|}\right)
\ll_\delta X^{2.56+4\delta}.
$$
Here the integration is first restricted to $qR_0\le X^{0.44-\delta}$ and only the resulting positive majorant is extended. Summing all covering arcs is permissible for this upper bound. Parseval on the product and a sufficiently small $\delta$ prove the count.

## 5. What is certified

The program single.py encloses the initial integral from below by bounding the two logarithms separately at their smaller endpoints and the denominator at its larger endpoint on each cell. For costs it integrates $2/(t d(t))$ exactly on each affine branch using the logarithmic primitive in [the product calculation](Prior_Products.md). For the extra part it tabulates upper sums of $\log(v-1)/v$ in steps of $1/8192$, rounding the endpoint up. The ratio inside $G$ decreases and $td(t)$ is concave on each branch, so taking the smaller endpoint denominator is safe. The $J$ integrand decreases. Logarithms use the positive series for twice the inverse hyperbolic tangent with a geometric tail, with outward integer rounding. The engine checks consistency, strict implication and the zero-count boundary at equality for the two rounded tests.

A failure requires **both** $D/M$ and $A_*/M$ at least $0.04$, and $A_s/M$ at least $0.002$. This narrows the sufficient input to the prime side. A proof of any one strict inequality at each remaining target is missing. Neither averaging, GRH nor the rational certificates supply that step.
