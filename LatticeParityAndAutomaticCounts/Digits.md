# Does any first-order property of the binary count suffice?

Write a nonnegative integer as its ordinary binary digit word without leading zeros, with zero represented by the one-letter word 0. A first-order sentence on this word has only the linear order on positions and a unary predicate for the ones. The sentence is fixed independently of the dimension, inequalities and count.

**Theorem.** The unrestricted lattice parity assertion is equivalent to the existence of **any** first-order sentence on binary digits satisfying both conditions below.

1. Infinitely many natural numbers satisfy the sentence and infinitely many fail it.
2. The language of bounded integer-data H-polytopes for which the binary digit word of the number of lattice points satisfies the sentence belongs to $\mathsf{UP}$.

This asks for one nontrivial test without specifying which positions or patterns to examine. Moreover, if the set of accepted integers is not ultimately periodic, condition 2 by itself is equivalent to $\mathsf{PP}=\mathsf{UP}$.

## Proof

The last digit being one is first-order expressible. This proves the existence direction.

For the converse let $S$ be the set defined by the sentence. It is binary automatic. For an explicit proof, encode a position variable by an extra track with exactly one mark. Atomic formulas concerning order, equality and bits are regular on those tracks. Boolean operations and existential projection preserve regularity. After removing the tracks, allow leading zero padding by ignoring the initial zeros and treating the all-zero case separately.

By the [parsimonious geometric reduction](Halving.md), condition 2 gives $\#\mathsf P$ closure under the indicator of $S$. If $S$ is not ultimately periodic the [automatic classification](Classification.md) gives $\mathsf{PP}=\mathsf{UP}$. Under this equality arbitrary exact counts have unique certificates as proved there, so in particular the parity question has a positive answer. The same classification supplies the converse for this case.

It remains to identify which eventual periods the logic allows. A sentence of quantifier rank $r$ has the same truth value on

$$
U0^t V\quad\text{and}\quad U0^{t+1} V
$$

whenever $t\ge 2^r$, for arbitrary fixed contexts $U,V$. To see this, match positions in the identical contexts exactly. Within the runs of zeros maintain the order of selected positions and the invariant that, with $s$ rounds left, corresponding unselected gaps have equal lengths or both have length at least $2^s-1$. On a move in unequal long gaps, match the distance from an endpoint if that distance is below $2^{s-1}-1$. Otherwise choose a point leaving at least $2^{s-1}-1$ positions on each side. Equal gaps allow exact matching. These responses work from either word and preserve all atomic formulas. Induction on the remaining quantifier rank gives the claimed equivalence, using the response to an existential witness and Boolean operations.

Suppose the least eventual period is $m=2^e d$ with $d$ odd. Write $\pi$ for the periodic tail as a function on residues modulo $m$. Take $a\ge e$ with $2^a\ge m$, let $V$ be the $a$-digit representation of any residue $v$ from 0 to $m-1$ padded to that width, and let $U$ represent a positive integer $u$. For fixed sufficiently large $t$ both words are in the periodic range. The zero-run identity gives

$$
\pi(v+2^{a+t}u)=\pi(v+2^{a+t+1}u).
$$

As $u$ varies, $2^{a+t}u$ ranges modulo $m$ over all multiples of $2^e$. For any such multiple $z$ we thus have $\pi(v+z)=\pi(v+2z)$ for every $v$. Translating $v$ shows that $2^e$ is itself a period. Minimality forces $d=1$.

The two infinitude conditions rule out period one. Hence 2 divides the least eventual period, and the modular part of the classification gives $\mathsf{UP}=\oplus\mathsf P$ even if the sentence has exceptional values before periodicity begins. This proves the theorem.

For example, testing whether the penultimate bit is one, treating a missing bit as zero, is exactly equivalent to lattice parity in $\mathsf{UP}$. Testing for exactly one 1 in the entire word instead gives the $\mathsf{PP}=\mathsf{UP}$ condition because powers of two have unbounded gaps.
