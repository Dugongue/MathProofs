# Forecasting which problems a geometric reduction can solve

**Research arguments for review.** Four targets were selected, three were eligible, and one has a proposed complete proof. The other two have partial results. This records the outcome of a proof search. External mathematical verification and priority remain open. The targets are established questions in their respective fields, with the Rota and rational-point questions deliberately restricted to precise variants.

## Forecast and outcome

[The original forecast](Forecast.md) was saved locally after selection and before the proof attempts. Its SHA-256 is `d0509d9e395bc197a87c148d682281754c420b8149af64dd4117fd368e4eb9c8`. There was no independent timestamp or external preregistration. The probabilities concern producing a complete research argument in this run. The second forecast covers a full result or substantive progress as defined in the original file.

| Target | Full | Progress | Outcome |
|---|---:|---:|---|
| Ordinary tensor subrank hardness | 55% | 80% | Ineligible. Already in earlier work. |
| Online Rota in all even ranks | 30% | 70% | Partial. Two additional ranks. |
| Poonen–Voloch for the plane in all degrees at least four | 20% | 65% | Partial. All heights in an arithmetic subfamily. |
| Complex border-rank hardness | 15% | 55% | Proposed full proof, with extensions. |

On the three eligible targets the full-result outcomes in table order are $(0,0,1)$. The mean squared probability error (Brier score) is $(0.30^2+0.20^2+0.85^2)/3=0.28417$ to five decimals. Predicting 50% every time would give 0.25. For progress the provisional outcomes are $(1,1,1)$, giving $0.13833$. The lowest full forecast produced the only complete argument. Three selected cases cannot establish calibration. These scores record the present audit and would change if a proof fails or a prior resolution surfaces.

## Tensor border rank

