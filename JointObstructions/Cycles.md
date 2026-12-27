# Cycle covers bound the missing Euler coefficients

Use the frame hypotheses of OpenAI, [Synthetic arithmetic cohomology I. Construction and Riemann–Roch](https://github.com/openai/math/blob/main/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf), December 25, 2026, Theorem 13.17. We need the auxiliary diagrams in its proof, beyond the concluding difference identity.

Fix the seams and their nonnull graph $G$ on $V$. Start at adjusted widths zero. At each axis choose one effective unary increment of mass $h_i$. For $B\subseteq V$ take the increments in $B$ and write $F(B)$ for the Euler length minus $\lambda$ times the weighted matching polynomial at the resulting widths. A matched edge contributes minus its energy and an unmatched vertex contributes its width. The samples here need not be ordinary section lengths.

**Theorem.** Write

$$
F(B)=\sum_{A\subseteq B}c_A,\qquad
c_A=\sum_{B\subseteq A}(-1)^{|A|-|B|}F(B).
$$

Then $c_A=0$ unless $G[V\setminus A]$ admits a spanning union of disjoint edges and simple cycles with at least one cycle of length at least three. For a graph with just one cycle $Z$, the number of candidate coefficients is exactly the number of matchings of $G-Z$, including the empty matching. For any number of pendant leaves attached directly to a single cycle only one candidate remains.

## Reduction to the active graph

Set $W=V\setminus A$. The mixed difference of the Euler term is the Euler length of the simultaneous unary slot on $A$ by the cone rule (13.3). In the proof on pp. 109–111 take inactive cut set $S=A$, initially with both paired sets empty. Its active graph is $G[W]$, its active widths are zero, and its rectangle normalization is $\lambda_A=\lambda\prod_{i\in A} h_i$. This uses the one-cut star normalization at each step, which does not require the remaining graph to be a forest. On the polynomial side only matchings missing $A$ and covering $W$ contribute. Thus we subtract exactly the perfect matching sum on $W$ with normalization $\lambda_A$ and signed edge weights.

If an independent active set $I$ has fewer neighbors $J$ than vertices, the slot has Euler length zero. Apply the proof of Lemma 11.25 in the active variables. Finite unary Čech comparison on the axes outside $I\cup J$ commutes with the fixed slots by taking finite cones in either order. In each term make the increased widths large enough to count every active vertex outside $J$ in upper inertia. This is possible because seams incident to $I$ within that set are null. Lower inertia counts $I$. The active numerical inertia bounds on p. 109 confine positive length to degrees at least $|I|$ and at most $|J|$. Finite totalization preserves vanishing of length by subquotients and extensions.

A leaf and its neighbor can be paired off at zero width even when the surviving graph has cycles. Move them to the two paired inactive sets in the cited proof. The shift reverses the Euler sign and the new normalization is the old one times the edge energy by the star calculation on p. 110. Previously removed leaves have no nonnull contact with later active vertices. On the polynomial side the same edge is forced with the same minus sign. If the process ends with the empty graph the discrepancy is zero by rectangle normalization.

## Which graphs survive?

Form a bipartite graph with left and right copies of $W$, joining $u_L$ to $v_R$ for every ordered adjacency. A perfect matching is a permutation following edges. Its cycles give exactly the covers in the statement if we also allow covers entirely by transpositions.

If there is no perfect matching, Hall gives $X$ with $|N(X)|<|X|$ in the original active graph, using unions of open neighborhoods. Then $I=X\setminus N(X)$ is independent and $N(I)\subseteq N(X)\setminus X$, so $|N(I)|<|I|$. Both terms vanish by the slot argument and absence of a perfect matching on the original vertices.

If all permitted permutations are products of transpositions there is exactly one when any exists. Indeed two different undirected perfect matchings have an alternating even cycle. Follow it cyclically and use the first matching elsewhere to contradict the assumption. A nonempty bipartite graph with a unique perfect matching has a left vertex of degree one. Otherwise from each left vertex follow a nonmatching edge and return along the matched edge. A directed cycle gives an alternating exchange. Thus the original graph has a leaf, and removing its forced pair preserves existence and uniqueness of the transposition cover. Apply the second reduction repeatedly. This proves the support claim.

In the unicyclic case the entire cycle must be retained and the other retained vertices must be covered by a matching in the forest $G-Z$. Distinct forest matchings have distinct endpoint sets since their symmetric difference otherwise contains a cycle. This proves the count.

## Reconstruction and sign

Sample just the candidate sets $A$ in increasing cardinality. Subtract already recovered coefficients of proper subsets from $F(A)$ to obtain $c_A$. This suffices for every corner. It is optimal for a model imposing only this support constraint, since fewer scalar evaluations leave a nontrivial kernel on the candidate coefficient space, even along the all-zero transcript of an adaptive strategy. No independence of actual arithmetic coefficients is asserted.

If $G[W]$ is bipartite and has a cycle cover as above, its two sides have equal size $q$. Active inertia counts one side in both bounds, leaving positive length only in degree $q$. Consequently

$$
(-1)^q c_A\ge -\lambda_A\sum_{M\text{ perfect on }W}\prod_{e\in M}E_e.
$$

For a cycle with pendant leaves, the discrepancy on this cube vanishes whenever any leaf is left at zero width. At the remaining corners it is independent of every cycle increment. The undetermined value can depend on the chosen leaf increments. These results do not decide the bare triangle constant.
