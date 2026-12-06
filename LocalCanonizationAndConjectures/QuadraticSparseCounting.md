# Exact witness counting with quadratic-size high-girth graphs

For every fixed \(D\), a 3-CNF with \(n\ge2\) variables and at most \(Dn\) clauses has a deterministic one-query encoding into exact independent-set counting on a simple bipartite graph \(Q\) of maximum degree three. Given an integer \(g\ge 3\) in unary, the graph has girth at least \(g\) and \(O_D(n(n+g))\) vertices. The decoder is a single remainder modulo a Fibonacci number. For \(g=O(n)\) the size is quadratic. This works on every formula regardless of its number of satisfying assignments.

An additional precision variant uses a parameter \(b\ge1\) and returns the number of witnesses modulo a known integer at least \(2^b\), using \(O_D(n(b+g))\) vertices. In particular, for any fixed \(K\), the exact count under the promise \(\#\mathrm{SAT}\le n^K\) is recoverable by one query on a graph with \(O_{D,K}(n\log n)\) vertices and girth \(\Omega(\log n)\).

## From clauses to a linear-size signed graph

Make a variable occurrence at every literal position. If a variable appears several times, link its occurrence copies by a path of binary equality constraints. If it appears zero times, give it a single free copy. Make one row for every clause, listing the acceptable assignments to its copied wires. Make one row for every equality, listing its two acceptable assignments. For each free copy make a unary row listing the two possibilities. Duplicate or tautological clauses cause no problem. An empty clause can be handled immediately by a constant zero-count decoder, or included as an empty row in the construction below.

Turn each row into a clique on its entries. Two entries of different rows are joined if they disagree on a wire common to their rows. Each wire appears in at most three rows, each of size at most eight, so the resulting simple conflict graph has bounded degree and \(O_D(n)\) vertices and edges. An independent set that intersects every row selects exactly one entry per row. Its entries agree wherever they share a wire, so it defines one satisfying assignment. Every satisfying assignment selects precisely one matching entry in each row. This is a bijection.

For each row add one private veto vertex of weight \(-1\), adjacent to every entry in that row. All other weights are one, and no veto vertices are adjacent. In the independence sum over the enlarged graph \(G\), first sum over veto states while fixing selected entry vertices. If a row is hit, its veto is forced out and gives factor 1. If a row is missed, its veto contributes \(1-1=0\). Therefore the signed independence sum of \(G\) is exactly the satisfying-assignment count. The number of edges and vertices remains \(O_D(n)\).

## A large modulus with a short period

Let \(F_0=0,F_1=1,F_{j+2}=F_{j+1}+F_j\). Set
\[
 A=\begin{pmatrix}1&1\\1&0\end{pmatrix},\qquad
 D(q)=\operatorname{diag}(1,q).
\]
Here \(A\) is the edge signature of an independent set, with rows and columns indexed by the ordinary endpoint bits. The path of \(\ell\) edges with internal weights \(w_1,\ldots,w_{\ell-1}\) has signature
\(A D(w_1) A\cdots D(w_{\ell-1}) A\), by summing over the internal states. All signatures exclude the weights at the endpoints.

Choose an even \(t\ge4\) with \(M=F_t>2^b\), using \(t=O(b+1)\). This is possible because \(F_{j+2}\ge2F_j\) for \(j\ge1\). Over the residue ring modulo \(M\), use
\[
 A^t=\begin{pmatrix}F_{t+1}&F_t\\F_t&F_{t-1}\end{pmatrix}
 \equiv F_{t-1}I .
\]
The determinant of \(A^t\) is one since \(t\) is even, so \(F_{t-1}^2\equiv1\pmod M\). In particular
\[
 A^p\equiv I,\qquad p=2t .
\]
The recurrence and identity \(A^p\equiv I\) give \(F_{p-1}\equiv 1\) and \(F_{p-2}\equiv-1\). All computation uses integers of polynomial bit length. In contrast, enumerating a period of a general modulus by searching residue states would have no polynomial bound in its binary size.

## A graph that evaluates the residue

Replace each vertex \(v\) of \(G\) by a fresh cycle of length \(\max(3,\deg_G(v)+1)\). Assign each incident edge a distinct port on the cycle, join corresponding ports by an external edge, and reserve another cycle site for the weight of \(v\). Give every other cycle site weight one. This gives a simple graph \(H\) with maximum degree three, and weighted sites are spare sites of degree two. There are \(O_D(n)\) sites and edges.

Let \(L\) be a positive multiple of \(p\) at least \(g\), chosen with \(L<g+p\) unless \(g<p\), in which case \(L=p\). Replace every cycle edge by an unweighted path of length \(L\), whose signature modulo \(M\) is \(I\). Replace every external edge by a path of length \(L+4\) with fresh internal vertices. Its first \(L\) internal sites are unweighted and its last three internal sites have weight \(-1\). Contraction gives effective signature
\[
 A^{L}(AD(-1))^3A\equiv-A,
\]
using the direct identity \((AD(-1))^3=-I\). The cycle paths enforce equality of all sites of each original vertex and the external paths enforce precisely the original independent-set interaction up to one sign per external edge. The signed independence sum of the resulting weighted graph is thus \((-1)^{|E(G)|}\#\mathrm{SAT}\) modulo \(M\).

At every site of weight \(-1\), attach a fresh unweighted pendant path on \(p-3\) vertices, and remove its weight. The number of new choices conditional on the site being off or on is \(F_{p-1}\) or \(F_{p-2}\), respectively. This follows from the elementary path count \(F_{k+2}\) on \(k\) vertices and the deletion of the first pendant vertex when the site is on. The two factors are \(1,-1\) modulo \(M\). Such sites had degree two, so the final degree bound remains three. If \(|E(G)|\) is odd, add a disjoint unweighted path on \(p-4\) vertices, which multiplies the count by \(F_{p-2}\equiv-1\). This absorbs the global sign without affecting any graph restrictions.

The old sites can all receive the same bipartition color because all replacement paths have even length. The pendant paths extend this coloring and create no cycle. Every simple cycle traverses entire replacement paths, and contracting them gives a cycle in \(H\). Thus there is no cycle of length less than \(g\). The \(O_D(n)\) cycle or external edges each contribute \(O(g+b)\) vertices, with just three negative sites per external edge regardless of its length. At most \(O_D(n)\) tails of length \(O(b)\) are added. The graph size is \(O_D(n(g+b))\) and its exact count satisfies
\[
 \#\operatorname{IS}(Q)\equiv \#\operatorname{SAT}\pmod{F_t}.
\]
Take \(b=n\) to recover the exact number on every input. For the polynomial-count promise, use \(b=\max(1,\lceil K\log_2 n\rceil)\).

Choosing \(g=n\) proves the promised logarithmic-girth restriction for threshold queries after changing finitely many small cases or adjusting the absolute constant. Binary search with a threshold oracle for that graph class can recover the exact count using \(O_D(n^2)\) threshold comparisons. This is a polynomial-time Turing reduction, with the same graph at every comparison. A single numerical threshold comparison would require a further order-preserving construction.

## Scope of the size bound

Within a local gadget architecture there is a straightforward reason for the cost of the large modulus. For a gadget whose conditioned positive count is a nonzero multiple of \(M\), if it uses \(k\) binary internal vertices then \(2^k\ge M\). For example, any unweighted gadget that implements equality modulo \(M\) with distinct nonadjacent ports necessarily has positive count on a nonequal port pair: setting all internal bits to zero is one valid independent set. For this to vanish modulo \(M\) requires at least \(\log_2 M\) internal vertices. A representation using linearly many disjoint gadgets of that kind and one modulus \(M>2^n\) therefore has quadratic size. The above construction attains that order with such local equality gadgets. This argument leaves open architectures that obtain the exact count with a different decoder or use shared global cancellation, including the unrestricted near-linear conjecture.

For the context of counting in bounded-degree graphs and Fibonacci path methods, see [Catherine Greenhill, The complexity of counting colourings and independent sets in sparse graphs and hypergraphs](https://web.maths.unsw.edu.au/~csg/papers/complexity.pdf).
