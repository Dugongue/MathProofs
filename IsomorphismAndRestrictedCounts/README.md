# Graph and tensor isomorphism with restricted accepting counts

**Main result.** For graph isomorphism and for ordinary and special-linear tensor isomorphism over explicit finite fields, there is a uniform polynomial-time verifier whose number of accepting binary words is

$$
 0\quad\text{on no instances},\qquad
 2^p-1\quad\text{on yes instances, for some prime }p.
$$

The exponent can depend on the input. The count need not itself be prime. This places the decision problems in the Mersenne-number class $\mathsf{MNP}$ of [Cox and Pay](https://eccc.weizmann.ac.il/report/2018/166/download/), in addition to $\mathsf{EP}$. A single machine handles all inputs of the stated type. There is no promise on automorphism groups.

These are written proofs for independent review. The tensor counting application uses the earlier [stabilizer-order](../FiniteFieldTensorEPAudit/counting.md) and [prime-record](../FiniteFieldTensorEPAudit/matrix.md) arguments, stated as inputs in the proof. The graph placement uses only permutation group methods and the elementary counting construction.

| Question | Result |
| --- | --- |
| [How much freedom is there in the count?](Targets.md) | Any polynomially printable sequence of sufficiently separated targets in the precise sense of the theorem works. This includes factorials, prime-exponent Mersenne numbers and $2^{j^k}-1$ for fixed $k$. The result extends to positive truth tables of comparisons. |
| [Which EP languages also have Mersenne counts?](Intersection.md) | Exactly those with a signed unit test in which both signs have empty support off the language. Relative to one recursive oracle the intersection lies strictly between FewP and the intersection of EP and SPP. |
| [How far up an infinite field tower is necessary?](Tower.md) | For the union of the degree $p^j$ extensions in characteristic $p$, a single polynomial-degree finite comparison suffices, even with variable binary characteristic. Inputs lie in a common explicit finite layer. |
| [Can a whole adaptive computation be verified at once?](Entropy.md) | For either output, one existential certificate followed by one promised entropy test suffices. Graph queries admit a unique outer certificate. This uses no prior signed tensor results. |
| [Can the full set of graph isomorphisms survive equal integral measurements?](Networks.md) | On $2(n+3)$ sites, the graph isomorphisms correspond bijectively to admissible site permutations, even after simultaneous rank amplification, positive powers and exact return of any finite auxiliary tensor. The network input is a triple list. |

The count restrictions concern auxiliary verifiers. They give no FewP, UP or deterministic polynomial-time decision bound for unrestricted graph or tensor isomorphism. The oracle separations make no unrelativized separation claim.
