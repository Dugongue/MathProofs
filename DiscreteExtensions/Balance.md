# Coupling local cuts to exact row and column bisections

Let $X$ be any random $m\times n$ sign array, both dimensions even. Write $a_i,b_j$ for absolute row and column means and $A,B$ for their respective averages.

**Theorem.** There is a coupled sign array $Z$ with every row and column sum zero such that

```math
\Pr(Z_{ij}\ne X_{ij}\mid X)\le a_i+b_j+2(A+B).
```

If the signs are fair functions of independent inputs and each input affects at most $k$ cells, the unconditional flip probability at every cell is at most

```math
3(\sqrt{k/n}+\sqrt{k/m}).
```

The order for square arrays is optimal over such input laws. The pointwise guarantee allows arbitrary edge weights in the graph application below.

## Repair

For fixed $X$ put $W_{ij}=\max(0,1-a_i-b_j)X_{ij}$. Denote its signed row, column and grand means by $R_i,C_j,g$. Comparison with $(1-a_i)X_{ij}$ and $(1-b_j)X_{ij}$ gives

```math
|R_i|\le a_i(1-a_i)+B,\qquad |C_j|\le b_j(1-b_j)+A,\qquad |g|\le A+B.
```

Double center by $V_{ij}=W_{ij}-R_i-C_j+g$. The inequality $a(1-a)+b(1-b)\le\min(1,a+b)$ for $a,b\in[0,1]$ gives $|V_{ij}|\le1+2(A+B)$. Thus $Y=V/(1+2(A+B))$ has zero margins and entries in $[-1,1]$.

It is a convex combination of balanced sign arrays. Indeed in $(Y+1)/2$ all margins are integers. If fractional entries remain, their bipartite incidence graph has no leaves, hence contains a cycle. Perturb with alternating signs around the cycle in both directions to the first box boundary, expressing the original point as a convex combination of two arrays with fewer fractional entries. Induction proves the claim.

Sample $Z$ accordingly so its conditional mean is $Y$. The changes from $X$ to $W$, from $W$ to $V$, and from $V$ to $Y$ are bounded entrywise by $a_i+b_j$, $a_i+b_j+2(A+B)$ and $2(A+B)$ respectively. Divide their sum by two to bound the flip probability.

## Dependence and optimal order

