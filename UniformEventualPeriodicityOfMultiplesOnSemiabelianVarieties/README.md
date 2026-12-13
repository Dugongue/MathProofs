# One period and one cutoff for all bounded-degree starting points

Let $V$ be a closed subvariety of a semiabelian variety $G$, both over a number field $k$. Fix a finitely generated extension $F/k$ and a degree bound $d$.

There are $N,M$ such that for **every** extension $E/F$ of degree at most $d$, every $P\in G(E)$ and every $n\ge N$,
$$
[n]P\in V\quad\Longleftrightarrow\quad[n+M]P\in V .
$$
For each residue class, the allowed starting points are cut out by a fixed finite union of torsion cosets. This includes simultaneous powers on algebraic tori and multiplication on abelian varieties, as well as nonsplit extensions.

The proof bounds the primes of boundary contact of a multiple by those of the starting point. A logarithmic Gauss map argument and induction on dimension then isolate the torsion cosets. Specialization transfers uniformity to finitely generated extensions.

[Written proof](Proof.md) · Uses [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem B](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) as a preprint input. For related problems see [Goel on orbit hits](https://hexagonmath.org/2612.00876v2) and [Goel on Campana and integral points](https://hexagonmath.org/2612.01144v1). No effective cutoff or independent audit is claimed.
