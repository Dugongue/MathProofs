# Existence of an isolated point is complete for the second existential level

**Theorem.** Given a quantifier-free semialgebraic set, deciding whether it has an isolated point is $\exists\forall\mathbb R$-complete under polynomial-time many-one reductions on bit strings. Hardness holds already for the real zero set of one nonnegative integer polynomial of degree at most four in variable dimension.

This addresses [Schaefer, Cardinal and Miltzow, A-Open3](https://arxiv.org/pdf/2407.18006#page=84). The hardness argument of [Bürgisser and Cucker, Corollary 6.8](https://eccc.weizmann.ac.il/report/2005/138/download/#page=15) uses isolation at a specified point. Here the choice of point carries a full existential block.

Membership follows by guessing a point and a positive isolation radius and universally testing other points. For hardness use the complement of the closed-cube $\forall\exists$ equation problem, already complete at level two by [Schaefer and Štefankovič, Propositions 2.14 and 2.18](https://arxiv.org/pdf/2210.00571). See also [the fixed-level argument](Proof.md). Thus the input question is
$$
\exists x\in[-1,1]^n\quad\forall y\in[-1,1]^m\quad G(x,y)\ne0
$$
with $G$ an integer polynomial of degree at most four and $n,m\ge1$. Replace each interval by a circle in two coordinates, reading the first coordinate. Write $X=(S^1)^n$, $Y=(S^1)^m$ and still write $G$ for the pullback. Set $F=G^2$. The question is whether
$$
V=\max_{x\in X}\min_{y\in Y}F(x,y)>0 .
$$
We construct a finite list described by equations containing a winning $x$ whenever one exists. We never enumerate the list.

## Stationarity

For a polynomial $H$ write $D_x H,D_y H$ for the lists of derivatives in the circle directions $-b\partial_a+a\partial_b$ at each coordinate pair $(a,b)$. For $1\le k\le n+1$ take $x\in X$, distinct $y_1,\ldots,y_k\in Y$, and real weights $\lambda_i$ summing to one. Impose
$$
D_y H(x,y_i)=0\ (1\le i\le k),\qquad
H(x,y_i)=H(x,y_1)\ (2\le i\le k),\qquad
\sum_i\lambda_i D_x H(x,y_i)=0. \tag{1}
$$

Every maximizer $x$ of $\min_y H(x,y)$ occurs in some (1). Indeed zero belongs to the convex hull of the $x$-gradients at the compact set of minimizing $y$. Otherwise strict separation gives a rotation direction with uniformly positive derivative there. This derivative stays uniformly positive in a neighborhood of the minimizers for a sufficiently short rotation. On the compact complement, if nonempty, the values have a uniform positive gap above the old minimum which persists for short rotations. This contradicts maximality. Apply Carathéodory's theorem in dimension $n$ and stationarity in $y$. No sign constraints on the weights are needed in the candidate systems.

## A perturbation space of polynomial size

Use $H=F+\sum_{j=1}^N c_j P_j$. We describe integer polynomials $P_j$ with polynomial $N$, degrees and description lengths as arithmetic circuits. At each tuple with distinct $y_i$ the perturbations can prescribe independent values and first derivatives at all $(x,y_i)$.

Take linear forms on the $2m$ ambient $y$ coordinates with vectors $(1,s,\ldots,s^{2m-1})$ for consecutive integers $s$ from zero through $(2m-1)\binom{n+1}2$. Some form $L$ separates all $y_i$, since a pair rules out at most $2m-1$ choices. For every form include the powers $L^j$ for $0\le j\le2n+1$, and their products with each single ambient coordinate of $x$ or $y$. For the separating form, univariate Hermite interpolation gives polynomials $h_i$ of degree at most $2k-1$ with values $\delta_{ij}$ and first derivatives zero at the nodes $L(y_j)$. Then $h_i(L)$ times any affine form prescribes an arbitrary first jet at $(x,y_i)$ and zero jets at the other points. This works also after restriction to tangent directions.

For fixed $k$ the unknown manifold before (1) has dimension $n+km+k-1$, exactly the number of equations. At every tuple the map to the residuals of (1) has surjective derivative in the coefficients. The values and $y$-derivatives supply the first two groups, and at least one weight is nonzero, so the $x$-derivatives supply the last. The joint zero set in unknowns and coefficients is therefore a smooth manifold of dimension $N$. By Sard's theorem almost every coefficient vector is a regular value of its projection to $\mathbb R^N$. The corresponding fiber is discrete or empty, hence finite by semialgebraic cell decomposition. Compactness of the distinct-point domain and weight space is unnecessary. Simultaneous finiteness for all $k$ follows off a null set.

## Deterministically choosing the coefficients

An arbitrary generic real vector cannot just be included as part of a candidate, since it could move continuously.

For each $k$, infinitude of the fiber has a fixed-block first-order test with free variables $c$. It says some point of the fiber has distinct fellow points within every positive radius. This is equivalent to infinitude for semialgebraic sets by cell decomposition. Its quantifiers can be written $\exists u\,\forall\rho\,\exists u'$ with polynomial-size matrices testing (1) and the distance conditions, including manifold and distinctness tests. Gate evaluations and their differentiated expressions have polynomial circuit size and may be placed in the final existential block, with all gate equations required unconditionally.

Use the [quantitative elimination bounds and sampling argument](Proof.md) from [Basu, Theorem 2.27](https://www.math.purdue.edu/~sbasu/raag_survey2011_final-sep4-2014.pdf#page=16). Choose a power of two $D$ strictly above the eliminated degree bounds for all these tests. Put
$$
c_j(t)=t^{D^{j-1}},\qquad 0<t<1 .
$$
Every nonzero eliminated polynomial stays nonzero for sufficiently small $t$, by the distinct base-$D$ exponents. At any such specialization all signs are constant on some open neighborhood in the **full coefficient space**, ignoring identically zero polynomials. None of the infinitude tests can hold there, since each exceptional set has measure zero. Thus all fibers are finite along this curve for all sufficiently small positive $t$.

Put $M=\max_{X\times Y}|\sum c_j(t)P_j|$. Require either $V=0$ or $3M<V$. This holds eventually by compactness and uniform convergence. It has a fixed-block test of polynomial size. For example $V=0$ means $\forall x\in X\,\exists y\in Y$ with $F(x,y)=0$. The second alternative is
$$
\exists x\in X\ \forall y\in Y,\ v\in X,\ w\in Y,\quad
 F(x,y)>3\left|\sum_j c_j(t)P_j(v,w)\right|.
$$
Compactness makes the strict test equivalent to the stated gap. Quantifier guards and polynomial-size gate equations suffice.

Apply single-variable sampling to the gap test and each infinitude test **after** substituting the curve by squaring gates. There are polynomially many tests, each of fixed block count. Take the largest required chain length so the same $t=2^{-2^h}$ samples all their eventual truth values. The bounds are computed from syntax without deciding the tests. Both $h$ and $N\log D$ are polynomially bounded. This specifies fixed rational coefficients using polynomially many exact operations. If $V>0$, any maximizer $x_*$ of the perturbed minimum satisfies
$$
\min_y F(x_*,y)\ge V-2M>0
$$
by comparing both minima with their unperturbed values. Thus the finite systems contain a winning $x$ whenever one exists.

## From the finite list to one quartic

Express distinctness in each system by equations $u_{ij}\|y_i-y_j\|^2=1$ with uniquely determined extra variables. Take the disjoint union over $k$ in common coordinates, padding unused coordinates with zeros and including a tag equal to $k$. This is a finite real algebraic set $C$. For example, a product of the sums of squares of the branch equations including padding and tag conditions describes the union by a polynomial-size arithmetic circuit.

Over each candidate add a real parameter $s$ and $m$ pairs $w_i$ with
$$
\|w_i\|^2=s^2,\qquad s^4 G(x,w/s)=0.
$$
The last polynomial means its termwise homogenization in the second argument to degree four. At $s=0$ there is exactly the apex $w=0$. For $s\ne0$ the equations are precisely $w=sy$ for a counterexample $y\in Y$. Every nonzero point in such a fiber can be varied by scaling, and such points accumulate at the apex if they exist. Because $C$ is finite, a point of the total set is isolated exactly when it is the apex over a winning candidate. This applies even when different candidates have the same first coordinate.

Finally impose all arithmetic gates as separate equations of degree at most two, including the constant chains. Their graph is homeomorphic to the original set by evaluation and coordinate projection. This also prevents extra degrees of freedom from unused branches, since all gate equations hold globally. Clear rational denominators in these small equations and sum their squares. The resulting expanded quartic has polynomial bit length and preserves isolated points in both directions. $\square$

**Compact strengthening.** One can require the output zero set to be compact. In the construction add one coordinate $r$ and the equation $r^2+s^2=1$ before introducing gate variables. Each winning candidate has exactly two isolated points $(r,s,w)=(\pm1,0,0)$. Each losing candidate has a union of circles
$$
(r,s,w)=(\cos\theta,\sin\theta, y\sin\theta)
$$
indexed by its counterexamples $y$, including both poles. There is no isolated point on any such circle. The set before adjoining gates is closed and bounded because $C$ is finite and $\|w_i\|=|s|\le1$. Adjoining gates preserves compactness by continuity. This is a promise on the inputs to the decision problem.
