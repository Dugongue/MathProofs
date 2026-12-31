# What one noninteractive test can verify

We separate deterministic access to a promise problem from a single question to a total language after guessing. Use logarithms to base two. The high side of [Entropy Approximation, Goldreich, Sahai and Vadhan](https://people.seas.harvard.edu/~salil/research/niszk-abs.html) is in $\mathsf{NISZK}$. On a fair-bit circuit and an integer $t$ the answer is yes for entropy at least $t+1$ and no for entropy at most $t-1$. An answer in between is unconstrained.

## 1. Comparisons without any group order tests

**Proposition 1.** Suppose efficient samplers approximate the uniform laws on two orbits to any inverse exponential statistical error in time polynomial in the required exponent and the input. Both orientations of orbit comparison are decidable deterministically with one parallel batch of $O(m+1)$ entropy questions or $O(\log(m+2))$ adaptive entropy questions, where $m$ is a common bit bound on the sampled labels. Correctness holds for arbitrary answers in the gap. No stabilizer information or preliminary interactive questions are needed. In particular this applies to GI and dense ordinary and special-linear TI by the indexing in [Quantum](Quantum.md).

**Proof.** Write $P,Q$ for the ideal two laws and $R=(P+Q)/2$. They are identical or have disjoint supports, so
$$
2H(R)-H(P)-H(Q)=2[\text{distinct orbits}].
$$
Indeed, in the disjoint case a sample reveals the fair choice of law, while in the identical case the choice is independent of the sample. In fact these two alternatives on efficient samplers suffice without a group.

Use two circuits sampling 16 independent copies of $R\times R$ and of $P\times Q$ respectively. Their ideal entropy difference is zero or 32. For each circuit choose accuracy so that actual entropy differs from ideal entropy by less than two. Two coupled outputs of length $l$ differing with probability at most $\delta$ have entropy difference at most $1+\delta l$ by conditioning on agreement in both directions. The accuracy therefore uses polynomial resources by a union bound. One may always pad the encodings.

For each circuit obtain adjacent integer thresholds $t,t+1$ with answers yes and no. This uses all thresholds in parallel or interval bisection from a known yes at $-2$ and no at $32m+2$. Out-of-range thresholds can use fixed answers consistent with the promise. The endpoint answers are maintained without assuming global monotonicity. Actual entropy lies between $t-1$ and $t+2$, so the difference of the two recovered integers approximates the ideal difference within eight. Compare to 16. $\square$

This is a reduction to the promise problem, not a many-one reduction or a claim of unrestricted $\mathsf{NISZK}$ membership. The entropy identity is the familiar equal-versus-disjoint case of entropy difference.

## 2. A total oracle for adaptive computations under a structural promise

**Theorem 2.** Consider polynomial-time nondeterministic computations with adaptive graph and tensor comparisons and exact stabilizer orders. On each original computation with true answers require every tensor object used, on both sides of a comparison, to have one of the following specified types from [Matrix](Matrix.md).

1. A quotient by the normal $p$-subgroup with polynomial central index or satisfying condition (6) there.
2. Monomial stabilizer in the given bases.
3. A concise direct sum of ordinary scalar-rigid atoms under the conditions of Section 5 there, also allowing the special-linear comparison.

Use fixed polynomial bounds and specify the record type deterministically with each request. A single final **negative** answer to a fixed **total** language in $\mathsf{NP}\cap\mathsf{coNISZK}$ suffices for a simulation preserving each accepting computation exactly once. Thus for a deterministic computation the output is unambiguous with one such final question. No structural assumptions apply to the transcripts arising from false answers. If the structural promises hold on **every** guess path the oracle on the queried domain also has an $M$ verifier.

**Proof.** As in [Parallel, Theorem 3](../IsomorphismWitnessBounds/Parallel.md), use the language of lists of valid records with at least one proper record. We detail totality here since partial records may be proposed for objects outside the promise.

Each order record, including a pair with exchange, reports a divisor $M_i$ of the true order $h_i$ after deterministic verification of its whole string. Divisibility holds without structural assumptions. For the flag records this is the argument of [Matrix, Section 2](Matrix.md). For monomial records the verified permutation subgroup lifts inside the monomial part of the true group. For scalar-rigid records use the permutation table version of Section 5. Even if rigidity fails, each recorded generator still has a verified lift, and the internal scalar kernel is a subgroup of the permutation kernel. The order it gives times the table order divides the true order by taking the inverse image of the table group. Reject inputs for that record format which are nonconcise, of wrong order or have invalid decomposition data. The orbit tests on these records remain sound through their exhibited maps or section equations. The exchange bit therefore preserves divisibility in all cases.

Here is a direct NP test for propriety which avoids any need for unrestricted subgroup-order certificates. For each individual record exhibit a deterministically recognizable subset of exactly the reported size inside the true stabilizer. Guess a stabilizer element outside it.

* For graphs use membership in the recorded permutation subgroup. For monomial records take the monomial stabilizers projecting into the recorded table. Each listed permutation lifts by the generator checks and each fiber has the computed diagonal size.
* For the flag records work in the conjugated coordinates of [Matrix, Section 2](Matrix.md). For each listed $L$ with lift $r$ take all
  $$
  z r a,\qquad z\in P',\quad a\in T,\quad r a\in H'.
  $$
  The allowed multipliers form one coset of $D$ by the section check. Distinct $L$ give disjoint graded cosets, and projection determines the multiplier since $\pi(zra)=La$. Thus the size is $|P'||D||F|$ even if the guessed data do not describe a subgroup of that size. Given a candidate, test flag preservation, read the projection, try the polynomial list for $L$, solve for $a$ directly, check $ra$ and test the remaining factor in $P'$.
* For atom tables choose a deterministic word for each permutation by successive cancellation along the recorded stabilizer chain. Each factor is a table entry with a verified ordinary normalized atom map. Compose those ordinary maps in word order. Take all internal scalar multiples on the right which lie in the requested ambient group. This fiber is nonempty even in the special case, since each table entry admits a scalar correction and the maps permute the internal scalar factors by conjugation. Its size is the previously computed internal kernel size. Test membership by reading the induced permutation on the embedded atoms, forming its word and checking the ratio for internal scalar form. Additional nonscalar stabilizers cause no ambiguity in this chosen subset.

For pair records it suffices to show one individual record is proper, or to supply a transporter when the exchange bit was zero. These are exactly the ways a valid pair report can be proper. This proves the NP assertion on the total domain.

For the complement, invalid lists are immediate positives. For valid lists use
$$
B=\prod_i |G_i|/M_i,\qquad a=\prod_i h_i/M_i
$$
where $G_i$ includes the exchange action when used. Twelve independent copies of a tuple of uniform orbit members have entropy $12\log B$ when all reports are full, and at most $12\log B-12$ otherwise because $a$ is an integer at least two in that case. By mixed-radix indexing and reduction of a long fair-bit integer modulo the product of the group orders the ideal law can be approximated to error $2^{-s}$ with $s$ extra bits, by counting preimages. Use entropy error less than two as in Proposition 1 and threshold $\lfloor\log(B^{12})\rfloor-5$, with $B=1$ trivial. Thus this complement always maps inside the entropy promise. All encodings and lengths are polynomially bounded.

Simulate the original choices, guessing a valid individual or exchange record for each request. Use its order or comparison bit to continue, rejecting invalid data before the query. Use the one question on the resulting list and require a negative answer. Then every report is full and the first answer must be correct, forcing the next true question, and so on. Each accepting path extends uniquely because every actual request has a unique full record by [Matrix, Section 7](Matrix.md) or the canonical graph table. Finally, on a list entirely within the structural domain, to verify propriety in $M$ guess replacement records whose order product exceeds the proposed product. Score by the integer part of the log product. The unique full tuple wins whenever propriety holds. This last argument explains the extra promise for the stronger oracle. $\square$

The more general [abelian-index theorem](Abelian.md) uses a secondary optimization among full records. Theorem 2 uses uniqueness at full order itself.

## 3. Local verification and witness multiplicity

A separate space issue arises for fields whose sizes are given in binary. Keeping even one whole field element in a register may use $\Theta(\log q)$ bits, beyond an $O(\log N)$ allowance for input length $N$. A witness-preserving alternative works uniformly for all the actions here. Fix a deterministic polynomial-time verifier of a single encoded group element, including all determinant computations. Use its deterministic Boolean circuit for the given input length. Append the Boolean value of every gate to the witness, in a fixed order. Check the inputs, each gate equation and the accepting output. These tests form a polynomial-size constant-depth circuit with unbounded fan-in for the final conjunction. They can be made logspace uniform by using the usual rectangular time-by-tape tableau of a fixed polynomial-clocked deterministic machine, with a constant local rule and explicit boundary and halting conventions. Every group element has exactly one consistent assignment by induction in time. Thus the enlarged verifier has exactly as many witnesses as transporters, including zero. This proves a verifier statement with auxiliary bits. It gives no logspace decision algorithm for isomorphism.
