# Local certificates for equivalence classes under a change of oracle

A pair test can be much cheaper than assigning a complete invariant separately to each input. We prove a local conversion when equivalence survives simultaneous changes to the data. A random walk in a graph of possible mergers would force a merger forbidden by a short certificate. This gives a polynomial probe bound even if the graph has exponentially many edges.

The first result protects a partition near a specified data set. The second constructs complete invariants under a one-change promise. The third gives a relativized application and separates robust and nonrobust tests in the same oracle. No ordinary P versus NP separation follows.

## 1. The finite theorem

Let $X$ have $N\ge2$ elements, let $B$ be a finite set of bit locations, and write $E_z$ for an equivalence relation on $X$ depending on $z\in\{0,1\}^B$. For each pair suppose an adaptive deterministic binary decision tree of depth at most $q\ge1$ decides equivalence. Trees may be different for every pair. Computation between probes is unrestricted.

**Theorem 1.** For each reference word $z_0$ there exist sets $H_x\subseteq B$ satisfying
$$
 |H_x|=O\big(q(q+\log N)(1+\log N)^6\big)
$$
such that for every $x,y$ and every $z$ agreeing with $z_0$ on $H_x\cup H_y$,
$$
 x E_z y\quad\Longleftrightarrow\quad x E_{z_0}y .
$$
The bound is independent of $|B|$.

It suffices that the trees be correct and define equivalence relations in a Hamming ball about $z_0$ of radius $qL$, with $L=O((1+\log N)^3)$ specified below. In this version the conclusion concerns words in that ball.

Keeping just $H_x$ unchanged need not preserve the entire class of $x$. The conclusion protects each pair of inputs whose respective sets are unchanged, simultaneously over all such pairs.

## 2. A weighted graph lemma

Take one representative per class at $z_0$. Work first on these representatives. For each distinct unordered pair choose the tree for one orientation. Its transcript at $z_0$ is negative. Write $R_{ij}$ for the at most $q$ tested locations. Every consistent accepting leaf gives a possible merger edge $e$ between $i,j$, labelled by a partial bit assignment on at most $q$ locations. Write $S_e$ for the locations in that assignment with values **different from the reference**. The label forces the merger on all allowed inputs extending it. It must disagree with the reference transcript somewhere. There are at most $N^2 2^q$ edges, with repetitions allowed. In the ball version a consistent leaf can be realized by changing at most $q$ bits.

Define
$$
 J=\lceil\log_2(32N)\rceil+2,\quad
 \phi=1/(32J),\quad
 h=\lceil 8\phi^{-2}\log(64N)\rceil,\quad L=2h+1,
 \quad \delta=1/(64q(L+1)^2).
$$
Unsubscripted logarithms are natural. Rounding $h$ up further by replacing the natural logarithm with the ceiling of the binary logarithm is permissible throughout for integral implementations.

**Lemma 2.** Give any nonempty subcollection of edges positive weights $w_e$, normalized so the sum of all weighted vertex degrees is one. Write $d_v$ for the initial weighted degree at $v$ and
$$
 m_v=\max_{b\in B}\sum_{e\ni v,\ b\in S_e} w_e
$$
with an empty maximum taken as zero. Then $\sum_v m_v\ge\delta/512$.

**Proof.** Suppose the sum is smaller. Delete all vertices with $m_v>\delta d_v/32$ and their incident edges. This removes edge weight at most $1/16$. Continue with the following operations on remaining parts, initially one part.

* Delete a vertex whenever its current internal degree is smaller than $(d_v+1/N)/32$. The total weight removed this way is at most $1/16$.
* In a part with a cut of weight less than $\phi$ times the smaller of the two current degree volumes, split along it, deleting the cut edges.

