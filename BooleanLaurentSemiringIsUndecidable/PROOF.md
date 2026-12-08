# Proofs

Notation. G is an abelian group written additively. In 𝔹[G], X + Y means X ∪ Y and X·Y means {x + y : x ∈ X, y ∈ Y}. For g ∈ G write ⟨g⟩ for the singleton {g}. X ≤ Y abbreviates the equation X ∪ Y = Y, i.e. X ⊆ Y. All formulas below are conjunctions of equations with existentially quantified unknowns, so they are positive-existential.

## 1. Basic definable predicates

**Units.** X·Y = 1 forces X = ⟨a⟩, Y = ⟨−a⟩. So "X is a singleton" is ∃Y X·Y = 1, and ⟨−g⟩ is definable from ⟨g⟩.

**Chain lemma** (`c817a36`, Lemma 1). For units ⟨g⟩, ⟨e⟩ let

  Ch(g, e; P) :⟺ 1 ≤ P, ⟨e⟩ ≤ P, P·(1 + ⟨g⟩) = P + ⟨e + g⟩.

If g has infinite order and Ch(g, e; P) holds, then e ∈ N·g. We also need what P looks like.

**Lemma 1.1.** Let g have infinite order and Ch(g, e; P), e = j₀g with j₀ ≥ 0. Then
(a) {0, g, 2g, …, j₀g} ⊆ P;
(b) P ⊆ e − N·g = {e − jg : j ≥ 0}.
Conversely, for e = j₀g with j₀ ≥ 0, the set P = {0, g, …, j₀g} satisfies Ch(g, e; P).

*Proof.* The third equation says P + g ⊆ P ∪ {e + g}: for x ∈ P, either x = e or x + g ∈ P. (a) Start from 0 ∈ P and step until reaching e. (b) For x ∈ P, the forward orbit x, x + g, x + 2g, … stays in P until it meets e. Since P is finite and g has infinite order, it meets e, so x = e − jg. The converse is a direct check: P ∪ (P + g) = P ∪ {(j₀ + 1)g}. ∎

Fix a unit ⟨g⟩ of infinite order (for G = Z, g = 1). Write N_g(X) for "∃P, X̄: X·X̄ = 1 and Ch(g, X; P)", which says X = ⟨ng⟩ with n ∈ N. Below we identify ⟨ng⟩ with the natural number n.

**Exact intervals.** Let A = ⟨ag⟩ with N_g(A). Define

  Int(A; I) :⟺ 1 ≤ I, I·(1 + ⟨g⟩) = I + A·⟨g⟩, I·(1 + ⟨−g⟩) = I + ⟨−g⟩.

**Lemma 1.2.** Int(A; I) holds iff I = {0, g, …, ag}.

*Proof.* The second equation gives: for x ∈ I, either x = ag or x + g ∈ I; and (a+1)g ∈ I ∪ (I + g). If (a+1)g ∈ I, then since (a+1)g ≠ ag, (a+2)g ∈ I, and so on forever, contradicting finiteness. So (a+1)g ∉ I and ag ∈ I. The third equation gives, symmetrically: for x ∈ I, either x = 0 or x − g ∈ I, and −g ∉ I. Every x ∈ I has a forward orbit ending at ag and a backward orbit ending at 0, so x ∈ ⟨g⟩ and 0 ≤ x/g ≤ a. With 0 ∈ I, forward stepping gives all of {0, …, ag}. The converse is a check. ∎

**Windows.** For N_g(A), N_g(M) with M = ⟨mg⟩, m > a, define

  Win(A, M; W) :⟺ ∃I, Q, E: Int(A; I), N_g-style chain Ch(mg, E; Q) with E a unit, W = I·Q.

By Lemma 1.1(b), Q ⊆ E − N·mg ⊆ mZ·g (as E ∈ N·mg). So every element of W has the form (c + bm)g with 0 ≤ c ≤ a and b ∈ Z. Since a < m, the representation is the Euclidean one: **every element ng of W has n mod m ≤ a** (residue taken in [0, m)). Conversely, given L ≥ 0, the choice E = ⟨Lmg⟩, Q = {0, mg, …, Lmg} makes W = {(c + bm)g : 0 ≤ c ≤ a, 0 ≤ b ≤ L}.

## 2. The window chain

