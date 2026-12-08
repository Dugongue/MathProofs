# Proofs

Notation. F is a number field and d_F its discriminant. For a finite set of primes T, N(T) = Σ_{l ∈ T} log N l. Heights are absolute logarithmic heights. ack is the Ackermann–Péter function: ack(0,n) = n+1, ack(m+1,0) = ack(m,1), ack(m+1,n+1) = ack(m, ack(m+1,n)). So ack(3,n) = 2^{n+3} − 3, ack(4,n) is a tower of 2s of height n+3, minus 3, and ack(m+1,n) ≥ ack(m,n+1).

"Announced" refers to the Lean statements released by L. Alpöge and collaborator, December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). Following the convention for this collection, they are used as theorems.

## §0. What the Lean statement asserts (reading)

A `Pair F` is (C, x, Δ): C a smooth proper geometrically integral curve over F, x ∈ C(F), and Δ a finite set of closed points with x ∉ Δ. Its `degree` is the sum of the residue degrees of the points of Δ; write n − 1 for it. `IsGoodAt O` asks for a smooth proper model of C over O in which the closure of {x} ∪ Δ is a closed subscheme étale over O. `bad` is the set of primes where this fails. Then

  conductor(P) = (Σ_{l ∈ bad} log N l + log |d_F|) / [F : Q].

`discHeight F P` is the infimum of the h with `DiscLe h`, which has two clauses.

* **Genus 0 clause.** For every coordinate u with F(u) = F(C) and a pole at x (so u is an affine coordinate on C ∖ {x} ≅ A¹), let f be the monic polynomial cutting out Δ in u, with roots α_1, …, α_{n−1} in an extension E. Then the projective height of the vector of all differences (α_i − α_j) is at most h. (`diffHeight α ≤ [E:Q] h`, with the unnormalised Mathlib height.)
* **Genus ≥ 1 clause.** The Laurent-expansion height of the ideal of Δ in the ring of functions regular off x (`DivisorHeightLe`) is at most h.

`DiscMordell G` says: for every s, every F with [F:Q] ≤ s, and every P with genus + degree ≤ s,

  discHeight(P) ≤ (1 + 1/(s+1)) · conductor(P) + G(s).

It is asserted with G(s) = ack(19, s+5) (part `AckermannBounds`), and `SharpMordellDisc` asserts the same with G = nestedBound 24 when 2·genus + degree > 2. The `Rings` part (`MilnorWood.PointHeightDiagonal`, `PairHeightDiagonal`) states the bound in Laurent-series language for (C, x) with genus g ≥ 1 and no Δ (`PointHeightAt`), and for (C, x, χ_1..χ_n) with F-points χ_i (`MarkedHeightAt`). There the bad set S must contain every prime where no integral rescaling of the expansions at x exists, every prime where some χ_i is non-integral, and every prime where two χ_i collide. The constant is nestedBound 22 or 23, and `Computable` is asserted for it.

## §1. The genus-0, four-point clause is uniform abc (Result 1)

Take C = P¹, x = ∞, Δ = {0, 1, λ} with λ ∈ F ∖ {0, 1}. Then degree = 3, genus + degree = 3, and 2·0 + 3 > 2.

*discHeight.* Coordinates with a pole only at ∞ are u = a t + b with a ≠ 0. The difference vector transforms by multiplication by a, and the projective height is invariant under this. Up to sign the differences are 0, 1, λ, λ − 1. So the genus-0 clause holds exactly when h ≥ h(1 : λ : λ − 1). The genus ≥ 1 clause is vacuous, so discHeight = h(1 : λ : λ − 1). This lies between h(λ) and h(λ) + log 2.

*bad primes.* Every smooth proper model of P¹ over a discrete valuation ring O is P¹_O. The closure of {∞, 0, 1, λ} is étale over O exactly when the four sections are disjoint mod l, that is, exactly when λ and 1 − λ are l-units. So bad = {l : v_l(λ) ≠ 0 or v_l(1 − λ) ≠ 0}. This is the index set of `logarithmicRadical` in AbcInequalityFields.lean.

Hence `DiscMordell (ack 19 (s+5))` contains, for [F:Q] ≤ s and s ≥ 3:

  h(1 : λ : λ−1) ≤ (1 + 1/(s+1)) (rad_F(λ) + log|d_F|/[F:Q]) + ack(19, s+5),

where rad_F(λ) = Σ_{bad} log N l / [F:Q]. For a + b = c in F, put λ = a/c; then h(1:λ:λ−1) = h(a : b : c). ∎

