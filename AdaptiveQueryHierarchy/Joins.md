# Simultaneously prescribing collapse and incomparability on oracle grids

Fix $d\ge1$ and number $\mathbb N^d$ by natural numbers using any standard computable tuple coding. For a sequence of binary oracles $O_j$, let $A_a$ be the tagged union at the indices belonging to the box below $a\in(\mathbb N\cup\{\infty\})^d$. Encode port $j$ by $1^j0$ followed by the raw query. Query tapes count toward space and each query string must be written afresh, with one tape symbol per step.

**Theorem.** For any $\Sigma^0_2$ set $C$ of grid points one uniformly recursive sequence of oracles realizes all of the following simultaneously.

* At $a\in C$, P, PH, PP and PSPACE coincide relative to $A_a$.
* At $a\notin C$, relative to $A_a$, PH and PP are incomparable. One unary language in deterministic linear space lies outside both. In fact no fair-coin machine deciding it by strict majority can run in worst-case time $o(n2^n)$.
* Three fixed unary tests witness these conclusions at **every** point outside $C$. They do not take the grid point as input.

The possible equality regions for P and PSPACE, for PH and PP, and even the inclusion regions for either orientation of PH versus PP, are thus simultaneously universal for prescribed $\Sigma^0_2$ data. Only the P versus PSPACE equality assertion here has a matching necessity claim. For recursive oracles it is $\Sigma^0_2$ by guessing a polynomially clocked program deciding bounded-space acceptance and testing agreement on all inputs.

We use a single marked port per diagonal stage. This suffices even for boxes with infinite coordinates. The key is that a finite union of proper lower boxes cannot cover a given box.

## Three tests

On $1^n$ view an array of $2^n$ bits as accessible. Its entry at $x$ is the OR over $j\le n$ of oracle answers at port $j$ with raw string $0x$. Unavailable ports return zero. Reject nonunary inputs.

1. Parity of the array is decidable in deterministic linear space by enumeration.
2. Strict majority of the array belongs to PP by sampling one uniform address.
3. Use a fixed-depth alternating AND/OR tree evaluator. Choose a fixed depth $D$ as specified below and let $b=\lfloor n/(D+1)\rfloor$. Take a complete tree with $D$ internal levels and fan-in $2^b$, alternating from OR. Each leaf is labelled by a constant or a signed address into a data block of $2^b$ bits. Store data followed by the labels in leaf order, each label using $b+2$ bits with two tag bits distinguishing the four forms. Ignore leftover bits and reject for lengths too small to fit. The layout fits eventually since $(b+2)2^{Db}+2^b\le 2^n$ for large $n$. Polynomial time indices suffice to read one label and its selected data bit. Quantifying the branch at each level places this test in PH.

