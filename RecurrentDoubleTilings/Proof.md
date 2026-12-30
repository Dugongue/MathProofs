# Uniformly recurrent double tilings on the line

Let $\Omega\subset\mathbb R$ be measurable of measure one, possibly unbounded. A double tiling is a multiset $\Lambda$ with $\sum_{\lambda\in\Lambda}1_\Omega(t-\lambda)=2$ almost everywhere. Assume the **distinct** sites are uniformly separated. Multiplicity two at a site is allowed. Use the vague topology on counting measures. Uniform recurrence means the real translation hull is minimal.

**Theorem.** Every uniformly recurrent double tiling under this separation hypothesis has a positive half-integral period. Every such separated double tiling has a periodic tiling in its hull. In fact periodicity holds whenever the number of bipartite overlap components on distinct sites is constant throughout the hull.

No finite local complexity or bounded support is assumed. The proof extends the [level-one interpolation argument](../PeriodicConfigurations/Periodicity.md). At level two interchangeable packings can destroy the lower Gram bound. We separate these packings before applying interpolation.

Put $f=1_\Omega$, $S=\{\xi:\widehat f(\xi)\ne0\}$ with phase $e(-t\xi)$, $e(u)=\exp(2\pi i u)$. A translation bounded measure killed by convolution with $f$ annihilates all Schwartz tests with Fourier support compact in $S$, by Section 1 of the linked proof. Here $S=-S$ contains a neighborhood of zero. The fixed separation and multiplicity bound give vague subsequential compactness. Covering equations and packing inequalities pass to limits by testing on compactly supported smooth functions, controlling tails by a constant times the tail integral of $f$.

## 1. Interpolation and agreement on a tail

Suppose a separated reference set of sites $x_i$ has a lower bound for every finite coefficient list
$$
 \int\rho(\xi)\left|\sum_i a_i e(x_i\xi)\right|^2d\xi\ge b\sum_i |a_i|^2,\qquad b>0,\quad 0\le\rho\in C_c^\infty(S). \tag{1}
$$
Give these sites weights $m_i\in\{1,2\}$. Suppose a second configuration matches on a right tail with identical weights and sufficiently small displacements $\delta_i$. Suppose the difference of counting measures has a bounded primitive $P$ annihilating the indicated tests in $S$, equal there on the tail to the sum of weighted oriented intervals from sites to partners. Then the configurations coincide.

Indeed, as in Sections 3 and 4 of the linked proof the Gram matrix $G_{ij}=\int\rho(\xi)e((x_i-x_j)\xi)d\xi$ and its inverse decay rapidly in $|x_i-x_j|$. For the inverse conjugate by diagonal phases $e(x_j u)$, differentiate in operator norm using absolute row and column bounds, and differentiate the inverse. Thus
$$
 H_i(t)=\sum_j(G^{-1})_{ji}\int\rho(\xi)e((t-x_j)\xi)\,d\xi
$$
has $H_i(x_k)=\delta_{ik}$ with all derivatives rapidly decreasing about $x_i$ uniformly.

For large $x_i$ multiply by $w((t-x_i)/q)^{2q}$ with $q=\lfloor x_i\rfloor$ and $w$ the transform of an even smooth probability density supported sufficiently near zero. The test remains admissible, preserves cardinal values and first derivative decay, and is exponentially small for $|t-x_i|\ge x_i/8$. Let $r(L)$ be the supremum of absolute displacements for $x_i>L$, zero if empty. Testing $P$ gives
$$
 r(L)\le C r(3L/4)^2+C e^{-cL}.
$$
Indeed before $4x_i/5$ boundedness gives exponentially small cost, including any bounded cut error. Later the oriented integrals give only $m_i\delta_i$ to first order and squared errors with summable weights. The quadratic constant depends only on (1) and separation.
Small initial tolerance gives $r(L)\to0$ by taking limits. Choose $CA<1/4$, take $L_0$ large with $r(L_0)<A/2$ and $Ce^{-cL_0/2}<A/2$, then choose $0<\beta\le c/2$ small for $r(L)\le A e^{-\beta L}$ on $[L_0,2L_0]$ and propagate by induction. Thus $P$ has an exponentially integrable right tail. Its Fourier gap at zero forces it to vanish. The transform of $P(t)/(1+t^2)$ is holomorphic in an upper strip with continuous boundary values satisfying $F''=4\pi^2 F$ on the gap distributionally. Subtract the corresponding entire exponential combination and apply reflection and analytic uniqueness. Decay at both real ends forces that combination to vanish. This proves the assertion.

## 2. Persistence of interchangeable packings

