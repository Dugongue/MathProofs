# Testing only the two-element classes

Consider a length-preserving equivalence relation with a polynomial-time complete invariant. On classes with exactly two elements ask for explicit lists with some chance of a common correct entry. Ignore **every other class**, even the singletons. The lists may contain arbitrary errors.

In the nonuniform model this test on one fixed relation suffices for deterministic lexicographic canonization of **all** length-preserving polynomial-time equivalence relations. There are also exact criteria when every class is small. A separate uniform consequence gives witness search under arbitrary joint sampling of instances and certificates. This uses a change of distribution in witness isolation, allowing the search procedure to generate its own examples without knowing a certificate for the requested instance.

## 1. Three exact thresholds

Fix any decision oracle $A$. Use it throughout, including inside verifiers and circuits. Suppress superscripts. The equivalences in Theorem 1 also allow an arbitrary additional oracle for the processors and for the right side of each inclusion. All equivalence relations are on binary strings and length preserving. Invalid descriptions can be separate singletons.

Write $\mathsf{PEq}$ for polynomial-time equivalence tests and $\mathsf{Ker}$ for relations given by equality of polynomial-time binary names. Define $\mathsf{UP}$ and $\mathsf{FewP}$ by polynomial-time verifiers with at most one and at most polynomially many accepting witnesses, respectively, on **every** input. Use a specified polynomial witness length, allowing injective padding. Nonuniform polynomial time means polynomial-size Boolean circuits with oracle gates, denoted on decision problems by $\mathsf P/\mathrm{poly}$.

For a relation $E$, the **pair test** on a class $\{x,y\}$ of two distinct strings requires the lists on $x,y$ to have a common member of $\{x,y\}$ with probability at least $1/p(|x|)$ for some polynomial $p$. Lists are explicit. The two runs can have any coupling respecting their marginals, even a different coupling on each pair. No guarantee on any other class is required. Each processor receives only its own input.

**Theorem 1.** In each row the following three conditions are equivalent.

* Every $\mathsf{Ker}$ relation with the indicated bound admits randomized polynomial-size circuits passing the pair test.
* Every $\mathsf{PEq}$ relation with that bound admits deterministic polynomial-size circuits returning the lexicographically first member of the input class on all inputs.
* The indicated inclusion holds.

| Global bound on class size | Exact criterion |
| --- | --- |
| Two | $\mathsf{UP}\subseteq\mathsf P/\mathrm{poly}$ |
| A polynomial, depending on the relation | $\mathsf{FewP}\subseteq\mathsf P/\mathrm{poly}$ |
| No additional bound | $\mathsf{NP}\subseteq\mathsf P/\mathrm{poly}$ |

In the last row a **single** $\mathsf{Ker}$ relation suffices in the first condition. For this relation the test need only be made on the two-element classes having one member on each side of a public division. It suffices even that in at least one direction the list hits the opposite member with inverse polynomial probability. The direction can depend on the pair.

Thus for the unbounded row the exceptional feature of a tested input is a promise on the size of its own class. Imposing size two globally instead gives the first row. No separation of the criteria is assumed.

**Upper bounds.** Given an input $x$ and prefix $u$, ask whether a string different from $x$ of length $|x|$ extending $u$ is equivalent to $x$. The verifier guesses just that string. Its accepting multiplicity gives precisely the upper bounds needed in the three rows. Use the decision circuits to find the least such other member by prefix search if any, and take the lesser of the result and $x$. The circuits for polynomially many query lengths can all be included at polynomial cost. The resulting canonical forms immediately pass the pair test. $\square$

## 2. A fixed relation with a complete invariant

A record $r$ is a Boolean circuit on a specified number of input bits with explicitly wired oracle gates. Its witnesses are its accepting inputs. A description consists of an ordered pair $(r,s)$, a side and a proposed witness for the corresponding record. Use a common width given by the larger input length, forcing unused bits to zero. Use canonical encodings throughout. A correct description is one proposing a witness. Its name is the pair of records with a fixed tag. Every incorrect description has its own full description as name under a disjoint tag.

This defines the promised fixed relation. Its complete invariant requires one circuit evaluation. All members of any one class have the same length. For a given key with one witness on each side the correct class has precisely two members. There is no need to detect that situation.

