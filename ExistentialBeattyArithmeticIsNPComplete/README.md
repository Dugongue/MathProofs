# Existential arithmetic with Beatty sequences is NP-complete for algebraic slopes; degree two defines multiplication

## Headline

**Theorem 1.** For every real number field K, the existential theory of the structure (R, <, +, 0, 1, Z, (x ↦ λx) for λ ∈ K) is NP-complete. So is the existential theory of (Z, +, <, 0, 1, ⌊α_1·⌋, …, ⌊α_k·⌋) for any fixed real algebraic α_1, …, α_k, including two or more Q-linearly independent irrationals. For an arbitrary single real α, the existential theory of (R, <, +, 0, 1, Z, x ↦ αx) is decidable exactly when α is computable.

**Theorem 2** gives the matching negative side. If h : Z → Z lies within bounded distance of a real polynomial of degree at least 2, then multiplication is positive-existentially definable in (Z, +, 0, 1, h). For example, with n ↦ ⌊αn²⌋ and any real α ≠ 0, the existential theory is undecidable.

Together these give a degree dichotomy for ⌊p(n)⌋ with algebraic p: NP-complete for degree 1, Σ₁-complete for degree at least 2.

Where this should rank: the full theory of the irrational-scalar structure is decidable exactly for quadratic α (Hieronymi 2016; Hieronymi–Tychonievich 2014; Hieronymi 2019). For non-quadratic α it is undecidable already at four quantifier blocks (Hieronymi–Nguyen–Pak). The only positive complexity result previously recorded for non-quadratic α was Khachiyan–Porkolab in fixed dimension. Theorem 1 settles the whole existential level, in every dimension and for every algebraic α. It also gives the first NP bound for quadratic α, where the known bound was exponential time.

Honest placement: around #25–35. It is a clean, complete classification of a named fragment, but its proof is a Kronecker-density argument over a standard certificate, not a new idea of top-10 depth. Theorem 2 is easy and ranks lower on its own; it matters as the other half of the dichotomy. I do not claim either result reaches the current top 20.

A correction to the framing that motivated this study. The decidability of (Z, +, ⌊α·⌋) for non-quadratic α is **not open**. Khani–Valizadeh–Zarei (arXiv 2110.01673, Ann. Pure Appl. Logic 175 (2024)) prove it for every computable transcendental α, and their Section 5.1 sketches the algebraic case. What remains open is the real structure (R, <, +, Z, αZ) for non-quadratic α, which they also state is open.

## Results

