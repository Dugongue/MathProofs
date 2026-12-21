# Adaptive random holes leave full-dimensional families of copies

Fix $a_i>0$ bounded, with at most $m$ terms in each dyadic amplitude band $[r,2r)$. Put $I=[1,2]$. For each $i$ take a real continuous function on $I$ satisfying
$$
 |u_i(s)|\le C a_i,\qquad |u_i(s)-u_i(t)|\ge C^{-1}a_i |s-t|.
$$
In particular, this includes any finite family of geometric-gap sequences moving with common scale and arbitrary fixed nonzero coefficients, listed together.

Remove intervals $(Z_j,Z_j+\ell_j)$ with prescribed lengths $0<\ell_j\le1$. Their positions may be chosen adaptively. Assume that given the preceding choices the law of $Z_j$ has a density on the line bounded by a deterministic number $B_j\ge1$, and that
$$
 \sum_j B_j\ell_j<\infty.
 \tag{1}
$$
Denote the closed remainder by $F$.

**Theorem.** Almost surely, for almost every $x\in F$, for arbitrarily small $v>0$ the set of $s\in I$ satisfying
$$
           x+v u_i(s)\in F \quad\text{for every }i
$$
has Hausdorff dimension one. One may require $v$ to lie in any fixed sequence tending to zero. One may also delete an additional sequence of adversarially placed open intervals of lengths $h_j$ satisfying $\sum_j h_j^\delta<\infty$ for some $0<\delta<1$, even chosen after the random process. The base must then be retained by these deletions too. The almost sure assertion for this last extension holds simultaneously for every such additional sequence, with the null set of bases allowed to vary.

This gives a sufficient condition for embedding in a random host. In particular independent uniform starts on a bounded interval work with any summable sequence of lengths, even if its logarithmic moment diverges. No positive lower bound on the length remaining is assumed. One obtains a positive host in the unit interval, for example, if the total lengths are below one. Compare the exact single-fibre test in [Scale capacity](ScaleCapacity.md) and the overlap estimate of [Moving capacity](MovingCapacity.md). Adaptation here prevents factoring the two-point probabilities as independent products.

## Separating rare high concentrations

Write $w_j=B_j\ell_j$. For a sufficiently small fixed $d>0$ call an index heavy if
$$
 w_j(1+\log(1/\ell_j))>d .
$$
The heavy lengths are summable to every positive power, since $\ell^\delta(1+\log(1/\ell))$ is bounded on $(0,1]$. Set them aside together with any extra adversarial intervals. Their locations are still revealed to the process.

Only test the remaining, light intervals with $j\ge N$. For a fixed $x$, $0<v\le1$ and parameter $s$, let $U_j(s)$ be the set of starts hitting at least one of $x$ and $x+v u_i(s)$. Then
$$
 |U_j(s)|\le C_0\ell_j (1+\log(1/\ell_j)).
$$
Indeed amplitudes $v a_i<\ell_j$ give starts in one interval of length $O(\ell_j)$, and only $O(1+\log(1/\ell_j))$ others remain. Thus the conditional failure probability $p_j(s)$ at a tested step is bounded by $1/2$ if $d$ is small enough. Use jointly measurable versions, obtained by integrating the given transition kernels over the start sets. The countable history spaces are standard Borel, so conditional distributions may also be chosen in this form.

Put
$$
 D_j(s,t)=\ell_j^{-1}|U_j(s)\cap U_j(t)|.
$$
The overlap estimate (2) of [Moving capacity](MovingCapacity.md) gives
$$
 |\{(s,t)\in I^2:D_j(s,t)>z\}|\le C_1 e^{-c_1 z}.
$$
Including the base adds at most one to the earlier normalized overlap. The required small interval bound follows from the inverse Lipschitz inequality.

## A martingale with conditional normalization

Start with Lebesgue probability on $I$. At each tested step multiply the density at $s$ by the indicator of passing, divided by $1-p_j(s)$. At untested steps leave it unchanged. This gives a measure-valued martingale in the full history. For each pair of parameters the conditional expected product of the two multipliers is
$$
 1+\frac{\Pr(\text{both fail}\mid\text{past})-p_j(s)p_j(t)}
         {(1-p_j(s))(1-p_j(t))}
 \ \le\ \exp(4 w_j D_j(s,t)).
