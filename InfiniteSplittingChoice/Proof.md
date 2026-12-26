# Simultaneous splitting of polynomial-time cardinalities and infinite choice

Let $U$ be the finite binary words. Two languages are p-equipollent if there is a bijection between them computable in polynomial time in both directions on the indicated domains. A p-isomorphism is a polynomial-time permutation of $U$ with polynomial-time inverse carrying one language onto the other. Write $L(A)$ if some language above $A$ by polynomial-time many-one reducibility has a p-equipollent partner that is not p-isomorphic to it.

For a sequence $\mathbf A=(A_j)_{j\in\mathbb N}$ put
$$
 \mathcal K(\mathbf A)=\{F\subseteq_{\rm fin}\mathbb N\mid L(A_F)\},
 \qquad A_F=\bigcup_{j\in F}1^j0 A_j.
$$
Use $\mathbb N$ starting at zero. A family of finite sets is hereditary if it is closed under subsets. The empty set belongs to $\mathcal K(\mathbf A)$, and the family is hereditary by reduction, sending out-of-scope inputs to the empty word.

[Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12), denoted by $\Gamma$, asks for infinitely many p-isomorphism classes in one p-cardinality above each language. If it holds, every finite set belongs to every $\mathcal K(\mathbf A)$. We show exactly how much freedom the other alternative allows. We do not decide $\Gamma$.

## Results

Use product topology on characteristic functions. Fix any nondecreasing unbounded natural-valued $h$ computable in polynomial time on unary inputs. We will require each language to contain exactly one word of each length, and require
$$
 \#\{(j,m)\mid m\le n,\ 0^m\notin A_j\}\le h(n)                 \tag{1}
$$
for all $n$. This counts deviations over the **entire sequence**.

**Theorem 1.** Suppose $\Gamma$ fails. For any assignment $X\mapsto\mathcal H_X$ of hereditary families containing the empty set to points of Cantor space, the following are equivalent.

* For each finite $F$, the set of $X$ with $F\in\mathcal H_X$ is $\boldsymbol\Sigma^0_3$, a countable union of countable intersections of open sets.
* There is a continuous assignment $X\mapsto\mathbf A(X)$ satisfying the one-word condition and (1), with $\mathcal K(\mathbf A(X))=\mathcal H_X$ for all $X$.

The upper bound on the complexity of each test holds unconditionally, without either restriction on counts. In the construction the varying patterns are encoded by a binary array. Given the array, each membership test at length $n$ uses at most $h(n)$ nonadaptive bit queries and deterministic time $2^{O(n)}$ plus a polynomial in the binary index length. The maps defining splitting have no array access.

**Theorem 2.** There is one uniformly decidable sequence $\mathbf D$ satisfying the same count restrictions, each column decidable in deterministic time $2^{O(n)}$, with each singleton in $\mathcal K(\mathbf D)$. If $\Gamma$ fails, then the following hold.

1. Every hereditary family containing all singletons and the empty set occurs on an increasing subsequence of $\mathbf D$. The subsequence indices can be computed from its membership table.
2. For sequences $\mathbf A,\mathbf B$ put $\mathbf A\le\mathbf B$ if some surjection $f$ of $\mathbb N$ onto $\mathbb N$ satisfies
   $$
       F\in\mathcal K(\mathbf B)\ \Longrightarrow\ 
       f[F]\in\mathcal K(\mathbf A)
       \qquad\text{for every finite }F .
   $$
   This is a complete analytic quasi-order under Borel reducibility, already on increasing subsequences of $\mathbf D$.
3. On input $\mathbf A$, ask for an infinite set $H$ of positions with every finite subset in $\mathcal K(\mathbf A)$. Existence is analytic-complete under continuous reductions. On the promise of existence the search problem is strongly Weihrauch-equivalent to closed choice on Baire space. Both assertions already hold on increasing subsequences of $\mathbf D$.

The input can be the full membership table, or for the restricted problems the increasing list of subsequence indices. The output in the search problem always lists positions in the supplied sequence in increasing order. In the alternative $\Gamma$ true, comparison is universal, existence is automatic and the same list of all positions always works.

