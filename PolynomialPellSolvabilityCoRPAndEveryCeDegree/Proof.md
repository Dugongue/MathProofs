# Polynomial Pell solvability: coRP over ℚ, decidable over finitely generated fields, every c.e. degree over computable fields

Status: written proof, not independently audited.

## 0. Conventions and the input from the registry

K is a field of characteristic ≠ 2. For D ∈ K[t] with deg D ≥ 1, **Pell(D)** means: there are A, B ∈ K[t] with B ≠ 0 and A² − D B² = 1. **PELL(K)** is the set of squarefree D ∈ K[t] of positive degree for which Pell(D) holds.

**Named input (Palomar entry PALOMAR-2026-12-11-000020, author D. Goel, theorem `EffectiveUniformMMRegistry.abel_pell`, source repository `david44hello/paper_effective-uniform-manin-mumford-bft-pell-abel`, commit 802f94e).** We read the Lean statement. For K any field with 2 ≠ 0 and D ∈ K[X] monic, squarefree, of degree 2g + 2:
(i) D has a square root s in K((1/X));
(ii) for either root s, Pell(D) holds iff the continued fraction of s (partial quotients `partialQuot s n` = polynomial parts of the complete quotients) is eventually periodic;
(iii) every solution (A, B), B ≠ 0, has deg A ≥ g + 1 and the continued fraction is periodic from index 1 with some period L, 1 ≤ L ≤ 2(deg A − g).

Fidelity: the statement is unconditional, uses Mathlib's `LaurentSeries`, and the definitions of partial quotients and of the embedding K[X] → K((1/X)) are the standard ones. The torsion criterion (condition (d) of the source paper) is **not** part of the Lean statement; below it is used as a classical input (Abel 1826, Chebyshev; see Zannier's survey and Bertrand), with a self-contained proof of the form we need (Lemma 1).

**Reductions (Lemma 0).** Let D be squarefree of positive degree. If deg D is odd, or the leading coefficient of D is not a square in K, then Pell(D) fails (compare leading terms in A² = 1 + D B²; B ≠ 0 forces deg A ≥ 1 and lc(A)² = lc(D) lc(B)², deg A = (deg D)/2 + deg B). If lc(D) = a², Pell(D) ⇔ Pell(D/a²) (replace B by aB). If d ∈ K*, Pell(D(t)) ⇔ Pell(d^{2g+2} D(t/d)) (substitute and rescale B). So it suffices to treat D monic, squarefree, deg D = 2g + 2 ≥ 2; over ℚ we may also take D ∈ ℤ[t].

**The curve.** For such D let C be the smooth projective curve with affine model s² = D(t). It has genus g and two K-rational points ∞⁺, ∞⁻ over t = ∞; s ~ +t^{g+1} at ∞⁺. Its affine coordinate ring is K[C] = K[t] ⊕ K[t]s (D squarefree). Let P_D ∈ J(K) = Pic⁰(C) be the class of ∞⁺ − ∞⁻.

For g = 0, J = 0 and Pell(D) always holds (Lemma 1 below with N = 1). From now on in proofs g ≥ 1 unless stated.

## 1. The linear-algebra form of Abel's criterion

**Lemma 1.** Let K be any field of characteristic ≠ 2, D monic squarefree of degree 2g + 2, N ≥ 1. The following are equivalent:
(a) N·P_D = 0 in J(K);
(b) there is (A, B) ≠ (0, 0), A, B ∈ K[t], deg A ≤ N, deg B ≤ N − g − 1 (B = 0 if N ≤ g), such that f = A + Bs has ord_{∞⁺}(f) ≥ N;
(c) there are A, B ∈ K[t], B ≠ 0, deg A = N, with A² − D B² ∈ K*.
Moreover Pell(D) ⇔ P_D is torsion, and if P_D has order n then n ≥ g + 1 and Pell(D) has a solution with deg A = 2n.

