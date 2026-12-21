# Exact Max-Cut equivalence for query measures of sparse bipartite quadratics

**Status.** Self-contained informal reduction and exact-query lemma; no Lean kernel audit. The external hardness input is the classical NP-completeness of unweighted Simple Max-Cut, proved by [Garey, Johnson and Stockmeyer (1976)](https://www.sciencedirect.com/science/article/pii/0304397576900591). No claim of priority for this query-measure classification is made.

Let \(H=(V,F)\) be any connected unweighted simple graph on \(b\ge1\) vertices, and choose a root \(r\in V\). Build a connected bipartite graph \(G_H=(L\sqcup R,E)\) with \(R=V\), one left vertex adjacent to the two endpoints of each edge of \(H\), and one additional left vertex adjacent only to \(r\). Let \(B\in\mathbb F_2^{(|F|+1)\times b}\) be its biadjacency matrix. Every left vertex has degree at most two, the bipartite graph has no 4-cycle, and \(B\) has full column rank. For the quadratic Boolean function
\[
q_H(x_L,x_R)=x_L^\mathsf T Bx_R
\]
with no linear term,
\[
s(q_H)=D(q_H)=C(q_H)=bs(q_H)=b+1+\operatorname{MaxCut}(H).
\]
Thus the exact Max-Cut value is recovered by subtracting \(b+1\) from any of these four query measures.

## Full column rank and exact query formula

The edge rows of \(B\) form the binary incidence matrix of \(H\). A vector in its kernel assigns the same bit to the endpoints of every edge; since \(H\) is connected, its kernel is the all-ones line. The additional singleton row \(e_r\) excludes that vector, so \(B\) has column rank \(b\). The graph \(G_H\) is connected because the edge rows link the right vertices along the connected graph \(H\), and the singleton row is attached at \(r\). It has no 4-cycle: two distinct edge-row vertices cannot share both right neighbors because \(H\) is simple, and the singleton row has only one neighbor.

For any full-column-rank bipartite biadjacency \(B\) with \(b\) columns, let \(W(B)=\max_z\operatorname{wt}(Bz)\). Querying all \(b\) right variables first leaves a linear parity on the left with coefficient vector \(Bz\), giving \(D(q_B)\le b+W(B)\). At input \((x_L,z)\), the sensitive-singleton vectors are \(Bz\) on the left and \(B^\mathsf T x_L\) on the right. Since the two halves depend on independent input vectors, the maximum sensitivity is \(s(q_B)=W(B)+W(B^\mathsf T)\). Full column rank makes \(B^\mathsf T\) surjective, hence \(W(B^\mathsf T)=b\). Therefore \(s(q_B)=b+W(B)\), and the universal inequalities \(s\le bs\le C\le D\) close the chain:
\[
s(q_B)=D(q_B)=C(q_B)=bs(q_B)=b+W(B).
\]

## Identification with Max-Cut

For an assignment \(z\in\mathbb F_2^V\), each edge row of \(Bz\) is one exactly when its endpoints lie on opposite sides of the cut specified by \(z\). The final singleton row equals \(z_r\). Hence
\[
\operatorname{wt}(Bz)=\operatorname{cut}_H(z)+z_r.
\]
The assignments \(z\) and \(z+\mathbf1\) define the same cut and have opposite values at \(r\). Every cut therefore has an orientation with \(z_r=1\), so
\[
W(B)=1+\operatorname{MaxCut}(H).
\]
Combining this with the exact-query formula proves the displayed equality.


The graph \(G_H\) has \(b+|F|+1\) input variables. Consequently its exact query saving is
\[
|V(G_H)|-D(q_H)=|F|-\operatorname{MaxCut}(H),
\]
the minimum number of edges that must be deleted from \(H\) to make it bipartite. Indeed a maximum cut retains that many crossing edges, and any bipartite subgraph has a two-coloring whose retained edges all cross. In particular, \(q_H\) is evasive exactly when \(H\) is bipartite, a polynomial-time special case inside the NP-hard exact-depth family.

## Complexity consequences

For each \(M\in\{s,D,C,bs\}\), deciding \(M(q_B)\ge T\) from an explicit connected bipartite graph with full-column-rank biadjacency, no linear term, and maximum left degree two, and no 4-cycle is NP-complete. Membership in NP follows from the formula \(M=b+\max_z\operatorname{wt}(Bz)\): a vector \(z\) is a polynomially checkable witness, and full column rank is checkable by elimination. For hardness, map a connected Simple Max-Cut instance \((H,K)\) to \(G_H\) and \(T=b+K+1\). Then \(M(q_H)\ge T\) exactly when \(\operatorname{MaxCut}(H)\ge K\).

Connected Simple Max-Cut remains NP-complete: connect the components of an arbitrary instance by a tree of new bridges and raise its cut target by the number of bridges. Flipping the bit assignments componentwise can make every new bridge cross without changing any original cut edge, so the optimum increases by exactly that number.

On the same restricted graph class, deciding \(M(q_B)\le T\) is coNP-complete. Its complement has a witness \(z\) with \(b+\operatorname{wt}(Bz)\ge T+1\). For coNP-hardness, the complement of \((H,K)\) maps to \(G_H\) with \(T=b+K\); then \(M(q_H)\le T\) exactly when \(\operatorname{MaxCut}(H)\le K-1\). The integer shift is explicit.

This classifies the complexity of **determining the query measure from the graph**. Evaluating a fixed quadratic polynomial at a supplied bit string remains straightforward.
