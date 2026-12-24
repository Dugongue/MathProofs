# Repetition at depth one

[Cantone, §9](https://arxiv.org/html/2612.34346v2) asks what happens when depth one and repetition of single element types are required together. We separate the case with concatenation alone from the case allowing choice. We use the absolute constraints of [Arenas, Fan and Libkin](https://doi.org/10.1137/050646895). The root occurs once, children are leaves, attributes mentioned are mandatory and their value domain is unbounded. Keys are nonempty. A unary foreign key requires the source values to occur in a specified unary target key. Required target keys count toward the key restriction.

A root expression here is a concatenation of explicit letters and stars of fixed nonempty words. Primary means at most one key per type. Disjoint means different keys on a type use disjoint attributes. All P and NL completeness statements use logspace reductions.

| Root expression | Primary | Disjoint |
| --- | --- | --- |
| Stars of single letters | NL-complete | P-complete |
| No repeated letter within or across starred words | P-complete | P-complete |
| Stars of words of length at most two | NEXPTIME-complete | NEXPTIME-complete |
| Union allowed outside single-letter stars, with concatenation | NP-complete | NP-complete |

The third row holds even when the foreign-key graph has no directed path of length two and each letter occurs in at most two starred words. All lower bounds use keys of arity at most two. The last row includes the familiar no-star choice phenomenon. The distinction is whether the syntax permits a choice that changes the population vector.

## Exact population test

Let $`n_X`$ be the population of type $`X`$. Give each attribute $`a`$ a capacity $`c_a`$ equal to the minimum of the target populations of its outgoing foreign keys, or infinity when there are none. For $`n_X>0`$ the exact test is that all its capacities are positive and

```math
n_X\le\prod_{a\in K}c_a
```

for each key $`K`$ on $`X`$. Zero populations impose no demands. Necessity follows from distinct tuples. For sufficiency give every unary key precisely the initial segment of length $`n_X`$, using the same nested segments throughout. Each other key can use any $`n_X`$ distinct tuples from the box of its allowed initial segments, and nonkey attributes may use the first value. Infinite sides can be truncated to the largest population. Disjointness permits all assignments simultaneously. This handles multiple foreign keys on one attribute, including cycles.

## Single letters

With individual stars each type has a fixed mandatory count $`b_X`$ or can take any count at least $`b_X`$. The root is fixed at one. Truncating all counts at $`M=\max_X b_X`$ preserves the test. For a product of positive factors, truncating the product to $`M`$ gives at most the product of their truncations. Support is unchanged.

For disjoint keys start each variable population at $`M`$ and each fixed one at its prescribed value. Reduce each upper bound by the capacity test, using zero if any required capacity vanishes. Reject when a mandatory count cannot be met. The bounds are monotone functions of the populations, so no feasible capped assignment is lost. After at most $`M`$ decreases per type the stable vector is itself feasible.

With primary keys, positivity is forced exactly on the closure of mandatory types along all foreign keys, in the sense that other types can be set to zero. Reject if this closure reaches a fixed zero. On the unary-key types draw only edges from the key attribute to target keys. For each positive unary-key type take the minimum of the initial capped upper bounds reachable in this graph, including itself. Every solution on the forced support is bounded above by these minima. They satisfy the key-edge inequalities simultaneously. Give positive types without unary keys the smaller required count $`\max(1,b_X)`$, since they cannot be targets. Check all lower bounds and capacities once. Failure excludes every solution, since the target sizes were maximized and all remaining demands minimized.

These tests are in NL. Reachability and its complement are in NL by the Immerman–Szelepcsényi theorem. A guessed minimum can be certified by a path and nonreachability of smaller bounds. The polynomially many tests can be performed in sequence reusing logarithmic space, multiplying with saturation at $`M`$. For hardness take directed nonreachability with distinct source and target. Use a unary key at every vertex and a foreign key per edge on that key. Require the source exactly twice and target exactly once. Star all other vertices individually. The count two propagates precisely along reachability, and all remaining vertices may have count one.

For P-hardness use monotone circuit value. Fixed inputs have counts one for false and two for true. Each gate has an individual star and a unary key. At AND send that key by foreign keys to both input keys. At OR add a disjoint binary key with one attribute pointing to each input key. A fixed population of two with unary key points to the output key. On counts capped at two, minimum implements AND and saturated product implements OR. Induction bounds every gate from above by its intended value, and the intended values themselves work when the output is true.

With union outside individual stars, guess the branches and use the preceding test. For hardness choose one of two literal types per variable, then one fresh occurrence type per clause from the alternatives for its literals. Each occurrence requires its literal type by a unary foreign key. The chosen types exist together exactly for a satisfying assignment. No stars are required.

## Disjoint words

Suppose each type occurs at most once in the collection of starred words. Write $`n_X=b_X+t_{j(X)}`$ with $`k`$ repetition parameters and $`t_0=0`$ for fixed types. Put $`m=\max b_X\ge1`$, $`L=m+1`$, $`D=(k+1)L`$. Leave parameters at most $`D`$ unchanged. Sort the higher ones starting from the sentinel $`D`$ and truncate each successive gap to $`L`$. New counts are at most $`D+kL+m<2D`$. Each decreased count remains at least $`D`$, and positivity is unchanged.

For a positive source, expand each finite key bound by allowing any one target per attribute. It suffices to preserve every resulting product inequality. A decreased factor with new cofactor at least two suffices by the bound $`2D`$. If a factor decreased and the cofactor is one, all other factors were already one. We need only preserve an inequality $`n_X\le n_Y`$. If $`X`$ lost at least as much as $`Y`$ this holds. Otherwise there is a truncated gap between their parameters, so the new parameter of $`Y`$ exceeds that of $`X`$ by at least $`L>m`$, also sufficient. Unchanged products and infinite capacities present no problem.

Start each parameter at $`D+kL`$ and decrease its upper bound for each linked type according to the population test minus the fixed offset. Check fixed types separately and reject on a negative bound. The preceding monotonicity argument gives a polynomial decision procedure. For P-hardness with primary keys replace each gate by a starred pair. Its first type carries only the gate test key and its second carries the unary key used by parents. The counts coincide. Counts above two may be capped at two simultaneously in this construction, since the pairs have zero offsets. This proves the second row.

## Shared letters in pairs

Normalize PQ using linear addition chains, moving negative terms across and introducing slacks, to equations $`x+y=z`$, $`x=y`$, $`x=0`$, $`x=1`$ and products $`p\le qr`$. This costs polynomial size even with binary coefficients. For each variable use a starred pair $`(S_x T_x)^*`$ with distinct unary-key types of common count $`x`$.

For each linear inequality between sums, including each direction of an equation, create unary-key types $`L,R`$ with a foreign key from the key of $`L`$ to that of $`R`$. For each left occurrence of $`x`$ use a fresh pair $`(C L)^*`$ with a foreign key from $`S_x`$ to $`C`$ on their unary keys. Its contribution is at least $`x`$. For each right occurrence use $`(C R)^*`$ with a foreign key from $`C`$ to $`T_x`$. Its contribution is at most $`x`$. Constants contribute literal occurrences. If either side is empty, add one literal occurrence to both sides of that comparison. Thus the intended left sum is at most the count of $`L`$, which is at most the count of $`R`$, which is at most the intended right sum.

For $`p\le qr`$ use $`(C U)^*`$ with a unary key on $`C`$ targeted from $`S_p`$, and a binary key on $`U`$ pointing separately to $`T_q,T_r`$. This forces $`p\le n_U\le qr`$. Conversely take each contribution exactly equal to its variable and apply the population test. Every foreign key runs from a pure source to a pure target. First letters are fresh and distinct from all tails and constants, so the expression can be made deterministic by putting the constants last. Each linear side has at most two variable occurrences. Membership follows from Cantone's Corollary 16, or directly by the population test with products expanded by auxiliary upper bounds. This proves the third row. $`\square`$

## A parallel theorem for a single linear set

In [Cantone, Theorem 21](https://arxiv.org/html/2612.34346v2), the vector subject to product bounds is $`b+\sum t_i g_i`$ with binary base and generators and natural coefficients. The following classifications use only atoms on coordinates.

* **Singleton supports give NL-completeness.** Cap at one. Positivity propagates from base ones along both factor edges. Reject precisely when a fixed zero is reached. Encode a directed edge by $`x\le y\cdot1`$ using a fixed one.
* **Disjoint supports give P-completeness.** The gap argument applies directly. For hardness use free singleton gate coordinates and bound AND by two separate inequalities against inputs times one, OR by their product. False inputs are fixed one, true inputs are free. A single extra generator gives the pair $`t,1+t`$. Enforce $`1\le t\cdot1`$ and $`1+t\le\mathrm{output}\cdot1`$. Every false gate is bounded by one and true gates can simultaneously take two. Thus even one nonsingleton generator suffices.
* **The edges of one path give NEXPTIME-completeness**, allowing two extra fixed coordinates zero and one. Use isolated edges with one unused endpoint for variables. Each addition $`x+y=z`$ uses a fresh two-edge path whose coordinates are $`a,a+b,b`$. Identify these with $`x,z,y`$ by inequalities in both directions against a fixed one. Keep product constraints directly. All vertices on the paths have base zero. Join consecutive paths by two edges through a new vertex required to be at most $`0\cdot1`$. Both added coefficients must vanish. This leaves one path, base of weight one and the same projected solutions. Membership is immediate by naming the coefficients as linear variables. $`\square`$
