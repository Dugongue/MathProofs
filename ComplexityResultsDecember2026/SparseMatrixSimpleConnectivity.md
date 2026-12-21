# Exact sparsity threshold for simple connectivity of matrix sublevels

**Status:** Informal, for review. This transfers the classical undecidability of trivial fundamental group in dimension two; no novelty claim is made.

For a binary matrix $C\in\{0,1\}^{a\times b}$, let
$Y(C)=\{(p,q)\in\Delta_{a-1}\times\Delta_{b-1}:p^{\mathsf T}Cq=0\}$.
Call $C$ *column-$s$-sparse in zeros* if each column has at most $s$ zeros. Use the standard meaning of *simply connected*: nonempty, path connected, and with trivial fundamental group.

**Theorem.** Deciding simple connectivity of $Y(C)$ is polynomial-time for column-$s$-sparse matrices with $s\le2$, and undecidable for every fixed $s\ge3$. In particular, the undecidability holds when every column has at most three zero entries, while all finite-field Betti numbers remain polynomial-time computable for that same class.

**Proof.** Discard each all-ones column, which cannot have positive $q$-mass in $Y(C)$. If no columns remain, $Y(C)$ is empty and the answer is negative. For each remaining column $j$ let $F_j=\{i:C_{ij}=0\}$ and set $K(C)=\{S\subseteq F_j\text{ for some }j\}$. The open cover $U_j=\{(p,q)\in Y(C):q_j>0\}$ has intersections indexed by $J$ that are nonempty exactly when $\bigcap_{j\in J}F_j\ne\varnothing$. A nonempty intersection contracts: keeping $p$ fixed, linearly move $q$ to the uniform distribution on $J$; then, keeping $q$ fixed, linearly move $p$ to any common zero row. The facet-simplex cover of $|K(C)|$ has the same nerve and contractible intersections. The nerve theorem therefore yields $Y(C)\simeq |K(C)|$.

If $s\le2$, $K(C)$ is a graph (possibly discrete). It is simply connected exactly when it is a tree, including the one-vertex tree. The graph is constructible in polynomial time from $C$, and tree recognition is polynomial.

If $s=3$, take a finite connected two-dimensional simplicial complex $K$ given by its triangles, edges, and isolated vertices. Make one row per vertex and one column per facet $F$, with $C_{vF}=0$ iff $v\in F$. Every column has at most three zeros and $K(C)=K$. The construction is linear in the facet-list incidence size. The classical Adyan–Rabin theorem, via finite presentation complexes and triangulation, makes simple connectivity of finite connected two-dimensional simplicial complexes undecidable; [Čadek et al., *Extendability of Continuous Maps Is Undecidable*, Introduction](https://www.aemea.org/math/Extendability_continuous_maps_undecidable.pdf#page=2) explicitly records the two-dimensional simplicial-complex form. Thus a matrix decider at $s=3$ would contradict that theorem. The same inputs meet every bound $s\ge3$. ∎

**Separation from contractibility.** The analogous contractibility problem at $s=3$ remains open: trivial $\pi_1$ alone does not decide contractibility of a two-dimensional complex. By contrast, the theorem above gives the exact simple-connectivity threshold. For fixed $s$, all Betti numbers are still polynomial-time computable by enumerating the at most $b2^s$ faces of $K(C)$ and taking boundary-matrix ranks. Thus homology and simple connectivity have different computability behavior already at $s=3$.
