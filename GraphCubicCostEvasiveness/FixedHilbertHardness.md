# Hardness inside a fixed apolar Hilbert profile

This companion proposition depends on the full graph-cubic multiplication theorem in the accompanying note. For a finite simple graph $G$ without isolated vertices, that theorem gives $M(F_G)=|E(G)|+\tau(G)$. The first and second derivative spaces of $F_G$ each have dimension $|V(G)|+|E(G)|$, so its apolar Hilbert vector is $(1,|V|+|E|,|V|+|E|,1)$ over every field.

**Proposition.** Fix any field $K$. On graph cubics $F_G$ from cubic (3-regular) graphs $G$ with $n$ vertices, deciding whether $M_K(F_G)\le3n/2+t$ is NP-complete as $n,t$ vary. Every instance of a given order $n$ has the same apolar Hilbert vector
$$
(1,5n/2,5n/2,1).
$$
Approximating the optimum cost value within some constant factor is NP-hard on the same class; more precisely any vertex-cover promise gap $\tau(G)\le an$ versus $\tau(G)\ge bn$ on cubic graphs transfers to a cost ratio $(3/2+b)/(3/2+a)>1$.

**Proof.** Cubic graphs have exactly $3n/2$ edges and no isolated vertices. Substitute this into the two identities above. The decision problem is in NP because a vertex cover of size at most $t$ certifies the answer. NP-hardness and the stated inapproximability follow from the corresponding cubic vertex-cover results of Alimonti and Kann. The ratio formula follows by adding the common $3n/2$ edge term to both sides of the cover promise. $\square$

This shows that even with a fixed Hilbert vector determined by the input order, multiplication cost retains an NP-hard graph statistic. It does not say that a single fixed finite Hilbert vector supports an NP-hard problem, nor that Hilbert vectors alone reveal the decision answer.

Reference: P. Alimonti and V. Kann, [Some APX-completeness results for cubic graphs](https://doi.org/10.1016/S0304-3975(98)00158-3), *Theoretical Computer Science* **237** (2000), 123–134.
