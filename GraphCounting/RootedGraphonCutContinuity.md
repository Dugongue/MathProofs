# Cut-norm continuity of rooted homomorphism densities

See also: [RootedGraphonCut](../RootedGraphonCut/README.md) treats the same cut-continuity question for two-root densities, with Lean files.

Let $F=(V,E)$ be a finite simple graph, let $R\subseteq V$ be its set of labelled vertices, and put $m=|E|$. For a symmetric measurable kernel $W:[0,1]^2\to[-1,1]$ define the rooted function
\[
T_R(F,W)(x_R)=\int_{[0,1]^{V\setminus R}}\prod_{ij\in E} W(x_i,x_j)\,dx_{V\setminus R}.
\]
All $L^p$ norms use Lebesgue product measure. Fixed-point evaluations below use Borel representatives, so the relevant sections are measurable at the specified points. Write $\|D\|_\square=\sup_{S,T}|\int_{S\times T}D|$ for the input cut norm, with the supremum over measurable subsets of $[0,1]$. For the output on $[0,1]^R$, the rectangular cut norm takes the analogous supremum over measurable boxes $\prod_{r\in R}S_r$.

## Theorem

1. For every set of labels, the output rectangular cut norm is at most $4m\|U-W\|_\square$.
2. For each $1\leq p<\infty$, the output is continuous in $L^p$ as a function of the input cut norm if and only if $R$ is an independent set. For independent $R$,
   \[
   \|T_R(F,U)-T_R(F,W)\|_1\leq4m\|U-W\|_\square,\qquad
   \|T_R(F,U)-T_R(F,W)\|_p^p\leq2^{p-1}4m\|U-W\|_\square.
   \]
   The Hölder exponent $1/p$ cannot be increased when an independent labelled vertex is incident with an edge.
3. For $L^\infty$ the map is continuous if and only if all labelled vertices are isolated. At a fixed tuple of points, cut-norm convergence of actual bounded kernel representatives guarantees convergence of the rooted value exactly under the same condition. If some label is incident with an edge, one can even arrange that the rooted values fail to converge almost everywhere along a cut-convergent sequence.

The norm results also hold for cut distance when the output distance minimizes the corresponding norm over simultaneous measure-preserving relabellings of its coordinates.

## The upper estimates

For any measurable $a,b:[0,1]\to[-1,1]$ one has
\[
\left|\int D(s,t)a(s)b(t)\,ds\,dt\right|\leq4\|D\|_\square .
\]
Indeed, split $a,b$ into their positive and negative parts. For one nonnegative pair, write each bounded function as an integral of its superlevel indicators. Fubini then expresses its integral against $D$ as an average of rectangle integrals, each bounded in absolute value by $\|D\|_\square$. There are four pairs.

Given a test function $\psi$ on the labelled coordinates, integrate the rooted difference against $\psi$ and use Fubini to integrate over all vertices. Order the edges and telescope the product, replacing $W$ by $U$ one edge at a time. In the term for edge $ij$, fix all coordinates except $x_i,x_j$. Because $F$ is simple, each unchanged edge factor depends on at most one of these two variables. The remaining factor is $(U-W)(x_i,x_j)$.

For an output box, $\psi$ is a product of one-coordinate indicators. Its factors can be grouped with the unchanged edge factors into a function of $x_i$ and a function of $x_j$, both bounded in absolute value by $1$. The cut inequality then gives $4\|U-W\|_\square$ for the inner integral. Integrating the other coordinates and summing over the $m$ edges gives the rectangular cut estimate.

If $R$ is independent, the endpoints of the changed edge contain at most one labelled vertex. Therefore **any** measurable $\psi$ with $|\psi|\leq1$, after the other coordinates are fixed, depends on at most one of $x_i,x_j$. It can be absorbed into that endpoint's factor. The same argument bounds the integral against every such $\psi$ by $4m\|U-W\|_\square$. Choose $\psi$ to be the sign of the rooted difference to get the $L^1$ bound. The rooted functions have absolute value at most $1$, so the bound for $L^p$ follows from $|z|^p\leq2^{p-1}|z|$ for $|z|\leq2$.

If all labels are isolated, the rooted function is constant in those coordinates. The same edge-telescoping estimate with $\psi=1$ bounds the difference of the scalar values, proving continuity even in $L^\infty$ and pointwise.

## An edge between labels prevents finite-$p$ continuity

