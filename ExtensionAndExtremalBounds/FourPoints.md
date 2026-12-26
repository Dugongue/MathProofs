# Four prescribed values of a nonexpansive map

For a list $x=(x_1,\ldots,x_4)$ in a metric space put

$$
C(x)=\min_z\sum_{i=1}^4 d(x_i,z).
$$

This minimum exists in all the spaces used below. A map is nonexpansive if it is 1-Lipschitz.

## 1. Six distances, a center cost and parity

**Theorem.** Given four marked points in each of two Hamming cubes of arbitrary finite dimensions, a nonexpansive map of the entire first cube into the second taking $x_i$ to $y_i$ exists precisely when the following inequalities hold and equality of the two center costs implies even losses in all six distances.

$$
d(y_i,y_j)\le d(x_i,x_j)\quad(i<j),\qquad C(y)\le C(x).
$$

One can construct a circuit of linear size in the sum of the two dimensions, with no copying of data wires, using constants, wire permutations, complements and nonexpansive gates on at most three inputs. The same criterion holds between any two finite median graphs in their graph metrics.

The cube question appears as Feder's Problem 1 in [Petr Gregor, Hypercube problems, Lecture 7](https://ktiml.mff.cuni.cz/~gregor/hypercube/hypercubes_lec7.pdf). For background on adjacency-preserving gates see [Tomás Feder, A new fixed point approach for stable networks and stable marriages](https://doi.org/10.1016/0022-0000(92)90048-N).

The last inequality is essential. Four distinct unit vectors and the four even words of length three have the same six distances, all two. Their costs are four and six, respectively. The inequalities follow by applying the map to each pair and to a minimizing center. In case of equality of costs the distances from that center to all four marks are preserved individually. In a cube the distance between two marks has the parity of the sum of their distances to any point. This proves the parity test. It excludes mapping four distinct unit vectors to the four corners of a square, even though all seven inequalities hold.

### Seven kinds of wires

Read the four input words as rows. Up to complement, a nonconstant column is a singleton $A_i$ separating $i$ from the rest or a split $B_{ij|kl}$ separating two pairs. Denote their multiplicities by $a_i,b_{ij|kl}$. Write $D_{ij}$ for a pair distance and $T$ for the center cost. Coordinatewise minimization gives $T=\sum a_i+2\sum b$. Counting the separating cuts gives

$$
2a_i=\sum_{j\ne i}D_{ij}-T,\qquad 2b_{ij|kl}=T-D_{ij}-D_{kl}.
$$

Write $s_{ij}=D_{ij}(x)-D_{ij}(y)$ and $t=T(x)-T(y)$. They are nonnegative integers. The odd edges of $s$ on four labels have a simple form. Opposite edges have parities summing to $t$ modulo two, and the degree at every vertex is $t$ modulo two. For odd $t$ this selects one edge of each opposite pair and forces a star. For even $t$ it selects zero or two whole opposite pairs. Thus the odd pattern is empty or is one cut, with the corresponding parity of $t$.

Reserve the deletion of this one column if present in the pattern. This is bookkeeping only. Its distance contribution is one on the odd edges, and its cost is one for a star or two for a balanced split. In the latter case the parity test ensures $t\ge 2$.

Let $v_{ij}=\lfloor s_{ij}/2\rfloor$, $p=\lfloor t/2\rfloor$. For a star let $e_i=1$ at its center, zero elsewhere. Otherwise all $e_i$ vanish. For a four-cycle let $q_B=1$ at its cut and zero elsewhere, with all $q_B$ zero otherwise. Put $P=p-\sum q_B$. The inversion identities give the exact inventories, with primes denoting desired counts,

$$
a_i=a'_i+e_i+\sum_{j\ne i}v_{ij}-P,\qquad
b_{ij|kl}=b'_{ij|kl}+q_{ij|kl}+P-v_{ij}-v_{kl}.
$$

In particular $P\ge 0$. All parameters are integers.

### Executing the inventory

