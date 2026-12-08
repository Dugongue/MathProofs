# Pointless curves and perfect closures in Hilbert's tenth problem

**Status: written proof, not independently audited.**

Parameter-free Hilbert's tenth problem H10_Z(A) over the coordinate ring A of an affine curve U over F_p is decidable
when U has an F_p-point (it equals H10(F_p)). When U has no F_p-point, a system with integer coefficients can be solved
by a non-constant map U → V_G, and the question was open. This package shows that for pointless curves of genus at
least 2 the parameter-free problem is exactly Hilbert's tenth problem **with parameters** over the perfect closure.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every A: H10_Z(A) = H10_Z(A^perf) (Frobenius) | Proved |
| 2 | U(F_p) = ∅: integer solutions of the equations of U in A are exactly the pull-backs of the coordinates by endomorphisms of U | Proved |
| 3 | U smooth, geometrically integral, U(F_p) = ∅, genus of the compactification ≥ 2: H10(A^perf; parameters from A^perf) ≡_m H10_Z(A). Proof: End(U) = Aut(U) × Frobenius powers (Riemann–Hurwitz), and both act as automorphisms of A^perf fixing integer coefficients | Proved |
| 4 | Same for function fields K = F_p(X), X(F_p) = ∅, genus ≥ 2: H10(K^perf; K^perf) ≡_m H10_Z(K) | Proved |
| 5 | Explicit pointless curves for every odd p: y² = N((x^p − x)² + 1), N a non-square, genus p − 1 | Proved |
| 6 | Decidability of H10_Z(A) for pointless U | OPEN; equivalent (genus ≥ 2) to H10 with parameters over A^perf |

Consequence: undecidability proofs over F_q[t] and its finite extensions rely on p-th power predicates that collapse in
perfect rings. For pointless curves, the parameter-free question is equivalent to removing that dependence. Eisenträger's
Diophantine definition of integrality at a prime over perfect closures of global fields (characteristic > 2) is the
known partial input. In the field case, Fehm's question on the parameter-free existential theory of F_p(t) (discussed by
Tyrrell) is the genus-0 analogue, where End is too large for Theorem 3.

## Open questions

1. Is H10 with parameters undecidable over the perfect closure of F_p[t], of F_p(t), or of A as above?
2. Pointless U of genus 0 or 1 (its compactification then has F_p-points outside U): is there a rigid substitute target?
3. Characteristic 0: finitely generated rings with no point over any ring O_F[1/N] with 1/N in the ring (not addressed
   here).

## Credits

K. Eisenträger (integrality at a prime over perfect closures, arXiv math/0310224); K. Eisenträger and A. Shlapentokh
(function fields of positive characteristic); N. Daans (arXiv 2509.02290); B. Tyrrell (arXiv 1909.09537); A. Fehm
(question on F_p(t)); T. Pheidas, C. Videla, A. Shlapentokh (H10 over function fields); J. Denef (F_q[t]); P. Koymans and
C. Pagano (finitely generated rings with parameters).

Full statements and proofs: [Proof.md](Proof.md).
