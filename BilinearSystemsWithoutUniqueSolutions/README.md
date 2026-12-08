# Fixed-form bilinear systems without unique solutions

Status: written proof, not independently audited.

A B-system for a fixed bilinear map B: F^m × F^n → F^p is a system of equations Σ a_ij B(u_i, v_j) = c with shared unknowns (the input language of Manin's Conjecture 7.2, here over an arbitrary field). G_B is the group of pairs (A, D) with B(Au, Dv) = B(u, v). This package answers the parsimony question left open in FiniteFieldBilinearSystemCounts. Details in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over every field: if G_B ≠ 1, no B-system with at least one unknown on each side has exactly one solution. A solution fixed by a nontrivial element of G_B comes with at least \|F\| solutions. | PROVED |
| 2 | Over F_q: #SAT reduces parsimoniously to counting B-system solutions iff G_B(F_q) = 1 (the "only if" assuming P ≠ NP; a parsimonious reduction with G_B ≠ 1 puts USAT in P, hence P = NP). | PROVED ("if" inherited from the earlier package) |
| 3 | Promise version (parsimonious only on #SAT ≤ 1) with G_B ≠ 1 gives NP ⊆ RP. | PROVED |
| 4 | G_B = 1 forces F = F_2 and B nondegenerate; so the exact F_2 criterion is G_B(F_2) = 1, covering odd-order groups (e.g. F_4-multiplication, G_B ≅ C_3) that no congruence reaches. | PROVED |
| 5 | Over Z without a box, no B-system with r ≥ 1 has exactly one integer solution ((−1, −1) ∈ G_B). | PROVED |
| 6 | Every element of order char F in G_B makes its fixed-space restriction degenerate, so p \| \|G_B\| alone forces #Sol ≡ 0 (mod p). | PROVED |

Mechanism: a unique solution is fixed by all of G_B. If (A, D) ≠ 1 fixes it, the left unknowns are A-fixed and hence orthogonal to im(D − 1), so shifting a right unknown along im(D − 1) gives new solutions (if D = 1, im(A − 1) lies in the left radical).

## Known versus new

- Known: Valiant–Vazirani; coNP-hardness of unique satisfiability (Blass–Gurevich); the congruences and the G_B = 1 parsimonious reduction of the earlier package.
- Not found in the literature: the unique-solution exclusion and the exact parsimony criterion for fixed-form bilinear systems.

## Weakest step

The "if" direction rests on the earlier package's transplant of the feasible Manin compiler to F_2. Everything else is self-contained and elementary.

## Open questions

- Box-restricted integral systems (translations leave the box): which boxes and forms admit parsimonious reductions beyond [0, 1] for d·uv?
- A classification of the nondegenerate forms over F_2 with G_B = 1.

## Credits

F. Manin (Conjecture 7.2); L. G. Valiant, V. V. Vazirani; A. Blass, Y. Gurevich.
