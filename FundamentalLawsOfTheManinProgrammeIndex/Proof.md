# Proofs for the synthesis statements of the index

The theorems of the four laws are proved in their own packages (README §8). This file proves only the statements that the index itself makes: that the four laws are mutually consistent on their common boundary, and the placements in §2–§3 that are not literally in a source package.

## 1. Consistency of Laws I and IV

Law I (FullGateLawForExistentialUniversality, Theorem P): a full integral gate makes M programmable. Law IV (RectangularityObstruction…, Theorem 1): rectangular structures are never programmable. Consistency requires that a full gate is never rectangular. This is Theorem 2 of RectangularityObstruction… applied to f with 0 ∈ A: f(0, y) = 0 and f(x, 0) = 0 by biadditivity, and f(a, b) ≠ 0 for the infinite-order value. ∎

Law I, Theorem T, and Law IV, Theorem 1 of UniversalityLadder…, both give programmable ⇒ IP; they are the same argument (a family containing all finite subsets of an infinite set shatters it).

## 2. Consistency of Laws I and II on boxes

Law II says a box makes interaction invisible (boxed problems are at most NP-complete) and creates order. Law I's programmability concerns unboxed pp-formulas. A box intersects every answer set with a finite set, so a boxed fixed formula realises only finitely many answer sets and is never programmable; this is consistent with both laws and with AdelicCompactnessLawForBoundedEquations (bounded problems carry no infinite gate). ∎

## 3. Consistency of Laws II and IV on counting

Law II's counting rung (finite templates) is "Mal'tsev polymorphism, plus strong balance". Law IV, Lemma 0 and Theorem 4 of RectangularityObstruction…, identify Mal'tsev with rectangularity of pp-relations on finite templates. So the counting rung and the programmability obstruction are one property read on finite and on infinite structures. Nothing more is claimed: an infinite rectangular structure can have undecidable pp-theory (ℤ[1/p : p ∈ S]), and a finite one can be #P-hard to count without balance.

## 4. Placement of Law III on the rectangular rung

The rigid side of Law III consists of problems whose witness sets are torsors under groups: rational points of torsors under abelian varieties and linear groups, Selmer and Mordell–Weil groups, Néron–Severi classes. A torsor P under a group G carries the heap operation m(p, q, r) = p · (q⁻¹ r), where q⁻¹ r ∈ G is the unique g with q g = r; m(p, q, q) = p and m(q, q, r) = r, so m is a Mal'tsev operation on P. This is a placement, not a theorem: Law III's rigidity proofs use finiteness of Ш or the Tate conjecture, not rectangularity, and Law IV gives only "not programmable" for structures whose basic relations are preserved by m, which is weaker than decidability.

## 5. The refuted candidates of §3

Each refutation is proved in the package named in the table. For the first row: ℤ[1/p : p ∈ S] (UniversalityLadder…, Theorem 2; FullGateLaw…, Corollary 4.1) is a module, hence one-based and stable, and has Σ⁰₁-complete existential theory when S = {p_e : e ∈ K}. For the third row: exact subset sum Σ aᵢxᵢ = t with xᵢ ∈ {0, 1} is NP-complete (Karp), while unboxed linear systems over ℤ are solved in polynomial time by Hermite or Smith normal form (Kannan–Bachem). For the "Murphy ⇒ computational universality" row: ℝ, ℂ and ℚ_p are NIP, so not fixed-instance universal (UniversalityLadder…, Theorem 1), while Mnëv–Vakil universality holds over them.
