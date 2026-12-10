# Adelic compactness law for bounded equations: proofs

Status: informal, not independently audited.

## 0. Conventions

For a set U of primes, R_U = ℤ[1/p : p ∈ U]. So R_∅ = ℤ and R_P = ℚ, where P is the set of all primes. A **U-number** is a positive integer all of whose prime factors lie in U. Every x ∈ R_U can be written x = a/s with s a U-number and gcd(a, s) = 1.

Polynomials are given as lists of monomials with integer coefficients in binary and exponents in unary. For a subring R ⊆ ℝ and a rational B > 0:

- **Box_B(R):** given f₁, …, f_k ∈ ℤ[x₁, …, x_n], is there x ∈ (R ∩ [−B, B])ⁿ with f₁(x) = … = f_k(x) = 0?
- **Box(R):** the same, with B part of the input.
- **H10(R):** the same with no bound.

The (naive) **height** of a rational number a/b in lowest terms is H(a/b) = max(|a|, |b|), and H(0) = 1. For a set U of primes, **HBox(R_U)** asks, given a system and an integer B ≥ 1 in binary, for a solution in R_U all of whose coordinates have height ≤ B.

External inputs (treated as proved): Bhargava–Burungale, ℤ is Diophantine in ℚ (arXiv 2611.16130), so H10(ℤ) ≤_m H10(ℚ) and H10(ℚ) is Σ⁰₁-hard; MRDP; Northcott's theorem for ℚ (for ℚ it is the elementary remark that there are at most (2B + 1)² rationals of height ≤ B).

Throughout, g denotes the polynomial

  g(w) = (w² − 13)(w² − 17)(w² − 221).

## 1. The nonzero gadget

**Lemma 1.1.** g has a root modulo every positive integer, g has no rational root, and g(√13) = 0.

*Proof.* 13, 17 and 221 = 13·17 are not squares, so g has no rational root. By the Chinese remainder theorem it suffices to find a root modulo ℓᵉ for every prime power. Let ℓ be an odd prime other than 13 and 17. If neither 13 nor 17 is a quadratic residue mod ℓ, then 221 is, by multiplicativity of the Legendre symbol. So some d ∈ {13, 17, 221} is a nonzero square mod ℓ, and Hensel's lemma lifts the root of w² − d to every ℓᵉ (the derivative 2w is a unit). For ℓ = 13: 17 ≡ 2² (mod 13), and Hensel lifts. For ℓ = 17: 13 ≡ 8² (mod 17), and Hensel lifts. For ℓ = 2: 17 ≡ 1 (mod 8), so 17 is a square in ℤ₂ and w² − 17 has a root modulo every 2ᵉ. ∎

**Lemma 1.2 (unbounded gadget).** For every set U of primes (U = ∅ included) and every z ∈ R_U:

  z ≠ 0 ⇔ ∃ w, t ∈ R_U : z·t = g(w).

*Proof.* (⇐) If z = 0 then g(w) = 0 with w ∈ ℚ, which is impossible by Lemma 1.1. (⇒) Write z = a/s as in §0 and split a = a_U·a′ with a_U a U-number (up to sign) and a′ prime to every element of U. Let r ∈ ℤ be a root of g modulo |a′| (Lemma 1.1). Put w = r and t = g(r)·s/(a_U a′). Then a′ divides g(r), so t ∈ R_U, and z·t = g(w). ∎

**Lemma 1.3 (bounded gadget).** Let U ≠ ∅ and fix p ∈ U. For every z ∈ R_U and every ε > 0:

  z ≠ 0 ⇔ ∃ w, t ∈ R_U : |w − √13| < ε, |t| < ε, z·t = g(w).

In particular z ≠ 0 ⇔ ∃ w, t ∈ R_U ∩ [−4, 4] with z·t = g(w).

