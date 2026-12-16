# Finite reductions for coloring, fair division and orientation

These five notes use small constraint problems or recurrences to answer
questions in the cited sources. They are proposed proofs for review.
The source articles and sequence entries are linked in each note.
No priority or formal verification is claimed.

| Question | Result | Reduction |
| --- | --- | --- |
| [Strong majority edge-coloring, Conjecture 5](Graphs.md) | Three colors suffice for finite simple Eulerian graphs. | Two cubic patterns on four leaves, with 729 length residues each |
| [Temporal fairness for three agents](Decisions.md) | Nine chores are necessary and sufficient both for failure of TEF1 and for arbitrarily large optimal factors. | A counterexample on eight chores would satisfy an unsatisfiable formula on 5,077 variables. |
| [Approximating the temporal factor](Scheduling.md) | For a variable number of agents, every fixed factor below 3/2 is NP-hard, even with positive integer costs. | A restricted scheduling instance is encoded by the costs of arriving chores. |
| [Steiner Orientation](Orientation.md) | The exponential base for the prescribed arc count drops from 64 to at most 18. | Guess directions on chains and reduce the remaining demands to 2-SAT. |
| [Seven asymptotic observations in the OEIS](Arithmetic.md) | One theorem proves positive finite limits with a first correction term, including equal limits for two pairs. | Formal inversion and a quadratic recurrence with summable normalized differences |

The coloring and eight-chore proofs have computational steps. The other
arguments are analytic or combinatorial. The orientation note also gives
a conditional polynomial bound for graphs one vertex from a forest.
The full complexity on that class and the pathwidth-two question remain
outside the results. The approximation lower bound leaves guarantees
of 3/2 or larger open. The sequence results concern observed limits,
separate from the entries' congruence conjectures.

## Replaying the calculations

Use Python 3.11 with assertions enabled. Each note's Python blocks run
in order in one process. For example, save the following as `run.py`
beside the notes and run `python run.py Graphs.md` on a reviewed copy.

```python
import re
import sys
from pathlib import Path

p = Path(sys.argv[1])
blocks = re.findall(r"^`{3}python\n(.*?)^`{3}$", p.read_text(encoding="utf8"), re.M | re.S)
if not blocks:
    raise ValueError("No Python blocks found")
scope = {}
for block in blocks:
    exec(compile(block, p.name, "exec"), scope)
```

* `Graphs.md` and `Arithmetic.md` use the standard library.
* `Decisions.md` uses `python-sat` (tested with 1.9.dev7). The second
  block checks a proof by reverse unit propagation. The scheduling proof
  reuses the first block's nine-column enumeration.
* The small tests in `Orientation.md` use NetworkX and the Python modules
  from UniversalEngineReductions. The proofs can be read independently.
