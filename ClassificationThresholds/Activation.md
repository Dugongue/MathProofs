# Which schedules permit classification of stack-generated operations?

A schedule gives permission to access one stack at each time. Its unused slots may be skipped. An exact criterion for uniform recovery of the generated finite operations separates two issues. Each schedule language must bound the number of changes of stack, and the presentation must answer a much simpler question about finite subsequences. No uniform bound across the family is required. The criterion also decides when the complete resource frontier and all permission deletions can be recovered, and when the complexity of a family of succinct games can be classified.

## 1. The schedule theorem

Use a finite alphabet of stack names. A schedule language $S$ is any set of finite words. Write $w\preceq s$ for scattered subword inclusion, allowing gaps, and put

$$
D(S)=\{w: \text{ some }s\in S\text{ has }w\preceq s\}.
$$

The number of blocks of a word is the number of maximal nonempty constant runs. The empty word has zero blocks. Write $b(S)$ for the supremum of the block counts, with $b(\varnothing)=0$.

A device has finite control and one initially empty pushdown stack per name. A rule acts on its named stack by a push, a guarded pop, an emptiness test or a no-op, with specified control change. A computation begins in the initial state and can finish in a designated state with arbitrary stack contents. It may use a transition sequence if its name word belongs to $D(S)$. In particular, slots skipped on the schedule do not change control. A rule may also act by a finite transformation on data, composed in path order. The output includes the final state and the resulting transformation on the specified finite domain. Thus a designated output can be a gate, with the input and output registers specified in advance. Arbitrary finite transformation sets are allowed, including just the identity.

Each rule requires a subset of a finite permission set and consumes a vector in $\mathbb N^d$. The requirement of a run is the union of its required permissions and the sum of its costs. Order requirements by inclusion and coordinatewise comparison. **Recovery** asks if a designated output occurs at any cost with all permissions. **Frontier recovery** asks for all minimal requirements and witnessing transition sequences for every output.

**Theorem 1.** On any promised family of descriptions $e$ with schedule languages $S_e$ over given finite alphabets, the following are equivalent.

1. Recovery is uniformly decidable from $e$ and the device.
2. Frontier recovery is uniformly computable.
3. Every $b(S_e)$ is finite, and membership of $w$ in $D(S_e)$ is uniformly decidable from $(e,w)$.

For one fixed language $S$, the criterion is simply $b(S)<\infty$, regardless of the presentation of $S$. If $b(S)=\infty$, recovery for that fixed language is computably enumerable complete, even for a target control state with trivial data, costs and permissions. The hardness reduction is primitive recursive.

**Proof.** A chain of transitions requiring exactly the names of $w$ tests $w\in D(S_e)$. For $w$ empty use an initial accepting state and no transitions.

If $b(S)=\infty$, some two distinct names $i,j$ occur adjacently in this order arbitrarily many times in a schedule, by the finite pigeonhole principle applied to changes of name. The occurrences are disjoint. Hence $(ij)^m\in D(S)$ for every $m$, so every binary word on $i,j$ is available. Two stacks simulate a Turing tape. Store the letters strictly left and strictly right of the head in separate stacks, nearest on top, keeping the scanned letter in control. A right move pushes the written letter on the left, then pops the right or supplies blank when empty. Reverse the roles for a left move. All intermediate states force completion of the prescribed instruction. Accepting control is reachable exactly on halting. This is a finite table expansion of a blank-tape machine. Hardwiring a pair $i,j$ suffices for the lower bound at any fixed bad index.

For any fixed $S$, membership in $D(S)$ is decidable nonuniformly. In fact the complement is upward closed with finitely many minimal words. To see finiteness, suppose there is an infinite bad sequence of words, with no earlier member a subword of a later one. Choose each successive word of minimum length admitting an infinite bad continuation. An infinite subsequence ends in the same letter. Keep the prefix before the first member of that subsequence and append only the subsequence with its final letters deleted. This is again bad, since an earlier comparison among shortened words would persist upon restoring that letter, and a comparison from the retained prefix would persist as well. This contradicts minimality. Thus one can hardwire the finite forbidden list. Enumerating finite runs proves the asserted upper bound in the infinite-block case.

Suppose condition 3 holds. Find the first positive integer $r$ such that no word of length $r$ with distinct successive letters belongs to $D(S_e)$. This search terminates and $b(S_e)=r-1$, since one can pick one letter from each block. Check the empty computation separately using membership of the empty word.

