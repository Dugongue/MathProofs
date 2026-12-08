# Feasible thresholds and tiers of Diophantine NP-completeness: proofs

Status: written proof, not independently audited.

The undecidability theory of Diophantine problems (packages TiersOfUndecidability, FineGrainedUndecidabilityICollapseTheorem, FineGrainedUndecidabilityIIGenuinePartitions) found that most tier notions collapse and that five partitions survive: the ladder above Σ₁, the degrees below 0′, the source of undecidability (arithmetic versus Galois), uniform versus fixed shape, and thresholds. This note asks which of the five have NP-level analogues with content, now that NP = D (Yu, hexagon 2612.00279) is available. The answer:

- **Thresholds** have sharp content, and the NP thresholds sit far below the undecidability thresholds. Over N, NP-completeness appears exactly at 2 unknowns and degree 2 (known). Over Z it appears at most at 4 unknowns and degree 2 (Theorem 3). For product systems over Z it appears at most at 4 products, against 0 products over N (Theorem 4).
- **Uniform versus fixed shape** has a sharp feasible form that separates Z from fields: over C, R and finite fields every fixed shape is in P while the uniform problem is NP-hard; over Z a fixed shape of degree 2 is already NP-complete (Theorem 6). This is also the feasible form of the **source** axis.
- **The ladder** and **the degrees below** carry over with no Diophantine content: they are the polynomial hierarchy and the p-m degrees of NP, by NP = D (Propositions 7 and 8).

## 0. Definitions

A *shape* is a pair (ν, δ): one polynomial in ν unknowns of total degree ≤ δ, all coefficients given in binary. The *shape problem* over a ring A asks whether the polynomial has a zero in A^ν. Over N it means natural-number unknowns. Restricted shape problems are the restriction to a polynomial-time recognisable subclass of instances (for example, positive definite quadratic part).

H_n(A) (product systems): systems consisting of linear equations with integer coefficients in unknowns z₁..z_m, together with at most n equations of the form z_i z_j = z_k (i = j allowed); the question is solvability in A^m. The number m of unknowns and of linear equations is unbounded.

Cited facts.
- (MA) Manders–Adleman, J. Comput. System Sci. 16 (1978): {(α, β, γ) ∈ N³ : ∃x₁, x₂ ∈ N, αx₁² + βx₂ = γ} is NP-complete (deterministic reduction from 3-SAT).
- (La) Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations (arXiv math/0611209): the set of binary quadratic polynomials ax₁² + bx₁x₂ + cx₂² + dx₁ + ex₂ + f with a zero in N² is in NP, although least solutions can have exponential length.
- (LLL) Integer (indeed rational) roots of a univariate integer polynomial are found in polynomial time (Lenstra–Lenstra–Lovász 1982; also Loos 1983 by p-adic lifting).
- (Gauss) Every natural number is a sum of three triangular numbers T(u) = u(u+1)/2, and {T(u) : u ∈ Z} is the set of triangular numbers.
- (HNF) Integer solvability of a linear system is decidable in polynomial time (Kannan–Bachem 1979, Hermite normal form).
- (BPR) Basu–Pollack–Roy (J. ACM 43, 1996): the existential theory of the reals in a fixed number k of variables is decidable in time polynomial in the number of polynomials and the bit length, for fixed k and degree.
- (Siegel) Quadratic Diophantine equations are decidable (Siegel 1972; Grunewald–Segal 1981). (Skolem) H10 over Z is undecidable for degree 4. Degree 3 is open. Sun (Sci. China Math. 2021): H10 over Z is undecidable with 11 unknowns; Matiyasevich: over N with 9 unknowns.

## 1. One unknown

**Proposition 1.** For every δ, the shape problem (1, δ) over Z and over N is in P, uniformly in δ (the degree may be part of the input).

*Proof.* (LLL) finds all integer roots; check signs for N. ∎

## 2. Two unknowns over N: the exact threshold

**Theorem 2 (KNOWN, by combination).** The shape problem (2, 2) over N is NP-complete. Together with Proposition 1, the least number of unknowns at which the shape problem over N becomes NP-hard is 2, and it happens at degree 2.

*Proof.* Membership: (La). Hardness: the (MA) instances are of shape (2, 2). ∎