* [Complex border rank](Border.md) gives a deterministic polynomial reduction from graph 3-colorability. Given an integer order-three tensor and threshold $r$, deciding complex border rank at most $r$ is NP-hard. The constructed tensors have symmetric matrix slices, third flattening rank $r$, and ordinary rational rank $r$ on yes instances. On no instances even complex border rank exceeds $r$. The summands have no symmetry restriction. This addresses the complexity question discussed by [Bläser and collaborators](https://arxiv.org/pdf/1911.02534#page=2) and in the [Simons Institute presentation](https://simons.berkeley.edu/sites/default/files/2023-05/meta-complexity-23.pdf#page=23). Membership in NP for general input is left open.
* [Quantitative separation](Robust.md) gives a lower bound on the relative Frobenius distance in the no case of $1/(10^5 N^9)$ for first dimension $N$. This gap concerns distance to a fixed rank locus. [Witness recovery](Decoding.md) gives small exact factors from a coloring and recovers a coloring even from a sufficiently accurate list of summands.
* [Positive characteristic](Characteristic.md) changes the construction and descends the input by trace. It proves hardness over the algebraic closure of every fixed finite prime field, including characteristic two.
* [Cactus rank](Cactus.md) gives another proof using Hilbert functions. It applies also to cactus rank and border cactus rank and supplies an explicit degree test for the Boolean construction.
* [Separating equations](Barrier.md) gives a **conditional** consequence for rational arithmetic circuits, assuming $\mathrm{coNP}\not\subseteq\exists\mathrm{BPP}$. None of the hardness results above use this assumption.

The essential step in the forward direction was to add an inactive copy of the input. If a solution exists, the inactive choices vary freely enough to span the missing dimensions. In the reverse direction the no instance has fewer projective rank-one points than required, with zero tangent spaces. Collisions cannot supply the deficit. This is a useful way of proving a negative statement about all possible complex limits using finite data.

## Online Rota

[Two explicit schedules](Online.md) give $K(14)=8$ and $K(16)=9$ for irrevocable row placement in arbitrary matroids with rank queries. The upper bound and the benchmark through even rank twelve are due to earlier work described in [Ercan, Theorem D and Appendix B](https://arxiv.org/pdf/2612.11136). The forecast asked for $K(2m)=m+1$ uniformly. Rank eighteen is the first even rank beyond these schedules. The offline basis conjecture is a different problem.

The decisive issue is time order. Rank conditions on the final configuration can hold even if an early choice leaves no way to respond to an adversary. These proofs maintain high joint ranks for selected pairs while checking that each intermediate placement can still be completed by matroid union. A general proof still needs schedules or an invariant that scales with $m$.

## Random plane curves

[The local expansions and determinant estimates](Plane.md) and [the varying-primes theorem, Section 5](SUnits.md) concern [Poonen–Voloch, Conjecture 2.2(i)](https://math.mit.edu/~poonen/papers/random.pdf#page=2) in the projective plane for fixed degree $d\ge4$. The [recent Fano result](https://arxiv.org/abs/2611.33932) concerns the other degree range.

Choose integer coefficients uniformly in $[-H,H]$. For some $\sigma,\tau,c>0$ depending only on $d$, the probability is $O_d(H^{-c})$ of a primitive zero $P$ of **any height** $B$ with the following property. There is a nonzero integral vector $a$ of sup norm at most $H^\tau$ and a set of primes of product at most $H^\tau$ such that removing their full powers from $|a\cdot P|$ leaves at most $B^\sigma$, with zero allowed. Both choices may depend on the point. The varying-primes note gives its own polynomial-range argument. The stronger single-line rate in Theorem 2 of the local note uses a separately identified earlier integral estimate.

This is a restriction on the location of the point. For fixed $H$ the allowed values of each such linear form up to height $B$ number only $O_{H,\epsilon}(B^{\sigma+\epsilon})$. Most primitive triples lie outside the covered set. The missing step is an estimate for points without enough concentration at these places, or a proof that a random equation with rational points typically has one within the covered set.

## Screening error

Earlier research notes *Diophantine reductions for full subrank and matrix-space containment* and *Satisfiability at the border* already cover the ordinary subrank target. The mechanism is worth distinguishing. In an $n\times n\times m$ tensor, subrank $n$ requires the slice space to contain $n$ rank-one matrices whose left and right vectors separately form bases. Taking a symmetric section defined by quadratic equations converts this to asking whether its projective solutions span the vector space. Duplicating affine variables lets one replace their squares by products and impose agreement using the homogenizing coordinate. The coordinate points at infinity then span a hyperplane, so one affine solution completes the frame. That observation already gives the required hardness. We excluded the target when the overlap surfaced and kept the original forecast unchanged.

## How to make the next forecast

Use the following questions **before** starting the next proof search. These are hypotheses suggested by this run. They have no prospective validation yet.

1. **Has the exact claim survived a prior-work check?** Search both literature and earlier notes by mathematical equivalence, including reversed reductions, special formats and variant terminology. Freeze the quantifiers, field, input encoding and success criterion.
2. **Which variables can the proof designer choose?** A hardness reduction can add coordinates, copies and selectors. A universal assertion about arbitrary inputs needs a proof that its hypotheses cover those inputs. Give higher priority to reductions in which the added variables provably preserve the original decision or search problem.
3. **Can both directions be certified?** Name a construction on yes instances and an obstruction on no instances. For degenerations test the projective boundary and the tangent space before predicting success. For search problems specify what data can be extracted and at what precision.
4. **Which quantifier survives the translation?** For online problems exhibit an invariant preserved for every next input. For density problems identify a summable estimate over the full height and place range. If there is only a finite schedule or a favorable chart, forecast that restricted result separately.
5. **What would disprove this rule?** In a fresh batch record the same forecasts for both controllable reductions and problems with universal coverage requirements. Keep failed attempts, distinguish internal proofs from external verification, and compare the scores to a fixed baseline. Do not rescore this batch using the revised rule.

## Reproduction

From this directory run `python -B RunChecks.py` with Python 3.10 or newer, standard library only, assertions enabled. The checks cover small graph reductions, bounded factors and rounding, extension-field calculations, rank-schedule inequalities, and arithmetic in the plane-curve bounds. They do not establish the universal statements or substitute for proof review.