For each prospective block sequence $a_1,\ldots,a_m$ of length at most this bound, guess all intervening control states, including the accumulated finite transformation. Temporarily forget the schedule and require a positive number of steps in each block. Record a vector consisting of the $m$ block lengths, the $d$ total costs and, for each permission, the number of rule uses that require it.

For each stack separately make a one-stack machine reading the rule names annotated by block index. It executes just the blocks belonging to its stack in order, checks their guessed entry and exit states, and retains the stack across intervening gaps. A stack with no blocks contributes the zero vector. These single-stack computations combine freely because the guessed states are matched at every block boundary and all other stacks are untouched during each block.

Here are details for computing the minimal vectors. Each one-stack language has an effective context-free grammar. For completeness, introduce a bottom marker and a cleanup stage that drains the stack at acceptance. Record a variable $[p,Z,q]$ for paths removing a top $Z$ from state $p$ to $q$ without accessing its suffix. For each possible top, normalize a move to replace it by zero, one or two letters, testing the bottom marker for emptiness. A production emits the move label and appends one variable per replacement letter in top-first order, guessing intermediate states. Cleanup emits nothing. Splitting a removal at first returns proves the grammar exact. The initial variable removes the bottom marker into the cleanup final state.

Give terminals their nonnegative vector contributions. In a derivation tree with an ancestor and proper descendant carrying the same variable, substitute the descendant subtree for the ancestor. This only decreases the vector weakly and strictly reduces tree size. Thus the finite collection of trees with no repeated variable along any branch dominates the search in the sense that every attainable vector bounds one from this collection. Sum the finite lists across stacks. For each resulting vector with block lengths $\ell_h$, check

$$
a_1^{\ell_1}\cdots a_m^{\ell_m}\in D(S_e).
$$

Shortening blocks preserves schedule feasibility, since it gives a subword. Consequently every feasible vector bounds a retained feasible one. Convert positive permission counts to membership, minimize, and keep the tree witnesses. This proves condition 2, which immediately implies condition 1. The nonuniform fixed-language assertion follows from the finite forbidden list. $\square$

For each work budget, keep the affordable permission supports. The minimal disabling deletions are precisely the minimal sets hitting all these supports. This computes every budget slice from the same frontiers. If a support is empty no deletion suffices, while no supports means the empty deletion suffices.

The proof computes a witness in the form of a transition sequence. Recovering an embedding into an actual schedule additionally needs a way to find a covering schedule, for example by enumeration when the schedules are computably enumerable.

## 2. Sharp uniformity distinctions

With a single stack, consider the schedules $a^n$ for which a specified machine has halted by time $n$. Ordinary word membership is uniformly decidable, yet membership of the empty word in the downward closure already tests halting.

Conversely take $a^n$ for which the machine has **not** halted by time $n$. These languages are already downward closed and uniformly decidable, so Theorem 1 computes all frontiers. No uniform construction of finite automata for their downward closures exists. Testing infinitude of the constructed automaton would decide nonhalting. Thus frontier recovery needs strictly less information than effective finite automata for the scheduling languages even after downward closure.

For schedules presented by enumerators over two names, the index set of schedules admitting a classifier for their fixed language is $\Sigma^0_2$-complete. Indeed bounded block count has an existential bound followed by a universal stage check. Conversely, given a decidable predicate $R(e,n,t)$, at stage $s$ find the least $n\le s$ satisfying $R(e,n,t)$ for every $t\le s$, using $s+1$ if none exists. Call this number $m_s$ and emit $(ij)^{m_s}$. A true witness bounds all $m_s$, whereas with no witness every finite initial segment of candidates is eventually eliminated. This reduces $\exists n\,\forall t\,R(e,n,t)$ to fixed-language classifiability.

## 3. Exact restoration for finite control graphs

Let $S$ consist of the words along initial-to-final paths in a finite directed labelled graph. Allow edges to require permissions. Fix an installed set and retain the enabled edges. Subword coverage is decidable in polynomial time by reachability in the product with a counter recording how much of the requested word has been matched.

**Theorem 2.** Classification fails exactly when a path from an initial to a final vertex can visit a closed walk using two distinct labels. All minimal restoring deletions are the minimal transversals of a finite effectively computable family of permission sets. For a graph with $n\ge1$ vertices, it suffices to use supports of accepting walks of length at most $4n-2$ with a marked closed subwalk containing two labels.

