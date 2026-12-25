# Balanced sets in union-closed families

**Status:** written proofs, by hand, not independently audited. **Frankl's union-closed sets conjecture remains open.**

In a union-closed family F on n points, call a set B of points *good* if at least as many members contain all of B as avoid all of B. A single point is good exactly when it lies in half of the members, so Frankl's conjecture asks for a good set of size 1. Bouchard (arXiv:2310.02482) conjectured that good sets of every size exist, proved it for sizes from about 2n/3 up, and asked two questions. Both are answered here.

| # | Statement | Status |
|---|---|---|
| Thm 1 | Frankl's conjecture on at most N points ⇔ every family on n ≤ N points has an ordering x₁,…,xₙ in which **every** initial segment {x₁,…,x_k} is good. Every good set extends by one point. | proved (equivalence) |
| Cor 2 | Frankl's conjecture ⇔ in every family on at least two points, some two frequencies add up to at least the number of members. | proved (equivalence; one direction is Bouchard's) |
| Thm 3 | Good sets exist for every size k ≥ n/2. | proved, unconditional |
| Thm 4 | Under Frankl's conjecture, a separating family that is not a power set has an ordering with strict inequality for all k ≤ n−1. | proved, conditional; uses a theorem of Long (Hexagon 2612.06645) |
| Lemma 5 | Among any u+1 subsets of a u-element set there is a nonempty subfamily J with intersection of size exactly \|J\|−1. The number u+1 is sharp. | proved |

**Idea for Theorem 1.** Let K be the members avoiding B and G the members containing B, with |G| ≥ |K|. Shrink G from below to |K|−1 members and merge B into one point. In the resulting union-closed family the merged point is just below one half, so Frankl's conjecture must give another point, and that point extends B.

**Idea for Theorem 3.** Going down from size k to k−1, either a point can be dropped from B or Lemma 5 finds a member of the family with exactly k−1 elements. Members are always good.

See [Proof.md](Proof.md) for proofs, open questions and credits.
