# Prescribing joint answers to two polynomial cardinality questions along one computable permutation

Write $S$ for [Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) and $D_d$ for [Question 4.38](https://arxiv.org/pdf/2301.07123#page=21) at a fixed factor $d\ge2$. All languages are allowed. Every polynomial-time map in a statement may use the same oracle, including both directions of a bijection. A space bound charges the query tape.

**Theorem.** The only possible joint answers, writing $D$ for the common value of all $D_d$, are
$$
 (S,D)\in\{(1,0),(0,0),(0,1)\}.
$$
One computable permutation $\pi$ of binary words works for the following assertion. Fix any oracle $B$, and prescribe any two-sided sequence of these three pairs computable from $B$. There is an oracle $O$ of exactly the Turing degree of $B$ for which, at every integer $j$, the oracle
$$
 O_j(x)=O(\pi^j(x))
$$
gives the prescribed pair at $j$. In particular every computable schedule occurs using recursive oracles. All presentations in one schedule are computably isomorphic.

At positions with $S=1$, for every base language one can obtain infinitely many p-equipollent languages above it with pairwise incomparable complements under p-embedding. At positions with $S=0$, even two disjoint sparse deterministic exponential-time languages that individually admit splitting can have a tagged join that admits none. All time classes here are relative to the indicated oracle. Also $D_d$ holds precisely when $\mathsf P=\mathsf{PSPACE}$ relative to that oracle.

This is a theorem about presentations of oracle information. It gives no unconditional truth value for the original questions. A polynomial-time permutation with polynomial-time inverse would preserve all the answers.

For related results see [Kurtz, Mahaney and Royer on random oracles and the isomorphism conjecture](https://surface.syr.edu/eecs/37/), [Ko on hierarchies of prescribed finite height](https://doi.org/10.1137/0218027) and [Håstad's parity bound](https://people.kth.se/~johanh/paritycorr.pdf). We give the oracle arguments to control the common degree, permutation and join witnesses. We use the parity bound as an external theorem.

## 1. Local splitting and joins

Put $U=\{0,1\}^*$. A p-embedding is an injection computable in polynomial time on its domain with polynomial-time inverse on its image. A surjective one is a p-equipollence. A p-isomorphism of languages is a polynomial-time permutation of $U$ with polynomial-time inverse carrying one language onto the other. A copy in a set means a p-embedding of $U$ into it. We suppress the common oracle. All routines on restricted domains may be clocked with defaults elsewhere.

Say $A$ admits a split if some $C\ge_m^p A$ has a p-equipollent partner not p-isomorphic to it. The assertion $S$ requires infinitely many isomorphism types in one such p-cardinality above each $A$.

A split above $A$ exists exactly when some polynomial-time labelling $r$ of all words separates $r(A)$ from $r(U\setminus A)$ and the latter set contains no copy.

Indeed, images of copies are in P by testing the inverse and the round trip. Every P language containing a copy is p-equipollent to $U$. Pad inputs to the copy injectively and decodably, by a sufficiently large polynomial using the inverse length bound, to make the output strictly longer. Map back by prefixing a bit. Both images are in P. The two injections give disjoint rays on the two sides. Follow predecessors to the start by decreasing length and pair along alternate edges from there.

If $g,h$ witness a p-equipollence of $C,C'$ giving a split, they are reciprocal on the P sets
$$
 D_0=\{x:h(g(x))=x\},\qquad D_1=\{y:g(h(y))=y\}.
$$
The set $D_0\setminus C$ contains no copy. Otherwise for its copy image $R$ keep $g$ on $D_0\setminus R$ and match $R\cup(U\setminus D_0)$ with $g(R)\cup(U\setminus D_1)$ by the preceding paragraph. These sets are negative on their respective sides, giving a forbidden isomorphism. Label each input by its tagged reduction value in $D_0$ if it is there and a single other symbol otherwise. A copy among negative labels would still give a copy after avoiding that one symbol by restricting the input to a prefix cone.

Conversely, given such labels and $Y=r(U\setminus A)$, take languages with complements $00Y$ and $00Y\cup 01U$. Both receive $A$ by the tagged labels. The languages agree on $00U$ and their remaining parts are P and contain $11U$. Thus they are p-equipollent, while just one complement contains a copy.

### When P equals NP

Every polynomial-time injection $f$ on $U$ then has a copy in its image. For each word $x$ of length $n$, consider the set
$$
 \{ f(xv): |v|=n+2,\ |f(xv)|\ge n+1\}.
$$
These sets are pairwise disjoint and nonempty by counting. The test for an output of specified length and prefix is in NP, so we can select the first output in length-lexicographic order by polynomially many P tests. Given the selected word $y$, the test whether it belongs to a set with a specified index length and index prefix is again in NP, as $n<|y|$. These tests recover the index in polynomial time.

Enumerate clocked polynomial-time maps $r_e$ using binary descriptions with unary exponents, invalid codes giving a constant map. Reserve disjoint cones
$$
 1^e0\,0^{2^{(e+10)^4}}U.
$$
If $r_e$ has a collision there, select the first pair by maximum word length with lexicographic tie breaking and put one longest member into $A$. Put nothing else into $A$. Through length $n$ there are at most $n+1$ positives. To decide an input inspect its own cone only, testing pairs through its length, which suffices by the longest-member rule. The cone padding makes even universal simulation of the clock $(n+2)^{e+2}$ fit $2^{O(n)}$ uniformly, and the number of pairs fits this bound. Prefix arithmetic is capped at $n+1$.

No $r_e$ passes the local test. A collision gives conflicting membership, and in its absence the image of an entire negative cone contains a copy. Split $A$ into two disjoint languages according to alternating successive length intervals $[a,2^a)$ starting at $a=2$. Shorter words are absent. Each admits a split by labelling words of its own intervals injectively with a prefix and all other words by one other symbol. On arbitrarily late missing intervals a copy would have to send all words of length $2a$ to at most $2^{a+O(1)}$ words, since its forward length bound is below $2^a$. Yet the tagged join receives $A$ by a polynomial-time reduction using the interval parity, and hence admits no split. This proves the stated failure of binary joins and of $S$.

## 2. The finite factor test relative to an oracle

We give the details because a change in query conventions could affect the conclusion. We use the cut argument of *Division by a finite p-cardinal is equivalent to P = PSPACE*. Here $D_d$ asserts that $d$ tagged copies of $A$ p-equipollent to $d$ copies of $C$ imply $A$ p-equipollent to $C$.

### The space upper bound

Interpret the given pairing as a regular bipartite multigraph on words from the two languages, with $d$ numbered ports at every vertex. On all side-tagged words keep only edges certified in both directions by the clocked routines. No designated vertex loses an edge or acquires an outsider as a neighbour.

Use sizes $2+|x|$ and cutoffs $t_0=2$, $t_{j+1}=t_j^c$ for a fixed integer $c\ge2$ large enough that neighbours never skip a band. At each cutoff, in each designated component of the induced graph, leave its side excess unmatched as the last vertices of the larger side among the new arrivals in length-lexicographic order. Indeed, each old component of left excess $e>0$ sends at least $de$ edges from the left to new right vertices. Summing within the new component gives enough new right vertices for all old unmatched left vertices, by the degree bound. The other direction is identical. Pair old unmatched lists with initial segments of opposite new lists, then pair remaining new lists from the beginning, in sorted order throughout.

A vertex is matched in its own or the next band. The suffix rule determines old unmatched lists from counts, without recursion into old pairings. Thus boundedly nested component, counting and selection queries suffice up to size at most $(2+|x|)^{c^2}$. Connectivity uses polynomial space by path halving and enumeration of possible middle vertices to depth logarithmic in the exponential vertex bound. Counts and ranks use polynomial bits. These computations only make polynomial-length oracle queries. They give both partner maps with polynomial output lengths and arbitrary defaults on inconsistent inputs. If P equals PSPACE, computing lengths and bits gives polynomial time.

### Three choices

If P differs from PSPACE, there is a polynomial-space function $h$ into $\{0,1,2\}$ with no polynomial-time function into that set differing from it everywhere. To see this, fix a decision computation witnessing the separation. Keep halting states stationary and use configurations of polynomial width $m$ on the given input. For two binary times up to $2^m$ and three candidate distinct equal-length prefixes of the concatenated configurations at those times, let $h$ report the correct prefix index or zero if none, with defaults on malformed queries. Include the original input in the query. Simulation uses polynomial space.

An avoiding routine gives a list of at most two possible pairs containing the true pair. Extend prefixes one bit at a time starting with the empty prefix and, while more than two remain, delete the index returned for any three candidates. To solve a time interval with known initial configuration, use the list for the midpoint and end. If both entries have the same midpoint, it is known and only the right half needs recursion. If they differ, solve only the left half and the resulting midpoint identifies the entry. A sole entry settles the interval, and unit intervals use one transition. This is polynomial time over the full interval $[0,2^m]$, a contradiction.

For each input $z$ to $h$ use $d$ left centres $r$, each with $d$ arms $j$. An arm consists of a finite sequence of right-left pairs followed by an infinite tail of right-left pairs. Within each pair put $d-1$ parallel edges, and single edges from the centre to the first right vertex and from each paired left vertex to the next right vertex. Tail names use $z$, the side, unary position and two indices $(i,j')$ modulo $d$. Partition the tails by their centre according to the following three rules, respectively for $h(z)=0,1,2$:
$$
 r=i,\qquad r=j',\qquad r=i+\mathbf1_{j'=0}\pmod d.
$$

To implement the finite arms, simulate $h$ reversibly, permute the two arm registers $(r,j)$ by the identity, swap or $(r-\mathbf1_{j=0},j)$ respectively, and uncompute the simulation. For a configuration step $F$ including oracle access, add $F^{2^k}(U)$ by exclusive-or into a destination register. At $k=0$ this is one involution with a polynomial-time step. Otherwise use level $k-1$ to compute the midpoint into a fresh zero register, use it to add the endpoint into the destination, and undo the first operation. Taking $k$ equal to the polynomial configuration width suffices. The sequence length is $3^k$ and instructions are accessible by descending the three blocks using the binary position. This is the [Bennett reversible simulation](https://doi.org/10.1137/0218053).

Use one finite arm pair for every program prefix including both ends. Its name records $z$, side, binary prefix index and **current** registers. Include only actual runs from the prescribed initial values. They are disjoint at equal positions by reversibility. Registers at both ends are known from the respective arm names. Thus ports and reverse ports are computable in polynomial time by one indexed instruction or its reverse. Interior names (centres and finite arm pairs) have polynomial size and syntax distinct from tails.

Suppose polynomial-time forward and backward routines give inverse untagged pairings within every component. Their outputs on interiors have polynomial length bound $b(|z|)$. For each tail count right vertices sent to the interior minus left vertices sent there, through position $b(|z|)$ with the unary encoding. This counts all pairs crossing the cut by reciprocity. Use syntax alone to recognize interior outputs with input $z$. Every component has left interior excess one, so the counts sum to one in every part of the true partition. They cannot do so in all three partitions. Comparing ordinary and shifted rows would force all first-column entries equal, contradicting column sum one. Reporting the first failing partition would avoid $h$. This remains a contradiction if only finitely many inputs fail the pairing requirements, by hardwiring corrections.

Enumerate all clocked pairs. For each choose a still undecided input graph with a failure at some vertex $v$, so its proposed image is outside its component, invalid or fails to return. Normally retain only that component in this graph. For a jump to another undecided graph, discard that graph permanently as well. If the image was already retained and returns to $v$, discard the entire graph of $v$ instead, defeating the reverse map. All other cases use the normal choice. Only finitely many graphs are decided per stage, so the construction continues. On the union of retained components the port pairing still works with $d$ tags but every untagged pair fails. No effectiveness of the selected languages is needed. This proves the equivalence for every oracle and excludes the pair $(1,1)$ by Section 1.

## 3. An oracle with simultaneous incomparable complements

Fix an arbitrary side oracle $C$. We shall choose finite tables one row at a time, computably from $C$. Write $R(u)$ for a word of length $4|u|$, one entry for each nonempty binary address $u$. A row comprises all entries at one address length. Store all bits with standard distinct query names containing the address, and return zero on malformed table queries. Our first oracle is $Z=C\oplus R\oplus W$, with a disjoint column of free bits $W$ used in Section 4. In the estimates here it can be fixed arbitrarily. Require distinct entries within each row.

We use disjoint polynomial-time sets $M_i$ of words of the form $10x$. Mark successive payload length intervals $[a,2^a)$ starting at two by the exponent of two dividing the one-based interval number. Include $10x$ in $M_i$ exactly on intervals marked $i$. Capped endpoint arithmetic decides membership. We force, simultaneously for every $i$ and every pair of clocked polynomial-time routines $H,K$, a failure of the following requirement on some interval marked $i$:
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

Schedule all these requirements, interleaved with Section 4. The final $R$ is an injection computable in polynomial time from $Z$. For every language $A$ put
$$
 U\setminus B_i = 00R(0(U\setminus A))\ \cup\ M_i .
$$
The common reduction sends $x$ to $00R(0x)$. All $B_i$ agree on $00U$ and their remaining parts are P and contain $11U$, so they are p-equipollent. A p-embedding from the complement at $i$ into the one at a different $j$ would pass (1) on the interval of its own requirement, since its outputs cannot be in $M_j$ there. This proves $S$ for $Z$, simultaneously for every $A$. Thus the pair is $(1,0)$.

## 4. Changing the answers without changing the degree

### An existential table

Define $E=E(Z)$ by reserving query names for triples $(M,x,1^t)$ asking whether a nondeterministic oracle machine accepts $x$ within $t$ steps with oracle $Z\oplus E$. Use self-delimiting fields and pad to the square of twice the unpadded length plus a fixed positive constant, with malformed names false. Use a blank query tape and require one step per symbol written. A table call on a word of length $l$ therefore depends only on shorter table calls, of length at most $\sqrt l$, and raw queries of length at most $\sqrt l$. This defines a total table. Recursively searching all paths shows that $E$ is in polynomial space relative to $Z$, since the call stack uses polynomial space and each level needs just a path and counters. With $E$ directly available, P equals NP by submitting the appropriate polynomial clock.

We make P differ from PSPACE for this second presentation. Use the language of unary inputs $1^n$ for which the parity of the $2^n$ free bits $W(x)$ with $|x|=n$ is odd. It is in polynomial space. For a fixed clocked deterministic polynomial-time machine using $Z\oplus E$, choose $n$ larger than the free lengths fixed so far. Fix fresh table rows of $R$ through its query bound by any injective assignments. Settle all fresh free bits within the bound except those at length $n$, increasing the bound to include this length if necessary.

As a Boolean function of the remaining $2^n$ bits, the machine's decision has a circuit with unbounded fan-in AND and OR gates, input negations, constant depth and size $2^{n^{O(1)}}$. Indeed unroll all possible transcripts into a disjunction over accepting transcripts of conjunctions of asserted answer literals. Include the nondeterministic choices when unrolling a table entry. Negative answer tests use the dual circuit. All transcript lengths are polynomial in $n$. Starting with length at most $n^b$ for fixed $b$, after a constant number of table descents the length bound is below $n$, since each descent at least halves the exponent. Such calls cannot depend on the chosen free bits. This proves the depth and size estimates, including adaptive queries.

By [Håstad's constant-depth parity bound](https://people.kth.se/~johanh/paritycorr.pdf), this circuit cannot compute parity on $2^n$ inputs for all sufficiently large $n$. Choose an assignment on which the answers differ. This can be done by exhaustive finite search relative to $C$, trying increasing $n$ if necessary. Only commit the tentative decisions after success. All future entries longer than the bound are irrelevant to the transcript and all its subcalls.

Alternate these stages for all clocked machines with the requirements of Section 3. Extend the fixed lengths at least one step each stage. Therefore $R,W$ are computable from $C$ and the answers for $Z\oplus E$ are $(0,0)$ by Sections 1 and 2.

### A space table

Let $T$ be the universal deterministic polynomial-space table for $Z$. A query with a machine, input and unary space bound asks for acceptance without exceeding the bound. Reject looping computations by a configuration counter. The table belongs to $\mathsf{PSPACE}^Z$, and every language in that class reduces to it in polynomial time. A polynomial-space machine with access to $Z\oplus T$ can evaluate the table calls in polynomial space relative to $Z$. Thus the answer pair for $Z\oplus T$ is $(0,1)$.

## 5. One fixed change of encoding

Assign the indices $0,1,2$ to $(1,0),(0,0),(0,1)$ respectively and let $s\colon \mathbb Z\to\{0,1,2\}$ be the desired schedule. Take $C$ to consist of $B$ and a separate column giving the bits of $s(j)$ with $j$ in signed unary. Let $V_0$ be the zero table, $V_1=E$, $V_2=T$. By the polynomial-space bounds all three are uniformly decidable in deterministic time $2^{p(n)}$ with access to $Z$ for some one fixed polynomial $p$ independent of $B$ and $s$. This follows by counting configurations of fixed deterministic space-bounded machines.

In $O$ give $Z$ its own directly accessible column. Reserve additional names $(k,x)$ for $k\in\mathbb Z$ and binary strings $x$, encoding $k$ in signed unary with a delimiter and $x$ by a self-delimiting code of linear length. For $k=0$ use no padding, and otherwise append $2^{p(|x|)}$ zeros. Use canonical encodings, with recognition in polynomial time by capping padding arithmetic at the supplied length plus one. Define
$$
 O(k,x)=V_{s(k)}(x).
$$
All unused positions are zero. Define $\pi$ by sending these additional names $(k,x)$ to $(k+1,x)$ and fixing all other words. Both directions are computable, and the scheme is independent of $B$ and $s$.

For fixed $j$ the fast column of $O_j$ at $k=0$ gives $V_{s(j)}$. Every other additional column can be evaluated in polynomial time from $Z$ alone. Read $s(k+j)$ directly from its schedule column and use the padded time allowance for the requested table. Thus $O_j$ and $Z\oplus V_{s(j)}$ simulate one another in polynomial time, preserving the cardinality notions and time and space class equalities. The exponential-time binary join witnesses transfer as well, since a polynomial overhead on $2^{O(n)}$ stays within that bound. Finally $O$ contains $B$ directly and is computable from $B$, since the construction is effective relative to $C$ and $s$ is computable from $B$. This proves the theorem.

