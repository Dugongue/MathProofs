# Arithmetic observations for the Engine

A question about a hidden integer can be cheap because another reply determines it. For example, attainable depths in a three-term polynomial equation imply even parity. The Engine can certify the best decision tree on the actual inputs, including correlations between questions and variation among inputs giving identical replies.

[Find the 41 upstream proofs](Proofs.md) or [run the reference implementation](Source.md). This extension builds on the original Engine for quantified integer arithmetic, finite constraints, strategies, geometry and adaptive observation costs. It retains those routines and adds five kinds of problem.

| Kind | What is decided | Main argument |
| --- | --- | --- |
| `hidden` | Can priced questions about a shared tuple guarantee an acceptable answer within budget? | [Reachable words and intersection of allowed answers](Games.md) |
| `sequences` | Is a quantified integer sentence with nonlinear index tests true? | [Sign intervals, recurrence zeros and composition](Sequences.md) and [syntax](Games.md) |
| `polynomial` | Do primitive polynomial solutions exist, and are there infinitely many? | [Descent and Hasse determinants](Polynomial.md) |
| `rational` | Do quantified signed unit equations on primes 2 and 3 hold? | [Seven valuation patterns and an arbitrary-arity rule for a single base](Rational.md) |
| `jets` | Can vanishing tests distinguish the zero polynomial within budget, including with errors? | [Exact batch prices and determinant pencils](Jets.md) |

## Try the shared-input example

Use Python 3.11 or later with the standard library. Extract the files using [Source.md](Source.md), or use the included Python files if already present. Run `python -B test_sequences.py`. For the small game in [Games.md](Games.md), the price of invoking the game solver is one portfolio unit by default. The game itself has two observations with prices 1 and 9.

~~~python
import engine
from test_sequences import shared

p = shared()
answer = engine.solve(p)
assert engine.verify(p, answer)
game = answer["evidence"]["test"]
print(game["reachable"], game["price"], game["tree"])
~~~

The output gives three reachable words and an optimal tree of price 1 that only asks for parity. Reducing the inner budget to zero produces a checked negative answer. Removing access to parity by setting its cost to null yields the minimal repair of restoring that one question.

For any supported object, `engine.rate(p)` reports the outer coverage and price. `engine.solve(p)` returns checked evidence or a coverage diagnosis. `engine.verify(p, result)` replays the evidence. The command line also accepts `python -B engine.py solve problem.json` and `python -B engine.py verify problem.json proof.json`. The ordinary portfolio model allows independent component answers. Use `hidden` for a common integer input. A budget measures the stated observation prices. It excludes planning, solving each predicate and replay.

## What has been proved

* **Lean 4.33.0.** Four theorems in `Mathproof/Computability/EnginePeriodic.lean` concern projection and periodic representatives. Ten in `Mathproof/AlgebraicComplexity/StepanovJets20261214.lean` concern Hasse jets, truthful observation budgets and determinant tests. Both use the included earlier `Mathproof/Computability/EngineCoverage.lean`. Compile the dependency first in a matching Mathlib project. All 14 new theorems passed transitive axiom checks using only the standard Lean axioms.
* **Written proofs.** The number-theoretic algorithms, noisy observation results and their connections to the implementation are mathematical arguments for review. The broader consequences involving effective subspaces and unrestricted Skolem zero sets explicitly use the released results. The executable cases have separate elementary arguments. No claim of priority is made.
* **Limits.** The zero certificate may leave a recurrence unsupported. The polynomial theorem requires the stated exponent bound and, above three active terms, a rank condition. The explicit hidden planner accepts up to 12 tests. The noisy jet routine accepts up to 11 rows. The algorithms assume sufficient time, memory and integer precision.

Run `test_engine.py`, `test_sequences.py`, `test_polynomial.py`, `test_rational.py` and `test_jets.py` with Python and assertions enabled. The tests include comparisons against direct values and finite game searches, plus altered transcripts. The executable source is self-contained. The external proof archives are cited for study and are unnecessary for running the tests.
