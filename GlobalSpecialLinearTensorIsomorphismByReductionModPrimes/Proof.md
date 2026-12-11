# Proofs

Notation as in the README. For a place v of K: O_v is the valuation ring, k_v the residue field, K_v the completion. For a v-integral triple (x, y, z) of v-units, its reduction is (x̄, ȳ, z̄). This induces red_v on charge classes represented by v-unit triples. Kum_F = {(x, y, z) : xyz = 1}/{(a^n, b^n, c^n) : abc = 1} ≅ (F^*/F^{*n})², embedded in Q_F.

**Lemma 0 (reduction of charges).** Let T be strongly rigid over K and T′ = g₀T. Let v be a place with T, g₀, g₀^{-1} v-integral and T_v strongly rigid over k_v. Then T′ is v-integral, T′_v = ḡ₀T_v, and the k_v-transporters are ḡ₀Z(k_v). Hence c(T_v, T′_v) = red_v(c(T, T′)), and TI_SL,k_v(T_v, T′_v) ⟺ red_v(c) = 1.

*Proof.* The first claims are immediate. The k_v-transporters form ḡ₀·Aut_{k_v}(T_v) = ḡ₀Z(k_v). Their determinant triples are the reductions of those of g₀, times φ(Z(k_v)). ∎

---

## 1. Density of detecting places (Result 1)

Let c ≠ 1 be represented by a triple (d₁, d₂, d₃), which consists of v-units for all v outside a finite set.

**Case χ(c) = d₁d₂d₃ ≠ 1.** For all v outside the finite set where χ(c) or χ(c) − 1 is not a unit, χ(c) mod v ≠ 1. The geometric part of red_v(c) is χ(c) mod v, so red_v(c) ≠ 1. Density 1.

**Case χ(c) = 1.** Then c ∈ Kum_K, corresponding to (x, y) = (d₁, d₂) mod K^{*n}, not both trivial; say x ∉ K^{*n}. The Kummer coordinate of red_v(c) is (x̄, ȳ) mod k_v^{*n}, and Kum_{k_v} ⊆ Q_{k_v}. So red_v(c) ≠ 1 whenever x̄ ∉ k_v^{*n}.

Let α be a root of X^n − x (separable, as char K ∤ n), and L = K(ζ_n, α), Galois over K with group G. G acts faithfully on the roots {ζ^jα} by affine maps j ↦ aj + b of ℤ/n, so |G| ≤ nφ(n). Let v be unramified in L, with x a v-unit and v ∤ n, and let w | v. Then:

- x̄ ∈ k_v^{*n} ⟺ X^n − x̄ has a root in k_v.
- That holds ⟺ X^n − x has a root in K_v, by Hensel, since X^n − x̄ is separable.
- That holds ⟺ the Frobenius Frob_w fixes some ζ^jα. This is because K_v is the fixed field of ⟨Frob_w⟩ in the unramified extension L_w/K_v.

So v detects c ⟺ Frob_v ∈ C, where C = {σ ∈ G : σ fixes no root of X^n − x} is a union of conjugacy classes. By Chebotarev the detecting places have density |C|/|G|.

If C = ∅, then x ∈ K_v^{*n} for every v outside a finite set S. Since (K, n) is not special, the Grunwald–Wang theorem gives x ∈ K^{*n} (for any finite S, the map K^*/K^{*n} → ∏_{v∉S} K_v^*/K_v^{*n} is injective outside the special case). That is a contradiction. Hence C ≠ ∅ and the density is ≥ 1/|G| ≥ 1/(nφ(n)).

