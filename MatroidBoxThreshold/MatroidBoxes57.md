# The sharp high-rank threshold for matroid boxes in any number of parts

Fix target ranks $r_1,\dots,r_d\ge2$ with $d\ge2$. In each part put a matroid of growing rank. A successful box is allowed at every tuple, spans one of the matroids and reaches the prescribed ranks on all other parts. We determine the exact asymptotic cost of preventing such boxes. At equality the allowed pattern, after setting aside bounded-rank concentrations at a suitable sequence of scales, has vanishing discrepancy even against products of functions on codimension-one faces.

The main difficulty beyond two parts is sampling a whole box with a common color. Merely selecting several tuples of one color need not give a product. We duplicate coordinates conditionally, preserving all single-tuple marginals and the required box moment while controlling dependence inside each part.

## 1. Statements

Part $i$ is the ground set of a finite matroid grouped into sites of positive mass. Rank of a site set means the rank of the union of its elements. Let $D_i$ be the least mass whose deletion lowers full rank. Each tuple has weight the product of its site masses. A forbidden family of total weight $w$ blocks every box if there is no product of site sets with all tuples allowed and with full rank on some part $i$ and rank at least $r_j$ on every other part $j$.

Write
$$
 P_i=\prod_{j\ne i} r_j,\qquad
 G(z)=\frac{1-z}{\prod_{i=1}^d(1-z^{P_i})}.
$$

**Theorem 1.** Along any sequence blocking every such box with all ground ranks tending to infinity,
$$
 \liminf\frac{w}{\prod_i D_i}\ \ge\ \min_{0\le z<1}G(z).
$$
The bound is attained in the limit with unit masses, one element per site and paving matroids. The minimum occurs at a unique interior point $z_*$.

**Theorem 2.** Suppose the normalized costs tend to the minimum. Rescale each side to $D_i=1$. There are residual sets, obtained by removing sites of rank $o(k)$ on each side where $k$ is the least ground rank, with the following properties.

- Their masses tend to $1/(1-z_*^{P_i})$ in the respective parts. The forbidden mass outside their product tends to zero.
- Under independent sampling by normalized residual masses, the allowed indicator $W$ satisfies
$$
 \sup_{|g_i|\le1}
 \left|\mathbb E\,(W(X)-z_*)\prod_{i=1}^d g_i(X_{-i})\right|\longrightarrow0.
$$
Here $X_{-i}$ omits coordinate $i$, and the supremum is over arbitrary real functions on the indicated faces.

The removal allowance accounts for the possibility of adjoining many sites in a fixed low-rank flat with no forbidden incidents. For $d=2$ the constant specializes to [Matroid Blocker Limit](../MatroidBlockerLimit/MatroidLimit56.md).

## 2. Reducing to bounded mass outside a flat

Normalize $D_i=1$ and consider a subsequence with $w\le K$. Ignore rank-zero sites. Write $A_i$ for the minimum mass outside a family of rank below $r_i$. Then $A_i\ge1$. For any orientation $i$,
$$
 1\le P_i w/\prod_{j\ne i} A_j.
$$
Indeed on each other part choose up to $r_j$ sites successively from outside the current closure proportionally to mass until reaching target rank. Before each choice the available mass is at least $A_j$. Choices in distinct parts are independent. For each fixed tuple of choice positions the expected mass of forbidden neighbors in part $i$ is at most $w/\prod_{j\ne i}A_j$, assigning zero when some choice is absent. The union of the neighborhoods over all positions must have mass at least one, since otherwise its complement would span. Summing proves the inequality.

Consequently each $A_j$ is bounded by $K\max_i P_i$. Set aside a minimizing family in every part as preliminary sites. Their ranks are bounded by $\max_i r_i$, though their masses may be unbounded. Denote by $K_0\ge1$ a common bound on the masses left over.

## 3. Conditional box sampling

We use a finite probability lemma. On $m$ independent finite probability spaces, color the tuples by at most $L$ colors. Let $u_1,\dots,u_m$ be fixed positive integers and $P=\prod_j u_j$.

**Lemma 3.** There is a random array of $u_j$ choices in each coordinate, allowing repetitions, such that the product box is monochromatic, every one of the $P$ indexed tuples has the original product law, and for any tuple set $S$
$$
 \Pr(\text{every indexed tuple lies in }S)\ge\Pr(S)^P.
