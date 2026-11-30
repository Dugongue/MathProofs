# Four Complexity Lens problems in graphs, tensors, groups, and arithmetic

| Problem | Result and scope |
|---|---|
| [Ternary graph-incidence equations](Incidence.md) | Eleven minimal positive minors have explicit finite-dimensional witnesses, including $K_{3,5}$ and $K_{1,2,2,2}$. The [data](IncidenceCertificates.json) and [checker](IncidenceCheck.py) reproduce the eleven ternary certificates. The list is exact on two graph classes. Finding every minimal minor for arbitrary graphs remains open. |
| [Polynomial Calculus degree and border rank](BorderRank.md) | Monomial local multiplication tensors with radical cube zero satisfy a linear upper degree bound against arbitrary negative targets in the raw tensor-isomorphism equations. Hard examples in this family give a matching linear worst-case lower bound. General smoothable quadratic relation spaces remain open. |
| [Central-radical epimorphisms](Epimorphism.md) | For fixed characteristic the group problem is related in both directions to permutation-containment of linear codes on the logarithmic group-size scale. The unrestricted running-time bound remains open. |
| [Optimal factor counts for intersective polynomials](Intersective.md) | For every prime $q>2{,}000{,}000$, the minimum for Galois group $S_{15q}$ is $4q+2$. The earlier result in this family imposes congruence conditions on $q$. |

These are informal proofs for independent review. Independent priority assessment remains pending. [SubsetResidue.lean](SubsetResidue.lean) proves the integer divisibility equivalence used in the arithmetic paper to restrict sums of cycle lengths. Lean 4.33.0 checked the exact source and the transitive axiom audit returned propext, Classical.choice, and Quot.sound. The full mathematical results are written arguments.
