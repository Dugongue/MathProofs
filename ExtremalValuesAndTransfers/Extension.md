# Absolute Lipschitz extendability from a single polynomial mesh and integer colouring counts

Let $\mathrm{ae}(n)$ be the worst extension constant for a map of an $n$-point subset of any metric space into any real Banach space. Complex Banach targets are covered by forgetting scalar multiplication. All rates below concern $n\ge2$.

We give an explicit asymptotic equivalent in terms of finite integer sums. The structural step is a localization theorem. Up to a multiplicative $1+O(1/\log n)$, a **single** graph suffices for all ambient metric spaces. Its vertex set is an $n$-dimensional grid of side polynomial in $n$, with edges at unit maximum distance. It suffices to test terminal sets of polynomial aspect ratio. We then eliminate the continuous targets and the optimization from the comparison function by an integer colouring formula.

This is a combinatorial asymptotic equivalent. Its sums can be very large. It does not decide which, if either, of the familiar elementary upper and lower scales is sharp. See [Naor and Ren, §1.2](https://arxiv.org/pdf/2502.10543v3) and [Naor and Rabani](https://arxiv.org/abs/1506.04398) on the extension problem and [Basso](https://arxiv.org/abs/2104.14238) on relative projection constants for a given terminal space.

## 1. A function of $n$ involving only finite sums

Set
$$
 M=n^{40},\qquad P=n^8 M,\qquad h=P^{10n^2},\qquad
 G=\{0,\ldots,M\}^n.
$$
Join distinct $x,y\in G$ when $\|x-y\|_\infty=1$. Its graph metric is $\delta(x,y)=\|x-y\|_\infty$, by moving all unfinished coordinates in parallel.

For each ordered list $s=(s_1,\ldots,s_m)$ of distinct vertices, $2\le m\le n$, form the finite set
$$
 T_s=\{a\in\{-M,\ldots,M\}^m:a_1=0,\ |a_i-a_l|\le\delta(s_i,s_l)\ \text{for all }i,l\}.
$$
Write $e_1=0$ and $e_2,\ldots,e_m$ for the usual basis of $\mathbb Z^{m-1}$, and omit the initial zero of $a$ in scalar products.

For $0\le j\le P$ let $C_s(j)$ be the following sum. For each colouring $b:G\to\{-PM,\ldots,PM\}^{m-1}$ include the summand
$$
 \prod_{i=1}^m {\bf1}_{b(s_i)=j e_i}
 \prod_{\{x,y\}\ {\rm edge}}\prod_{a\in T_s}
 {\bf1}_{|\langle a,b(x)-b(y)\rangle|\le P}.
$$
All the lists use the same grid. Define
$$
 A(n)=P\left(\sum_{j=1}^{P}j^h\prod_s C_s(j)\right)^{-1/h}. \tag{1}
$$
No metric spaces, Banach targets or extension constants are input to (1).

**Theorem.** The sum in (1) is positive and
$$
 \mathrm{ae}(n)=\big(1+O(1/\log n)\big)A(n).
$$
In particular the ratio tends to one. The proof gives a more economical alternative to the colouring sums if linear programming is allowed, with explicit control of both errors in passing to the single graph.

## 2. Localization without accumulating a loss per cluster

Write $L$ for the supremum of absolute extension constants for sets of two through $n$ points with diameter divided by minimum separation at most $16n^4$. Each constant uses arbitrary ambient metrics and Banach targets. Allowing fewer than $n$ terminals cannot increase the unrestricted supremum. Add extra leaves of any positive length at one terminal and give them its value. All constants are finite, for instance by the elementary bound proved in §4.

We claim
$$
 \mathrm{ae}(n)\le (1+16/\log n)L. \tag{2}
$$
Take any ambient metric space $(X,d)$, any terminal set $S$ of size $n$, and any 1-Lipschitz $f:S\to Z$. Use any $L'>L$. For each scale $\lambda>0$ partition $S$ into components by joining terminals at distance at most $16n\lambda$. A component has diameter at most $16n^2\lambda$. Choose a maximal $\lambda/n^2$-separated subset in each component. Its aspect ratio is at most $16n^4$ when nonsingleton. Extend the restriction of $f$ to this subset to all of $X$ with constant $L'$, using a constant map for a singleton. Fix choices once per subset. Use a fixed ordering for nearest terminal ties and greedy selection. The sets and therefore the extensions change only at finitely many scales.

For $x\notin S$ put $t_x=d(x,S)$ and choose a nearest terminal $s_x$. Let $F_\lambda(x)$ be the selected extension in its component. Whenever $t_x\le\lambda\le n t_x$,
$$
 \|F_\lambda(x)-f(s_x)\|
 \le L't_x+(1+L')\lambda/n^2
 \le (1+2/n)L't_x . \tag{3}
