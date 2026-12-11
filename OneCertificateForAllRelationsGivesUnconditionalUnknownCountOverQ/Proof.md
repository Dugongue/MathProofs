# One certificate for all relations: an unknown count for H10(ℚ) resting only on Bhargava–Burungale

## 0. Conventions and inputs

We follow Bhargava–Burungale [BB] (arXiv:2611.16130v2) throughout, with their notation.

- F = ℚ(√13), d = (1+√13)/2, E : y² = x³ − d²x over F, O the identity. Γ = 2E(F) is infinite cyclic with generator P₀ ([BB, Lemma 4.1]); E(F)_tors = E[2].
- σ is the nontrivial automorphism of F, L = F(i), σ extended by σ(i) = i. [i](x, y) = (−x, iy). E^σ is the conjugate curve.
- G(X) = (X²−1)(X²−9)(X²−25). For β ∈ ℚ with G(β) ≠ 0, R = R_β = 14G(β), H_R(X) = R/(R+X²). M(β) is the product of the primes p > 25 at which G(β) has positive odd valuation.
- z = −x/y, ρ = 1/x. For an integer e ≥ 24, f_e(Z) is the formal logarithm of dz/√(1+4d²z⁴) truncated at degree e (only degrees 4r+1 occur; [BB, (5.2)] is the case e = 24).
- Points of E over a field are written in affine coordinates; a point of E(F) costs 4 rational unknowns, a point of E(L) costs 8.

Inputs used as black boxes:

- [BB, Lemma 2.2] (square denominators), [BB, Proposition 3.1] (h(β) ≤ H·M(β)²⁴ for G(β) ≠ 0, some constant H ≥ 1), [BB, Lemmas 4.1, 4.2], and the arguments of [BB, Lemmas 5.2, 5.4, 5.6], which we re-run with more points. These rest on Tian–Yuan–Zhang, Gross–Zagier, Kolyvagin, von Känel–Kret and Green–Tao, as in [BB]. Proved in [BB].
- A universal Diophantine representation over ℤ with f integer unknowns: a fixed non-recursive c.e. set A ⊆ ℕ and Q ∈ ℤ[a, n₁, …, n_f] with a ∈ A ⇔ ∃n ∈ ℤ^f Q(a, n) = 0. f = 11 is proved in Z.-W. Sun, Sci. China Math. 64 (2021) [S21]; f = 9 in Sun arXiv:2609.01594 [S9] (preprint); f = 5 in Sun–Xie, Hexagon 2612.00568 [SX] (named input, not audited).

## 1. Statements

**Theorem 1 (multi-relation certificate).** Fix f ≥ 1 and Φ ∈ ℤ[a, k₁, …, k_f] of total degree δ ≥ 1. There are an integer m₀ ≥ 1 (depending on Φ only through δ and its coefficients, not on a) and, for each a ∈ ℤ, a polynomial system S_a over ℚ, computable from (a, m₀), in

  ν(f) = 4f + 2 + (2f+3)(48f + 51)

rational unknowns, such that S_a has a rational solution if and only if Φ(a, k) = 0 for some k ∈ (ℤ∖{0})^f.

The count does not depend on δ, on the number of monomials of Φ, or on the number of multiplications needed to evaluate Φ.

**Corollary 2.** HTP_ν(ℚ), rational solvability of one polynomial equation with integer coefficients in ν unknowns, is undecidable for

- ν = 14521 (using [S21], published),
- ν = 10181 (using [S9]),
- ν = 3805 (using [SX]).

The only arithmetic input beyond these representations over ℤ is [BB]. In particular nothing in the proof uses the pointwise 2-converse of OpenAI's preprint.

## 2. Reduction to nonzero indices

Lemma 2.1. Let Φ₀ ∈ ℤ[a, n₁, …, n_f] and put Φ(a, k) = ∏_{ε ∈ {±1}^f} Φ₀(a, k₁+ε₁, …, k_f+ε_f). Then for each a,
∃n ∈ ℤ^f Φ₀(a, n) = 0 ⇔ ∃k ∈ (ℤ∖{0})^f Φ(a, k) = 0.

Proof. (⇐) If Φ(a, k) = 0, some factor vanishes, and n = k + ε is a zero of Φ₀. (⇒) Given n, put ε_j = 1, k_j = n_j − 1 if n_j ≠ 1, and ε_j = −1, k_j = 2 if n_j = 1. Then k_j ≠ 0 and k + ε = n. ∎

