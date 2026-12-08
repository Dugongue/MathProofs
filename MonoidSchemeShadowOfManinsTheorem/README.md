# The monoid-scheme (F_1) shadow of Manin's bilinear theorem

**Status: informal, not independently audited.** No computation is used as proof.

Manin's Conjecture 7.2, proved in `BilinearDiophantineUndecidability` (`6ef5a65`), says that bilinear systems Σ a_{ij} B(u_i, v_j) = c over Z are undecidable for every fixed nonzero B. `PortfolioTop30` (`2c33be3`, ManinExtensions §3) adds that two pairing terms per equation suffice. This package asks what survives when only the multiplicative monoid is kept: the F_1, or monoid-scheme, shadow, in which every equation has at most two monomials (Deitmar monoid schemes; binomial ideals).

**Answer.** Monoid equations are decidable over Z and over every field with a decidable power predicate. Over Z they are NP-complete; over Q they lie in NP ∩ coNP. The reason is a semilattice: the admissible zero-patterns of a binomial system form a union-closed family with a computable top element, so one Boolean point controls all solutions. Three monomials per equation already carry full H10. For bilinear systems, the minimal number of pairing terms per equation that carries undecidability depends on whether B itself is an F_1-object. A monomial B needs two terms, and one is decidable. The dot product on Z⁵, which is not monomial, is undecidable with one term.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Support semilattice.** For a binomial system (each equation a·x^α = b·x^β) over a field or over Z, the zero-patterns compatible with the support conditions form a family closed under union. Its top element Z_max is computable in polynomial time, because the support constraints are dual-Horn. The system is solvable iff its torus part at Z_max is solvable. | proved |
| 2 | **Fields.** For every field K, binomial solvability over K reduces, via Smith normal form, to polynomially many queries "is c a d-th power in K?", with each c given as a power product of the constants. So it is decidable over every field with a splitting algorithm: number fields, finitely generated fields, finite fields, R, Q_p. Over Q it is in NP ∩ coNP, and in polynomial time given the factorisations of the constants. | proved |
| 3 | **Integers.** Binomial solvability over Z is NP-complete. Membership: the zero-free part is an integer program with sign parities. Hardness: exact cover, with one equation Π_{i ∋ e} x_i = 2 per element e. | proved |
| 4 | **The monomial wall is 2 / 3.** Systems with ≤3 monomials per equation (x + y = z, xy = z, x = c) carry full H10 over every ring. So the F_1-shadow is exactly the decidable side, over Z and over Q. Over Q this holds unconditionally, while H10(Q) is undecidable by Bhargava–Burungale (arXiv 2611.16130). | proved |
| 5 | **Manin, monomial B.** Call B : Z^m × Z^n → Z^p *monomial* (F_1-definable) if, in suitable Z-bases, each output coordinate is β_k u_{a(k)} v_{b(k)}. Examples: multiplication Z × Z → Z, the coordinatewise product, and the outer product u ⊗ v. For monomial B, one-pairing systems a·B(u_i, v_j) = c are in NP, hence decidable. Two-pairing systems are undecidable (ManinExtensions §3). | proved (upper); cited (lower) |
| 6 | **Manin, dot product.** For B_n(u, v) = u·v on Z^n with n ≥ 5, one-pairing systems u_i·v_j = c are undecidable. H10(Z) many-one reduces to them, with right sides in a fixed finite set plus the constants of the instance. | proved |
| 7 | **Pairing threshold.** Let τ(B) be the least number of pairing terms per equation that makes the systems undecidable. Then τ(B) = 2 for every nonzero monomial B and τ(B_n) = 1 for n ≥ 5. The Manin hardness enters either through the number of terms or through the additive width of B. | proved |

## Dividing line

Idempotent or monoid structure alone, meaning the support semilattice plus the unit group, is always decidable. Undecidability needs one additive relation of length 3. That relation can sit between pairing terms (two pairings plus a constant) or inside a single output coordinate of B (a dot product).

## Open questions

1. Is τ(B) = 1 for every non-monomial B? In particular, what about the dot product on Z², Z³, Z⁴, and symmetric forms such as x₁y₁ − x₂y₂? We conjecture τ(B) = 2 iff B is monomial.
2. Binomial solvability over rings of integers O_K, where class groups and units enter. Decidability looks routine; complexity is open.
3. Over Q^ab, is the power predicate decidable uniformly, so that binomial H10(Q^ab) is decidable while full H10(Q^ab) is open?
4. A blueprint version: for a blueprint with relations of length ≤ ℓ, is the threshold length 3 uniform over all blueprints whose underlying monoid is that of a field or of Z?

See `PROOF.md`.

## Credits

Deitmar, *Schemes over F_1* (2005); Connes–Consani on F_1-geometry; Lorscheid, blueprints; Eisenbud–Sturmfels, *Binomial ideals* (Duke Math. J. 1996); Skolem and Mostowski on the decidability of multiplicative arithmetic; Kannan–Bachem (Smith normal form in polynomial time); Papadimitriou (integer programming in NP, 1981); Karp (exact cover); Manin, *Rational homotopy type and computability* (arXiv 2007.10632); Koymans–Pagano (arXiv 2412.01768); Bhargava–Burungale (arXiv 2611.16130). Earlier packages in this repository: `BilinearDiophantineUndecidability` (`6ef5a65`), `PortfolioTop30` (`2c33be3`), `ManinThresholdCompanions` (`62bb01f`).