*Proof.* (⇐) as in Lemma 1.2. (⇒) Write z = a/s and a = a_U·a′ as before, and let r be a root of g modulo |a′|. Since p ∤ a′, p is invertible modulo a′. For j ≥ 1, the integers m with m ≡ r·pʲ (mod a′) form an arithmetic progression with difference |a′|. Hence we can choose such an m with |m/pʲ − √13| ≤ |a′|/pʲ. Put w = m/pʲ ∈ R_U. Then

  G := p^{6j}·g(w) = (m² − 13p^{2j})(m² − 17p^{2j})(m² − 221p^{2j}) ∈ ℤ

and G ≡ p^{6j} g(r) ≡ 0 (mod a′), since m ≡ r pʲ. Put t = g(w)/z = G·s/(p^{6j}·a_U·a′). The factor a′ cancels, and every remaining denominator is a U-number, so t ∈ R_U. As j → ∞, w → √13. Since g(√13) = 0 and g is Lipschitz near √13, g(w) → 0 and t = g(w)/z → 0. Choose j large enough for both bounds. The last sentence follows since √13 < 3.61. ∎

**Remark 1.4 (what the gadget uses).** Lemma 1.3 uses exactly two things. The first is a real point (√13) that is not rational but is a root of a polynomial with roots modulo every integer. The second is density of R_U in ℝ, which holds as soon as U ≠ ∅. Over ℤ (U = ∅) density fails, and so does the lemma, as it must: ℤ ∩ [−4, 4] is finite. Over a real closed field there is no irrational real algebraic point to approximate, and indeed bounded equations over the real algebraic numbers are decidable (Tarski). The density mechanism (M4 in the classification of ℤ/ℚ flips) is therefore the engine behind the ℚ-side of the compactness flip.

## 2. Boxes over subrings of ℚ

**Theorem 2.1.** Let U be a nonempty set of primes and B > 0 rational. Then H10(ℚ) ≤_m Box_B(R_U). For B ≥ 4 the reduction is polynomial-time and does not depend on U.

*Proof.* Let B ≥ 4 first. Given f₁, …, f_k ∈ ℤ[x₁, …, x_n], let D be at least the degree of every f_j in every variable. Put

  F_j(y, z) = (z₁ ⋯ z_n)^D · f_j(y₁/z₁, …, y_n/z_n) ∈ ℤ[y, z],

and output the system in the variables y_i, z_i, w_i, t_i (1 ≤ i ≤ n):

  F_j(y, z) = 0 (1 ≤ j ≤ k),  z_i t_i = g(w_i) (1 ≤ i ≤ n).

*Completeness.* Let x ∈ ℚⁿ be a solution, x_i = a_i/b_i in lowest terms. Choose k with pᵏ ≥ max_i(|a_i|, |b_i|), and put y_i = a_i/pᵏ and z_i = b_i/pᵏ. These lie in R_U ∩ [−1, 1], z_i ≠ 0, and F_j(y, z) = (∏ z_i)^D f_j(x) = 0. Lemma 1.3 supplies w_i, t_i ∈ R_U ∩ [−4, 4].

*Soundness.* Let (y, z, w, t) be a solution in R_U ∩ [−B, B]. By Lemma 1.1, z_i t_i = g(w_i) with w_i ∈ ℚ forces z_i ≠ 0. Put x_i = y_i/z_i ∈ ℚ. Then f_j(x) = F_j(y, z)/(∏ z_i)^D = 0. Soundness uses only that the variables are rational, not the box.

For 0 < B < 4 choose e with pᵉ ≥ 4/B and substitute v = pᵉ·v′ for each variable v of the system above, with v′ ranging over R_U ∩ [−B, B]. Since pᵉ is a unit of R_U, this is a bijection between R_U ∩ [−4, 4] and R_U ∩ [−4/pᵉ, 4/pᵉ] ⊆ R_U ∩ [−B, B]. Soundness is unchanged. ∎

**Corollary 2.2.** For every nonempty U, Box_B(R_U) is Σ⁰₁-hard for every B > 0 (by Bhargava–Burungale, H10(ℤ) ≤_m H10(ℚ)). If U is c.e., Box(R_U) is Σ⁰₁-complete. In every case U ≤_m Box₁(R_U), because p ∈ U ⇔ the equation p·x = 1 has a solution in R_U ∩ [−1, 1].