So Corollary 2 follows from Theorem 1 applied to Φ built from the polynomial Q of [S21], [S9] or [SX]: ν(11) = 46 + 25·579 = 14521, ν(9) = 38 + 21·483 = 10181, ν(5) = 22 + 13·291 = 3805. The map a ↦ S_a is computable for the fixed m₀ (which exists; its value is not needed for undecidability). Hence a decision procedure for HTP_ν(ℚ) would decide A.

## 3. Base points

An index vector k ∈ (ℤ∖{0})^f is carried by points R₁, …, R_f ∈ E(F) with y(R_j) ≠ 0 (4f unknowns), through P_j = [2]R_j ∈ Γ∖{O}. Write P_j = k_jP₀. The doubling formula is valid exactly when y(R_j) ≠ 0, and every k_j ≠ 0 occurs (choose R_j with [2]R_j = k_jP₀, which exists as Γ = 2E(F); it is not 2-torsion because k_j ≠ 0). Put P₀ as a constant point with index k₀ = 1.

## 4. The certificate at one rational number β

**Definition 4.1.** Fix e = 12·max(2, δ). For β ∈ ℚ and the points P₁, …, P_f, say C(P; β) holds if G(β) ≠ 0 and there exist six tuples (U₀^{(κ)}, …, U_f^{(κ)}), κ = 1, …, 6, of affine points of E(L), and s', t', z' ∈ ℚ, such that, with V_j = P_j − U_j (affine, j = 0, …, f) and

  B_j = f_e(z(U_j))/f_e(z(U₀)),  C_j = f_e(z(V_j^σ))/f_e(z(V₀^σ))  (1 ≤ j ≤ f),

  W_κ = ∏_{j=0}^{f} H_R(ρ(U_j)) H_R(ρ(V_j^σ)) · ∏_{j=1}^{f} H_R((B_j − C_j)/R^{e−1}) · H_R(Φ(a, B₁, …, B_f)/R^{e−1}),

  w₀ = 1 − N_{L/ℚ} ∏_{κ=1}^{6}(1 − W_κ),  c = 2R/(R + w₀²)²,

we have (1 − c)(s'⁴ − c²)(t'⁴ − c²) = z'², and every quotient above is defined.

This is [BB, Definition 5.3] with three changes: the triples become (f+1)-tuples; the single test B₁² ≡ B₂ becomes the single test Φ(a, B) ≡ 0; and the auxiliary points range over all of E(L) instead of Γ + [i]Γ. The variable c of [BB] is eliminated by its defining equation.

**Lemma 4.2 (index structure).** For every U ∈ E(L), [4]U ∈ Γ + [i]Γ = ℤ[i]P₀.

Proof. Let τ generate Gal(L/F), τ(i) = −i. A = U + τU ∈ E(F). W = U − τU satisfies τW = −W. Since τ([i]Q) = [−i]τQ, τ([i]W) = [−i](−W) = [i]W, so A' = [i]W ∈ E(F). Thus [2]U = A + W = A + [−i]A', and [4]U = [2]A + [−i][2]A' ∈ Γ + [i]Γ. ∎

**Lemma 4.3 (local test).** Let p > max(25, e+1), and let 𝔭 | p be a place of L. Suppose that at 𝔭: v(ρ(U_j)) ≥ 1 and v(ρ(V_j^σ)) ≥ 1 for 0 ≤ j ≤ f; B_j ≡ C_j (mod 𝔭^e) for 1 ≤ j ≤ f; and Φ(a, B) ≡ 0 (mod 𝔭^e). Then p^e divides Φ(a, k).

Proof. This is the proof of [BB, Lemma 5.2], with two changes.

Truncation. For p > e+1, every omitted degree m ≥ e+1 satisfies m − 1 − v_p(m) ≥ e. If m < p, then v_p(m) = 0. If m ≥ p, then m − 1 − log_p m is increasing in m and equals p − 2 ≥ e at m = p. Hence f_e(z(Q))/log(z(Q)) ≡ 1 (mod 𝔭^e) for every nonzero Q in the formal group.

Indices. By Lemma 4.2 write [4]U_j = [α_j]P₀ and [4]V_j = [β_j]P₀ with α_j, β_j ∈ ℤ[i]. Then α_j + β_j = 4k_j and α₀ + β₀ = 4. The points U_j lie in the formal group at 𝔭, which is torsion-free (p odd, unramified) and stable under [i]. The point [α₀]U_j − [α_j]U₀ lies there and is killed by 4, so it is O. The logarithm carries [i] to multiplication by i, so α₀ log U_j = α_j log U₀, and the relative truncation error gives α₀B_j ≡ α_j (mod 𝔭^e). Similarly β₀C_j ≡ β_j on the conjugate side. Then

  4B_j = α₀B_j + β₀B_j ≡ α_j + β₀C_j ≡ α_j + β_j = 4k_j (mod 𝔭^e).

