# Approaching equality of information moments

Near an equality of moments, keeping just the first nonzero difference at each finite stage can give the wrong asymptotic constant. We give the full transition for varying bounded information laws. Throughout, $L=\log N$ and the same auxiliary list of length at most $N$ is returned in the target product, as in [the moment law](InformationMoments.md).

Let $p_N,q_N$ be finite probability lists with all positive entries bounded below by a fixed positive number. Write

$$
 \Delta_j(N)=\sum_{p_i>0}p_i(-\log p_i)^j
 -\sum_{q_i>0}q_i(-\log q_i)^j .
$$

**Theorem.** Suppose that for some fixed integer $d\ge1$,

$$
 L^{d-j}\Delta_j(N)\longrightarrow c_j\qquad(1\le j\le d).
$$

Write $D=\sum_{j=1}^d(c_j/j!)\partial^j$ and $D^*=\sum_{j=1}^d(-1)^j(c_j/j!)\partial^j$. Then

$$
 \lim_{N\to\infty} L^{2d}(1-B_N(p_N,q_N))
   =\frac18\min_{\nu\in\mathcal P([0,1])} I_D(\nu),
$$

where $I_D$ is the least constant for $|\int D\phi\,d\nu|^2\le I_D(\nu)\int\phi^2\,d\nu$ on smooth compactly supported tests on the whole line. The minimum is finite, and positive exactly when the coefficient vector is nonzero. It equals the infimum of $\int (D^*f)^2/f$ on the smooth profiles of the moment law with endpoint exponent $m>2d+2$.

## A smoothing issue for a sum of derivatives

The dual energy is weakly lower semicontinuous and convex by its defining inequalities. For positivity take a test equal near the unit interval to $e^{tx}$ with $\sum c_j t^j/j!\ne0$. The ratio has a positive lower bound uniform in $\nu$. A normalized polynomial profile gives finiteness. Integration by parts and interior approximation of the score give the asserted dual formula on smooth profiles.

To approximate a finite-energy measure one must control possible cancellation between derivative orders. First convolve it with a smooth probability bump supported on $[-\delta,\delta]$, formed by rescaling the bump proportional to $\exp(-1/(1-x^2))$ on $(-1,1)$. Call the resulting density $g$. Its $D$-energy is at most $I_D(\nu)$ by averaging translated tests. We explain how to contract the slightly enlarged support without assuming separate finite energies at the outset.

Let $k$ be the highest nonzero derivative order, the zero operator being immediate. On $[-2\delta,1+2\delta]$ use $x$ for distance from the left endpoint, and write $M(x)$ for the integral of $g$ up to that point. Put $w=D^*g$. The dual bound gives $\int w^2/g\le I_D(\nu)$ by testing on the positive open set (the bump and all its derivatives vanish at its boundary and $w=0$ wherever $g=0$). Hence the integral of $|w|$ up to $x$ is at most $C\sqrt{M(x)}$.

