# Arbitrary arithmetic patterns of P versus PSPACE on oracle grids

Let $O_0,O_1,\ldots$ be a sequence of binary oracles with one algorithm deciding $O_j(w)$ from $(j,w)$. A set $S$ of ports gives access to the tagged union

$$
 A_S=\{\langle j,w\rangle:j\in S,\ w\in O_j\}.
$$

Charge for writing queries, including the port number, and count query tape space. Use a fixed prefix coding of the port followed by the raw string. Use the unary tag $1^j0$, of length $j+1$.

**Grid theorem.** Number the ports by $\mathbb N^d$ for fixed $d\ge 1$ using a standard effective tuple coding. At $a\in(\mathbb N\cup\{\infty\})^d$ make available exactly $S_a=\{q\in\mathbb N^d:q\le a\}$. The possible regions

$$
 \{a: \mathrm P^{A_{S_a}}=\mathrm{PSPACE}^{A_{S_a}}\}
$$

are exactly the $\Sigma^0_2$ subsets of the grid, with **no monotonicity requirement**. Moreover, for every prescribed region one may simultaneously separate $\mathrm{BPP}$ from $\mathrm{PSPACE}$ relative to the same oracle at every point outside the region. A single unary test using deterministic linear space relative to the available oracle witnesses all these separations.

The infinite cuts here have access only to the union of their finite ports. There is no extra port at infinity. For example one can have equality at every finite bound and separation on taking their union, or the reverse. The oracles are recursive with no efficiency guarantee. This theorem makes no assertion of an unrelativized separation.

## 1. A more general sufficient condition

Consider an effective list of distinct nonempty sets of ports $S_i$, finite or infinite, with uniformly decidable membership. For a prescribed set $C$ of indices write $i\in C$ if equality is wanted. Suppose $C$ is $\Sigma^0_2$ and satisfies the following condition.

For every $i\notin C$ and every finite list of $j\in C$ with $S_j\subseteq S_i$, there exist $a,b\in S_i$, possibly equal, such that **no** listed $S_j$ contains both.

Then the same simultaneous realization holds. This is a sufficient condition only. For a finite list of proper lower boxes in the grid, choose one finite point of the target box outside all of them by taking the coordinatewise maximum of one counterexample per box. For an empty list use the origin. Thus the grid always qualifies with $a=b$. More generally the same observation applies to directed lower sets ordered by inclusion. Any computably presented partial order can be represented by its principal lower sets, with the top element of each such set as a private witness against all proper lower sets contained in it.

Necessity of the logical complexity bound follows without this condition. For any uniformly recursive sequence the universal bounded-space acceptance problem relative to $A_{S_i}$ is uniformly decidable. A polynomial-time machine for that problem exists exactly at equality. Existentially quantify a polynomially clocked deterministic oracle program and universally check all inputs. This is a $\Sigma^0_2$ definition. The same argument works for finite lists using finite indexing.

## 2. Ports and universal computations

A port contains free bits and coded bits. A free query is $0x$ and the bit at port $j$ is denoted $X_j(x)$. Coded queries have form $1\langle j,y\rangle$ with self-delimiting index $j$ and payload $y$. Write $m$ for the raw query length, excluding the external port tag. At length $m$ the participants of the code for $j$ are

$$
 D_j(m)=S_j\cap\{0,\ldots,m\}.
$$

Unused bits are zero. When the code is enabled and participants exist, the XOR of their answers equals $U^{A_{S_j}}(y)$ for a fixed universal bounded-space problem $U$. Just one participant need supply the answer, all others supplying zero. Its identity may vary with the construction.

Use $U$ accepting triples of a deterministic oracle program, its input and a unary space cap, asking whether acceptance occurs without exceeding the cap. Encode so that all allowed queries have length at most $|y|$. Reject invalid encodings. The finite configuration bound, or explicit detection of repetition, makes the computation total. A configuration has polynomial description length including the bounded query tape, so a counter uses polynomial space. Every polynomial-space language relative to the given oracle reduces to this one by a fixed program and polynomial unary padding. All code dependencies have strictly smaller raw length than $m$. The definition is therefore acyclic even across different codes.