*Proof.* (b ⇒ a) f ≠ 0 is regular on the affine part. Its poles at ∞^± have order ≤ max(deg A, deg B + g + 1) ≤ N, and at ∞⁺ it has a zero of order ≥ N. So div f = Z − Π with Z ≥ N∞⁺ effective and Π ≤ N∞⁻. Since deg div f = 0, deg Z = deg Π ≤ N, hence Z = N∞⁺, Π = N∞⁻, and N(∞⁺ − ∞⁻) is principal.
(a ⇒ b, c) Let div f = N∞⁺ − N∞⁻. Then f ∈ K[C], f = A + Bs. Let ι be the hyperelliptic involution (s ↦ −s), which swaps ∞⁺ and ∞⁻. A = (f + f∘ι)/2 and Bs = (f − f∘ι)/2 have poles of order ≤ N at both points at infinity, so deg A ≤ N and deg B + g + 1 ≤ N. This gives (b). The norm f·(f∘ι) = A² − DB² has trivial divisor, so it is a constant κ ∈ K*. B ≠ 0: otherwise f = A ∈ K[t] is ι-invariant, but div f is not. At ∞⁺, f = A + Bs vanishes, so the leading terms of A and Bs (s ~ +t^{g+1}) cancel there; this forces deg A = deg B + g + 1. At ∞⁻, s ~ −t^{g+1}, so the same leading terms add, and the pole order of f at ∞⁻ is deg A. It equals N, so deg A = N. This gives (c).
(c ⇒ a) f = A + Bs has constant norm, so f is a unit of K[C] and div f is supported on {∞⁺, ∞⁻}: div f = m(∞⁺ − ∞⁻) up to sign, m ≠ 0 since f is not constant (B ≠ 0). The pole order at ∞^± is max(deg A, deg B + g + 1) = N, so |m| = N.
Pell ⇔ torsion: a Pell solution is (c) with κ = 1. Conversely if P_D has order n, (c) gives f with norm κ; then f²/κ = (A² + DB²)/κ + (2AB/κ)s has norm 1, B-part ≠ 0, and degree 2n. Finally if m(∞⁺ − ∞⁻) = div f with m ≥ 1, f ∈ L(m∞⁻) is nonconstant with B ≠ 0, so its pole order at ∞⁻ is ≥ deg B + g + 1 ≥ g + 1. ∎

**The matrix M_N(D).** Write the expansion at ∞⁺ as s = t^{g+1} Σ_{k≥0} σ_k t^{−k}, σ_0 = 1. Condition (b) says: the coefficients of t^j in A + Bs vanish for j = N, N − 1, …, −N + 1. In the unknown coefficients (a_0, …, a_N, b_0, …, b_{N−g−1}) this is a homogeneous linear system with 2N equations and 2N − g + 1 ≤ 2N unknowns; its matrix M_N(D) has entries 0, 1 and σ_k with k ≤ 2N. By Lemma 1, **N·P_D = 0 ⇔ M_N(D) has a nonzero kernel ⇔ all maximal minors of M_N(D) vanish.**

**Lemma 2 (integrality and size).** Let D = t^{2g+2} + c_1 t^{2g+1} + … ∈ ℤ[t] with |c_i| ≤ H. Then 4^k σ_k ∈ ℤ and |4^k σ_k| ≤ k·(8H)^k for k ≥ 1.
*Proof.* s = t^{g+1}(1 + w)^{1/2}, w = Σ_{i≥1} c_i t^{−i}. For j ≥ 1, binom(1/2, j) = (−1)^{j+1} binom(2j, j)/((2j − 1)4^j) and binom(2j, j)/(2j − 1) = 2·binom(2j − 2, j − 1)/j = 2·Catalan(j − 1) ∈ ℤ, so 4^j·binom(1/2, j) ∈ ℤ; also |binom(1/2, j)| ≤ 1. The coefficient of t^{−k} in w^j is an integer of absolute value ≤ binom(k − 1, j − 1) H^k ≤ 2^k H^k and vanishes for j > k. Summing over j ≤ k: 4^k σ_k = Σ_j 4^{k−j}·(4^j binom(1/2, j))·[t^{−k}]w^j ∈ ℤ and |4^k σ_k| ≤ Σ_j 4^k 2^k H^k ≤ k (8H)^k. ∎

