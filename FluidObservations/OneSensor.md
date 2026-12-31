# A free group from one velocity reading of one fluid

Fix **one point** $z$ in space, a closed ball $A\subset\mathbb R^3$ of positive radius, and an open interval $I\subset(0,\infty)$. The ball need not contain the point. Use unforced incompressible Navier–Stokes at viscosity one. For one smooth divergence-free field $f$ supported in $A$ put

$$
F_\tau(x)=\big(S_\tau(xf)\big)_1(z).
$$

The input is a scalar amplitude. The output is the first velocity component. For each fixed $\tau>0$ this defines a real analytic germ at zero by regular small-data evolution. We use its complexification.

**Theorem.** For a residual set of such fields in the smooth topology there is a Cantor set $C\subset I$ for which the germs $F_\tau$, $\tau\in C$, generate a free group of rank continuum under composition. All the distinct nonempty reduced words in these generators and their inverses, taken together, are differentially algebraically independent over $\mathbb C(x)$. One may include any prescribed countable set of positive observation times in addition to $C$.

In particular no polynomial differential equation over $\mathbb C(x)$ relates the germs of any finite list of distinct nonidentity words. All generators are observations of the same one-parameter family of initial states. Composition refers to the scalar germs. One can choose $f$ arbitrarily small in any prescribed finite collection of smooth seminorms.

The proof uses only the regular solution argument in [Theorem 2B](Fluid.md) and the formal dimension theorem in [Sections 1–4](Composition.md). It needs neither a singular solution nor a conjecture on special values.

## 1. Localization of nonvanishing

For a finite list of distinct positive times, the Taylor coefficients of positive order at $x=0$ of the $F_\tau$ are continuous homogeneous polynomials in $f$, each of degree its order. This follows by expanding the mild equation. Over any fixed bounded time interval the equation for sufficiently small $x$ is a contraction on a ball of continuous $H^4_\sigma$ paths, with holomorphic dependence on $x$. The coefficient of order one is the heat evolution and every higher coefficient is a sum of bilinear Duhamel integrals of lower coefficients.

Take a nonzero complex polynomial $P$ in any finite set of these coefficients for distinct pairs of time and order. By Theorem 2B with a single amplitude parameter, it is nonzero for some smooth compactly supported solenoidal $g$, since real coefficient lists fill the full real coordinate space. We show that such a witness exists supported in $A$.

Let $a$ be the center of $A$. Set $g_\lambda(y)=\lambda g(\lambda(y-a))$. By scaling and translation the corresponding time-$\tau$ coefficient of degree $k$ at $z$ is

$$
\lambda\, (U_k(\lambda^2\tau,\lambda(z-a)))_1,
$$

where $U_k$ is the degree-$k$ coefficient for $g$. This depends real analytically on $\lambda>0$.

Here are details of analyticity that avoid any assumption on the spatial analyticity of $g$. Expand the finite Duhamel recursion for $U_k(t,y)$ over binary trees and write every integration time as $t$ times a variable in $[0,1]$, ordered along the branches. In Fourier variables the leaves have frequencies $\xi_i$, each edge carries the sum of its descendant frequencies, and the final evaluation contributes $\exp(i y\cdot\sum_i\xi_i)$. The multiplier at each internal vertex is bounded by a constant times the length of its outgoing frequency. The heat factors have product $\exp(-tQ)$ where $Q$ is the sum over edges of squared frequencies times the corresponding fractions of elapsed time, including the final edge to observation. At almost every time fraction the active frequencies sum to $\sum_i\xi_i$ and number at most $k$. Integrating Cauchy–Schwarz gives

$$
Q\ge \frac1k\left|\sum_i\xi_i\right|^2.
$$

For complex $t$ in compact subsets of $\Re t>0$ this bound absorbs the growth from $y$ in any compact complex set. Remaining polynomial factors are integrable against the product of Schwartz Fourier transforms of $g$. The ordered time domains are fixed and the time Jacobian is $t^{k-1}$. Dominated holomorphic integration proves the assertion, including $k=1$.

At $\lambda=1$ the translation by $a$ could change the initial witness. Choose $g$ initially by translating the witness back, so $g_1$ is the original witness. The analytic function obtained by evaluating $P$ cannot vanish on a whole final ray. For all sufficiently large $\lambda$ the support is inside $A$. This proves nonvanishing on the required space.

## 2. A continuum of times

In fact fix any countable subfield $K\subset\mathbb C$. Enlarge the prescribed countable set of times to a countable dense set $T\subset(0,\infty)$. The space of smooth solenoidal fields supported in $A$ is a closed subspace of a Fréchet space. For each polynomial test over $K$ involving finitely many coefficients at times of $T$, the nonvanishing set is open and dense. Indeed the polynomial is continuous and nonzero somewhere by Section 1, and restriction to a line through a witness gives density. Baire's theorem therefore gives a residual set of fields for which all the positive Taylor coefficients at times in $T$ are jointly algebraically independent over $K$.

Fix one such field. For each $l\ge1$, require a nonzero polynomial over $K$ in finitely many coefficient coordinates at $l$ variable times and finitely many fixed times of $T$ to remain nonzero. This condition defines an open dense subset of $I^l$ by continuity and by testing distinct times of $T$ avoiding the fixed ones. There are countably many conditions across all $l$.

To see the simultaneous conclusion directly, enumerate the conditions, including avoidance of every member of $T$ in one variable. Start with a compact interval with interior in $I$. At stage $j$ split every current interval into two disjoint closed subintervals in its interior of diameter at most $2^{-j}$. Choose their centers simultaneously so that the first $j$ conditions hold on every ordered tuple of distinct centers of the required length. Indeed each condition pulls back under a coordinate projection to a dense open set in the product of the allowed open intervals, and one also excludes coincident centers. Shrink the new intervals so the conditions hold throughout the corresponding products. The nested Cantor set $C$ misses $T$. Every finite tuple of distinct points of $C$ eventually lies in separate intervals, so all the positive coefficients at times in $C\cup T$ are jointly independent over $K$.

Apply the formal theorem with variable $x$. Its proof uses only finitely many edges at a time, and so includes this uncountable family. In particular each linear coefficient is nonzero. This proves the theorem.

## 3. Mixing zeta germs with fluid observations

There is a further conclusion **conditional on Paper XXIX** as specified in [Section 5 of the composition proof](Composition.md). The centered germs $x\mapsto\zeta(m+x)-\zeta(m)$, $m\ge2$, may all be added to the generators, with the same conclusion for **mixed** reduced words. Indeed take $K$ in Section 2 to be the field generated over $\mathbb Q$ by the countably many coefficients of these zeta germs. The cited input gives independence of these coefficients over $\mathbb Q$, and Section 2 gives independence of the fluid coefficients over $K$. Apply the formal theorem over $\mathbb Q$ to their union.
