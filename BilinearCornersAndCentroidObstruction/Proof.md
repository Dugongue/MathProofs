# Proofs

## Theorem 1

**(a)** Proposition 7.7 asks for an integral L: Z^p → Z with L∘B of rank one. A rational λ with rank λ∘B = 1 can be scaled to a primitive integral functional with the same rank. Conversely an integral L is rational. Both conditions say "the third-slot slice space contains a rank-one matrix".

**(b)** Remark 7.10(2) asks for decompositions Q^m = L ⊕ S and Q^n = L′ ⊕ S′ with L = Qe and L′ = Qf one-dimensional, B(L, S′) = 0, B(S, L′) = 0 and B(e, f) ≠ 0.

(⇒) Let v = αf + s′. Then B(e, v) = αB(e, f), so B(e, ·) has rank one and kernel S′. Symmetrically B(·, f) has rank one and kernel S.

(⇐) Given a rank-one pair, put S′ = ker B(e, ·) and S = ker B(·, f), both of codimension one. Since B(e, f) ≠ 0, we have f ∉ S′ and e ∉ S. So Q^n = Qf ⊕ S′ and Q^m = Qe ⊕ S. Moreover B(e, S′) = 0 and B(S, f) = 0 by construction, and B(e, f) ≠ 0. ∎

## Theorem 2

Choose L primitive, and change bases of Z^p, Z^m and Z^n unimodularly so that L is the first coordinate and L∘B = c·u_1v_1 with c ≠ 0. This is possible because an integral rank-one matrix is c·abᵀ with a, b primitive. Manin's map sends a Q-DIFF instance Σ a^{(q)}_{ij}x_iy_j = c_q to the system (7.8), Σ a^{(q)}_{ij}B(u_i, v_j) = c_q B(e_1, e_1). It has the same index set of pairs (i, j) and the same rows q.

*Completeness:* u_i = x_ie_1 and v_j = y_je_1.

*Soundness:* the first coordinate reads c Σ a u_{i1}v_{j1} = c·c_q; cancel c.

So any undecidable class of Q-DIFF instances with at most r pairs and s rows maps to an undecidable class of Q-BLIN(B) instances with at most r pairs and s rows. Hence ρ(B) ≤ ρ_1 and σ(B) ≤ σ_1. The rank-one-pair bound is §5 of QuantitativeBilinear.md, whose proof is restated in its own terms there. ∎

## Theorem 3

Since K is a field, Q^m, Q^n and Q^p are K-vector spaces, so their Q-dimensions are multiples of d.

*Third slot.* The left kernel N = {u : λB(u, v) = 0 for all v} is K-stable: λB(αu, v) = λB(u, αv) = 0. So dim_Q N is a multiple of d, and rank λ∘B = m − dim N ≡ 0 (mod d). In particular the rank is never 1.

*First slot.* v ↦ B(e, v) is K-linear, because B(e, αv) = αB(e, v). Its image is a K-subspace of Q^p, so the rank is a multiple of d. The second slot is symmetric.

So no slice has rank one, and neither Theorem 1(a) nor Theorem 1(b) can hold.

*Applies to B_{O_K}.* With K acting by multiplication, B(αu, v) = αuv = B(u, αv) = αB(u, v).

*Applies to A ⊗ B.* Let A = B_{O_K} as in Remark 7.10(1). Let K act on the O_K-factor of all three spaces. Then (A ⊗ B)(αu, v) = α(A ⊗ B)(u, v), and the same holds on the right. ∎

## Theorem 4

The rank-≤1 locus in P(Q̄^{m×n}) is the Segre variety, of dimension m + n − 2. The slice space is a linear subspace of projective dimension p − 1. By the projective dimension theorem these meet when (p − 1) + (m + n − 2) ≥ mn − 1, that is, when p ≥ (m − 1)(n − 1) + 1.

The intersection is defined over Q. A Galois-stable single Q̄-point is fixed by Gal(Q̄/Q), so it is rational.

For K = Q(√δ) with B = B_{O_K} we have m = n = p = 2. Each slice λ∘B is the trace form (u, v) ↦ Tr(βuv), with β determined by λ. Its determinant is a nonzero constant times N_{K/Q}(β), a binary quadratic form in λ that is anisotropic over Q. Over Q̄ it has exactly two zeros, and Galois swaps them. ∎