$$
By iteration, the expected pair density at every truncation is bounded by
$$
 H_N(s,t)=\exp\left(4\sum_{j\ge N,\ \mathrm{light}}w_j D_j(s,t)\right).
$$
Write $W_N=\sum_{j\ge N} w_j$. Jensen applied to the weights divided by $W_N$ (assign missing weight to zero) and the exponential tail bound give
$$
 \int_{I^2} H_N\le 1+O(W_N)
$$
uniformly in $x,v$ for large $N$. Moreover for each such $N$ the function $H_N$ has finite moments of every fixed order with bounds uniform in $x,v$. Take a further tail whose total weight times four times the order is below $c_1/2$, then bound the finitely many earlier $D_j$ by $C_0(1+\log(1/\ell_j))$.

The martingale therefore has a weak limit $\mu_{N,v}$ of expected mass one and second moment of mass at most $1+O(W_N)$, supported on parameters passing all tested steps. This follows from $L^2$ martingale convergence on a countable dense set of continuous functions, using closedness of each success set. For every $0<\alpha<1$ its expected $\alpha$-energy is bounded by a constant $C_{N,\alpha}$ uniform in $v,x$. Indeed integrate the pair bound against $|s-t|^{-\alpha}$, apply Hölder with an exponent on this last factor strictly between one and $1/\alpha$, and pass to the limit by bounded continuous kernel truncations. Almost surely each of the countably many limiting measures for the given sequence of $v$ and integer cutoffs has finite energies at all rational exponents between zero and one.

For almost every base there is a subsequence of $v$ for one cutoff $N$ on which the masses are bounded below by $1/2$ and the $\alpha$-energies are bounded above by a common finite constant, for any chosen rational $0<\alpha<1$. Indeed by Chebyshev and Markov the probability for each fixed $v$ of mass at least $1/2$ and $\alpha$-energy at most $N(1+C_{N,\alpha})$ is at least $1-O(W_N)-1/N$. The same lower bound holds for this occurring infinitely often by the reverse Fatou inequality for indicators. Take the union over $N$ and intersect over the countably many exponents. Apply Fubini on each bounded base interval. Measurability follows by taking countably many continuous test integrals for convergence and continuous truncated kernels for the energies.

## Inserting arbitrary thin deletions

Fix such a realization. Let the heavy and extra intervals be a single list of lengths $h_j$ summable to some power $0<\delta<1$. Take rational $\delta<\alpha<1$. Write $d_j(x)$ for the distance to interval $j$. For almost every retained base outside the endpoints,
$$
 \sum_j h_j^\alpha d_j(x)^{-\alpha}<\infty.
$$
Indeed integrate on the complement of the intervals inside each bounded base interval. The integral of $d_j^{-\alpha}$ there is uniformly bounded because $\alpha<1$.

Write $D_x$ for a positive uniform energy bound along the subsequence obtained for $\alpha$. In each measure discard the points where its $\alpha$-potential exceeds $8D_x$. This costs at most $1/8$ of mass. The restriction gives an interval $J$ mass at most $8D_x |J|^\alpha$, by evaluating the potential at any remaining point there.

To meet interval $j$ one needs $v a_i\ge d_j(x)/C$. The parameter preimage has diameter at most $C h_j/(v a_i)$. Thus the remaining mass lost to all such failures is at most
$$
 8D_x\sum_{i: \,v a_i\ge d_j(x)/C}(C h_j/(v a_i))^\alpha
 \le C' D_x (h_j/d_j(x))^\alpha
$$
by summing over doubled amplitude bands. A sufficiently late tail costs less than $1/4$ uniformly. All remaining finitely many intervals, including light indices below $N$, are missed for small $v$ by the endpoint condition. A positive part of the measure remains, retaining finite energies for all rational exponents below one. Hence the parameter set has dimension one. The proof of this last step was deterministic, giving the claimed simultaneous freedom.

The theorem controls adaptive positions with the explicit conditional density budget (1). It does not extend the conclusion to general deterministic positive-measure sets.
