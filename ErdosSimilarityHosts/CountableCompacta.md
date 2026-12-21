# Which families of compact sets have arbitrarily thin translation hosts?

Write $\mathcal K(X)$ for the nonempty compact subsets of a metric space with the Hausdorff metric. Fix a bounded family $\mathcal A\subset\mathcal K(\mathbb R^d)$, meaning that its union is bounded. A gauge is a continuous nondecreasing function $h$ vanishing at zero and positive elsewhere.

## Translation criterion

The following are equivalent.

1. Every member of the Hausdorff closure of $\mathcal A$ is countable.
2. For every gauge $h$ there exists a compact $E$ with $\mathcal H^h(E)=0$ containing a translate of every member of $\mathcal A$.
3. For every such $h$ there exists such an $E$ of Hausdorff dimension zero, and for each $A$ in the closure the set of $x\in[0,1]^d$ with $x+A\subset E$ contains a perfect set of packing dimension $d$.

The host can depend on the gauge. Finite sets becoming dense in an interval illustrate why the closure matters. Even finite patterns cannot meet condition 2 in that example.

### Necessity

Translations witnessing condition 2 lie in a bounded set for fixed $E$. Passing to a convergent subsequence for each limit pattern gives the same conclusion for the closure. An uncountable compact set $K$ carries an atomless probability $\mu$. Indeed, remove the union of all basic open sets meeting $K$ countably. The remainder in $K$ is nonempty, compact and has no isolated points. Recursively split into two disjoint smaller closed neighborhoods meeting this remainder in their interiors, of diameters tending to zero, and take the image of fair coin measure on paths.

Then $m(r)=\sup_x\mu(\overline B(x,r))$ tends to zero by compactness and absence of atoms. A continuous majorant gauge exists by linear interpolation with values $m(2^{1-j})+2^{-j}$ at $2^{-j}$ for $j\ge0$, extended increasingly. Every cover of $K$ costs at least one for this gauge. Translation preserves this lower bound.

### Construction

Enclose the union in $[-R,R]^d$. The closure of the family is compact by compactness of the hyperspace of that cube. For **any** sequence of positive radii $\delta_i$ there is a finite $N$ such that each pattern in the closure can be covered by $N$ open balls of radii $\delta_1,\ldots,\delta_N$ with centers in the ambient cube. Indeed, assign one ball to each point and take a finite subcover. Coverability by the first $N$ balls with freely chosen centers is an open condition on compact sets. The increasing open cover therefore stabilizes.

Use closed axis-parallel cubes for translations, initially the unit cube. At stage $k\ge1$ the parent side $a$ is common to all patterns. Take an integer $B\ge 2^k a^{-k}$ and retain the central third in every coordinate of every cell of the regular $B^d$ subdivision of each parent. Each branch now has side $r_0=a/(3B)$.

Before consulting any pattern, recursively lay out the following infinite list. Take the lattice of mesh $s_i=r_{i-1}/20$ in $[-R-2,R+2]^d$. Around each lattice point put a closed cube of side $4r_i$ where $0<r_i<s_i/100$ is so small that the diameter is below $2^{-k-i}$ and the **total** cost on this finite grid for the gauge
$$
u\mapsto h(u)+u^{1/k}
$$
is below $2^{-k-i}$. Set $\delta_i=r_i/4$. Take the uniform $N$ above and let $E_k$ be the union of the cubes on grids $1,\ldots,N$.

For each pattern choose its cover with centers $c_i$. In every current translation cube of side $r_{i-1}$ retain a cube of side $r_i$ centered at $q-c_i$, where $q$ is the grid point nearest in sup norm to the old center plus $c_i$. The center moves by at most $s_i/2$ in sup norm, so the new cube fits. Throughout it every point of the pattern in ball $i$ lands inside the target cube around $q$. Do this successively through $N$. The next stage starts with side $r_N$.

Thus every surviving translation sends the whole pattern into $E=\bigcap_k E_k$. The stage covers prove both claimed null estimates, using $1/k<p$ eventually for each fixed positive power $p$. The translation limit set is compact and perfect. Every nonempty relatively open piece contains an entire descendant tree and hence, for all large stages, at least $B^d$ points separated by $a/(3B)$. Since $\log(3/a)/\log B\to0$, each such piece has upper box dimension $d$. The countable-cover characterization of packing dimension and Baire's theorem give packing dimension $d$ (take relative closures of covering pieces, which preserves upper box dimension). See [Tricot, Two definitions of fractional dimension](https://doi.org/10.1017/S0305004100059119).

## Prescribed rates in every dimension

Fix countably many positive envelopes $\beta^{(j)}_i\to0$. There is a compact dimension-zero, $h$-null set in the unit cube that contains a translate of
$$
\{0\}\cup\{t v_i:i\ge1\}
$$
for **every** $j$, every sequence $\|v_i\|\le C\beta^{(j)}_i$ with finite $C$, and every sufficiently small $|t|$ depending only on $j,C$. For each such choice the translations contain a perfect set of packing dimension $d$.

Indeed for $C=1$, $t=1$ and fixed $j$ the family is a compact continuous image of the product of the closed velocity balls, by the uniform tail bound. Apply the theorem and contract and translate the resulting hosts by positive factors $\lambda_j\le1$ into cubes of diameter tending to zero at the origin. Adjoin the origin. Contractions preserve gauge nullity, and $|t|C\le\lambda_j$ suffices by rescaling velocities. More generally the shrinking union works for any countable union of compact families of countable compacta if a free similarity is allowed.

This gives a thin-host version of the higher-dimensional direction in [Yang, Theorem 1.2 and §1.3.2](https://arxiv.org/pdf/1901.06429). Compare finite-pattern small sets in [Molter and Yavicoli](https://arxiv.org/abs/1610.03804). The key uniformity here is the finite initial segment of an arbitrarily fast shrinking list for a whole compact family. No priority claim is intended.

These statements build specially chosen hosts. The Erdős similarity question requires an avoiding host of positive measure for each infinite pattern, a different quantifier order.
