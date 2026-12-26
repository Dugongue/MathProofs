# Local splitting of polynomial-time cardinalities and the exact patterns on finite joins

For a language $A$ write $L(A)$ if some $B\ge_m^p A$ has a p-equipollent partner to which it is not p-isomorphic. [Grochow, Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) asks for infinitely many p-isomorphism classes inside one p-cardinality above each $A$.

**Theorem 1.** Fix any computably enumerable language $A$. The following are equivalent.

1. $L(A)$ holds.
2. For every $\Sigma^0_2$ preorder $R$ on the natural numbers there are uniformly computably enumerable languages $B_i$ in one p-cardinality, with one common polynomial-time many-one reduction from $A$, such that
$$
 iRj\iff \overline{B_i}\preceq\overline{B_j},\qquad
 iRj\ \land\ jRi\iff B_i\cong_p B_j .
$$

In 2 each $B_i$ can be decided with at most one query to $A$ by a uniform algorithm with no time bound. Thus for decidable $A$ the family is uniformly decidable. Even for arbitrary $A$, the conclusion with this query bound and without the enumerability assertion follows if $\overline A$ is contained in a co-c.e. language with no copy of the universe.

**Theorem 2.** For a uniformly c.e. sequence of languages $A_j$, form the family of finite sets
$$
 \mathcal K=\{J\subseteq_{\rm fin}\mathbb N\mid L(\bigoplus_{j\in J}A_j)\}.
$$
There is the following dichotomy.

* If Conjecture 4.9 holds, every such family consists of all finite sets.
* If it fails, the possible families are **exactly all hereditary $\Sigma^0_3$ families containing the empty set**. In particular the index set of $L$ on c.e. languages is then $\Sigma^0_3$-complete under computable many-one reductions. In fact every such family on the entire countable ground set has a realization by **pairwise disjoint deterministic exponential-time languages** whose combined count through length $n$ is at most $h(n)$, for any prescribed nondecreasing unbounded function $h$ to the natural numbers computable in polynomial time on unary inputs. One may arrange that every finite join is Dedekind p-finite.

Thus, for example, the conjecture is equivalent to closure of $L$ under binary tagged joins just for sparse deterministic exponential-time languages. These results leave its unconditional truth value open.

We use finite binary words $U$. A p-embedding $X\preceq Y$ is an injection on $X$ into $Y$ computable in polynomial time on $X$ with polynomial-time inverse on its image. A surjective one gives p-equipollence. A p-isomorphism $X\cong_p Y$ is a permutation of $U$ taking $X$ onto $Y$ in polynomial time with polynomial-time inverse. Routines on restricted domains may be clocked with arbitrary defaults elsewhere. A copy in $X$ means $U\preceq X$. Write P for polynomial-time decidability and FP for polynomial-time computation. Tagged joins use distinct efficiently readable tags, with malformed words outside the language.

## 1. Local splitting and the negative labels of a reduction

Call a total FP map $r$ consistent for $A$ if $r(A)$ and $r(\overline A)$ are disjoint. We first show, without effectiveness assumptions on $A$, that
$$
 L(A)\iff \text{there exists a consistent }r\text{ for which }r(\overline A)\text{ contains no copy}. \tag{1}
$$