Note that the instances of (MA) have positive α, β, so all their solutions are bounded by γ: the hardness does not come from long witnesses. Lagarias's theorem is needed only for membership of the full shape (with Pell-type instances whose least solutions are exponentially long).

## 3. Over Z: nonnegativity costs unknowns

Over Z, x₂ ≥ 0 is not available for free. The instance x₁² + βx₂ = γ over Z is the quadratic residuosity question "is γ a square modulo β", which is in NP ∩ coNP. So the Manders–Adleman instances lose their hardness when read over Z, and the threshold moves up.

**Theorem 3.** Let DEF_ν be the restricted shape problem (ν, 2) over Z for polynomials whose quadratic part is positive definite. DEF_ν ∈ NP for every ν, and DEF₄ is NP-complete. The binary shape problem (2, 2) over Z is in NP.

*Proof.* DEF₄: the proof is Theorem 5 of PolynomialIsomorphismOfDiophantineEncodingsOfNP; we recall it. Membership: positive definiteness bounds every zero by a polynomial number of bits. Hardness: (α, β, γ) ↦ 2αx² + βΣ_{i≤3}(u_i² + u_i) − 2γ, using u² + u = 2T(u) and (Gauss). The binary case over Z: apply (La) to the four polynomials obtained by x_i ↦ ±x_i. ∎

**Status of ν = 2, 3 over Z.** OPEN. For ν = 2 the definite case is the representation of an integer by a positive definite binary form with side conditions, which is decided by the class group of the discriminant once the integers involved are factored; the number of square roots of the discriminant modulo the represented number can be exponential, so we could not show it lies in coNP, nor that it is NP-hard. Ternary definite forms with congruence conditions are NP-complete under arithmetic conjectures in related settings (Sardari, arXiv 1703.02709); we did not find an unconditional result.

## 4. Product systems

**Theorem 4.** (a) H₀(Z) ∈ P. (b) H₀(N) is NP-complete (integer programming). (c) H₄(Z) is NP-hard.

*Proof.* (a) (HNF). (b) Integer linear programming feasibility {Ax = b, x ≥ 0} is NP-complete (Karp; membership by Papadimitriou 1981). (c) Map an (MA) instance (α, β, γ) with α, β ≥ 1 to the system
  X = x·x, V₁ = u₁·u₁, V₂ = u₂·u₂, V₃ = u₃·u₃, 2αX + β(V₁ + u₁ + V₂ + u₂ + V₃ + u₃) = 2γ,
four products and one linear equation. It is solvable over Z iff 2αx² + βΣ(u_i² + u_i) = 2γ is, iff the (MA) instance is a yes-instance (Theorem 3). ∎

So the product threshold for NP-hardness is 0 over N and between 1 and 4 over Z. H₁(Z), H₂(Z), H₃(Z): NP-hardness OPEN. (Update: H₁(Z) is NP-complete under Las Vegas reductions by the companion package NPHardnessWithOneParameterOrOneProduct; its affine product form is equivalent to the one used here.) (The undecidability project shows H₂ decidable and H_n undecidable for large n; nothing is claimed here about NP membership of any H_n(Z), n ≥ 1.)

## 5. Degree

| degree | NP-hardness (Z, single equation) | Hilbert's tenth problem (Z) |
|---|---|---|
| 1 | P (HNF) | decidable |
| 2 | NP-complete for the definite class, 4 unknowns (Thm 3) | decidable (Siegel) |
| 3 | NP-hard (contains degree 2) | OPEN |
| 4 | NP-hard | undecidable (Skolem reduction) |

The degree threshold for NP-hardness is exactly 2, one or two steps below the undecidability threshold (3 or 4).

## 6. Uniform versus fixed shape: fields against Z

**Theorem 6.** (a) Over C, over R, and over a fixed finite field F_q, every fixed shape problem (single equation, coefficients in binary, integer coefficients for C and R) is in P, and so is the problem for systems of any number of equations in a fixed number of unknowns of bounded degree. (b) Over each of these rings the uniform problem (number of unknowns part of the input) is NP-hard. (c) Over Z the restricted fixed shape DEF₄ of degree 2 is NP-complete, and over N the full shape (2, 2) is.

