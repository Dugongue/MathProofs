# Hilbert's tenth problem over K[z] with curve fibres: exactly as hard as Mordell–Weil ranks

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Question

Over Q̄[z] (equivalently C[z]), Hilbert's tenth problem is decidable for systems whose generic fibre over the rational function field has dimension ≤ 1. This was shown in the packages PolynomialPointsOnTwistedTori and PolynomialSectionsOfHyperbolicCurveFamilies, modulo cited effective function-field inputs. What happens over K[z] for a number field K, where the constants are no longer algebraically closed?

## Results

PR_d(K): solvability in K[z] of systems over K[z] with generic fibre dimension ≤ d. CURVE(K): existence of a K-point on a curve over K. D_2(K): two-unknown equations over K. RANK(K): Mordell–Weil ranks of elliptic curves over K. V_d(K): existence of K-points on varieties of dimension ≤ d.

| # | Statement | Status |
|---|---|---|
| Thm 1 | V_d(K) ≤_T PR_d(K); a system without z is K[z]-solvable iff it is K-solvable (evaluate at z = 0). Same over any subring containing 0, e.g. Z[z] | PROVED, elementary |
| Thm 2 | PR_1(K) ≤_T CURVE(K). Every component type except hyperbolic is decided outright: line type by Galois-equivariant partial fractions; tori by relation lattices and Galois-fixed cosets. Hyperbolic components reduce to K-points on a curve parametrising bounded-degree sections | PROVED, modulo the cited effective function-field inputs of PolynomialSectionsOfHyperbolicCurveFamilies |
| Cor 3 | PR_1(K) ≡_T CURVE(K) ≡_T D_2(K), uniformly in K | PROVED, same inputs |
| Cor 4 | RANK(K) ≤_T PR_1(K) unconditionally; **PR_1(K) ≡_T RANK(K)**: H10 over K[z] with curve fibres is decidable exactly when Mordell–Weil ranks over K are computable | CONDITIONAL on the announced statement EffectiveMordell.lean (Plane, PlaneGenus) (Alpöge and coauthor, Dec 2026; statement released without proof), via TwoUnknownEquationsAndMordellWeilRanks |
| Cor 5 | V_2(K) ≤_T PR_2(K): fibre dimension 2 over K[z] already contains rational points on all surfaces over K, including those of log Kodaira dimension ≤ 1 that no announced statement reaches | PROVED (reduction); decidability OPEN |
| Cor 6 | Over Z[z]: the least undecidable generic fibre dimension is ≤ ν(Z) ≤ 11; D_2(Z) ≤_T PR_1(Z[z]) | PROVED; PR_1(Z[z]) itself OPEN (integrality of Pell powers) |

## Comparison

Over Q̄[z] the curve-fibre case is decidable. Fibre dimension 2 is open there for geometric reasons (products of Pell tori, Masser–Zannier families). Over K[z] the curve-fibre case is already exactly the Mordell–Weil rank problem over K. The announced effective Mordell removes genus ≥ 2. It leaves genus 1 (rank and Sha) untouched, and so does no other announced statement.

## Known versus new

- KNOWN: Denef's undecidability of H10 over K[z]; effective Mordell over function fields of characteristic 0; Manin–Grauert; de Franchis; relation lattices (Masser, Ge); Sun's eleven unknowns.
- NEW (not found in the literature we searched): the equivalence PR_1(K) ≡_T D_2(K) and its conditional form PR_1(K) ≡_T RANK(K). The evaluation trick of Theorem 1 is elementary and probably folklore.

## Weakest step

The hyperbolic case (b1) of Theorem 2 inherits the cited effective function-field inputs, and uses that the bounded-degree sections form a variety of dimension ≤ 1 (Manin–Grauert in the non-isotrivial case, de Franchis in the isotrivial case).

## Open questions

1. PR_1(Z[z]) and PR_1(O_K[z]): which powers of a Pell unit over K[z] have integral coefficients? This is a p-adic question at finitely many primes.
2. PR_2(K): even the surface part (V_2(K)) is beyond all announced statements.
3. Is PR_1(Q) decidable unconditionally? By Cor 3 this is the same as two-unknown Diophantine equations over Q.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. J. Denef (Diophantine problem for polynomial rings). A. N. Parshin, S. Arakelov, L. Szpiro, P. Vojta, M. Kim (effective Mordell over function fields). Y. Manin, H. Grauert (Mordell over function fields). M. de Franchis. D. Masser; G. Ge (relation lattices). Z.-W. Sun (eleven unknowns). Companion packages in this repository: PolynomialPointsOnTwistedTori, PolynomialSectionsOfHyperbolicCurveFamilies, TwoUnknownEquationsAndMordellWeilRanks, ProductsOfPellToriOverPolynomialRings.

Proofs: [Proof.md](Proof.md).
