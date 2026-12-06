# Exact threshold certificates on long even graph subdivisions

Let \(H=(V,E)\) be a finite simple graph of maximum degree at most three with \(m=|E|\ge1\). Replace every edge \(e\) by a path of even length \(\ell_e\ge2\), with all interiors disjoint, to obtain \(G\). Supply \(H\) and the lengths in unary, or supply the subdivision as an explicit graph with this decomposition. Write \(Z=\#\operatorname{IS}(G)\) and \(\ell=\min_e\ell_e\).

**Theorem.** Put \(\phi=(1+\sqrt5)/2\) and \(\rho=m\phi^{2-2\ell}\). Given \(k\ge0\), there is a deterministic \(2^{O(k)}\operatorname{poly}(|G|)\)-time algorithm, using exact arithmetic in \(\mathbb Q(\sqrt5)\), that computes a positive normalization \(N\) and a value \(A_k\) with
\[
 |Z-A_k|\ \le\ N\frac{\rho^{k+1}}{1-\rho}
 \qquad\text{if }\rho<1.
\]
For \(k\ge m\), the estimate is exact regardless of \(\rho\). Thus a binary threshold \(T\) can be compared exactly to \(Z\) whenever it is excluded from the computed interval, or the interval lies entirely on one side of \(T\). In particular, for \(\ell\ge4\log_2(m+2)\) and any fixed constant \(C>0\), thresholds with relative gap at least \(2^{-C(\log_2(m+2))^2}\) admit a deterministic polynomial-time comparison, by choosing \(k=O_C(\log(m+2))\). This covers comparisons with gaps smaller than inverse polynomial. The graph may have unbounded treewidth.

## A rank-one edge expansion

The independent-set signature between two fixed endpoint bits along a path of length \(\ell_e\) is \(A^{\ell_e}\), where \(A=\begin{pmatrix}1&1\\1&0\end{pmatrix}\) and endpoint weights are excluded. The two orthogonal vectors \(a=(\phi,1)^{\mathsf T}\) and \(b=(1,-\phi)^{\mathsf T}\) are eigenvectors with respective eigenvalues \(\phi,-\phi^{-1}\). Both squared lengths are \(1+\phi^2\). For even \(\ell_e\),
\[
 A^{\ell_e}=\frac{\phi^{\ell_e}}{1+\phi^2}
 \left(aa^{\mathsf T}+\eta_e bb^{\mathsf T}\right),
 \qquad \eta_e=\phi^{-2\ell_e}.
\]
Define \(d_v=\deg_H(v)\) and \(d_{F}(v)\) to be the number of edges of \(F\subseteq E\) incident to \(v\). Set
\[
 c_{d,j}=\frac{\phi^{d-j}+(-\phi)^j}{\phi^d+1},
 \quad
 N=\left(\prod_{e\in E}\frac{\phi^{\ell_e}}{1+\phi^2}\right)
     \prod_{v\in V}(\phi^{d_v}+1),
 \qquad
 w(F)=\left(\prod_{e\in F}\eta_e\right)\prod_{v\in V}c_{d_v,d_F(v)}.
\]
Expanding the paths and summing the bits of original vertices gives \(Z=N P_E(1)\), with
\[
 P_S(z)=\sum_{F\subseteq S} w(F) z^{|F|}
 \qquad (S\subseteq E).
\]
The normalization includes a factor two for every isolated vertex. Every \(P_S\) has constant term one. For \(j=0,\ldots,d\) the number \(c_{d,j}\) is a weighted mean, under the weights proportional to \(a_x^d\) for endpoint bits \(x\), of \((b_x/a_x)^j\). Thus \(|c_{d,j}|\le\phi^j\), and \(c_{d,0}=1\). Consequently \(|w(F)|\le(\phi^{2-2\ell})^{|F|}\). The total absolute size of the terms of degree \(r\) in \(P_E\) is at most \(\rho^r\), proving the claimed tail bound for the truncated sum if its coefficients can be computed within the specified time.

## Exact low-degree coefficients by connected edge sets

Work in formal power series through degree \(k\). Write \(L_S=\log P_S\), defined by the finite truncation of the formal expansion of \(\log(1+x)\). For a marked nonempty edge set \(F\), define its contribution
\[
 D_F=\sum_{S\subseteq F}(-1)^{|F|-|S|}L_S .
\]
By subset inversion, \(L_E=\sum_{F\subseteq E}D_F\), where \(D_\varnothing=0\). Only connected \(F\) of size at most \(k\) can contribute through degree \(k\). Both facts follow directly as follows.

Introduce one variable per edge in \(P_E\). A restriction to \(S\) sets all other edge variables to zero. The same is true after taking the formal logarithm. In the inversion sum, any monomial whose support misses an edge of \(F\) cancels in pairs between subsets that include or exclude that edge. Every surviving monomial has total degree at least \(|F|\). Substituting the common variable \(z\) afterwards therefore makes \(D_F\) vanish below that degree. For a disconnected \(F\), split \(F=F_1\sqcup F_2\) into two nonempty edge sets with disjoint vertices. Since \(w(F')\) factors across disjoint vertex sets, \(P_S=P_{S\cap F_1}P_{S\cap F_2}\) for every \(S\subseteq F\). The logarithm is the sum of two functions of disjoint edge sets, so the full inversion contribution is zero. This argument does not assume positivity of the perturbative coefficients.

The line graph of \(H\) has maximum degree four. A connected edge set of size \(j\) has a spanning tree in the line graph. Starting at an edge in the set, a walk that follows each tree edge twice has length \(2j-2\) and visits exactly that set. Enumerating all such walks, and deduplicating their visited sets, costs \(2^{O(k)}\operatorname{poly}(m)\) for \(j\le k\). For each connected \(F\) compute \(D_F\) by evaluating all \(2^{|F|}\) restrictions \(P_S\) through degree \(k\), using at most \(2^{|F|}\) subsets per restriction, and computing the truncated logarithms explicitly. Sum these contributions to compute \(L_E\) through degree \(k\). Exponentiating this truncated formal series recovers \(P_E\) through degree \(k\). Multiplying its evaluation at \(z=1\) by \(N\) gives the claimed \(A_k\).

The field arithmetic has polynomial bit complexity. The finite set of constants \(c_{d,j}\) for \(0\le j\le d\le3\) has a fixed common integer denominator when each is expressed in the basis \(1,\phi\). The \(\eta_e\) are algebraic integer powers of the unit \(\phi\), so they have no denominators and polynomial bit length in the given lengths. The terms in a product of degree \(k\) involve at most \(2k\) nontrivial vertex constants and a total exponent bounded by \(O(k|G|)\). The formal logarithm and exponential introduce denominators that divide a product of powers of \(1,\ldots,k\) and of \(k!\), of polynomial bit length. Sums over at most \(2^{O(k)}\operatorname{poly}(|G|)\) terms add only \(O(k+\log(|G|+1))\) bits to coefficient bounds. Arithmetic can therefore use integer pairs and reduced rational denominators throughout. Comparisons of two elements of \(\mathbb Q(\sqrt5)\) use signs and an integer-square comparison after clearing denominators.

If \(\ell\ge4\log_2(m+2)\), then \(\rho<(m+2)^{-2}\): use \(\phi^2>2\), \(\phi^2<3\), and \(3m<(m+2)^2\). This also implies \(Z/N>1/2\), since \(|P_E(1)-1|\le \rho/(1-\rho)\). Thus truncation at \(k=O_C(\log(m+2))\) makes the interval radius smaller than half the promised gap. The construction additionally gives an adaptive comparison algorithm that increases \(k\) until the interval certifies the comparison, with exact computation at \(k=m\) as a fallback. Its time is \(2^{O(k_*)}\operatorname{poly}(|G|+\log(T+2))\), where \(k_*\) is the first degree that certifies the answer or \(m\) if none does earlier.

Computing low coefficients of a logarithm from local connected supports is related to the bounded-degree graph polynomial method of Patel and Regts. Here the decomposition arises from the exact spectrum of the transfer matrix on a path. The truncation error follows directly from the stretch and works with nonuniform even lengths. [Patel and Regts, Deterministic polynomial-time approximation algorithms for partition functions and graph polynomials](https://arxiv.org/abs/1607.01167)
