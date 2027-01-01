# Typical counterexamples to the Zagreb inequality at degrees two through five

[Ali Ghalavand, Question II](https://arxiv.org/pdf/2509.07434#page=9) asks for the number of counterexamples of given order with minimum degree 2 and maximum degree 5. [Scott Schubr’s previous enumeration](https://doi.org/10.5281/zenodo.24569335) gives a coefficient formula and studies the smallest cases. Here we give asymptotic equivalents and identify the shapes accounting for asymptotically all examples, both with and without a connectedness requirement.

All graphs counted are simple and unlabelled. Write

$$
F(r,t)=\frac{(3r+t-1)!!}{6^r r!}
$$

when $3r+t$ is even, using $(-1)!!=1$. Let $T_h$ count isomorphism types of connected loopless multigraphs on $h$ vertices of degrees $4,5,\ldots,5$. These fixed constants for $h=5,7$ are positive. For instance double a cycle and add a matching missing one vertex. They can equivalently be written as coefficient sums as described below.

**Theorem.** Let $A_n$ count all graphs in the question and $B_n$ the connected ones. As $n$ tends to infinity in each parity,

$$
\begin{array}{c|cc}
 & n\text{ odd}&n\text{ even}\\ \hline
A_n &\sim e^{-2}F(n-7,0)&\sim 5e^{-2}F(n-14,0)\\
B_n &\sim T_5 e^{-2}F(n-18,1)&\sim T_7 e^{-2}F(n-25,1).
\end{array}
$$

For almost every unrestricted example the exceptional part is a separate component or union of components obtained by subdividing every edge once in a loopless 5-regular multigraph on two or four vertices respectively. The rest is cubic. For almost every connected example subdivide the edges of a multigraph counted by $T_5$ or $T_7$ once. Connect its unique degree-four vertex by a path of length two to the unique degree-two vertex of an otherwise cubic connected graph. All the statements concern limiting proportions at fixed order.

## The edge budget

On a uniform random edge of degrees $i,j$ set $w=ij$ and $s=1/i+1/j$. If the graph has $m$ edges, then $\sum s=n$, $\sum w=M_2$ and $\sum ws=M_1$, the Zagreb indices. Thus a violation $M_2/m<M_1/n$ means positive covariance.

In increasing order of $w$ the types are

$$
22,\ 23,\ 24,\ 33,\ 25,\ 34,\ 35,\ 44,\ 45,\ 55.
$$

The values of $s$ decrease except for the step from 33 to 25. In particular the means of $w,s$ must lie strictly inside $(9,10)$ and $(2/3,7/10)$ respectively. Indeed if the mean of $w$ were outside this open interval, the types strictly below it would have $s$ at least as large as all types strictly above it. Subtracting a separating constant from $s$ would give nonpositive covariance. Interchanging the variables proves the other assertion.

It follows that $\sum(w-9)(s-2/3)>0$. Write $e$ for the number of edges of type 25, $a,b,c$ for counts of types 23,34,35, and $g,d,f,h,i$ for counts of 22,24,44,45,55 respectively. Multiplying by 30 yields

$$
e>15a+\tfrac{15}2 b+24c+50g+\tfrac52 d+35f+\tfrac{143}2 h+128i. \tag{1}
$$

Conversely any fixed such table away from type 33 satisfying (1) gives violations when the count of 33 tends to infinity, since the correction $\sum(w-9)\sum(s-2/3)/m$ tends to zero.

Let $n_j$ be the number of vertices of degree $j$, let $v=n_2+n_4+n_5$ be the exceptional order, and put $t=a+b+c$. Exactly $t$ edges run to the cubic vertices. Incidence counts give

$$
2n_2=e+a+2g+d,\quad 4n_4=b+d+2f+h,\quad 5n_5=e+c+h+2i.
$$

In particular $v\le4e$ by (1), and $v-t\ge 7e/10-a/2-3b/4-c\ge 3e/5$. Also

$$
k=3n-2m=n_2-n_4-2n_5
=e/10+g+a/2+d/4-b/4-2c/5-f/2-13h/20-4i/5.
$$

By (1), $k\ge e/20$ and $k\ge a+(b+c)/2$. For the second bound subtract its right side and compare each negative coefficient with one tenth the corresponding coefficient in (1).

## The cost of attaching to the cubic part

Take $r$ vertices of degree three and $t$ individually distinguished degree-one vertices called terminals. The number of graph types up to permutations of the cubic vertices is $O(F(r,t))$, uniformly for $0\le t\le3r$. For $t=0,1$ the number of simple types is asymptotic to $e^{-2}F(r,t)$ as $r\to\infty$, also if connectedness is required.

Here are pairing details to justify uniformity and the passage to unlabelled objects. Pair $N=3r+t$ points grouped into $r$ triples and $t$ singletons. Permute triples and independently permute points within each triple, keeping the terminals fixed. Burnside's formula gives $F(r,t)$ times the sum, over the acting permutations, of their probabilities of preserving a uniform pairing.

Suppose $u$ triples are moved in $j$ nontrivial cycles and $l$ more triples are internally permuted nontrivially. At most

$$
C^{u+l}r^{u+l}/(j!\,l!)
$$

permutations have these data, with $C$ an absolute constant that may increase below. Indeed order the moving triples and cut into cycles, dividing by cycle-order permutations, then choose the $l$ fixed triples and the internal bijections. On the points the support size $H$ lies between $3u+2l$ and $3(u+l)$ and there are at most $3j+l$ moving cycles.

A preserved pairing pairs the support internally. Each moving cycle is either paired to itself antipodally or to another cycle of equal length with a choice of rotation. For $s$ cycles the number of partial matchings of cycles is at most $C^s s^{s/2}$ by choosing the matched subset and pairing it. The product of the rotation counts is at most $2^H$ by bounding each length by two to that length. The remaining pairing ratio $(N-H-1)!!/(N-1)!!$ is at most $(C/N)^{H/2}$ for even $H$, by the geometric mean of the largest $H/2$ odd factors and Stirling's formula. Odd $H$ gives zero.

Thus for $u+l>0$ the total at these parameters is at most

$$
C^{u+l} r^{-u/2}\frac{(u+l)^{(3j+l)/2}}{j!\,l!}
\ \le\ C^{u+l}r^{-u/4}(l+1)^{-l/2}.
$$

Indeed $(u+l)^{j+l}/(j!l!)\le\exp(2(u+l))$ and $j\le u/2$. Summing gives a bounded contribution as $r$ grows, with $o(1)$ from $u>0$. Bounded $r$ causes no issue since $t\le3r$. For simple pairings no nonidentity permutation with $u=0$ can fix the pairing, since each incident edge is identified by its other endpoint.

For completeness, when $t=0,1$ the probability of simplicity tends to $\exp(-2)$. Count loops and unordered pairs of parallel edges as bad events with their points specified. The first kind has $3r$ choices and probability $1/(N-1)$, the second $18\binom r2$ choices and probability $1/((N-1)(N-3))$. For each fixed $j$ the $j$th factorial moment of the total tends to $2^j$. Indeed vertex-disjoint choices give the binomial expansion of $(1+1)^j$, since every fixed list of $s$ disjoint prescribed pairs has probability asymptotic to $N^{-s}$. Compatible overlaps of distinct events require triple edges, contributing $O(1/r)$ since their union uses more pairs than vertices. Inclusion-exclusion truncated at successive even and odd orders proves the limit.

Disconnection has probability $o(1)$. Take a union of components of at most half the points. For $j$ triples and $\epsilon$ terminals in it, $a'=3j+\epsilon$ must be positive and even. The union bound term is

$$
\binom rj\frac{\binom{N/2}{a'/2}}{\binom N{a'}}.
$$

For $j\le\delta r$ this is at most $(C\sqrt{j/r})^j$ by exposing the internal pairs, each partner having conditional probability at most $a'/N$ of lying inside. For small fixed $\delta$ these terms sum to $o(1)$ by geometric domination. For larger $j$ the logarithm is $-r\,\mathcal H(j/r)/2+O(\log r)$ by Stirling, where $\mathcal H$ is binary entropy in natural units. This is uniformly negative of linear order. This finishes the pairing estimate.

## Why growing exceptional parts do not contribute

For a graph of bounded maximum degree on $v$ vertices with component orders $v_j$ and sizes $m_j$, put $E=\sum_j\max(0,m_j-v_j)$. The number of unlabelled choices at given $v,E$ is at most $C^v v^E$, even with a fixed finite set of vertex colors. To see this, order the components and encode a rooted plane spanning tree per component. The shapes, colors and allocations of orders and sizes have only exponentially many possibilities. The remaining $s=m_j-v_j+1$ edges cost at most $\binom{v_j^2}{s}\le C^{v_j} v_j^s$ by the factorial bound. The extra factor $v_j$ per component is absorbed in the exponential.

Apply this first to the whole graph. Every component has at least as many edges as vertices since minimum degree is two. Thus for $v\ge\epsilon n$ with fixed $\epsilon>0$ the bound is $C^n n^{n/2-k/2}$ summed up to a polynomial factor, negligible compared with any fixed power of $n$ times

$$
F_*=F(n,[n]_2)=n^{n/2}\exp(O(n)),
$$

where $[n]_2$ denotes parity, since $k\ge v/80$.

For smaller $v$ apply the encoding to the exceptional induced subgraph, coloring by original degree. A tree component uses at least two attachments to cubic vertices, and at least four if it has a vertex of original degree four or five. This follows by summing original degrees and subtracting twice the tree size in edges. A tree with only original degree two uses two type 23 edges. Hence the number of trees is at most $a/2+(b+c)/4$. Consequently

$$
E\le n_4+3n_5/2-t/2+a/2+(b+c)/4
   \le (v-t)/2,
$$

the last step using $k\ge a+(b+c)/2$.

Fix an exceptional graph and order its missing incidences arbitrarily. Replace each by a distinct terminal on the cubic side. The pairing estimate bounds the number of gluings up to isomorphism by $O(F(n-v,t))$, as the terminal labels already specify all connections. For $v\le\epsilon n$ with $\epsilon$ small,

$$
F(n-v,t)/F_*\le C^v n^{-(v-t+[n]_2)/2}
$$

by cancellation of factorials and odd factors, each removed odd factor being of order $n$. For bounded $v$ this comparison also holds from below with a fixed positive constant. Absorbing polynomially many parameter choices into $C^v$, the contribution at order $v$ divided by $F_*$ is at most

$$
C^v(v/n)^{(v-t)/2}\le C^v(v/n)^{3v/40},
$$

uniformly in $t$. Choose $\epsilon$ small enough for a geometric bound above $\sqrt n$. Below $\sqrt n$ the bound is at most $(C n^{-3/80})^v$. Thus for any fixed $D$ a sufficiently large fixed cutoff in $v$ makes the tail $o(n^{-D}F_*)$. Among bounded exceptional parts it remains to minimize $v-t$.

## The smallest exponents

We need only $v-t\le24$. Inequality (1) and $v-t\ge 7e/10-a/2-3b/4-c$ exclude $g,f,h,i>0$ individually, since even the smallest penalty among these is 35 and all remaining net coefficients are positive. Thus all four vanish. Put $u=n_4$ and $H=n_5$, so $d=4u-b$ and $e=5H-c$. Now (1) gives $H>3a+b+5c+2u$. As $2n_2=5H-c+a+4u-b$, parity forces

$$
H=3a+b+5c+2u+2+2j,\qquad
v-t=7+10a+2b+16c+10u+7j
$$

for some integer $j\ge0$. Also $b\le4u$ and $v-t\equiv n\pmod2$.

For unrestricted graphs the minimum is 7 for odd $n$ and 14 for even $n$, with $a=b=c=u=0$ and $j=0,1$ respectively. Every degree-two vertex subdivides an edge joining different degree-five vertices. On two vertices there is one loopless 5-regular multigraph. On four vertices opposite edge multiplicities agree by the degree equations, and any permutation of the three opposite pairs is induced by a vertex permutation. Thus the types correspond to partitions of 5 into at most three parts, giving five possibilities.

For connected graphs at large $n$ with bounded $v$, necessarily $t\ge1$. The least possible positive contribution of $10a+2b+16c+10u$ is 10, uniquely at $a=1,b=c=u=0$. Hence the two minima are 17 and 24. There is just one attachment, running from a degree-two vertex to a cubic vertex. Suppressing all other degree-two vertices on the exceptional side and deleting this attachment vertex gives precisely a connected multigraph counted by $T_5$ or $T_7$. Conversely each such multigraph and connected one-terminal cubic part reconstruct a unique graph by identifying the terminal with the added degree-two vertex adjacent to the unique degree-four vertex of the multigraph after its edges are subdivided. The degree partition recovers both pieces. The constants are nonzero by the cycle construction above.

For an explicit coefficient expression for $T_H$, use variables $x_1,\ldots,x_H$. Average over permutations $\sigma$ fixing vertex 1. For each set partition $\pi$ of the vertices, form

$$
\prod_O\left(1-\prod_{\{i,j\}\in O}x_i x_j\right)^{-1}
$$

over orbits of unordered distinct pairs under $\sigma$ whose every pair lies within a block of $\pi$. Sum these products with weights $(-1)^{|\pi|-1}(|\pi|-1)!$ and take the coefficient of $x_1^4\prod_{i>1}x_i^5$ in the average. This is $T_H$ by constant multiplicity on orbits, partition inversion for connectivity and Burnside's lemma.

All the minimizing tables satisfy (1) strictly, so the constructions violate the inequality for all sufficiently large orders in their parity. The pairing estimate gives the displayed equivalents, as each larger bounded value of $v-t$ loses at least one power of $n$ by parity. This also proves the typical structure statements.
