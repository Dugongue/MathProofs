# The geometry of proof and complexity

What changes when a problem has a short description but the space it describes is enormous? We study a single question about a short loop. Can it be filled, how far must the filling reach, and how much area must it use?

The first theorem places several complexity classes on one fixed two-dimensional complex. Its triangles have prescribed orientations and the coefficients in a filling must be nonnegative. The second construction dispenses with positivity and uses ordinary homology on an annulus. The last two proofs relate geometry to formal deductions, including theories whose theorem sets are undecidable.

| Question | Result |
|---|---|
| How do area and radius interact? | On the complex below, a unary area bound gives NP-completeness, a unary radius bound gives EXPTIME-completeness, and adding a binary area bound to the latter gives PSPACE-completeness. |
| [Can ordinary homology carry comparable information?](Annulus.md) | Even in a flag annulus, the inclusion of one square can encode any polynomial-space decision. Reading one coefficient of a fixed unique filling can do the same. |
| [Can the shape of a consistency region be prescribed?](ProofSpaces.md) | Every effectively closed set containing the all-true point occurs for a uniform family of true universal arithmetic sentences. The full classification depends on soundness. Exclusion times bound proof lengths. |
| [Can geometry remember individual proofs?](ProofCounts.md) | One planar graph of degree at most three records exact counts by proof length. A second reading keeps the underlying rooted shape constant and changes only binary transport. |

## 1. A fixed complex with several complexity thresholds

A **positive filling** of an oriented loop $L$ is a finitely supported two-chain $c$ with nonnegative coefficients in the given triangle orientations and $\partial c=L$. Its area is the sum of its coefficients, counting multiplicities. Its radius is the largest graph distance from a specified starting vertex to a vertex of a triangle in its support. Use the one-skeleton with unit edge lengths.

**Theorem.** There is a single connected, locally finite, bounded-degree simplicial complex $K$ of dimension two, with a word-automatic presentation and a family of marked oriented squares $L_z$ indexed by finite words. The only inputs are $z$ and the indicated bounds. All bounds are inclusive. The following are completeness results under polynomial-time many-one reductions, with logspace reductions sufficient for the P row.

| Allowed launches | Area bound | Radius bound | Complexity |
|---|---|---|---|
| Deterministic mode | Unary | None | P-complete |
| All | Unary | None | NP-complete |
| All | Binary | None | NEXP-complete |
| All | Binary | Unary | PSPACE-complete |
| All | None | Unary | EXPTIME-complete |
| All | None | Binary | 2-EXPTIME-complete |
| All | None | None | Computably enumerable complete under computable reductions |

Every row holds unchanged for nonnegative integer, rational or real coefficients. In fact at **each** radius including infinity, the minimum positive filling area, when finite, is attained by an integral chain. No claim here allows negative coefficients. The labels orient individual triangles and need not come from a global surface orientation.

## 2. A geometric realization of finite proof trees

Take types $v$ with rules of the forms
$$
v\to (),\qquad v\to w,\qquad v\to(w_1,w_2).
$$
A finite proof tree uses one rule at its root and supplies a subtree for each listed child, with repetitions counted. Distinct rules at the same type give alternatives. A type with no rule cannot start a proof. Assume bounded numbers of rules entering and leaving each type, counting occurrences.

Give each type a disjoint oriented square $L_v$. A rule is a triangulated disk, cylinder or sphere with three open disks removed, respectively. Glue its boundary squares to the indicated type squares so that its oriented boundary is

$$
L_v-\sum_{w\text{ in the child list}} L_w .
$$

Use fixed triangulations for the three pieces. For example, start with triangulated spheres and remove interiors of one, two or three disjoint quadrilateral patches, each made from two adjacent triangles, after sufficient subdivision. Give every boundary component a separate square collar, splitting the four rectangles of that collar by diagonals. Thus the only edges between vertices on the attaching rims are rim edges. To avoid any identification of rims of a single piece, replace each child occurrence by a distinct intermediate type with a unary rule leading to the original child. We count these new rules in all weights below. All pieces are connected through their interior edges in the triangle adjacency graph. Their interiors are private. This gives a simplicial complex of bounded degree.

Assign each rule $a$ the positive integer weight $w_a$ equal to its number of triangles. A proof tree fills its root square by adding its pieces, and its area is the sum of the rule weights. Conversely an interior edge forces equality of the two incident coefficients. Every filling therefore has a constant coefficient $x_a$ per piece. Its boundary condition is exactly
$$
\sum_{a\,:\,\operatorname{parent}(a)=v} x_a
-\sum_a m_{av}x_a=\mathbf1_{v=r},
$$
where $m_{av}$ counts children of type $v$ and $r$ is the requested root. A radius cut simply disables pieces not wholly inside the ball.

