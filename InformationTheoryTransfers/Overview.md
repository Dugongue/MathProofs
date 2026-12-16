# Index coding at three transmissions and four related results

At width $t$ every instance in the first construction costs either $3t$ or $3t+1$ field symbols. Its limiting rate is known exactly. Deciding whether the spare symbol can **ever** be eliminated is undecidable. This separates knowing a capacity from knowing how to attain it, even with a uniform one-symbol error bound.

| Question | Written result | What Lean checks |
| --- | --- | --- |
| [When does a linear code attain its limit?](Index.md) | The one-symbol promise, first undecidable integer threshold for asymptotic vector-linear index coding, arbitrary additive width spectra, and transfers to networks and multiple descriptions | [Finite-ring centralizer lemma](Index.lean) |
| [Which empirical laws can good deletion codes have?](Deletion.md) | Exact rate at every prescribed stationary law, including unknown deletion probability on an interval. Successful words with approximately low marker rank are exponentially rare near capacity. | [Stationary finite-window transfer under explicit hypotheses](Deletion.lean) |
| [What does a single chain of broadcast layers cost?](Multi.md) | Exact polymatroid on unequal parallel links and the sharp simultaneous fraction $H_K/K$ after regularization on general broadcast channels | [Finite minimax pricing theorem](Multi.lean) |
| [Can one detector optimize both errors?](Mimo.md) | Sharp conditional tradeoffs for all finite posteriors. The common factors are the golden ratio and $4/3$. Sharpness persists on open observation sets at every positive Gaussian MIMO SNR. | [Risk bounds and binary Hamming witnesses](Mimo.lean) |
| [Can a list evade uncomputability?](Lists.md) | A list lower bound across noisy models and exact randomized prediction laws for direct halting gaps | Written proof |

## Sources and scope

The starting point is anadim's *Information Theory*, revision 58f8126baba668a02b5b0f0b219582420eab58aa. Each chapter identifies the argument it uses. The binary extension tower, finite-dimensional realization tests and cut decompositions are developed where needed. The manuscript results on optimal deletion inputs and noisy-channel gaps are explicit external inputs. The conditional MIMO result is compatible with asymptotically optimal ensemble averages. The broadcast result concerns nested layers and leaves the unrestricted one-letter problem open.

The four standalone files use Lean 4.33.0 and Mathlib. Named results were checked with only standard axioms. The full coding theorems and reductions are written proofs. No priority claim is made.
