# Symmetry groups of bilinear forms are adjoint unit groups: a polynomial-time parsimony test

Status: informal, not independently audited. All results are unconditional. None of them uses the Qiao–Zhang manuscript.

## The problem

A B-system for a fixed bilinear map B: F^m × F^n → F^p is a system Σ a_ij B(u_i, v_j) = c with shared unknowns. These are the objects of Manin's Conjecture 7.2 and of the bilinear compiler. Its symmetry group is

  G_B = {(A, D) ∈ GL_m(F) × GL_n(F) : B(Au, Dv) = B(u, v) for all u, v}.

The package BilinearSystemsWithoutUniqueSolutions proved that, over F_q and assuming P ≠ NP, counting B-system solutions admits a parsimonious reduction from #SAT iff G_B(F_q) = 1. It left open which forms over F_2 have G_B = 1. This note answers that in algebraic terms and makes the criterion decidable in polynomial time.

The tool is the adjoint algebra of B, used systematically by Wilson and by Brooksbank–Wilson for p-groups and bilinear maps (no theorem numbers are cited here, since none was opened):

  Adj(B) = {(X, Y) ∈ M_m(F) × M_n(F) : B(Xu, v) = B(u, Yv) for all u, v},

with product (X₁,Y₁)(X₂,Y₂) = (X₁X₂, Y₂Y₁).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | (A, D) ↦ (A, D⁻¹) is a group isomorphism G_B → Adj(B)^×. | proved (standard; credited) |
| 2 | Over a finite field F_q: G_B = 1 iff q = 2 and Adj(B) ≅ F_2^r as rings (Boolean) for some r ≥ 1. | proved |
| 3 | Equivalently, over F_2, G_B = 1 iff B is an orthogonal sum B = B_1 ⊥ … ⊥ B_r with Adj(B_i) = F_2 for each i and no nonzero adjoint pair between distinct summands. | proved |
| 4 | Given B (as p matrices of size m × n over F_q), deciding G_B = 1 takes polynomially many field operations and uses only linear algebra: compute a basis of Adj(B), then test commutativity and idempotency of the basis elements. | proved |
| 5 | \|G_B\| = q^{dim J}·∏_i \|GL_{n_i}(F_{q^{e_i}})\| when Adj(B)/J ≅ ∏ M_{n_i}(F_{q^{e_i}}), where J is the radical. It is computable in randomised polynomial time (deterministic polynomial time for fixed characteristic). | proved, modulo standard Wedderburn-decomposition algorithms over finite fields |
| 6 | Edge-case correction to BilinearSystemsWithoutUniqueSolutions §1: "G_B = 1 forces B nondegenerate" fails only for the zero form on F_2 × F_2 (m = n = 1). There G_B = GL_1(F_2)² = 1. The unipotent construction in that proof needs rad_L ≠ F^m. | proved; harmless (that form has no content) |

Examples:
- uv on F_2: Adj = F_2, so G_B = 1.
- Coordinatewise product F_2^r × F_2^r → F_2^r: Adj ≅ F_2^r, so G_B = 1.
- F_4-multiplication: Adj ≅ F_4, so G_B ≅ C_3.
- Dot product on F_2^n: Adj ≅ M_n(F_2), so G_B ≅ GL_n(F_2).

## Why this is not a tensor-isomorphism question

G_B is the stabiliser of B under GL_m × GL_n with the output space fixed pointwise. Because the output mode is fixed, the defining equations X B_k = B_k Y are linear, so G_B is the unit group of a linear algebra. This sits below the TI level. By contrast, the stabiliser of B with GL_p also acting on the output mode is a genuine 3-tensor stabiliser. That one is computable in q^{O(m+n+p)} by Qiao–Zhang Thm 8.1, and no polynomial bound is known for it.

## Open questions

- Asymptotic density of forms with G_B = 1 over F_2, as a function of (m, n, p).
- A box analogue over Z: the earlier package shows (−1, −1) ∈ G_B always. Which box-preserving subgroups are trivial?

## Credits

J. B. Wilson and P. A. Brooksbank (adjoint algebras of bilinear maps); the parsimony criterion is from the package BilinearSystemsWithoutUniqueSolutions; F. Manin (Conjecture 7.2).
