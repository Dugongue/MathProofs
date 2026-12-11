# Proofs: the auxiliary hypotheses of the conditional ℤ-in-ℚ rows, ordered by implication

Throughout, K = ℚ(√2), E : y² = x³ − (3−√2)² x over K, and P is the generator of the cyclic carrier used by the ℤℚ Diophantine Project (Sun–Li, Hexagon 2612.00115, §2; the project's rank-one description E(K) = ℤR₀ + E(K)[2] with R₀ = (1+√2, 2√2)). For a nonzero integer c, Q_c = [c]P, and y(Q_c) = y₀ + y₁√2 with y₀, y₁ ∈ ℚ.

"Alpöge's" means the conjunction of the 41 supplied statements, used as named inputs, interpreted in their standard settings (the convention of the project's regime note of 8 December 2026). In particular we use only three of them:

- **AbcInequalityFields**: abc over a number field L in the normalized truncated-height form: for every ε > 0 there is C_{L,ε} with h(a:b:c) ≤ (1+ε) 𝒩(rad(abc)) + C_{L,ε} for a + b = c in L^×, where 𝒩 is the normalized log-norm of the radical ideal (finite places only, outside a fixed finite set).
- **AbcInequalityRationals**: ordinary rational abc.
- **EffectiveMordell / EffectiveMordellSharp** (superelliptic component), with explicit dependence on the discriminant of the field of definition of the point.

We state the inputs we use in this form. If the supplied formalization of AbcInequalityFields differs from it (for example, by restricting the field or the normalization), Theorem 1 has to be restated with the hypothesis "abc over ℚ(√2)" in place of "Alpöge's". The rest is unaffected.

## 1. The hypotheses

For a good unramified odd rational prime p ∉ S, let a_p(c) = max over 𝔭 | p of max(0, −v_𝔭(x(Q_c))/2), the maximum formal depth, with v_𝔭(p) = 1.

- **(SD)** log R_max(c) ≥ |c| for large |c|, where R_max(c) is the product of the p ∉ S with a_p(c) = 1.
- **(OM_d)** 𝓜_d(c) := Σ_{p∉S, 1≤a_p(c)≤d, a_p(c) odd} a_p(c) log p ≥ C₀|c|^η for |c| ≥ c₀, for some fixed d ≥ 1, η > 0, C₀ > 0.
- **(WM)** For some fixed odd s ≥ 1, ε ∈ {1,2}, C, η > 0 and every large |c| with ℓ := y₀^s + ε y₁^{s+2} ≠ 0: L_s(c) := Σ_{p∉S, v_p(ℓ)<0 odd} log p ≥ C|c|^η. (Whether L_s weights by depth or not is immaterial below: our lower bound holds for the unweighted sum.)
- **(LT6)** h(u) ≤ A log|sf(F(u))| + C for all u ∈ ℚ with F(u) ≠ 0, where F(U) = ∏_{i=1}^{6}(U − i) and sf is the signed squarefree part.
- **(wabc_κ over L)** the abc inequality over L with 1+ε replaced by a fixed κ > 1.

## 2. Theorem 1 (the odd-mass hypotheses follow from field abc)

**Theorem 1.** abc over K ⇒ (wabc_κ over K) for every κ > 1 ⇒ (SD) for κ < 3/2 ⇒ (OM₁) ⇒ (WM) with s = 5. In particular, Alpöge's ⇒ (SD), (OM), (WM).

*Step 1: abc ⇒ wabc_κ.* Take ε = κ − 1.

*Step 2: wabc_κ over K with κ < 3/2 ⇒ (SD).* This is the project's duplication-mass theorem (papers/elliptic_divisibility/duplication_mass_and_bounded_quotients_20261124, §§1–2). We checked each step and record it here. Write P = [2]R. Apply wabc_κ to t_n = x([n]R)²/D, D = (3−√2)². The map x ↦ x²/D is a Belyi map of degree four whose fibres over {0, 1, ∞} are exactly E[2]. At a good prime outside S and the primes over D, a contact of t_n with {0, 1, ∞} is equivalent to [n]R reducing into E[2], hence to [n]P = [2][n]R reducing to O. So the truncated count of t_n is 𝒩(rad 𝔅_n) + O(1), where 𝔅_n is the denominator ideal of [n]P. Canonical-height comparison gives h(t_n) = q n² + O(1) with q = 4ĥ(R). wabc gives 𝒩(rad 𝔅_n) ≥ κ^{-1} q n² − O(1). The full norm satisfies 𝒩(𝔅_n) ≤ q n² + O(1). At a rational prime where some local exponent is at least 2, the full weight is at most three times the surplus (split profile (b,1): b + 1 ≤ 3(b−1) for b ≥ 2; otherwise factor 2). Hence

log R_max(n) ≥ 3𝒩(rad 𝔅_n) − 2𝒩(𝔅_n) − O(1) ≥ (3/κ − 2) q n² − O(1),

which is positive and quadratic for κ < 3/2. Since P on the cyclic carrier is a fixed nonzero multiple of the generator used for the definition of a_p, passing to that subsequence of indices costs only a fixed set of primes, and (SD) follows.

*Step 3: (SD) ⇒ (OM₁).* 𝓜₁(c) is exactly log R_max(c), up to the fixed set S. Take d = 1, η = 1.

*Step 4: (OM_d) ⇒ (WM) with s = 6d − 1.* This is the project's argument (folded_odd_mass_20261202, README §1). We give it in full. Let p ∉ S contribute to 𝓜_d(c), with odd depth a ≤ d. The basis 1, √2 is unramified with unit discriminant at p, so min(v_p(y₀), v_p(y₁)) equals the minimum of the slot valuations of y, which is −3a. If v_p(y₁) = −3a, then v_p(y₁^{s+2}) = −3a(s+2) < s·v_p(y₀), because v_p(y₀) ≥ −3a. If instead v_p(y₁) ≥ −3a + 1 and v_p(y₀) = −3a, then v_p(y₀^s) = −3as. We need −3as < (s+2)(−3a+1), i.e. 6a < s + 2, which holds since s = 6d − 1 ≥ 6a − 1. In both cases v_p(ℓ) is a negative odd multiple of 3a, because a, s and s+2 are odd. So every prime counted in 𝓜_d(c) is counted in L_s(c), and

L_s(c) ≥ Σ log p ≥ 𝓜_d(c)/d ≥ (C₀/d)|c|^η.

(The guard ℓ ≠ 0 is part of (WM).) ∎

## 3. Theorem 2 (LT6 from ordinary abc, and from effective Mordell)

**Theorem 2.** (a) Ordinary rational abc ⇒ (LT6), with any A > 1/2. (b) The superelliptic component of EffectiveMordellSharp ⇒ (LT6).

*Proof of (a).* We check the project's sketch (statement-bundle audit of 8 December 2026, §1) in full. Let u = a/b in lowest terms, b > 0, and N = ∏_{i=1}^{6}(a − ib). The binary form G(a,b) = b·∏(a − ib) has degree 7 with distinct roots in P¹(ℚ). The abc binary-form inequality (Langevin, deduced from abc by Belyi's map; this is how the project uses it) gives log rad(G(a,b)) ≥ (7 − 2 − ε)h(u) − O(1). Since log rad b ≤ log b ≤ h(u), we get log rad N ≥ (4 − ε)h(u) − O(1). Write |N| = s·m² with s = |sf(N)|. Every prime of rad N divides s or m, so log rad N ≤ log s + log m = (log s + log|N|)/2. With log|N| ≤ 6h(u) + O(1): since F(u) = N/b⁶ and b⁶ is a square, sf(F(u)) = sf(N) and log|sf(F(u))| = log s ≥ 2 log rad N − log|N| ≥ 2(4−ε)h(u) − 6h(u) − O(1) = (2 − 2ε)h(u) − O(1). So (LT6) holds with A = 1/(2−2ε). ∎

*Proof of (b).* The curve C_d : d w² = F(u) is a quadratic twist of the genus-2 curve w² = F(u). A rational u with F(u) ≠ 0 gives the point (u, √F(u)) on w² = F(u), defined over L_u = ℚ(√sf(F(u))), whose discriminant satisfies |disc L_u| ≤ 4|sf(F(u))|. The superelliptic effective-Mordell statement bounds h(u) by a fixed multiple of 1 + log|disc L_u|, with constants depending only on the fixed polynomial F and on the degree, which is at most 2. This is (LT6). (This is the project's derivation. We record it only to place (LT6) in the implication order.) ∎

## 4. Theorem 3 (the dominance relations this gives)

**Theorem 3.** Under Alpöge's, each of the following rows of the ℤℚ records table is a valid result:

- WM: 16 total variables, unrestricted degree.
- OM: 20 (the 18 in its mixed-pole variant).
- SD and weak-abc-over-K: the 19/21 and 21/23 Lucas-free alternatives.
- LT6: 14 total variables.
- Fixed genus-seven twist height: 95 total variables, quartic.
- Weak rational abc, κ = 121/100 and 16/15: 11 total variables.

Each is dominated by the Alpöge-regime rows of the same degree restriction: 11 unrestricted, 43 quartic, 33 sextic. Under ordinary rational abc alone, the LT6 row (14) and the weak-abc rows are dominated by the ordinary-abc 11.

*Proof.* Each of these constructions uses its named extra hypothesis together with the retained inputs. Theorems 1 and 2, AbcInequalityRationals (⇒ weak rational abc, κ > 1), and EffectiveMordell (⇒ the fixed-curve quadratic-discriminant height bound used by the 95 row, as recorded in the bundle audit §2) supply those hypotheses. Dominance is a comparison of integers within one degree class. ∎

## 5. What this does not do

1. **No count moves.** Theorem 3 only re-files rows that already exceed the record of the stronger regime. In the weaker regimes (WM alone, OM alone, LT6 alone, weak abc alone) the rows stand as they are.
2. **The converse is open.** We do not know whether ordinary rational abc implies (WM) or (OM). The duplication argument needs abc over K, because the elliptic divisibility sequence lives over K. Neither norms nor rational components give a three-term relation over ℚ. If rational abc ⇒ (WM) could be proved, the 16 row would fall under ordinary abc, where it is still dominated by 11.
3. **Number fields.** Bhargava–Burungale (2612.08971) prove that ℤ is Diophantine in every number field K assuming abc over K. This needs no rank-stability premise, whereas every number-field row of the records table carries a rank or carrier-stability premise. Their count is not evaluated, so this gives a new hypothesis regime ("abc over K only") with a finite but unevaluated count, not a better number.
4. **Degree at eleven variables under ordinary abc.** The denominator-prime discard that took the Alpöge-regime degree from 30,977 to 26,369 does not transfer to the fourth-power ordinary-abc anchor with the published estimates. Discarding the consumed primes in den(X) costs up to log rad den(X) ≤ h(X). With M = B + X⁴ + T⁴ one has d_M ≤ log rad den(X) + H/4, so R₀ ≥ (893/500 − 2/5)H − (13/5)·log rad den(X). Against the p³ comparison 3R₀ ≤ h(X) + log(1+|m|), and with only h(X) ≤ (1001/997)H available, the worst-case coefficient is 3(1.386 − 2.6·1.004) − 1.004 < 0. A sharper control of squarefree input denominators, or a Vojta-type signed anchor, would be needed. This is a limit of the method, not a theorem about degrees.
5. **Lower bounds.** We checked whether "at most three total variables" or "degree at most three" could be newly excluded. Both are already proved in the project's negative results (lower_bounds_20261109_v15: at least three coordinates, degree at least four, five coordinates for quadratic systems and for nonnegative quartics). The proof uses Siegel's theorem and Kollár's unirationality theorem for non-cone cubic hypersurfaces (Kollár, arXiv math/0005146, Theorem 2). Under Alpöge's we found no way to push the coordinate bound from 3 to 4. The surviving surfaces are elliptic or conic fibrations whose rational fibres are soluble exactly over the integers, and Vojta's inequality does not exclude them: K + D is a multiple of a fibre, hence not big.
