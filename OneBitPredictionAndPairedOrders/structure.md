# One-bit prediction on sparse implications

## 1. A degree threshold inside 2-CNF

Take Boolean circuits with positive input bits, constants, AND, OR, NOT, arbitrary fan-out and one output. Count each NOT gate once. Let $M=2^r\ge8$, $n=2M-1$, and put $p=1^M0^{M-1}$. The question is to predict the first NOT output at $p$ in **some** implementation of an explicitly given function $f$ with at most $r$ NOT gates. The minimum number is promised to be $r$. Two circuits within budget are supplied, with at least one promised correct. A valid bit may come from any correct circuit within budget.

**Theorem 1.** For targets in 2-CNF, counting occurrences of a variable across both signs, the following hold.

* At most two occurrences per variable suffice for a deterministic polynomial-time algorithm for feasibility, and for constructing an implementation at this budget when feasible. No candidates are needed.
* At most three occurrences already give coNP-completeness of feasibility. A polynomial-time predictor for the promised one-bit task at this bound exists if and only if $\mathsf P=\mathsf{NP}$. This holds even on targets consisting of the implications of an acyclic digraph of maximum undirected degree three and a single isolated negative unit.
* In the hard instances the first NOT outputs of the two candidates agree **except at two fixed words** of weights $M-1,M$. One of these words is $p$. Deterministic prediction still characterizes $\mathsf P=\mathsf{NP}$ if exactly one candidate is promised correct.
* For two input 3-CNFs $A,B$ the two candidates can be made to disagree with the target on exactly $\#A$ and $\#B$ inputs respectively. Those disagreement sets are disjoint and each is in explicitly decodable bijection with satisfying assignments. All words of either set lie on a single weight layer for that set. The number of target variables is linear in the total variables and literal occurrences of the input formulas, with a constant additive allowance.

The feasibility problem here has no supplied candidates. It asks whether the negation budget can be met, with arbitrary size permitted. The candidate circuits in the prediction problem need not be 2-CNFs. The target 2-CNF itself always has a satisfying input in the hardness construction.

### The cut criterion

