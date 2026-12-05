# Conjectures for sparse counting and compilation

## 1. Treewidth controls arbitrary-negation compilation at bounded degree

There are constants \(c,C>0\) such that every simple graph \(H\) of maximum degree three satisfies
\[
\operatorname{size}_{\mathrm{d-D}}\left(\bigvee_{vw\in E(H)}X_vX_w\right)
\ge 2^{c\,\mathrm{tw}(H)} / (|V(H)|+1)^C .
\]
Here d-D permits arbitrary internal Boolean negation, and uses syntactically decomposable AND and semantically deterministic OR. In particular the bound would be exponential on explicit subcubic bipartite expander families and remain exponential in the number of original vertices after every polynomially long uniform even stretch. Stretching preserves the original graph as a minor and guarantees bipartiteness. A refutation would exhibit graph families whose treewidth grows faster than the log of the smallest such representation after accounting for the stated polynomial term.

An exponential lower bound is known for the related negation-normal DNNF representations of bounded-degree monotone graph CNFs. A single negation at the circuit root does preserve d-D size up to one gate. The proposed quantitative extension asks whether arbitrary internal negations still leave the obstruction in effect. A proof via the arithmetic transfer would suffice if it gives, for each family with large treewidth, a specialized independence enumerator with arithmetic size exponential in that treewidth under polynomial-cost coefficient extraction. [Classification of OBDD Size for Monotone 2-CNFs](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.IPEC.2021.25).

## 2. Near-linear size one-query count encoding for sparse formulas

For each fixed clause bound \(D\), there exist constants \(c>0\) and \(A>0\) and polynomial-time algorithms \(f,g\) such that for every 3-CNF \(\varphi\) with \(n\geq 2\) variables and at most \(Dn\) clauses, \(H=f(\varphi)\) is a simple bipartite graph of maximum degree three with at most \(O(n(\log n)^A)\) vertices, with no cycle shorter than \(c\log n\), and
\[
\#\operatorname{SAT}(\varphi)=g(\varphi,\#\operatorname{IS}(H)).
\]
The graph, count, and decoder are all in the ordinary bit model. The one-query theorem proves the same architecture with polynomial size. The quantitative problem is to retain all count information with only polylogarithmic overhead. Degree reduction itself can be made linear by first using a bounded-fanout circuit for \(\varphi\), or by bounded-occurrence variable copies with Boolean equality constraints. Uniform path stretch then incurs only logarithmic overhead. The polynomial blowup in the proved encoding occurs when large Fibonacci denominators are assigned across all vertices of a weight class. An exact count decoder with shorter tails, or a different compact encoding of the coefficient filters, would suffice.

## 3. One-query threshold reduction

There is a deterministic polynomial-time reduction from 3-SAT to the language of pairs \((H,T)\) such that \(H\) is simple, bipartite, subcubic, has no cycle shorter than \(c\log(|V(H)|+1)\) for an absolute \(c>0\), and \(\#\operatorname{IS}(H)\geq T\), with \(T\) in binary. The conjecture asks for a single count comparison and would give \(P=NP\) if this threshold problem were proved polynomial-time decidable. The proved metric reduction recovers residue information using the entire integer and provides no order-preserving comparison. One route to the conjecture is to control all lower-priority coefficients sufficiently that a single residue target becomes a most-significant comparison bit. A source instance accompanied by such a threshold and equivalence proof would give the conjecture directly.

