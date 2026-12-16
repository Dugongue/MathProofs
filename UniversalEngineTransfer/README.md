# Quantified transfers for the Universal Engine

**Result.** A finite menu of assignments tested by homogeneous linear
comparisons now has an exact route to matching, strict cones, Boolean
satisfiability, graph thresholds and complex border rank. A second
route treats unbounded populations through quantified integer arithmetic.
Both handle input-dependent choices. Unrestricted additive EFX remains
unresolved by these methods.

## What had to change

The useful feature of the border-rank construction is the equality
between two optima. For a graph with $m$ edges its tensor has rank and
border rank exactly $m$ plus the minimum cover size. A cover gives a
decomposition. A commuting identity survives degeneration on a subspace
of controlled dimension and yields the reverse inequality. That second
direction is what makes a lower bound transportable.

A direct translation of a proposed allocation into a coloring answers
one existential question. EFX existence asks whether **for every** profile
there is **some** complete allocation. The allocation may depend on the
profile. To refute existence one profile must defeat **all** choices.
Allowing fresh values for each failed choice invalidates the reduction.
Existing finite reductions, shared-input planning and arithmetic
elimination supply useful pieces. The missing step was to express this
particular quantifier order and the consistency of all comparisons in
their languages.

| Obligation | How this extension handles it |
| --- | --- |
| Keep one real input across every choice | Group identifiers and simultaneous strict inequalities |
| Cover a continuum, including ties and zeros | Checked matching policies, or a learned list of responses with cone conflicts |
| Preserve the direction of the question | SAT, colorability, small cover and low rank all mean a **counterexample** |
| Handle arbitrarily many agents | A favorite-removal cutoff or a sentence about cell populations and slot multiplicities |
| Recover an answer in the original problem | A matching, bundle counts, labeled goods or a profile with Hall deficits |
| Control expansion | Pattern counts, distinct cuts, target sizes, separate work limits and explicit unknown outcomes |

## Start here

Use Python 3.11 or later. [Source and extraction instructions](Source.md)
contain all modules and tests for standalone use. The optional portfolio
integration uses EngineArithmetic. Run `python -B -m unittest discover`
from the extracted directory.

~~~python
import transfer as t
p = dict(kind="efx_all", n=2, supply=[2,1])
r = t.solve(p)
assert r["answer"] and t.verify(p,r)
x = dict(values=[[0,0],[1,4]])
assert t.apply(p,r,x)["bundles"] == [[2,0],[0,1]]
assert t.solve(p,via="learn")["answer"]
assert t.solve(p,via="sat")["answer"]
assert t.plan(p,quotes=True)["targets"]["border_rank"]["threshold"] == 574
control = dict(kind="envy_all",n=2,supply=[3])
bad = t.solve(control,via="sat")
assert not bad["answer"] and t.verify(control,bad)
assert t.apply(control,bad)["points"] == [[1],[1]]
~~~

For the first problem one comparison per observer suffices. Its full
counterexample CNF has 22 variables and 30 clauses. The cover graph
has 304 vertices and 416 edges. The tensor has 1,248 ones. Validity of
the policy implies that its complex border rank is **greater than 574**.
The policy is the short proof here. A mere change of domain gives no
general guarantee of similar solving time, size, or counting behavior.

## Problem formats

| Kind | Other fields | Question and output |
| --- | --- | --- |
| `linear_menu` | `n, dim, groups, patterns` | All group vectors admit a pattern and permutation. [Schema and proof](Policy.md) |
| `efx_all` | `n, supply` | All additive goods profiles at these counts. [Matching proof](Matching.md) |
| `chores_all` | `n, supply` | All nonnegative cost profiles, deleting from the observer's own bundle |
| `envy_all` | `n, supply` | Ordinary envy freedom for goods, useful as a negative control |
| `efx_excess` | `types, extra` | All populations, at most this many types and exactly this many goods beyond one per agent. [Cutoff proof](Uniform.md) |
| `efx_population` | `catalog, rules` | Every population and stock satisfying the linear rules, using the permitted bundles. [Arithmetic proof](Population.md) |
| `efx_profile` | `values`, optional `special` | Construct an allocation for one matrix of values per individual good |

