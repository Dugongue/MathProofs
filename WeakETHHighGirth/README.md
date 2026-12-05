# A high-girth target equivalent to refuting Weak ETH

**December 4, 2026.** For every fixed integer $a\ge 2$, refuting Weak ETH is equivalent to giving a deterministic $2^{O(N^\rho)}\operatorname{poly}(L)$-time SAT algorithm for some fixed $0<\rho<1/a$ on the following family:

- Each clause has two or three distinct literals and each variable occurs in at most three clauses.
- The incidence graph has girth at least $2N^{1-1/a}$, with forests assigned infinite girth.
- At most $N^{1/a}$ variables appear in ternary clauses.
- Every variable occurs twice or three times, the average occurrence is at most $2+N^{1/a-1}$, and deleting at most $N^{1/a}$ variable vertices breaks all incidence cycles.

Here $N$ is the number of occurring variables and $L$ the encoding length. The case $a=2$ gives degree at most three, girth at least $2\sqrt N$, at most $\sqrt N$ variables in ternary clauses, and the target $2^{O(N^{1/2-\delta})}$ for any fixed $0<\delta<1/2$. The two directions below use an explicit reduction and an explicit projection algorithm.

Weak ETH remains open. The proof of the equivalence combines Tovey's variable-copy construction, binary implication projection, and the size-based form of Weak ETH. [Tovey, Theorem 2.1](https://doi.org/10.1016/0166218X84900817) [Brunner et al., Theorem 2.4](https://arxiv.org/abs/2611.02650)

## From a high-girth algorithm to a refutation

Start with an arbitrary width-at-most-three formula. Remove tautologies, remove repeated literals within clauses, and perform unit propagation. If a contradiction is found or all clauses are satisfied, decide the input directly. Write $s$ for the number of remaining literal occurrences and handle $s<3$ directly. Give each occurrence a separate variable, preserving its sign in the original clause.

For each original variable, list its occurrence copies in cyclic order. Replace every arc to the next copy by a directed implication path of length $\ell=s^{a-1}$. The internal variables of each path are fresh. Encode $u\to v$ as $(\neg u\lor v)$. Use the same construction for a singleton occurrence, giving a cycle through its copy and $\ell-1$ fresh variables. A directed cycle of implications forces all of its Boolean variables to agree. Each original satisfying assignment of the occurring variables therefore has exactly one satisfying extension. Conversely every new satisfying assignment recovers a satisfying original assignment.

There are $s$ paths, $s$ occurrence copies and $s(\ell-1)$ internal variables, so $N=s^a$. Each occurrence copy meets its original clause and its incoming and outgoing implication clauses. Each internal variable meets just two clauses. The original clauses and the occurrence copies form a disjoint union of stars. Any cycle in the full incidence graph therefore uses an implication path. Once it enters the interior of a path, degree two forces traversal of the entire path, whose incidence length is $2\ell$. Hence girth is at least $2s^{a-1}=2N^{1-1/a}$, and the ternary clauses only use the $s=N^{1/a}$ occurrence copies.

Exactly $s$ variables have degree three and $N-s$ have degree two, giving average occurrence $2+s/N$. Removing all $s$ occurrence copies leaves paths and isolated clause vertices. This certifies the claimed feedback vertex bound.

