# Sparse zero-cost matrices and the contractibility frontier

**Status:** Informal, for review. The equivalence below transfers known computability results; it does not settle the open two- or three-dimensional contractibility problems.

For fixed $s\ge1$, let $\mathrm{MATRIX\mbox{-}CONTRACT}_s$ ask whether $Y(C)=\{(p,q)\in\Delta_{a-1}\times\Delta_{b-1}:p^{\mathsf T}Cq=0\}$ is contractible, on binary matrices with at most $s$ zero entries per column. Let $\mathrm{COMPLEX\mbox{-}CONTRACT}_{s-1}$ ask contractibility of finite simplicial complexes of dimension at most $s-1$, given by facets.

**Theorem.** For every fixed $s$, these problems are polynomial-time many-one equivalent. The matrix problem is polynomial-time decidable for $s\le2$ and undecidable for $s\ge5$. At $s=3,4$ it is equivalent to the respective open contractibility questions for finite two- and three-dimensional complexes.

**Proof.** Given $C$, discard columns with no zero entries: such columns cannot receive positive mass in a zero-cost pair. If every column is discarded, $Y(C)$ is empty and the instance is immediately negative; map it to two isolated vertices, a noncontractible complex of dimension zero. Otherwise let $F_j$ be the set of zero rows in a remaining column, and let $K(C)$ consist of all subsets of the $F_j$. It has dimension at most $s-1$ and at most $b2^s$ listed faces. The cover $U_j=\{(p,q)\in Y(C):q_j>0\}$ is a good open cover. An intersection indexed by $J$ is nonempty exactly when $\bigcap_{j\in J}F_j\ne\varnothing$; when nonempty, contract it by moving $q$ to the uniform law on $J$ and then $p$ to a vertex in that intersection. Its nerve is the facet nerve of $K(C)$. The facet simplices form a good cover of $|K(C)|$ with the same nerve. Thus $Y(C)\simeq|K(C)|$.

Conversely, for a nonempty complex $K$ of dimension at most $s-1$, make one column per facet $F$ and put $C_{vF}=0$ exactly when $v\in F$. Each column has at most $s$ zeros, the construction is polynomial in the facet-list length, and $K(C)=K$. Thus contractibility is preserved both ways.

For $s\le2$, $K(C)$ is a graph, contractible exactly when it is a tree; connectivity and acyclicity are polynomial-time tests. Tancer's [Appendix A](https://arxiv.org/pdf/1211.6254#page=20) states Novikov's undecidability for complexes of dimension at most five and explains the reduction to dimension four, giving undecidability for $s\ge5$. The same appendix identifies decidability for complexes of dimension at most two or three as open. ∎

**Scope.** The $s=3,4$ cases remain open by exact equivalence with the corresponding topological questions. The matrix's numerical minimum is easy to compute and unrelated to this homotopy decision.

For $s=3$ there is a polynomial-time sufficient test: construct the two-dimensional $K(C)$ and repeatedly remove a free face together with its unique coface. If the process reaches one vertex, then $K(C)$ and hence $Y(C)$ are contractible. Deciding whether a two-dimensional complex is collapsible is polynomial-time; see [Tancer, Section 1](https://arxiv.org/pdf/1211.6254#page=2). The test is incomplete because contractible complexes need not be collapsible, so it does not decide the open $s=3$ case.

Tancer's appendix identifies the two-dimensional contractibility problem with triviality of finite balanced group presentations after the standard homology reduction. Thus the missing capability at $s=3$ is a decision procedure for that group-presentation problem, not numerical optimization of the matrix cost. The matrix encoding preserves the obstacle exactly.
