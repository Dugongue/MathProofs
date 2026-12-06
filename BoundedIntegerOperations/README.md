# A fixed number of integer operations, and a fixed polynomial whose zeros count #P

> **Status.** Informal written proofs, self-checked, for review. Not formalized. The novelty search was light.

"Given Yu" means: uses the packing theorem (Theorem 3.1) of J. Yu, *A fixed Diophantine verifier for native binary bitwise inclusion*, hexagon 2612.00279. Its text was read; its Lean development was not replayed.

Notation: N = {0,1,2,…}; |x| is the binary length, |0| = 0; u∸v = max(u−v,0); ⌊u/0⌋ = 0; x#y = 2^{|x||y|} (the smash function of bounded arithmetic); u mod v = u − v⌊u/v⌋.

## 1. Results

**Theorem 1 (unconditional, non-uniform).** A family f_n : {0,…,2^n−1} → N with n^{O(1)}-bit values is in non-uniform TC⁰ if and only if there are a constant k and, for each n, a straight-line program of k operations +, −, ×, ⌊/⌋ computing f_n, in which the constants (chosen for each n) and all intermediate results have n^{O(1)} bits. A threshold circuit of depth d, with polynomially bounded integer weights, whose inputs are the indicators [x ≡ r mod q], costs at most 14(d+1)+8 operations.

So one layer of polynomially many threshold gates is 14 integer operations. Up to constant factors, threshold depth is the number of integer operations.

**Theorem 2 (given Yu).** The functions composed from

 x + y, x ∸ y, ⌊x/y⌋, x # y

are exactly the functions in uniform TC⁰ (FO with majority).

No constants, multiplication or bit operations are needed, and no size condition: compositions of these four functions have polynomial length automatically. Volkov's bases (thesis 2009, arXiv 1611.04843, abstract read) are {x+y, x∸y, x∧y, ⌊x/y⌋, 2^{⌊log x⌋²}} and the same with x^{⌊log y⌋}. Both contain the bitwise AND x∧y; Theorem 2 says that it is superfluous.

**Theorem 3 (given Yu).** For every function h in #P there is one integer polynomial F with

 h(x) = the number of w ∈ N^s with F(x,w) = 0, for every x ∈ N.

This counts all zeros in N^s. All of them have |x|^{O(1)} bits. F may be taken of degree 4.

Conversely, the number of zeros of at most q(|x|) bits is a #P function of x. So #P is exactly the class of functions counting the zeros of fixed polynomials whose zeros are all short. Consequences, each immediate:

- There is one fixed polynomial F with exactly per(A) zeros in N^s for every 0/1 matrix A (coded as an integer). No composition of +, ∸, ×, ⌊/⌋, # computes per(A): the functions so obtained are in uniform TC⁰, and the permanent is not (Allender 1999). **This lower bound is unconditional.** In particular every arithmetic term for the 0/1 permanent in +, ∸, ×, ⌊/⌋, x^y (such terms exist, the permanent being Kalmár elementary) has intermediate values of more than polynomially many bits.
- UP is the class of sets {x : F(x,·) has a zero} with F having at most one zero, a short one, for each x. ⊕P is the parity of the number of short zeros. By Toda's theorem PH is decidable in polynomial time with one question: how many zeros has this one fixed quartic at x?
- By Valiant–Vazirani: if for every F with all zeros short the unique zero could be found in polynomial time whenever there is exactly one, then NP = RP.

**Theorem 4 (unconditional).** The relation y = 2^e has a Diophantine representation over N with *exactly one* witness for each (e, 2^e), none otherwise, and the witness has (log y)^{O(1)} bits.

Existence of single-fold representations (without length bounds) is due to OpenAI (preprint of September 24, 2026), with a simpler proof by Cantone and Omodeo (arXiv 2611.38234, abstract and introduction read); both use heights on rank-one elliptic curves. The point of Theorem 4 is the length. It combines the uniqueness with Yu's power graph (his Appendix A), which is short but not single-fold.

## 2. One threshold layer in fourteen operations

Let p₁ < … < p_K be primes, d_k = p_k^e, D = ∏d_k. An integer N ≥ 0 *codes* the vector c ∈ {0,…,C}^K if N ≡ c_k mod d_k for all k.

