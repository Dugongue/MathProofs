# Local replacements that may use both parities

The [block reduction](Blocks.md) can be applied to a different table at each component of a relation. It also works inside the [exterior word test](../MixedParityEdgeCSP/Boundary.md). We give both arguments. They allow input constraints that need not themselves pass the block test.

Fix a jointly tractable library of delta-matroids with construction of witnesses, including pins and free unary predicates as internal operations. For instance one may use the fixed libraries in the block theorem. Use $x+i$ for flipping coordinate $i$. At a vertex with relation $R$, join rows differing by two flips when at least one of the two intermediate rows is absent. A component $C$ in this graph has fixed parity.

## 1. A sufficient local rule

For each component choose a table $H$ in the tractable library satisfying the following conditions.

* $C\subseteq H$.
* For $x\in C$, if $x+i\in H$, then $x+i\in R$.
* For $x\in C$, if $x+i+j\in H\setminus R$ with $i\ne j$, then $x+i,x+j\in R$.

**Theorem.** Any fixed library of delta-matroids admitting these replacements has polynomial-time feasibility and witness construction. In particular it suffices, separately for each component, to retain that component in any permitted subtable of $R$. This includes retaining a whole parity while pruning rows of the other parity. A replacement may have both parities and it need not be a subtable. When it is even the conditions are precisely the cover conditions of [Kazda, Kolmogorov and Rolínek](https://arxiv.org/pdf/1602.03124#page=5).

Start with a permitted local row at every vertex and enforce the edge equalities in any order. Terminate each as yet unused port in its own free unary predicate, matching the current value. After inserting the next edge there is at most one disagreement. A consistent labeling at this stage is necessary for final feasibility. Once found, retain the local rows and proceed to the next edge.

Here is the walk argument for a single disagreement, as in [KKR Lemma 53](https://arxiv.org/pdf/1602.03124#page=26). Given a consistent target, at the disagreement exactly one end differs from its target bit. Apply exchange at that incidence toward the target. If the single flip is feasible, take it and finish, even if the new labeling is different from the target. Otherwise take the second differing incidence supplied by exchange. The disagreement moves to its edge. The total distance to the target decreases, so eventually a single flip finishes the repair.

Choose replacements at the components of the reference rows, using the free unary tables unchanged. Try every possible terminal vertex and every allowed original row there, pinning that complete row and using the replacement tables elsewhere. The queries are in the tractable library since separate pins implement a fixed row. If an original solution exists, the walk just described stays within the chosen components at all vertices until its final flip, since each double flip had a forbidden first intermediate. Hence some query succeeds.

Conversely take a successful query and restore the original relation at the guessed terminal. The reference labeling and the returned target both obey this system of relations. Run the walk toward that target, keeping the original rules in view. At every arrival first finish with a single flip if the original relation permits it. Otherwise at the guessed terminal take an original two-flip exchange toward the target. At every other vertex the single flip is impossible in the replacement by the second condition. The two-flip step in the replacement must be genuine by the third condition. It also stays in the component by the missing first intermediate. This induction maintains both the local rows needed to continue the walk and their original validity. The decrease in distance proves termination and gives the required witness.

The same reduction works through any fixed number of successive layers of local replacements and block reductions. Only the arity and library enter the constant bounds for the local choices.

## 2. Adaptive replacements

For an individual instance the local conditions need only hold at certain witnessed words, even when the replacement tables are mixed. This version can terminate inconclusively if the required local tables cannot be chosen.

At a single-disagreement stage let $f$ be the reference and $e$ the disagreeing edge. A word at $v$ is witnessed if the rest of the graph can be satisfied, giving that word on the ends facing $v$. Maintain lists $Y_v$ of such words, initially the reference exterior words at the endpoints of $e$ and empty elsewhere. Insert a witnessed word immediately to complete the stage if it is in $R_v$. Otherwise store the exterior assignment. Choose tractable delta-matroids $H_v$ with
$$
 f_v\in H_v,\qquad H_v\cap Y_v=\varnothing,\qquad
 H_v\cap N(Y_v)=R_v\cap N(Y_v),
$$
where $N$ denotes all one-flip neighbors. The disjointness condition replaces the automatic exclusion by parity for an even table. If this choice fails, report that the test does not apply.

Query new words at $v$ by deleting $v$, using the current replacements elsewhere and pinning the facing bits. Try $f_v+i$ at any vertex not incident to $e$. Also try $y+i+j$ whenever $y\in Y_v$, $y+i\in R_v$ and $j\ne i$. Skip previously recorded words.

For a positive query start with the reference outside $v$ in the first case and the stored witness of $y$ in the second. The new pins create two discrepancies, respectively $e$ and pin $i$, or pins $i$ and $j$. Start at $e$ or pin $i$, respectively, toward the returned target. In the first case restore $v$ at $f_v$ for purposes of interpreting the walk. In the second restore it at $y+i$. In either case the distant pin now has the opposite value and the interpreted assignment has just one discrepancy. Walk in the pinned problem, without changing pins. A double step either moves the discrepancy or reaches the other discrepancy, where the pinned walk ends. Each changed incidence comes into agreement with the target. Thus distance strictly decreases and the walk cannot return to a previously crossed edge. A singleton move in a replacement would give exactly the incoming word. Either it solves the interpreted assignment or it gives the stopping event below.

Immediately before each move, record the actual exterior word at the arrival vertex. If feasible there, finish. If the move would enter an artificial row of the replacement, stop before the move. For an artificial single flip the arriving word was not previously recorded by disjointness. For an artificial double flip the same follows from agreement on neighbors. Thus a stopped walk makes progress. Every genuine double step retains the invariant that a row in a stored exterior assignment is the reference or a genuine neighbor of a recorded word, so all these assignments satisfy subsequent replacement choices. The restored row at $v$ satisfies this invariant as well. If the distant pin is reached, the queried word itself is now genuinely witnessed. Rechoose the tables after increasing the lists.

Finally suppose all queries for new words fail but an original solution exists. Follow the original single-disagreement walk toward it. Each double step after a recorded arrival gives a row in the replacement by agreement. The first unrecorded arrival would therefore have an exterior satisfying all current replacements. Its incoming row is either the untouched reference off $e$, or a one-flip change of a recorded word at that site. These give exactly the two queries above. If every arrival were recorded, the terminal word would already have solved the stage. This proves correctness on exhaustion. At bounded arity there are only linearly many words to record per stage, giving polynomial time.

## 3. A finite sufficient condition

In Section 2, before success, the lists at a site are contained in an exterior delta-matroid disjoint from $R_v$ whenever the stage has no solution. For a sufficient condition that is valid also on yes instances, one can avoid any global promise. For each reference row $f_v$ and every subset of *absent* words of opposite parity to $f_v$, require a replacement satisfying the three interpolation conditions. This suffices since before a stop or a solution all recorded arrivals come from double steps, so their parity is opposite to that of the reference. For a fixed library this is a finite condition. The adaptive algorithm needs only the lists it actually encounters.
