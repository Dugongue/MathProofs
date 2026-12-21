# One missing query prevents correct prediction on any infinite domain

For a partial decision procedure call an answer sound if it agrees with the target. We require soundness wherever the procedure gives an answer, with no obligation to halt elsewhere. The construction below forces eventual failure of every cheap sound procedure **on every input**, allowing the length threshold to depend on the procedure. It gives up arbitrary advice and uses parallel parity completeness.

## 1. The theorem

Fix an integer $d\ge 1$. Set $s(n)=n^d$ and on the length band $l\le n<2l$, $l$ a power of two, put $q(n)=l^d$. Use $q(0)=1$.

There are two languages $A,B$ in deterministic space $O(n^d)$, both PSPACE-complete under deterministic logspace nonadaptive parity reductions, with the following properties.

* $A(x)$ is the parity of $q(n)+1$ answers of $B$ on explicitly generated words of length $n+O_d(\log(n+2))$.
* Consider any fixed deterministic oracle program with at most $s(n)$ work bits and $q(n)$ queries on the actual paths where it predicts. Give it read-only input, a write-only query stream and no advice. Time and query lengths have no separate bound. If its predictions are sound, it predicts on only finitely many inputs. In fact, discard runs exceeding either budget, leaving the other runs unchanged. If infinitely many predictions remain, infinitely many of them are wrong.
* The conclusion extends to every fixed family of transcript probes described below. It also holds simultaneously for any prescribed finite collection of uniform $O(s)$-space probe evaluators, installed before constructing $A,B$.

In particular the lower query threshold has order $n^d$, including a linear threshold in linear space. The upper reduction uses logarithmic work space. We use standard fixed-alphabet tape conventions, with a fixed universal interpreter for bounded descriptions. For each fixed machine count binary work cells with a fixed number of tapes. An explicit universal representation can encode all these machines in $O(s)$ bits by storing binary tape contents, lengths, states and head positions separately. Read-only input heads are bounded by endmarkers. The output stream gives no access to its position.

