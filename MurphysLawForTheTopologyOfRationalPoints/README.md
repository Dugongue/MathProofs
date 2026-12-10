# Murphy's law for the topology of rational points

Status: informal, not independently audited. Full proofs in `Proof.md`. Inputs: Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130) and Poonen's Theorem 1.3 (arXiv 0712.1782, opened at source). The affine statements need only the first.

## The question

Mazur asked whether the closure of X(ℚ) in X(ℝ) always has finitely many connected components. Once ℤ is Diophantine in ℚ the answer is no. We go further and ask how complicated the closure of the rational points can be, and how hard natural questions about it are. The answer is a realisation theorem plus an exact complexity ladder. One bit of topology of the test set fixes the level: open, compact, or closed but not compact.

## Main theorems

**Theorem A (bounded witnesses; unconditional, applied to c.e. sets via Bhargava–Burungale).** Every Diophantine set S ⊆ ℚ^k is π(V(ℚ)) for an affine ℚ-variety V ⊆ 𝔸^k × 𝔸^N with V(ℝ) ⊆ ℝ^k × [−1,1]^N. So π is proper on real points and π(closure of V(ℚ)) = closure of S. The key gadget expresses "a ≠ 0" with real-bounded rational witnesses:
y² + z² = 1, 1 − 3z² = a·h, h² + κ₁² + κ₂² + κ₃² + κ₄² = 1.

**Theorem B (value sets).** For every c.e. S ⊆ ℚ^k there are a regular projective Y over ℚ and a morphism g: Y → (ℙ¹)^k with g(Y(ℚ)) = S, computable from S. Since Y(ℝ) is compact, g(closure of Y(ℚ)) = closure of S. **The closures of rational value sets of morphisms are exactly the c.e. closed sets.** The same holds over ℚ_p and over finite products of completions.

**Theorem C (compactness law).** Let Y be quasi-projective over ℚ, C(Y) the closure of Y(ℚ) in Y(ℝ), and T ⊆ Y(ℝ) a ℚ-semialgebraic test set. The question "does C(Y) meet T?" is
- Σ⁰₁ if T is open,
- Π⁰₂ if T is compact,
- Σ⁰₃ if T is closed,
and each bound is **sharp on one fixed regular projective variety Y\*** (Σ⁰₃ on a Zariski-open part of it, or on an affine variety, since for projective Y every closed T is compact).

**Theorem D (one variety carries every c.e. closed set).** For the fixed Y\* and g\*, the fibres C_e of g\*(C(Y\*)) run through all c.e. closed subsets of [0,1]. Hence every question about the topology of these closures attains, on one variety, its exact complexity for c.e. closed sets:

| Question about the fibre C_e | Complexity |
|---|---|
| C_e = ∅ | Π⁰₁-complete |
| C_e meets a given point (equivalently, C(Y\*) meets a fibre of g\*) | Π⁰₂-complete |
| [0,1] ⊆ C_e | Π⁰₂-complete |
| C_e has finitely many connected components (Mazur's question) | Σ⁰₃-complete |
| C_e is uncountable | Σ¹₁-complete |
| C_e is countable | Π¹₁-complete |

**Proposition D3.1 (intrinsic upper bound).** For every projective Y over ℚ, "C(Y) has finitely many connected components" is Σ⁰₃, uniformly in Y. So Mazur's conjecture, as a decision problem, sits at Σ⁰₃.

**Corollary D5.1 (weak approximation).** On one fixed regular projective variety, deciding whether the closure of Y(ℚ) in ∏_{v∈Σ} Y(ℚ_v) meets a given product of compact algebraic test sets is Π⁰₂-complete.

## Corollaries and antecedents

| Result | How it follows |
|---|---|
| Mazur's Conjecture 3 fails (Mazur's own observation conditional on ℤ Diophantine in ℚ; recorded by Bhargava–Burungale for an affine hypersurface; companion packages MazurConjectureFailsForSmoothProjectiveVarieties, ExplicitSmoothProjectiveCounterexampleToMazur) | Theorem D: C_e can be ℕ ∪ {∞}, a Cantor set, or any c.e. closed set |
| Continuum many components on a smooth projective variety (companion package) | Theorem D with C_e a Cantor set (value-set form) |
| Fixed-object universality, i.e. Murphy's law for decision problems (FixedObjectUniversalityForDecisionProblems) | Σ⁰₁ row of Theorem C: one fixed variety, open test boxes, answer sets = all c.e. sets |
| Kozachinskiy–Pasten–Vidaux (arXiv 2611.17124, §2): Zariski closure computation decides infinitude | Real-topology analogue: Theorem C(b), Π⁰₂-complete as a many-one statement on one fixed variety |
| **New:** Π⁰₂ / Σ⁰₃ / Σ¹₁ completeness of natural topological questions about rational points on one fixed variety | Theorems C, D |
| **New:** Mazur's question is Σ⁰₃ for every projective variety, and Σ⁰₃-complete on value-set fibres of one fixed variety | D3.1, D3.2 |
| **New:** weak approximation at a test set is Π⁰₂-complete on one fixed variety | D5.1 |
| **New:** real-bounded Diophantine definitions over ℚ (Theorem A), a Poonen-free route to all affine statements | Theorem A |

## What is new, and what is routine

New here: the bounded-witness gadget; the identification of value-set closures with c.e. closed sets; the compactness law with matching lower bounds on one fixed variety; the Σ⁰₃ upper bound for Mazur's question; and the analytical-level (Σ¹₁) statement. The ingredients are Bhargava–Burungale, Poonen's Theorem 1.3, Tarski–Seidenberg and classical computability. Once Theorem B is in place, the lower bounds are short codings. We did not find these statements in Kozachinskiy–Pasten–Vidaux, in Bhargava–Burungale, or in the earlier Mazur packages. The novelty check is limited to these sources and arXiv title searches.

## Open questions

1. Is "C(Y) has finitely many components" Σ⁰₃-complete *intrinsically*, as Y ranges over smooth projective varieties over ℚ? (Our hardness is for value-set closures; the fibres of g\* are not controlled.)
2. Is membership of a single real algebraic point in C(Y) Π⁰₂-complete on one fixed variety?
3. Can Y\* be taken geometrically integral, with the same completeness statements?
4. Is Zariski density of rational points Π⁰₂-complete (many-one) as the variety varies?
5. Number fields: the same with K in place of ℚ needs ℤ Diophantine in K (known for totally real K by Bhargava–Burungale, arXiv 2612.08971; open in general).

## Credits

Bhargava–Burungale (arXiv 2611.16130); Poonen (Theorem 1.3 and Proposition 6.2 of arXiv 0712.1782); Mazur (conjectures on the topology of rational points); Cornelissen–Zahidi (topology of Diophantine sets); Kozachinskiy–Pasten–Vidaux (arXiv 2611.17124); Davis–Putnam–Robinson–Matiyasevich; Tarski–Seidenberg; Kleene (Σ¹₁ normal form); companion packages MazurConjectureFailsForSmoothProjectiveVarieties, ExplicitSmoothProjectiveCounterexampleToMazur, FixedObjectUniversalityForDecisionProblems.
