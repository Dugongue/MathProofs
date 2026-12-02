# Polynomial equipollence and cancellation by two

Grochow's Question 4.38 asks whether a polynomial-time bijection with polynomial-time inverse between two copies of A and two copies of B yields such a bijection between A and B. The algorithms must meet their specifications on designated inputs, and A and B may be arbitrary languages. Nerode and Remmel proved finite multiplicative cancellation for unary languages. The binary question remains open here. [Grochow, Question 4.38](https://doi.org/10.1007/s00224-023-10118-y), [Nerode–Remmel, Theorem 10](https://doi.org/10.1090/conm/106/1057825)

We give an unconditional cancellation theorem for polynomially traversable pieces, including witnesses with exponentially large components. We also construct a decidable oracle relative to which cancellation by two fails for oracle-decidable languages and length-preserving two-copy witnesses.

## The graph of a two-copy witness

Tag the underlying languages by side. A vertex a on side A has ports 0 and 1, one for each copy. Join port i of a to port j of b when the witness takes (i,a) to (j,b). Each vertex has degree two, counting parallel edges. Both algorithms of the witness allow traversal of any incident edge in polynomial time, with its port numbers at both ends. Every component is a finite even cycle or a doubly infinite path. Two parallel edges count as a cycle of length two.

## Cancellation from polynomially traversable pieces

**Theorem 1.** Suppose there is a polynomial-time edge predicate on the witness graph. Remove all edges satisfying the predicate. Assume there is a fixed polynomial p such that the retained component of each designated vertex x has at most p(|x|) vertices, all of word length at most p(|x|). Select one representative in every odd path component by taking the shorter endpoint, breaking ties lexicographically. Let R_A and R_B be the languages of representative labels on the two sides. If R_A and R_B are p-equipollent, then A and B are p-equipollent. In particular, if all retained path components have even order, cancellation holds.

**Proof.** From x, follow the retained edges and keep their port numbers. The edge predicate gives the same answer at both ends. Every visited vertex is designated, so traversal needs no membership decision for A or B. The two polynomial bounds apply to all the steps, including computing the opposite endpoint of an edge that is subsequently discarded. The traversal distinguishes parallel edges by their ports.

Pair successive vertices from either endpoint of an even path. On an odd path, discard the representative and pair successive vertices on the remaining even path. On a cycle, choose the least side-A vertex by length and lexicographic order, include its port-0 edge, and take the alternating matching determined by that edge. Either endpoint of any matched pair sees the same component and makes the same choice. Apply the supplied p-equipollence or its inverse to a representative. The representative and matching branches have disjoint ranges, giving inverse polynomial-time algorithms on the designated inputs. ∎

A sufficient condition for the representative branch is a numbering computable in polynomial time from each representative, with exactly one representative of each side at each used number and polynomial-time reconstruction on that number for each side. The numbering may have an undecidable range. Representatives can be paired across arbitrarily large distances in the witness graph.

For example, form a cycle on positions 0 through 2^n − 1 at each chosen length n ≥ 2, with n-bit labels and A at the even positions. Both neighbors are obtained by binary arithmetic modulo 2^n. The port order at each vertex can be any polynomial-time function of its label. Cut every edge from a position congruent to 3 modulo 4 to its successor, including the wraparound edge. The retained components are four-vertex paths, so either algorithm inspects only its own path. The set of designated lengths may be undecidable. To illustrate odd pieces, instead retain just the edges between positions 4k+1 and 4k+2, giving singleton representatives at 4k and 4k+3. The common number (n,k) recovers the two representatives.

## Relativized failure of cancellation

**Theorem 2.** There exist a decidable oracle O and languages A and B in P^O whose two-copy tags admit a length-preserving bijection computable both ways in polynomial time with oracle O. There is no deterministic polynomial-time O-computable injection from A to B or from B to A, with the computation and injectivity requirements imposed only on designated inputs.

### Finite stage

Use an oracle interface F which, given a side, a port number, and an explicit word label, returns the opposite endpoint label and port or an absent symbol. Fix a deterministic machine running in at most q steps on n-bit inputs, where q ≥ 1 also bounds query and output lengths. We vary the oracle at length n and fix the other answers independently of the labels used at length n.

Construct two layouts of the same abstract vertices. Let P and Q be disjoint alternating paths each with 8q+2 vertices, from A to B in template order. Let a_* and b_* be an extra A vertex and B vertex. Use cyclic orders P, a_*, b_*, Q and P, a_*, reverse(Q), b_*.

Both layouts have N = 16q+6 vertices and alternate across every edge, including the wraparound. The central edge of each template goes from A to B in template order because its endpoints have indices 4q and 4q+1 when indexed from zero. Internal vertices of each template use the same ports for template predecessor and successor in both layouts. At the path endpoints assign the free port to the edge outside the template. At the spacers choose either port order.

Assign n-bit labels randomly without replacement within each side, independently between the two sides. Use the same label assignment in both layouts. In a run from an abstract vertex, expose its own label and then expose labels returned by queries at already exposed stage vertices. A run hits a hidden label if it queries a valid stage vertex whose label on that side is unexposed or outputs a valid but unexposed label on the target side. Consider only the first such hit.