*Proof.* (a) C: one nonconstant polynomial in ν ≥ 1 unknowns always has a zero; for systems in fixed ν unknowns, the effective Nullstellensatz bounds the certificate degree by a function of ν and δ, so solvability is a linear-algebra question of polynomial size. R: (BPR). F_q: try all q^ν points. (b) SAT reduces to systems x_i² = x_i and clause equations ∏(1 − ℓ_j) = 0 over each of these rings (over R and C a sum of squares is not needed; systems are allowed, and a single equation over R is obtained as a sum of squares). (c) Theorems 2 and 3. ∎

**Reading.** At the c.e. level, the "uniform versus fixed shape" axis was realised by non-uniform fields: H10 is Σ₁-complete but every bounded fragment is decidable. The feasible analogue is the familiar one for fields: hard uniformly, polynomial at every fixed shape. Z does not have it: arithmetic (Chinese remaindering in the Manders–Adleman reduction) makes a fixed shape of degree 2 complete. This is also the feasible version of the "source" axis: the hardness of fixed shapes over Z comes from the arithmetic of Z, while fields contribute hardness only through the number of unknowns.

## 7. The ladder and the degrees: no Diophantine content

**Proposition 7.** For every k ≥ 1, Σ^p_k is the class of sets of the form {x : ∃y₁ ∀y₂ … Q y_{k−1} Q' w : U(x, y, w) ≠ 0 or = 0} with all quantifiers over boxes of polynomial bit length, a single fixed polynomial U, and the matrix "U = 0" when the last block is existential, "U ≠ 0" when it is universal.

*Proof.* Write the Σ^p_k predicate as ∃y₁ ∀y₂ … Q_k y_k R(x, ȳ) with R polynomial-time. If Q_k = ∃, apply NP = D (box form) to ∃y_k R: it becomes ∃w ∈ Box U(x, y₁..y_{k−1}, w) = 0. If Q_k = ∀, write ∀y_k R = ¬∃y_k ¬R and apply NP = D to the inner NP predicate: ∀w ∈ Box U' ≠ 0. ∎

Solution counts in the box give exactly #P (ParsimoniousDiophantineRepresentationsOfNP, Corollary 2, after the check recorded in ParsimoniousDiophantineNPInBoundedArithmetic). At the c.e. level counts reached Π₂ only through finite-fold representations; in the box this costs nothing.

**Proposition 8.** Every p-m degree inside NP contains the positive value set of a fixed polynomial (PolynomialIsomorphismOfDiophantineEncodingsOfNP, item 1). Hence there are NP-intermediate Diophantine value sets if and only if P ≠ NP (Ladner 1975).

So the ladder and the lower degrees do not see Diophantine structure at the NP level; they are classical complexity theory under a change of name. By contrast, at the c.e. level the lower degrees were realised by H10 over computable fields, a genuinely algebraic phenomenon.

## 8. Table of thresholds

| threshold | NP-hardness | undecidability |
|---|---|---|
| unknowns, over N | exactly 2 (degree 2) | ≤ 9 |
| unknowns, over Z | ≤ 4 (definite, degree 2); 2, 3 OPEN | ≤ 11 |
| degree, over Z | exactly 2 | 3 or 4 |
| products H_n, over N | 0 | (not studied) |
| products H_n, over Z | between 1 and 4 | above 2 (H₂ decidable) |
| fixed shape over C, R, F_q | never (P) | never (decidable) |

## 9. Self-check

- *Bounded versus unbounded witnesses.* All shape problems here are with unbounded witnesses; NP membership comes from definiteness (bounded solutions) or from Lagarias's succinct certificates. No box is imposed, so the comparison with H10 thresholds is like with like.
- *Integral versus natural unknowns.* Over Z the triangular-number trick costs three unknowns. This is exactly why the thresholds over N and over Z differ.
- *Randomness.* All reductions are deterministic.
- *Weakest step.* Theorem 2 and Theorem 3 use (MA) and (La) as black boxes. Theorem 6(a) over C for systems uses the effective Nullstellensatz in a fixed number of unknowns, cited in its standard form.

## 10. Literature

Theorem 2 is a direct combination of Manders–Adleman and Lagarias, KNOWN in substance. Theorem 3 (4 unknowns over Z), Theorem 4(c) (four products) and the field-versus-Z reading of the uniform/fixed axis were not found in the literature; each is a short consequence of the cited results.
