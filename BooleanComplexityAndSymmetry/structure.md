# Canonical forms, polynomial balance and long oracle queries

A complete invariant for an equivalence relation $E$ satisfies $f(x)=f(y)$ exactly when $xEy$. A canonical form additionally satisfies $xEf(x)$. We use $\mathsf{PEq},\mathsf{Ker},\mathsf{CF}$ for the relations with polynomial-time decision, complete invariant and canonical form, respectively. A subscript $p$ restricts **the relations** to those with a polynomial $p$ such that $xEy$ implies $|y|\le p(|x|)$. The polynomial may depend on the relation. Equality of lengths is a special case.

These results concern relativized complexity. They show how much canonization is compatible with hardness of even a unary language having a unique witness. See [Fortnow and Grochow, Sections 4–5](https://arxiv.org/pdf/0907.4775#page=10), especially Theorem 5.5 and Questions 5.10–5.11, and [Ganz, *Invariants versus Canonical Forms*, Part I](https://hexagonmath.org/2612.00981v2) for the obstruction to comparison arguments across length scales.

## 1. Two oracle theorems

Fix any rational $0<a<1$. In each result the oracle has a column $B$ with at most one string of each length $n$. Put
$$
 U_B=\{1^n:B\cap\{0,1\}^n\ne\varnothing\}.
$$
Thus $U_B\in\mathsf{UP}$ relative to the oracle. Time bounds charge for writing queries.

**Theorem 1.** There is an oracle $A$ such that
$$
 \mathsf{CF}_p^A=\mathsf{Ker}_p^A=\mathsf{PEq}_p^A,\qquad
 U_B\notin\mathsf{coNTIME}^A(2^{n^a}).
$$
In this world even $\mathsf{RP}^A$ is not contained in $\mathsf{coNP}^A$.

For the second theorem call a decider *restricted on table queries* if on $(x,y)$ all its oracle queries outside $B$ have length bounded by a fixed polynomial in $1+\min(|x|,|y|)$. It may consult $B$ anywhere its ordinary polynomial clock allows. Let $\mathcal E^A$ be the equivalence relations admitting such a polynomial-time decider. This includes every relation in $\mathsf{PEq}^B$ without any restriction on lengths of equivalent strings. It also includes $\mathsf{PEq}_p^A$, by first rejecting lengths that violate the balance bound.

**Theorem 2.** There is an oracle $A$, possibly different, such that
$$
 \mathsf{CF}_p^A=\mathsf{PEq}_p^A,\qquad
 \mathcal E^A\subseteq\mathsf{Ker}^A,\qquad
 U_B\notin\mathsf{DTIME}^A(2^{n^a}).
$$
Moreover $\mathcal E^A$ contains a relation with classes of size at most two having a complete invariant computable using $B$ alone but no polynomial-time canonical form even with $A$.

Neither theorem asserts $\mathsf{Ker}^A=\mathsf{PEq}^A$. In particular these statements leave unrestricted Question 5.11 unanswered.

## 2. Rows and finite commitments

Take an integer $b\ge4$ so large that $a(1+\log_b 2)<1$. A base query is $0w$, answered by $[w\in B]$. All other words form the table part. List clocked deterministic polynomial-time pair deciders. The first type of entry is a decider together with a nondecreasing polynomial balance bound $p(m)\ge m$. First reject pairs violating either length bound without a query. Call these representative rows. For Theorem 2 also include invariant rows with a polynomial table-query bound in the smaller length, enforced by replacing any overlong table query by answer zero. Enumerating integer polynomial majorants suffices.

Give each entry infinitely many distinct copies. In row $i$ the whole entry for a string $x$ of length $m$ has bit addresses of one common length $L_i(m)$, a strictly increasing multiple of four, polynomial in $m+1$ for fixed $i$. A stored string is encoded with a length field and zero padding. Set $L_i(m)$ large enough to satisfy the following.

* $L_i(m)\ge(m+2)^b$, and the lengths at zero tend to infinity with copy number. In a representative row allow every string of length at most $p(m)$. In an invariant row allow any string of length at most $L_i(m)/4$.
* On a pair with respective address lengths $L,L'$, the comparison clock is at most $\max(L,L')^{1/b}$. In representative rows every comparison passing the length checks has clock at most $\min(L,L')^{1/b}$. In invariant rows all table queries have length at most $\min(L,L')^{1/b}$.

