# Laver tables, uniform reflection and periods: consequences of three AI-generated preprints

**Status.** Written proofs, informal, for review. Not independently audited. Results that rely on the source preprints are labelled with the theorem they assume. Finite claims about Laver tables were checked by exhaustive C++ enumeration at small levels (evidence only, marked as such).

**What this is.** About 32 new results extending preprints by Roger Hu (AI-generated, unreviewed), https://github.com/Rogerhu12/math-preprints , highlighted by Elliot Glazer on 2026-12-17:

- *Classical Laver tables and the Wholeness Axiom.* Let p_n be the period of the first row of the Laver table A_n of size 2^n, LT := "the p_n are unbounded", q(k) := least n with p_n ≥ 2^k. **Theorem A:** for S ∈ {ZF + WA₀, ZFC + WA₀, ZFC + "there is an n-huge cardinal" for each n}, PA ⊢ LT ↔ RFN_{Σ⁰₁}(S) ↔ RFN_{Π⁰₂}(S) ↔ Con(S + true Π⁰₁). **Theorem B:** under LT, q eventually dominates every S-provably total function.
- *Exponential algebraic independence over the field of periods.*
- *Modularity of abelian surfaces over Q.*

**Source checks.** No error was found in the parts of the Laver preprint that were checked: Theorem A's reflection steps, the ¬LT conservativity step, PA + Con(S) ⊬ LT, Theorem B, and the finite lemmas. The deepest step, that ZFC + WA₀ proves no more arithmetic than the n-huge scheme, was not re-derived. Despite the announcement, the repository contains **no Lean files** (only TeX and PDF). In the periods preprint, Corollary 7.4 misapplies Baker's theorem (the linear form is zero by construction); the conclusion survives by the strong form of Baker, and a repair is given.

**Related finding.** https://github.com/openai/math claims the **full** complex Schanuel conjecture, with a Lean statement and proof (`Schanuel.Conjecture.holds`); a static scan of its transcendence subtree found no `sorry` or extra axioms. It was not compiled here. The periods preprint does not depend on that claim.

Inputs cited as proved: Z is Diophantine in Q (Bhargava–Burungale, arXiv 2611.16130); four-unknown representations of c.e. sets over ℕ and five over ℤ (Sun–Xie, arXiv 2612.00568); 27-unknown completeness over Q via Sun (arXiv 2610.20691).

## Files

| File | Contents | Results |
|---|---|---|
| [BusyBeaverAndIndependence.md](BusyBeaverAndIndependence.md) | busy-beaver soundness dichotomy; LT is not a busy-beaver statement; LT against the independence-count table; proof-length speed-up; a Laver "cryptid" machine; explicit independent Π⁰₁ consequences | 8 |
| [DiophantineFormsAndReflection.md](DiophantineFormsAndReflection.md) | Diophantine forms of LT over ℕ, ℤ, ℚ and number fields; the reflection threshold in unknowns and degree; Γ-variants; S + ¬LT; finite fragments; classical independence statements | 9 |
| [FiniteLaverTablesAndComplexity.md](FiniteLaverTablesAndComplexity.md) | period sums and a zero-bit lemma; O(N^{1.585}) computation of A_n; tensor rank of the Laver operation; growth of q; machine checks of the finite lemmas | 6 |
| [PeriodsSchanuelAndAbelianSurfaces.md](PeriodsSchanuelAndAbelianSurfaces.md) | what openai/math claims; Schanuel on the period-algebraic class; elliptic periods with exponentials; logarithms over periods; BSD for abelian surfaces as a Π⁰₁ statement; Hasse–Weil and parity for genus 2 | 10 |

## Selected results

