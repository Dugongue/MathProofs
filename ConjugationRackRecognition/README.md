# Recognising conjugation racks on a fixed set, and brace recognition for derived solutions

**Status: written proof, not independently audited.** No conditions. The input from Hexagon 2612.00662 is its Proposition 2.8(2) and Remark 2.4, both of which were read and checked. Proofs: [Proof.md](Proof.md).

Hexagon 2612.00662 (Militaru) characterises the solutions of the set-theoretic braid equation that arise from skew left braces, and notes that recognising them from the table is in NP. For solutions R(x, y) = (y, r_y(x)), recognition is exactly the following problem: is the rack x◁y = r_y(x) the conjugation rack y^{-1}xy of some group structure on the same set X? That condition is also necessary for every solution that arises from a skew left brace.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Criterion.** A finite rack is the conjugation rack of a group on X iff (R1) Q = {x ↦ x◁y} is a group, (R2) its fibres have equal size k, (R3) for every q the centralizer C(q) acts on the fibre over q with one common point stabilizer N_q, and (R4) there are an abelian Z of order k and f: H_2(Q; ℤ) → Z with f([q\|c] − [c\|q]) = 0 ⟺ c ∈ N_q for all commuting q, c. | PROVED |
| 2 | **Algorithm.** The problem is decidable, and a realising group can be constructed, in time k^{d(H_2(Q))}·poly(n) ≤ n^{O(log² n)}. | PROVED |
| 3 | Brace recognition for solutions with all l_x = id is in quasi-polynomial time, so it is not NP-complete unless NP ⊆ QP. It is polynomial when gcd(k, \|H_2(Q)\|) = 1, for instance when gcd(k, \|Q\|) = 1 or Q has cyclic Sylow subgroups. | PROVED |
| 4 | For every finite solution, Militaru's necessary condition "the derived rack is a conjugation rack on X" is testable in quasi-polynomial time. | PROVED |

## Idea

A realising group G is a central extension of Q = G/Z(G). The rack records Q, the fibres (cosets of the centre), and how centralizers act on each fibre. On a fibre that action is translation by commutators of commuting pairs. Commutators of commuting pairs in a central extension are read off from the extension class through the Schur multiplier H_2(Q; ℤ). Q-sets over Q are classified by fibre size and these stabilizers. So existence reduces to choosing a homomorphism out of the Schur multiplier, and the multiplier of a group of order n has at most (log₂ n)²/2 generators (Green's bound, applied Sylow by Sylow).

## Open

- Polynomial time, or hardness, for the rack problem in general. The underlying "subgroup avoiding a set" problem is NP-hard for abstract abelian groups, but here the instances carry all commuting pairs.
- General skew-brace recognition, with nontrivial l_x, beyond NP.

## Credits

- Hexagon 2612.00662, G. Militaru, *When does a solution of the set-theoretic braid equation arise from a skew left brace?*
- Published: J. A. Green (Schur multipliers of p-groups), C. Miller (commutator relations in H_2), Kannan–Bachem (Smith normal form), K. S. Brown (group cohomology).
- A short search found no earlier recognition algorithm for "conjugation rack on the same set". Related work (embeddings of quandles into conjugation quandles, latin quandles) addresses different questions.
