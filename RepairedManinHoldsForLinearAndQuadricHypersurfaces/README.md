# RepairedManinHoldsForLinearAndQuadricHypersurfaces

**Summary.** The Left to Solve statement `wp-manin-conjecture` (by @whiteblueman) has an accepted Lean "refutation", but it is a dimension-zero artifact. After repair (n ≥ 2, a finite set Gs, and ρ = rank Pic X), we call the statement RM.

This package does three things:

1. It settles the fidelity of RM against Manin's conjecture.
2. It gives a draft Lean statement of RM in which ρ is computable, including the cubic-surface case via the 27 lines.
3. It proves RM in full for all hypersurfaces of degree d ≤ 2 and all n ≥ 2, with the anticanonical exponent e = n+1−d checked in each case.

For d ≤ 2 the asymptotic holds on X itself and is unchanged by every finite Gs that leaves a survivor.

## Main theorems (full proofs in Proof.md)

For n ≥ 2, d ∈ {1, 2}, F smooth with Zariski-dense rational points, and Gs = ∅ (or any finite Gs with a survivor):

- **Thm 1 (d = 1, Schanuel).** countFn ~ c B, with e = n and ρ = 1. The constant is c = vol(K∩V)/(2ζ(n)·det Λ).
- **Thm 2 (conics).** countFn ~ c B, with e = 1 and ρ = 1. The proof is elementary: a quadratic parametrization, a bounded gcd, and primitive points in congruence classes.
- **Thm 3 (split quadric surfaces, det F a square).** countFn ~ c B log B, with e = 2 and ρ = 2. The proof is elementary and works in arbitrary rational coordinates: a uniform hyperbola count over the Segre parametrization. For x₀x₃ = x₁x₂ it gives c = 144/π⁴.
- **Thm 4 (non-split quadric surfaces).** countFn ~ c B, with e = 2 and ρ = 1. It uses Heath-Brown's delta method (1996). Sharp max-norm boxes are reached by smoothing on dyadic shells, primitivity by Möbius inversion.
- **Thm 5 (quadrics, n ≥ 4).** countFn ~ 𝔖J B/(2ζ(n−1)), with e = n−1 and ρ = 1 (Lefschetz). It uses Birch (1962) on sharp boxes plus Möbius inversion.
- **Thm 6 (robustness).** Every finite Gs with a survivor gives the same asymptotic and the same constant. The removed hypersurface sections contribute o(main term), by Pila's bound and by the absence of Q-lines in the non-split case.
- **Fidelity (Section 1).** The height normalization is correct, the density hypothesis is correct, and the ρ−1 truncation is harmless. RM-weak is equivalent to "some B(log B)^k asymptotic on a principal open". The remaining gaps are:
  - c is not pinned to Peyre's constant;
  - U ranges over principal opens, which is settled for d ≤ 2;
  - the exceptional set is closed rather than thin, which matters only for d ≥ 3.

## Table

| (n, d) region | previously known | ours | status |
|---|---|---|---|
| d = 1, n ≥ 2 | Schanuel 1979 (P^{n−1}, standard coordinates) | RM-strict and RM-weak in the Lean normalization, any linear F; c explicit | written proof, not independently audited |
| d = 2, n = 2 | classical (conic ≅ P¹) | full elementary proof, any F, gcd and congruence classes handled | written proof, not independently audited |
| d = 2, n = 3, det square | P¹×P¹ toric / Heath-Brown 1996 (smooth weights) | elementary proof in arbitrary rational coordinates, sharp box, B log B | written proof, not independently audited |
| d = 2, n = 3, det non-square | Heath-Brown 1996 (smooth weights); FMT 1989 (its own height) | transfer to the sharp max-norm box and to primitive vectors | written proof, not independently audited |
| d = 2, n ≥ 4 | Birch 1962; Heath-Brown 1996 | Möbius and exponent check; ρ = 1 | written proof, not independently audited |
| all d ≤ 2 | not stated for principal opens | Thm 6: every finite Gs | written proof, not independently audited |
| d ≥ 3 | circle-method range (Birch and successors) | not treated here | open below the circle-method range, including all smooth cubic surfaces |

**Novelty, stated honestly.** Every asymptotic here is classical in substance. The new parts are:

- the single theorem covering the Lean encoding for all d ≤ 2, in arbitrary rational coordinates with the max-norm height;
- the robustness statement in U (Thm 6);
- the computable ρ for the draft Lean statement.

Status: **written proof, not independently audited.** Score 4.5/10.

## Open questions

1. Is c in Theorems 2–4, for general rational coordinates, equal to Peyre's constant for the max-norm metric? We expect yes, by Peyre 1995 and equidistribution on flag varieties, but we do not check it here.
2. For d ≥ 3, is there a smooth Fano hypersurface where the closed-set version of Manin's conjecture fails, but the thin-set version holds?
3. Build the draft Lean statement and prove Theorem 1 in Lean, which needs only Mathlib's lattice-point and Möbius tools.

## Credits

- Statement: @whiteblueman (Left to Solve `wp-manin-conjecture`).
- Refutation of the unrepaired version: @fisherTURBOSACADO.
- Mathematics: Yu. I. Manin; J. Franke, Yu. I. Manin and Yu. Tschinkel; E. Peyre; S. H. Schanuel; H. Davenport; B. J. Birch; D. R. Heath-Brown; J. Pila; J.-P. Serre; V. V. Batyrev and Yu. Tschinkel; C. Le Rudulier; B. Lehmann, A. K. Sengupta and S. Tanimoto.
