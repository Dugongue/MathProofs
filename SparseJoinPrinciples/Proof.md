# Exact length counts for splitting of polynomial-time cardinalities

Write $L(A)$ if some $B\ge_m^p A$ has a p-equipollent partner to which it is not p-isomorphic. [Grochow, Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) asks for infinitely many p-isomorphism classes in one p-cardinality above each $A$. We give an unconditional sufficient condition in terms of prescribed counts and prove simultaneous sharpness if the conjecture fails. The truth value of the conjecture remains open here.

Let $U$ consist of all binary words. Fix counts $0\le c_j(n)\le2^n$ computed in binary in polynomial time from the binary index $j$ and unary $n$. Require $A_j$ to have exactly $c_j(n)$ words of length $n$. These counts are successive differences of the census in [Grochow, Lemma 4.23](https://arxiv.org/pdf/2301.07123#page=16). For finite $F$ let $A_F$ be the tagged join over $j\in F$. Count negative words at nonempty lengths by
$$
 b_j(n)=
 \begin{cases} 2^n-c_j(n)&c_j(n)>0,\\ 0&c_j(n)=0.\end{cases}
$$
Say $F$ has **capacity** if for some fixed integer $k\ge1$, for every sufficiently large $N$,
$$
 \exists j\in F\quad\exists n\le N^k\qquad b_j(n)\ge 2^N.             \tag{1}
$$

**Theorem 1.** If $F$ lacks capacity, every realization of the counts has $L(A_F)$, even for arbitrary languages. Above $A_F$ one can realize every $\Sigma^0_2$ preorder on complements in a single p-cardinality, with or without requiring polynomial-time inverses for the injections.

If Conjecture 4.9 fails, a single realization of all counts gives
$$
 L(A_F)\quad\Longleftrightarrow\quad F\text{ lacks capacity}
$$
for every finite $F$ at once. Membership costs deterministic time $2^{O(n)}$ plus a polynomial in the index length. At each length of each language we use the first $c_j(n)$ words in lexicographic order, up to at most one exchange of a member for a nonmember. Even the total number of exchanges through length $n$, over **all indices combined**, can be bounded by any prescribed nondecreasing unbounded natural-valued $h(n)$ computable in polynomial time on unary inputs.

**Theorem 2.** Suppose Conjecture 4.9 fails. Every hereditary $\Sigma^0_3$ family containing the empty set is realizable as
$$
 \{F\subseteq_{\mathrm{fin}}\mathbb N\mid L(A_F)\}
$$
with these counts, time and exchange bounds **if and only if every singleton has capacity**. More generally let $I$ consist of the indices whose singleton has capacity. Any such family $\mathcal K$ satisfying
$$
 F\in\mathcal K\iff F\cap I\in\mathcal K                              \tag{2}
$$
can be realized. If every $j\notin I$ has $b_j$ bounded by a polynomial, (2) is also necessary, giving the exact classification on uniformly decidable realizations in that case.

For example $c_j(n)=1$ for every $j,n$ allows all these patterns on failure of the conjecture. Thus the conjecture is equivalent to preservation of $L$ under binary tagged joins even just for deterministic exponential-time languages with exactly one word per length, differing from the unary language at arbitrarily few lengths in the sense of the preceding bound. Indeed the family forbidding the simultaneous presence of two specified indices disproves this preservation if the conjecture fails. In the other direction the conjecture gives $L$ for every language.

## 1. Labels and copies

A p-embedding $X\preceq Y$ is an injection of $X$ into $Y$ computable in polynomial time on $X$ with polynomial-time inverse on its image. A surjective one gives p-equipollence. A p-isomorphism is a permutation of $U$, polynomial-time both ways, taking one language onto the other. Routines on restricted domains may be clocked with arbitrary defaults elsewhere. A copy in a language means a p-embedding of $U$ into it. We use ordinary readable tags, with malformed words absent. For a fixed finite join valid tags have bounded lengths.

A copy has polynomial-time decidable image by the inverse and round trip. Every polynomial-time decidable set containing a copy is p-equipollent to $U$. Pad inputs of the copy injectively and decodably by a sufficiently large polynomial so that output length strictly increases, using the polynomial length bound in the reverse direction. Embed back by prefixing a bit. Both images are polynomial-time decidable. On the two sides follow predecessors to the start of each path and use alternating edges starting there. Each backward step decreases length so matching is polynomial time in both directions, as in [Grochow, Theorem 4.10](https://arxiv.org/pdf/2301.07123#page=12).

A total polynomial-time label map $r$ is consistent for $A$ if $r(A)$ and $r(\overline A)$ are disjoint. Then
$$
 L(A)\iff\text{some consistent }r\text{ has }r(\overline A)\text{ containing no copy}.       \tag{3}
$$
Indeed take a reduction $s$ to a witness $B$ and reciprocal clocked maps $g,h$ between $B$ and a partner $B'$. On the polynomial-time sets $D=\{x\mid h(g(x))=x\}$ and $E=\{y\mid g(h(y))=y\}$ the maps are reciprocal. If $D\setminus B$ contains a copy with image $C$, keep $g$ on $D\setminus C$ and match $(U\setminus D)\cup C$ with $(U\setminus E)\cup g(C)$ by the preceding paragraph. This would give a p-isomorphism. So label $x$ by $0s(x)$ when $s(x)\in D$, and by the sentinel $1$ otherwise. A copy in the negative labels would give one in $D\setminus B$ by restricting to an input cone avoiding the one sentinel and stripping the tag.

Conversely, for $Y=r(\overline A)$ take languages with complements $00Y$ and $00Y\cup01U$. Both receive $A$ by $00r$, agree on $00U$, and have polynomial-time decidable remaining parts containing $11U$. They are p-equipollent and only one complement has a copy.

Adjoining a separately tagged sparse language cannot create a copy, where sparse means polynomially many words through length $n$. In a proposed embedding try inputs $xv$ with $|v|=|x|$. By the polynomial output bound and injectivity only polynomially many can hit the sparse tag. For long $x$, testing one more than that many variants suffices to find another tag, and the inverse recovers $x$ as the first half. A fixed input prefix bypasses short lengths.

### Consequence of failure

If Conjecture 4.9 fails, every total polynomial-time injection has a copy in its image. To see this suppose $r$ were an exception. Make another polynomial-time injection $f$ by writing $w=r(x)$ and returning $0w$ if $|x|<2^{|w|}$, otherwise $10^{|x|}1w$. Its image $V$ is decidable by finite search at the indicated lengths. Legal second-tag words number only $O((n+1)^2)$ through length $n$, so $V$ still has no copy by the sparse observation.

For arbitrary $A$ construct complements $X_i=00f(\overline A)\cup M_i$ with polynomial-time decidable $M_i\subseteq 10U$. Put $10x$ in $M_i$ if time $|x|$ of a fixed deterministic machine is active with label $i$, measuring time in transitions. Schedule every tuple $(i,j,H,K)$ with $i\ne j$ and clocked polynomial-time routines. Activate label $i$ at a time $a$ and test $10x$ in length-lexicographic order on a tail with $|x|>a$ and $|10x|$ beyond all output lengths permitted to $K$ through input length $a+2$. The machine can record time with a tape advanced every transition. Wait through time $|x|$ before using a test, staying active. End on a failed round trip or an output of $H$ outside $00V$, waiting also through time $|y|$ if this output is $10y$. In this last case a valid round trip forces $|y|>a$, so $10y\notin M_j$. If the task never ends, restricting to a fixed prefix in the tail and stripping the output tag gives a copy in $V$. Thus every task ends and excludes the specified embedding of $X_i$ into $X_j$. Direct simulation decides each $M_i$ in polynomial time.

The $\overline{X_i}$ all receive $A$ by $00f$ and are p-equipollent by agreement on $00U$ and the copies on $11U$. Their complements are pairwise incomparable. This proves the stated consequence.

## 2. A positive result without decidability

Fix $F$ lacking capacity and put $A=A_F$. Give malformed and pure negative cases one constant label and pure positives a second constant label. For a mixed length of the indicated language use an individual label by prefixing a bit to the input, with prefix distinct from the constants. This gives a consistent polynomial-time $r$. For every fixed $k\ge 2$ there are arbitrarily large $N$ such that the number of negative labels $Y=r(\overline A)$ through length $N^k$ is at most
$$
 2+|F|(N^k+1)2^N,                                                    \tag{4}
$$
by taking $N$ witnessing failure of the inner condition of (1). A polynomial-time injection of $U$ into $Y$ would map an entire layer of length $2N$ within this bound for suitable fixed $k$, which is impossible. Hence (3) gives $L(A)$.

For more, let $iRj\iff\exists u\,\forall v\,Q(i,j,u,v)$ be a preorder with computable $Q$. We give complements
$$
 X_i=00Y\cup T\cup M_i,\qquad T=\{010^m\mid m\ge0\},\qquad M_i\subseteq 10U
$$
with polynomial-time decidable $M_i$. Then all $\overline{X_i}$ again lie in one p-cardinality above $A$. They are uniformly decidable with at most one query to $A$, since individual labels retain their inputs and the finitely many constant labels actually occurring on negatives may be hardwired.

Generate a computable stream of finite sets $D$. For every $s$ and $a,b\le s$ dovetail a task on the vertices through $s$, placing an edge $i\to j$ at round $t$ if some $u\le s$ passes all tests $Q(i,j,u,v)$ through $v=t$. At the first round with no path from $a$ to $b$ emit the set reachable from $a$, including $a$, and end that task. For $aRb$ false every sufficiently large $s$ gives such an emission, since eventually only true edges remain. For $iRj$ true, all but finitely many emissions satisfy $i\in D\Rightarrow j\in D$, since a fixed true witness always survives for large $s$.

Serve every emission of parameter $s$ with each of the first $s+1$ polynomial clocks. For each service use one interval of consecutive payload lengths, putting all $10x$ of those payload lengths into exactly the $M_i$ with $i\in D$. Suppose the interval starts at $a$. For the clock $(n+2)^l$ take $k=2l+2$ so on length $2N+2$ it permits at most $N^k$ output symbols for $N\ge4$. End the interval at the first current length $m=N^k$ with $N\ge\max(a,4)$ such that all $j\in F$, $n\le m$ satisfy $b_j(n)<2^N$ and
$$
 2+|F|(N^k+1)2^N+(N^k+1)+2^N<2^{2N}.
$$
This occurs by failure of (1).

This schedule can be computed through length $m$ in polynomial time in $m+1$. Spend at least one idle length per preparatory machine step, including stream computation and preparing the clock with unary exponent, pausing that work during service. At a current length $t$ test all $N\le t$ by capped powers, scanning counts only through $t$. The inequality is needed only when $N^k=t$. Thus there is no simulation of a distant future interval to determine present membership.

For $iRj$ false, every clock gets an interval including $i$ and excluding $j$. Its $2^{2N}$ test words $10x$ of payload length $2N$ in $M_i$ cannot inject into $X_j$ within that clock. The first two regions are bounded by (4) and the size of $T$ through $N^k$. Any $10y$ in the target within that bound must have $|y|<a\le N$. This exhausts the displayed count, without testing any inverse.

If $iRj$ holds, $M_i\setminus M_j$ is finite. Move these words into initial slots of $T$ and shift $T$ by that finite number, keeping everything else fixed. This gives a p-embedding $X_i\preceq X_j$. When both directions hold, biject the two finite differences together with $T$ by listing each difference first, then $T$. Keep the common negative region fixed and match the remaining positive parts outside $00U$ by the copy argument. Thus the complements $X_i$ realize the exact preorder by either kind of injection, and the ambient languages are p-isomorphic exactly on mutual pairs.

## 3. Sharing length levels across countably many tests

For the rest of the paper assume failure of the conjecture. Start $A_j$ with the first $c_j(n)$ words at each length. We will exchange at most one baseline positive with a baseline negative at a given index and length.

Number all pairs $(F,e)$ of nonempty finite sets and polynomial-time maps by indices $d$ using a standard pairing of the positive binary mask of $F$ and a program index $e$. Use polynomial-time projections and $d\ge e$ with unary clock exponents at most $e+2$. Malformed program codes denote trivial maps. Task $d$ will examine collisions of $r_e$ on certain tagged baseline negatives for the join $F$.

Put $N_m=2^{2^m}$ for $m\ge0$. For each $j,m$ select the least length maximizing $b_j(n)$ on
$$
 [N_m,N_{m+1})=[N_m,N_m^2).
$$
If the maximum is at least $2^{N_0}$ give this event color $q$, the least integer $0\le q\le m$ for which the maximum is at least $2^{N_{m-q}}$. Otherwise discard it. In each stream with the **same $j$ and same color $q$**, number events starting at one. Assign each event to task $d$ equal to the exponent of two dividing its number. Discard it for use if $j\notin F$, or if at the selected length $n$
$$
 n<2^{(d+10)^4}\quad\text{or}\quad h(n)\le d .
$$
Do not renumber after these discards. The event data for a proposed $j,n$ are polynomial-time computable by scanning through the end of its level, at most $n^2$, with the smaller levels included. Lengths below $N_0$ are unused.

**Allocation lemma.** If $G\subseteq F$ has capacity and $d$ codes $(F,e)$, then for every sufficiently large $N$ there is an assigned event for $d$ at some $j\in G$ and length $n\le N^K$ with $b_j(n)\ge 2^N$, for a constant $K$ depending on the task, $G$ and the profile.

Indeed choose $t$ with $N\le N_t<N^2$ for large $N$. For a fixed $l$ with $2^l>k$ in (1) for $G$, applying (1) at $N_t$ gives an event with $j\in G$ in levels $t,\ldots,t+l-1$ of color less than $l$ with maximum at least $2^{N_t}$. Here $b_j(n)\ge 2^{N_t}$ requires $n\ge N_t$. The same holds in every successive group of $l$ levels by applying (1) at the start of the group. Use groups after an initial $l$ levels, so **every** event of color less than $l$ in their span has maximum at least $2^{N_t}$. Among $|G|l\,2^{d+1}$ groups some stream $(j,q)$ has at least $2^{d+1}$ such events. The consecutive stream numbers within the span include a number with exponent exactly $d$. The cutoffs have passed for large $N$. Only boundedly many levels have been used, proving the polynomial bound.

### The least possible family

Use as candidates for task $d$ all tagged baseline negatives at its assigned events. Search for collisions on pairs of distinct candidates, ordered by maximum **payload** length and then lexicographically. If there is one, take the first pair and mark a member with longest payload, using fixed tie breaking. In that member's language and length exchange it with the first baseline positive there. Such a positive exists by the definition of $b_j$. Other tasks cannot interfere since the index and length belong to at most one event. Each task marks at most once, giving at most $h(n)$ exchanges through $n$.

For any $F$ of capacity, a consistent $r_e$ on the final join cannot have a collision on the candidates of task $(F,e)$, since exactly one word of the selected pair would be positive. In the absence of a collision every candidate remains negative. There is a polynomial-time injection of $U$ into these candidates. For a word $x$ use $N=|x|+1$ with fixed additional padding to clear the finite threshold of the allocation lemma. Scan lengths and the finitely many vertices for the first qualifying event. Use as rank among its baseline negatives the positive integer $2^{|x|}+\mathrm{value}(x)$, using binary value zero for the empty word. This rank alone distinguishes the inputs, and the scan is polynomial for this fixed task by the lemma with $G=F$. Composing with $r_e$ now gives a total polynomial-time injection into the negative labels. By Section 1 its image has a copy. Thus (3) rules out $L(A_F)$.

For membership at length $n$, check only the task assigned there, if any. Enumerate pairs of candidates in that task through payload length $n$. This suffices since a longest member was marked. With $n\ge 2^{(d+10)^4}$ the polynomial clock of the task, ordinary binary index tags and fixed polynomial universal simulation overhead fit $2^{O(n)}$ uniformly. The count of pairs is at most $|F|^2 2^{2n+2}$. Thus the required uniform bound holds, proving Theorem 1.

## 4. Choosing the family

Fix a hereditary $\Sigma^0_3$ family $\mathcal K$ containing the empty set and satisfying (2). Write its membership as $\exists u\,\forall v\,\exists t\ Q(J,u,v,t)$ for computable $Q$. Number pairs $(J,u)$ by $p$. Run a deterministic machine dovetailing the searches for successive witnesses for $v=0,1,\ldots$ for each pair. Whenever a witness is found, pause the dovetailing and give the pair an active interval of machine times. Activate after preparing $p$ and $J$, at time $a\ge2$. Stay active until a time $b\ge2^a$, then stay neutral through at least $2^b$ before resuming. Counts of transitions can be recorded on a separate tape. A binary counter with as many bits as the count at a transition suffices for the indicated delay, and longer finite delays work. Thus true pairs get infinitely many intervals and false pairs finitely many. Simulation through time $n$ reveals the current label in polynomial time.

Modify the candidates of Section 3. At an assigned event with index $j$ and length $n$, suppress all candidates if time $n$ is active for $(J,u)$ with $j\in J$ and $d\ge p$. Use the same first-collision rule on the remaining candidates. The time and exchange bounds are unchanged.

If $J\in\mathcal K$, fix one true pair with code $p$. Through all its active intervals together the languages at indices in $J$ undergo at most $p$ exchanges, since only tasks $d<p$ can act there. Label the tagged join on these intervals by constants according to membership, using the baseline and finitely many hardwired exceptions. Use a constant for malformed inputs and individual tagged labels at other lengths. These polynomial-time labels have no copy. On arbitrarily late intervals $[a,b)$ the nonconstant labels have a gap from $a+O(1)$ to $b$ up to bounded tag losses. A proposed copy on length $2a$ must land below the far endpoint since $b\ge2^a$, and there are too few labels below the near endpoint. Apply (3).

For $F\notin\mathcal K$ replace $F$ by $F\cap I$, still forbidden by (2). It suffices to disprove $L$ for this smaller join by downward closure under reductions. Now each vertex has singleton capacity. For a fixed task $d$ for this join, the allocation lemma applies **to each vertex individually** with this same exponent $d$, by using its singleton as $G$. Take a common upper bound $N^K$ for these choices, all of which have length at least $N$. For large $N$ the box $[N,N^K]$ meets at most one active interval by the intervening neutral delay. If all choices are suppressed, that interval has $J$ containing the forbidden set and $p\le d$. Only finitely many such intervals exist, since each of those finitely many pairs is false by heredity. Thus a qualified event always survives for large $N$, and the collision proof applies unchanged.

If all singletons have capacity, (2) imposes no restriction. If even one lacks it, Theorem 1 forces that singleton to split in every realization, excluding full universality. When $b_j$ is polynomially bounded, adjoining vertex $j$ preserves $L$ by (3), using the mixed-length labels of Section 2 on the new summand and the sparse addition argument. The reverse follows by downward closure. This proves necessity of (2) in the stated special case.

Finally, on uniformly decidable families the predicate $L(A_F)$ is $\Sigma^0_3$. Guess a polynomial-time label map and check consistency universally. For a consistent $r$ use the map from Section 1 given by $0r(x)$ on $|x|<2^{|r(x)|}$ and $10^{|x|}1r(x)$ otherwise. It remains consistent, its finite fibers are effectively computable, and its negative image is decidable. If the original negative image had no copy, the new one has none by sparse addition. Thus it suffices to test absence of a copy on this modified image, since success itself suffices by (3). This is a $\Pi^0_2$ test by quantifying over pairs of clocked routines and asking for a failed round trip or a mislocated output. Heredity and inclusion of the empty set are immediate from the reductions and constant labels.