$$
The same array law works for all $S$. For every $\delta>0$ there is a constant $B$ depending only on $L,\delta$ and the $u_j$ such that every event on arrays satisfies
$$
 \Pr_{\rm array}(\mathcal E)\le\delta+B\Pr_{\rm independent}(\mathcal E).
$$

*Proof.* Start from one independent tuple. In order, replace the single entry at coordinate $j$ by $u_j$ independent draws from its conditional distribution given all other entries and the current common color. Each slice has the old law. All new tuples have that color, and if the previous probability of full membership in $S$ was $p$, the new one is at least $p^{u_j}$ by averaging conditional powers. This gives the first claims.

For the last assertion we maintain a bound on the density relative to the independent law except on a set of small probability under the actual law. Initially the density is one. At one duplication write $y$ for the other entries and $x$ for the entry to be duplicated. Let $f_c(y,x)$ be the old joint density with color $c$, relative to independent draws and counting measure on colors. Let $h_c(y)$ be its average over $x$. The new joint density with color $c$ is
$$
 \frac{\prod_{a=1}^{u_j} f_c(y,x_a)}{h_c(y)^{u_j-1}},
$$
taken as zero when the marginal density vanishes. If the old uncolored density exceeds $B_0$ on probability at most $\delta_0$, some old slice is exceptional with probability at most $u_j\delta_0$. The event $h_c(y)<\gamma$ for the realized color has probability at most $L\gamma$. Outside these events the new uncolored density is at most $L B_0^{u_j}\gamma^{1-u_j}$, since the realized color is determined by the box. Choosing successively small error allowances, or taking $\delta_0=\delta/(2u_j)$ and $\gamma=\delta/(2L)$ in the induction step, proves the claim. $\square$

## 4. Bounded-rank concentrations of unbounded mass

Fix a small $\theta>0$. We separate heavy, intermediate and residual sites. First we describe how to color tuples of residual sites of all parts except $i$ once the heavy sites in part $i$ have collective rank at most $a$. Suppose all residual masses are at least one. Give the opposite tuples their product probability by mass. The expected forbidden mass toward the heavy sites of part $i$ is at most $K$.

There is a list of heavy sites of length bounded solely by $a,K,\theta$ with the following property. Except on tuple probability at most $\theta$, the closure of the allowed members of the list misses allowed heavy sites of expected mass at most $\theta$ when integrated over the nonexceptional tuples.

To see this, group together the heavy sites whose individual forbidden probability is at most $\theta/(a+1)$. Take at most $a$ of them spanning this family by greedy additions. Except on probability at most $\theta$ they are all allowed. The other heavy sites have total mass at most $K(a+1)/\theta$. If nonempty, take a further list by independent mass-proportional draws from these other sites. For a fixed tuple, each draw raises the span of its allowed draws with probability equal to the still-uncovered allowed fraction. This fraction is nonincreasing and there are at most $a$ increases. The expected final uncovered mass after $b$ draws is at most $Ka(a+1)/(b\theta)$. Average over tuples and fix a list with this bound at most $\theta$. This proves the property. Coloring by the allowed pattern on the combined list needs only boundedly many colors.

