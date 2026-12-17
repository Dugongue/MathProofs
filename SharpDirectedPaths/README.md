# Twenty results on directed paths at the minimum outdegree bound

Jake Brukhman's [An elementary proof of Thomassé's directed path conjecture](https://arxiv.org/abs/2612.09406v2) proves the sharp length $2d$ for nonempty finite oriented graphs of minimum outdegree at least $d$. What does it cost to find one such path, and how complicated can the set of all solutions be?

**Start with [16–17](search.md).** One witness per discovered endpoint suffices for the switches. A lexicographic improvement rule replaces the maximizations in the proof, giving a deterministic polynomial search. The [reference implementation and tests](implementation.md) use simple lists for clarity.

**Compare [1–5](algebra.md).** On a regular tournament the guaranteed paths are Hamiltonian. Even though finding one is easy, their weighted enumerator is VNP-complete on an explicit family. A second construction realizes the permanent without cancellations and exhibits a Birkhoff face. These results use the extremal setting alone. They impose weights on the full tournament, so the positive-weight support need not meet the original degree bound.

**For a different encoding see [11–15](geometry.md).** A polynomial test shared by all outgoing arcs can recover the very same scheme along every Hamilton path. Shorter paths lead to an exact row-spanning criterion. The parameters are shared globally. This is a statement about labeled tournaments.

**For actions see [6–10](orbits.md).** The path theorem gives prescribed starts on homogeneous spaces and interval-product avoidance. With implicit permutation inputs, even distinguishing two small subgroup orders can encode halting. The source of undecidability is the representation.

**For extensions see [18–20](search.md).** Matching resolves reciprocal pairs under vertex budgets. A separate shattering argument gives an optimal packing for prescribed cyclic orders. Entropy controls path packing in oriented stochastic supports.

These are written proofs, without a claim of formal verification or priority. The numbering groups related arguments. The search proof uses the switches and entrance pairing of Brukhman throughout. The algebra and geometry results use the sharp example, and the shattering result is independent. The numerical six-row refinement in 5 is conditional and is excluded from the proved bounds.