**Lemma 5 (weighted readout; after Yu, Lemma 2.1).** Let a_k ≥ 0 be integers, m > C·Σa_k, and d_k > mCK for all k. Put J = Σ_k ⌊a_k d_k/m⌋·D/d_k. If N codes c, then Σ_k a_k c_k = ⌈m·(NJ mod D)/D⌉.

*Proof.* NJ ≡ R := Σ c_k⌊a_kd_k/m⌋D/d_k mod D, and 0 ≤ R ≤ D·Σa_kc_k/m < D. So R = NJ mod D. Now mR/D = Σ a_kc_k − Σ c_k m θ_k/d_k with 0 ≤ θ_k < 1, and the last sum lies in [0,1). ∎

**Lemma 6 (evaluation).** Let Γ(X) = Σ_{i≤Δ} γ_i X^i, 0 ≤ γ_i < g, and Y > (Δ+1)·g·B^Δ + 2B^{Δ+1} + B, B ≥ 1. With the constant G = Σγ_iY^i, for every 0 ≤ X ≤ B,

 Γ(X) = ⌊ G·⌊Y^{Δ+1}/(Y−X)⌋ / Y^Δ ⌋ mod Y.

*Proof.* Y^{Δ+1} = (Y−X)·Σ_j X^jY^{Δ−j} + X^{Δ+1} and 0 ≤ X^{Δ+1} < Y−X. So the inner quotient is Σ_j X^jY^{Δ−j}. In its product with G every coefficient of a power of Y is less than Y, so these are the base-Y digits. The digit at Y^Δ is Σγ_iX^i. ∎

The point: one division replaces all the powers of X.

**A layer.** Let c ∈ {0,1}^K be the values of one layer and c'_l = [Σ_k A_{lk}c_k ≥ θ], 1 ≤ l ≤ K', the next. We assume A_{lk} ∈ N, one θ for all gates, Σ_kA_{lk} ≤ C with C polynomial. This is no restriction: keep with each gate its complement, which is again a threshold gate, and a constant-one gate. Replace a term −w·c by w·(1−c) − w. Then give the constant-one gate an extra weight to make all thresholds equal.

Let D' = ∏d'_l be the modulus of the next layer, all its primes larger than C. Let 0 ≤ ε_l < D' be ≡ 1 mod d'_l and ≡ 0 mod the other d'. Put a_k = Σ_l A_{lk}ε_l. If N codes c (with suitable D, m), Lemma 5 gives N' = Σ a_kc_k = Σ_l ε_l·(Σ_kA_{lk}c_k), which codes the vector of *weighted sums*. Let

 Γ₀(X) = Σ_{θ≤r≤C} ∏_{s≤C, s≠r} (X−s)/(r−s).

Its denominators are products of primes ≤ C, hence invertible modulo D'. Let Γ have coefficients in [0,D') congruent to those of Γ₀. Then Γ(N') codes c'. By Lemmas 5 and 6 the layer is

 u = NJ mod D; N' = ⌊(mu + D − 1)/D⌋; N'' = ⌊G·⌊Y^{C+1}/(Y−N')⌋/Y^C⌋ mod Y.

This is 4 + 3 + 7 = 14 operations with constants J, D, m, D−1, G, Y^{C+1}, Y, Y^C.

*Sizes.* The moduli are chosen from the last layer backwards. The weights of a layer are about as long as the next modulus D', so log d_k ≥ log m + O(log n) and log D is at most n^{O(1)}·(log D' + 1). For constant depth this is n^{O(1)}. Y has about C·log N' + log D' bits.

**The input.** Let x < 2^n, and let Q be a set of primes q ≤ n^{O(1)} with product > 2^n. The bits of x are TC⁰ functions of the indicators [x ≡ r mod q] (Beame–Cook–Hoover; uniformly, Hesse–Allender–Barrington). So we may take as layer 0 these indicators and the constant 1. With ε_{q,r}, ε_* for the corresponding idempotents, we need N = ε_* + Σ_q ε_{q, x mod q}. Choose m > Σε_{q,r} and f with q^f > m|Q| for all q; E = ∏q^f.

*Claim.* (1−(x−r)^{(q−1)f})^f ≡ [x ≡ r mod q] mod q^f. If q | x−r, the power is divisible by q^f. Otherwise it is ≡ 1 mod q, so the outer base is divisible by q. ✓

