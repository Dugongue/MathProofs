# Random cell hosts carry copy measures of lacunary sequences

Status: written proof, audited once; not peer-reviewed.

## Summary

A natural way to build a set of positive measure with no affine copy of a null sequence $A$ is to start from a host $E$ and delete a null set meeting every copy of $A$ inside $E$. We call this null-projection repair. Here we study when it can work.

First, the method is a reformulation and not a reduction: a host can be repaired in this way if and only if some full-measure subset of it avoids $A$, so repair is possible for some host exactly when $A$ is not universal. There is a simple obstruction. If the family $D_E$ of copies inside $E$ carries a nonzero measure whose projections $x+st$ are absolutely continuous for every $s\in A\cup\{0\}$, then no null set meets all copies, even if the base points are also allowed to be hit. In particular one fixed scale with a positive-measure set of translates already blocks repair.

The main result concerns random cell hosts: from $[0,1]$ delete, independently, cells of arbitrary grids, with summable weights. For every $A$ with $a_{n+1}\le a_n/16$ eventually, which includes every sequence with $a_{n+1}/a_n\to0$, almost surely when the host has positive measure its copy family carries measures of every dimension below $2$ with square-integrable projections in any prescribed countable set of directions. So such hosts can never be repaired. In the same model the scale set has positive measure. Independent thinning of any host whose scale set has positive dimension leaves copies with positive probability. Periodic hosts of the kind used to make scale sets small can still contain a positive-measure family of translates.

Proof files:

* [Null-projection repair: reformulation and obstructions](NullProjectionRepair.md)
* [Random cell hosts carry copy measures with square-integrable projections](RandomCellHosts.md)

## Results

| Result | Statement | Where |
|---|---|---|
| Proposition 1.1 | Null repair of $E$ $\iff$ a null set meets every copy in $E$ $\iff$ a full-measure subset of $E$ avoids $A$; some host is repairable iff $A$ is not universal | [Repair](NullProjectionRepair.md), §2 |
| Proposition 1.2 | Null repair $\Rightarrow$ extended repair $\Rightarrow$ cost $0$ on every scale band $\Rightarrow$ avoiding compact subsets of measure $>\lvert E\rvert-\varepsilon$ | [Repair](NullProjectionRepair.md), §2 |
| Proposition 1.3, Corollary 1.4 | A measure on copies with absolutely continuous projections in all directions of $A\cup\{0\}$ blocks extended repair; so does one scale with a fibre of positive measure | [Repair](NullProjectionRepair.md), §3 |
| Propositions 1.5, 1.6 | Countable scale set: repair iff all fibres are null; a null projection $\pi_a(D_E)$ suffices; finite length of the copy family does not | [Repair](NullProjectionRepair.md), §3 |
| Proposition 1.7 | Periodic hosts $[0,1]\setminus\bigcup_j\{\lVert q_jy\rVert<\alpha_j/2\}$ with arbitrarily large frequencies can have a fixed-scale fibre of measure $>1/16$, for every $A$ with $\limsup\log(1/a_n)/n=\infty$ | [Repair](NullProjectionRepair.md), §4 |
| Theorem 2.1 (main) | Random cell hosts: a.s. on $\{\lvert E_\infty\rvert>0\}$ the copy family carries measures of finite $\alpha$-energy for all $\alpha<2$ with $L^2$ projections in every direction of a prescribed countable set; hence no extended repair; explicit probability bound for small total weight | [Random hosts](RandomCellHosts.md), §§1–4 |
| Proposition 2.5 | Pair-correlation bound $R(g,g')\le e^{(3+3n_0)\tilde\eta}(8/\lvert t-t'\rvert)^{\beta}$, uniform in the bases | [Random hosts](RandomCellHosts.md), §3 |
| Proposition 2.6 | For superexponential $A$ the scale set of a random cell host has positive measure a.s. on $\{\lvert E_\infty\rvert>0\}$ | [Random hosts](RandomCellHosts.md), §5 |
| Theorem 2.7, Corollary 2.8 | Independent thinning of a host with scale set of positive dimension keeps a copy of a superexponential $A$ with positive probability | [Random hosts](RandomCellHosts.md), §6 |

## What is new and what is known

The survival-martingale method is that of Shmerkin and Suomala's spatially independent martingales. Kolountzakis (1997) showed that for every infinite $A$ some set of positive measure has a null scale set and a null copy family. Kulkarni and Mora Cuéllar (arXiv:2611.15734) build periodic hosts whose scale sets are null also for measures with prescribed Fourier decay. Those results make the scale set small and say nothing about the projections $\pi_a(D_E)$. Proposition 1.7 shows that periodic hosts with large frequencies can nevertheless carry a positive-measure fibre. The reformulation and obstruction of §§2–3 are elementary. As far as we know, the pair-correlation bound depending only on $\lvert t-t'\rvert$, Theorem 2.1, Proposition 2.6 and Theorem 2.7 are new. Theorem 2.1 makes rigorous, for independent cell deletions, the heuristic that a single random construction cannot avoid a fast sequence (compare Iosevich and Yavicoli, arXiv:2611.02454). It is consistent with known results: non-universality of geometric and of slowly lacunary sequences is proved by adaptive, not independent, constructions (Jiang and Xi, arXiv:2610.11449).

## Open questions

1. Does Theorem 2.1 extend to every lacunary sequence, $a_{n+1}\le ra_n$ with $r<1$ arbitrary, for instance $2^{-n}$? Lemma 2.3 uses $r\le\frac1{16}$ to separate coincidences.
2. Do the periodic hosts of Kulkarni and Mora Cuéllar with very rapidly growing frequencies carry obstruction measures as in Proposition 1.3? If so, null repair fails for all known host families.
3. Is every compact host that is not null-repairable one whose copy family carries an obstruction measure as in Proposition 1.3?

## References

- K. J. Falconer, *Fractal Geometry: Mathematical Foundations and Applications*, Wiley (Frostman's lemma, energies).
- Iosevich and Yavicoli, arXiv:2611.02454.
- Jiang and Xi, arXiv:2610.11449.
- M. N. Kolountzakis, *Infinite patterns that can be avoided by measure*, Bull. London Math. Soc. 29 (1997) 415–424.
- Kulkarni and Mora Cuéllar, arXiv:2611.15734.
- P. Mattila, *Geometry of Sets and Measures in Euclidean Spaces*, Cambridge University Press, 1995 (Besicovitch–Federer projection theorem).
- P. Shmerkin and V. Suomala, *Spatially independent martingales, intersections, and applications*, Mem. Amer. Math. Soc. 251 (2018).