| Result | Status | File |
|---|---|---|
| **Busy-beaver dichotomy.** For every r.e. theory T: T proves no false upper bound on any BB value iff Con(T); T proves no false lower bound iff RFN_{Σ⁰₁}(T), equivalently "T never proves BB(m) > BB(m)". Hence LT ⇔ "ZF + WA₀ never overestimates a busy-beaver value". | dichotomy proved; LT reading assumes Theorem A | BusyBeaver |
| **The whole BB function does not decide LT.** PA (or ZFC, or the n-huge scheme, if Σ⁰₁-sound) plus all true BB values does not prove LT; if LT is true it is not PA-equivalent to any Boolean combination of Σ⁰₁ sentences. | assumes Theorem A | BusyBeaver |
| **No true Σ⁰₂ axioms prove LT** over S; Con(S + Γ) ↔ LT extends from true Π⁰₁ to all true Σ⁰₂ premises, while Π⁰₂ premises are strictly stronger. | assumes Theorem A | Diophantine |
| **Reflection threshold.** "Every equation S proves solvable is solvable", restricted to 1 unknown or degree ≤ 2 over ℤ or ℚ, is just Con(S); restricted to 4 unknowns over ℕ, 5 over ℤ, 27 over ℚ, any number field, or 58 unknowns of degree 4, it is LT. | first part unconditional; second assumes Theorem A | Diophantine |
| **Smallest solutions outgrow everything provable.** For every S-verified Diophantine representation of {k : ∃n p_n ≥ 2^k} (4 unknowns over ℕ, 5 over ℤ, 87 over ℚ, any number field), the least-solution size and q bound each other up to S-provably total functions. | mutual bound proved; growth assumes B and LT | Diophantine |
| **Proof-length speed-up.** ZF + E(k+1) (Hu's finite-critical-orbit embedding axiom) proves "some p_n ≥ 2^k" in O(k²) symbols; PA, ZF, ZFC and each fixed level of hugeness need proofs longer than every function the intermediate theory proves total. | assumes B and LT | BusyBeaver, FiniteLaver |
| **Laver cryptid.** A fixed small machine halts iff some period reaches 32: ZFC + I3 and ZFC + 8-huge prove it halts, ZFC is not known to; BB(⌊log₂ k⌋ + c) ≥ q(k). | proved (constants not computed) | BusyBeaver |
| **Period sums.** (n/2 + 1)·2^n ≤ Σ_a p_a ≤ 3^n, via p_a ≤ 2^{z(a)} (z = zero bits of a); computes A_n in O(N^{1.585}) operations; exactly n + 1 rows have period ≤ 2. | proved | FiniteLaver |
| **Tensor rank of the Laver operation.** All flattenings have rank N; 9N/8 ≤ border rank ≤ rank ≤ N^{log₂ 3}. | proved | FiniteLaver |
| **Schanuel on the period-algebraic class.** For tuples algebraic over P(e^z), Schanuel ⇔ the logarithm conjecture, and it holds outright when the span meets L in dimension ≤ 1; e and π are algebraically independent from the periods theorem alone. | assumes periods Theorem 1.1 | Periods |
| **Elliptic periods with exponentials.** For non-CM E over Q̄, ω₁, ω₂, η₁, η₂, e, e^π, e^{ω₁}, e^{ω₂}, e^{η₁}, e^{η₂} are algebraically independent; π, ϖ, e, e^π, e^ϖ likewise. | conditional on the periods theorem and the cited elliptic-period theorem | Periods |
| **BSD for abelian surfaces over Q is Π⁰₁**, with an explicit Diophantine form over Q; L(A,s) entire, parity of ord_{s=1} computable; conductor determined by the functional equation. | assumes modularity preprint + named effectivity inputs | Periods |

## Open questions

- Does reflection for two-unknown equations over ℕ, or for degree 3, already reach LT?
- Can the four-unknown equivalences be proved in PA rather than ZF?
- Is Σ_a p_a = Θ(n·2^n)? (Data: about 1.76·n·2^n at n = 18.) This would make A_n computable in near-linear time.
- State count of a contradiction-search machine for ZF + WA₀ or the n-huge scheme; a uniform version of Theorem B.
- Transcendence of e^{ζ(3)}; full relative Schanuel over the periods; whether L(A,1) is a period.

## Credits

Roger Hu and the AI-generated preprints named above; Elliot Glazer's busy-beaver repository (https://github.com/elliotglazer/busy-beaver) for the independence-count table; OpenAI's math repository; classical work of Laver, Dehornoy, Dougherty, Drápal, Kreisel–Lévy, Jones, Matiyasevich, Baker, Wüstholz, and Bhargava–Burungale.
