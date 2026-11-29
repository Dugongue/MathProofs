# A Boolean decision route through the first accepting layer

The target is uniform \(P\ne NP\). Directed Hamiltonicity supplies an NP-complete Boolean decision function and a direct connection to the formal Hamiltonian-cycle polynomial. This route does not need an algorithm for counting the cycles modulo a prime.

## First accepting layer

Let \(f\colon\{0,1\}^m\to\{0,1\}\) vanish at weights below \(d\). Over any field, write its multilinear extension as
\[
\widetilde f(X)=\sum_{a\in\{0,1\}^m}
f(a)\prod_{i\,:\,a_i=1}X_i\prod_{i\,:\,a_i=0}(1-X_i).
\]
For \(S\subseteq[m]\), the coefficient of \(\prod_{i\in S}X_i\) is
\[
\sum_{T\subseteq S}(-1)^{|S|-|T|}f(1_T).
\]
For \(|S|\le d\), every proper subset term vanishes. The coefficient is \(f(1_S)\). In particular, two functions agreeing at weights at most \(d\) have the same formal degree-\(d\) multilinear component. The last coefficient implication is checked in [Lean](WitnessLayer.lean).

Take the \(m=n(n-1)\) loopless directed edge indicators and let \(f\) decide Hamiltonian cycle existence. No graph with fewer than \(n\) edges contains a Hamiltonian cycle. Every graph with exactly \(n\) edges either contains none or has precisely the edge set of one cycle. Thus the degree-\(n\) part of \(\widetilde f\) is exactly \(\operatorname{HC}_n\), counting each cyclic edge set once, in every field. This statement also applies to any total Boolean computation correct on graphs with at most \(n\) edges, even if its other outputs are arbitrary. The same argument for bipartite perfect matching gives the permanent outside characteristic two as a hard formal component, even though perfect matching existence has a polynomial-time algorithm.

