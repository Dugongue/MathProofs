# Height-three orders with an exact cycle for each failed clause

## 1. Statements

The height of a finite directed acyclic graph (DAG) is the maximum number of vertices of a directed path. Arcs point from prerequisites to dependents. For a perfect matching $L$ of the underlying undirected graph write $D/L$ for simultaneous contraction of its edges, deleting arcs internal to a pair. Parallel arcs across pairs cause no difficulty. Call $L$ admissible if this quotient is acyclic. This is a condition on the quotient. It differs from requiring a forest on the endpoints of the matching or merely reversing some arcs and testing the resulting orientation.

**Theorem 1.** From a Boolean formula in CNF with one to three literals per clause one can construct a height-at-most-three DAG of maximum undirected degree three, with bipartite underlying graph, in linear combinatorial size. It has the following properties.

* All perfect matchings, including the inadmissible ones, form a Boolean cube with one binary choice per variable. The matching vector is an affine function of the bits with an inverse given by coordinate selection.
* For **every** assignment, the directed simple cycles in the quotient are vertex-disjoint and are in bijection with the false clauses. Each has bounded length. On every assignment all directed simple paths have bounded length, with an absolute bound independent of the formula.
* Any fixed lower bound on undirected girth can be required, with constants depending on that bound. For a plane incidence drawing the DAG can also be chosen planar.

**Theorem 2.** For 2-CNF targets given by the implications of a DAG and one isolated negative unit, the first-negation problem of [One-bit prediction on sparse implications](../OneBitPredictionAndPairedOrders/structure.md) has the following threshold. At height at most two the prescribed budget can be tested and, when feasible, compiled in polynomial time. At height at most three feasibility is coNP-complete and a deterministic polynomial-time predictor exists exactly if $\mathsf P=\mathsf{NP}$. The latter assertions hold with bipartite underlying graph and maximum degree three. The prediction instances include two supplied candidate circuits. The proof of this part adds synchronization wires, and makes no planarity or bounded quotient height claim for those wires.

Theorem 1 also gives exact counting, solution graph and polytope transfers in Section 3. Section 5 gives unconditional proof lower bounds even when a bounded-height labeling of the quotient is explicitly encoded. These bounds apply to named proof systems. Section 6 identifies the exact maximum number of drops with a partial matching optimum, proves constant-gap hardness and finds a different threshold one gate lower. Section 7 transfers the clause objective and solution counts to the local rings of sparse tensors. Section 8 proves simultaneous lower bounds and a constant gap on the losing side of exclusive prediction instances. The full polynomial-time problem remains unresolved.

## 2. The construction

Use three levels $0,1,2$, with every arc going from a lower level to a higher level. For each variable make a disjoint even cycle in the undirected graph, with one marked edge per occurrence. Fix a traversal direction. Each marked edge is traversed from an input vertex $I$ of level two to an output vertex $O$ of level zero. Thus its arc actually points $O\to I$. Both vertices have room for one additional edge. The intended condition is that the marked edge belongs to the chosen alternating matching of the cycle precisely when the literal is false.

### Separation between occurrences

Between each $O$ and the next $I$ around the variable cycle use a path with one of the following sequences of levels, including its endpoints.
$$
 (0,1,2,1,0,1,2),\qquad (0,1,2,1,0,2).
$$
These have opposite length parity. The starting edge parity of the next occurrence is therefore freely selectable. Prescribe the same parity for equal signs and opposite parities for opposite signs. The last path is chosen to return to the starting parity, ensuring an even cycle. For a single occurrence this rule still works. With no occurrences use a private dummy marked edge of either sign with no external wires. Call the two alternating matchings zero and one in accordance with the false-literal convention. The variable bit can be read from a designated edge even for an unused variable.

Each intervening path contains two consecutive edges in each direction along the traversal. At least one edge of each of those two runs survives contraction, since two consecutive edges cannot both belong to a matching. Thus no directed path in the contracted ring can cross a whole intervening path in either direction. In particular the contracted ring itself is acyclic. These statements concern paths following the ring, before taking external wires. Every segment between successive occurrences still has internal surviving edges, so distinct occurrences do not coalesce.

An arriving wire can continue through the same occurrence to its outgoing wire precisely when $I$ and $O$ were matched together. Otherwise the direct arc points the wrong way, and a trip around the ring would have to cross a forbidden segment. No different occurrence can be reached along the ring. This is the only transmission property needed below.

### Wires between occurrences

For each clause put its occurrences in cyclic order. Connect each $O$ to the next $I$ by a fresh directed connection, also closing a one-literal clause back to its own input. Use one of two patterns.

1. Use $O\to d\to I$ with a private leaf $e$ and $d\to e$. Set $d$ at level one and $e$ at level two.
2. Use $O\to d_1\to a\leftarrow b\to d_2\to I$ with $d_j\to e_j$ for two private leaves. Put $a,e_1,e_2$ at level two, $b$ at level zero and $d_1,d_2$ at level one.

Each private leaf forces its incident matching edge. In the second pattern $b$ must then pair with $a$. The paths between ports have lengths two and five respectively. Thus no ring vertex can be matched outside its ring, and each connection contracts to a directed path through private vertices. In an undirected two-coloring of the separate even cycles, use the first pattern for equal endpoint colors and the second for opposite colors. This gives bipartiteness for the whole construction, independently of the height levels.

Any directed cycle using an external connection must follow that clause in order. An occurrence passes it on exactly when its literal is false. If all literals there are false one directed cycle results, and distinct clauses use disjoint contracted vertices. There are no other cycles, since the rings alone are acyclic. A directed simple path can travel around at most one clause, together with initial and terminal ring pieces. Within a ring it cannot cross an intervening path. This proves the constant bound on simple path length. In particular the bound also holds when some clauses are false.

### Girth and planarity

To lengthen a wire insert any fixed number of intermediate pairs $o\to i$ of levels zero and two, with the previous link feeding $i$ and the next link leaving $o$. Use the preceding connection patterns on all links. Each intermediate pair is forced after removal of the forced connection pairs. Contraction transmits in the intended direction. Each link can be colored independently once its endpoints have been colored. To lengthen a ring path repeat the initial excursion $0,1,2,1,0$ any fixed number of extra times, retaining parity. Thus both entire wire paths and ring lengths can exceed any prescribed fixed girth bound. Any undirected simple cycle leaving a ring must traverse an entire wire, because the only additional branches along a wire are private leaves.

