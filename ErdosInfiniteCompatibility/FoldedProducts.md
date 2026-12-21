# Countably many independent bases and an exact boundary test

An infinite bounded real pattern $A$ is measure universal if every positive-measure Lebesgue measurable set contains $x+tA$ for some $t\ne0$. Normalize by translation so $0\in\overline A$. The test below concerns a single positive scale shared by a countable family of independent bases. The sets may be unrelated and the bases may approach the two ends of their intervals at different rates.

The finite-product starting point is the use of relative configurations in [Left to Solve, Erdős 120, notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0). We use periodization on separate intervals in a countable product. This allows velocities for which the product law on the original line coordinates is singular to its orbit average.

## The theorem

For each $i\ge1$ take a bounded nondegenerate closed interval $I_i$, a compact $K_i\subset I_i$ and a velocity $c_i\in\mathbb R$. Draw independent $Y_i$ with densities
$$
 f_i=g_i\,1_{K_i},
$$
where $g_i\ge0$ vanishes outside $I_i$, has bounded variation on the line including the endpoint jumps, and $\int_{K_i} g_i=1$. Write $V(g_i)$ for this total variation. Suppose
$$
 \sum_i |I_i\setminus K_i|\,V(g_i)<\infty. \tag{1}
$$
For $u>0$ put
$$
 b_i(u)=\Pr(Y_i+u c_i\overline A\not\subset I_i).
$$
This is a test involving **only the two extreme points** of $\overline A$.

**Theorem.** If $A$ is measure universal, the following are equivalent.

1. For some $u>0$, $\sum_i b_i(u)<\infty$.
2. Almost surely there are arbitrarily small $t>0$ with
   $$
      Y_i+t c_i\overline A\subset K_i\qquad\text{for every }i. \tag{2}
   $$
3. With positive probability there is at least one $t>0$ satisfying (2).

If condition 1 fails, almost surely no such $t$ exists, even with every $K_i$ replaced by $I_i$. This implication holds for any pattern. If condition 1 holds, a positive probability of failure of small-scale recurrence is sufficient to disprove universality. All statements for negative scales follow by negating the velocities. No assertion that every infinite pattern is universal is involved.

## Oriented recurrence along a line

For a compact set $B\subset\mathbb R$, almost every $x\in B$ admits arbitrarily small **positive** $t$ with $x+t\overline A\subset B$, assuming universality. To see this, if the exceptional set is positive, some cap $1/m$ gives a positive exceptional set. These sets are Borel by taking countably many compact scale bands and projecting compact sets. Choose a positive compact subset $D$ of that exceptional set of diameter below $\operatorname{diam}(A)/m$. For some $r$ the set $D\cap(r-D)$ has positive measure by integrating over $r$. A copy in the intersection has scale of magnitude below $1/m$, and reflection about $r/2$ changes its sign if needed. Closedness includes the base and the whole closure. This contradicts the choice of $D$. Compact exhaustion gives the conclusion for arbitrary closed $B$.

In particular consider the space
$$
 \mathbb R^N\times\prod_{i>N}(\mathbb R/\ell_i\mathbb Z),\qquad \ell_i>0,
$$
with Lebesgue measure times product Haar probability. For a closed subset $F$, almost every $y\in F$ has arbitrarily small $t>0$ such that $y+ta(c_i)_i\in F$ for every $a\in\overline A$. Indeed the failure set is Borel by compact scale bands. On any orbit under $s\mapsto y+s(c_i)_i$, the times of visits to $F$ are closed, and failure has time measure zero by the line statement. Integrate over $s\in[0,1]$ and $y$, and use translation invariance. No boundedness of the velocities is needed for continuity in the product topology.

## Folding the holes

First take $Y_i$ uniform on $J_i\cap K_i$ for intervals $J_i\subset I_i$ of lengths $\ell_i$ with $|J_i\cap K_i|>0$. Assume
$$
 \sum_i |I_i\setminus K_i|/\ell_i<\infty. \tag{3}
$$
The product of these laws is absolutely continuous with respect to independent uniform laws on $J_i$. Indeed the joint event of landing in every $K_i$ has positive probability by (3), and conditioning on it gives exactly the specified independent laws.

In the circle of period $\ell_i$, remove the projection of the open set $\operatorname{int}(I_i)\setminus K_i$. Call the remaining closed set $F_i$. The removed Haar measure is at most $|I_i\setminus K_i|/\ell_i$. Uniform points of $J_i$ project to Haar probability, so almost surely only finitely many initial residues land outside $F_i$. This remains true under the specified conditional laws.

