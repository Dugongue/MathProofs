# FlatClassEscapeForWeilWitnesses

**Summary.** The CM isogeny class $T_E$ in a Weil-type Shimura family $U(n,n)$ is the set of rational maximal definite $K$-subspaces $V_+$. At such a point $A_t$ is isogenous to $B_+\times B_-$, and the natural Weil witnesses are graphs of antilinear isomorphisms $V_+\to V_-$. Their degree is the Pfaffian of a Hermitian sublattice. This package asks whether reduction theory of Hermitian lattices bounds these witnesses on a Zariski-dense set. It does not. Two escape theorems are proved, using a mass bound, the topological Hodge norm of Hodge classes and Cattani–Deligne–Kaplan. For every $B$, outside a proper closed union of special subvarieties: (i) every cycle of degree $\le B$, and each of its components, has a flat class; (ii) every divisor-ring witness has complexity $>B$. The height and the conductor grow too: bounded height gives finitely many points. So any proof of the uniform bound (U) must use flat-class cycles that are not divisor products, i.e. a cycle family over a dominant base. (U) itself stays open.

| Statement | Status |
|---|---|
| Thm 1: $T_E$ = rational maximal definite $K$-subspaces; $A_t\sim B_+\times B_-$ | PROVED |
| Prop 2: conductor law $k(t)\le(2d f(t))^{2n}$ | PROVED |
| Prop 3: $\{k(t)\le X\}$ finite; maximal-order / one-genus / bounded-conductor points finite | PROVED |
| Prop 4: graph witnesses exist, $D(t)\le C(n,K)\,d_{ab}(t)$ | PROVED |
| Thm 5: flat-class escape (cycles of degree $\le B$ off $\Sigma(B)$ have flat components) | PROVED (uses CDK) |
| Lemma 6: abelian $n$-subvarieties are never flat ($n\ge2$) | PROVED |
| Thm 8: divisor-ring witnesses have complexity $>B$ off $\Sigma^{\rm div}(B)$ ($n\ge2$) | PROVED |
| Cor 9: Hermitian-lattice reduction route to (U) | KILLED |
| Cor 10: (U) ⟺ bounded flat-class non-divisor cycles on a Zariski-dense set | PROVED |
| $n=2$: bounded minimal witnesses off $\Sigma(B_2)$ are flat-class, not divisor products | PROVED given Markman |
| (U) for $n=3$, $\delta\ne-1$; $n=4$ | OPEN |

Status: written proof, not independently audited. Partial result: the route is closed and the obstruction is identified exactly. The Weil frontier remains open.

**Open questions.** Effective degree and height bounds for the CDK loci $\Sigma(B)$. Witnesses built from nef, non-ample complete intersections with flat class. Constructing one dominating flat-class cycle family for $n=3$, $\delta\ne-1$.

**Credits.** Weil; Shioda–Mitani; Schoen (Crelle 1992); Kani (Collect. Math. 2011); Cattani–Deligne–Kaplan (J. AMS 1995); Federer; Khovanskii–Teissier; Borel; Landherr; Markman (arXiv 2502.03415, 2509.23403). Builds on HodgeSandwichAndUniformWitnessReductions and WeilFrontierObstacleErasure.
