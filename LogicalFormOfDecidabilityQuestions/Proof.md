# Logical form of decidability questions: proofs

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" in README.md.

## 0. Conventions

EA = IΔ0 + exp. Theories are c.e., sound, contain EA. W_e is the e-th c.e. set, φ_e the e-th partial computable
function. For a problem (P, σ):

    Dec(σ) := ∃e [ ∀x φ_e(x)↓ ∧ ∀x ( φ_e(x) = 1 ↔ σ(x) ) ],
    Cpl(σ) := ∃f [ ∀x φ_f(x)↓ ∧ ∀x ( σ_K(x) ↔ σ(φ_f(x)) ) ]   (Σ1-completeness via a computable reduction).

## 1. Arithmetical problems

**Theorem 1 (KNOWN).** For uniformly c.e. P_e = W_e: { e : W_e decidable } and { e : W_e creative } are both
Σ3-complete (Rogers; Soare, *Recursively enumerable sets and degrees*). In particular, for a Σ1 definition σ,
Dec(σ) and Cpl(σ) are Σ3 sentences.

*Upper bounds.* Totality is Π2. With σ Σ1, "φ_e(x) = 1 → σ(x)" and "σ(x) → φ_e(x) = 1" are Π2 given totality, so
Dec is ∃e Π2 = Σ3. In Cpl both halves are Π2. ∎

**Corollary 2 (forms of the open classification questions in the stock).**

| Question | Form |
|---|---|
| H_3 (three products) decidable / Σ1-complete | Σ3 / Σ3 |
| threshold n* := least n with H_n undecidable: "n* ≤ N" | Π3 ("H_N undecidable"; H_n ≤_m H_{n+1} by a dummy product, provably in EA) |
| "every H_n is decidable or Σ1-complete" | Π4 |
| integer points on affine plane curves decidable (the generic-fibre-dimension-2 stratum over C[z] is at least as hard; *Corrected:* was "equivalent", which the source package does not prove) | Σ3 (each question separately) |
| Z_{≤1} is a mapping degree set D(M, N) | Σ3: ∃(M, N) [ ∀d ≤ 1 (d ∈ D) ∧ ∀d > 1 (d ∉ D) ], a Π2 ∧ Π1 matrix, since d ∈ D(M, N) is Σ1 |
| Sun's statement for system (S) (used for H_n, n ≥ 99) | Π2 |
| Bhargava–Burungale: a given formula defines Z in Q | Π2 (Π2 half: every integer is in the set; Π1 half: only integers are) |
| Artin-type hypothesis (H) of the Pell–Lucas packages | Π2, every instance Σ1 (existence of a good prime, then a bounded check) |
| GRH (sufficient for (H)) | Π1 (as for RH, Davis–Matiyasevich–Robinson 1976; quoted) |

*Proof.* Each line is a direct count of quantifiers from the definitions in the respective packages; "d ∈ D(M, N)" is
Σ1 by simplicial approximation. ∎

Consequences that are elementary but useful: (i) a Π1 hypothesis (GRH) is either true or refutable in EA, so a
consistency proof for it would already prove it; (ii) a Π2 hypothesis (Sun, Bhargava–Burungale, (H)) can fail without
any finite counterexample, so a conditional undecidability theorem under it is genuinely conditional; (iii) every
open question in the table about ONE problem is Σ3 or Π3, i.e. at the level of a single c.e. set's decidability.
*Corrected:* the earlier text said "all the open questions in the table", but the table itself lists the dichotomy
"every H_n is decidable or Σ1-complete", which is Π4.

## 2. Provable undecidability is a property of the definition

**Theorem 3.** Let T be a theory and τ_T(F) := Pr_T(⌜∃y F(y) = 0⌝) (the equations T proves solvable). Then:
(a) τ_T and σ(F) := ∃y F(y) = 0 define the same set.
(b) EA ⊢ ¬Dec(σ): EA proves that Hilbert's tenth problem over Z is undecidable.
(c) T ⊬ ¬Dec(τ_T): T does not prove that the set of equations T proves solvable is undecidable.

*Proof.* (a) Σ1-completeness and soundness of T. (b) EA proves the unsolvability of the halting problem (the
diagonal argument concerns individual finite computations), and by MRDP in EA (Gaifman–Dimitracopoulos) it proves
that a decider for σ composed with the elementary reduction would decide K. (c) EA ⊢ ¬Con(T) → ∀F τ_T(F), and then
the constant program 1 decides τ_T. So EA ⊢ ¬Con(T) → Dec(τ_T), i.e. ¬Dec(τ_T) → Con(T), and T ⊢ ¬Dec(τ_T) would
give T ⊢ Con(T). ∎

The same holds with H10 replaced by any problem of the stock ("systems over C[z] that T proves solvable", etc.).

**Theorem 4 (decidable restrictions with no provably correct algorithm).** Let (P, σ) be Σ1 and creative and T a
theory.
(a) If an algorithm e is correct for P on a computable set C of instances and T ⊢ ∀x ∈ C (φ_e(x)↓ ∧
(φ_e(x) = 1 ↔ σ(x))), then every no-instance in C is refuted by T: C \ P ⊆ N_T(P, σ).
(b) There is an infinite computable set C of no-instances (computable from T) such that the restriction of P to C is
decidable (the answer is always "no"), but no algorithm is T-provably correct on C, nor on any subset of C with
at least one element.