Consider packings $A,B$ with equal covering functions whose union is separated with the given separation bound. If $A\ne B$, their symmetric difference meets every interval of some fixed length depending only on $\Omega$ and separation. Otherwise take intervals of arbitrarily large length avoiding that difference and recenter at the closest point of the difference to each interval. Reflecting the line and tile if necessary, the limiting difference measure is nonzero at the origin by separation and supported on the negative half-line. It has a Fourier gap about zero by local division. Convolution with a smooth compactly supported function of sufficiently small support gives a nonzero bounded function vanishing on a right tail with the same gap. This contradicts the one-sided uniqueness argument above.

Join two occurrences by an edge when their translated tiles overlap in positive measure. A coincident pair forms an isolated component. Every bipartite component gives equal packings on its two sides, since almost every covered point there belongs to exactly two tiles in that component. Call such a component proper if its sites are distinct. By the claim the number of proper bipartite components is uniformly bounded by the count in one fixed interval. In any translated limit retaining the two colors of a proper component they still give distinct equal packings. In particular their union contains a proper bipartite component, since it covers its region twice and has no edges to the remainder.


## 3. Families with no proper bipartite components

Consider a compact translation-invariant family of separated double tilings with the fixed separation and with no proper bipartite components. There is a uniform lower bound
$$
 \left\|\sum_i a_i f(\cdot-x_i)\right\|_2^2\ge c\sum_i |a_i|^2
$$
on distinct sites. Indeed the left side is a sum over edges of the overlap measure times $|a_i+a_j|^2$, with a coincident pair contributing $4|a_i|^2$. Every simple site has a path to an odd cycle. These witnesses have uniformly bounded length and span and uniformly positive edge measures. Otherwise root at a bad site and pass to a limit. The root stays simple by separation, and a finite witness there persists by continuity of overlaps. Along the path, around the odd cycle and back, the alternating sum of edge sums gives twice the starting coefficient. Cauchy–Schwarz and bounded reuse of each edge by the span and local count bounds prove the estimate.

This gives (1). For $U\subset\Omega$, the squared norm with $1_U$ in place of $f$ is at most $2|U|\sum|a_i|^2$ by multiplicity. Hence truncate $\Omega$ to a bounded piece with small remainder. Its transform has summable squared unit-interval suprema by the Sobolev inequality, and the exponential sum has squared integral at most $C\sum |a_i|^2$ on each unit interval by smooth majorization and separation. Plancherel and the triangle inequality therefore allow restriction to a fixed compact frequency interval with positive lower bound. Discard the part where $|\widehat f|$ is small using the unit-interval bound again, and majorize the retained weight smoothly inside $S$.

Index occurrences in increasing order, repeating doubles. As in Section 2 of the level-one proof, smoothing the counting measure with an even Schwartz probability density $\psi$ supported in frequency sufficiently near zero gives the constant two by local division. Comparing interval counts before and after smoothing gives bounded discrepancy by the local count bound and finite first moment. Thus $\lambda_i-i/2$ is bounded after choosing the first nonnegative occurrence as index zero. Take the compact closure of all such arrays and their index shifts, which translate sites by half-integers. The bounds persist.

For $F(t)=i-2t$ on $[\lambda_i,\lambda_{i+1})$, $F*\psi$ is constant, continuous in the array by dominated convergence and invariant under index shift. For two arrays with equal constants the difference $P$ of these primitives annihilates tests in $S$ by differentiation, local division and smoothing. It is the sum of oriented intervals between corresponding occurrences. Sufficient closeness at all nonnegative indices forces identical multiplicities on the tail by separation. Section 1 gives equality, including indexing since $P=0$.

Compactness on pairs with equal constants now gives a uniform $N$ such that closeness within the chosen tolerance on indices $0,\ldots,N$ forces closeness at $-1$. Otherwise a limiting pair contradicts the preceding assertion. In any finite list of distinct shifts of a single array each pair separates beyond tolerance somewhere in $[0,L]$ for sufficiently large common $L$. Backward propagation forces each pair to separate in $[L,L+N]$. Packing a fixed bounded cube bounds the list size uniformly. Thus all arrays have index periods bounded by one integer, giving a common half-integral period by taking a common multiple.

## 4. Removing the interchangeable components

The number of proper bipartite components cannot decrease on going to a hull member by Section 2, retaining all their colors simultaneously. In a minimal hull it is therefore constant. Suppose it is constant throughout the hull. In the original tiling replace every proper bipartite component by doubling one of its sides. This preserves the covering function. Repeat separately with the opposite choices.

Neither modified tiling has a proper bipartite component anywhere in its hull. Indeed in any translated limit retain also the original colors and the remainder. Each original proper component still accounts for at least one proper component, exhausting the count. The remainder has none, and the modified parts consist of coincident pairs only. Section 3 gives half-integral periods for both modified tilings. Their counting measures average to the original one, proving periodicity. Finally every compact translation hull contains a minimal subsystem, giving the assertion about arbitrary separated double tilings.
