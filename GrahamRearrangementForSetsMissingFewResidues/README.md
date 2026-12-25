# Graham's rearrangement conjecture for sets missing at most three nonzero residues

Status: written proof, audited once; not peer-reviewed.

## Summary

Graham's rearrangement conjecture (Erdős Problem #475) asks whether every set $A$ of nonzero residues modulo a prime $p$ can be ordered so that all its partial sums are distinct. The case where $A$ misses at most two nonzero residues is known. We give a complete, self-contained proof, with explicit thresholds, that the conjecture holds for every prime $p \ge 127$ and every $A$ missing at most three nonzero residues ($|A| \ge p-4$), and for every prime $p \ge 199$ and many sets missing four residues.

The proof starts from one explicit closed walk on $\mathbb Z_p$ that uses every nonzero residue except $\pm1$ exactly once as a step. Dilating it, merging adjacent steps, deleting steps and a zero-sum reduction handle all complements of size at most three. The only casework that remains is a short list of congruences between integers of absolute value below $200$.

Proof file: [Graham's rearrangement conjecture for sets missing at most three nonzero residues](Proof.md).

## Results

| Result | Statement | Where |
|---|---|---|
| Lemmas 2.2–2.6 | Dilation, segments, merging, appending, reduction to zero-sum sets | [Proof](Proof.md), §2 |
| Proposition 3.1, Theorem 1 (known) | An explicit valid cycle of $\mathbb Z_p^*\setminus\{\pm1\}$ for $p \ge 23$; hence $|A| \ge p-3$ | [Proof](Proof.md), §3 |
| Lemma 3.2 | Adjacency structure of that cycle: pairs of steps with sum $\pm1$ | [Proof](Proof.md), §3 |
| Proposition 4.1 | Every zero-sum complement of size $3$ works, $p \ge 127$ | [Proof](Proof.md), §4 |
| Theorem 2 (new) | $p \ge 127$: every $A$ with $\lvert A\rvert \ge p-4$ has a valid ordering | [Proof](Proof.md), §5 |
| Proposition 6.1 (new extension) | $p \ge 199$: $\mathbb Z_p^*\setminus\{\pm x,\pm y\}$ has a valid cycle | [Proof](Proof.md), §6 |
| Theorem 3 (new extension) | $p \ge 199$, $\lvert A\rvert = p-5$: valid ordering if the complement contains a pair $\{x,-x\}$ or contains its own sum | [Proof](Proof.md), §6 |
| Corollary 4 (new extension) | $p \ge 199$: $\mathbb Z_p^* \setminus\{\pm x, \pm y, z\}$ has a valid ordering | [Proof](Proof.md), §6 |

## What is new

Known: the conjecture holds when $|A| \ge p-3$ (recorded as known for Problem #475), for all sufficiently large primes with an ineffective threshold (Pham–Sauermann, arXiv:2602.15797, completing work of Kravitz, Bedert–Kravitz, Müyesser–Pokrovskiy and Bedert–Bučić–Kravitz–Montgomery–Müyesser), for $|A| \ge C$ with an ineffective absolute constant $C$ (arXiv:2610.40712; Kuang–Wang, arXiv:2610.34424), and for small sets. Kapre (Hexagon 2612.05248) proves the zero-sum reduction (our Lemma 2.6) and announces the case of at most four unpaired elements, with a proof relying on constructions that are not available in print. The explicit base cycle is the one used for the known case $|A| \ge p-3$; we verify it in full.

New here: complete proofs with explicit thresholds of the case $|A| = p-4$ for all $p \ge 127$ (Theorem 2), and of the cases of $|A| = p-5$ and $|A| = p-6$ in Theorem 3 and Corollary 4 for all $p \ge 199$.

## Open questions

- Remove the thresholds: prove Theorem 2 for $23 \le p < 127$ and Proposition 6.1 for $p < 199$ by hand.
- Complete the case $|A| = p-5$: complements $C$ of size $4$ with no pair $\{x,-x\}$ and $\Sigma C \notin C$. After the zero-sum reduction these are zero-sum $4$-sets without pairs, for which three merge patterns are available but the failure conditions are no longer a single short congruence.
- Find base cycles with prescribed consecutive triples of steps, to reach complements of size $5$.

## References

- P. Erdős and R. L. Graham, *Old and New Problems and Results in Combinatorial Number Theory*, Monographies de L'Enseignement Mathématique 28, Genève, 1980.
- R. L. Graham, On sums of integers taken from a fixed sequence, in *Proceedings of the Washington State University Conference on Number Theory*, 1971, 22–40.
- S. Kapre, *Opposite pairs and distinct partial sums in a prime field*, Hexagon 2612.05248.
- *Anti-concentration and Graham's rearrangement problem in finite abelian groups*, arXiv:2610.40712.
- Kuang and Wang, arXiv:2610.34424.
- Pham and Sauermann, arXiv:2602.15797.
