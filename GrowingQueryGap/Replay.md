# Nested replay from separate descriptions of tape intervals

A long computation may have no short description of its entire memory at a checkpoint. Instead ask that each of several pieces admit its **own** short description. The proof below uses up to a superpolynomial number of descriptions in one computation. None is supplied to the simulator. It searches locally and validates proposed descriptions even when a local transition itself requires another layer of replay.

## 1. A family of tests at a fixed space exponent

Fix $d\ge1$, put $s=n^d$, $\lambda=\lceil\log_2(s+2)\rceil$, and for sufficiently large $n$ set

$$
 D_0=\lfloor s^2/\lambda\rfloor,\quad
 b_j=\lfloor s/j^2\rfloor,\quad
 h_j=\lfloor b_j/\lambda\rfloor,\quad
 D_j=h_jD_{j-1}\quad(1\le j\le\lambda).
$$

A universal deterministic multitape machine with a fixed number of work tapes, fixed alphabet and unit head motion has read-only access to a program, $n$-bit input and advice. The program and advice each have length at most $s$. Work tapes initially contain blanks. Use absorbing halting states with motionless heads. All head coordinates and time stamps through $D_\lambda$ have $O(\lambda^2)$ bits.

Consider the run up to $D_J$ for any $0\le J\le\lambda$. Divide it recursively into aligned time intervals of lengths $D_j$. Each level $j$ interval with $j>0$ has $h_j$ children. In each child of duration $D_{j-1}=D$, on each work tape take the aligned tiles of length $D$ meeting the closed integer interval of radius $D$ about that tape's starting head. At most three tiles occur per tape. They contain every position the head can reach within the child.

For each such tile require a code of at most $b_j$ bits specifying its contents at the **end** of the child. Each code belongs to that tile alone. It is interpreted by a fixed universal decoder with $b_j$ work bits and read-only access to the code, the original input, program, advice, level, absolute time, tape and tile indices and requested offset. Include a decoder description inside the code if desired. Allow arbitrary time within the space cap. Require answers on all offsets and reject invalid symbols. Codes are existential, with no requirement that the simulated machine can find them. At $J=0$ there are no requirements.

A boundary convention matters. At the root the domain of each tape is the whole tape. Pass to a child only those selected tiles lying in the parent's domain. Use their union as the child's domain and require codes only for these tiles. Parent domains consist of whole tiles at the finer scale since successive lengths divide. No reachable cell is lost, by the triangle inequality applied to displacements since each ancestor's start.

**Theorem.** There is a language in deterministic space $O(n^d)$ with the following property at every sufficiently large length, simultaneously for all indicated programs and advice strings. Retain an input if for some $J$ the run has halted by $D_J$ and passes all the code tests for that $J$. On the $m>0$ retained binary predictions the absolute difference of accuracy from one half is at most

$$
 C(s/m)^{1/4}.
$$

Thus an exact polynomial-time solver, regardless of its polynomial degree, must fail a tile test on all but $O(s)$ inputs for **every** horizon long enough to include its computation. Indeed $\log_2 D_\lambda=\Theta(\lambda^2)$, since $h_j\ge s/(2\lambda^3)$ for large $s$. Even for a fixed $J$, the horizon is of order $s^{J+2}/\lambda^{J+1}$ with constants depending on $J$. In the first level alone one can use order $s/\lambda$ different $s$-bit descriptions per tape. The theorem imposes no joint budget of $O(s)$ bits on this list.

The conclusion does not exclude unrestricted polynomial-time solvers. It gives an obstruction to repeated **local** reconstruction across a growing number of scales. It makes no assertion that this defines a strict enlargement of all other checkpoint models.

## 2. Recursive subroutine

Given initial metadata and a locally readable initial tape on the current domain, a subroutine returns failure if a required code below this interval does not exist. Otherwise it returns final metadata and answers any requested final cell in its domain. Initial tapes at the root are blank. At a nonroot call the initial tape consists of a constant number of tile codes or references to restrictions of ancestor initial tapes. Off-domain accesses on malformed calls are rejected. Keep all computations total by checking decoder answers using the configuration bound, which takes $O(b_j+\lambda^2)$ space per code.