If $P=0$, for each $ij$ use $v_{ij}$ pairs of singleton wires $A_i,A_j$ to make $B_{ij|kl}$ by OR, orienting singletons as indicators. Then delete the reserved column if any. The equations show there is exactly enough stock in this order.

Suppose $P>0$. One basic operation consumes one wire of each balanced split and produces one of each singleton. The four rows on these three wires are mutually at distance two and hence form one parity class in the three-cube. Send each marked row to its own unit vector and the opposite parity class to zero. Every edge maps to an edge.

Call a split missing when its current count is zero. For each missing split $ij|kl$ the inventory gives $v_{ij}+v_{kl}\ge P$. Select one of its edges with positive $v$. The intended step decreases $P$ by one and each selected $v$ by one. By the equations it consumes one wire of each present balanced type. At label $i$ it produces $1-d_i$ singleton wires, where $d_i$ counts incident selected edges and negative production means consumption. We implement the **net** operation directly.

* With no missing split use the basic operation.
* With one missing split and selected edge $ij$, the other two wires form a square with rows $k,l$ opposite. Map these to their two unit vectors and the remaining rows to zero.
* With two missing splits the edges share a label $i$ and omit $l$. The remaining split groups $i,l$. XOR of its indicator with $A_i$ gives $A_l$.
* With three missing splits a triangle consumes one singleton at each of its three vertices and produces the remaining singleton by complemented OR. A star consumes two copies of the central singleton and produces nothing.

Each listed gate is nonexpansive. We check that these operations can be supplied.

For three missing splits write $w_i=\sum_{j\ne i}v_{ij}$. If every singleton is present use a triangle whenever its three edges are available. If there is no such triangle, each split has just one available edge since switching any one edge of a star gives a triangle. Each star edge then has multiplicity at least $P$, giving at least $2P$ central singletons.

If exactly one singleton $A_i$ is absent, $w_i\le P$. Use the triangle avoiding $i$ unless some edge $kl$ of it is unavailable. Then $v_{ij}\ge P$ for the opposite edge, so equality holds and $v_{ik}=v_{il}=0$. Thus $v_{jk},v_{jl}\ge P$, and the star at $j$ works.

If $A_i,A_j$ are absent then $2P\ge w_i+w_j\ge2P+2v_{ij}$ from the other two split totals. Thus $v_{ij}=0$, $v_{kl}\ge P$ and $w_i=w_j=P$. Both other split totals equal $P$, giving $v_{ik}=v_{jk}=x$ and $v_{il}=v_{jl}=P-x$. Exchange $k,l$ so $x\ge P/2$. All star edges at $k$ are available and $a_k\ge 2x\ge2$.

For two missing splits choose edges meeting at a label with a singleton if possible. If this fails, each possible intersection has incident multiplicity at most $P$ by the inventory. When one split has only one available edge, that edge already contributes at least $P$ at both ends, contradicting the positive contribution at an intersection. Otherwise all four labels occur as intersections and have zero singletons. The total edge multiplicity is at most $2P$, and the two missing types already require $P$ each. Hence both totals are exactly $P$, all other edges have multiplicity zero, and all desired singleton counts are zero. Both missing splits have desired count zero. Simply delete excess copies of the remaining split.

This exhausts the cases. Every regular step reduces $P$ and maintains the identities with nonnegative stocks. The initial parameters and hence the number of gates are linear in the dimensions. Restore output orientations, order and constants. Disjoint gates and compositions preserve nonexpansiveness, proving sufficiency.