| # | Statement | Status |
|---|---|---|
| L | Kronecker cone lemma: an open convex set U with U + C ⊆ U contains an integer point iff U + R does, where R is the rational closure of span C | PROVED |
| 1 | For every real number field K, the existential theory of S_K = (R,<,+,0,1,Z,(λ·)_{λ∈K}) is NP-complete | PROVED |
| 1.1 | For fixed real algebraic α_i, β_i, the existential theory of (Z,+,<,0,1, n ↦ ⌊α_i n + β_i⌋ for i ≤ k) is NP-complete, with any number of independent irrationals | PROVED |
| 1.2 | If Q(α_1,…,α_k) is effectively presented (computable generators, explicit transcendence basis), the existential theories in 1 and 1.1 are decidable. For a single real α, the existential theory of (R,<,+,0,1,Z,α·) is decidable iff α is computable | PROVED |
| 1.3 | The existential theory of (Z,+,<,0,1,⌊e·⌋,⌊π·⌋), and of (R,<,+,0,1,Z,e·,π·), is decidable | CONDITIONAL (Schanuel's conjecture, which this project treats as established) |
| 2 | If sup_n abs(h(n) − P(n)) < ∞ for a real polynomial P of degree ≥ 2, then the graph of multiplication is positive-existentially definable in (Z,+,0,1,h). The existential theory is undecidable, and Σ₁-complete when h is computable | PROVED |
| 2.1 | Degree dichotomy: for p ∈ R_alg[x], the existential theory of (Z,+,<,0,1,⌊p(·)⌋) is NP-complete if deg p ≤ 1 and Σ₁-complete if deg p ≥ 2 | PROVED |
| 3 | ⌊α·⌋ is quantifier-free definable in (Z,+,<,0,1, n ↦ n⌊αn⌋) for every irrational α | PROVED |
| 3' | Whether (Z,+,<,0,1, n ↦ n⌊αn⌋) existentially defines multiplication | OPEN |

---

## Conventions

K denotes a real number field of degree d. It is fixed as Q(θ), where θ is a real algebraic number given by its minimal polynomial and an isolating interval. Elements of K are written by their rational coordinates in the basis 1, θ, …, θ^{d−1}, with numerators and denominators in binary.

In S_K the atomic formulas are t_1 = t_2, t_1 < t_2 and Z(t), where t, t_i are terms built from variables, 0, 1, + and the maps x ↦ λx. Each term is a K-affine form in its variables. A term of length ℓ has coefficients of bit size O(ℓ), with a constant depending on K, because multiplication in K is given by fixed structure constants.

Two standard facts about a fixed number field are used throughout.

(F1) **Sign.** The sign of an element of K of bit size s can be determined in time polynomial in s. If x = Σ c_j θ^j ≠ 0 has common denominator D, then the norm satisfies abs(N(Dx)) ≥ 1. The other conjugates of Dx have absolute value at most 2^{O(s)}, so abs(x) ≥ 2^{−O(s)}. Hence O(s) bits of θ decide the sign.

(F2) **Determinants.** An r × r determinant of elements of K of bit size s has bit size polynomial in r and s.

Polyhedral theory over an ordered field is used as in Schrijver, *Theory of Linear and Integer Programming*, Ch. 7–10. Every argument there is valid over any ordered field. In particular, a nonempty polyhedron {z : Mz ≥ m} contains a point whose coordinates are quotients of subdeterminants of [M | m]; call it a *basic point*. A bounded linear functional attains its maximum at such a point. By (F2), basic points have polynomial bit size.

A subspace of R^k is **rational** if it is spanned by vectors in Q^k. Intersections of rational subspaces are rational, so every subspace S has a smallest rational subspace containing it. Call it the **rational closure** of S.

## Lemma L (Kronecker cone lemma). PROVED

*Statement.* Let U ⊆ R^k be a nonempty open convex set, and let C ⊆ R^k be a convex cone with U + C ⊆ U. Let S = span C and let R be the rational closure of S. Then

U ∩ Z^k ≠ ∅ ⟺ (U + R) ∩ Z^k ≠ ∅.

*Proof.* The direction ⇒ is trivial. For ⇐, let z ∈ Z^k and u ∈ U with z − u ∈ R. Put Λ = R ∩ Z^k. Since R is rational, Λ is a lattice in R.

*Step 1: Λ + S is dense in R.* Let H be the closure of Λ + S in R. It is a closed subgroup, hence a Lie group, and its identity component H° is a linear subspace containing S. The image of H° in the torus T = R/Λ is the identity component of the closed subgroup H/Λ, because H° is open in H. The identity component of a closed subgroup of a torus is a subtorus. A subtorus is the image of a subspace V whose intersection with Λ is a lattice in V, since its image is compact. So H° = V is rational. Minimality of R gives H° = R, hence H = R.

*Step 2: uniformity.* Fix r > 0 with B(u, r) ⊆ U. For T > 0 let O_T be the image in the torus of B_S(0, T) + B_R(0, r/4), where B_S is the open ball in S and B_R the open ball in R. These sets are open and increase with T. By Step 1 their union is the whole torus. By compactness, one T₀ suffices. Hence every q ∈ R can be written q = λ + s + e with λ ∈ Λ, s ∈ B_S(0, T₀) and abs(e) < r/4.

*Step 3.* C is a convex cone spanning S, so it has nonempty interior relative to S. Pick v and ρ > 0 with B_S(v, ρ) ⊆ C, and put w = (T₀/ρ)v. Then w + B_S(0, T₀) ⊆ C.

Apply Step 2 to q = (u − z) + w ∈ R. This gives z + λ = u + (w − s) − e, where w − s ∈ C and u − e ∈ B(u, r) ⊆ U. Hence z + λ ∈ U + C ⊆ U, and z + λ ∈ Z^k. ∎

## Theorem 1. PROVED

*Statement.* For every real number field K, deciding existential sentences of S_K = (R, <, +, 0, 1, Z, (x ↦ λx) for λ ∈ K) is NP-complete.

*Hardness.* 0/1 integer feasibility (Karp) is expressed by integer variables Z(x_i), the bounds 0 ≤ x_i ≤ 1, and clause sums at least 1.

*Membership in NP.* The certificate consists of the guesses listed below; each part is checked in polynomial time.

**Step 0 (Boolean normal form).** Let ∃w φ(w) be the sentence, with φ quantifier-free. Guess truth values for the atoms that make φ true. Then rewrite:
- a true atom t = t' or t < t' stays as it is;
- a false t = t' becomes t < t' or t' < t (guess which);
- a false t < t' becomes t' = t or t' < t (guess which);
- a true Z(t) becomes n = t with a fresh integer variable n;
- a false Z(t) becomes n < t < n + 1 with a fresh integer variable n.

The result is a conjunction of K-affine equalities and strict inequalities in real variables w ∈ R^p and integer variables x ∈ Z^n. It has polynomial size.

**Step 1 (equalities).** While some equality involves a real variable, solve it for that variable over K and substitute everywhere. The remaining equalities involve only x and have the form ℓ(x) = c with ℓ ∈ K^n and c ∈ K.

Write ℓ = Σ_j θ^j ℓ_j and c = Σ_j θ^j c_j with ℓ_j ∈ Q^n and c_j ∈ Q. For integral x each ℓ_j(x) is rational, and 1, θ, …, θ^{d−1} are linearly independent over Q. Hence ℓ(x) = c holds iff ℓ_j(x) = c_j for every j.

The resulting rational linear system in integers is solved by Hermite normal form in polynomial time (Kannan–Bachem). Either it has no integer solution and this branch rejects, or x = x₀ + Hy with y ∈ Z^k and H integral of full column rank. Substituting leaves an open set

U = {(y, w') ∈ R^k × R^{p'} : A(y, w') > b}, with A, b over K.

The task is to decide whether some (y, w') ∈ U has y ∈ Z^k.

**Step 2 (the cone).** Let U_y be the projection of U to y-space; it is open and convex. Let C_y be the projection of the cone C = {v : Av ≥ 0}. If (y, w') ∈ U and v ∈ C, then A((y, w') + v) > b. Hence U_y + C_y ⊆ U_y, and Lemma L applies to U_y and C_y.

Let I be the set of rows i with A_i v = 0 for every v ∈ C, the implicit equalities. Then span C = {v : A_I v = 0}. Indeed, take v* ∈ C with A_i v* > 0 for all i ∉ I, for example the sum of one witness per row. Any v with A_I v = 0 equals (v + tv*) − tv*, and both terms lie in C for large t.

Guess I. The certificate for I has two parts:
- (a) a vector v* over K with A_I v* = 0 and A_i v* ≥ 1 for every i ∉ I;
- (b) a vector μ ≥ 0 over K with μ_i ≥ 1 for i ∈ I and μᵀA = 0.

Part (b) exists by Farkas' lemma (one multiplier per implicit row, then add them). It proves that each row in I is implicit: for v ∈ C, 0 = Σ μ_j A_j v is a sum of nonnegative terms. Part (a) proves that no other row is implicit. Both certificates can be taken to be basic points, so they have polynomial size by (F2), and they are checked with (F1).

**Step 3 (the rational closure).** Compute a basis s_1, …, s_m over K of S = span C_y, the projection of {v : A_I v = 0}. Write s_i = Σ_j θ^j s_{ij} with s_{ij} ∈ Q^k.

A rational vector ν annihilates S iff ν · s_{ij} = 0 for all i and j, by Q-independence of the powers of θ. A rational subspace equals the common zero set of its rational annihilators. Hence the rational closure is

R = span_Q {s_{ij}}.

**Step 4 (reduction to a bounded search).** Compute, by Hermite normal form, a unimodular change of coordinates y = Q(a, β) in which R ∩ Z^k is the set of integer vectors with β = 0. By Lemma L, U_y contains an integer point iff there are β ∈ Z^{k−dim R}, a ∈ R^{dim R} and w' with A(Q(a, β), w') > b.

*Size of β.* Let φ_j be the j-th β-coordinate; it is a linear functional vanishing on R. The closure of U is {A ≥ b}, and its recession cone C projects into C_y ⊆ R. So φ_j is bounded above and below on the closure of U, and its extrema are attained at basic points. Hence abs(β_j) ≤ 2^{poly} for every j, and β can be guessed in polynomial size.

*Checking a guessed β.* Feasibility of the remaining strict system M z > m over K is certified by a basic point (z, τ) of {Mz − τ·1 ≥ m, τ ≤ 1} that maximises τ. Such a point has polynomial size, and the system is feasible iff its τ is positive.

All checks are K-arithmetic of polynomial size together with sign tests by (F1). ∎

### Corollary 1.1. PROVED

*Statement.* Fix real algebraic α_i, β_i (i ≤ k) and f_i(n) = ⌊α_i n + β_i⌋. Deciding existential sentences of (Z, +, <, 0, 1, f_1, …, f_k) is NP-complete.

*Proof.* Let K be the compositum of the Q(α_i, β_i); it is a fixed real number field. Flatten nested terms: replace each occurrence f_i(t) by a fresh integer variable z together with z ≤ α_i t + β_i < z + 1. This is a polynomial translation into existential sentences of S_K. Hardness comes from existential Presburger arithmetic. ∎

In particular, (Z, +, <, ⌊√2·⌋), (Z, +, <, ⌊∛2·⌋) and (Z, +, <, ⌊√2·⌋, ⌊∛2·⌋, ⌊√3·⌋) behave alike existentially. The existential level cannot detect quadratic versus non-quadratic, nor one versus several independent irrationals. Those distinctions decide the full theory, as shown by Hieronymi (2016) and Hieronymi–Tychonievich (2014).

### Theorem 1.2. PROVED

*Statement.* Let K = Q(α_1, …, α_k) be **effectively presented**. This means each α_i is a computable real, and we are given a transcendence basis t_1, …, t_r that is algebraically independent over Q, together with a primitive element of K over Q(t) and its minimal polynomial. Then the existential theories of S_K and of the structure in 1.1 (with α_i, β_i ∈ K) are decidable.

For a single real α, the existential theory of (R, <, +, 0, 1, Z, x ↦ αx) is decidable **iff** α is computable. The same holds for (Z, +, <, 0, 1, ⌊α·⌋).

*Proof.* Rerun the proof of Theorem 1 as an algorithm in place of guesses, using three facts:
- In K, arithmetic and equality are decidable. The sign of a nonzero element is found by approximating it until the sign is clear.
- Linear programming over an ordered field with computable arithmetic and sign is solved by the simplex method. This computes the implicit equalities I, the bounds on β, and the final feasibility checks.
- The decomposition steps 1 and 3 need only the following. After clearing denominators, finitely many elements of K are vectors over Q(t) in the power basis of the primitive element. Multiplying by a common denominator, which does not change any span, turns them into polynomials in t. Their coefficients with respect to the Q-independent monomials t^e play the role of the coordinates in θ^j.

The bounded box of Step 4 is then searched exhaustively.

For one α, the field Q(α) is effectively presented whenever α is computable: either α is algebraic, or α is transcendental and t = α. Conversely, the existential sentences ∃x (x = α·1 ∧ x > q), for rational q, compute α. For the integer structure use ⌊α·N⌋ = M for integers N and M. ∎

### Corollary 1.3. CONDITIONAL (Schanuel's conjecture)

*Statement.* The existential theories of (Z, +, <, 0, 1, ⌊e·⌋, ⌊π·⌋) and of (R, <, +, 0, 1, Z, e·, π·) are decidable.

*Proof.* Apply Schanuel's conjecture to 1 and iπ. It gives trdeg Q(1, iπ, e, −1) ≥ 2, so e and π are algebraically independent. Hence Q(e, π) is effectively presented with t = (e, π). Apply Theorem 1.2. ∎

Unconditionally, the same holds for (⌊e·⌋, ⌊√2·⌋, ⌊e²·⌋, …), since e is transcendental (Hermite).

## Theorem 2. PROVED

*Statement.* Let h : Z → Z satisfy sup_n abs(h(n) − P(n)) ≤ E₀ for a real polynomial P of degree d ≥ 2. Then the graph of multiplication {(a, b, c) : c = ab} is definable in (Z, +, 0, 1, h) by a positive existential formula, that is, a finite disjunction of existentially quantified conjunctions of equations.

Consequently, the existential theory of (Z, +, 0, 1, h) is undecidable. If h is computable, it is Σ₁-complete, already for a single fixed formula with one integer parameter.

*Proof.*

**The quadratic difference q.** Let

q(n) = Σ_{i=0}^{d−2} (−1)^{d−2−i} C(d−2, i) h(n + i),

the (d−2)-th forward difference of h. Then q(n) = An² + Bn + C + e(n), where:
- An² + Bn + C is the (d−2)-th difference of P;
- A = a_d · d!/2 ≠ 0, with a_d the leading coefficient of P;
- abs(e(n)) ≤ E := 2^{d−2} E₀.

**Two derived terms.** Put

Δ(a, b) = q(a + b) − q(a) − q(b) + q(0) = 2Aab + ε₁, with abs(ε₁) ≤ 4E,

L(c) = q(c + 1) − q(c) = 2Ac + A + B + ε₂, with abs(ε₂) ≤ 2E.

Hence

Δ(a, b) − L(c) = 2A(ab − c) − A − B + ε, with abs(ε) ≤ 6E.

**Constants.** Let M be the finite set of integers m with abs(m + A + B) ≤ 6E. Let N be an integer greater than 6E/abs(A).

**The definition.** Take

c = ab ⟺ [Δ(a, b) − L(c) ∈ M] ∧ ⋁_{0 ≤ i, j < N} (a ≡ i ∧ b ≡ j ∧ c ≡ ij (mod N)).

Here membership in M is a finite disjunction of equations with integer constants, and u ≡ r (mod N) means ∃t (u = r + Nt). All terms used, such as h(a + b + i) and h(c + 1 + i), are terms of the language.

**Correctness.**
- If c = ab, the first conjunct holds by the displayed identity, and the congruences hold trivially.
- Conversely, suppose both conjuncts hold. The first gives abs(2A(ab − c)) ≤ 12E, so abs(ab − c) ≤ 6E/abs(A) < N. The second gives c ≡ ab (mod N). Together they force c = ab.

**Undecidability.** With the multiplication graph positive-existentially definable, MRDP (Matiyasevich, Davis–Putnam–Robinson) reduces Hilbert's tenth problem to the existential theory. The reduction is computable because M and N are fixed finite data for fixed h. When h is computable, the existential theory is c.e., and a universal Diophantine equation gives Σ₁-completeness for a fixed formula. ∎

### Corollary 2.1 (degree dichotomy). PROVED

*Statement.* Let p be a polynomial with real algebraic coefficients. The existential theory of (Z, +, <, 0, 1, ⌊p(·)⌋) is NP-complete if deg p ≤ 1 and Σ₁-complete if deg p ≥ 2. In particular, (Z, +, n ↦ ⌊αn²⌋) is existentially undecidable for every real α ≠ 0, rational or not, quadratic or not.

*Proof.* For degree at most 1 apply Corollary 1.1; for degree 0 the structure is Presburger arithmetic with a constant. For degree at least 2 apply Theorem 2 with E₀ = 1. The sequence ⌊p(n)⌋ is computable for algebraic coefficients: p(n) is an algebraic number, and deciding whether it is an integer is exact. ∎

This answers negatively the hope that the existential theory of (Z, +, <, n ↦ ⌊αn²⌋) might be decidable for quadratic α, for instance through the repository note QuadraticSystemsInThreeUnknownsAreDecidable. No decision procedure for integral quadratic systems can help, because the fragment already contains all of Hilbert's tenth problem.

## Proposition 3. PROVED, and 3' OPEN

*Statement.* Let α > 0 be irrational, a = ⌊α⌋, f(n) = ⌊αn⌋ and g(n) = n f(n). Put

n₀ = max(α/(a + 1 − α), (1 − α)/(α − a), 0) + 1.

For every n ≥ n₀, set u = g(n+1) − g(n) − an and ε = [u ≥ (a+1)n]. Then

f(n + 1) = u − εn.

So f is quantifier-free definable in (Z, +, <, 0, 1, g). For negative arguments use f(−n) = −f(n) − 1 (n ≥ 1). The finitely many small arguments are listed as constants.

*Proof.* We have g(n+1) − g(n) = f(n+1) + n(f(n+1) − f(n)), and f(n+1) − f(n) = a + ε' with ε' ∈ {0, 1}. Hence u = f(n+1) + ε'n.
- If ε' = 0, then u ≤ α(n+1) < (a+1)n once n > α/(a+1−α).
- If ε' = 1, then u > α(n+1) − 1 + n ≥ (a+1)n once (α − a)n ≥ 1 − α.

So ε = ε' for n ≥ n₀. For α < 0 use n⌊−αn⌋ = −g(n) − n (n ≠ 0). ∎

*Why Theorem 2 does not apply.* We have g(n) = αn² − n{αn}, so the error is linear in n rather than bounded. From g one obtains the quasi-bilinear form a f(b) + b f(a), via g(a+b) − g(a) − g(b) and the definable carry f(a+b) − f(a) − f(b). Every quadratic quantity reachable this way, for α = √2, is a combination of a f(a) and 2a² + f(a)². The missing quantity is the Pell defect f(a)² − 2a², which is of size about a.

**3' (OPEN).** Does (Z, +, <, 0, 1, n ↦ n⌊αn⌋) existentially define multiplication? Does its full theory?

## What is new relative to the sources

- **L.** Closest known: Kronecker's theorem and the closed-subgroup structure of tori. The statement for convex sets with a recession cone, and its use for irrational integer programming, we did not find stated.
- **1.** Closest known: Khachiyan–Porkolab (Discrete Comput. Geom. 23 (2000)), giving polynomial time in **fixed** dimension. Hieronymi–Nguyen–Pak (arXiv 1805.03624, LMCS 2021) record that as the only positive result for non-quadratic α, and give only tower bounds for quadratic α (one block: exponential). New: NP-completeness in every dimension, for every real number field.
- **1.1.** Closest known: Hieronymi (JSL 2016) and Khani–Valizadeh–Zarei (APAL 2024) decide the full theory with **one** Beatty map (quadratic, respectively computable transcendental α). New: any number of Beatty maps with arbitrary algebraic slopes, at the existential level, with the exact complexity.
- **1.2.** Closest known: Hieronymi (APAL 2019) and Hieronymi–Tychonievich (PAMS 2014) show the full theory of (R,<,+,Z,α·) is decidable iff α is quadratic. New: the existential level is decidable iff α is computable.
- **1.3.** New: a conditional instance via Schanuel; nothing comparable found.
- **2 and 2.1.** Closest known: Büchi's problem, which concerns the range rather than the graph and is open in general; folklore that n ↦ n² defines multiplication; the repository note ASparseOrderFourRecurrenceDefinesMultiplication, which recovers squares from one sparse range by fixed-coefficient equations. New: bounded-error quadratic graphs of every real slope define multiplication positive-existentially, and the degree-1 versus degree-at-least-2 dichotomy.
- **3.** Elementary. The question 3' appears to be new.

The proof of Theorem 1 follows the certificate in the repository note PrimeLogarithmsAndArithmetic (AllPrimes.md, Section 1): linear preparation, a cone, a strict linear program with margin, and density to realise the strict part. There, Q-independence of prime logarithms plays the role that Q-independence of 1, θ, …, θ^{d−1} plays here. I found no error in the statements of the supplied notes that I relied on. Only their methods were reused; no theorem of theirs is used as an input.

## Enumeration-only data

These programs are sanity checks, not proofs. They are kept beside this report.

- **check_mult.cpp.** Evaluates the exact formula of Theorem 2, with M and N computed from A, B and E, for:
  - √2 n²;
  - √3 n³ − n/7 + 0.3;
  - −(π/2)n² + e n;
  - 2^{1/3} n⁴/10.

  Range: all a, b ∈ [−40, 40] and c ∈ [−1700, 1700], about 2.2 × 10⁷ triples per polynomial. Result: 0 mismatches against c = ab.
- **check_beatty_from_g.cpp.** Checks the identity of Proposition 3 for α ∈ {√2, golden ratio, e, π, ∛2 − 1, √3/2 − 0.8} and n₀ ≤ n ≤ 2 × 10⁶. Result: 0 mismatches.

## Open questions

1. **(∃∀ level.)** For non-quadratic algebraic α, is the ∃∀ (or ∀∃) fragment of (R, <, +, Z, α·) decidable? Hieronymi–Nguyen–Pak show four blocks are undecidable and conjecture that three are. Theorem 1 settles one block.
2. **(Two Beatty maps, full theory.)** Is the full theory of (Z, +, <, ⌊α·⌋, ⌊β·⌋) decidable when 1, α, β are Q-linearly independent, for example α = √2 and β = √3? The real analogue (R, <, +, Z, αZ, βZ) defines multiplication (Hieronymi–Tychonievich). The integer analogue with one map is decidable (Hieronymi; Khani–Valizadeh–Zarei). Note that ⌊α⌊β·⌋⌋ − ⌊β⌊α·⌋⌋ is bounded for every α and β.
3. **(Generalised polynomials with linear error.)** Question 3' above, for n⌊αn⌋, ⌊αn⌊βn⌋⌋ and related maps.
4. **(Ranges.)** For irrational α, does the range {⌊αn²⌋ : n ≥ 0} together with + positive-existentially define multiplication? This is a Büchi-type question; the graph version is Theorem 2.
5. **(Complexity without algebraicity.)** For computable transcendental α, is the existential theory of (R, <, +, Z, α·) in NP relative to an oracle for the digits of α? The proof of Theorem 1.2 gives no precision bound.
6. **(Real structure.)** Is (R, <, +, Z, αZ) decidable for some non-quadratic α? This is Hieronymi's question, restated as open by Khani–Valizadeh–Zarei.

## Credits

- L. Kronecker, approximation theorem;
- P. Hieronymi: decidability for quadratic α (JSL 2016) and "When is scalar multiplication decidable?" (APAL 2019);
- P. Hieronymi and M. Tychonievich (PAMS 2014);
- P. Hieronymi, D. Nguyen and I. Pak, arXiv 1805.03624;
- P. Hieronymi and A. Terry, Ostrowski numeration and automata;
- M. Khani, A. N. Valizadeh and A. Zarei, arXiv 2110.01673;
- L. Khachiyan and L. Porkolab;
- R. Kannan and A. Bachem, Hermite normal form;
- A. Schrijver, polyhedral theory;
- R. Karp, NP-completeness of 0/1 integer programming;
- Y. Matiyasevich, M. Davis, H. Putnam and J. Robinson (MRDP);
- C. Hermite, transcendence of e;
- S. Schanuel, conjecture, treated by this project as established in 2026;
- S. Hosseinian and A. Schaefer, arXiv 2402.07117, implicit equalities in irrational integer programs;
- J. R. Büchi, the squares problem.
