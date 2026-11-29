# A matching recurrence for the edge chromatic polynomial

For a finite graph $G$, let $c_G(q)$ be the number of proper edge colorings with $q$ specified colors. A color class is a matching. If $G-M$ means that the edges of a matching $M$ are deleted, then
\[
c_G(q+1)=\sum_{M\subseteq E(G)\ \mathrm{matching}}c_{G-M}(q).
\]
This is a recurrence directly on edge-deleted graphs.

To prove it, choose one distinguished color among $q+1$ colors. Its color class $M$ is a matching, possibly empty. Restricting to the remaining edges gives a proper coloring of $G-M$ with the other $q$ colors. Conversely, extend any such coloring by assigning the distinguished color to exactly the edges of $M$. Since these edges form a matching and no remaining edge has that color, the extension is proper. These operations are inverse.

The initial values are $c_G(0)=1$ for a graph with no edges and $0$ otherwise. The recurrence and these initial values recursively compute $c_G(q)$ for all $q$. It also gives the polynomial identity
\[
\chi'_G(x+1)=\sum_{M\subseteq E(G)\ \mathrm{matching}}\chi'_{G-M}(x)
\]
because both sides agree at every nonnegative integer. Here $\chi'_G$ denotes the polynomial counting proper edge colorings.

If $G$ has at least one edge, fix an edge $e$. Permuting the color names gives the same number of proper colorings for each possible color of $e$. Restricting to the case where $e$ carries the distinguished color yields the further polynomial recurrence
\[
\chi'_G(x+1)
=(x+1)\sum_{\substack{M\subseteq E(G)\ \mathrm{matching}\\e\in M}}\chi'_{G-M}(x).
\]
Each graph on the right has fewer edges than $G$, so this form permits symbolic recursion on the number of edges with $\chi'_G(x)=1$ for an edgeless graph.

The question is [MathOverflow 218487](https://mathoverflow.net/questions/218487/computing-the-edge-chromatic-polynomial-of-a-graph), asked by Alireza Abdollahi. The argument uses the matching color classes of $G$ directly.

The recurrence is also a specialization of Tutte's chromatic convolution at a palette of size one on the line graph. The direct edge-color proof here works with the graph's matchings. See Theorem 30 of Ellis-Monaghan and Merino, https://arxiv.org/abs/0803.3079.
