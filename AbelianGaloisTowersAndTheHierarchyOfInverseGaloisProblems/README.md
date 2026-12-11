# Abelian Galois towers and the hierarchy of inverse Galois problems

**Status: informal, not independently audited.** No computation is used as proof.

**Question.** The inverse Galois problem and its profinite forms are often described as having a Σ¹₁ "infinite witness" signature: an isomorphism of profinite groups, or an infinite compatible tower of fields. Where do these statements really sit in the arithmetical and analytical hierarchies, and does the Σ¹₁ compiler (Diophantine problems over O(ℂ²) with exponentials, over big Witt vectors with Frobenius; D. Ganz, Hexagon 2612.00734) have anything to act on?

**Answer.** Every finite-group form is arithmetical (Σ⁰₁ per group, Π⁰₂ as a conjecture). Shafarevich's freeness conjecture for G_{ℚ^ab} is Π⁰₂, because Iwasawa's criterion replaces the isomorphism by an extension property. Infinite towers with ramification in a fixed finite set are Π⁰₁ (König). For unrestricted infinite towers we settle the abelian case completely: we give an explicit criterion for which abelian profinite groups are Galois groups over ℚ, and we prove that the realisability problem for computably presented abelian profinite groups is **Π⁰₃-complete**. The Σ¹₁ form therefore collapses to Π⁰₃ in the abelian case, and the general tower problem is Π⁰₃-hard. Its exact position is open.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For a finite group G (multiplication table), "G is a Galois group over ℚ" is Σ⁰₁, and so is regular realisability over ℚ(t). IGP and regular IGP are Π⁰₂ sentences | PROVED |
| 2 | Shafarevich's conjecture (G_{ℚ^ab} ≅ F̂_ω) is equivalent to a Π⁰₂ sentence. The naive Σ¹₁ form ("there is an isomorphism") is a CORRECTION target | PROVED (uses Iwasawa's criterion) |
| 3 | For computably presented profinite groups, "G ≅ F̂_ω" is Π⁰₂-complete | PROVED |
| 4 | Realising a computably presented profinite G as Gal(K/ℚ) with K unramified outside a fixed finite set S is Π⁰₁ | PROVED |
| 5 | **A countably based abelian profinite group A is Gal(K/ℚ) for some K if and only if, for every prime ℓ, A_ℓ / cl(tors A_ℓ) is procyclic** (A_ℓ the ℓ-Sylow factor). Equivalently, the dual torsion group B = A^∨ satisfies rank (ℓ^ω B)[ℓ] ≤ 1 for every ℓ | PROVED (new as stated; ingredients classical) |
| 6 | **Realisability over ℚ of computably presented abelian profinite groups is Π⁰₃-complete.** Hence realisability of computably presented profinite groups over ℚ is Π⁰₃-hard, with the trivial Σ¹₁ upper bound | PROVED (new) |
| 7 | Exact position of general tower realisability over ℚ: arithmetical, or Σ¹₁-complete? | OPEN |
| 8 | Barrier: no completeness theorem for the family {G : G realisable} can be proved unless IGP is false, since under IGP that family is decidable. The compiler can act only as a refutation strategy | PROVED (elementary) |

Sanity checks on Row 5: ℤ_ℓ² is not a Galois group over ℚ (ℚ has a unique ℤ_ℓ-extension), consistent with the criterion; ∏ₙ ℤ/ℓⁿ is one (torsion is dense), realised by a compositum of cyclic fields of conductor p ≡ 1 mod ℓⁿ.

## What the Σ¹₁ method did and did not give

* **Step 1 (extract the witness).** Rows 1–4 and 6 replace each infinite witness by arithmetic. There are two collapse mechanisms. For freeness it is an *extension property*, the profinite dual of a Fraïssé characterisation: G ≅ F̂_ω iff every finite embedding problem is properly solvable. For towers with bounded ramification it is *compactness*: Hermite–Minkowski makes the tree finitely branching. This is the same mechanism as Theorem 4 of DiophantineProblemsOverWittVectors, where ℤ_p coefficients cap H10 at Π⁰₁. For unrestricted abelian towers the collapse comes from class field theory plus Ulm theory, and Π⁰₃ is exact.
* **Step 2 (compile).** Nothing is genuinely Σ¹₁ in the abelian case. In general the tower problem stays between Π⁰₃ and Σ¹₁. Compiling an instance into a Witt-vector or O(ℂ²) system produces a system whose solvability is equivalent to the instance, so no information is gained (Row 8 and Proof §8).
* **Step 3 (geometry).** Nothing beyond class field theory was needed. No Nevanlinna or p-adic Hodge input bears on Rows 1–6.

## Prior art

Kronecker–Weber; Pontryagin duality; Dirichlet's theorem; Prüfer's theorem (countable abelian p-groups without elements of infinite height are direct sums of cyclic groups) and Ulm subgroups (Fuchs, *Infinite Abelian Groups*); Iwasawa's criterion for F̂_ω and Iwasawa's theorem that the maximal prosolvable quotient of G_{ℚ^ab} is free prosolvable; Fried–Jarden, *Field Arithmetic* (embedding problems, Hilbertian fields); Hermite–Minkowski; Shafarevich (solvable groups are Galois over ℚ); Kuyk (ℚ^ab is Hilbertian). That quotients of ℤ̂^× are dual to subgroups of its character group is folklore. We did not find the criterion of Row 5 or the Π⁰₃-completeness of Row 6 stated.

## Open questions

1. Is realisability over ℚ of computably presented (nonabelian, or prosolvable) profinite groups arithmetical? A proof of Σ¹₁-hardness would need towers whose existence encodes an ill-founded tree. No unconditional handle on quotients of G_ℚ is known that would allow this.
2. Number fields k ≠ ℚ: the analogue of Row 5. The ℤ_ℓ-rank part involves Leopoldt's conjecture (r₂ + 1 + defect).
3. Is Row 4 Π⁰₁-complete as a family in (G, S)?

## Credits

L. Kronecker, H. Weber, L. Pontryagin, H. Prüfer, H. Ulm, L. Fuchs, K. Iwasawa, I. R. Shafarevich, M. Fried, M. Jarden, W. Kuyk, H. Minkowski, C. Hermite, D. König, S. C. Kleene. The Σ¹₁ compiler framework is from D. Ganz, Hexagon 2612.00734, and the companion packages DiophantineProblemsOverWittVectors and FrobeniusAloneOverWittVectors.

Files: [Proof.md](Proof.md).
