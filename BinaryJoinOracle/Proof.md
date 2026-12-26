# Opposite answers to the binary join question with NP different from coNP

A split above $A$ means that some language $C\ge_m^p A$ has a p-equipollent partner to which it is not p-isomorphic. We consider the binary tagged join $A\oplus B=0A\cup1B$ and [Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12), which asks for infinitely many p-isomorphism classes in one p-cardinality above every language. Oracles apply throughout to the reductions and maps, with no restriction on the languages unless specified.

**Theorem.** There is a single computable involution $\tau$ of binary words with the following property in every Turing degree. There is an oracle $O$ in the degree such that for both $O$ and $O\circ\tau$ we have
$$
 \mathsf{NP}\ne\mathsf{coNP}.
$$

* For $O$, there are disjoint sparse deterministic exponential-time languages each admitting a split, whose join admits no split at all.
* For $O\circ\tau$, above every language there are infinitely many p-equipollent languages with pairwise incomparable complements under p-embedding. In particular the conjecture holds and splitting is closed under binary joins.

The exponential-time condition is relative to the respective oracle. The theorem includes recursive examples. The first construction provides copies in images while preserving a nondeterministic separation. We do this by keeping a polynomial-size record of the oracle information needed by one accepting path. For background on generic oracles see [An oracle builder’s toolkit](https://doi.org/10.1016/S0890-5401(03)00018-X), and for random oracle isomorphism results see [Kurtz, Mahaney and Royer](https://surface.syr.edu/eecs/37/). We include both constructions. This theorem does not decide the ordinary unrelativized conjecture.

## 1. A test for a negative answer

Put $U=\{0,1\}^*$. A p-embedding is an injection computable in polynomial time on its domain with polynomial-time inverse on its image. A surjective one is a p-equipollence. A p-isomorphism of languages is a polynomial-time permutation of $U$ with polynomial-time inverse carrying one language onto the other. A copy in a set means a p-embedding of $U$ into it. We suppress the common oracle. All routines on restricted domains may be clocked with defaults elsewhere.

Say $A$ admits a split if some $C\ge_m^p A$ has a p-equipollent partner not p-isomorphic to it. The conjecture requires infinitely many isomorphism types in one such p-cardinality above each $A$.

A split above $A$ exists exactly when some polynomial-time labelling $r$ of all words separates $r(A)$ from $r(U\setminus A)$ and the latter set contains no copy.

Indeed, images of copies are in P by testing the inverse and the round trip. Every P language containing a copy is p-equipollent to $U$. Pad inputs to the copy injectively and decodably, by a sufficiently large polynomial using the inverse length bound, to make the output strictly longer. Map back by prefixing a bit. Both images are in P. The two injections give disjoint rays on the two sides. Follow predecessors to the start by decreasing length and pair along alternate edges from there.

If $g,h$ witness a p-equipollence of $C,C'$ giving a split, they are reciprocal on the P sets
$$
 D_0=\{x:h(g(x))=x\},\qquad D_1=\{y:g(h(y))=y\}.
$$
The set $D_0\setminus C$ contains no copy. Otherwise for its copy image $R$ keep $g$ on $D_0\setminus R$ and match $R\cup(U\setminus D_0)$ with $g(R)\cup(U\setminus D_1)$ by the preceding paragraph. These sets are negative on their respective sides, giving a forbidden isomorphism. Label each input by its tagged reduction value in $D_0$ if it is there and a single other symbol otherwise. A copy among negative labels would still give a copy after avoiding that one symbol by restricting the input to a prefix cone.

Conversely, given such labels and $Y=r(U\setminus A)$, take languages with complements $00Y$ and $00Y\cup 01U$. Both receive $A$ by the tagged labels. The languages agree on $00U$ and their remaining parts are P and contain $11U$. Thus they are p-equipollent, while just one complement contains a copy.

It follows that if **every total polynomial-time injection has a copy in its image**, the first conclusion of the theorem holds. Here is the argument.

Enumerate clocked polynomial-time maps $r_e$ using binary descriptions with unary exponents, invalid codes giving a constant map. Reserve disjoint cones
$$
 1^e0\,0^{2^{(e+10)^4}}U.
$$
If $r_e$ has a collision there, select the first pair by maximum word length with lexicographic tie breaking and put one longest member into $A$. Put nothing else into $A$. Through length $n$ there are at most $n+1$ positives. To decide an input inspect its own cone only, testing pairs through its length, which suffices by the longest-member rule. The cone padding makes even universal simulation of the clock $(n+2)^{e+2}$ fit $2^{O(n)}$ uniformly, and the number of pairs fits this bound. Prefix arithmetic is capped at $n+1$.

No $r_e$ passes the local test. A collision gives conflicting membership, and in its absence the image of an entire negative cone contains a copy. Split $A$ into two disjoint languages according to alternating successive length intervals $[a,2^a)$ starting at $a=2$. Shorter words are absent. Each admits a split by labelling words of its own intervals injectively with a prefix and all other words by one other symbol. On arbitrarily late missing intervals a copy would have to send all words of length $2a$ to at most $2^{a+O(1)}$ words, since its forward length bound is below $2^a$. Yet the tagged join receives $A$ by a polynomial-time reduction using the interval parity, and hence admits no split. This proves the stated failure of binary joins and of Conjecture 4.9.

## 2. Tables with finitely many forbidden answers

Fix a side oracle $B$ of the given degree. Build $C$ with three kinds of information, in separate columns. These are $B$, a free bit array $W$ indexed by words, and the records described next. A query tape starts blank, and a single query bit can be read by writing its name. All fields have canonical readable encodings. Malformed queries give zero.

Enumerate polynomially clocked deterministic oracle maps $f_e$ with time bounds $(n+2)^{e+2}$, using repetitions as necessary. For every word $x$ of length $m\ge M_e=2^{(e+20)^2}$ provide a forward record. Its possible values are failure, or one word
$$
 y=f_e^C(xv),\qquad |v|=m+2,\qquad |y|\ge m.
$$
Within a fixed $e$, successful records have distinct values. A reverse record indexed by $e,y$ contains $x$ when $y$ is used and is blank otherwise. The reverse record contains no suffix $v$. The construction keeps a witness $v$ privately as part of the mathematical verification. It permits failure only if there is a certified collision of $f_e^C$ on distinct words.

For forward records use rank
$$
 L_e(m)=(2m+6)^{8(e+2)}.
$$
For a reverse record use $L_e(|y|)$, with no records needed at lengths less than $M_e$. Query names include a unary pad of the rank. Use bit positions for flags, length, and data up to the clock bound for forward records and up to $|y|$ for reverse records, with zero filling. Thus reading a whole record takes polynomial time for fixed $e$ in its key length. The rank is at most the length of any query to it. A computation justifying a forward choice at rank $L$ runs in at most $L^{1/8}$ steps, and a reverse record at rank $L$ can refer only to a forward record of rank at most $L$. Also
$$
 \log_2 L_e(m)\le\sqrt m\qquad(m\ge M_e),
$$
since $8(e+2)\log_2(2m+6)/\sqrt m$ is decreasing there and below one at the starting point.

If every forward record is ultimately assigned with these conditions, then any injective $f_e^C$ supplies a copy in its image. Use the entries for indices $x$ obtained by adjoining a fixed prefix of length $M_e$ to the input, and read the reverse record to recover that input. No bound relating the length of a general input to that of its output under $f_e^C$ was assumed.

### Finite commitments

A state fixes finitely many free bits and finitely many forward records together with certificates for their values. It can also forbid the use of finitely many pairs $(e,y)$ as reverse keys, preserving blank answers. Each successful forward record fixes its reverse entry automatically. To certify a successful value keep its defining computation and protect its query answers. To certify failure keep either two computations in the same block $x\{0,1\}^{m+2}$ with equal outputs, or one such computation hitting a value already assigned to a different index for this $e$, together with that successful record. Equal outputs in the latter case have distinct inputs since $xv$ uniquely specifies $x$ by length. All commitments are permanent.

Keep the invariant that for each unassigned forward index of length $m$ the **total** number of forbidden reverse keys is less than $2^m$. Initially nothing is fixed.

Given a state, choose temporary values for the remaining free bits. Greedily complete the unassigned forward records by increasing rank, breaking ties lexicographically. This can be done through any finite rank. When treating $x$, compute the outputs on $xv$ for all $2^{m+2}$ choices. They depend only on earlier ranks. Indeed a reverse query has rank strictly below the present rank, hence all possible forward records pointing to it are already determined. Earlier permanent high-rank records are respected.

If two outputs agree, record failure with those two computations. If an output is already assigned to a different index of the same table, record failure with that collision. Otherwise choose any output long enough whose reverse key is not forbidden. Fewer than $2^m$ outputs are too short, and fewer than $2^m$ are forbidden. The rule therefore works. A complete initial segment of ranks is stable if the relevant free bits are fixed, since no later rank can change any reverse entry that was read in its construction.

### Protecting only a small part of a temporary completion

To keep one query answer at name length $l$, use the following rules in the temporary completion, ignoring already permanent information.

* For a free bit, fix it. Queries to $B$ or malformed queries cost no commitment.
* For a blank reverse entry, forbid that key.
* For a successful forward record or its reverse, retain the forward choice and protect all the queries of its defining computation.
* For a failure, retain its two witnessing computations and protect their queries. If it used a success at a different forward index, keep that successful record too. When it was not permanent, it was made earlier in the greedy order, so its rank is no larger. When permanent it needs no further protection.

At most two computations need be protected in each rule, each of length at most $l^{1/8}$ for a nontrivial table query. This is sufficient even though the greedy search examined many more candidates. Only the validity of the chosen success or collision must persist. The number of further query answers to protect is at most $2l^{1/8}$, each at length at most $l^{1/8}$. Consequently the total number of records, free bits and prohibitions needed per query is polynomial in $l+1$, for example by induction with a sufficiently large multiple of $(l+1)^2$. All commitments agree because they were read from one completion. The decreasing ranks of the supporting computations certify the retained choices even when other records are later filled differently.

## 3. Preserving a nondeterministic separation

Use the language
$$
 P_W=\{1^n\colon \exists u\in\{0,1\}^n\ W(u)=1\},
$$
in NP relative to $C$. Meet every clocked nondeterministic polynomial-time machine proposing to accept its complement.

Choose $n$ larger than all permanently fixed free lengths. Consider the temporary completion in which all fresh free bits are zero. Simulate all paths on $1^n$, completing records through a rank at least the machine clock and at least $n$.

If no path accepts, keep all these records and all free bits through that bound. This preserves rejection on a member of the complement. There are no new forbidden keys needed for this full initial segment. Otherwise retain one accepting path by the small protection rule. Also retain the **entire** temporary initial segment of forward ranks through $n$, fixing free lengths strictly below $n$. These low ranks do not depend on any fresh free bit of length $n$ or more, since their computations use fewer than $n$ steps. Every reverse query they use is settled by this same segment. Thus keeping it adds no prohibitions and fixes no additional free bits of length $n$.

The retained path and its support fix at most polynomially many of the $2^n$ free bits at length $n$. Turn one untouched bit on and fix that length. This preserves acceptance on a nonmember of the complement. The new prohibitions are also only polynomially many in $n$. Any still unassigned forward index has rank greater than $n$, hence length $m>(\log_2 n)^2$. So $2^m$ exceeds the old finite number of prohibitions plus the polynomial allowance for all sufficiently large $n$. The invariant is restored. These size conditions can equally be checked after a tentative stage, retrying with larger $n$ before making any changes permanent.

Increase the lengths at every stage. Each decision is effective relative to $B$ and every forward rank and free bit is eventually settled. Reverse entries are determined once the initial segment through their rank is settled. This gives $C$ computable in $B$, uniformly for all $B$, containing $B$ directly. The separation follows and Section 1 supplies two individually splitting languages whose join does not split.

## 4. Adding columns to achieve the opposite answer

We give a finite extension argument so that the extension is computable in $C$. Preserve $C$ as a direct column. Write $Z=C\oplus R\oplus W'$, where $W'$ is a fresh free array and $R(u)$ is a $4|u|$-bit word for every nonempty binary address $u$. Store the bits by query names containing the address. Require distinct entries within each row of fixed address length.

Interleave two kinds of requirements. First, to retain NP different from coNP, use $P_{W'}$ as in Section 3. On a fresh length $n$ fix all relevant fresh rows of $R$ arbitrarily with distinct entries, and use zero for new free bits through the clock. If no path accepts, finalize these choices. If some path accepts, change a free bit of length $n$ untouched by that path before finalizing. The contradiction to a proposed complement decider is preserved for sufficiently large $n$.

Second, we force the incomparability of complements. We use disjoint polynomial-time sets $M_i$ of words of the form $10x$. Mark successive payload length intervals $[a,2^a)$ starting at two by the exponent of two dividing the one-based interval number. Include $10x$ in $M_i$ exactly on intervals marked $i$. Capped endpoint arithmetic decides membership. We force, simultaneously for every $i$ and every pair of clocked polynomial-time routines $H,K$, a failure of the following requirement on some interval marked $i$:
$$
 \forall |x|=m,\qquad H(10x)\in 00R(U\setminus\{\varepsilon\}),
 \qquad K(H(10x))=10x,                                             \tag{1}
$$
where $m=a^q$ is chosen inside that interval. Take $q$ a sufficiently large fixed integer for the two clocks. For all large $a$, whenever the round trip succeeds, the output length is between $a+2$ and $2^a$, strictly. Thus an output of form $10y$ cannot be in any other $M_j$. We use pointers to whole entries in the proof, revealing an entry on the first query to any bit.

### Finite extension estimate

Start with any fixed initial rows. Use independent uniform entries in all new rows up to a polynomial bound in $m$ covering all possible queries, outputs and address lengths needed in (1). Let $x$ be uniform on the $2^m$ possible words, independently. If (1) succeeds at $x$ the output length is at least a positive power of $m$ for large $m$ by the reverse clock. Thus any relevant row index $\ell$ also exceeds a positive power of $m$ (possibly smaller), excluding all fixed rows.

For an output $00y$ with $|y|=4\ell$, a match at an address not read by $H$ has conditional probability at most $2^{-3\ell}$ by the union bound, given its transcript. For matches at addresses read by $H$, fix a read number $k$ in order of **distinct** addresses. Write $u(x)$ for that address or leave it undefined. Work first with a fixed table. There are at most $2^{m/2}$ addresses used at this position by at least $2^{m/2}$ inputs. Each accounts for at most one successful input with $H(10x)=00R(u(x))$, since $K$ has a single output on this word.

For less frequent addresses, replace the value at the selected address by a fresh independent uniform word $Y$ of that row. This preserves the distribution for the count being estimated. For any fixed address $u$ the entire set $\{x:u(x)=u\}$ is determined without seeing $R(u)$, because a first visit to $u$ in position $k$ is decided before reading it. In particular its multiplicity also has this independence.

For each possible new row $\ell$, condition on the original table and use one fresh $Y$ of length $4\ell$. Run $K(00Y)$ on the original table. If it never reads the selected address, replacing the entry there has no effect on this run, which can return at most one $10x$. If it reads the selected address, that address belongs to the polynomial-size query list of the original run up to the first such visit. The union of the less frequent input classes on this list has size at most the list length times $2^{m/2}$. This bounds the successful fraction after replacement even when we ignore all other conditions on $H$. Averaging restores the preceding distribution. Summing over the polynomially many rows and read numbers, the probability of success on a random $x$ tends to zero. Hence so does the probability of success on **all** $x$.

The probability of a collision in any new row is at most $\sum_{\ell\ge1}2^{-2\ell}/2<1/2$. Thus for sufficiently large marked intervals there is an extension obeying distinctness and failing (1). It can be found by finite search, using increasing intervals, with the fixed side oracle. For this extension fix all rows and all free-bit lengths through the query bound, taking previously unsettled free bits zero. Nothing later changes the failure.

### The split

Schedule these requirements alternately with the free-bit stages, increasing the fixed lengths at every step. The final $R$ is an injection computable in polynomial time from $Z$. For every language $A$ put
$$
 U\setminus B_i = 00R(0(U\setminus A))\ \cup\ M_i .
$$
The common reduction sends $x$ to $00R(0x)$. All $B_i$ agree on $00U$ and their remaining parts are P and contain $11U$, so they are p-equipollent. A p-embedding from the complement at $i$ into the one at a different $j$ would pass (1) on the interval of its own requirement, since its outputs cannot be in $M_j$ there. This proves Conjecture 4.9 for $Z$, simultaneously for every $A$.

## 5. A fixed involution

The construction of the extra columns $J=R\oplus W'$ is one total oracle procedure on every possible $C$, independent of how $C$ was constructed in Sections 2 and 3. On each fixed input $x$ there is a computable time bound uniform over $C$. Indeed explore the finitely branching tree of computations, answering new queries both ways and using earlier answers for repeated queries. An infinite branch would extend to an oracle on which the computation never terminates. Thus the tree is finite by König's lemma. A fixed deterministic machine can explore this tree and then spend at least its maximum depth in additional steps. Write $t(x)$ for that machine's total running time.

In $O$ provide $C$ on a direct column. Use two other columns for names of the form $(0,x)$ and $(1,x,0^{t(x)})$, with unambiguous self-delimiting encodings and linear overhead. On the former give zero, on the latter give $J(x)$, and give zero on all other names outside the direct column. For the long name the padding can be checked by running the fixed machine for the supplied number of steps and testing its exact halting time. Evaluating $J(x)$ from $C$ then fits the supplied length up to polynomial overhead. Thus $O$ and $C$ simulate one another in polynomial time.

Let $\tau$ exchange the two names for each $x$, fixing all other words. This is one computable involution, independent of the chosen degree. The oracle $O\circ\tau$ is polynomial-time equivalent to $Z$ by the fast access to the extra columns and zero on the long names. The simulations preserve all the stated comparisons and nondeterministic class separations. A polynomial overhead on a deterministic exponential-time computation also stays within that time class. Finally $O$ and $O\circ\tau$ both have exactly the degree of $B$. This completes the proof.
