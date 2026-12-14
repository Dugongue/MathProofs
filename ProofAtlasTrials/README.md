# Four tests of information preservation on open problems

We screened the 500 active titles in the [ProofAtlas edition of December 5, 2026](https://www.proofatlas.ai/open-problems/), compared likely overlaps to earlier work, and pursued four exact targets. Ranks below refer to that frozen edition. The selection favored questions where one can verify precisely what survives a change of representation. **All four original questions remain unresolved by this work.** The results are informal arguments with internal cross-checks. No priority claim is made.

| Rank | Target | What we obtained |
|---|---|---|
| 476 | Partition arbitrary disjoint bases into rainbow bases | [Deterministic construction](Rota/Proof.md) when hyperplane size is at most $n-1+5n/16$ for sufficiently large rank $n$. The [completion theorem](Rota/Lists.md) tolerates a prefix and sparse forbidden placements. |
| 221 | Decide exact bipartite matching in deterministic polynomial time | [Counterexamples](Matching/Proof.md) to the fixed determinant test of [Du, Theorem 1.2](https://arxiv.org/pdf/2604.01571v3), even on highly extendible graphs. The manuscript was [withdrawn on December 7](https://arxiv.org/abs/2604.01571v4). A [simultaneous construction](Matching/Family.md) treats preassigned relabellings for multiple counts or integer weights. |
| 276 | Decide polynomial solvability over $\mathbf C(t)$ with $t$ named | [Finite lifts](Field/Proof.md) on Denef's elliptic codes see only Boolean combinations of lattice cosets on integer inputs. [Rationally connected pieces](Field/Components.md) reduce to finite tests. In particular two scalar witnesses with quadratic tests cannot define multiplication. |
| 294 | Compute the Shannon capacity of every finite graph | [An oracle equivalence and an abstract obstruction](Capacity/Proof.md). Capacity computes a dense sequence among minimal spectral points. Abstract semirings with decidable comparisons can realize arbitrary effectively closed sets as their minimal spectrum and can have undecidable asymptotic subrank. |

## What was lost and what was recovered

**Rota.** Tracking just the worst possible blockage wastes the fact that earlier failures and later dangerous choices often lie in the same flat. Charging their combined size gives a quadratic inequality. The gain takes the earlier sufficient range of fixed excess coefficients below $1/4$ to an inclusive $5/16$ without restrictions on representability. Large hyperplanes remain a real obstacle. Reserving positions does not change the flat counts, but it does lower the number of legal switches.

**Matching.** An invertible Vandermonde matrix does not protect an individual coefficient against exact cancellation. At size 13 all 48 desired matchings disappear from that coefficient. One relabelling restores a nonzero answer. The separate result for lists of prescribed labellings requires more than one color quota or integer weights. Adding the quotas into a single red count creates extra terms, and the two-copy calculation shows exactly why that attempted strengthening fails.

**Function fields.** Counting maps before removing a closed boundary preserves the existence information needed for a quasi-finite test. Passing to a splitting field without descending the maps would lose the field of definition. For multiplication, outside finitely many rows and columns, every successful existential witness in a fixed stratification must occur on a piece of positive dimension whose smooth projective geometric fibre fails rational connectedness. This leaves, for example, families of positive-genus curves to investigate. There is no uniform procedure here to find the lattice descriptions.

**Capacity.** Evaluating several graphs separately can use different minimizing points. A join imposes simultaneous upper bounds on one point. A quantitative tightening step then recovers coherent evaluations on all graphs. The abstract examples show why an algorithm for finite comparisons alone cannot supply the missing effective limit. Transferring their undecidability to finite graphs would require an additional realization theorem.

## Earlier results and status checks

The comparison used the active ranking, its [separate resolved history](https://www.proofatlas.ai/open-problems/) and a project index. This was a title and subject screen followed by selected statement checks. It was not an independent audit of 500 problems. No prior unconditional solution of an active target was verified in those checks.

* **169, Skolem.** The earlier transfer to algebraic recurrences assumes the announced integer recurrence bound from Statement 40. See the [description of the announced statements](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/alpoge-statements.pdf) and [status record](https://isitsolved.com/claims/3854). The input itself contains the integer decision result. No independent proof of that input is supplied here. The positivity cases also do not settle unrestricted positivity at 224.
* **156, dynamical boundedness.** Restricted rational cycles for quadratic maps leave the uniform bound for arbitrary preperiodic points out of reach. **313, variable threshold.** Upper bounds on the number of unknowns and conditional algorithms in fewer variables do not yield the least integer. Hilbert's tenth problem over the rationals appears in the separate historical list. Changing to a rational function field with a named parameter changes the question.
* **294 and 476.** Earlier reductions to special graph classes and earlier hyperplane bounds are direct predecessors. Neither gives the unrestricted statement. Related restricted results on inscribed squares and shifted runner configurations also leave 381 and 431 outstanding here.
* A rank does not certify current openness. For example, compare 9 with the [December manuscript on the extended Riemann hypothesis](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). We do not use its claims.

## Verification

Run the four scripts individually under Python 3.10 or newer, with assertions enabled. Each uses the standard library. The [recorded output](Results.txt) is from the accompanying files.

* [Rota](Rota/Check.py) checks the rational inequalities, including the stricter bound used for completion.
* [Matching](Matching/Check.py) tests all eight size-13 targets by exact enumeration and integer interpolation. [Multiple labellings](Matching/FamilyCheck.py) checks the placement and weight calculation on samples.
* [Capacity](Capacity/Check.py) tests selection against finite point clouds with perturbed answers and verifies the distance calculation.

The function-field argument uses published geometric inputs and a proof review in place of a numerical test. The scripts certify only the stated finite computations. None of these proofs has been formally verified.
