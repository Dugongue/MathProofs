# Prescribing which groups recover uniform truth

Use $T$, the ideal $\mathcal I$ of projective integer sets and its cofinal sequence $D_n$ from [Uniform access](Truth.md). A group reads the join of the sets assigned to its members. All groups below are finite. The participants can form a finite or countably infinite computable list.

**Theorem.** Prescribe any decidable upward-closed family of winning groups, with at least one winning group and no winning singleton. There are sets $A_i\le_T T$ with the following properties.

* Every participant computes every member of $\mathcal I$ separately.
* A group computes $T$ precisely when it is winning.
* For losing groups $I,J$ with nonempty intersection, the sets computable from both groups are exactly those computable from their intersection. For disjoint nonempty losing groups the common sets are exactly $\mathcal I$.
* Among nonempty losing groups the degree order is exactly inclusion.

In particular two participants can each compute every individual projective probability, while neither computes the uniform evaluation problem. Together they compute it. There is no least individual upper bound. This is about Turing reductions with different programs permitted for different tasks. It asserts no statistical secrecy or resource-bounded security.

## Coordinates and constraints

Give participant $i$ a individual array of binary columns. Independently introduce one track for every minimal winning group $S$ and every integer $n$. On that track each member of $S$ has a symbol in the cyclic group of order four. Require the sum of the symbols modulo four to belong to

$$
\{0,1\}\quad\text{if }T(n)=0,\qquad
\{2,3\}\quad\text{if }T(n)=1.
$$

These are countable arrays with effective addresses. An absent track is filled with zeros. Every winning group can read $T$ by a minimal winning subset. A losing group sees a proper subset on every track, so its symbols can be prescribed arbitrarily and then completed. This full projection holds independently on each track.

A finite stage may fix finitely many individual bits and finitely many **whole** sum tracks, and assign finitely many whole individual columns to specified sets $D_n$. Other than these fixed data the constraints are the same on all remaining tracks. Any finite prescription on a losing group respecting the fixed data extends to a valid stage by filling each newly touched sum track. Its feasibility in the projection needs only the finitely many assigned $D_n$. We call the join of those finitely many sets $B$. It belongs to $\mathcal I$. Finite fixed symbols are ordinary constants.

## A connectivity fact

Fix two losing groups $I,J$ and equal finite coordinate windows for them, using whole tracks and individual bits. Fix their common symbols. Form the bipartite graph of the two projections, relating patterns if jointly extendible. The graph is connected.

Indeed only tracks contained in $I\cup J$ restrict joint extension. For any still free such track, both exclusive sides contribute at least one symbol. After subtracting the fixed common sum, the two exclusive sums must add to either of two consecutive residues. The incidence graph on the four possible sums on each side is an eight-cycle. Replacing a vertex by all the tuples attaining its sum preserves connectedness. Other coordinates give full compatibility or already fixed values. For multiple tracks one can change the left coordinates one track at a time by two-edge paths, keeping neighbors for the unchanged coordinates. Every right vertex has a neighbor. This proves the assertion for the entire finite window.

## Meeting one pair of reductions

For fixed oracle procedures $\Phi,\Psi$ and nonempty losing $I,J$, arrange that if the two outputs on those groups are total and equal, the common result is computable from $B$ and the actual intersection data. Treat the empty intersection as providing no oracle.

First check on each projected space whether convergence on every integer input is dense. That means that for every input and every permitted finite pattern some permitted extension forces convergence on that input. Failure allows a permitted finite pattern forcing divergence, which we install and complete. These questions are arithmetic in $B$, since convergence has a finite record and each projection is unrestricted except for the fixed data. They are decidable using $T$.

Assume both density conditions hold. Check whether on some input two finite $I$-patterns force different outputs of $\Phi$ and agree wherever both specify a coordinate of $I\cap J$. Here each pattern must be permitted, and their intersection data must admit a common completion. This search and its negation are also arithmetic in $B$.

If there is no such split, a total $\Phi$ is computable from the actual common data and $B$. Search for any permitted finite converging record agreeing with the actual intersection. Totality supplies one and absence of a split forces its answer.

If there is a split, a **joint finite disagreement** of $\Phi$ and $\Psi$ exists. Enlarge the two patterns to the same finite window using identical common coordinates. Join their left vertices by a path in the graph just proved connected. For each vertex occurrence we need a converging computation. To keep every edge valid, choose a single shared continuation outside the window for all vertices. Each individual convergence requirement is open dense in the space of full continuations. Indeed, given a finite continuation, project it to the relevant side, invoke density with the vertex pattern there, and complete newly specified tracks. The tracks already in the window are separate from the continuation. The same argument works for unused individual bits. Finitely many such requirements can be met successively. On this common continuation the two ends of the path still have different values. Some edge therefore has different values, and the computations on that edge use only finite data. Complete and install this disagreement.

There is an effectiveness detail in this last step. After detecting the projected split, search with $T$ for a compatible finite disagreement, inspecting the prescribed truth bits on the finitely many tracks touched. The argument guarantees termination. We never ask $T$ to decide the absence of a disagreement in the full constrained space. That question could involve the jump of $T$.

## Assembly

Schedule all pairs of groups and procedures. Also put every $D_n$ into a fresh individual column of each participant at some stage. The column addresses need not be uniformly recoverable from the participant. Fix every still undecided coordinate eventually by a fair enumeration. To ensure strictness, for each losing group $I$, participant $i$ outside it and procedure, prevent that procedure on $I$ from computing $A_i$. Choose a fresh individual bit of $i$. Decide in the projection whether convergence on its address is possible. If so install a converging pattern and set the bit to disagree. Otherwise the procedure already fails. This includes the empty group.

The construction is computable from $T$. At each stage formulas for the finitely many assigned columns are known, so arithmetic questions about them translate uniformly to second-order sentences. The final arrays are computable from $T$ by waiting for coordinates to be settled. The individual columns supply each projective set separately by cofinality. In the pair argument $B$ is therefore available from any nonempty intersection, and is itself projective for a disjoint pair. This proves the common-information assertions. No losing group computes $T$ since it omits a participant and fails to compute that participant's array. The strict degree order follows as well.

A least upper bound for the individual projective degrees would be computable from both members of a disjoint singleton pair, hence projective. Its own jump is projective and strictly larger, a contradiction.

Finally each $A_i$ can itself be realized by a single relatively open power event with an open-game description. Replace access to $T$ in its deciding procedure by the two games for truth from [Games](Games.md). Use the finite membership witnesses in [Basis](Basis.md) for the cut at $p_{A_i}$. The resulting probability has the exact degree of $A_i$, also after the fixed raw scaling. No power event of this last family is claimed to have a finite projective description.
