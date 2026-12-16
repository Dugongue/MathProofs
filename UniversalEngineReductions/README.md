# Costed reductions for the Universal Engine

A finite feasibility problem can be sent to several solvers with different
input costs. This extension quotes the sizes, constructs a selected instance
and converts witnesses in both directions. It also compares exact local
enumeration costs for three ways to count solutions in the Engine.

**Counting result.** One labeled 3-coloring count divided by six recovers
the solution count for every input below. One independent-set or vertex-cover
threshold count gives the same answer directly, on a graph of maximum degree
five. Both graph constructions have size linear in the intermediate CNF.
The [proofs](Proofs.md) include the four-row OR construction and the
first-true-literal rule. These are written proofs with executable tests.

## Run a conversion

Extract the standard-library Python files from [Source.md](Source.md).
Use Python 3.11 or later. Save this example as `case.json`.

```json
{"kind":"cnf","n":3,"clauses":[[1,2,3],[-1,2]]}
```

```sh
python routes.py plan case.json
python routes.py build case.json --target 3color_count --limit 65
python routes.py dimacs case.json --target 3sat
python routes.py solve case.json
python -m unittest discover
```

The clause pair accepts five assignments. With the second variable true
both others are free. With it false the first must be false and the last
true. The counted graph therefore has 30 labeled colorings.

| Target | Example size | Source count from the target |
| --- | --- | --- |
| `sat` | 3 variables, 2 clauses, 5 literals | Same |
| `3sat` | Same, width at most 3 | Same |
| `3color` | 16 vertices, 27 edges | Decision and witnesses only in general |
| `3color_count` | 21 vertices, 44 edges | Divide by 6, or fix palette vertices 0, 1, 2 |
| `independent_set` | 27 vertices, 35 edges, at least 13 selected | Same |
| `vertex_cover` | Same graph, at most 14 selected | Same |
| `gf2` | Available for parity input | Same |

```python
import routes

p = {"kind":"cnf","n":3,"clauses":[[1,2,3],[-1,2]]}
prices = {"3color":[0,1],"3color_count":[0,1],"sat":[100,1]}
offer = routes.choose(p, prices, limit=65, preserve_count=True)
assert offer["target"] == "3color_count"
r = routes.compile_problem(p, offer["target"], limit=65)
colors = r.encode([True, True, False])
assert r.decode(colors) == (True, True, False)
assert r.instance["n"] == len(colors) == 21
```

The command `choose case.json prices.json --preserve-count` uses the same
price map. Each available solver supplies a nonnegative integer setup
price and price per record. Minimize setup plus rate times quoted records
among eligible targets, breaking ties by target name. Count recovery
permits a known factor of six and excludes ambiguous multiplicities.
A record is a variable, clause, occurrence, vertex or edge as appropriate.
Binary linear systems count variables, rows and nonzero coefficients.
Repeated unit pins can make the coloring edge quote conservative. A record
cap applies to the selected output. Input normalization and intermediate
representations can take extra memory. Time, bit complexity, peak memory
and search effort require separate estimates.

`encode case.json witness.json --target NAME` and
`decode case.json witness.json --target NAME` take JSON arrays. Use Boolean
arrays for SAT, 3-SAT and binary systems, color arrays with entries 0 to 2
for coloring, and lists of distinct zero-based selected vertices for
independent sets and covers. Decoding checks the target witness. DIMACS
graph files number vertices from one, so subtract one from solver vertex
IDs before decoding. CNF literals are signed and one-based. The threshold
appears in a DIMACS comment. JSON keeps the threshold in `k`.

## Input families

* [Boolean constraints](Boolean.md) cover `boolean`, `circuit`, `parity`,
  `cardinality` and `subset_sum`. The `cnf` shorthand above is a conjunction
  of clauses. Empty clauses reject and the empty conjunction accepts.
* [Finite domains](Finite.md) cover `csp`, `scheduling`, `list_coloring`,
  `homomorphism` and feasibility instances of the Engine's `graphs` format.
  Lists contained in 0, 1, 2 go directly to a palette graph for either
  coloring target. Other lists use the general CNF routes.
* `{"kind":"exact_cover","n":2,"sets":[[0,1],[0],[1]]}` has two solutions.
  A bit selects each indexed set. For each element from 0 through n minus
  one require exactly one incident selection. For `set_cover` require at
  least one per element and at most `k` total. For `set_packing` require
  at most one per element and at least `k` total. The latter two require
  the extra field `k`. Empty sets and repeated sets remain indexed choices.
* `{"kind":"graphs","task":"catalyst","vertices":3,"edges":[[0,1],[1,2]],"budget":3}`
  asks for a vertex subset meeting every hyperedge, with two raised to
  the subset size at most the positive budget. Each edge becomes a clause.
  Optional `inverted` lists the selectable indices. The cardinality bound
  is the floor of the base-two logarithm of the budget. Counts refer to
  all qualifying subsets. The native graph adapter separately computes
  minimum costs and counts of minimizers.

The solver uses binary elimination for parity, implication components for
width at most two and branching with unit propagation otherwise.
`verify case.json result.json` checks the source witness on yes and reruns
the decision on no. [Coloring.md](Coloring.md) explains the smaller
decision construction. A size bound does not imply comparable solve time.
Explicit tables, numerical domain sizes and variable counts enter the
cost. Unbounded problems need a justified finite representation first.

## Engine integration and exact work

Place the modules from the EngineArithmetic edition of the Universal
Engine on the Python module path. Run `python check_engine.py` for the
integration tests. Importing `route_engine` registers new atoms without
replacing the native graph handler. Use `python route_engine.py solve case.json`
or a portfolio atom such as
`{"kind":"reduction","problem":{"kind":"subset_sum","weights":[4,2,3],"target":5},"limit":100}`.
The wrapper can also route existing graph inputs. Its optional record
limit controls the SAT or binary system output. The Engine's observation
budget still prices queries separately. An unavailable route gives no
negative inference.

```python
import graph_count

p = {"kind":"cnf","n":3,"clauses":[[1,2,3],[-1,2]]}
work = graph_count.costs(p, limit=1000)
assert work == {"3sat":14,"3color_count":3603,"independent_set":278}
result = graph_count.count(p, limit=1000, max_work=10000)
assert result["count"] == 5 and result["target"] == "3sat"
assert graph_count.verify(p, result, 1000, 10000)
```

The first cap filters target sizes before building candidates. The second
caps forward local assignments under the Engine's default elimination order.
The counter chooses the least work among eligible routes, or accepts a
specific `target`. It returns the checked tables and a source witness when
the count is positive. Exceeding either cap can rule out a computation
without deciding feasibility.