The preprint gives a degree-component lower bound \(L(n)=\exp\big(c(\log n)^2/(\log\log n)^2\big)\) for one absolute \(c>0\) and all sufficiently large \(n\). For a circuit computing the whole extension, this bound applies directly. Superpolynomial hardness of the component also follows from the exact-output theorem by homogeneous extraction at polynomial cost. The preprint reports a Lean formalization of eventual superpolynomial exact complexity. [OpenAI, Theorem 1.1 and Lean scope](https://github.com/openai/math/blob/3344da59991ed94f9ba711217b29c1d760badfa6/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/README.md)

The Boolean language of graphs consisting of exactly one directed Hamiltonian cycle has a deterministic logarithmic-space algorithm. Count the edges and use repeated scans to check that each vertex has precisely one outgoing edge. Follow successors from vertex zero, checking that the first return to it occurs after exactly \(n\) steps. This ensures that all \(n\) vertices belong to the same cycle. Thus the exact-layer polynomial phenomenon already occurs for a language in L, including over characteristic two.

There is also a ternary-grid control for the earlier permanent route. Start with the depth-three expression \(\prod_i\sum_j X_{ij}Z_j^2\) over \(\mathbb F_3\). In its reduced representative modulo \(Y^3-Y\) for each variable \(Y\), every positive even exponent on \(Z_j\) becomes two. The \(Z\)-homogeneous component of degree \(2n\) therefore selects exactly the bijections from rows to columns and equals \(\operatorname{per}_n(X)\prod_j Z_j^2\). Extracting that component and setting the \(Z_j\) to one would turn a small circuit for the reduced representative into a small circuit for the permanent. This is the ternary-grid version of Hrubeš's homogeneous-component extraction for Boolean multilinearization. [Hrubeš, §3](https://eccc.weizmann.ac.il/report/2015/067/)

## A compiler for block-oblivious branching programs

Consider a deterministic branching program with at most \(W\) states and \(k\ge1\) passes, each reading all \(m\ge1\) bits exactly once. Partition the variables into \(B\) nonempty blocks. Each pass visits the blocks consecutively, possibly in a different order, and reads the variables within a given block in a common order. State transitions may depend on both the location and the pass. One block recovers the model of repeated scans in one fixed variable order.

Form an undirected multigraph on the blocks by inserting one edge for every pair of consecutive blocks in every pass and one edge from the last block of each pass to the first block of the next pass. The edges are the width-\(W\) state wires between visits. A wire local to a single block is a loop and is handled inside its block tensor. Fix an ordering of the blocks and let \(h\) be the maximum number of inter-block wires crossing any cut of that order, counting multiplicity. Then the program's Boolean multilinear extension has an arithmetic circuit of size
\[
O\left(m W^{3k} + B W^{h+2k} + B W^k\right).
\]
The bound holds over any field.

For a fixed block, let \(T_{p,i}(a)\) be the \(W\times W\) zero-one transition matrix for bit \(i\) in pass \(p\), with padding if layers have fewer states. The tensor product of the transitions for a fixed bit value acts on the \(k\) visit states. Replace this factor by
\[
(1-X_i)\bigotimes_{p=1}^{k}T_{p,i}(0)
  +X_i\bigotimes_{p=1}^{k}T_{p,i}(1).
\]
Multiply over bits in the block's common order. This gives a \(W^k\times W^k\) matrix tensor, with one input and one output state port for each visit. Its matrix entries sum every assignment to the variables of the block with the correct product of Boolean interpolation weights. The cost of forming all block matrices is \(O(m W^{3k})\) by ordinary matrix multiplication.

The same construction with weight \(1\) for an input bit of value zero gives the ordinary generating polynomial \(\sum_S f(1_S)X^S\) at precisely the same cost. In this version each degree depends only on the Boolean values at that Hamming weight.

Contract the state ports according to the chronological path of the original program. The fixed start state and the acceptance indicator are unary boundary factors. The contraction is the multilinear extension because for any complete bit assignment there is exactly one trajectory from the start, and the boundary factor contributes its Boolean acceptance. One can also use weighted or nondeterministic transitions if the sum of their accepting path weights at each Boolean input equals the specified function. In that variant equality through weight \(n\) already suffices for the Hamiltonicity application.

Contracting loops and boundary factors within a block can be included in the stated \(O(B W^{h+2k}+B W^k)\) budget. To see the full contraction bound, process blocks in the chosen order, keeping a table on the state wires crossing the cut. The table starts with a scalar. To add a block, enumerate the previous cut's wire assignments and assignments to the new incident wires of the block. At most \(h+2k\) indices are assigned. Enforce equality on common ports, multiply by the block entry, and sum into the new cut table. Internal loops may be summed in this same enumeration. Multiplication and accumulation use a constant number of gates per assignment, with unary boundary weights handled by contraction with the start and acceptance vectors. The last table is the desired scalar.

For an exact directed Hamiltonicity program, or one correct only on graphs with exactly \(n\) edges, the preprint lower bound implies
\[
\log (m+B) +(3k+h+2)\log \max(W,2)
=\Omega\!\left(\frac{(\log n)^2}{(\log\log n)^2}\right).
\]
For a fixed number of aligned passes and polynomial width this gives a contradiction. For polynomial width in a general block schedule, the quantity \(k+h\) must be at least of order \(\log n/(\log\log n)^2\). The arithmetic compiler is a sufficient transfer for the stated programs. The Boolean lower bound uses the cited formal lower bound as its premise. Priority for this particular transfer remains provisional. [Oblivious branching program model](https://arxiv.org/abs/1511.07136)

The exact-layer conclusion admits a sparse error term. If a program disagrees with directed Hamiltonicity on at most \(e\) of the \(n\)-edge inputs, the generating polynomial's degree-\(n\) part is corrected by adding at most \(e\) signed monomials of degree \(n\). The correction costs \(O(ne)\) arithmetic gates. Consequently the compiler size plus \(O(ne)\) must reach the formal lower bound. In particular a family with compiled size \(o(L(n))\) cannot be repaired by corrections on only polynomially many exact-layer inputs.

## Relation to the separation target

If \(P=NP\), a polynomial-time decider for directed Hamiltonicity would exist. To obtain the contradiction by this method, its formal degree-\(n\) component would need a circuit below \(L(n)\). One exact sufficient way would be a branching program satisfying the compiler's size bound below \(L(n)\). A bounded-treewidth Boolean circuit is a different sufficient representation. The implication from \(P=NP\) to a suitable representation is open.
