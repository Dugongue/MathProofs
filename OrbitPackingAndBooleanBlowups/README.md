# Orbit packing, sparse matrix completion and lines on smooth blowups

Three written arguments, ranked by the strength of the conclusion that can be checked within these pages. No priority or formal verification claim is made. The seven research notes linked in the proofs credit GPT-6 under the direction of Max Kanat-Alexander. Their complexity theorems are treated as external hypotheses wherever used.

| Rank | Result | What the proof adds |
| --- | --- | --- |
| 1 | [Binary rank-two completion](Completion.md) | Counting changes from polynomial time to parsimonious #P-completeness between two and three specifications per row and column. Even the hard instances have a permutation matrix as their pattern of prescribed ones. |
| 2 | [Packing under a permutation group](Packing.md) | A list bound retains the full group-order divisor with an explicit error term. For unlabeled graphs it gives an Elias ball bound with the factorial divisor, even with symmetric codewords. |
| 3 | [Lines on smooth rational blowups](Geometry.md) | A single Boolean center controls all positive-dimensional plane schemes. Conditional compression bounds force many different strings even on presentations of the same polarized projective space. |

## A common witness space for the first and third results

Fix a Boolean circuit. Use one Boolean variable per wire and, for every gate, forbid each invalid local tuple by a clause of width at most three. Pin the output true. Add two variables pinned false if needed to ensure dimension at least two. Form the degree-three blowup in the third proof and the degree-three partial matrix in the first proof, both from the original computation.

Over **every** field the rational points of the scheme of maximal exceptional planes are in bijection with binary rank-at-most-two completions. Indeed, a plane determines its center section, hence the Boolean wire values, hence the unique gate projections and the determinant matrix. Conversely entries against the triangle recover input values, whose wire evaluations determine the section and its exceptional plane. The field varies only on the geometry side. The bijection commutes with field extension and preserves the marked input values. In particular counting these planes over a fixed finite field on this family of circuit presentations is parsimoniously #P-complete. Membership follows by guessing the input once and checking acceptance.

For a further numerical consequence, write $q$ for the field size, $n$ for the dimension and $M$ for the completion count. The blowup has

$$
1+q+\cdots+q^n + M(q+q^2+\cdots+q^{n-1})
$$

rational points. Each rational center point is replaced by a projective space of dimension $n-1$. Thus even the point count on this smooth rational family recovers the exact completion count by one subtraction and division.

## Scope

The storage argument concerns noisy recovery under a group action. The other two arguments preserve individual solutions. Their consequences for wrong answer vectors, witness isolation, SAT compression, CLIQUE savings, monotone gates and negations depend on the respective external results. None implies an unconditional separation of P and NP.
