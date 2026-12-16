# CNF to graph 3-coloring

For every finite CNF formula, the graph produced by `compile_cnf` admits a
proper 3-coloring exactly when the formula has a satisfying assignment.
Every satisfying assignment extends to a coloring. Every proper coloring
decodes to a satisfying assignment, even after the colors are permuted.

```python
from color import compile_cnf, estimate

cnf = (3, ((1, -2, 3), (-1,), (2, 3)))
reduction = compile_cnf(cnf)
order, edges = reduction.graph
assert estimate(cnf) == (order, len(edges)) == (16, 28)
colors = reduction.encode((False, True, True))
assert reduction.decode(colors) == (False, True, True)
```

Literals use signed one-based variable numbers. Graph vertices start at
zero, and each unordered edge appears once with its smaller endpoint first.
Colors are integers from 0 through 2.

## Construction and proof

Start with a triangle whose vertices name the colors false, true and base.
For each variable, join its two literal vertices to each other and to base.
They must receive opposite Boolean colors. A unit clause joins the indicated
literal to false. Any empty clause adds a single vertex adjacent to the
whole palette, making a proper coloring impossible.

For a clause of width at least two, combine the first two literal vertices
and then combine each successive literal with the preceding output. Each
step on inputs $x,y$ makes a triangle $a,b,z$ with extra edges $xa,yb$.
The vertices $a,b$ are fresh. The output $z$ is fresh except in the final
step, where it is the true palette vertex.

If both inputs are false, $a,b$ must cover the other two colors, forcing
$z$ false. Thus a clause with every literal false cannot reach the prescribed
final output. This implication suffices even though intermediate outputs
may take the base color in arbitrary colorings.

Conversely, choose each output as the Boolean OR of its two inputs. When
$x$ is true, give $a,b$ the colors false and base respectively. When $x$
is false, give them base and the Boolean complement of $y$. Each triangle
and both extra edges are then proper. For a satisfying assignment the last
output is true in every clause, as required. Repeated and complementary
literals need no special case.

## Exact size and scope

Let $n$ count variables, $u$ count distinct signed unit literals, $e$ be 1
if any clause is empty and 0 otherwise, and $m_k$ count clauses of width $k$.
The graph has

$$
|V|=3+2n+e+\sum_{k\ge2}(3k-4)m_k,
\qquad
|E|=3+3n+3e+u+\sum_{k\ge2}5(k-1)m_k.
$$

Each step contributes five distinct edges and two private vertices, with
one additional vertex for each intermediate output. Only unit edges can
repeat, and the construction coalesces them. `estimate` returns both
counts without building the graph. `estimate_widths` accepts a dictionary
of multiplicities and bounds $u$ by $\min(m_1,2n)$.

Construction and witness conversion take linear time in the explicit
variable, clause and literal counts, assuming constant-time word operations
and expected constant-time hash lookups. The graph builder appends neighbors
in increasing order. These are size and conversion guarantees. They imply
no bound on solver speed or preservation of the number of solutions.
For example, with the palette fixed and both inputs true, the last
triangle of a binary clause permits either ordering of false and base.