Let $N=2^k$, and partition $[0,1]$ into $N$ intervals of equal measure indexed by $a\in\mathbb{F}_2^k$. Define a symmetric step kernel by
\[
U_N(s,t)=\tfrac12(1+(-1)^{a\cdot b})
\]
on the cell with indices $a,b$. Write $H_{ab}=(-1)^{a\cdot b}$. Character orthogonality gives $HH^{\mathsf T}=NI$. For measurable $S,T$, let $s_a$ and $t_b$ be the respective proportions of each cell interval covered by $S,T$. Then
\[
\left|\int_{S\times T}(U_N-\tfrac12)\right|
=\frac{|s^{\mathsf T}Ht|}{2N^2}
\leq\frac{\|s\|_2\sqrt N\,\|t\|_2}{2N^2}
\leq\frac{1}{2\sqrt N}.
\]
Thus $U_N$ converges in cut norm to the constant kernel $W=1/2$.

If $i,j\in R$ are adjacent, the rooted integrand has the factor $U_N(x_i,x_j)$. The row of $H$ indexed by $0$ has no negative entries. Every other row has exactly $N/2$ negative entries. Consequently the rooted function is zero on a set of labelled tuples of measure at least $(N-1)/(2N)$, while $T_R(F,W)=2^{-m}$ everywhere. For each finite $p$ the output distance is therefore at least
\[
2^{-m}\bigl((N-1)/(2N)\bigr)^{1/p},
\]
which does not approach zero.

## A labelled vertex incident with an edge prevents uniform and pointwise continuity

For any measurable $S\subset[0,1]$ of measure $\varepsilon>0$ let $W_S$ be $0$ when at least one endpoint lies in $S$ and $1$ otherwise. Its distance in cut norm from the constant $1$ is exactly $2\varepsilon-\varepsilon^2$, since their difference has a constant sign. If a labelled vertex $r$ is incident with an edge, $T_R(F,W_S)$ vanishes when $x_r\in S$, whereas $T_R(F,1)=1$. This gives $L^\infty$ distance $1$ and, for finite $p$, $L^p$ distance at least $\varepsilon^{1/p}$. In the independent-label case it proves sharpness of the exponent $1/p$.

For a specified tuple of points, take sets $S$ shrinking around its $r$th coordinate. To disprove even almost-everywhere convergence along the whole sequence, list the dyadic intervals in order of increasing level and use them as the successive $S$. The measures tend to zero. For each tuple outside the dyadic endpoints, its $r$th coordinate belongs to one interval per level, giving infinitely many zero values. There are also arbitrarily fine intervals avoiding all labelled coordinates of the tuple. For those intervals, integrating over unlabelled coordinates outside $S$ gives a rooted value at least $(1-\varepsilon)^{|V\setminus R|}$, which tends to one.

## Induced densities

For ordinary graphons valued in $[0,1]$, define the induced rooted function by including a factor $W(x_i,x_j)$ for each edge and $1-W(x_i,x_j)$ for each nonedge. The rectangular cut estimate still holds with $\binom{|V|}{2}$ in place of $m$. The same $L^1$ and finite-$p$ upper estimates hold when at most one vertex is labelled, since no changed factor can then have two labelled endpoints. If two vertices are labelled, their pair contributes either $U_N$ or $1-U_N$. One of the two sign classes of the displayed kernels therefore forces the induced rooted value to vanish on a set of measure tending to one half, while the constant input $1/2$ gives the positive constant $2^{-\binom{|V|}{2}}$. Thus finite-$p$ continuity for induced rooted densities holds exactly when at most one vertex is labelled.

## Relabelling and prior work

A measure-preserving bijection $\phi$ acts by $W^\phi(s,t)=W(\phi(s),\phi(t))$, and a change of variables sends the rooted function to $T_R(F,W)(\phi(x_r):r\in R)$. Taking infima over this same action proves the quotient estimates. The counterexample limits are constant kernels, so output relabelling cannot reduce the displayed lower bounds.

Raghav asks the two-labelled version in [MathOverflow 407316](https://mathoverflow.net/questions/407316/is-homomorphism-density-of-partially-labeled-graph-continuous-with-respect-to-cu). The rooted convention is also used by Araújo, Hladký, Hng and Šileikis in [Prominent examples of flip processes](https://arxiv.org/abs/2206.03884), Definition 2.5. The ordinary mixed-kernel counting argument and a cut-to-cut estimate for two-root induced densities appear in Garbe, Hladký, Šileikis and Skerman, [From flip processes to dynamical systems on graphons](https://arxiv.org/abs/2201.12272), Lemma 3.7 and Claim 4.11. The sharp distinction here concerns the stronger $L^p$ and pointwise topologies. This note gives an informal proof.
