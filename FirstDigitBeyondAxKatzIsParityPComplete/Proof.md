# The first binary digit beyond the Ax–Katz bound is ⊕P-complete for cubics

## 0. Question and answer

Over a finite field, point counts carry forced structure. Chevalley–Warning gives divisibility by p, and Ax (1964) gives divisibility by q^{⌈n/d⌉−1}. Over F₂, for f of degree d in n variables,

 Z(f) := #{x ∈ F₂ⁿ : f(x) = 0} ≡ 0 (mod 2^{⌈n/d⌉−1}).

Below the bound every digit is 0. How hard is the first digit that is *not* forced?

- **Theorem 1 (digit formula).** Let d ≥ 2, n = dk, and f ∈ F₂[x₁, …, x_n] multilinear of degree ≤ d. Let H_d(f) be the d-uniform hypergraph on [n] whose edges are the supports of the degree-d monomials of f. Then
  Z(f) / 2^{k−1} ≡ #PM(H_d(f)) (mod 2),
  where #PM is the number of perfect matchings (partitions of [n] into edges).
- **Corollary 2 (d = 2).** For quadratics with n = 2k, the digit is the parity of perfect matchings of the graph of quadratic monomials. That is Pf(A_f) over F₂, computable in polynomial time.
- **Theorem 3 (d = 3).** For cubics with 3 | n, computing the digit Z(f)/2^{n/3−1} mod 2 is ⊕P-complete. It is polynomial-time equivalent, in both directions and without loss, to the parity of perfect matchings of 3-uniform hypergraphs. The same holds for every degree d divisible by 3.
- **Proposition 4.** For every d and n, the digit Z(f)/2^{⌈n/d⌉−1} mod 2 lies in ⊕P.

So the forced structure is exactly sharp. All digits below Ax–Katz are 0 for every polynomial. The first free digit is a Pfaffian for d = 2 and ⊕P-complete for d = 3. Over Z in a box nothing is forced: the parity of the number of natural points of x² + βz = ν is already ⊕P-complete (companion package PointCountsOfTwoUnknownQuadraticsAndTodasTheorem).

## 1. Proof of Theorem 1

Put S(f) = Σ_x (−1)^{f(x)} = 2Z(f) − 2ⁿ.

Write f = Σ_{m∈𝓜} m as a sum of distinct multilinear monomials. Regard each m(x) ∈ {0, 1} as an integer. Then (−1)^{f(x)} = ∏_{m∈𝓜} (1 − 2m(x)), so

 S(f) = Σ_{J⊆𝓜} (−2)^{|J|} Σ_x ∏_{m∈J} m(x) = Σ_{J⊆𝓜} (−2)^{|J|} 2^{n − |U_J|},

where U_J is the union of the supports of the monomials in J. (∏_{m∈J} m(x) = 1 iff every variable in U_J is 1.)

The 2-adic valuation of the term for J is v(J) = |J| + n − |U_J|, and |U_J| ≤ min(n, d|J|).
- If |J| ≥ k + 1, then v(J) ≥ |J| ≥ k + 1.
- If |J| ≤ k, then v(J) ≥ |J| + dk − d|J| = k + (d − 1)(k − |J|) ≥ k. Equality holds iff |J| = k and |U_J| = dk = n, i.e. J consists of k monomials of degree exactly d with pairwise disjoint supports covering [n].

Hence S(f) ≡ (−2)^k·#PM(H_d(f)) (mod 2^{k+1}), so S(f)/2^k ≡ #PM(H_d(f)) (mod 2).

Finally, Z(f)/2^{k−1} = (2ⁿ + S(f))/2^k = 2^{n−k} + S(f)/2^k. Since d ≥ 2, n − k ≥ 1, so Z(f)/2^{k−1} ≡ S(f)/2^k (mod 2). ∎

The same computation shows S(f) ≡ 0 mod 2^k, which is Ax's theorem for q = 2 and d | n. This elementary route to Ax–Katz over F₂ is classical in spirit; compare Ward's and Wilson's elementary proofs. Hou (2015) gives a general coefficient criterion E(f) for when Ax's bound is met. E(f) is a homogeneous polynomial of degree (q − 1)⌈n/d⌉ in the coefficients, which matches the degree-k polynomial #PM here. Theorem 1 is presumably its q = 2, d | n case made explicit. Hou remarks that E(f) is not explicit in general; we did not check the specialisation line by line.

*Note on representations.* If f is given with non-multilinear monomials, reduce by x_i² = x_i first. This does not increase the degree and does not change the function, hence does not change Z(f).

