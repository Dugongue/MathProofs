# Hilbert's tenth problem over Z[z] with curve fibres: decidable under the announced abc, with no rank oracle

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

## Question

PR_1(R) denotes Hilbert's tenth problem over the polynomial ring R for systems over R whose generic fibre (over Frac(R)(z)) has dimension ≤ 1. The package PolynomialRingsOverNumberFieldsCurveFibres proved PR_1(K) ≡_T D_2(K) for number fields K; under the announced abc this is ≡_T RANK(K), the computability of Mordell–Weil ranks (index package AnnouncedAbcCrossoverIndexAndDependencyWeb, Theorem 2). Its open question 1 asked about integral coefficients: Z[z] and O_K[z]. This package answers it.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1 | Pell integrality: for D ∈ O_K[z] non-square and a Pell unit ε of K[z][√D], the set {n : ε^n ∈ O_{K,S}[z] + O_{K,S}[z]√D} is a subgroup NZ of Z (N = 0 allowed), and N is computable | PROVED, unconditional, elementary (Gauss valuations, residue field a global function field) |
| Prop 2 | Integrality on line-type and torus-type components: for a component of line type, split-torus type or twisted-torus type, the set of its K[z]-points with coefficients in O_{K,S} is decidable (empty or not); the conditions are, prime by prime, Presburger conditions on the exponents and the parameter | PROVED, unconditional (sketch-level in the multi-generator torus case, see weakest step) |
| Thm 3 | **PR_1(Z[z]) is decidable conditionally on AbcInequalityRationals alone; PR_1(O_{K,S}[z]) is decidable, uniformly in (K, S), conditionally on AbcInequalityFields alone.** Plus the cited unconditional function-field inputs of PolynomialSectionsOfHyperbolicCurveFamilies | CONDITIONAL on the announced statements AbcInequalityRationals.lean / AbcInequalityFields.lean (L. Alpöge and coauthor, Dec 2026; statement released without proof) |
| Cor 4 | Contrast: PR_1(Q[z]) ≡_T RANK(Q) (conditional on abc), while PR_1(Z[z]) is decidable (conditional on abc). Integral coefficients remove the rank wall, exactly as D_2(Z) versus D_2(Q) | CONDITIONAL, as Thm 3 |
| Cor 5 | The least undecidable generic fibre dimension μ(Z[z]) satisfies 2 ≤ μ(Z[z]) ≤ ν(Z) ≤ 11; fibre dimension 2 contains integral points on all affine surfaces over Q, including sums of three cubes | lower bound CONDITIONAL on AbcInequalityRationals; upper bound PROVED (evaluation at z = 0, Sun) |
| Unconditional part | Every ingredient except integral points on genus ≥ 2 coefficient curves is unconditional. So PR_1(Z[z]) ≤_T "rational points on curves of genus ≥ 2 over Q", unconditionally | PROVED (modulo the cited function-field inputs) |

## Mechanism

Two abc inequalities act in two directions. In the z-direction the function-field abc (Mason–Stothers) and effective function-field Mordell bound the degree of polynomial sections on hyperbolic components; this is unconditional and is the same over Q̄[z], K[z] and Z[z]. In the coefficient direction, the sections of bounded degree form an affine variety Y_N of dimension ≤ 1 over K, and Z[z]-solutions are the integral points Y_N(Z). Integral points on affine curves are effective for genus 0 and 1 (Baker, Baker–Coates, Poulakis–Voskos) and for genus ≥ 2 they are among the rational points, which the announced abc makes computable (Elkies). No rank enters: genus-one integral points are bounded by Baker–Coates without knowing the Mordell–Weil group. Over Q[z] the same Y_N must be searched for rational points, and genus one costs exactly RANK(Q).

The non-hyperbolic components (line, split torus, twisted torus) carry infinite families with unbounded degree. Their integrality is decided by the Gauss valuation at each prime p dividing a denominator: the residue field is a global function field over F_p, discrete logarithms there are linear in the exponents, and the higher p-adic levels see the exponents only modulo a power of p.

## Known versus new

- KNOWN: Denef (H10 over Z[z] undecidable); Elkies (abc ⇒ effective Mordell); Surroca; Baker, Coates, Baker–Coates; Poulakis–Voskos, Alvanos–Bilu–Poulakis (genus-0 integral points); Mason–Stothers; effective function-field Mordell (Parshin, Arakelov, Szpiro, Vojta, Kim); Masser, Ge (relation lattices); Presburger.
- NEW (no prior statement found in a limited search): Lemma 1 as stated, Prop 2, Theorem 3 and the contrast Cor 4.

## Weakest step

1. Prop 2 for twisted-torus components with unit group of rank ≥ 2: the tropical (valuation-polyhedron) case split followed by residue equations is written for one torus coordinate u ranging over a coset of a finitely generated group; residue equations in one variable are reduced to discrete logarithms. Written carefully for rank 1 (Pell), outlined for higher rank.
2. Theorem 3 inherits the cited function-field degree bound on hyperbolic components (PolynomialSectionsOfHyperbolicCurveFamilies) and the claim dim Y_N ≤ 1.
3. Integral points on non-plane affine curves are reduced to the plane algorithms through a birational projection (Proof.md §3); the genus-0 algorithms are cited, not re-verified.

## Open questions

1. PR_2(Z[z]): fibre dimension 2 contains D_3(Z) and hence sums of three cubes (Campana-special), beyond every announced statement.
2. Explicit N in Lemma 1 in terms of D: only the structure (finite order in the residue unit group times a p-power) is given.
3. Function-field side of the open Euclidean powerful cell: over k[z], Mason bounds the cube part of solutions of at² + bt + c = x²y³ by deg y ≤ deg a + 4·deg(b² − 4ac) − 2, while over Z the cube part is unbounded (t² − 1 = y³s² from Pell). Recorded, not developed here.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals, AbcInequalityFields). N. Elkies; A. Surroca; A. Baker; J. Coates; D. Poulakis, E. Voskos; P. Alvanos, Yu. Bilu; R. C. Mason; W. W. Stothers; A. N. Parshin; S. Arakelov; L. Szpiro; P. Vojta; M. Kim; D. Masser; G. Ge; J. Denef; Z.-W. Sun; M. Presburger. Companion packages: PolynomialRingsOverNumberFieldsCurveFibres, PolynomialSectionsOfHyperbolicCurveFamilies, PolynomialPointsOnTwistedTori, AnnouncedAbcCrossoverIndexAndDependencyWeb.

Proofs: [Proof.md](Proof.md).