Let Ψ have coefficients in [0,E) and be congruent mod E to

 Σ_q (E/q^f)·Σ_{r<q} ⌊q^fε_{q,r}/m⌋·(1−(X−r)^{(q−1)f})^f.

Then Ψ(x) mod E = Σ_q (E/q^f)·⌊q^f ε_{q,x mod q}/m⌋ (the sum is < E). As in Lemma 5, N = ε_* + ⌈m(Ψ(x) mod E)/E⌉. By Lemma 6 this is at most 14 operations, plus one.

**The output** is Σ_j 2^j c_j, by Lemma 5: 7 operations.

*Proof of Theorem 1.* The above gives "only if" (a signed or shifted output changes nothing). "If": sum, product and integer division of n^{O(1)}-bit integers are in TC⁰, and a constant number of them are composed. ∎

## 3. Uniform version: proof of Theorem 2

The four functions are in uniform TC⁰ (division: Hesse–Allender–Barrington), which is closed under composition. For the converse we proceed in three steps. Let T be the set of all compositions.

**3.1 Powers of two and products.** 0 = x∸x and 1 = 0#0 are in T. Let n = |x₁+…+x_r| + 2, where the x_i are the inputs. From 2^a, 2^b with a,b ≥ 1 we get 2^{a+1} = 2^a#1, 2^{a−1} = ⌊2^a/(1+1)⌋, 2^{ab} = 2^{a−1}#2^{b−1}, 2^{a−b} (a ≥ b) as a quotient, and 2^{a+b} since a+b = (a+1)(b+1) − ab − 1. So 2^{p(n)} ∈ T for every polynomial p with coefficients in N. Let Z be such a power of two exceeding 4(x+y)^4 + 4. Then

 xZ = ⌊Z⁵/(Z²∸x)⌋ ∸ Z³, x² = ⌊Z³/(Z∸x)⌋ ∸ Z² ∸ xZ, xy = ⌊((x+y)² ∸ x² ∸ y²)/2⌋.

Indeed Z⁵ = (Z²−x)(Z³+xZ) + x²Z and Z³ = (Z−x)(Z²+xZ+x²) + x³, and the remainders are small enough. So multiplication is in T, hence remainders. By the division in Lemma 6, with G = 1·Y⁰ replaced by the lowest digit, X^{p(n)} = ⌊Y^{p(n)+1}/(Y−X)⌋ mod Y for Y = 2^{q(n)}, q a large polynomial. Finally n = ⌊((1+Z)^n mod Z²)/Z⌋ is in T, for Z = 2^n. Tests and case distinctions are available through 1∸x. Integers and rationals are handled as differences and fractions.

**3.2 Packing.** Yu's Theorem 3.1: for a fixed FO+majority formula φ(j) over [U] (with order, addition, multiplication) the integer Σ_{j<U}2^j[φ(j)] is obtained from U by a fixed number of rational operations, roundings, remainders and powers with polynomially long results. We use it with U = n^c. *All exponents in his evaluation may be taken to be fixed polynomials in U.* We list them: the parameters B = U, J, M, M⁴ are polynomials in U. In h₀ and d(q) the binary length of M can be replaced by a polynomial upper bound (the estimates only need these numbers to be large enough), and d(q) = 2k−1 with k polynomial. M/J is a polynomial. The norm exponents G_E are given by recurrences in which max can be replaced by +. In the extraction lemma one may take b = mG. So by 3.1 the packed word is in T.

**3.3 Conclusion.** Let f be in uniform TC⁰. It is computed by threshold circuits of constant depth whose weights A_{lk} are FO-definable from n in unary (Barrington–Immerman–Straubing). The construction of Section 2 uses a fixed number of integer constants depending on n. The bits of each are uniform TC⁰ functions of n in unary: they are obtained by a constant number of iterated sums, iterated products (of polynomials too, by Kronecker substitution) and divisions, with primes of O(log n) bits. Inverses: if ab ≡ 1 mod p (b found by search), then b·Σ_{i<e}(1−ab)^i is the inverse of a mod p^e. By 3.2 these constants are in T. Section 2 now gives f ∈ T. Several inputs x_i are treated like one, each with its own input step. ∎

## 4. Short single-fold powers of two: proof of Theorem 4

A *wire* is an unknown determined by the previous unknowns. Over N the following systems have exactly one solution in the unknowns other than u, v:

