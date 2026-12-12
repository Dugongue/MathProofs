# Büchi's problem holds, and diagonal quadratic systems are undecidable over every number field: proofs

Inputs, all used as theorems:

- **(UBL)** the uniform Bombieri–Lang statement of Alpöge et al. (Dec 2026), conjunct `Lang` of `UniformBombieriLang`. We read it exactly as in the package BuchiProblemUniformOverNumberFields, §0. For every number field K of degree ≤ σ and every X ⊆ C^N with N ≤ σ that is cut out by polynomials of degree ≤ σ, the K-points of X lie in at most B_σ = ack(23, σ + 1) irreducible closed subsets of X, none of which dominates a variety of general type.
- **(V)** Vojta (2000), *Diagonal quadratic forms and Hilbert's tenth problem*, Contemp. Math. 270. For n ≥ 8 the Büchi surface X_n (defined below) is of general type, and its only curves of geometric genus 0 or 1 are the trivial lines. We cite this result and do not re-derive it.
- **(H)** For every number field K, ℤ is Diophantine in K, so H10(K) is undecidable. This is Bhargava–Burungale (arXiv 2611.16130 for ℚ, arXiv 2612.08971) combined with the statements of Alpöge et al. (Dec 2026), as assembled in our packages on Hilbert's tenth problem over every number field.
- **(H_O)** For every number field K, H10(O_K) is undecidable: Koymans–Pagano (arXiv 2412.01768) and, independently, Alpöge–Bhargava–Ho–Shnidman (arXiv 2501.18774). Both results are unconditional.

## 1. Büchi's problem as stated on the list

Let R be a domain of characteristic 0. A **Büchi sequence** of length M in R is a tuple (x_1, …, x_M) ∈ R^M with

  x_{i+2}² − 2x_{i+1}² + x_i² = 2  (1 ≤ i ≤ M − 2).

Equivalently, x_i² = i² + a·i + b for some a, b in the fraction field. The sequence is **trivial** if x_i² = (c + i)² for all i, for some c.

**Lemma 1.1.** For a trivial sequence in R with M ≥ 3, we have c ∈ R.

*Proof.* Comparing the quadratics i² + ai + b and (c + i)², which agree at M ≥ 3 points, gives a = 2c. Then c + 1 = ±x_1, so c = ±x_1 − 1 ∈ R. ∎

