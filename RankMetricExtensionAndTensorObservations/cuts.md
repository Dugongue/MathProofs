# MaxCut in direct sums of single wires

For simple $H$ put $D(H)=\bigoplus_{ij\in E(H)} E_{ij}$ with an identity of size eight at the endpoints of each wire and scalar legs elsewhere. Every site sees the edge label. The $8|E(H)|$ nonzero coefficients are all one and site $i$ has dimension $|E(H)|+7\deg(i)$.

**Theorem.** From any simple $G$ of maximum degree three we construct a simple $H$ on $87|V(G)|$ vertices of maximum degree at most 173 with

$$
\widetilde R(D(H))=\max_S\operatorname{rank}_S D(H)=|E(H)|+7\operatorname{MaxCut}(H)
$$

equal to

$$
(8L^2+9L)|V(G)|+(8L^2+1)|E(G)|+7\operatorname{MaxCut}(G),\quad L=43.
$$

Thus even when a flattening attains asymptotic rank, deciding an integer threshold is NP-hard for sparse input of growing order. We use $\omega(1,1,1/2)=2$ over the chosen field as an external input.

By [Strassen duality](https://arxiv.org/abs/1709.07851) asymptotic rank is the maximum over normalized spectral points $f$. Write $d(i,j)=\log_8 f(E_{ij})\in[0,1]$ by scalar restriction and the rank bound. Contraction of two wires in series gives the triangle inequality. Also

$$
d(i,j)+d(i,k)+\tfrac12 d(j,k)\le2. \tag{1}
$$

Indeed $2r,2r,r$ copies of the three wires multiplied together give rectangular multiplication of rank at most $8^{4r+o(r)}$ by the [rectangular exponent theorem](https://github.com/openai/math/blob/main/lean/docs/107.md). Tracking bidegrees gives at most two rank-one terms per multiplication. Apply multiplicativity and pass to the limit.

For vertices $v,a,b$ put $x=\max(d(v,a),d(v,b))$, $y=\min(d(v,a),d(v,b))$, $s=1-x$ and $\delta=1-d(a,b)$. Then

$$
8^x+8^y\le9-s+34\delta. \tag{2}
$$

For $x\le2/3$ the left side is at most eight. Otherwise (1) gives $y\le 2s+2\delta$. The derivative of $8^t$ on $[0,1]$ is below 17. The convex function $8^{1-s}+8^{2s}$ lies below the chord $9-3s$ on $[0,1/3]$, proving (2).

Keep $G$ and orient its edges arbitrarily for indexing. At each $v$ add two disjoint sets $A_v,B_v$ of $L$ new vertices each. Join $v$ to both sets and put all edges between them. For each $u\to v$ put all edges between $A_u$ and $B_v$.

Choose $a_v\in A_v,b_v\in B_v$ independently and uniformly at every vertex. Write $s_v,\delta_v$ as in (2) and $\eta_{uv}=1-d(a_u,b_v)$. Color each original vertex by the name of its farther representative, breaking ties deterministically. For endpoints of the same color,

$$
d(u,v)\le 2(s_u+s_v+\delta_u+\delta_v+\eta_{uv}).
$$

Indeed for color $A$ use the path $u,a_u,b_v,a_v,v$, for $B$ use $u,b_u,a_u,b_v,v$. Apply (1) to the first and last pairs of consecutive edges then the triangle inequality. Since $8^t\le1+7t$ on $[0,1]$, an original edge contributes at most

$$
1+7\mathbf 1_{\text{different colors}}+14(s_u+s_v+\delta_u+\delta_v+\eta_{uv}).
$$

The auxiliary contribution is the expectation of $L(8^{d(v,a_v)}+8^{d(v,b_v)})+L^2 8^{1-\delta_v}$ summed over vertices plus $L^2 8^{1-\eta_{uv}}$ summed over edges. Using (2), $8^{1-t}\le8-7t$, the degree bound and additivity, $f(D(H))$ is at most the stated answer plus

$$
\mathbb E\left[\sum_v((42-L)s_v+(42+34L-7L^2)\delta_v)+\sum_{u\to v}(14-7L^2)\eta_{uv}\right].
$$

All coefficients are strictly negative. Conversely put all $A_v$ on one side and all $B_v$ on the other and use a maximum cut of $G$ on the original vertices. Each crossing wire contributes eight to flattening rank, each uncut wire one, and ranks add. This proves equality throughout. Every maximizing point has zero deficits for every sample. If $G$ is connected, distance one between two consecutive pairs forces zero across the pair by (1), so all $A$ sites coincide at distance zero, as do all $B$ sites. Each original site is at distance one from one class and zero from the other by (1). All maximizing wire prices are therefore cut prices.

[Cubic MaxCut is APX-complete](https://www.cs.yale.edu/homes/aspnes/pinewiki/attachments/MarkovChains/alimanti-mis-cubic.pdf). The reduction transfers constant relative decision gaps since for cubic inputs $|E|=3|V|/2$ and $\operatorname{MaxCut}\ge |E|/2$. No hardness for fixed-order dense arrays follows. Compare [Euclidean Prices for Tensors and Graphs](https://arxiv.org/abs/2612.00226) on products of wires. Direct sums instead give the sum of exponential prices used above.
