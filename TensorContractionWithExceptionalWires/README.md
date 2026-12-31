# Contracting exceptional wires after ordered compression

The [weighted contraction argument](../TensorComparisonByContractionAndOrbits/Network.md) gives a full logarithmic saving for a sparse order and a square-root logarithmic saving for an arbitrary network. The [neighborhood growth argument](../PathCounts/Space.md) charges exceptional wires only at the second rate. We prove a mixed bound using **ordered compression on one subgraph and arbitrary edges on the same vertices**. In particular, no average growth condition is needed on the ordered part, and no bound on the number of exceptional neighbors of a vertex is needed.

These are informal proofs for review. The quantitative bounds use the preliminary lemmas of [Cheraghchi and Lyu, *Deterministic Space Simulations of Nondeterministic and Randomized Multitape Computation*](https://hexagonmath.org/2612.12960v1), abbreviated CL. The [PDF at the v1 address](https://hexagonmath.org/pdf/2612.12960v1) is marked v2 internally. We use the round invariant and inherited argument estimates in addition to the space bound for the final contraction.

## 1. A mixed bound

Take an integer network with at most $H$ bits of total wire width and at most $c\sqrt H$ sites. The incident width at each site is at most $c\sqrt H$ for a fixed $c$. Put $L=\lceil\log_2(2+H)\rceil$. Combine parallel edges, measuring width by the sum of their widths. Work with the explicit table access model of [weighted contraction](../TensorComparisonByContractionAndOrbits/Network.md), including signed entries with polynomially many bits in outside input length $N$ and $H$ polynomial in $N$. Loop variables may be summed locally.

Choose some edges to be active. Require bounded simple degree and sparse interval quotients on the active graph in a specified order. This means that the number of distinct pairs of adjacent intervals of any consecutive partition into $g$ parts is at most $Cg$, for a fixed $C$. Two intervals are adjacent here if joined by an active edge. Write $E$ for the total width of all other edges.

**Theorem 1.** The exact integer value can be computed in time
$$
             \operatorname{poly}(N)\,2^{O(H/L+E/\sqrt L)}.             \tag{1}
$$
The bound holds also with the **minimum** $E$ over all orders and choices of active support satisfying the two fixed bounds. If each original table lookup has a unique polynomial-time transcript, the computation has a unique accepting transcript with the same time bound.

In particular, at $E=O(H/\sqrt L)$ one retains the full logarithmic saving. Direct enumeration of those exceptional variables would guarantee that saving only at the smaller cutoff $O(H/L)$.

**Proof.** Use the two levels of integer reconstruction in [Section 4](../TensorComparisonByContractionAndOrbits/Network.md). Thus it suffices to evaluate the network modulo a prime of $O(L)$ bits. One can take $H$ at least $\log_2(2+N)$ by increasing it if necessary and absorbing polynomial factors. Tabulation of all original entries costs $\operatorname{poly}(N)2^{O(\sqrt H)}$. When needed, the unique-verification version constructs each complete table in fixed order. Subsequent work is deterministic.

### Keep both ends as parameters

Remove the exceptional equalities, retaining their arguments at their original sites. Apply the ordered compression of CL Sections 3–7 just to the active graph, treating the removed ends as free arguments of the same tables. Pad with isolated unit sites to at least the number of active wires and at least $\lceil\sqrt H\rceil$ sites before the schedule padding. All these sizes remain $O(\sqrt H)$ by bounded active degree. Use CL Lemma 11 on the active graph. The sparse interval assumption gives its degree-sum hypothesis with constant $2C$.

This is a tensor identity with free ends. In detail, fix **any** assignment of those ends. For that assignment the initial tables are ordinary scalar-valued tables of their active variables. The partitions, supplies, layouts, placements, branch enumeration and freezing decisions depend only on the active network and branch data, so they are common to every assignment. The equalities of CL Lemmas 14 and 19 therefore hold pointwise with the very same index set. Each old table occurs at one location in a given term. Carry its free arguments to precisely that location. If a site ceases to have any active ends, retain its table with the free arguments. This costs no active incidence and one can keep it at its current box. No sum over possible placements is taken.

We need a bound on **concentration** of the carried ends, since their initial total could be much larger than the allowed space. The ancestor estimate in [CL Lemma 31, printed page 29](https://hexagonmath.org/pdf/2612.12960v1#page=32) applies in the active quotients. At level $d$ each current main table has ancestors from at most
$$
             P_d \Delta^{\,1+\sum_{i<d} B_i}
                     \le O(H^{1/32})
$$
original positions, by CL (11). Here $P_d$ is the product of grouping ratios, $\Delta$ bounds closed neighborhoods and $B_i$ bounds movement at round $i$ in every coarser quotient. Indeed project the path of each ancestor into the level-$d$ quotient and add the movement bounds. Staying at the same box also satisfies this estimate. Each original site contributes at most $c\sqrt H$ free argument bits. The extra space for one main table, even retaining the arguments at all levels on the evaluation stack, is at most $H^{1/2+1/32+o(1)}$. This also bounds its extra incident width.

### Reattach and group

The active compression thus enumerates summands with total internal width $O(H/\sqrt L)$ **before** restoring the exceptional edges. This includes the wires frozen by the schedule itself. The enumeration uses $o(H/L)$ control bits as in CL Lemma 29. The free arguments have an implicit routing from their source sites by the recorded placements. We need store just one final location per original site, costing $O(\sqrt H L)$ bits, and can recover endpoints from the original edge list. Equivalently, for the time bound one can generate the entire routing anew in polynomial time from each placement record. In particular there is no charge of one stored address per exceptional wire at every round.

Now contract the paired free ends within each term. This commutes with the outer sum by linearity and uses each exceptional variable once. The resulting network has total width
$$
                        W'=O(H/\sqrt L)+E
$$
and incident width at most $O(H^{4/5})$ by the preceding estimate and CL Lemma 31. It need not meet the edge-count hypothesis of CL Proposition 55. In particular a dense set of one-bit exceptional wires must not be counted as $O(\sqrt H)$ edges.

Group the current sites in any fixed order, closing a group when the accumulated incident width reaches $H^{4/5}$. Sum internal wires, including loops, and bundle parallel edges. Each group has incident-width sum $O(H^{4/5})$, there are $O(H^{1/5})$ groups, and there are $O(H^{2/5})$ bundled edges. Multiply off isolated scalars. Tabulating every new table takes $\operatorname{poly}(N)2^{O(H^{4/5})}$ time per term. Indeed the incident string assignments fit this bound, and the old table evaluations on each assignment do also, by the deterministic work bound of CL Lemmas 30–31 with the extra arguments charged above. For a fixed call, the term description and tabulated original entries are read-only.

Use CL Proposition 55 with parameter a sufficiently large constant multiple of $H$ to meet its incident and size bounds. The deterministic work is
$$
         O(H^{9/10}+W'/\sqrt L)=O(H/L+E/\sqrt L).
$$
Even the positions on the read-only grouped tables use only $O(H^{4/5}+L)$ bits. Counting configurations bounds time exponentially in the displayed work. Similarly the number of active terms and the cost of their control enumeration are bounded by $2^{O(H/L)}$, since the enumeration can be run deterministically with a write-only output and without any dependence on its past outputs. The time costs multiply, so the exponents add. This proves (1) for fixed active support.

### Optimizing the support

Enumerate all vertex orders and all simple subgraphs of the given graph with the prescribed degree bound, by listing a bounded number of neighbors per vertex. This costs $2^{O(\sqrt H\log H)}$ including testing all interval partitions, which are encoded by subsets of the gaps. Since the support condition ignores multiplicities, for each selected pair take **all** its parallel wires as active. This minimizes $E$ at that support. Keep a minimum-cost feasible choice, breaking ties in the enumeration order. The empty support is allowed. The search time fits (1) and introduces no extra accepting computations. $\square$

## 2. Application to tensor comparison

In the exact local reduction of [Counting, Section 2](../TensorComparisonByContractionAndOrbits/Counting.md), take $H$ of order $\log N\log\log N$. On any remaining connected component with $O(\sqrt H)$ sites, $O(\sqrt H)$ incident width at every site and total width at most $H$, the following additional polynomial-time test suffices. Compute the minimum $E$ above and check
$$
                        E=O(\log N\sqrt{\log\log N})
$$
with a fixed cutoff constant. This applies separately to the networks for each outer prime. One may also start with deterministic groups of sites whose total incident widths per group are $O(\sqrt H)$ and whose number is $O(\sqrt H)$, tabulating by summation before the test.

Indeed both terms of the exponent in (1) are then $O(\log N)$. This gives deterministic polynomial-time exact GL and SL comparison counts on the resulting test domain, including prescribed determinant equations. The same reduction with uniquely verified local tables gives total $\mathsf{FUP}$ with a failure symbol for rejected tests. This is a test of a particular contraction, with no claim that every tensor comparison passes.

To see the difference between the two charges at the network level, put $H=r^2$ and join $r$ sites in a path with wires of width $\lfloor r/2\rfloor$. On the first $\lfloor r/L^{1/4}\rfloor$ sites add one bit between each nonconsecutive pair. For large $r$ the total width is at most $H$ and the incident bound holds. The path is a valid active support leaving $E=\Theta(H/\sqrt L)$. Conversely every bounded-degree support drops all but $O(r)$ of the added bits, so the minimum $E$ has this same order. Direct enumeration of the exceptional strings alone would use $2^{\Theta(H/\sqrt L)}$ trials. The mixed bound gives $2^{O(H/L)}$ up to polynomial factors. This comparison concerns those two procedures and supplies no lower bound against other contraction methods.
