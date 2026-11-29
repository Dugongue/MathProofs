# Exact local uniform oscillation of rooted graph densities

Fix a finite simple pattern \(F=(V,E)\) with root set \(R\), and let \(N=V\setminus R\). All assertions are for fixed coordinates on \([0,1]\). Let \(T_W\) be the rooted density of \(F\) into a graphon \(W\). Consider ordinary graphons valued in \([0,1]\), or signed kernels valued in \([-1,1]\).

A root profile is a choice of one measurable function \(b_r:[0,1]\to [0,1]\), or into \([-1,1]\) in the signed case, for each \(r\in R\). For each edge \(rs\) between two roots, independently choose a constant \(c_{rs}\) in the same interval. A profile defines the number
\[
I_W(b,c)
=\left(\prod_{rs\in E(R)}c_{rs}\right)
 \int_{[0,1]^N}
 \prod_{uv\in E(N)}W(x_u,x_v)
 \prod_{\substack{rv\in E\\r\in R,\,v\in N}} b_r(x_v)\,dx_N.
\]
Write \(m(W)\) and \(M(W)\) for the infimum and supremum of these numbers. Set \(a(W)=\operatorname{essinf}T_W\) and \(b(W)=\operatorname{esssup}T_W\).

**Theorem.** The exact local uniform oscillation at \(W\) is
\[
\lim_{\delta\downarrow0}
\sup_{\|U-W\|_\square\leq\delta}\|T_U-T_W\|_\infty
=\max\{M(W)-a(W),\,b(W)-m(W)\}.
\]
Here both the supremum and the cut norm use symmetric kernels in the given interval. The formula includes induced densities for ordinary graphons, with each edge factor above modified to \(1-W\), \(1-b_r\), or \(1-c_{rs}\) for a nonedge, and the products taken over all unordered pairs.

## Upper bound

For almost every fixed \(x_R\), its rooted value is one of the profile values, with \(b_r(y)=U(x_r,y)\) and \(c_{rs}=U(x_r,x_s)\). Thus \(m(U)\leq T_U\leq M(U)\) almost everywhere. For any fixed profile, telescope the factors on unordered pairs within \(N\) to compare \(I_U\) and \(I_W\). In each term freeze all coordinates except the two endpoints of the changed pair. Every other factor, including the profiles, separates into factors in at most one endpoint. The integral against a product of two functions bounded by one is bounded by four times the cut norm. Consequently every profile changes by at most \(4m_0\|U-W\|_\square\), where \(m_0\) counts the pairs retained in the unrooted factor product. Both extrema satisfy the same bound. Applying the pointwise interval bound proves the asserted upper bound in the limit.

## Lower bound

Choose \(\eta>0\) and a profile with \(I_W(b,c)>M(W)-\eta\). Take the positive-measure set \(A=\{x_R:T_W(x_R)<a(W)+\eta\}\). For arbitrarily fine equal interval partitions, there are pairwise distinct cells \(S_r\) such that \(A\cap\prod_{r\in R} S_r\) has positive measure. Indeed the measure of tuples in which any two coordinates fall in the same cell is at most \(\binom{|R|}{2}\) divided by the number of cells. If \(R\) is empty the output is an ordinary unrooted density and the asserted oscillation is zero.

Put \(S=\bigcup_r S_r\). Define a symmetric kernel \(U\) by keeping \(W\) on the complement of \(S\) in both coordinates. On \(S_r\times([0,1]\setminus S)\) and its transpose set the value to \(b_r\) evaluated at the outside coordinate. On \(S_r\times S_s\) set the required constants \(c_{rs}\) and use arbitrary allowed values for other entries. This changes the kernel only on the two strips incident with \(S\), so its cut distance from \(W\) in fixed coordinates tends to zero as the grid is refined.

For every root tuple in \(\prod_r S_r\), the rooted integrand on unrooted tuples outside \(S\) is precisely the one defining \(I_W(b,c)\). Unrooted tuples with at least one entry in \(S\) have measure at most \(|N|\,|S|\), so the difference of the two integrals has absolute value at most \(2|N|\,|S|\). On the positive-measure intersection with \(A\) this proves
\[
\|T_U-T_W\|_\infty\geq M(W)-a(W)-2\eta-2|N|\,|S|.
\]
The same construction with profiles approaching \(m(W)\) and tuples near \(b(W)\) gives the other lower bound. Letting the grid grow and \(\eta\) decrease proves the formula. The argument for induced densities uses the same profiles because substitutions on the strips simultaneously set the edge and nonedge factors.

## Ordinary graphon consequence

Suppose \(F\) has an edge incident with a root. For ordinary, noninduced densities the all-ones profiles give
\[
M(W)= t(F[N],W).
\]
Every factor lies in \([0,1]\), so no profile exceeds this value. One can force the value zero with a zero profile at a root incident with a cross edge, or with a zero constant on an edge between roots. Thus \(m(W)=0\), and the local uniform oscillation is
\[
\max\{t(F[N],W)-\operatorname{essinf}T_W,\ \operatorname{esssup}T_W\}.
\]
In particular cut-to-\(L^\infty\) continuity at such a graphon holds exactly when the unrooted induced subgraph has homomorphism density zero. If all roots are isolated, continuity always holds because the rooted value is constant in their coordinates and is an ordinary homomorphism density.

The proof is informal. It complements the finite-\(p\) limit law for rooted densities. [MathOverflow 407316](https://mathoverflow.net/questions/407316)
