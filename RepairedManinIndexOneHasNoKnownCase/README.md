# RepairedManinIndexOneHasNoKnownCase

**Summary.** We study the repaired form of the Left to Solve statement `wp-manin-conjecture`: n ≥ 2, a finite set Gs of forms, and ρ either fixed to rank Pic(X) (strict) or existential (weak). We look at the index-one case d = n, which starts with smooth cubic surfaces. For these the height in the file is exactly the anticanonical height, since e = n+1−d = 1.
- Accumulating lines never block the repaired statement. They form a proper closed subset that one form removes.
- For cubic surfaces, the repaired statement is exactly Manin's conjecture, constant unspecified, for every smooth cubic surface with a rational point.
- The choice of open set does not affect the exponent.
- The weak form, with ρ free, is no easier than the strict form: every instance of either implies a linear-growth upper bound that is open for every smooth cubic surface over ℚ.
- A December 2026 literature check (arXiv, journals, the Hexagon server, Left to Solve) finds no smooth cubic surface and no smooth index-one hypersurface of dimension ≥ 3 for which the statement is known.

## Main theorems (full proofs in Proof.md)

- **Theorem 1 (index one, all n ≥ 3).**
  - e = 1.
  - An admissible open set contains no rational point of a rational line, because a line carries ≫ B² points.
  - The lines of X form a proper closed subset Λ defined over ℚ. This is a free-curve argument: −K_X·ℓ = 1 < 2.
  - Under the density hypothesis, one form g gives a nonempty U ⊂ X ∖ Λ.
  - For n ≥ 4, ρ = 1 by Lefschetz.
  - Aut(X) is finite, ρ = 1 rules out fibrations, and the universal torsor is the affine cone. Only the circle method remains, and it needs far more than d+1 variables.
- **Theorem 2 (cubic surfaces).**
  - (a) The density hypothesis holds if and only if X(ℚ) ≠ ∅ (Segre–Manin–Kollár).
  - (b) *Exponent rigidity.* With no rational line, N_U = N_{X∖lines} + O(B^{2/3+ε}) for every finite Gs; this uses the fact that there are no rational conics. With a rational line, N_U = N_{X∖lines} + O(B) and ρ ≥ 2, so c and k do not depend on U.
  - (c) With two skew rational lines, Slater–Swinnerton-Dyer forces k ≥ ρ−1 in any weak witness.
  - (d) RM-weak(X) implies N(B) ≪ B(log B)^A. The records are B^{12/7+ε} (Salberger), and B^{4/3+ε} with three coplanar rational lines (Heath-Brown).
- **Corollary 3.** For n = d = 3, RM-strict is Manin's conjecture for smooth cubic surfaces over ℚ with a rational point, with c > 0 unspecified. It is open for every such surface.

## Table

| (n, d) region | previously known | ours | status |
|---|---|---|---|
| (3, 3) cubic surfaces | no smooth case known (Santens 2026; Tanimoto 2605.09896); lower bound B(log B)^{ρ−1} with two skew rational lines (Slater–Swinnerton-Dyer; Frei–Sofos); upper bounds B^{12/7+ε}, or B^{4/3+ε} with three coplanar lines | RM ⇔ Manin's conjecture for X with X(ℚ) ≠ ∅; exponent independent of U; weak ⇒ open linear growth; weak = strict up to "too large exponent" under two skew lines | open; written proof, not independently audited |
| (4, 4) quartic threefolds | nothing; potential density (Harris–Tschinkel); numerics (Elsenhans–Jahnel) | ρ = 1; lines removable by one form; only the circle method applies, with 5 variables against ≥ 30 needed | open |
| (n, n), n ≥ 5 | nothing | same reduction; Birch needs n+1 > (n−1)2^n | open |
| index one, any specific F, n ≥ 3 | no case known | no new case | open |

**Open region from this package:** every (n, n) with n ≥ 3, for every specific F. Within index one, RM is known only for n = d = 2, the plane conics.

**Status:** written proof, not independently audited. Score 4.5/10. This is a map and a set of reductions; no new case of Manin's conjecture is proved.

## Open questions

1. Manin-order lower bound over ℚ for a smooth cubic surface with exactly one rational line and ρ = 2. Slater–Swinnerton-Dyer and Frei–Sofos need two skew lines.
2. Quartic threefolds: can the anticanonical conics, which form a covering family with a-invariant 1, change the exponent of log B on every open set? Or do they change only the constant, which RM does not see? Gao (arXiv 2610.23024) sets index-one threefolds aside in his non-density result.
3. A linear-growth bound N(B) ≪ B(log B)^A for one smooth cubic surface over ℚ. By Theorem 2(d) this is necessary for either form of RM.

## Credits

- Left to Solve statement: @whiteblueman (`wp-manin-conjecture`). Earlier refutation of the unrepaired statement: @fisherTURBOSACADO.
- Mathematics cited: Yu. I. Manin; Franke–Manin–Tschinkel; Peyre; B. Segre; J. Kollár; Slater–Swinnerton-Dyer; D. R. Heath-Brown; P. Salberger; C. Frei and E. Sofos; T. Browning; Bombieri–Pila; Matsumura–Monsky; Grothendieck (Lefschetz); B. J. Birch; Marmon–Vishe; Browning–Prendiville; S. L. Rydin Myerson; Harris–Tschinkel; Elsenhans–Jahnel; T. Santens; S. Tanimoto; U. Derenthal; R. Gao; Chan–Koymans–Rome–Santens.
