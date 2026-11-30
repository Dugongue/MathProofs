# Four consequences of the Complexity Lens

| Result | Exact scope |
|---|---|
| [Retracts of a fixed nilmanifold](NilmanifoldRetracts.md) | A computable family of embedded three-dimensional Heisenberg nilmanifolds in one fixed compact nilmanifold has a computably enumerable complete retraction problem. Every instance splits after rational and profinite completion and has a smooth bundle retraction in each of two fixed covers whose degrees are coprime. |
| [Prime certificates for intersectivity](PrimeCertificates.md) | For dense monic integer polynomials, universal local solubility is coNP-complete even on squarefree polynomials with all roots real. A failed prime has polynomial bit length and can be checked directly on the input, including primes at which the reduction has repeated roots. The proof uses the Cureton–Thorner zero-free strip and effective Chebotarev. |
| [Exact transporters of monomial cube-zero algebras](MonomialTransporters.md) | For multiplication tensors given in monomial coordinates over a finite field, a marked graph and an explicit determinant character determine and count both ordinary and special-linear transporters. A 31-dimensional pair has minimal geometric border rank and an orientation that appears only over even-degree extensions of certain odd finite fields. |
| [Coherent actions on tensor Postnikov spaces](CoherentTensorActions.md) | The higher homotopy groups of mapping-space components are computed from linear maps built from a tensor. Over \(\mathbb F_p\), \(p\ge7\), every prescribed finite group action of order prime to \(p\) has a unique based coherent realization. The stated split target has \(p^2\) distinct realizations of a trivial \(C_p\)-action. |

The fixed nilmanifold gives a uniform failure of local-to-global reflection. The arithmetic result gives a setting where local failure has a short certificate. The transporter formula recovers the orientation condition and witness counts from a combinatorial presentation. The mapping-space calculation identifies when a transfer on homotopy classes lifts uniquely to coherent actions.

The four main results have written proofs. Lean 4.33.0 checked the [supporting determinant identity](DeterminantIdentity.lean) with propositional extensionality as its only reported axiom. Each proof states the available prior results it uses. Publication priority has not been determined.
