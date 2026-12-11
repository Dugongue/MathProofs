# Proof: one reduction makes Hilbert's tenth problem undecidable over every subring of every number field

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field, d = [K:ℚ]. A *subring* of K always contains 1, hence ℤ. For a ring R, HTP_N(R) is the set of polynomials in ℤ[u_1, …, u_N] with a zero in R^N, and HTP(R) is the union over N. Coefficients are rational integers; allowing coefficients from R only makes the problem harder.

A **definition of ℤ^k in K^k of width w with rational witnesses** is a polynomial G ∈ ℤ[X_1, …, X_k, W_1, …, W_{w−k}] such that

- for X ∈ K^k: X ∈ ℤ^k ⇔ ∃ W ∈ K^{w−k} G(X, W) = 0, and
- for X ∈ ℤ^k a witness W can be chosen in ℚ^{w−k}.

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K. This is Bhargava–Burungale, arXiv 2612.08971, Theorem B with Corollary 1.4, applied with abc over K, which holds by the theorems of Alpöge et al. (Dec 2026, confirmed). Statements 5–6 of that bundle give abc over every number field.
- **[SX]** Z.-W. Sun and J. Xie, arXiv 2612.00568 (preprint, named input): for every r.e. A ⊆ ℕ there are effectively constructible P_A ∈ ℤ[a, x_1, x_2, x_3, z] and Q_A ∈ ℤ[a, x_1, …, x_5] with a ∈ A ⇔ ∃ (x_1, x_2, x_3) ∈ ℤ³ ∃ z ∈ ℕ P_A = 0 ⇔ ∃ x ∈ ℤ⁵ Q_A = 0. The published fallback is Z.-W. Sun's eleven-unknown theorem over ℤ (Sci. China Math. 2021); it changes the constant 5 to 11 below.
- **[BK]** The number-field theorem of J. Brox et al. (ℤℚ Diophantine Project, *Direct ambient-field contact detector*, snapshot of 11 Dec 2026). Assume abc over K and an elliptic curve E/ℚ with 0 < rank E(ℚ) = rank E(K), together with the arithmetic inputs that proof retains. Then for each k there is a definition of ℤ^k in K^k of width 15k + 39 (15k + 33 if K has no quadratic subfield). Its §5 constructs every completeness witness rationally ("the entire completeness tuple is rational"), so the definition has rational witnesses.
- **[RS]** For every quadratic field K there is E/ℚ with 0 < rank E(ℚ) = rank E(K). This is the rank hypothesis of Pasten–Vidaux, arXiv 2611.24748; Bhargava–Burungale (2612.08971, footnote 3) record that it holds for all quadratic fields. We did not re-derive it.

## 1. A denominator polynomial for K

**Lemma 1.1.** Let p, q be distinct primes with p ≡ q ≡ 1 (mod 8) and (p/q) = 1, and put

  Γ(s) = (s² − p)(s² − q)(s² − pq) ∈ ℤ[s].

Then for every integer n ≥ 1 there is s ∈ ℤ with n | Γ(s).

*Proof.* By the Chinese remainder theorem it is enough to treat n = ℓ^k. The product vanishes modulo ℓ^k as soon as one factor does, and different prime powers may use different factors.

- ℓ = 2: since p ≡ 1 (mod 8), p is a square in ℤ_2, so s² ≡ p (mod 2^k) is solvable.
- ℓ odd, ℓ ∉ {p, q}: (p/ℓ)(q/ℓ) = (pq/ℓ), so at least one of p, q, pq is a non-zero square modulo ℓ. Hensel's lemma lifts its square root to ℤ_ℓ.
- ℓ = p: p ≡ 1 (mod 4), so quadratic reciprocity gives (q/p) = (p/q) = 1, and q is a unit modulo p. Hensel lifts a root of s² − q.
- ℓ = q: (p/q) = 1, and Hensel lifts a root of s² − p. ∎

**Lemma 1.2.** For every number field K there are p, q as in Lemma 1.1 with p and q unramified in K. For such p, q:

(i) Γ has no root in K;
(ii) p is not a square in K.