So B_j is 𝔭-integral and B_j ≡ k_j, since p is odd. Because Φ has integer coefficients, Φ(a, k) ≡ Φ(a, B) ≡ 0 (mod 𝔭^e), and v_𝔭 = v_p on ℤ. ∎

**Lemma 4.4 (combining).** If C(P; β) holds, then M_e(β)^e divides Φ(a, k), where M_e(β) is the product of the primes p > max(25, e+1) dividing M(β).

Proof. This is word for word the proof of [BB, Lemma 5.4]. At p | M_e(β), w = v_p(R) is odd and positive, and (5.7) of [BB] holds. If at every place above p each tuple violated one of the conditions of Lemma 4.3, every W_κ would be ≡ 0 (mod 𝔭^w). Then w₀ ≡ 0 to order w, v_p(c) = −w would be odd and negative, contradicting [BB, Lemma 2.2]. A failed congruence has v(difference/R^{e−1}) ≤ (e−1)(1−w) ≤ 0, and the extra H_R-factors behave exactly like those of [BB]. So some tuple satisfies Lemma 4.3 at some 𝔭 | p. ∎

**Lemma 4.5 (completeness at one shift).** Let Ξ ⊂ ℚ be finite. If Φ(a, k) = 0, there is s ∈ ℚ such that C(P; s+ξ) holds for every ξ ∈ Ξ.

Proof. Follow [BB, Lemma 5.6]. Green–Tao gives one progression of primes producing, at each shift ξ, six primes p₁, …, p₆ ≡ 17 (mod 312), all exceeding max(D₀, 25, e+1), at which R_{s+ξ} has valuation 1 and outside which (apart from 2 and 7) it has even valuation. For the κ-th tuple, take the place of L above p_κ and Frobenius π ∈ ℤ[i] as in [BB, Lemma 5.2], and put

  U_j = [(1−π)/2]P_j,  V_j = [(1+π)/2]P_j  (0 ≤ j ≤ f).

These are points of Γ + [i]Γ ⊂ E(L). They are affine, since P_j ≠ O and (1±π)/2 ≠ 0. U_j ≠ ±P_j since π ∉ {−1, 3}. They lie in the formal groups of E and E^σ at that place, exactly as in [BB]. Since U_j = [k_j]U₀, the exact log ratio is k_j, so B_j ≡ C_j ≡ k_j (mod 𝔭^e). Hence Φ(a, B) ≡ Φ(a, k) = 0 (mod 𝔭^e). Every H_R-argument has positive valuation at that place (for the last two families because e > e−1 = v(R^{e−1})). All H_R-values are integral at every place above p_κ because v(R) = 1 there. The rest of [BB, Lemma 5.6] (the 2- and 7-adic analysis of c, sqf(c) ≡ 7 mod 8, and [BB, Lemma 2.2]) depends only on R and the shape of w₀ and is unchanged. ∎

## 5. Heights and the choice of shifts

Put K = max(|a|+1, |k₁|, …, |k_f|) ≥ 1. Let Ξ consist of 0, the two rational coordinates of x(m₀P_j) = x_{j,0} + x_{j,1}√13 for 1 ≤ j ≤ f, and the two rational coordinates of x(m₀(|a|+1)P₀), a constant computable from a and m₀. So |Ξ| = 2f + 3.

**Lemma 5.1.** There is m₀, depending only on Φ, such that if C(P; s+ξ) holds for all ξ ∈ Ξ, then Φ(a, k) = 0.

Proof. Suppose Φ(a, k) ≠ 0. Then |Φ(a, k)| ≤ C_Φ K^δ, with C_Φ the sum of the absolute values of the coefficients. Let κ_e be the product of the primes in (25, e+1]. Then M(β) ≤ κ_e M_e(β). By Lemma 4.4, M_e(β)^e ≤ |Φ(a, k)|, so M_e(β)²⁴ ≤ |Φ(a, k)|^{24/e} ≤ C_Φ^{2/δ'} K^{2δ/δ'} ≤ C'K², where δ' = max(2, δ). [BB, Proposition 3.1] gives, for every β = s + ξ,

  h(β) ≤ H κ_e²⁴ C' K² =: H'K².

Subtracting the shift 0 gives h(ξ) ≤ 2H'K² + log 2 for each ξ ∈ Ξ. Hence h(x(m₀Q)) ≤ 4H'K² + c₁ for Q ∈ {P₁, …, P_f, (|a|+1)P₀}, with c₁ absolute. By [BB, (5.9)], h(x(m₀ nP₀)) = 2m₀²n²ĥ(P₀) + O_E(1) uniformly in m₀ and n. Choosing Q whose index has absolute value K gives

  2m₀²K²ĥ(P₀) ≤ 4H'K² + c₂.

