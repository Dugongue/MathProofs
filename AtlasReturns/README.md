# Four tests of geometric translation

[ProofAtlas, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) supplies the statements and ranks. **All four results are partial.** These are informal mathematical arguments, with no claim of priority. The question in each case is what one can recover from a finite or structured representation.

| Rank | Result and proof | What is still missing |
|---|---|---|
| 258 | [Rational functions](field/Proof.md). A rank formula recovers a rational solution from any row dependency. Requiring one particular row makes existence computably enumerable complete even when the full sequence of minimum ranks is fixed. [Projective systems](field/Universal.md) give a sharp universal solvability test for laminar supports with factored degrees. | A stopping rule or an undecidability proof for unmarked dependencies. Universal solvability of a format does not classify individual inputs in a failing format. |
| 275 | [Shannon capacity](capacity/Proof.md). Uniform computation is equivalent to coarse upper estimates on dense graphs with a transitive alternating action. The code sizes transfer exactly at every length up to a known factor. With more orbits, one upper estimate suffices. | A certified upper algorithm on this family, or a proof that none exists. |
| 472 | [Braid images](pivotal/Proof.md). Conditional on the specified Sun and Azzouz–Burciu–Dong–Palcoux preprint inputs, property F holds for dimensions dividing $4p^4q^2r^2m$ with distinct odd primes and odd square-free $m$ coprime to them. The proof also bounds which degrees can appear in one character block with more squared primes. | Control of more general formal codegree denominators and of dimensions with larger powers of two. |
| 477 | [Kreisel's conjecture](proofs/Proof.md). Deforming the successor lengths of a single proof can give an entire provable arithmetic progression. A determinant bound gives a positive result under explicit growth conditions and necessary costs for any counterexample. | A proof that sufficiently inexpensive deformations exist from the line bound alone, or a different argument. |

The distinctions matter for using these methods elsewhere. In the first two problems the finite representations preserve the answer exactly but leave an unbounded search or precision problem. In the last two a numerical bound makes the return possible. The arguments show where the bound comes from, and which inputs are outside it.

## Checking the computations

Run the four scripts with Python 3.11 or later and assertions enabled, from this directory.

~~~text
python -B field/Check.py
python -B capacity/Check.py
python -B pivotal/Check.py
python -B proofs/Check.py
~~~

[Recorded outputs](Results.txt) and [SHA-256 digests](SHA256.txt) accompany the proofs. These finite tests exercise intermediate claims. They neither certify the recent preprints nor constitute formal verifications of the arguments.
