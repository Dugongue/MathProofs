# A universal copy bound for the two diagonals

Let $X_{2^k}$ be the product of the two identity wires of size $2^k$ on pairs $aa',bb'$, with all helper legs one-dimensional. Write $\rho(S,T)$ for the limit of $n^{-1}\log_2 j_n$ where $j_n$ is the minimum number of direct-sum copies of $T^{\otimes n}$ needed for an exact rational restriction to $S^{\otimes n}$. For terminology see [the comparison definitions](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md).

**Theorem.** For every nonzero integral supply on the given finite set of legs, with any fixed number of helpers,
$$
        X_{2^k}\preceq_M T
        \quad\Longrightarrow\quad
        \rho(X_{2^k},T)\le 2(\sqrt2-1)k .
$$
The proof bounds the possible shortfall at **every ordinary spectral point**, with no modularity assumption on that point. A more precise estimate depends on its distances. In particular a point with collinear terminals cannot witness a failure. The positive exponent above leaves unrestricted (QX) open.

## 1. A directional inequality

Use the spectral geometry of [Arithmetic tensor geometry, Section 3, especially Lemma 3.2, Proposition 3.3 and Theorem 3.4](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=9). Fix an ordinary rational spectral point $\phi$, normalized so the log value of the common binary label is one. Write $F=\log_2\phi$. Binary wire values give the distances of the legs, possibly identifying points. Extend to a complete geodesic CAT(0) spectral space. We use joint convexity of prices under simultaneous geodesic interpolation and the bound of distance times log dimension for moving an index.

In fact allow a matching of any fixed number of wires with pairs $u_j,v_j$ and log dimensions $r_j$. Suppose their product $S$ satisfies $S\preceq_M T$. Put
$$
  H_j(x)=\frac{d(x,u_j)^2-d(x,v_j)^2}{2}.
$$
Then
$$
           F(T)\ \ge\ \operatorname{Lip}
            \big(x\mapsto (r_j H_j(x))_j\ \text{in }\ell^1\big)
$$
on every such extension. In this formula the Lipschitz constant uses the sum of absolute coordinate differences.

To prove it, fix a cut orientation putting opposite endpoints of every wire on different sides. At precision $c>\sum r_j$ and copy rate at most $\epsilon$ take a two-error witness with image $M_n$. Its rank in this flattening is at least $\delta\,2^{n\sum r_j}$ for a positive constant depending on the sequence. Indeed the target is an identity after reordering, the matrix $I-G$ has odd determinant, its entries have magnitude $2^{O(n)}$, and beyond the rank of $M_n$ the singular values are at most $2^{n(\sum r_j-c)}$. This argument works for every orientation. At the actual terminal positions $F(M_n)\le n(F(T)+\epsilon)$ since the copy index is a common label. The one-dimensional output legs contribute nothing.

Take a unit-speed geodesic $\xi$ and an interior point $z=\xi(t)$. Put $P_\pm=\xi(t\pm w)$ for small $w>0$. Assign each terminal $i$ the sign of its side and denote its actual point by $x_i$. Move the terminals from $z$ a fraction $\tau$ of the way to their respective $x_i$. Joint convexity bounds the price by $\tau n(F(T)+\epsilon)$, since the collapsed price is zero. Moving further to $P_{\pm}$ gives a two-point tensor of price $2w$ times log rank. Write $r(i)$ for the log dimension of the wire incident at $i$. Divide by $n$, then send $n$ to infinity and $\epsilon$ to zero, with $w,\tau$ fixed. This yields
$$
     2w\sum_j r_j\le \tau F(T)+
             \sum_i r(i)d(P_{\sigma_i},[z,x_i]_\tau).
$$
If $f_i(t)=d(\xi(t),x_i)^2$, squared-distance convexity gives
$$
 d(P_{\sigma_i},[z,x_i]_\tau)^2
 \le w^2+\tau\{f_i(t+\sigma_i w)-f_i(t)-w^2\}+\tau^2 f_i(t).
$$
Use the tangent upper bound for square root at $w^2$. The constant terms cancel. Divide by $\tau$ and let $\tau$ decrease to zero, then $w$ decrease to zero at each common differentiability point of the finitely many $f_i$. We get
$$
                   F(T)\ge -\tfrac12\sum_i r(i)\sigma_i f_i'(t).
$$
Choosing the orientations independently gives the sum of the absolute derivatives of the $r_j H_j$. The distance squares are Lipschitz on compact segments, so integrating gives the assertion. Inserting additional zero-length or trivial wires does not change the argument.

## 2. The four-terminal bound

