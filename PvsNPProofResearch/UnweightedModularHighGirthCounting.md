# Witness counting modulo a fixed integer using unweighted high-girth bipartite graphs

Let \(m\geq2\) be fixed. Given a Boolean circuit \(C\) and an integer \(h\geq0\), one can construct in time polynomial in \(|C|+h\) a simple bipartite graph \(Q\) of maximum degree three such that
\[
\#\{x:C(x)=1\}\equiv \#\operatorname{IS}(Q)\pmod m.
\]
Every cycle of \(Q\) has length at least \(3(6h+4)\). This gives a many-one reduction to testing whether the unweighted independent-set count is nonzero modulo \(m\), and proves completeness for the corresponding nonzero residue counting class on the indicated graph family. This includes parity. The construction works for composite \(m\) as well. Its dependence on \(m\) is polynomial if \(m\) is supplied in unary.

## Eliminating the cardinality condition

Take the Boolean circuit to have fan-in at most two and use one wire variable for each primary input and each gate output. For each circuit gate make a row listing the satisfying truth tuples on the gate's distinct incident wires. Add one unary row with both bit values for each primary input, including unused inputs, and one unary row pinning the output wire to one. Make one vertex per row entry. Join all distinct vertices in a row. Join vertices in different rows whenever their tuples assign different bits to a shared wire. An independent set meeting every row chooses exactly one entry from each, consistently determining all wire bits. Conversely, an accepting primary input determines all gate output wires and exactly one tuple per row, so independent sets meeting every row are in bijection with accepting primary inputs.

For each row add one private vertex adjacent to all entries in that row, and give this vertex weight \(-1\). Give every entry vertex weight one. Let \(G\) be the enlarged graph. In the independent-set sum, first fix the selected entry vertices. If the row is unrepresented, the summation over its private vertex contributes \(1-1=0\). If the row is represented, the private vertex is forced out and contributes one. The private vertices have no edges between them, so the complete weighted sum of \(G\) is exactly the accepting-input count over the integers.

## Replacing vertices and edges

Use coefficients in \(\mathbb Z/m\mathbb Z\). The ordinary compatibility relation for an independent-set edge is
\[
A=\begin{pmatrix}1&1\\1&0\end{pmatrix},
\qquad
D(w)=\operatorname{diag}(1,w).
\]
The matrix \(A\) is invertible. Choose an even multiple \(T\geq 4\) of its multiplicative order modulo \(m\). For example one can find the first return of the Fibonacci pair \((F_1,F_0)\) modulo \(m\) under \(A\), then multiply the return time by six. The update \((F_{i+1},F_i)\mapsto(F_{i+2},F_{i+1})\) is reversible, so the return time is at most \(m^2\). From the identity
\[
A^r=\begin{pmatrix}F_{r+1}&F_r\\F_r&F_{r-1}\end{pmatrix}\qquad(r\geq1)
\]
a return with \(F_{r+1}=1,F_r=0\) gives \(A^r=I\).

Replace each vertex \(v\) of \(G\) with a fresh simple cycle of \(\max(3,\deg(v)+1)\) old sites. Reserve separate sites for its incident edges. Use one other site for the weight of \(v\), and give all other sites weight one. For each original edge, join the reserved sites of its endpoints. Call the resulting simple graph \(H\). It has maximum degree three and every old site with weight \(-1\) has degree two, since it is a spare site and has no external edge.

Replace every cycle edge by an unweighted path of even length \(T(6h+4)\), with fresh internal vertices. The length is a multiple of \(T\), so summing the internal choices gives the signature \(A^{T(6h+4)}=I\). It forces equality of the two endpoint states in the weighted sum. Replace each external edge by a path of length \(6h+4\), with every new internal vertex of weight \(-1\). Its signature is
\[
(AD(-1))^{6h+3}A=-A
\]
since \((AD(-1))^3=-I\). This imposes the original hard-core edge interaction up to a factor \(-1\) independent of endpoint choices.

Sum first over all internal choices of the replacement paths. The equality interactions force all old sites of each vertex cycle to agree, and that common state receives the original vertex weight. The external sign factors multiply to \(\varepsilon=(-1)^{|E(G)|}\). Therefore the whole weighted sum modulo \(m\) equals \(\varepsilon\) times the accepting-input count. The same sign recovers the count in the reverse direction.

## Removing the negative weights

There are only weights \(1\) and \(-1\), and the vertices of weight \(-1\) all have degree two. At each such vertex append a fresh pendant path on \(k=T-3\geq1\) vertices and change the core vertex and all new vertices to weight one. The number of choices on the tail conditioned on core value zero is \(F_{k+2}\), and conditioned on core value one is \(F_{k+1}\). Because \(A^T=I\), the Fibonacci pair at \(T\) is \((1,0)\). The recurrence gives
\[
F_{T-1}=1,\qquad F_{T-2}=-1\pmod m.
\]
Thus the two tail contributions are exactly \(1,-1\) modulo \(m\), with no normalization factor. This step converts the weighted graph into an unweighted graph. If \(\varepsilon=-1\), add one disjoint unweighted path on \(T-4\) vertices. We can choose \(T\geq6\), and this path has \(F_{T-2}=-1\) independent sets modulo \(m\). The new component multiplies away the sign and completes \(Q\).

The old sites all lie on one side of a bipartition since every replacement path has even length. The pendant paths extend this bipartition and create no cycles. A simple cycle uses complete replacement paths and contracts to a cycle in the simple graph \(H\). Each replacement path has length at least \(6h+4\), giving the girth guarantee. The additional edits preserve the maximum degree three. The return time and graph size satisfy the claimed polynomial bounds.

For any predicate in the nonzero residue counting class, fix the main input into its polynomial-time verifier and apply the graph construction to the resulting Boolean circuit on witness bits. The residue is preserved, so it is nonzero on precisely the same inputs. Membership follows by taking one accepting branch for every independent set. The same reduction translates any specified residue \(r\) to the same target residue \(r\), if that residue is supplied as part of the query.

