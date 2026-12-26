# Independent finite-factor relations on decidable languages

We connect [Grochow's Conjecture 4.9](https://arxiv.org/pdf/2301.07123#page=12) with [Question 4.38](https://arxiv.org/pdf/2301.07123#page=21). The first assertion implies a negative answer to the second, with explicit control of which factors can be cancelled. The argument uses the three partitions from *Division by a finite p-cardinal is equivalent to P = PSPACE*. We give the construction here, including the modifications for independent relations, effective selection and complexity bounds.

## 1. Results

Work over binary words. A p-equipollence is a bijection with polynomial-time forward and inverse maps on the designated domains. Write $[X]$ for its equivalence class and use disjoint tagged union for addition. A p-embedding into $Y$ is a p-equipollence to a subset of $Y$.

**Theorem.** The following are equivalent.

1. $\mathsf P\ne\mathsf{PSPACE}$.
2. For each fixed $\epsilon>0$ there exist languages $A_d,B_d$ for all integers $d\ge2$, decidable in deterministic time $2^{O(n^\epsilon)}$, with the following exact addition law. For finitely supported vectors of nonnegative integers, write
$$
 X(a,b)=\sum_{d\ge2}\big(a_d[A_d]+b_d[B_d]\big).
$$
Then $X(a,b)=X(a',b')$ if and only if, at every $d$,
$$
 a_d+b_d=a'_d+b'_d,\qquad a_d\equiv a'_d\pmod d.                 \tag{1}
$$
3. For some positive finite factor there is a failure of cancellation on some languages.

In fact the family for a chosen time bound can be constructed without assuming a separation. Its generating relations $d[A_d]=d[B_d]$ always hold. If the separation holds these generate all additive equalities among the displayed generators. The same construction allows countably many independent pairs for each $d$.

**Corollary.** If Conjecture 4.9 holds then all three statements hold. In particular for each $d\ge2$ the equality $m[A_d]=m[B_d]$ holds for precisely the multiples $m$ of $d$. An affirmative answer to Question 4.38 even for one fixed $d\ge2$ on all languages rules out Conjecture 4.9.

Neither an unconditional complexity class separation nor its negation is assumed in the equivalences.

## 2. A polynomial-space function with three values

Fix a deterministic polynomial-space decider for a PSPACE-complete language, for instance true quantified Boolean formulas. On each input, use a fixed polynomial configuration length and make halting configurations stationary. For valid query strings $z$ specifying an input, a starting configuration, a nonnegative time $t$ in binary and three distinct equal-length candidate prefixes, consider the concatenation of the configurations reached after $\lfloor t/2\rfloor$ and $t$ steps from this start. Let $h(z)\in\{0,1,2\}$ be the index of the correct prefix if one of the three is correct, and zero otherwise. Define arbitrary total conventions for malformed data. This is in polynomial space.

If a polynomial-time function always outputs a value different from $h(z)$, then $\mathsf P=\mathsf{PSPACE}$. Indeed, compute a list of at most two candidate configuration pairs containing the correct one by starting with the empty prefix and extending by one bit in all ways. Whenever three alternatives are available, query the function and delete the named alternative. A correct prefix is never lost. When the two surviving midpoints differ, compute the true midpoint recursively and take its accompanying endpoint. When they agree, compute the endpoint recursively from that common midpoint for the remaining time. A single survivor suffices by itself. There is at most one recursive subproblem of half the time rounded up, with times zero and one handled directly. Starting at the initial configuration with a power of two bounding the configuration count gives polynomial recursion depth and polynomial time. This argument also works if avoidance holds outside finitely many exceptions by hardwiring corrections. Compare [Ogihara's membership comparability theorem](https://doi.org/10.1137/S0097539793258131).

## 3. An implicit regular graph

For fixed $d,z$ form $d$ connected components. In each a left centre has $d$ arms. Each arm consists of a long finite sequence of pairs of vertices (right, left), followed by an infinite sequence of such pairs called a tail. The two vertices in a pair have $d-1$ parallel edges between them. There is one edge from the centre to the first right vertex on each arm and one from each paired left vertex to the next right vertex. Thus the graph has degree $d$, with a natural numbering of ports.

Tail names are $(i,j)$ modulo $d$ together with unary position and side. They contain $z$ but do not say which centre owns them. The partition of the $d^2$ tail names into components is one of the following, chosen by $h(z)$ in the order displayed. Group by the value of
$$
 i,\qquad j,\qquad i+\mathbf 1_{j=0}\pmod d.                        \tag{2}
$$
The interior is the set of centres and finite arm pairs, so each component has exactly one more left than right interior vertex.

Here are implementation details ensuring polynomial-time neighbour and reciprocal port maps. A fixed polynomial-space machine computing $h$ has a polynomial-bit register for configurations. Allow $2^k$ steps with $k$ polynomial in $n=|z|+1$. Using the [reversible simulation of Bennett](https://doi.org/10.1137/0218053), a reversible sequence adds the configuration reached after $2^k$ steps by bitwise exclusive-or into a destination register, preserving the start and restoring auxiliary zeros. At depth zero add the one-step successor. At higher depth compute the midpoint into a fresh zero register by the lower-depth procedure, use that register as start for a second lower-depth procedure into the destination, and undo the first procedure. This uses polynomially many bits. The instruction at any specified binary index is determined in polynomial time by descending the three equal-length subprograms, allowing reversal.

Run this procedure, apply a permutation to two arm registers initially $(r,j)$ for centre $r$, then undo the computation. The permutation sends $(r,j)$ respectively to $(r,j)$, $(j,r)$ or $(r-\mathbf1_{j=0},j)$ according to the answer, giving (2). All instructions have polynomial-time inverses. Include a finite arm pair at every program prefix including the empty and final prefixes. Use the prefix index and the **current** register contents including the arm registers as names. Initial registers other than the arm registers are fixed by $z$, and final ones are restored, so the ends attach locally. No initial arm identity is included in the interior names. Distinct arms at a prefix are disjoint by reversibility. Use only vertices along these actual runs.

The finite interior can be listed, including component labels, in time $2^{\operatorname{poly}(n)}$. The syntactic distinction between interiors and tails is available in polynomial time. Actual membership and component label can be determined by generating the interior and computing $h$, with polynomial additional time for parsing even a very long tail name. The time bound for listing has a fixed polynomial exponent independent of $d$, with polynomial overhead for its description. Use unambiguous encodings and include the input $z$ in every name.

## 4. A finite obstruction to a proposed equality

Fix vectors failing (1), and select an offending coordinate $d$. Consider polynomially clocked forward and backward programs on the tagged sums. In a component take $a_d,b_d$ copies of the left and right vertices on the source side, respectively, and $a'_d,b'_d$ on the target side. The local test requires every tested vertex to map to a valid vertex with an allowed tag on the opposite side of this proposed bijection **in the same component**, and to return correctly under the opposite routine.

If the totals differ, simply use a finite component consisting of a left and a right vertex with $d$ parallel edges, testing all copies of both. No routines can pass.

Otherwise put $s=a_d-a'_d$, so $s\not\equiv0\pmod d$. Test all interior vertices and all vertices through tail position $b(n)$ in both directions, with all indicated tags. Here $b(n)$ is a polynomial upper bound on the lengths of outputs on interior inputs in either direction. Such a bound follows from the clocks and the polynomial interior name bound, including any fixed polynomial padding in $n$. Hence all images of interior vertices that are valid tail vertices occur among the tests.

Suppose these tests pass in all components for this input $z$. For each tail $(i,j)$ count the target tail copies through the cutoff sent into the interior by the backward program, minus the source tail copies through the cutoff sent into the interior by the forward program. Call the result $F_{ij}$. Within each component, the sum of these integers is the number of source interior copies minus the number of target interior copies. Indeed all mappings involving an interior endpoint have their reciprocal checked, and interior-to-interior pairs cancel. The excess equals $s$ since one extra left vertex occurs in the interior.

It is impossible for these sums to equal $s$ in all three partitions. Comparing the row sums with the shifted row sums forces all entries in column zero to be equal. That column would then sum to a multiple of $d$. Thus some partition fails.

Crucially, a polynomial-time algorithm on $z$ can compute the numbers $F_{ij}$ using the tail lists alone and a purely syntactic test for outputs claiming to be interior vertices on the correct input with valid tags. On malformed replies use any fixed counting convention. If the local tests pass, this gives exactly the counts just proved. Returning the first failing partition therefore avoids $h(z)$ whenever all tests pass. For fixed programs this is polynomial time regardless of how many interior vertices there are.

Under $\mathsf P\ne\mathsf{PSPACE}$, every pair of programs for these vectors therefore has **infinitely many input lengths** admitting a failed local test. For a given length one can find such a failure, if present, by enumerating all inputs of that length and checking all the indicated tests with the actual component labels.

## 5. Selecting the languages effectively

Enumerate all pairs of finitely supported coefficient lists violating (1) together with every pair of polynomially clocked programs for each, using a fixed computable syntax with explicit clocks. Each task selects the first offending coordinate. Include the task index in all graph names, with the programmed maps acting on these very names. For a fixed task this is a constant overhead. The argument of Section 4 applies with these labels unchanged.

Use one layer for each $n\ge1$, for inputs $z$ of length $n-1$. A word in that layer names its task, coordinate, input and vertex, with fixed padding of length $n^L$ for an integer $L$ chosen below. In the unequal-totals case use the two-vertex graph with the same identifying fields. No graph edge changes layer, input or task. In each layer retain at most one whole component. All other names are excluded. Put the retained left and right names of coordinate $d$ in $A_d$ and $B_d$ respectively. Following any specified port and reporting its reciprocal now gives the p-equipollence of $dA_d$ with $dB_d$. This requires no computation of layer choices. In particular (1) always suffices, by replacing groups of $d$ copies in disjoint tagged unions.

At each successive layer process the first unfinished task. Skip any layer previously reserved for exclusion. Search the layer for a failed local test as in Section 4, subject to the time limit below. If none is found or the allotted search times out, leave this layer empty and carry the task forward. Otherwise let $v$ be a failing tested copy in a component $C$. Use the following rules.

* For an invalid reply, a wrong round trip, or a reply naming another component of this same layer, retain $C$ alone. If the reply is excluded, it is already invalid. If included, a wrong round trip still defeats it.
* For a reply pointing to a later layer, reserve that entire layer for exclusion and retain $C$.
* For a reply pointing to an earlier layer, its membership in the opposite sum is already fixed. If absent, retain $C$. If present and it maps back to $v$, leave the current layer empty instead. The reply now witnesses failure in the reverse direction. If present with a wrong round trip, retain $C$.

These rules are applied to a failure, so a correct round trip within $C$ with valid tags cannot be the case under consideration. In overlapping cases a wrong round trip suffices without any reservation. Mark the task finished. Decisions are permanent, and a task reserves at most one future layer.

For a fixed task, extra padding affects the time for the finite test by a polynomial factor in $n$ whose degree may depend on the task and $L$. Testing every $z$, listing the interiors and checking component labels takes $2^{O(n^c)}$ times such a polynomial, for a **fixed** integer $c\ge1$ independent of the task and $L$. Indeed all exponential loops come from enumerating $z$ and running or enumerating the fixed register program, possibly a fixed number of nested times. Tail enumeration, clocked calls, parsing, and verifying the replies have only polynomial cost for a fixed task. For an earlier layer compare the identifying fields first with the stored records of retained components. Only for a match need we check actual membership in the component, at input parameter at most $n$. This needs just the graph construction and recorded component label. For a later layer no such check is needed.

For each layer allow $2^{n^{c+1}}$ steps for task decoding and the entire tentative search and decision, discarding tentative changes on timeout. Counters and maintenance of the previous records and reservations can be done separately with polynomial overhead in the sum of these budgets. Store only nonempty layers and reservations, using the current layer number for the default empty decisions. If a task stays fixed, previously retained components and reserved layers form a fixed finite list, so the search budget for this task is eventually sufficient.

Assuming the separation, if a first unfinished task persisted forever, there would be only finitely many reserved layers and the search would eventually finish at each unreserved length. Section 4 gives a failure at some such length. Hence every task is met. This proves necessity of (1). Repeated independent coordinates with the same $d$ require just an extra coordinate label, immutable on every edge.

Choose $L$ with $L\epsilon>c+1$. A membership test on a word of length $N$ first checks the syntax and padding and then reproduces decisions only through its layer $n\le N^{1/L}$. Even polynomial overhead on the sum of the budgets gives time $2^{O(N^\epsilon)}$. Testing the final component and parsing the word fit the same bound. This deterministic construction does not require an oracle for the separation.

## 6. The reverse implication

Assertion 2 implies 3 by taking one coordinate. For completeness suppose $\mathsf P=\mathsf{PSPACE}$ and a p-equipollence of $d$ copies is given. View the tagged bijection as a regular bipartite port graph between untagged words. Extend the programs by polynomial clocks and keep only mutually certified port edges in the universe of side-tagged words. Each designated component is unchanged and isolated from outsiders.

With vertex size $2+|v|$ take cutoffs $t_0=2$, $t_{j+1}=t_j^a$ for a fixed integer $a\ge2$ large enough that neighbours never skip a band. At each cutoff, in each designated component of the induced finite graph, leave just its side excess unmatched, as the final segment in length-lexicographic order of the larger side among the newly added vertices. This is feasible inductively. A component from the preceding cutoff of left excess $e>0$ has at least $de$ edges from the left to new right vertices by the port count. Summing for all such old components within a current component gives enough new right vertices, since each receives at most $d$ edges. The reverse holds too. Match the old unmatched lists to initial segments of the opposite new lists in sorted order. Match the residual new lists in order until one is exhausted.

Each vertex is matched in its own band or the next. To compute its partner one tests suffix membership by component counts, and reconstructs the indicated step from the preceding suffixes by counts alone. One never needs earlier pairings. All cutoffs used are at most the initial size to the power $a^2$. Component queries use polynomial space by recursive path halving with polynomial depth on an exponential-size graph of polynomial-length names. Enumeration, counting and selecting by rank take polynomial space as well, with arbitrary defaults on inconsistent input. Output lengths are polynomially bounded, so the class equality puts both partner routines in polynomial time by computing lengths and bits. This rules out 3.

## 7. The implication from splitting

Suppose $\mathsf P=\mathsf{PSPACE}$. Every total polynomial-time injection $f$ on the word universe $U$ has an image containing a p-embedded copy of $U$. To see this, for each $n$ consider the set
$$
 Y_n=\{f(x): |x|=n+2,\ |f(x)|\ge n+1\}.
$$
At most $2^{n+1}-1$ outputs have been lost. Send the $2^n$ words of length $n$ by rank to the first $2^n$ members of $Y_n$ in length-lexicographic order. The sets are disjoint. Listing and counting with recomputation on one length takes polynomial space, and the inverse need only consider $n$ below the given output length. Both directions have polynomial output bounds, so the class equality suffices.

Enumerate all triples $(r_e,g_e,h_e)$ of polynomially clocked maps. In each disjoint cone $1^e0U$, if any word violates $h_e(g_e(r_e(x)))=r_e(x)$ put just one such word into $S$. Otherwise if there is a collision of $r_e$ on the cone put just one member of one such pair into $S$. Put no other words into $S$.

Consider any polynomial-time many-one reduction $r$ of $S$ to a language $B$ and any clocked witnesses $g,h$ to p-equipollence of $B$ with $B'$. On their triple's cone neither violation can occur. A selected round-trip violation would map a positive word outside the round-trip domain, and a collision gives conflicting membership. Thus $D=\{y:h(g(y))=y\}$ contains the whole reduction image of this entirely negative cone. After prefixing inputs by its fixed prefix the injection argument gives a copy with image $R\subseteq D\setminus B$.

The maps $g,h$ are reciprocal on the P sets $D$ and $E=\{y:g(h(y))=y\}$, respectively. Both $R$ and $g(R)$ are in P by the inverse round-trip test. Keep $g$ on $D\setminus R$ and match $R\cup(U\setminus D)$ with $g(R)\cup(U\setminus E)$. These two sets are entirely negative on their respective sides, in P and each contains a copy. Any such P set is p-equipollent to $U$. Pad inputs of its copy injectively with a polynomial-time decodable padding long enough to force strict length increase using the inverse length bound. Embed back by prefixing a bit. Both images are in P, so follow predecessors in the two-sided injection graph to the start of each ray and match alternate edges from there. Length decreases strictly on backward steps, giving polynomial time in both directions.

The extension is a p-isomorphism, a permutation of the entire universe taking $B$ to $B'$ in polynomial time both ways. This single $S$ therefore rules out even one split above it, whereas Conjecture 4.9 requires infinitely many p-isomorphism classes within one p-cardinality above every language. The contrapositive proves the corollary.

