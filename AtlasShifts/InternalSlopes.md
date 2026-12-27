# A common set of bases for simultaneous phase interpolation

## Status and statement

ProofAtlas 453 asks whether every infinite real pattern can be avoided up to translation and positive dilation by a measurable set of positive length. Unbounded patterns are avoided by bounded sets. Suppose a bounded infinite pattern is universal, meaning that it occurs in every positive-length measurable set. Translate it to contain zero and take its closure $A$. This preserves universality by inner regularity. Fix any compact host $E$ of positive length and put

$$
K=\{(x,u): x+e^u A\subset E\}.
$$

Here is a necessary condition. Fix **any** sequence $\lambda_n\to+\infty$ and any positive tolerances $\delta_j\to0$. At step $j$ prescribe a real analytic vector $f_j : \mathbb R\to\mathbb R^{d_j}$ such that every nonzero integral linear combination of its coordinates is nonconstant. For every $0<\epsilon<|E|$ there are a compact set $X\subset E$ with $|E\setminus X|<\epsilon$, a subsequence $n_j$, finite alphabets $D_j$ of size at least two, and a continuous embedding

$$
X\times\prod_j D_j\longrightarrow K,\qquad (x,w)\mapsto(x,U(x,w)).
$$

The symbols in $D_j$ are points of a uniform grid of mesh less than $\delta_j$ in the unit torus of dimension $d_j$. The entire grid is used. In torus sup distance,

$$
d(\lambda_{n_j}f_j(U(x,w)),w_j)<\delta_j.
$$

In particular, take $f_j(u)=(u,e^u,\ldots,e^{ju})$. Logarithms, scales and powers can be prescribed jointly to vanishing error. The targets can be chosen separately at each exact base after the subsequence is known. The copies remain inside a single essential part of $K$ described below. 

## Cost and essential domains

For a parameter family $P$ let $c(P)$ be the infimum of lengths of open sets meeting every represented copy. This is monotone and countably subadditive by taking unions. It is at most the outer length of the base projection since $0\in A$. We have $c(K)=|E|$, since a cheaper open set leaves a positive compact remainder. Write $K(I;Y)$ for parameters with $u\in I,x\in Y$, and suppress $Y$ for $Y=E$.

Each single log scale costs zero. Choose $N$ distinct offsets in $e^u A$. Partition a bounded interval containing $E$ into half-open cells finer than the minimum separation. Select cells independently with probability $p$. Each represented base at this scale has probability $(1-p)^N$ of missing all selected cells at its chosen offsets. Add these missed bases themselves to the selected cells and use outer regularity. The cost is at most $p$ times the interval length plus $|E|(1-p)^N$ by averaging. Let $N$ increase and then $p$ decrease.

For any Borel window $I$, remove from $E$ a maximal measurable set of bases over which $K(I)$ costs zero. Take a union along a sequence approaching the supremal length and enlarge to a Borel hull. The remaining Borel set $B(I)$ is unique modulo null sets. It respects inclusions and countable unions modulo null sets by subadditivity and maximality. For open $I$, almost every base in $B(I)$ supports an actual copy there, since the projection is a countable union of compact sets and its complement costs zero.

For $\epsilon>0$ there is $\kappa(I,\epsilon)>0$ such that

$$
Y\subset B(I),\quad |Y|\ge\epsilon\quad\Longrightarrow\quad c(K(I;Y))\ge\kappa(I,\epsilon)
$$

for measurable $Y$. Otherwise a sequence with summable costs has a limsup of length at least $\epsilon$ and zero cost over it, a contradiction.

Keep only pairs in $K$ satisfying $x\in B(J)$ for every rational open interval $J$ containing $u$. The discarded family costs zero by countable subadditivity. Call this retained set $K_*$. We will land in $K_*$.

## A transfer estimate

Let $I$ be a bounded open interval, $f$ one admissible vector and $V$ a nonempty open torus box. Put $I_\lambda=I\cap\{u : \lambda f(u)\bmod1\in V\}$. Then

$$
|B(I)\setminus B(I_\lambda)|\longrightarrow0.
$$

First find a real trigonometric polynomial $P\le 1_V$ of positive mean by uniformly approximating a continuous bump between zero and one and subtracting the approximation error. Remove the zeros of $(k\cdot f)'$ for all nonzero frequencies in $P$. They are isolated and cost zero. Exhaust the remaining window by open sets $I'$ with compact closure inside it. Given $\epsilon>0$, fix one losing less than $\epsilon/2$ of $B(I)$.

