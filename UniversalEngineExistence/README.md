# Theorem-driven reductions for the Universal Engine

This extension works backward from an existence theorem. It generates
the conditions the theorem needs, tries to discharge them, and carries
solutions back through successful reductions. **Unrestricted additive
EFX remains unresolved here.** The default unrestricted run returns
a checked gap in a particular induction argument.

EFX means a complete partition in which each observer values her own
bundle at least as much as every bundle after deleting any one good,
including a good worth zero to that observer. Valuations are nonnegative
and additive. Universal results cover real values. Executable plays
use integer rows. Rational rows can be scaled independently.

## What the unrestricted test produced

The [active-set reduction](Progress.md) keeps singleton bundles outside
a set of active goods. It counts inside bundles $t$, spares $u$, and
goods beyond two per inside bundle $h$. From the allowed changes to
these counts, the engine finds the full space of rational linear
conservation laws and a decreasing lexicographic pair.

| Discovered or checked fact | Interpretation |
| --- | --- |
| Conserved form $t+u+h$ | The number of goods beyond one per agent stays fixed |
| Decreasing pair $(u+h,u)$ | Enlarging the active set can reset the spare count without causing a loop |
| First missing guard with the seven-good lemma disabled | Three pairs and one spare |
| First missing guards with the lemma enabled | Two pairs and a triple with one spare, or four pairs with one spare |

The last row concerns five extra goods. Outside singleton holders can
be arbitrarily numerous. The program has established a sufficient
list of local progress obligations at that excess. No claim is made
that these are the only obstacles to other methods or that either
configuration is a counterexample.

The result through four extra goods uses [Lemma 2.1 of Cui, Wang and
Wei](https://arxiv.org/html/2612.20620v1). This known result serves as
a check on theorem composition. The active-set proof explains how to
preserve the individual value bounds when several spares are present.
Disabling the lemma makes the dependence on it visible. The numerical
checker verifies coverage, invariants and termination. The meaning of
each guard rests on its mathematical proof, including that citation.

## Start here

Extract [the Python source and tests](Source.md) using Python 3.11 or
later. The standalone suite needs only the standard library. Run
`python -B -m unittest discover` in the extracted directory.

~~~python
import existence as e
import core
goal = {"kind":"efx_theorem"}
gap = e.solve(goal)
assert "answer" not in gap and e.check_gap(goal,gap)
assert not e.verify(goal,gap)
assert core.frontier(seven=False)["extra"] == 4
assert core.frontier()["extra"] == 5

p = dict(goal,extra=4)
proof = e.solve(p)
assert e.verify(p,proof)
v = [[0,5,4,1,3,0,7],[5,2,4,1,1,9,0],[1,1,0,3,5,6,3]]
b = e.apply(p,proof,v)["bundles"]
assert core.valid(v,b)
~~~

A rule that stalls can still simplify the problem. Here all observers
agree only that the final good is no better than any earlier good.
The insertion test removes that good and stalls on seven goods. The
remaining problem permits arbitrary rankings. The engine supplies a
different theorem for the residual problem, then lifts the allocation
back to the original eight goods.

~~~python
import existence as e
import core
p = dict(kind="efx_order",n=3,m=8,orders=[[[j,7] for j in range(7)]]*3)
r = e.solve(p)
assert r["rule"] == "extension" and e.verify(p,r)
v = [[3,7,2,3,0,2,4,0],[2]*8,[0]*8]
assert core.valid(v,e.apply(p,r,v)["bundles"])
~~~

## Routes and scope

| Input kind | Goal and key fields |
| --- | --- |
| `descent` | [General integer relations](Descent.md). Synthesize linear conservation laws, a termination ranking and a covering subfamily of theorem guards |
| `efx_theorem` | With no fields, all agents and goods. Use `extra` for an upper bound on goods beyond one per agent, `n` for one population, or `n,m` for exact counts. Optional `seven:false` excludes the seven-good lemma |
| `efx_order` | [Universal extension](Structure.md) under per-observer weak orders. Use `n,m,orders` with pairs of good indices in decreasing weak order |
| `efx_conic` | The same problem with one independently generated cone per row. Supply `rays[observer][generator][good]` |
| `efx_signed` | One matrix `values`. Search for blocks whose signed subset sums guarantee EFX insertion |
| `efx_sperner` | [Colorful simplices and robust matching](Topology.md) for `n,supply`. Optionally supply a type order and a scoring rule |
| `efx_crossing` | Two agents, arbitrary goods. Set `n` to two |
| `efx_exception` | Any population dividing `ordinary` identical copies and one exceptional good |
| `efx_instance` | One matrix `values`. Try signed insertion, [Hall designations and learned withdrawal bounds](Induction.md), then active-set matching on the residue or original goods |

The default theorem route recognizes one or two agents directly.
Other populations use the population-independent proof. That route
can leave even a previously solved fixed population unresolved.
The engine searches a specific library of mathematical implications.
It does not infer arbitrary new existence theorems from a problem
statement.

The general-purpose primitives are accessible independently. In
particular `induction.fit` learns a strict potential from a separation
oracle, `topology.parity` extracts a fully labeled cell from odd
boundary incidence, and `descent.solve` handles integer transition
systems unrelated to allocations. The notes give their hypotheses,
proof formats, costs and worked examples.

## Verification and command line

Save `{"kind":"efx_theorem"}` as `goal.json`. Each command writes JSON.

~~~text
python existence.py plan goal.json
python existence.py schema goal.json
python existence.py solve goal.json > result.json
python existence.py gap goal.json result.json
python existence.py frontier
python existence.py frontier --without-seven
~~~

* `verify problem.json result.json` checks decision evidence against
  the exact source. An uncovered guard produces a negative decision
  only for the abstract coverage question. An EFX method failure always
  leaves the EFX question unanswered.
* `gap` checks the narrower claim that a guard, structural decomposition
  followed by its chosen base, or requested Sperner rounding scheme
  has a certified obstruction. Budget exhaustion alone proves no gap.
* `apply problem.json result.json values.json` constructs an allocation
  from an affirmative EFX certificate. Use a raw matrix in the last
  file. Omit it for an input already containing `values`. The usual
  output lists zero-based individual good indices in agent order.
  Sperner and exceptional-good problems use type counts. For the latter
  each input row is in ordinary, exceptional order.
* `--limit` defaults to 100000 per method or component. These are
  heterogeneous work counters. Replay and play can need their own
  budgets. An existence proof may be available when constructing its
  witness exceeds a chosen pattern limit. There is no global time,
  memory or bit-length guarantee.

## Existing Universal Engine portfolios

Put EngineArithmetic on the module path. Importing `existence_engine`
registers the new kinds without replacing any existing kind. Use
`python existence_engine.py probe goal.json` for a best-effort attempt.
Unresolved EFX atoms remain unresolved. To include a guaranteed answer
in the adaptive planner, prepare it first. Preparation can also import
a previously checked proof and is priced separately from portfolio
queries.

~~~python
import engine
import existence_engine as adapter
p = dict(kind="efx_theorem",extra=4)
assert adapter.prepare(p)
r = engine.solve(p)
assert r["answer"] and engine.verify(p,r)
~~~

The optional `python check_existence.py` tests require both
EngineArithmetic and UniversalEngineTransfer on the module path.
They cover shared questions, mixed portfolios, cache-independent replay
and corruption of a ranking. The standalone modules include the
matching, arithmetic and cone routines needed for all other examples.
