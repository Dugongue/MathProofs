# A single sparse test for cofinal splitting of polynomial-time cardinalities

[Grochow, Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) asks whether above every language under polynomial-time many-one reducibility there is a p-cardinality containing infinitely many p-isomorphism classes. We show that one split above one fixed sparse language suffices.

## The dichotomy

Use the universe $U$ of finite binary strings. A p-embedding $X\preceq Y$ is an injection of $X$ into $Y$ with polynomial-time forward map on $X$ and polynomial-time inverse on the image. For a surjection this gives p-equipollence. A p-isomorphism is a permutation of $U$, polynomial-time in both directions, taking one language onto the other. A **copy** in $Y$ means a p-embedding $U\preceq Y$. All polynomial-time routines on restricted domains can be clocked with arbitrary defaults elsewhere. We use the binary convention, equivalently any fixed alphabets of size at least two by length-lexicographic numbering.

**Theorem.** There is a fixed language $S$ decidable in deterministic time $2^{O(n)}$, with at most $n+1$ words through length $n$, for which the following are equivalent.

1. Some $B\ge_m^p S$ has a p-equipollent partner that is not p-isomorphic to it.
2. Some total polynomial-time injection $f:U\to U$ has image containing no copy.
3. For every language $A$ there is a family $(B_i)_{i\in\mathbb N}$ of pairwise p-equipollent languages, all above $A$ even by injective polynomial-time reductions, such that every countable partial order occurs as an induced suborder of their complements under $\preceq$.
4. Grochow's Conjecture 4.9 holds.

No honesty condition is imposed on the injection in 2. The same equivalence holds if honesty is required simultaneously on the reduction in 1, the injection in 2, the reductions in 3 and the reduction of the conjecture in 4. Honesty means that the input length is bounded by a polynomial in the output length.

Thus if the conjecture fails, every p-cardinality represented above $S$ is already a single p-isomorphism class. The theorem leaves the unconditional truth value open.

## 1. Extending a partial bijection

