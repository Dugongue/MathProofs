# A terminal coloring test for tensor width

Throughout, graphs are finite, simple and nonempty. Adding the empty graph changes none of the boundedness or decidability claims. Use ordinary MSO with vertex-set quantification. The cut function of $G$ is
$$
 \rho(X)=\operatorname{rank}_{\mathbb F_2} A[X,V\setminus X].
$$
Rank-width is the minimum, over trees of maximum degree three with leaves the vertices, of the largest cut rank on an edge. A singleton has width zero.

## Red and blue terminals

For $k\ge1$ let $H_k$ say that some set $W$ of $3k+1$ terminals has this property. Whenever the vertices are colored red and blue with at most $2k$ terminals of each color, the cross matrix has a nonsingular binary minor of order $k+1$.

**Lemma.** If $H_k$ holds, rank-width exceeds $k$. If $H_k$ fails, rank-width is at most $3k$. The test is an ordinary MSO sentence of quantifier rank at most $q_k=5k+4$.

In any subcubic tree with the terminal weight on its leaves, there is an edge splitting the terminals into sides of size at most $2k$. Otherwise orient each edge toward the side with more than $2k$. A sink cannot be a leaf. At an internal sink at most three components with at most $k$ terminals each would contain all $3k+1$ terminals. This proves the first implication.

For the second, cut rank is symmetric and submodular. Indeed for $D_X$ the span of the unit vectors and adjacency columns indexed by $X$, its dimension is $|X|+\rho(X)$ by projection off $X$. Submodularity follows by the dimension identity for two subspaces. Start with $S=V$ and maintain $\rho(S)\le3k$. At size at most $3k$ finish by any binary splitting. Otherwise put $m=\rho(S)$ and select $m$ vertices outside $S$ whose columns restricted to $S$ are independent. Fill this set $Z$ to $3k+1$ terminals using vertices inside $S$. Since $H_k$ fails, there is a balanced red-blue cut of rank at most $k$ for these terminals. Denote a color class by $X$. Neither color can contain all of $S$, since then the other contains at least $k+1$ points of $Z$ independent against $S$. Also $\rho(S\cup X)\ge |Z\setminus X|$. Thus
$$
 \rho(S\cap X)\le m+k-|Z\setminus X|=k+|Z\cap X|\le 3k.
$$
This applies to both colors. Recurse on the two nonempty smaller sets. The resulting binary tree has the required bound. Finally quantify $3k+1$ distinct terminals, one color set and $2k+2$ minor indices. The fixed minor test and the balance condition use only Boolean combinations of atomic tests.

For completeness bounded rank-width and bounded clique-width are equivalent here. In a clique expression with $b$ labels, leaves in a subexpression sharing a current label have identical final neighborhoods outside, giving cut rank at most $b$ on the binary expression tree. Conversely, on a rooted rank tree of width $b$ there are at most $2^b$ distinct exterior neighborhoods below a node. At each binary node keep the two child palettes disjoint, join pairs of child types according to the cross table, and map each type to its parent exterior type using a spare palette. The table is constant on each pair by equality of exterior neighborhoods. This gives bounded clique-width.

## Tensor geometry with a uniform error margin

Associate with $G$ the unit real tensor
$$
 \psi_G(x)=2^{-|V|/2}(-1)^{\sum_{uv\in E} x_u x_v},
 \qquad x\in\{0,1\}^V .
$$
Across a cut $X$ its matrix flattening has exactly $2^{\rho(X)}$ nonzero singular values, all equal to $2^{-\rho(X)/2}$. Indeed remove signs internal to each side by diagonal orthogonal maps. Each row is now a scaled character on the opposite cube, indexed by the image of the row assignment under the cross matrix. Distinct characters are orthogonal and each occurs equally often. The squared norm is one.

Consider any real or complex tree tensor network on a subcubic leaf tree with the given physical indices at leaves, maximum bond dimension $D$, and nonzero normalized output $\phi$. Along each edge its flattening rank is at most $D$, by summing over that bond. At a cut of rank $r$ in the graph,
$$
 |\langle\psi_G,\phi\rangle|^2\le \min(1,D\,2^{-r}).
$$
Project the first factor of the target onto the column space of the approximating flattening. Its projected squared norm is bounded by the displayed expression by the flat singular spectrum. Apply Cauchy-Schwarz. The inequality persists for normalized limits of fixed bond bound, since for fixed leaves there are only finitely many binary tree shapes after suppressing degree-two nodes and matrix rank bounds are closed.

Conversely on a rank tree of width $b$ there is an exact network of bond dimension at most $2^b$. Root by subdividing an edge. At each node use the column space of the flattening onto the leaves below it. The parent space lies in the tensor product of the two child spaces, since projecting onto each child space separately fixes the tensor and these projections commute. Choose bases and use the inclusion coefficients at each node, with the tensor itself at the root. This realizes the claimed network, with the singleton convention immediate.

Thus $H_k$ forces squared overlap at most $D/2^{k+1}$ for **every** tree of bond bound $D$. Its failure gives an exact network of bond at most $2^{3k}$. At class level even a fixed positive lower bound on achievable squared overlap for some fixed $D$ implies uniformly bounded exact bond dimension. This last implication would fail for general tensors without control of the singular spectra.

The graph-state cut identity is classical. See [Hein, Eisert and Briegel](https://arxiv.org/abs/quant-ph/0307130) and the connection to tree networks in [Van den Nest, Dür, Vidal and Briegel](https://arxiv.org/abs/quant-ph/0608060). The proof here supplies the constants needed for the [finite SAT tests](Envelopes.md).