**Proposition 2.3 (ℤ).** Box(ℤ) is decidable. With B in binary it is NP-complete, and it is NP-hard already for B = 1.

*Proof.* A witness consists of n integers of absolute value ≤ B, which is O(n log B) bits. Since exponents are in unary, evaluation takes polynomial time. For hardness, reduce 3-SAT: use x² − x = 0 for each Boolean variable, and (1 − λ₁)(1 − λ₂)(1 − λ₃) = 0 for each clause, where a literal λ is x or 1 − x. ∎

So among all subrings of ℚ, bounded Hilbert's tenth problem is decidable for exactly one, namely ℤ.

**Corollary 2.4 (unbounded, byproduct).** For every set U of primes, H10(ℚ) ≤_m H10(R_U). Hence H10(R_U) is Σ⁰₁-hard for every U.

*Proof.* Repeat the proof of Theorem 2.1 without a box, using Lemma 1.2 in place of Lemma 1.3. For completeness take y_i = a_i and z_i = b_i. ∎

Corollary 2.4 is an immediate consequence of Bhargava–Burungale together with the classical fact, due to Shlapentokh, that "nonzero" is Diophantine in every subring of ℚ. Lemma 1.2 is one uniform way to see that fact for all subrings of ℚ at once. We do not claim novelty for it.

**Theorem 2.5 (exact degree of the boxed problem).** For every nonempty set U of primes and every rational B > 0,

  Box_B(R_U) ≡_m H10(R_U).

By the companion package DiophantineSetsOverSubringsOfQ (Corollary 2: H10(R_U) is computably isomorphic to K_{U°}, the universal set enumeration reducible to U°), the boxed problem therefore has the same 1-degree as the unbounded one, for every U ≠ ∅. In particular every Turing degree ≥ 0′ is the degree of some Box(R_U). The box changes the degree only at the single point U = ∅, where it drops from 0′ to decidable.

*Proof.* (≤) Let B = b/c. For x ∈ R_U we have |x| ≤ B ⇔ b² − c²x² ≥ 0. A nonnegative element a/s of R_U, with s a U-number, is a sum of four squares in R_U: a·s ≥ 0 is a sum of four integer squares n_i², and a/s = Σ (n_i/s)². So the box predicate is Diophantine over R_U, and Box_B(R_U) ≤_m H10(R_U).
(≥) Let f(x̄) = 0 be an instance of H10(R_U). For a rational x, x ∈ R_U ⇔ ∃ m, d ∈ ℤ (d ≥ 1, x·d = m, and 1/d ∈ R_U). The integrality conditions are Diophantine over ℚ by Bhargava–Burungale, and d ≥ 1 is a sum of four squares plus one. So H10(R_U) reduces to a system over ℚ in which, for each i, an auxiliary condition "∃ w ∈ R_U ∩ [−1, 1] with w·d_i = 1" is imposed. Apply the reduction of Theorem 2.1 to the ℚ-variables (each written y/z with y, z ∈ R_U ∩ [−1, 1] and the nonzero gadget). Keep the variables w_i directly as boxed R_U-variables, with the equation w_i·y_{d_i} = z_{d_i}. Completeness: if x̄ ∈ R_U^n solves f, then each denominator d_i is a U-number, so 1/d_i ∈ R_U ∩ [−1, 1]. Soundness: a solution gives rationals x_i = m_i/d_i with 1/d_i = w_i ∈ R_U, so x_i ∈ R_U. For B < 4, rescale as in Theorem 2.1. ∎ It is recorded here because it makes the contrast in the next section sharp. Without a box, every subring of ℚ is undecidable. With an archimedean box, every subring except ℤ is undecidable.

## 3. Adelic boxes