$$
If the scale belongs to both intervals for $x,y$, points using one component satisfy the $L'$ bound. For different components $d(x,y)>(16n-2)\lambda$. By (3) and the terminal Lipschitz bound their image distance is at most
$$
 d(x,y)+6L'\lambda\le (1+1/n)L'd(x,y).
$$

Define $F(x)$ by averaging $F_\lambda(x)$ with measure $d\lambda/(\lambda\log n)$ on $[t_x,n t_x]$, and put $F=f$ on $S$. These are finite mixtures. To compare two points outside $S$, assume $t_x\le t_y$ and couple the two averages identically on the overlap. The remaining mass is
$$
 \theta=\min\{1,\log(t_y/t_x)/\log n\}.
$$
On this part pair the two scales arbitrarily, calling them $\lambda_x,\lambda_y$. Evaluate the extension used by $y$ also at $x$. If $s_x$ belongs to the component used by $y$, this extra value differs from $f(s_x)$ by at most $L't_x+2L't_y/n$, by the first inequality of (3) at $\lambda_y$. Therefore
$$
 \|F_{\lambda_x}(x)-F_{\lambda_y}(y)\|
 \le L'(d(x,y)+3t_x+2t_y/n).
$$
Otherwise $d(x,y)>(16n-2)\lambda_y$ and the previous different-component estimate applies since $t_x\le t_y\le\lambda_y$. Using $t_y\le t_x+d(x,y)$ and $\theta t_x\le d(x,y)/\log n$ proves the asserted bound on averaging. The comparison with a terminal uses the same argument with $t_x=0$ and $F_{\lambda_x}(x)=f(x)$. Letting $L'$ decrease to $L$ proves (2).

## 3. From bounded aspect ratio to one finite graph

Let $E$ denote the worst extension constant of the terminal lists $s$ in $G$ with arbitrary Banach targets, extending **only to $G$**. We prove
$$
 E\le\mathrm{ae}(n),\qquad L\le(1+O(1/n))E. \tag{4}
$$
The first inequality follows by adding leaves. For the second take a set of the aspect ratio in §2, rescale to minimum distance one, and let $f$ have Lipschitz constant one. The terminal metric embeds isometrically in $\ell_\infty^n$ by the list of distances to the terminals, padded by zeros. This map extends contractively to any ambient metric space by extending each coordinate by the scalar Lipschitz extension formula. Thus an extension to $\ell_\infty^n$ at this embedding suffices.

Set $a=n^{-28}$. Round these vectors to $aG$ within $a$ in maximum norm, possible since $16n^4\le aM$. Assign the original values at the rounded vectors, still distinct. Extend on $aG$ with constant $D=E'/(1-2a)$ for any $E'>E$. Extend provisionally to all of $\mathbb R^n$ by coordinate clipping to the grid box followed by nearest grid rounding. This gives a step function $g$ with
$$
 \|g(x)-g(y)\|\le D(\|x-y\|_\infty+2a).
$$
The additive error can be removed with small multiplicative loss. Convolve with the product of $n$ triangular densities $(1-|t|/\rho)_+/\rho$, where $\rho=n^{-6}$, obtaining $g_0$. This convolution has finite-dimensional range in the span of the grid values. In every direction $v$ of maximum norm one, the distributional second derivative of the product kernel is a measure of total variation at most $4n^2/\rho^2$. Indeed each first derivative has norm $2/\rho$ in $L^1$ and each second derivative has variation $4/\rho^2$. Subtracting a constant $g(x)$ inside the convolution therefore bounds the second directional derivative by $4n^2D(\rho+2a)/\rho^2$. The estimate may first be used after further convolution by an arbitrarily small smooth probability kernel and then passed to the limit. Along a line, comparing the derivative to a forward difference of step $u=\rho/n^4$ now gives
$$
 \operatorname{Lip}(g_0)
 \le D(1+2a/u+2n^2u(\rho+2a)/\rho^2)
 \le D(1+O(n^{-2})).
$$
At each original terminal $z_i$ the error is at most $D(\rho+3a)$. Correct by adding the sum of $(1-3\|x-z_i\|_\infty)_+$ times the corresponding error vectors. At most one bump is nonzero at a point, so the Lipschitz cost is at most $6D(\rho+3a)$ by considering the two possibly active terms. This proves (4) on letting $E'$ decrease to $E$.

## 4. Eliminating the Banach target

For the list $s$ equip $\mathbb R^{m-1}$ with the norm
$$
 \|u\|_s=\max_{a\in T_s}|\langle a,u\rangle|.
$$
The same norm results on allowing all real 1-Lipschitz potentials on the terminals vanishing at $s_1$. Indeed for such a potential $a$ the simultaneous rounding $\lfloor a_i+\tau\rfloor$, with $\tau$ uniform in $[0,1)$, retains the integer bounds on differences and has mean $a$. Coordinate unit tests are allowed. The map $s_i\mapsto e_i$ is isometric by the distance potentials. For any Banach-valued 1-Lipschitz terminal data, the linear map taking $e_i$ to $f(s_i)-f(s_1)$ is contractive, by applying unit dual functionals and the real potential description. Consequently $E$ is the maximum over the lists of the least Lipschitz constant of an extension of this one isometric map for each list. These minima are attained by compactness, since a bound on the constant bounds each coordinate by that constant times $M$ and the first terminal maps to zero.