## §2. Redundancy against AbcInequalityFields (Result 2)

AbcInequalityFields.lean, `SharpInequalityAllDegrees`, with d = [F:Q] and n = s gives

  h(λ) ≤ (1 + 1/(s+1)) (rad_F(λ) + log|d_F|/d) + T, with T = 2^2^2^{(d+3)!^{80(d+1)} (s+2)^{d+1}}.

Since h(1:λ:λ−1) ≤ h(λ) + log 2, it suffices to show T + log 2 ≤ ack(19, s+5) for d ≤ s. For d ≤ s we have (d+3)!^{80(d+1)} (s+2)^{d+1} ≤ 2^{81(s+3)³} ≤ 2^{2^{2^{s+6}}}, so T is at most a tower of 2s of height 6 + (s + 6) = s + 12, that is T + log 2 ≤ ack(4, s+10). Finally ack(4, s+10) ≤ ack(4, ack(5, s+4)) = ack(5, s+5) ≤ ack(19, s+5), using ack(m+1, n) ≥ ack(m, n+1) and monotonicity. So the announced abc implies the genus-0 four-point clause of Sharp Mordell with room to spare. ∎

Remark. The ε in Sharp Mordell is tied to the degree bound (ε = 1/(s+1) with s ≥ [F:Q]), whereas the announced abc allows any ε = 1/(n+1) for each degree. In this clause Sharp Mordell is weaker in both ε and the constant.

## §3. Fixed curves: Vojta's inequality, and what is not reducible to abc (Result 3)

Fix C of genus g ≥ 2 over F_0, and an algebraic point x of degree ≤ s − g over F_0. Put F = F_0(x). Apply `SharpMordellAllWith` to the pair (C_F, x, ∅) with n = 1 and any ψ-height h (`IsPsiHeight g 1 h`). The bad primes of C_F are the primes above the bad primes of C/F_0, so Σ_{bad} log N l / [F:Q] ≤ N(bad(C/F_0)) / [F_0:Q] =: c_C. Hence

  h_ψ(C, x) ≤ (1 + 1/(s+1)) (c_C + d(x)) + ack(19, s+5) + c,  where d(x) = log|d_{F_0(x)}| / [F_0(x):Q].

The ψ-class restricted to the fibre C of M̄_{g,1} → M̄_g is ω_C. So h_ψ(C, x) = h_{K_C}(x) + O_C(1), and we get Vojta's inequality h_{K_C}(x) ≤ (1+ε) d(x) + O_C(1) for algebraic points of bounded degree. For a fixed C this inequality is known to follow from uniform abc over number fields (van Frankenhuijsen, J. Number Theory 95 (2002); the radicalised form, J. Number Theory 2007). We did not compare the exact form of the discriminant term in those papers with the Lean statement. KNOWN-IMPLICATION.

The content of Sharp Mordell not obtained this way is the constant: ack(19, s+5) does not depend on C, and the conductor of C enters only linearly with coefficient 1 + ε. Taking x of degree ≤ 2g − 2 (a point in the support of an F_0-rational canonical divisor), this gives a Shafarevich-type bound linear in N(S) for the moduli point of (C, x), uniformly over all curves of genus g with good reduction outside S. No known argument derives this from abc alone (Open question 2).

## §4. Genus one with a marked integral point: Hall with the radical (Result 4)

Setting. k ∈ O_F ∖ {0}, E: y² = x³ + k, origin O at infinity, and P = (x_0, y_0) with x_0, y_0 ∈ O_F. Take A = F[x, y] (the functions regular off O) and χ_1 = evaluation at P. This is `MarkedHeightAt 1 1 s`, and requires s ≥ max([F:Q], 2). Outside S := {l | 6k} the model is smooth, so E has good reduction, and P is integral, hence does not meet O mod l. A single point gives no collision condition. So `MarkedReduction` holds for all l ∉ S, and the announced bound gives an extension E′/F and scalings μ_v (one per place v of E′) with the `IsMarkedDisc` property and

  Σ_v (−log|μ_v|_v) ≤ [E′:F] ((1+ε)(N(S) + log|d_F|) + nestedBound 23 s).   (★)

