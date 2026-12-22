# Tensor products, fractional matchings and extension degrees

These informal proofs concern ordinary subrank over a field, except for the complex border bound in the second theorem. Write $Q(T)$ for the largest $r$ such that linear maps in the separate modes take $T$ to $\Delta_r=\sum_{i=1}^r e_i^{\otimes k}$ for the order $k$ in question. Grouped products pair corresponding modes.

## 1. Cancellation at full subrank over every field

**Theorem.** Call a three-tensor of format $n\times n\times c$ full if $Q=n$. For tensors $T,U$ of formats $n\times n\times c$ and $m\times m\times d$ with positive dimensions, their grouped product is full if and only if both are full. In fact, if $T$ fails, every grouped product with it fails, even when the auxiliary tensor has unrestricted third dimension. The same equivalence holds for block direct sums with all three modes separated.

The argument combines the frame criterion of [Subrank in one chart, Theorem N1](../SubrankIsPolynomialFeasibilityInOneChart/README.md) with the linear matroid intersection method used in [Inner two matrix products, §4](../HexagonCrossoverTheoremsDec2026/InnerTwoMatrixProducts.md). No symmetry of slices is needed.

**Proof.** Let $W\subseteq X\otimes Y$ be the third-slice span, with $\dim X=\dim Y=n$. Full subrank means that $W$ contains $n$ products $x_i\otimes y_i$ with both lists bases. Indeed in a full restriction the first two maps must be invertible, giving these products by pulling back the diagonal slices. Conversely use the inverse bases and select the slices by the third map.

If this fails, there are subspaces $A\subseteq X,B\subseteq Y$ such that

$$
\dim A+\dim B<n,\qquad
x\otimes y\in W\ \Longrightarrow\ x\in A\ \text{or}\ y\in B.
$$

To see this, choose a finite basis of the span of all simple tensors in $W$ from those very tensors. On this finite list take the linear matroids of the left and right factors. By Edmonds's matroid intersection theorem, absence of a common independent set of size $n$ gives a partition with left rank on the first part plus right rank on the second part less than $n$. Use the respective spans for $A,B$. Projection to $(X/A)\otimes(Y/B)$ kills the selected list, hence every simple tensor in $W$. A product vanishes there exactly as claimed. Conversely this cover prevents two simultaneous bases.

For the grouped product, let $X',Y'$ be the two auxiliary spaces. Any simple matrix $u\otimes v$ in the grouped slice span contracts into $W$ upon applying arbitrary functionals to $X'$ and $Y'$ independently. If $u$ lies outside $A\otimes X'$ and $v$ outside $B\otimes Y'$, take contractions witnessing both failures at once. This contradicts the cover. The lifted cover has total dimension $m(\dim A+\dim B)<mn$, proving failure. For a direct sum, a nonzero simple block-diagonal matrix is supported on only one block, so $A\oplus X'$ and $B\oplus0$ give a deficient cover. The converse assertions follow by taking products or unions of frames.

In particular the full threshold cannot first appear at a higher grouped power. This statement concerns the exact threshold. It gives no general multiplicativity claim for subrank below it.

## 2. A support bound for complex border subrank in arbitrary order

**Theorem.** Make a multipartite hypergraph from any coordinate support of a complex tensor of order $k\ge2$, using one vertex per coordinate and one edge per nonzero entry. Its fractional matching number bounds the border subrank from above.

Consequently the graph tensors of [Geometric rank, §7](../GeometricRankIsNPHard/README.md) and their [higher-order diagonal lifts, §5](../AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard/README.md) have both subranks equal to the matching number whenever the graph has no two vertex-disjoint odd cycles. This includes every odd cycle and graphs in which deleting one vertex leaves a bipartite graph.

**Proof.** Assign nonnegative weights to the vertices with weight sum at least one on each support edge. Suppose products of linear maps to $\mathbb C^r$ in each mode take the tensor arbitrarily close to $\Delta_r$. This is the border condition since the image of the polynomial restriction map is constructible and its complex Euclidean and Zariski closures agree.

For one approximant, in each mode visit source coordinates in decreasing order of weight. Apply Gram–Schmidt to their images, discarding dependent vectors. Assign each retained orthonormal direction the weight of the coordinate that introduced it. Complete with weight-zero directions. Every image is supported only on target directions of at least its own weight. Thus every nonzero entry of the approximant in these bases still has total weight at least one. The total assigned weight does not increase.