For completeness any $m$-point terminal metric has absolute extension constant at most $m-1$. Use the same norm defined via real potentials for a general metric. Take a minimum spanning tree and use the $m-1$ differences $e_i-e_j$ over the tree edges as a basis, normalizing each by its length. The corresponding coordinate functional on the terminal vectors is a constant plus or minus the edge length times the indicator of one side of its cut. It is 1-Lipschitz since no shorter pair crosses that cut. Extend each coordinate contractively and add the basis expansions. Composition with the contraction above and translation give the bound.

## 5. The integer comparison and the moment

Let $J$ be the largest $j$ for which every list admits a colouring counted in (1). A colouring divided by $j>0$ is an extension with constant at most $P/j$, because the edge inequalities imply the metric inequalities by shortest paths. Conversely let
$$
 j_0=\left\lfloor\frac{P-2nM}{E}\right\rfloor .
$$
This is positive by $1\le E\le n-1$. For each list multiply a minimizing extension by $j_0$ and round every coordinate to the nearest integer. Terminal values are unchanged by rounding. All coordinates before rounding have absolute value at most $(P-2nM)M$ by the coordinate tests, so they stay inside the colour range. The edge tests increase by at most $(m-1)M$ by the triangle inequality. Thus these are valid colourings and
$$
 \frac{P-2nM}{E}-1\le j_0\le J\le P/E .
$$
In particular $P/J=(1+O(n^{-7}))E$.

Finally let $N=|G|=(M+1)^n$. There are at most $n N^n$ lists and each count is at most $(2PM+1)^{nN}$. Recall that
$$
 h=P^{10n^2}
$$
in (1). Then
$$
 J\le\left(\sum_{j=1}^P j^h\prod_s C_s(j)\right)^{1/h}
 \le J\exp\left(\frac{\log P+n^2N^{n+1}\log(2PM+1)}{h}\right)
 =J(1+O(n^{-2})).
$$
Indeed $N\le P^n$. This proves the claimed asymptotic equivalent by (2) and (4).

The localization and smoothing steps bear the main geometric content. In particular a larger extension loss than that of the listed finite grid tests, by any fixed factor greater than one, cannot persist along a sequence with $n$ tending to infinity. No restriction on the aspect ratio, ambient cardinality, or target dimension is imposed in this conclusion.

## 6. Effective two-sided bounds at every fixed cardinality

The proof also gives a precision parameter independent of the number of terminals. For any integer $q\ge n$, take the graph $\{0,\ldots,q^{40}\}^n$, retaining lists of length two through **$n$**. For each list minimize a scalar $c$ over real, rather than integer, vector colours. Require $b(s_i)=e_i$ and impose the same edge tests with $c$ in place of $P$, using the potential range $[-q^{40},q^{40}]$. Write $E_{n,q}$ for the largest of the minima. These rational numbers satisfy
$$
 E_{n,q}\le \mathrm{ae}(n)
 \le (1+16/\log q)(1+10/q^2)E_{n,q}.
$$
In §§2–3 use $q$ instead of $n$ for all scales, estimates, grid parameters and upper bounds on dimension. Keep the actual dimension $n\le q$. The smoothing estimates only improve in this lower dimension, and the distance vectors still fit. The component diameter estimate only becomes easier. The factor in the second inequality of (4) is at most
$$
 \frac{1+2q^{-18}+2q^{-2}(1+2q^{-22})+6(q^{-6}+3q^{-28})}{1-2q^{-28}}
 \le 1+10/q^2.
$$
The identification in §4 is exact. This proves the two-sided estimate. At $q=n$ the total number of variables and inequalities of all these linear programs is at most $n^{O(n^2)}$ with $O(\log n)$-bit integer coefficients, since the grid has $n^{O(n)}$ vertices, the list length is at most $n$ and each potential has at most $n$ coordinates. Letting $q$ increase instead proves effective approximability of the absolute extension constant at each fixed $n$ from both sides.

There is a quantitative consequence for precision independent of cardinality. For $0<\epsilon\le1$ choose $q=\max(n,\lceil\exp(64/\epsilon)\rceil)$. Then the factor is at most $1+\epsilon$, since both excesses are at most $\epsilon/4$. The grid now has at most $q^{41n}$ vertices. The number of lists is at most $nq^{41n^2}$ and each has at most $(2q^{40}+1)^n$ potential tests per edge. Consequently the total linear program description size in bits is at most
$$
 \exp\!\big(O(n^2(\log n+1/\epsilon))\big).
$$
The estimate permits explicitly writing every constraint and each individual list. No bound on the ambient space of an original extension problem enters it.