Large polynomial powers of clock and length bounds suffice. In particular for a representative row a length passing the checks is at most $p$ of the smaller length. Use self-delimiting fields for row, input and bit index followed by padding. Each fixed row can be read in polynomial time in the input length.

A finite stage fixes every bit through a cutoff and has finitely many activated rows. On a representative row the stored string must be equivalent to its input and two stored strings must agree precisely on equivalent inputs. On an invariant row only this last condition is required. A finite prefix checks this condition on all pairs of entries present in that row and checks each present representative against its input, even if the representative's own entry is absent. All required computations use strictly shorter addresses than the largest stored address under check. There are also the base sparsity and encoding conditions. Inactive rows are unrestricted.

Process each listed requirement once. If some total completion respecting the current prefix and active rows makes the proposed relation fail equivalence or the required balance, freeze a longer prefix witnessing this. A finite tuple of strings and query transcripts suffices. Otherwise activate a fresh copy entirely above the prefix. Thus **every** completion admissible just before activation makes the new decider valid.

Every locally valid prefix extending the frozen prefix has a total admissible completion. Induct on activations. Freezing a longer prefix preserves the property. After activation assign blocks in increasing address length. At each length comparisons among entries so far, including those at the new length, are determined. For each row they define an equivalence relation on these inputs since the shorter prefix can be completed under the activations preceding that row. Carry forward the value of a previously represented class. Transitivity and balance ensure a previous representative is valid. For a new class choose one current member as representative, or a fresh label of length $L_i(m)/4$ in an invariant row. There are enough such labels since at most $2^m$ new classes occur and earlier capacities were smaller. Rows at the same length do not read one another's current blocks. Base bits and inactive words may be prescribed in advance subject to the prefix and base promise.

The construction may use non-effective choices. Frozen cutoffs tend to infinity. Each decider valid in the limit with its stated bound must have received a row. Reading it gives the required function. For a polynomially balanced relation in the limit, inserting the length checks for a correct bound does not change it.

## 3. Preserving answers through a change of the base

At a diagonal stage choose a large $n$ above the cutoff and freeze an admissible extension through address length $n$. The $2^n$ candidates $0w$, $|w|=n$, are still free. Call entries of length at most $n$ old. Prescribe all remaining base bits subject to sparsity, initially leaving the candidate row empty. Fix the unrestricted words as well. An exposed entry above $n$ is called a pin. It specifies the full answer, even if the original computation read one bit.

Here is a sufficient condition for simultaneous extension with finitely many pins.

1. Record comparisons of every pair of pins in the same row and every pin with every old input of its row. Also check each pinned representative against its input. Record all answers needed for these checks. Every required active table answer above $n$ is itself pinned. In the records, equality of answers agrees with each comparison and every representative check passes.
2. In invariant rows, a pinned class meeting no old input has a label of length $d=\lfloor n/4\rfloor+1$. All such labels are distinct within the row for distinct pinned classes. The total number of pins is less than $2^{d-1}$. Old labels have length at most $d-1$. Here a class meeting an old input is determined by the recorded comparisons.

**Extension lemma.** Provided all base and unrestricted bits in these records retain their recorded answers, the pins can all be realized. For representative rows alone there is no bound on the number of pins and condition 2 is vacuous.

**Proof.** Two future pins could have a mutual comparison that reads a table entry yet to be filled. To handle this, permit a longer complete prefix through $M\ge n$ in the assertion. Require that it be locally valid, retain any pins it covers and agree with the prescribed base and free bits. Additionally for every input already assigned and every pin in its row, comparison must agree with answer equality. Such a comparison is settled even when the pin is much longer. Every table query is shorter than the assigned address, and all base bits are prescribed. At $M=n$ this condition holds by the records.

Induct on the number of activated rows, with the assertion for **all** such longer prefixes. In applying the induction to an initial segment of the activations, prescribe remaining rows freely subject to the longer prefix and all pins. The records for retained rows are still correct, since every query they use in the now free rows is fixed by a pin or the original prefix. The validity guarantee at each activation still applies since we retain the entire frozen prefix. With no active rows the assertion is immediate.