Let v range over the places of ℚ: ∞ and the primes. An **adelic box** is a family β = (β_v) with β_∞ ∈ ℚ_{>0} ∪ {∞}, and β_p ∈ p^ℤ ∪ {∞} for each prime p, with β_p = 1 for all but finitely many p outside U_β := {p : β_p = ∞}. We assume U_β is computable. Put

  A_β = {x ∈ ℚ : |x|_v ≤ β_v for every v},

and let **Box_β** ask for solutions of a system with every variable in A_β.

Write β_p = p^{e_p} for p ∉ U := U_β. Then |x|_p ≤ p^{e_p} ⇔ v_p(x) ≥ −e_p. Hence

  A_β = c·R_U ∩ [−β_∞, β_∞], where c = ∏_{p ∉ U} p^{−e_p} ∈ ℚ_{>0}.

**Theorem 3.1 (adelic compactness law).** For every adelic box β the following are equivalent:
(1) Box_β is decidable;
(2) A_β is finite;
(3) β_∞ < ∞ and U_β = ∅ (the box bounds every place);
(4) A_β has bounded height.
If they fail, Box_β is Σ⁰₁-hard.

*Proof.* (3) ⇒ (2): A_β ⊆ cℤ ∩ [−β_∞, β_∞], which is finite. (2) ⇒ (4) is trivial. (4) ⇒ (3): if β_∞ = ∞ then cℤ ⊆ A_β, which has unbounded height; if β_∞ < ∞ and p ∈ U, then the elements c/pʲ (j large) lie in A_β and have unbounded height. (2) ⇒ (1) is a finite search. For (1) ⇒ (3) we show that each failure of (3) gives Σ⁰₁-hardness.
- β_∞ = ∞ and U = ∅: A_β = cℤ. The substitution x = cX is a bijection ℤ → A_β. After clearing denominators, H10(ℤ) ≤_m Box_β. This is Σ⁰₁-hard by MRDP.
- β_∞ < ∞ and U ≠ ∅: x ↦ x/c is a bijection A_β → R_U ∩ [−β_∞/c, β_∞/c]. Theorem 2.1 with B = β_∞/c, transported through x = c·x′ and with denominators cleared, gives H10(ℚ) ≤_m Box_β.
- β_∞ = ∞ and U ≠ ∅: A_β = c R_U, and Corollary 2.4 gives H10(ℚ) ≤_m Box_β. ∎

**Corollary 3.2 (the ℤ/ℚ box flip).** The archimedean box on ℤ is the adelic box (β_∞ = B, β_p = 1 for all p), because ℤ is already bounded at every finite place. The archimedean box on ℚ is the adelic box (β_∞ = B, β_p = ∞ for all p). Theorem 3.1 puts the first in case (3) and the second in the Σ⁰₁-hard case. The flip is therefore not a difference between ℤ and ℚ. It comes from bounding only one place of ℚ while bounding every place of ℤ.

## 4. Bounded height: the flip vanishes

**Theorem 4.1.** Let U be a set of primes that is decidable in polynomial time, given a prime in binary. Then HBox(R_U) is NP-complete. In particular HBox(ℤ) = Box(ℤ) and HBox(ℚ) are both NP-complete, and the height phase diagram over all subrings R_U is constant.

*Proof.* Membership. A certificate gives each coordinate a/b with |a|, |b| ≤ B, which is O(log B) bits. It also gives the prime factorisation of each b together with the factors. Primality is checked in polynomial time (AKS), and so is membership of each prime factor in U. Evaluation is polynomial, since exponents are unary and the numbers have polynomially many bits. Hardness. The 3-SAT reduction of Proposition 2.3 uses only the values 0 and 1, and H(0) = H(1) = 1. ∎

For general U the same argument shows HBox(R_U) ∈ NP^U and NP-hard, and decidable relative to U.

**Proposition 4.2 (degrees: height at the bottom, box at the top).** For every set U of primes, HBox(R_U) ≡_T U°. By Theorem 2.5, Box(R_U) ≡_m K_{U°} for U ≠ ∅. In the sandwich U° ≤ P(R_U) ≤ K_{U°}, which holds for every existential family that can ask "is p invertible?" (companion package PhaseDiagramOfSubringsOfQ, Theorem A), the height-bounded problem attains the lower end and the archimedean-bounded problem attains the upper end.

