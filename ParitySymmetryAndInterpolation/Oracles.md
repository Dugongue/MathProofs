# Four oracle models for separation and SAT-oracle hardness

For a binary oracle $O$, consider two predicates.

* $I(O)$ means every disjoint pair of $\mathsf{NP}^O$ languages is separated by a language in $\mathsf P^O$.
* $H(O)$ means some language in $\mathsf E^O$ needs circuits of size at least $2^{\epsilon m}$ on $m$ bits for every sufficiently large $m$, for some $\epsilon>0$, with access to $\mathrm{SAT}^O$.

Here $\mathrm{SAT}^O$ is satisfiability of explicitly described Boolean circuits with $O$ gates. Charge the full list of query wires to size. Allow ordinary $O$ gates in the outer circuit as well. Such a gate can also be simulated with polynomial overhead by a satisfiability query with a constant-input oracle circuit. A size-$s$ circuit only depends on the oracle through length $s$, since even the circuits described in satisfiability queries have all their input wires explicitly listed. Malformed queries are rejected.

**Theorem.** All four pairs of truth values of $I(O),H(O)$ occur. Moreover, given any integer function $b(n)\ge1$ tending to infinity, the joint positive case can be realized with a tally language outside $\mathsf P^O$ accepted by a nondeterministic polynomial-time oracle machine with at most $\min(b(n),\lfloor\log_2 n\rfloor)$ accepting branches at each length $n\ge 2$.

In particular the joint positive case can have $\mathsf{P}^O\ne\mathsf{FewP}^O$ even though it has $\mathsf{P}^O=\mathsf{UP}^O$. At any fixed constant ambiguity bound the latter equality suffices for a deterministic simulation. If the bound is $k$, the predicate that there are $k$ distinct accepting witnesses is unambiguous by guessing them in increasing order. Decide that predicate, reject those inputs in the original verifier and proceed with bound $k-1$. The original language is the union of the successive positive cases.

