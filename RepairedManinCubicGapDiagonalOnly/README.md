# RepairedManinCubicGapDiagonalOnly

**Summary.** This package studies the repaired Left to Solve statement `wp-manin-conjecture` (RM). The repairs are n ≥ 2, a finite exceptional set Gs, and ρ = rank Pic(X) (RM-strict) or ρ existential (RM-weak). We restrict to cubic hypersurfaces in the gap 4 ≤ n ≤ 8, below the general circle-method range n ≥ 9.

The findings are as follows.
- **Diagonal cubics.** RM-strict holds unconditionally for every diagonal cubic with n ≥ 7, so in particular for diagonal cubic sixfolds (8 variables) and sevenfolds (9 variables). The input is Vaughan's eight-cubes minor-arc estimate, in the box form recorded by Heath-Brown.
- **General nonary cubics (n = 8).** Hooley's unconditional theorem only covers boxes that avoid the Hessian. We prove that RM-strict with the Hardy–Littlewood constant is *equivalent* to a Hessian-layer bound (HL). No source proves (HL) for a non-diagonal form.
- **Conditional results.** Every conditional result in the gap rests on analytic continuation and a Riemann hypothesis for Hasse–Weil L-functions of degree 10 or 42. These are the L-functions of abelian 5-folds and 21-folds coming from hyperplane sections. Among the inputs treated as established here, only GRH for Dirichlet L-functions concerns L-functions at all, and it does not reach these. So no conditional case becomes unconditional.

## Main theorems (full proofs in Proof.md)

- **Lemma 1.3 (box → Lean count).** If N(P) ~ A·P^{n−2} with A > 0, then countFn F ∅ (n−2)(B) ~ (A/(2ζ(n−2)))·B. This gives RM-strict with ρ = 1, and RM-weak exactly for ρ ∈ {0, 1}.
- **Theorem 2.1 (regime: diagonal F, every n ≥ 7, unconditional).** Let F = Σ a_i x_i³ with a_i ∈ Q^×, and assume the file's density hypothesis. Then RM-strict holds with Gs = ∅, ρ = 1 = rank Pic(X), and c = 𝔖·J/(2ζ(n−2)) > 0.
- **Theorem 3.2 (regime: (n, d) = (8, 3), every smooth F).** Assume Hooley's localized nonary asymptotic. Then RM-strict with the Hardy–Littlewood constant holds if and only if the integer zeros in a conical ε-neighbourhood of the real Hessian locus number o_{ε→0}(1)·P^6.
- **Theorem 4.1 (no discharge).** We list the hypotheses of Hooley (octonary; Waring), Heath-Brown (HW_n), Wang (2021) and Grimmelt–Sawin. None of them follows from Bhargava–Burungale, ETH false, VP ≠ VNP, NL = UL, RH and Dirichlet GRH, Alpöge et al.'s abc/Vojta, or the Cogentic and OpenAI 11-24 results.
- **Corollary 4.2 (conditional).** RM-strict holds:
  - at n = 7 for every smooth F, under degree-42 HW together with (HL);
  - at n = 6 for diagonal F, under HW_6.

## Table

| (n, d) region | previously known | ours | status |
|---|---|---|---|
| (7, 3) diagonal | box asymptotic for 8 diagonal cubic variables (Vaughan 1986; stated by Heath-Brown 1998) | RM-strict and RM-weak in the Lean encoding, c = 𝔖J/(2ζ(5)) > 0 | proved, modulo citing Vaughan's estimate |
| (8, 3) diagonal | power-saving box asymptotic (Hua, Weyl) | RM-strict and RM-weak | proved |
| (8, 3) general | Hooley: Hasse principle; asymptotic only for boxes avoiding Hessian zeros | RM-strict ⇔ Hessian-layer bound (HL) | open, reduced to (HL) |
| (7, 3) general | Hooley 2014/15, conditional on RH for degree-42 L-functions of cubic fivefolds; Hessian-avoiding | needs HW and (HL); not discharged by any input we treat as established | conditional |
| (6, 3) diagonal | lower bound of the right order (Vaughan 1989); asymptotic under HW (Hooley 1986) | not discharged | open / conditional |
| (5, 3) diagonal | Wang 2021, conditional on four hypotheses; planes must go into Gs | not discharged | open / conditional |
| (4, 3), (5, 3), (6, 3) general | nothing | — | open |

**Status:** written proof, not independently audited. Theorem 2.1 relies on Vaughan's minor-arc estimate, which we cite but did not re-derive. Theorem 3.2 relies on Hooley's localized theorem as reported in the literature; we could not read the original texts. **Score: 5/10.** Nothing here is a genuine mathematical first. The diagonal cases are classical counts, stated here for the first time in the repaired Lean encoding. The Hessian-layer reduction is a precise, but modest, sharpening of the obstruction.

## Exact open region for cubics

- **General smooth F:** open for 3 ≤ n ≤ 8. Within that range, n = 8 is reduced to (HL), and n = 7 to HW together with (HL).
- **Diagonal F:** open for 3 ≤ n ≤ 6.

## Open questions

1. Prove (HL) for a single non-diagonal nonary cubic, for example the sum of three ternary forms each defining a smooth plane cubic. Alternatively, read Hooley's nonary III to check whether the Hessian condition can be dropped from his box result.
2. Is there an n ≥ 4 cubic whose motive makes the HW-type L-functions known? Possibilities are CM-type sections or sections whose intermediate Jacobians are products of elliptic curves. One such cubic would give an unconditional specific-F case at n = 6 or 7.
3. For the diagonal cubic at n = 6, an upper bound N(P) ≪ P^4 would settle RM-weak (ρ ∈ {0, 1}) up to the constant. Even this is open.

## Credits

- Statement: @whiteblueman (Left to Solve `wp-manin-conjecture`). Refutation of the unrepaired statement: @fisherTURBOSACADO.
- Mathematics: C. Hooley; D. R. Heath-Brown; R. C. Vaughan; L.-K. Hua; S. L. Rydin Myerson; V. Y. Wang; L. Grimmelt and W. Sawin; A. Grothendieck (Lefschetz for Pic); H. Clemens and P. Griffiths, A. Collino, J. Murre, J. Achter, S. Casalaina-Martin and C. Vial (intermediate Jacobians); E. Peyre (constant).
- Companion package: RepairedManinHoldsInCircleMethodRange (n ≥ 9 and the weight-transfer lemma).