Fill the next length $L=M+1$. For a row with a block here, apply induction with just the rows strictly preceding it active, retaining the longer prefix through $M$ and prescribing all later rows as just described, including the current row's pins. The resulting auxiliary total oracle makes this row's decider an equivalence relation, with the required balance if applicable. It realizes all the recorded comparisons for this row, even between future pins. Its comparisons involving a current or earlier input are determined independently of the auxiliary choices by the shorter table prefix and prescribed base. Its pinned representatives are valid by the records, and the earlier representatives by local validity.

Consequently on the current inputs we can respect all prior assignments and all pins at once. Use the common specified answer whenever a class meets any such constraint. Transitivity gives a valid representative and balance makes it fit. In a remaining class take a current member as representative, or a new label of length $L/4$ in an invariant row. Avoid every reserved pin label in that row. Earlier label capacities are smaller, $L/4\ge d$, fewer than $2^{d-1}$ labels are reserved, and $2^m$ current inputs for $L=L_i(m)$ leave sufficient room. No new representative can equal an already specified one in a different class since the representatives belong to their respective classes.

These choices work simultaneously at length $L$. All comparisons of newly assigned inputs with pins and each representative check use only shorter table answers. The strengthened prefix condition is therefore preserved. Repeating through all lengths proves the induction. $\square$

## 4. How many base probes must be kept?

Let the time bound at $1^n$ be $T=\lceil C2^{n^a}\rceil+n+2$ with a fixed constant $C\ge1$. We expose at most $T$ entries directly and make at most $T$ direct probes on the computational path. Internal checks of exposed entries can expose more entries. Count each pair comparison once per row and each representative check once. We need only bound the number of distinct pins and candidate probes, regardless of the cost of finding completions.

A comparison against an old input uses no new table answers. For comparisons of two new pins every new table answer has address length at most the $1/b$ power of the **smaller** parent address length. For a representative check use the same bound from its one parent. No pin address exceeds $T$. Group lengths above $n$ in successive intervals
$$
 (T^{1/b^{j+1}},T^{1/b^j}],\qquad j=0,1,\ldots .
$$
A table answer generated by a pair comes strictly after both parents in this ordering of intervals. With $Q$ pins through one interval there can thus be at most
$$
 T+Q+2T(Q+1)^2
$$
pins through the next. This counts direct pins and every possible internal source, independently of the order of discovery. The same bound applies to partial histories with pending operations counted as pins. There are at most $1+\lceil\log_b(\log T/\log n)\rceil$ relevant intervals for large $n$. Iterating the bound from $T$ gives
$$
 \log(Q+2)=O\big(\log T\,(\log T/\log n)^{\log_b2}\big)=o(n).
$$
Indeed each step at most doubles the previous logarithm and adds $O(\log T)$. In any row the number of old inputs is at most $2^{1+n^{1/b}}$. Including all base probes in old-versus-new comparisons, the total number of candidate locations read is at most
$$
 T+T\big(Q^2+Q+Q\,2^{1+n^{1/b}}\big)=2^{o(n)} .
$$
In particular there are fewer than $2^{d-1}$ pins and at least one unprobed candidate. Bounds are uniform over answer choices and hold for sufficiently large $n$ at each stage.

## 5. The diagonal stages

**Theorem 1.** Use only representative rows. Interleave activations with stages for nondeterministic machines and time constants, targeting machines for the complement of $U_B$. Take a total admissible completion with the candidate row empty. If the machine has no accepting path within the bound, freeze this completion through $T$. The machine fails on $1^n$. Otherwise keep one accepting path and pin all its new active answers. Close under the checks of Section 3 using this same completion. The closure terminates by Section 4. Change one unprobed candidate to one. The extension lemma yields a completion with exactly the same path. Freeze through $T$. The machine accepts on a positive instance of $U_B$ and therefore fails to decide its complement. These stages defeat every claimed bound, proving the separation.

