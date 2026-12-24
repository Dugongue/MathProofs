# One, two and three independent responses

A challenge is a word of $`W=2^m`$ bits, interpreted as a natural number, with $`m`$ given in unary. There are $`r`$ independent responders. Each chooses one total function from the challenge space to $`q`$ colors and sees just its own challenge. A forbidden transcript is specified by a prequadratic system on the challenges and replies with existential auxiliary naturals. A tuple of functions wins if **no** tuple of challenges with its actual replies extends to a solution of the system. Take one system, with ordinary binary linear data and upper products $`x\le yz`$. Challenge and color ranges are part of the semantics.

**Theorem.** Under polynomial many-one reductions the following problems are complete for the indicated classes.

| Responders | Colors | Existence of a winning tuple |
| --- | --- | --- |
| One | Any fixed $`q\ge2`$ | coNEXPTIME |
| Two | Two | EXPSPACE |
| Three or more | Two | Nondeterministic double exponential time |
| Two or more | Three or more, fixed | Nondeterministic double exponential time |

For three or more binary responders the problem of counting winning tuples is complete under parsimonious reductions for the class counting accepting paths in nondeterministic double exponential time. The same holds for at least three responders with any larger fixed alphabet. All the decision lower bounds can use forbidden transcripts with at most one arithmetic lift per tuple, except that the first row only requires ordinary existential feasibility.

The distinction is between a function shared across all tests and a new witness chosen separately for one tuple. The latter quantifier order appears in [Selection](Selection.md).

## Arithmetic access

The deterministic address-predicate construction in [Colorings](Colorings.md) allows any polynomial-time test in the challenge length and the input length, provided the latter fits the chosen width. Its arithmetic extension may be made unique by [Monomials](Monomials.md), using the sorted prime labels and deterministic tape evolution. Input challenges are the indicated unshifted words, read directly from bit planes with zero padding, or shifted into the initial tape by multiplication by specified powers of two. A fixed disjunction of bad cases can be evaluated by the same deterministic test, so one system suffices.

For upper bounds, a particular tuple is forbidden in nondeterministic singly exponential time in the original input length by the pinned elimination estimate of Colorings. Thus it can be decided deterministically in exponential space and doubly exponential time. For one responder, failure means that some challenge has all its finitely many colors forbidden. Guess that challenge and all the certificates. For hardness ignore the challenge and color in a NEXPTIME-hard feasibility instance from [Cantone](https://arxiv.org/html/2612.34346v2).

For two binary responders each forbidden tuple is one two-literal clause on variables indexed by the player and challenge. The graph of implications has doubly exponentially many vertices but an address uses exponentially many bits. Test reachability in exponential space as in Colorings. In general guess the entire function tables and then use deterministic enumeration to verify every tuple. Canonical encoding of each color gives exactly one accepting branch per winning tuple for the counting upper bound.

## The binary pair

Let a deterministic exponential-space machine have one accepting sink, reached after cleanup. Encode each configuration as a challenge. Forbid disagreement when the two addresses coincide. Require the common bit at the start to be one, and at the accepting sink zero. Forbid a one followed by a zero across a legal transition. These are polynomial-time predicates on the addresses. If the sink is reached no labeling works. Otherwise mark exactly the configurations reachable from the start. Deterministic exponential space is closed under complement, proving the lower bound.

## Three bits and exact counts

Take a nondeterministic machine of time $`2^{2^{p(n)}}`$. Its padded square tableau has doubly exponential area and every cell address has singly exponential length. As in Monomials, record the actual transition at the head and pad uniquely after halting. Give each letter at each cell a Boolean variable. Require one letter, correct initialization, valid windows and final acceptance. These are fixed-size Boolean checks per position, with special boundary and input tests decided from the position. Use a fixed circuit per check and introduce a bit for each gate. Enforce the full truth table in both directions by clauses of width at most three using AND and NOT. Pin check outputs true. All gate bits are unique given the letter bits. Use repeated literals to pad clauses. Hence satisfying assignments correspond bijectively to accepting paths.

Encode the variables by $`W`$-bit addresses with $`m`$ polynomial in $`n`$, allowing room for all fields. Validity of an address is decidable in polynomial time in $`W`$. Given three addresses and bits one can decide whether they falsify a clause in the indicated order. Indeed the first variable specifies a cell and a tag, and can occur only in the checks of that cell or a fixed list of neighboring cells. Gate variables belong to their own checks. Use local masks for initialization and final acceptance, so there is no global disjunction requiring an unindexed search. In particular the unique head must be accepting wherever it occurs in the final row. Fixed boundary letters are handled by local checks.

Require pairwise agreement on equal addresses among the three responders. Pin unused addresses to zero in every table, and forbid any falsified clause. All tests together constitute one deterministic predicate. Every triple of challenges is tested, so the winning functions are exactly three copies of one satisfying assignment with forced padding. This proves parsimonious hardness. Force extra players to be identically zero and forbid extra colors whenever present to retain the bijection.

## Two ternary answers

It suffices to describe a graph with polynomial-time adjacency in the address length whose three-colorings exist precisely when the preceding clause instance is satisfiable. Use a triangle of anchors named true, false and base. Each Boolean variable and its complement form an edge and both are adjacent to base. A not-all-equal check on three Boolean literals is realized by a private triangle, connecting vertex $`i`$ to literal $`i`$. Equal inputs leave only two colors for the triangle. For mixed inputs place true opposite one false input, false opposite one true input and base in the remaining position.

For a clause $`a\lor b\lor c`$ require the two not-all-equal checks

```math
(a,b,z),\qquad (\neg z,c,\mathrm{false})
```

with a new Boolean variable $`z`$ per clause. If $`a=b=0`$ the first forces $`z=1`$ and the second requires $`c=1`$. If $`a=b=1`$ choose $`z=0`$, and if $`a\ne b`$ the same choice works. Each triangle and private variable is addressed by the cell and local clause index. Incidence with an anchor or literal is therefore decidable directly from the two vertex names. Unused addresses may be isolated. The two responders must agree on equal vertex names and disagree across every edge. This is precisely three-colorability. No counting assertion for the two-ternary case is needed. $`\square`$