For planarity place each ring inside a disk around its variable, with the occurrences in the cyclic order of the incident strips of a plane incidence drawing. Take the same clockwise convention from $I$ to $O$ in every variable disk. Run the two strands for an occurrence in parallel along its strip. The order of the two adjacent endpoints around the clause disk is then reversed relative to their order around the variable disk, uniformly for all occurrences. Inside the clause disk pair each output with the adjacent input on the next strip, choosing the cyclic direction accordingly. These connections can run along disjoint boundary intervals. Subdivision and attachment of private leaves preserve the drawing. This proves Theorem 1. $\square$

## 3. Consequences of the exact correspondence

**Decision, counting and formal polynomials.** Admissibility is checkable in polynomial time. Thus existence is NP-complete and counting admissible matchings is parsimoniously #P-complete, including the planar case with any fixed girth requirement. For that case use the parsimonious planar 3-CNF construction of [Hunt, Marathe, Radhakrishnan and Stearns, Section 3](https://arxiv.org/pdf/cs/9809017#page=6). Their planarization preserves the original variables and extends each satisfying assignment uniquely. One may remove tautologies and duplicates within clauses, retaining the variable list. Empty clauses can be treated by an immediate contradictory pair of units.

The polynomial summing $\prod_{e\in L} X_e$ over admissible $L$ is VNP-complete under projections on a polynomial-time constructible family even with these graph restrictions. For membership use a polynomial-size Boolean verifier on the matching bits. Sum over those bits and the unique gate transcript with the product of local truth-table indicators, the accept bit and factors $1-b_e+b_e X_e$. For hardness start with arc variables of a complete directed graph and test whether they describe a Hamiltonian cycle. Degree checks and a traversal from one vertex suffice. Encode gates by their truth tables with unique extension, require acceptance and planarize as above. Set the selected readout edge of each original arc bit to that arc's indeterminate and all other edge weights to one. This gives exactly the directed Hamiltonian-cycle polynomial in every characteristic. Apply [Valiant, Theorem 5](https://sites.math.washington.edu/~billey/colombia/references/valiant.completeness.1979.pdf#page=13).

**Optimization.** For each matching the minimum number of quotient vertices that must be removed to destroy all directed cycles equals the number of violated clauses. The same equality holds for removing arcs. Indeed the cycles are disjoint and one choice on each suffices. Thus even the optimum over matchings is exactly the minimum number of violated clauses, with no additive term. The witnesses and objective values transfer in both directions.