*Proof.* Only finitely many primes ramify in K. Dirichlet's theorem gives a prime p ≡ 1 (mod 8) unramified in K, and then a prime q ≡ 1 (mod 8p) with q unramified in K and q a square modulo p. For q ≡ 1 mod p, (q/p) = 1, and by reciprocity (p/q) = 1. If one of p, q, pq were a square in K, then ℚ(√p), ℚ(√q) or ℚ(√pq) would be a subfield of K. Each of these is ramified at p or at q, and a prime that ramifies in a subfield ramifies in K. This contradicts the choice. So none of p, q, pq is a square in K, and Γ has no root in K, which gives (i) and (ii). ∎

**Lemma 1.3 (combining equations).** Let p be a prime that is not a square in K, and F_1, …, F_m ∈ ℤ[u]. Put S_1 = F_1 and S_{j+1} = S_j² − p F_{j+1}². For every subring R ⊆ K and u ∈ R^n, S_m(u) = 0 iff F_1(u) = ⋯ = F_m(u) = 0.

*Proof.* If F² − pG² = 0 in K with G ≠ 0, then p = (F/G)² is a square in K. So G = 0 and F = 0. Induct on j. The values lie in R ⊆ K, so the argument is the same for every R. ∎

(This is Lemma 1.1 of the repository package HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns, restated for subrings.)

## 2. The subring-uniform definition of ℤ

**Theorem 2.1.** Let K be a number field and G a definition of ℤ^k in K^k of width w with rational witnesses. Let e be the degree of G in the witness variables, and put

  Ĝ(X, A, s) = Γ(s)^e · G(X, A/Γ(s)) ∈ ℤ[X, A, s],

with Γ from Lemma 1.2. Then for every subring R ⊆ K and every X ∈ R^k,

  X ∈ ℤ^k ⇔ ∃ A ∈ R^{w−k} ∃ s ∈ R Ĝ(X, A, s) = 0,

and for X ∈ ℤ^k the witnesses (A, s) can be taken in ℤ^{w−k+1}. So ℤ^k has a definition of width w + 1 that works in every subring of K at once.

*Proof.* Ĝ is a polynomial with integer coefficients, because e is at least the degree of every witness monomial.

(⇐) Let (A, s) ∈ R^{w−k+1} with Ĝ(X, A, s) = 0. By Lemma 1.2(i), z = Γ(s) ≠ 0 in K. Then G(X, A/z) = z^{−e} Ĝ(X, A, s) = 0 with A/z ∈ K^{w−k}. Since G defines ℤ^k in K^k, X ∈ ℤ^k.

(⇒) Let X ∈ ℤ^k. Take a rational witness W ∈ ℚ^{w−k} with G(X, W) = 0, and let D ≥ 1 be a common denominator of its entries. By Lemma 1.1 choose s ∈ ℤ with D | Γ(s). Then z = Γ(s) is a non-zero integer, because Γ has no rational root. A = zW lies in ℤ^{w−k}, and Ĝ(X, A, s) = z^e G(X, W) = 0. All of X, A, s are rational integers, so they lie in every R. ∎

**Corollary 2.2 (every number field).** For every number field K there are m and F_K ∈ ℤ[X, W_1, …, W_m] such that, for every subring R ⊆ K and every x ∈ R,

  x ∈ ℤ ⇔ ∃ w ∈ R^m F_K(x, w) = 0,

with integer witnesses for integer x. If ℤ has a definition in K with c witnesses (coefficients in K allowed), one can take m = c·d + 1.

*Proof.* By (★), ℤ = {x ∈ K : ∃ y ∈ K^c f_1(x, y) = ⋯ = f_t(x, y) = 0} with f_i ∈ K[x, y]. Fix a ℚ-basis ω_1, …, ω_d of K and a common denominator γ ∈ ℤ_{>0} of the coefficients of the f_i in this basis. Substituting y_j = Σ_r ω_r U_{jr} gives identities

  γ f_i(x, (Σ_r ω_r U_{jr})_j) = Σ_r ω_r g_{ir}(x, U),  g_{ir} ∈ ℤ[x, U].