Hence M'_N := 4^{2N} M_N(D) is an integer matrix with entries of absolute value ≤ 4^{2N}·2N(8H)^{2N} = 2N(32H)^{2N}, and every maximal minor μ satisfies log₂|μ| ≤ 2N log₂(2N) + 2N(2N log₂(32H) + log₂(2N)) ≤ 8N²(log₂ H + 7).

**Reduction modulo primes.** Let ℓ be an odd prime not dividing disc(D). Then D mod ℓ is monic squarefree of degree 2g + 2 over F_ℓ, C has good reduction C_ℓ, the points ∞^± reduce to the points ∞^± of C_ℓ, and the expansion coefficients of s over F_ℓ are the reductions of σ_k (they lie in ℤ[1/2]). So M_N(D mod ℓ) = M_N(D) mod ℓ, and by Lemma 1 over F_ℓ: **N·P̄_ℓ = 0 in J(F_ℓ) ⇔ M_N(D) mod ℓ has a nonzero kernel,** where P̄_ℓ = P_{D mod ℓ} is the reduction of P_D.

**Lemma 3 (torsion bound).** Let p be an odd prime with p ∤ disc(D), and N_p = #J(F_p) for J = Jac(C_p). If P_D is torsion of order n, then n | N_p; in particular n ≤ (1 + √p)^{2g}.
*Proof.* J has good reduction at p and p is odd and unramified, so reduction J(ℚ)_tors → J(F_p) is injective (e = 1 < p − 1; Katz, appendix to "Galois properties of torsion points on abelian varieties", Invent. Math. 62 (1981)). So n = ord(P̄_p) divides #J(F_p) ≤ (1 + √p)^{2g} (Weil). ∎

**Corollary 4 (explicit period bound; uses `abel_pell`).** Let D ∈ ℤ[t] be monic squarefree of degree 2g + 2, and p an odd prime not dividing disc(D). Then the continued fraction of √D in ℚ((1/t)) is either not eventually periodic, or periodic from index 1 with period ≤ 2(2N_p − g) ≤ 4(1 + √p)^{2g}; and if Pell(D) holds it has a solution with deg A ≤ 2N_p.
*Proof.* If Pell(D) holds, P_D has order n | N_p (Lemmas 1, 3) and Lemma 1 gives a Pell solution with deg A = 2n ≤ 2N_p. Apply part (iii) of `abel_pell` to that solution. If Pell(D) fails, part (ii) says the continued fraction is not eventually periodic. ∎

For example, if 3 ∤ disc(D), the minimal Pell solution has degree ≤ 2(1 + √3)^{2g} < 2·7.47^g, and periodicity of √D can be decided by computing at most 4·7.47^g partial quotients.

## 2. Theorem A: POLYPELL over ℚ is in coRP

Input: D ∈ ℚ[t] (coefficients as reduced fractions in binary), size σ = total bit length. Question: Pell(D)? (Squarefreeness is checked by gcd(D, D′) = 1 in polynomial time; the problem is posed for squarefree D, deg D ≥ 1.)

**Theorem A.** (1) PELL(ℚ) ∈ coRP: there is a polynomial-time randomized algorithm that always accepts when Pell(D) holds and rejects with probability ≥ 1/2 when it fails; the genus g is part of the input. (2) For each fixed g, PELL(ℚ) restricted to genus g is in P. (3) For D ∈ ℚ[t] of genus g with an odd good prime p, Pell(D) ⇔ N_p·P_D = 0 ⇔ M_{N_p}(D) has a nonzero kernel.

*Algorithm.*
1. Apply Lemma 0 (parity of degree, rational square test of lc, rescaling): either reject, or obtain monic squarefree D ∈ ℤ[t] of degree 2g + 2 with log H = poly(σ). If g = 0, accept.
2. Let p be the least odd prime not dividing disc(D). Since |disc(D)| ≤ 2^{poly(σ)}, p = O(poly(σ)) by Chebyshev's bound on primorials. Compute N := N_p = #J(F_p) by Kedlaya's p-adic cohomology algorithm, in its extension to even-degree models (Kedlaya 2001; Harrison, J. Symbolic Comput. 47 (2012)); the running time is polynomial in p and g.
3. Let L := ⌈4g log₂(1 + √p) + 2 log₂(σ + 2)⌉ + c₀ for a suitable absolute constant c₀. Draw random L-bit integers until one is prime (deterministic primality test), at most L² tries; if none is found, accept. Call the prime ℓ. If ℓ | disc(D), accept.
4. Compute N·P̄_ℓ in J(F_ℓ) by double-and-add with polynomial-time Jacobian arithmetic on the split ("real") model (Paulus–Rück, Math. Comp. 68 (1999); Galbraith–Harrison–Mireles, ANTS VIII (2008)); O(log N) = O(g log p) group operations, each polynomial in g and L. Accept iff N·P̄_ℓ = 0.