**Function fields, places of fixed degree.** Let K = F_q(t), and let F_{q^{f′}} be the constant field of L. Put N = Gal(L/F_{q^{f′}}K), so G/N ≅ ℤ/f′ and f′ ≤ |G| ≤ nφ(n). A place of degree e has Frob_v mapping to e mod f′. The Chebotarev theorem for function fields (Weil's bound; e.g. Fried–Jarden, *Field Arithmetic*) applies to C_e = C ∩ (coset of e mod f′). It gives

  #{v : deg v = e, Frob_v ∈ C_e} = (|C_e|/|N|)·π_K(e) + O((|C_e|/|N|)·(g_L + |N|)·q^{e/2}/e),

where π_K(e) is the number of degree-e places and g_L the genus of L. Since C ≠ ∅, some residue e₀ mod f′ has C_{e₀} ≠ ∅. For those e, once q^{e/2} ≫ (g_L + |N|)·|N|, the proportion of detecting places among degree-e places is ≥ 1/(2|N|) ≥ 1/(2nφ(n)). ∎

*Remark.* Function fields with char ∤ n are never special: ζ_{2^s} is algebraic over F_q, so K(ζ_{2^s})/K is a constant-field extension, which is cyclic.

---

## 2. Function fields: finite fields ⇒ F_q(t) (Result 2)

**Hypothesis (H_fin).** There is a randomised polynomial-time Turing reduction, uniform in the field, that decides TI_SL over F_{q^e} from a TI_{F_{q^e}} oracle on pairs whose first tensor is strongly rigid over F_{q^e}, with error ≤ 1/(64n⁴) after amplification.

**Promises on the input** (T, T′ over K = F_q(t), entries given as fractions with numerators and denominators of degree ≤ D_T; T strongly rigid over K):

- (UR_B) the places where T is not integral, or T_v is not strongly rigid over k_v, have total degree ≤ B;
- (Ht) if TI_K(T, T′) holds, some transporter g₀ has entries of g₀ and g₀^{-1} with numerators and denominators of degree ≤ D_g.

*Bad places.* Bad = places from (UR_B), poles of T′, poles of the entries of g₀^{±1}. Its total degree is at most D_bad := B + 2n³D_T + 6n²D_g. The places where L_x = K(ζ_n, d₁^{1/n}) or L_y ramify are among the zeros and poles of d₁ = det g₀,₁ and d₂. These are poles of entries of g₀ or g₀^{-1}, so they are in Bad (adjoining ζ_n is unramified, a constant extension). Riemann–Hurwitz gives g_L ≤ |G|·(1 + D_bad) ≤ n²(1 + D_bad) for L = L_x or L_y. At places outside Bad, Lemma 0 applies.

**Algorithm.**
1. Query TI_K(T, T′). If no, reject.
2. Let e₁ be the least integer with q^{e₁/2} ≥ 2^{10}·n⁸·(1 + D_bad), and M = n². Repeat N = ⌈2^{12} n⁸ log(1/δ)⌉ times:
   (a) pick e uniformly in {e₁, …, e₁ + M − 1};
   (b) pick a uniformly random monic irreducible π ∈ F_q[t] of degree e (rejection sampling with an irreducibility test; expected O(e) trials);
   (c) if some denominator of T or T′ vanishes mod π, record "yes";
   (d) otherwise reduce to T_v, T′_v over k_v = F_q[t]/(π) ≅ F_{q^e} and run (H_fin). Answer each TI_{k_v} query by the Las Vegas reduction TI_{F_{q^e}} ≤ TI_{F_q} (SpecialLinearChargeUnderChangeOfScalars, Theorem 4). The resulting F_q-tensors are constant, so by the regular-descent theorem of the same package (Theorem 1), TI_{F_q} on them equals TI_K. Record the answer.
3. Accept iff fewer than N/(4n⁴) answers are "no".

**Analysis.** The number of degree-e places is ≥ q^e/(2e), and at most D_bad/e of them are in Bad. So for every e ≥ e₁ a random degree-e place is bad with probability ≤ 2D_bad/q^{e} ≤ 1/(64n⁴).

- *c = 1.* At good places red_v(c) = 1 and (H_fin) answers correctly up to error 1/(64n⁴). So Pr[no] ≤ 1/(32n⁴).
- *c ≠ 1, χ(c) ≠ 1.* Every good place with χ(c) ≢ 1 mod v detects. The places with χ(c) ≡ 1 have total degree ≤ deg(χ(c) − 1) ≤ 6n²D_g ≤ D_bad. So Pr[no] ≥ 1 − 3/(64n⁴).
- *c ≠ 1, χ(c) = 1.* f′ ≤ nφ(n) < M, so at least one e in the window lies in a good residue class: probability ≥ 1/M = 1/n². For such e, q^{e/2} ≥ q^{e₁/2} exceeds the Chebotarev threshold ((g_L + |N|)|N| ≤ n⁴(2 + D_bad)). By Section 1 a random degree-e place then detects with probability ≥ 1/(2n²). So Pr[no] ≥ 1/(2n⁴) − 1/(64n⁴) − 1/(64n⁴) ≥ 15/(32n⁴).

The thresholds 1/(32n⁴) and 15/(32n⁴) are separated around 1/(4n⁴). A Chernoff bound with N samples gives error ≤ δ.

*Running time.* The quantities n, log q, e₁ + M = O(log_q(n⁸D_bad)) + n², D_T, B and log D_g are all polynomial in the input and promises. Every oracle call is a TI_K query. ∎

*On the promise (Ht).* For strongly rigid T the transporter is unique up to Z. Its projective class is an isolated point of a system of polynomial equations of degree ≤ 4 in 3n² unknowns, with coefficients of t-degree ≤ 2D_T. A function-field Bézout bound then gives D_g ≤ 4^{O(n²)}·D_T, so log D_g = O(n²) + log D_T. We use this only as a promise and did not re-derive the bound.

---

## 3. Number fields under GRH (Result 3)

K is a number field and (K, n) is not special. Replace places of degree e by prime ideals 𝔭 of degree 1 with N𝔭 = p ≤ X, sampled by choosing random primes p ≤ X and a degree-1 factor. The Lagarias–Odlyzko effective Chebotarev theorem under GRH for ζ_L has error relative to the main term O(X^{-1/2}(log d_L + [L:ℚ] log X)). Here log d_L ≤ poly(n, [K:ℚ], log d_K, H_g), where H_g bounds the logarithmic height of g₀^{±1} (promise), and the number of bad primes is ≤ poly(input size, H_g). Take X = (log d_L + #bad + n)^{C} for a suitable constant C. The argument of Section 2 then applies verbatim; there is no constant-field coset issue, since all Frobenius classes occur. The queries are TI_K (step 1) and TI_SL over F_p for primes of bit length O(log X), polynomial. Under the prime-field version of (H_fin) these become TI_{F_p} queries. Unlike the function-field case, TI_{F_p} is not known to reduce to TI_K, so the oracle set is {TI_K} ∪ {TI_{F_p} : p ≤ X}. ∎

---

## 4. The pair over ℚ with n = 8 (Result 4)

**Existence of T.** For n ≥ 7 the GL_n³-stabiliser of a generic tensor over an algebraically closed field of characteristic 0 is Z (dimension count in CoprimeInvariantDegreesOfCubeTensors). The locus of such tensors contains a nonempty Zariski-open subset defined over ℚ, and ℤ^{512} is Zariski dense, so it contains integral points. Fix an integral T in it. Then Aut_F(T) = Z(F) for every field F of characteristic 0: the stabiliser is a ℚ-group whose ℚ̄-points are Z(ℚ̄), and it is reduced in characteristic 0, so it equals Z.

Put g₀ = (diag(16, 1, …, 1), diag(1/16, 1, …, 1), I₈) and T′ = g₀T. Then d = (16, 1/16, 1) and χ(g₀) = 1. For any F ⊇ ℚ the F-transporters are g₀(aI, bI, cI) with abc = 1. One of them is in SL³ iff a⁸ = 1/16 and b⁸ = 16 have solutions in F, with c = (ab)^{-1}; then c⁸ = 1 automatically. So:

  TI_SL,F(T, T′) ⟺ 16 ∈ F^{*8}.

- **F = ℚ:** 16 = x⁸ would force x² ∈ {±2, ±2i}, impossible in ℚ. So TI_SL fails.
- **F = ℚ₂:** v₂(16) = 4 is not divisible by 8. Fails.
- **F = ℝ:** x = √2. Holds.
- **F = F_p, p odd.** The product of 2, −2 and −1 is 4, a square, so one of them is a square mod p.
  - If 2 = s², then s⁸ = 16.
  - If −2 = s², then s⁸ = (−2)⁴ = 16.
  - If −1 = i², then (1 + i)² = 2i and (2i)⁴ = 16.

  So 16 ∈ F_p^{*8}. T is integral and g₀^{±1} is p-integral for p odd. The reductions satisfy T̄′ = ḡ₀T̄, and ḡ₀(ā, b̄, c̄) with ā⁸ = 1/16, b̄⁸ = 16 is an SL-transporter. This direction needs no rigidity of T̄.
- **F = ℚ_p, p odd:** Hensel's lemma lifts the root of X⁸ − 16 (simple, p ∤ 8·16). Holds.

So TI_SL fails over ℚ and is detected at the place 2. It is not detected by any reduction modulo an odd prime, nor at ∞. This matches Result 1: (ℚ, 8) is special, since ℚ(ζ₈)/ℚ has group (ℤ/2)², which is not cyclic. ∎

---

## 5. Explicit Hasse failure over ℚ(√7) (Result 5)

Same T and T′, now over K = ℚ(√7). As above, TI_SL,F(T, T′) ⟺ 16 ∈ F^{*8} for every F ⊇ ℚ.

- **Real places:** √2 ∈ ℝ.
- **Odd places:** k_v ⊇ F_p, where 16 is an 8-th power (Section 4); Hensel lifts it.
- **The place over 2:** 7 ≡ −1 (mod 8), so −7 ≡ 1 (mod 8) is a square in ℚ₂. Hence ℚ₂(√7) = ℚ₂(√−1), where (1 + i)⁸ = (2i)⁴ = 16.
- **Globally:** x⁸ = 16 forces x² ∈ {±2, ±2i}. So K would contain √2, √−2 or i. But K is real quadratic and K ≠ ℚ(√2), so it contains none of them.

So TI_SL holds over every completion of K and fails over K. Here TI_K(T, T′) holds via g₀, so this is a failure of the Hasse principle for TI_SL inside one K-isomorphism class. It realises the nonzero Ш¹(K, μ₈) of ArithmeticChargeOfConnectedTensorStabilisers, Result 4. The underlying number theory (16 is a local but not global 8-th power in ℚ(√7)) is Wang's classical counterexample. ∎

---

## 6. Direction of transfer (Result 6)

Theorem 1 of SpecialLinearChargeUnderChangeOfScalars: for constant tensors, TI_{F_q} = TI_{F_q(t)} and TI_SL,F_q = TI_SL,F_q(t). Hence a reduction TI_SL ≤ TI over F_q(t) restricts to constant inputs and gives TI_SL,F_q ≤ TI_{F_q(t)}. The oracle is over F_q(t), and it is not known whether TI over F_q(t) reduces to TI over F_q. Conversely, Result 2 gives OQ 1.9 over F_q(t) (uniformly rigid core) from OQ 1.9 over all F_{q^e}. Neither direction says anything new about a single finite field. The finite-field rigid core is the bottom of both transfers. ∎
