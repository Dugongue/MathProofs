# Complete EFX for additive goods

**Status.** These are research proofs of restricted results. The unrestricted problem in [ProofAtlas, rank 390 in the cited edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) remains open here. No counterexample to additive EFX was found. The proofs have had internal checks only. No claim of priority or formal verification is made.

There are finitely many indivisible goods and a positive number of agents. Each agent assigns nonnegative values to the goods and adds them within a bundle. A complete allocation assigns every good exactly once. It is EFX if

$$
v_i(X_i)\ \ge\ v_i(X_j\setminus\{g\})
\quad\text{for every }i,j,\ g\in X_j .
$$

This includes deletions worth zero to the observer. A type consists of copies having the same value vector.

## Four results

1. **[Abundance without angular separation](geometry/Proof.md).** If one type has both positive and zero valuers, a polynomial number of its copies suffices, independently of all other stocks. The parameters are the agent and type counts and the reciprocal of the least positive value after each nonzero row is scaled to maximum one. This addresses the angular-factor question in [Peng, concluding Question 1](https://hexagonmath.org/pdf/2612.00534v1#page=25). The bound can be large. Its advantage is that nearly coincident valuations incur no angular penalty.
2. **[Three additional goods](structure/Proof.md).** Start with any complete EFX allocation. If each agent ranks all old goods weakly above the three new ones, we can keep every old bundle intact, allow reassignment, and preserve everyone's original utility floor. The three new goods may have conflicting rankings. This extends the [two-good guarantee](https://rainwangphy.github.io/aftd-platform/blog/2026-11-01-op-7/). A more general inequality permits exceptions.
3. **[One exceptional good](types/Proof.md).** For any stocks of types $A,B$ plus a single $C$, existence holds if everyone ranks $A$ weakly first. The proof uses a maximum weight assignment of bundles and adds the exception by transferring goods along preference paths.
4. **[Before the last valuation is known](negative/Proof.md).** For $n\ge3$, one partition always suffices through $n+2$ goods. At every larger size some strictly positive additive profiles require exactly two choices. The assignment may depend on the last valuation. A separate computation treats 88,560 designed triples of regions for four agents and ten goods with an arbitrary monotone fourth agent. It does not cover all triples.

The first three conclusions compose. For example, one may solve a starting instance by the first or third theorem, then append any number of successively lower-ranked blocks of up to three goods using the second. The fourth result explains why a search requiring a fixed partition can report an obstruction even when complete EFX exists. Its residual containment criterion is sufficient for additive valuations and exact when the last valuation ranges over all monotone ones. In particular, a failure for unrestricted monotone scores does not resolve the additive question.

## Checks

Use Python 3.10 or later with assertions enabled. No external packages are required. From this directory run

```text
python -B geometry/Check.py
python -B structure/Check.py
python -B types/Check.py
python -B negative/Check.py
```

[Recorded outputs](Results.txt) and [file hashes](SHA256.txt) accompany the notes. The partition counts and finite obstructions use exhaustive checks as stated in their proofs. Randomized cases use fixed seeds and serve as tests only.