The graph input for the comparison theorem is the completeness theorem of [Gao, Li, Nies and Paolini, Proposition 3.4](https://arxiv.org/pdf/2511.06517#page=3). The search theorem relates to the classification of induced subgraph search by [Cipriani and Pauly, Theorem 4.5](https://arxiv.org/pdf/2305.00935#page=23). We give both transformations for the search problem explicitly.

## 1. Labels and complexity

A copy in a language $Y$ is an injection from $U$ into $Y$ computable in polynomial time with polynomial-time inverse on its image. All routines can be made total by clocks with default outputs. A labelling $r$ of $U$ by words is consistent with $A$ if positive and negative words have disjoint images. We claim
$$
 L(A)\iff\text{some consistent polynomial-time }r
             \text{ has no copy in }r(U\setminus A).           \tag{2}
$$

A copy has polynomial-time decidable image by testing the reverse and the round trip. Any polynomial-time decidable language containing a copy is p-equipollent to $U$. Pad inputs to the copy by an injective, decodable polynomial padding long enough to force strict length increase by the inverse length bound. In the other direction prefix a bit. Both images are polynomial-time decidable. Trace predecessors along the two injections to the start of the path and pair alternate edges. This is polynomial time since each backward step decreases length, as in [Grochow, Theorem 4.10](https://arxiv.org/pdf/2301.07123#page=12).

Take $s$ reducing $A$ to a witness $B$ for $L(A)$, and $g,k$ giving its p-equipollence with $B'$. On the polynomial-time sets $V=\{x:k(g(x))=x\}$ and $W=\{y:g(k(y))=y\}$ the maps are reciprocal. If $V\setminus B$ contained a copy with image $T$, keep $g$ on $V\setminus T$ and match $(U\setminus V)\cup T$ with $(U\setminus W)\cup g(T)$ by the previous paragraph. That gives a forbidden p-isomorphism. Hence use labels $0s(x)$ for $s(x)\in V$ and $1$ otherwise. A copy among negative labels could avoid the one exceptional word by restricting its input to a prefix cone, giving a copy in $V\setminus B$ after stripping a bit.

Conversely, for $Y=r(U\setminus A)$ use the two languages with complements $00Y$ and $00Y\cup01U$. Both receive $A$ by $00r$. They agree on $00U$, and their remaining parts are polynomial-time decidable and contain $11U$. Only the second complement contains a copy. This proves (2) and, by constant labels, the assertion about the empty set.

For each $r$ use the modified labels $0r(x)$ if $|x|<2^{|r(x)|}$ and $10^{|x|}1r(x)$ otherwise. Fibres are effectively finite, and consistency persists. A copy among the new negative labels gives one among the old. Indeed the second kind has only polynomially many possible labels through each length. On inputs $uv$ with $|v|=|u|$ polynomially many trials suffice by injectivity and the forward bound to find a first-kind output for all long $u$. Remove the tag. Restoring it, applying the inverse and taking the first half recovers $u$. A fixed prefix handles short inputs.

Thus it suffices to test these modified maps. Consistency is closed. For fixed proposed forward and inverse routines the copy condition is closed too, since at each input the negative-label test inspects finitely many language bits. Exclude all such routine pairs and impose consistency, then take the countable union over maps. This proves the upper bound, effectively in membership names, also for any finite join.

### A consequence of failure of the conjecture

If $\Gamma$ fails, every polynomial-time injection on $U$ has a copy in its image. Suppose an exception existed. The preceding modification yields an injection $f$ with decidable image $V$ containing no copy, using the same sparse-label argument with all words negative.

Build polynomial-time sets $M_i\subseteq10U$ so that for $i\ne j$ no injection of $M_i$ into $00V\cup M_j$ has polynomial-time forward and inverse routines. A machine labels successive intervals of transition times, leaving other times idle. Include $10x$ in $M_i$ if time $|x|$ carries label $i$. Membership is decided by bounded simulation.

Schedule all $i\ne j$ and all clocked pairs $H,K$. Start an interval with label $i$ at time $a$, recording that time by a tape advanced at each transition. Test every $10x$ in length-lexicographic order on a tail with $|x|>a$ and $|10x|$ beyond the output bound of $K$ on all inputs of length at most $a+2$. Wait through time $|x|$ before each test. Finish on a failed round trip or an output of $H$ outside $00V$. In the latter case, if it has form $10y$ and the round trip succeeded, then $|y|>a$ and we keep the interval active through time $|y|$, excluding $10y$ from $M_j$. A nonterminating task would give a copy in $V$ by restricting the inputs to a prefix cone on the tail and removing output tags. Thus every task finishes.

For any $A$ the languages with complements $00f(U\setminus A)\cup M_i$ are above $A$ via $00f$, are p-equipollent by agreement on $00U$ and the copies in the remaining parts, and have pairwise incomparable complements under polynomial-time injections with polynomial-time inverses. This gives $\Gamma$, proving the consequence.

## 2. The array construction

Code rows by $p=(J,u)$ where $J$ is a nonempty finite set and $u\in\mathbb N$. Use effective pairing and binary masks with polynomial-time decoding and coordinates at most $p+1$. Each location $(p,t)$ of a binary array $Z$ will control one interval of lengths. Say a row succeeds if it has infinitely many ones. The objective for nonempty $F$ is
$$
 L(A_F)\quad\Longleftrightarrow\quad
 \text{some successful row }(J,u)\text{ has }F\subseteq J.       \tag{3}
$$
The construction proves the right-to-left implication unconditionally.

Use a second indexing $d=(F_d,e_d)$ listing every nonempty finite $F_d$ paired with every polynomial-time map $r_{e_d}$. Descriptions include unary clock exponents at most $d+2$ for bounds $(n+2)^{d+2}$, and invalid descriptions yield constant maps. Use masks and pairing as before. In particular all indices in $F_d$ are at most $d+1$. Call $d$ the task of testing this map on this join.

Let $q(n)=\min(n,\lfloor h(n)/2\rfloor)$. The first window starts at the least $a_0\ge 4$ with $q(a_0)\ge1$. Given $a_s$, let $a_{s+1}$ be the least $n\ge2^{a_s}$ with $q(n)\ge s+2$. The window $[a_s,a_{s+1})$ is assigned the $s$-th array location in diagonal order, starting at zero. The schedule through length $n$ is polynomial-time computable from unary $n$ by capping arithmetic at $n+1$. The interval for $(p,t)$ is active if $Z(p,t)=1$.

A length $m$ in a window is assigned to $d$ if $d$ is the exponent of two dividing $m$ and
$$
 d<q(m),\qquad m\ge 2^{(d+10)^4}.
$$
Each sufficiently late block of $2^{d+1}$ consecutive lengths contains an assignment to any fixed $d$. The tests are polynomial time on unary lengths.

Initially each column has only $0^m$ at each length $m$. An exchange in column $j$ at $m$ replaces $0^m$ by some other word $x$ of length $m$. Write $w(j,x)=1^j0x$. Potential candidates at a length assigned to $d$ are the words $w(j,x)$ with $j\in F_d$ and $x\ne0^m$ of that length.

In an active interval for row $p=(J,u)$, reserve all potential candidates with $d\ge p$ and $j\in J$. All other potential candidates are available. We make two kinds of exchange.

**Collision exchanges.** For each task $d$ look at its available candidates over all assigned lengths. If two distinct ones have the same $r_{e_d}$ value, take the first such pair by maximum payload length with lexicographic tie breaking. Exchange a longest endpoint, with a fixed tie rule. Thus exactly one of the pair becomes positive in the join for $F_d$. Indeed a pair $(j,m)$ belongs to at most one task and all potential candidates at that pair have the same reservation status.

**Exchanges on reserved words.** Enumerate all pairs $H_k,K_k$ of clocked polynomial-time routines. Number the active intervals for each row separately, starting at one. In its $b$-th active interval select $k$ equal to the exponent of two dividing $b$. For a window starting at $a$, put $l$ equal to the larger clock exponent of the two routines, taken at least two, and use
$$
 N=(2a+2)^{l+1}.
$$
Skip the test unless $(N+2)^l\le 2^{\lfloor a/2\rfloor}$. Otherwise run $H_k$ on all $2^a$ words $z0^{N-a}$ with $|z|=a$. If any output is $1w(j,x)$ for a reserved candidate in this window, exchange the first such candidate in input order. No other exchange is made on reserved words in that window. This rule depends only on the row and array bits through the current window. The upper bound on the output length means that the far endpoint need not be computed.

Through length $n$ there are at most $q(n)$ possible task indices and at most $q(n)$ windows. The two kinds of exchange use disjoint pairs $(j,m)$, giving (1). Membership at length $n$ uses only the window bits through $n$, queried in advance. For the collision rule compare all pairs for the current task through this length. Any later first pair would exchange a longer endpoint. The bound on $d$ makes uniform simulation of its clock on these tagged words take $2^{O(n)}$ time, including polynomial simulation overhead. The number of pairs is at most $|F_d|^2 2^{2n+2}$. The reserved test in the current window costs $2^{O(a)}$ including simulation, with capped arithmetic to check its budget. Clock codes can use binary descriptions with unary exponents and polynomial-time decoding. A large supplied column index need only be compared with the decoded list. This proves the time bound and continuity.

### Why every successful row works

Fix a successful $p=(J,u)$. We label the join for $J$. At all lengths outside its windows retain individual labels $1w(j,x)$ on valid inputs. Within its windows retain these labels on all potential candidates with $d\ge p$ and on the words with payload $0^m$. Give every other word, including malformed inputs, the constant label $0$, with the following finite exceptions.

Within these windows the only positive words that would receive $0$ are collision exchanges by tasks $d<p$. Give them individual labels too. There are at most $p$ such words, which may be hardwired. The labelling is consistent and polynomial time. In particular it tests which windows belong to the row, without deciding which are active.

If $H_k,K_k$ gave a copy in the negative labels, this $k$ would be tested at arbitrarily late active windows of the row. For large $a$ its fixed clocks pass the budget. The test inputs are longer than every output allowed to $K_k$ on inputs of length at most $2a$. Therefore all $2^a$ outputs of $H_k$ are distinct, of length greater than $2a$ and at most $2^{\lfloor a/2\rfloor}$. The individual tags for $J$ have bounded size. Thus these outputs must be individual labels with payload lengths in the current window. We are beyond the finite exceptions. At most $|J|(2^{\lfloor a/2\rfloor}+1)$ outputs can have all-zero payload. Every other output is an individual label for a reserved candidate. The reserved exchange makes one such candidate positive, contradicting the assumed negative image. By (2) we have $L(A_J)$, hence $L(A_F)$ for every $F\subseteq J$.

### Why the other joins fail when the conjecture fails

Fix a nonempty $F$ contained in no successful row target and a consistent $r_e$ for its join. Take task $d=(F,e)$. No two available candidates of the task collide by the collision rule, so all of them are negative and their labels are distinct.

There is a polynomial-time injection into these available candidates with no array access. At an assigned length in the window of $p=(J,u)$, choose the least $j\in F\setminus J$ if possible, otherwise the least $j\in F$. All sufficiently late such choices are available. Indeed the only risk is an active interval with $p\le d$ and $F\subseteq J$, and the finitely many such rows have only finitely many ones. To send $x$, take the first assigned length $m$ past a fixed cutoff and at least $|x|+1$. Use the chosen $j$ and payload $0^{m-|x|-1}1x$. This is injective and polynomial time by the bounded gaps for fixed $d$. Composing with $r_e$ and applying the consequence of failure in Section 1 gives a copy in the negative labels. This excludes every witness in (2) and proves (3).

For the prescribed family write $\{X:J\in\mathcal H_X\}=\bigcup_u\bigcap_v O_{Juv}$ with open $O_{Juv}$. List basic cylinders for each open set, allowing empty entries and repetitions. At step $t$ count how many consecutive requirements $v$ from zero, up to $t$ requirements, are verified by the first $t$ cylinders in their lists. On row $(J,u)$ record one when this count increases from its preceding value, starting at zero. Each bit depends continuously on $X$. The count is unbounded exactly on the indicated intersection. Heredity and (3) now give Theorem 1. The time bound is relative only to the resulting bit array, since the open sets need not have effective descriptions.

## 3. A single sequence

We use the binary digit construction of the Rado simplicial complex of [Farber, Mead and Strauss, Definition 13 and Proposition 14](https://arxiv.org/pdf/1912.02515#page=6), with binary masks in place of their products of primes.

Construct a computable hereditary family $\mathcal R$ on $\mathbb N$ as follows. For finite $S$ let $c(S)=\sum_{i\in S}2^i$. A finite $F$ belongs to $\mathcal R$ just when for every $m\in F$ and every nonempty $S\subseteq F\cap[0,m)$ the bit of $m$ at position $c(S)$ is one, counting from zero. The empty set and all singletons pass.

Given any hereditary family $\mathcal H$ containing the empty set and all singletons, choose indices $i_0<i_1<\cdots$ recursively. When choosing $m=i_k$, prescribe for every nonempty $T\subseteq[0,k)$ the bit of $m$ at position $c(\{i_j:j\in T\})$ to be one exactly when $T\cup\{k\}\in\mathcal H$. There is no conflict, and an extra higher bit ensures strict increase. Heredity gives
$$
 F\in\mathcal H\iff \{i_j:j\in F\}\in\mathcal R .
$$
Indeed the bit for the full predecessor set tests the new face whenever that set is nonempty, and all smaller tests follow for a face. Each step uses only finitely many membership bits and is computable from them.

Use the array construction with $Z((J,u),t)$ equal to the indicator of $J\in\mathcal R$ for every $u,t$, giving $\mathbf D$. Computing this indicator on all queried masks fits the time bound. The mask is at most $n+1$ for the queries at length $n$, so one can scan its submasks and cap bit positions above the bit length of the tested vertex. All singleton joins split unconditionally. On failure of $\Gamma$, (3) gives exactly $\mathcal R$. Reindexing a finite tagged join by an injection preserves $L$ by reductions both ways. Thus the preceding choice of subsequence works, and taking a subsequence preserves (1).

## 4. Comparison and choice

For full membership tables the restriction to subsequences of $\mathbf D$ is Borel. Each finite initial segment must match some finite increasing list of columns, a countable union of closed conditions. These tests suffice because taking each successive match at its earliest possible index leaves at least as much room as any other matching of that prefix.

The comparison in Theorem 2 is a quasi-order by composition. It is analytic since the tests on finite joins are Borel and surjectivity is Borel in a function name. For hardness consider countably infinite pointed reflexive graphs, with point at vertex zero adjacent to every vertex. By [Gao, Li, Nies and Paolini, Definitions 2.3–2.5 and Proposition 3.4](https://arxiv.org/pdf/2511.06517#page=2), the relation of receiving an onto homomorphism preserving the point is a complete analytic quasi-order. The countably infinite case suffices by their construction on infinite graphs.

Take the family of all finite cliques and pass to the subsequence in Section 3. A surjection preserving the resulting faces is exactly an onto graph homomorphism, since the two-element tests detect adjacency and the graphs are reflexive. The image of the point is universal by surjectivity. Swapping it with the target point is an automorphism, so preserving the point imposes no extra condition here. This gives the comparison assertion even on subsequences, with the reduction continuous in the graph table.

Closed choice on Baire space takes an enumeration of basic cylinders covering exactly the complement of a nonempty closed subset of $\mathbb N^{\mathbb N}$ and returns a member. In a strong Weihrauch reduction both the input transformation and the output transformation are computable, and the latter receives only the solution to the transformed instance.

For the upper bound, build a closed set of codes for an increasing sequence of positions and witnesses for every finite subset of its range. Index the tests by finite sets of places in the increasing sequence. For each test store the modified map index of Section 1, and for each proposed copy pair a word witnessing a failed round trip or a missing negative label. A failure of consistency is witnessed by two words. Invalid codes can be detected by finite inspection with the supplied membership table, using the finite fibres for the missing-label tests. Dovetailing these checks enumerates basic cylinders covering exactly the complement of the closed set. The code uses a fixed interleaving of countably many coordinates. Project a solution to its increasing sequence without consulting the input. Existence is analytic by this same description.

For the reverse reduction, turn the closed-choice input into a tree of finite sequences by keeping a string of length $n$ if none of the first $n$ enumerated exclusions, counting idle steps too, is a prefix of it. Membership is decidable from the input, and the infinite paths are exactly the closed set. Use a fixed computable bijective listing of all finite sequences as vertices. Join distinct vertices precisely when both are in the tree and one extends the other. Take the finite cliques and the subsequence constructed in Section 3.

An infinite solution in the **positions** of this subsequence gives infinitely many comparable tree nodes, since all pairs must pass. Their lengths are unbounded, so their union is a path computable from the positions alone. Conversely a path provides infinitely many mutually compatible positions. The same transformations work for the membership-table input by computing the selected columns of $\mathbf D$. This proves both strong reductions.

Finally the construction works continuously for arbitrary tree tables, giving existence exactly for trees with a path. This test is analytic-complete. Indeed any analytic subset of Cantor space is the projection of a closed subset of Cantor space times Baire space. Take the tree of equal-length prefix pairs meeting that closed set. For a parameter $X$ keep a string $s$ when its pair with $X$ restricted to length $|s|$ belongs to the tree. This depends continuously on $X$ and gives a path exactly on the projection. This proves the last assertion of Theorem 2.
