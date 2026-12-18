# Reusable ancestor forests and adaptive Cartesian lifting

The starting points are the finite grammar witness construction in
`LensWeightedGluing20261203` and the one-witness-per-observation argument of
`LensObservationCover.small_cover`. Here the signatures are resource vectors
ordered componentwise. The proof below is independent of any claim in the post.

## Exact reduction of simultaneous demands

On a finite simple undirected graph, consume two tokens on neighbors of v and
put one at v. Pebbling requires the same neighbor twice. Rubbling also allows
distinct neighbors. Fix total input budget B. For each v start with the
singleton vector e_v if B is positive. Repeatedly insert sums of vectors from
two allowed neighbors with sum of entries at most B, keeping only minimal
vectors at each v. Store a tree with each vector, with leaves the initial
tokens and an internal node for each move. Every successful insertion strictly
enlarges the upward closure inside the finite budget simplex. Termination
follows. There can be exponentially many vectors.

For demand d, take the Minkowski sum of d_v copies of each final frontier F_v.
An input p of mass at most B can meet d iff some vector in this sum is at most p.
For necessity, give each token its own identity. Trace the ancestry of distinct
final tokens meeting d. Consumed tokens cannot be reused, so these are
leaf-disjoint binary trees. Each subtree costs at most B. Induction at the
fixed point supplies a retained vector dominated by its leaf vector, including
when an earlier witness was pruned. For sufficiency, label disjoint initial
tokens according to the chosen vectors and execute the trees in postorder.
This proves the equivalence, including zero demand via the empty forest.

One can therefore precompute the same frontiers for every target distribution,
including arbitrary odd or even multiplicities. For M individually requested
solvable queries one needs at most M selected forests by choosing one per query.
This does not let two simultaneous outputs share a consumed leaf.

## Product consequences

For graphs G,H use columns indexed by H, each a G-configuration. To deliver
the same H-demand d in every G-row, choose independently in each row a sum of
H-frontier vectors for d. Assemble those costs as a matrix. Require each
column of the cost matrix to be solvable from its corresponding input column
using G. This is necessary and sufficient for schedules doing all G moves
before all H moves. Sufficiency follows by concatenating the forests.
For necessity inspect the intermediate state and apply the forest criterion
first to its rows and then to the original columns, using monotonicity.
Use B at least the whole input mass in both factors. The function
`lift` takes the input columns as its last argument and returns chosen row
costs and first-stage forests. Failure leaves unrestricted schedules open.

Independent choices strictly improve a common recipe on K2 square.
Input columns (1,0) and (0,2) deliver one token at column zero in each row.
The first row uses (1,0), the second (0,2). A common recipe would need two
tokens from column zero or four from column one, both impossible.

For a family of alternative G-demands A, let c(G,A) be the least mass of
one configuration meeting each demand in separate runs. Define C similarly
on H. Then c(G square H, {a tensor b}) <= c(G,A)c(H,C), with all pairs
a in A and b in C included. Indeed take minimizing configurations x,y.
From x tensor y run y_j copies of the G forest for a in column j. Then run
a_i copies of the H forest for b in row i. This works for pebbling and
rubbling and iterates over arbitrary powers. Unit demand families give the
optimal rubbling product inequality. This argument concerns chosen initial
configurations and gives no worst-case Graham inequality.

## Exhaustive checks

Run `python targets.py` with Python 3.10 or newer and assertions enabled.
For every demand of mass two, including repeated targets, the script compares
forest feasibility to a separate forward legal-move recursion for every input
of mass 0 through 11. Each move lowers mass by one. Each of four cases checks
65,520 pairs. The maximum failing mass plus one gives the exact worst-case
threshold for each demand because every input of mass 11 succeeds and extra
tokens may be ignored. The full vectors print in increasing lexicographic
order of the five demand entries.

| Graph and move rule | Maximum threshold for distinct targets | Maximum for repeated targets |
|---|---:|---:|
| Cone over path 1–2–3 with extra leaf 4 at apex 0, pebbling | 9 | 10 |
| Same graph, rubbling | 8 | 8 |
| Complete graph on 0 through 4 minus 12 and 34, pebbling | 6 | 8 |
| Same graph, rubbling | 6 | 8 |

These examples address the target and composition themes of claims 19–25.
They do not establish the proposed universal diameter-two or strong target
statements, the odd composition theorem as stated by its author, or the
Lemke-10 power formula.
