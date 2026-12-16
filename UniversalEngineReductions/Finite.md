# Finite-domain problems

Each solution assigns a nonnegative integer to each variable, in input order.
Indices start at zero. The following unit-duration schedule assigns job 0 a
strictly earlier slot than job 1 and keeps jobs 0 and 2 apart.

```python
import finite

p = {"kind": "scheduling", "slots": [[3, 4], [4, 7], [4, 3]],
     "before": [[0, 1]], "conflicts": [[0, 2]]}
assert finite.estimate(p) == (6, 9, 18)
route = finite.compile_problem(p)
assert route.decode(route.encode([3, 4, 4])) == (3, 4, 4)
```

## Inputs

Explicit domains are arrays of distinct nonnegative integers. The empty
domain makes the problem infeasible. Every constraint must hold.

| `kind` | Fields and semantics |
| --- | --- |
| `csp` | `domains` lists explicit domains. `constraints` contains the objects described below. |
| `scheduling` | `slots` lists each job's domain. Optional `conflicts` and `before` list pairs requiring distinct and strictly increasing slots respectively. |
| `list_coloring` | `lists` gives one domain per vertex. Each pair in `edges` requires different colors. |
| `homomorphism` | Source and target have `n` and `target_n` vertices. Each pair in `edges` must map to a pair in `target_edges`. Both graphs are undirected unless `directed` is true. Loops are permitted. |
| `graphs` | Engine feasibility input with optional `task` equal to `"csp"`. Each entry of `domains` is a positive cardinality with values starting at zero. Each object in `constraints` has distinct indices in `scope` and a table `allowed`. An optional `order` must be a permutation and does not affect feasibility. Costs and budgets are outside this adapter. |

For `csp`, a binary constraint has a two-index `scope` and `op` equal to
`eq`, `ne` or `before` for equality, inequality or strict increase. A table
constraint uses `allow` or `forbid`, an ordered `scope` and an array `rows`.
Every row must belong to the product of the scoped domains. Repeated indices
are allowed. Membership tests use the actual tuple in scope order. Duplicate
rows have no effect. An empty scope has just one possible tuple, `[]`.

```json
{"kind":"csp","domains":[[0,1],[2,3],[0,1]],
 "constraints":[{"op":"allow","scope":[0,1],"rows":[[0,2],[1,3]]},
                {"op":"forbid","scope":[1,2],"rows":[[2,1]]},
                {"op":"ne","scope":[0,2]}]}
```

## Why the model count is exact

For each sorted domain of size $d$, use one bit per value and a clause
requiring at least one choice. The first bit represents the first prefix.
For each interior bit $x$, with previous prefix $p$, forbid $p$ and $x$
together and define a fresh $q$ by $q \iff p \lor x$. The three defining
clauses force exactly one value for $q$. Finally forbid the previous prefix
and last bit together when $d\ge 2$. Induction makes every prefix the OR of
its choices and excludes every pair of selected values. With
$h=\max(d-2,0)$ this uses $d+h$ variables, one width-$d$ clause,
$3h+[d\ge 2]$ binary clauses and $h$ ternary clauses.

An allowed table with $r$ distinct rows of length $k$ uses $r$ selector
bits, one width-$r$ clause and $rk$ binary implications from a selector to
its required choices. At least one row must match. Only the matching row
can be selected, so every valid choice has exactly one extension. A
forbidden table instead gets one width-$k$ clause per distinct row denying
its conjunction. These arguments include empty tables and empty clauses.

Equality sends each first-domain choice to the identical second-domain
choice, denying it outright if absent. Disequality forbids each shared
value pair. For strict order, selecting a second-domain slot forces the
prefix of first-domain slots strictly below it. Empty prefixes forbid the
selection and full prefixes need no clause. Thus each binary rule uses at
most a linear number of literals in the two domain sizes. Together these
constructions give a bijection between source witnesses and CNF models.
Further reduction to coloring need not preserve counts.

`widths` returns the clause histogram. `estimate` computes variable, clause
and literal counts without emitting clauses. Homomorphisms use one copy
of the target relation per source edge in the CNF, so output size is
$O(n(1+m)+e(1+t))$ for $m$ target vertices, $e$ listed source edges and
$t$ distinct directed target pairs after symmetry expansion. This is
linear for a fixed target. Integer domain sizes can describe exponentially
many choices in their bit length. Check estimates before compiling.