There are finitely many shifts $r_i=v_i/\lambda$, $1\le i\le M$, such that for all large $\lambda$ each $u\in I'$ has some $u+r_i\in I_\lambda$. Indeed average $P(\lambda f(u)+v f'(u))$ over $0\le v\le C$. Each nonconstant Fourier term averages to $O(1/C)$ uniformly by the derivative bounds on the compact closure. Fix $C$ giving a strictly positive uniform lower bound. A fixed finite mesh preserves positivity of the average by uniform Lipschitz bounds in $v$. Taylor's theorem gives the same for $P(\lambda f(u+v/\lambda))$ for large $\lambda$, proving the assertion.

Suppose $Y=B(I')\setminus B(I_\lambda)$ has length at least $\epsilon/2$. We require small affine maps $g_{i\ell}(z)=e^{r_i}z+b_{i\ell}$ returning a common large part of $Y$ to $Y$ for every $i$, with possibly different $\ell$. Here the number of maps must be independent of how finely $Y$ oscillates.

For $0<\eta<1$ partition a fixed bounded interval containing $E$ into at most $D/\eta$ bins of length at most $\eta/2$, with $D$ fixed. Discard bins containing less than $a\eta$ of $Y$, choosing $a>0$ small enough to lose at most $\epsilon/8$. For large $\lambda$, $|e^{r_i}x-x|<\eta/2$ on $E$. Thus a uniform translation in $[-\eta,\eta]$ returns any remaining point to $Y$ with probability at least $a/2$, by its own bin. Take $L$ independent choices for each $i$, with $|E|M(1-a/2)^L<\epsilon/8$. Integration gives fixed translations and a set $Y'\subset Y$ of length at least $\epsilon/4$ with the required simultaneous returns.

For any such map $g$, copies failing to map into $E$ meet $E\setminus g^{-1}E$. This costs arbitrarily little uniformly as $\eta$ decreases and then $\lambda$ increases, by continuity of translations and dilations in $L^1$. Since $M,L$ were fixed independently of $\eta$, make the total less than $\kappa(I',\epsilon/4)$. Every remaining copy over $Y'$ in $I'$ maps under one of the maps to $K(I_\lambda;Y)$, of cost zero. Pulling back open holes multiplies their lengths by $e^{-r_i}$. This contradicts the lower bound over $Y'$ and proves the estimate.

## Keeping all levels together

For the full window, $|E|=c(K)\le |B(\mathbb R)|$ since the omitted part costs zero and bases cover the retained copies. Thus $B(\mathbb R)$ has full length in $E$. Exhaust the line by bounded intervals and start with one whose essential domain loses less than $\epsilon/3$ of $E$. At level $j$ choose the grid $D_j$ and pairwise disjoint open boxes about its points with closures within distance $\delta_j$ of their centers. There are finitely many parent intervals. Apply the estimate to every parent and every box with the same sufficiently large $\lambda_{n_j}$, taking $n_j>n_{j-1}$. Cover each resulting open window by countably many rational intervals of diameter at most $2^{-j}$ with closures inside the window. Retain finitely many whose essential domains cover the parent's essential domain up to a prescribed error, separately for each symbol. This follows from the estimate and continuity under increasing unions.

Remove all exceptional bases at each stage, budgeting the sum over all levels, parents and symbols below $\epsilon/3$. Remove also the null exceptions for actual copies and monotonicity among the countably many intervals used and all rational intervals. For each remaining base and word choose recursively the first retained child for its symbol whose essential domain contains the base. These choices are Borel functions of the base for each finite word. By inner regularity and Lusin's theorem with total further loss below $\epsilon/3$, restrict to a common compact $X$ on which all finite choices are continuous.

Nested closures give a unique limit $U$ and uniform diameter bounds give joint continuity. Actual copies in the intervals converge at that very base, so closedness gives membership in $K$. Every rational neighborhood of the limit eventually contains a chosen interval, giving membership in $K_*$. Disjoint boxes separate distinct words, proving the embedding by compactness.

For the powers example, give the digits independent uniform laws. At each fixed base the first $d$ phases converge in distribution along the subsequence to Haar measure for every fixed $d$. This persists after any fixed absolutely continuous reweighting of the word law to a probability. Indeed approximate the density in $L^1$ by functions of finitely many digits, then use independence of later digits, the shrinking errors and uniform grid convergence. Even within every fixed cylinder the later choices remain available.

## Scope

The joint restriction principle here is to keep the same base and compatible witnesses at every refinement. The [OpenAI research history](https://github.com/openai/math/blob/main/history.md#december-25-2026) motivated the comparison question. No arithmetic cohomology theorem is needed for this argument.

For context see the [geometric-pattern result](https://arxiv.org/abs/2611.02454) and [work on exceptional scales](https://arxiv.org/abs/2611.15734). The subsequence and fiber laws here may depend on the frequency sequence. This gives no single law with decay along every frequency and supplies no contradiction for general infinite patterns. The conjecture remains unresolved here.