**Lemma 2.1 (no overflow).** Let 0 ≤ y ≤ a and m > 2a. Suppose Ch((m + y)g, e; P) and P ≤ W for a window W as above. Write e = j(m + y)g. Then k·y ≤ a for all 0 ≤ k ≤ j. Consequently, if also e = (z + xm)g with 0 ≤ z ≤ a and 0 ≤ x, then j = x and z = x·y.

*Proof.* By Lemma 1.1(a), k(m + y)g ∈ P ⊆ W for 0 ≤ k ≤ j. Induction on k. For k = 0, 0 ≤ a. Suppose ky ≤ a and k < j. Then (k+1)(m + y) = (k+1)m + (ky + y), with 0 ≤ ky + y ≤ 2a < m, so the residue of (k+1)(m+y) modulo m is ky + y. Membership in W forces ky + y ≤ a. So jy ≤ a < m, and j(m + y) = jm + jy is the base-m expansion. Comparing with xm + z, where 0 ≤ z ≤ a < m, gives j = x and jy = z. ∎

Note that m + y ≥ 1, so the step has infinite order.

## 3. Theorem A and B

**Theorem.** Let g ∈ G have infinite order. Solvability of finite systems over 𝔹[G] with constants 1 and ⟨g⟩ is Σ⁰₁-hard. If G is computable, it is Σ⁰₁-complete.

*Proof.* Upper bound: if G is computable, 𝔹[G] is a computable semiring, and solvability is c.e. by search.

Lower bound: reduce H10 over N in gate form, a finite set of unknowns x₁, …, x_n and gates x = 1, x + y = z, x·y = z. Undecidable by DPRM.

Unknowns and constraints of the encoding:
1. For each x_i a unit X_i with N_g(X_i).
2. A bound A with N_g(A), A = ⟨g⟩·A′ with N_g(A′) (so a ≥ 1), and for each i, X_i·D_i = A with N_g(D_i) (so x_i ≤ a).
3. A modulus M = A·A·⟨g⟩·M′ with N_g(M′) (so m ≥ 2a + 1).
4. One window W with Win(A, M; W).
5. For each i, a high copy H_i: a unit with Ch(mg, H_i; ·) (so H_i = ⟨h_i m g⟩, h_i ∈ N) and a window chain Ch((m + 1)g, X_i·H_i; P_i), P_i ≤ W.
6. Gate x_i = 1: X_i = ⟨g⟩.
7. Gate x_i + x_j = x_k: X_i·X_j = X_k.
8. Gate x_i·x_j = x_k: Ch((m + x_j)g, X_k·H_i; R), R ≤ W, where the step ⟨(m + x_j)g⟩ is the product M·X_j.

Soundness. Take any solution. By items 1–3, x_i ∈ N, 1 ≤ a, x_i ≤ a and m > 2a. Item 5 with y = 1 ≤ a: the endpoint is (x_i + h_i m)g with x_i ≤ a, so Lemma 2.1 gives h_i = x_i. So H_i = ⟨x_i m g⟩. Item 8 with y = x_j ≤ a: the endpoint is (x_k + x_i m)g with x_k ≤ a, so Lemma 2.1 gives x_k = x_i x_j. Items 6 and 7 are the other gates. So (x_i) solves the N-instance.

Completeness. Given a solution (x_i) of the N-instance, let a = max(1, max x_i) and m = 2a + 1, and take the window with L = a. Each chain set is the exact arithmetic progression of Lemma 1.1, whose elements k(m + y)g with k ≤ x_i, y ≤ a satisfy ky ≤ x_i·y. For the gate chains ky ≤ x_i x_j = x_k ≤ a, and for the copy chains k ≤ x_i ≤ a. So they lie in W. All other unknowns are forced. ∎

The constants are 1 and ⟨g⟩ (⟨−g⟩ is defined as a unit inverse). For G = Z, g = 1 gives Theorem A.

## 4. Retraction transfer (Theorem C)

**Lemma 4.1.** Let S₀ ⊆ S be a subsemiring and r : S → S₀ a semiring homomorphism with r|S₀ = id. A finite system with constants in S₀ is solvable over S iff it is solvable over S₀.

*Proof.* A solution over S₀ is one over S. Applying r to a solution over S gives one over S₀, because r fixes the constants. ∎

