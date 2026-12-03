# Lattice-proof transfers

This note reads the four Anthropic manuscripts released on November 30, 2026, and develops transfers to tensor isomorphism, extension problems, quiver representations and binary rank-two completion. The manuscripts are fixed at release commit `487d55985d80f85f6b749248c513ec43eae38336`. Related theorems are grouped into packages. [Anthropic release and its formal statement index](https://github.com/anthropics/formal-math/tree/487d55985d80f85f6b749248c513ec43eae38336/lattices)

| New theorem package | Connection |
| --- | --- |
| **Random trilinear stabilizers.** The probability of extra rational or infinitesimal stabilizers is asymptotic to the probability of a deficient flattening. The ordinary case gives a quantitative proof of Narayanan–Qiao–Tang Conjecture 1. The paper also gives matching quadratic-exponent bounds for alternating forms and exact local normal forms for generic residue tensors. [Proofs](TensorStabilizers.md) | Tensor isomorphism, the Grochow list, and finite-ring arithmetic around #13, #19 and #20 |
| **Universality and counting for wild quivers.** Every fixed wild acyclic quiver realizes arbitrary Kronecker Grassmannians as schemes over every field. Over every fixed finite field, subrepresentation existence is NP-complete and counting is parsimoniously #P-complete. For three arrows the construction also reduces arbitrary geometric left–right orbit-closure comparisons to triples. [Three arrows](ThreeArrowQuivers.md) · [All wild quivers](WildQuivers.md) | Closes the fixed-field wild side of #29 |
| **Smooth integral extension with identical local point functors.** A fixed simply connected four-dimensional pair gives a halting-complete integral extension problem whose smooth degree schemes have naturally isomorphic point functors across every local ring with local maps and all finite rings. Two explicit sections cover all primes. The same construction gives a fixed single Whitehead-product problem. [Proofs](LocalExtension.md) | Strengthens the extension and lifting project at #1 |
| **Exact arithmetic point counting at rank two.** Uniform binary masks recover every finite-field point count above an explicit size threshold, with the same masks throughout an extension tower. One binary mask gives an exact known multiplicity over a supplied degree-four extension, including over a base field of order two. [Proofs](RankTwoCounting.md) | Upgrades #7 from decision and smooth realization to exact counting |

## Source correspondence

| Anthropic manuscript | Mathematical step transferred |
| --- | --- |
| Paper 1, §§35–37 | Successive congruence layers with an exact correction at each layer. In tensor equivalence the derivative supplies the correction and two scalar directions account for the entire ambiguity. |
| Paper 2, Proposition 6.3, Algorithm 6.4 and Lemma 10.8 | Complementary branches with explicit recovery. Unit tests give exact inverse maps for extension witnesses, including in residue characteristic two. |
| Paper 3, Theorem 5.1 and §§7–10 | Determine the observable data that recover a quotient. Spectral projections and coordinate matrix units recover quiver subbundles over arbitrary base rings. |
| Paper 4, §§3–5 | Separate intermediate states while retaining a controlled comparison. Shifted arithmetic gates isolate the field values at which the auxiliary choices fail, and power counts remove the resulting multiplicities. |

The main results have written proofs. The Lean proofs in this package check specified algebraic steps. The full mathematical results and their publication priority have no external review in this campaign. The Anthropic formalization uses Lean 4.34.1 and separately lists differences between its definitions and the manuscripts. We read the published proofs and inspected the corresponding statement files. The upstream comparator run is reported by the authors. [Formalization scope and deviations](https://github.com/anthropics/formal-math/blob/487d55985d80f85f6b749248c513ec43eae38336/lattices/docs/departures.md)
