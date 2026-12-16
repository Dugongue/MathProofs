# Four problems from ProofAtlas

Research drafts for independent review. The numbers follow [the December 13 edition of ProofAtlas](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). We have no confirmed first full resolution.

## 316 · Site percolation

[One smooth definite integral](Percolation.md) represents the exact square-lattice threshold. It has a fixed arithmetic formula for the integrand, geometric decay of the truncation error in the scale index and finite, computable error bounds. Its computation still encodes large finite crossings. It leaves open the identification of the threshold by a simpler constant. An earlier animal expansion already gives a convergent expression.

## 332 · Schubert coefficients

[Exceptionally short descriptions](Schubert.md) follow if no uniform counting rule exists. The argument sharpens a bound on exceptional inputs. The printer can have several accepting paths for the same word, preventing a direct exact count.

## 378 · Trifferent codes

[A two-root test](Codes.md) and its [Chebyshev refinement](Chebyshev.md) give an exponential saving of $3\cdot10^{-6}$ for $n\ge64\,000\,000$ relative to $(3/2)^n$. This improves the explicit saving in the cited theorem. A stronger saving was announced in a footnote. A [separate obstruction](Limits.md) shows that even all the ternary Delsarte inequalities added to the specified scalar tests cannot recover that announced exponent. The Chebyshev refinement uses two simultaneous tilts, which lie outside that system. The exact exponential rate is still unknown.

## 500 · Erdős similarity

[Arrays with varying geometric ratios](Similarity.md) rule out universality even with arbitrary rates of scale separation in both summands under the stated block hypothesis. An arbitrary infinite set need not contain such arrays.

## Verification

[Checks and reproducibility](Checks.md) describes the scripts included with this collection. They test finite calculations. None of these general arguments has been formally verified or refereed.
