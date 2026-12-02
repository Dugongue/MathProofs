# Matching counts at fixed deficiency and their finite-field Pfaffian analogue

Let $G$ be a simple graph on $2n>0$ vertices admitting a fractional perfect matching, meaning nonnegative weights on its edges sum to one at every vertex. Let $\nu(G)$ be the matching number and write $d=n-\nu(G)$. Put
$$P_{n,d}(x)=(1+x)^{n-3d}(1+3x)^{2d}.$$

## 1. Exact conditioned minimum, including the equality cases

One has $0\le d\le\lfloor n/3\rfloor$. At every feasible pair $(n,d)$ the exact coefficientwise minimum of the matching polynomial $Z_G(x)=\sum_k m_k(G)x^k$ is $P_{n,d}(x)$. A single graph attains all coefficients, namely the disjoint union of $2d$ triangles and $n-3d$ edges, denoted $F_{n,d}$.

For each $1\le k<\nu(G)$ this is the only extremizer up to isomorphism. For $k=\nu(G)$, the extremizers are precisely disjoint unions of $2d$ triangles and a graph on $2(n-3d)$ vertices with exactly one perfect matching, counting the empty matching when that graph is empty.

**Construct a spanning factor with exactly the right number of odd cycles.** Use the Gallai–Edmonds decomposition $(D,A,C)$, where $D$ is the set of vertices exposed by at least one maximum matching, $A$ consists of their neighbors outside $D$, and $C$ contains the other vertices. Its structure theorem gives factor-critical components of $G[D]$, a perfect matching of $G[C]$, and a matching of all $A$ into distinct $D$ components. The number of components left unmatched by any such matching is $2d$.

In the bipartite graph between $A$ and the singleton components of $G[D]$, every subset of singletons has at least as many neighbors as vertices. Indeed, each singleton sends total fractional weight one to $A$, and each neighbor receives total weight at most one from that subset. Hall's theorem gives a matching covering these singletons. Extend this in the bipartite graph between $A$ and all components of $G[D]$ by augmenting paths until it saturates $A$. Such a saturation exists by Gallai–Edmonds, and the augmentations preserve coverage of every already matched component. Consequently any unmatched component has order at least three.

Use a perfect matching of $G[C]$. For each matched $D$ component, select the matched edge to $A$ and a perfect matching after removing its endpoint in $D$. In an unmatched component $H$, choose adjacent vertices $u,v$ and near-perfect matchings of $H$ exposing respectively $u$ and $v$. Their symmetric difference has an even alternating path joining $u$ to $v$. Neither near-perfect matching contains $uv$, and adding $uv$ closes an odd cycle. Each vertex on the path that is matched in the first matching already has its partner on the path. Thus the first matching restricts to a perfect matching outside the cycle. Combining these choices gives a spanning disjoint union $F$ of edges and exactly $2d$ odd cycles. Counting at least three vertices per odd cycle gives $3d\le n$. This factor construction is also a specialization of the established minimum-odd-cycles property of optimal half-integral matchings.

**Compare coefficients.** A $(2j+1)$-cycle has matching polynomial at least $(1+x)^{j-1}(1+3x)$ coefficientwise. Following ARXM-30123, choose a $j$-matching leaving $w$ uncovered. Its subsets contribute $(1+x)^j$. In addition, take either incident edge of $w$ and any subset of the $j-1$ fixed edges avoiding that edge. This contributes $2x(1+x)^{j-1}$ from disjoint families. For $j\ge2$ the inequality is strict at every positive degree through $j$. For degrees below $j$, take a nonfixed edge avoiding $w$ and lying between two consecutive fixed edges, and supplement it by a subset of the other $j-2$ fixed edges. At degree $j$, the cycle has $2j+1$ maximum matchings, one for each exposed vertex, whereas the comparator has three. Products of these inequalities across the components yield
$$Z_G(x)\ \ge_{\mathrm{coeff}}\ Z_F(x)\ \ge_{\mathrm{coeff}}\ P_{n,d}(x).$$
The exponent $n-3d$ counts the original edge components and the $j-1$ auxiliary edges for each odd cycle. The extremal graph $F_{n,d}$ has the stated order, deficiency and polynomial.