*Proof.* (a) For x ∈ C \ P, T proves φ_e(x)↓, hence (Σ1-completeness) proves the true value φ_e(x) = 0, hence
T ⊢ ¬σ(x). (b) Take C inside the T-hard core I_T(P, σ) (companion package InstanceProfilesOfUndecidableProblems,
Theorem 1(c)), and apply (a) to any subset. ∎

For every problem of the stock the set C can be taken to consist of the explicit instances of that package
(§2.1 there), e.g. Pell-torus systems over C[z] with no polynomial solution, iterated over T, T + their
negations, and so on.

## 3. Function rings: solvability is Σ¹₁ and classification questions are absolute

Fix a semialgebraic X ⊆ R^N defined over the real algebraic numbers, and a ring R from the stock: continuous, C^k,
C^∞, C^ω, Nash functions on X; germs of these at a real algebraic point; entire functions O(C); C[z]. Code an element
of R by a real (an element of 2^ω): a continuous function by its values at the real-algebraic points of X (dense in
X) together with a modulus of uniform continuity on each compact X ∩ [−n, n]^N; C^k and C^∞ functions by the same
data for all partial derivatives up to the order; real-analytic and entire functions by Taylor coefficients at
countably many centres with radius data; germs by a rational radius and a function on the ball.

**Lemma 5.** For each such R, "the polynomial system S (over Z[x], resp. Z[z]) has a solution in R" is a Σ¹₁
formula Sol_R(S) of second-order arithmetic, and ZF + DC proves that it expresses solvability.

*Proof.* "The real Y codes an element of R" is arithmetical in Y (moduli, convergence conditions, compatibility of
derivative data, entire radius of convergence: all arithmetical). "S(Y) = 0 on X" for continuous Y is equivalent to
vanishing at the dense set of real algebraic points, an arithmetical condition on Y. Prefix ∃Y. ∎
*Corrected (scope of the coding):* for C^k with k ≥ 1 on a singular X, data on X alone do not determine membership in C^k(X); code C^k(X) as restrictions of C^k functions on R^N (derivative data on Q^N with moduli), as in the repaired Proposition 4.1 of MyhillCollapseForDiophantineProblems. The Σ¹₁ count is unchanged.

**Theorem 6 (absoluteness).** (a) For every ring R as above, Dec(Sol_R) ("H10 over R is decidable") and Cpl(Sol_R)
are equivalent in ZF + DC to statements of the form ∃n (A_n ∧ B_n) with A_n Σ¹₁ and B_n Π¹₁. Hence they are
absolute between V and every transitive model of ZF + DC, in particular between V, its forcing extensions and
inner models such as L (Mostowski absoluteness).
(b) The statement "E = { (c, e^{cz}) : c ∈ C } is Diophantine over O(C), by a system with coefficients in Z[z]" (the
hypothesis under which H10(O(C)) is undecidable) is Π¹₂, hence absolute between V and all forcing extensions and L
(Shoenfield absoluteness). If arbitrary entire functions are allowed as parameters of the system, the statement
becomes Σ¹₃ and this argument no longer applies.

*Proof.* (a) Dec(Sol_R) = ∃e [ Tot(e) ∧ ∀x (φ_e(x) ≠ 1 ∨ Sol_R(x)) ∧ ∀x (¬Sol_R(x) ∨ φ_e(x) = 1) ]. The second
conjunct is ∀x Σ¹₁, which is Σ¹₁ by countable choice for reals (DC suffices); the third is Π¹₁; Tot(e) is
arithmetical. Cpl(Sol_R) has the same shape (the forward half ∀x (¬σ_K(x) ∨ Sol_R(φ_f(x))) is Σ¹₁, the backward half
Π¹₁). Σ¹₁ and Π¹₁ formulas without real parameters are absolute for transitive models of ZF + DC (Mostowski), and so
are their Boolean combinations under number quantifiers.
(b) "E is Diophantine" = ∃ system Σ ∀u ∀g [ u, g code entire functions → ( (u is a constant c and g = e^{cz}) ↔ ∃W Sol(Σ; u, g, W) ) ]. (*Corrected:* u ranges over entire functions, not only constants; "u is constant" is arithmetical in the code, so the count is unchanged.)
"g = e^{cz}" is arithmetical in (c, g) (Taylor coefficients c^n/n!). The implication "∃W … → g = e^{cz}" is Π¹₁ under
∀c ∀g; the implication "g = e^{cz} → ∃W …" is Π¹₂. The number quantifier ∃Σ in front keeps the class Π¹₂. Shoenfield
absoluteness applies. ∎

So none of the open classification questions about function rings in the stock (decidability of C^k plane germs,
of H10(O(C)), of H10 over C^∞ in generic fibre dimension ≥ 2, the hypothesis E) can be settled independently of ZFC
by forcing or by inner models: if any of them were independent, it would be independent in the way a Π¹₁ statement
can be (an arithmetical-type incompleteness), not in the way the continuum hypothesis is.

## 4. Summary

- Theorem 1: KNOWN (cited). Corollary 2: quantifier counts, PROVED.
- Theorem 3: PROVED. The undecidability of one set is EA-provable under one natural definition and unprovable in T
  under another natural definition.
- Theorem 4: PROVED.
- Lemma 5, Theorem 6: PROVED, given the codings described (which are standard in reverse mathematics for C^0 and
  analytic functions; for C^∞ on singular semialgebraic sets the coding of "C^∞ on X" must match the definition
  used in the relevant package; for the restriction definition, Whitney-type data are also arithmetical).
- Weakest step: Lemma 5 for C^∞ / C^ω on singular X under the intrinsic definitions (the coding must capture
  exactly the ring used); for R = continuous, polynomial, Nash, entire functions it is routine.
