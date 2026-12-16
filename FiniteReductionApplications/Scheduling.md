# A scheduling gap for temporal fairness

[Teh, *Closing Gaps in Temporal Fair Division for Chores*, final question of §7](https://arxiv.org/pdf/2611.25892v1#page=10) asks about efficient approximation of the optimal temporal factor when the number of agents varies. The fixed-agent FPTAS cannot extend to that regime unless P = NP.

**Theorem.** For each fixed $1\le\rho<3/2$, it is NP-hard to distinguish instances admitting TEF1 from instances whose optimal temporal factor exceeds $\rho$. All costs are positive binary-encoded integers. Hence no polynomial-time approximation algorithm returning an allocation can guarantee a fixed factor strictly below $3/2$ unless P = NP. This leaves open approximation at or above $3/2$.

Assignments are irrevocable and the entire list of costs is known. At every prefix, agent $i$ compares her total cost after removing her most costly chore (zero for an empty bundle) to the cost she assigns to each other bundle. At factor $\rho$ the former may be at most $\rho$ times the latter. TEF1 requires factor one.

The reduction adapts [Teh's Appendix B.2, Lemma B.1](https://arxiv.org/pdf/2611.25892v1#page=21). We use a sequence of tests to leave a specified triple active. A further eight chores then prevent that triple from accepting any scheduling job, while setting a common load threshold for the other agents.

## A scheduling problem

We use the classical restricted-assignment gap associated with [Lenstra, Shmoys and Tardos](https://doi.org/10.1007/BF01585745). Here is a direct reduction. Start with 3-SAT. Replace each occurrence of a variable by its own copy, preserving its sign, and add a directed cycle of implications among the copies of each variable with multiple occurrences. This forces agreement. Each signed literal occurs at most twice since each copy appears once in an original clause, once positively and once negatively in the cycle.

Use one machine per signed literal. Each variable of the resulting formula contributes a size-two job eligible on its two machines. Each clause contributes a size-one job eligible on the machines of its literals. A satisfying assignment sends each size-two job to its false literal and each clause job to a true literal, giving maximum load at most two. Conversely, at load at most two the size-two jobs choose which literals are false and each clause job must use a true one. This proves NP-hardness of deciding load at most two. An integer load exceeding two is at least three.

## Costs and ranks

There are $k$ machines. Introduce $k$ machine agents and three additional agents $S$. Issue $k$ initial chores, then one eleven-chore test for every triple $T\ne S$ among all agents, then eight transition chores, then the scheduling jobs in any order. Index tests from zero and let $Q=\binom{k+3}{3}-1$ and $G=11Q+8$. Choose an even integer $b$ large enough that

$$
\delta=2G/b,\qquad \rho(1+\delta)<3/2,\qquad \rho\delta<1.
$$

For fixed $\rho$ a sufficiently large constant multiple of $G$ works. A test chore of rank $r$ in test $a$ costs $b^{9a+r}$ or twice that value. Transition ranks use $a=Q$. In any row, the total of all test and transition costs with exponent strictly below $e$ is at most $\delta b^e$.

Use the following rank rows for the first eight columns.

| Label | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| A | 0 | 1 | 2 | 3 | 7 | 5 | 4 | 6 |
| B | 3 | 0 | 1 | 2 | 4 | 5 | 6 | 7 |
| C | 1 | 0 | 3 | 2 | 5 | 4 | 7 | 6 |

In each test give the agents of $T$ distinct labels A, B, C and give $S$ labels A, A, B. This is possible since at most two agents are shared. Give all remaining agents A. Columns 9 through 11 have rank eight for everyone. The cost multiplier is one except for the following adjustment. Number the agents of $S$ locally as 0, 1, 2 in label order A, A, B. In the last three columns each of them values her corresponding column with multiplier one and both others with multiplier two.

In the transition give $S$ the rows A, B, C in a fixed order. Every machine agent has ranks $0,1,\ldots,7$ in this order. All multipliers are one.

Put $L=b^{9Q+5}$. Each job costs $b^{9Q+8}$ to each member of $S$. A size-$p$ job costs $pL/2$ to an eligible machine and $3L/2$ to an ineligible one. Finally, each initial chore costs the same $F$ to everyone, one plus the largest row total over all subsequent chores. All numbers have polynomial bit length since there are polynomially many blocks and exponents are $O(Q+1)$.

## Why a factor at most $\rho$ implies a schedule

The initial chores have distinct recipients. A repeat while another bundle is empty would leave positive residual. Call the remaining triple $U$. None of the initial recipients can receive any test or transition chore. Indeed, consider a first such assignment of exponent $e$ in the recipient's row. Removing $F$ leaves cost at least $b^e$. Each rank in a block has at most two preceding entries of at least that rank, as the displayed rows and the three final eights show. Earlier blocks have smaller exponents. Thus at least one of the three bundles of $U$ costs at most $\delta b^e$, contradicting the factor bound.

For any block handled entirely by $U$, consider the following necessary condition within that block. Whenever a recipient has at least two block chores, her second highest rank cannot exceed the maximum rank in either of the other two block bundles, with empty maximum $-1$. Otherwise her residual is at least $b^e$ for the exponent $e$ of that second highest rank, and the offending comparison bundle costs at most $\delta b^e$ including all earlier blocks.

If $U\ne S$, test $T=U$ gives rows A, B, C followed by rank eight. Through the first nine columns the counts of recipient strings satisfying this necessary condition at each step are $3,6,6,6,6,5,5,3,0$. [The rank enumeration](Decisions.md#reproduction) computes these small counts by trying each next recipient and checking just her comparison. Thus $U=S$.

No member of $S$ can take a first job assigned to that triple. The eight transition ranks followed by this job would give the very same nine-column obstruction. Earlier jobs all went to machines and hence cannot affect the comparisons inside $S$.

At the end, every machine agent values some bundle in $S$ at most $(1+\delta)L$. At least one of those three bundles misses both of the last two transition chores, and only one transition chore has exponent $9Q+5$ in the machine row. Removing $F$ leaves the machine's job cost, which must therefore be at most $\rho(1+\delta)L<3L/2$. This excludes ineligible jobs and forces integer load at most two.

## Why a feasible schedule yields TEF1

Give one initial chore per machine. For each test, in the local numbering of $S$, assign its columns in order to

$$
(0,2,1,0,2,1,0,2,0,1,2).
$$

For the transition, numbering $S$ in order A, B, C, use

$$
(0,2,1,2,1,0,2,1).
$$

Here is a direct check. At the start of a block each member of $S$ values her own bundle no higher than either other bundle of $S$. This is true initially. The first three recipients are distinct, and each removes her new chore for the comparison. From column four onward the following pairs give the recipient's second highest rank and the smaller of the other two maximum ranks in her row.

| Block | Pairs in order |
|---|---|
| Test | $(0,1),(0,1),(2,3),(3,5),(4,5),(4,5),(5,7),(7,8)$ |
| Transition | $(0,1),(1,2),(0,3),(2,4),(4,5)$ |

In each pair the strict rank advantage bounds the entire residual, including earlier blocks, by $\delta$ times a comparison chore's cost. At the end of a test each member of $S$ has one last-group chore of cost $H=b^{9a+8}$ in her row and earlier costs at most $\delta H$. She values each other member's last-group chore at $2H$. This restores the starting property. Comparisons toward machines hold because of $F$, and machines have zero residual so far.

The final three transition chores go to three distinct agents. Every machine therefore values each bundle of $S$ at least $L$. Assign jobs according to the schedule. After removing $F$ every machine has cost at most $L$ throughout, and sees at least $F$ at every other machine. Comparisons by $S$ can only improve. This proves TEF1 and completes the gap reduction.
