# The first unequal information moment determines the cost of a catalyst

Let $p,q$ be fixed finite probability vectors, ignoring zero entries. For a probability vector $z$ define

$$
 B_z(p,q)=\sum_i\sqrt{(p\otimes z)^\downarrow_i(q\otimes z)^\downarrow_i},
 \qquad B_N=\max_{|\mathrm{supp}(z)|\le N} B_z(p,q).
$$

Sort in decreasing order and pad with zeros. Thus $B$ is the affinity, or unsquared overlap. We prove a sharp asymptotic law, then translate it to finite spectral witnesses for simultaneous rounding. All logarithms are natural.

## The moment law

Write

$$
 m_j(p)=\sum_i p_i(-\log p_i)^j .
$$

If the positive entries agree as multisets then $B_N=1$. Otherwise let $d\ge1$ be the first order with $m_d(p)\ne m_d(q)$ and put $\Delta=m_d(p)-m_d(q)$. Such an order exists, since a measure on a fixed finite set of real numbers is determined by polynomial integrals. The mass at $a$ in the information distribution determines the multiplicity of $e^{-a}$ by division by $e^{-a}$.

Define a universal one-dimensional constant

$$
 J_d=\inf_f \int_0^1\frac{(f^{(d)})^2}{f}\,du ,
$$

using smooth probability densities positive in $(0,1)$ and equal near each endpoint to a positive multiple of $[u(1-u)]^m$ for some integer $m>2d+2$. Smoothness here is on the closed interval, with derivatives at the ends taken from inside. The same exponent is used at both ends and may depend on $f$.

**Theorem.** We have $0<J_d<\infty$ and

$$
 \boxed{\displaystyle
 \lim_{N\to\infty}(\log N)^{2d}(1-B_N)
       =\frac{\Delta^2}{8(d!)^2}J_d .}                              \tag{1}
$$

In particular $J_1=4\pi^2$. Unequal entropies give the constant $\pi^2(H(p)-H(q))^2/2$ at order $(\log N)^{-2}$. Equal entropies with distinct information variances give order $(\log N)^{-4}$. Higher agreements continue the same law.

