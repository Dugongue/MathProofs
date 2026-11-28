# Four answers to open questions

| Question | Answer | Verification |
| --- | --- | --- |
| [MO 480878](https://mathoverflow.net/questions/480878) | The zero-field Ising polynomial determines every matching count modulo four in finite simple cubic graphs. The proof extends informally to all regular degrees, and a pair of 16-vertex cubic graphs shows the modulus is sharp. | [Proof and examples](IsingMatchingsModFour.md) · [Lean proof in the cubic scope](IsingMatchingsModFour.lean) |
| [Choi–Porti–Yoon, Conjecture 3.6](https://arxiv.org/html/2602.00976v1#S3.SS2) | The complex SL₂ character variety of every Turk’s head knot with odd coprime parameters at least three has dimension at least two. | [Informal proof](TurkHeadCharacterVarieties.md) |
| [MO 266492, Question 2](https://mathoverflow.net/questions/266492) | A single finite 3-Engel group rules out all choices of signs in the proposed pentagon identity. | [Proof](ThreeEngelPentagon.md) · [Lean proof](ThreeEngelPentagon.lean) |
| [OEIS A208354](https://oeis.org/A208354) | Simay’s two classes of compositions are equinumerous. | [Independent recurrence proof](SimayCompositionIdentity.md) · [Separate Left to Solve proof PR](https://github.com/lefttosolve2/open-math-agents/pull/42441) |

The two included Lean files were checked with Lean 4.33.1 and use only the standard axioms. The cited problems and external results are credited in their respective proofs.
