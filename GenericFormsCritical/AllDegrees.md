# The full series at and above the critical count in every degree

Let $R=k[x_1,\ldots,x_n]$ over an infinite field of arbitrary characteristic, with $n=m+1\ge2$. Write $N_s(j)=\binom{j+s}{s}$ for $j\ge0$ and $N_s(j)=0$ otherwise.

**Theorem.** For every $d\ge1$ and $r\ge2^m$, the Hilbert series of the quotient of $R$ by $r$ general forms of degree $d$ is
$$
 \left[\frac{(1-z^d)^r}{(1-z)^n}\right]_+.
$$
The brackets signify truncation starting at the first nonpositive coefficient. The first zero is the least $T$ with $N_m(T)\le r N_m(T-d)$. In particular it is at most $2d-1$.

The argument below removes the large-degree condition from the critical-count result in [Generic forms at the critical count in every characteristic](Proof.md). It uses the compression and incidence arguments from that note. The key change is to count fibers by the multiplicity of the smallest possible cut.

## A uniform bound for downsets

Fix $e,h\ge0$, set $T=2e+h$ and write
$$
 R_s(v)=\frac{N_s(2v+h)}{N_s(v)}.
$$
Consider weakly increasing integer $m$-tuples in $[0,T]$ mapped to weakly increasing tuples in $[0,e]$ by
$$
 P(c)_i=\min(e,\lfloor c_i/2\rfloor).
$$
For every downset $D$ of target tuples under coordinatewise comparison we claim
$$
 |P^{-1}(D)|\le\max(2^m,R_m(e))\,|D|. \tag{1}
$$

When $m=0$ or $e=0$ this is immediate. For $h\le1$ each coordinate has at most two lifts, so the result follows directly. We may assume $m,e\ge1$ and $h\ge2$.

Call the scalar test at $e$ the inequality
$$
 e(m+1-2h)\le h(h-1). \tag{2}
$$
By cancellation this is equivalent to $R_m(e)\le R_m(e-1)$. When it holds, it holds in every smaller positive degree and every lower dimension, so the normalized estimate $|P^{-1}(D)|\le R_m(e)|D|$ follows by the coupling in the preceding note. In detail, the tail comparison for the first cut at $j$ is $R_m(e-j)\ge R_m(e)$, and after conditioning on a first projected cut $j<e$ one uses the same comparison with parameters $m-1,e-j,h$. A first projected cut equal to $e$ leaves all remaining cuts maximal. These are the only scalar comparisons required.

Suppose henceforth that (2) fails. Then $m\ge2h$, and $R_m(e-1)<R_m(e)<2^m$ since all subsequent ratios increase strictly to $2^m$.

We need two elementary estimates. For $v\ge1$ put
$$
 W_v=\frac{N_m(2v+h)-N_m(2v+h-2)}{N_{m-1}(v)},
 \qquad W_0=N_m(h).
$$
This is the mean fiber size over targets with at least one zero when the target degree is $v$. On targets with exactly $t\ge1$ zeros the mean is
$$
 a_t(v)=(t+1)R_{m-t}(v-1).
$$
Indeed the zero entries lift to a sorted string of zeros and ones in $t+1$ ways. For the remaining entries subtract one in the target and two in the source. Thus $W_v$ is the weighted average of the $a_t(v)$ with weights $N_{m-t}(v-1)$.

### Estimate A

If (2) fails and $e\le m-2h$, then $a_t(e)\le2^m$ for all $1\le t\le m$.

Choose the smallest index $t$ maximizing $a_t(e)$, and put $s=m-t$. If $t>1$, comparison with the preceding term gives
$$
 s\ge(t-1)(e-1)+th.
$$
Indeed $a_t>a_{t-1}$ means $(t+1)(e+s)>t(2e+h+s-1)$, and the parameters are integers. If $s\ge4h$, then $R_s(v)\le2^s$ in every degree. To see this, (2) with $s$ in place of $m$ shows that the maximum is bounded by the larger of the initial value and the limit. The initial value divided by $2^s$ decreases for $s\ge4h$, and
$$
 \binom{5h}{h}\le (5^5/4^4)^h\le 2^{4h}
