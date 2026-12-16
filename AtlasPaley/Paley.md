# Computing Shannon capacity near square Paley graphs

A regular self-complementary graph obtained by changing relatively few pairs of a square Paley graph can encode an arbitrary graph. We recover the entire sequence of independence numbers of strong powers. We also identify a scale at which a coarse estimate is immediate and every asymptotically finer general algorithm would solve the unrestricted computability problem.

Use nonempty finite simple graphs. Equal or adjacent inputs are confusable. Write $E_a$ for the edgeless graph of order $a$, $\sqcup$ for disjoint union, $tG$ for $t$ disjoint copies of $G$, and $G^j$ for its strong power, with $G^0=E_1$. Write

$$
\Theta(G)=\sup_{j\ge1}\alpha(G^j)^{1/j}.
$$

Products of codes show by superadditivity of the logarithms that this is also the limit. We consider exact graph input, as in the [computability question for graph capacity](https://www.mdpi.com/2078-2489/16/7/571). For a spectral characterization see [Zuiddam](https://arxiv.org/abs/1807.00169).

**Encoding theorem.** Let $G$ have $m$ vertices. Choose any $t\ge4m+3$ and put $h=4tm+1$. For every prime $q\equiv3\pmod4$ with $q\ge100h$, one can construct a graph $H$ on the same labelled vertices as the Paley graph $P$ of order $q^2$ with the following properties.

* $H$ is $(q^2-1)/2$-regular, has diameter two and is self-complementary via a specified permutation of order four.
* At most $12qh$ unordered pairs change adjacency.
* $H$ contains $X=E_{q-1}\sqcup tG$ as an induced subgraph. There is a map back to this copy fixing it pointwise and preserving every pair of distinguishable letters.

In particular, even with any additional graph $D$ used in parallel,

$$
\alpha(H^k\boxtimes D)=
\sum_{i=0}^k\binom ki(q-1)^{k-i}t^i\alpha(G^i\boxtimes D),\qquad
\Theta(H)=q-1+t\Theta(G).
\tag{1}
$$

Indeed such maps preserve distinguishability coordinatewise and are injective on independent sets. For $X$ partition words by the positions using a copy of $G$, the copy indices and the other symbols. Distinct parts are mutually distinguishable. For the capacity upper bound use $\alpha(G^i)\le\Theta(G)^i$. For the lower bound, for any $0<b<\Theta(G)$ one has $\alpha(G^i)\ge c_b b^i$ for every $i$ with some $c_b>0$. Substitute and let $b$ increase to capacity. Binomial inversion recovers the input profile.

For example, the pentagon with $t=23$ yields $\alpha(H)=q+45$ and $\Theta(H)=q-1+23\sqrt5$. The pentagon value follows from the five-word square code $(i,2i)$ modulo five and [Lovász's theta bound](https://doi.org/10.1109/TIT.1979.1055985).

## 1. Four layers

Split the $t$ copy indices into $R,L$ of size $k=2m+1$ each and a nonempty remainder. Define an asymmetric relation $\to$.

* On each of $R,L$, index cyclically modulo $k$ and point to the next $m$ indices.
* Put $R_i\to L_j$ when $j-i$ modulo $k$ lies in $0,\ldots,m-1$. Otherwise put $L_j\to R_i$.
* Point from both groups to every remaining index. There are no arrows within the remainder.

Every $c$ has at least $m$ incoming indices from each group.

Use four layers of vertices $(i,c,a)$, with $i$ modulo four and $a$ a vertex of $G$. In layers zero and two put $tG$, and in layers one and three put its complement. Join all pairs across the two even layers and none across the two odd layers. From layer $i$ to layer $i+1$ the vertices at copies $c,d$ are joined precisely when $c\to d$ for even $i$, and precisely when this arrow is absent for odd $i$. Add a center adjacent to the even layers only. Rotation of layers fixes the center and complements every pair.

Map to layer zero as follows. Both even layers keep their copy and letter. Fix a letter $a_0$. In layer one, map the $m$ letters of copy $c$ to letter $a_0$ in distinct indices of $R$ pointing to $c$. In layer three do the same using $L$. The center goes to $a_0$ in one remaining copy.

Consider vertices with confusable images. For two even layers the claim follows from their construction. Within an odd layer coincident image indices must come from different copies if the vertices are distinct, so the vertices are adjacent. Across odd layers the images have different indices. If an odd vertex maps into copy $d$, then $d\to c$ and $c\not\to d$, so it sees every vertex in copy $d$ of both even layers. Finally only even vertices can map into the center's copy besides the center. Thus every pair of distinguishable vertices has distinguishable images.

## 2. Placing the layers and restoring degrees

Identify the plane with $\mathbb F_{q^2}$. Two vertices of $P$ are adjacent if their difference is a nonzero square. We use the [Paley parameters](https://aeb.win.tue.nl/graphs/Paley.html). Writing $d=(q^2-1)/2$, the degree is $d$ and the numbers of common neighbours for adjacent and nonadjacent distinct vertices are $(q^2-5)/4$ and $(q^2-1)/4$.

Choose $a$ of norm $-1$, possible by cyclicity. Then $a$ is a nonsquare by the quadratic character of its norm. The map $T(x)=ax^q$ complements adjacency, squares to negation and fixes only zero. The line $A=\mathbb F_q$ and all its translates are cliques. The line $B=T(A)$ and its translates are independent. Call the translates of $A$ columns and those of $B$ rows.

Take $S$ consisting of zero and $tm$ four-point orbits off $A\cup B$. This is possible since there are $(q-1)^2$ off-axis points. Replace the graph within $S$ by Section 1 with center zero and rotation $T$. Make all points of $A$ except zero adjacent to all of $S$, and all points of $B$ except zero nonadjacent to all of $S$. These prescriptions preserve complementation by $T$. Let $e$ count the pairs changed so far. Then $e\le h^2/2+2qh<3qh$.

Preserve these prescriptions, all cliques formed by each column outside $S$ and independence of $B$. The nonzero points of $B$ together with layer zero give the required induced copy. Map $S$ by Section 1, send every other point of $A$ to any one vertex of layer zero, and send the rest to the unique point of $B$ in its column. Each point of $A$ outside $S$ is adjacent to all of $S$. This verifies the required map for all pairs.

Write $\Delta(v)$ for the current degree minus $d$. Initially it vanishes outside $S\cup A\cup B$, with $\Delta(0)=0$ and $\Delta(Tv)=-\Delta(v)$. For a nonzero deviation take a point $v$ in its orbit with $\Delta(v)>0$. Choose a fresh orbit represented by $w$ outside $S\cup A\cup B$ such that $w$ is a neighbour of $v$ and a nonneighbour of zero in $P$, with $w-v$ in neither $A$ nor $B$.

Toggle all four pairs $(T^iv,T^iw)$, then toggle the two pairs $(w,-w)$ and $(Tw,-Tw)$. The four former changes alternate deletions and insertions. The pair $(w,-w)$ is inserted because $2$ is a square in the extension and $w$ is a nonsquare. Its rotated pair is removed. The new orbit has zero net degree change, and the four absolute deviations on the original orbit drop by one each. The changes respect complementation and preserve all the required lines and incidences. In particular the two opposite pairs have differences outside both direction lines.

There are at most $e/2$ steps because the initial sum of absolute deviations is at most $2e$. The Paley common neighbour counts give at least $(q^2-5)/4$ candidates for $w$ before exclusions, even after discarding zero. The core, axes, forbidden directions from $v$ and used orbits exclude at most $h+4q+2e$ points, fewer than the candidates since $q\ge100h$. Freshness ensures every toggled pair still had its Paley status. The final number of changes is at most $4e<12qh$. Any two nonadjacent vertices now have a common neighbour since the two degrees sum to $q^2-1$. This proves the encoding theorem.

## 3. The accuracy scale

Suppose instead that a graph $H$ of order $q^2$ results from any $M$ pair changes to $P$, of which $M_-$ are deletions. Then

$$
q-\frac{M-M_-}{q}\le\alpha(H)\le\Theta(H)
\le\vartheta(H)\le q+\frac{4M_-}{q}.
\tag{2}
$$

For the lower bound, among the $q$ independent rows choose one with fewest added internal edges. Delete one endpoint per such edge. For the upper bound use the standard [Lovász theta program](https://doi.org/10.1109/TIT.1979.1055985). Let $X$ maximize the sum of entries $s=\vartheta(H)$ over positive semidefinite matrices of trace one vanishing on edges. We have $X\mathbf1=s\,\operatorname{diag} X$, where the right side is a vector. Indeed rescale one row and its column by the same factor and normalize the trace. Differentiating the objective at the optimum gives the equality. Cauchy–Schwarz now yields $s^2 X_{ii}^2\le s X_{ii}$ and $|X_{ij}|\le1/s$.

For the adjacency matrix $A_P$ and all-ones matrix $J$, the largest eigenvalue of $J-2A_P$ is $q$, directly by the common neighbour counts. Thus

$$
s\le q+2\langle A_P,X\rangle\le q+4M_-/s .
$$

When $s\ge q$ this gives (2), and otherwise the claimed upper bound is automatic. For regular graphs of unchanged degree, $M_-=M/2$. In our class self-complementarity alone gives $\Theta(H)\ge q$, since the pairs $(v,Tv)$ form a square code.

**Computability equivalence.** Fix a computable integer function $b(q)$ with $1\le b(q)=o(q)$ tending to infinity along the indicated primes. Consider regular self-complementary graphs of degree $(q^2-1)/2$ within $qb(q)$ pair changes of the labelled Paley graph. On this class returning $q$ gives error at most $2b(q)$. For any positive computable rational error allowance $\epsilon(q)=o(b(q))$, an algorithm attaining that allowance exists if and only if arbitrary graph Shannon capacity is computable. One approximation query suffices.

Indeed given $G$ and precision $2^{-s}$, search through the primes $3\bmod 4$ and put $t=\lfloor b(q)/(60m)\rfloor$. Require $t\ge4m+3$, $q\ge100(4tm+1)$ and $\epsilon(q)\le t2^{-s}$. These tests succeed eventually. Since $12(4tm+1)\le60tm\le b(q)$, the encoding is admissible. Subtract $q-1$ from the answer and divide by $t$. The converse uses a dyadic precision smaller than the requested error.

This holds even if the nonconstant eigenvalues must have absolute value at most $(q+1)/2+\sqrt{2qb(q)}$. Indeed the adjacency perturbation has Frobenius norm at most $\sqrt{2qb(q)}$ and regularity preserves the constant direction. The above bound is $(1+o(1))q/2$. The coarse scale is attained up to constants, by applying (1) with a single vertex and $t=\lfloor b(q)/60\rfloor$.

## 4. An arbitrarily long initial plateau

There is also an equivalent decision question. Fix $b,\epsilon$ as above and any total computable positive integer function $L(N)$. Give the algorithm one of the specified graphs, a number $a$ and an independent set of size $a$, with the additional promises

$$
\alpha(H^i)=a^i\quad(1\le i\le L(q^2)),\qquad
\Theta(H)=a\quad\text{or}\quad\Theta(H)\ge a+\epsilon(q).
$$

Deciding which alternative holds is equivalent to unrestricted computability. There is no assertion that the second case occurs for every prescribed horizon.

First, for any graph $V$ and $r\ge1$, write $Y=V\vee E_r$ for the join, with all cross edges added. Then $\Theta(Y)=\max(\Theta(V),r)$. Here is a finite code proof. Partition a length-$k$ independent code by the number $i$ of positions from $E_r$. Guess one uniform independent symbol of $E_r$ per coordinate, keeping words agreeing wherever they use $E_r$. The expected retained fraction in the part is $r^{-i}$. Any two retained words are distinguished in a common $V$ position. Thus one may fill the $i$ remaining positions of each retained word by a full largest code on $V^i$, independently for each word. This yields

$$
\alpha(Y^k)\le\alpha(V^k)\sum_{i=0}^k r^i/\alpha(V^i).
$$

Bound the denominators below by $c_u u^i$ for $0<u<\Theta(V)$, take roots and pass to the limit, then take $u$ up to capacity. Both lower bounds follow by inclusion.

Now compare $\Theta(G)$ with a positive rational $r/d$ up to uncertainty $\delta>0$. Form $Y=(dG)\vee E_r$. Encode $Y$ as above, taking $q$ large enough for $\epsilon(q)\le td\delta$. Set $a=q-1+tr$, attained by a known independent set. Check the finite plateau by exhaustive search. A failure implies $\Theta(G)>r/d$. Otherwise run the proposed decision procedure in parallel with a search through powers of $G$ for a strict witness to $\Theta(G)>r/d$. This parallel search handles the case where the numerical gap promise fails and the procedure might never halt.

If the strict witness appears or the procedure reports the upper alternative, infer $\Theta(G)>r/d$. If the procedure reports equality, infer only $\Theta(G)<r/d+\delta$. Both inferences hold even in the undecided strip. At least one search terminates, since absence of a strict witness guarantees the equality promise. Starting in $[1,|V(G)|]$, take the midpoint and one quarter of the current width for the threshold and uncertainty. This shrinks the interval by a factor at most $3/4$ per step. The reverse reduction just approximates to less than half the promised gap.

The equivalences leave the actual computability question open. They show why a uniform improvement of the coarse estimate, even on this restricted family and with arbitrarily long finite evidence of equality, would resolve it.

## Finite checks

The supplementary program tests the four-layer maps on all 75 labelled input graphs of orders one through four, and constructs and checks three full modifications using the field model with $i^2=-1$. Those small examples use direct successful witness searches below the sufficient size threshold. The general algorithm can enumerate every candidate. The optional Universal Engine replay checks copy-count inequalities and the sizes and multiplicities of maximum pentagon codes through length two. These checks are independent of the general proof.

[Back to overview](README.md)
