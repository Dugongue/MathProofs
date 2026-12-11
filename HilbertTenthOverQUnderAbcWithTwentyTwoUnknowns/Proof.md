# Proof: under ordinary abc, Hilbert's tenth problem over ℚ is Σ⁰₁-complete with 22 unknowns

## 0. Conventions and named inputs

**Counting convention.** We count as the ℤℚ Diophantine Project does in its undecidability table. Only existential rational unknowns are counted. The instance a ∈ ℕ sits in the coefficients and is not counted. "Unrestricted degree" means that no degree bound is imposed. Our families nevertheless have one fixed degree for all instances.

HTP_n(K) is the set of polynomials in ℤ[u_1, …, u_n] with a zero in K^n. A **width-w definition of ℤ^k in K^k** is a polynomial G ∈ ℤ[X_1, …, X_k, W_1, …, W_{w−k}] such that, for all X ∈ K^k,

  X ∈ ℤ^k ⇔ ∃ W ∈ K^{w−k} : G(X, W) = 0.

The width w counts the k inputs and the witnesses, as in the project's tables.

**Named inputs.** Each one is used at exactly the step indicated.

- **[SX]** Z.-W. Sun and J. Xie, Hexagon 2612.00568, Theorem 1.1 and Proposition 9.3. For every r.e. A ⊆ ℕ there are effectively constructible P_A ∈ ℤ[a, w, x, y, z] and Q_A ∈ ℤ[a, w, x, y, z, t] such that, for every a ∈ ℕ,
  a ∈ A ⇔ ∃ (w, x, y) ∈ ℤ³ ∃ z ∈ ℕ : P_A(a, w, x, y, z) = 0 ⇔ ∃ (w, x, y, z, t) ∈ ℤ⁵ : Q_A(a, w, x, y, z, t) = 0.
  This is used in Theorem 3.
- **[B110]** J. Brox et al., ℤℚ Diophantine Project improvements repository, *One selective pole for all integer inputs (ordinary abc)*, undecidability/abc_selective_pole_v110 (snapshot of 11 December 2026). Assume ordinary rational abc together with the elliptic chart, trace-height, formal-comparison, finite prime-pattern, local-preparation and recurrence inputs retained there, and the Bhargava–Burungale prepared product pole. Then for each fixed k ≥ 1 there is a width-(3k + 8) definition of ℤ^k in ℚ^k. Its fixed coefficient B is ineffective. The count is k inputs, 2(k + 2) point coordinates, one slope, two pole parameters and one encoder. This is used in Corollary 4.
- **[BK]** The number-field theorems of the same repository, all at the same snapshot and with the premises stated there:
  - papers/number_fields/carrier_rank_stability_20261124. Assume ordinary abc over K, K linearly disjoint from ℚ(√2), and rank E(K(√2)) = rank E(ℚ(√2)) = 1 for the carrier E. Then there is a width-(3k + 8) definition of ℤ^k in K^k with integer coefficients.
  - papers/number_fields/cubic_carrier_stability_20261124. The rank hypothesis just stated holds unconditionally for the real cyclotomic cubic fields of conductor 7 and of conductor 9.
  - papers/number_fields/ambient_selective_detector_20261124. Assume ordinary abc over K and an elliptic curve over ℚ of positive rank whose rank does not grow over K. Then there is a width-(15k + 39) definition of ℤ^k in K^k, and a width-(15k + 33) definition if K has no quadratic subfield.
  - papers/number_fields/gaussian_carrier_transfer_20261124. For K = ℚ(i) there is a width-(9k + 9) definition of ℤ^k in K^k, under ordinary abc over K, with Zywina's rank theorem supplying the curve.

  These are used in Corollary 7.
- **[AL]** Alpöge et al.'s announced theorems, as named inputs. Their statement bundle contains ordinary rational abc; the project's regime note lists it among the 41 statements. This is used only in Corollary 5.
- **[L]** Legendre's three-square theorem (classical): a positive integer is a sum of three integer squares iff it is not of the form 4^e(8b + 7).

## 1. Combining equations

Call a field K of characteristic 0 **admissible** if it is formally real or some prime p is not a square in K. Every number field is admissible: it has only finitely many quadratic subfields, and the fields ℚ(√p) for distinct primes p are distinct.

**Lemma 1.1.** Let K be admissible and F_1, …, F_m ∈ ℤ[u]. There is S ∈ ℤ[u], computable from the F_i, of degree at most 2^m · max deg F_i, with {S = 0} = {F_1 = ⋯ = F_m = 0} in K^n. If K is formally real, take S = Σ F_i². Otherwise, with p a prime that is not a square in K, take S_1 = F_1, S_{j+1} = S_j² − p F_{j+1}², S = S_m.

*Proof.* In a formally real field a sum of squares vanishes only when every term does. In the other case, suppose F² − pG² = 0 with F, G ∈ K and G ≠ 0. Then (F/G)² = p, which is impossible. So G = 0, and then F = 0. Induct on j. ∎