At level zero use [Williams, Simulating Time with Square-Root Space](https://arxiv.org/abs/2502.17779). On explicit initial windows of radius $D_0$ the fixed machine simulation takes time $O(D_0)$ including setup. One may mark a cell and test its final symbol, or mark any proposed final head position relative to its origin and test equality. Beyond the windows retain initial symbols. Replace absent positions by boundary markers. The inner input length is $\Theta(D_0)$, including padding. The resulting space bound is $O(\sqrt{D_0\log D_0})=O(s)$. Supply each read-only input bit of this simulation on demand, using tile decoders or original data. Test proposed displacements sequentially to recover final metadata. This does not store the windows.

At level $j>0$, a full list of start and end metadata is unnecessary. It would cost too much to pay $\lambda^2$ bits per head per child at high levels. Instead **do not guess exact metadata**. Enumerate only the aligned starting head tile indices for work tapes in successive children. The first indices are known and successive differences are in $\{-1,0,1\}$. The selected tiles are included among the starting tile and its two neighbors. In the case of radius exactly $D$ all three meet the window. Clip to the domain. This costs $O(h_j+\lambda^2)$ bits. Exact head coordinates and control will travel as part of computed node values.

Build a directed acyclic computation with a node per child. Its arguments are the preceding child's output for control and head positions, and for each selected tile the output of the most recent earlier child selecting it. Use the given initial data when no predecessor applies. These references are determined by the guessed schedule. Fan-in is bounded by a constant independent of level. A child output contains final metadata and the end codes for its selected tiles with a failure flag. Its total length is $O(b_j)$ since $b_j$ dominates $\lambda^2$.

Each node checks that the actual incoming positions agree with the guessed starting tiles and propagates failure. Call the lower-level subroutine on this child's initial data. Obtain final metadata and find the first valid code separately for each output tile by enumerating strings of at most $b_j$ bits, comparing decoded symbols to actual final symbols at every offset. These final symbols can be recomputed by rerunning the lower subroutine. Reject failures and check arguments to define total gates even on spurious inputs. The lower subroutine applies the same rules down to level zero.

An induction in chronological order proves correctness for a proposed schedule. Only selected tiles can change, so a previous supplied version is current whenever the prior nodes succeeded. The edge from each immediate predecessor propagates every failure. The true schedule succeeds when all descriptions exist, and a successful schedule is forced to be the true one. Code choices never affect subsequent existence since all accepted codes decode to the same data and later decoders are independent of the syntax of earlier codes. Obtain a final cell from the last node selecting its tile, recomputing that node if necessary, or from the initial data.

## 3. Why the nested evaluations fit

Unfold the computation at a requested node into a tree. Its height is at most $h_j$ and its branching is bounded. The Cook–Mertz tree evaluation theorem, in the formulation of [Williams, Theorem 2.2 and Appendix A](https://arxiv.org/pdf/2502.17779), evaluates each requested output bit in space

$$
 O(b_j+h_j\log(b_j+2))=O(b_j).
$$

Use a complete padded tree with dummy children and projection gates as necessary. Node addresses are paths of $O(h_j)$ bits. Follow a path by rescanning the schedule to find predecessors. Evaluate a requested gate table entry on demand on its supplied argument strings. No bound on the degree of the original transition is needed. The tree algorithm sees a Boolean table, including on unrealized arguments. During one lookup the outer workspace is suspended and **one** recursive lower-level workspace is used. Returning to an initial tape through ancestor references involves only already materialized argument codes or blank data, never reentry into a suspended tree evaluation.

Thus the total simultaneous space is at most a constant times $s+\sum_{j=1}^\lambda b_j=O(s)$. Constants are uniform because all levels use the same fixed tape machine, bounded fan-in and same evaluator. The schedules, metadata, offset loops and verification counters fit the indicated budgets. The algorithm loops over $J$ sequentially.

## 4. The common sign choice

Index rows by program and advice with padding to $S=4s$ bits and assign entries $\pm1$ for retained answers and zero elsewhere. The preceding algorithm evaluates each entry in $O(s)$ space. Here is the short signing argument, using the [Alon–Goldreich–Håstad–Peralta construction](https://johanhastad.se/almostindep.pdf).

Choose independent uniform field elements $u,b$ in the field of $2^{16S}$ elements. At column $i$ from zero through $2^n-1$ take sign $(-1)^{b\cdot u^i}$, with binary dot product and zeroth power one. Every nonempty product on distinct coordinates has expectation at most $2^{-15S}$ in absolute value by averaging over $b$ and counting roots. For one row with $m$ answers let $Z$ be its sign correlation sum divided by $m$. Then

$$
 \mathbb E Z^{2j}\le (2j/m)^j+2^{-15S}
$$

by pairing equal indices of even multiplicity terms and using the bias bound on the rest. For $R=m/S>2$ put $j=\lceil6S/\log_2 R\rceil$. Then $2j\le14S$ and $6S\le j\log_2 R\le7S$. The probability of $|Z|>8R^{-1/4}$ is bounded by

$$
 (2j/(64S))^j R^{-j/2}+2^{-15S}R^{j/2}<2^{-S}.
$$

For smaller $R$ the bound is automatic. A union bound gives a passing pair. Search for the first such pair by testing fourth powers with exact integers and recomputing entries, summing row by row. The field modulus can be found by trial division using $O(S)$ bits, as can field operations by elementary arithmetic. Recompute the chosen sign at the given input. Since advantage is half the absolute normalized correlation, this proves the theorem.

