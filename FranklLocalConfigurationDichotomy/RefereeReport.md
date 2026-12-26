# Referee report on three packages

Every step was rebuilt by hand, including the numerical comparisons. No computer algebra or formal proof was used. "Correct" means that the written proof is complete up to the remarks below. Outside theorems were taken as stated in the literature.

## Summary

| Package | Item | Verdict |
|---|---|---|
| FranklThreePointTransversals | two-point transversals (§1) | correct |
| | equivalence with smallest transversal three, and c₃ = c (§2) | correct |
| | lattice form, breadth = VC-dimension, breadth ≤ 2 (§§2–3) | correct |
| | transversals without Frankl points (§4) | correct |
| FranklSparseSeparatingFamilies | Lemma 6, Theorem 1 | correct |
| | Corollary 4 (10n/3; 4n; 5n) and the remark on 4.4n | correct, given the quoted small cases |
| | Lemma 8, Proposition 7 | correct |
| | Theorems 2 and 3 | correct after adding one easy line (n ≤ m) |
| | Corollary 5 and its sharpness | correct |
| FranklPositiveDensity | Theorem 1, Corollaries 2 and 3 | correct; Theorem 1 needs V₀ = ⋃𝓖 in its statement; **not new**, see below |
| | inequality (1) | correct |
| | Theorem 4 (supersets of at most three points) | correct |

## 1. FranklThreePointTransversals

* §1. The case of no member containing both points is handled correctly: then one point lies in all m − 1 ≥ m/2 nonempty members. A transversal with one point is included.
* §2. The union-closure, the count m = 1 + M³((1+δ)³ − 1) and the degrees M³δ(1+δ)² are right. The condition δ² + δ ≤ 1 gives a strict inequality because of the extra member ∅. The central limit theorem gives δ_r → δ₀ because |Y₁| is not constant (∅ ∈ G ≠ {∅}) and the limit law has no atoms. The entropy bound uses natural logarithms, which the text does not say. The largest frequency is controlled at all points, the three new ones and the old ones.
* c₃ = c uses c > 1/3. This is available from the published bound (3 − √5)/2.
* §3. The breadth argument covers breadth one. Self-duality of breadth is standard.
* §4. The counts 20, 9, 14, 1217 and 576 are right, and so is the induction on k.

No repair is needed.

## 2. FranklSparseSeparatingFamilies

* **One unstated fact.** If some element lies in every member, the text says cm + (1−c)n ≤ m. This needs n ≤ m. Proof: at most one element lies in every member, because the family is separating. For the other n − 1 elements the sets M_x are different members, all different from V. So n − 1 ≤ m − 1.
* Lemma 6 is right. The second element y is needed, since the element maximising a_x may have a non-maximal column.
* Theorem 1 uses h(xy) ≥ (φ/2)(x h(y) + y h(x)). The published one-variable inequality h(x²) ≥ φ x h(x) (Boppana, arXiv:2301.09664, by calculus) implies it as follows. Put k(u) = e^u h(e^(−u)) for u > 0 and L = −log(1 − e^(−u)). Then k(u) = u + (e^u − 1)L, k′(u) = e^u L and k″(u) = e^u (L − 1/(e^u − 1)). Now L = log(1 + 1/(e^u − 1)) ≤ 1/(e^u − 1), so k is concave. Hence k(u+v) ≥ φ k((u+v)/2) ≥ (φ/2)(k(u) + k(v)), which is the claim divided by xy, for x = e^(−u) and y = e^(−v). The cases x or y ∈ {0, 1} are immediate.
* Corollary 4. The monotonicity in m and the three evaluations are right: 0.4768 against 0.4787, 0.49241 against 0.49259, and 0.49981 against 0.5 − 10⁻⁹. For m ≤ 46 the text combines n ≥ 12 with m ≥ 4n − 1 for a counterexample of least size. This is how Hu states it (Theorem 1 of arXiv:1706.06167), and it gives m ≥ 47 for every counterexample. The remark on 4.4n is also right (0.49763 against 0.49833), but rests on an unrefereed computer-assisted bound.
* Lemma 8. The number of index sets I is fixed while b → ∞, so the unions with |I| ≥ 2 are negligible together. Two fixed positions are both outside {W} with probability at most q², also when sampling without replacement.
* Proposition 7. The multiplier conditions, the two entropy identities and the derivative of g are right. The last line in fact gives c − P ≤ 1.58 √(Δ/log N).
* Theorem 3. The new tops contain all old elements, and an old element has frequency at most pN + s < m/2 exactly because s < (1−2p)N. Right.
* Corollary 5. The map A ↦ A′ is injective because q ≥ p puts every M_x with x in a difference of two members into 𝓗. Right.
* Hu's Theorem 2 is quoted correctly. (The arXiv version prints |U(B)| where |B| is meant.)

## 3. FranklPositiveDensity

* Theorem 1. The clause "contains every superset of V₀" needs V₀ = ⋃𝓖. The proof says so, but the statement allows a larger ground set. With this convention everything is right, including separation of new and old points.
* Corollary 2 and Corollary 3 are right, including s = n₀ = n.
* Theorem 4. The following were rechecked: the inequalities (2) and (3); the use of Daykin's inequality |𝓚∨𝓛||𝓚∧𝓛| ≥ |𝓚||𝓛|; the bound of η2^w for the missing upward edges, which uses that ∅-fibre members act on every fibre; the facts (a)–(e) on the isoperimetric function; the split over pairs in (6); all five cases of (7); and the convexity of ψ. The cases cover every pair a ≤ b, with ties and boundary values. W = ∅ is excluded correctly.

**Priority.** The main reduction is not new. X. Bai, *The union-closed sets conjecture for dense families* (22 December 2026, doi:10.5281/zenodo.25519906), Section 11.1, defines for a counterexample F ∋ ∅ on [n] and a disjoint set R

F_R = {∅} ∪ {A ∪ B : ∅ ≠ A ∈ F, B ⊆ R},

shows that it is a counterexample with (|F| − 1)2^|R| + 1 members, and concludes that it is enough to know the conjecture for |F| ≥ ε2ⁿ, for every ε > 0 and n ≥ n₀(ε). This is the construction of Theorem 1, with the same count, and the first equivalence of Corollary 2. (A fixed sequence ε_n → 0 instead of all ε is a trivial variation.) Section 11.1 does not state the following, although they follow at once from its construction: that separation is preserved, that all supersets of V₀ are present, the equivalence with families containing all supersets of an s-point set, and Corollary 3. Theorem 4 is not stated there, but it follows in a few lines from Bai's local theorem, as the package says. The proof in the package does not depend on that theorem.

The package should credit Section 11.1. Its sentence that no earlier source for Corollary 2 was found should be replaced.