*Proof.* ≤_T: given U as an oracle, list the finitely many rationals of height ≤ B whose denominators have all prime factors in U, and search. ≥: p ∈ U ⇔ the instance (p·x = 1, B = p) is a yes-instance. ∎ For a number field K with absolute height the same holds by Northcott's theorem, with membership in NP needing the usual encoding of algebraic numbers. We record only the ℚ case.

**Interpretation.** Height is the product over all places of max(1, |x|_v), so a height bound is an adelic bound (Theorem 3.1, case (3)) up to finite unions. The "right metric" on ℚ is the height. With it, ℤ and ℚ have the same bounded problem up to polynomial-time equivalence class (NP-complete). With the archimedean absolute value they differ by the whole arithmetical hierarchy step from NP to Σ⁰₁.

## 5. Dynamics: height is space

**Definitions.** An *integer piecewise-affine map with congruence pieces* on ℤ^d (IPAC) is given by a modulus m and, for each class r ∈ (ℤ/m)^d, a rational affine map T_r with T_r(r + mℤ^d) ⊆ ℤ^d. A *rational piecewise-affine map* (PAM) on [0, 1]^d is given by a finite partition of [0, 1]^d into products of rational intervals (open, closed or half-open), with a rational affine map on each piece and image in [0, 1]^d.

- **BR_ℤ(d):** given an IPAC T, points x, y ∈ ℤ^d and B in binary, does the orbit of x reach y with every point before y in [−B, B]^d?
- **HR_ℚ(d):** given a PAM T, points x, y ∈ ℚ^d and B in binary, does the orbit of x reach y with every point before y of height ≤ B? The height of a vector is the maximum height of its coordinates.

**Theorem 5.1.** BR_ℤ(3) and HR_ℚ(3) are PSPACE-complete.

*Proof.* *Upper bounds.* There are at most (2B + 1)^d admissible points, resp. at most (2B + 1)^{2d}. The map is deterministic, so it suffices to iterate it that many times with a binary step counter, in polynomial space.

*Lower bound for BR_ℤ(3).* Let M be a deterministic one-tape Turing machine with space bound s = s(n) polynomial, alphabet {0, …, k − 1} (blank 0), states {0, …, q − 1}, normalised so that it never moves left from the leftmost cell, never leaves the first s cells, and accepts by entering a unique configuration (state q_acc, blank tape, head at the left end) and staying there. A configuration is coded by (σ, L, R). Here σ is the state. L = Σ_{i≥1} ℓ_i k^{i−1}, where ℓ₁ ℓ₂ … are the cells to the left of the head, nearest first. R = Σ_{i≥0} r_i kⁱ, where r₀ is the scanned cell and r₁ r₂ … are the cells to its right. The step depends on σ, a = R mod k and, for left moves, ℓ₁ = L mod k. These are congruence conditions (take the modulus m = qk on every coordinate, with σ ∈ [0, q)). If δ(σ, a) = (σ′, b, right), then

  (σ, L, R) ↦ (σ′, kL + b, (R − a)/k).

If δ(σ, a) = (σ′, b, left), then

  (σ, L, R) ↦ (σ′, (L − ℓ₁)/k, ℓ₁ + k(b + R − a)).

Both maps are affine on their piece and integral there. At q_acc use the identity. All coordinates of reachable configurations lie in [0, k^{s+1}). So M accepts w iff the orbit of (σ₀, 0, R_w) reaches (q_acc, 0, 0) inside the box B = k^{s+1}, whose binary length is polynomial.