For each $N$, project only the coordinates $i>N$, keeping the first $N$ coordinates real. The resulting law is absolutely continuous with respect to the mixed measure of the preceding section. Apply oriented recurrence to the closed set
$$
 \prod_{i\le N} K_i \times \prod_{i>N} F_i .
$$
Almost surely all these implications hold simultaneously. Choose $N$ beyond the last exceptional initial residue. The resulting arbitrarily small positive times work on the first $N$ coordinates and on all the projected tails.

By condition 1 and the first Borel–Cantelli lemma, almost surely $Y_i+u c_i\overline A\subset I_i$ for all but finitely many $i$. The initial points are interior to every $I_i$ almost surely. By convexity, boundedness of $A$ and shrinking the cap to handle the finitely many exceptions, all the physical displacements at sufficiently small positive times lie strictly inside the intervals. Thus any violation in the tail would belong to a projected hole. This proves (2).

## Independent densities of bounded variation

First suppose each $g_i$ is a nonnegative step function with finitely many intervals. By decomposing its superlevel sets into interval components, up to endpoints write
$$
 g_i=\sum_j w_{ij}1_{J_{ij}},\qquad w_{ij}>0,\qquad
 \sum_j w_{ij}=V(g_i)/2 .
$$
Here the variation uses the step values without isolated point changes. Indeed on each successive height layer the number of component endpoints is twice the number of components, and integrating the number of endpoints counts every jump by its size.

Choose the interval $J_i=J_{ij}$ independently with probabilities $w_{ij}|J_{ij}\cap K_i|$, ignoring zero weights. Given these choices sample uniformly on $J_i\cap K_i$. This gives the stated law. Since
$$
 \mathbb E(1/|J_i|)\le \sum_j w_{ij},
$$
(3) holds almost surely. For the same reason of finite expectation, condition 1 holds for almost every interval choice with conditional probabilities in place of the original ones. Apply the preceding proof and integrate.

For general $g_i$, approximate each in $L^1$ by its averages on a finite regular partition of $I_i$, extended by zero. Their variations are at most $V(g_i)$ since each vector of averages is an average of vectors sampled in increasing order, including the exterior zeros. The $L^1$ convergence follows by approximating first by continuous functions. Renormalize on $K_i$, changing the variation bound by a factor at most two for sufficiently fine partitions. Arrange that the sum of total variation distances of the probability laws from the original ones is below any prescribed $\eta>0$. Condition 1 still holds by this sum bound, and (1) is preserved. The product probabilities of any Borel event differ by at most $\eta$, by independent maximal couplings or finite-coordinate approximation. The recurrence event is Borel by compact bands. Letting $\eta$ decrease to zero proves the assertion.

Finally, if condition 1 fails, for every positive rational $u$ infinitely many independent boundary failures occur almost surely by the second Borel–Cantelli lemma. A failure at $u$ persists for every $t\ge u$ by convexity and $Y_i\in I_i$. This excludes every positive scale. $\square$

## Examples

* Suppose $I_i=[0,1]$, $\sum_i |I_i\setminus K_i|<\infty$ and $Y_i$ is uniform on $[1/4,3/4]\cap K_i$, assumed to have positive length. The normalizing constants are bounded since the lengths converge to $1/2$. Every bounded velocity sequence satisfies condition 1. In particular one may take all velocities equal to one. For these velocities the original product law and its translate by **each** nonzero common increment are mutually singular. Indeed independent draws approach both endpoints of the middle half almost surely, so a nonzero shift leaves that interval in at least one coordinate. The orbit average also gives zero mass to the original product of middle halves.
* With the same intervals and defect sum, let $Y_i$ have density proportional on $K_i$ to $\min(x,1-x)^\beta$ for fixed $\beta\ge0$, with positive normalizing integrals. For any pattern as above the boundary condition is exactly $\sum_i |c_i|^{\beta+1}<\infty$. Before restricting to $K_i$, the probability of escaping the unit interval at time $u$ is comparable to $\min(1,(u|c_i|)^{\beta+1})$ with constants depending on $A,\beta$. This follows by integrating over the two endpoint strips, at least one of which has width a fixed positive multiple of $u|c_i|$ until saturation. Restriction changes the probabilities by a summable sequence. The variations are bounded after normalization. In particular for $\beta>1$ the boundary criterion permits velocities outside $\ell^2$.
* For $\overline A\subset[0,\infty)$, $c_i=1$ and uniform sampling on $[0,1/2]\cap K_i$ in the first example's setting, positive times satisfy the boundary test while negative times fail it. The conclusion for the negative times is unconditional.

The criterion is exact for the specified summable defects, conditional on universality for the positive direction. The hard step in using it to settle the unrestricted similarity problem would be to produce failure of common recurrence **despite** the boundary test.