**Proof.** Repetitions of the marked walk yield unbounded blocks. Conversely, trim to vertices lying on accepting paths. If a strongly connected component has two internal edges with distinct labels, take the first edge, a simple path to the second, the second edge and a simple return path. Attach simple initial and final paths. The length bound is $2+4(n-1)$. Otherwise each component contributes at most one internal block and a path crosses at most $n-1$ component boundaries. Thus $2n-1$ bounds the block count. Theorem 1 applies. A marked witness survives precisely when its support avoids deletion, proving the transversal formula. $\square$

This restoration problem realizes every finite hypergraph on permissions. For each hyperedge build a separate initial and final vertex carrying an always-enabled loop labelled $i$ and a loop labelled $j$ requiring the hyperedge. Distinct components never communicate. The minimal restoring deletions are exactly the minimal transversals of the given hypergraph. The two loops alone are a minimal example of individually harmless capabilities with an undecidable joint effect.

### Resource budgets on the scheduler

The same finite witnesses classify all additive schedule budgets, separately from the costs charged to device rules. Give each graph edge a nonnegative integer cost vector, and allow a schedule walk when its total cost is bounded by $B\in(\mathbb N\cup\{\infty\})^d$. Let $F$ be the coordinates of $B$ with finite cap. For each marked walk above retain its permission support and compute the threshold vector

$$
t_r=
\begin{cases}
\infty & \text{if the marked closed subwalk has positive cost in coordinate }r,\\
\text{total walk cost in coordinate }r & \text{otherwise}.
\end{cases}
$$

Then classification fails exactly when some retained support is installed and $t\le B$. Thus a single finite list gives the complete diagram including the faces at infinity.

Indeed, such a walk can be pumped. Conversely every feasible path has at most $\sum_{r\in F} B_r$ edges of positive cost in the capped coordinates. Unbounded blocks therefore require unbounded blocks in contiguous stretches of edges costing zero there. Applying the component argument to this zero-cost subgraph yields a visited component with a two-label closed walk. Insert the short tour there by paths within that component, then shorten the access and exit paths separately by removing cycles. This preserves all caps, only drops permissions, and gives the same length bound. Subword coverage is decidable for each finite description by tracking the capped coordinates in finite control. Applying Theorem 1 proves the assertion. The minimal deleting sets at any budget come from just those marked supports with $t\le B$.

## 4. A classification of decision problems with an unconditional gap

There is a direct transfer from this boundary to a complexity classification. Use any fixed schedule language whose scattered-subword membership is in P. For each device $M$ designate one final state and ask for reachability as in Section 1, with no data, permissions or costs. Define a succinct reachability game as follows.

* The game instance gives an initial bit vector and two circuits for updating it. The first bit marks the target. The second says whether the player seeking the target or the opponent chooses the update. Play avoiding the target forever loses for the seeker.
* Each output coordinate of an update may be held unchanged, set to a constant, or set to the output of a gate. Each gate has two inputs from current bits, constants or earlier gates. It also has a finite transition sequence as annotation. It evaluates to NAND of its inputs if that sequence witnesses reachability for $M$, and to zero otherwise.

The instance describes all bits, gates and annotations explicitly. The state space alone is implicit. Verification of a sequence checks the device run and subword coverage. For the decision problem $G_M$ the device and schedule are fixed, and the game instance varies.

**Theorem 3.** If $M$ has no accepting run, then $G_M$ belongs to P. If $M$ has one, then $G_M$ is EXPTIME-complete. Hence classification of $G_M$ as belonging to P is decidable exactly for schedules with bounded block count. On each fixed unbounded schedule satisfying the coverage assumption, this classification is co-computably enumerable complete.

**Proof.** In the absence of a successful annotation every gate evaluates to zero. The two observed bits then evolve autonomously, with each updated by a constant or by holding its own value. The four-state game on these bits suffices. In general, enumerate the exponential state space and compute the least winning region starting from targets and adding seeker states with some winning successor and opponent states with both successors winning. This takes deterministic exponential time because annotations can be checked in polynomial time.

One successful sequence can be fixed in advance and reused on every gate. Arbitrary Boolean circuits now have polynomial-size implementations, by the identities $\neg x=\operatorname{NAND}(x,x)$ and $x\wedge y=\neg\operatorname{NAND}(x,y)$. Use the classical equality of alternating polynomial space and deterministic exponential time. Given an input to a fixed alternating polynomial-space decider with binary branching, encode the current configuration in polynomially many bits, along with flags for acceptance and existential choice. The two successor configurations and flags are polynomial-size circuit computations, constructible in polynomial time by updating the finitely described tape cells, head and state. Rejecting halts loop forever and acceptance reaches the target. This gives the required reduction. The deterministic time hierarchy separates P from EXPTIME, so the classification answers recover exactly the complement of reachability. Apply Theorem 1. $\square$