The theorem concerns the complexity translation of [ordered interpolation](Interpolation.md). It makes no choice of an oracle syntax for finite-model logic and settles neither assertion in the ordinary model. The finite-extension method for disjoint pairs has precedents in the work of Homer and Selman and [Fortnow and Rogers](https://lance.fortnow.com/papers/files/sep.pdf). We give the constructions because the simultaneous hardness and ambiguity requirements need additional bookkeeping.

## A decision tree fact

Call the two sides 1 and 0. Suppose on a domain of binary strings every positive instance on side $i$ realizes a partial assignment from a specified family $\mathcal C_i$, with at most $C$ coordinates per assignment. Suppose every member of $\mathcal C_1$ conflicts with every member of $\mathcal C_0$ on a common coordinate.

Maintain the answers already read. If there is no consistent member of $\mathcal C_1$, output 0. Otherwise choose the first consistent member in a fixed order and read all its coordinates. If all answers match, output 1. Repeat for at most $C+1$ trials. If all these trials fail, **output 1**.

On side 1 a true certificate always remains consistent. On side 0 fix a true certificate. Every trial encounters a conflict with it on a fresh coordinate, since the candidate agrees with all earlier answers. There can be at most $C$ such trials. This proves separation with at most $C(C+1)$ bit queries. No bound on the work of finding candidates is needed for a decision tree.

## Realizing both predicates

### Free sets and the three types of oracle words

Use the increasing lengths $16,2^{16},2^{2^{16}},\ldots$, each the power of two with exponent the preceding length. At such a length $n$, choose freely a set $A_n$ of words beginning with 00, of size at most

$$
a(n)=\min\{b(n),\lfloor\log_2 n\rfloor\}.
$$

At other lengths this part is empty. The bits beginning with 01 will store separator answers. Those beginning with 10 will store hard truth tables. Unused words have value zero.

Define a family of oracles $O_A$ simultaneously for all free choices $A$, in increasing order of word length. The answers through length $L$ will depend only on the free sets through $L$. The hard tables will be identical across the entire family. We next give the two rules and verify the induction.

### The hard tables

At length $2^m+2$, allocate the words $10\,x\,0^{2^m-m}$ to the bits of a table on $m$ inputs, for $|x|=m$. Set $s=\lfloor2^{m/4}\rfloor$. For all sufficiently large $m$ we can choose a single table missing from the outputs of **all** size-$\le s$ circuits over **all** free prefixes through length $s$.

Indeed there are at most $2^{O(s^3)}$ prefixes even if we allow up to $j$ words at every length $j\le s$. Encode each such list with padding in $O(j^2)$ bits. Each prefix determines every oracle answer needed by the circuits by the induction hypothesis, since $s<2^m+2$. Circuit descriptions take $O((s+m)^2\log(s+m))$ bits even with a generous encoding. The total number of possible tables is at most $2^{o(2^m)}$, strictly smaller than $2^{2^m}$. Choose the lexicographically first missing table, and use zeros where the counting bound does not yet apply.

This rule only refers to shorter lengths and gives a fixed table independent of the eventual free sets. A single query of exponential length reads the bit at $x$ in $\mathsf E^{O_A}$. Hence $H(O_A)$ holds throughout the family.

### Separator bits with a query bound

Enumerate all pairs of clocked nondeterministic polynomial-time oracle machines, with a common polynomial time bound $q\ge2$ for the pair on input $x$. Include the input and machine description lengths in the bound. For each pair and $x$ assign a distinct, canonically padded word beginning with 01 of length $L\ge (2q)^8$, polynomial in $|x|+1$ for that fixed pair. Use a self-delimiting pair index and input followed by padding. Both machines use only shorter oracle words.

For $L\ge16$ let $n$ be the largest free length at most $L$. Hold all earlier free sets fixed and vary $B=A_n$ over sets of size at most $a(n)$. Define

$$
h(L,n)=\left\lfloor\frac{a(n)\log_2 n}{2\log_2 L}\right\rfloor .
$$

Call a set light for $L$ if its size is at most $h(L,n)$. We prove simultaneously that the answer at **every** word of length $L$, as a function of light $B$, has a fixed decision tree of depth at most $L^2$ querying membership bits of $B$. For free words this uses at most one query, and for hard tables and unused words it uses none. Below length 16 there is no free choice and we can set all separator bits to zero.

For a designated separator word evaluate the two machines conceptually over all allowed $B$, using the already defined shorter answers. If both accept for some common $B$, set this bit to zero for all $B$. Otherwise the two sides are disjoint for this variation. On a set heavier than $h=h(L,n)$ give the exact acceptance bit of machine 1. On light sets use the following decision tree.

Take any light $B$ and an accepting path of either machine. Each query of length $\ell<n$ is independent of $B$. For a query with $n\le\ell\le q$, the largest free length is still $n$, and

$$
h(\ell,n)\ \ge\ 8h(L,n)\ \ge\ 2h.
$$

This follows from $\log_2\ell\le(\log_2 L)/8$. Use the earlier tree for the queried word. Record the membership bits of $B$ read along its evaluation. The union of these records for the accepting path has at most $C=q^3$ coordinates since there are at most $q$ queries and each tree uses at most $q^2$ bits.

Such a record has at most $h$ positive coordinates and certifies that path on **every** consistent set of weight at most $2h$. Indeed the shorter trees are correct throughout that larger domain, so the same answers and the same path follow inductively, even for adaptive queries. Form the two certificate families using all light sets and all their accepting paths. If opposite records were compatible, the union of their positive coordinates would be consistent with both and have weight at most $2h\le a(n)$. Both machines would accept, contrary to the case being considered.

Apply the decision tree fact in a fixed lexicographic order. Its cost $q^3(q^3+1)$ is at most $L^2$. The families used to define this tree depend only on the fixed earlier sets and the word, since all light possibilities were included. This completes the induction. In particular the separator bit is correct on **all** allowed $B$ whenever the two sides are disjoint throughout that variation. The light-set restriction only concerns the cost of reading the bit from $B$.

### Choosing a member of the family

Build a sequence of finite initial segments of the free sets, alternately meeting all machine-pair requirements and all deterministic polynomial-time oracle machines. This is an existence construction. At any finite stage the remaining free sets can be chosen arbitrarily within their caps.

For a pair, if some extension makes both machines accept some common input, fix enough of that extension to preserve the two accepting paths. This is finite by the prefix dependence already proved. Otherwise disjointness persists under all extensions. In this latter case the padded bit separates the pair on all sufficiently long inputs in the final oracle. Indeed the largest free length $n\le L$ eventually exceeds the frozen prefix. Keeping the final earlier sets and varying just $A_n$ then preserves disjointness. The finitely many exceptional inputs can be hardwired. Thus every pair disjoint in the final oracle has a polynomial-time separator.

To handle a deterministic machine consider the tally language

$$
T_A=\{1^n:A_n\ne\varnothing\}.
$$

For the current machine take a polynomial clock $P(n)\ge n$. Choose a fresh free length $n$ large enough that $P(n)^3<2^{n-2}$ and $h(L,n)\ge1$ uniformly for $n\le L\le P(n)$. The latter holds because $a(n)\to\infty$ and $\log P(n)=O(\log n)$. There is no further free length up through $P(n)$, since the next one is $2^n$. Fix skipped earlier sets empty.

Run the machine on $1^n$ with $A_n$ empty. For its oracle queries use the fixed trees above at lengths at least $n$, recording the coordinates read, and constant answers at shorter lengths. There are at most $P(n)^3$ recorded coordinates. If it accepts, keep the set empty. If it rejects, put a single unrecorded word beginning with 00 into $A_n$. This is possible among the $2^{n-2}$ candidates. Empty sets and singletons are light at all relevant lengths. The same tree paths and hence the entire machine transcript persist. Freeze through this length range. In both cases the machine errs permanently.

Consequently $T_A\notin\mathsf P^{O_A}$. Guessing a word of length $n$ beginning with 00 and testing its membership has exactly $|A_n|$ accepting branches on $1^n$ and rejects all other inputs, treating $n<2$ separately. This proves the claimed ambiguity bound. It also gives $T_A\in\oplus\mathsf P^{O_A}$. Guess a nonempty sorted list of at most $\lfloor\log_2 n\rfloor$ distinct such words and verify every entry, using a unique encoding per list. The number of accepting guesses is $2^{|A_n|}-1$, odd exactly when the set is nonempty. Thus even with both predicates true the relativized classes $\mathsf{UP}$ and $\oplus\mathsf P$ can differ.

## Hardness without pair separation

Use just the free section and the common hard tables, with at most one free word per allowed length. Set all separator words to zero. The table count is unchanged. Diagonalize as above against each deterministic polynomial-time machine using the empty set or one unqueried word. Now all nonfree answers are independent of the chosen free sets, so only direct queries matter. This time $T_A$ is unambiguous, and $T_A\notin\mathsf P^{O_A}$ contradicts the consequence $\mathsf{UP}^{O_A}=\mathsf P^{O_A}$ of pair separation. The bit-recovery proof of that consequence [relativizes](Interpolation.md).

## Making hardness fail

For the two remaining cases start afresh. Reserve one unrestricted section $U$ of the oracle with a fixed tag. The following requirements can be interleaved with any others settled by freezing finite initial segments of the variable sections. The only additional fixed section used below is independent of those sections.

List every deterministic exponential-time oracle machine with clock $2^{c(m+1)}$, allowing all positive integer constants $c$, and schedule every clocked machine infinitely often. At a visit choose a sufficiently large fresh $m$, with the length of the tagged words

$$
U(k,x),\qquad |k|=m^2,\qquad |x|=m
$$

beyond the frozen prefix. Use a fixed injective encoding of length $O(m^2)$ with the positions of $k,x$ known given $m$. Set all unfixed variable bits temporarily to zero and take the computations on every $m$-bit input. The union of their queries uses at most $2^{m+c(m+1)}<2^{m^2}$ keys of this form. Choose an untouched key and put each output bit in the corresponding $U(k,x)$. Freeze through all lengths written or queried. No answer on those computations changes. A circuit with the key hardwired reads the output with one oracle gate and polynomially many wires.

Each language in $\mathsf E^O$ therefore has polynomial-size circuits at infinitely many lengths. This disproves the **eventual** lower bound $H(O)$. It need not disprove an infinitely-often lower bound.

### Pair separation without hardness

Besides $U$ give a fixed section for ordinary true quantified Boolean formulas, independent of $U$. Interleave the table requirements with the machine-pair requirements used before, now allowing all extensions of $U$. For a pair disjoint in the final oracle there is a fixed finite prefix beyond which every extension preserves disjointness.

On any input, take as certificates the free oracle answers along possible accepting paths consistent with that prefix. Repeated queries must have consistent answers and the fixed section must be answered correctly. Two opposite certificates must conflict since otherwise they could coexist in an extension. Their lengths are bounded by the common polynomial clock $q$. The decision tree fact applies.

Here the separator can carry out each trial in polynomial time with the fixed oracle section. Existence of a side-1 accepting transcript consistent with the prefix and answers learned so far is in ordinary polynomial space. Enumerate paths and proposed answers, checking consistency and evaluating the fixed quantified Boolean formulas in polynomial space. By PSPACE-completeness of true quantified Boolean formulas, existence is decided by one polynomial-size fixed-section query. The same test with a prescribed initial segment of the transcript finds the first possible transcript bit by bit. Its free answers give a candidate certificate. There are at most $q+1$ trials, with polynomially many actual queries in each. This proves $I(O)$.

### Neither predicate

Keep $U$ and add a separate section with at most one word per length. Interleave the table requirements with diagonalization against each polynomial-time machine on the tally nonemptiness language of the latter section. Choose a fresh large length, simulate with all unset bits zero, and if the machine rejects add one unqueried word there. If it accepts keep that length empty. Freeze all queried lengths as well as the chosen length. The language is in $\mathsf{UP}^O$ and outside $\mathsf P^O$, so $I(O)$ fails. The unrestricted section still gives failure of $H(O)$. This completes the four cases.