- inequality u ≤ v: v = u + s;
- z = u∸v: u + s = v + z, sz = 0; hence also max and absolute values;
- z = ⌊u/v⌋, including v = 0: δ = 1∸v, u = zv + r, r + 1 + s = v + δ(u+1), δz = 0;
- gcd(u,v) = 1, v ≥ 1: αv = 1 + βu, β + 1 + s = v (β is an inverse of −u mod v in [0,v), so unique);
- congruence X ≡ X' mod m: X + q₁m = X' + q₂m, q₁q₂ = 0.

So a rational number has a unique code (sign, reduced fraction).

**4.1 A function of intermediate growth.** Let E: y²+y = x³−x, P = (0,0). E(Q) is infinite cyclic, generated by P (curve 37a1). Let h(Q) = log₂H(Q), H the height of the x-coordinate, h(O) = 0. From x(2Q) = F/G, F = x⁴+2x²−2x+1, G = 4x³−4x+1 (homogenized) one has H⁴/2 ≤ F, max(|F|,|G|) ≤ 9H⁴, gcd | 37 (Yu, Lemma A.2; checked: (64−48X²)F + (12X³+20X−27)G = 37). So |h(2Q) − 4h(Q)| < 6.3 and |h(jP) − λj²| < 2.1 for all j. As x(16P) = 480106/4225 has h between 18.8 and 18.9, μ = 256λ satisfies 16.7 < μ < 21.

Put a_j = h(16jP). Then |a_j − μj²| < 2.1, so a_{j+1} − 2a_j + a_{j−1} > 2·16.7 − 8.4 > 0: the differences ρ_j = a_{j+1} − a_j **strictly** increase, from −∞ to ∞. Hence for each V there is *exactly one* j with ρ_{j−1} < log₂V ≤ ρ_j. Put Φ(V) = H(16jP). For L = log₂V ≥ 1024 the inequalities give |j − L/(2μ)| < 1, so j > 1 and

 L²/100 ≤ log₂Φ(V) ≤ L²/60.

(The multiple 16 is what makes the window hit one point; with P itself the bounded error in the height could allow several.)

*Diophantine form.* Unknown: the codes of the coordinates of R, 2R, 4R, 8R, S = 16R, S ± 16P, with x(S) ≠ x(16P), and the equations of E and of the addition law, cleared of denominators; the conditions V·H(S) ≤ H(S+16P), H(S) < V·H(S−16P). There are no rational points of order 2, so doubling formulas never degenerate. By E(Q) = ⟨P⟩, R = jP with j ≠ 0, and the window fixes j. There is no torsion, so R is unique. All coordinates have O(L²) bits.

**4.2 Powers.** Given e, y. Put T = e + y + 2^{1024}, L = log₂T, H = Φ(Φ(Φ(T))). Then log₂H lies between L⁸/10^{14} and L⁸. Since 1024⁵ > 2·10^{14}, and L⁸ < 2^L,

 2L³ ≤ log₂H < T.

With coefficient c ≥ 4 the pairs 0 ≤ s < t with s² − cst + t² = 1 are the pairs (U_j, U_{j+1}), U₀ = 0, U₁ = 1, U_{j+2} = cU_{j+1} − U_j. One has U_j ≡ j mod c−2, U_j ≥ j, (c−1)^j ≤ U_{j+1} ≤ c^j. Following Yu, require:

1. (s₀,t₀) is such a pair for c = T+5, s₀ ≡ e mod c−2, **t₀ ≤ H**;
2. A = t₀ + T + 10, m = 2A − 5; (s,t) is such a pair for A, s ≡ e mod A−2, y ≡ t + (2−A)s mod m, t ≤ H.

*Soundness and uniqueness.* The index of (s₀,t₀) is ≡ e mod T+3 and e < T+3. If it is not e, it is ≥ T+3, so log₂t₀ ≥ T > log₂H, a contradiction. So the index is e, and t₀ ≥ 2^e. In the same way, if the index of (s,t) is not e, it is ≥ A−2 > T, a contradiction. So all four numbers are determined by e and y. The sequence U_{j+1} + (2−A)U_j begins 1, 2 and satisfies the recurrence, as does 2^j mod m, because 4 ≡ 2A − 1. So y ≡ 2^e mod m, with y, 2^e < m; y = 2^e.