We now specify the separation so that the preceding coloring is usable. Fix $h=\max_j r_j$ and $m>1+dK_0/\theta$. Start after the preliminary removals. At stage $a'$ in every part repeatedly set aside any remaining family of rank at most $h$ carrying more than $\lambda_{a'}$ mass, until none remains. Here the thresholds are strictly decreasing and start at one. Up to stage $a'$ the combined removed rank on each side is at most
$$
 h+hK_0/\lambda_{a'}.
$$
Use this as the rank bound $a$ in the coloring argument. Use the resulting color bound in Lemma 3 with $\delta=\theta$ and the opposite targets as multiplicities, taking a common $B$ for all orientations. Choose the next threshold $\lambda_{a'+1}$ positive and smaller than both half the previous one and $\theta/(B\sum_j r_j)$. We can take $B\ge1$. All choices are independent of the growing ground ranks.

Some stage $a'+1$ removes total mass at most $\theta$ over all parts. Call its removals intermediate, all earlier removals including preliminary sites heavy, and the remaining sites residual. Each residual mass $R_i$ lies between one and $K_0$ for sufficiently high ground ranks, since the removed ranks are bounded. In each residual part the mass of sites in any flat of rank at most $h$ is at most $\lambda_{a'+1}$. This also ensures that independent samples of $r_j$ sites in that part fail its target with probability at most $r_j\lambda_{a'+1}$, by successive span growth. The exceptional events never require control of the total heavy mass.

## 5. The moment inequalities

Let $z$ be the allowed density on the product of residual domains. For each $i$ let $\alpha_i$ be the average forbidden mass of heavy neighbors in part $i$ of a product-random tuple from the other residual parts. These charges are disjoint across $i$, so
$$
 w\ge\left(\prod_j R_j\right)
       \left(1-z+\sum_i\alpha_i/R_i\right).
$$

Use the coloring from Section 4 on the other parts and sample a monochromatic box by Lemma 3 with multiplicities $r_j$. With probability at least $1-2\theta$ all its parts reach their targets, by the independent failure bound and the choice of the next threshold. Except with another probability at most $\theta$, its first tuple avoids the exceptional event of the heavy-site construction.

On this joint good event the common allowed neighbors in part $i$ cannot span. Adjoining the closure of the common allowed list members does not raise their rank. The complement of this enlarged set must have mass at least one. Its expected heavy contribution on the good event, integrated without renormalizing, is at most $\alpha_i+\theta$. Indeed all tuples have the same pattern on the list, so we may charge the forbidden neighbors of the first tuple and the allowed mass its closure misses. The intermediate charge is at most $\theta$.

For each residual site in part $i$, let $p$ be its allowed proportion over the opposite residual product. The probability it is allowed throughout the box is at least $p^{P_i}$ by Lemma 3. Averaging gives at least $z^{P_i}$ by convexity. Thus the unconditional expected residual complement is at most $R_i(1-z^{P_i})$. We have proved
$$
 \alpha_i+R_i(1-z^{P_i})\ge1-5\theta.
$$

Consequently, up to additive error at most $5dK_0^{d-1}\theta$, the forbidden cost is bounded below by
$$
 \Phi=\left(\prod_i R_i\right)
 \left(1-z+\sum_i[1/R_i-(1-z^{P_i})]_+\right)
$$
with $[u]_+=\max(0,u)$. At $z=1$ this is at least $d$. For $z<1$ put $A_i=1/(1-z^{P_i})$. Decreasing any $R_i>A_i$ to $A_i$ strictly decreases $\Phi$. On the remaining box $1\le R_i\le A_i$ the function is affine separately and is a convex interpolation of corner values.

The all-upper corner gives $G(z)$. A corner with $R_i=1$ on a nonempty index set $S$ and upper values elsewhere gives
$$
 \left(1-z+u\right)\prod_{i\notin S}A_i,\qquad
 u=\sum_{i\in S}z^{P_i}.
$$
For $u\ge z$ this is at least one. For $0<u<z$ use
$$
 (1-z+u)\prod_{i\in S}(1-z^{P_i})
 \ge (1-z+u)(1-u)>1-z.
$$
Thus the overall minimum is $\min G$. It is below one since all $P_i\ge2$, and the minimizer is unique because the critical equation
$$
 \sum_i \frac{P_i z^{P_i-1}}{1+z+\cdots+z^{P_i-1}}=1
$$
has a strictly increasing left side from zero to $d$. The objective diverges at one. The unique minimizing masses are therefore the respective upper endpoints at $z_*$. Sending $\theta$ to zero proves the lower bound.

## 6. Sharpness by simultaneous paving matroids

Take $n$ elements in each part. Independently allow every tuple with probability $z_*$. For each part $i$ prescribe as hyperplanes all common allowed neighborhoods of products of $r_j$-subsets in the other parts. Each has expected size $n z_*^{P_i}$. Two distinct defining products together involve at least $P_i+1$ different tuples of the opposite parts, so the expected intersection size is at most $n z_*^{P_i+1}$.

For a fixed prescribed set or intersection the count is a sum of independent indicators across the $n$ elements of the part. Its deviation exceeds $n^{2/3}$ with probability at most $2\exp(-n^{1/3}/2)$ by the exponential moment bound for centered indicators. There are only polynomially many conditions at fixed targets. Thus we may realize all these estimates simultaneously with total allowed density tending to $z_*$, also by concentration.

Give part $i$ rank $k_i=\lfloor n(z_*^{P_i}+z_*^{P_i+1})/2\rfloor$. For large $n$ each prescribed set has at least $k_i$ elements and two meet in at most $k_i-2$. Declare as bases all $k_i$-sets contained in no prescribed set. Every $(k_i-1)$-set lies in at most one prescribed hyperplane and extends to a basis. For basis exchange, after removal of an element absent from the other basis, choose a replacement outside the unique prescribed set containing the remainder if such a set exists. The other basis supplies it. This proves the matroid axioms for bases and makes every smaller set independent, giving a paving matroid. Its largest nonspanning set has size $n(z_*^{P_i}+o(1))$.

All targets are blocked because a box spanning part $i$ and reaching the opposite targets would contain an opposite product defining one of these nonspanning neighborhoods. The cost ratio tends to $G(z_*)$, as claimed.

## 7. Equality in the limit

Choose $\theta$ tending to zero sufficiently slowly that the removed ranks in every part are $o(k)$. This is possible because all bounds are fixed at each positive $\theta$. The uniqueness proved in Section 5, together with boundedness and continuity, forces $z\to z_*$ and $R_i\to1/(1-z_*^{P_i})$. The residual product alone now has forbidden cost tending to the full limit, proving the first conclusion of Theorem 2.

Use independent draws in the residual parts. For any fixed $i$ take $r_j$ draws in each other part and let $Z_i$ be the normalized mass of common allowed neighbors in the residual part $i$. The probability of opposite target failure tends to zero by residual flat diffuseness. On success the full common neighborhood is nonspanning, and after adding all removed sites one cannot simply assume the same. We handle the possible removed sites as follows.

For these independent boxes we can now use the vanishing forbidden mass outside the residual product. For each independently indexed opposite tuple the expected mass of its forbidden neighbors in the removed part of $i$ tends to zero, by the first conclusion and $R_j\ge1$. The union over $P_i$ tuples therefore has expected mass $o(1)$. On target success at least one unit of total mass is missing from the common neighborhood, so
$$
 \mathbb E[Z_i-z_*^{P_i}]_+\to0 .
$$
On the other hand $\mathbb E Z_i\ge z^{P_i}$ by successive independent duplication and convexity. Thus $Z_i$ converges to $z_*^{P_i}$ in mean absolute deviation.

The probability that a full array of independent draws with multiplicities $r_1,\dots,r_d$ is entirely allowed is $\mathbb E Z_i^{r_i}$ and tends to $z_*^{\prod_i r_i}$. The corresponding probability raised to the reciprocal of the number of tuples is nondecreasing in each multiplicity: condition on all other parts and use monotonicity of probability-space power means. Its values at all multiplicities one and at all target multiplicities tend to $z_*$. The same holds at multiplicities two.

For completeness, put $m_0=2^d$ and on the binary box of two draws per part define
$$
 \|f\|_\square^{m_0}=
 \mathbb E\prod_{\omega\in\{0,1\}^d}
 f(X_1^{\omega_1},\ldots,X_d^{\omega_d}).
$$
The expression is nonnegative for real functions by conditioning on all but one part to obtain a square. Repeated Cauchy-Schwarz bounds the absolute mixed product average, using a different $f_\omega$ at each corner, by $\prod_\omega\|f_\omega\|_\square$. Indeed condition on all other parts, separate the two faces for one coordinate, and apply Cauchy-Schwarz to their conditional averages. Each resulting square repeats one face on both sides. Repeat across the coordinates until each term uses one function everywhere.

We have $\|W\|_\square\to z_*$. Every mixed term in the expansion of $\|W+z_*\|_\square^{m_0}$ is thus at most $z_*^{m_0}+o(1)$. The full expression is at least $(\mathbb E W+z_*)^{m_0}$ by successive duplication. It follows that every term tends to $z_*^{m_0}$, so the alternating expansion gives $\|W-z_*\|_\square\to0$. Finally the absolute correlation with $\prod_i g_i(X_{-i})$ is at most $\|W-z_*\|_\square$. At each coordinate apply Cauchy-Schwarz in the other variables, discarding the bounded factors independent of that coordinate and duplicating it in the remaining factors. After all coordinates the resulting $2^d$-th power is bounded by the binary box average. This proves Theorem 2. $\square$