## 2. A three-square gadget for one natural index

Put φ(r_1, r_2, r_3) = (r_1² + r_2² + r_3² − 1)/4.

**Lemma 2.1.** (i) For every z ∈ ℕ there is r ∈ ℤ³ with φ(r) = z.
(ii) Let K be a formally real field and r ∈ K³. If φ(r) ∈ ℤ, then φ(r) ∈ ℕ.

*Proof.* (i) 4z + 1 is odd and ≡ 1 (mod 4), so it is not of the form 4^e(8b + 7). By [L] it equals r_1² + r_2² + r_3² with r_i ∈ ℤ. (ii) Fix an ordering of K. It restricts to the usual ordering on ℚ. In it, r_1² + r_2² + r_3² ≥ 0, so φ(r) ≥ −1/4. An integer that is at least −1/4 is at least 0. ∎

## 3. The transfer theorem

**Theorem 3.1.** Let K be an admissible field (§1), for instance a number field, and let A ⊆ ℕ be r.e. For k = 4, 5 suppose ℤ^k has a width-w_k definition G_k in K^k.

(a) There is a computable map a ↦ H_a ∈ ℤ[u_1, …, u_N] with N = w_5 and a ∈ A ⇔ H_a has a zero in K^N.
(b) If K is formally real, the same holds with N = w_4 + 2.

In both cases deg H_a is bounded independently of a.

*Proof.* (a) Unknowns: X ∈ K⁵ and W ∈ K^{w_5 − 5}. Put H_a = S(G_5(X, W), Q_A(a, X)) with S from Lemma 1.1. If a ∈ A, take X ∈ ℤ⁵ with Q_A(a, X) = 0 from [SX]. Then W exists with G_5(X, W) = 0, so H_a has a zero. Conversely, a zero gives G_5(X, W) = 0, hence X ∈ ℤ⁵, and Q_A(a, X) = 0, hence a ∈ A by [SX].

(b) Unknowns: x_1, x_2, x_3, r_1, r_2, r_3 and W ∈ K^{w_4 − 4}. That is 6 + w_4 − 4 = w_4 + 2 unknowns. Let e be the larger of the degrees of G_4 and P_A in their fourth argument. Put

  Γ = 4^e · G_4(x_1, x_2, x_3, φ(r), W),  Π_a = 4^e · P_A(a, x_1, x_2, x_3, φ(r)),  H_a = Γ² + Π_a².

Both Γ and Π_a have integer coefficients, because 4^e clears the denominators of φ(r)^j for j ≤ e. Since K is formally real, H_a = 0 iff Γ = Π_a = 0.

If a ∈ A, [SX] gives (w, x, y) ∈ ℤ³ and z ∈ ℕ with P_A(a, w, x, y, z) = 0. Lemma 2.1(i) gives r ∈ ℤ³ with φ(r) = z. Since (w, x, y, z) ∈ ℤ⁴, the definition supplies W with G_4(w, x, y, z, W) = 0. Thus (w, x, y, r, W) is a zero of H_a.

Conversely, a zero of H_a gives G_4(x_1, x_2, x_3, φ(r), W) = 0. So x_1, x_2, x_3 ∈ ℤ and z := φ(r) ∈ ℤ. By Lemma 2.1(ii), z ∈ ℕ. Then Π_a = 0 gives P_A(a, x_1, x_2, x_3, z) = 0, so a ∈ A by [SX].

Computability: G_4 and G_5 are fixed polynomials and P_A, Q_A are effectively constructible. Hence a ↦ H_a is computable: substitute a into the coefficients. It is enough that G_k exists; an algorithm need not be able to find G_k from scratch. Since φ has degree 2, in case (b) the degree of H_a is at most 4 · max(deg G_4, deg_{w,x,y,z} P_A). In case (a) it is at most 4 · max(deg G_5, deg_Z Q_A). Neither bound depends on a. ∎

**Corollary 3.2 (completeness).** In the setting of Theorem 3.1, if K is a computable field, then HTP_N(K) is Σ⁰₁-complete, creative and computably isomorphic to the halting set, for every N at least the bound of (a), or of (b) when K is formally real.

*Proof.* Take A = K_halt in Theorem 3.1. HTP_N(K) is c.e. when K is computable. Adding dummy unknowns is a 1-reduction from HTP_N to HTP_{N+1}. Myhill's theorem then gives the isomorphism with the halting set. ∎

## 4. ℚ under ordinary abc

**Corollary 4.1.** Assume ordinary rational abc and the inputs retained in [B110]. Then HTP_22(ℚ) is Σ⁰₁-complete, so HTP_n(ℚ) is undecidable for every n ≥ 22. The reduction a ↦ H_a has degree independent of a. With the ℤ⁵ source instead, the same holds with 23 unknowns.

