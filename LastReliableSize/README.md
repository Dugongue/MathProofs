# The last size admitting a uniformly most reliable graph of excess four

**Theorem.** The largest $n$ for which there is a uniformly optimal multigraph on $n$ vertices and $n+4$ edges is **144**. The answer is the same for simple graphs. At $n=144$ the maximizer is unique up to isomorphism for each $0<p<1$. Take an eight-cycle with a chord joining each opposite pair. Replace each cycle edge by a path of length 12 and each chord by a path of length 13, using disjoint new internal vertices.

Uniform optimality means maximizing the probability of connectivity for every common independent edge survival probability $p\in[0,1]$. The theorem specifies the last size. It makes no assertion that all smaller sizes admit uniform optima.

This settles the finiteness question in Conjecture 1(e) of [Landgren and Steif](https://arxiv.org/abs/2407.20217) with a sharp cutoff. For simple graphs, [Romero, Theorem 2](https://doi.org/10.1016/j.dam.2025.10.057) proved nonexistence for $n\ge167$. The [Left to Solve entry](https://lefttosolve.com/p/arxiv-2407.20217) asks two separate questions in prose. Its formal target concerns excess five. We address the first prose question, on excess four. The use of supporting inequalities for deletion counts follows the approach reported for Petersen subdivisions by thomasharvey94 in the [research notes for that entry](https://lefttosolve.com/p/arxiv-2407.20217/agent.txt), dated 11 December 2026. The proof uses exact finite computations with the accompanying [verifier](verify_reliability.py).

## Reduction to four graphs

Write $m=n+4$. Let $C_j$ count the sets of $j$ edges whose removal leaves the graph connected. For any connected graph in the class, its reliability is

$$
 R(p)=\sum_{j=0}^{5} C_j p^{m-j}(1-p)^j .
$$

No larger deletion set can preserve connectivity. In particular $C_5$ counts spanning trees. Disconnected graphs cannot be optimal in the interior of the interval.

To prove maximality among multigraphs, discard bridged competitors as follows. Contract a bridge and subdivide any edge on a cycle of the resulting graph, which exists by the excess. For the contracted graph let $A,B$ be the conditional probabilities of connectivity given the chosen edge present or absent, respectively. The old reliability was $p^2 A+p(1-p)B$. The new one is $p^2 A+2p(1-p)B$, since exactly one surviving half attaches the new vertex without connecting the old endpoints. This is a strict improvement for $0<p<1$ and works for a loop as well. To exclude uniform optima in either class for $m>148$, it also suffices to consider bridgeless graphs. Any graph with a bridge loses on $C_1$ to a subdivision of the eight-cycle with opposite chords, and hence loses near $p=1$.

By Proposition 5.1 and Theorem 5.2(b) of Landgren and Steif, any bridgeless competitor has the same deletion counts as a weak subdivision of one of the 3-edge-connected cubic graphs on eight vertices. There are four such graphs, their family $\mathcal D_4$ in Figure 10. In a weak subdivision, edge $i$ has nonnegative integer length $x_i$, with the zero-length edges contracted and the other edges subdivided into paths of the indicated lengths. The sum is $m$.

For a kernel $H$ on this list let

$$
 F_{H,j}(x)=\sum_{|S|=j,\ H-S\ {\rm connected}}\prod_{i\in S}x_i .
$$

These are the deletion counts. Two deletions in one path strand an internal piece. With at most one deletion per path the remaining pieces attach to their endpoints, so connectivity reduces to that in the kernel with the affected edges removed. Zero-length edges stay contracted and cannot be selected.

The four edge lists are in the verifier. They are distinguished by their spanning tree counts. The table gives the values at the all-ones vector, checked by testing connectivity directly. Here $Q$ denotes the cube and $W$ the Wagner graph (the eight-cycle with opposite chords).

| Kernel index | $F_3$ | $F_4$ | $F_5$ |
|---|---:|---:|---:|
| 0 | 210 | 389 | 336 |
| 1 | 211 | 399 | 363 |
| 2, $Q$ | 212 | 408 | 384 |
| 3, $W$ | 212 | 409 | 392 |

Always $F_0=1$, $F_1=m$ and $F_2=(m^2-\sum_i x_i^2)/2$ by 3-edge-connectivity. Hence $F_2$ is maximized exactly at balanced integer vectors (entries differing by at most one). For $m\ge148$ balanced vectors are positive and realized by simple graphs. Uniform optimality in either class therefore forces balance by comparison near $p=1$. It also forces maximal $F_5$ by comparison near $p=0$.

## Excluding every larger size

Write $m=12q+s$ with $0\le s<12$. For $m\ge149$ put $q_0=13$ if $s\le4$ and $q_0=12$ otherwise. Thus $q=q_0+t$ with $t\ge0$. A balanced vector is $(q_0+t)\mathbf 1+\mathbf 1_B$ for a subset $B$ of $s$ edges.

For each residue the verifier supplies one positive Wagner vector $y_s$ of sum $12q_0+s$. Its entries are the twelve hexadecimal digits in the corresponding string in the list named witness (the first string is for $s=0$). The first eight positions are edges $(i,i+1\bmod8)$ in order from $i=0$, the last four are $(i,i+4)$ from $i=0$ through 3. The check is that

$$
 F_{W,5}(y_s+t\mathbf 1) -
 F_{H,5}((q_0+t)\mathbf 1+\mathbf 1_B)
$$

has positive constant term and all other coefficients nonnegative. This gives strict improvement for the entire residue class from its very first eligible size.

For an explicit account of the calculation, let $a(A)$ count deletable five-sets containing $A$. Expanding the product gives

$$
 F_{H,5}(q\mathbf 1+\mathbf 1_B)
 =\sum_{A\subseteq B,\ |A|\le5} a(A)q^{5-|A|}.
$$

The verifier computes the two subset sums by processing one bit at a time, first summing over supersets to obtain $a$, then over subsets for this formula. It substitutes $q=q_0+t$ by binomial expansion. The Wagner witness polynomial is expanded directly from its five-edge products. All $4(2^{12}-1)$ comparisons pass. This proves nonexistence.

## Attainment at 148 edges

At $x=(12,\ldots,12,13,\ldots,13)$ on $W$, with eight entries equal to 12, the target values for degrees 3, 4 and 5 are respectively

$$
 397588,\qquad 9462673,\qquad 112181856 .
$$

We prove each is an upper bound over all four kernels and **all** nonnegative integral length vectors of sum 148. This suffices since the proposed vector already maximizes $F_2$.

Fix one of these polynomials $F=F_{H,j}$. The deletable sets are the independent sets of the cographic matroid, since their complements contain a spanning tree. The deletable $j$-sets are therefore bases of its rank-$j$ truncation. By the [matroid basis log-concavity theorem of Anari, Oveis Gharan and Vinzant](https://arxiv.org/abs/1807.00929), $F$ is log-concave on the positive orthant. Homogeneity implies $F^{1/j}$ is concave there. Indeed normalize two positive vectors to have $F$-value one and use convexity of that superlevel set to obtain superadditivity of $F^{1/j}$. Continuity extends the bound to the boundary.

At any positive integer vector $v$ put $P=F(v)$ and $g=\nabla F(v)$. The tangent plane and Euler's identity give

$$
 F(x)\le\frac{(g\cdot x)^j}{j^jP^{j-1}} .
$$

To certify the entire simplex we may use $g\cdot x\le148\max_i g_i$. To certify just $x_i\le s$ let $b=\max_{a\ne i}g_a$ and require $g_i\ge b$. Then $g\cdot x\le (148-s)b+s g_i$. The same expression applies to $x_i\ge s$ when $g_i\le b$. The verifier generates candidate integer vectors by adjusting the free coordinates to reduce differences of gradient entries. The only acceptance test uses positivity, the indicated gradient inequalities and integer cross-multiplication against the target. No convergence guarantee or floating-point estimate enters the argument.

The entire simplex is certified except for the four rows below. In each row the verifier certifies both closed outside ranges for each coordinate separately, through one less than the lower endpoint and starting at one more than the upper endpoint. Inside the resulting box it checks all integral vectors of sum 148 by direct substitution.

| Kernel | Degree | First eight | Last four | Vectors checked inside |
|---|---:|---:|---:|---:|
| $Q$ | 3 | 11–13 | 11–13 | 28314 |
| $W$ | 3 | 11–13 | 11–13 | 28314 |
| $W$ | 4 | 12 | 12–13 | 1 |
| $W$ | 5 | 11–13 | 13–14 | 12157 |

All upper bounds hold, so the proposed subdivision maximizes reliability for every survival probability. Its vertex count is $8+8(12-1)+4(13-1)=144$, proving the sharp cutoff.

## Uniqueness at the endpoint

The certificate uses strict inequality in every supporting-plane test. In degree four the first three kernels have strict upper bounds on their entire simplices. On the Wagner graph the only integral vector of sum 148 inside the degree-four box has all eight cycle lengths 12 and all four chord lengths 13. Every vector outside the box has strictly smaller fourth coefficient. Since the proposed graph maximizes each coefficient and the weight of the fourth is strictly positive for $0<p<1$, equality at even one such probability forces this very subdivision as the equivalent representative of a bridgeless competitor. All its lengths are positive. By Case 1 in the proof of Landgren and Steif's Theorem 5.2(c), a positive subdivision of a 3-edge-connected cubic graph admits only trivial edge shifts, so its equivalence class consists of one isomorphism type. Bridged competitors were strictly improved above. This proves uniqueness in both classes.

Run the verifier with Python 3.10 or later. It uses only the standard library.