For the randomized consequence consider, at each length $n+1$, the equivalence relation on binary strings that identifies $x,y$ if equal or if $x\oplus y=1w$ for $w\in B$ of length $n$. The empty word is alone. This is an equivalence relation because there is at most one nonzero shift at each length. It is in $\mathsf{PEq}_p^A$. Its canonical form moves exactly half the strings at that length if a witness exists and moves none otherwise. One uniform sample therefore gives one-sided error. In particular $U_B\in\mathsf{UP}^A\cap\mathsf{RP}^A$.

**Theorem 2.** Activate both row types. We now target a deterministic machine for $U_B$. On the empty candidate row we construct its transcript while assigning answers. Taking an arbitrary completed oracle first could expose a very long invariant label which need not fit a shorter class member after the change. The following procedure avoids that issue.

When a previously unexposed active entry $x$ above $n$ is requested, leave it pending. Compare it with all old inputs in its row and all already answered pins there. Simulate these comparisons, answering new active requests recursively. Repeat for any further answered pins in the same row accumulated during these calls, comparing each pair just once. Do not compare to pending ancestors. They will themselves compare to this entry after it is answered. Recursive requests have strictly smaller table length than their pending parent, ruling out a request for any pending ancestor. The finite bound of Section 4 also bounds the work list of distinct pairs and pins. Free words and base bits are read as prescribed.

At the moment the comparisons finish, there is an admissible completion realizing the already answered pins. This is the induction invariant, initially given by Section 2. Every comparison just made is fixed in that completion, since every active answer used is old or has now been pinned. Consequently ties to already answered or old inputs, if any, require one and the same answer. Copy that answer. In a new class take $x$ itself for a representative, or a fresh $d$-bit label for an invariant. The length fits since a new table address is a multiple of four strictly above $n$. Section 4 ensures a fresh label is available.

Here a representative check in condition 1 can be certified without extra queries. A new representative equals its input or is copied along a recorded positive comparison to an old input or a previously answered pin. The chain of copies ends at an old representative or a self-representative. In the extension lemma's auxiliary oracle all those comparisons hold and old representatives are valid. Transitivity and reflexivity give every required representative check there. This is the only use of those records in the lemma. Thus the extension lemma still applies with these certificates, and proves the induction invariant after each answer. Length feasibility of the copied answer follows also in the pre-answer completion by balance. At the end all pins satisfy the conditions of the lemma.

If the deterministic machine accepts, realize the transcript with the candidate row empty. Otherwise mark an unprobed candidate. The records and copy certificates are preserved, so the extension lemma realizes the same rejecting transcript. In either case freeze the completion through $T$. Interleaving these stages with activation proves the time separation and the two upper bounds. The same proof handles clock truncation by declaring a timeout a rejection.

## 6. The length obstruction that remains

For completeness apply the long-word argument of [Ganz, Theorem 2.1](https://hexagonmath.org/2612.00981v2) directly to this base. For $n,j\ge1$ use a unique anchor for $(1^n,1^j)$ with a separate padding field of length $(n+2)^j$. Use a different tag for a certificate for the same pair with a length-$n$ word $w\in B$ and no padding. Use uniquely parsed encodings of length $O(n+j)$ apart from padding. Group the valid words with the same pair and leave all other words singleton. A complete invariant using only $B$ tags valid pairs separately from invalid words and retains the entire input in the latter case. Checking the padding uses multiplication capped at the input length plus one. There is at most one certificate per pair.

If a polynomial-time canonical printer with oracle $A$ existed, fix $j$ larger than its running-time exponent plus one. On a certificate for large $n$ it could not print the anchor. Hence on the anchor it would have to print the certificate whenever one exists. Otherwise it must print the anchor. Constructing that anchor and running the printer takes polynomial time in $n$ for this fixed $j$. Hardwire finitely many exceptions. This contradicts either separation above. In particular the obstruction already occurs in $\mathsf{PEq}^B$.

The two types of rows serve different purposes. Balance allows every answer on a chosen nondeterministic path to survive whenever its comparison records survive. The extra invariant rows instead allow unrestricted base probes, and the controlled length of newly assigned labels uses the ability to construct a deterministic transcript. For fully unrestricted pair deciders, a comparison between a short and a long input may call a table at an address longer than that of the short input. Then a future pin's tie to a current entry may depend on the entry being assigned, and the two-parent bound in Section 4 also fails. Neither the oracle construction nor the anchor argument gives an ordinary Boolean lower bound.
