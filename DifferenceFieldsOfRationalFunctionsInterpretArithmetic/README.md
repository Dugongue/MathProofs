# Difference fields of rational functions interpret arithmetic

**Status:** informal, not independently audited. Full proofs are in `Proof.md`.

## Question

The residue-group criterion of ResidueGroupsAndDifferentialUndecidability (4c35228, credit update a9b0c8f) explains existential undecidability of differential fields. A derivation creates undecidability when the set {n : ∂y/y = n/s solvable} is a ring such as Z. For the q-difference field (C(t), σ_q), σ_q f(t) = f(qt), the analogous multiplicative residue group is q^Z. The structure it induces on the constants, (R, q^Z) or (C, q^Z), is decidable (van den Dries 1985 for (R, 2^Z); van den Dries–Günaydın for groups with the Mann property). So it was open whether difference operators can create existential undecidability where the residue group alone cannot.

## Answer: yes. The second read-out is the cokernel of σ − 1

**Theorem A (q-dilation).** Let K be a field of characteristic 0, q ∈ K^× not a root of unity, and σ_q the K-automorphism t ↦ qt of K(t). Then N ⊆ K is positive-existentially definable in (K(t), +, ×, σ_q, 0, 1) **without parameters**, by the formula

 c ∈ N ⇔ σc = c ∧ ∃x, μ, u, λ, y, g [σx = μx, σμ = μ, σx − x invertible, σu = λu, σλ = λ, u invertible, y(1 − x) = 1 − u, x·y²·u⁻¹ − c = σg − g].

So (K(t), σ_q) pe-interprets (Z, +, ×). Its existential theory is Σ⁰₁-hard, and Σ⁰₁-complete when K is a computable field. Examples are C(t), R(t), Q(t) and Q^alg(t) with any q of infinite order. Bhargava–Burungale is not used.

**Theorem B (shift).** Let K have characteristic 0 and let σ be t ↦ t + 1 on K(t). Then

 Z = {a ∈ K : σa = a ∧ ∃x, w, w′, h [σx = x + 1, w(x + a) = 1, w′x = 1, σh − h = w − w′]},

with no parameters. The same conclusions hold.

**Theorem A′ (Laurent series; added 2026-12-10).** The same conclusion holds, with no parameters, for (K((t)), σ_q) and for the convergent Laurent series C({t}) with |q| ≠ 1. The positive integers are pe-defined as ratios c/c′ of two constant terms, CT(x u⁻¹ y²)/CT(x u⁻¹ y). The condition CT(1/(1 − x)) = 1 selects the elements x of positive valuation. Pole parity is not needed. The Ax–Kochen–Ershov theorems for valuation-preserving automorphisms (Bélair–Macintyre–Scanlon; Azgin–van den Dries) assume a strongly closed residue difference field. σ_q induces the identity on the residue field, and this degenerate case is undecidable.

**Mechanism (Theorem C).** In both cases the read-out comes from the additive cokernel of σ − 1, the telescoping obstruction of symbolic summation, and not from the multiplicative residue group.
- For σ_q, the cokernel of σ − 1 on Laurent polynomials is the constant-term functional CT. The pe-definable family f_m = x^{1−m}((1 − x^m)/(1 − x))² has CT(f_m) = |m|.
- A single-pole-per-orbit lemma shows that every non-normalised member of the family is not summable at all.
- For the shift, the obstruction is the sum of residues along each Z-orbit of poles.

**Boundary.** In ACFA, the model companion of difference fields (Chatzidakis–Hrushovski), σ − 1 is surjective, and the theory is decidable. This is the difference analogue of DCF₀, where the residue group is all constants. The cokernel of σ − 1 therefore plays for difference fields the role the residue group plays for differential fields.

## Corollary table

| Prior result | How it fits |
|---|---|
| ResidueGroupsAndDifferentialUndecidability (4c35228): table row "(K(t), t ↦ qt): the difference field itself is open"; open question on Th_∃+(C(t), σ_q) | Settled: Σ⁰₁-hard (Theorem A), without parameters |
| Pheidas–Zahidi (Comm. Algebra 27:10, 1999): C(t) with t and a predicate for derivatives has an undecidable pe theory | Differential analogue; Theorems A and B are the difference analogues |
| van den Dries (1985), (R, 2^Z) decidable; van den Dries–Günaydın, (C, Γ) with Mann property | The induced structure on constants through the residue group q^Z is decidable, yet the difference field is not: the residue group alone does not decide the question |
| Chatzidakis–Hrushovski, ACFA decidable | σ − 1 surjective: no cokernel, no read-out (Theorem C boundary) |
| Pheidas (1987), F_q((t)) with t and {tⁿ} existentially undecidable; Gitin (2408.13900), any α of positive valuation | In (K(t), σ_q) the set K^×·t^Z = {u : σu/u constant} is pe-definable, an analogue of Pheidas's power predicate in characteristic 0, available without naming it |
| Linear q-difference and difference equations: existence of rational solutions (Abramov and coauthors; decidable in the ordinary q-case) | Contrast: for nonlinear systems, existence of rational solutions is undecidable in both the q-case and the shift case |
| ExistentialTransmissionTheorem (1b04a44), two keys | (K(t), σ) satisfies both keys on the constants: K's ring structure plus the read-out N (Theorem A) or Z (Theorem B) |

## New results

- **Nonlinear q-difference equations.** No algorithm decides whether a finite system of polynomial q-difference equations over Q has a solution in C(t), or in Q^alg(t). The same holds for difference equations with the shift t ↦ t + 1. Both results are parameter-free and use only the Matiyasevich–Robinson–Davis–Putnam theorem.
- The heuristic "multiplicative residue group of rank 1 with decidable induced structure ⇒ no creation" is false. A second read-out, the cokernel of σ − 1, is always there to check.

We did not find Theorems A or B in the literature. The shift case is simple enough that it may be known to specialists in difference algebra.

## Open questions

- **Mahler operators** t ↦ t^p. The cokernel of σ − 1 on Laurent polynomials has one functional for each class {i·p^k} as well as CT, and the family f_m is not killed by those functionals. Is Th_∃+(K(t), t ↦ t^p) undecidable?
- **Meromorphic functions on C^×**, |q| ≠ 1, the classical q-difference setting. Here the constants are the elliptic functions of the Tate curve C^×/q^Z, and single poles are summable. The same question for C({t}) with |q| = 1 runs into small divisors.
- **q a root of unity.** Here the constants are K(t^r) and the question reduces to H10 of K(t^r) with extra structure. For K = C this is open with H10(C(t)).

## Credits

Pheidas and Zahidi (1999); Pheidas (1987); Gitin (2408.13900); van den Dries; van den Dries and Günaydın; Chatzidakis and Hrushovski; Bélair, Macintyre and Scanlon; Azgin and van den Dries; Abramov; Matiyasevich–Robinson–Davis–Putnam.