**Reconfiguration.** Allow one move between admissible matchings when their symmetric difference is a single alternating cycle. The solution graph is isomorphic to the graph of satisfying assignments with one-bit moves, since the only possible differences are disjoint unions of whole variable cycles. This preserves distances, connected components and endpoints. Consequently reachability between two supplied solutions is PSPACE-complete on the height-three bipartite subcubic graphs, by [Gopalan, Kolaitis, Maneva and Papadimitriou on 3-CNF connectivity](https://users.soe.ucsc.edu/~kolaitis/bio11/papers11/siamjc09.pdf#page=15). Membership also follows directly by polynomial-space reachability on the implicit state graph. This assertion does not use planarization, which could change the move graph.

**Linear extended formulations.** The convex hull of all perfect matchings of the constructed graph is affinely isomorphic to a cube. Its admissible hull is affinely isomorphic to the convex hull of the formula's satisfying assignments. These statements hold since every edge is fixed, a bit, or its complement, with a projection back onto all bits. In particular take the negative clauses $\neg x_i\vee\neg x_j$ of a bounded-degree graph. The admissible hull is its independent-set polytope up to this affine identification. By [Göös, Jain and Watson, especially Section 4](https://arxiv.org/pdf/1604.07062#page=8), there is a family on $N$ vertices of our DAG with linear extension complexity
$$
 2^{\Omega(N/\log N)}
$$
for the admissible hull. Bounded degree of their graphs ensures linear total occurrence count. This lower bound holds when finding one admissible matching is trivial by setting all bits to zero. It addresses representation of the entire convex hull.

## 4. First-NOT prediction at height three

### From orders to circuits

Use positive input variables, constants, AND, OR, NOT and one output. Let $M=2^r\ge8$, $n=2M-1$ and $p=1^M0^{M-1}$. The target $f$ is the conjunction of $x_v\Rightarrow x_u$ for every arc $u\to v$ on the first $n-1$ vertices and $\neg x_n$. A set respecting the implications is called an ideal. A word is active when $f(x)$ equals the indicator that $|x|$ is even. Orient cube edges upward.

Recall the [cut criterion and compiler](../SparseSliceChartsAndNegationComplexity/structure.md#1-the-exact-cut-criterion). A circuit with at most $r$ NOT gates is feasible exactly when no full active path exists. A bit on active words that is one at the bottom, zero at the top and nondecreasing on active edges is a cut. Given an ordinary circuit for any cut and one for the target, we can compile a circuit meeting the budget in polynomial time. The rank used in that construction is
$$
 R(x)=\left\lfloor (|x|+1-f(x))/2\right\rfloor
        -[x\text{ active and cut value zero}].
$$
Its first NOT input is $[R\ge M/2]$. We also use the converse drop bound. List NOT outputs in topological order as an unsigned integer, most significant first. It cannot increase on increasing inputs, because the first changed NOT has a monotone input once earlier outputs are fixed. It must decrease at every drop of $f$. Thus $M/2$ drops to $p$ force first output zero there and $M/2$ drops from $p$ force first output one, in any implementation at the budget.

On a full active path the isolated bit enters last. Consecutive even words are ideals differing by the endpoints of a drawn arc, since an implication violated on the intermediate word must be restored at the next step. Conversely such a pair can be entered in the violating order. Thus a full active path is equivalent to an admissible perfect matching by ordering the contracted pairs topologically. The same reasoning works for a prefix to any active even word using its induced graph.

At height at most two, every nonisolated vertex is a source or a sink. An admissible matching exists exactly when the perfect matching is unique. For a chosen matching, alternating cycles correspond to directed quotient cycles since all edges point from sources to sinks. Another matching exists exactly when an alternating cycle exists, by symmetric difference. This works for every induced graph, including the empty graph with its unique empty matching. Test for a perfect matching and then for uniqueness by deleting matched edges in turn. This computes active reachability on even words. At odd words use the OR over reachable predecessors when active. If the top is unreachable the result is a polynomial-time cut, hence gives the asserted compilation. Theorem 1 already proves coNP-completeness of budget feasibility at height three, padding to the required length by separate directed pairs. A full chain certifies infeasibility.

### A stage at which the assignment is readable

The input includes the target and two candidates with at most $r$ NOT gates, at least one correct. The target's minimum is promised to equal $r$. Any first NOT output at $p$ from any correct implementation at that budget is valid. To construct both candidates without a satisfiability test we augment a formula block.

Use auxiliary nodes with at most two incoming and two outgoing links, represented by a pair $o\to i$ at levels zero and two. Incoming links enter $i$ and outgoing ones leave $o$, using the wire patterns of Section 2. After removing the wire pairs every node is forced. Thus any binary joining or branching tree can be represented, with ordinary precedence after contraction, still in three levels.

Give each variable two fresh dummy occurrences separated from all others and each other by the same ring paths. Use the output of one for an early signal and the input of the other for a late signal. In one connection of every clause insert an auxiliary node, called its checkpoint. In addition to continuing the connection, feed its second output into a joining tree. Join all checkpoints and all early signals, leading into one distinguished auxiliary pair $Z$. From $Z$ branch to all late signals. Assume at least one variable, adding a fixed dummy if needed.

These changes preserve admissibility for every assignment. Inserting a checkpoint just subdivides the clause connection. Any new directed cycle would have to use the joining and branching system through $Z$. Its late destinations have no outgoing wire and there is no directed ring path from them to another occurrence. The graph remains bipartite of maximum degree three.

Call an ideal balanced if both it and its complement have perfect matchings on their induced graphs. By combining the matchings, every forced pair lies on one side. If $Z$ is absent from a balanced ideal, each ring is missing at least one vertex because the late input requires $Z$. In a balanced ideal just after adding $Z$ alone, each ring is still missing such a vertex and also contains its early output by the joining tree.

While $Z$ is absent, a balanced ideal has a unique matching on its selected vertices. All non-ring pairs are forced globally and a proper induced subset of each ring consists of paths with at most one perfect matching. Just after adding $Z$ both sides on every ring are proper, so the whole assignment is uniquely determined. All clause checkpoints then belong to the selected part. If a clause is false, its quotient cycle goes through its checkpoint. An ideal made of whole pairs is predecessor closed in the quotient. Thus every pair of that cycle is selected. An acyclic selected quotient at that step certifies satisfaction.

### The two implementations

Take disjoint augmented blocks for $A,B$. Pad separately with isolated directed pairs to sizes $M,M-2$ respectively, choosing $M$ the least power of two above eight times the sum of the unpadded sizes plus sixteen. Order the $A$ block first and append the isolated negative unit as the last bit. The target is the conjunction of all the implications and that unit. A full active path exists exactly when both formulas are satisfiable. If $A$ is satisfiable, a path to $p$ gives $M/2$ drops. If $B$ is satisfiable, a path from $p$ gives $M/2$ drops. Even if both fail, entering the padding pairs in their violating orders before any core vertices gives at least $M/2$ drops. This ensures exact minimum $r$ whenever the target is feasible.

For each candidate consider only the corresponding unpadded block, writing $S$ for the selected vertices there. At even weight change a target one to zero if the following local test passes.

* $S$ contains $Z$, and $S$ and $S\setminus Z$ are balanced ideals.
* The matching on $S$ consisting of the unique matching on $S\setminus Z$ and the pair $Z$ gives an acyclic quotient of the selected subgraph.

Leave everything else unchanged. Matching and acyclicity tests take polynomial time. A deletion implies satisfaction by the checkpoint argument. Conversely a satisfying assignment gives a paired order on this block, and performing it first gives a deletion at the step adding $Z$. Hence the candidate for one side equals the target precisely when that side is unsatisfiable.

Here is a cut for the modified function. On active even words, set its value to one exactly in these cases.

1. The remaining vertices of the block admit no perfect matching.
2. The block ideal $S$ is balanced, $Z$ is absent, and its unique selected matching gives an acyclic quotient on $S$.

The bottom value is one and the last even ideal gives zero. For an active two-step segment the intermediate odd word is unchanged, so the step adds the endpoints of an arc. An addition outside this block leaves the rule unchanged. In this block failure of a matching on the remainder persists, since a matching after the step could be enlarged by the new edge. In case 2 we can append that edge to the previous selected matching. The new quotient is acyclic because the old selected set is an ideal, so no new arc leads back into it. If the new remainder has a matching, combining it with the selected matching shows the new ideal is balanced. Either $Z$ is still absent, keeping case 2 true, or the added edge is precisely $Z$ and the new word was deleted. This proves closure at even stages. At active odd words take the OR over active immediate predecessors. The last even stage gives zero, so the top also has value zero. The cut compiler now supplies both candidates.

For SAT, use as $A,B$ the restrictions setting the next variable to zero and one. If precisely one branch is satisfiable, precisely one candidate works and the forced output selects the satisfiable branch. If both branches are satisfiable either choice works even outside the promise. Verify the final assignment. This proves necessity even for the exclusive promise. Conversely under $\mathsf P=\mathsf{NP}$ one can detect disagreement of the first candidate with the target, choose a correct candidate and read its gate. This proves Theorem 2. $\square$

The candidates here may have many disagreements per satisfying assignment. The [earlier boundary construction](../OneBitPredictionAndPairedOrders/structure.md#4-two-candidates-and-their-first-gates) retains an exact one-word-per-assignment guarantee without imposing height three.

**Both branches dead.** In this case both candidates work and give opposite answers. Indeed at $p$ the $A$ block is full, so its cut is zero, while the $B$ block is empty, so its cut is one. The rank formula gives first NOT outputs one and zero, respectively. Consequently this construction realizes any disjoint NP pair with exactly its intended set of possible answers, by giving one verifier formula to each side. For general pairs of formulas it realizes the forced bits of a split count. Thus the template assertions of [Section 6 on disjoint pairs](circuits.md) and the advice equivalences of [Theorem 1 on nonnegative prediction](counting.md) hold even with these height-three targets. The converse arguments in those notes work unchanged by restriction. In the exclusive case only the two one-live-branch cases are needed.

## 5. Unconditional lower bounds with explicit order labels

The exact cycle property permits a proof-system transfer that retains the auxiliary variables certifying the order of all contracted pairs.

Choose a constant $H$ greater than the maximum number of edges of any directed simple path in any quotient of the unaugmented construction of Theorem 1 with fixed wire lengths. Encode the following constraint problem by a CNF $\Phi_D$.

* There is one bit per edge and exactly one incident selected edge at each vertex.
* Every vertex has a label in $\{0,\ldots,H\}$. On matched arcs labels agree. On other arcs labels strictly increase.

Use a fixed binary encoding of the labels and forbid each incorrect local configuration by a clause. Since $H$ and the degrees are bounded, the initial width is constant and there are $O(N)$ variables and clauses for $N$ DAG vertices. This is an existence encoding with no clause variables from the original SAT instance. The simple path bound shows it decides the full admissibility question on this family.

**Theorem 3.** There are bipartite subcubic height-three instances with the following properties simultaneously.

1. The underlying graph has a cube of perfect matchings, but none is admissible.
2. Resolution refutations of $\Phi_D$ need width $\Omega(N)$ and size $2^{\Omega(N)}$.
3. Real sum-of-squares refutations using the Boolean axioms and the vanishing of each clause's falsification indicator need degree $\Omega(N)$.

This is a lower bound for this particular system of equations and bounded-height encoding. We do not infer the same for arbitrary extra variables or proof systems.

### A local substitution

Use formulas on linear-size graphs from the following standard hard family. On a connected simple 3-regular edge expander $G$ with $m$ vertices take one sign $x_e\in\{-1,1\}$ per edge. At each vertex $v$ require the product on its incident edges to be $\sigma_v$, with $\prod_v\sigma_v=-1$. Express each condition by forbidding the four wrong local assignments. Multiplication proves unsatisfiability. We use a fixed positive expansion constant, so $|\delta(S)|\ge h\min(|S|,m-|S|)$, where $\delta(S)$ is the cut. For the standard expander family, Tseitin width bound and general resolution size-width inequality see [Ben-Sasson and Wigderson, Sections 3–4](https://people.inf.ethz.ch/emo/SatSem05/Papers/BensassonWidgerson01.pdf). Our reduction has $N=\Theta(m)$.

On **every** source assignment, substitute the matching bits of Theorem 1. At each contracted vertex assign the maximum length of a directed walk ending there, capped at $H$, equivalently the maximum over walks of length at most $H$. Give each original vertex the label of its pair. This rule need not be a solution on bad assignments. Each label depends on a constant number of source bits. A bounded-length walk in the quotient can be explored in a constant-radius neighborhood in the original graph, where each traversed edge's matching status depends on at most one source variable. The graph has bounded degree.

All matching and equal-label conditions hold. If a strict inequality on a free arc fails, the tail already has label $H$. Otherwise a witnessing walk would extend by one and give the inequality. A walk of length $H$ must repeat a vertex and so contains a directed simple cycle. This cycle comes from an actually violated source clause, and the ring choices at all of that clause's occurrences are in the explored neighborhood (enlarge the radius by a constant to include all incident edges). Thus the pullback of each target axiom is implied by a constant list of source clauses on a constant set of variables. This conclusion is local even on inconsistent inputs. One can take all source clauses whose occurrence ports lie in this neighborhood.

### Resolution

Represent the substituted version of each derived clause by all clauses forbidding its falsifying assignments on the union of its variable supports. A width-$w$ clause uses $O(w)$ source bits. Any resolution step translates to local semantic consequences on $O(w+1)$ bits from the translated parent clauses. Such a consequence has a resolution derivation with weakening of width at most the number of those bits. For each full assignment falsifying the consequence, weaken a parent clause it falsifies to the clause excluding that full assignment. Eliminate the unspecified bits by branching and resolving. The same reasoning starts the derivation at an input axiom by the local substitution above. Hence a width-$w$ refutation would give a source refutation of width $O(w+1)$.

For clarity the source width argument measures a clause by the smallest number of vertex equations implying it. Initial measures are at most one, the measure of the empty clause is $m$, and measures are subadditive at resolution. The empty-clause assertion holds because any proper subset of vertex rows is independent over the binary field by connectivity. Some clause therefore has a minimal implying set $S$ of size between $m/3$ and $2m/3$. Every edge leaving $S$ occurs in that clause. Otherwise remove its endpoint in $S$, use minimality to falsify the clause while satisfying the remaining rows of $S$, and adjust this unused cut edge to restore that row. This is impossible. Expansion gives width $\Omega(m)$. Applying the cited size-width inequality to the **target** CNF now proves the exponential size bound.

### Sum of squares

We give the degree argument to make the encoding issue explicit. For background on the source bound see [Grigoriev](https://doi.org/10.1016/S0304-3975%2800%2900157-2). Work modulo $x_e^2=1$, so monomials are indexed by edge sets and multiply by symmetric difference. Choose $d=\lfloor c m\rfloor$ with $c>0$ sufficiently small that every cut of size at most $2d$ has a shore of size less than $m/5$. For monomials through degree $2d$ define
$$
 \Lambda(x^A)=
 \begin{cases}
 \prod_{v\in S}\sigma_v & A=\delta(S),\quad |S|<m/5,\\
 0 & A\text{ is not a cut}.
 \end{cases}
$$
The small shore is unique by connectivity. This gives $\Lambda(1)=1$ and is positive on squares of degree-$d$ polynomials. Indeed index the moment matrix by edge sets of size at most $d$, grouped according to equality modulo cuts. Off-block entries vanish. In one block fix a reference set. Differences from it are cuts with small shores. The symmetric difference of two such shores has size below $2m/5$, hence is the smaller shore of the corresponding difference cut. Thus each block is the outer product of the sign vector obtained from the reference.

For $|A|\le 2d-3$, toggling the three edges of $\delta(\{v\})$ preserves noncut status and changes a small shore by toggling $v$ in the cut case. The resulting shore still has size below $m/2$ for large $m$. Consequently
$$
 \Lambda\big(x^A(x^{\delta(\{v\})}-\sigma_v)\big)=0.
$$
In particular an assignment indicator on a bounded set of edges that violates one of the included vertex equations is annihilated, even multiplied by any polynomial leaving the displayed degree allowance. Multiplying by the equation acts on this indicator by a nonzero constant.

Substitute each target Boolean bit by its multilinear function of the bounded number of signs found above. A target falsification indicator becomes a sum of local assignment indicators, each violating a source clause, by enlarging to the full constant neighborhood. A violated source clause specifies all three incident bits of a failed vertex equation. Target Boolean identities hold identically after substitution. In a degree-$D$ sum-of-squares refutation
$$
 -1=\sum_j P_j^2+\sum_i Q_i F_i
$$
the $F_i$ are the target equations, and each term has degree at most $D$. After substitution, each square root has degree $O(D)$ and the products with the expanded indicators have degree at most $O(D)+O(1)$, with absolute constants. For $D$ a sufficiently small linear fraction of $m$, positivity and annihilation therefore give a contradiction on applying $\Lambda$. This proves Theorem 3. $\square$

The example also highlights the remaining difficulty. Its source inconsistency is detected by a single parity summation. These proof lower bounds are compatible with a fast algorithm on that family. General polynomial-time selection on the height-three prediction instances remains the unresolved step.

## 6. Exact decrease and a constant-gap hardness theorem

For a DAG $D$ write $\nu(D)$ for the largest size of any matching, possibly partial, whose contraction leaves a DAG. Leave every unmatched vertex as its own block. Write $f_D$ for the conjunction of the arc implications alone on the vertices. Let $d(f)$ denote the largest number of drops on an increasing chain. An extra isolated bit $z$ yields the pinned target of Section 4.

**Theorem 4.** For every finite DAG,
$$
 d(f_D)=\nu(D),\qquad d(f_D\wedge\neg z)=\nu(D)+1 .
$$
Equivalently $\nu(D)$ is the maximum number of disjoint consecutive comparable pairs in a linear extension of its reachability order. There is a constant $\delta>0$ such that it is NP-hard on bipartite subcubic DAGs of height at most three to distinguish
$$
 \nu(D)=N/2\qquad\text{from}\qquad \nu(D)\le(1-\delta)N/2 ,
$$
even when the input comes with an ordinary perfect matching. Any fixed girth requirement can be imposed, with $\delta$ allowed to depend on it.

**Proof of the identities.** A topological ordering of the contracted blocks gives a chain by inserting singleton vertices and entering each pair in the violating order. All completed blocks end at ideals. This gives one drop per pair and one more if the pinned bit is added last. Entering each pair in the opposite order instead gives the stated linear extension with consecutive pairs. Conversely, comparable consecutive elements in a linear extension must be joined by a cover arc, and disjoint such pairs can be contracted respecting the extension.

For the upper bound refine the chain to a maximal chain, which never loses drops. The unpinned target starts and ends at one. Consider each excursion from an ideal, beginning with a drop and ending at the first return to an ideal. If the added vertex at the drop is $v$, some predecessor of $v$ was missing. Choose a missing predecessor $u$ maximal in the reachability order among missing predecessors. This is a cover predecessor, since any intervening vertex would also have been missing by the ideal property. Hence $u\to v$ is an actual arc. The excursion must insert $u$ before or at its end.

Each excursion therefore provides one disjoint pair. They can all be contracted at once. Partition the additions into the successive excursion intervals and the remaining individual steps between ideals. No arc points from a later interval into an earlier one, because each completed interval ends at an ideal. Inside an excursion we contract just one cover arc. Contracting it could produce a cycle only if an alternative directed path of length at least two joined its endpoints, impossible for a cover. This proves $d(f_D)\le\nu(D)$. With a pinned bit, all drops before its insertion are drops on a prefix of an unpinned chain. Its insertion and the rest add at most one. Both identities follow.

**Proof of the gap.** Use the bounded-occurrence gap for 3-SAT-5, stated in [Hardness of Max 3SAT with No Mixed Clauses, Theorem 2.1](https://www.cs.cmu.edu/~venkatg/pubs/papers/nm-sat.pdf#page=3). It is NP-hard to distinguish satisfiable instances from instances in which every assignment violates at least a constant fraction $\epsilon$ of the clauses. Each variable occurs five times. Use the unaugmented construction of Section 2 with fixed lengths. For $m$ clauses there are $N\le C m$ vertices for an absolute constant $C$ (or a constant depending only on the girth requirement).

Consider any partial matching with acyclic contraction and $u$ unmatched vertices. Declare a wire damaged if any of its internal vertices, including private leaves, is unmatched. There are at most $u$ damaged wires. In each undamaged wire every private leaf must be paired and all remaining internal pairs are forced by those matches. This applies also to extended wires. Thus it consumes neither port and still transmits in the quotient. Declare a variable damaged if any of its ring vertices is unmatched or a damaged wire touches its ring. At most $3u$ variables are damaged. Every other ring has a whole alternating matching, so read that bit and complete the damaged variables arbitrarily.

Every clause involving only undamaged variables must be true. Otherwise the same directed cycle through its ports survives the partial contraction. At most $15u$ clauses can involve damaged variables. Consequently on a negative gap instance
$$
 \epsilon m\le15u,\qquad
 |L|=(N-u)/2\le (1-\epsilon/(15C))N/2.
$$
The positive case has a perfect admissible matching, and either case has an ordinary perfect matching given by any fixed assignment. This proves the theorem. $\square$

One may pad by isolated directed pairs until $N'=2M-2$ for the least power of two $M\ge N/2+1$. The loss in $\nu$ is unchanged in absolute terms, and $N'=O(N)$. Adding the isolated negative unit therefore gives NP-hardness of distinguishing the maximum $M$ drops from at most $(1-\delta')M$ drops for some constant $\delta'>0$. The budget feasibility problem has the reversed yes/no convention. Even with this slack in the number of drops, the minimal NOT count itself is logarithmic in the number of drops. No constant-factor lower bound for approximating that logarithmic quantity is claimed.

### Slack in the prediction promise

**Theorem 5.** There is an absolute $\gamma>0$ such that the equivalence in Theorem 2 persists even on the exclusive promise with
$$
  (1/2+\gamma)M\le d(f)\le (1-\gamma)M .
$$
Moreover write $d_-$ and $d_+$ for the maximum drops to and from $p$, respectively. One of them can be promised to equal $M/2$ and the other to be at most $(1/2-\gamma)M$. The larger one forces the bit. Given only the target on this restricted family, distinguishing which half is larger is also polynomial-time solvable exactly if $\mathsf P=\mathsf{NP}$.

**Proof.** Apply the same gap reduction separately to the two SAT restrictions in Section 4. A satisfiable restriction gives a satisfiable formula. An unsatisfiable restriction gives one with at least an $\epsilon$ fraction of clauses violated under every assignment. We may require at least one clause, replacing any empty output by a fixed nonempty satisfiable instance of the same type. To balance sizes take disjoint copies of each formula, preserving its percentage guarantee, until each has between $m$ and $2m$ clauses, where $m$ is the larger of the initial positive clause counts. Augment each side with the checkpoint system of Section 4. Both unpadded sizes are $O(m)$ since all joining and branching trees have linear size. In particular $M\le C_1m$ for some absolute $C_1$. The padding on the two sides supplies at least $3M/4$ drops in total, by the choice of $M$.

Consider a partial matching with acyclic contraction on a failed side and $u$ uncovered vertices there. Call an individual wire **link** damaged when it has an uncovered internal vertex, counting leaves, and count checkpoint pairs separately from links. There are at most $u$ damaged links. A link without damage cannot consume either endpoint and still transmits. As before, discard variables with an uncovered ring vertex or an incident damaged link, including the links for early and late signals. At most $3u$ variables are discarded. Discard also any clause whose checkpoint pair has an uncovered vertex or is incident to a damaged link, including its connection to the joining tree. This discards at most $3u$ additional clauses. In every surviving clause avoiding discarded variables, the checkpoint is forced and the whole directed route through its links is intact. A false clause would still give a cycle. Completing the assignment arbitrarily therefore violates at most $18u$ clauses. Hence $u\ge\epsilon m/18$.

For exactly one live branch we now have $d(f)\le M-\epsilon m/36$ by Theorem 4 on the disjoint union with padding. The live branch gives $M/2$ drops on its own half. This is the maximum on that half by its length and endpoint values. Concatenating a maximizing prefix and suffix gives $d_-+d_+\le d(f)$. Thus $\gamma=\min(1/4,\epsilon/(36C_1))$ works. Both candidates are still produced by the polynomial-time construction in Section 4.

A SAT search invokes a solver only needing its guarantee when exactly one branch is live. If both are live any answer works, and if the root is dead final verification always rejects. As usual the solver is a polynomial-time algorithm on all strings with correctness required on the promise. For the converse with only the target, a chain with $M/2$ drops on the left is an NP witness for the left case. With the candidates the original disagreement test also suffices. $\square$

This shows that the hardness in the prediction equivalence does not require a target whose number of drops is within a sublinear distance of the infeasibility threshold. It leaves open how to distinguish the two possibilities in polynomial time.

### A second threshold at height two

The height-two algorithm of Section 4 concerns the budget $r$ at $n=2^{r+1}-1$. Changing this to $r-1$ already gives coNP-complete feasibility at height two, with at most three occurrences per variable.

In a height-two DAG the vertices outside a partial matching cannot be on a quotient cycle. All are sources, sinks or isolated. The quotient is therefore acyclic precisely when the matching is the unique perfect matching on its covered vertices. This is a **uniquely restricted matching**. Orienting a bipartite graph from one side to the other realizes its maximum uniquely restricted matching size as $d(f_D)$ by Theorem 4. For related approximation hardness see [Mishra, On the Maximum Uniquely Restricted Matching for Bipartite Graphs](https://www.sciencedirect.com/science/article/pii/S1571065311000606). We give a direct many-one proof here, including a large-girth refinement.

**A reduction with an exact recoverable optimum.** Start from Independent Set on a simple graph $G$ with $m$ edges. Set $s=2m+1$. Make $s$ disjoint left-right diagonal pairs for each vertex. For every original edge $ij$ add all edges from the left copies of $i$ to the right copies of $j$ and vice versa. Denote the maximum uniquely restricted size by $\mu$. Then
$$
 s\alpha(G)\le\mu\le s\alpha(G)+2m.
$$
For the lower bound take all diagonal pairs at an independent set. For the upper bound the vertices contributing diagonal matches are independent, since neighboring diagonal matches give an alternating square. For each ordered original edge there is at most one matched cross edge by the same square argument. In particular $\alpha(G)=\lfloor\mu/s\rfloor$.

Here are two operations that each increase $\mu$ by **exactly one**, and preserve existence of an ordinary perfect matching. We use a convenient characterization. The edges of a uniquely restricted matching can be listed as distinct left-right pairs $(a_i,b_i)$ with no edge $a_i b_j$ for $i>j$, by topologically ordering the pairs. Conversely any such list works. Exchanging the two sides just reverses the order.

* Split a left vertex $x$ into $x_1,x_2$, partitioning its neighborhood between them, and add a new right neighbor $y$ adjacent to both. In the forward direction if $x$ is matched, keep the match on the appropriate copy and put the other copy with $y$ immediately **after** it. If $x$ is unmatched, put a new pair with $y$ first. Conversely, when both copies are matched discard the later pair and merge the copies at the earlier position. The surviving partner is external, since a pair with $y$ would have to be later, both copies seeing $y$. No external neighbor of either copy is matched strictly before the earlier position. With at most one copy matched one may simply discard its pair if present. Thus at most one match is lost.
* Replace an edge $xy$ by $x,b,a,y$ with fresh internal vertices. If $xy$ was matched, replace that pair by $(a,y),(x,b)$ in this order. Otherwise insert $(a,b)$ after the pair containing $x$ and before the pair containing $y$, ignoring either bound for an unmatched endpoint. In reverse, if $(a,b)$ was selected, delete it. The restored edge respects the order by transitivity. If both outer edges were selected, they occur as $(a,y)$ before $(x,b)$. Replace them by $(x,y)$ at the former position, moving the left endpoint earlier. If only one was selected, discard it, leaving an endpoint free. If none was selected, discard the pair containing $x$ if necessary. Again at most one match is lost.

For both operations the forward matching transformations also preserve ordinary perfection without any ordering hypothesis. Split degrees larger than three by partitioning into parts of sizes two and the remaining degree minus two, on either side as needed. The sum of the excesses over three decreases at each split. Then lengthen every edge to the same odd length by the second operation. After $b$ operations the new threshold for $\alpha(G)\ge h$ is exactly $sh+b$. All constructions have polynomial size for fixed subdivision length. In fact for every fixed $0<\eta<1$ one can attain girth at least $N^{1-\eta}$ on the resulting $N$ vertices. From a graph with $n_0$ vertices and at most $3n_0/2$ edges take an odd length $L$ with $L^\eta\ge (3n_0)^{1-\eta}$. Then $N\le3n_0 L$ and any cycle has length at least $L$. The diagonal perfect matching survives as an ordinary perfect matching.

Given such a graph on $N$ vertices and a threshold $1\le k\le N/2$, choose a power $P=2^t\ge N+2$ of linear size. Add $P-k-1$ isolated directed pairs. Add unused isolated variables to reach $4P-2$ graph vertices, and append the negative unit on a further variable. The resulting target has
$$
 n=4P-1,\qquad r=t+1,\qquad d=\nu(D)+P-k,
$$
where $D$ is the original oriented graph. Isolated pairs contribute one each by Theorem 4 and isolated vertices contribute zero. By the inversion criterion a budget of $r-1=t$ is infeasible precisely if $d\ge P$, equivalently $\nu(D)\ge k$. For completeness the criterion for arbitrary budgets follows by taking the rank at a word to be the maximum number of drops on a chain ending there. If the overall maximum is below $2^t$, this rank has $t$ bits, is nondecreasing, and increases on drops. Compile its thresholds and the monotone gated outputs as in the [rank construction](../OneBitPredictionAndPairedOrders/circuits.md#2-ranks-and-prefixes), allowing exponentially large monotone DNFs. The converse is the drop bound in Section 4. A chain witnesses infeasibility. Thus the problem is coNP-complete. The padding retains any fixed girth. For the growing girth bound choose the subdivision length with $(30n_0)^{1-\eta}$ in place of $(3n_0)^{1-\eta}$ to absorb the linear padding for $N\ge 8$, using the least eligible power of two.

If an ordinary perfect matching is desired even **after padding**, a separate bounded-degree variant works without a girth requirement. Use $a=2P-1-N/2$ additional left-right pairs of vertices, with desired contribution $b=P-k-1$. We have $b\le a\le 3b$ for $P\ge 2N+8$. Write $a$ as a sum of $b$ numbers in $\{1,2,3\}$ and for each summand $j$ use a copy of $K_{j,j}$. Each contributes exactly one uniquely restricted edge in the optimum, and has an ordinary perfect matching. This gives the same threshold.

In contrast, if a 2-CNF implication target has undirected degree at most two, the exact value of $\nu$ can be found in polynomial time at **any** height. No matching in an undirected path can yield a directed quotient cycle. In an undirected cycle traverse consistently and mark the two directions of the arcs. Contracting a matching leaves at least two surviving edges, and the quotient contains a directed cycle exactly when the surviving edges all run in one traversal direction. This includes two opposite arcs between two contracted vertices. To avoid the cycle, prescribe one surviving edge of each sign, trying all such pairs. Forbid those edges in the matching, then maximize on the remaining paths. Different components add. This gives exact inversion complexity on these implications, including with the isolated negative unit. It makes no assertion on efficient size of implementations at every smaller budget.

## 7. A common formula for quotients and local tensor rings

The optimization in Section 3 also has an exact algebraic interpretation. Let $F$ be any field and let $\varphi$ have $m$ nonempty clauses of width at most three with every variable occurring. For each clause make a clique on its satisfying local assignments. Join two records in different cliques when they disagree on any common variable. Call the resulting graph $G$. Apply [Theorem 2 on sparse tensors](algebra.md) to $G$, and let $(A,\mathfrak m)$ be the resulting local ring at the supplied optimal tuple. The slice rank is certified by that construction. With $D$ from Theorem 1,
$$
\begin{aligned}
 \max\{j\mid \mathfrak m^j\ne0\}
 &= \alpha(G)\\
 &= m-\min_{L\ {\rm perfect}}\{\text{number of directed simple cycles in }D/L\},\\
 \dim_F\mathfrak m^m
 &= \#\{L\ {\rm admissible\ perfect}\}.
\end{aligned}
$$
An independent set gives agreeing records, extendible to a full assignment satisfying all their clauses. Conversely take the records of any assignment on all the clauses it satisfies. At size $m$ the full assignment is unique because every variable occurs. Apply the monomial basis of $A$ and the clause cycles of Theorem 1. This proves both formulas. If the occurrence bound is constant, both constructions have linear combinatorial size. In particular the same bounded-occurrence gap instances demonstrate hardness for the number of removable quotient cycles, for the maximum drop problem of Section 6 and for the highest nonzero power at a supplied slice optimum.

There is a stronger approximation consequence when the graph supplied to the tensor construction is arbitrary. Write $q=\dim_F\mathfrak m/\mathfrak m^2$ for the tangent dimension and $S$ for the number of nonzero tensor entries. For any fixed $0<\epsilon<1/2$, unless $\mathsf P=\mathsf{NP}$, no polynomial-time algorithm on this family can return an integer between
$$
 \frac{\ell}{q^{1-\epsilon}}\quad\text{and}\quad \ell,
 \qquad \ell=\max\{j\mid \mathfrak m^j\ne0\}.
$$
The same holds with $S^{1/2-\epsilon}$ as denominator. The claim concerns one-sided approximation, with nonempty input graph. Indeed $q$ is the number of vertices of the graph, $\ell$ is its independence number, and $S=O(q^2)$. Take the complement of a Max Clique instance and apply [Zuckerman's inapproximability theorem](https://theoryofcomputing.org/articles/v003a006/). For the second assertion $S^{1/2-\epsilon}\le q^{1-\epsilon}$ for sufficiently large $q$, and finitely many smaller graphs can be handled exactly. This is hardness of a local invariant even though one is given the unique geometric point in the chart. It is not a hardness claim for finding the slice rank on this family.

### Local proof transfer for the same tensor family

There is also an explicit bounded-width encoding of the presence of a degree-$m$ monomial in this chart. Use one Boolean variable per record. Require at least one chosen per clique and forbid adjacent pairs. This suffices by the basis theorem. For the Tseitin source formulas of Section 5 the size is linear. Substitute each record bit by its assignment indicator on the at most three source signs. Every incompatibility axiom is automatically satisfied, and a clique's positive clause is exactly the original source clause. The substitution therefore has the bounded support and local implication properties used in Section 5. The same resolution simulation and sum-of-squares functional prove exponential size and linear degree respectively, in this encoding. This does not extend the lower bound to arbitrary encodings of a local ring or to unrestricted proofs.

## 8. Lower bounds for excluding the wrong half with constant slack

The source of Theorem 3 need not have a constant fraction of failed clauses. We now obtain simultaneous slack and proof lower bounds. This also allows the checkpoint graph, whose quotient paths no longer have bounded length.

**Theorem 6.** For infinitely many input lengths there are exclusive prediction instances as in Theorem 5, for a possibly smaller absolute $\gamma>0$, with the following property. Encode attainment of $M/2$ drops on the losing half by a perfect matching and order labels on its padded block. Use the local clauses of Section 5 with enough binary digits to give distinct labels to all contracted pairs if desired. Then refuting this half requires resolution size $2^{\Omega(M)}$ and real sum-of-squares degree $\Omega(M)$ in the specified encodings. Either half can be made the losing one. For the associated unaugmented graph the same bounds hold with constant label range, even though every acyclic partial matching leaves a constant fraction of vertices exposed. The record encoding of Section 7 has the corresponding bounds while its maximum degree of a surviving monomial is bounded away from the number of clauses by a constant fraction.

The half condition really is equivalent to existence of the indicated matching. The left half starts and ends at one with length $M$. The right half starts at one and ends at zero with length $M-1$. Attainment of $M/2$ drops forces the alternating pattern, with the pinned bit inserted last on the right. Apply Section 4. On the right a premature insertion would prevent every later return to one.

### A bounded-occurrence source with a gap

We include the probabilistic existence proof. For general background on linear levels of the Lasserre hierarchy for random constraints see [Schoenebeck](https://schoeneb.people.si.umich.edu/papers/Lasserre.html).

Use $n$ sign variables and $m=20n$ rows of three slots each. Randomly permute sixty copies of each variable into the slots. With probability tending to one, every set of $s$ rows for $1\le s\le \rho n$ touches at least $7s/4$ distinct variables, for some fixed $\rho>0$. Indeed with $b=\lfloor 7s/4\rfloor$ the union bound for a failure at $s$ is at most
$$
 \binom{20n}{s}\binom{n}{b}(b/n)^{3s}
 \le \big[C(s/n)^{1/4}\big]^s .
$$
Sampling without replacement only decreases the probability for fixed positions and a fixed variable set. The inequality uses $\binom ab\le(ea/b)^b$ and $3s-b-s\ge s/4$. Choose $\rho$ small enough that the bracket is at most $1/2$. The sum tends to zero by splitting at $\sqrt n$. At least $s/2$ variables in each such row set occur exactly once among its slots, since $3s$ slots on $v$ distinct variables give at least $2v-3s$ singletons.

Independently require each row product to equal a fair random sign. For any fixed assignment the probability that at least three quarters are correct is at most $\exp(-m/8)$ by the elementary coin-toss tail bound. This also follows by applying the exponential moment inequality $\cosh(t)\le\exp(t^2/2)$ to the sum of $m$ independent signs at $t=1/2$. A union bound over $2^n$ assignments suffices. Fix rows and signs satisfying both properties. Cancel repeated variables in a row, leaving size one or three. Remove unused variables if necessary. Every variable appearing just once in a row set survives cancellation. The CNF forbidding the wrong assignments of each row has between $m$ and $4m$ clauses, occurrence bound $240$, and at least a $1/16$ fraction violated on every assignment.

### Short derivations of sign monomials

Write $\partial S$ for the variables of odd multiplicity in rows $S$. We have $|\partial S|\ge |S|/2$ for $|S|\le\rho n$. Thus every such nonempty set gives independent equations in the sense that no nonempty subset sums to zero over the binary field. The measure of the empty clause in the width proof exceeds $\rho n$. A clause with a minimum implying set of between $\rho n/3$ and $2\rho n/3$ rows must mention every variable occurring just once in those rows, by the same delete-one-row argument. This proves linear width.

For the sum-of-squares proof choose $d=\lfloor\rho n/40\rfloor$. For $|A|\le2d$ put $\Lambda(x^A)$ equal to the product of the row signs of $S$ if $A=\partial S$ for $|S|\le\rho n/2$, and zero otherwise. Such a representation is unique by taking symmetric difference, and if it exists then $|S|\le4d$. On sets of size at most $d$ put two in relation when their difference has a representation. This is an equivalence relation, since two witnessing sets combine with size at most $8d\le\rho n/2$. Their signs multiply, producing positive rank-one blocks exactly as in Section 5. Toggling one row preserves representability in both directions when both monomials have degree at most $2d$, because $4d+1\le\rho n/2$ for large $n$. The annihilation argument of Section 5 applies also to the rows of size one. This proves the linear degree bound and, by the local substitutions already proved, both claims about the unaugmented constructions. In the damage estimates use $240$ in place of five, changing only absolute constants.

### Checkpoint labels without a growing dependency radius

Use this failed formula on one side and an equally sized satisfiable system on the other, for instance the same rows with signs from an actual assignment. Apply the augmentation and padding directly. The proof of Theorem 5 gives the constant gap and exclusive promise with a smaller fixed constant as needed. It remains to justify the local transfer through the synchronization trees.

In the quotient for an arbitrary assignment, remove the synchronization part. Keep every ring and every clause connection with its checkpoint. The removed part includes the internal vertices of links from early signals and checkpoints into the joining tree, both trees, $Z$, and the internal vertices of the outgoing links up to the late inputs. All its pairs are fixed. Its induced quotient has a fixed topological order. The interface consists only of arcs into it from early outputs and checkpoints, and arcs out to late inputs. Work first on the remaining core, ignoring the removed part. The core still has an absolute bound $H-1$ on simple path length, increasing $H$ by a fixed amount to account for checkpoint subdivisions.

In the core mark all descendants of late input pairs, including the starting pairs. This mark depends on only boundedly many source signs by the path bound. The marked set is successor closed in the core and contains no early output or checkpoint. Indeed a path from a late input cannot pass along the ring to another occurrence, and no external wire leaves that dummy occurrence. In particular no directed cycle is marked.

Give core pairs the capped walk labels from Section 5 within the core. Add $B$ to each marked label, where $B$ is a power of two greater than $2H$ and greater than the size of the synchronization part plus $H+1$. Give the fixed removed pairs successive labels strictly between $H$ and $B$ in their topological order. This respects every interface inequality. A core inequality can fail only where the original capped inequality already failed, so a bounded neighborhood still contains an actual violated source clause. Separate padded pairs may be labeled zero. All matching bits and every free label digit therefore have constant-size supports. We may take the least eligible $B$ also larger than the block vertex count, and use $1+\log_2 B$ bits with the whole unsigned range allowed.

For precision about resolution size, fix all bits of the removed and padding labels to these constants and all intermediate zero bits of core labels to zero. Only the high mark bit and a constant number of low bits per core vertex remain, since the capped part is at most $H$. This restriction leaves $O(M)$ variables and clauses of bounded width after removing true clauses and duplicates. It agrees with the substitution on every source assignment. Apply the width transfer and size-width inequality to the restriction. Restricting a resolution proof cannot increase its size, allowing weakening. Restriction also preserves the sum-of-squares degree bound, using the clause falsification indicators. Both lower bounds follow. $\square$

These refutations rule out every admissible matching using one particular encoding, with existentially quantified labels and matching choices. These bounds do not address unrestricted reasoning about the supplied circuit descriptions. The sign equations themselves are soluble by linear algebra when consistent and their inconsistency is detectable by the same method.