With K ≥ 1 this fails once m₀² > (4H' + c₂)/(2ĥ(P₀)). That bound depends only on Φ (through C_Φ and δ), not on a. ∎

This replaces [BB, Lemma 5.5]. The constant shifts by (|a|+1)P₀ make m₀ independent of a. Without them, the coefficients of Φ(a, ·) would grow with a and m₀ would have to grow with a, through the unknown constant H.

## 6. Proof of Theorem 1 and the count

S_a asserts, in rational unknowns:

1. R₁, …, R_f ∈ E(F) with y(R_j) ≠ 0: **4f** unknowns.
2. One shift s: **1** unknown.
3. For each of the 2f+3 shifts ξ ∈ Ξ: six tuples of f+1 points of E(L), 6·(f+1)·8 = 48(f+1) unknowns, plus s', t', z' (c is eliminated). That is **48f + 51** per shift.
4. One unknown v with v·D = 1, where D is the product of all quantities required to be nonzero. These are y(R_j); the division-polynomial values ψ_{2m₀}(R_j) (so that x(m₀P_j) is defined; m₀P_j ≠ O); the denominators of the addition formulas for V_j = P_j − U_j; x(U_j), x(V_j^σ); f_e(z(U₀)), f_e(z(V₀^σ)); each R + X² in the H_R-factors; R + w₀²; and G(s+ξ). Total: **1**.

The coordinates of P_j, V_j, m₀P_j and the constants x(m₀(|a|+1)P₀) are rational functions of these unknowns. After clearing the (nonzero) denominators, every condition is a polynomial equation with integer coefficients. The equations over F and L are split into rational components in a fixed basis. A conjunction of rational equations is one equation (sum of squares). Total:

  ν(f) = 4f + 1 + (2f+3)(48f+51) + 1.

Soundness. A rational solution gives C(P; s+ξ) for all ξ ∈ Ξ, so Φ(a, k) = 0 by Lemma 5.1, with k_j ≠ 0 the indices of P_j.

Completeness. If Φ(a, k) = 0 with all k_j ≠ 0, take R_j as in §3 and s from Lemma 4.5 (applied to the finite set Ξ determined by the P_j). The witnesses of Lemma 4.5 make every listed quantity nonzero. ∎

## 7. Remarks

- Where the saving comes from. [BB, Proposition 5.1] certifies one squaring n₂ = n₁² at a time, with five shifts each. Lemma 4.3 shows that the local comparison B_j ≡ k_j (mod 𝔭^e) certifies every polynomial identity among the indices at once. The only price is the precision e, which scales with the degree, and one extra point per index in each tuple. So the count depends on the number f of index variables only, and is quadratic in f.
- Degree. The final polynomial has a degree that depends on m₀, hence on the constant H of [BB, Proposition 3.1], which is not evaluated. The theorem gives an explicit number of unknowns, not an explicit degree.
- Comparison. Sun (arXiv:2610.20691v5) proves HTP₂₇(ℚ) undecidable using OpenAI's pointwise 2-converse preprint. Sun (arXiv:2611.14605) defines ℤ in ℚ with 26 unknowns, using the predicate of [2610.20691, Prop. 2.3] and the unrefereed Conant–Farhangi–Freitag–Glazer–Park–Terry manuscript. Those numbers are far smaller. The present count is larger but rests on [BB] together with Sun's published 11-unknown theorem only.
- Sun remarks that Burungale's square-denominator predicate could replace the one he uses, at a cost in parameters. Carrying out that replacement in Sun's 26- and 27-unknown constructions would give a much better unconditional count; it is not done here.

## References

[BB] M. Bhargava, A. Burungale, A Diophantine definition of ℤ in ℚ, arXiv:2611.16130v2.
[S21] Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021), 281–306.
[S9] Z.-W. Sun, On Hilbert's tenth problem over the integers with few unknowns, arXiv:2609.01594.
[SX] Z.-W. Sun, J. Xie, On Hilbert's tenth problem with 4 or 5 unknowns, Hexagon 2612.00568.
[Sun27] Z.-W. Sun, 27 unknowns for Hilbert's tenth problem over the rationals, arXiv:2610.20691v5.
[Sun26] Z.-W. Sun, ℤ is Diophantine over ℚ with 26 unknowns, arXiv:2611.14605v2.
[GT] B. Green, T. Tao, The primes contain arbitrarily long arithmetic progressions, Ann. of Math. 167 (2008).