For fixed stocks use positive integer counts, one per type. For unrestricted
valuations at a **fixed** number of goods use one copy of each type.
All profile input for execution uses nonnegative integers. Multiply rational
rows by positive denominators independently. The universal proofs cover
nonnegative real valuations. Indices start at zero except signed CNF
literals, which start at one.

For concrete goods the router tries a draft, [weighted exchanges](Exchange.md),
then [assignment prices and rounding](Market.md) when exceptional goods
are available. Supply their sorted indices in `special` or let the router
take the union of row markings. The fallback groups identical columns,
searches count patterns and expands them to the original good indices.
Only the final allocation certifies success. Route labels record the
search path and are not certificates of intermediate claims. Failure to
construct a solution leaves this atom undecided.

## Commands

Save `{"kind":"efx_all","n":2,"supply":[2,1]}` as `case.json` and
`{"values":[[0,0],[1,4]]}` as `play.json`. Each command writes JSON.

~~~text
python transfer.py plan case.json --quotes
python transfer.py solve case.json > proof.json
python transfer.py verify case.json proof.json
python transfer.py apply case.json proof.json play.json
python transfer.py build case.json --target border_rank
python transfer.py solve case.json --via learn
~~~

* For fixed menus the default is a [branching policy](Policy.md).
  Use `--via learn` for Boolean refinement or `--via sat` for the
  [full counterexample formula](Export.md). A satisfying assignment
  is lifted and independently checked. The full SAT route re-solves
  the formula to check an unsatisfiability result.
* Fixed exports support `cnf`, `sat`, `3sat`, `3color`, `3color_count`,
  `independent_set`, `vertex_cover` and `border_rank`.
  Use `decode case.json bits.json` with the full CNF assignment.
  The factor six for counted colorings refers to Boolean assignments.
  Several assignments can witness the same profile. The tensor export
  supports forward decompositions and an exact decision equivalence.
  It does not implement a general border-rank solver.
* Excess uses the cutoff by default. Build its full catalog with
  `--target catalog`. Both population and excess can emit quantified
  arithmetic with `--target arithmetic` or solve with `--via arithmetic`.
  Population uses arithmetic by default. A restricted catalog can
  fail even when unrestricted allocation succeeds.
* For a verified negative result use `apply` without a play file to
  extract a counterexample. For a positive result supply `values`
  in group order, plus `supply` for population or excess. Excess
  decoding expects positive counts and at most the stated number
  of types. The full catalog arithmetic route expects exactly its
  declared dimension, permitting zero stock. A concrete profile
  already contains its play and returns labeled goods directly.
* The default `--limit 100000` is applied separately to stages, including
  individual cone calls and cases. A capped search returns `status`
  equal to `unknown` without a Boolean answer. Verification returns
  false on insufficient replay budget. Limits are work counters, with
  no wall-clock or memory guarantee. The full SAT decision and integer
  elimination can be expensive and have no internal time cap. Requesting
  quotes builds the CNF and may itself reach a limit. The sign bound
  counts possible sign strings before feasibility and symmetry pruning.

## Portfolio integration

With EngineArithmetic on the import path, importing `transfer_engine`
registers all seven kinds in the existing planner. Use
`python transfer_engine.py probe case.json` for an on-demand attempt.
Import `route_engine` too for mixed finite portfolios. Run
`python check_engine.py` to exercise shared questions, rejection of
corrupted evidence, unresolved probes and replay without cached results.

~~~python
import engine
import transfer_engine as adapter
a = dict(kind="efx_all",n=2,supply=[2,1])
assert adapter.prepare(a)
p = dict(kind="portfolio",atoms={"first":a,"again":a},
         goal=["and","first","again"])
r = engine.solve(p)
assert r["answer"] and r["paid"] == 1 and engine.verify(p,r)
~~~

The planner requires guaranteed answers for previously rated questions.
Preparation explicitly searches for or imports a checked certificate.
This up-front work is separate from the planner's question prices.
Without preparation, probing can try the adapter and leave an atom
unresolved. No native engine kinds are replaced.