For the second operation charge the smaller side proportionally to current internal degrees. Whenever a vertex is charged, its part volume at least halves. Immediately before any charge perform all possible low-degree deletions, so its current degree is at least $1/(32N)$. The initial volume was at most one. Each vertex is charged at most $J$ times, for a total charge at most $\phi J\sum_v d_v=1/32$. The initial edge weight was $1/2$. A part with an edge survives.

In that part denote degrees by $d'_v$, and take the lazy weighted random walk, staying still with probability $1/2$ and otherwise choosing a specific incident edge proportionally to its weight. Each step, given its starting vertex, uses an edge whose change set $S_e$ contains any one specified bit with probability at most $\delta$, since $m_v/d'_v\le\delta$. A holding step has empty label. The stationary probability $\pi(v)$ proportional to $d'_v$ lies between $1/(32N)$ and $1/2$, the latter since there are no loops among merger edges.

Here is the mixing estimate including constants. Every cut of stationary mass at most $1/2$ has stationary flow to the other side at least $\phi/2$ times its mass. Put $Q(i,j)=\pi(i)P(i,j)$, where $P$ is the transition matrix. For nonnegative $g$ supported on mass at most $1/2$, summing the cut bound over the level sets of $g^2$ gives
$$
 \sum_{i,j}Q(i,j)|g_i^2-g_j^2|\ge\phi\sum_i\pi(i)g_i^2.
$$
By Cauchy–Schwarz and $\sum Q(i,j)(g_i+g_j)^2\le4\sum\pi(i)g_i^2$, the Dirichlet form $\frac12\sum Q(i,j)(g_i-g_j)^2$ is at least $\phi^2\sum\pi(i)g_i^2/8$. Apply this separately to the positive and negative parts after subtracting a weighted median from any function. Their energies sum to at most its energy, and the sum of squared norms bounds its variance from above. Laziness gives nonnegative eigenvalues, so the spectral theorem for the reversible walk gives, for $t\ge h$,
$$
 \left|P^t(i,j)/\pi(j)-1\right|
 \le \frac{(1-\phi^2/8)^t}{\sqrt{\pi(i)\pi(j)}}\le\tfrac12.
$$

Start the walk at stationarity and take $L$ steps. With probability at least $1/4$ its endpoints differ, by the lower mixing estimate and $\max_v\pi(v)\le1/2$. With probability at most $2\binom L2 q\delta$ two step labels conflict. In one time direction condition on the history before the later step. The probability that its change set meets any of the at most $q$ locations queried in the earlier step is at most $q\delta$. Use stationarity and reversibility for the opposite direction. A conflict must change a bit from the reference in at least one direction. Repeated negative tests alone are harmless.

We also need the negative test for the endpoints to survive. Given endpoints $i,j$, consider an individual step of the bridge. Either at least $h$ steps follow it or at least $h$ precede it. In the former case the density of the prefix through that step relative to a walk from $i$ is
$$
 P^{\rm remaining}(v,j)/P^L(i,j)\le3
$$
at terminal vertex $v$ of the prefix. In the other case reverse the walk and use the same argument from $j$. Reversibility holds also for the marked choice of a parallel edge. Thus for distinct endpoints the conditional probability that any step changes a bit of $R_{ij}$ is at most $3Lq\delta$.

Since $2\binom L2 q\delta+3Lq\delta<1/4$, some walk has different endpoints, mutually consistent step labels and no change set meeting $R_{ij}$. Paste the step assignments into the reference word, changing at most $qL$ bits. Every nonholding step identifies equivalent elements. Transitivity makes the endpoints equivalent, but their unchanged reference transcript rejects. This contradiction proves the lemma. $\square$

## 3. From certificates to one-change invariants

On the remaining edges put equal weights and, at each vertex incident to an edge, choose a bit attaining $m_v$. Add that bit to a set at that vertex. Delete every edge whose change set contains a bit just chosen at either endpoint. The total weight deleted is at least $\sum_v m_v/2$ since each edge is counted at most twice. Since the original weight for the round was $1/2$, at least a $\delta/512$ fraction disappears. Thus after $O((q+\log N)/\delta)$ rounds all edges are gone.

