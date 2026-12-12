# Round-three index: notes

This index contains no new proofs. Each row points to the package whose Proof.md carries the argument, or to the classical source named in the row.

## Counting rule

An entry is counted as "settled as worded" only if the list's own question gets a definite answer: yes, no, or a value. Three kinds of results are not counted:

- a named case (for example the n conjecture for n = 4);
- a partial or regime result;
- an entry that is literally one of the 41 statements of Alpöge et al. (Dec 2026).

Literal entries are listed separately.

## Overlap

Two packages on Büchi's problem were written independently in this round.

- d0b1a72 is the main one. It covers the positive-existential theory over every subring of every number field.
- 6b86c9e overlaps it and adds one thing: the reduction from that theory to pure diagonal systems Σ a_ij y_j² = e_i over every number field and over ℤ (Lemma 3.1 there).

## Hilbert's tenth problem over number fields

The list asks: "For which number fields does Hilbert's tenth problem hold?" The answer is: for none.

- **Field version.** ℤ is Diophantine in K for every number field K (Bhargava–Burungale, arXiv 2612.08971, with the 41 statements), so H10(K) is undecidable.
- **Ring-of-integers version.** It is unconditional, by arXiv 2412.01768 and arXiv 2501.18774.

The packages are those of our H10-over-number-fields index (9b45fba).
