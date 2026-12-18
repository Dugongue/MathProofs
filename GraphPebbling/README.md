# Graph pebbling in the Universal Engine

[One-root reduction](Reduction.md) · [Cartesian squares](product.md) · [All demands](growth.md) · [Simultaneous targets](targets.md) · [Executable extension](Source.md)

The input to graph pebbling specifies a graph, a pile at each vertex and a root. One move trades two pebbles at a vertex for one at a neighbor. The main reduction asks for just one pebble at the root. It preserves the number of witnesses when schedules with the same directed move counts are identified. The proofs here are mathematical arguments accompanied by Python tests.

## Running the extension

Use Python 3.11 or later with the UniversalEngineReductions modules on the import path. The extension exposes the existing routes through a new entry point. A quote counts vertices plus edges and materializes the graph. The limit is an output check. Neither the limit nor the reduction bounds solver runtime.

~~~python
import pebbling
p = dict(kind="exact_cover", n=2, sets=[[0,1],[0],[1]])
r = pebbling.compile_problem(p)
print(pebbling.plan(p)["graph_pebbling"])
moves = r.encode([1,0,0])
assert tuple(r.decode(moves)) == (1,0,0)
print(r.instance["root"], len(moves))
~~~

The adapter accepts the finite problems handled by the existing 3-SAT compiler. Use the same source witness conventions. The regression suite includes Boolean constraints, circuits, parity, cardinality, subset sum, covering, packing, graph constraints, list coloring, scheduling, homomorphisms and finite CSPs. Run python -B check.py and the three independent module checks in Source.md.

For a matrix A, pebbling.square(A) builds the ordinary Cartesian instance. For small connected inputs, pebbling.decide(q) first removes excess packets and then searches legal moves. Setting forest=True uses the same reduction followed by the simultaneous target criterion. Packet removal preserves decision and delivery, and can change counts. Decode schedules on the original instance. Both exact solvers can require exponential resources.

## Relation to the 30 announced results

The numbering follows [Appozai’s December 17 announcement](https://x.com/App0zai/status/2133669008687902995). A separate related source is Qiyuan Gu’s [Graham counterexample manuscript](https://hexagonmath.org/2612.02445v1). No authorship connection is assumed. We use the list as research questions. We have not verified the seven manuscripts or established priority.

| Items | Connection and scope |
|---|---|
| 1–4 | The square construction encodes a fixed input and the forest criterion handles distributions. Worst-case product conjectures require additional quantifiers. |
| 5–11 | The square calculation allows uniform integer costs and several demands. The forest method handles simultaneous multiplicities. Neither settles the full weighted conjectures. |
| 12–14 | The matching construction uses bipartite squares and allows connectivity parameters. |
| 15–17 | Finite envelopes give a computable cutoff for checking rooted growth bounds graph by graph. |
| 18 | The Kneser calculation gives an explicit tail increment. The value at demand one remains unchecked. |
| 19–23 | The product proof applies to optimal rubbling. Exhaustive tests cover two small target families. |
| 24–25 | The adaptive construction composes across factors. The precise odd composition and Lemke power claims remain open in this analysis. |
| 26–27 | Weight equality separates real from integral moves on every inconsistent nonempty-clause formula in the construction. This is a different relaxation from the announced parity test. |
| 28 | The two-phase test works on general factors, including block assemblies, with no worst-case guarantee. |
| 29–30 | Linear potentials miss inconsistent wires. The argument does not identify the announced dual or scalar transfer statements with this obstruction. |