For sufficiently large constant $D$, by fixing labels the third test can represent functions of threshold degree at least $2^{\Omega(n)}$ on the data bits for all sufficiently large $n$. Indeed the [Sherstov–Wu threshold degree theorem](https://arxiv.org/abs/1901.00988) supplies polynomial-size constant-depth circuits on $m$ variables with threshold degree at least $m^{1/2}$ for large $m$ (any fixed positive exponent would suffice). Push negations to leaves, unfold shared subcircuits, insert unary gates for a common alternating depth and pad fan-ins by repeating children. Choose $m=\lfloor 2^{\delta b}\rfloor$ for sufficiently small fixed $\delta>0$ to fit each fan-in. Unused data can be set to zero. No uniform circuit construction is required because all label arrays can be searched.

## Stages

Enumerate all grid points as $a_i$ and write membership in $C$ as $\exists w\,\forall v\,R(i,w,v)$ with computable $R$. Write $S_i$ for the available ports. At each raw length $m$, in addition to the free strings $0x$ there are code strings $1\langle j,y\rangle$ using a self-delimiting index. When enabled, the XOR of their answers over ports $S_j\cap[0,m]$ gives bounded-space acceptance $U^{A_{a_j}}(y)$, provided this participant set is nonempty. Assign the bit to one participant, setting every other copy to zero. Use deterministic oracle program acceptance within a unary space cap encoded in $y$, rejecting malformed programs, overflow and looping configurations. The configuration count has polynomial bit length, so this is PSPACE-complete relative to the indicated oracle by direct unary padding. Every query has total length at most $|y|$, hence strictly smaller raw length than $m$. Disabled codes and unused entries are zero.

Dovetail over $i\le t$. Emit one event $(i,t)$ if and when, for every $w\le t$, a refutation of $R(i,w,\cdot)$ is found. Each negative index has infinitely many events, each positive index finitely many, and only finitely many events globally have bounded $t$. Process events fairly. Advance at least one raw length per scheduler round even without events. Ordinary lengths have zero free tables and enable codes through the round number, using the least participant if available.

An event for $i$ tackles the next requirement in its list. These comprise all deterministic polynomial-time predicates with fixed polynomially bounded quantifier prefixes (PH machines), tested against each of tests 1 and 2, and all polynomially clocked strict-majority machines against test 3. Also include every fair-coin program against test 1, clocked at $\lfloor n2^n/2\rfloor$, with timeouts rejecting. Repeat each requirement infinitely often.

Choose a single port $q$ in $S_i$ outside all proper subboxes $S_j\subsetneq S_i$ for $j\le t$. Take coordinatewise maxima of one witness per proper subbox and the origin. For every $j\le t$ with $S_j$ not contained in $S_i$, choose a port in $S_j\setminus S_i$. Take a fresh $n$ larger than all past lengths and all chosen port numbers. Fill ordinary lengths through $n$. Reserve the interval from raw length $n+1$ through at least the maximum possible query length of the requirement on $1^n$, extending to include $n+1$.

Vary all $2^n$ free entries $0x$ at port $q$, setting all other free entries in the interval to zero. Enable codes only for $j\le t$ other than $i$. For incomparable or larger boxes assign the code to the chosen outside port. For proper subboxes use the least participant if available. Thus every visible answer except the varied entries is independent of their contents. Indeed, by induction on raw length, a proper subbox computation reads only shorter answers inside $S_i$ excluding the marked port. The other enabled codes have their only potentially varying answer outside $S_i$.

## Finding an error

A strict-majority machine making at most $h$ free queries per path computes a threshold of a real polynomial of degree at most $h$ in the varied entries. For fixed coins expand each accepting path as a product of queried literals. Average over coin strings padded to the clock bound. Subtract one half and a sufficiently small positive dyadic number to make ties strictly negative without changing any other sign. This proof has no lower bound requirement on the majority gap. For test 3 the polynomial clock contradicts the exponential threshold degree at large $n$. For test 1 the longer clock still allows fewer than $2^n$ free queries because each costs at least $n+1$ steps. A polynomial of lower degree cannot sign-represent parity. On the uniform cube its product with the parity sign has mean zero by cancellation in a missing coordinate of each monomial, whereas strict sign agreement gives positive mean.

For a fixed PH machine, unroll its quantifiers as AND and OR gates and each final deterministic polynomial-time computation as an OR of accepting transcript conjunctions, treating the constant oracle answers as hardwired. The resulting fixed-depth circuit has size $2^{\mathrm{poly}(n)}$. It cannot compute parity on $N=2^n$ bits for large $n$ by the [Yao–Håstad parity bound and its oracle application](https://pages.cs.wisc.edu/~jyc/02-810notes/lecture15.pdf), which requires size $\exp(N^{\Omega(1)})$ at each fixed depth. Nor can it compute strict majority. By padding $N/2$ variable inputs with constants one obtains every nontrivial threshold on those inputs, and by combining consecutive thresholds and taking an OR one gets parity with constant additional depth and polynomial overhead in $N$.

Hence search over increasing $n$ and finite bit tables until an error occurs. Trial completions are evaluated by descending raw length, with all coin strings and quantifiers bounded. Commit only the successful trial. Every event terminates and the sequence is uniformly recursive, since only finitely many raw entries per length are potentially nonzero. Later choices cannot alter the attacked computation. Infinite repetition covers time bounds effective only eventually.

At positive indices the corresponding code is enabled at all sufficiently large raw lengths and eventually has a participant. Read all ports through $m$ and XOR the answers, hardwiring finitely many short exceptions. This puts universal bounded-space acceptance in relative P there, so the usual inclusions give all collapses. At negative indices the attacks give all asserted separations.

The construction combines classical oracle diagonalization and circuit lower bounds with simultaneous scheduling. For comparison see [Živný on joins of oracles](https://www.cs.ox.ac.uk/standa.zivny/publications/z09ipl-preprint.pdf). It uses no efficient realization of the recursive oracle sequence and gives no unrelativized separation.

