# Borel normal form and a block recursion for the row permanent

Status: informal, written proofs, not independently audited. The conjecture $b_n=2^{n-1}$ remains open; this is a reduction.

Let $P_n$ be the row permanent tensor with one Segre factor per row and $b_n$ its geometric Segre border rank.

| Result | Status |
|---|---|
| Block (Laplace-type) recursion of the subset matrix: $r\ge\operatorname{rank}B+\operatorname{rank}(C-DB^{-1}A)$ with $B,C$ the $(n-1)$-row contraction matrices; reproves the pole-order theorem by induction and isolates the doubling obstruction in $DB^{-1}A$ | proved |
| Borel normal form: in characteristic 2, and by mixed characteristic also characteristic 0, every border decomposition can be normalized so that all row vectors reduce to $e_1$, coordinate valuations increase with the label, and the flat limit scheme is Borel-fixed and supported at one point | proved |
| In normal form the slice defect is the dimension of a Borel submodule of $\Lambda^{n-|J|}V$, and vanishes iff one tensor (the top-label permanent on rows $J$) lies in the span of the limit scheme; one passing set of $n-3$ rows gives $r\ge2^{n-1}$ | proved |
| Liu's nonzerodivisor step cannot hold for limit kernels | proved |
| Doubling for all $n$ is equivalent to the conjecture; doubling with loss $c$ only gives $(1-c/32)2^{n-1}$ | proved |

Open: show that every Borel-fixed smoothable limit scheme of length $<2^{n-1}$ arising from $P_n$ passes the test on some set of $n-3$ rows. Intermediate target: degenerations by a single one-parameter torus.

See [Proof.md](Proof.md).
