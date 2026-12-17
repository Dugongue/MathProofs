# Valuations, containments and asymptotic resurgence

Use the flagged prime $P$ and positive dimensions of [Complexes](Complexes.md). The bar denotes integral closure. For a row set $T$ of a minor define

```math
 c_R(T)=\min\left\{\sum_{i\in T}x_i\ :\ x_i\ge0,\quad
 \sum_{i\in U}x_i\ge1
 \text{ whenever }U\subseteq T,\ |U\cap[1,j]|>R_j\text{ for some }j\right\}.
```

Use $c_S$ on column sets for the second matrix. These finite rational minima describe the exact valuation costs of individual minors. All arguments are symbolic.

## A triangular valuation lemma

Let $v$ be any discrete valuation nonnegative on the polynomial ring with $v(P)>0$. For a minor $M$ of $Y$ on rows $T$,

```math
 v(M)\ge v(P)c_R(T).
```

The infimum of the ratio over all such valuations is exactly $c_R(T)$. The same assertion holds for a minor of $Z$.

To prove the lower bound, restrict to the selected square matrix and use invertible column operations over the valuation ring to make it lower triangular. In each successive row choose an entry of smallest valuation among the remaining columns as pivot and clear that row to its right. The determinant is nonzero in the fraction field. Normalize the valuations of the diagonal entries by $v(P)$. Their sum is $v(M)/v(P)$. For any subset of row positions violating a prefix cap, take the principal subminor in those positions after triangularization. Before triangularization every minor of that row set vanishes modulo $P$ by expansion along a violating subset. Column operations preserve the lower valuation bound by Cauchy–Binet. The principal subminor is a product of exactly the chosen diagonal entries, proving feasibility of their normalized valuations.

Conversely take minimizing rational row weights, truncate at one, and give every other row and every variable of $Z$ weight one. The resulting monomial valuation, after clearing denominators, has every generator of $P$ of normalized value at least one. Every determinant monomial on the chosen rows has the same weight and distinct monomials do not cancel in a monomial valuation. If the cost is positive some inequality on a violating subset is tight by scaling, and a tight subset contains a minimal violation, hence a minor of normalized value one. There are enough columns since $|T|\le t$. If the cost is zero the displayed lower bound is attained by the same construction. This proves sharpness. A pairing entry has cost one when both final ranks are positive: choose a positive-bound row, give just that row weight zero, and all other variables weight one. This shows the minimum cost among the pairing entries, which is all that is needed.

## The asymptotic constant

For each positive tag $e$ of each minor generator in [Complexes](Complexes.md) form the ratio $c_R(T)/e$ or $c_S(T)/e$. Include $1$ in this list. Let $\theta$ be its minimum. Then

```math
 \widehat\rho(P)=1/\theta,
```

where asymptotic resurgence is the supremum of $a/b$ for which $P^{(aN)}$ is not contained in $P^{bN}$ for every sufficiently large $N$, with positive integers $a,b$.

Indeed the weighted product description and the lemma imply

```math
 P^{(f)}\subseteq \overline{P^{\lfloor f\theta\rfloor}}
```

by the valuative criterion for integral closure. The normalization of the ordinary Rees algebra is finite over it since the coefficient ring is a polynomial ring over a field. Taking a finite homogeneous generating set and bounding its degrees gives a constant $C$ with $\overline{P^{j+C}}\subseteq P^j$ for all $j$. Thus $a\theta>b$ forces eventual ordinary containment.

For the reverse implication choose a generator $G$ of weight $e$ and a single valuation attaining the minimum. If the minimum is one there is always a weight-one generator of valuation ratio one: use the pairing choice above or a forced variable when a final bound vanishes. Then $G^{\lceil aN/e\rceil}$ lies in $P^{(aN)}$ and its valuation divided by $v(P)$ is at most $\theta aN+e\theta$. For $a\theta<b$ this is eventually below $bN$. Taking suprema proves the formula.

## Closed form without flags

Suppose $R_i=\min(i,r)$ and $S_j=\min(j,s)$ with $r+s\le t$. Write $u=\min(m,t)$, $v_0=\min(n,t)$. For $k>r$ a size-$k$ minor of $Y$ has cost $k/(r+1)$ by averaging the constraints on all $(r+1)$-subsets and taking uniform weights. The minimum ratio is at the largest available size. Thus