For each $x$ take the set of its reference representative and add the transcript comparing $x$ with that representative at $z_0$. When two sets are unchanged the two elements still belong to their respective representatives' classes. Distinct representatives cannot merge, since an accepting transcript would require a change on a chosen bit. This proves Theorem 1.

**Corollary 3.** When the actual word is promised to differ from the reference in at most one bit, the equivalence relation has a complete invariant computed separately on each input using the bound of Theorem 1 in nonadaptive probes. A label has at most $1+\lceil\log_2 N\rceil$ bits.

Order $X$. Call $x$ protected when none of its chosen bits changes. Return the tag zero and the least member of its reference class in this case. Otherwise the changed bit is known, so the whole word is known. If the actual class has a protected member use its answer, and otherwise use tag one and the least member of the actual class. Theorem 1 makes all tag-zero choices consistent and injective on the classes using them. This procedure measures probes only. It does not presume a polynomial-time search through $X$.

For uniform use, suppose elements, locations and transcripts have polynomial-length descriptions, $q$ is polynomial, and enumeration, tree access and the reference word admit polynomial-space procedures. Suppose also that the prescribed order is accessible in polynomial space. Then each set $H_x$ can be computed in polynomial space. Enumerate the representatives and transcripts again whenever needed. In a given round compute the counts for each candidate bit by enumerating incident edges and checking survival. To check survival, recompute the two endpoint selections for earlier rounds recursively, with fixed least-index tie breaking. Recursion depth is bounded by the polynomial number of rounds and only polynomially many bits of state are needed per frame. Counts have $O(q+\log N)$ bits. One can use a fixed polynomial upper bound on the number of rounds, doing nothing at isolated vertices. The same space bound holds for the postprocessing when the changed bit is supplied. There is no need to store the exponential graph.

## 4. The promise of simultaneous changes matters

Here is a quantitative separation. Fix a positive integer $s$ and let $G$ be a simple graph on $N$ vertices of girth greater than $2s$. Use one input bit per edge. At every input of weight at most $s$ take the connectivity relation of the selected edges. For two distinct points there is at most one simple ambient path of length at most $s$, since two would give a cycle of length at most $2s$. Test it if present. The pair test therefore uses at most $s$ nonadaptive probes. The same trees need not describe an equivalence relation outside the promise.

Any complete invariant, even on just the empty and singleton inputs, uses at least $|E(G)|/N$ probes in the worst case. On the empty input record the queries made for each vertex. For every edge at least one endpoint must read its bit, since otherwise both distinct labels would persist when just that bit turns on. Summation proves the claim even for adaptive computations. It applies equally to any protecting sets of Theorem 1.

For example, for large $N$ with $N^{1/(2s)}$ much larger than $s$, take independent edges with probability $p=N^{-1+1/(2s)}$. The expected edge count is $(N-1)N^{1/(2s)}/2$ and the expected number of cycles of lengths three through $2s$ is at most $2sN$. Deleting one edge per surviving short cycle leaves some graph with $\Omega(N^{1+1/(2s)})$ edges. Hence even robustness on every input of weight at most $s=o(\log N/\log\log N)$ does not suffice in general for polynomial probe complexity in $\log N$ and $s$. This leaves a gap to the sufficient radius $O(q(1+\log N)^3)$.

## 5. A sparse oracle with and without robust comparisons