If x ∈ ℤ, the basis coordinates U ∈ ℚ^{cd} of a witness y make every g_{ir}(x, U) a rational number, and Σ_r ω_r g_{ir} = 0 forces each g_{ir}(x, U) = 0. Conversely, a solution (x, U) ∈ K^{1+cd} of all g_{ir} = 0 gives a solution y of the original system, so x ∈ ℤ. This direction does not use linear independence over K. Combining the g_{ir} by Lemma 1.3 gives a definition G of ℤ in K of width 1 + cd with rational witnesses. Theorem 2.1 adds one variable s. ∎

For K with a real place, Bhargava–Burungale (2612.08971, Proposition 4.3) prove the same statement in degree 4. Their non-vanishing device q = 1 + t_1² + ⋯ + t_24² uses an ordering of K and costs 24 variables. Γ(s) needs no real place and costs one variable. Lemma 1.3 replaces the sum of squares that combines equations, so the degree of F_K is bounded but not 4 in general.

## 3. One reduction for all subrings

**Theorem 3.1.** Let K be a number field and let A ⊆ ℕ be r.e. There is a computable map a ↦ H_a ∈ ℤ[u_1, …, u_N] such that, for every subring R ⊆ K,

  a ∈ A ⇔ H_a has a zero in R^N.

The degree of H_a does not depend on a. Here N can be taken as follows:

(a) N = w_5 + 1 if ℤ⁵ has a definition of width w_5 with rational witnesses in K;
(b) N = w_4 + 3 if moreover K has a real place, where w_4 is the width for ℤ⁴;
(c) N = 5(c·d + 1) + 1 for every K, with c as in Corollary 2.2.

*Proof.* (a) Let Ĝ_5 be the polynomial of Theorem 2.1 for the width-w_5 definition. Put H_a = S(Ĝ_5(X, A, s), Q_A(a, X)), with S from Lemma 1.3 and Q_A from [SX]. The unknowns are X ∈ R⁵, A ∈ R^{w_5−5} and s, which is w_5 + 1 in all. If a ∈ A, [SX] gives X ∈ ℤ⁵ with Q_A(a, X) = 0, and Theorem 2.1 gives integer (A, s). Conversely, a zero in R^N gives Ĝ_5 = 0, hence X ∈ ℤ⁵ by Theorem 2.1, and Q_A(a, X) = 0, hence a ∈ A.

(b) Fix a real embedding of K. With φ(r) = (r_1² + r_2² + r_3² − 1)/4, the three-square gadget of HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns (Lemma 2.1 there) applies verbatim in R ⊆ K. Every z ∈ ℕ is φ(r) for some r ∈ ℤ³, by Legendre. If r ∈ R³ and φ(r) ∈ ℤ, then φ(r) ≥ −1/4 in the ordering, so φ(r) ∈ ℕ. Run the proof of Theorem 3.1(b) there with Ĝ_4 in place of G_4, clearing the denominators of φ by 4^e. The unknowns are x_1, x_2, x_3, r_1, r_2, r_3, the w_4 − 4 witnesses and s, which is w_4 + 3 in all.

(c) Five independent copies of the width-(cd + 1) definition from the proof of Corollary 2.2 give a definition of ℤ⁵ of width 5(cd + 1) with rational witnesses. Apply (a).

Computability: Ĝ and Γ are fixed and P_A, Q_A are effective, so a ↦ H_a is computable. It suffices that the fixed polynomials exist; no algorithm has to find them. ∎

**Corollary 3.2.** For every number field K and every subring R ⊆ K:

1. H10(R) is Σ⁰₁-hard under one many-one reduction from the halting set. The reduction is the same for all R ⊆ K and does not depend on R.
2. If R is a c.e. subset of K (for example O_K, any ring of S-integers O_{K,S} with S c.e., or K), then HTP_N(R) is Σ⁰₁-complete for the N of Theorem 3.1. By Myhill's theorem it is computably isomorphic to the halting set.
3. This includes rings O_{K,S} with S infinite and of density one, and every non-noetherian subring of K.

*Proof.* Take A = halting set in Theorem 3.1. HTP_N(R) is c.e. when R is c.e. Adding a dummy unknown is a 1-reduction HTP_N → HTP_{N+1}. ∎