For the polynomially bounded row start with any fixed $\mathsf{FewP}$ verifier. Restrict the records to the following syntax. A record gives a verifier instance together with a binary affine system on its witness bits. Witnesses must satisfy both the verifier and the system. The unrestricted case uses the empty system. The number of witnesses stays polynomial on all records and the two sides add their bounds. For the first row do the same with an arbitrary $\mathsf{UP}$ verifier. This time the class sizes are at most two. These constructions do not require recognizing the ambiguity of an arbitrary circuit.

### A small set of records with supplied witnesses

Fix a record length bound $b$ and consider all syntactically valid records through length $b$ having exactly one witness. For each pair of distinct such records use their sorted order as key. A common correct entry requires at least one list to contain the opposite description. Thus for at least one direction the probability of that transfer is inverse polynomial in $b$, uniformly over the pairs. Indeed the two input lengths are equal and bounded by a fixed polynomial in $b$.

Repeat with independent tapes and take unions, using the same collection of tapes on all inputs of each length. If $\eta$ is the guaranteed probability in a good direction, $T$ repetitions miss that direction with probability at most $e^{-T\eta}$. There are at most $2^{2b+2}$ ordered record pairs. Polynomially many tapes therefore have a simultaneous fixing that retains at least one direction on every pair. Include the tapes in advice, along with the circuits for the required input lengths.

Draw an arrow from one record to another if the fixed list obtained from the first record's unique witness contains the second record's unique witness in the opposite description. Include loops. Every pair has at least one direction. Among any $m$ remaining vertices some vertex reaches at least $1+(m-1)/2$ of them by counting arrows. Retain this vertex and remove the vertices reached. Iteration retains at most $b+2$ vertices. Supply these records and their actual witnesses as further advice.

Given any record through length $b$, try it against each supplied vertex, using the supplied witness as input on that side. For identical records copy the witness. Verify each proposed answer on the requested record. On every record with a unique witness this procedure finds it. On a record with no witness it never returns a false certificate. The procedure can be used even on records with many witnesses, without any promise that it succeeds there.

This argument uses the tournament idea of [Recovering counts and polynomial-space answers, §3](../Instant/Lists.md). Here the witnesses can be checked but there is no efficient test postulated for membership in the tournament.

### Isolation

For a set of $M\ge1$ accepting words of length $m$, choose a uniformly random affine map

$$
h(w)=Hw+v\in\mathbb F_2^k
$$

with independent uniform matrix and translation. Values on two distinct words are independent and uniform, by applying each row to the two distinct augmented vectors with final coordinate one. Take

$$
k=\lceil\log_2 M\rceil+1,\qquad 1\le k\le m+1.
$$

The chance of exactly one accepting word satisfying $h(w)=0$ is at least

$$
\frac{M}{2^k}\left(1-\frac{M-1}{2^k}\right)\ge \frac18 .
\tag{1}
$$

Indeed, for each specified word first ask that it survive and then exclude each competitor by a conditional union bound. The events of being the sole survivor are disjoint. This is the affine isolation argument of Valiant and Vazirani.

For an input of length $n$ to a fixed verifier, try all lengths $k$ and $O(n+1)$ independent maps of each length. By (1) and a union bound the maps have a simultaneous fixing isolating some witness on every yes input of length $n$. Use these maps as advice. For arbitrary $\mathsf{NP}$ verifiers build the restricted circuit by unrolling the fixed verifier and imposing the affine condition. For the other two rows use the restricted syntax of §2. All resulting records fit a polynomial bound $b=b(n)$. Apply the preceding procedure and check the answers. This decides the original language, proving Theorem 1. $\square$

### A collapse from the fixed pair test

In particular the fixed test, even nonuniformly, collapses the polynomial hierarchy to symmetric second-level decision when the same oracle is used throughout. Here symmetric means that a polynomial-time predicate $Q(x,u,v)$ has some $u$ winning against all $v$ on yes inputs, and some $v$ defeating all $u$ on no inputs, with polynomial lengths.

Indeed, write a second-level universal problem as $\forall v\,\exists w\,R(x,v,w)$ with a polynomial-time verifier. The inclusion for the unbounded row and prefix search give polynomial-size circuits finding a witness on every satisfiable input $(x,v)$ of the relevant length. In the symmetric game, $u$ is a description of such a circuit with $x$ fixed. The test on $v$ verifies its output, rejecting malformed proposals. On no inputs a single bad $v$ defeats every circuit. This gives the symmetric characterization of the universal second level. Symmetric decision is closed under complement by exchanging players and is contained in both second levels, so they coincide. Further alternating blocks collapse by induction, rewriting the inner second-level formula with the quantifier first that merges with its preceding block. This is the circuit-witness argument for the Karp–Lipton collapse.

