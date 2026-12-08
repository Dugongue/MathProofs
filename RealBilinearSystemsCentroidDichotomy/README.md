# Real solvability of fixed-form bilinear systems: the centroid decides

Status: written proof, not independently audited.

Fix a nonzero integral bilinear map B: Z^m × Z^n → Z^p and consider systems of B-rows Σ a_{ij} B(u_i, v_j) = c (Manin's Conjecture 7.2 language), asked over the reals. The earlier package RealBilinearSystemsAndExistentialTheory had three pieces: ∃R-completeness when the centre of the adjoint ring has a real point, equivalence with the complex Nullstellensatz HN_ℂ for complex-type forms, and an example showing that the centre does not decide. It conjectured a dichotomy. This package proves it. The deciding invariant is the **centroid** of B, not the centre.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Cent(B) ⊆ centre of the adjoint ring. An element X of the real centre lies in the real centroid iff L_X ⊗ 1 preserves ker(U ⊗ V → W). B is of complex type iff the real centroid has no real character. | PROVED |
| 2 | **Dichotomy.** If Cent(B) ⊗ ℝ has a real character, real solvability of B-systems is ∃R-complete, with or without a box. Otherwise B is of complex type and real solvability is ≡_p HN_ℂ (so it is in AM under GRH). | PROVED |
| 3 | The case is decidable from B: some number-field factor of Cent(B) ⊗ Q (mod radical) has a real embedding. | PROVED |
| 4 | Examples: uv, quaternion multiplication and the earlier form B_K (centre Z[i], centroid Z) are ∃R-complete; complex multiplication is HN_ℂ-equivalent. | PROVED |
| 5 | Over ℂ, solvability of B-systems is ≡_p HN_ℂ for every B (no dichotomy). | PROVED |
| 6 | **The box breaks complex type.** For complex multiplication B_ℂ, box-bounded real solvability is ∃R-complete, whereas unbounded real solvability is ≡_p HN_ℂ. | PROVED |
| 7 | Box-bounded real solvability is ∃R-complete for every nonzero B. | CONJECTURE (proved in case (i) and for B_ℂ) |

## Ideas

- **Centroid rows.** For each element κ = Σ κ_{ij} e_i ⊗ f_j of an integral basis of ker(U ⊗ V → W), the row Σ κ_{ij} B(x_i, b_j) = 0 pairs the columns of a compiled ring variable with frame unknowns. Together these rows cut the compiled ring from the centre down to the centroid, independently of the frame. A real character of the centroid then turns ring solutions into real solutions.
- **No character.** If there is no real character, Hensel's lemma gives J² = −1 in the centroid, and that is exactly a complex structure on B.
- **The box.** For B_ℂ the row u_0 v_0 = 2N² i pins the frame to a corner of the square, up to the 4-fold symmetry of the box. Two boundary rows (y = N + ix and y + y′ = 2N) then force Im x = 0. The box contributes real inequalities, which the unbounded complex-type problem lacks.

## Known versus not found

- KNOWN and cited: ∃R-completeness of HN_ℝ and of its ball version (Schaefer–Štefankovič); HN_ℂ ∈ AM under GRH (Koiran); centroids of bilinear maps (Myasnikov; Wilson).
- Not found in the literature: the centroid dichotomy for real bilinear systems, and the box-versus-unbounded split for B_ℂ. The search was limited, and the statements rest on the earlier repository packages.
- No separation is claimed. Case (ii) differs from case (i) only if ∃R is not contained in the HN_ℂ class, which is open.

## Weakest step

The real compiler (frame lemma and centre compiler over ℝ) and the reduction from complex-type systems to HN_ℂ are imported from the earlier package. They were re-read, not re-derived line by line.

## Open questions

- Conjecture 7 for general complex-type B. The box is not invariant under the real automorphism group of B, and only B_ℂ's multiplicative modulus was used to pin the frame.
- The analogue over Q or Q_p: whether solvability over F of B-systems matches the existential theory of the residue fields of Cent(B) ⊗ F.

## Credits

F. Manin (Conjecture 7.2); M. Schaefer, D. Štefankovič, J. Cardinal, T. Miltzow (∃R); P. Koiran (HN_ℂ in AM under GRH); A. Myasnikov and J. B. Wilson (centroids of bilinear maps). Builds on the repository packages FeasibleManinBilinearSystems and RealBilinearSystemsAndExistentialTheory.