For a fixed layout and start vertex, until the first hit, unexposed labels on each side are uniformly distributed over words other than exposed labels and previously attempted absent words on that side. This holds by deferred sampling of the injective label assignment. A query at an exposed stage vertex reveals its neighbor in an abstract layout fixed independently of the labels. A failed guess excludes its tested word. The remaining labels retain their uniform conditional distribution under either operation. There are at most q+1 exposed labels and at most q+1 guesses, including the output. At each guess the conditional probability of a hit is at most N/(2^n−2q−2). The union bound over both layouts and all N/2 starts on the source side gives a probability of any hit of at most

$$
\frac{N^2(q+1)}{2^n-2q-2}.
$$

When q is polynomial in n, choose n large enough that this denominator is positive and the bound is less than 1. There is then a common label assignment with no hits in either layout from any source vertex. Each exposed stage vertex is connected to the starting vertex by a chain of at most q exposed edges. If the output is a valid target in the stage, its graph distance from the input is at most q.

Suppose the candidate gives a bijection within the stage on both layouts. First take A as source. Route each input-output pair along the shorter arc in its layout. This arc is unique since q<N/2. At every edge, define the flow measured in the displayed cyclic direction as the number of routes traversing in that direction minus the number traversing against it. At each A vertex, the outgoing edge flow minus the incoming edge flow is 1. At each B vertex it is −1. Therefore the edges directed A to B have a common integer flow t, and the edges directed B to A have flow t−1. Measured in the A-to-B direction of the edge, these values are t and 1−t respectively.

Measure flow at the two central edges in their template directions. Any routed pair crossing a central edge starts within distance q of one of its endpoints. These possible starts lie within the template, and their radius-q neighborhoods lie within that same template in both layouts. Thus the runs at these starts agree between layouts. Queries at exposed stage vertices have the same answers, guesses return absent in both, and the answers outside the stage are fixed. Each such start yields the same crossing contribution in both layouts, because its shorter arc stays in that neighborhood. This proves that the central-edge flows are the same values f_P and f_Q in both layouts. The first layout requires f_P=f_Q, while the second requires f_P+f_Q=1. No two integers satisfy both requirements. For B as source, the divergence signs reverse, replacing the second equality by f_P+f_Q=−1 and giving the same contradiction. At least one layout therefore defeats a bijection within the stage.

### Combining the stages

Enumerate all clocked deterministic oracle machines, paired with a source side, and give machine e a nondecreasing polynomial clock q_e(m) at least m+1. This includes a clocked version of any candidate satisfying a polynomial bound on its designated inputs.

At stage e choose a new length n_e exceeding all earlier occupied lengths, all earlier reserved query and output bounds, and q_e(m) for every earlier occupied length m. Also choose n_e so the finite-stage probability bound is less than 1. Use q=q_e(n_e) and reserve all lengths through q for answers, apart from previously fixed lengths and the new cycle. Consequently every later occupied length exceeds q. Use the earlier cycles at their occupied lengths and answer absent at other lengths outside the active slice. On the inputs used to evaluate this candidate, these answers agree with the final oracle because the candidate cannot form a query at a future occupied length.

If the candidate fails to give an injection from the earlier source vertices into the earlier target vertices, either layout with a no-hit label assignment suffices. The earlier outputs cannot have the new length or any later occupied length. Otherwise the earlier outputs exhaust the earlier target vertices, since the earlier slices have equal total sizes on the two sides. A successful global injection must then inject the new slice into its own target slice, where equal finite sizes make it a bijection. Choose a layout that defeats this bijection. A suitable assignment and layout can be found by finite exhaustive search, giving a computable stage sequence.

In the resulting F oracle a label belongs to the language for its side exactly when a port-0 query returns an endpoint. An edge query gives the two-copy bijection in either direction with no change in word length. Encode F as a language oracle O using queries for the presence bit and the bits of the port and label. The complete reply for an n-bit label takes O(n) bit queries of polynomial length, and a bit query can be simulated using F. This gives the claimed separation in the ordinary language-oracle model. The sequence of occupied lengths is computable and tends to infinity, so O is decidable. ∎

Question 4.38 for ordinary polynomial-time machines remains open. The second theorem covers candidate maps whose outputs may lie beyond adjacent vertices of the witness graph. Its use of integer flow extends the obstruction from choosing alternate edges to routing arbitrary bounded-distance pairs.

## Verification and context

These are informal proofs. The accompanying finite checker exercises the layouts, parity obstruction, and matching algorithm on exact finite examples. The adaptive-label estimate and diagonalization in the proof establish the oracle statement.

Perfect matching on undirected even cycles has been studied as a global problem in the deterministic LOCAL model. That model provides local neighborhoods, while the oracle in Theorem 2 also permits arbitrary queries to string labels. [Ghaffari, Kuhn, and Maus, *On the Complexity of Local Distributed Graph Problems*](https://arxiv.org/abs/1611.02663), [Fischer, *Locality of Distributed Graph Problems*](https://deepblue.lib.umich.edu/handle/2027.42/149872)