*Correctness.* If Pell(D) holds then N·P_D = 0 (Lemmas 1, 3); reduction J(ℚ) → J(F_ℓ) is a homomorphism for good ℓ, so N·P̄_ℓ = 0 and the algorithm accepts (every other exit also accepts). If Pell(D) fails then N·P_D ≠ 0, so some maximal minor μ of M'_N is a nonzero integer, with log₂|μ| ≤ 8N²(log₂ H + 7). The number of primes dividing μ·disc(D) is at most β := 8N²(log₂ H + 7) + log₂|disc(D)|. With N ≤ (1 + √p)^{2g}, log₂ β ≤ 4g log₂(1 + √p) + O(log σ), so for c₀ large the number of L-bit primes, ≥ 2^{L−1}/(2L) by explicit prime number theorem bounds (Rosser–Schoenfeld), exceeds 8β. A random L-bit prime then divides μ·disc(D) with probability ≤ 1/8, and the probability of finding no prime in L² tries is ≤ 1/8 for L large. Otherwise ℓ ∤ μ, so M_N(D) mod ℓ has full column rank, its kernel is zero, and N·P̄_ℓ ≠ 0: the algorithm rejects. So rejection probability ≥ 3/4 > 1/2. All steps are polynomial in σ (g ≤ σ, p = poly(σ), L = poly(σ)).
(2) For fixed g, N ≤ (1 + √p)^{2g} = poly(σ); compute N by naive point counting over F_{p^k}, k ≤ g (time p^{O(g)}), and decide whether M_N(D) has a nonzero kernel by fraction-free Gaussian elimination (Bareiss): the matrix has size ≤ 2N and entries of O(N log H) bits. Deterministic polynomial time.
(3) is Lemmas 1 and 3. ∎

**Remarks.** (i) The same proof works over any number field given by a primitive element (choose a degree-one prime of odd residue characteristic, unramified, of good reduction). (ii) The only randomness is a zero test of the integer μ, which is a minor of an exponentially large structured (Hankel/Toeplitz-type) matrix; derandomizing it is a polynomial-identity-testing-type question and is open. (iii) Contrast: for integer Pell-type problems with bounds, NP-completeness holds (e.g. representation n = x² + 9^k y², and the Manders–Adleman problem); the polynomial Pell problem sits in coRP with no bound parameter at all, because its solution set is a rank-≤1 group whose generator degree is bounded by #J(F_p).

## 3. Theorem C: decidable over every finitely generated field

**Theorem C.** There is an algorithm that, given a field F = L(y_1, …, y_r) (L a number field given by a primitive element, y_i algebraically independent) and a squarefree D ∈ F[t], decides Pell(D).

*Proof.* Lemma 0 is effective over F (factoring and square testing in L(y) are effective). So let D be monic squarefree of degree 2g + 2. Search for y* ∈ ℤ^r at which all coefficients of D are defined and disc(D) does not vanish; one exists since disc(D) ≠ 0. Let D* = D(y*) ∈ L[t], squarefree of degree 2g + 2. Choose a prime 𝔭 of L of odd residue characteristic p, unramified, with D* of good reduction at 𝔭, and compute N := #J*(k_𝔭) for the Jacobian J* of s² = D*(t) (point counting over finite fields).
Claim: P_D torsion ⇒ ord(P_D) | N. Spread J and the section P_D out to an abelian scheme over a dense open U ⊂ 𝔸^r_L containing y*. If n·P_D = 0, P_D is a section of the finite étale group scheme J[n] over U (a rational section of a finite étale scheme over a normal base extends), and specialisation at y* is injective on J[n](U) because J[n] is étale and separated in characteristic 0. So P_{D*} = P_D(y*) has order exactly n. By Lemma 3 at 𝔭 (injectivity e = 1 < p − 1), n | N.
Hence Pell(D) ⇔ N·P_D = 0 ⇔ M_N(D) has a nonzero kernel over F (Lemma 1), and the latter is exact linear algebra over the computable field F. ∎