## 3. Equal-length preparations and approximate answers

The fixed relation has a realization on three-coordinate inputs using [Three numbers at one unknown instant, Theorem 1](../Instant/Three.md). For every invariant name $j$ use a separate block of four coordinates and let $v_j$ be the copy there of

$$
(1/\sqrt{2},0,1/2,1/2).
$$

Prepare $v_j$ with an independent uniform sign. This is one column of the orthogonal matrix in [Three coordinates, §6](../Instant/Rank.md), up to the ordering of the coordinates. The second moment is the rank-one projection $v_jv_j^*$. Distinct names give orthogonal projections. The cited theorem gives a single linear family of horizontal data for unforced incompressible Navier–Stokes flow on $\mathbb R^3$ with identical radial energy spectra on the unit sphere. Any three distinct nonnegative derivative orders of the mean vertical velocity at the origin at one unknown positive time, supplied as a multiset without order labels, identify the second moment and time. Use a menu containing the blocks for all binary names so the family is independent of the oracle.

Equality of recovered moments is exactly the relation on descriptions. The output must refer to an original description when a representative is requested. Giving the block name itself is the easier complete-invariant task. All complexity statements concern finite descriptions.

For an approximate version take orthogonal axes $e_x$ indexed by input descriptions, in an answer space distinct from the four-coordinate preparation blocks. On a tested pair $C=\{x,y\}$ write $P_C$ for the projection onto the span of its two axes. Allow any explicitly supported unit vector $Y_x$ as output, with rational or real algebraic coefficients. Fix rational $f,g\in[0,1]$. Require on tested pairs

$$
\mathbb E\|P_C Y_x\|^2,\ \mathbb E\|P_C Y_y\|^2\ge f,
\qquad
\mathbb E|\langle Y_x,Y_y\rangle|\ge g.
$$

**Corollary 2.** In all three rows of Theorem 1 the exact boundary for these tests is $f+g=1$. At or below it deterministic polynomial time always suffices. Above it, requiring randomized polynomial-size solutions for all indicated $\mathsf{Ker}$ relations is equivalent to the corresponding inclusion. Again the single relation suffices for the last row.

**Proof.** Use a spare axis $e_*$ and output $\sqrt f\,e_x+\sqrt{1-f}\,e_*$ for the unconditional region. Under the inclusion, output the axis of the canonical form. Conversely decompose the inner product into the two axes and their joint orthogonal complement. The complementary term has expected absolute value at most $1-f$ by Cauchy–Schwarz. The remaining terms are bounded by the indicators of opposite-axis support. Thus

$$
\Pr(e_y\text{ is reported on }x)+
\Pr(e_x\text{ is reported on }y)\ge f+g-1.
$$

The explicit supports give the directional lists in §2. This also works under arbitrary coupling and with any inverse polynomial excess. $\square$

## 4. Uniform search without supplied examples

We now assume a **uniform** randomized polynomial-time processor for the fixed relation of §2. Only the one-direction guarantee on keys with one witness per side is needed.

**Theorem 3.** Let a polynomial-time sampler on a public parameter $z$ output a pair $(x,w)$ satisfying a polynomial-time relation $V(z,x,w)$. Given $z$ and just the sampled $x$, one can find some valid $w'$ with failure probability at most $\epsilon$ in uniform randomized time polynomial in $|z|+1/\epsilon$. Here $\epsilon=1/l$ with an arbitrary integer $l\ge2$. The probability is over the sampler and the procedure. The guarantee holds separately for every $z$, allowing arbitrary dependence of the law on $z$. There are no false certificates.

The sampler and verifier may use $A$. No independent example or advice has to be supplied to the procedure. The same conclusion holds under the uniform vector guarantee of §3 with any inverse polynomial excess on these pairs.

**Proof.** For fixed $z$ use a common tape length $m$ for the sampler, filling unused bits arbitrarily. Let $X(u)$ denote its first output on tape $u$. For each possible $x$ put