This is a problem of matching products with the same auxiliary probability vector. Its interpretation for pure bipartite states is the local-unitary form of [van Dam and Hayden's entanglement embezzlement](https://arxiv.org/abs/quant-ph/0201041). See also [George and Chitambar on zero-communication transformations](https://arxiv.org/abs/2301.04735). The auxiliary must be returned in the target product. No measurement, communication or general local channel is included in (1).

## A dual description of the constant

For a probability measure $\nu$ supported on $[0,1]$ let $J(\nu)$ be the smallest constant in

$$
 \left|\int \varphi^{(d)}\,d\nu\right|^2\le J(\nu)\int \varphi^2\,d\nu
 \qquad(\varphi\in C_c^\infty(\mathbb R)).
$$

It may be infinite. Taking a test equal to $u^d$ near the interval gives $J(\nu)\ge(d!)^2$. For densities in the definition of $J_d$, integration by parts gives $J(f\,du)=\int (f^{(d)})^2/f$. Equality follows by approximating $f^{(d)}/f$ in $L^2(f\,du)$ by smooth compactly supported tests in the interior. The powers at the ends make the integral finite.

We claim $J_d=\inf_\nu J(\nu)$. Push any finite-energy measure into $[2\delta,1-2\delta]$ by affine contraction, increasing the constant by at most $(1-4\delta)^{-2d}$. Convolve with a smooth probability density supported on $[-\delta,\delta]$. This does not raise the constant, by applying the defining inequality to translated tests and averaging with Cauchy–Schwarz. Finally mix in an arbitrarily small proportion of the normalized polynomial density $[u(1-u)]^m$. The functional $J$ is convex under mixtures by the same inequality. The result has the required endpoint behavior. Letting the mixing amount and then $\delta$ decrease to zero proves the claim.

For $d=1$ the integral is $4\int |(\sqrt f)'|^2\ge4\pi^2$ by the Dirichlet inequality on the interval. Conversely $2\sin^2(\pi u)$ extended by zero has dual constant at most $4\pi^2$ by integration by parts, giving equality.

## Lower bound for arbitrary auxiliary vectors

Take $L=\log N$ and any sequence of admissible $z$ as $N\to\infty$. The measures

$$
 \nu_L=\sum_j z_j\,\delta_{-\log z_j/L}
$$

are probabilities on the nonnegative half-line, omitting zero entries. Their mass above $1+\delta$ is at most $N^{-\delta}$. Along a subsequence attaining the lower limit in (1) for optimal vectors we may therefore take a weak limit $\nu$ supported on $[0,1]$. If that lower limit is infinite there is nothing to prove in this direction.

Write $a_i,b_i$ for the two sorted product lists. For a smooth compactly supported test $\varphi$ set $g_L(w)=w\varphi(-\log w/L)$ with $g_L(0)=0$. Taylor expansion before sorting gives

$$
 \sum_i(g_L(a_i)-g_L(b_i))=
 \frac{\Delta}{d!L^d}\int\varphi^{(d)}\,d\nu_L+O(L^{-d-1}).          \tag{2}
$$

Indeed tensoring adds the information of the fixed factor, and all the lower moments cancel. The remainder is uniform in the auxiliary law.

Write the left side as $\sum_i(a_i-b_i)c_i$, taking divided differences of $g_L$, or the derivative at coincident arguments. For $w_i=\max(a_i,b_i)>0$,

$$
 c_i=\varphi(-\log w_i/L)+O(L^{-1})
$$

uniformly. The derivative is $\varphi-\varphi'/L$ at the log coordinate. In averaging it between the arguments the average of $\log(w_i/u)$ is at most one, since this holds even on the full interval $(0,w_i)$. Ignore double zeros.

Cauchy–Schwarz now bounds the square of (2) by

$$
 2(1-B_z)\sum_i(\sqrt{a_i}+\sqrt{b_i})^2 c_i^2 .
$$

The sum is at most $4\int\varphi^2\,d\nu+o(1)$. To see this, replace the squared factor by $2(a_i+b_i)$. Replacing the log of $w_i$ in each term by that of its own positive weight costs $O(1/L)$ in total, since $v\log(w_i/v)\le w_i/e$ for $0<v\le w_i$ and $\sum w_i\le2$. The two product measures on the scaled log coordinate converge to $\nu$, since the extra shifts are bounded multiples of $1/L$. This proves the estimate.

Multiplying by $L^{2d}$ and taking limits gives the defining dual inequality with constant at most $8(d!)^2\liminf L^{2d}(1-B_N)/\Delta^2$. This proves the lower bound including the constant.

## Continuous lists for the upper bound

Fix an admissible $f$ and extend it by zero outside the unit interval. We use a parameter $L$ tending to infinity, with the final list length chosen later. On the log coordinate $s$ use the mass density

$$
 f_L(s)=L^{-1}f(s/L).
$$

A continuous auxiliary list has entries $e^{-s}$ in quantity $e^s f_L(s)\,ds$. Precisely, order the entries by increasing $s$ and use cumulative quantity as the rank coordinate. The integral of the list over rank is one. Tensoring by $p$ makes disjoint scaled copies and rearranges them in decreasing order. Write $\alpha_i=-\log p_i$. The new mass density and cumulative rank are

$$
 F_p(s)=\sum_i p_i f_L(s-\alpha_i),\qquad
 C_p(s)=\int_{-\infty}^s e^u F_p(u)\,du .
$$

Use the analogous expressions for $q$. These describe the sorted continuous products exactly. Thus at a common rank $C_p(s)=C_q(s+\delta)$ the two prices are $e^{-s}$ and $e^{-s-\delta}$. Lists beyond their final rank are padded with zeros.

## Estimating the shift at equal rank

For $0<s<L$ write $r(s)=\min(s,L-s)$. We show that on $A\le s\le L-A$, for a sufficiently large fixed $A$, the common rank exists and

$$
 |\delta(s)|\le C r(s)^{-d},\qquad
 \lim_{L\to\infty}L^d\delta(Lu)=
 \frac{(-1)^d\Delta}{d!}\frac{f^{(d)}(u)}{f(u)}
 \quad(0<u<1).                                                    \tag{3}
$$

Constants may depend on $p,q,f$. First $F_p(s)$ and $F_q(s+v)$ for $|v|\le1$ are comparable to $L^{-1-m}r(s)^m$ in that interval. This uses the positive interior and the prescribed endpoint powers, taking $A$ larger than twice every fixed information shift plus two. Next, with $D(s)=e^{-s}(C_p(s)-C_q(s))$,

$$
 D(s)=\int_0^\infty e^{-w}\big(F_p(s-w)-F_q(s-w)\big)\,dw,\qquad
 |D(s)|\le C L^{-1-m} r(s)^{m-d}.
$$

Indeed Taylor expansion of the shifted densities through order $d-1$ cancels by the moment equalities. At any intermediate point $v$ of the expansion inside $[0,L]$, the $d$th derivative of $f_L$ is bounded by $C L^{-1-m}r(v)^{m-d}$, and outside it is zero. Here $r(v)\le r(s)+w+C$ by boundedness of the shifts. Integration with the exponential weight gives the bound. At a fixed interior proportion the expansion through order $d$ and dominated convergence give

$$
 L^{d+1}D(Lu)\ \longrightarrow\ (-1)^d\Delta f^{(d)}(u)/d!.
$$

The scaled integrand without $e^{-w}$ is uniformly bounded by the global derivative bound. Finally solve

$$
                 \int_0^{\delta(s)} e^v F_q(s+v)\,dv=D(s).
$$

The lower bound on the integrand for $|v|\le1$ and the estimate of $D$ guarantee a unique solution there when $A$ is sufficiently large, with the stated uniform bound. At $s=Lu$ use $L F_q(Lu+v)\to f(u)$ uniformly for $|v|\le1$ and $\delta(Lu)\to0$. This proves (3).

Half the squared $L^2$ distance between the square roots of the two lists equals one minus their overlap. Its part from the indicated central ranks is

$$
 \tfrac12\int_A^{L-A} F_p(s)\big(1-e^{-\delta(s)/2}\big)^2\,ds .
$$

The omitted contribution is $O(L^{-m-1})$. Indeed the total mass in each excluded end interval for the first list is of that order. The matching cutoffs for the second list are within one log unit of the first by (3), so its omitted mass obeys the same bound, including any unmatched ranks. The squared difference is at most the sum of the entries.

Multiply the integral by $L^{2d}$ and substitute $s=Lu$. The resulting integrand is bounded by a constant times $\min(u,1-u)^{m-2d}$, by (3). Consequently the limit of the scaled loss is

$$
                  \frac{\Delta^2}{8(d!)^2}\int_0^1\frac{(f^{(d)})^2}{f}.
$$

## Rounding the list to finitely many entries

Increase every log coordinate by $S=(2d+3)\log L$, multiplying quantities by $e^S$ and dividing prices by $e^S$. The overlap is unchanged. The auxiliary list now has length at most $e^{S+L}$, integral one, and maximum entry at most $e^{-S}$. On each unit interval of rank replace the decreasing list by its right-hand limit at the left endpoint, padding with zeros after the last rank. This upper step approximation costs at most $e^{-S}$ in $L^1$ by telescoping consecutive drops. Normalize it to integral one, at total $L^1$ cost at most $2e^{-S}$.

The result is a discrete probability vector with at most $\lceil e^{S+L}\rceil$ entries. The $L^2$ error of the square roots is at most $\sqrt{2e^{-S}}=o(L^{-d})$ by the elementary square-root inequality. Tensoring with either probability vector preserves this distance before sorting. Sorting cannot increase it, because matching in the same order maximizes the integral of the product. The latter follows by integrating the intersection measures of superlevel sets, each maximized by nested initial intervals. Thus the triangle inequality changes the square-root distance between products by $o(L^{-d})$, preserving the leading squared-distance constant.

Take $L=\log N-(2d+4)\log\log N$ for large $N$. Then the list fits the length budget and $L/\log N\to1$. Taking the infimum over $f$ proves (1).

## Every moment order occurs

For any $d\ge1$ take $d+1$ distinct positive probabilities with sum one. On the positive orthant consider the map with coordinates $m_0,\ldots,m_d$, where $m_0$ is total mass. The $j$th derivative row evaluates the monic degree-$j$ polynomial $X^j-jX^{j-1}$ at the information values, using one for $j=0$. This Jacobian is invertible by Vandermonde. The inverse function theorem permits varying the last moment while fixing all earlier ones, including total mass. Hence examples occur at every order. No fixed finite $N$ achieves exact agreement in these examples, since adding the same independent information variable to both laws preserves their first unequal moment difference.

## Two interpretations

**Pure states.** Take $p,q$ to be squared Schmidt coefficients. For a product with auxiliary squared Schmidt coefficients $z$, the two sorted Schmidt lists consist of the square roots of our product lists. The maximal absolute overlap under local unitaries equals their inner product. Indeed after diagonalization the triangle inequality bounds the overlap by the sum of pairwise Schmidt products weighted by $|U_{ij}V_{ij}|$ for the two change-of-basis matrices. These weights have every row and column sum at most one by Cauchy–Schwarz. Each rectangle of the first $k$ rows and first $l$ columns therefore has sum at most $\min(k,l)$. Expanding decreasing sequences as positive sums of initial-segment indicators gives the desired upper bound. Matching the bases attains it. Add unused local dimensions as needed. For squared fidelity the leading constant of the loss is twice (1).

**Finite spectral witnesses.** Use two sites, each with distinct outgoing letters indexed by $i$ and incoming letters indexed by $j$. Include in both directions every test pairing outgoing $i$ at the source with incoming $j$ at the destination, at price $1/(p_i q_j)$. The threshold of [the entropy formula](EntropyRounding.md) is $1/4$. Give each site probabilities $p_i/2,q_j/2$, and use test probabilities $p_i q_j/2$ in each direction. These choices attain both sides of that formula.

For the finite witnesses of [Hypergraphs.md](Hypergraphs.md) write $R_N$ for the best normalized quotient at this threshold with at most $N$ vertices. Then

$$
                    B_{\lfloor N/2\rfloor}\le R_N\le B_N
                    \qquad(N\ge2).
$$

In fact a unit total mass $z$ on vertices makes each directed edge from $v$ to $w$ with labels $i,j$ contribute $\sqrt{z_v p_i z_w q_j}$. No outgoing or incoming slot can be used twice. This is a partial matching of the product lists, hence bounded by sorted matching. Conversely take two copies of each auxiliary coordinate, one per site, each with half its mass. Use a sorted matching from the first copy to the second, and repeat in the opposite direction, omitting zeros. These are admissible incidences and give precisely the original overlap. This proves both bounds and transfers (1) unchanged to $R_N$.

Thus the least number of vertices for quotient at least $1-\varepsilon$ satisfies

$$
 \lim_{\varepsilon\downarrow0}\varepsilon^{1/(2d)}\log N(\varepsilon)
   =\left(\frac{\Delta^2 J_d}{8(d!)^2}\right)^{1/(2d)}.
$$

This follows by monotonicity and the two-sided asymptotic. Requiring the incidence graph to have girth greater than $g=o(\varepsilon^{-1/(2d)})$ leaves the limit unchanged by the bounded-degree cover construction in [GirthSize.md](GirthSize.md). The equal-entropy cases distinguish infinitely many growth exponents even though every system here has the same numerical rounding threshold.