*Completeness.* Let y = 2^e, so e ≤ L. Then log₂t₀ ≤ L(L+1), log₂A ≤ L²+L+2, log₂t ≤ L³+L²+2L < 2L³ ≤ log₂H. All unknowns have O(L⁸) bits. ∎

The change from Yu's graph is the bound t₀ ≤ H (without it, t₀ is bounded only through t, and not at all if e = 0), the one-point window, and unknowns in N with uniquely determined slacks instead of sums of four squares.

## 5. Proof of Theorem 3

Let h(x) = #{v : |v| = p(|x|), (x,v) ∈ A}, A ∈ P. Extending v by the computation of a fixed machine for A, which is unique, we may assume A ∈ uniform TC⁰. Counting integers v with a leading 1 as sentinel, h(x) = #{v ∈ N : τ(x,v) = 1}, where τ ∈ {0,1} is in uniform TC⁰ and also checks |v| = p'(|x|). By Theorem 2, τ is a fixed composition of +, ∸, ⌊/⌋, #.

F expresses: unknown v; one unknown for each of the fixed number of gates; the last one is 1. The gates +, ∸, ⌊/⌋ have single-fold systems by Section 4. For z = u#u': the length ℓ = |u| is determined by 2^ℓ ≤ 2u+1 < 2^{ℓ+1} (also for u = 0). So we need the unknowns ℓ, ℓ', and the powers 2^ℓ, 2^{ℓ'}, 2^{ℓℓ'} by Theorem 4. For given (x,v) there is exactly one solution if τ(x,v) = 1 and none otherwise. So the number of zeros is h(x). All gates have polynomially long values in |x|+|v|, and |v| is fixed by x on zeros, so every zero is short. Introducing an unknown for each product makes all equations quadratic, without changing the number of solutions; the sum of squares has degree 4. ∎

Without Yu's theorem, the single-fold theorem alone gives every #P function (indeed every computable function) as a number of zeros, but with no control of their length. The content of Theorem 3 is that the zeros are short, so that the correspondence with #P is an equality.

## ESTABLISHED

- PROVED: Theorem 1; Theorem 4 (given the group E(Q) of 37a1); the lower bound for the permanent (given Allender 1999, Hesse–Allender–Barrington).
- PROVED GIVEN YU: Theorems 2 and 3.

Novelty: web searches on substitution bases for TC⁰, on arithmetic terms, and on #P and zeros of a fixed polynomial did not turn up Theorems 1–3. Mazzanti's papers on substitution bases (2012, 2015, 2020) could not be obtained in full; they should be checked for a basis without bitwise AND. No claim for the non-uniform Theorem 1 beyond this.

## KILLED

- "Finite-fold exponentiation is a consequence of Yu's Appendix A": true (in Yu's graph the case e = 0 has to be treated separately), but the single-fold theorem was already proved by OpenAI in September 2026.
- A lower bound for O(1) operations +, −, ×, ⌊/⌋ without powers: false idea, since one division by Y−X produces all powers of X.
- Trade-off "tensor rank over Z versus bit length": a fixed polynomial is a fixed bilinear system, so constant rank is immediate from NP = D. Nothing more was found.
- τ-conjecture with division allowed: fails at once. For example ∏_{i<n}(X−i), for |X| ≤ 2^n, is a bounded number of operations (Lemma 6 applies to any polynomial with short coefficients). This says nothing about the division-free conjecture.
- VNP as sum over zeros: a monomial in a growing number of variables has no place in a fixed polynomial; what remains is Theorem 3.

## SURVIVES (open)

- NP ⊄ O(1) integer operations with advice: by Theorem 1 this is the open question whether NP ⊄ non-uniform TC⁰.
- Programs where division is only by constants: O(log n) operations suffice for TC⁰. Is a bounded number insufficient?
- Theorem 3 over Z instead of N. Sums of four squares destroy the count.

## NEXT

- A proof of Theorem 2 that avoids the general packing theorem. Only a fixed list of constants is needed.
- The least number of functions in a basis for uniform TC⁰.

## Weakest steps

1. 3.2: that every exponent in Yu's evaluation can be made a polynomial in U. Checked against the text, not rewritten in full.
2. 3.3: that the constants of Section 2 are uniform TC⁰ in n. Routine, listed but not written as formulas.
3. Theorem 1's constant 14 assumes the normalization of layers described there; passing from bits of x to residues costs a constant number of further layers.
