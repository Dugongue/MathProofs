# Proofs

## 0. Normalisations

For E/K and a divisor class L of degree D ≥ 1, every Weil height h_L satisfies

  lim_n h_L(nP)/n² = D·ĥ(P),

where ĥ = ĥ_{(O)} is the canonical height of the divisor (O), ĥ(P) = ½ lim h(x(nP))/n².

Reason: write L_sym = (L + [−1]*L)/2. It is symmetric of degree D, so it is algebraically equivalent to D·(O) and differs from it by a 2-torsion class, whose canonical height vanishes. The quadratic part of h_L is ĥ_{L_sym} = D·ĥ.

**Petsche's normalisation.** Petsche (arXiv math/0508160) uses Silverman's Néron local heights (*Advanced topics*, VI.1). The two normalisations in common use differ by a factor 2. To be safe, every lower bound below is stated with a spare factor 2: we use only ĥ ≥ ½ĥ_Petsche.

The Szpiro ratio is σ_E = log|NΔ_E|/log|N f_E| when E has a bad place, and σ_E = 1 otherwise (Petsche's convention).

**Petsche's results (opened).** Here c₁ = 134861 and c₂ = 104613.
- Theorem 1: |E(k)_tors| ≤ c₁dσ² log(c₂dσ²).
- Theorem 2: ĥ(P) ≥ log|NΔ| / (10^{15} d³ σ⁶ log²(c₂dσ²)) for non-torsion P.
- Proposition 7: #{P : ĥ(P) ≤ log|NΔ|/(2^{13}·3·dσ²)} ≤ c₁dσ² log(c₂dσ²).

These constants decrease in σ, so any upper bound for σ may be substituted.

## 1. Item 1 (statement 31 at g = 1)

In `LangSilvermanConjecture.lean`:

`LangSilverman := ∀ K A m (c : Embedding A m), dim A ≠ 0 → ∀ P, Generates {P} → Below A (B·c.canon P)`, with B = (2[K:Q])^{ack 32 (dim A)}.

`Below A H` says three things:
- 1 ≤ H;
- some finite set S of places, outside which A has good reduction, has Σ_{w∈S} log Nw ≤ H;
- for every regular top-form model ω, relFaltingsHeight(ω) ≤ [K:Q]·H, together with degree bounds on Néron and semistable multipliers.

relFaltingsHeight is the Arakelov degree of the Hodge bundle with the finite part taken as an infimum over finite extensions. It is d times the stable Faltings height.

**Lemma 1.1.** For A = E an elliptic curve, Generates{P} ⇔ P has infinite order.

Proof:
- (⇐) The set module{P} contains ZP, which is infinite. Every non-empty open O ⊆ E is cofinite, so it contains some kP. Take n = 1 and Q = kP.
- (⇒) If P is torsion, module{P} ⊆ End(E)·P ⊆ E[ord P] is finite. For any n ≠ 0, the points Q with nQ in a finite set form a finite set. So the condition fails for O equal to the complement of that set. ∎

Apply 31 with the Weierstrass embedding E ⊆ P² (three standard charts; degree D = 3). Then c.canon = 3ĥ by §0. For non-torsion P, `Below E (3Bĥ(P))` gives

  3Bĥ(P) ≥ max{1, Σ_{w bad} log Nw, h_F(E)}.

That is item 1. The constant 1/(3B_d) depends on d only. As a function of d it is a polynomial of fixed degree ack(32, 1). ∎

**Remark.** Lang's conjecture in the form ĥ ≥ c·log|NΔ| follows up to constants from max{h_F, Σ log Nw}. By the classical comparison of Faltings height and log|NΔ| (via |Δ(τ)|(Im τ)⁶ bounded above on the upper half plane, and Ogg's formula for the non-semistable defect; cited by name), log|NΔ| ≤ 12d·h_F + O(Σ_{w|f} log Nw + d). We do not need this form.

## 2. Item 2 (statement 8, over Q)

`OverRationals` with n = 0 applies to the globally minimal model of every E/Q. Here:
- ε = 1/6, so 1 − 5ε = 1/6 and 1/(2(1 − 5ε)) = 3;
- K₀ = tower(3, 150) = 2^{2^{2^{150}}}, so log K₀ = 2^{2^{150}} log 2;
- B = 6(K₀(36N)^{7/6})³ = 6K₀³(36N)^{7/2}.

From 1728|Δ| ≤ B¹²:

  log|Δ| ≤ 42 log N + 36·2^{2^{150}} log 2 + 12 log 6 + 42 log 36 − log 1728.

Every E/Q has N ≥ 11. Divide by log N ≥ log 11:
- 36 log 2/log 11 = 10.406…;
- (12 log 6 + 42 log 36 − log 1728)/log 11 ≤ 68.6.

So σ_E ≤ 42 + 68.6 + 10.41·2^{2^{150}} ≤ 11·2^{2^{150}} =: σ₀.

Petsche's Theorem 2 with d = 1 and σ ≤ σ₀ gives ĥ_Petsche(P) ≥ log|Δ| / c_*, with c_* = 10^{15} σ₀⁶ log²(c₂σ₀²). Put X = 2^{150}:
- log(c₂σ₀²) ≤ 2X log 2 + log(104613·121) ≤ 2X, since 1.39X + 16.4 ≤ 2X;
- so log² ≤ 4X² = 2^{302};
- σ₀⁶ = 11⁶·2^{6X} ≤ 2^{21}·2^{6X};
- 10^{15} ≤ 2^{50}.

Hence c_* ≤ 2^{6X + 373}, and 2c_* ≤ 2^{6X + 374} ≤ 2^{8X} = 2^{2^{153}}. With the spare factor 2 of §0:

  ĥ(P) ≥ 2^{−2^{153}} log|Δ_E| ≥ 2^{−2^{153}} log N_E.

