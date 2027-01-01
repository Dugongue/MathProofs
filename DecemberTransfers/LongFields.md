# Global stability of long planar Hall flows

This is an unconditional sufficient condition for [ProofAtlas 438](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). We use three components with $\partial_z=0$ on $\mathbb R^2$, positive viscosity and magnetic diffusivity, and any fixed Hall coefficient. The equations are those in [the three-dimensional note](Magnetic.md). The question for unrestricted data remains open here. See [Rahman and Yamazaki](https://arxiv.org/abs/2206.12026) for related regularity criteria.

**Theorem.** Take any four smooth compactly supported real profiles $F,G,f,g$ on the $(x,Y)$ plane. Set $Y=y/L$ and form

$$
 a=(-L^{-1}F_Y,F_x,f_x)(x,Y),\qquad
 b=(-L^{-1}G_Y,G_x,g_x)(x,Y).
$$

For each integer $m\ge3$ there are $L_0$ and $\epsilon>0$ depending on the profiles, coefficients and $m$ such that for every $L\ge L_0$ all smooth divergence-free data within $\epsilon$ of $(a,b)$ in $H^m(\mathbb R^2)$ generate a unique global smooth flow. The same radius works for every such $L$. The profiles can have arbitrarily large fixed amplitude, and the initial energy and squared current norm grow proportionally to $L$ if $G_{xx}$ is nonzero. The theorem uses no assumption on the three-dimensional returning profiles.

## Heat approximation

Let $A=(U,H)$ consist of the free heat evolutions of $(a,b)$ at their own diffusivities. Write $s=1+t$. At each fixed derivative order up to $m+2$ the following bounds hold also for spatial derivatives of the indicated quantities, with constants independent of $L\ge1$.

* For $U,H$ the sup bound is $Cs^{-1}$.
* For their first components it is also $CL^{-1}s^{-1/2}$.
* For $\partial_x A$ and $\partial_y A$ the $L^2$ bounds are $C\sqrt L s^{-3/4}$ and $CL^{-1/2}s^{-1/4}$ respectively.

Indeed the heat flow factors into one-dimensional heat operators in $x$ and $Y$ at times proportional to $t$ and $t/L^2$. A derivative in $x$ gives the bounds $Cs^{-1}$ in sup norm and $Cs^{-3/4}$ in $L^2$ from the differentiated Gaussian, using fixed profile bounds for small time. Without that derivative the powers are $-1/2$ and $-1/4$. The first component has the additional sup factor $L^{-1}\min(1,L/\sqrt t)$ from the prefactor and ordinary heat smoothing in $Y$. The change back to $y$ costs $\sqrt L$ in $L^2$ and gains $L^{-1}$ per $y$ derivative.

Consequently every convection $(A_i\cdot\nabla)A_j$ for $A_i,A_j\in\{U,H\}$ has $H^{m+1}$ norm at most $CL^{-1/2}s^{-5/4}$. In each Leibniz term use the sup bounds on the first factor and the differentiated $L^2$ bounds on the second. The Hall residual is a constant times $\nabla\times((H\cdot\nabla)H)$ because the curl kills the gradient. The whole residual is therefore bounded by $CL^{-1/2}s^{-5/4}$ in $H^m$.

## Stability estimate

Let $E$ be the pair of errors, $X=\|E\|_{H^m}$ and $D=\|\nabla E\|_{H^m}$. Testing the differentiated equations gives

$$
 (X^2)' + cD^2\le C s^{-2}X^2+C L^{-1/2}s^{-5/4} X+CXD^2. \tag{1}
$$

Here are the product estimates. Mixed convection in divergence form costs $Cs^{-1}XD$ after integration by parts. For two error factors the product has $H^m$ norm at most $CXD$. At order zero this is the two-dimensional $L^4$ interpolation inequality. At positive orders use the algebra property of $H^{m-1}$ on the differentiated product.

For the Hall term write $e$ for the magnetic error. Integrate the outside curl onto the test field. For $(\nabla\times e)\times H$ the term with all derivatives on the first factor is orthogonal to that test curl. The other terms and $(\nabla\times H)\times e$ cost $C\|H\|_{W^{m+1,\infty}}XD$. The same orthogonality leaves only products of two differentiated errors in the purely quadratic term. Their $L^2$ norm at each order through $m$ is bounded by $C\|\nabla e\|_\infty\|\nabla e\|_{H^{m-1}}$ by the usual differentiated product inequality, bounded by $CXD$ since $m>2$. Pairing with the test curl and absorbing the mixed terms proves (1).

While $CX<c/2$ in the last term, Gronwall applied to $X$ (regularize by $\sqrt{X^2+\delta^2}$ at zero) gives $\sup X\le C'(X(0)+L^{-1/2})$, since both time weights are integrable. Choose $\epsilon$ small and then $L_0$ large to close the strict inequality. The uniform bound prevents breakdown by local Sobolev continuation. In detail, the same curl cancellation and transport energy estimate give a bound at each higher order on finite intervals by Gronwall with coefficient controlled by the squared $W^{1,\infty}$ norms plus one. Local existence follows by smooth truncation with those bounds and uniqueness by the difference energy estimate, as in [Chae, Degond and Liu](https://arxiv.org/abs/1212.3919). All integrations here are in two variables.
