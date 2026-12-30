# Fourteen variables via a separate projection for each omitted leaf

The conclusion of [terminality in fifteen variables](../FifteenTrees/README.md) holds for **$n\ge14$**. For every smooth cubic $Y\subset\mathbf P^{n-1}$ over an algebraically closed field of characteristic zero, every degree $e\ge1$ and every $b_{\rm mark}\ge0$, the genus-zero stable-map stack with these data is integral, locally a complete intersection of dimension $(n-3)e+n-5+b_{\rm mark}$ and terminal in smooth charts. Its coarse space is integral with rational singularities.

The new point is a joint dimension bound on the two sets of multipliers for groups with an odd number of outgoing lines. We retain an extra diagonal tensor on the omitted leaf and use it to bound one coordinate projection of a rank stratum at a time.

## 1. Setup and target

Use the notation and estimates of [the eighteen-variable proof, §2](../SharperTrees/README.md) for the initial system (5) of [the general tree proof, §3](../GeneralTrees/README.md). There are $m\ge2$ lines at the contracted subtree. Work at length $N$ with fixed smoothing jets, total order $R_0$ and fixed transverse prefixes of lengths $a_i$, with $H=\sum_i a_i$. In the ring $A=k[t]/(t^N)$ let $A_i,B_i$ be the cubic and mixed trace multipliers, $b_i=N-\operatorname{ord} B_i$ and $b=\sum b_i$, with zero of order $N$. Write $s$ for the geometric rank of the cubic tensor in the translation variables after fixing the prefixes. This is the codimension of the pairs on which contraction into the third slot is zero.

In tangent rank one the bound of [the fifteen-variable proof, §3](../FifteenTrees/README.md) still applies, since the dimension $d=n-4$ of the smooth section is at least ten and the colour probability is at least $1/3$. Consider henceforth tangent rank zero, so $d=n-2\ge12$. Set $x=s/d$. For fixed $(B_i)$ write $S$ for the locus of $(A_i)$ giving rank at most $s$ and assume it is nonempty. We claim
$$
 b+\dim S\le 3x+R_0+6H .
 \tag{1}
$$
Recall the two bounds from the eighteen-variable proof,
$$
 \dim S\le x+3H,\qquad
 b\le x/\theta+R_0+3H,\qquad \theta=\lfloor m/2\rfloor/m .
$$
Thus (1) holds for even $m$. It also holds in all cases with $b\le2x+R_0+3H$. For the remaining case put $m=2k+1$ with $k\ge1$.

## 2. Projection and rescaling

Fix a leaf $\ell$. Split the other leaves into two sets $I,J$ of size $k$ by alternating in a linear order in which each descendant set is consecutive, first removing $\ell$. Allow either choice of the first colour. Write $\Delta_e$ for the number of descendants of the internal edge $e$ in $I$ minus the number in $J$. Put
$$
 L_{I,J}=
 \sum_{i\in I}(b_i-2a_i)
 -\sum_{j\in J}(\operatorname{ord}\tau_j+a_j)
 -\sum_e\frac{\Delta_e^2-\Delta_e}{2}\operatorname{ord}\sigma_e ,
$$
using terminal parameters $\tau_j$ and internal parameters $\sigma_e$. On restricting the first two tensor slots to $I$ and the third to $J$ the rank is at least $dL_{I,J}$ by the mixed minor estimate. Write $\pi_\ell$ for projection onto $A_\ell$. We prove
$$
 \dim\pi_\ell S\le x-L_{I,J}+3a_\ell .
 \tag{2}
$$

Instead restrict the first two slots to $I\cup\{\ell\}$ and the third to $J\cup\{\ell\}$. Among diagonal multipliers **only** $A_\ell$ occurs. This restricted tensor therefore has rank at most $s$ over the entire affine closure of $\pi_\ell S$, since the rank bound is closed by projectivizing the bilinear zero equations. No control of the other diagonal multipliers is required.