Regard $D^*g=w$ as a constant-coefficient first-order system for $(g,g',\ldots,g^{(k-1)})$, with zero initial data. The matrix exponential is uniformly bounded on intervals of length at most two. Thus $|g^{(k-1)}(x)|\le C\sqrt{M(x)}$ and repeated integration gives

$$
 |g^{(j)}(x)|\le C x^{k-1-j}\sqrt{M(x)}\quad(0\le j<k).
$$

Integrating once more gives $M(x)\le C x^k\sqrt{M(x)}$, so $M(x)\le C^2 x^{2k}$. The same argument from the right endpoint yields, with $r$ distance to the nearer end,

$$
 |g^{(j)}|\le C r^{2k-1-j}\qquad (j<k).
$$

All these constants are independent of small $\delta$.

Map the enlarged interval affinely onto $[0,1]$, giving density $h$. The derivative expression $D^*h$ is the transported density of $(1+4\delta)^k w$ plus an error bounded by $C\delta\,r^k$ in the new endpoint distance. Indeed the transported $j$th derivative acquires multiplier $(1+4\delta)^j$, and only lower derivatives occur in the difference. Mix $h$ with weight $\delta$ of a normalized density $b$ proportional to $[u(1-u)]^{2k}$, giving $f=(1-\delta)h+\delta b$. In the square norm with weight $1/f$ the transported main term including its coefficient $1-\delta$ has norm at most $(1+4\delta)^k\sqrt{I_D(\nu)}$. The error has norm $O(\sqrt\delta)$ since $f\ge c\delta r^{2k}$, and the term $\delta D^*b$ has norm $O(\sqrt\delta)$ by finite energy of $b$. Hence $\limsup I_D(f\,du)\le I_D(\nu)$.

To obtain the higher endpoint power, for fixed $\delta$ change only the baseline where $h$ vanishes near each end. Write $v=u(1-u)$ and multiply $b$ by a smooth positive function of $v/\epsilon$ on the interior equal to $(v/\epsilon)^{m-2k}$ for $v/\epsilon\le1/2$ and one for $v/\epsilon\ge1$. On the transition interval its $j$th derivative after multiplication is $O(\epsilon^{2k-j})$ and the modified baseline is bounded below by a constant times $\epsilon^{2k}$. On the inner part it is proportional to $\epsilon^{2k-m}v^m$. Thus each squared derivative divided by the modified baseline integrates over the changed part to $O(\epsilon^{2k-2j+1})$ for $0\le j\le k$. Renormalization tends to one. Sending $\epsilon$ to zero proves the smooth infimum assertion.

## Passing through sorted products

For the lower bound take optimal lists and their scaled log measures as in [the fixed-pair proof](InformationMoments.md). Use a weakly convergent subsequence realizing the lower limit. Taylor expansion of the divided test difference there, multiplied by $L^d$, gives

$$
 \sum_{j=1}^d \frac{L^{d-j}\Delta_j(N)}{j!}
        \int \phi^{(j)}\,d\nu_L+O(L^{-1})\to\int D\phi\,d\nu.
$$

The remainder is uniform because the information shifts are bounded. The same bounded shifts ensure both product log measures converge to $\nu$, so the divided-difference Cauchy–Schwarz estimate gives the stated lower bound with factor $1/8$.

For clarity we give the changes to the upper estimate of that proof. Use a smooth profile $f$ as above with log interval length $T=L-(2d+4)\log L$. Now $T^{d-j}\Delta_j(N)\to c_j$ as well. For the continuous products let $F_p,F_q$ be the mass densities and $C_p,C_q$ the cumulative ranks, and set $E(s)=e^{-s}(C_p-C_q)(s)$. At $s=Tu$ in the interior, Taylor expansion through order $d$ and integration with weight $e^{-v}$ at $s-v$, $v\ge0$, give

$$
                 T^{d+1}E(Tu)\to D^*f(u).
$$

Indeed the Taylor terms are $(-1)^j T^{-1-j}\Delta_j f^{(j)}((s-v)/T)/j!$ and the remainder is uniformly $O(T^{-d-2})$. For $r=\min(s,T-s)$ larger than a fixed constant we also have

$$
                   |E(s)|\le C T^{-1-m} r^{m-d}.
$$

Use Taylor through $d-1$ with derivative remainder of order $d$. The term of order $j<d$ is bounded before integration by $C T^{-1-m} T^{j-d}(r+v+C)^{m-j}$ by endpoint vanishing. The same bound for $j=d$ covers the remainder. Integration gives the estimate since $r\le T$.

As in the fixed-pair proof $F_q(s+v)$ for $|v|\le1$ is bounded below by $c T^{-1-m}r^m$ on this central range. The matched displacement given by $\int_0^\delta e^v F_q(s+v)\,dv=E(s)$ thus satisfies $|\delta|\le C r^{-d}$ for sufficiently large fixed cutoff and $T^d\delta(Tu)\to D^*f(u)/f(u)$. The discarded end mass is $O(T^{-1-m})$. Dominated convergence in $\tfrac12\int F_p(s)(1-e^{-\delta/2})^2ds$ after multiplication by $T^{2d}$ gives $\tfrac18\int (D^*f)^2/f$, using the same integrable bound by a constant times $\min(u,1-u)^{m-2d}$. Translating and rounding the auxiliary as there costs $o(T^{-d})$ in square-root norm uniformly over both factors. Taking the smooth infimum proves the theorem. $\square$

For example if the entropy gap is asymptotic to $c_1/L$ and the second raw moment gap tends to $c_2$, the joint leading constant at order $L^{-4}$ minimizes the energy with numerator $(-c_1 f'+c_2 f''/2)^2$, including its mixed term.