**Minimum area identity.** Restrict attention first to the finite set of rules with positive coefficients in any given filling. Let $D_v$ be the least weight of a proof tree there, or infinity if none exists. For a finite cutoff $M>0$ put $p_v=\min(D_v,M)$. For every supported rule,
$$
p_{\operatorname{parent}(a)}\le w_a+\sum_v m_{av}p_v .
$$
Indeed if one child costs at least $M$ this follows at once, and otherwise optimal child trees can be attached. Multiply by $x_a$ and sum. The boundary equation gives
$$
p_r\le\sum_a w_ax_a.
$$
Taking $M$ larger than the right side proves that the support contains a proof of no greater cost. The reverse direction already holds by addition of pieces. Thus the minimum over all real positive fillings is exactly the minimum over finite trees, including under a radius restriction. This proof does not assume acyclicity of the rules.

In particular a finite radius cut admits an exact geometric dual. Give each type a nonnegative real price $p_v$ and impose the displayed price inequality for every enabled piece. The supremum of the price of the requested square is the minimum area, with infinity allowed. The proof just given supplies feasible prices by truncating the least tree costs on the entire cut, and summing the inequalities against any filling proves the reverse bound. At a finite optimum an integral price vector suffices. One can also choose an optimum that uses at most one rule per parent type. Fix a minimizing rule at each type of finite cost. Costs decrease strictly from parent to each child because the piece weights are positive, so the resulting choices terminate. In particular repeated occurrences in different branches can share the same rule while still paying its full multiplicity.

There is a dual certificate when no tree exists. Assign value one to types with no finite proof and zero to the others. Every rule with parent of value one has a child of value one, so this assignment evaluates every rule boundary nonpositively and the requested boundary positively. On an infinite complex the certificate need not be computable.

## 3. A single automatic presentation

A word-automatic presentation here means that names form regular languages and all incidences, including orientation data, are recognized by finite automata reading names synchronously with end padding. The automata are fixed independently of the launches and bounds.

Use the configurations of one fixed universal alternating multitape machine. An accepting halt supplies a nullary rule, a rejecting halt none, a deterministic step one unary rule, an existential choice alternative unary rules and a universal choice one rule with two children. Use binary branching. A separate initial mode restricts the interpreter throughout to deterministic instructions. The starting configuration for $z$ contains its program and input with blank work tapes. Invalid programs may reject. Merely existential programs are also available.

Here are implementation details of the mathematical simulation.

* Encode the control and the finitely many tapes on parallel tracks with one marked cell per head and no trailing blank columns beyond the last required cell. The machine has a fixed alphabet and finite control. A step changes only the scanned symbols, control and adjacent head marks. All tests are synchronous regular relations, allowing end padding. A step changes name length by a bounded amount. There are boundedly many predecessors since a reverse step needs only a transition choice and the old scanned symbols.
* Universality can use an ordinary interpreter scanning the finite program for a matching entry, simulating a tape step, and entering the indicated choice state. For each fixed simulated program the time overhead is polynomial in the simulated time and input length and the space overhead is polynomial in the space and input length. In particular the interpreter does not retain the whole history. One may use a single encoded work tape with marked heads and full sweeps for each simulated step.
* An intermediate type is named by the parent configuration, its rule option and child slot. Private vertices of pieces have constant extra tags. The rim incidences use the one-step relations. All simplices therefore have regular presentations by finitely many tagged cases, including a list of the three oriented vertices for each triangle. The starting square and its first vertex are obtained by the fixed initial tape layout.
* Add an infinite rooted tree of all finite address words over the fixed naming alphabet, with edges appending a letter. Connect each old vertex to the tree vertex spelling its name by a single edge. Add no triangles on these edges. This makes the complex connected and gives a route to every vertex of short name. Degrees remain bounded. Equality of names and the append relation are automatic. The new edges do not affect any boundary equation.

If a filling has radius $R$, all its vertex names have length $O(|z|+R+1)$ because lengths change by a bounded amount per edge. Conversely triangles with names of length at most $s$ lie within radius $O(|z|+s+1)$ by the tree routes. These two estimates are the reason for including the address tree. Radius measures distance in this specified complex.

## 4. Upper bounds