**Theorem 1 (Büchi's problem, solved).** Put M₀ = ack(23, 9) + 8. For every number field K of degree ≤ 8, every Büchi sequence in K of length ≥ M₀ is trivial. More generally, for σ ≥ 8, every Büchi sequence in a number field of degree ≤ σ of length ≥ ack(23, σ + 1) + 8 is trivial. In particular, the case R = ℤ is Büchi's problem exactly as the list states it: every integer sequence of length ≥ M₀ with constant second difference of squares equal to 2 satisfies x_n² = (x + n)² for some integer x.

*Proof.* This is Theorem 2.1 of BuchiProblemUniformOverNumberFields with its hypotheses discharged. That proof applies (UBL) to X_8 ⊂ C^8, which is cut out by six quadrics, so N = 8 ≤ σ. By (V), every K-point of X_8 outside the trivial lines lies in the 0-dimensional members of the cover, so there are at most B_σ of them. A nontrivial sequence of length M has M − 7 windows of length 8. These windows are pairwise distinct (their linear coefficients a + 2j differ) and each is nontrivial (each has discriminant a² − 4b ≠ 0). Hence M − 7 ≤ B_σ. For R = ℤ ⊂ ℚ, take σ = 8 and apply Lemma 1.1. ∎

## 2. Uniform definition of squaring

**Corollary 2 (BuchiProblemUniformOverNumberFields, Cor. 3.1, now unconditional).** Let K be a number field of degree ≤ σ (σ ≥ 8), and let R = K or R = O_K. Put M = ack(23, σ + 1) + 8. For x, y ∈ R:

  y = x²  ⟺  y + 2ix + i² is a square in R for i = 1, …, M.

*Proof.* (⇒) holds because y + 2ix + i² = (x + i)². For (⇐), take w_i ∈ R with w_i² = y + 2ix + i². The values w_i² have second difference 2, so (w_1, …, w_M) is a Büchi sequence in K. By Theorem 1 it is trivial: w_i² = (c + i)², and comparing quadratics in i gives x = c and y = c². ∎

## 3. Diagonal quadratic systems

A **pure diagonal quadratic system** over a ring R is a finite system

  Σ_{j=1}^{s} a_{ij} y_j² = e_i  (i = 1, …, r),  a_{ij}, e_i ∈ ℤ,

in unknowns y_j ∈ R. Büchi introduced his problem for exactly this class. The **positive-existential theory of (R; 0, 1, +, Sq)** consists of the sentences ∃x̄ φ, where φ is a finite disjunction of conjunctions of linear equations with integer coefficients and atoms Sq(ℓ(x̄)), ℓ linear, and Sq(u) means that u is a square in R.

**Lemma 3.1 (fields).** Let K be a field of characteristic 0. There is an effective translation from positive-existential (0, 1, +, Sq)-sentences to finite lists of pure diagonal quadratic systems. A sentence holds in K iff one of the systems in its list is solvable in K.

*Proof.* Distribute the disjunctions, which gives finitely many conjunctions. In one conjunction, replace each unknown x_m by p_m² − q_m², where p_m, q_m are new unknowns, and replace each atom Sq(ℓ(x̄)) by the equation ℓ(p̄² − q̄²) = w² with a new unknown w. Every equation is now pure diagonal. Every element of K is a difference of two squares, because x = ((x + 1)/2)² − ((x − 1)/2)². So a solution x̄ lifts to a solution (p̄, q̄, w̄), and conversely x_m := p_m² − q_m² recovers a solution. ∎

**Theorem 3.** For every number field K:

(a) No algorithm decides whether a pure diagonal quadratic system with integer coefficients has a solution in K. Equivalently, the positive-existential theory of (K; 0, 1, +, Sq) is undecidable. Both problems are Σ₁-complete.

(b) The positive-existential theory of (O_K; 0, 1, +, Sq) is undecidable and Σ₁-complete.

(c) Uniformity. For each σ ≥ 8 there is a computable translation τ_σ from polynomials P ∈ ℤ[x̄] to positive-existential (0, 1, +, Sq)-sentences, independent of K, with the following property. For every number field K of degree ≤ σ and R ∈ {K, O_K}, the polynomial P has a zero in R iff τ_σ(P) holds in R.

*Proof.* (c) Let M = ack(23, σ + 1) + 8. Introduce one unknown for each subterm of P built from + and ·. Express each product z = x·y by the linear equation 2z = s − t − u together with the three squarings s = (x + y)², t = x², u = y². Express each squaring q = p² by the M atoms Sq(q + 2ip + i²), i = 1, …, M. The result is τ_σ(P). By Corollary 2 (for R = K or R = O_K) every squaring is expressed faithfully. Over O_K the relation 2z = s − t − u is a linear equation with z ∈ O_K, so no division is needed. Hence τ_σ(P) holds in R iff P has a zero in R.

(a), (b): τ_σ is a many-one reduction of H10(R) to the positive-existential theory of (R; 0, 1, +, Sq). H10(K) is Σ₁-complete for every number field K by (H): ℤ is Diophantine in K, and H10(ℤ) is Σ₁-complete by Matiyasevich. H10(O_K) is Σ₁-complete by (H_O). Lemma 3.1 transfers (a) to pure diagonal systems. Membership in Σ₁ follows by search, since K and O_K are computably presented. ∎

*Remark (scope).* Over ℤ, Theorem 3(b) with K = ℚ is Büchi's own corollary. Until now it depended on Büchi's problem; it is now a theorem. For ℚ, every quadratic field and every multiquadratic field, the field statement appeared in BuchiProblemUniformOverNumberFields, Cor. 3.2, conditional on the inputs used there. The new range is every number field K, with a single translation for all K of bounded degree. Over ℤ, pure diagonal systems are also undecidable. Every integer has the form p² + q² − r² − s²: an odd n or a multiple of 4 is a difference of two squares, and if n ≡ 2 mod 4 then n = 1² + (a² − b²) with n − 1 = a² − b². So the substitution x = p² + q² − r² − s² turns Lemma 3.1 into a reduction over ℤ. Whether pure diagonal systems over O_K are undecidable for every K, as opposed to the positive-existential theory, is left open here. The obstruction is that the residues of the four-square form modulo 2O_K need not cover O_K/2O_K.

## 4. Boundaries

- **Squares only.** Büchi's problem for k-th powers (k ≥ 3, constant k-th difference k!) needs a classification of low-genus curves on the corresponding surfaces, analogous to (V). (UBL) then gives the same window argument. Without the classification nothing follows.
- **Degree-uniformity.** M depends on σ ≥ [K:ℚ]. A version uniform over all number fields would need a form of `Lang` that is uniform in the degree, which none of the 41 statements provides.
- **Decidable side.** For diagonal systems whose coefficient matrices are spread (several disjoint nonsingular blocks), solvability with nonzero unknowns is decidable over ℤ; see DiagonalSystemsInGeneralPositionAreDecidable. Theorem 3 shows that such a restriction cannot be removed in general.

## 5. Self-check

- Only `Lang` of UniformBombieriLang is used. Its exact reading, with no hypothesis on X, a bound depending on σ only and N ≤ σ, is recorded in BuchiProblemUniformOverNumberFields §0.
- Vojta's geometric input (V) is the weakest cited step: it is quoted through the survey of Pasten, Pheidas and Vidaux and was not re-derived.
- Characteristic 0 is used for division by 2 in Lemma 1.1 and Corollary 2. Over O_K, division by 2 is avoided by keeping 2z = w as a linear equation.
