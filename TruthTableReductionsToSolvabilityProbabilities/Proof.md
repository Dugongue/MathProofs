# Truth-table reductions to solvability probabilities: proofs

Written proof, not independently audited.

## 0. Setting

As in `SolvabilityProbabilitiesAndStrongReducibilities`. I is a computable instance space (for H10 over Z: all polynomial equations with integer coefficients, in a fixed computable enumeration). A *complete code* is a decidable prefix-free set P ⊆ {0,1}* with μ(P) = 1, together with a computable bijection code: I → P (whose inverse is then computable too). For A ⊆ I,

  Ω(A) := Σ_{x ∈ A} 2^{−|code(x)|}.

Reals are identified with their binary expansions, taking the expansion that does not end in 1s. The standard complete code is P₀ := {1^m 0 w : m ≥ 0, |w| = m}. Its level m consists of 2^m words of length 2m + 1, so μ(P₀) = Σ_m 2^m 2^{−(2m+1)} = Σ_m 2^{−(m+1)} = 1.

## 1. A code that writes the answers as digits

**Theorem 1.** Let A ⊆ I. Suppose there is an infinite decidable D ⊆ I ∖ A such that U := I ∖ D is infinite. Then there is a computable bijection code: I → P₀ such that, writing U = {u₀, u₁, …} in increasing order,

  Ω(A) = Σ_{m ≥ 0} A(u_m)·2^{−(2m+1)}.

So digit 2m + 1 of Ω(A) is A(u_m), and every even-position digit is 0. Consequently A ≤_{1-tt} Ω(A) (one query, identity table, for x ∈ U; constant answer "no" for x ∈ D, since D is decidable), and Ω(A) ≤_tt A. No assumption on A beyond the existence of D is needed (A need not be c.e.).

*Proof.* D and U are decidable and infinite. List D = {d₀ < d₁ < …}. For each level m, list its words in lexicographic order, p_{m,0} < … < p_{m,2^m−1}. Define code⁻¹ on P₀ level by level:
- code⁻¹(p_{m,0}) := u_m;
- code⁻¹(p_{m,j}) := the next unused element of D, for 1 ≤ j < 2^m, taken in increasing order (level 0 has no such words, level 1 takes d₀, level 2 takes d₁, d₂, d₃, and so on).

Every element of U is used exactly once (u_m at level m), and every element of D exactly once (D is consumed in order, and Σ_m (2^m − 1) = ∞). So code⁻¹ is a bijection P₀ → I. Both directions are computable: to find code(x), decide whether x ∈ D; if x = u_m, its word is p_{m,0}; if x = d_i, locate the level and position by counting.

Words naming elements of D contribute nothing to Ω(A), since D ∩ A = ∅. Word p_{m,0} has weight 2^{−(2m+1)}. Hence Ω(A) = Σ_m A(u_m) 2^{−(2m+1)}. The terms occupy pairwise distinct odd positions, so there are no carries. The resulting expansion has 0 at every even position, so it does not end in 1s and is the expansion used. The reductions: for x ∈ U with x = u_m (m computable from x), x ∈ A iff digit 2m + 1 of Ω(A) is 1; for x ∈ D answer "no". Conversely digit 2m + 1 of Ω(A) is A(u_m) and the other digits are 0. ∎

**Corollary 2.** Let A = H10(Z). Take D := the equations c = 0 with c a non-zero integer constant (no unknowns). D is decidable, infinite, disjoint from A, and U = I ∖ D is infinite. Under the code of Theorem 1, H10 ≤_{1-tt} Ω(H10) ≤_tt H10. The same holds for every Diophantine problem in which a decidable infinite family of instances is known to be unsolvable, and its complement is infinite: H10 over rings of integers, over Q, over F_q[t], the product and fixed-shape fragments, and so on.

*Remarks.*
- Theorem 1 shows that, under a complete code, "A ≤_tt Ω(A)" is not a property of the problem A. For every problem in the scope of Theorem 1 there is a code that makes it true. Theorem 2.1(b) of `SolvabilityProbabilitiesAndStrongReducibilities` gives a c.e. X and a code with X ≰_tt Ω(X). Its X is built against that code, which is consistent with Theorem 1.
- The code of Theorem 1 is complete and uses the standard prefix-free set P₀. Only the bijection with the instances is non-standard.

## 2. The randomness route is closed

To show H10 ≰_tt Ω(H10) for some code, one might try to make Ω(H10) Martin-Löf random and apply:

**Fact (Bennett 1988; Juedes–Lathrop–Lutz 1994, used as cited).** The halting set is not tt-reducible to any Martin-Löf random sequence.

Since H10 ≡_m K, a random Ω(H10) would give H10 ≰_tt Ω(H10). But under every code of computable measure, μ(X) is not random for any c.e. X ⊆ P (`SolvabilityProbabilitiesAreNotRandom`, Theorem 2, a relative of Bienvenu–Downey's characterisation of Solovay functions). So Ω(H10) is never random under a complete code, and this route gives nothing.

For the record, a direct attempt fails as that theorem predicts. One can try to realise a random left-c.e. α ≤ 1/4 as μ(X) for c.e. X ⊆ P₀ by paying the increments of α greedily with unused words. A deficit r can only be paid with words of weight ≤ r, that is from levels m ≥ (log₂(1/r) − 1)/2. Their total capacity is of order √r, and earlier small payments can exhaust it. The deficit can then get stuck, and it must, by the cited theorem.

## 3. Why every code is harder

A negative answer would need a code, built in stages by back-and-forth, together with a controlled c.e. set V placed into H10 by 1-completeness, such that each truth table Φ_e is defeated on some controlled witness. Our attempts run into the following obstacle. Uncontrolled instances must be placed somewhere. Those placed before the use q of Φ_e's table is known can sit at weights ≥ 2^{−q}. Their digits are 0 → 1 limits. Defeating Φ_e needs an irreversible enumeration decision made before they settle. Placing uncontrolled instances at isolated odd positions, as in Theorem 1, removes carries but not this dependence. Each witness then has finitely many uncontrolled digits that can still change, and we found no strategy that bounds the injuries.

## 4. Weakest steps

1. Theorem 1 is elementary. The only point to check is that the expansion with 0s at all even positions is the one the reductions read, which holds because it does not end in 1s.
2. The Bennett / Juedes–Lathrop–Lutz fact is cited, not reproved. It is used only to explain a closed route, not in any positive statement.
