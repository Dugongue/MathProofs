# Finite decisions with both arithmetic and real parameters

Consider a hidden natural number $n$ and a real $x\in[0,1]$. A measurement chooses $i\in\mathbb N$ and $t\in\mathbb R$ and returns the bit

$$
[n=i]\land[x\ge t].
$$

Return an integer $a=n$ and a real $y$ within $1/4$ of $x$. With $n\le k$ every design $k$ succeeds. If every integer used in a query or reply must also be at most $m$, the exact feasibility region is $m\ge k$. Indeed one must be able to return $k$. Conversely test $t=0$ for each possible integer and use $t=1/2$ for the identified one. Removing the restriction $n\le k$ makes any finite strategy impossible. The [solver](Source.md) computes these answers over unbounded integer parameters.

## Result

Take a finite collection of binary query types, each of fixed nonnegative integer cost, and a finite collection of reply types. The design, hidden world, query parameters and reply parameters can each have arbitrarily many natural and real coordinates. Domains depend only on the design and the corresponding parameters. The design must be allowed and the legal world set nonempty. All predicates are finite Boolean combinations of the following.

* Automatic tests on natural variables, including [coefficient arithmetic](../CartierLogic/Cartier.md) and [growth quantifiers](../AutomaticGrowthQuantifiers/Quantifiers.md) in a common digit base.
* Polynomial sign tests on real variables with rational coefficients.

There is no conversion of an unbounded integer to a real scalar. A strategy is a finite binary tree. Each node may choose fresh parameters using the previous bits. A leaf chooses one reply with its parameters. The worst total cost along a branch must respect the given budget.

**Theorem.** One can compute the set of successful designs for a fixed budget or with no budget bound. Both computations allow infinitely many available queries of cost zero and impose no depth bound. A finite digit automaton selects a quantifier-free real formula for the successful designs. The same conclusion holds if an extra free natural coordinate limits the size of all integer query and reply parameters. One can decide whether a finite strategy ever works, and if so compute the least price over designs.

## Why one bound is enough

A finite tree mentions only finitely many integer query and answer parameters. Hence one may existentially choose a **single** natural $m$ bounding all such coordinates throughout the tree. This does not restrict the hidden integer coordinates or the design. For now fix both $m$ and the design. In the unpriced question regard all probes as free.

Take the product closure of legal records consisting of the bits of all allowed bounded-integer queries and validity of every allowed bounded-integer reply. The real parameters are still unrestricted within their domains. We claim the limiting records are exactly those obtained by keeping an ordinary hidden integer tuple and using a [real sign flag](../FiniteRealStrategies/README.md) for the real world, with legality evaluated by the same rule.

Indeed there are only finitely many digit atoms as functions of the hidden tuple after substituting the integer probe and answer parameters in the box $[0,m]$. Internal digit quantifiers in any atom have already been interpreted. Partition the integer tuples by these finitely many bits, and take one ordinary representative per nonempty cell. Within a cell every real world gives identical bits and legality for all representatives. Closure commutes with this finite union. For each representative the flag theorem applies to the finite family of world monomials in all real predicates. Its description includes every limit, and each legal flag can reproduce any finitely prescribed coordinates on some actual legal real world. This proves the claim. **No enumeration of the box or representatives is needed in the algorithm.**

## Uniform decision without knowing the bound

Write $v,w$ for pairs of actual hidden integer tuples and realizable legal flags. For each $v$ restrict $w$ by requiring agreement at all permitted free questions with integer parameters at most $m$. This is a first-order test. It quantifies over the integer and real parameters of a single query at a time.

Apply the [compact free-query argument](../FreeRealStrategies/README.md). A finite strategy exists for the given budget if and only if for every $v$ one paid tree works on the whole restricted class of $w$. Necessity follows by continuity of the finite tree on records and pruning all free nodes. For sufficiency, a paid tree that works on one fiber fails on a compact set whose projection misses that free word. A finite free neighborhood avoids the failure set. A finite subcover supplies one finite free scan for all fibers.

Express the paid-tree condition by induction on budget. At each node either choose an allowed bounded-integer reply valid throughout the current class, or choose an affordable positive-cost question in the box and require success with the reduced budget on both subclasses. Use the same parameters on the two sides of this split. In the no-budget problem all queries have already been put into the free part, so only the reply case remains. The construction preserves every universal test over hidden integer tuples and every flag. In particular the representative for a cell never needs to be chosen by the decision maker.

This produces a formula with $m$ and the design as free variables. It uses just the two original sorts and their separate atoms. The flag evaluations introduce real polynomial operations alone. The [digit automaton with real output sets](../RealAutomata/README.md) eliminates the quantifiers including, if desired, the outer existential quantifier on $m$. It decides nonemptiness. After a positive unpriced decision, try successive integer budgets until the first success. A finite strategy has finite price, proving termination.

## Scope

This is a mathematical proof with executable decisions and replay. The output gives design regions and the optional cap relation. The implementation does not extract a mixed tree. Alphabet sizes grow exponentially with the number of simultaneous digit tracks, and the real elimination can require many variables. The point is a finite decision with no externally supplied cutoff.
