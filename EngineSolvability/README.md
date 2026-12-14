# Can this problem be solved from its observable attributes?

The Engine accepts a mathematical problem in a specified language. It reports whether it has a guaranteed route to **either** answer, what the route costs in its declared units, and which missing observations would make a uniform solution possible. It can then run the route and replay the evidence. The rating concerns a formal input and an explicit output contract. A conjecture in prose still needs a faithful encoding.

## What to use

| Feature of the problem | Guaranteed scope | Returned evidence |
| --- | --- | --- |
| [Integer arithmetic](Arithmetic.md) | Arbitrary quantifier order, linear inequalities, equality, fixed congruences and Boolean operations over all integers | Truth value and replayable elimination. Winning moves can be computed from a history. |
| [Finite constraints](Graphs.md) | Explicit finite domains and relations, optional nonnegative costs. Includes hypergraph catalyst thresholds. | Exact count of local assignments before search, minimum cost, multiplicity and a witness when feasible |
| [Strategies](Strategies.md) | Unbounded integer plays, finitely many observable bits, finite actions and linear integer payoffs | Uniform response tables or a refutation, with all minimal observation repairs available |
| [Geometry](Geometry.md) | Real or complex border rank at the slice-count threshold. Includes all independent symmetric pencils and finite monomial staircases. | A certificate valid for every positive grouped power, distinguishing exact rank from a limit |
| [Combinations](Coverage.md) | Boolean decisions and finite families of acceptable answers, with up to 12 distinct component questions in the explicit planner | Minimum worst-case adaptive query price or conflicting worlds and all minimal extensions |

**Formal status.** Lean 4.33.0 checks the two abstract results on coverage and budget feasibility. The domain theorems, the connection to the executable procedures and the access-to-catalyst transfer are written proofs for review. The Python routines include certificate checks and finite tests. There is no claim of general automated formalization or novelty.

## Run a first example

Use Python 3.11 or later with only the standard library. The [source and extraction instructions](Source.md) contain all six files. If the Python files are already present, run the following in their directory.

~~~text
python -B test_engine.py
python -B -c "import json, test_engine as t; print(json.dumps(t.mixed()))" > mixed.json
python -B engine.py rate mixed.json
python -B engine.py solve mixed.json --budget 5 > proof.json
python -B engine.py verify mixed.json proof.json --budget 5
~~~

Use a UTF-8 shell for redirection or the Python interface below. In the example, the arithmetic question chooses between a real border rank test and a finite optimization. All three together cost nine. The guaranteed adaptive route costs five, and the run returns false. The verifier checks only the evidence needed for the answer.

~~~python
import engine
from test_engine import mixed, uniform

p = mixed()
report = engine.rate(p, budget=5)
assert report["minimum_worst_cost"] == 5
proof = engine.solve(p, budget=5)
assert proof["answer"] is False and engine.verify(p, proof, budget=5)
assert engine.rate(uniform())["minimal_extensions"] == [["u"], ["v"]]
~~~

For one problem, use its own object directly. For a portfolio, give `kind` equal to `portfolio`, an `atoms` dictionary of named problems, optional positive integer `costs` by name, and exactly one of `goal` or `accept`. The latter maps candidate answer names to conditions. A condition is a Boolean, an atom name or a list starting with `and`, `or`, `not`, `xor` or `if`. The latter three have one, two and three operands respectively. For unresolved mathematical questions use separate objects of the form `{"kind":"opaque","statement":"..."}`. Identical objects denote one unknown.

## Read the rating

* **guaranteed** means every modeled case has a correct route within the specified question budget, assuming the stated solver contracts and sufficient computation. Either true or false is a successful decision.
* **over_budget** gives the exact price and plan, even when the requested budget is smaller.
* **needs_coverage** gives a conflict and minimal additions. The `probe` action can still settle an individual case. It tries available routines in price order and may also use optional geometric searches.
* **incomplete_contract** means that some modeled world permits no answer at all. **unassessed** records an input or execution limit.
* **checked** is a completed answer with a transcript. A successful `probe` wraps such a proof together with the cost of attempted questions. Verification checks the evidence price, excluding failed attempts. The `frontier` action on strategy inputs computes the observation additions described in Strategies.

The exact price is for requests to the decision routines. It excludes recognition, planning, replay and the internal work of a routine. The individual modules report their own units. The guarantee does not predict elapsed time, memory or the chance of resolving an unrelated open problem.

## Checks included

The suite compares the price for every Boolean function on three bits with a separate budget search, checks 256 families of acceptable outputs, and recovers the reduced edges for all 128 hypergraphs of nonempty sets on three labeled vertices. It also tests 23 domain examples, answer tampering, two 19-slice tensors at power one million, and a 1,000-vertex path with 3,998 predicted local assignments. These finite checks complement the proofs.

