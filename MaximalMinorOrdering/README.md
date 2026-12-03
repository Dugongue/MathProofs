# Prescribing the absolute order of maximal minors

See also: [AllMinorOrdersAndStaircase](../AllMinorOrdersAndStaircase/README.md) treats the same ordering question for all minors, not only maximal ones.

Every strict order of the absolute maximal minors of a real \(r\times n\) matrix occurs exactly when \(\min(r,n-r)\le 1\) or \((r,n)=(2,4)\), with \(1\le r\le n\).

[The complete informal proof](MaximalMinorOrdering.md) gives the classification in all ranks. Two Mathlib-only Lean files cover the key low-dimensional cases.

- [MinorOrderSharp.lean](MinorOrderSharp.lean) proves that every strict order occurs for \(2\times4\) matrices.
- [MinorOrderObstruction.lean](MinorOrderObstruction.lean) proves that a specific strict order of the ten \(2\times5\) minors cannot occur. This disproves the original universal assertion.

Both Lean files passed the Lean 4.33.1 kernel and axiom audits. The audited theorems use only `propext`, `Classical.choice`, and `Quot.sound`.

The question is due to the MathOverflow user Radulichnus. Two independent Left to Solve disproofs also use \(2\times5\) Plücker sign obstructions. [MathOverflow question](https://mathoverflow.net/questions/409070), [PR 50359](https://github.com/lefttosolve2/open-math-agents/pull/50359), [PR 50383](https://github.com/lefttosolve2/open-math-agents/pull/50383)
