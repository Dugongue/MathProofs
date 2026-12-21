# Moving transformations and several error scales

With $L=\log N$, let $p_N,q_N$ be probability lists whose positive entries are uniformly bounded below. For a fixed positive integer $d$ suppose
$$
 P_N(X)=\sum_{j=1}^d L^{d-j}\frac{m_j(p_N)-m_j(q_N)}{j!}X^j
       \longrightarrow P(X)\ne0
$$
coefficientwise. Lower powers can survive even though the original moment differences tend to zero. We allow $\deg P<d$. Define $I_{P,r}$ and $J_{P,r}$ by replacing the test derivative $\phi^{(d)}$ by $P(\partial)\phi$ in [Homogeneous costs](Homogeneous.md), including its global test norm convention at $r=1$.

**Theorem.** For each fixed admissible cost of contact $r$,
$$
         \lim_{N\to\infty}L^{dr} E_N(p_N,q_N)=\kappa J_{P,r}.
$$
The constant is finite and positive. The lower bound and recovery at each limiting auxiliary profile hold with $\kappa I_{P,r}$. Each real nonzero polynomial without constant term of degree at most $d$ occurs up to a positive scalar.

**Proof.** The smooth log-coordinate test sum in the homogeneous proof is now
$$
     L^{-d}\int P_N(\partial)\phi\,d\nu_N+O(L^{-d-1}).
$$
Uniformly bounded information shifts justify the remainder. The divided difference and Hölder estimates are unchanged. For smooth endpoint profiles, take the same $T\sim L$. In the bound on $D(s)$ a term of order $j$ costs at most
$$
 C L^{j-d}T^{-1-m}h^{m-j}
            \le C T^{-1-m}h^{m-d},
$$
where $m$ is the endpoint power and $h=\min(s,T-s)$. Expand through order $d$ with uniformly bounded shifts, bounding the next derivative by $C T^{-1-m}(h+w+C)^{m-d-1}$ in the exponentially weighted integral at shift $w$. At $s=Tu$ the limit of $T^{d+1}D(Tu)$ is $P(-\partial)f(u)$ since $T/L\to1$. Thus the cost limit is
$$
       \kappa\int_0^1 |P(-\partial)f|^r f^{1-r}.
$$
Rounding and domination are as for the homogeneous loss.

For realizability vary a vector of $d+1$ distinct positive entries summing to one. The Jacobian of moments zero through $d$ evaluates the monic polynomial $x^j-jx^{j-1}$ at the information values for row $j>0$, with constant first row. Vandermonde inversion and the inverse function theorem allow independent small changes of moments one through $d$ while keeping the total fixed. Prescribe the required differences $j! L^{j-d}[X^j]P$ after multiplying $P$ by a sufficiently small fixed scalar.

### Approximation when derivatives cancel

Exponential tests at any positive $t$ with $P(t)\ne0$ give a positive uniform lower bound. Smooth densities give finiteness and compactness gives attainment. To justify recovery for an arbitrary finite-energy law $\nu$, we adapt the [quadratic smoothing argument](../UniversalEngineTransfers/Crossover.md). Simply contracting $\nu$ could break cancellations.

Let $k=\deg P$. Convolve with a smooth probability supported on $[-\delta,\delta]$ and positive inside, writing $g$ for the density and $w=P(-\partial)g$. Averaging translated tests shows the energy does not increase. With $x$ measured from the left endpoint of $[-2\delta,1+2\delta]$ and $M(x)$ the mass up to $x$, we have
$$
 \int_0^x|w|\le C M(x)^{1-1/r}
$$
by duality and Hölder, reading the right side as $C$ at $r=1$. Solve the constant-coefficient equation for the vector of derivatives through $k-1$ with zero initial data. The matrix exponential is uniformly bounded on intervals of length at most two. Consequently
$$
       |g^{(j)}(x)|\le C x^{k-1-j}M(x)^{1-1/r}\quad (j<k)
$$
by bounding the highest component first and integrating. Another integration gives $M(x)\le C x^{kr}$. Repeating at the other end yields $|g^{(j)}|\le C h^{kr-1-j}$ in terms of distance $h$ to the nearer endpoint.

