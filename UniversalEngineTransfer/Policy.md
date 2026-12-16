# Checked policies for a continuum of inputs

A linear menu has $n$ rows and $n$ slots per pattern. Its input is a
list of nonnegative real vectors $v_0,\ldots,v_{g-1}$ of dimension $d$.
Each row $i$ uses vector $v_{h(i)}$. Equal indices mean the **same**
vector throughout the entire question, even across different patterns.
The problem asks whether

$$
 \forall v\quad\exists P,\pi\quad
 \bigwedge_i\ \bigwedge_{a\in P_{i,\pi(i)}} a\cdot v_{h(i)}\ge0,
$$

where $\pi$ is a permutation and the finite tables contain integer
normals. An empty slot test list accepts every vector. An empty list
of patterns fails at every input. Slots have capacity one.

Use kind `linear_menu` with fields `n`, `dim`, `groups` and `patterns`.
Group labels start at zero without gaps. Index the last field by
pattern, row, slot, comparison and coordinate. In this example both
rows can take slot 1. A shared vector always lets at least one row
take slot 0. With independent vectors both can lose slot 0.

~~~python
import transfer
p = dict(kind="linear_menu",n=2,dim=2,groups=[0,0],
         patterns=[[[[[1,-1]],[]],[[[-1,1]],[]]]])
for labels in [[0,0],[0,1]]:
    a = dict(p,groups=labels)
    r = transfer.solve(a)
    assert transfer.verify(a,r)
    assert r["answer"] == (labels == [0,0])
~~~

## Search and evidence

The state of each group is a list of strict inequalities. Begin with
positive coordinates only. Get one integer sample per group using
[the cone alternative](Cones.md). For each pattern make a bipartite
graph of passing slots at that common sample.

* If all graphs fail, store the sample and one Hall deficit for each
  pattern. Replay checks that each listed subset of rows has strictly
  fewer neighbors than members. No perfect matching can serve it.
* A sample matching proposes a response. To test a used comparison
  $a$, add $-a$ to the group's strict system. Infeasibility certifies
  the weak inequality throughout this state. The search also tries a
  matching using only edges already established this way.
* If a required comparison can fail, split that group by the sign of
  $a$. The sample satisfies the weak inequality and the existing
  system is open. A nonzero normal therefore also has a strictly
  positive side in that state. Each split fixes a previously unsettled
  sign. Finiteness of the menu gives termination without resource caps.
* At a leaf store the pattern and permutation. Every needed comparison
  either occurs directly in the state, is coordinatewise nonnegative,
  or has a nonnegative dependence refuting its strict negation. Replay
  checks these dependences by integer arithmetic. A zero normal is
  always true.

For interchangeable rows the input vectors must be independent and
every row of each table must be identical. When $b$ such rows have
the same state, a single cut has just $b+1$ occupations up to permutation.
Send the first $j$ rows to the positive side in child $j$. Replay checks
interchangeability, equality of current states and completeness of the
children. This works recursively because every permutation within the
block preserves ancestor restrictions and the response can be permuted
back. Decoding carries the permutation of original row identities.
For heterogeneous rows or shared groups only one group is split.

## Boundaries and replay

For a tie use the sign of the first nonzero coefficient of the cut.
This is the sign at $v+(\epsilon,\epsilon^2,\ldots,\epsilon^d)$ for
small positive $\epsilon$. The same perturbation works for all tests
and cuts in a finite tree, also at zero coordinates. Weak inequalities
at a fixed leaf persist in the limit. The decoded assignment is checked
on the unperturbed input. Equivalently, any failing profile has a
neighborhood of failures relative to the orthant because the winning
set is a finite union of closed sets. A positive integer failure suffices
by density and positive rescaling.

The policy checker reconstructs the original tables and traverses the
proof without invoking a matching or cone solver. Other evidence formats
have different trust costs. A direct SAT refutation is checked by
repeating the Boolean decision. Arithmetic replay rebuilds the cell
formula and checks its elimination trace. A concrete allocation needs
only a partition check and the original deletion comparisons.

## Allocation front ends

`efx_all` uses the [typed goods construction](Matching.md).
For `chores_all` entries are nonnegative additive costs. The owner of
slot $j$ must weakly prefer the cost of her own bundle **after any
one deletion from it** to the cost of each intact bundle $h$. Use
$x_h-x_j+e_t$ for each type present in $x_j$.
For `envy_all` the goods comparison is $x_j-x_h$ with no deletion.

For more items than agents and strictly positive rows, an empty slot
forces failure in all three models. For chores a holder of at least
two chores still bears positive cost after one deletion and compares
against zero. For ordinary goods envy the empty holder envies any
nonempty bundle. For at most as many items as agents, a singleton
placement works for either deletion model. For ordinary envy it
suffices to retain that pattern as well. If there are fewer items
than agents some agent must be empty, and at equality any other
pattern has an empty slot. These arguments justify pattern pruning for
the **universal decision** via positivity and closedness. The pruned
table need not describe all solutions at an individual boundary point.

## Learning a finite list of responses

The learning route can avoid constructing all Hall selectors and all
minimal infeasible subsets. It builds a Boolean relaxation of the
counterexample problem one clause at a time. A variable stands for
requesting a particular strict failure in one group. False leaves the
sign unrestricted. Begin with the empty conjunction.

1. Seek satisfying bits. For each group, require all requested strict
   failures simultaneously with strict positivity.
2. If a group is infeasible, the cone certificate identifies a nonempty
   subset of its requests with nonzero coefficients. Add a clause
   forbidding their joint selection. Store the subset and the dependence
   including the coordinate coefficients.
3. Otherwise use the resulting integer profile in every pattern. If all
   patterns fail, return ordinary Hall evidence. If one has a matching,
   add a clause requiring at least one strict failure among its assigned
   comparisons. Record that matching. An empty clause is allowed.
4. Repeat until a counterexample is found or the Boolean clauses become
   inconsistent.

Every genuine positive counterexample satisfies all learned clauses by
requesting exactly its true strict failures. Each new clause excludes
the current selection extended by false on new variables. A feasible
selection cannot admit a previously recorded matching at its realizing
profile. There are only finitely many matchings and request subsets,
so unbounded iteration terminates. At inconsistency the recorded
matchings alone cover the whole orthant by the boundary argument.
Replay regenerates their clauses, checks every dependence and decides
the final Boolean conjunction again. It needs neither cone search nor
matching search. Decoding tries just the listed permutations.

For three agents at supply $[2,2,1]$, the learning run records 21
matchings and 57 conflicts. On five distinct goods for three agents
the default policy budget and the learning scan budget both run out.
The latter budget is 64 times the specified limit in clause scans across
the learning run. This is a separate ceiling from the ledger record
budget and per-call cone limits.
