# Lean checks for higher-order unbiased measurements

The three Lean files prove steps in the written spectral, parent and Bell arguments. The four-setting selected-sum bound already has its own complete Lean development. The earlier sharp four-outcome result has a separate complete Lean formalization that uses native computation for its marginal identity.

| Result | What Lean verifies | Scope of this check |
|---|---|---|
| Sharp universal visibility of three four-outcome POVMs | The archived formalization gives the universal lower bound, a dimension-eight extremizer and the degree-three SOS amplitudes. A fresh axiom check identifies the one native computation in the marginal identity. The sharpness theorem and the Gram positivity checks use the standard Lean axioms. | Full statement with one native decision. The existing Python certificate independently replays the marginal identity using exact arithmetic. |
| Spectral-to-algebraic implication | The induction from the squared-defect moment identity, finite outcome averaging, centering, singleton reduction for coefficients, and pointwise pair-defect moment algebra. | The general determinant and moment identity is an input to the induction theorem. |
| Four selected projective measurements | The arbitrary-rank lower bound for the maximum selected-sum norm, and triplewise algebraic unbiasedness at equality. | Full standard-axiom Lean proof in the separate linked repository. |
| Maximal-eigenspace parent | The matrix trace upper bound, parent assembly, and weighted optimality from normalized spectral projections with the asserted marginal form. | The weighted resolvent calculation giving that marginal form for every algebraic tuple remains a written proof. |
| Bell certification | Synchrony and cross-moment estimates on a state, transport through projection words, exact vanishing on the state under exact correlation constraints, and transfer of vanishing and invariance to the span of the state coefficients. | The auxiliary spectral test's Gram-polynomial extraction of the anchored relations and the Schmidt-rank conclusion remain written arguments. |

The three added source files depend only on Mathlib and were checked against Lean 4.33.0. To replay, run the following from a Mathlib project using the same revision, with the path to the file you want to check.

```text
lake env lean path/to/DesignolleSpectral.lean
lake env lean path/to/DesignolleParent.lean
lake env lean path/to/DesignolleBell.lean
```

The files print the axiom dependencies of their public results. See the [written proof package](../README.md), the [sharp certificate and independent arithmetic replay](../PriorSharpTriple/README.txt), and the [complete Lean project for the selected-sum bound](https://github.com/Dugongue/FourProjectiveMeasurements/tree/cdaa832b29e345499cd8d8acacae806c1a42a562).