```math
 \widehat\rho(P)=\max\left(1,\frac{(r+1)(u-r)}u,
                  \frac{(s+1)(v_0-s)}{v_0}\right).
```


### Exact finite-order containment

There is also an exact finite minimum giving the largest $j$ with $P^{(f)}\subseteq\overline{P^j}$. The two matrix sides may interact, so retain their relative sizes. This statement concerns the unflagged bounds.

Choose nonnegative integers $i,j',k$ summing to $f$, for the symbolic weight assigned to the two types of minors and to pairings. Omit a type if its capacity is nonpositive, and use no pairings if one final rank is zero. Consider ordered rational lists in $[0,1]$

```math
 a_1\le\cdots\le a_t,\qquad b_1\le\cdots\le b_t.
```

Set $a_h=1$ for $h>u$, $b_h=1$ for $h>v_0$. Require

```math
 a_h+b_{t+1-h}\ge1,\quad
 \sum_{h=1}^{r+1} a_h\ge1\ (r<u),\qquad
 \sum_{h=1}^{s+1} b_h\ge1\ (s<v_0).
```

Write $A_l=\sum_{h\le l}a_h$ and $B_l=\sum_{h\le l}b_h$. For $i>0$ minimize $\sum_\nu A_{r+e_\nu}$ over decompositions of $i$ into positive parts $e_\nu\le u-r$, and denote this cost by $C_a(i)$. Set $C_a(0)=0$ and define $C_b(j')$ similarly. Then the answer is

```math
 \left\lfloor\min\big(C_a(i)+C_b(j')+k\max(1,a_1+b_1)\big)\right\rfloor ,
```

where the minimum is over both lists and allocations. This is a minimum over finitely many rational polytopes with linear objective, splitting also at $a_1+b_1=1$. Each nonempty polytope attains its minimum at a vertex. For any fixed number of parts one can take them as equal as possible since the partial sums are convex in the index.

**Proof.** Normalize a discrete valuation by $v(P)$. Diagonalize $Y$ over its valuation ring and transport the inverse basis change to $Z$. Use for $a,b$ the truncated invariant-factor valuations of $Y,Z$ in increasing order, padded by ones. The rank constraints give the partial sum inequalities by the determinantal divisor formula. In the adapted basis every entry of row $h$ of $Z$ has valuation at least $1-a_h$ by the product equations. Therefore $b_{t+1-h}\ge1-a_h$: modulo the ideal of elements of value at least $1-a_h$, at most $t-h$ rows survive, and the Smith normal form cannot have more surviving diagonal entries. For the last assertion, the image over this quotient of a discrete valuation ring is a direct sum of cyclic modules in Smith form and a submodule of a free module on $t-h$ generators; lift to the discrete valuation ring to bound its number of generators. The threshold zero is vacuous. Each minor's value is bounded below by the corresponding truncated partial sum. Each pairing costs at least one and also at least $a_1+b_1$ by the entrywise valuation bound. The weighted formula and the valuative criterion yield the lower bound.

Conversely choose minimizing lists and decompositions. Put $Y$ on the first $u$ intermediate coordinates diagonally at values $a_h$ and $Z$ on the last $v_0$ in reverse order at values $b_j$. Use powers of a parameter after clearing all denominators. The diagonal choices give simultaneous minors of every prescribed size at the partial sums and all pairings have value at least one. If $a_1+b_1\le1$ and all nonzero diagonal products have value strictly above one, the cheapest $Y$ and $Z$ directions are distinct. Add a multiple of the cheapest $Z$ row to the row aligned with the cheapest $Y$ direction, at coefficient value $1-a_1-b_1$. This invertible row operation preserves all determinantal divisors, and the new pairing has value exactly one. If a diagonal product already has value one, no change is needed.

If $a_1+b_1>1$, align the cheapest directions by the same elementary row addition with coefficient a unit when they are distinct. When they coincide use the diagonal product itself. This yields an entry of valuation exactly $a_1+b_1$, and all products still satisfy the unit lower bound.

Choose the respective attaining minors and pairing entry, with repetition, before evaluating the polynomial product on this one-parameter family. Its order in units of the common denominator is the displayed minimum, while every element of $P$ maps to order at least one in the same units. Integral dependence survives this specialization into a discrete valuation ring, so no integer larger than that minimum can satisfy the proposed containment. This proves sharpness without needing the specialization to be injective.

The formula concerns integral closures. It does not identify general ordinary powers with their integral closures.
