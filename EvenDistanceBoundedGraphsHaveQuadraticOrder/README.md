# Graffiti.pc Conjecture 189: graphs with few vertices at even distance have quadratic order

Status: written proof, audited once; not peer-reviewed.

## Summary

Conjecture 189 of Graffiti.pc (in DeLaViña's list *Written on the Wall II*) asserts that a connected graph on $n\ge 2$ vertices in which every vertex has at most $d_2+1$ vertices at even distance from it (itself included), where $d_2$ is the second smallest degree, has a Hamiltonian path. We prove that such graphs have at most $(d_2+1)^2$ vertices, with a refinement in terms of the non-edges inside the neighbourhood of a vertex of degree $d_2$, and at most $(d_2+1)^2-1$ vertices when $d_2\ge 2$. Hence the conjecture is a finite problem for each fixed $d_2$. We also record local lemmas (an eccentricity bound, a degree Lipschitz property, and the edge identity) and settle the case $d_2=1$ directly. The conjecture itself remains open.

Proofs: [Graphs with few vertices at even distance: structural lemmas and an order bound](Proof.md).

## Results

| Result | Statement | Where | Status |
|---|---|---|---|
| Lemma 1 | $\operatorname{ecc}(v)\le 2E(v)-1\le 2d_2+1$ | Proof, §2 | elementary |
| Lemma 2 | for an edge $uv$: $E(u)+E(v)=|S_{\ne}|+2|S_=^{\mathrm{ev}}|$; for a bridge, $n=E(u)+E(v)$ | Proof, §2 | known (Easwar–Johari) |
| Corollary 3 | bridges or bipartiteness force $n\le 2d_2+2$ | Proof, §2 | elementary |
| Lemma 4 | every edge $ay$ has $\deg a\ge\deg y-d_2$; $G[N(y)]$ has minimum degree $\ge\deg y-1-d_2$ | Proof, §2 | new |
| Theorem 5 | $n\le (d_2+1)^2-2\,\bar e(G[N(v)])$ for any vertex $v$ of degree $d_2$ | Proof, §3 | new |
| Corollary 6 | for fixed $d_2$ the conjecture is a finite problem | Proof, §3 | new |
| Corollary 7 | the conjecture holds when $d_2=1$ | Proof, §3 | also follows from Easwar–Johari |
| Proposition 8 | $n\le (d_2+1)^2-1$ when $d_2\ge 2$ | Proof, §3 | new |

## What is new and what is known

* R. Easwar and S. Johari (arXiv:2609.11719, unrefereed) prove that a graph satisfying the hypothesis is traceable if its diameter is at most $2$, or $n\le 2d_2+2$, or $n=2d_2+3$ and it is $2$-connected, or it is not $2$-connected. The edge identity (Lemma 2) appears there. Their results are not used in our proofs.
* The order bound (Theorem 5, Proposition 8) and the degree Lipschitz property (Lemma 4) are, to our knowledge, new. Combined with the results of Easwar–Johari, a counterexample would be $2$-connected, non-bipartite, bridgeless, of diameter between $3$ and $2d_2+1$, with $2d_2+4\le n\le (d_2+1)^2-1$.
* The *Written on the Wall II* list records the conjecture as open, with submitted work pending review.

## Open questions

* Is $n$ bounded by a linear function of $d_2$ for graphs satisfying the hypothesis? Such a bound, combined with long-cycle theorems for $2$-connected graphs of large minimum degree, would settle many cases.
* Does the hypothesis imply $c(G-S)\le |S|+1$ for every vertex set $S$ (the standard necessary condition for a Hamiltonian path)?
* The conjecture itself for $d_2\ge 2$.

## References

* E. DeLaViña, *Written on the Wall II* (conjectures of Graffiti.pc), Conjecture 189.
* R. Easwar, S. Johari, Conditions for traceability under a bound on the size of even-distance sets, arXiv:2609.11719.