The second inequality holds because N | Δ for semistable curves, and in general v_p(Δ) ≥ f_p by Ogg's formula (Petsche §2, eq. (9)). ∎

## 3. Item 3 (statement 7, over K)

`OverField` with m = 0 gives `SzpiroFieldSharpWith C`:

  logMinDisc ≤ 7(logTameCond + log|D_F|/d) + C(d, 0),

where:
- logMinDisc = (1/d)Σ_w v_w(Δ_min) log Nw = log|NΔ_E|/d;
- logTameCond = (1/d)Σ_w min(f_w, 2) log Nw ≤ log|N f_E|/d;
- C(d, 0) = 7·2^{2^{(d+3)!^{160}·42²}} + 72.

So log|NΔ| ≤ 7 log|N f| + 7 log|D_K| + d·C(d, 0). If E has a bad place, then log|N f| ≥ log 2, which gives σ_E ≤ σ_K := 7 + (7 log|D_K| + dC(d, 0))/log 2. Petsche's Theorems 1 and 2 with σ ≤ σ_K give item 3, with the spare factor 2 in the height bound. If E has everywhere good reduction, log|NΔ| = 0 and the height bound is empty. Petsche's Theorem 1 with σ = 1 still gives |E(K)_tors| ≤ c₁d log(c₂d). ∎

## 4. Item 4 (counts over Q)

Let μ = 2^{−2^{153}} log N_E. By item 2, the free part Λ = E(Q)/tors ≅ Z^r, with norm √ĥ, is a lattice in R^r whose non-zero vectors have norm ≥ √μ.

Packing argument: balls of radius √μ/2 around the points of norm ≤ √T are disjoint and lie in the ball of radius √T + √μ/2. So there are at most ((√T + √μ/2)/(√μ/2))^r = (1 + 2√(T/μ))^r of them. Each point of Λ has #E(Q)_tors ≤ 16 preimages (Mazur). Since 2/√μ = 2^{2^{152}+1}/√(log N), item 4 follows.

**`HeightGap` (ii) over Q.** Let Γ ⊆ E(Q) have rank ≤ r. For any embedding c of degree D, canon_c = Dĥ ≥ ĥ, so the set in (ii) lies in {P ∈ Γ : ĥ(P) ≤ T}, which has at most 16(1 + 2√(T/μ))^r elements.
- For T = 0 this is at most 16 ≤ B.
- For T ≥ 1: ⌊√(BT)⌋ ≥ √(BT) − 1 ≥ 2√(T/μ), because √B = 2^{ack(32,1)/2} exceeds 2/√μ + 1 = 2^{2^{152}+1}/√(log 11) + 1 by an immense margin.

So 16(1 + 2√(T/μ))^r ≤ B(⌊√(BT)⌋ + 1)^r. ∎

## 5. Item 5 (the packing claim)

AnnouncedHeightLowerBoundsTorsionAndRanks, Proposition 1′, says: "the standard packing bound then gives at most (1 + 2√(BT))^r images … So `HeightGap` (ii) is the packing consequence of (i) with the torsion bound built in. PROVED (elementary)."

The packing bound is #tors·(1 + 2√(BT))^r. Clause (ii) is B(⌊√(BT)⌋ + 1)^r. For BT ≥ 1:

  (1 + 2x)/(⌊x⌋ + 1) → 2 as x → ∞.

So the packing bound implies (ii) for all T only when #tors·2^r ≤ B (up to the floor), that is, r ≤ log₂(B/#tors).

For larger r, consider abstract lattices Λ of rank r with minimum norm ≥ 1/√B. With R = √(BT) → ∞, #{v : |v| ≤ √T} ∼ Δ(Λ)·(2R)^r, where Δ(Λ) is the packing density of Λ. So "(i) ⇒ (ii) for every lattice of rank r" forces sup_Λ Δ(Λ) ≤ B·2^{−r}.

Whether lattice packing densities obey this for r > log₂ B is open. The best upper bound, Kabatiansky–Levenshtein, is 2^{−(0.599+o(1))r}. The best constructions reach only about c·r·2^{−r} (Minkowski–Hlawka and refinements). So the deduction in Prop. 1′ is unjustified in that range. Clause (ii) is then an independent assertion. It is not refuted, and for E/Q it holds given 8 (item 4). ∎

## 6. Item 6 (comparison)

- Route 31: c^{−1} = 3(2d)^{A}, with A = ack(32, 1).
- Route 7: c^{−1} ≈ 2·10^{15}d³σ_K⁶ log²(c₂dσ_K²), with σ_K ≈ (7 log|D_K| + d·C(d, 0))/log 2.

Route 7 gives the larger constant iff 6 log σ_K + O(log d + log log σ_K) < A log(2d). Here log C(d, 0) ≈ 2^{(d+3)!^{160}·1764} log 2. So it suffices that 2^{(d+3)!^{160}·1764} ≤ A/12 and log log|D_K| ≤ A/12.

Since A = ack(32, 1) exceeds every tower of twos of any height one could write down, both conditions hold for every field that can be written down. Route 31 wins only for fields of degree or discriminant beyond that range. Its virtue is uniformity: it gives a Lang constant independent of D_K, which route 7 does not.

Torsion:
- Merel–Parent: unconditional, independent of D_K, at least exponential in d.
- Petsche + 7: polynomial in log|D_K|, tower-type in d.
- 32 and 31: (ack(6, 10)·d)^{ack(6, 10)} and (2d)^{ack(32,1)}, polynomial in d with absurd exponents.

None dominates the others for all (d, D_K). ∎
