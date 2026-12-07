# Hilbert's tenth problem for entire functions in two variables is Σ¹₁-complete

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.**

A standalone paper with full proofs. Main results:

* **Theorem A.** Solvability of polynomial systems over $\mathbb Z[z_1,z_2,e^{2\pi iz_1},e^{2\pi iz_2}]$ in the ring of entire functions on $\mathbb C^2$ is $\Sigma^1_1$-complete.
* **Theorem B.** The same for entire functions on $\mathbb C_p^2$ with constants $z_j$, $s(z_j)$, $s(z)=\prod_{n\ge0}(1-p^nz)$, every prime $p$.
* **Corollary C.** Not hyperarithmetical; complements $\Pi^1_1$-complete; some solvable systems have no hyperarithmetical solution; every solvable system has a solution computable from Kleene's $\mathcal O$.
* **Theorems D, E (conditional).** Plain language $\{z_1,z_2\}$ under definability of $\{(c,e^{cz})\}$ in $\mathcal O(\mathbb C)$; one variable under integrality-plus-shift hypotheses.
* **Proposition F.** An uncoupled one-variable class ("integrality at every natural number") is $\Pi^0_2$-complete.

Mechanism: modulo $e^{2\pi iz_2}-1$ the ring is the product of copies of $\mathcal O(\mathbb C)$ indexed by the lines $z_2=n$; positive-existential formulas pass to the product factor by factor; little Picard makes the constants definable, and $(z-c)\mid e^{2\pi iz}-1$ picks the integers; the transverse lines couple line $n$ with line $n+1$, which codes a path through a computable tree.

Only statements with audit verdict VERIFIED or VERIFIED-MODULO (a cited theorem read at the source) are stated as theorems; Theorems D and E are stated as implications. Prior art: no earlier $\Sigma^1_1$ lower bound for a Diophantine problem over a ring of functions was found; the combinatorial analogue is Harel's recurring domino problem.

Files: [Paper.md](Paper.md).