If $F$ contains a longer odd cycle, strictness holds globally at all positive degrees through $\nu(G)$, by choosing a positive degree from that cycle and any compatible degree from the remaining factors, which have all coefficients positive through their degree. Thus equality at any positive degree forces $F\cong F_{n,d}$. If $G$ has an extra edge and $k<\nu(G)$, add that edge to $k-1$ edges of a fixed maximum matching of $F$ avoiding its endpoints. This is possible because it conflicts with at most two edges and gives a new $k$-matching. At $k=\nu(G)$ no extra edge can join distinct triangles: take the triangle edge opposite its endpoint at both ends and a maximum matching elsewhere to exceed $\nu(G)$. An extra edge from a triangle to an edge component gives a new maximum matching using the opposite triangle edge and deleting the edge threatened in the edge component. So at equality the triangles are isolated components. The remaining graph has a perfect matching, and the maximum count equals $3^{2d}$ times its number of perfect matchings. This proves the claimed classification. $\square$

## 2. Exact principal-Pfaffian counts in expectation

Let $q$ be any prime power. Assign independent uniform labels from $\mathbb F_q$ to all edges of $G$ and form its alternating Tutte matrix $T$ with entries $X_{ij}$ above the diagonal and $-X_{ij}$ below the diagonal on edges. Let $N_k(T)$ count the $2k$-subsets $U$ for which the principal submatrix $T[U,U]$ is nonsingular. Then
$$
\min_{G:\,|V(G)|=2n,\,\nu(G)=n-d,\,G\text{ has a fractional perfect matching}}
\mathbb E N_k(T)
=(1-1/q)^k[x^k]P_{n,d}(x).
$$
The same graph $F_{n,d}$ attains the minimum for every $k$ and $q$, including characteristic two.

**Proof.** On the spanning factor $F$ from §1 no two matchings cover the same vertex set. Two distinct matchings with that property would have an even alternating cycle in their symmetric difference, and $F$ has no even cycle. This gives at least $[x^k]P_{n,d}$ distinct vertex sets supporting a perfect matching in $G$. For any such set $U$, the standard principal-Pfaffian expansion of $T[U,U]$ is a multilinear degree-$k$ polynomial with one monomial of coefficient $\pm1$ per perfect matching of $G[U]$. Distinct edge sets give distinct monomials. The coefficient on the product of the $k$ variables of one fixed perfect matching stays $\pm1$ after any specialization of the other edge variables, since the total degree is $k$.

A multilinear polynomial of $k$ variables whose full-product coefficient is nonzero has at least $(q-1)^k$ nonzero values on $\mathbb F_q^k$. Induct on $k$. For each assignment on which the coefficient of the last variable is nonzero, the affine polynomial in the last variable has at most one zero. The coefficient polynomial still has a nonzero full-product term, giving the induction. Hence the probability of a nonzero Pfaffian is at least $(1-1/q)^k$, and $\det T[U,U]=\operatorname{Pf}(T[U,U])^2$ converts this to the claimed expectation bound by summing. For $G=F_{n,d}$ every eligible principal Pfaffian is exactly one monomial and all other principal Pfaffians vanish identically, so equality holds. $\square$

In particular for any positive probabilities $(w_k)$ on a finite set of degrees, some numerical specialization over any field with $q$ elements satisfies
$$\sum_k w_k N_k(T)\ \ge\ \sum_k w_k(1-1/q)^k[x^k]P_{n,d}(x).$$
The claim about joint statistics here is the stated weighted sum.

## Scope and sources

Both arguments are complete written proofs. The graph result uses the established minimum odd-cycle factor property, and adds the exact conditioned coefficient profile and equality structure to the upstream unconditioned lower envelope. The second result takes the principal-minor profile as the observable, following the local principal-minor and Pfaffian work, and gives a joint family of sharp expectation bounds. The prior-art search found the cited fractional matching structure and symbolic Pfaffian expansions. Priority for the extremal refinements remains open.

- [ARXM-30123 matching-count and haffnian result](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/ARXM-30123/artifacts/noeloo6-sharp-matching-counts-and-haffnian-minima/README.md)
- [Friedland's survey, §6](https://arxiv.org/abs/1112.5632)
- [Balas, Integer and Fractional Matchings](https://www.sciencedirect.com/science/article/pii/S0304020808734534)
- [Akiyama and Kano, Factors and Factorizations of Graphs, Gallai–Edmonds structure](https://www.ams.jhu.edu/ers/wp-content/uploads/2015/12/fgt.pdf)
- [Local principal-minor profiles](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/GenerationAndAlgebraicEquivalence/PrincipalMinorOracle.md)
- [Local Pfaffian recovery across finite characteristics](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/GrochowCatalogueProofs/PfaffianRecovery.md)