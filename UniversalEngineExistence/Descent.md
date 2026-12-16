# Synthesizing invariants, progress and theorem coverage

## Contract

A `descent` problem has nonnegative integer state variables, a domain
predicate $D$, a relation $M$ between current and next states, and
named rules with guard predicates $G_j$. The field `moves` specifies
$M$. Both its endpoints are restricted to $D$ by definition. The caller
supplies the following mathematical interpretation.

1. Every unfinished concrete state under consideration has a description
   in $D$. There is an initial state unless the conclusion already holds.
2. Each available rule establishes that the corresponding concrete
   states satisfying its guard admit either a solution or another
   unfinished state described in $D$ and related by $M$.
3. The initial and terminal interpretations have the intended semantics.
   If a solution is needed at the starting state, transitions must
   preserve solvability in the backward direction.

The last two requirements are theorem hypotheses. A bare integer
relation cannot establish their truth about a new mathematical domain.
The [allocation adapter](Progress.md) fixes these interpretations
and gives the supporting arguments. Its checker regenerates the
predicates from the source problem.

If the guards cover $D$ and every allowed move strictly reduces a
lexicographic tuple of nonnegative integers, every starting state has
a solution. Otherwise choose a counterexample with least tuple. A rule
applies to it. Its solution branch is impossible and its transition
branch contradicts minimality. Equivalently one may take any applicable
rule and iterate to completion.

## Discovery from the transition relation

Write $z=y-x$ for the difference across a transition. Conserved linear
forms are exactly the vectors in the rational nullspace of all such
differences. To find them the engine starts with an empty list of
example differences.

* Find an integer basis over the rationals of the rows orthogonal to
  the examples, by rational row reduction and denominator clearing.
* Ask integer elimination for a transition on which some basis row
  changes. If one exists, add its difference. It is independent of
  all previous differences, so this step occurs at most $d$ times in
  dimension $d$.
* Otherwise the entire basis is conserved. Every true invariant must
  also be orthogonal to the examples, proving completeness within this
  language. An arbitrary constant offset has no effect on conservation.

For termination, search sums of nonempty subsets of the counters.
Keep a sum that never increases and sometimes strictly decreases.
Restrict the transition relation to equality in that sum and repeat.
Each new sum acts nontrivially on the remaining differences, so it
is independent of the selected sums. After at most $d$ successful
steps either no transition survives or the search is stuck. If there
is a lexicographic ranking of this form, the greedy choice is safe.
Restricting to equality cannot invalidate an existing ranking on the
remaining transitions. Its first component with a nonzero change would
be another admissible candidate.

Coverage is an integer satisfiability question for
$D(x)\land\bigwedge_j\neg G_j(x)$. If the full set covers, try
deleting guards in sorted order until the retained set is inclusion
minimal. This gives no minimum-cardinality claim. If coverage fails,
keep all guards and exhibit a state outside every guard. Verification
checks coverage of the retained rules and does not require minimality.

## Reusable input

The variables are distinct strings. Append `_next` to refer to the
second endpoint within `moves`. Formulae use Boolean constants, lists
beginning with `and`, `or` or unary `not`, and atoms
`[op,coefficients,rhs]` for integer linear comparison with
`<`, `<=`, `=`, `!=`, `>=` or `>`. The coefficients are a map from
variable names to integers. Congruence and its negation take the form
`["mod",coefficients,rhs,positive_modulus]` and the same with `nmod`.

For example, while a queue or a leaf list is nonempty, expand one
queued job into two leaves or process one leaf. The total count can
increase. The engine synthesizes an ordered pair and removes the
redundant guard.

~~~python
import descent
p = dict(kind="descent",variables=["queue","leaf"],
         domain=[">",{"queue":1,"leaf":1},0],
         rules={"expand":[">",{"queue":1},0],
                "process":[">",{"leaf":1},0],"unused":False},
         moves=["or",["and",["=",{"queue_next":1,"queue":-1},-1],
                            ["=",{"leaf_next":1,"leaf":-1},2]],
                     ["and",["=",{"queue_next":1,"queue":-1},0],
                            ["=",{"leaf_next":1,"leaf":-1},-1]]])
r = descent.solve(p)
assert r["answer"] and descent.verify(p,r)
assert r["rank"] == [[1,0],[0,1]]
assert r["selected"] == ["expand","process"]
~~~

The generic answer concerns guard coverage once a ranking has been
established. A negative answer includes an uncovered point. Missing
a ranking or running out of queries produces `unknown`. Arithmetic
replay checks the final no-change, no-bad-step and coverage queries.
It also checks membership of every example transition and recomputes
the nullspace. It does not repeat the heuristic ranking search.

The limit counts decision calls in synthesis. Witness extraction,
projections within a call and verification have no corresponding time
or space cap. Subset enumeration can be exponential. All numerical
certificates use integer arithmetic or exact rational elimination.