The same holds for every computable field that is algebraic over ℚ: an element's minimal polynomial over ℚ can be found by search, so the coefficients of D lie in an explicit number field.

## 4. Theorem B: over computable fields, exactly the c.e. degrees

**Upper bound.** For every computable field K of characteristic 0, PELL(K) is c.e.: squarefreeness is decidable (gcd with the derivative), and a solution (A, B) can be searched for.

**The family.** For a parameter c put

  D_c(t) = (t² − 3 − c²/2)² − 8ct − 8 − 6c².

*Lemma 5.* Let λ = 2 − c²/2, E_c: y² = x(x − 1)(x − λ), and P_c = (2, c) ∈ E_c (indeed 2·1·(2 − λ) = c²). For c² ∉ {2, 4}, D_c is squarefree of degree 4, the curve s² = D_c(t) is birational to E_c, and the class of ∞⁺ − ∞⁻ corresponds to ±P_c. Hence Pell(D_c) ⇔ P_c is torsion on E_c.
*Proof.* For a curve y² = f(x), f monic cubic, and P = (x₀, y₀), the function t = (y + y₀)/(x − x₀) (slope of the line through −P and (x, y)) has simple poles exactly at O and P, so it is a degree-2 function whose fibre over ∞ is {O, P}. Writing u = x − x₀ and f(x₀ + u) = u³ + A₂u² + A₁u + y₀², the line y = tu − y₀ gives, after removing the root u = 0, u² + (A₂ − t²)u + (A₁ + 2y₀t) = 0, whose discriminant is s² = (t² − A₂)² − 8y₀t − 4A₁. For the Legendre curve with x₀ = 2, y₀ = c: A₂ = 3x₀ − (1 + λ) = 3 + c²/2 and A₁ = f′(2) = 8 − 3λ = 2 + 3c²/2, giving D_c. The quartic model is birational to E_c (u = (t² − A₂ + s)/2), so it has genus 1 when E_c is smooth (λ ≠ 0, 1, i.e. c² ≠ 4, 2), and then D_c is squarefree. The two points at infinity are O and P, so ∞⁺ − ∞⁻ = ±(P − O), whose class is ±P_c. Apply Lemma 1. ∎

*Lemma 6.* The generic section is not torsion: P_c is non-torsion on E_c over ℚ(c), and P_c is non-torsion for every c transcendental over ℚ.
*Proof.* At c = 1: λ = 3/2; with x = X/4, y = Y/8 the curve is Y² = X(X − 4)(X − 6) and P = (8, 8). The tangent slope at P is (3·64 − 20·8 + 24)/16 = 7/2, so X(2P) = 49/4 + 10 − 16 = 25/4 ∉ ℤ. By the Nagell–Lutz theorem for y² = monic integral cubic, 2P is not torsion, so P_1 is not torsion; hence the generic section is not torsion. If c is transcendental and n·P_c = O, then the algebraic condition n·P_c = O, defined over ℚ, holds identically in c, contradiction. ∎

*Lemma 7.* T := {c ∈ ℚ̄ : c² ∉ {2, 4}, P_c torsion} is infinite; T = ∪_n T_n with T_n = {c : n·P_c = O, c² ∉ {2, 4}} finite and computable uniformly in n (roots of the nonzero polynomial in c obtained from the n-th division polynomial of E_c at x = 2).
*Proof.* Finiteness and computability of T_n: by Lemma 6 the condition n·P_c = O is a nonzero polynomial condition in c over ℚ. Infinitude: the Legendre family is non-isotrivial and P_c is a non-torsion section; for such a section the torsion values of the parameter are dense in the complex topology of the base (the Betti map of a non-torsion section of a non-isotrivial elliptic scheme is a submersion on a dense open set: Corvaja–Masser–Zannier, and André–Corvaja–Zannier, Invent. Math. 222 (2020); for this very section, P_λ = (2, √(2(2 − λ))), Masser and Zannier note that infinitely many λ make it torsion, Amer. J. Math. 132 (2010)). ∎