We recall from [Saving one NOT gate, Section 1](../SparseSliceChartsAndNegationComplexity/structure.md#1-the-exact-cut-criterion) the parts needed here. A word $x$ is active if $f(x)=[|x|\text{ even}]$. Orient cube edges upward. A cut is a bit $H$ on active words with value one at the bottom if active, zero at the top if active and nondecreasing on active edges.

The budget is feasible precisely if no active path joins bottom to top. A polynomial-size ordinary circuit for a cut, together with one for $f$, compiles in polynomial time to a budget implementation. In that construction the first NOT has input
$$
 G(x)=[R(x)\ge M/2],\qquad
 R(x)=\left\lfloor (|x|+1-f(x))/2\right\rfloor
       -[x\text{ active and }H(x)=0].
$$
Indeed $R$ is nondecreasing and strictly increases on decreases of $f$. Its thresholds and the monotone functions $[R>i]\vee([R=i]\wedge f)$ differ from weight thresholds only in intervals of bounded width. The thin-layer conversion and descending binary expansion of $M-1-R$ in the cited proof give the stated size and specified first gate. For the classical decrease criterion and the thin-layer method see also [Kardeş](https://arxiv.org/abs/2612.00464).

Conversely list any implementation's $r$ negation outputs in topological order as a binary integer $Z$, padding with trailing zeros if necessary. On a comparable pair the first differing negation has a monotone input with earlier outputs fixed. Hence $Z$ cannot increase, and it decreases strictly on every decrease of $f$. A path to $p$ with $M/2$ decreases forces first output zero at $p$. A path from $p$ with $M/2$ decreases forces first output one. A full active chain has $M$ decreases and is impossible within budget.

## 2. A pairing problem for orders

Write $x\prec y$ for a drawn arc requiring that $x$ be selected before $y$, implemented by the clause $\neg y\vee x$. A selected set satisfying every implication is an ideal. A **paired order** is a partition into ordered blocks of size two such that the union through each block is an ideal and the two members of each block are joined by a drawn arc. Equivalently one seeks a perfect matching in the underlying graph whose contraction admits a topological order after deleting internal arcs. The contraction must actually be acyclic. A condition only on alternating cycles of a matching would not by itself justify the contraction test.

Let $f$ consist of the implications and an isolated negative unit $\neg z$. For a full active chain $z$ is last. Every step between successive even stages adds two vertices joined by an arc. Indeed an implication first violated and then restored must involve these two vertices. Conversely from a paired order select each pair in the violating order, then add $z$. This gives a full active chain. Every even stage of a full active chain has a matching on both its selected and its remaining vertices, excluding $z$.

### Polynomial time at two occurrences

Take any 2-CNF with at most two occurrences per variable, omitting tautologies and simplifying repeated literals. If the bottom fails the formula the constant zero cut works. Otherwise for any even word satisfying the formula restrict all variables outside its support to zero. The restricted formula accepts both constant words and so, after simplification, consists only of implications. The word is reachable by an active path from the bottom precisely when this restricted graph admits a paired order. This argument works even with directed cycles if one tests the order of contracted pairs, ignoring arcs internal to a pair.

Each connected component of the simple underlying graph is a path, a cycle or an isolated vertex. It has at most two possible perfect matchings, obtainable by walking along it. For each such matching check the contracted graph for directed cycles. Different components can be processed independently. This computes reachability at every even word in polynomial time. At active odd words take the OR over reachable immediate predecessors. Thus we can test the top and, when it is unreachable, use reachability as a uniformly constructible cut. This proves the first part of Theorem 1.

## 3. A subcubic order encoding a formula

Section 6 also explains how to keep the underlying graph bipartite. We give a linear-size construction for any 3-CNF $A$. A block has an even number of vertices and a distinguished pair $Z$. For an ideal $S$ call it **balanced** when both the selected and remaining induced graphs have perfect matchings, allowing the empty matching. A boundary state is a balanced ideal just before the distinguished pair, meaning it contains neither member of $Z$ but adjoining both still gives an ideal. We prove the following properties.

1. Every paired order crosses a boundary state. The boundary states are in bijection with satisfying assignments, with both maps explicit.
2. Each satisfying assignment actually yields a paired order. All boundary states have the same cardinality.
3. The block has a final pair. In every balanced ideal containing this pair the block is complete. It can be followed by more forced pairs or by the reverse of another such block without increasing the degree above three.

Count all specified input variables, including unused ones. Use three ordered literals per clause, repeating literals if needed. If any clause is empty, replace the whole formula by one contradictory pair of units, retaining the input variable list and using a dummy variable if needed. If there are no variables, add a dummy forced to one. Tautological clauses are allowed. All these conventions preserve the number of assignments.

### Pairs and connections

A relay has two vertices $d,e$ with $d\prec e$, where $e$ has no other neighbors. Pass a precedence from $v$ to $w$ through a relay by $v\prec d\prec w$. Every perfect matching pairs $d$ with $e$. At a balanced ideal, combining its two matchings gives a perfect matching, so the relay is wholly present or wholly absent. This reasoning will apply to every forced pair. Unless specified, all vertices and all relay copies are fresh.

Combine a list of prerequisites by a binary tree. A join node consists of $p'\prec q'$ with at most two incoming wires at $p'$ and one outgoing wire at $q'$. Use one relay per wire in this tree, including the first and last wires. Where trees meet, count a shared connecting wire just once. Thus the join pair is forced, by removing relay pairs from any perfect matching. A branching tree uses the reverse join nodes, with one input and up to two outputs, using the same forward relay convention. Empty levels can be omitted. A branching tree merely lets one prerequisite be used many times. A tree used before the distinguished pair will be forced to be entirely present there by its required output, and one used after the pair will be entirely absent there by its input.

Use a diamond on $c,u,v,h$ with
$$
 c\prec u,\quad c\prec v,\quad u\prec h,\quad v\prec h .
$$
With external edges excluded from the matching, $c$ pairs with one of $u,v$ and $h$ pairs with the other. A prerequisite attached to $u$ or $v$ controls that choice. In particular, if $c$ is present in a balanced ideal then at least one alternative must have been selected.

### Variables and copies of literal values

A variable uses the six vertices in the two directed chains with common endpoints
$$
 a\prec T\prec u\prec v\prec b,\qquad a\prec F\prec b .
$$
Require $a$ before $Z$ and $u$ after $Z$, by the trees specified below. All external edges at this six-cycle go through relays. At a boundary state $a$ has been selected, and $u,v,b$ are absent. In a perfect matching $a$ pairs with $T$ or $F$, and the other alternative can be paired only with a vertex after $Z$. Exactly the chosen symbol $T$ or $F$ is present. The two possible completions after $Z$ are
$$
 (u,v),(F,b)\quad\text{if }T\text{ was selected},\qquad
 (T,u),(v,b)\quad\text{if }F\text{ was selected}.
$$

To use the selected symbol many times, attach to each of $T,F$ a chain of pairs $p_i\prec q_i$ with relays from the symbol to $p_1$, from $q_i$ to $p_{i+1}$ and from the last $q_i$ to its destination. Each $p_i$ has room for one further outgoing edge, the occurrence of this literal in a test. All these pairs are forced, because after removing relays each $q_i$ has just one neighbor. Use the same positive number of pairs for the two signs of a variable, enough for all occurrences on either side. Leave surplus outgoing edges unused.

The two destinations are the two alternatives of a fresh check diamond for this variable. Require its $c$ before $Z$. It must choose the only available alternative. Thus the whole chain of the selected symbol, including all its relays, must already be present, and the other chain is wholly absent. There is no freedom to expose just a prefix of the selected occurrences.

### A clause with an unambiguous choice

For ordered clause literals $l_1,l_2,l_3$, use the three tests
$$
 l_1,\qquad \neg l_1\wedge l_2,\qquad
 \neg l_1\wedge\neg l_2\wedge l_3 .
$$
For a fixed assignment at most one is true, and one is true precisely on satisfaction. Read each literal, including a complemented literal, from a fresh occurrence on the relevant sign chain.

Use an upper diamond whose first alternative requires the first test. Its second alternative requires the bottom $c'$ of a lower diamond, through a relay. The two lower alternatives require the second and third tests respectively. Require just the upper bottom $c$ before $Z$.

Here are exact test connections. A test of two literals uses one pair $p'\prec q'$ with the two occurrence edges entering $p'$ directly. For a test of three literals use one such pair on the first two literals, then a pair with inputs the previous $q'$ and the third literal. For a test of one literal use its occurrence directly. Append four unary pairs to the first test, one to the second and none to the third. A unary pair has just one input at its first vertex. Connect successive test pairs directly and feed the last output directly to the required alternative. Every such pair is forced. In order along the test, all inputs are already at vertices matched elsewhere, so its first vertex must pair with its second. In particular no diamond can use these input edges in a perfect matching.

At the boundary the upper bottom must be paired. This requires a true test, and that test forces all its pairs present. Both lower alternatives are unavailable when the first test succeeds. If a lower test succeeds, the lower bottom must be paired with its corresponding alternative and the relay to the upper diamond is present. A false test has no present pairs. The only potentially incomplete conjunction is the first two literals of the third test, and when these are both true in a satisfying clause the third test succeeds. This proves uniqueness even for partially constructed tests. The four unary pairs of the first test have the same cost as two test pairs, one lower diamond pair and the relay in either other case. Thus the selected size per clause is constant, including the obligatory upper diamond pair.

### Joining the parts

Use $Z=(z_0,z_1)$ with $z_0\prec z_1$. Join all required earlier vertices (the variable starts, the check bottoms and the upper clause bottoms) by the binary tree feeding $z_0$. From $z_1$ use the branching tree to the vertices $u$ of the six-cycles. Finally join all variable ends $b$ and **all** diamond tops $h$ by a separate tree ending at a terminal relay whose center has no outgoing wire yet. For a singleton tree use a relay on the wire. Take this terminal relay as the final pair. The pair $Z$ is forced by its relay connections. At a boundary the final tree is entirely absent. Indeed no variable end or diamond top is then present, since a diamond top needs both alternatives. At a balanced ideal containing the final relay, all the ends and tops must be present, hence also all their prerequisites. These include every non-leaf vertex, and the relay leaves are forced along with their centers.

All external edges of diamonds and variable cycles are now excluded from every perfect matching by the preceding forced-pair arguments. Every vertex has degree at most three. The two ends of each tree wire adjacent to the relay consume one available incidence each. The inputs of each test pair take at most two incidences, and the literal outputs $p_i$ have only the incoming relay, their partner and at most one test edge. The vertex $u$ on the long variable branch takes the prerequisite from the tree after $Z$, leaving $b$ free for the final tree. The directed graph is acyclic. In particular the preconditions for $Z$ are starts of cycles and bottoms of diamonds. They do not require either alternative as a directed predecessor. Every pair, edge and tree above costs constant size per variable, clause or literal use in the tests, with equalization of the two sign chains increasing their total size by at most a constant factor.

To verify existence, start by pairing each $a$ with the chosen sign, and advance all selected sign chains to the check diamonds. Take the chosen check pairs. For each satisfied clause take the true test pairs, the chosen lower pair and its relay if needed, and the chosen upper pair. Complete the tree into $Z$ and take $Z$. Complete the outgoing tree, finish the variable cycles in the displayed orders and advance the other sign chains. All tests can now finish. Complete the check diamonds and then the clause diamonds, lower before upper, filling any missing relay after its prerequisite. A completely unused lower diamond can now choose either alternative first. Finish the final tree. Each block in this order has both members joined by an arc and all external predecessors satisfied. This constructs a paired order and realizes the uniquely specified boundary state. It proves all three properties, including constant cardinality by equalization of the sign chains and the test paths.

## 4. Two candidates and their first gates

Take a left block for $A$ and a block for $B$. Extend each with a sequence of padding relays, joining consecutive centers by forward arcs from the old final center. Let their new sizes be $M$ and $M-2$ respectively, choosing the least power of two $M$ at least eight times the sum of the original sizes plus sixteen. Reverse **all** the arcs of the padded second block. Join the last left center to the first right center by one forward arc. Both are paired to their leaves even after this connection. Reversal exchanges ideals with complements of ideals and reverses paired orders. Add the final isolated variable $z$ with unit $\neg z$. Left coordinates come first, ending with the center and leaf of the last relay, in that order. Thus the middle word $p$ selects the entire left block and nothing else.

Call the combined graph excluding $z$ the graph $D$. At a balanced ideal of $D$, either the right block is empty or the left is complete. Indeed the reversed final-pair property says a nonempty balanced ideal on the right must contain its first pair. The connecting arc forces the left final center, hence the whole left block. The matchings restrict separately because the connecting edge cannot belong to a perfect matching. In particular the only balanced ideals at sizes $M-2$ and $M$ are
$$
 U=\{1,\ldots,M-2\},\qquad p=\{1,\ldots,M\}.
$$
At size $M-2$ the final left pair must be absent and accounts for both omitted positions. These ideals always are balanced, since the underlying pieces have perfect matchings without any ordering requirement.

The original target $f$ is the implication system of $D$ with the unit. A paired order requires and suffices for paired orders on each side. The sides may always be executed consecutively if both are possible. Consequently a full active chain exists exactly when both formulas are satisfiable. A satisfiable $A$ alone gives an active path from bottom to $p$, and a satisfiable $B$ alone gives one from $p$ to top, including the last step adding $z$. Therefore the required bit is forced to zero in the first case and to one in the second case whenever the budget is feasible.

Every target has a chain with at least $M/2$ decreases. Fill the left core in arbitrary order, perform both strings of padding relays in their prescribed pair orders, then fill the remaining right core and add $z$. Each completed padding pair starts at an ideal and has an intermediate violation. There are at least $M/2$ padding pairs. Since $r-1$ negations allow at most $2^{r-1}-1$ decreases, whenever feasible the exact budget is $r$.

### Removing the boundary

Define $f_A$ by deleting from $f$ the left boundary states with the right side empty and $z=0$, and $f_B$ by deleting the complements on the right of the original right boundary states, with the left side full and $z=0$. The forward padding is empty at either original boundary. Each deletion changes a one to a zero at an even word. The two sets are far apart, strictly below $M-2$ and strictly above $M$ respectively by the padding. They have the claimed cardinalities and decoding by Section 3. They can be recognized in polynomial time by testing balance and the boundary condition, or by extracting the assignment, checking it and reconstructing the unique state. These tests do not require knowing whether a witness exists.

For either variant let $Z_*$ denote its corresponding distinguished pair in the actual orientation of $D$. We need an efficiently computable cut even when the undeleted target is infeasible. For each active even word $S$ use the following rule, with complements taken in $D$.
$$
 H_*(S)=
 [\,D\setminus S\text{ has no perfect matching}\,]\ \vee\
 [\,D[S]\text{ has a perfect matching and }S\cap Z_*=\varnothing\,].
$$
Here the first graph is also induced. These tests are polynomial time by [Edmonds](https://doi.org/10.4153/CJM-1965-045-4). The bottom gives one and the last possible active even stage, all of $D$, gives zero.

Consider an active two-step segment from $S$ to $S'$. The intermediate odd value of the target is unchanged by deletion. Thus $S'\setminus S$ consists of the endpoints of an edge. Failure of a perfect matching on the complement persists, since any matching on the smaller remainder could be enlarged by that edge. A perfect matching on the selected side likewise persists. The only possible obstruction to closure is a step entering $Z_*$ with both a matching on $S$ and one on the remainder after $S'$. These two matchings together with the step edge form a perfect matching on all of $D$. Both endpoints of the segment are balanced and that edge must be the whole forced pair $Z_*$. For the left pair, $S$ is then a deleted boundary. For the reversed right pair, $S'$ is the complement on that side of a deleted forward boundary, with the left full. Each possibility contradicts activity.

At an active odd word assign the OR over active predecessor values. At the top this gives zero. This extends each even rule to a cut. Hence both variants have explicit polynomial-size budget implementations by Section 1.

### Two exceptional inputs for the first gates

We refine the odd rule at weight $M-1$. At weights $M-2,M$ the active sets coincide for both variants. The even cuts can differ only at balanced ideals, since the two matching tests otherwise decide the answer independently of the distinguished pair. At $U,p$ the left cut is zero and the right cut one. If an active odd word of weight $M-1$ has no active edge to $p$, use for **both** cuts the OR of both lists of predecessor values. This works because the two cuts coincide at each of its active successors, so either list individually is bounded by their common value. At active odd predecessors of $p$ retain the original separate rules.

The only possible remaining odd difference is at an intermediate word from $U$ to $p$. Adding the center first gives an ideal and thus an inactive odd word. Adding the leaf first gives the active word
$$
 q=1^{M-2}010^{M-1}.
$$
Its two values are forced by $U,p$ and the two active edges. In the rank formula of Section 1, the threshold $G$ is zero below weight $M-1$ and one above weight $M$. At the two middle weights it equals the cut on active words, and on inactive words it is fixed respectively at zero and one. Thus the candidates' first NOT outputs differ at precisely $q,p$. In particular the left-deleted candidate has first NOT output one at $p$, and the right-deleted candidate has output zero there. The construction is uniform, including the joint modification of the two cuts.

## 5. Complexity consequences

A full active chain witnesses infeasibility. Taking one formula tautological proves coNP-completeness of budget feasibility by reduction from unsatisfiability. Equivalently, finding whether a subcubic DAG has a perfect matching admitting acyclic contraction is NP-complete, directly by the single-block construction. Counting its balanced boundary states at the designated pair is parsimoniously #P-complete. This last claim counts states, each of which can admit many realizing orders. Membership follows by guessing the state and testing both matchings. Hardness uses the usual 3-CNF verifier encoding with a unique assignment to all gate variables for each accepting input.

For SAT, restrict the next variable of a 3-CNF to zero and one and use the resulting formulas as $A,B$. Query the predictor and follow its bit. If precisely one side is satisfiable, precisely one candidate is correct and the bit is forced to the live side. When both are satisfiable the prediction instance is outside the promise but either answer works. When neither is satisfiable no choice can lead to an accepting assignment. Enforce the polynomial time bound on all calls and verify the final assignment. This proves the necessity of $\mathsf P=\mathsf{NP}$ under either promise. For sufficiency, under that collapse check by circuit disagreement whether the first candidate is correct, choose a correct one and evaluate its first NOT. This proves Theorem 1. $\square$

The same argument with polynomial-size circuits on descriptions gives equivalence to $\mathsf{NP}\subseteq\mathsf{P/poly}$, since one may provide circuits for every possible polynomially bounded query length at polynomial total cost. Bounded-error randomized prediction similarly characterizes $\mathsf{NP}=\mathsf{RP}$ by amplification and final verification, and conversely by an RP disagreement test.

### The restriction also preserves the counting questions

The proof in [Exact counting classifications](counting.md) uses precisely the split behavior proved above, including both candidates being correct on two dead branches. Consequently its full-promise equivalences based on the split apply to the present targets too. For example, if $F$ is a GapP bit on promised descriptions, assign weights $1-F,F$ to the two branches. The sum over satisfying leaves of the products along their paths is zero on an unsatisfiable formula and one on a satisfiable formula. The induction uses arbitrary integer weights summing to one on two live branches. This gives the signed bit equivalence to $\mathsf{NP}\subseteq\mathsf{SPP}$. It even works under the exclusive promise because a subtree with no live leaves contributes zero independently of all its weights.

The cardinality statement gives a further restriction. Suppose the two **output functions** of the supplied candidates disagree at at most one word in the entire cube, with the other promises unchanged. Deterministic polynomial-time prediction is equivalent to deterministic polynomial-time decision for SAT promised at most one satisfying assignment. Indeed the reduction above has that disagreement bound at every split of such a formula. Conversely test the disagreement of the candidates by a verifier with one assignment per disagreeing input. If there is a disagreement, locate it by unique-witness prefix search and evaluate the target there to identify the correct candidate. Otherwise either works. With the exclusive promise one may run prefix search without the initial existence test and verify at the end on the SAT side. The two exceptional words for the **internal gates** are a separate guarantee.

The open issue is the efficiency of choosing a correct direction when the set of witnesses is arbitrary. Checking a proposed assignment, testing the implication target on any word, and constructing both candidates are all polynomial time. The pairing argument transfers the full choice problem to this restricted syntax. It gives neither a general polynomial-time choice procedure nor a lower bound excluding every such procedure.

## 6. Counting matchings with acyclic contraction

The first construction deliberately counts boundary states. Counting **matchings** introduces an extra freedom. When the first clause literal is true, its lower diamond may choose either partner after $Z$. We can remove that freedom using a second deadline.

**Theorem 2.** Counting perfect matchings of a DAG for which contraction gives an acyclic graph is parsimoniously #P-complete, even in maximum undirected degree three. In the reduction all perfect matchings before the acyclicity test are independent binary choices on disjoint four- and six-cycles, together with forced edges. Their total count is an explicit power of two. Moreover the polynomial
$$
 P_D(X)=\sum_{\substack{L\text{ perfect matching}\\D/L\text{ acyclic}}}\prod_{e\in L} X_e
$$
is VNP-complete under projections over every field for a polynomial-time constructible sequence of these DAGs. Internal arcs of contracted pairs are always removed. The polynomial concerns which pairs were used. It gives no multiplicity for different orders of the same pairs.

**Proof.** Use the forward block of Section 3, with the changes below. Only existence and uniqueness of the matching matter, so we make no claim about the number of boundary ideals of this modification.

For every original clause make a fresh Boolean variable $w$ with its own six-cycle, sign chains and check diamond. Require $w=\neg l_1$ using the two clauses
$$
 (\neg w\vee\neg l_1),\qquad (w\vee l_1).
$$
A binary clause $x\vee y$ needs only one diamond with bottom required before $Z$. Its alternatives are guarded by $x$ and $\neg x\wedge y$, using the occurrence and test conventions of Section 3. Its top feeds the final tree. These binary clauses use no further auxiliary Boolean variables.

Keep the three tests for an original clause except that the third is now
$$
 w\wedge\neg l_2\wedge l_3 .
$$
The second test still uses the **original** $\neg l_1$ and $l_2$. Thus before $Z$ the same mutually exclusive alternatives apply whenever the two consistency clauses pass.

Use another forced pair $Z'$ strictly after $Z$. Only the original variable cycles receive their long-branch prerequisite from $Z$. Each new $w$ receives that prerequisite from $Z'$ instead. Require the bottom $c'$ of every lower diamond before $Z'$. Keep the old requirement that $c'$ precede the upper diamond's second alternative. To respect degrees, send the one available output at $c'$ through a branching tree with two destinations, the second alternative and a leaf input of the join tree into $Z'$. Likewise one output of the branching tree of $Z$ enters the join tree of $Z'$. All connections use the relay convention. The join and branching trees at $Z'$ are the same kind as at $Z$. We may assume at least one original clause by adding a tautology on an existing variable. All newly added wires are of the forced types already checked. There is no directed cycle since lower bottoms have no predecessors and the late prerequisite goes only to the long branches of the new variables, whose assignments have already been read via their alternatives. More explicitly, the only directed paths into the deadline trees begin at variable starts, diamond bottoms or the earlier deadline, and none of those starts or bottoms has an incoming arc.

In any paired order, just before $Z$, both the original and new variables have selected precisely one sign. This follows as before because no long branch can yet finish. Check diamonds and binary consistency diamonds must pass, forcing the intended values of $w$. Each original upper diamond must also pass. This gives a satisfying assignment, and forces all variable, check, binary and upper pairings. When $l_1$ is false, the lower diamond is needed before $Z$ and its pairing is also forced. When $l_1$ is true, neither lower alternative is available before $Z$. Its bottom must nevertheless pair before $Z'$. The third test is still impossible, because $w$ is false and its unselected positive sign cannot be paired before $Z'$. Consequently the lower bottom must pair with the second test. Whichever bottom pairing is forced in a diamond, the top pairing is unique. Thus at most one matching works per assignment.

Conversely start with a satisfying assignment and the determined copies $w$. Carry out the early choices as before, including the binary tests. Route each used lower bottom to its upper alternative by the appropriate branching wires. Execute $Z$, finish the ordinary variable cycles and propagate **both** ordinary signs fully. Every delayed second test is now available, since it uses only ordinary signs. Take the remaining lower bottom pairs using those tests and complete the routing into $Z'$. Execute $Z'$ and finish the new variable branches, all remaining tests, upper alternatives, tops and the final tree in precedence order. In this description a remaining diamond alternative is taken together with its top, after all its prerequisites. Any additional required routing pairs may be advanced immediately after their inputs. This gives the unique qualifying matching. The complete construction remains linear in formula size. In particular one can recover the assignment just by inspecting which edge at each original $a$ is matched.

Guessing a matching once in edge-indicator form and checking acyclicity gives #P membership. The number of perfect matchings without the contraction test is two to the number of cycles used as variable or diamond pieces. The adjacent forced pairs may simply be taken first for this assertion. This proves the counting result.

For the polynomial assertion the predicate on an edge indicator vector is polynomial time. Convert its Boolean verifier to bounded fan-in gate equations with a unique Boolean gate transcript. Use one Boolean summation variable for each edge and gate. The product of the constant-degree gate-consistency indicators, the accepting bit and the factors $(1-b_e)+b_e X_e$ gives a polynomial-degree VNP presentation over every field. Here $b_e$ is the Boolean edge indicator. For hardness use a polynomial-size Boolean circuit checking a directed Hamiltonian cycle on the arc indicators of the complete digraph. Encode all gates by their defining width-three clauses and require acceptance. Every accepted arc set has exactly one extension. In the corresponding graph set the edge from $a$ to $T$ of every arc variable to its arc indeterminate and all other weights to one. The resulting polynomial is exactly the directed Hamiltonian-cycle polynomial. [Valiant, Theorem 5](https://sites.math.washington.edu/~billey/colombia/references/valiant.completeness.1979.pdf#page=13), gives VNP-completeness. No multiplicity needs to be divided out, including in characteristic two. $\square$

The same argument gives a direct connection to the one-bit problem without the second deadline. For each side form the polynomial enumerating its disagreement words with a variable for each selected coordinate. Set every variable to one except the truth positions of the original arc inputs in the left construction. The bijection of Section 4 gives exactly the same Hamiltonian-cycle projection. The other formula may be identically false, making the prediction instance promised throughout. The aggregate can therefore carry a universal counting polynomial even in a family where one fixed candidate is always correct.

### A bipartite version

We can additionally require the undirected graph to be bipartite, still with maximum degree three. Here are detailed wiring choices, also ensuring the boundary count in Section 3. Give both $T,F$ and every occurrence vertex $p_i$ color zero. This is consistent with the six-cycle. Between $q_i$ and $p_{i+1}$ use **two** consecutive relays, so the distance is three. Keep one relay from each symbol to its first occurrence vertex. Give both intermediate alternatives of every diamond color one. The wire from the last $q_i$ to its check alternative uses one relay, which is consistent since $q_i$ has color one. Both sign chains are still the same size.

In every test pair color the first vertex one and the second zero. All direct occurrence, test and diamond-input edges now cross colors. The lower diamond bottom has color zero. Use two consecutive relays from there to the second upper alternative. For the equal-size boundary in Section 3, increase the first test's unary padding from four pairs to five to offset this one extra relay on the lower route. All other tree nodes and the distinguished pair can be colored internally first, choosing one or two relays per connecting wire to achieve the correct parity between its endpoints. At the boundary the precondition tree is wholly present and the later trees are wholly absent. In the two-deadline counting version the new branching wires can likewise use one or two relays. Consecutive relays are always joined center to center, with private leaves forcing both matched pairs.

The terminal centers of the two padded blocks can be given opposite colors by reversing the colors of an entire block. Thus the connecting arc creates no obstruction. These changes preserve the claims of Theorems 1 and 2, including the linear size bound. In particular even a bipartite graph whose perfect matchings are easy to list by independent local choices can encode the original SAT instance through the requirement on their contraction.