Write $A=d(a,a')$, $B=d(b,b')$, relabeling so $A\ge B$. Set
$$
 \Delta=d(a,b)^2+d(a',b')^2-d(a,b')^2-d(a',b)^2 .
$$
If $A>0$, apply the directional inequality on the segment $aa'$ using its endpoints. It gives
$$
             F(T)/k\ge A+|\Delta|/(2A).
$$
The target has price $k(A+B)$. In particular the gap is nonpositive if $|\Delta|=2AB$, as happens on a line. If $A=0$ the target price is zero. Here and below $k\ge1$.

We need a refinement of [the planar contraction argument](../TwoDiagonalRestrictionsAndNetworkSupplies/Prices.md). Both pair lengths can be preserved and all four cross distances weakly decreased in the plane **while preserving the alternating sum $\Delta$**. Indeed $|\Delta|\le2AB$ by the CAT(0) quadrilateral inequality applied to subdivisions of $aa'$ and $bb'$ and telescoped as in that argument. More explicitly, subdividing into $r,s$ equal pieces bounds the absolute value by $(s/r)A^2+(r/s)B^2$ and one takes the infimum.

Fix planar vectors $u,v$ of lengths $A,B$ and inner product $-\Delta/2$. Consider segments with endpoints $0,u$ and $w,w+v$, varying $w$. The upward closure of the four squared cross distances is closed and convex by coercivity and convexity in $w$. If the given squared distances were outside, separation would supply a nonnegative weighting of sum one with a strictly smaller weighted sum for the given distances than for any placement. Interpret the weights as probabilities of two bits $I,J$ indicating the endpoints. Write $p,q$ for their means and $z$ for the covariance. Under independent bits the original average is at least $p(1-p)A^2+q(1-q)B^2$ by applying squared-distance convexity twice. The covariance adds exactly $z\Delta$. In the plane the covariance contributes the identical amount and taking $w=pu-qv$ makes the independent average exactly the lower bound. This contradicts separation.

Put $U=d(a,b)+d(a',b')$ and $V=d(a,b')+d(a',b)$. The planar placement and the triangle inequality yield
$$
      U\ge \|u-v\|,\qquad V\ge\|u+v\|,\qquad
      \min(U,V)\ge\sqrt{A^2+B^2-|\Delta|}.
$$
By [Zhou, Lemma 5.1, equation (8)](https://arxiv.org/pdf/2610.34273v3#page=46) with weight one on the four terminals and zero elsewhere,
$$
                    A+B+U+V\le4.
$$
Define $g=B-|\Delta|/(2A)\ge0$. Each of $A,B$ is at least $g$ and each of $U,V$ is at least $\sqrt{(A-B)^2+2Ag}\ge\sqrt2\,g$. Hence $g\le 2/(1+\sqrt2)$. The log spectral shortfall is at most $kg$, proving the uniform bound on prices.

Finally apply rational Strassen duality, as recalled by [Eto, Theorem 2.10 and Proposition 4.14](https://arxiv.org/pdf/2612.39031#page=25), to $S^{\otimes l}$ and $\lceil2^{2(\sqrt2-1)kl}\rceil$ copies of $T^{\otimes l}$ for fixed $l$. Take the infimum over $l$. $\square$

The universal estimate complements the stronger [label-dependent bounds](../TwoDiagonalRestrictionsAndNetworkSupplies/Prices.md) available for special supplies. The formula with $\Delta$ also restricts near-extremal obstructions. Saturation of the displayed numerical bound would require $A=B=g$, $\Delta=0$, $U=V=\sqrt2\,g$ and equality in the four-point quadratic constraint. No sharpness assertion is made.

## 3. Strictness by compactness

In fact there exists a uniform constant strictly smaller than $2(\sqrt2-1)$ in the theorem, without an explicit improvement here. Set $g=0$ at $A=B=0$, making $g$ continuous since $0\le g\le B$. The possible arrays are contained in a compact family independent of the helpers. To see this restrict to the four sites, normalizing log prices by the cost of their binary common label if positive. This cost is at most one by restriction from the full common label. Thus one may use the compact ordinary four-leg spectrum scaled by $[0,1]$, including the zero metric.

Equality in the bound for $g$ would force all the equalities just listed. In the planar placement, $u,v$ are perpendicular of equal length. Equality in both triangle inequalities forces $w$ to be on the segment from $0$ to $u-v$, with $w+v$ on the segment from $0$ to $u+v$. Thus $w=(u-v)/2$. No cross distance could have decreased, so the original array is exactly a square. By [Grenfell, Corollary 14.3](https://hexagonmath.org/pdf/2612.03435v2#page=31), its common label must cost the half perimeter $\sqrt2\,g>1$, impossible. The maximum on the compact family is strictly smaller.