$$
D(x)=\Pr(X(u)=x),\qquad M_x=2^m D(x).
$$

A tape giving $x$ also supplies a valid certificate. Conditional on $x$, that tape is uniform among $M_x$ possibilities, regardless of the distribution of the printed certificate.

Take a power of two $J$ with $m+1\le J<2(m+1)$. Records now test

$$
X(u)=x,\qquad Hu+v=0
\tag{2}
$$

with $k$ rows in the affine condition, $1\le k\le J$. Use the same uniform encoding on all occasions, with constants wired in. The construction uses the following two ways to obtain parameters.

* For a source, sample a tape $u$ and its output $x$, uniform $k$ in the indicated range and a uniform matrix $H$. Set $v=Hu$. This gives a record and a known witness. Call the law of the parameters $\mu$.
* For a target with the requested $x$, choose $k,H$ as before and choose $v$ uniformly and independently. Write $\nu$ for the resulting law when $x$ has distribution $D$.

On parameters with just one witness, the probability ratio is exact,

$$
\frac{\nu(x,k,H,v)}{\mu(x,k,H,v)}
=\frac{M_x}{2^k}.
\tag{3}
$$

Indeed, conditional on $x,k,H$ in the source experiment, just one of the $M_x$ tapes produces that $v$. The extra affine condition lets the source come with a known witness while the target requires no knowledge of a tape.

Call parameters favorable when they have one witness and $k=\lceil\log_2 M_x\rceil+1$. On this event $\nu\le\mu$ pointwise. For every possible $x$, (1) gives conditional target probability at least $1/(8J)$ of favorable parameters. Neither favorability nor uniqueness will be tested.

Use fresh random tapes to obtain the simultaneous directions of §2, with failure probability at most $\epsilon/4$ by increasing the repetition count, now without fixing any advice. Conditional on good tapes draw $R$ independent sources. For a target record run the fixed lists from each source with its supplied witness. Also allow direct copying on identical records. Always verify the proposed tapes by (2). For the proof call a unique target missed if none of the **unique** sources reaches it. Nonunique sources need never be recognized in the procedure.

For another independent source draw, the probability that it is unique and missed is at most $1/(R+1)$. Among the $R+1$ positions at most one unique record can be unreached from the other unique positions, by the tournament property. This exchangeability estimate includes the possibility that the great majority of draws are nonunique. By (3) the expected $\nu$-mass of favorable missed targets is at most $1/(R+1)$.

Consequently the expected $D$-mass of inputs $x$ on which the conditional probability of a favorable missed target exceeds $1/(16J)$ is at most $16J/(R+1)$. Outside that set, fresh independent target trials for the given $x$ each succeed with probability at least $1/(16J)$, conditional on the entire source table and processor tapes. Take $R\ge64J/\epsilon$ and at least $16J\log(4/\epsilon)$ trials. The bad tapes, exceptional inputs and trial failures together cost at most $\epsilon$. Run the sampler on a verified tape and return its certificate. All requested circuits and list constructions have polynomial length, and the work has the stated bound. $\square$

Theorems 1 and 3 have different quantifiers. The first gives worst-case circuits. The second gives a uniform procedure for distributions generated jointly with certificates. Its sampler assumption is not implied by an arbitrary sampler of yes instances alone.

## 5. Sharp size bounds on genuine two-element classes

Here are two quantitative examples. In one the oracle has independent fair bits. In the other every class has size at most two for every draw of the oracle. For both, the invariant and the processor use the **same** decision oracle, with no count or name gates.

Set $K=2^n$, choose $b=64n$ or $b=n^2$, and put $N=2^b$. For each $x\in\{0,1\}^n$ and side $i$ take $N$ blocks of $b$ oracle bits indexed by $w\in\{0,1\}^b$. Use distinct addresses, for example the concatenation of $1^n0x$, $i$, $w$ and a fixed-width binary bit position. A witness $w$ has every bit of its block equal to one. A label is $(x,i,w)$ with this fixed layout and an unambiguous length prefix. On success its name is $x$ tagged as correct, and on failure the full label tagged as incorrect. The invariant is computable in polynomial time. A good row has exactly one witness on each side. It gives one two-element class.

* In the independent model all oracle bits are independent fair bits.
* In the second model each side of each row independently has the preceding law conditioned to have exactly one witness. Unused bits can be filled independently.