A copy has P image by checking membership via the inverse and round trip. Any P set containing a copy is p-equipollent to $U$. Pad the copy inputs injectively and decodably by a sufficiently large polynomial so that its output length strictly exceeds the original input length, using the polynomial length bound in the reverse direction. Embed the P set back by prefixing a bit. Both images are P. On the resulting bipartite paths, follow predecessors to the start and match alternating edges starting there. Every backward step strictly decreases length, so the matching is polynomial-time both ways. This is the increasing-length argument of [Grochow, Theorem 4.10](https://arxiv.org/pdf/2301.07123#page=12).

Given $L(A)$, take a reduction $s$ to $B$ and clocked reciprocal maps $g,h$ on $B,B'$ witnessing the split. They are reciprocal on the P sets
$$
 D=\{x\mid h(g(x))=x\},\qquad E=\{y\mid g(h(y))=y\}.
$$
If $D\setminus B$ contained a copy with image $C$, keep $g$ on $D\setminus C$ and match $(U\setminus D)\cup C$ with $(U\setminus E)\cup g(C)$ by the preceding paragraph. This gives a p-isomorphism, impossible. Label $x$ by $0s(x)$ if $s(x)\in D$, and by a fixed sentinel $1$ otherwise. This is consistent. A copy among negative labels would give one in $D\setminus B$ by avoiding the one sentinel, restricting to a subcone of the inputs and stripping the tag.

Conversely take $Y=r(\overline A)$ as in (1). Use languages with complements $00Y$ and $00Y\cup 01U$, respectively. Both receive $A$ by $x\mapsto00r(x)$. They agree on $00U$ and their remaining parts are P and contain copies. They cannot be p-isomorphic since just one complement contains a copy. This proves (1).

### Making the relevant fibers finite

We need an effective version of (1) even when the original labels have arbitrarily long preimages. Keep a consistent $r$ and use the new labels, with $w=r(x)$,
$$
 f(x)=
 \begin{cases}
 0w & |x|<2^{|w|},\\
 1\,0^{|x|}1w & |x|\ge 2^{|w|}.
 \end{cases}                                                     \tag{2}
$$
This is FP and consistent. Each fiber is an effectively computable finite list, by searching the indicated lengths. Hence $Z=f(\overline A)$ is co-c.e. if $A$ is c.e. Indeed, a label is outside $Z$ iff the list is empty or its first element is in $A$. For general $A$ the same rule uses at most one query.

If $r(\overline A)$ has no copy, neither does $Z$. Legal labels of the second kind number $O((n+1)^2)$ through length $n$. In any proposed p-embedding into $Z$, consider the $2^{|x|}$ inputs $xv$ with $|v|=|x|$. At most polynomially many lead to labels of the second kind by injectivity and the forward time bound. For all sufficiently long $x$, trying a polynomial number of variants thus finds a first-kind label. Strip the leading zero. The inverse restores it and recovers $x$ by taking the first half of the recovered input. A fixed input prefix suffices to cover the omitted short lengths. This contradicts the choice of $r$.

The same observation shows that adjoining a disjoint P sparse set to a language without a copy cannot create a copy. Also if $r(U)$ has no copy, then $f(U)$ is a **decidable** set with no copy, by the finite lists.

## 2. Realization of preorders

Suppose we have a consistent FP map $f$ whose negative labels $Z=f(\overline A)$ are decidable by the one-query rule, and $Z\subseteq V$ for some co-c.e. $V$ with no copy. These hypotheses follow from (1) and (2) in Theorem 1. Under its final sufficient condition use $f$ equal to the identity. If the original $r(U)$ has no copy, we can use $V=f(U)$ for any $A$.

Write $iRj$ as $\exists u\,\forall v\,Q(i,j,u,v)$ with computable $Q$. Generate finite sets $D$ in a computable stream. For each $k$ and $i,j\le k$ start a task on $\{0,\ldots,k\}$. At round $t$ place an edge $a\to b$ when some $u\le k$ passes all tests $Q(a,b,u,v)$ through $v=t$. At the first round with no path from $i$ to $j$, emit the set reachable from $i$, including $i$, and terminate this task. Dovetail the tasks. If $iRj$ fails, every sufficiently large $k$ gives such an emission with $i\in D$, $j\notin D$, since eventually the finite graph has only true edges. If $aRb$ holds, all but finitely many emissions satisfy $a\in D\Rightarrow b\in D$, since a fixed true witness survives at every round for all large $k$.

Repeat each emission of parameter $k$ with each of the first $k+1$ pairs of clocked FP routines $H,K$. Each repeated emission gets its own finite active interval of machine times, to be specified. Pause the generator while serving it. Take the time unit to be one transition of a fixed deterministic machine. The finite set $D$ and selected routines are prepared before activation. Put
$$
 M_i=\{10x\mid \text{time }|x|\text{ is active with }i\in D\}.
$$
These sets are uniformly P by direct simulation through $|x|$ steps and reading the stored list. Write $T=\{010^m\mid m\ge0\}$, and define
$$
 X_i=00Z\cup T\cup M_i,\qquad B_i=U\setminus X_i .
$$
Each $B_i$ has the claimed query bound and receives $A$ by $00f$. All agree on $00U$ and are p-equipollent since their remaining parts are P and contain $11U$.

If $iRj$, only finitely many words of $M_i$ lie outside $M_j$. Map those words into initial slots of $T$, shifting $T$ by their number and keeping everything else in $X_i$ fixed. This gives a p-embedding into $X_j$. If both directions hold, match the two finite differences together with $T$ bijectively by listing each finite difference first, then $T$. On the common negative part use the identity, and match the remaining positive parts outside $00U$ as above. This gives a p-isomorphism.

### Length of the active interval

For an interval starting at time $a$, and its pair $H,K$, test $10x$ in length-lexicographic order on a tail. Take $|x|>a$ and $|10x|$ greater than the clock bound on output lengths of $K$ through input length $a+2$. A larger cutoff works as well. The time $a$ can be read after activation from a tape marked at every step up to that transition. Keep this interval active throughout. Wait at least through time $|x|$ before using each test.

End the interval if any round trip fails. Otherwise $H(10x)$ has length greater than $a+2$. If it equals $10y$, wait through time $|y|$ and end the interval. For all outputs outside $10U$, search concurrently for a tested output outside the co-c.e. set $00V\cup T$, and end on finding one. This uses a fair dovetail with the ongoing tests.

If the interval never ended, all the tail tests would have valid round trips into $00V\cup T$. Prefixing a sufficiently long fixed string after $10$ now yields a copy there, impossible by the sparse addition observation. Thus every interval ends. Whenever $i\in D$, $j\notin D$, the recorded test rules out $H,K$ as an embedding of $X_i$ into $X_j$. In the $10y$ case its length index belongs to this very interval. For $iRj$ false every pair is tested on such an emission. This proves both displayed equivalences of Theorem 1, and the reverse implication follows by using the equality preorder.

One can take a single universal $\Sigma^0_2$ preorder. Enumerate all $\Sigma^0_2$ binary relations in separate columns and close each under reflexivity and finite paths. The closure is uniformly $\Sigma^0_2$ by guessing a finite path and the existential witnesses and then checking all universal tests. Every preorder in the list is unchanged. On uniformly decidable families, embedding and p-isomorphism have matching $\Sigma^0_2$ upper bounds by guessing clocked routines and checking universal membership implications and round trips.

## 3. When the global conjecture fails

If any total FP injection $r$ has image without a copy, the last clause about $f(U)$ in Section 1 and the construction of Section 2 apply to every $A$, since an injection is always consistent. In particular the equality preorder gives infinitely many p-isomorphism classes. Hence on failure of the conjecture **every** total FP injection has a copy in its image. In the rest of the proof we use just this consequence of failure.

For the upper bound in Theorem 2, heredity follows by the obvious tagged reductions, with the empty join in P. Every P language has $L$ by two constant labels. On c.e. languages (1) is $\Sigma^0_3$. Indeed, guess a clocked $r$. Consistency is $\Pi^0_2$ by requiring each positive enumeration to propagate to every equal label. To test absence of a copy use (2), with the co-c.e. set of labels whose lists are nonempty and whose first member is never enumerated. Under consistency this is exactly $Z$. Existence of a copy is $\Sigma^0_2$ by guessing the two clocks and routines and checking universal round trips and nonenumeration. Absence for $Z$ is sufficient for $L$ by (1) applied to $f$, and the forward implication follows from Section 1.

## 4. Simultaneous realization at arbitrary sparsity

Fix a hereditary $\Sigma^0_3$ family $\mathcal K$ containing the empty set, and a function $h$ as in Theorem 2. Use binary masks to name finite sets and write
$$
 J\in\mathcal K\quad\Longleftrightarrow\quad
 \exists u\,\forall v\,\exists t\ Q(J,u,v,t)
$$
with computable $Q$. We first specify a polynomial-time schedule of word lengths.

### Intervals

Number pairs $(J,u)$ by natural numbers, using a fixed computable bijection with effective projections. Run a fixed deterministic machine that dovetails their searches. Each pair handles $v=0,1,\ldots$ in order, searching for a witness $t$. Whenever a witness is found, the machine gives this pair an interval of times, labeled by its code $p$ and the mask of $J$. Suspend the other work for this interval. Activate only after preparing the label. If the first active transition has index $a$, stay active at least through time $2^a$, then deactivate after a finite time and resume. For example, maintain a tape marked once per transition up to activation, freeze a copy of the count during the interval and run a binary counter of at least that many bits through a full cycle. Continue measuring total time on a separate tape. Any longer finite interval works.

Interpret transition times as word lengths. The label, or lack of one, at length $n$ is obtained by simulating through that transition in time polynomial in $n+1$. No bound on the time needed to find a witness is required. Each true pair gets infinitely many intervals and each false pair only finitely many.

### Cones and selection

For each nonempty finite $F$ reserve a block of words. Its cones are indexed by $e$, ranging over clocked FP maps $r_e$ by binary descriptions with unary clock exponents, invalid codes giving a trivial map. Let $d$ be a standard pairing of the mask of $F$ and $e$, increasing in each argument and at least $e$, with polynomial-time projections. Use the cone
$$
 C_{F,e}=1^d0\,0^{2^{(d+10)^4}}U .
$$
These cones are pairwise disjoint. At length $n$ a word in this cone is eligible if $h(n)>d$, except for the following suppression rule.

* During an interval labeled by $p$ for $(J,u)$, suppress eligibility if $F\subseteq J$ and $e\ge p$.

For each cone consider collisions of $r_e$ on two distinct **eligible** words in it. If there is one, select the first pair by maximum length and then lexicographically, and mark a longest member with fixed tie breaking. Otherwise make no mark. Let $S_F$ be all marks in the block for $F$.

Assign each marked word at its own length to exactly one $A_j$. During an interval for $(J,u)$ use the least element of $F\setminus J$ if that is nonempty. In all other cases use the least element of $F$. This assignment function also makes sense for unmarked words in the block.

Through length $n$ there can be at most $h(n)$ marks altogether, since each uses a different $d<h(n)$. To test a word of length $n$, identify its cone if any, capping the prefix arithmetic at $n+1$. In that cone test pairs only through length $n$, which suffices because a longest member was marked. Eligibility and assignment cost polynomial time. The clock exponent can be taken at most $e+2$ under the stated coding. On this cone $(n+2)^{e+2}$ with fixed polynomial universal simulation overhead is bounded by $2^{O(n)}$ uniformly by the prefix length, and there are at most $2^{2n+2}$ pairs. This gives deterministic time $2^{O(n)}$ plus polynomial time in the index length, uniformly in $j$.

### Why forbidden sets fail

Take $F\notin\mathcal K$. For each fixed $e$ all sufficiently long words of $C_{F,e}$ are eligible. Indeed $h$ eventually exceeds $d$, and of the finitely many pairs with code $p\le e$ only those with $F\subseteq J$ can suppress this cone. All those pairs are false by heredity.

Consequently $L(S_F)$ fails. If map $r_e$ collides on eligible words then just one member of its selected pair lies in $S_F$, contradicting consistency. Otherwise the cone has no mark and on a whole subcone the map is injective. After prefixing by the subcone prefix, this gives a total FP injection with image among the negative labels, so those labels contain a copy by Section 3. This defeats every candidate in (1).

The join over $F$ receives $S_F$ by sending each word in its block to its assigned tag with that same word. Outside the block send inputs to a fixed negative word, for example a tag with empty payload. Thus the join fails $L$ by downward closure.

### Why allowed sets succeed

Take $J\in\mathcal K$ and fix one true pair $(J,u)$ of code $p$. During its intervals, a mark assigned into $J$ can only have $F\subseteq J$ and $e<p$. There are just finitely many such cones, each with at most one mark **over the entire construction**. Thus through all these intervals together only finitely many marks enter the selected languages.

For the tagged join over $J$ use the corresponding intervals of **payload** lengths. Identify malformed inputs as negative, and on interval inputs give two constant labels according to membership. This is polynomial time for the fixed join since the finitely many exceptions may be hardwired. On every other well-formed input give an individual injective label by prefixing a bit, disjoint from the constants. These labels are consistent.

The nonconstant labels have gaps at every one of the chosen intervals $[a,b)$ up to fixed endpoint losses from the tags and label prefix. There cannot be a copy in the full label set. Indeed an alleged copy would send the $2^{2a}$ words of length $2a$ to lengths less than $b$ minus the constant loss by the forward polynomial bound, for all sufficiently late such intervals. Below the lower endpoint $a+O(1)$ there are too few possible words for an injection. Thus (1) proves $L$.

### Consequences

For any $\Sigma^0_3$ set of indices take all finite subsets of that set as $\mathcal K$, again $\Sigma^0_3$ by bundling finite witness lists. The resulting sequence gives a computable reduction on singleton indices, proving the completeness assertion. Taking just the pattern forbidding simultaneous presence of two specified vertices proves the binary closure criterion.

Finally one may replace $h$ by the minimum of $h$ and a nondecreasing unbounded polynomial-time unary function growing as $o(\log\log n)$, for example the integer square root of the number of iterated squarings of $2$ staying at most $n$. Then every finite join is Dedekind p-finite, meaning it has no nonsurjective p-embedding into itself. Otherwise the orbit of a missed word would consist of distinct words. The first $k$ of these have length at most $2^{2^{Ck}}$ for some constant $C$, by iterating a polynomial length bound. The total count through that length is $o(k)$, impossible. The tags in a finite join can only increase lengths.
