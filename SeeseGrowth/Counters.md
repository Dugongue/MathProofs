# Halting by closure of families of sets

The aim is to obtain large minimum representatives directly. A sufficient condition asks only for families of tuples of sets closed under local moves. They need not order vertices, name unique configurations, decode all pair probes or rule out all extraneous answers.

## A finite certificate

Fix a deterministic counter machine with a fixed number $l$ of natural-number registers. Instructions increment a register and jump, branch on zero with a decrement in the nonzero case, jump without change, or halt. The start has all registers zero. A configuration in a finite graph is represented by a control state $s$, sets $C_1,\ldots,C_l$ and a clock set $F$. The numerical values are their cardinalities. The sets may overlap.

For each control state give an ordinary MSO formula $I_s(C_1,\ldots,C_l,F)$ with shared unary advice. Use the following two tests.

* The start state with all sets empty is admitted.
* For every admitted tuple at a nonhalting state there exists an admitted tuple at the prescribed next state. Follow the zero test by emptiness. An increment adds one new element to the indicated set and a decrement removes one element. Untouched sets are unchanged. The clock adds one new element at every step.

**Soundness.** On every finite graph passing these tests the machine halts within the order of the graph. Starting with the empty tuple, follow any permitted successor. Inductively state and numerical register contents agree with the actual computation. After $t$ steps the clock has $t$ elements. After as many steps as vertices there is no possible larger clock, so a nonhalting state would contradict closure. Neither uniqueness of the set choices nor correctness of any proposed decoding on other graphs enters the proof.

If all formulas have rank at most $d$ and at most $a$ distinct unary parameters in total, a sentence of rank at most $d+a+c_l$ expresses the tests with some advice. Quantify the common advice once. Take a conjunction over the instructions. Within a conjunct universally quantify one tuple and existentially quantify its successor. Empty, unchanged and single-element change are first-order conditions of constant rank on the sets. The number of states affects length but contributes no depth. This bound requires a common limit on advice across all states. Fresh parameters quantified locally in the formulas count toward $d$.

Consequently a host graph carrying such a certificate for a run of length $t$ has $\mu_{d+a+c_l}\ge t$. If $t>P(d+a+c_l,w)$ its minimum equivalent width at that rank exceeds $w$ by [pumping](Tower.md). The same applies in logic with parity.

## A quantitative sufficient condition

Let $J_{\mathcal C}(d)$ be the supremum of the running times of machines with a fixed sufficiently large register count carrying a certificate as above in some member of $\mathcal C$, with rank plus common advice at most $d$. Include zero. Machines may vary without any bound on the number of states. Then
$$
 J_{\mathcal C}(d)\le R_{\mathcal C}(d+c_l).
$$
Thus the supremum is always finite at fixed $d$, despite the lack of a state bound. If it has no computable majorant, every class containing $\mathcal C$ has undecidable common theory. This last assertion follows by the [escape criterion](Escape.md), since minimum representative sizes are monotone under inclusion of classes.

More concretely it would suffice on each unbounded-width class to have a computable function $d(n)$ and certificates at cost at most $d(n)$ for the halting programs of length at most $n$ after the following compilation. Even one program attaining the longest runtime at each sufficiently large $n$ suffices. There is no requirement that its identity be computable. A computable bound on $R$ would then bound $B(n)$.

For completeness, simulate the fixed tape machine of [the tower theorem](Tower.md) by two stacks on either side of the current head, keeping its current symbol and state in finite control. A right move pushes the written symbol onto the left stack and pops the right, returning a blank if empty. A left move is symmetric with the fixed boundary rule checked by the empty left stack. Encode a stack by the integer with its top as least significant digit in a fixed base larger than the alphabet, using nonzero symbol digits. Empty means zero. To push, transfer each unit to a fixed number of units of a temporary register equal to the base, transfer back and add the digit. To pop, transfer one unit to the temporary register per full group of base-many decrements, keeping the remainder in control. Transfer the quotient back and read the remainder. The temporary register returns to zero. Input symbols and the end marker are initialized in reverse order by hardwired pushes, with the first symbol put at the head. Thus three registers suffice. With shared arithmetic routines duplicated a bounded number of times per initialization symbol as needed, at most $c(n+1)$ states suffice for an $n$-bit program. Every simulated step takes at least one counter instruction. A final halting state can be reserved.

## How the certificates arise with parity

The following explicit construction uses only two chains of nested chords. In particular it does not need linear orders as additional input or an interpretation of every graph to establish the certificate bound.

For a halting counter run with times $0,\ldots,t$, mark two chains $K,V$ from the [prefix display](Prefixes.md), of length greater than $t+1$. Permit depth zero by taking an endpoint just outside the outermost chord. For each time $j$ use one marker for each register and one for the clock. A marker crosses the prefix of length $j+1$ in $K$ and the prefix in $V$ whose length is the corresponding value. Different markers with equal depths are allowed. Mark them by register or clock role. On the clock markers put binary unary labels for the control state. Distinct endpoints can be used for every chord. All other adjacencies are immaterial.

