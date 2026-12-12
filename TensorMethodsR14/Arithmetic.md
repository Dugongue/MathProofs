# A repeated graph strip whose integer minimum rank reads an arbitrary enumerable set

**Theorem.** For every computably enumerable $K\subseteq\mathbb N$ there are fixed end pieces and a fixed repeatable graph tile, and integers $\alpha,\beta$, such that the strip $G_n$ formed using $n$ copies satisfies

$$
\min_{x\in\mathbb Z^{V(G_n)}}\operatorname{rank}_{\mathbb Q}(A_{G_n}+\operatorname{diag}x)
=\alpha n+\beta+\mathbf 1_{n\notin K}.
$$

The graphs have maximum degree five, girth at least eight and bounded bandwidth independent of $n$. A tile means a finite set of vertices with fixed edges inside and fixed connections to the next tile. Fixed buffers are included in the end pieces. Only the number of repetitions carries the input. The integer rank sequence can therefore be noncomputable even after subtraction of an explicit linear term.

## Arithmetic on a line

Choose a fixed [Diophantine system](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITP.2019.33) for membership in $K$, using sums of four squares for the natural-number witnesses. Take the [local selector](../TensorMethodsR13/Arithmetic.md), so $s^2=s,\ xy=0,\ s+2x+3y=1$. Compute the input by a chain beginning at zero with $n$ transitions

$$
a_{j+1}=a_j+s.
$$

The same $s$ is carried across all transitions. At the far end test the original system on $a_n$ with every circuit constant one replaced by $s$. Over the integers the selector forces $s=1$, so this is exactly the test for $n\in K$. With all wires zero the sole failed test is the last pairing for $s+2x+3y=1$. Over the rationals the alternative $s=0$ with $x=1/2,y=0$ or $x=0,y=1/3$ gives a solution for every $n$.

Use one bag per transition plus two end bags. Each bag has a fixed number of wires and gates. A transition has two interfaces, carrying the entering and exiting accumulator respectively and a copy of $s$. The only communication between neighboring bags is equality of the corresponding interface wires. Include the original test and the selector in the last bag. Negated addition and multiplication with a zero wire suffice within each bag.

## Localizing the Gram construction

Use the [three-anchor-group construction](../TensorMethodsR10/Arithmetic.md) with total Gram dimension $D=5(n+2)$. Give each bag its own five orthogonal coordinates. Each of the three anchor groups consists of all $D$ coordinate vectors. Every ordinary wire and gate vector is supported on the five coordinates of its own bag, with precisely the original gate prescriptions. Anchor entries outside its bag are prescribed zero.

For a wire of value $u$ in bag $i$ and its required copy $v$ in bag $i+1$, the wire vectors are $u e_{i,4}+e_{i,5}$ and $v e_{i+1,4}+e_{i+1,5}$. Use

$$
\begin{aligned}
T&=d e_{i,1}+e_{i,4}+b e_{i,5}+e_{i+1,4}+c e_{i+1,5},\\
H&=e_{i,1}+e_{i,5},\qquad
J=e_{i,1}+e_{i+1,5}.
\end{aligned}
$$

Require $T$ to pair to zero with both wire vectors and with $H,J$. These conditions give $u+b=v+c=d+b=d+c=0$, forcing $u=v=d,\ b=c=-u$ uniquely. This uses no division.

Assign each vector a support interval of one or two bags containing all its permitted coordinates. Prescribe zero for every pair with disjoint intervals, since this is automatic in a Gram solution. Leave all untested pairs with overlapping intervals free, subject to the coordinate pins against anchors. No unknown entry joins two anchors. There are only a bounded number of free pairs per bag.

## Preserving the strip

Implement each free pair by the asymmetric three-vertex path. If $h$ pairs are free, the field lower bound is $D+2h$. In the defect argument the three anchor groups now have size $D$. If the defect vectors span $s'$ dimensions, at most $s'$ anchor axes are touched, leaving a cross-identity of size at least $D-s'$. Their extra pivots cost $2s'$, so equality still forces all paths to be legal. The same integral reconstruction works. The correction of the single failed test uses two nonanchor vertices and gives exactly one additional rank.

Assign each vector to the first bag of its interval and each path to the earlier bag of its endpoints. Every edge stays in one bag or joins consecutive bags, since intersecting intervals of length at most two start at distance at most one. Each bag has bounded size. The types of vertices and edge patterns are fixed in the interior, with the first and last bounded neighborhoods absorbed into the ends. Choose path orderings by the bag and the vertex role within it. To avoid short-strip exceptions, pad each end with a fixed number $c$ of the same accumulator transitions, starting at $-2cs$ rather than zero. The total $n+2c$ transitions still yield $ns$. This adds $10c$ to the Gram dimension and places exactly $n$ identical tiles between the padded ends. The interior and end contributions to $h$ are respectively a constant per tile and a fixed constant, so the rank target is affine in $n$.

Finally apply the [copy and check transformation](../TensorMethodsR12/Arithmetic.md). Use a common power of two for every copy group, larger than twice the maximum initial degree plus two. Every group stays in the parent vertex's bag, and the incident ports can be assigned by role and left or right direction. The rank shift is a fixed integer per old vertex, preserving the affine target. The number of vertices per bag remains bounded and the expanded graph has the claimed degree and girth. The rank-gap lower bound and the two matching constructions prove the formula.

## Checks and scope

The checker exhausts the five variables in the equality gadget over fields of sizes 2, 3, 5 and 7. For the simpler chain consisting solely of one wire per bag and one equality per interface, it checks lengths 1 through 10. The first graph before degree reduction has 95 vertices and target 50, increasing by 97 vertices and 57 target ranks per step. These counts are for the equality test alone. The theorem does not require an explicit numerical size for a universal Diophantine circuit.

[Treewidth and minimum-rank graph parameters](https://onlinelibrary.wiley.com/doi/full/10.1002%2Fjgt.21637) provide context. Here all off-diagonal entries are prescribed zero or one and diagonal choices are unbounded integers. The proposed transfer is the localization of graph diagonal universality to a repeated strip. Priority is unverified.
