# When two Tutte hyperbolas determine a nonnegative interpolant

Write \(s=(x-1)(y-1)\). For a connected graph with cyclomatic number at most one, its Tutte polynomial is uniquely determined among polynomials with the same \(y\)-degree bound by the full restrictions to \(s=1\) and \(s=2\). For any given finite set of additional algebraic evaluation points, there are arbitrarily large connected planar bipartite graphs of maximum degree three whose Tutte polynomial is not the unique nonnegative integral polynomial with its interpolation data. The competing polynomial has the same support and therefore satisfies the same degree bounds.

**Uniqueness.** Work in \(\mathbb Q(x)[y]\). The two restrictions give \(y=1+1/(x-1)\) and \(y=1+2/(x-1)\), distinct elements of this field. A polynomial of \(y\)-degree at most one vanishing at both is zero. The Tutte \(y\)-degree bound is the cyclomatic number, directly from the spanning-subgraph definition.

**Nonuniqueness.** More generally, suppose the whole sampling set lies in the zero locus of a nonzero \(D\in\mathbb Z[x,y]\). For the two hyperbolas and any finite set of additional algebraic points, take \(D=(s-1)(s-2)\prod_\ell p_\ell(x)\), where each nonzero integer polynomial \(p_\ell\) vanishes at the first coordinate of an additional point. Clearing denominators in a rational minimal polynomial supplies \(p_\ell\).

Take \(k\) disjoint squares and connect consecutive squares with a single bridge. Use separate incident vertices for the two bridges at each interior square. The resulting graph is connected, planar, bipartite and subcubic. The bridge and one-vertex sum rules and the Tutte formula for a cycle give its polynomial
\[
P_k=x^{k-1}(x+x^2+x^3+y)^k .
\]
Choose integers \(a,b,M\ge0\) bounding the \(x\)-degree, \(y\)-degree and absolute coefficients of \(D\). If \(k\ge M+a+2b+2\), put
\[
Q_k=P_k+x^{2k-1}yD .
\]
The difference is nonzero and vanishes at every sample. For any \(0\le i\le a\), \(0\le j\le b\), the coefficient of \(x^{2k-1+i}y^{j+1}\) in \(P_k\) is at least \(\binom{k}{j+1}\). To count these contributions, pick which \(j+1\) factors in \((x+x^2+x^3+y)^k\) contribute \(y\). The other \(r=k-j-1\) factors can yield degree \(k+i\) using just \(x\) and \(x^2\), because \(r\le k+i\le 2r\). Moreover \(\binom k{j+1}\ge k-j>M\): fix \(j\) positions and vary one additional position. Thus the perturbation changes only strictly positive coefficients and leaves them positive. All other coefficients and all degree bounds are preserved.

Every sufficiently large vertex order is also possible. Start with \(k=\lfloor n/4\rfloor\) squares and add a pendant path of length \(n-4k\) at an unused degree-two vertex. The extra bridges multiply both interpolants by the same power of \(x\).

The two-curve uniqueness claim concerns the complete restrictions, or enough sample values to recover each restriction as a rational function of bounded degree. The nonuniqueness claim already holds with entire curves and so applies to every finite sampling of them. It addresses the degree-constrained nonnegative integer program in the question. Any probability of unique recovery also requires a specified distribution of graphs or data.

[Open question by joro, MathOverflow 173259](https://mathoverflow.net/questions/173259)