If this closure has positive dimension, take a point at infinity of its projective closure. Along a curve approaching that point, write $A_\ell=z^{-r}U(z)$ with $r>0$ and $U(0)\ne0$ in the vector space $A$. Such a curve is obtained by intersecting through the point with general hyperplanes on a component meeting the affine open, then normalizing. Use a ramified parameter change so $r$ is divisible by three. In **all three slots** multiply the coordinates of leaf $\ell$ by $z^{r/3}$, leaving every other coordinate unchanged. At nonzero parameter this preserves rank. Every mixed term involving $\ell$ tends to zero since the $B_i$ are fixed. The diagonal term on $\ell$ tends to the tensor with trace multiplier $t^{3a_\ell}U(0)$.

The limit is the direct sum of this diagonal tensor and the mixed restriction on $I,I,J$. Geometric ranks add since the two bilinear zero loci form a product. By the [diagonal block calculation](../ArbitraryCore/README.md) and closedness of the rank bound,
$$
 dL_{I,J}+d(N-\operatorname{ord} U(0)-3a_\ell)_+\le s .
$$
In particular all directions at infinity lie in the projectivization of the linear space of multipliers of length at most $x-L_{I,J}+3a_\ell$. Its affine dimension is at most this number. The hyperplane section at infinity thus gives (2) by the projective dimension theorem. If the projection has dimension zero, (2) follows directly from $x\ge L_{I,J}$.

## 3. Summation and terminality

For each omitted leaf average (2) over the two colour choices, then sum over omitted leaves. Each leaf appears with total weight $k$ on either side. Each internal edge has total coefficient at most $k$. Indeed after the omission its descendant discrepancy is zero for an even remaining count and has absolute value one otherwise. The latter contributes $1/2$ after the colour average and occurs for at most $m-1$ choices of omission. Consequently
$$
 \dim S\le\sum_\ell\dim\pi_\ell S
 \le m x-kb+kR_0+(3k+3)H .
$$
When $b\ge2x+R_0+3H$ we get
$$
 b+\dim S\le m x-(k-1)b+kR_0+(3k+3)H
 \le 3x+R_0+6H .
$$
This includes $k=1$ and proves (1).

The multipliers $(B_i)$ at the specified lengths range in dimension at most $b$. Thus (1) and the two-difference saving $s/4$ give exponent at most
$$
 R_0+6H+(3/d-1/4)s\le R_0+6H .
$$
The characteristic-zero dimension comparison via finite-field specialization is exactly that of [the general tree proof, §3](../GeneralTrees/README.md). All bounds are for fixed length and prior parameters, and the rank and fibre dimension conditions used in (1) are constructible. This gives the group cost $3mN+(n-11)H$ as in [the fifteen-variable proof, §3](../FifteenTrees/README.md).

The interpolation estimate for degree at least two still applies since $n-4\ge9$ and $n-13>0$. Thus by [the multiplicity argument, §4](../FifteenTrees/README.md) the partial smoothing slice has cost at least
$$
 (3e+1)N+(n-14)\sum H_D\ge(3e+1)N .
$$
With two or more unsmoothed edges this suffices by inversion of adjunction. If there is a moving group with just one unsmoothed edge in the whole tree, that edge must be its incoming edge from the positive root. There can be no other group or positive components besides the root and these lines, since each additional attachment would require another unsmoothed edge. Thus there are no individual child line losses to pay. The initial free vector still pays any incoming loss of the root itself. Its attachment to the group has positive order, giving at least $n-12\ge2$ extra cost already on the slice before removing the node divisor. A moving group always requires at least its incoming edge to remain unsmoothed. Without any moving group all edges are unsmoothed, and the zero- and one-node cases are covered as before by [terminality on the stable-map stack](../TerminalCubicMaps/TerminalTrees.md). This proves the stated result by the contact and adjunction argument of the general tree proof.
