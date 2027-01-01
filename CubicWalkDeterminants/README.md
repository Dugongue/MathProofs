# The simple cubic connective constant by local determinants

This informal proof addresses [ProofAtlas entry 454](https://www.proofatlas.ai/open-problems/#problem-exact-value-of-the-connective-constant-of-the-simple-cubic-lattice) in the form of an exact product and series. It awaits independent review.

Let $c_n(t)$ be the total weight of the $n$-step self-avoiding walks from the origin in the nearest-neighbor lattice $\mathbb Z^3$. A step parallel to the $i$th axis, in either direction, has weight $t_i\ge 0$. Weights multiply along a walk. Write $\mu(t)=\lim_n c_n(t)^{1/n}$ and $\mu_3=\mu(1,1,1)$. All logarithms below are natural.

We give an exact convergent product for $\mu_3$, a series with nonnegative rational terms and explicit tail, and a uniform extension to all axis weights. The representation uses finite determinants and elementary arithmetic. The question of a closed form in familiar constants remains open.

## 1. The formulas

For $m\ge 4$, let $Q_m=[-m,m]^3\cap\mathbb Z^3$. Sum over subsets $F$ of its nearest-neighbor edges subject to the local conditions

$$
 |F|=m,\qquad \deg_F(0)=2,\qquad
 \deg_F(v)\in\{0,2\} \quad(v\in Q_m).
$$

On the index set $Q_m\setminus\{0\}$ take the matrix $L_F$ with diagonal entries $\max(1,\deg_F(v))$ and off-diagonal entries $-\mathbf 1_{\{u,v\}\in F}$. Define

$$
 P_m(t)=\frac{1}{m^2}\sum_F\det L_F\,\prod_{e\in F}t_{\mathrm{axis}(e)},
 \qquad p_m=P_m(1,1,1).
$$

**Theorem 1.** Put $s_j=4\cdot 2^j$. Then

$$
 \boxed{\displaystyle
 \mu_3=\left(\frac32\right)^{1/4}
 \prod_{j=0}^{\infty}
 \left(\frac{2p_{2s_j}}{p_{s_j}^2}\right)^{1/(2s_j)}.}
$$

Every factor is at least one. The log of the remaining product beginning at $j=J$ is at most $64/\sqrt{s_J}$.

For a rational series, set $m_j=4^{j+1}$ and define $a_j$ as the largest nonnegative integer $r$ satisfying

$$
 2r^{m_j}\le 2^{jm_j}p_{m_j}.
$$

Then $a_0=1$ and

$$
 \boxed{\displaystyle
 \mu_3=1+\sum_{j=1}^{\infty}\frac{a_j-2a_{j-1}}{2^j},\qquad
 0\le \mu_3-\frac{a_J}{2^J}\le 193\cdot 2^{-J}.}
$$

All numerators in the series are nonnegative.

More generally, with $x=\max_i t_i$, write

$$
 B_m(t)=\max\left\{x,\left(\frac{P_m(t)}{2}\right)^{1/m}\right\}.
$$

For every multiple $m$ of four we have

$$
 B_m(t)\le B_{2m}(t)\le\mu(t)\le B_m(t)\exp(64/\sqrt m). \tag{1}
$$

For $x=1$, replacing $a_j$ by $\lfloor 2^j B_{m_j}(t)\rfloor$ gives the same rational series and tail bound for $\mu(t)$.

**Theorem 2.** For every fixed $d\ge2$, the full polynomials by axis multiplicity counting length-$m$ self-avoiding walks and length-$m$ unoriented polygons up to translation in $\mathbb Z^d$ admit exact evaluation of all coefficients in

$$
 \exp\big(O_d(m^{1-1/d})\big)
$$

bit operations and polynomial space. The same bound holds with walks restricted to a given box of side lengths $O(m)$ and prescribed endpoints. In particular, the rational series gives an additive $\varepsilon$ approximation to $\mu_3$ for $0<\varepsilon<1$ in $\exp(O(\varepsilon^{-4/3}))$ bit operations and space polynomial in $1/\varepsilon$.

Theorem 2 uses two facts. Determinant signs track global connectivity under a cut using only individual edge and matching decisions at the cut. A sequence of aggregate edge counts selects a unique sparse cut for each summand. Section 6 gives a further consequence for entropy at prescribed axis frequencies.

## 2. A monotone lower bound

Cutting a walk at a prescribed time gives $c_{n+k}(t)\le c_n(t)c_k(t)$. Hence $\mu(t)=\inf_{n\ge1}c_n(t)^{1/n}$ by subadditivity of the logarithms when $x>0$. This also follows by division into blocks of any fixed length with a bounded remainder. The straight walks and the unrestricted walks give

$$
 x\le\mu(t)\le 6x.
$$

If $x=0$ all quantities in (1) vanish. We may relabel the axes so that the weights are $x\ge y\ge z$.

The nonisolated part of $F$ is a disjoint union of cycles. Any cycle missing the origin gives a singular block of $L_F$ by zero row sums. For just one cycle the nontrivial block is tridiagonal with diagonal $2$, adjacent entries $-1$, and size $m-1$. Its determinant is $m$ since the determinants in sizes $0,1,\ldots$ have initial values $1,2$ and satisfy $D_k=2D_{k-1}-D_{k-2}$. Each unoriented polygon up to translation has exactly $m$ translates containing zero, all lying in $Q_m$. A finite nonempty set has no nonzero translation symmetry. Thus $P_m$ counts these polygons by weight, and $p_4=3$ from the three coordinate planes. Deleting the last step of a traversal from zero in a fixed choice of orientation gives

$$
 mP_m(t)\le x\,c_{m-1}(t). \tag{2}
$$

Indeed the missing edge to zero is determined.

Mark in each polygon one edge in its plane of maximal first coordinate, using lexicographic order of the sorted pairs of endpoints. Such edges exist since a vertex in that plane has at most one neighbor strictly to its left. Split the total mass into $Y,Z$ according to whether the mark is in direction two or three.

For any ordered pair from the same class, reflect the second polygon in the first coordinate and translate it so that its marked edge is the first mark shifted by one positive unit in that coordinate. The two polygons occupy disjoint half-spaces. Remove the two marks and join corresponding endpoints by two first-axis edges. This makes a simple polygon of length $2m$ and weight at least the product of the two original weights, since $x$ is largest.

This map on ordered pairs is injective even with both classes included. The gap between successive first-coordinate levels with exactly $m$ vertices to its left is unique, since the connected polygon meets every intermediate level. The two crossing edges reveal the deleted edges, and reflection of the recovered right part undoes the construction up to translation. Thus

$$
 P_{2m}(t)\ge Y^2+Z^2\ge P_m(t)^2/2.
$$

Consequently $B_m\le B_{2m}$. Iterating and using (2) proves $B_m\le\mu(t)$.

## 3. Six stages of reflection

A corner walk from zero ends at $v\in\mathbb Z_{\ge0}^3$ and stays in the box $\prod_i[0,v_i]$. Let $U_n(t)$ count corner walks by weight. We prove the coefficientwise bound

$$
 c_n\ \le_{\mathrm{coeff}}\ e^{12\sqrt n}U_n,\qquad n\ge1. \tag{3}
$$

Consider one coordinate and keep the other coordinates fixed. If the starting point is not a global minimum in the chosen coordinate, take the **first** index $i$ of a global minimum and reflect the prefix through the plane at that level. The strict prefix now lies strictly below that plane, while the suffix stays on or above it. The walk remains simple and its axis counts are unchanged. Repeat until the start is a global minimum. Intermediate paths may be translated, and at the end we translate the start to zero.

Here is the full multiplicity bound for this stage. Suppress translations and write $i_1,\ldots,i_k$ for the successive pivots, with $i_{k+1}=0$. They strictly decrease since every new minimum occurs strictly before the last pivot. Just before reflection $j$, let $h_j$ be the range of the coordinate on $[0,i_j]$, with minimum $b_j$. The strict prefix moves into $[b_j-h_j,b_j-1]$, attaining its lower endpoint. Therefore $h_j>0$ and $h_{j+1}<h_j$ when $j<k$. At the next pivot, or at the starting point if the process stops, the new level is $b_j-h_j$. These levels at the pivots remain fixed under all subsequent reflections.

In the final walk the pivots in reverse order are the first hits of the levels

$$
 h_k,\ h_k+h_{k-1},\ \ldots,\ h_k+\cdots+h_1
$$

relative to the starting point. Indeed, every earlier vertex was moved strictly below the corresponding pivot and any later change to it could only decrease its level. In particular $\sum h_j\le n$. The list recovers the pivots and allows the reflections to be undone in reverse order, with a final translation fixing the original start.

There are at most $e^{2\sqrt n}$ strictly decreasing lists of positive integers with sum at most $n$, including the empty list. Each has weight at least $e^{-\sqrt n}$ on weighting a part $r$ by $e^{-r/\sqrt n}$, and the total over unrestricted lists is

$$
 \prod_{r\ge1}(1+e^{-r/\sqrt n})
 \le\exp\left(\sum_{r\ge1}e^{-r/\sqrt n}\right)
 \le e^{\sqrt n}.
$$

Apply the same stage to the reversed walk with the chosen coordinate negated, then undo the reversal and negation. This makes the endpoint a maximum while preserving the initial minimum, since the corresponding suffix reflections only increase levels and fix the start. Doing both stages for each of the three coordinates gives (3).

## 4. Closing four walks and bounding the tail

Assume $m=4(n+1)$ with $n\ge1$. Among the corner walks of length $n$ some common endpoint $(a,b,c)$ has total weight

$$
 H\ge \frac{e^{-12\sqrt n}c_n(t)}{(n+1)^3}
$$

by (3). Choose four walks independently from that class. Starting at zero, concatenate copies with the following coordinate signs, placing a unit step after each copy as indicated.

| Copy | Signs | End before extra step | Extra step |
|---|---|---|---|
| 1 | $(+,+,+)$ | $(a,b,c)$ | $+e_2$ |
| 2 | $(-,+,-)$ | $(0,2b+1,0)$ | $-e_1$ |
| 3 | $(-,-,+)$ | $(-a-1,b+1,c)$ | $-e_2$ |
| 4 | $(+,-,-)$ | $(-1,0,0)$ | $+e_1$ |

The projections of the four copies lie in different rectangles formed by the two disjoint first-coordinate intervals $[0,a]$, $[-a-1,-1]$ and the two disjoint second-coordinate intervals $[0,b]$, $[b+1,2b+1]$. This includes $a=0$ or $b=0$. Thus the result is a simple polygon containing zero. The last edge from $-e_1$ to zero determines its orientation and the prescribed block lengths recover all four walks. Hence

$$
 mP_m(t)\ge x^2y^2H^4. \tag{4}
$$

Normalize $x=1$ by homogeneity. For $y\ge m^{-1/2}$, use (4), $c_n\ge\mu^n$ and $\mu\le6$ to obtain

$$
 \log\frac{\mu}{B_m}
 \le\frac{4\log6+48\sqrt n+\log(2m)+12\log(n+1)+\log m}{m}
 \le\frac{64}{\sqrt m}.
$$

Here $\sqrt n\le\sqrt m/2$ and $\log m\le\sqrt m$. When $y<m^{-1/2}$ a walk with $r$ steps transverse to the first axis has at most $r+1$ runs along that axis. Each run has a single sign because an immediate reversal is forbidden. Thus

$$
 c_k(t)\le 2\sum_{r=0}^k\binom kr(8y)^r=2(1+8y)^k.
$$

This gives $\log(\mu/B_m)\le 8/\sqrt m$ even when $y=0$. The case $m=4$ follows from $\mu\le6$ and $B_m\ge1$, proving (1).

At unit weights $B_4=(3/2)^{1/4}>1$, so the polygon term wins throughout the doubling sequence. The successive ratios $B_{2m}/B_m$ give the displayed product, with its log tail from (1). For general weights with $x=1$ we have $1\le B_4\le(3/2)^{1/4}$. The rounded values $a_j=\lfloor 2^j B_{m_j}\rfloor$ satisfy $a_j\ge2a_{j-1}$ by monotonicity. At unit weights these are precisely the integers in Theorem 1. The series telescopes and

$$
 0\le\mu-2^{-J}a_J
 \le 2^{-J}+6(1-e^{-64/\sqrt{m_J}})
 \le 193\cdot 2^{-J}.
$$

This completes the proof of Theorem 1.

## 5. Enumerating all coefficients by sparse cuts

We prove Theorem 2. Work in a box of lattice points of longest side $O(m)$ in fixed dimension $d\ge2$. The polygon determinant of Section 1 applies unchanged, using $[-m,m]^d$ to get all translation classes. For walks with distinct prescribed endpoints $o,v$, require degree one at $o,v$ and degree zero or two elsewhere. Omit $o$ from the matrix, keeping the same entry rule on other vertices. There is one path between $o,v$, and every additional cycle annihilates the determinant. A sole path contributes one because the reduced path block is tridiagonal with last diagonal entry one and the others two. Expanding at that last entry gives $D_{m-1}-D_{m-2}=1$ for $m\ge2$, and size one is immediate. The path has a unique traversal from $o$. Thus for walks there is no normalizing factor. Summing over endpoints in $[-m,m]^d$ costs a polynomial factor for walks from zero.

Fix the numbers of edges in each axis, summing to $m$. There are polynomially many choices. Expand every determinant by bijections from rows to columns. A nondiagonal assignment $u\mapsto v$ must use a selected edge and contributes $-1$. Diagonal assignments contribute $\max(1,\deg_F(u))$. Each term carries the sign of the bijection in the given row and column orders. We now sum the signed terms recursively, allowing the choice of the separating plane to depend on the edge set of each term.

### Data for a box

A call on a rectangular box specifies

* the ordered lists of remaining rows and columns from that box,
* the numbers of incidences of already selected exterior edges at vertices in the box, and
* a list of exact counts of selected internal edges in specified sets of edges.

The last list always includes counts by axis. Other sets will come from intervals of parallel planes, restricted to the current box. Counts can overlap. The desired sum is over choices of internal edges meeting all counts and full degree conditions, and bijections between the remaining rows and columns with the above local entries and sign. The exterior incidences are included in the full degrees. Unequal list sizes for rows and columns give zero. At a singleton box all edge counts must vanish, degrees can be checked and the only possibilities are the empty bijection and the diagonal singleton bijection, as determined by the lists.

### Choosing a unique cut

Choose the first longest side, of $L\ge2$ lattice points. Number its gaps by the number of layers to the left. Start with all gaps $i$ satisfying

$$
 \lceil L/3\rceil\le i\le\lfloor 2L/3\rfloor.
$$

There are at least $L/6$ such gaps by the rounding bound $L/3-1$ for $L\ge6$ and directly for $2\le L\le5$. For a fixed admissible internal edge set, attach to each gap the number of selected edges crossing it. The sum over these gaps is at most $m$, since an edge crosses at most one of them.

Bisect the interval of gaps into two nonempty intervals differing in size by at most one, with the smaller first if necessary. Keep the half of smaller **average** count, breaking ties to the left. Continue until one gap remains. Its crossing count is at most $6m/L$. Both children formed by this cut have length at most $2L/3$ in the split axis.

To perform this selection in a sum, branch on the initial total and the exact totals on both halves at every bisection, checking the sum relation and making the deterministic choice. Each recorded total is imposed as an exact count on the corresponding set of internal edges. Retain counts for discarded halves too. This introduces only $O(\log(2L))$ counts, each in $[0,m]$. Every internal edge set is consistent with exactly one such record. In particular no multiplicity of eligible cuts is introduced.

### Combining the two sums

For the chosen gap, enumerate the subset $S$ of selected crossing edges with the prescribed final count. For each such edge choose independently which of its two possible directed assignments are used, allowing neither or both. Reject any reuse of a row or column and any use of an unavailable index. Remove the used rows and columns. The remaining assignments must be internal to the children.

Add the incidences of $S$ to the exterior incidences passed to the children. For each count, subtract the number of edges of $S$ in its specified set and split the remainder in all nonnegative ways between the two restrictions of the set. Reject negative remainders or inconsistent totals, in particular child axis totals above $m$. An edge contributes to every count whose set contains it.

To fix the sign, move the rows of the crossing assignments to the beginning of the parent row list in any fixed order and move the matched columns to the beginning of the column list in matching order. Group the rest of each list by left child then right child, preserving order within groups. Use these group orders for the child calls. The product of the two reordering signs times $(-1)$ to the number of crossing assignments is the multiplier of the two child sums. Indeed after these reorderings the bijection has an identity block followed by the two child bijections. If corresponding groups differ in size, the contribution vanishes.

Every term uniquely specifies the cut record, $S$, the crossing assignments, all count splits, and the two child terms. Conversely any pair of valid child terms for a fixed branch gives one parent term because the split counts enforce the recorded choice of cut. This proves the recursion by induction.

### Complexity

Along any branch the longest side decreases by a factor of at least $3/2$ in at most $d$ splits, since any split side becomes at most two thirds of the previous maximum. The depth is $O_d(\log(2m))$. At every node there are $O_d(\log^2(2m))$ counts, including those inherited. Choices of records and count splits cost at most $\exp(O_d(\log^3(2m)))$ per node in branching factors. The cumulative logarithmic cost of these choices on a branch is $O_d(\log^4(2m))$.

There are at most $L^{d-1}$ possible crossing edges. The number of choices including directed assignments is at most

$$
 N(L)=\sum_{0\le i\le \min(L^{d-1},\lfloor6m/L\rfloor)}
 \binom{L^{d-1}}{i}4^i.
$$

For $L\le m^{1/d}$ use $\log N(L)\le L^{d-1}\log5$. The sum of these bounds down a branch is $O_d(m^{1-1/d})$ by geometric decrease. For $L>m^{1/d}$ use

$$
 \log N(L)\le C_d\,\frac mL\left(1+\log\frac{L^d}{m}\right).
$$

Indeed for $6m/L\ge L^{d-1}$ this follows from the same bound by $5^{L^{d-1}}$. Otherwise use $\binom Ai4^i\le(4eA/i)^i$ for $i>0$, whose right side increases up to $A$, and absorb the number of terms using $\log(1+6m/L)\le6m/L$. For $2^j m^{1/d}<L\le 2^{j+1}m^{1/d}$ the bound is $O_d(m^{1-1/d}(1+j)2^{-j})$. A branch visits each scale only $O_d(1)$ times. The sum is again $O_d(m^{1-1/d})$.

For each choice one adds the costs of the two child calls and multiplies their returned integers. Bounding this sum of costs by twice the larger shows that products of branching factors along single branches suffice, including an extra factor of two per level. Subsets, assignments and counts can be generated with polynomial work per choice by successive indices. All reordering, count and incidence operations use polynomial work. Every integer sum has polynomial bit size because a box has $O_d(m^d)$ vertices, there are at most exponentially many edge subsets in that number and at most factorially many bijections, and each entry has absolute value at most two. The same absolute sum bounds partial accumulations by the unique decomposition of terms. Depth-first evaluation needs only polynomial space for the call stack and partial sums. Since $\log^4(2m)=O_d(m^{1-1/d})$, these bounds prove the claimed bit complexity.

Finally choose the first $J$ with $193\cdot2^{-J}\le\varepsilon$. Then $m_J=O(\varepsilon^{-2})$. After determining $p_{m_J}$, integer comparisons by bisection up to $6\cdot2^J$ give $a_J$ in polynomial additional cost in $m_J$. This proves the precision claim.

## 6. Entropy with prescribed axis counts

Write $\Delta=\{\alpha\in[0,1]^3:\sum_i\alpha_i=1\}$. For a nonnegative integer triple $r$, put $|r|=\sum_i r_i$, and let $C_r,U_r^*$ be the coefficients of $t^r$ in $c_{|r|}(t),U_{|r|}(t)$ respectively. Here $U_r^*$ counts corner walks and is at least one by taking only positive steps. Use the value one at $r=0$.

For rational $\alpha\in\Delta$ the limit

$$
 h(\alpha)=\lim_{\substack{N\to\infty\\N\alpha\in\mathbb Z^3}}
 \frac{\log C_{N\alpha}}{N}
$$

exists. It has a continuous concave extension to all of $\Delta$. More explicitly, let $H_m$ be the upper concave envelope of the finite table $(r/m,m^{-1}\log U_r^*)$ for $|r|=m$. Thus

$$
 H_m(\alpha)=
 \max\left\{
 \frac1m\sum_{|r|=m}\lambda_r\log U_r^*
 \ \middle|\
 \lambda_r\ge0,\quad\sum_r\lambda_r=1,\quad
 \sum_r\lambda_r r=m\alpha
 \right\}.
$$

Then, on the entire simplex,

$$
 0\le h(\alpha)-H_m(\alpha)
 \le \frac{12}{\sqrt m}+\frac{3\log(m+1)}m. \tag{5}
$$

The entries $U_r^*$ are obtained within the bound of Theorem 2 by summing over endpoints $v\in\{0,\ldots,m\}^3$ and restricting to their corner boxes.

To see this, concatenate corner walks by translating the second start to the first end. Their boxes meet in exactly that point. The known block lengths make this injective, so $U_{r+s}^*\ge U_r^*U_s^*$. For rational $\alpha$, the eligible $N$ are multiples of a single positive denominator. Superadditivity along these multiples gives existence of the limit with $U^*$ in place of $C$, and (3) identifies the limits. For such $\alpha$ the envelope has a rational maximizing vector since a vertex of its feasible polytope suffices. Clearing denominators and concatenating the indicated blocks proves $h\ge H_m$.

For the reverse bound take $N$ an eligible multiple of $m$ and split any walk into $N/m$ successive blocks. The number of lists of axis triples is at most $(m+1)^{3N/m}$. For any such list with aggregate $N\alpha$, the number of walks is at most the product of the corresponding $C_r$, since the individual blocks translated to zero determine the walk. By (3) this product is at most $\exp(NH_m(\alpha)+12N/\sqrt m)$ using the empirical proportions of the triples as feasible coefficients. Taking logarithms and the limit proves (5) on the rational simplex. Each $H_m$ is continuous and concave, being the polyhedral upper surface of the convex hull of the table, with all simplex vertices represented. The bounds show that these functions are uniformly Cauchy on the dense rational subset, hence on all of $\Delta$. Their limit proves the assertion including the boundary.

For positive axis weights this also yields

$$
 \log\mu(t)=\max_{\alpha\in\Delta}
 \left(h(\alpha)+\sum_i\alpha_i\log t_i\right).
$$

A single rational type along its eligible lengths gives the lower bound, followed by continuity. For the upper bound use $C_r\le e^{12\sqrt m}U_r^*\le e^{12\sqrt m+mh(r/m)}$ at length $m$ and sum over at most $(m+1)^3$ types. At $t=(1,1,1)$, symmetry and concavity locate a maximum at $(1/3,1/3,1/3)$.

## Context

The unfolding argument is in the tradition of J. M. Hammersley and D. J. A. Welsh, [Further results on the rate of convergence to the connective constant of the hypercubical lattice](https://doi.org/10.1093/qmath/13.1.108), and H. Kesten, [On the Number of Self-Avoiding Walks. II](https://doi.org/10.1063/1.1704216). For other quantitative approaches see [Finite boxes and the connective constant](https://itsdavis.com/solved-conjectures/results/square-lattice-saw/) for tube and box estimates, and Q. He, [Upper bounds for the connective constant of weighted self-avoiding walks](https://arxiv.org/abs/2508.01993), for matrix upper bounds. Here the product uses polygon doubling and a uniform comparison via four corner walks.

S. Zbarsky, [Asymptotically faster algorithm for counting self-avoiding walks and self-avoiding polygons](https://arxiv.org/abs/1903.04054), gives bounds $\exp(O(\sqrt{m\log m}))$ in dimension two and $\exp(O_d(m^{1-1/d}\log m))$ in higher dimensions. Theorem 2 removes the logarithmic losses in these bounds on the nearest-neighbor lattices. For the use of determinants to count connected objects see H. L. Bodlaender, M. Cygan, S. Kratsch and J. Nederlof, [Solving weighted and counting variants of connectivity problems parameterized by treewidth deterministically in single exponential time](https://arxiv.org/abs/1211.1505). Section 5 combines the signed expansion with a cut selected separately for each edge set by a logarithmic number of aggregate counts.
