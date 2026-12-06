# Exact optima and selection on Manin/Lens fibres

This collection studies what remains of a computational witness after realization by a rational curve, a bilinear certificate, a marked orbit, or a probability law.

| Setting | Exact conclusion |
|---|---|
| **Vertical stable maps** | One smooth projective variety realizes a program's enumerated outputs as simple projected paths. The minimum rational degree is \(4\min S_e(x)+2\), with infinity for an empty output set. On c.e. equivalence classes, that value reads off the shortlex representative. Even for equality, the optimum has a short binary description while the optimal map has exponentially many components. [Vertical optimizers](VerticalOptimizers.md) |
| **Counting geometric certificates** | Internally disjoint paths can encode a cost and a separate witness. Counting distinct projected degree-six records is parsimoniously \(\#\mathrm P\)-complete on formula-coded inputs. A fixed fallback supplies a known optimum while preserving hardness. [Projected chains](CountingChains.md) |
| **Scalar integral pairings** | A degree-four path of binary rank-two observations has an exact Fibonacci minimum height and exactly eight minimizers. For any fixed rank-two Smith form there is a parsimonious normalized minimum-box count. At higher rank a fixed scalar mask separates easy raw height minimization from normalized integer-lex selection of degree \(0''\). [Pairing optimizers](PairingOptimizers.md) |
| **Finite marked witness fibres** | Known cardinality on Baire space gives unique closed choice. With an effective compactness bound, knowing the cardinality and only knowing an upper bound lead to different degrees. A covering list on pruned Cantor fibres of size at most \(k\) needs exactly \(2^{k-1}\) slots. [Finite witnesses](FiniteWitnesses.md) |
| **Full-support priors** | On Baire fibres, selecting a prior in no proper closed face lies strictly between choosing any prior and deciding every live prefix. On finite compact fibres it gives the same degree as recovering the pruned tree. [Full-support proofs](FullSupport.md) |
| **One canonical concave optimum** | A single strictly concave objective has a unique maximizing prior on every nonempty closed branch space, including noncompact ones. Its explicit mass gap at every live cylinder makes its selection equivalent to parallel well-foundedness. [Concave prior](ConcavePrior.md) |

Read each complexity statement with its specified witness representation. A projected chain record identifies paths whose equator witnesses encode the same edge. A raw bilinear certificate still includes its integral frame. A probability supported on a decoded witness space uses that space's topology.

The principal results are written proofs. The square-root inequality used for the mass gap has an independent Lean kernel and axiom check.
