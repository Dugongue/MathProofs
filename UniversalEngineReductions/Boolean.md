# Boolean constraints with unique extensions

For every accepted instance, projection onto the first `n` variables is a
bijection from satisfying assignments of the generated CNF to source
solutions. The inverse evaluates the added gates. In particular, this step
preserves the number of solutions even when some inputs are unused. A later
reduction needs its own counting guarantee.

## Input

The following are five separate instances. A signed literal `-i` denotes the
negation of bit `i`, with indices starting at one. All rows are simultaneous.
Repeated occurrences count separately. Source witnesses list the input bits
in order, using booleans or integers 0 and 1.

```json
{"kind":"subset_sum","weights":[4,2,3],"target":5}
```

Select a subset of positions with the stated weight. The witness
`[0,1,1]` selects 2 and 3. Equal weights at distinct positions remain
distinguishable.

```json
{"kind":"cardinality","n":4,"op":"<=","bound":2}
```

Compare the total number of true inputs with the bound. The allowed
comparisons are `<=`, `>=` and `=`.

```json
{"kind":"parity","n":3,"rows":[[[1,-2,3],1],[[2,3],0]]}
```

Each row specifies a list of literals and the required parity of their sum,
an integer 0 or 1. Empty sums have parity 0.

```json
{"kind":"circuit","n":2,"gates":[["xor",1,-2],["not",3]],"outputs":[4]}
```

Gate number `j` defines variable `n+j` and may use signed inputs and
earlier gate results. The operations are unary `not`, binary `and`, `or`,
`xor`, and ternary `maj` (majority) and `xor3` (odd parity). Every signed
output literal must hold. Here the circuit accepts exactly unequal inputs.

```json
{
  "kind":"boolean",
  "n":3,
  "constraints":[
    ["pb",[2,1],[1,-3],">=",2],
    ["card",[1,2],"=",1],
    ["xor",[1,2],1],
    ["clause",[1,2,-3]]
  ]
}
```

The first row requires $2x_1 + (1-x_3) \ge 2$. The other rows specify a
cardinality comparison on selected literals, a parity equation and a
disjunction. An empty disjunction is false. Weights are nonnegative integers
and bounds may be any integers. To express a negative coefficient $-a$ on
a literal $x$, use $a(1-x)$ and increase the right side by $a$.
For instance, $2x-y \le 0$ becomes $2x+(1-y) \le 1$.

## Construction and proof

Each fresh gate has a CNF definition in both directions. For AND the clauses
say that a true output forces both inputs and two true inputs force the
output. OR is dual. For majority every pair of matching inputs forces its
common value, which determines the output. The XOR clauses forbid each
input pattern together with its incorrect output. NOT forces opposite bits.
These rules remain exact when inputs coincide or occur with opposite signs.
Induction in creation order gives a unique assignment to the gate variables
for each fixed input. A parity row chains binary XOR gates and fixes its last
bit. A clause is copied unchanged.

For a weighted sum, put a wire for literal $x$ in each column $j$ where its
weight has binary digit 1. A wire in that column contributes $2^j x$.
A full adder replaces three wires by their parity in the current column and
their majority in the next column. A half adder does this with XOR and AND
for two wires. In both cases the number of true inputs equals the sum bit
plus twice the carry bit, so the weighted value is invariant. Processing
from low to high leaves one bit per nonempty column. Empty columns are
constant zero. If $W$ is the sum of weights, the binary length of $W$
suffices since even the formal all-ones wire sum is $W$.

For equality, fix each sum bit. For a lower bound $k$, negate each input
literal and use upper bound $W-k$. For an upper bound, start with a true
flag meaning the already processed low part is at most the corresponding
part of the bound. At the next more significant bit $s$, replace the flag
by its conjunction with $\neg s$ when the bound bit is zero, and by its
disjunction with $\neg s$ when that bit is one. The highest differing bit
decides the comparison, proving the invariant. Require the final flag.
Out-of-range comparisons reduce to truth or the empty clause. Thus the
additional requirements accept the unique extension exactly when the
source constraints hold.

Several inexpensive cases bypass addition. To force zero or the maximum
sum, fix each literal with a positive coefficient. An upper bound one below
the full cardinality forbids the all-true vector by one clause. For at most
one true literal among up to six, forbid every pair by a binary clause.
For longer rows maintain the OR of the prefix and forbid it from being true
together with the next literal. Exactly one also requires a true literal,
using the disjunction of the final pair of wires in the prefix construction.
Complementing the literals handles the corresponding bounds on false bits.
All these conditions apply to occurrences even when literals repeat.

## Cost and replay

For the adder construction with $P$ initial wires (total population count
of the weights) and $B$ bits
in $W$, at most $P$ full adders occur since each removes one wire globally.
There is at most one half adder and at most one comparison gate per column.
The number of fresh variables is at most $2P+3B$. A full adder uses 14
clauses with 50 literal occurrences, a half adder uses 7 with 19, and a
comparison gate uses 3 with 7. Pins add at most $B+1$ clauses. Cardinality
uses unit weights. An at-most-one prefix on $n>6$ terms uses $n-2$ gates
and $n-1$ binary exclusions. Thus output size in variables, clauses and
occurrences is linear in declared input variables, rows, gates, explicit
occurrences and coefficient bit lengths.
Compact cardinality with only `n` supplied has cost linear in its numerical
value. Literal indices themselves require space to serialize.

`estimate` returns the exact variable, clause and literal counts.
`widths` returns the clause width histogram. Both count without emitting
CNF. A column with $t>0$ wires uses $\lfloor(t-1)/2\rfloor$ full adders
and one half adder exactly when $t$ is even, producing $\lfloor t/2\rfloor$
carries. This permits preflight of a compact cardinality comparison using
only logarithmically many column counts.

```python
import boolean

p = {"kind": "subset_sum", "weights": [4, 2, 3], "target": 5}
route = boolean.compile_problem(p)
variables, clauses = route.cnf
bits = route.encode([0, 1, 1])
assert route.decode(bits) == (False, True, True)
assert boolean.estimate(p) == (variables, len(clauses), sum(map(len, clauses)))
```

Run `python -m unittest test_boolean` for small exhaustive checks, including
enumeration of every CNF extension for selected instances.
