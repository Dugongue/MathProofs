# Testing local changes against realizable exterior words

We give an adaptive polynomial-time sufficient test on a mixed-parity edge instance. It may build even tables containing artificial rows. The search records actual exterior assignments so that encountering an artificial row can advance the search. There is no assumption that the complementary Boolean relation satisfies exchange.

Use the notation of [Boolean edge feasibility](Four.md). The input relations are delta-matroids of fixed maximum arity. First choose a permitted row at every vertex, allowing the two ends of an edge to disagree. Impose edge equalities one at a time. At one stage, ignore still unprocessed edges by terminating each of their two ports separately in a free unary table. The chosen rows then have at most one disagreement. The operation below either repairs this disagreement, proves infeasibility, or reports that its local test fails. On a repair discard the free ends and continue. All choices, including the order of edges, may be fixed deterministically.

## Exterior words and local interpolation

Suppose the sole disagreement is on edge $e$ and the reference rows are $f_v$. Deleting a vertex $v$ while retaining the bits opposite it gives a word $y$ on its ports. A witness for $y$ satisfies the original constraints at all surviving vertices and all surviving equalities. If $y\in R_v$, insertion of this row solves the stage.

At each vertex maintain a set $Y_v$ of witnessed words of parity opposite to $f_v$. Initially take the two words at the ends of $e$ given by the reference assignment, each differing from its local row just at $e$. Store their witnesses, immediately finishing if either word is feasible. Other lists are empty.

Choose even delta-matroids $H_v$ containing $f_v$ and satisfying
$$
         H_v\cap N(Y_v)=R_v\cap N(Y_v),
$$
where $N$ denotes the union of all one-flip neighborhoods. Failure to find such a table is the only inconclusive exit. This is a bounded local test because the arity is fixed. We maintain the invariant that every row used in a stored exterior witness is either the reference row or an original row adjacent to a recorded word at its own vertex. Thus it belongs to every subsequent choice of the corresponding $H$.

Make the following queries for words not yet recorded at $v$. In each query delete $v$, use $H$ at all other vertices, and prescribe the proposed exterior word at the dangling ends.

* For a vertex not incident to $e$, try $f_v+i$ for each port $i$.
* For $y\in Y_v$ and $x=y+i\in R_v$, try $x+j$ for each $j\ne i$.

All these queries are even edge problems with pins. One may use the [KKR even algorithm](https://arxiv.org/abs/1602.03124) or [Kolmogorov's weighted blossom theorem](https://hexagonmath.org/2612.02980v1) at zero weight.

## How a positive query adds a genuine word

For the first kind of query, start from the reference rows outside $v$. Terminate the dangling edges by the proposed pins. This gives exactly two disagreements, the original one and the freshly changed pin. For the second kind start from the stored exterior witness of $y$. There are exactly two disagreeing pins $i,j$. By the invariant these starting rows satisfy the even tables.

A positive answer gives a consistent assignment. By KKR Lemma 31 and the walk construction in its proof there is a walk between the two disagreements, starting at the original disagreement in the first case or pin $i$ in the second. To specify the starting end, take the symmetric difference with a consistent assignment and start the exchange procedure at that end. At each reached constraint flip the incoming port and, by even exchange toward the target, one other still differing port. Pins are never changed. At a consistent interior edge a changed incidence forces the opposite incidence to be still different from the target. The walk continues there. The starting disagreement has only one incidence different from the target, so it cannot be met a second time. The number of differing incidences decreases, forcing arrival at the other disagreement.

Interpret the walk with $v$ restored at $f_v$ in the first case or at $x$ in the second. The far endpoint pin is now reversed. Consequently a single disagreement moves along the walk. Before each local move record the exterior word at the site being entered, with the current assignment outside it. If this word is feasible, finish immediately. Otherwise continue if the proposed two-flip row is original. That row is adjacent to the newly recorded word, so the invariant is preserved. If the proposed row is artificial, stop this walk before taking the move. The word just recorded cannot have been in the list when the even tables were chosen, by the interpolation equality. All assignments recorded up to this point are genuine. The recorded words have the required parity since the current rows are of the reference parity.

If the walk finishes, the disagreement is at $v$ and the opposite word is precisely the queried word. Record it and its genuine witness, or solve the stage if it is feasible. Thus each positive query solves the stage or increases a list. Rechoose the even tables after a list increase. There are at most $\sum_v 2^{\deg v}$ increases.

## Why exhaustion proves infeasibility

Suppose every query for a new word is negative but the stage has a solution. Starting at $e$ and comparing the original reference with a solution, follow the exchange construction of [KKR Lemma 53](https://arxiv.org/pdf/1602.03124#page=26). At each arrival take a single flip if it is feasible, finishing immediately. Otherwise use a second differing coordinate toward the solution. The same decrease of the difference forces eventual termination at a single flip since there is just one initial disagreement.

Consider the successive exterior words immediately before the moves. The first is recorded. Whenever one is recorded, the departing row after a double flip is adjacent to that word and hence belongs to the current even table. At the first unrecorded arrival, all exterior rows thus belong to the chosen even tables. If the vertex was not visited and is not incident to $e$, this is a positive query of the first kind. Otherwise the current row was obtained from a recorded word by one flip, either on the last visit or from the initial record at an endpoint of $e$. This is a positive query of the second kind since returning to the very same word cannot be a new arrival. Both alternatives contradict exhaustion. If every arrival was recorded, the terminal single flip says a recorded word was feasible, also impossible.

This proves the test, including the polynomial bound. It gives a decision and a witness on every successful run. Existence of the interpolating tables for every possible run is not asserted.