**Remark 3.3 (the scope is sharp in the algebraic direction).** "Contained in a number field" cannot be weakened to "algebraic". The ring ℤ̄ of all algebraic integers has decidable H10 (Rumely 1986), and so does ℚ̄. So a subring-uniform reduction exists below each number field and fails for the algebraic closure. Theorem 3.1 says nothing about subrings of infinite algebraic extensions such as ℚ^ab or ℤ^tr.

## 4. Explicit counts

**Corollary 4.1.** Let K be a number field with an elliptic curve E/ℚ such that 0 < rank E(ℚ) = rank E(K), and keep the retained inputs of [BK]. Then for every subring R ⊆ K:

| K | ℤ in R, width | HTP_N(R) Σ⁰₁-hard (complete for c.e. R) at N = |
|---|---|---|
| formally real | 55 | 15·4 + 39 + 3 = **102** |
| not formally real | 55 | 15·5 + 39 + 1 = **115** |
| no quadratic subfield, formally real | 49 | 96 |
| no quadratic subfield, not formally real | 49 | 109 |

By [RS] the hypothesis holds for every quadratic field. So every real quadratic field has 102 and every imaginary quadratic field has 115, for all subrings simultaneously, including O_K and K itself.

*Proof.* [BK] gives widths 15k + 39 and 15k + 33 with rational witnesses. abc over K holds by Alpöge et al. (confirmed). Apply Theorem 2.1 with k = 1 (width + 1) and Theorem 3.1(a), (b). ∎

For R = K the corresponding field-only counts 101 and 114 come from HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns (Corollary 7.1). They were stated there under abc over K, and abc over K is now a theorem. The subring-uniform version costs one more unknown, the variable s.

**Corollary 4.2 (field counts now unconditional in our convention).** With abc over every number field confirmed, the rows of Corollary 7.1 of HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns hold with the premises stated there apart from abc:

| K | HTP_N(K) Σ⁰₁-complete at N = |
|---|---|
| ℚ | 22 (retained inputs of the 3k + 8 selector) |
| real cyclotomic cubics of conductor 7 and 9 | 22 |
| ℚ(i) | 54 |
| real quadratic | 101 |
| imaginary quadratic | 114 |

*Proof.* That corollary assumed abc over K plus rank premises. The rank premises are proved for these fields: there for the cubic and Gaussian rows, and by [RS] for the quadratic rows. abc over K is statement 5 of Alpöge et al. For ℚ, statement 4 gives explicit abc. ∎

## 5. What this does not settle

1. **A count independent of K.** In Corollary 2.2 the count c·d + 1 grows with d through the basis expansion, and c itself comes from (★) without a value. The [BK] rows are independent of d but need a rank-stable E/ℚ, known here only for quadratic fields and the listed cubic and Gaussian cases. Whether a single N makes HTP_N(K) undecidable for every number field is open. By Remark 4.4 of 2612.08971, no single formula can work for all K, but that argument says nothing about the number of unknowns.
2. **Degree 4 without a real place.** For totally imaginary K, Lemma 1.3 raises the degree. Is there a degree-4 subring-uniform definition of ℤ for K = ℚ(i)?
3. **Exact degrees for non-c.e. subrings.** For subrings of ℚ, HTP(ℤ[S⁻¹]) ≡ K_{S°} (repository package DiophantineSetsOverSubringsOfQ). Theorem 3.1 gives the uniform lower bound for every subring of K. The analogue of the enumeration-degree classification for O_{K,S} is open.

## References

- L. Alpöge et al., the 41 statements (Dec 2026, confirmed); statements 4–6 (abc over ℚ and over number fields).
- M. Bhargava, A. Burungale, arXiv 2611.16130 and arXiv 2612.08971 (Theorem B, Corollary 1.4, Proposition 4.3, Remark 4.4, footnote 3).
- P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (ℤ Diophantine in O_K).
- H. Pasten, X. Vidaux, arXiv 2611.24748.
- Z.-W. Sun, J. Xie, arXiv 2612.00568; Z.-W. Sun, Sci. China Math. 2021 (eleven unknowns over ℤ).
- J. Brox et al., ℤℚ Diophantine Project, number-field rows.
- R. Rumely, *Arithmetic over the ring of all algebraic integers*, J. reine angew. Math. 1986.
- J. Myhill (isomorphism theorem).