A copy has polynomial-time decidable image, by testing the inverse and then the forward map. Every polynomial-time decidable language $L$ containing a copy is p-equipollent to $U$. Indeed, pad the inputs of the copy by injective polynomial-time decodable padding long enough that output length strictly increases, using the polynomial bound on inverse length. In the other direction embed $L$ into $U$ by prefixing one bit. Both images are polynomial-time decidable. On the two sides follow predecessors until reaching a point without one. This takes polynomial time since lengths strictly decrease. Match along the forward edges from the side of this starting point. Each ray is matched bijectively. This is the length-increasing argument of [Grochow, Theorem 4.10](https://arxiv.org/pdf/2301.07123#page=12).

Let $g,h$ be clocked witnesses of p-equipollence of $B,B'$. They give reciprocal maps between the polynomial-time sets
$$
 D=\{z:h(g(z))=z\},\qquad E=\{w:g(h(w))=w\}.
$$
If $D\setminus B$ contains a copy with image $R$, then $B,B'$ are p-isomorphic. Keep $g$ on $D\setminus R$ and biject $R\cup(U\setminus D)$ to $g(R)\cup(U\setminus E)$ by the preceding paragraph. Both latter sets are polynomial-time decidable, each contains a copy, and neither meets the designated language on its side.

## 2. The sparse test language

Enumerate triples of clocked total polynomial-time maps $(r_e,g_e,h_e)$ on words. For each index $e$ reserve a disjoint prefix cone $P_e=1^e0\,0^{b_e}U$. Choose $b_e$ effectively so the maps and the composite $h_e g_e r_e$ are evaluable within $2^{O(n)}$ uniformly on length $n$ inputs in $P_e$.

For precision one may use binary indices describing machines with unary exponents and clocks $(n+2)^k$ with default outputs, giving malformed codes a trivial meaning. Take $b_e=2^{(e+10)^4}$. The three nested clocks with exponents at most $e+2$ and a fixed polynomial universal simulation overhead fit the asserted bound. Arithmetic for the prefix length can be capped at $n+1$.

Within each $P_e$ inspect the following violations by increasing maximum word length, breaking ties lexicographically within each type and preferring the first type.

* A word $x$ has $h_e(g_e(r_e(x)))\ne r_e(x)$.
* Two different words have equal $r_e$ images.

At the first violation put just one word into $S$ from that cone. For a singleton take the indicated word, for a pair take a longest member with fixed tie breaking. Put no words in from a cone without a violation. To decide a word of length $n$ only violations through length $n$ need be checked in its own cone, by the longest-member convention. Enumerating pairs costs at most $2^{2n+2}$ tests. This proves both bounds on $S$.

Suppose 1 holds. Take an index of the reduction and a witnessing pair of routines. A singleton violation puts a word of $S$ outside the round-trip domain after reduction. A collision gives words of opposite membership with identical reduction value. Both are impossible. Hence this entire cone is outside $S$ and its injective reduction image is in $D\setminus B$. It contains no copy by Section 1. Prepending the fixed prefix before applying the reduction gives 2, preserving honesty if required.

## 3. A construction with delayed decisions

Assume 2 and fix a computable partial order $\leq$ on the natural numbers. We will construct a polynomial-time injection $F$ with outputs of form $00w$ or $01x$, and polynomial-time decidable sets $M_i\subseteq 10U$, with
$$
 i\leq j\ \Longrightarrow\ M_i\subseteq M_j,\qquad
 i\nleq j\ \Longrightarrow\ M_i\not\preceq F(U)\cup M_j.             \tag{1}
$$
The second implication must hold without any computability assumption on membership in $f(U)$ beyond its enumeration.

Use one fixed deterministic machine running in stages. Its time is the number of individual transitions. Some time intervals are marked active, each with a label $i$. Put $10x$ in $M_k$ if time $|x|$ is active with label $i\leq k$. A stage of index $s$ computes the answers to $i\leq k$ for $k\leq s$ before signaling its start. Each $M_k$ is in P by simulating $|x|$ transitions and reading the prepared answer. For the finitely many stages $s<k$ use hardwired answers. Times between stages are inactive.

The machine may issue irrevocable bans on individual words $w$. Define
$$
 F(x)=
 \begin{cases}
 01x & \text{if }f(x)\text{ was banned by time }|x|,\\
 00f(x) & \text{otherwise}.
 \end{cases}
$$
This takes polynomial time by bounded simulation. A ban means a completed signal with its word, which can be recorded during simulation. Injectivity follows from the two tags and injectivity of $f$. Honesty of $f$ implies honesty of $F$.

Process every task $(i,j,H,K)$ with $i\nleq j$ and $H,K$ clocked polynomial-time maps. A task must defeat $H$ with claimed inverse $K$ in the second implication of (1). One can run through all tuples, skipping comparable pairs in the indicated direction. Start an active interval labeled $i$, say at time $a$, keeping it active throughout the task. Test $10x$ in length-lexicographic order for all sufficiently long $x$, with a fixed cutoff for the task. Require $|x|>a$ and $|10x|$ greater than the maximum output length allowed by the clock of $K$ on inputs through length $a+2$. The time $a$ can be bounded from above after the start by scanning a separate tape marked once per transition up to the start. Wait through time $|x|$ before using each test. Thus each test belongs to $M_i$.

If the round trip fails, finish. Otherwise the tested outputs are distinct and each has length greater than $a+2$. Use these rules.

* An output outside the three tags $00,01,10$ cannot belong to the target, so finish. For an output $10y$ wait through time $|y|$ and finish. Its length index lies in this interval, which excludes $M_j$.
* For an output $01y$ wait through time $|y|$ and count it. Finish when the number counted exceeds the number of earlier active intervals.
* For an output $00w$ issue a ban on $w$ at the current signal time $t$. Only **after** the signal, search all inputs of length less than $t$ for a preimage of $w$ under $f$. If none exists, finish. Otherwise proceed to the next test.

All waits and finite searches are effective without bounds on their duration. For the last rule the time of the signal can be recorded by marking the current position on a tape advanced every transition. Every unsuccessful ban has an earlier short preimage. By injectivity it can create no new redirected input. A successful ban makes $00w$ permanently absent and can redirect at most one input. Thus each interval adds at most one redirected input. In the second rule no successful ban has occurred in this interval. All counted outputs have their redirection decisions already fixed, so at least one is absent when that rule finishes.

If a task runs forever, all round trips hold on the tested tail. Only finitely many outputs have the tag $01$, and all others are $00w$ with $w\in f(U)$ by the unsuccessful searches. Restricting to inputs $10px$ for a sufficiently long fixed prefix $p$ and dropping the output tag now gives a copy in $f(U)$ with inverse supplied by $K$. This contradicts 2. Every task therefore finishes, proving (1). In particular no decision about failure of an unbounded search entered the definition of $F$.

## 4. Realizing orders inside one cardinality

For any language $A$ set
$$
 U\setminus B_i=F(U\setminus A)\cup M_i.
$$
The common reduction is $F$. All $B_i$ coincide on $00U\cup01U$. On the remaining region each restriction is polynomial-time decidable and contains $11U$, hence all restrictions are p-equipollent by Section 1. Combining these maps with the identity on the common part proves p-equipollence. By (1), the complements embed in precisely the prescribed directions.

For completeness take a single computable order containing every countable partial order as an induced suborder. Starting with an empty finite order, schedule every finite subset of indices and every one-point order extension on it, with repetitions. When the indices exist and the request is compatible with their induced order, add a fresh point with just the requested comparisons and their transitive consequences. No old relation changes, since each old comparison through the new point is already forced on the requested subset. Nor can a new comparison on that subset be forced beyond the prescribed ones, by transitivity of the request. Add an isolated point on invalid requests. This gives a decidable order by finite simulation, and successively realizing the types of the points of any enumerated order gives its induced embedding.

This proves 3. An infinite antichain of complements forces infinitely many p-isomorphism classes since isomorphisms preserve complements. Thus 3 implies 4, and applying 4 to $S$ gives 1. The construction preserves the stated honesty variant throughout.