**Theorem B.** For every c.e. set W there is a computable field K_W of characteristic 0 with
  W ≡_m {n : Pell(D_{x_n}) holds over K_W} and PELL(K_W) ≡_T W,
for an explicit computable sequence x_n ∈ K_W. Consequently the Turing degrees of PELL(K), K a computable field of characteristic 0, are exactly the c.e. degrees; already the single quartic family D_c of Lemma 5 realises all of them; and for W = the halting set, Pell solvability over K_W[t] is undecidable although Pell over every finitely generated subfield of K_W is decidable (Theorem C).

*Construction.* Fix a computable enumeration (W_s) of W, one element entering per stage. Generators x_0, x_1, …. At stage s we hold a number field L_s = ℚ(a_m : m ∈ W_s) (explicit tower) and the field F_s = L_s(x_m : m ∉ W_s), the x_m algebraically independent over L_s. Elements of K_W are field terms in the x_m over ℚ; at stage s we answer queries "τ = 0?" for the first s terms by evaluating in F_s (a term whose evaluation divides by zero is assigned no value and declared equal to a fixed junk term; such terms never occur below since we evaluate subterms first and record answers). We record the finite set Z_s ⊂ F_s of nonzero values of all subterms evaluated so far.
When n enters W at stage s + 1: each z ∈ Z_s is a nonzero rational function of x_n over the field L_s(x_m : m ∉ W_s, m ≠ n). Enumerate irreducible factors m(X) ∈ L_s[X] of the polynomials defining T_1, T_2, …. Since T is infinite and each factor has finitely many roots, infinitely many distinct irreducible factors occur; choose the first one that divides neither numerator nor denominator of any z ∈ Z_s (m stays irreducible over the purely transcendental extension, by Gauss's lemma, so only finitely many factors are excluded). Put L_{s+1} = L_s[X]/(m) and specialise x_n ↦ a_n := X mod m. The specialisation is a ring homomorphism on the subring of F_s where all recorded values are defined, it preserves every recorded equality, and by choice of m it keeps every recorded nonzero value nonzero. So all answers given so far stay correct in F_{s+1}, and by induction in the limit field
  K_W = L_∞(x_m : m ∉ W), L_∞ = ∪_s L_s.
Equality of terms is decided at first query and never revised, and field operations are formal, so K_W (terms modulo decided equality, indexed by least representatives) is a computable field.

*W ≤_m.* n ↦ D_{x_n}. If n ∈ W then x_n = a_n ∈ T, so P_{a_n} is torsion and Pell(D_{a_n}) holds over ℚ(a_n)[t] ⊂ K_W[t]. If n ∉ W then x_n is transcendental over ℚ, so P_{x_n} is non-torsion (Lemma 6), and torsion does not depend on the field of definition, so Pell(D_{x_n}) fails over K_W (Lemma 5). In both cases D_{x_n} is squarefree (x_n² ∉ {2, 4}).

*PELL(K_W) ≤_T W.* Given D ∈ K_W[t], let S be the finite set of indices of generators occurring in its coefficients. Ask the oracle which m ∈ S lie in W; run the construction until all of them have entered (stage s*). For m ∈ S ∩ W the value a_m ∈ L_{s*} is final; for m ∈ S \ W, x_m stays transcendental forever; later specialisations of generators outside S do not change the coefficients of D. So D lies over the explicit finitely generated field L_{s*}(x_m : m ∈ S \ W), and Theorem C decides Pell(D).

Together with the c.e. upper bound, PELL(K_W) ≡_T W. ∎

## 5. What is not done

- Non-squarefree D (Pell with jet conditions at the repeated factors) over transcendental computable fields: not treated here; over ℚ̄ it is decidable by earlier work.
- Deterministic polynomial time for PELL(ℚ) with g in the input: open (the obstruction is a structured zero test).
- A lower bound (any hardness) for PELL(ℚ): none known.
- Whether H10(K_W) itself has degree exactly W: not addressed.