Let K be additively idempotent (1 + 1 = 1), zero-sum-free (x + y = 0 ⇒ x = y = 0) and without zero divisors. Then σ : K → 𝔹, σ(x) = [x ≠ 0], is a semiring homomorphism. The subset {0, 1} ⊆ K is a subsemiring isomorphic to 𝔹 because 1 + 1 = 1. On group semirings, coefficientwise σ gives r : K[G] → 𝔹[G], Σ k_h h ↦ {h : k_h ≠ 0}. It is additive because supports of sums in a zero-sum-free semiring are unions of supports. It is multiplicative because the coefficient of h in a product is a sum of products k_a k′_b over a + b = h, which is nonzero iff some term is nonzero (no zero divisors, zero-sum-free). It restricts to the identity on 𝔹[G] ⊆ K[G]. Lemma 4.1 and Theorem B give Theorem C. Examples: K = 𝔹, K = T = (R ∪ {−∞}, max, +), K = T_Z, K = any bounded distributive lattice with no zero divisors. 𝔹[Z^r] for r ≥ 1 is the case K = 𝔹, G = Z^r.

## 5. Manin form (Theorem D)

Lemma 2 of `c817a36` shows, for every commutative semiring with a unit pair u₀v₀ = 1, that the scalar Manin problem (two-sided sums of products u_i v_j plus constants) is polynomially equivalent to polynomial systems. 𝔹[Z] has units, so Theorem A transfers. For B with a scalar direct summand, Theorem 2 of `c817a36` applies verbatim.

## 6. The window predicate (Theorem E)

Items 1–8 only use the singletons, the chain predicate, and the window chain. The singleton part is (Z, +) with N·g-membership and divisibility: N_g-chains with variable step ⟨y⟩ give e ∈ N·y. Its existential theory with divisibility is decidable by Lipshitz. The window chain adds the predicate

  Win(g, e, a, m) ⟺ e ∈ N·g and for all k with 0 ≤ k ≤ e/g, (kg mod m) ≤ a,

a bounded universal statement over an arithmetic progression. The proof of §3 shows that ∃(Z, +, |, Win) interprets H10(N), so it is Σ⁰₁-complete. This is how finite sets beat the rank-1 ceiling: they interpret a bounded universal quantifier along a progression, which no finite collection of singletons can express.

## 7. Selective quotients (Theorem F)

**Lemma 7.1.** Let S be a selective semiring (x + y ∈ {x, y} for all x, y) and φ : 𝔹[Z] → S a homomorphism. Then φ({0, 2}) = φ({0, 1, 2}).

*Proof.* In a selective semiring, x ≤ y :⟺ x + y = y is a total order. Multiplication is monotone: if x + y = y then xz + yz = yz. Write a = φ({0}) and b = φ({1}), and let c = a + b = max(a, b). Since {0, 1}·{0, 1} = {0, 1, 2}, φ({0, 1, 2}) = c². Also φ({0, 2}) = a² + b² = max(a², b²). If a ≥ b, then c² = a², and a² ≥ ab ≥ b², so max(a², b²) = a² = c². The case b ≥ a is symmetric. ∎

So no family of selective quotients separates points of 𝔹[Z], and 𝔹[Z] is not a subdirect product of selective semirings. The quotient X ↦ max X onto T_Z is a homomorphism, and polynomial systems over T_Z are NP-complete (`ff2d8ac`, `TropicalConcurrenceWall` `85a7245`). So the selective shadow of the Boolean torus is decidable while the torus is not.

## 8. Where this sits

| base change of the F₁-torus F₁[Z] | semiring | positive-existential theory |
|---|---|---|
| F₁ | pointed monoid {0} ∪ t^Z | decidable (Presburger; P for systems by Smith normal form) |
| selective quotient | T_Z | NP-complete |
| 𝔹 | 𝔹[t, t⁻¹] | **Σ⁰₁-complete** (Theorem A) |
| T (formal) | T[t, t⁻¹] | **Σ⁰₁-complete** (Theorem C) |
| N, Z | N[t, t⁻¹], Z[t, t⁻¹] | Σ⁰₁-complete (retract onto N, Z via t ↦ 1; DPRM) |

The F₁-torus itself is decidable, and so is its selective quotient. Its base changes to 𝔹, to every idempotent zero-sum-free entire semiring, and to N and Z are all undecidable. A rank-1 unit group suffices once the additive relation is the free idempotent one. (We make no claim for base changes to other semirings, e.g. R_{≥0}.)