In particular the fixed-schedule assertion applies on every face of the budget diagram in Section 3. For a fixed capped graph the product for subword coverage has constant graph factor. Thus the same list describes when one can classify **all** games in this family as the device varies. Every instance is decidable, and the classifying task can be undecidable. The use of hold-only wiring outside the gates matters to the easy-case proof.

## 5. Cost of the classifier on regular schedules

Here the output sought is reachability of a designated state. There are no data transformations or costs. Use explicit transition and control tables.

**Theorem 4.** For a fixed regular language $S$, finite $S$ gives constant-depth polynomial-size Boolean circuits for recovery under explicit relational encoding. Infinite $S$ with bounded block count gives P-completeness under logarithmic-space reductions. Unbounded block count gives computably enumerable completeness. With the finite scheduling graph also in the input, restricted to bounded block count, recovery is NP-complete even when the graph is a single acyclic path on two stack names.

**Proof.** A fixed finite maximum length permits enumerating all tuples of that many or fewer rules and testing state and stack consistency by fixed-size patterns of equalities and table lookups, using unbounded fan-in. The empty language always gives a negative answer. Theorem 1 handles unbounded block count.

For regular languages with bounded blocks, use a graph for $D(S)$ by adding a silent bypass for every edge. Eliminate silence by ordinary reachability and synchronize this graph with the device via the stack names of its rules. There are at most $2n-1$ blocks where $n$ is the number of vertices in the original graph, by Theorem 2. Guess block names and intervening product states, with initial and final states. For each stack the grammar in Theorem 1 now requires just a nonemptiness check. It has polynomial size because each normalized move introduces at most two pending symbols and there are only linearly many block positions. Mark variables with a production whose right side uses only terminals and previously marked variables, repeating to stability. A variable is marked precisely if it derives a finite word. This gives NP and, when the graph is fixed, polynomial time by enumerating the constantly many state positions.

For fixed infinite $S$, some name occurs unboundedly often, so all powers of that letter belong to $D(S)$. A one-stack device can test a monotone circuit with constant inputs. Push the output gate as an obligation. Replace each AND obligation by both children, each OR by a nondeterministically chosen child, each true leaf by nothing, and allow no move for a false leaf. Reach success after all obligations have been discharged. Finite intermediate states implement replacements by single steps of the allowed types. Induction on gate depth proves correctness. The device is constructible in logarithmic space. Apply [Goldschlager's monotone circuit value theorem](https://doi.org/10.1145/1008354.1008356).

For the variable-graph lower bound, take a formula in conjunctive normal form with $v$ variables and $m$ clauses, both positive. Push $v$ guessed bits onto the first stack. For each successive clause transfer all $v$ bits, one by one, to the opposite stack, reversing order with each pass. The controller counts the position, knows the direction, and records whether a literal of this clause has been satisfied. Require this flag at the end of each pass. Each transfer uses one pop and one push, carrying the popped bit in control. The schedule is the single word of $v+2vm$ names dictated by these moves, independent of all choices. Accepting control requires exactly that many transitions, so skipping cannot counterfeit a solution. This is a polynomial reduction from satisfiability. $\square$

For the games of Section 4, recovery and the question of EXPTIME-completeness have identical answers. In particular the variable path case gives NP-completeness for detecting that branch and coNP-completeness for detecting the P branch. This concerns classification from the pair of descriptions.

## 6. Relation to prior work

The bounded-context method is classical. See [La Torre, Madhusudan and Parlato, *The Language Theory of Bounded Context-Switching*](https://madhu.cs.illinois.edu/lt-bcs.pdf), and [La Torre, Napoli and Parlato on multi-stack pushdown systems](https://gennaro-parlato.github.io/paper/infandcomp20.pdf). The finite forbidden list is the finite-alphabet case of Higman's lemma. For effective construction of downward closures and its relation to simultaneous unboundedness see [Zetzsche, *An approach to computing downward closures*](https://arxiv.org/abs/1503.01068). The game argument uses [Chandra, Kozen and Stockmeyer, *Alternation*](https://research.ibm.com/publications/alternation).

The point of the schedule criterion is the exact uniform information needed for recovery even when constructing the downward-closure automaton is impossible, together with simultaneous permission and budget thresholds for classifiability. No claim is made for schedules requiring each slot to be used, for devices that can inspect several stacks in a single step, or for restrictions on the device transition tables beyond those specified here.
