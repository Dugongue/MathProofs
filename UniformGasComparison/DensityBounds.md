# A sufficient density condition for the uniform gas bound

We use the gain $G$, denominator $F$ and positive uniform gas constant $U$ of [Finite tests](FiniteTests.md). This informal argument proves $G\le UF$ for a restricted class and an explicit error estimate for general densities in $H^1$. It does not settle the unrestricted conjecture.

## The cost of a nonconstant background

Let $Q$ be a cube or the ordered tetrahedron $0<x_1<x_2<x_3<L$, up to rigid motion. For a law in $Q$ of bounded particle count, with intensity $\rho\in L^{4/3}$, put $m=|Q|^{-1}\int_Q\rho$. Let $u$ solve $-\Delta u=\rho-m$ with zero Neumann data and zero mean. Then

$$
G\le U m^{4/3}|Q|+2\pi\int_Q|\nabla u|^2. \tag{1}
$$

First consider fixed count and positive mass. Tile a large cube by $M$ isometric copies of $Q$ and take independent copies of the law. Write $f$ for the tiled excess density over $m$, extended by zero. In the neutralizing background of density $m$, expected jellium energy is $-MG+D(f)$ by expanding the background terms. The tiled gradients, transformed by the corresponding isometries and extended by zero, form a field $A$ with $-\operatorname{div} A=f$ in distributions by the weak Neumann equation. Thus $D(f)\le 2\pi\|A\|_2^2$ by orthogonal projection onto gradients, using $-\Delta |x|^{-1}=4\pi\delta_0$. The ground-state energy per volume tends to $-Um^{4/3}$ by scaling and [Lewin, Lieb and Seiringer, Theorem 1](https://arxiv.org/pdf/1905.09138). Taking the limit proves (1).

For random counts let $p_j$ be the positive probabilities of counts $j$ and $\rho_j$ the conditional intensities. First assume rational probabilities. Choose the number of cubes per edge divisible by all denominators. Assign exactly $Mp_j$ tiles count $j$ in a uniform random permutation, then sample conditionally independently. The total count is fixed. Relative to independent sampling the expected jellium energy changes by

$$
-\frac1{M-1}\sum_j p_j
\left[D\left(\sum_{a=1}^M g_{j,a}\right)-M D(\rho_j-\rho)\right],
$$

where $g_{j,a}$ is the copy of $\rho_j-\rho$ on tile $a$. Indeed, for distinct tiles the joint count probabilities are $p_j(Mp_k-\delta_{jk})/(M-1)$. By positivity of $D$ this change is bounded above by $M\sum_j p_jD(\rho_j-\rho)/(M-1)$, negligible per tile. The same limit applies. Approximate real probabilities on the finite support by rational ones. Conditional intensities belong to $L^{4/3}$ since $p_j\rho_j\le\rho$. Hartree and Neumann energies are continuous in that norm on a bounded cell by Sobolev embedding and duality. Pair costs are linear in the probabilities, and infinite expected cost is trivial. Zero mass is immediate.

## Exact comparison on small cells

Suppose the density is supported in a cube partitioned into finitely many cubes $B$ with the same mean density $m>0$ and $m|B|\le\delta$. Let $S$ satisfy $\|v-\bar v_B\|_6\le S\|\nabla v\|_2$ on cubes, with unnormalized norms. Scaling makes $S$ independent of size. Then

$$
9\pi S^2(2\delta)^{2/3}\le U\quad\Longrightarrow\quad G\le UF .
$$

Indeed set $H(t)=t^{4/3}-m^{4/3}-\frac43m^{1/3}(t-m)$. Taylor's integral formula gives $H(t)\ge\frac29(t-m)^2/(t+m)^{2/3}$ for $t\ge0$. By Hölder with exponents $2$ and $3$ for the product in $L^{6/5}$,

$$
\|\rho-m\|_{6/5,B}^2\le\tfrac92(2\delta)^{2/3}\int_B H(\rho).
$$

The local Neumann gradient has norm at most $S\|\rho-m\|_{6/5,B}$ by testing against the solution. Glue these fields on the large cube. Their squared norms sum to an upper bound for the global Neumann energy by the same projection argument. Inserting into (1) proves the claim. There is no pointwise density ceiling.

## A gradient estimate

For any fixed $N$ and $\rho\in H^1(\mathbb R^3)$, at every $L>0$,

$$
\boxed{G\le UF+\frac{3(1+\sqrt2)N}{4L}
+\frac{2L^4}{\pi^3}\int_{\mathbb R^3}|\nabla\rho|^2.}
$$

Apply the tetrahedral localization of [Lewin, Lieb and Seiringer, Lemma 4.3](https://arxiv.org/pdf/1705.10676) with the diagonal constant computed in [Finite tests](FiniteTests.md). Every restricted law has count at most $N$. On each tetrahedron the mean-zero Poincaré constant in norm is at most $L/\pi$ by even reflection across coordinate-order faces to a cube. The extension has six times both squared norms and preserves zero mean. Applying Poincaré to $u$ and to $\rho-m$ gives $\|\nabla u\|_2\le (L/\pi)^2\|\nabla\rho\|_2$. Use (1) and Jensen's inequality on each copy. Translation integration divided by the tetrahedron volume counts each point once. This proves the estimate.

For comparison, [Lewin, Lieb and Seiringer, Theorem 4](https://arxiv.org/pdf/1903.04046) treats the classical local density approximation with different regularity hypotheses. Here the two positive errors compete as $L$ varies. Optimizing their sum cannot establish the conjecture for an arbitrary nonconstant density.