For finite median graphs use the classical isometric cube embedding and nonexpansive retraction theorem of Bandelt, reviewed in [Gregor, Lecture 7](https://ktiml.mff.cuni.cz/~gregor/hypercube/hypercubes_lec7.pdf). Retraction preserves the optimum center cost since the marks are fixed. Restrict the cube extension to the source and retract to the target.

## 2. The optimal constant on arbitrary real $L^1$ spaces

**Theorem.** For four prescribed values between any two real $L^1$ spaces, the least Lipschitz constant of a global extension equals the largest of the six distance ratios and the center-cost ratio, target over source. Take $0/0=0$ and a positive numerator over zero as infinity. Every finite optimum is attained. The extension factors through a box of dimension at most seven in the $\ell^1$ metric.

**Proof.** Necessity follows as above. A zero optimum is constant. Scale the target by the reciprocal of a positive finite optimum.

Here is the real version of the wire representation. At each point of the measure space sort the four scalar values using the labels to break ties. Each intervening gap has a nonnegative integrable length and a cut given by the labels above the gap. Orient the seven cut types once and for all. Group the lengths by unoriented type and integrate to obtain seven masses. Define the corresponding box with side lengths those masses, marking four corners by the seven membership indicators for each label times the respective lengths.

There are nonexpansive maps both ways preserving the four marks. From a function to the box, clip its value to each gap and measure distance from the lower end, or the upper end when the orientation reverses. Sum by type and integrate. The sum of absolute changes pointwise is bounded by the change in the scalar since the gaps have disjoint interiors. Conversely, start at the pointwise minimum of the four functions and add for each gap its length times the corresponding box coordinate divided by its total mass, using one minus that fraction for reversed gaps. Ignore zero-mass types almost everywhere. Integration and the triangle inequality prove nonexpansiveness. In particular all seven statistics agree with the box statistics.

For rational masses multiply both boxes by a common even multiple of all denominators. Replace each side of length $m$ by $m$ binary wires, with marked values constant along each bundle. All distance differences are even, so the first theorem supplies a cube map. Extend it to the solid unit cube by taking the expected output at independent Bernoulli bits with the given means. Coupling two inputs by the same uniform random variables bounds the expected Hamming distance by their $\ell^1$ distance. Feed each bundle equal fractions of its input coordinate and sum each output bundle. These operations are nonexpansive and preserve the required corners. Undo the scaling.

For real masses the seven inequalities and nonnegativity define a rational polyhedral cone in fourteen variables. Approximate by rational points in the cone, for instance by approximating the nonnegative coefficients of a finite rational generating set. Extend the resulting box maps to a common bounded closed box by coordinate clipping. Their images are uniformly bounded in seven dimensions. A uniformly convergent subsequence exists by Arzelà–Ascoli, and the moving marked corners converge, so the limit has the desired values. Compose with the two function-space maps and restore the target scale. $\square$

The worst extension factor for four distinct marks with pairwise contraction is exactly $3/2$. Indeed the sum of the six distances is between twice and three times the cost, by counting each singleton and balanced cut. The unit-vector to even-parity example attains the bound.

## 3. No bounded number of marks suffices in general

**Theorem.** For every even $m\ge4$ there are $m$ prescriptions between cubes for which every proper sublist extends nonexpansively but the full list does not. The same holds for real $\ell^1$ spaces, and on the real examples the optimum for the full list is exactly $(m-1)/(m-2)$.

**Proof.** Use one target bit for each of the $N=\binom{m}{m/2}$ balanced subsets of the labels, with $y_i$ recording membership. Each pair distance is $D=Nm/(2(m-1))$ by counting. The complement of $y_j$ is at distance $r=N-D$ from every other mark. Use disjoint blocks of $r$ input bits and let $x_i$ be the indicator of block $i$. The origin is at distance $r<N/2$ from each. At any target point the sum of the distances to all marks is at least $mN/2$ by balance, also for real coordinates. This gives the claimed lower bound.

For an omitted label $j$, use the complement of $y_j$ as center. Send $z$ toward $y_i$ along a fixed shortest path from that center by distance $(r-d(z,x_i))_+$ for each retained label. At most one displacement is positive. For two different active labels the two displacements sum to at most the input distance by the triangle inequality and $d(x_i,x_k)=2r$. Within one region the distance function is 1-Lipschitz, which also handles an inactive endpoint. The construction works with discrete paths in cubes and segments in real spaces. For the full real list take the all-halves center and scale every displacement by $N/(2r)$. This attains the lower bound. $\square$
