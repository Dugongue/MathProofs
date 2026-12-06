# Treewidth lower bounds with arbitrary internal negations

Let \(H\) be a finite simple graph of maximum degree three with at least one edge. Define the graph DNF by
\[
 f_H(x)=\bigvee_{uv\in E(H)}x_ux_v.
\]
A circuit has fan-in two at AND and OR gates and may use arbitrary NOT gates. AND gates have disjoint syntactic input scopes. The two inputs to any OR cannot both be true under any assignment to their combined scope.

If the AND gates respect a common variable tree, every such circuit for \(f_H\) has size \(2^{\Omega(\operatorname{tw}(H))}\), even with arbitrary internal NOT gates. More generally, if a circuit of \(s\) gates has at most \(b\) AND gates that fail to respect a supplied variable tree, then
\[
 s+1\ \ge\ 2^{(\operatorname{tw}(H)+1)/(72(b+1))}.
\]
The variable tree may be chosen separately for each \(H\) and circuit. Subdivisions of \(H\) preserve the same lower bound in terms of the original graph's treewidth, since the original graph is a minor of its subdivision. In particular the result applies to bipartite even stretches. The estimates above concern the specified tree structure or a bounded deviation from it.

## An induced matching across a tree cut

A variable tree is a rooted binary tree with leaves labeled bijectively by the vertices of \(H\). A gate respects a tree split if there is some internal node whose two child subtrees contain its two input scopes, in one order or the other.

View the variable tree as unrooted with maximum degree three. Each of its edges partitions the leaves. Let \(m\) be the maximum number of graph edges crossing one of these cuts. Construct a tree decomposition of \(H\) on this tree. For every \(uv\in E(H)\), put \(u,v\) into every bag along the path between their two leaves. Also put each leaf label into its bag. The bags containing any vertex are a union of paths sharing its leaf, and each graph edge has both endpoints together in a bag, so this is a tree decomposition. At an internal tree node each passing graph edge is counted in the crossing families on at least two incident tree edges. Consequently there are at most \(3m/2\) graph-edge paths through the node, and its bag has size at most \(3m\). At a nonisolated leaf the bag has size at most \(2m\). At an isolated leaf its bag has size one. This proves
\[
 m\ge(\operatorname{tw}(H)+1)/3.
\]

Choose a tree edge attaining \(m\), and let \(X\) be its child subtree's leaves and \(Y\) the others. Greedily select a crossing edge, then discard every remaining crossing edge with an endpoint in the closed neighborhood of either selected endpoint. The graph has maximum degree three, so at most \(2(3+1)3=24\) crossing edges are deleted per choice. The selected edges are an induced matching of \(H\), including with respect to edges internal to \(X\) or \(Y\). Its size \(k\) satisfies \(k\ge m/24\).

## A field-independent rank bound

For a function of \(X\cup Y\) let its communication matrix have one row for each assignment to \(X\) and one column for each assignment to \(Y\). On the \(2k\) endpoints of the induced matching, with all other variables set to zero, the independence indicator \(1-f_H\) has matrix
\[
 \begin{pmatrix}1&1\\1&0\end{pmatrix}^{\otimes k}.
\]
The factor records the admissibility of one crossing edge's two endpoint bits. Its determinant is \(-1\), so the displayed matrix has rank \(2^k\) over every field. The rank of the matrix of \(1-f_H\) before restriction is at least as high.

We prove an upper bound for a circuit for either graph function by expanding its gate identities over any field. OR uses addition because the two Boolean child indicators are disjoint. AND uses multiplication, and NOT acts by \(z\mapsto 1-z\), also in characteristic two. Append an output negation if the circuit computes \(f_H\). This does not add any pure-\(X\) gate that can contribute to the bound: the graph has a crossing edge, so its function and complement depend on variables in both sides.

For the chosen cut, call an AND gate *exceptional across the cut* if its own scope meets both \(X\) and \(Y\) and both child scopes meet \(X\). Any AND gate respecting a variable-tree split is excluded from this definition. Indeed, a tree node lies below the chosen child subtree, lies outside it and is incomparable with it, or is a strict ancestor. In the first case the entire gate is pure-\(X\), in the second there is no \(X\) input, and in the third at most one input scope can meet \(X\). Let \(b_X\) be the number of exceptional AND gates across the cut. The stated \(b\) bounds \(b_X\).

Replace each nonconstant gate whose nonempty scope lies wholly in \(X\) by a formal variable \(U_i\), using a separate symbol for each such gate and each input literal with such a scope. Gates avoiding \(X\) can be treated as functions of \(Y\) only. The count \(s\) includes the input nodes. The circuit calculations now expand into monomials in at most \(s\) symbols \(U_i\), with coefficients depending only on \(Y\). This is a formal expansion for the proof, not an algorithm that needs to construct the monomials.

Consider the parse of one such monomial. Each sum chooses one summand, each NOT chooses a constant or its negated child, and each product chooses both factors. A repeated occurrence of the same \(X\)-dependent gate in such a parse would come from the two branches under some common AND ancestor, whose input scopes are disjoint. They cannot both contain that gate's nonempty \(X\) scope. Hence no exceptional gate or symbolic pure-\(X\) leaf can repeat. After pruning branches with no pure-\(X\) leaf, every remaining branching node was an exceptional gate across the cut. A rooted tree with at most \(b_X\) binary branch nodes has at most \(b_X+1\) leaves. Thus every monomial is square-free and uses at most \(b_X+1\) symbols.

There are at most \((s+1)^{b_X+1}\) such monomials, including the constant one. Substituting back the gate indicators evaluates each monomial as a function of \(X\) only. Multiplying by its coefficient, a function of \(Y\) only, contributes a matrix of rank at most one. Consequently the matrix of the output has rank at most \((s+1)^{b_X+1}\). Combining this with the induced-matching restriction gives the claimed bound and, more precisely, a cut-specific bound \(s+1\ge 2^{k/(b_X+1)}\) for any cut with an induced crossing matching of size \(k\).

## Relation to known structured compilation bounds

The variable-tree approach is related to known exponential compilation lower bounds for bounded-degree monotone DNFs and CNFs in structured negation normal form. The present argument uses arithmetic over a field and depends only on the placement of decomposable products, so NOT gates need no restriction. The cut-specific parameter explicitly allows some AND gates to violate the tree condition. The original conjecture for unrestricted circuits would require an additional argument when a size-efficient variable tree cannot be found. [Amarilli, Monet and Senellart, Connecting Width and Structure in Knowledge Compilation](https://arxiv.org/abs/1709.06188).
