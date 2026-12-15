# The real complexity of adaptive observation

How much does one more observation buy when a solver may set a real parameter after seeing earlier replies? For prescribed linear sensors, every pair of blocks in the real polynomial hierarchy can be realized by one more observation. Whether the final action is a binary decision, an algebraic witness or an unrestricted semialgebraic witness determines the remaining blocks.

This is a complexity classification under polynomial-time many-one reductions. It does not require or prove that successive levels differ. The hardness statements use the closed-cube normal forms of [*Closed cubes in the real hierarchy and the complexity of geometric matching*](https://hexagonmath.org/2612.02200v1). The reductions from those normal forms are given below. The observation model extends the common-answer condition in *The Connective Engine across observation systems* to a continuum of legal questions. The input is one fixed hidden world throughout a run.

## 1. Three exact classifications

Fix $k\ge1$. Worlds form a compact semialgebraic subset of a real cube. Inputs give quantifier-free polynomial tests with binary rational data. A query chooses a sensor from a finite menu and a setting in a closed cube. Its reply is a vector of linear measurements of the world, with coefficients affine in the setting. All dimensions may vary. One query costs one, regardless of the number of output coordinates. A deterministic strategy must succeed in at most $k$ queries on every world. Queries can be repeated and made in any order. There is no continuity requirement on the strategy.

| Required output | Complete level |
|---|---|
| Identify which of two disjoint compact sets contains the world | $\Sigma_{2k}\mathbb R$ |
| Return a point of a cube satisfying polynomial equations depending on the world, of fixed bounded degree in the answer | $\Sigma_{2k+1}\mathbb R$ |
| Return a point of a cube satisfying a quantifier-free semialgebraic test depending on the world | $\Sigma_{2k+2}\mathbb R$ |

The second row holds already for degree four in the answer. The last two rows remain hard when each individual world has an acceptable answer. All lower bounds use only $k$ sensor types. The information read by a sensor consists of coordinate projections and a block of differences $h_i-u_i b_i$ involving one scalar coordinate $b_i$. Thus the variable part in each sensor matrix has rank at most one.

**Membership.** Alternate existential queries and universal replies $k$ times, padding short strategies by repetition. An inconsistent transcript imposes no condition. Replies may be universally quantified over all reals. A finite menu choice can be encoded by a real variable restricted to its list of indices. For binary decisions failure of a terminal cell is witnessed by two worlds of opposite labels having the given replies. Universal quantification over both joins the last reply block. For general answers finish with an existential answer and a universal compatible world. The prefix is exact because a query may depend only on the preceding transcript. Semialgebraic choice even supplies semialgebraic policies on the winning histories.

For the equation case, let $d$ be the number of answer coordinates and $D$ the fixed degree bound. Set $M=\binom{d+D}D$. All equations supplied by all compatible worlds lie in an $M$-dimensional vector space. At most $M$ actual equations span them, obtained from at most $M$ worlds. Consequently the cell is feasible exactly when **every list of $M$ compatible worlds admits one common answer**. Lists allow repetitions. With no compatible world the test passes vacuously. Quantify the list in the last universal reply block and then quantify the answer. Though the formula allows an answer depending on the list, a spanning list supplies a single answer for the entire cell. This is a polynomial-size construction for fixed $D$.

## 2. Forcing the order without restricting the solver

Use a source sentence with prefix

$$
\exists x_1\ \forall y_1\ \cdots\ \exists x_k\ \forall y_k
$$

on closed cubes, with the additional blocks specified below. Use $[-1,1]$ throughout, padding empty vectors if necessary. Introduce independent keys $r_i\in[-1,1]$. A setting $u_i$ consists of the proposed $x_i$ and, for $i>1$, a guess for $r_{i-1}$. A world stores $y_i,r_i,b_i,h_i$ for every $i$. Query $i$ returns

$$
(y_i,r_i,h_i-u_i b_i).
$$

Base worlds have arbitrary $y,r$ and all $b_i,h_i$ zero. In the binary case they carry label zero. In the answer cases they require an additional answer coordinate $s=0$. For every $i$ include guard worlds with the same free $y,r$, with $b_i=1,h_i=0$, all other blocks zero **and one extra guard coordinate** equal to one in block $i$. This coordinate is always read directly by sensor $i$ and is zero in all other worlds. Guards carry label one or require $s=1$.

Every successful policy on every base run must query each type exactly once. Otherwise a guard is indistinguishable. Include test worlds with $b_i=1$ for every $i$, and $h_i$ equal to an arbitrary stored setting at that index. All guard coordinates vanish. The test has the same transcript as the base run exactly when its stored settings match the actual choices, by induction through the queries.

Call a key guess bad when its distance from the preceding key is at least $1/2$. In every reduction, matching a test with a bad guess to a base transcript prevents success. Thus a type $i>1$ cannot be queried before $i-1$ on a base run. Indeed the still unseen $r_{i-1}$ can be set to an endpoint at distance at least one from the guess without changing the history up to that query. Complete the base run and store all its settings in a test. This contradiction forces chronological order, even for policies whose ordering depends on the replies.

## 3. Hardness

For the first row take a positive Boolean combination of strict tests as the source matrix $F(x,y)$. Include label-one test worlds precisely when a guess is bad or $F$ is false on the stored choices and replies. This is a compact set because the failure condition is closed. No additional hidden variable is needed. Base, guard and test sets are disjoint by their flags.

For the second row the source ends with $\exists a$ in a cube and one quartic equation $F(x,y,a)=0$. Include **all** test worlds. Their contract consists of

$$
(1-s) F(x,y,a)=0,\qquad (1-s)(g_i-r_{i-1})=0\quad(2\le i\le k),
$$

where $g_i$ is the stored guess. To keep the degree in the answer at four, introduce answer coordinates for all quadratic monomials of $a$, require their defining equations in every world, and rewrite the quartic as a quadratic in the enlarged list. Each new coordinate lies in the cube. The type-specific equations can be selected by polynomial world indicators, for example the base indicator $\prod_i(1-b_i)$ and the guard indicators themselves. The test indicator is one minus their sum. For fixed $k$ expansion is polynomial. A test alone accepts $s=1$.

For the third row the source ends with $\exists a\,\forall z$ on cubes and strict matrix $F(x,y,a,z)$. Again include all tests, now storing a further hidden $z$ which no query reads. Require either $s=1$ or all key guesses exact and $F$ true. Hidden coordinates unused by bases and guards may be set to zero.

A true source sentence gives a policy. Ask in order following a winning strategy and copy preceding keys exactly. Any nonzero difference or guard coordinate rules out the base, so return one or set $s=1$. On a base transcript use label zero or $s=0$ with the source witness. In reverse, fix the base keys to zero. The forced order gives legal source choices. A matching test forbids any false matrix in the binary case. In the other cases a common answer must have $s=0$, and the matching tests enforce the required equation or the matrix for **every** hidden $z$. This proves all three reductions.

The binary and general reductions directly classify their respective closed-cube strict prefix problems even if one leaves the equivalence with unrestricted levels as a separate input. The equation reduction uses the closed-cube quartic form ending existentially. For notation and earlier normal forms see [Schaefer and Štefankovič](https://arxiv.org/abs/2210.00571).

## 4. Exact observation has a finite robust implementation

**Theorem.** Let the worlds form a compact metric space $X$, with finitely many possible answers whose acceptance sets are relatively open. This includes the binary problem above, since each compact label class is the complement of the other in $X$. Let each question have a continuous reply in a finite-dimensional real space. For fixed finite depth the following are equivalent.

1. An arbitrary exact deterministic policy succeeds.
2. A finite tree succeeds with finitely many questions and finite quantization of replies, despite an adversarial perturbation of positive uniform radius at every query.

If questions can be approximated uniformly on $X$ by rational settings, only rational settings and rational thresholds are needed. The proof also works for infinitely many answers with open acceptance sets.

**Proof.** Strengthen the induction statement to a compact cell $K\subset X$. A winning policy on $K$ produces a finite robust tree working on an open neighborhood of $K$ in $X$. At depth zero use the acceptance set of a common answer, handling the empty cell trivially with any answer. For positive depth let $f$ be the first exact question. At each $y\in f(K)$ the remaining policy wins on $K\cap f^{-1}(y)$. By induction a finite robust subtree works on an open set $O_y$ around that fiber.

The compact set $f(K\setminus O_y)$ misses $y$. Pick an open rational box $B_y$ around $y$ so that even a slightly enlarged closed box misses this compact set. Finitely many of the smaller boxes cover $f(K)$. For each selected box, delete from $X$ the closed set of points outside its $O_y$ whose replies lie in the enlarged closed box. All deletions miss $K$. Intersect the remaining open neighborhood with the inverse image of a sufficiently small neighborhood of $f(K)$, so that perturbations of some common positive size still land in the union of smaller boxes. Use the first smaller box containing the reported reply. Shrinking the radius below every enlargement margin ensures the chosen subtree works. Take the minimum with the finitely many subtree tolerances. A uniformly close rational setting can consume half the tolerance. This proves the induction, and zero perturbations prove the converse.

For semialgebraic data the compiler can first decide exact solvability by the prefix above. On a positive instance enumerate finite rational trees and positive rational tolerances, verifying each leaf by real quantifier elimination. The theorem guarantees termination. Equivalently, the finite information passed to the Engine consists of the answer labels and the jointly possible reply bins for each path. Retain existential feasibility with a **single shared world** through the path. Independent feasibility checks for its separate questions can introduce fictitious plays.

**Precision can be expensive.** Two compact classes with a single coordinate probe can require exponentially many fractional bits in a short description. Inside the world impose $z_0=1/2$, $z_{i+1}=z_i^2$ for $0\le i<m$. The sole visible coordinate equals zero on one class and $z_m$ on the other. Exact depth one suffices. Radius $2^{-2^m-1}$ already allows a common midpoint at every repetition. Thus no polynomial precision guarantee follows from the finite-tree theorem. The openness assumption also matters. Reading a real number and returning that exact number is possible at depth one and fails at every positive noise level.
