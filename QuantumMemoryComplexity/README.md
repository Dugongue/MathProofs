# Exact complexity of stationary memory problems

The following decision problems are classified on explicit rational input models or data. The naming of classes follows the usual bit model. The \(\exists\mathbb R\) problems allow real or complex witness parameters and use a unary memory bound whenever no bound in terms of the input model dimension is automatic.

| Decision problem | Classification | Restriction retaining hardness |
|---|---|---|
| Equality of stationary output laws or complete density matrices | \(\mathsf C_{=}\mathsf L\)-complete | Binary primitive pure-ancilla tuple, common supplied bistochastic channel and maximally mixed state |
| A specified word exceeds a rational probability threshold | \(\mathsf{PL}\)-complete | Binary stationary classical sources with a common one-step reset channel |
| Primitivity or full exact-length Kraus span | \(\mathrm{co}\mathsf C_{=}\mathsf L\)-complete | Two rational scaled-unitary Kraus operators |
| An exact first spanning length is prescribed | \(\mathsf C_{=}\mathsf L\wedge\mathrm{co}\mathsf C_{=}\mathsf L\)-complete | Length two and primitive rational channels |
| Stationary support equality or inclusion | \(\mathsf L^{\mathsf C_{=}\mathsf L}\)-complete | One site, same primitive channel and supplied stationary state |
| Failure of prescribed strict positivity | Equivalent to complex projective homogeneous quadratic feasibility | One step, primitive unital rational channel |
| Bounded stationary hidden-memory realization | \(\exists\mathbb R\)-complete | Binary edge- or state-emitting HMM, general quantum instrument, or one Kraus per classical outcome |
| Bounded probabilistic and generalized measure-once quantum automaton minimization | \(\exists\mathbb R\)-complete | Acceptance supported only at length two |

For a specified stationary pure-ancilla source the minimum memory dimension is computable using polynomially many exact arithmetic and univariate root operations, even when the alternative may be a general CPTP emitter. The minimum is the sum of dimensions of one representative per distinct stationary irreducible component. A phase classifier and finite Hankel witnesses also give an explicit sufficient accuracy for finite-data certification.

## Proofs

- [Exact output equivalence](Equality.md)
- [Kraus spans, primitivity, support and strict positivity](Spans.md)
- [Stationary realization and automaton minimization](Realization.md)
- [Binary reductions and minimum memory of pure sources](BinaryAndPure.md)
- [Lean proof of the clock normalization identity](Normalization.md)

The classification and minimum-memory proofs are written. The Lean file establishes the indicated algebraic identity.

## Further questions

1. **Binary support comparison.** Conjecture that comparison of supports remains complete for the exact counting hierarchy with a binary primitive isometry and the same supplied channel. The current one-site row-space gadget uses an output label per coordinate. A binary reduction must encode those coordinates as words while preserving their support relations and the common-channel sign symmetry. A fixed block length with supplied densities gives a logspace algorithm at binary output, so the distinguishing length must grow in such a reduction.
2. **Finite fully coherent sources.** Conjecture \(\exists\mathbb R\)-completeness for deciding whether a dense rational two-site quantum density extends to a bounded stationary pure-ancilla emitter. Polynomial existential constraints give membership for unary bounds. The classical-readout reductions leave off-diagonal entries free. A sufficient hardness gadget would fix those entries and retain a factorization degree of freedom.
3. **Realization in the presence of tolerance.** Determine whether the binary bounds admit inverse-polynomial approximation gaps. The exact padding reduction certifies separated sectors by zero probabilities. To make it robust one needs uniform lower bounds on the weight and conditioning of the rank witnesses, or a different gap-producing factorization problem.
4. **Positivity on quantum memory.** Determine the relation between homogeneous projective quadratic feasibility and general complex Hilbert Nullstellensatz under deterministic many-one reductions. The projective formulation here isolates the issue of excluding spurious solutions at infinity.
5. **Equality versus support.** A counting-logspace algorithm for exact support comparison would be equivalent to closure of \(\mathsf C_{=}\mathsf L\) under complement. The present classifications identify that condition without assuming it. [Allender–Beals–Ogihara](https://people.cs.rutgers.edu/~allender/papers/rank.pdf).

The relevant prior work includes multiplicity automata equivalence, coverability of labeled Markov chains, and minimal positive realization of a rational control transfer function. The fixed stationary law, preserved quantum promises, and full-output scope are the settings proved here. Publication priority for these combinations remains provisional. [Černý–Seppelt](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.STACS.2026.25) · [Chistikov et al.](https://arxiv.org/abs/1605.07061) · [Liu](https://arxiv.org/html/2610.27962v1).
