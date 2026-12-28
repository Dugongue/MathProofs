# Exterior squares and the three tensor orientation problems

**Status.** Research proofs for review. The unrestricted reduction of special-linear to ordinary tensor isomorphism over $\mathbb F_3$ remains open. The results below give exact character formulas, sufficient conditions for reductions and a classification of restrictions. No separation or priority claim is made.

## Questions

Use deterministic polynomial-time Turing reductions. TI denotes ordinary three-tensor isomorphism, and SL requires determinant one on all three ordered modes. A diagram can have named spaces, tensors, linear or bilinear maps and pins. Ordinary diagram questions reduce to TI by the [synchronized table construction](../DisconnectedStabilizersAndTensorComparison/matrix.md). Consider the three [intermediate candidates](../IntermediateProblemsInTensorOrientation/fourteen-middle.md).

| Problem | Input and question |
|---|---|
| Reversal $A$ | Can a self-comparison have negative determinant on the designated space? |
| Fixed sign $C$ | When all source self-comparisons have positive designated sign, is there a positive comparison to the target? An empty comparison is allowed. |
| Special orthogonal $O_0$ | Can a designated isometry have positive determinant, with all named constraints retained? Equivalently one mode is special orthogonal and the other two are general linear, by the [one-tensor reduction](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md). |

TI reduces to each and each reduces to SL. Also $\mathrm{SL}\equiv_T^p A\oplus C$. Indeed the attainable sign vectors form an affine space when comparisons exist. Every product of signs is a determinant on a direct sum. A reversal makes either value attainable, while absence of reversal licenses a fixed-sign query. Testing the seven nonzero linear functionals detects membership of zero. The [single-product reduction](../IntermediateProblemsInTensorOrientation/fourteen-signs.md) gives the converse. None of these implications requires independent signs.

## Results

1. [Determinant characters](algebra.md). In the Grothendieck ring of a finite group with exact-sequence relations let $I$ be the dimension ideal. On $I/(2I+I^2)$ the operation $D=-\lambda^2$ satisfies
$$
 D^a([V]-n)=[\det V]-1\qquad(2^a\ge n,\ \dim V=n).
$$
Its stable image is exactly the binary character group. This works in modular characteristic. There is also a prime-power version at every prime dividing the field unit order. The iterations are on classes, so their number alone gives no polynomial-size bound.
2. [Signs on actual comparison sets](counting.md). Paired filtrations give an affine system with explicit basis corrections. A row-span test reduces a requested sign to a product of line maps, checked by ordinary TI. The system is complete given paired composition data for the specified products through weight $2n$. It can stop much earlier. The catalogue may be exponentially large, and discovering the correct identifications can itself be difficult even with one type.
3. [Sylow alignment and projected groups](matrix.md). Aligning any Sylow subgroups of the same prime preserves the entire joint determinant image. At two the subgroup alone realizes every self sign. The first algorithm grows subgroups using equivariant sets of operators. Section 9 needs only subgroups in the image on the measured vertices. A sufficient condition is an accessible $3$-subgroup on each side with logarithmically small trivial subquotients on those vertices. The guarantees survive every growth step. In particular a unipotent with logarithmically many Jordan blocks per measured space suffices. Section 10 removes paired isotropic layers after alignment.
4. [Quotienting arbitrary-length flags](circuits.md). Two augmented modules can eliminate the change-of-splitting group even when both one-sided orbit descriptions need unbounded equation degree. The ideal equality test is polynomial and includes mixed bilinear maps. A bounded index in the intersection subgroup also suffices for covariant words. All determinant signs pass to the grades with their frame corrections. When the graded self group is trivial, this leaves a rigid comparison.
5. [Automatic isometries](structure.md). Restrict **ordinary** comparisons and both self groups by promises on the three modes, then ask for all three determinants to be positive. The following equivalences hold already on concise tensors with scalar connected stabilizer.

| Automatic promises | Exact degree of the SL question under these reductions |
|---|---|
| All three maps special orthogonal | TI |
| All three orthogonal, even when the last two are special orthogonal | $O_0$ |
| First unrestricted, last two special orthogonal | SL |

On the first family, asking instead for a single spinor norm on a mode with a preserved maximal isotropic half realizes full SL. The determinant on the hyperbolic pair cancels while its spinor norm retains the determinant on the half. Thus this neighboring variant reaches an endpoint. The proof also quantifies radical and isotropic quotient budgets.

## Combining the reductions

For a feasible pair, a flag chosen from a Sylow subgroup need not be invariant under the entire automorphism group. Alignment proves that *all* signs survive its marking. On such a marked pair one can use the exact grade quotient when its hypotheses hold, followed by the linear sign test just on the remaining grades. For a preserved form, paired outer layers may instead be discarded from the sign calculation. At every step the original constraints or their exact images remain in force. Testing independently chosen maps on separate grades would lose correlations.

The [Universal Engine](../UniversalEngineReductions/README.md) and the [full-order span result](../DisconnectedStabilizersAndTensorComparison/counting.md) distinguish comparisons from their encodings and counts. Here the forced auxiliary maps are unique, the exact flag quotient has fibers of the computed triangular stabilizer order, and the synchronized single tensor has four scalar lifts per original comparison. Sylow restriction preserves the sign image and can change the count. A signed-counting or power-of-two witness upper bound does not supply an ordinary decision procedure for selecting a comparison or the full order.

A limiting example common to the methods is a feasible pair with trivial automorphism group and a large measured space. Its only Sylow subgroup is trivial, its true representation theory uses only the unit, and the sign is fixed. The missing information can be entirely in the identification of source and target bases. Neither the representation identity nor the promise of uniqueness provides this identification for general inputs. On the reversal side there is also no general guarantee of useful small layers or operator sets. The three unrestricted endpoint questions are left unresolved.

These arguments use pure mathematics. No numerical experiments or proof-assistant verification were used.
