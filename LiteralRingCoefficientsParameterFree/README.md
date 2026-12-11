# The literal reading of Manin's Remark 7.10(1): integer constants over a ring are parameter-free Hilbert's tenth problem

**Status.** Informal, not independently audited.

**Problem addressed.** F. Manin, *Rational homotopy type and computability* (Found. Comput. Math. 23 (2023), arXiv:2007.10632), §7, Remark 7.10(1): "the result holds with the integers replaced by any PID R in which Hilbert's tenth problem is undecidable". In the literal reading, unknowns range over R but the coefficients and the right-hand constants are integers. The earlier file [RingCoefficientsAndOutputSize.md §2](../ManinExtensionComplexityAndFibrewise/RingCoefficientsAndOutputSize.md) settled rings with a Z-point, rings retracting onto a finite subring, and torsion-free rings with p = 1, and left open subcase (d): rings with no Z-point, no finite-subring retraction, not finite over Z, for example F_p[x, 1/(x^p − x)]. This package settles that subcase for rigid rings and reduces the remaining positive-characteristic case exactly to one named problem.

## Setting

R is a commutative ring with prime subring P (Z or Z/N). B: Z^m × Z^n → Z^p is a nonzero integral bilinear map and B_R = B ⊗ R. **LIT(R,B)**: given integers a^{(q)}_{ij} and integer vectors c_q ∈ Z^p, decide whether Σ_{ij} a^{(q)}_{ij} B_R(u_i, v_j) = c_q (q = 1..s) has a solution u_i ∈ R^m, v_j ∈ R^n. **H10_P(R)** is parameter-free Hilbert's tenth problem: polynomials with coefficients in P, solutions in R. **H10(R; x)** for a fixed element x means coefficients in P[x].

## Results

**Theorem 1 (p = 1 over any domain).** Let R be a domain and B an integer matrix. If B_R = 0, LIT(R,B) is decidable. Otherwise LIT(R,B) ≡_m H10_P(R).

**Theorem 2 (Frobenius invariance).** If R is a reduced F_p-algebra, then a system with F_p coefficients is solvable in R iff it is solvable in the perfect closure R^perf. So H10_{F_p}(R), and LIT(R,B) for every B, depend only on R^perf.

**Theorem 3 (endomorphisms of the test ring).** Let R_p = F_p[x, 1/(x^p − x)]. Every ring endomorphism of R_p sends x to σ(x)^{p^k} with σ ∈ PGL_2(F_p) and k ≥ 0. Equivalently, End(R_p) = PGL_2(F_p) × Frob^N.

**Theorem 4 (the open subcase, exactly).** LIT(R_p, xy) ≡_m H10_{F_p}(R_p) ≡_m H10(R_p^perf; x), where R_p^perf = F_p[x^{1/p^∞}, 1/(x^p − x)] and the second problem has the constant x.

**Theorem 5 (the answer depends on B, not only on I = ⟨Im B_R⟩).** Let A = Z[z]/(f) with f monic of degree 2 and irreducible mod p, and let B_A: Z² × Z² → Z² be its multiplication table. Then LIT(R_p, B_A) is decidable, although ⟨Im B_A ⊗ R_p⟩ = F_{p²}[x, 1/(x^p − x)] is infinite. In contrast, if some λ ∈ F_p^p makes λ∘(B ⊗ F_p) a form of rank one, then LIT(R_p, B) ≡_m H10(R_p^perf; x), the same problem as in Theorem 4.

**Theorem 6 (rigid rings in characteristic 0: the subcase is undecidable).** Let R = Z[x, 1/(x² − x)]. Then R has no ring map to Z, no finite subring and is not finite over Z, so it lies in subcase (d). End(R) = Aut(R) ≅ S_3, the anharmonic group. Hence H10_Z(R) ≡ H10(R; x), which is undecidable by Koymans–Pagano (arXiv:2412.01768, Theorem 1.1: Hilbert's tenth problem is undecidable over every infinite finitely generated ring). So LIT(R,B) is undecidable for every nonzero integer matrix B (p = 1), and for every B with an integral functional λ such that λ∘B has rank one. More generally, the same conclusion holds for R = Z[x, 1/f(x)] with f squarefree of degree ≥ 2 such that f(c) ≠ ±1 for all c ∈ Z, provided every t ∈ R with f(t) ∈ R^× satisfies x ∈ Z[t, 1/f(t)] (Proposition 6′ in Proof.md).

## Corollaries

- The literal reading has no dichotomy in terms of I. Over one ring R_p, B_A is decidable while xy is equivalent to H10(R_p^perf; x).
- In characteristic p, subcase (d) for p = 1 is exactly parameter-free Hilbert's tenth problem over perfect closures. It is decidable whenever R has a point over its own constant field F_q (retract onto F_q ⊂ R).
- In characteristic 0, subcase (d) is undecidable for every rigid ring (all endomorphisms are automorphisms) by Theorem 6. It is also undecidable for every ring that is hom-equivalent to Z[1/N] or to a number ring (maps both ways). By Koymans–Pagano and Manin's Proposition 7.3, those rings have undecidable parameter-free Hilbert's tenth problem.

## Prior art

Lemma 7.4, Theorem 7.9 and Proposition 7.7 are Manin's. The proofs here check that they survive over an arbitrary domain with integer data. The trick of replacing a parameter by an unknown and then using automorphisms is Manin's Proposition 7.3 (credited there to Jeřábek). The new inputs are the endomorphism computations (Riemann–Hurwitz) and the Frobenius-orbit argument. Eisenträger (arXiv:math/0310224, Theorem 1.2) shows that integrality at a prime is Diophantine over the perfect closure of a global field of characteristic p > 2. As far as we found, that is the only published step towards H10 over perfect closures. Eisenträger–Shlapentokh (arXiv:1306.2669, Theorem 1.1) cover function fields not containing F̄_p, but only finitely generated ones, so perfect closures are not covered.

## Open questions

1. Is H10(R_p^perf; x) undecidable? Equivalently, is LIT(F_p[x,1/(x^p−x)], xy) undecidable? The field version, H10 for F_p(t)^perf, appears to be open as well.
2. In characteristic 0: is parameter-free H10 undecidable for every infinite finitely generated domain, rigid or not? Non-rigid rings without a Z-point that are not hom-equivalent to a number ring are not covered here.
3. For p > 1 and B without a rank-one functional (for example B_{O_K}) over a rigid ring.

## Credits

Builds on [RingCoefficientsAndOutputSize.md](../ManinExtensionComplexityAndFibrewise/RingCoefficientsAndOutputSize.md), [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) and [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md); uses F. Manin (arXiv:2007.10632), P. Koymans and C. Pagano (arXiv:2412.01768), K. Eisenträger (arXiv:math/0310224) and K. Eisenträger and A. Shlapentokh (arXiv:1306.2669).
