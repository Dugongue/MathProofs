# Commuting geometry, algebra powers and spectral fluctuations

Twenty informal proofs connecting projective schemes, finite groups, smoothable algebras, tensor extraction and probability. These are arguments for review. Independent verification and priority remain open.

## Where to start

**[Theorem 20](Synthesis.md)** gives one standard graded algebra with three simultaneous properties. The schemes of zero-product subspaces in degree one can be prescribed in a Grassmannian family. The asymptotic rank of multiplication reaches the sharp cubic exponent. The smallest smoothable cover has quadratic size in the dimension of the algebra. The field is algebraically closed of characteristic different from two.

**[Theorems 5–9](Covers.md)** concern actual powers of a fixed algebra. Higher multiplication detects the minimum cover length at finite arity. Both border and ordinary partially symmetric ranks at linear arity recover the regularized exponent. A separate theorem gives a finite catalytic characterization.

**[Theorems 10–13](Extraction.md)** give a sharp finite-field inequality, a second-order dichotomy for assisted extraction, uniform stability of spectral points near a saturated identity edge and an exchange bound with explicit error.

## Proof index

| File | Theorems |
| --- | --- |
| [Commuting subspaces](Commuting.md) | 1. Simultaneous prescription of commuting Grassmannians. 2. Centralizer strata. 3. Several point-count zeta functions from one conjugacy distribution. 4. Maximal commutator exponent with the same geometry. |
| [Smoothable covers](Covers.md) | 5. Finite detection. 6. Nilpotence-degree bound. 7. Powers of one algebra. 8. Gorenstein extension. 9. Catalytic characterization. |
| [Identity extraction](Extraction.md) | 10. Sharp finite-field loss at every power. 11. Bounded versus square-root loss. 12. Dimension-uniform spectral stability. 13. Finite exchange of diagonal and bipartite resources. |
| [Metrics and fluctuations](Fluctuations.md) | 14. Finite directed metrics. 15. Exact finite orders. 16. Spectral minimax and a support gap. 17. Fluctuation law. 18. Fixed half-normal example. 19. Compact Gaussian support laws. |
| [Combined construction](Synthesis.md) | 20. Prescribed zero-product schemes with extremal multiplication exponent and quadratic cover cost. |

## Conventions and inputs

Three-tensors have labeled legs. Restriction means applying linear maps on those legs. Write $\boxtimes$ for grouped product, $\oplus$ for direct sum, $\Delta_d$ for the diagonal of size $d$, and $E_{ij}(d)$ for a size-$d$ identity on two legs with a scalar on the third. A tensor is concise when all its flattenings have full row rank. Binary means zero-one entries. Unless qualified, $R$ denotes asymptotic tensor rank, the limit of the $k$th roots of ordinary ranks of grouped powers. Logs are natural.

We use [Strassen's asymptotic spectrum theorem](https://doi.org/10.1515/crll.1988.384.102) in the formulation surveyed by [Wigderson and Zuiddam](https://doi.org/10.1090/bull/1880). Spectral points $F$ are nonnegative normalized functions on tensor types, monotone under restriction, additive on direct sums and multiplicative on grouped products. They take the scalar unit to one and zero to zero. Their values on nonzero tensors lie between one and ordinary rank. Hence the spectrum is compact by the closed defining conditions in the product of those intervals. We use $R(T)=\max_F F(T)$ and comparison by all points for asymptotic restriction with subexponential diagonal overhead. The values of $F$ and $R$ are subadditive on ordinary sums by folding the direct sum. For $F$ the notation $F(E_{ij}(d))$ is independent of the representation of the identity by bases.

We also use the rectangular theorem of [Alman, Conner, Michałek and Vassilevska Williams, *The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1). On triangular logarithmic dimensions the upper bound for log rank is the smallest enclosing diameter $D$ of the triangle, with matching limiting exponent over every fixed field. In particular $D(1,1,t)=2/\sqrt{4-t^2}$ for $0\le t\le1$. The cubic exponent is $2/\sqrt3$. The extraction chapter includes its own matrix-space filtration argument. The probability arguments use the classical Berry–Esseen theorem, multinomial central limit theorem and finite-dimensional minimax.

## Separation input for the probability chapter

Here is the construction behind the finite families used in Theorems 14–19. For any fixed finite number of blocks take distinct scalene acute shapes $a_s$ near equilateral with $D(a_s)=1$, in one strict ordering chamber. Use the sines of ordered angles near $\pi/3$ summing to $\pi$. Choose $\beta<1$ above every coordinate, arbitrarily close to $\sqrt3/2$ by shrinking the patch.

For any distinct oriented shapes in this list including their permutations, $D(a+b)<2$. Indeed $D(v)^2$ is the maximum over probability triples $p$ of $4\sum_{\rm cyc}p_jp_kv_i^2$. The expression is four times the weighted variance of the vertices. The enclosing radius bounds the variance, with equality by using boundary weights with barycenter the center. In the acute case all maximizing weights are positive. If the midpoint had diameter one, a maximizing quadratic there would maximize at both endpoints and vanish on their difference by the parallelogram identity. This forces equality of the oriented triples.

For a fixed base $d$ choose a near-extremizer of shape $\lfloor d^{a_s}\rfloor$ coordinatewise. Its $k$th power is constant on histograms of letter triples, as in [Kaski and Michałek](https://doi.org/10.4230/LIPIcs.ITCS.2025.64). For $h$ entries there are at most $(k+1)^h$ histograms. Subadditivity applied to the weighted sum of their binary indicators supplies one indicator with asymptotic rank at least the original asymptotic rank to power $k$ divided by $(k+1)^h$. Set $k=\lfloor\log_d n\rfloor$ and take $d$ increasing sufficiently slowly. This yields ordered binary blocks of rank $n^{1+o(1)}$ in dimensions bounded by $n^{a_s}$. Any two different orientations, even of the same scalene shape, have product rank at most $n^{2-\delta}$ for some fixed $\delta>0$ by the strict diameter inequality.

For symmetric examples put each block on three disjoint alphabets within $\lceil n^\beta\rceil-1$ coordinates and include all six permutations. Adjoin a coordinate $z$ with ones at $(z,z,z)$ and all permutations of $(i,i,z)$ for old $i$. This preserves binary entries and gives identity slices. The resulting $B_s$ have common side $\lceil n^\beta\rceil$ and $R(B_s)=n^{1+o(1)}$ by restriction and subadditivity. For different blocks the 36 oriented products have the preceding strict bound. Padding has ordinary rank $O(n^\beta)$ per block. Thus for some $\eta>0$ and all sufficiently large $n$,
$$
R(B_s\boxtimes B_t)\le n^{-\eta}R(B_s)R(B_t)\qquad(s\ne t).
$$
This argument is for fixed list size. For growing nets the scale is chosen separately at each stage.
