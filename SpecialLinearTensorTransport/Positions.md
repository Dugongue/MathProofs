# Separate rank bounds for every three argument positions

Consider a system over a fixed finite field $k=\mathbb F_q$ with named vector spaces, named linear arrows between them and named scalar-valued multilinear forms of bounded order. The same space may occur in different positions or different forms. A comparison assigns one invertible map to each vertex and carries the entire system to its prescribed counterpart. Write $N$ for total explicit size. Dual spaces with the standard pairing, projections, arbitrary bilinear forms and vectors from a fixed one-dimensional vertex are permitted. A pinned line can be fixed by a nonzero covector on it.

For each form and each triple of positions in it ask for **three independent subspaces** of the respective argument spaces on which the form vanishes for **all** choices in the remaining positions. Measure the least sum of their codimensions. The three subspaces are chosen separately even when the three positions use one vertex. Let $s$ be the **maximum** of these minima, or zero for an empty set of tests.

**Theorem.** Deterministic $q^{O(s)}\operatorname{poly}(N)$ time with ordinary three-tensor isomorphism decisions over $k$ suffices to count comparisons and give witnesses and counts for every attainable simultaneous determinant tuple on a constant number of specified vertices. Constants depend on the fixed order bound. No subspaces are given. For $s=O(\log_q N)$ this is polynomial time.

For example, on an ordered list of trilinear forms with the same three spaces, one only needs a slice rank bound **per form**. The number of forms is unrestricted, they can be presented in dense mixed coordinates, and no bound on a common decomposition is needed. For forms of order at most two the calculation needs no TI oracle. The theorem concerns systems with prescribed form labels. Arbitrary mixing of these labels is a different comparison problem.

## 1. One list per occurrence

Use a trial bound $h\ge1$. Consider a form of order $d\ge3$ and one of its positions as output. Evaluate on independent uniform arguments at all other positions to obtain a random covector in the output dual. Repeated spaces still use independent inputs. List the frequent values as in [Heavy](Heavy.md) and [OneRound](OneRound.md), using
$$
 \tau=2^{-(d-1)}q^{-h}.
$$
Specifically take $\epsilon=\tau^2/256$, use independent multisets with additive character bias $\epsilon/(d-1)$ in each input, and evaluate on their product. This gives simultaneous point error at most $\epsilon$ by replacing inputs successively and applying Fourier inversion. Use the common grid threshold of Heavy on the two histograms for the matched occurrence. Each resulting list is transported under every comparison, has at most $2/\tau$ elements and includes every covector of true frequency at least $\tau$. The time is polynomial in $N,q^h$ since the order is bounded.

Let $h\ge s$. For the proof choose a minimum triple for three selected positions. Call the subspaces $A,B,C$ with codimensions $a,b,c$. Use the third position as output and restrict the first two of these positions to $A,B$, leaving all other inputs unrestricted. The span of these contraction values equals $C^\perp$. Indeed a proper subspace would allow enlarging $C$ and lowering the total codimension. This uses independent choices in the three positions.

Even the values on this rectangle of **global** frequency at least $\tau$ span $C^\perp$. Otherwise choose a linear functional separating their span from one other value. The resulting scalar multilinear form is nonzero on the rectangle and hence nonzero with conditional probability at least $(1-1/q)^{d-1}$ by successively avoiding proper kernels. The global mass outside the span from this rectangle alone is at least $2^{-(d-1)}q^{-a-b}$. Its outputs have at most $q^c$ possible values, forcing some value outside the span of frequency at least $\tau$.

At each vertex $i$ intersect the kernels of all covectors on its occurrence lists to give $W_i^0\subseteq V_i$. Empty intersections give $V_i$. The preceding argument in all three roles puts these subspaces inside the chosen triple in the corresponding positions. Thus every form vanishes when any three arguments belong to their respective $W_i^0$. Check this directly for a trial $h$. When all forms have order at most two take $W_i^0=V_i$ immediately. Zero-dimensional spaces may be omitted after discarding vacuous constraints.

## 2. Closing under the arrows

To apply [the diagram algorithm](Diagrams.md) we also need all arrows to respect the subspaces. For every vertex simultaneously set
$$
 W_i^{r+1}=W_i^r\cap\bigcap_{A:i\to j} A^{-1}W_j^r.
$$
After at most $\sum_i\dim V_i$ strict steps this stabilizes at subspaces $W_i$ making all arrows filtered. Vanishing is retained. The sequence is transported by every comparison.

There is **no enumeration** of covectors on the new quotients. Knowing all the maps on $V_i/W_i^r$ determines all the maps at the next step by the injection
$$
 V_i/W_i^{r+1}\ \longrightarrow\
 V_i/W_i^r\ \oplus\ \bigoplus_{A:i\to j} V_j/W_j^r,\qquad
 [x]\longmapsto ([x],([Ax])_A).
$$
These maps commute with any actual comparison. Use linear equations to transport the maps through the injections, which is consistent for a feasible prescription. In the other direction a final quotient map induced by a genuine comparison recovers all its earlier quotient maps since the flags are intrinsic. The ordinary arrow equations are retained.

## 3. Computing the exact answer

Ordinary feasibility, also with prescribed covector matches, is an ordinary TI query. For each form successively form partial tensor products of the argument spaces using the canonical bilinear maps. Their values span, forcing the tensor product actions. Include the last linear functional, and bundle all named arrows and maps as in [Classical, Section 2](Classical.md) for [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). For nonzero dimensions the partial products have dimension bounded by the dense form size.

First test ordinary feasibility and then increase $h$ from one until the vanishing checks pass. At each vertex select a basis of $(V_i/W_i^0)^*$ from the union of its lists, recording an occurrence for each vector. The inverse transpose sends each basis vector to a member of the matched list. Pin these images one at a time by ordinary feasibility. The full prescription fixes the quotient maps at step zero and hence those at stabilization. Conversely the stabilized maps force every original pin. There is no loss of solutions or overcount in replacing the pins by the stabilized prescription.

Use the source stabilizer chain and one completed cross comparison exactly as in [Diagrams, Section 2](Diagrams.md). The terminal computations of orders and representatives use the diagram algorithm with the stabilized quotient maps. The number of feasible choices summed over all steps is at most the sum of the vertex dimensions times the largest list size. Each can be completed by polynomially many tests in $N,q^h$. This gives the stated complexity. When all forms have order at most two the diagram calculation applies at once with trivial quotients.

The unrestricted special-linear question for a single trilinear form remains open, since its only triple of positions can have large slice rank.