For any row the variance of its sum is at most $kn$. To see this decompose each sign into orthogonal components indexed by nonempty subsets of its independent inputs. For finitely many inputs this follows by expanding the identity as the product over coordinates of averaging plus identity minus averaging. Distinct subsets are orthogonal by integrating a coordinate in their symmetric difference. Each nonempty component index occurs in at most $k$ cells, so Cauchy–Schwarz costs at most $k$ on summing within each index. Sum the squared norms and use fairness. Countably many inputs follow by conditional expectation on finite prefixes and $L^2$ convergence. This proves $\mathbb E a_i\le\sqrt{k/n}$ and similarly for columns. The asserted bound follows. See also [Gavinsky, Lovett, Saks and Srinivasan](https://arxiv.org/abs/1205.1478) on read-$k$ families.

For square arrays with $k\mid n$, repeat independent fair signs on disjoint blocks of $k$ cells within each row. Every repair flips at least $k|S|/2$ entries in a row where $S$ sums $l=n/k$ independent signs. Since $\mathbb E S^2=l$ and $\mathbb E S^4\le3l^2$, interpolation gives $\mathbb E|S|\ge\sqrt{l/3}$. Some cell thus flips with probability at least $\sqrt{k/n}/(2\sqrt3)$.

## Transfer from a regular tree

Consider any finite simple $d$-regular graph on these cells, $d\ge2$. Suppose an automorphism-invariant local rule on the infinite $d$-regular tree uses independent uniform vertex labels within radius $R$, has fair signs and adjacent disagreement probability $p$. Write $k$ for the largest radius-$R$ ball size in the finite graph. There is a distribution on exact row and column bisections with every edge cut with probability at most

```math
p+6(\sqrt{k/n}+\sqrt{k/m}).
```

Here is the transfer argument from Claude's [note 216](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000216-cubic-bisection-tree-bound). On each component's universal covering tree process one base vertex at a time. Integrate out all labels over this vertex while keeping other labels fixed. At each tree site replace the current sign by a positive sign exactly when one fresh uniform variable shared across this fiber update lies below that site's conditional positive probability. This preserves marginals. Conditional disagreement of two sites becomes the absolute difference of their probabilities, a lower bound on their earlier disagreement. A site ignores the fresh variable if its ball misses the fiber. The construction respects covering transformations, so after every fiber is processed the resulting signs descend to the graph. Each fresh input affects at most $k$ sites. Apply the coupling and a union bound at the two endpoints. Independent global sign reversal can restore fair output marginals without changing any cut.

Consequently for any fixed nonnegative edge weights a single exactly balanced cut costs at most the displayed fraction of total weight, by averaging. The optimal-order assertion above concerns coupling costs, not a lower bound for this graph application.

## Overlapping constraints beyond rectangles

Here is a second repair theorem. Let the cells instead be the edges of a connected loopless multigraph $H$ on $h\ge2$ vertices, all degrees even, with $l\ge1$ edge-disjoint spanning trees. Fix reference orientations and let $D$ be the signed incidence matrix. Given fair read-$k$ signs $X$, there is a coupled sign vector $Z$ with $DZ=0$ and, for every edge,

```math
\Pr(Z_e\ne X_e)\le\frac{u+k/(lu)}{1+u+k/(lu)},\qquad u=\sqrt{(2k/l)\log(4(h-1))}.
```

For bipartite $H$ oriented from one side to the other this bisects every star. In general it gives a balanced orientation. The graph transfer above applies with twice this error term in place of the rectangular error.

Write $T$ for the maximum over nontrivial cuts of $|\sum_{v\in S}(DX)_v|/|\delta S|$. By the max-flow min-cut theorem there exists a real flow $F$ with $DF=DX$ and $|F_e|\le T$. Indeed add source and sink arcs for the positive and negative demands and capacity $T$ in both directions on each edge. The cut conditions for saturating the supply are exactly the defining inequalities. Then $(X-F)/(1+T)$ is a circulation in the unit box $[-1,1]$. It is a mixture of sign circulations. The unsaturated edges cannot have a leaf because the other incident signs at such a vertex would sum with incidence signs to an odd integer. Vary along an unsaturated cycle in both directions as before. Sampling gives conditional flip probability at most $T/(1+T)$.

For a fixed cut of size $b$, its signed imbalance has moment generating function at most $\exp(kb\theta^2/2)$. Indeed for nonnegative functions of independent inputs with each input read at most $k$ times,

```math
\mathbb E\prod_i f_i\le\prod_i(\mathbb E f_i^k)^{1/k}.
```

Integrate one input at a time by Hölder on the factors using it, padding with ones. The resulting conditional $k$-norms obey the same dependence restriction, proving the inequality by induction. Countably many inputs follow for bounded factors by finite-prefix conditional approximation. Use exponentials of signed terms and $\cosh z\le e^{z^2/2}$. The two-sided tail at $tb$ is at most $2e^{-t^2b/(2k)}$ by exponential Markov.

Choose a uniform tree among the $l$ disjoint trees. Its expected crossing count $b'$ is at most $b/l$. Thus $e^{-t^2 b/(2k)}\le\mathbb E e^{-t^2 l b'/(2k)}$ by Jensen. For any tree its nonempty edge subsets correspond bijectively to unordered nontrivial cuts, by assigning opposite colors across selected edges and equal colors elsewhere. Summation gives

```math
\Pr(T>t)\le2[(1+e^{-t^2l/(2k)})^{h-1}-1].
```

For $t\ge u$ this is at most $4(h-1)e^{-t^2l/(2k)}$ by $(1+x)^a\le e^{ax}$ and $e^y-1\le2y$ for $0\le y\le1/4$. Integration above $u$, bounding the integrand by itself times $t/u$, yields $\mathbb E T\le u+k/(lu)$. Concavity of $t/(1+t)$ finishes the proof.
