# Diophantine integers in number fields: an equivalence lattice and an incompatibility with Mazur's conjecture at every archimedean place

**Status: written proof, not independently audited.**

## Summary

Let 𝒟 be the class of number fields K in which ℤ is a Diophantine subset. Bhargava–Burungale (arXiv 2611.16130) put ℚ in 𝒟, and arXiv 2612.08971 puts every totally real field in 𝒟. Whether an imaginary quadratic field lies in 𝒟 is open. We run the two hypothesis worlds "K ∈ 𝒟" and "K ∉ 𝒟" (a *hypoworld* is a hypothesis world: the hypothesis together with everything already proved) and pair them with Mazur's conjecture on the topology of rational points, taken at an arbitrary archimedean place. There are three outputs.

1. **Theorem 1 (equivalence).** For every number field K, the following six statements are equivalent: ℤ is Diophantine in K; ℚ is Diophantine in K; O_K is Diophantine in K; every subfield of K is Diophantine in K; some totally real subfield of K is Diophantine in K; ℤ is Diophantine in some finite extension of K.
2. **Corollary 2 (lattice laws).** 𝒟 is closed under subfields. Hence "every abelian field is in 𝒟" is equivalent to "every cyclotomic field is in 𝒟", and "every number field is in 𝒟" is equivalent to "every Galois number field is in 𝒟". A CM field K lies in 𝒟 iff K⁺ is Diophantine in K.
3. **Theorem 3 (incompatibility).** For every number field K and every archimedean place v, Mazur's conjecture for (K, v) and "K ∈ 𝒟" cannot both hold. The world-independent fallout is that Mazur's conjecture fails at every archimedean place of every field in 𝒟, so in particular at every place of every totally real field. For an imaginary quadratic K, the complex-place Mazur conjecture would make ℚ, ℤ and O_K all non-Diophantine in K. It would also force every ℚ-variety violating Mazur over ℚ, including the Bhargava–Burungale variety, to gain new points over K.

## Worlds used

- H = "K ∈ 𝒟", for each K (equivalently "ℚ is Diophantine in K"), and its negation.
- M(K,v) = Mazur's conjecture for K at the archimedean place v: for every K-variety X, the closure of X(K) in X(K_v) has finitely many connected components.
- Pair worlds: H ∧ M(K,v) is inconsistent (Theorem 3). ¬H ∧ M(K,v) is consistent with everything we know. H ∧ ¬M(K,v) is what happens for totally real K.
- Theorem 1 is used inside both worlds. It shows that the hypotheses "ℚ Diophantine in K", "O_K Diophantine in K" and "ℤ Diophantine in K" are one hypothesis, not three.

## Results

| Statement | Type | Status | Score |
|---|---|---|---|
| Thm 1: the six conditions (a)–(f) are equivalent for every number field K | C | PROVED from Bhargava–Burungale, arXiv 2612.08971, Denef / Koymans–Pagano | 5.5 |
| Cor 2(i): 𝒟 is closed under subfields (Weil restriction) | A | PROVED | 4.5 |
| Cor 2(ii)–(iv): all abelian fields in 𝒟 ⇔ all cyclotomic fields in 𝒟; 𝒟 = all fields ⇔ all Galois fields in 𝒟; CM K ∈ 𝒟 ⇔ K⁺ Diophantine in K | C | PROVED | 4.5 |
| Cor 2(v): for every K, H10(K) ≤_m H10(ℚ); for K ∈ 𝒟, H10(K) ≡_m H10(ℚ), which is Σ⁰₁-complete | D | PROVED (both reductions are standard) | 4 |
| Lemma 3.1: under M(K,v), every Diophantine subset of Kⁿ meets only finitely many connected components of its v-adic closure | — | PROVED (the Cornelissen–Zahidi mechanism, at any archimedean place) | 3 |
| Thm 3: ¬(M(K,v) ∧ K ∈ 𝒟) for every K and every archimedean v | B | PROVED | 5 |
| Cor 3.2: M(K,v) is false for every K ∈ 𝒟 and every archimedean v, in particular for all totally real K | A | PROVED (the case K = ℚ was known) | 4.5 |
| Cor 3.3: M(K,∞) for imaginary quadratic K ⇒ ℚ, ℤ, O_K are not Diophantine in K, and no extension of K is in 𝒟 | D | CONDITIONAL on M(K,∞) | 4 |
| Prop 3.4: a ℚ-variety W that violates Mazur over ℚ and has W(K) = W(ℚ) refutes M(K,∞). Under M(K,∞), the Bhargava–Burungale variety V has V(K) ≠ V(ℚ) | B / disagreement target | PROVED | 3.5 |
| Prop 4: if some E/ℚ has rank E(K) = rank E(ℚ) ≥ 1 (true for every quadratic K if Sha is finite, Mazur–Rubin), then K contains an infinite Diophantine subset of ℚ | D | CONDITIONAL on the existence of such E | 3 |
| "Mazur–Rubin–Shlapentokh give ℚ Diophantine in K" | — | KILLED: their theorem (J. Number Theory 254, 2024) is about O_K over O_L, rings only | — |

## Open questions

1. Is ℚ Diophantine in ℚ(i)? Equivalently, by Theorem 1, is ℤ Diophantine in ℚ(i)? Is O_ℚ(i) Diophantine in ℚ(i)?
2. Is 𝒟 closed under composita? If K₁, K₂ ∈ 𝒟, is K₁K₂ ∈ 𝒟?
3. Is M(K,∞) true for some imaginary quadratic K? A single Mazur-violating ℚ-variety that is Diophantine-stable for K/ℚ would refute it (Prop 3.4). Diophantine stability is known only for curves and abelian varieties, and those satisfy Mazur's conjecture.
4. Can the infinite Diophantine subset S ⊆ ℚ of Prop 4 be upgraded to all of ℚ, for example by showing that bounded rational expressions in S exhaust ℚ?

## Credits

The inputs are: Bhargava–Burungale (arXiv 2611.16130, ℤ Diophantine in ℚ); arXiv 2612.08971 (totally real fields); Denef (1975) and Koymans–Pagano (arXiv 2412.01768) for ℤ Diophantine in O_K; Cornelissen–Zahidi (2000) for the topological mechanism over ℚ; Mazur (1992, 1995) for the conjecture; Mazur–Rubin (Diophantine stability) and Mazur–Rubin–Shlapentokh (J. Number Theory 2024). The trap-field law of this repository already contains the imaginary-quadratic CM case of (a) ⇔ (b) (TheTrapFieldLawFinalDichotomy, Theorem 8). Here it is extended to all number fields and to O_K and subfields, and the lattice and Mazur pairing are added.