Pass to a subsequence with identical lists of assigned weights and convergent unitary bases by compactness. In the limiting bases $\Delta_r$ is supported only on entries of weight at least one. But its squared entry magnitudes divided by $r$ form a probability distribution with uniform one-coordinate marginals in **every** orthonormal product basis. Indeed each mode flattening times its adjoint is the identity, unchanged under unitary basis changes. The expected edge weight is therefore the total assigned weight divided by $r$. It is at least one, proving the bound by fractional matching and cover duality.

For the graph tensors each edge uses its endpoints and private coordinates in all remaining modes. The private constraints add only the redundant bound that each edge weight is at most one. A matching restricts directly to a diagonal by retaining the endpoints and the matched private indices. Hence the lower bound is the integral matching number.

For clarity, in an extreme fractional matching, edges of strictly fractional weight form disjoint odd cycles with weights one half. In each connected component the columns of the unsigned vertex-edge incidence matrix restricted to tight vertices must be independent, or a small perturbation works in both directions. A leaf would be slack, since a fractional edge cannot meet a weight-one edge. A tree has at least two leaves and hence fewer tight vertices than edges. A component with a cycle must have exactly as many edges as vertices, all tight, so has no leaves and is a cycle. Even cycles admit an alternating perturbation, and odd cycles force halves. With at most one such component, rounding to a maximum matching of its cycle loses at most one half. The integer upper and lower bounds thus coincide.

## 3. Exponentially delayed full subrank over the binary field

**Theorem.** For each $t\ge0$ an explicit tensor $T_t$ over $\mathbb F_2$ of format $n\times n\times c$, with $n=O(t+1)$ and $c\le n(n+1)/2$, satisfies

$$
Q_{\mathbb F_{2^e}}(T_t)=
\begin{cases}
n & 2\cdot3^t\mid e,\\
n-1 & \text{otherwise}.
\end{cases}
$$

Its border subrank is always $n$ by a single rational degeneration. The full-threshold test stays identical at every positive grouped power and after tensoring with any full auxiliary tensor of the format in Theorem 1 over the testing field. Thus even with an explicit degeneration, the first successful extension degree can be exponential in the smaller side length.

**Proof.** Use the equation

$$
y^2+y+1=0,\qquad y=x^{3^t}.
$$

Compute $y$ by $t$ cubings, each a square and a multiplication. To spell out the size and field uniformity of the construction, use coordinate zero as homogenizing coordinate and one new coordinate for each wire, including the free $x$. Every square uses a fresh duplicate of its input. Impose on symmetric matrices the linear equations $M_{0b}=M_{0a}$ for a duplicate $b$ of $a$, and $M_{ab}=M_{0p}$ for each product wire $p=ab$. Use fresh copies of operands whenever needed to give every product a distinct unordered pair of distinct nonzero indices. For the terminal square use the same rule with a new output $z$, and impose $M_{0z}=M_{0y}+M_{00}$. This last relation is valid in characteristic two.

Take as slices a basis of this solution space over the binary field. The space commutes with scalar extension by row reduction. It contains all diagonal units except possibly the zeroth. It also contains a matrix $B$ with $B_{00}=1$, since one can freely set the row-zero input and intermediate wire values, then fix the terminal output and duplicates, then set the distinct product entries. No product uses a diagonal. There are only linearly many coordinates.

As in [the one-chart construction, Theorem N1](../SubrankIsPolynomialFeasibilityInOneChart/README.md), a rank-one symmetric matrix is a scalar multiple of $vv^t$. With $v_0\ne0$, normalization to $v_0=1$ makes the matrix equations precisely the circuit equations. One solution supplies a frame together with the nonzero-index coordinate vectors. Without it all directions lie in $v_0=0$, and the diagonal units still give subrank $n-1$. For the degeneration apply $\operatorname{diag}(u^{-1},1,\ldots,1)$ in both modes and select the diagonal units and $u^2B$ by the third map. The limit as $u$ specializes to zero gives the full diagonal.

Finally the equation means that $x$ has order exactly $3^{t+1}$, since its $3^t$-th power has order three. By cyclicity this occurs precisely when $3^{t+1}$ divides $2^e-1$. Odd $e$ fail. For $e=2s$, the exponent of three in $4^s-1$ is $1+v_3(s)$. Indeed exponents coprime to three contribute no extra factor in the geometric sum, while each cubing of $a\equiv1\bmod 3$ contributes exactly one since $a^2+a+1\equiv3\bmod9$. This yields the claimed divisibility test. The persistence statements follow from Theorem 1.