$$
by the binomial theorem. This proves the estimate in that case since $t+1\le2^t$.

Thus we only need $1\le t\le3$ and $2h\le m\le4h+2$. For $h\ge50$ let $x=e-1/2$. Using $\log(1+u)\le u$ and integrating the convex function $1/y$ over the unit intervals centered at $e-1+i$ gives
$$
 \log\frac{R_s(e-1)}{2^s}
 \le\tfrac12\left((h+e-1)\sum_{i=1}^s\frac1{e-1+i}-s\right)
 \le\tfrac12\left((h+e-1)\log\frac{x+s}{x}-s\right).
$$
The logarithmic mean $s/\log((x+s)/x)$ is at least $\tfrac{28}{27}\sqrt{x(x+s)}$. Indeed $s\ge e+2h-3$ and $e\le 2h+2$ give $s/x\ge19/10$. With $z=(x+s)/x$ and $u=\tfrac12\log z$ we have $u\ge(z-1)/(z+1)\ge19/39$ by differentiation. The ratio of the logarithmic and geometric means is $\sinh(u)/u\ge 1+u^2/6\ge28/27$.

Finally, writing $B=h+e-1$,
$$
 x(x+s)-B^2
 = e(m+1-2h)-h(h-1)-te-(m-t)/2+h-3/4
 \ge -3e-h-2\ge -3B.
$$
Here we used failure of (2), $t\le3$, $m\le4h+2$ and $h\ge50$. Since $B\ge50$, $1-3/B\ge(27/28)^2$. The logarithmic mean is therefore at least $B$, proving $R_s(e-1)\le2^s$.

For the remaining $2\le h<50$ the following finite integer calculation gives all 118602 comparisons. It checks the conclusion directly for all three possible indices, so no choice of maximizing index is required.

~~~python
from math import comb
checks = 0
for h in range(2, 50):
    for m in range(2*h, 4*h+3):
        for e in range(1, m-2*h+1):
            if e*(m+1-2*h) <= h*(h-1):
                continue
            for t in (1, 2, 3):
                s = m-t
                assert (t+1)*comb(2*e-2+h+s, s) <= 2**m*comb(e-1+s, s)
                checks += 1
assert checks == 118602
~~~

### Estimate B

If (2) fails then $W_e\le2^m$.

For $v\ge1$, write $L=2v+h$ and $A=2L+m-1$. Direct cancellation gives
$$
 \frac{W_{v+1}}{W_v}
 =\frac{(A+4)(L+m)(L+m-1)(v+1)}{A(L+1)(L+2)(v+m)}.
$$
The numerator minus the denominator equals $-(m-1)Q(v)$ with
$$
 Q(v)=4(2h-m-1)v^2+(8h^2-m^2-5m-4)v
 +2h^3+h^2(m+1)-h(m+3)-m^2-m.
$$
The leading coefficient is negative. If the linear coefficient is nonpositive the polynomial decreases on the positive axis. Otherwise $m<3h$, $h\ge3$ and the constant coefficient is positive. Indeed substituting $m^2+m<8h^2-4m-4$ bounds that coefficient below by $2h^3-7h^2+mh(h-1)-3h+4m+4>0$ using $m\ge2h$. Hence $W_1,W_2,\ldots$ first decreases weakly and then increases weakly to $2^m$, allowing an empty first part.

If (2) fails at degree one, then $m\ge h(h+1)$, so Estimate A at one gives $W_1\le2^m$. Otherwise $R_m(1)\le R_m(0)$, implying $W_1\le W_0$ since $R_m(1)$ averages $W_0,W_1$ with positive weights. If $W_e>2^m$ in this second case, all $W_j$ for $0\le j\le e$ are at least $W_e$. By telescoping, $R_m(e)$ is their average with weights $N_{m-1}(j)$. This contradicts $R_m(e)<2^m$.

