# Three mechanisms and the phase diagram (rank, terms, ring)

Status: informal, not independently audited.

**Question.** Systems of equations Σ_{k ≤ t} a_k⟨u_{i_k}, v_{j_k}⟩ = c over a ring R, with unknown vectors in R^r (one term = matrix completion with a pinned identity block). For which (r, t, R) are they decidable, and for which as hard as Hilbert's tenth problem over R?

**Answer over ℤ: decidable iff t = 1 and r ≤ 2.** Over a field: easy iff t = 1 and r = 1. Three mechanisms each create universality on their own:
- **(M1) a second term** — two-term systems are universal already in rank one, over every integral domain (J. Robinson's identity (xz+1)(yz+1) = z²(xy+1)+1 makes addition existential from products and successors);
- **(M2) a third coordinate** — the affine readout slot, i.e. the Heisenberg unipotent radical of SL_3 (Shitov; fixed-pattern form over ℤ);
- **(M3) invertibility** — in rank two the field gadgets transport scalars across by xu = 1; they only ever use units, so they work over every domain R containing a field k (|k| ≥ 8) with a retraction R → k.

| Theorem | Statement | Status |
|---|---|---|
| 1.1 | Two-term rank-one systems ≡ H10(R) over every domain; fixed universal two-term pattern over ℤ for every nonzero integral form (sharpens "two or three terms" of the rank-two package to two terms in rank one) | proved |
| 2.1 | One-term rank ≥ 3 ≡ H10(R) over every commutative ring | prior art: Shitov, arXiv 1611.01559, Thm 7 |
| 2.2 | Rank two cannot carry an affine readout of a product (gadget obstruction explaining the threshold) | proved (explanatory) |
| 3.1 | Rank-two completion over a domain R ⊇ k with a retraction R → k is ∃Th(k)-hard; undecidable over ℚ[t_1..t_m] and coordinate rings of affine ℚ-varieties with a rational point; ∃ℝ-hard over ℝ[t] | proved (gadgets from the field reduction, re-derived; new: the observation that only units are used, and the retraction argument) |
| 4.1, 4.2 | Rank one, one term: polynomial time over fields; decidable over ℤ, ℤ[i], ℤ[1/p] and every PID with computable ideals | proved |
| 5.2 | Borel criterion: for r ≥ 2 and f.g. domains with undecidable H10, one-term rank-r completion decidable iff the Borel subgroup of SL_r(R) is virtually abelian (r = 2 and R^× finite) | conjecture with evidence |

**Open cells.** Rank two, one term over ℤ[1/p] and real quadratic O_K (predicted undecidable; the Borel subgroup contains BS(1, p²)); over ℤ[t], F_q[t] (predicted decidable); over ℤ[i] (reported NP-complete in earlier unpublished notes; would separate the Borel criterion from "SL_2(R) virtually free").

**Why it matters outside logic.** It explains a threshold that appears in matrix completion, lattice geometry and equations in nilpotent groups by three concrete features a geometer or ring theorist can check: a second term, a third coordinate, or enough units.

**Credits.** J. Robinson (definition of addition from multiplication and successor, 1949); Shitov (rank-three completion); Bhargava–Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130); Koymans–Pagano (arXiv 2412.01768).
