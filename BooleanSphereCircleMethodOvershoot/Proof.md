# The Boolean sphere: maximal rank and height 1, yet the circle-method main term is exponentially wrong

## 0. Statement

A proposed route to circuit lower bounds estimates the number of points of {0,1}^N cut out by a Diophantine encoding with the Hardy–Littlewood main term (singular series × singular integral). It hopes that high rank (Schmidt strength, Birch's singular-locus codimension) makes this main term accurate. The companion note [RankOfDiophantineCircuitEncodings](../RankOfDiophantineCircuitEncodings/) shows that every circuit has encodings of maximal rank, at the price of exponential coefficient height. Here we take the cheapest maximal-rank equation there is, with height 1 and no circuit at all, and compute its main terms.

Let

 E_N(v) := Σ_{i=1}^N (v_i² − v_i) ∈ Z[v_1, …, v_N].

- **Theorem 1.** The integer zeros of E_N in all of Z^N are exactly the 2^N points of {0,1}^N. The top-degree form Σ v_i² is nonsingular (strength ⌈N/2⌉ over C, singular locus {0}, analytic rank N over every F_p with p odd), and all coefficients are 0 or ±1. Nevertheless:
  - (a) the Birch–Schmidt main term, normalised as B → ∞, is 0 for every N;
  - (b) the inhomogeneous Hardy–Littlewood main term (singular series × real density of E_N itself) is
   M_N = (4/√(πN)) · (πe/2)^{N/2} · (1 + o(1)),
   so M_N / 2^N = (4/√(πN)) · (πe/8)^{N/2} · (1 + o(1)) → ∞, exponentially (πe > 8).
- **Proposition 2.** The singular series of E_N equals 2 + O(3^{−N/2+1}): it is σ₂ = 2 exactly, times odd-prime factors 1 + O(p^{1−N/2}).
- **Proposition 3 (indefinite top forms cannot enforce Booleanity).** Let E be an integer quadratic polynomial in N ≥ 7 variables whose quadratic part is nondegenerate with positive and negative inertia indices both ≥ 2. Every integer zero of E lies on a line of integer zeros. In particular, an equation with such a top form can cut out a finite set (such as a set of Boolean points) only inside a bounded box, never in Z^N.

**Reading.** High rank of the top-degree form does not make the main term accurate at bounded height, even when height is 1 and the zero set is the whole cube. If Booleanity is enforced globally, the top form must be definite (Proposition 3), and then the standard main term vanishes, (a). If it is enforced by an exact density computation, the main term overshoots by (πe/8)^{N/2}, (b). The reason is that all 2^N solutions sit at the minimum of each summand v(v − 1) ≥ 0, the extreme lower edge of the value distribution, where a smoothed density is not a count.

## 1. Proof of Theorem 1

*Zeros.* For an integer v, v² − v = v(v − 1) ≥ 0, with equality iff v ∈ {0, 1}. A sum of nonnegative integers vanishes iff each summand does.

*Rank.* The top form Σ v_i² has identity matrix. Its rank is N over Q and over every F_p with p odd. Its strength over C is ⌈N/2⌉, since Σ v_i² = Σ_{j} (v_{2j−1} + i v_{2j})(v_{2j−1} − i v_{2j}) (plus v_N² if N is odd), and a sum of t products of linear forms has rank ≤ 2t. Its singular locus is {0}.

*(a).* In Birch's theorem (single form, N − dim V* = N > 2 for N ≥ 3; asymptotic for N ≥ 5) the main term is 𝔖 · 𝔍_∞ · B^{N−2}. Here 𝔍_∞ = lim_{ε→0} (2ε)^{−1} vol{x ∈ [−1,1]^N : |Σ x_i²| < ε} is the real density of the top form. Since Σ x_i² < ε confines x to a ball of radius √ε, vol = O(ε^{N/2}) and 𝔍_∞ = 0 for N ≥ 3. Birch's conclusion #{|v_i| ≤ B : E_N(v) = 0} = O(B^{N−2−δ}) is true (the count is 2^N for B ≥ 1), and it says nothing about 2^N.

*(b).* Here the main term is M_N = 𝔖(E_N) · J(E_N), with

 J(E_N) := lim_{ε→0} (2ε)^{−1} vol{v ∈ R^N : |E_N(v)| < ε},

taken over any box containing the real zero set: the sphere |v − (½, …, ½)|² = N/4, so side ≥ 1 + √N suffices. This is the Hardy–Littlewood heuristic for one fixed equation in a fixed box, equivalently the main term for the representation number of N by the coset 2Z + 1 under the sum of N squares.

Put w = 2v − 1 (componentwise). Then E_N(v) = (Σ w_i² − N)/4 and dv = 2^{−N} dw, so

 J(E_N) = 2^{−N} · 4 · J_w, J_w := lim (2ε)^{−1} vol{w : |Σ w_i² − N| < ε} = d/dm [V_N m^{N/2}]_{m=N},

where V_N = π^{N/2}/Γ(N/2 + 1). Hence J_w = (N/2) V_N N^{N/2−1} = π^{N/2} N^{N/2−1}/Γ(N/2). Stirling's formula, Γ(N/2) = √(4π/N) (N/(2e))^{N/2} (1 + O(1/N)), gives

 J_w = (2πe)^{N/2} / (2√(πN)) · (1 + O(1/N)), J(E_N) = 2 (πe/2)^{N/2} / √(πN) · (1 + O(1/N)).

With 𝔖(E_N) = 2 + o(1) (Proposition 2), M_N = (4/√(πN)) (πe/2)^{N/2} (1 + o(1)). Finally πe > 3.14 × 2.718 > 8.53 > 8, so (πe/8)^{N/2} grows exponentially. ∎

*Consistency check (KNOWN).* For the full lattice, Holley-Reid and Rouse (2023) prove r_N(N) ~ B·A^N/√N with A ≈ 4.133 and B ≈ 0.2821. To the four digits quoted, A = √(2πe) and B = 1/(2√π), so r_N(N) ~ J_w: the Hardy–Littlewood main term is right for the whole lattice in this regime. Restricting to the coset w ≡ 1 mod 2 (that is, to Boolean v) predicts the share 2^{3−N}·r_N(N). The true share is 2^N, which is exponentially smaller. (The identification of A and B is checked only against the decimals in the published abstract.)

## 2. Proof of Proposition 2

σ_p := lim_m p^{−m(N−1)} #{v mod p^m : E_N(v) ≡ 0}.

*p = 2.* E_N = 2 Σ C(v_i, 2), with C(v, 2) = v(v − 1)/2. The map v ↦ C(v, 2) from Z/2^m to Z/2^{m−1} is well defined, since C(v + 2^m, 2) − C(v, 2) = 2^m v + 2^{m−1}(2^m − 1) ≡ 0 mod 2^{m−1}. It is exactly 2-to-1 onto: (2v − 1)² = 8C(v, 2) + 1, and the squares of units mod 2^{m+2} are exactly the 2^{m−1} residues ≡ 1 mod 8. So the C(v_i, 2) are independent and uniform mod 2^{m−1}, and #{E_N ≡ 0 mod 2^m} = #{Σ C(v_i, 2) ≡ 0 mod 2^{m−1}} = 2^{mN}/2^{m−1}. Hence σ₂ = 2^{−m(N−1)} · 2^{mN−m+1} = 2.

*p odd.* w = 2v − 1 is a bijection mod p^m, and E_N ≡ 0 iff Σ w_i² ≡ N. The number of solutions mod p of a nonsingular diagonal quadratic equation in N variables is p^{N−1} + O(p^{N/2}) (Gauss sums; Lidl–Niederreiter, Thms 6.26–6.27). The only possible singular zero is w ≡ 0, which occurs when p | N and contributes O(p^{2−N}) after lifting. Nonsingular zeros lift by Hensel. So σ_p = 1 + O(p^{1−N/2}) with an absolute constant, and ∏_{p odd} σ_p = 1 + O(3^{1−N/2}) for N ≥ 6. ∎

## 3. Proof of Proposition 3

Let v₀ ∈ Z^N with E(v₀) = 0, let Q be the quadratic part, and let g = ∇E(v₀) ∈ Z^N. For a ∈ Q^N and t ∈ Q,

 E(v₀ + ta) = t (g · a) + t² Q(a).

Let H = {a : g · a = 0}, a rational subspace of dimension ≥ N − 1. By Cauchy interlacing, the restriction Q|_H has positive and negative indices ≥ 1 each, and its rank is at least N − 2 ≥ 5. By Meyer's theorem (an indefinite rational quadratic form of rank ≥ 5 is isotropic; if Q|_H is degenerate, a radical vector serves), there is a nonzero a ∈ H ∩ Q^N with Q(a) = 0. Scale a to a primitive integer vector. Then E(v₀ + ta) = 0 for all t ∈ Z. ∎

So for indefinite top forms with both indices ≥ 2, Booleanity is a property of the box. Inside [−B, B]^N, the line through a Boolean zero leaves the box only if ‖a‖_∞ > B − 1. This is why the high-rank encodings of the companion note need a base β depending on B.

## 4. Status, weakest step, and what is not claimed

- Theorem 1 (a): PROVED. Theorem 1 (b): PROVED, given Proposition 2 and Stirling. Proposition 2: PROVED modulo the classical F_p count (KNOWN, cited). Proposition 3: PROVED, using Meyer's theorem (KNOWN).
- Weakest step: the o(1) in 𝔖(E_N) = 2 + o(1) rests on an O-bound for the singular-point lifts. A constant-factor error there would not affect the exponential conclusion.
- Not claimed: that no other main term could be accurate. The statement is about the two standard main terms, the homogeneous one of Birch–Schmidt and the inhomogeneous Hardy–Littlewood one. Also not claimed: an analysis of indefinite high-rank circuit encodings at bounded height, where neither main term has been computed.
- Literature: the regime "number of squares comparable to the integer represented" is treated by Holley-Reid–Rouse (2023) for the full lattice. The coset computation and its use against rank-based heuristics are not found in the literature.

## References

- B. J. Birch, Forms in many variables, Proc. Roy. Soc. A 265 (1962).
- W. M. Schmidt, The density of integer points on homogeneous varieties, Acta Math. 154 (1985).
- J. Holley-Reid, J. Rouse, The number of representations of n as a growing number of squares, Involve 16 (2023), no. 5.
- A. Meyer (1884); see J.-P. Serre, A Course in Arithmetic, ch. IV.
- R. Lidl, H. Niederreiter, Finite Fields, ch. 6.
