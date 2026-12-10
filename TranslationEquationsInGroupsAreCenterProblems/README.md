# Translation equations in groups are center problems

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The question

FixedRadiusHardnessForGroupEquations (f1c2c71, revised 6dbc066) shows that bounded equation solving (solutions in the ball B_N of a word metric) is NP-complete in every infinite finitely generated group, at every radius: the hardness comes from the shape of general equations, not from the group. Its open question 1 asked which equation shapes stay easy, and whether the answer depends on the group. This package treats the simplest nontrivial shape, systems of translation equations x = c·y and x = c, and shows that the answer does depend on the group.

## Results

| # | Statement | Status |
|---|---|---|
| E1 | **Translation fragment = ball intersection.** For groups with word problem in P, bounded solving of systems of equations x = c·y, x = c is polynomial-time equivalent to deciding whether finitely many balls B(c_j, N) of the Cayley graph have a common point (the decision version of the 1-center problem) | PROVED |
| E2 | **Easy groups.** The fragment is polynomial in every virtually nilpotent group (any generating set; brute force over polynomially many ball elements) and in free groups with a free basis (balls are subtrees; Helly property: pairwise distance ≤ 2N suffices) | PROVED |
| E3 | **A hard group.** In the lamplighter Z₂ ≀ Z with standard generators, ball intersection is NP-complete, by reduction from binary Closest String: lamp configurations carry the strings, two sentinel lamps with all four sentinel patterns make the lamplighter's walking cost exactly constant | PROVED (Closest String NP-completeness: Frances–Litman 1997) |
| E4 | **Shape and group both matter.** For a fixed shape the complexity depends on the group; neither growth nor amenability decides it (free groups easy, lamplighter hard, both of exponential growth) | PROVED (E2 + E3 + W5 of 6dbc066) |

## Why this matters outside logic

The 1-center problem in Cayley graphs is a natural question of geometric group theory (centers of finite sets, Helly-type properties of balls, as in the theory of Helly groups and CAT(0)/median groups). E1 identifies it with a fragment of equation solving, and E3 shows that it is NP-complete in one of the most basic amenable groups, while trees and polynomial growth make it easy. This gives algorithmic content to Helly-type properties: groups whose balls satisfy a Helly property (free groups; conjecturally Helly groups in the sense of Chalopin–Chepoi–Genevois–Hirai–Osajda, arXiv 2002.06895, with suitable generating sets) are candidates for a polynomial translation fragment.

## Corollary table

| Prior result | Relation |
|---|---|
| FixedRadiusHardnessForGroupEquations, W5 (6dbc066): full bounded equations NP-complete in every infinite f.g. group | E4: restricting the shape restores tractability in some groups but not in others |
| Myasnikov–Nikolaev–Ushakov, knapsack and subset sum problems in groups (Math. Comp. 84, 2015): polynomial in hyperbolic groups, NP-complete in some metabelian groups | the translation fragment shows the same group dependence for a different shape; the lamplighter is again on the hard side |
| Frances–Litman (1997): binary Closest String NP-complete | source of hardness in E3 |
| Helly property of subtrees (classical) | E2(b) |
| **New** | 1-center (ball intersection) in Z₂ ≀ Z is NP-complete; equivalence of the translation fragment with the center problem |

## Open questions

1. Hyperbolic groups: is ball intersection polynomial (balls are only coarsely Helly)? Helly groups (2002.06895) with their Helly generating sets?
2. Two-sided translations x = u·y·v: the forced form x = w·r·w' gives the constraint |w r w'| ≤ N, a twisted center problem; is it harder than E1 in free groups?
3. The knapsack shape with unary exponents under ball devices, classified through commuting factorisations of polymorphisms.

## Credits

M. Frances and A. Litman (Closest String); A. Myasnikov, A. Nikolaev and A. Ushakov (knapsack in groups); J. Chalopin, V. Chepoi, A. Genevois, H. Hirai and D. Osajda (Helly groups); M. Gromov (polynomial growth).
