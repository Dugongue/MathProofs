# Higher homotopy rank of sparse matrix sublevels

**Status:** Informal, for review. The hardness is a transfer of the published theorem of Čadek, Krčál, Matoušek, Vokřínek, and Wagner; no originality claim is made.

For a binary $a\times b$ matrix $C$, put $Y(C)=\{(p,q)\in\Delta_{a-1}\times\Delta_{b-1}:p^{\mathsf T}Cq=0\}$. Promise that $Y(C)$ is simply connected. For an integer $n\ge2$, let $h_n(C)=\operatorname{rank}_{\mathbb Z}\pi_n(Y(C))$, the rational rank of its $n$th homotopy group.

**Theorem.** Computing $h_n(C)$ is #P-hard when $n$ is encoded in unary, even on simply connected binary matrices with at most five zeros per column. For every fixed $n\ge2$ and fixed zero-sparsity bound $s$, however, $h_n(C)$ is computable in polynomial time under the same simple-connectivity promise.

**Proof.** For each column $j$ set $F_j=\{i:C_{ij}=0\}$, discard columns with $F_j=\varnothing$, and let $K(C)$ be the complex with facets among the nonempty $F_j$. The zero-cost sublevel has a good cover by $U_j=\{(p,q):q_j>0\}$. A nonempty intersection has common zero row and contracts by moving $q$ to the uniform distribution on its chosen columns, then $p$ to that row. The facet-simplex cover of $|K(C)|$ has the same nerve. Thus $Y(C)\simeq |K(C)|$, preserving all homotopy groups and simple connectivity.

[Čadek et al., Theorem 1.2](https://www.aemea.org/math/Extendability_continuous_maps_undecidable.pdf#page=5) prove #P-hardness of computing $\operatorname{rank}\pi_n(K)$ for simply connected *four-dimensional finite simplicial complexes* $K$, with $n$ in unary. Given such $K$, make a row for each vertex and a column for each facet $F$, setting $C_{vF}=0$ exactly when $v\in F$. Each facet has at most five vertices, so each column has at most five zeros. The construction is polynomial in the listed faces, and $K(C)=K$. The published hardness therefore transfers to $h_n(C)$.

For fixed $s$, the complex $K(C)$ has at most $b2^s$ faces and is constructible in polynomial time. The fixed-$n$ polynomial-time algorithm for $\pi_n$ of a simply connected finite simplicial complex, cited in [Čadek et al., Introduction](https://www.aemea.org/math/Extendability_continuous_maps_undecidable.pdf#page=3), applies to this explicit complex. Taking the rank yields $h_n(C)$ in polynomial time. ∎

**Scope.** The #P-hardness is for a unary variable homotopy degree, and the polynomial statement uses a fixed degree and a simple-connectivity promise. The source theorem proves hardness of an output number, not membership in #P for the matrix problem. This result concerns higher homotopy, whereas the fixed-sparsity Betti numbers are polynomial-time computable by boundary-matrix ranks.