*Lower bound for the left side.* Fix a place v. `IsMarkedDisc` provides, for pole orders 2 and 3 at O, elements f_v and g_v of the E′-span of the image. Each is monic in the rescaled parameter, has all Laurent coefficients of v-size ≤ 1, and has value at P of v-size ≤ 1. Now f_v = μ_v² x + c and g_v = μ_v³ y + (combination of x and 1). Comparing Laurent expansions, f_v and g_v satisfy a Weierstrass equation g² + α_1 f g + α_3 g = f³ + α_2 f² + α_4 f + α_6. Each α_i is an integer polynomial in finitely many Laurent coefficients of f_v and g_v: one cancels the polar parts of g² − f³ step by step, and every leading coefficient is 1. So the α_i have v-size ≤ 1 at non-archimedean v, and ≤ an absolute constant at archimedean v. This model arises from y² = x³ + k by the change of variables with u = μ_v^{-1}. So its invariant c_6 equals μ_v⁶ · (−864 k), and its centred abscissa at P equals μ_v² x_0 + (b_2-term)/12. Integrality of the α_i and of f_v(P) therefore gives

  |μ_v|⁶ |k|_v ≤ κ_v and |μ_v|² |x_0|_v ≤ κ_v,

with κ_v = 1 for v ∤ 6∞ and κ_v an absolute constant otherwise. Put a_v = −log|μ_v|_v, α_v = (1/6) log|k|_v and β_v = (1/2) log|x_0|_v. Then a_v ≥ max(α_v, β_v) − log κ_v. By the product formula Σ_v α_v = 0, so

  Σ_v a_v ≥ Σ_v max(0, β_v − α_v) − O([E′:Q]) = (1/6) [E′:Q] h(x_0³ / k) − O([E′:Q]).

Combining with (★):

  h(x_0³/k) ≤ 6 (1 + ε) (rad_F(6k) + log|d_F|/[F:Q]) + C(s),

where C(s) = 6 nestedBound 23 s / [F:Q] + O(1). Over Q with gcd(x_0, k) = 1 we have h(x_0³/k) = log max(|x_0|³, |k|), so |x_0|^{1/2} ≪ rad(6k)^{1+ε}, that is |x_0| ≪ rad(6k)^{2+2ε}. ∎

Comparison. Hall's conjecture is |x_0| ≪ |k|^{2+ε}. The radical form follows from abc directly: apply abc to x_0³ + k = y_0², whose radical is at most rad(k) |x_0| |y_0| ≈ rad(k) |x_0|^{5/2}. So the radical form is a KNOWN-IMPLICATION of abc, and the announced Sharp Mordell yields it through the genus-1 marked clause as well. This is a consistency check: both announced statements give the same exponent 2.

## §5. Genus one, no marked point (Result 5)

The argument of §4 without P (`PointHeightAt 1 s`) gives a_v ≥ max((1/4) log|c_4|_v, (1/6) log|c_6|_v) − log κ_v. Summing,

  (1/12) h(c_4³ : c_6²) ≤ (1+ε)(rad of bad primes + log|d_F|/[F:Q]) + C(s).

Over Q, for a semistable minimal model, this gives |Δ_min| ≪ rad(N)^{12(1+ε)}. The modified Szpiro conjecture (which is equivalent to abc) has exponent 6 + ε. Over function fields the truth is deg Δ ≤ 6(2q − 2 + s) (Szpiro), that is, coefficient 1/2 in place of 1 + ε. So this clause is consistent and weaker than abc by a factor of 2. ∎

## §6. Optimality checks (Result 6)

(a) Put a = 1, b = 3^{2^k} − 1 and c = 3^{2^k}. Then 2^{k+2} | b, so log rad(abc) ≤ log c − (k+1) log 2 + log 3. Thus h(a:b:c) ≥ conductor + (k+1) log 2 − log 3 → ∞. No inequality with leading coefficient 1 − δ on the conductor can hold. So the coefficient 1 + ε is forced up to ε.

(b) Stewart and Tijdeman (1986) give infinitely many triples with log c ≥ log rad + (4 − δ) (log rad / log log rad)^{1/2}. Any bound of the form (1 + ε)·conductor + C(ε) therefore needs C(ε) ≥ sup_L [(4 − δ)(L / log L)^{1/2} − ε L] ≍ 1/(ε log(1/ε)). At ε = 1/(s+1) this is O(s), and the announced constant ack(19, s+5) is far larger. Consistent.

(c) Function-field analogue of the genus-0 clause: for λ ∈ k(B) non-constant, Riemann–Hurwitz gives deg λ ≤ 2q − 2 + #λ^{-1}{0, 1, ∞}. This is coefficient 1 on both the "conductor" (#bad points) and the "discriminant" (2q − 2). Equality holds for λ = t^m on P¹ (deg m = −2 + (1 + m + 1)). So coefficient 1 is the geometric truth.

We did not check whether coefficient 1 on log|d_F| is optimal over number fields.