The relevant classical theme is bi-immunity, or exclusion of infinite easy subsets on either side of a language. Compare [Almost every set in exponential time is P-bi-immune](https://www.sciencedirect.com/science/article/pii/030439759400023C). Here the easy subsets can query a second complete language that jointly encodes the answer. Ordinary unrelativized P-bi-immunity is not claimed.

## 2. Transcript probes and encoding

A test, given $x$ and a proposed answer string $\sigma$ with $|\sigma|\le q(n)$, either discards it or specifies a predicted bit and exactly $|\sigma|$ query strings. A uniform procedure supplies the flag and bit, query lengths, and addressed query bits, with a fixed bound $C s(n)$ on workspace and length fields of at most $C s(n)$ bits for positive lengths. Test indices under consideration at band $l$ have binary length $O(\log(l+2))$. Probe descriptions are interpreted with bounded workspace and cycle timeout by configuration counting. Define all responses by the resulting lengths and addressed bits, with fixed defaults on probe failure. The probes themselves make no oracle calls. A transcript is realized if the indicated query answers are exactly $\sigma$. An error means a realized transcript predicting incorrectly. Multiple realized transcripts are permitted.

For ordinary machines simulate on stipulated replies, retaining only halting predictions with exactly the stipulated number of calls and respecting both budgets. Between replies one can ignore the stream for cycle detection. The program, work configuration, bounded input position and reply pointer have only $2^{O(s)}$ possible configurations. Repetition prevents halting, so lengths and positions fit $O(s)$ bits. Addressed bits can be recovered by replay. For a uniform cap on interpreting arbitrary programs one can restrict to at most $\log_2(n+2)$ tapes, which eventually covers every fixed machine, and at most $s$ total binary cells. Storing all head indices then costs $O(\log^2(n+2))$. Every retained true prediction is represented. A realized transcript must follow the actual run by induction on calls. All statements about infinitely many errors for machines therefore follow from the test version, including when overruns or divergence occur on hypothetical branches.

Let $U$ be a fixed PSPACE-complete language in linear space, for instance deterministic acceptance within a unary cap for binary work tapes, rejecting overflow and detecting loops by a linear-bit configuration counter. A fixed polynomial-space decider reduces by appending its unary polynomial cap. Require the bit equations

$$
 A(0z)\oplus A(1z)=U(z),\qquad
 \bigoplus_{i=0}^{q(|x|)} B(i,x)=A(x).
$$

Use a unique self-delimiting binary tag followed by the raw tail. Invalid encodings return zero. Set the empty source bit and its query group to zero. These equations imply both completeness statements by composition. The second equation at any tail can be completed freely to either prescribed parity if even one position remains open.

## 3. One pending transcript

Give each test infinitely many priority indices by an effective pairing with the natural numbers. Smaller indices take priority. Use, for example, a fixed syntactic enumeration by binary codes so the test description for index $i$ has length $O(\log(i+2))$. A served index is retired unless injured. Process the bands in increasing order, permanently assigning source bits and query groups by **tail length**, regardless of encoded word length. Initially no index has acted.

At the start of a band at most one earlier action is pending. It has prescribed some individual query answers with tails not yet processed. Its index is temporarily retired. All other retired indices are permanently satisfied. No answer at an earlier tail may ever change.

If an action of index $p$ is pending, consider only unretired indices $i<p$. Otherwise consider all unretired indices. In both cases restrict to $i\le l$. For each candidate search all inputs of this band and all proposed transcripts for one which passes its test and

1. has consistent answers at repeated words and zero answers on invalid encodings,
2. agrees with all answers at earlier tails.

Ignore any pending prescriptions on current and later tails for this search. Choose the least eligible index with such a transcript and the first witness in fixed finite search order.

If an index wins, cancel any former pending action and return its index to unretired status. The new action requires the selected source bit to be the opposite of the prediction. Set its paired bit by the first equation. For every other pair in this band use the default orientation $A(0z)=0$. Prescribe the proposed answers at every queried current or later tail. There are at most $l^d$ such queries and every such tail has at least $l^d+1$ positions. Consequently no group is completely prescribed, even at the selected input and its mate. Retire the winning index.

If no candidate wins, use the default orientation for all source pairs and keep any existing pending prescriptions. In either case finalize all current query groups by respecting the active prescriptions, setting unused positions to zero except for the first unused position, which fixes parity. Carry the active action forward only if a prescribed tail remains in a later band. Otherwise its index is now permanently satisfied. In particular a stream of lower-priority requests cannot postpone a higher-priority action forever.

## 4. Why a sound infinite domain is impossible

Each index acts only finitely often. Indeed each return from retirement requires a higher-priority action, and induction on the index proves the assertion. A pending action not canceled finishes after finitely many bands since its list of prescribed strings is finite.

Suppose a test has realized predictions at infinitely many inputs. Fix one of its priority indices. Past the last higher-priority action and the expiration of any higher-priority pending transcript, this index, if still unretired, must win at some band. The final realized transcript at any sufficiently late witnessing input is a candidate because its earlier tails were permanently assigned, and pending future prescriptions of lower priority do not constrain this search. A higher-priority winner is excluded by the chosen stage. Thus each copy eventually obtains a permanent error. Distinct successful actions have their source inputs in distinct bands. This gives infinitely many errors, as claimed.

## 5. Uniform space bound

Retain a log with at most one winning record per band, containing its index, selected input, prediction and transcript. Record also which action governs the finalization of that band. At band $l$ this takes $O(l^d)$ bits including all prior logs, since the starts grow geometrically. A retirement bitmap through index $l$ and a pending index fit in this space. No table of assigned answers is stored.

To evaluate an earlier query, parse its tag and find its tail length. For a tail shorter than $l$ the entire tail fits in $O(l)$ bits. Obtain its source bit from the selected pair record or the default and the linear-space computation of $U$. Recover the governing prescriptions by replaying the recorded probe descriptions on their recorded input and stipulated replies. These probes never evaluate $B$, so no earlier construction is recursively invoked. Scan tags and prescriptions to find the first free position and the parity correction. Loops over positions and tags reuse counters.

While searching a new band, compare arbitrarily long query strings by lengths and addressed bits. Determine validity and whether a future tail exists by parsing the prefix and comparing binary lengths. A valid index has only $O_d(s)$ bits even for the longest possible tail, since it is at most a fixed power of that length. Use a canonical prefix such as a unary length of the index in bits, a delimiter and the binary index. Checking the budget from the leading bit of the tail length takes $O_d(s)$ space. No search stores an entire list of long words. Enumerating all transcripts needs just $l^d$ bits plus counters.

Replaying through the band of the requested tail computes either language within the claimed space. The construction is uniform for any fixed combined probe evaluator. In particular, if the evaluator includes extra tests that may use a larger constant times $s$, the resulting space constant for the two languages changes. There is no universal enumeration with a single space constant covering arbitrarily large multiples.

## 6. Consequences without queries

Install, in addition to the ordinary oracle machines, a fixed universal deterministic simulator capped at $s$ work bits as a zero-query test. Every fixed deterministic $o(s)$-space algorithm is covered eventually. For the resulting source, every decider computing it correctly must exceed this small-space budget on all but finitely many inputs in the stated universal convention. Indeed, truncate at the cap and abstain upon overflow. An infinite retained domain would give infinitely many errors. In particular no infinite subset of either side can be decided in $o(s)$ space.

Neither an arbitrary advice word per length nor a many-one completeness theorem is implicit here. A single advice bit could name the correct answer on one fixed input per length. The gap theorem concerns uniform procedures and parallel parity completeness. It does not by itself bound the work space of all polynomial-time reductions.