Take a vertex-minor displaying this circle graph, available on every sufficiently high-width graph by the circle graph theorem. With the fixed coordinate marks of [the pivot calculation](Pivots.md) define the test
$$
 Q(m,U,C)\quad\Longleftrightarrow\quad
 U=(Be_m)|K,\quad C=(Be_m)|V
$$
where equality means equality of supports, zero elsewhere. Quantify the inverse trial $(x,z)$ and the response $Y$, require $M(x,z)=(e_m,Y)$ and $z=Ax$, and compare its two indicated restrictions. The only counting needed in this test is parity of $N(v)\cap x$ for one universally quantified vertex $v$. This is a fixed formula independent of machine, program and time.

To define $I_s$, existentially choose one common set $U$ and one marker per role, with state bits $s$ on the clock marker. Require $Q$ on each of them with this same $U$ and the corresponding register set or clock. In the display these are exactly the configurations of the run in prefix form. Distinct times have distinct keys $U$. Every step changes each indicated prefix by one element as required. The number of unary marks is at most $\lceil\log_2(c(n+1))\rceil+O(1)$ for the compiled program. The formulas after fixing advice have constant rank. The program bits are compiled into the control graph. The state labels used in the test only identify its states. Thus the parity variant of $J$ at cost $\lceil\log_2(n+1)\rceil+O(1)$ is at least $B(n)$ on every unbounded-width class, even on each sufficiently wide graph at that fixed $n$.

## What can be lost in ordinary logic

Replace $Q$ by **any ordinary relation** of the stated cost. A clock marker with a state label and a key can now support many possible outputs. Different times may use the same key. After joining the lists on the key, only start and closure have to hold. No check that the answers extend to a genuine pivot is needed for soundness. Indeed every finite graph satisfying the ordinary tests, even on malformed displays, still contains a clock of size at least the runtime.

One explicit tolerance criterion is the following. Suppose for each time the intended numerical configuration is represented by a nonempty family of tuples, including the empty tuple at time zero. Suppose every admitted tuple belongs to one such time and from each tuple at a nonfinal time every changed register and the clock have a permitted one-element update **with one common next key**, keeping all other sets fixed. Then closure follows. Arbitrarily many additional terminating trajectories are harmless if each added nonhalting tuple also has an admitted successor. For instance one may take any union of relabelings of the whole run by independent permutations on the register domains and the clock domain. Every tuple can continue in the relabeling that produced it. There need be no deterministic transition on sets.

An alternative, without controlling false positive tuples individually, is to give a supplied finite set of names and a supplied transition relation on them. Let each name have a nonempty supplied family of tuples of one state. Require a start name admitting the empty tuple. For each nonhalting name require every tuple there to have an updated tuple at some successor name. These are still constant-depth additional tests with fixed register count. The union over the names is a certificate. The argument uses existential continuation, so a marked subfamily of names closed in this sense suffices.

Unbounded rank-width supplies the displayed circle graphs. It is open here whether ordinary MSO can supply closed families of the required cost. The criterion asks for preservation of a computation under iteration, a different task from exact extraction of all incidences.

## Eliminating the unbounded finite control

There is a finite table for each cost and each graph which recovers the **exact maximum** certified running time even with no bound on control states. In particular for a class with decidable common theory the function $J_{\mathcal C}$ itself is computable. A computable upper bound alone would not imply this for an arbitrary numerical function.

Fix a budget split between rank and common advice. List all formulas of that rank in the tuple variables and advice, up to the finite candidate descriptions of [the type recursion](Tower.md). Disjunctions of the corresponding characteristic formulas suffice. Call this finite list the labels. For one graph with fixed advice record which labels accept the all-empty tuple. For each label record all possible instructions with next states replaced by labels, including both target labels for a conditional. Record an instruction exactly when its entire one-step closure assertion is true from that label to those labels. Include halt at every label. All table entries are MSO sentences with the advice left free, using the same additive rank overhead as before. This includes tests from labels defining the empty family, for which closure is vacuous.

Start from any label accepting the empty tuple and the zero numerical registers. At a step choose any recorded nonhalting instruction at the current label. Perform its numerical update and follow the corresponding target label. Stop whenever desired. This finitely branching tree of choice sequences has depth at most the size of the realizing graph. Indeed every finite choice sequence lifts step by step to a tuple trajectory by closure, including the increasing clock. The proof works even if a label is visited several times with different chosen instructions.

Every machine certificate gives a path in this tree by replacing its states by their defining labels. Conversely every finite path gives a deterministic machine with a certificate. Make a separate control state for each visit on the path, use its chosen instruction and point the actually followed branch to the next visit. For an unused conditional branch make a fresh halting state carrying the prescribed alternative target label. Use halt at the final visit. This preserves closure on **all** tuples, including those off the chosen path. Thus the height is exactly the largest certifiable runtime for that table.

A theory decider identifies the realizable tables by testing existential advice with the prescribed positive and negative entries, using negation to ask about existence in the class. There are finitely many tables and budget splits. Explore the finite choice trees for the realized tables and take the largest height. No termination test for trees of unrealizable tables is required. This is a mathematical decidability argument.

This gives another route to a growth proof. It suffices to force long numerical paths through the tables. There is no need to pick the machine or a policy for revisiting a label in advance.