If the code for $j$ is enabled from some length onward, a polynomial-time machine with oracle $A_{S_j}$ solves $U$ by reading all ports numbered through $m$ at that code and taking the XOR. Absent ports contribute zero. Hardwire finitely many short exceptions, including empty participant sets. This proves equality at $j$.

The test for separation, on input $1^n$, is

$$
 \bigoplus_{|x|=n}\left(
 \bigoplus_{j\le n} X_j(x)
 \ \oplus\
 \bigoplus_{0\le j<l\le n} X_j(x)X_l(x)
 \right),
$$

where absent port bits are zero. Reject other inputs. Iteration over the words and port numbers uses linear space. We will use either one or two fresh free tables. With one this is parity. With two it is binary inner product plus two local parities.

## 3. Scheduling the exceptional lengths

Write $j\in C$ as $\exists w\,\forall v\,R(j,w,v)$ with $R$ computable. For each $(i,t)$ with $i\le t$ search in parallel for ports $a,b\in S_i$ and the following finite evidence. For every $j\le t$ give at least one of

* a port in $S_j\setminus S_i$,
* evidence that at least one of $a,b$ does not belong to $S_j$,
* for every $w\le t$, a $v$ refuting $R(j,w,v)$.

Search by dovetailing over tuples of possible witnesses. Use only actual indices for finite lists. Emit one event for a pair when it first succeeds. Every $i\notin C$ has events for every $t\ge i$ by the condition of Section 1, applied to the finitely many positive sets among the first indices contained in $S_i$. For $i\in C$ there are only finitely many events since $j=i$ eventually has a true witness within the bound. Globally there are only finitely many events of any bounded $t$.

At each construction stage advance the dovetailing, processing one pending event in fair order if available. If there is none, fill one further raw length with zero free bits and all codes up to the stage number enabled, using the least participant when possible. Thus arbitrarily long prefixes are completed even if there are no events.

At an event choose a fresh $n$ larger than all previously filled lengths and at least as large as the chosen ports and all displayed port witnesses. Further lower bounds on $n$ are given below. Fill through raw length $n$ by the ordinary rule. Freeze the following rules on the entire interval from $n+1$ through the time bound of the machine under attack, enlarged to include $n+1$. Only codes with $j\le t$ are eligible. Use the first applicable case in the following order.

1. If $D_j(m)$ contains a port outside $S_i$, choose the least such port to supply the code bit. A supplied outside witness guarantees this at every length of the interval. This channel carries no information into $S_i$.
2. If the missing-port condition holds, enable the code. If either marked port belongs to $S_j$, choose that port as supplier. Otherwise use the least participant if there is one.
3. In the remaining case disable the code, setting every bit in the channel to zero.

When $a=b$ the second case requires that the single port be absent. Each $j\in C$ is enabled eventually since stages and event bounds eventually exceed both $j$ and a true witness, ruling out the third case. For the dependence argument below we also need to control requests from the universal computation to ports numbered above $m$. We therefore impose the following coding convention throughout. External port tags are **unary**, of length $j+1$ for index $j$. Consequently all queries of total length below $m$ can access only port indices below $m$. With this convention, case 2 requires no inclusion test for the infinite sets.

## 4. Defeating adaptive queries

Use the successive events for index $i$ against the successive polynomially clocked probabilistic oracle machines, enumerating all programs with clocks. Fix a machine with time bound $p(n)$. Vary only the tables at the marked ports on $0x$, $|x|=n$. Inside this stage all other free bits are zero. Earlier stages are fixed.

At each raw length of the event interval, every answer visible in $S_i$ at an unmarked port is constant as a function of these tables. Every answer at a marked port depends on at most its own table. This follows by simultaneous induction on raw length. In case 1 the only potentially dependent answer is outside $S_i$. In case 2 every shorter query of the bounded computation that hits an available port has port index in $D_j(m)\subseteq S_i$ by the unary tag convention. If the set misses both marks then all such answers are constant by induction. If the set contains one mark only, that mark is the only supplier and only its table can influence the computation. Case 3 makes all answers constant. Earlier lengths are fixed. The choice of supplier in case 2 is essential for this induction.

For a single mark, the only variable answers in $S_i$ are individual free bits, since no enabled code visible there can read the mark. With $p(n)<2^n$, a deterministic machine with coins fixed misses at least one bit along each transcript, so has success exactly one half under independent fair bits. This also holds averaged over coins.