With area bound $A$, a witnessing tree needs at most $A$ nodes. A nondeterministic machine can guess and verify it in time polynomial in $A+|z|+1$ using the fixed rules and the fact that the names grow at most linearly in the number of steps. This gives NP for unary area and NEXP for binary area. In deterministic mode there is only one path to follow, stopping when the cost is exhausted. This gives the P upper bound.

For radius $R$, enumerate the ball, retain whole rule pieces and close the finite set of types under the rule “add a parent if all children have been added”, starting with nullary rules. This gives exactly the types with a finite tree by induction on tree height. The ball and incident rules have at most $2^{O(|z|+R+1)}$ names, and can be obtained in time polynomial in that bound by enumerating names and testing adjacency. Thus unary radius gives EXPTIME and binary radius gives 2-EXPTIME.

For unary radius and binary area one must avoid storing an exponentially deep stack. Guess a rule at the current type and check its weight and radius. Membership of a vertex in the ball can be certified by guessing at most $R$ edges using polynomial space. Subtract the weight. For a unary child continue with the remaining budget. At a binary rule guess two positive budgets summing to the remainder, check the smaller child first while saving the larger task, then continue on that larger task without keeping a return record. The number of pending tasks is at most $1+\lfloor\log_2 A\rfloor$ for $A\ge1$, since each nested first task has at most half the previous budget. Unused area at leaves is allowed. Zero budget rejects. This is a nondeterministic polynomial-space procedure, hence a polynomial-space decision by Savitch's theorem.

Without bounds finite trees can be enumerated.

## 5. Lower bounds

In each reduction fix a program deciding or recognizing the chosen language and launch its interpreter on the input. All polynomial bounds below may depend on that fixed program. All no-instances lack any accepting tree, even without bounds.

* Deterministic polynomial time, nondeterministic polynomial time and nondeterministic exponential time give respectively polynomial, polynomial and singly exponential path weights. Supply the corresponding bounds in the indicated encodings. A sufficiently large fixed polynomial in the input length can be printed in unary in logarithmic space.
* A deterministic polynomial-space decider has polynomial-length configurations and halts within singly exponential time, since repetition would preclude halting. Hence unary radius and binary area suffice.
* Alternating polynomial space captures EXPTIME, and alternating space $2^{n^{O(1)}}$ captures 2-EXPTIME by the space-time theorem of [Chandra, Kozen and Stockmeyer](https://research.ibm.com/publications/alternation). The interpreter's configurations and their pieces lie within polynomial and singly exponential radius respectively. No area bound is imposed here.
* A recognizer of an arbitrary computably enumerable set gives a finite path exactly on its positive inputs.

This proves the table. It concerns decisions at the indicated resolutions of one fixed space. The reduction has no access to the answer when it chooses a launch.

## 6. Area can be doubly exponential in radius

Inside a radius $R$ ball there are at most $2^{O(R+1)}$ types represented by whole rules, since the degree bound is constant. Every provable type there has a tree of height at most the number of represented types, by the closure construction. Binary branching and bounded piece weights therefore give area at most $2^{2^{O(R+1)}}$.

For the opposite direction use one fixed program on input $1^m$. Maintain an $m$-bit counter, initially all ones. At zero accept. Otherwise decrement and universally require two copies of the continuation. The copies can differ by a temporary control state before merging. The program has only these forced rules. A fixed interpreter for this program can use linear space by storing the program and counter on tape and sweeping them for each step. Every accepting tree has at least $2^{2^m-1}$ leaves, while a filling exists inside radius $O(m+1)$. The minimum area identity shows that fractional coefficients cannot remove the cost. Thus even when only exponentially many distinct locations are available, repeated use can force doubly exponential mass.

## 7. What a proof means here

For a computably enumerable theory with an effective proof checker, launch a program guessing a finite proof string and checking it against a given sentence. Certificates for uses of enumerated axioms may be included in the proof. A finite positive filling exists exactly for a theorem of that theory. Its minimum area is the minimum weighted accepting path cost, including verification. This states provability relative to the chosen calculus. It gives no decision procedure for unrestricted truth.

For related connections between computation and filling functions in finitely presented groups see [Sapir, Birget and Rips](https://annals.math.princeton.edu/2002/156-2/p01). Our space is infinite with a finite automatic description and the orientation restriction is essential to the proof. For background on automatic configuration graphs see [Khoussainov, Nies, Rubin and Stephan](https://www.cs.auckland.ac.nz/~nies/papers_till_09/KhoussainovNiesEA_AutomaticStructuresRichnessLimitationsJOURNAL.pdf).