## Induction for (1)

Use induction on $m+e$, in the remaining case of failure of (2). For targets with no zero, subtract one from each coordinate. The corresponding source coordinates are all at least two. The induction bound for this section is $\max(2^m,R_m(e-1))=2^m$.

For targets with exactly $t\ge1$ zeros, the residual section of $D$ after dropping those zeros and subtracting one is a downset. By induction its average original fiber size is at most
$$
 b_t=\max\{(t+1)2^{m-t},a_t(e)\}.
$$
Empty sections contribute nothing. Estimate A finishes the case $e\le m-2h$. Otherwise $a_t(e)$ is decreasing in $t$. In fact $a_{t+1}(e)\le a_t(e)$ is equivalent to $m-t\le t(e-1)+(t+1)h$, which holds already at $t=1$ and persists.

If $a_1(e)\le2^m$ we are done. If $a_1(e)>2^m$, then $R_{m-1}(e-1)>2^{m-1}$. The sequence $R_s(e-1)/2^s$ starts at one and its successive factors $(2e-2+h+s)/(2e-2+2s)$ are at least one for $s\le h$ and at most one afterwards. Hence $R_s(e-1)\ge2^s$ for every $s\le m-1$ and $b_t=a_t(e)$.

The fraction of each exact-$t$ section lying in $D$ increases weakly with $t$. Indeed a uniform weak tuple of length $m-t$ in $[1,e]$ can be shortened to a uniform tuple of length $m-t-1$ by deleting a uniformly chosen occurrence. For each output with multiplicities $r_i$ the total incoming multiplicity is $\sum_{i=1}^e(r_i+1)=m-t-1+e$, constant. Replacing the deleted occurrence by a zero lowers the original tuple. This proves the claimed monotonicity. Since $a_t(e)$ decreases, weighting by those fractions can only lower its mean, as follows by summing pairwise products of opposite-signed differences. Thus the average on $D$ with at least one zero is at most $W_e\le2^m$ by Estimate B. This proves (1).

## Consequence for generic ideals

Fix $d\le T\le 2d-1$, put $e=T-d$ and $h=2d-T$. For nonzero $\lambda\in R_T^*$ let $K_j$ be the left kernel of the pairing $(a,b)\mapsto\lambda(ab)$ on $R_j\times R_{T-j}$ and $k$ its rank at $j=e$. The leading monomial, pair compression and alternating-label argument of [the preceding note](Proof.md) gives
$$
 \operatorname{codim}_{R_T} K_e K_d\le |P^{-1}(D)|,
$$
where $D$ is the complement of the compressed leading monomials of $K_e$ in cut coordinates, so $|D|=k$. Indeed $K_eR_h\subseteq K_d$, and the alternating split produces two members of the compressed set whenever the projected tuple lies outside $D$.

Put $B=\max(2^m,N_m(T)/N_m(e))$. By (1) the rank-$k$ projective stratum has dimension at most $Bk-1$, since differentiation of the bordered minors forces tangent vectors to the affine cone to annihilate $K_e K_d$. Forms annihilated against $R_e$ by such a functional impose $rk$ independent linear constraints on the tuple of $r$ forms. Thus the corresponding incidence has dimension at most $rN_m(d)-1+(B-r)k$.

If $r\ge N_m(T)/N_m(e)$ then $B\le r$, so a general tuple has no annihilator. Otherwise $B=N_m(T)/N_m(e)$, and $k\le N_m(e)$ bounds the general projective annihilator dimension by $N_m(T)-rN_m(e)-1$ by the fiber dimension theorem. This proves maximal rank throughout the interval. At $T=2d-1$ one has $h=1$ and $N_m(T)\le2^mN_m(e)$ by the direct two-lift bound. The quotient therefore vanishes there and in every higher degree. Below $2d$ the untruncated series has coefficients $N_m(T)-rN_m(T-d)$, giving the stated theorem. All ranks hold on simultaneous nonempty opens over any infinite field as in the preceding note.