*Proof.* [B110] gives w_k = 3k + 8 over ℚ, which is formally real. Then w_4 + 2 = 22 and w_5 = 23. Apply Theorem 3.1 and Corollary 3.2. ∎

**Explicit census of the 22.** There are 3 integer source coordinates x_1, x_2, x_3 and 3 three-square coordinates r_1, r_2, r_3, which replace the natural source coordinate. Then come the 2 · (4 + 2) = 12 point components of [B110] for four integer inputs, one common slope, two pole parameters and one finite-algebra encoder. Total: 3 + 3 + 12 + 1 + 2 + 1 = 22.

Compare the project's row "Unrestricted degree, ordinary rational abc: 36". That transfer feeds a nine-input mixed source through a finite wrapper: 8 integer-source coordinates, 22 point coordinates, 1 slope, 2 pole parameters, 2 positivity parameters and 1 encoder. The saving comes from three changes:

- the arity drops from 9 to 4, through the Sun–Xie source;
- the natural coordinate's own input slot is absorbed into the three-square gadget (Lemma 2.1(ii)), so its sign costs only two net coordinates;
- no wrapper is needed.

**Corollary 4.2 (bilinear systems).** Under the same hypotheses, BLIN_r(ℚ) is Σ⁰₁-complete for every r ≥ 23. Here BLIN_r(ℚ) asks whether ∃ x ∈ ℚ^r ∃ y : (Σ x_i A_i) y = c.

*Proof.* HTP_n(ℚ) ≤_1 BLIN_{n+1}(ℚ) (repository package ManyOneHilbertTenthOverQWithEightyThreeUnknowns, Lemma 4.1). Apply it with n = 22. ∎

## 5. The Alpöge regime

**Corollary 5.1.** Using Alpöge et al.'s announced theorems (named inputs [AL]) together with the retained inputs of [B110], HTP_22(ℚ) is Σ⁰₁-complete.

*Proof.* The bundle contains ordinary rational abc, so Corollary 4.1 applies. ∎

The project lists no separate undecidability row for this regime. By its own convention, the ordinary-abc row (36) is inherited there, so the comparison is 36 → 22.

## 6. Unconditional recount (for the record only)

Sun–Li (Hexagon 2612.00115) define ℤ in ℚ with 19 witnesses. The project also lists 20 total variables for this regime. Using k independent copies gives w_k = 20k. Theorem 3.1(b) then gives 4 · 20 + 2 = 82 unknowns over ℚ, one fewer than the 4k + 7 = 83 of the earlier repository package. This is not competitive with 27. We record it only because the three-square gadget saves the natural coordinate's own slot in any formally real transfer: the general formula becomes 4k + 6 instead of 4k + 7.

## 7. Number fields

**Corollary 7.1.** Let K be a number field and put N_K as below. Under the hypotheses of the cited [BK] theorem, HTP_{N_K}(K) is Σ⁰₁-complete.

| Field K | [BK] input | N_K |
|---|---|---|
| Real cyclotomic cubics of conductor 7 and 9 | carrier rank stability, proved there; abc over K | **22** |
| K formally real, disjoint from ℚ(√2), carrier rank stable | abc over K | 22 |
| Same, K not formally real | abc over K | 23 |
| Any K with a rank-stable E/ℚ of positive rank, formally real | abc over K | 15 · 4 + 39 + 2 = **101** |
| Same, not formally real | abc over K | 15 · 5 + 39 = 114 |
| Same, no quadratic subfield | abc over K | 95 (formally real) / 108 |
| ℚ(i) | abc over ℚ(i); Zywina | 9 · 5 + 9 = **54** |

*Proof.* Theorem 3.1 with the widths of [BK]. The real cyclotomic cubics are totally real, hence formally real. Every number field is computable and admissible. ∎

The project's number-field table records definitions of ℤ and O_K only. These are new undecidability rows, not improvements of an existing row. The Gaussian 3k + 8 theorem of [BK] has input projection S_k with ℤ^k ⊆ S_k ⊆ ℤ[i]^k, and is not known to be exact, so it is not used. This is why ℚ(i) costs 54 rather than 23.

## 8. What this does not settle

1. **Quartic.** Theorem 3.1 gives no bounded-degree count, because a quartic compilation of H_a needs a circuit for P_A. Sun–Xie construct P_A effectively, but publish no degree, monomial list or circuit size. A quartic or sextic count from this source is therefore not available. The project's quartic rows (508; 286 under abc) stand.
2. **Effectivity.** The coefficient B of [B110] is ineffective, so the 22-unknown family exists but is not specified. An effective analogue of [B110] would give a specified count.
3. **Below 22.** Every integer input costs three coordinates in [B110] (the input and two point components), and the natural input costs five. A ℤ⁴ or ℤ³ × ℕ source with no sign condition would give 20 or fewer. HTP_4(ℤ) is open.
