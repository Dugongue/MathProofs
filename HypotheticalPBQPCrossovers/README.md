# Four consequences of a hypothetical P = BQP

These manuscripts assume $\mathsf P=\mathsf{BQP}$ only where stated and interpret the equality for total languages. They develop four lines from the MathProofs portfolio. The mathematical proofs are written. The Lean companion covers one arithmetic identity.

| Manuscript | Result |
| --- | --- |
| [Monomial tensor transporters](Tensor.md) | Computes exact isomorphism and component-splitting spectra for ordinary three-tensors with supplied Laurent monomial presentations. Under the hypothesis, the two binary thresholds and certificates are computable in deterministic polynomial time. Both parameters encode order-finding even on families over $\mathbb F_2$. |
| [Mixed operators and forms](MixedIsometry.md) | Proves the exact $2$-primary extension spectrum for the ranked mixed compiler, including a sharp threshold at every raw dimension. Under the hypothesis, an algorithm outputs a minimum-degree transporter, or certifies a negative instance over any explicitly given field. |
| [Commuting tensor networks](Network.md) | Extends one fixed commuting bulk to PP-complete exact testing and PromiseBQP-complete gap testing via two circuit-selected boundaries. For each total-gap generator, the hypothesis gives a deterministic classifier from descriptions, while copies can require exponentially many observations. |
| [Rational equilibria and rank-two completion](Games.md) | Under the hypothesis, constructs exact rational equilibria and binary rank-two matrix completions on the compiled product-of-conics family with coupled exclusions. The same local game model exhibits an NP-complete reducible-block family and constant-gap PosSLP-complete comparison with unique rational equilibria. |

The [Lean arithmetic companion](ExtensionArithmetic.lean) verifies the relation between the parity of $d/\gcd(e,d)$ and the two-adic valuations of $d,e$. It uses Lean 4.33.0 and Mathlib and depends on $\mathrm{propext}$, $\mathrm{Classical.choice}$, and $\mathrm{Quot.sound}$. The four research manuscripts give their external proof inputs and the limits of each result. Literature priority remains provisional.