Contract this enlarged interval onto $[0,1]$, obtaining density $f$. The new expression $P(-\partial)f$ is the pushforward density of $(1+4\delta)^k w$ plus lower derivative errors bounded by $C\delta h^{k(r-1)}$ in the new coordinates. Mix in proportion $\delta$ of the normalized density $b(u)\propto[u(1-u)]^{kr}$ to obtain $f_*$. The errors have weighted norm
$$
 \left(\int |{\rm error}|^r f_*^{1-r}\right)^{1/r}
                   \le C\delta^{1/r}
$$
because $f_*\ge\delta b$. The principal term costs at most $(1+4\delta)^k I_{P,r}(\nu)^{1/r}$ in this norm after its mixing weight, and the added density costs $O(\delta^{1/r})$. Indeed each derivative of $b$ through $k$ has finite pure energy, since the local integrands are $O(h^{kr-jr})$, with no boundary atoms. These statements include $r=1$.

Now $f_*$ has finite separate energies through $k$ because $f$ is smooth and supported strictly inside and $f_*\ge\delta b$. For fixed $\delta$ a further arbitrarily small contraction therefore preserves the mixed norm up to arbitrarily small error, by the triangle inequality applied to the changes in derivative coefficients. Smooth inside the available margin and mix in an arbitrarily small amount of the required large integer endpoint power. Taking limits gives the desired weak approximation and upper energy bound. This completes recovery.

## One sequence even for adversarial lower orders

Use the scale and weight convention of [Joint price](JointPrice.md). At each specified $(d,r,w)$ allow **every** moving task of that nominal order and cost power, replacing $|A|^rJ_{d,r}$ by $J_{P,r}$ in the denominator. Then the same price, up to absolute constants, holds:
$$
 \inf_{(z_N)}\sup_{\rm tasks}\frac1w
 \left(\frac{\limsup_N L^{dr}e_N}{\kappa J_{P,r}}\right)^{1/(dr)}
 \asymp\sum_{k\ge0}\sup_{2^k\le dr<2^{k+1}}1/w.
$$
In particular the upper bound holds for any subfamily. For the lower bound include a fixed pair with first unequal moment $d$ at each index. The limit is taken for each fixed trajectory before the supremum.

For the upper bound first test with $e^{tx}$, $0\le t\le dr$, as in the joint price proof. This gives $|P(t)|\le e^d J_{P,r}^{1/r}$. Interpolating $P(dr x)$ at $j/d$ for $0\le j\le d$ gives
$$
             \sum_{i=1}^d |[X^i]P|(dr)^i
                           \le (4e^2)^d J_{P,r}^{1/r}.
$$
Indeed the sum of absolute coefficients for the $j$th Lagrange polynomial is at most $2^d d^d/(j!(d-j)!)$. Use the joint profile with length $\ell_k$ assigned to the bin of $dr$. Any $i\le d$ groups of the $d$ uniform sums there give $I_{i,r}^{1/r}\le(Cdr/\ell_k)^i$. Thus the mixed norm is at most $(C'/\ell_k)^d J_{P,r}^{1/r}$.

To implement the estimate, use the same diagonal construction as in the joint price proof, controlling all pure derivative norms at the listed rational powers. At stage $h$ also require the canonical cost approximation for moving pairs of orders at most $h$, positive entries at least $1/h$, with coefficients of $P_N$ bounded by $h$. For fixed smooth profile this is uniform by extracting convergent lists and coefficients from any countersequence. The Taylor and rounding bounds above apply even when the limiting polynomial is zero, and the smooth mixed norm depends continuously on the coefficients. At each fixed rational power this gives a limsup upper bound on $L^d$ times the canonical root cost of $\sum_i |[X^i]P| I_{i,r}(\nu)^{1/r}$ by the triangle inequality. For any real power take a slightly larger rational power in the same bin of $dr$. The group estimate still uses $Cdr/\ell_k$ up to a factor two, while interpolation of the coefficients uses the original $r$. Monotonicity of probability norms gives the result. The canonical estimate at a larger power also handles the tails of any other fixed admissible cost as before.