A $2^{O(N^\rho)}\operatorname{poly}(L)$ algorithm now gives a $2^{O(s^{a\rho})}\operatorname{poly}(L)$ algorithm for unrestricted 3-SAT measured by formula size, with $a\rho<1$. The equivalence with variable-count Weak ETH follows from quantitative sparsification. Explicitly, let $C$ bound the density exponent in the quantitative sparsification lemma for width three. Use parameter $\eta=n^{-\alpha}$ with a sufficiently small fixed $\alpha>0$. Then there are at most $2^{n^{1-\alpha}}$ branches with $O(n^{1+C\alpha})$ occurrences each. Choose $\alpha$ so that $a\rho(1+C\alpha)<1$. Both the branching time and the time to solve all retained formulas then have a fixed power saving in their exponent. [Brunner et al., Lemma 2.2 and Theorem 2.4](https://arxiv.org/abs/2611.02650)

## From a Weak ETH refutation to a high-girth algorithm

The algorithm uses the number $k$ of variables appearing in ternary clauses. It applies to any 3-CNF with this parameter. Let $B$ be the binary part of the formula. First solve $B$ by 2-SAT. If $B$ is satisfiable, let $b$ be one of its solutions. Form its implication graph on signed literals. Every edge $p\to q$ has a dual edge $\neg q\to\neg p$. The same holds for directed paths.

Keep the $2k$ signed literals on the ternary variables. For every ordered pair $p,q$ of kept literals with a path $p\to\neg q$, emit the binary constraint $\neg p\lor\neg q$ on the kept variables. A reflexive path yields a tautology when $q=\neg p$, which may be removed. A conflict with $p=q$ produces a unit constraint. All path tests cost polynomial time by graph traversal from the kept literals. The output has $k$ variables and at most $4k^2$ binary constraints in addition to the original ternary clauses.

**Correctness of projection.** Fix an assignment on the kept variables and let $S$ be the literals it makes true. If $p,q\in S$ and $p\to\neg q$, no satisfying assignment of $B$ extends it. Conversely suppose no such pair exists. Close $S$ under implication and call the closure $U$. If $x,\neg x\in U$, there are $p,q\in S$ with paths $p\to x$ and $q\to\neg x$. Dualize the second and concatenate to obtain $p\to\neg q$, a contradiction. Therefore $U$ is consistent. Modify $b$ on the variables assigned by $U$, leaving the others unchanged. If $u\to v$ has $u$ true and $v$ false under this modification, then $u\in U$ would force $v\in U$. Likewise $\neg v\in U$ would force $\neg u\in U$. In the remaining case both endpoint variables retain their values from $b$, contradicting that $b$ satisfies the edge. This extends the kept assignment to a model of $B$.

The projected formula therefore has the same SAT answer. A variable-count 3-SAT algorithm with exponent $1-\varepsilon$ runs on it in $2^{O(k^{1-\varepsilon})}\operatorname{poly}(L)$. Since $k\le N^{1/a}$, this reaches exponent $(1-\varepsilon)/a<1/a$, as required. This direction uses projection of the binary part for decision. The number of extensions of a kept assignment can depend on that assignment, so the projection gives no counting identity for an arbitrary target formula.

**Unconditional upper bound on this family.** Apply the known deterministic fixed-width 3-SAT bound after projection. For each fixed $a$ this gives
$$
2^{O_a(N^{1/a}\log\log N/\sqrt{\log N})}\operatorname{poly}(L).
$$
Thus the restricted problem already has a logarithmic saving over $N^{1/a}$ in the exponent. A fixed power saving below $1/a$ is the unresolved target. [OpenAI, Theorem 1.1](https://github.com/openai/math/tree/main/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026)

## Other routes tested

The reduction keeps all consistency edges in regular directed cycles and leaves every ternary clause on distinct occurrence copies. Algorithms can exploit both the long paths and the small set of variables carrying ternary constraints. The projection theorem quantifies exactly what evaluating the entire binary part already buys. An algorithm whose only gain is a smaller constant in the resulting $k$-variable exponent cannot supply the fixed power saving.

- **Geographic counting.** A supplied decomposition into CNF blocks of size at most $B$, coupled by a rank-$r$ XOR system, gives exact counting in $2^{O(\max(B,r))}\operatorname{poly}(L)$. The multivalued retrieval construction makes small advice possible on polynomial-size blocks. The counting representation still needs a construction that provides the required locality for arbitrary bounded-occurrence formulas. [Geographic counting proof](AlgorithmRoute.md)
- **Parity restrictions.** For cubic Boolean systems whose cubic parts vanish after $r$ parity tests and whose residual quadratic systems have rank at most $q$, the exact counter takes $2^{r+q}\operatorname{poly}(L)$ time and polynomial space. Applied clause by clause to ordinary 3-CNF, the minimum number of parity tests matches the minimum number of variables hitting all ternary clauses. This points to changing the polynomial representation before applying the method. [Parity proof](ReductionRoute.md)
- **Machine models and lower bounds.** The one-tape simulation gives deterministic time $2^{O(\sqrt T)}\operatorname{poly}(T+L)$ for a fixed one-tape nondeterministic computation of time $T$. A uniform compiler for 3-SAT into time $O((n+m)^{2-\delta})$ on such a machine would therefore refute Weak ETH. In the proof direction, the range of a stretch-one generator with a near-linear circuit size gives a separate sufficient hypothesis if it resists subpower-exponent deterministic distinguishers. [Machine and lower-bound proofs](LowerBoundRoute.md)

The Lean theorem WeakETHProjection.projection_iff checks the exact closure criterion used by the binary projection. Reach in the formal source means membership in every implication-closed set containing the start literal. On a finite directed graph this is ordinary reachability, since the set of vertices reachable by finite paths is itself closed. An independent exhaustive replay compared the criterion against brute force on 110,592 binary-formula and partial-assignment combinations. The complexity, graph-girth and size claims have the written proofs above. [Lean projection proof](LeanProjection.md)