Use standard bounded fan-in Boolean circuits with oracle gates, charging size for gates, wires, inputs, random positions and output positions. The processor may be selected after seeing the oracle. Score on the uniform distribution over good rows, using the two correct inputs separately.

**Theorem 4.** In either model, almost surely for every sufficiently large $n$ and all $n\le s\le bK/n$, every randomized circuit of size at most $s$ has probability of common correct list membership at most

$$
O\!\left(\frac{sn}{bK}\right).
\tag{4}
$$

The bound holds for arbitrary couplings. It is sharp up to constants for every fixed range $2^{\delta n}\le s\le bK/n$, $0<\delta<1$. Perfect agreement costs $\Theta(bK/n)$ there in the sense that this is the minimum size for agreement on all good rows. Almost surely the independent model has only polynomial-size classes on its full domain. The second model has only singletons and pairs.

**Proof.** In the independent model the chance of a unique witness on one side is $(1-1/N)^{N-1}\ge e^{-1}$. Rows are independent, so by the variance bound the probability of fewer than $e^{-2}K/2$ good rows is $O(1/K)$. Also the probability that there are at least $n$ witnesses on any specified side is at most $\binom Nn N^{-n}\le1/n!$. A union bound over $2K$ sides and summation over $n$ prove the assertions on abundance and class sizes. In the second model all rows are good.

Condition on the set of good rows. Fix a circuit and one input side. For each good row $x$, let $h_x$ be the probability given the oracle that the list on the true input contains the opposite endpoint. For a subset $T$ of $k$ good rows, evaluate once on each row with independent coins. Fix all blocks outside the $k$ opposite sides. This fixes the inputs. The remaining sides each have the independent law conditioned to have exactly one witness, even in the first model.

On each remaining side first draw an independent array of blocks each conditioned to differ from the all-ones block. Replace the block at one independent uniform address by all ones. This has exactly the required law. Fix the initial arrays and the circuit tapes. Each oracle query in the batch requires at most one test of whether one of the $k$ unknown addresses equals a specified word. The same is true of checking a proposed opposite entry. Thus hitting all $k$ addresses can be tested with at most $2ks$ adaptive equality queries.

Skip known answers, including queries to any address already identified. A successful path has exactly $k$ affirmative tests, one on each unknown, since an actual hit is checked. Even if all but one possibility have been excluded, retain an explicit equality test for the last possibility. Pad shorter paths with negative answers. The positions of the $k$ affirmative tests determine the path and hence all $k$ addresses. Averaging over the fixed choices gives

$$
\mathbb E\prod_{x\in T}h_x
\le \binom{2ks}{k} N^{-k}
\le (2es/N)^k .
$$

The expectation is conditional on the set of good rows. With $t=b(\log 2)/2$, convexity on $[0,1]$ and expansion of the product give, summing only over good rows,

$$
\mathbb E\exp(t\textstyle\sum_x h_x)
\le \big(1+(2es/N)(e^t-1)\big)^K\le2
$$

eventually, since $s\le bK/n$. The probability of $\sum h_x>a sn/b$ is at most $2^{1-asn/2}$. The bound is uniform in the conditioned set. At most $2^{O(s\log(2s))}=2^{O(sn)}$ circuits occur through size $s$ by listing ordered wires and gates. Take $a$ sufficiently large and sum over circuits, both sides, sizes and lengths. Almost surely all sufficiently large lengths satisfy the resulting bound. Add the marginal hit bounds and divide by the number of good rows to get (4).

For the matching construction take a block of $q$ rows with common prefix, where $q$ is a power of two comparable to a sufficiently small constant times $sn/b$. Some such block captures at least a fraction $q/K$ of the good rows by averaging over the partition. Store its side-one witnesses with a validity flag for good rows. On these rows return the correct side-one endpoint on a correct input, otherwise return the input. This always gives an equivalent description. The table costs $O(bq/\log q)$ gates and wires by [the elementary table construction, §6](../UnlabelledSampling/Circuits.md). Since $\log q=\Theta_\delta(n)$ the size fits $s$, including polynomial-size parsing and verification. Storing every row gives the perfect bound. $\square$

These are relativized lower bounds. In the independent model the score is conditional on two-element classes with one witness on each side. Neither model assumes that a uniform draw among all strings frequently gives a nonsingleton.
