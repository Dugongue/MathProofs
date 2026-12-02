# One-coefficient counting reductions to biclique homomorphism indistinguishability

**Theorem.** Homomorphism indistinguishability over all bicliques is \(\mathsf C_{=}\mathsf P\)-complete under deterministic polynomial-time many-one reductions. Hardness holds for connected simple bipartite targets of diameter at most eight. The reduction gives the two targets the same side sizes and makes their oriented biclique subset counts differ, if at all, in exactly one bidegree.

This is a written proof using a parity construction. The full complexity classification also follows from an independent interpolation proof on MathProofs main. The present reduction obtains the connected-target and single-bidegree properties directly. The parity bits use the Cai–Fürer–Immerman construction, including the equality of endpoint bits across each base edge. [Curticapean et al., Section 7](https://arxiv.org/html/2608.13382v1#S7) · [Independent interpolation proof](https://github.com/Dugongue/MathProofs/blob/e964bfdbbc266a9d773335d9af9dbb460bdb4c31/IsomorphismCountingQuestions/Biclique.md) · [Cai–Fürer–Immerman](https://doi.org/10.1007/BF01305232) · [Curticapean, Count on CFI graphs](https://doi.org/10.1137/1.9781611977912.74)

## 1. Parity distinguishes full support

Let \(\Gamma\) be a connected simple bipartite graph of positive minimum degree, with sides \(L_0,R_0\). At each \(v\) specify a finite set \(D_v\) of local states. For each incident edge \(e\) give a map \(p_{v,e}\) into a set of labels shared by the two endpoints. Assume the maps at each vertex jointly distinguish the states in \(D_v\). Let \(N(D)\) count choices of one state \(d_v\in D_v\) at every vertex with \(p_{u,e}(d_u)=p_{v,e}(d_v)\) on every edge \(e=uv\).

Fix \(w\in V(\Gamma)\). For \(\epsilon\in\{0,1\}\), build a simple bipartite graph \(G_\epsilon\) whose fiber over \(v\) has one vertex \((v,d,a)\) for each \(d\in D_v\) and vector \(a\in\mathbb F_2^{E_\Gamma(v)}\) with
\[
\sum_{e\in E_\Gamma(v)} a_e=\epsilon\,\mathbf 1_{v=w}.
\]
Its bipartition comes from \(L_0,R_0\). Join every pair of vertices over nonadjacent opposite base vertices. Over a base edge \(e=uv\), join \((u,d,a)\) to \((v,d',a')\) exactly when \(p_{u,e}(d)=p_{v,e}(d')\) and \(a_e=a'_e\).

For a bipartite host with specified sides, let \(C_G(x,y)\) count all pairs of subsets of the two sides joined completely across, weighted by \(x^{|S|}y^{|T|}\). Empty subsets are permitted. Then
\[
C_{G_0}(x,y)-C_{G_1}(x,y)
=2^{\,|E(\Gamma)|-|V(\Gamma)|+1}N(D)x^{|L_0|}y^{|R_0|}. \tag{1}
\]

To prove (1), fix the support of a subset pair, meaning the set of base vertices whose fibers it meets. If \(w\) is missing, the selected vertices have the same allowed labels for the two parities. If \(w\) is present and a vertex \(z\) is missing, take a simple path in \(\Gamma\) from \(w\) to \(z\). Toggle the bit at each endpoint of each path edge in every selected lift vertex over that endpoint. Each internal path vertex has two bits toggled, which leaves its parity fixed. The toggle changes the parity at \(w\), and \(z\) has no selected vertices. Every base edge between selected fibers has either both equality bits toggled or neither. State labels stay fixed. The toggle is an involution between the two sets of subset pairs with this support and these cardinalities.

For full support, a choice in each neighboring fiber fixes the bit on its shared edge and the value of its shared state label. The bits and all state projections together determine the entire vertex in a fiber. Hence each fiber contributes exactly one selected vertex. The states must form one of the \(N(D)\) compatible choices. The remaining choices are edge bits whose vertex sums equal the prescribed parity vector. Summing the vertex equations shows that the single nonzero parity is impossible. For zero parity, the bits outside any spanning tree can be chosen arbitrarily. The tree bits are then forced by the equations at successive leaves, and the last equation holds because the total parity is even. This gives the factor in (1).

## 2. A common bounded-degree incidence graph

Start from equality of numbers of satisfying assignments of two Boolean formulas \(\phi,\psi\) with clauses of width at most three. This problem is \(\mathsf C_{=}\mathsf P\)-hard. Every \(\mathsf C_{=}\mathsf P\) language is equality of two \(\#\mathsf P\) functions. Each function counts fixed-length certificates accepted by a polynomial-time predicate, with unused certificate bits fixed when necessary. Compile the predicate to a Boolean circuit with binary gates. Introduce one variable for every gate output and the width-at-most-three clauses for its truth table. Force the final output to be true. Each accepted input certificate has exactly one extension to the gate variables, giving the required parsimonious reductions.

Use a variable vertex on the left for each literal occurrence and a clause vertex on the right for each clause. The state at a variable vertex is its Boolean value. The state at a clause vertex is a tuple of Boolean values satisfying the clause, and an incident edge compares the appropriate tuple coordinate with the occurrence value. For each variable, use additional binary equality clauses between successive copies of that variable in occurrence order. The equality constraints make this transformation parsimonious. An unused declared variable becomes a variable vertex with an adjacent unary clause allowing either Boolean value. Every variable vertex is incident to a constraint that records its value, and every constraint's states are distinguished by their projections to its neighbors. The degree is at most three, and there are at most eight states at each vertex.

Take the disjoint union of these incidence graphs for \(\phi,\psi\). Add a chain of neutral left–right pairs, with at least two pairs and at least one pair per connected component. Within each pair put an edge and join the right vertex of each pair to the left vertex of the next. Join one vertex of each old component to the opposite-side vertex of its own pair. The new vertices have singleton state sets. Every new edge has constant projections at both ends. This gives one connected simple bipartite graph \(\Gamma\) of positive minimum degree and maximum degree at most four, with each side of size at least two. The added edges preserve the property that the joint projections distinguish states.

Use this same \(\Gamma\) for two sets of state domains. For the first, keep \(\phi\)'s domains and let each vertex on the \(\psi\) portion have the single all-zero state, disregarding \(\psi\)'s clauses. All edge projections are as before, so the number of compatible choices is \(\#\mathrm{SAT}(\phi)\). For the second, activate \(\psi\) and fix the \(\phi\) portion to all-zero states. Its count is \(\#\mathrm{SAT}(\psi)\). Let \(G^\phi_0,G^\phi_1,G^\psi_0,G^\psi_1\) be the resulting four targets from (1). Each has at most \(8\cdot 2^3=64\) vertices above each base vertex. The even and odd targets for each active formula have the same number of vertices on each side, since the base vertices have positive degree.

Define the two comparison graphs by
\[
H_+=G^\phi_0\sqcup G^\psi_1,\qquad
H_-=G^\phi_1\sqcup G^\psi_0.
\]
They have equal respective side sizes. Any subset pair with both sides nonempty that is complete across in a disjoint union must lie in one summand. The coefficients with an empty side depend only on the side sizes. Writing \(\ell=|L_0|\), \(r=|R_0|\), and \(d=|E(\Gamma)|-|V(\Gamma)|+1\), equation (1) gives
\[
C_{H_+}-C_{H_-}
=2^d\bigl(\#\mathrm{SAT}(\phi)-\#\mathrm{SAT}(\psi)\bigr)x^\ell y^r. \tag{2}
\]
The reduction constructs the explicit simple graphs in polynomial time without calculating either model count.

## 3. Connected targets and homomorphisms

The stars in \(H_+,H_-\) already have equal oriented subset counts by (2), since \(\ell,r\ge2\). In each part this implies equality of degree multisets. For example the coefficient of \(xy^j\) is the sum of \(\binom{\deg u}{j}\) over the left vertices \(u\), including \(j=0\) for the known part size. Inversion of this triangular binomial matrix recovers the degree multiplicities.

For each comparison graph, attach a new common hub in the left part. For each original vertex, put a path from it to the hub with private internal vertices, of length four for an original left vertex and length three for an original right vertex. The augmented graphs are connected and bipartite, and every vertex lies within distance four of the hub. Every original degree increases by one, all internal vertices have degree two, and the hub degree is the original graph order. New part sizes and degree distributions therefore agree. Every cycle using a new edge uses two full hub paths, so no new edge lies in a \(4\)-cycle. A complete bipartite pair with both side sizes at least two has every edge in a \(4\)-cycle, so such pairs stay entirely in the original graph. The full difference in (2) is consequently unchanged.

In a bipartite graph \(H\) with specified sides, a homomorphism from \(K_{u,v}\) with \(u,v>0\) has one of two orientations. The target images of the two source sides form a complete bipartite subset pair. If \(c_{ij}\) is the coefficient of \(x^iy^j\) in \(C_H\) and \(S(a,b)\) counts surjections from a labeled \(a\)-set onto a fixed \(b\)-set, then
\[
\operatorname{hom}(K_{u,v},H)
=\sum_{i,j>0}c_{ij}\bigl(S(u,i)S(v,j)+S(v,i)S(u,j)\bigr).
\]
This identity uses no side information in the test. A zero gap in (2) gives equal homomorphism counts, including edgeless tests because the graph orders agree. A nonzero gap gives a difference at \(K_{\ell,r}\), because its weight for the displayed monomial is positive. In fact the weight there is \(\ell!\,r!\) if \(\ell\ne r\) and twice that if \(\ell=r\). Forgetting the sides thus gives a deterministic polynomial-time many-one reduction to equivalence of uncolored connected bipartite graphs.

## 4. Membership and a cograph consequence

For arbitrary finite simple input graphs \(G,H\), let \(n=\max(|V(G)|,|V(H)|)\). Consider the order and the counts of injective homomorphisms from labeled \(K_{i,j}\) for \(i,j\ge1\) with \(i+j\le n\). Positive-sided biclique homomorphisms can identify vertices only within each source side. Grouping them by the partitions of the source sides into their fibers expresses all homomorphism counts in terms of the listed injective counts. This transformation has diagonal \(1\) when indexed in increasing order of \(i+j\), so equality of the homomorphism counts also implies equality of those injective counts. Edgeless counts are determined by the order.

Every injective count on the list is a \(\#\mathsf P\) function because the image tuple has polynomial length and all inequalities and edges can be verified in polynomial time. The sum of the squares of all list-entry differences, including the order difference, is a GapP function by closure under subtraction, multiplication and polynomial sums. Its zero set is the desired indistinguishability problem. Together with the reduction this proves the stated completeness.

The reduction also gives \(\mathsf C_{=}\mathsf P\)-hardness for homomorphism indistinguishability over cographs, using the same connected bipartite targets. A connected bipartite cograph is a biclique, including the singleton. Otherwise a shortest path between nonadjacent vertices on opposite sides contains an induced \(P_4\). A nonbipartite connected cograph has no homomorphism into a bipartite target, and disconnected cograph counts multiply over connected components. Thus on these targets equivalence over bicliques and equivalence over cographs are identical. [Curticapean et al., Fact 7.2](https://arxiv.org/html/2608.13382v1#S7)

## 5. Sharp diameter threshold

For each of the graphs \(H_+,H_-\) in (2), add a new vertex to each side and join it to every opposite vertex, including the other new vertex. Each of the original complete subset pairs extends with either choice on each new vertex. The difference (2) is therefore multiplied by \((1+x)(1+y)\). The augmented graphs have diameter at most three. Any two vertices of the same side have a common neighbor, and an opposite-side pair can use the edge between the two new vertices. Both graph orders agree. At \(K_{\ell,r}\), terms of bidegree shifted from \((\ell,r)\) have zero weight in the homomorphism formula. Thus the same reduction establishes \(\mathsf C_{=}\mathsf P\)-hardness even on connected bipartite targets of diameter at most three with a vertex adjacent to the entire opposite side on each side.

For connected bipartite targets of diameter at most two, every opposite-side pair must be adjacent because its distance is odd. Such a graph is complete bipartite or a singleton. The order and edge count recover its two part sizes up to swapping from their sum and product, and hence decide equivalence in polynomial time. This gives the diameter transition from two to three.