Write $\mathsf{Ker}^A$ for equivalence relations with polynomial-time complete invariants relative to $A$, and $\mathsf{PEq}^A$ for polynomial-time decidable equivalences. Polynomial balance means that $xEy$ implies $|y|\le p(|x|)$ for a fixed nondecreasing polynomial $p(m)\ge m+2$. See [Fortnow and Grochow, Sections 2 and 5](https://arxiv.org/pdf/0907.4775#page=5) and [Ganz, Part I](https://hexagonmath.org/2612.00981v2) for the distinction between kernels, canonization and decision.

Take a fixed PSPACE-complete set $C$ such as true quantified Boolean formulas. The other column $B$ has at most one marked word at each length in a tower
$$
 n_1=16,\qquad n_{i+1}=2^{n_i^2},
$$
and is empty elsewhere. The columns are distinguished by a leading bit. Call a polynomial-time pair decider robust here if, fixing $C$ and all other rows at their actual values, it defines an equivalence relation with the same polynomial balance bound under **every** replacement of any one tower row by a subset of that row. The decider must remain correct as an equivalence test on those replacements, but the intended complete invariant only has to work on the actual oracle. The condition can be weakened to the Hamming balls used in Theorem 1 as long as the bounds hold on every finite restriction used below.

**Theorem 4.** There is an oracle $A=C\oplus B$ as above satisfying all three properties.

* Every relation with such a robust polynomially balanced decider belongs to $\mathsf{Ker}^A$.
* Some length-preserving equivalence relation with classes of size at most two belongs to $\mathsf{PEq}^A$ and has no polynomial-time complete invariant relative to $A$.
* The unary nonemptiness problem for $B$ belongs to $\mathsf{UP}^A$ and lies outside $\mathsf{coNTIME}^A(2^n/n)$.

The first assertion works for every choice of the sparse column as above. The second and third require a choice by diagonalization.

**Proof of the robust assertion.** We include the length bookkeeping because independently choosing labels on equal-length inputs would not suffice. Let $m=|x|$. Choose a fixed large integer $D$ so that, on every pair with shorter input of length $m$ and longer length at most $p(m)$, the clock is at most $(m+2)^{D/2}$ after enlarging $D$ for the constant factor. Reject incompatible lengths first. For each sufficiently late tower length $n$ put
$$
 a_n=\lceil n^{1/D}\rceil,\qquad b_n=2^n .
$$
Every comparison involving an input of length below $a_n$ is independent of the $n$-th row, since even its compatible partners give clock less than $n$. The enlarged bands $[a_n,p(b_n)]$ are disjoint for all sufficiently late rows. Treat the finitely many earlier rows as fixed constants. The tower is recognizable up to any relevant polynomial bound by iterating with capped arithmetic.

For a given late $n$, take the empty $n$-th row as reference. On the interval $[a_n,b_n]$ the desired sets $H_x$ must agree across lengths but be computable in space polynomial in $m$, which may be far smaller than $b_n$. For every dyadic interval $[u,2u)$ with $u$ a power of two, apply Theorem 1 to the finite universe of strings in the length range
$$
 [u,p(2u)]\cap[a_n,b_n].
$$
Omit empty blocks and take empty sets in singleton universes. Here the data bits are just the $n$-th row. On input length $m$ in the band take the union of the sets contributed by the ranges containing $m$. There are $O(1+\log m)$ such ranges and every participating length is at most $p(2m)$. Two strings in the band that are equivalent in either world are covered together by the range for the dyadic interval of their smaller length. Thus the protected strings in the band have identical pairwise equivalence patterns in the two worlds. The uniform space bound from Section 3 is polynomial in $m$, since $n\le m^D$, the tree clock is polynomial in $m$, and the logarithm of the number of strings is polynomial in $m$.

Define the global answer class by class. If the actual minimum length of a class is outside every $[a_n,b_n]$, use tag zero and the least actual member in length-lexicographic order. If the minimum length belongs to such a band, inspect its members inside the band. If any is protected use tag zero and the least **reference** member of that protected member's class, taking the minimum over all lengths. Otherwise use tag one and the least actual member. A class meeting a length below $a_n$ is identical under the replacement because every comparison with that shorter member is unchanged. Thus in the protected case the reference minimum is also in $[a_n,b_n]$. Protected members agree on the answer and distinct protected classes within one band yield distinct answers by Theorem 1. Tag-zero answers cannot collide between bands or with the outside rule by their lengths. The tag-one answers are automatically consistent and distinct.

Here are details that put the rule in polynomial time with $A$.

* If $m$ is in an enlarged band, all earlier tower rows can be read in their entirety in polynomial time in $m$. Indeed the preceding tower length is $\sqrt{\log_2 n}$, while $m\ge n^{1/D}$. Even a fixed polynomial in $p(b_n)$ is too small to reach the next row for large $n$. With the earlier marks supplied as explicit data, all reference calculations in space polynomial in $m$ can be made by polynomially many questions to $C$, one per output bit. Simulating internal $C$ calls still takes polynomial space.
* For $m\in[a_n,b_n]$, query the actual bits of $H_x$. If protected, return tag zero and the reference minimum directly. If the actual class reaches below $a_n$, this gives precisely its unchanged minimum. Otherwise $x$ itself supplies the protected member. If any bit is marked, the whole actual row is now known by sparsity. For $b_n<m\le p(b_n)$ simply read all $2^n$ bits, which costs polynomial time in $m$.
* With the row known, implementing the rule uses polynomial space on the explicit data. Only partners of length at most $p(m)$ need be enumerated, and the sets and reference minima needed for those partners have polynomial-space procedures in their lengths. Thus $C$ suffices. An actual minimum in another band is impossible since $m$ would then belong to that band's enlarged interval.
* Outside all enlarged bands a class cannot have its minimum inside a band. All relevant tower rows can be read explicitly. Indeed for any late row either $m<a_n$, so its bits cannot affect comparisons with $x$, or $m>p(b_n)$, so its table is short enough to read. Use $C$ for the least-member search.

This proves the first assertion.

**Proof of the separations.** In length $n$ identify $x$ and $y$ exactly when they are equal or $x\oplus y$ is marked in $B$ and nonzero. Leave distinct lengths unrelated. This is an equivalence relation on the actual sparse column. At a fresh tower length, run a proposed invariant on all $2^n$ inputs with that row empty. Freeze all other relevant bits. If labels collide, keep the row empty. Otherwise at most $2^n q(n)$ pairs can have their nonzero difference queried by an endpoint, for a polynomial clock $q$. Among the $\binom{2^n}2$ pairs choose one avoiding these queries and mark its difference. Both labels are preserved and the pair becomes equivalent. This is precisely the one-change obstruction of Section 4 in a translation action. The possibility of two simultaneous nonzero shifts is excluded by sparsity, so this test need not remain transitive after arbitrary row replacements.

Interleave the preceding stages with stages for clocked nondeterministic machines proposed for the complement of unary nonemptiness. Take a fresh tower length $n$ so large that the proposed bound $c2^n/n$ including any fixed constant factor is less than $2^n$. On the empty row, if there is no accepting path keep it empty. Otherwise preserve one accepting path and mark a position it did not query. In either case the answer is incorrect. At each stage freeze all rows through the relevant query bound and the chosen length, filling unused rows with zero, and continue beyond that cutoff. The set $C$ is fixed throughout. Guessing a word of the indicated length gives unambiguous verification of nonemptiness. This proves Theorem 4. $\square$

## 6. Limits of the argument

The finite proof is local to a reference partition and protects comparisons, with exact invariant recovery when one hit reveals all changed data. For unrestricted changes a hit does not identify the new data. Even at one change, if transitivity is guaranteed only on the final oracle, the walk can pass outside the validity domain. In particular a general oracle table of labels for previous relations cannot be treated as independent freely alterable bits while retaining their required semantics. The proof does not yield $\mathsf{PEq}^A=\mathsf{Ker}^A$ or resolve [Fortnow–Grochow Question 5.11](https://arxiv.org/pdf/0907.4775#page=16). It isolates a quantitative place where extending the method to arbitrary decisions would require a further theorem.