## 2. Corollary 2 (d = 2)

For a graph G on 2k vertices, #PM(G) mod 2 equals Pf(A_G) over F₂, where A_G is the adjacency matrix: over F₂ a symmetric zero-diagonal matrix is alternating, and the signs in the Pfaffian disappear. Pfaffians over a field are computable in polynomial time by elimination. KNOWN; compare the classical computation of Z(f) for quadratics by Dickson's normal form, which gives all digits.

## 3. Theorem 3 (d = 3)

**Upper bound.** By Theorem 1, the digit is ⊕PM(H₃(f)), and a perfect matching is a polynomial-size certificate checkable in polynomial time. So the problem is in ⊕P.

**Equivalence.** Conversely, every 3-uniform hypergraph H on [3k] is H₃(f_H) for f_H = Σ_{e∈H} ∏_{i∈e} x_i. So ⊕PM₃ (parity of perfect matchings of 3-uniform hypergraphs) and the cubic Ax–Katz digit are the same problem up to this trivial translation.

**Hardness.** We compose parsimonious reductions:
- #3SAT → #Positive-1-in-3-SAT is parsimonious (Hunt, Marathe, Radhakrishnan and Stearns 1998, Theorem 3.8, where the problem is called 1-Ex3MonoSat).
- #Positive-1-in-3-SAT → #3-Dimensional Matching is parsimonious (Bosboom, Demaine and Kimball, Path Puzzles, Theorem 2.2; the reduction uses the Garey–Johnson variable gadget and they verify the bijection).
- A 3-dimensional matching instance is a tripartite 3-uniform hypergraph, and its perfect 3D matchings are its perfect matchings.

The composition is parsimonious, so ⊕3SAT ≤ ⊕PM₃ by many-one reductions. ⊕3SAT is ⊕P-complete (parsimonious Cook–Levin; Papadimitriou–Zachos 1983). ∎

**Degrees d = 3t.** Blow up each vertex v of a 3-uniform H into t copies (v, 1), …, (v, t), and each edge e into e × [t]. A perfect matching of the blow-up covers (v, 1) by some e × [t] with v ∈ e, and that edge then covers all copies of v. So perfect matchings of the blow-up correspond bijectively to those of H, and the digit for degree d = 3t with n = 3tk is ⊕P-complete.

**Consequences.** By Valiant–Vazirani, NP reduces to the cubic Ax–Katz digit under randomized reductions. By Toda, PH ⊆ BPP^{digit}. The full count Z(f) for cubics is #P-complete (Ehrenfeucht–Karpinski 1990, KNOWN). Theorem 3 says that already the single bit just above the forced divisibility is ⊕P-complete.

## 4. Proposition 4 (general n)

For general n, put e₀ = ⌈n/d⌉. The same expansion gives S(f) ≡ Σ_{J : v(J) = e₀} (−2)^{|J|} 2^{n−|U_J|} (mod 2^{e₀+1}), with every term of valuation exactly e₀. So S(f)/2^{e₀} mod 2 is the parity of #{J : v(J) = e₀}. Such J satisfy |J| ≤ e₀ ≤ n and are checkable in polynomial time, so this parity is in ⊕P.

The digit of Z is Z/2^{e₀−1} = 2^{n−e₀} + S/2^{e₀}, and n − e₀ ≥ 1 when d ≥ 2 and n ≥ 2, so the two digits agree. ∎

## 5. Self-check

- **Which digit.** Ax–Katz gives v₂(Z) ≥ k − 1. The digit is bit number k − 1 of Z, i.e. the parity of Z/2^{k−1}. We showed it equals the parity of S/2^k, using n − k ≥ 1.
- **Monomials of lower degree** never enter the formula for d | n. They can only appear in sets J of valuation > k.
- **Encoding.** The polynomial is given as a list of monomials (sparse). That is the natural encoding, and with it the parity of Z itself is trivial: Z mod 2 is the coefficient of x₁⋯x_n in 1 + f. That is why the right question is the digit at the Ax–Katz level, not the parity.
- **Reductions.** The hardness chain is parsimonious and deterministic, so it preserves parity exactly.
- **Weakest step.** Theorem 3 rests on two cited parsimonious reductions; the 1-in-3-SAT step is from Hunt–Marathe–Radhakrishnan–Stearns. We read the second reduction's statement and its parsimony argument, not the first one's proof. The relation to Hou's criterion is not checked in detail.
- **Not checked.** Degrees d ≥ 4 not divisible by 3. The analogue over F_p for odd p (first p-adic digit beyond Ax–Katz).