For distinct marks put $N=2^n$ and call the free tables $X,Y\in\{0,1\}^N$. With coins fixed, each answer on a transcript depends on just one of $X,Y$ or is constant. The set producing a given leaf is therefore a rectangle, even with adaptive queries. The sign matrix of the target is the matrix $((-1)^{X\cdot Y})_{X,Y}$ with row and column signs changed by the two parities. Its rows are orthogonal and have squared length $2^N$. Cauchy–Schwarz gives absolute sum at most $2^{3N/2}$ on a rectangle, hence normalized contribution at most $2^{-N/2}$ under uniform tables. With at most $2^{p(n)}$ leaves, absolute correlation is at most $2^{p(n)-N/2}$. See [Arora and Barak, communication complexity](https://theory.cs.princeton.edu/complexity/bookWebNov06.pdf) for the rectangle method.

Choose $n$ sufficiently large that this is below $1/3$ and that the single-mark inequality above holds. Averaging over coins yields average success below $2/3$. Some table choice has success strictly below $2/3$ on this input. Find it by finite enumeration of tables and coin strings, evaluating raw queries recursively in decreasing length. Fix that choice for the interval. No later stage can change the computation.

The construction is recursive. Each stage fixes at least one further length. Only finitely many raw strings and nontrivial port entries occur at a fixed length, and all event tests used in a stage are bounded portions of dovetailing. To answer a given query run through its stage. Each $i\notin C$ defeats every candidate machine, proving the claimed separation. This finishes the proof.

## 5. Scope and comparison

For background on classical constructions involving joins of oracles see [Živný, Structural properties of oracle classes](https://www.cs.ox.ac.uk/standa.zivny/publications/z09ipl-preprint.pdf). The argument here uses a simultaneous prescription, including limits of increasing unions of ports, and controls arbitrary adaptive polynomial-time procedures with random coins.

The sufficient condition is substantive for arbitrary families of sets. Consider three ports, with equality requested at all three pairs. The pairs cover every two marked ports at the triple. Even a three-table inner product does not directly repair the proof with the XOR channels above. If all pair codes are active at sufficient lengths, the first pair can supply two answers whose XOR is the pointwise product of the first two table bits at any index. Each of the other pairs can use its own copy of one of these answer strings in a bounded-space computation, sum the products with the third table over all indices modulo two, and expose the resulting parity through its own pair code. Combining those two parities recovers the three-table inner product. Queries for the outer codes can be padded to cover all inner query lengths. This illustrates why independent dependence on proper subsets cannot be presumed after composition. No necessity of the pair condition is claimed.

An algorithmic distinction proved solely by arguments valid with every oracle cannot separate P from PSPACE, since even a single collapse point contradicts such a conclusion. The grid theorem specifies how much additional information a relativizing argument can fail to determine. Its equality regions can encode arbitrary $\Sigma^0_2$ data even under nested access, with every finite optional-permission diagram represented on the Boolean subgrid. Installing a set of permissions there grants every port indexed by a subset of those permissions, including the permanent origin port. This is different from granting just one port per installed permission.


## 6. A low-degree extension on the same grid

For a Boolean oracle $A$, take its canonical multilinear extension on each input length. Over a finite field at an explicitly encoded point $z$ it is

$$
 \widetilde A(z)=
 \sum_{x\in\{0,1\}^n} A(x)
 \prod_{i:x_i=1} z_i
 \prod_{i:x_i=0} (1-z_i).
$$

Use explicit coordinates and the usual polynomial-space field arithmetic, with polynomial-size element encodings in the query length. The evaluation is in polynomial space with oracle $A$ by streaming all Boolean strings and keeping a running sum. The same holds for explicit binary integer coordinates by the product bit-length bound and $n$ extra sum bits. Boolean evaluation recovers the original oracle. Thus

$$
 \mathrm{PSPACE}^{\widetilde A}=\mathrm{PSPACE}^A.
$$

Consequently the same diagrams hold if only the space side receives this extension. In particular the universal separation requirement in [Aaronson and Wigderson's definition of algebrization](https://www.scottaaronson.com/papers/alg.pdf) fails at every collapse point for this choice of extension. This addresses the canonical extension. Other low-degree extensions might carry more information.