*Lower bound for HR_ℚ(3).* Use the reversed-digit code σ̃ = σ/q, L̃ = Σ_{i≥1} ℓ_i k^{−i}, R̃ = Σ_{i≥0} r_i k^{−(i+1)}. Since the expansions are finite with at most s + 1 digits, the scanned symbol is the unique a with R̃ ∈ [a/k, (a + 1)/k), and ℓ₁ is the unique digit with L̃ ∈ [ℓ₁/k, (ℓ₁ + 1)/k). The state is read from σ̃ ∈ [σ/q, (σ + 1)/q). These are half-open rational boxes. Right move:

  (L̃, R̃) ↦ ((L̃ + b)/k, kR̃ − a).

Left move:

  (L̃, R̃) ↦ (kL̃ − ℓ₁, ℓ₁/k + b/k² + (R̃ − a/k)/k).

On each piece these are affine and map into [0, 1]. Off the coded configurations, define the map to be the identity on the remaining pieces. Every coded configuration has denominators dividing k^{s+1}, hence height ≤ k^{s+1}. So acceptance reduces to HR_ℚ(3) with B = k^{s+1}. ∎

**Remarks.** (a) Without bounds, IPAC reachability is undecidable already for d = 1 (Conway's generalised Collatz functions, 1972). PAM reachability on ℚ ∩ [0, 1]² is undecidable (Koiran–Cosnard–Garzon, 1994), and for d = 1 it is open; these are quoted, not opened here. (b) With the archimedean box, the ℤ-side is the PSPACE-complete problem BR_ℤ, while the ℚ-side with only the box [0, 1]^d is undecidable for d = 2. With the height bound both sides are PSPACE-complete. The simulation shows why: in rational dynamics the height of the state is (exponential in) the space used. (c) We use half-open pieces. For closed polyhedral pieces with continuity requirements, the standard Cantor-set encodings (digits in {1, 3} in base 4) give the same conclusion. We do not redo that here.

## 6. Fields

**Proposition 6.1.** Let K ⊆ ℝ be a subfield and q a positive integer with √q ∉ K. For z ∈ K and ε > 0:

  z ≠ 0 ⇔ ∃ w, t ∈ K : |w − √q| < ε, |t| < ε, z t = w² − q.

Consequently, H10(K) ≤_m Box_B(K) for every B > √q + 1, by the proof of Theorem 2.1 with y_i, z_i ∈ K ∩ [−1, 1] (scale a large x_i as (1, 1/x_i)).

*Proof.* K ⊇ ℚ is dense in ℝ. Pick w ∈ K with |w² − q| < ε|z| and |w − √q| < ε, and put t = (w² − q)/z ∈ K. If z = 0, then w² = q, which is impossible. ∎

**Corollary 6.2.** Box(ℚ) ≡_m H10(ℚ). The direction Box(ℚ) ≤_m H10(ℚ) holds because |x| ≤ B ⇔ B² − x² is a sum of four rational squares (Lagrange).

By contrast, Box(ℝ_alg) is decidable (Tarski). The failure of Proposition 6.1 for real closed fields is exactly the absence of an irrational real point to approximate.

**A correction.** The heuristic "ℚ maps rationally into (−1, 1) by y ↦ 2y/(1 + y²)" does not by itself give the reduction. That map is two-to-one (y and 1/y have the same image), and its image is {s : 1 − s² ∈ ℚ²}, not ℚ ∩ (−1, 1). What is needed is a map *from* a box *onto* ℚ with no rational pole. The projective representation y/z together with the nonzero gadget provides this. An equivalent one-variable form is x = A/(2 − B²) with A, B ∈ ℚ ∩ [−2, 2], where the pole √2 is irrational.

## 7. The general finiteness side

**Proposition 7.1.** Let R be a computable ring in which every box R ∩ [−B, B] is finite and computable uniformly in B. Let 𝒫 be any problem whose instances are a finite structure description plus a finite search over boxed coordinates, such as a pe sentence or a reachability question for a computable map. Then the boxed version of 𝒫 over R is decidable.

This is the entire ℤ-side of the compactness flip. Theorems 2.1, 3.1 and 5.1 show that the only robust content of the flip is whether the box is adelically bounded.
