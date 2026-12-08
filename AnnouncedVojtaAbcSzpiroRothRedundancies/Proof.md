# Proofs

Notation: h is the absolute logarithmic Weil height. For x ∈ F∖{0,1}, rad(x) = (1/d) Σ log N v, summed over the finite v with ord_v x ≠ 0 or ord_v(x−1) ≠ 0 (this is `logarithmicRadical`), and logRoot F = log|D_F|/d with d = [F:Q]. tower(h, x) is the announced `tower`.

## 1. Redundancy inside the abc files

(a) `RelativeAt r n C E` at k = Q. Here discr Q = 1 and finrank Q Q = 1, so the k-term is C·(0 + (1+0)^E) = C. With C = 2^2^((r+3)!^160 (n+2)^2), this is literally `SharpInequalityAt r (1/(n+1)) C`, the `SharpInequalityFixedDegree` instance. In both files 1/(n+1) is real division, because the expected type is ℝ.

(b) `SlopeOneExplicit` at t is `AllFieldsAt (1+1/(t+1)) B C E` with B = 2^(2^13(t+2)), C = 2^2^(2^16(t+2)) = tower(2, 2^16(t+2)), and E = 2^(2^13(t+2)). The right-hand side is (1+ε) rad + B·logRoot + C(1+log d)^E. Since logRoot ≥ 0 and B ≤ C, this is ≤ (1+ε) rad + C(logRoot + (1+log d)^E), which is the right-hand side of `InequalityFixedDegree` at t.

(c) `SharpInequalityAt d ε C` is monotone in C. Also tower(2, X) ≤ tower(3, Y) whenever X ≤ 2^Y, and here X ≤ Y for d ≥ 1. Degree 0 is vacuous.

## 2. ConstantComputable

The constant szpiroFieldSharpConst(sharpConstant)(d, m) = 7·tower(100(d+1), d+36m+40) + 72 is a composition of primitive recursive functions, so it is computable.

## 3. abc_F ⇒ Szpiro_F (OverField)

Fix W/F with Δ ≠ 0 and c4, c6 ≠ 0. (If c4 = 0 or c6 = 0, then j ∈ {0, 1728}. The reduction is potentially good everywhere, ord_v Δ_min ≤ 10 at v ∤ 6, and the wild part is bounded, so logMinDisc ≤ 5·logTameCond + O(1), which is far below the right-hand side.)

The point P = (c4³ : c6² : 1728Δ) ∈ P² does not depend on the model: rescaling multiplies every coordinate by u^12. Let H = h(P). At a finite v, take a local minimal model with ords α_v, β_v, δ_v and γ_v = min(3α_v, 2β_v, δ_v + ord_v 1728).

- Product formula on c4³ and on Δ: Σ_{v fin}(3α_v − γ_v) log Nv ≤ dH, Σ_{v fin}(2β_v − γ_v) log Nv ≤ dH, and Σ_{v fin}(δ_v + ord_v 1728 − γ_v) log Nv ≤ dH. Hence logMinDisc ≤ H − log 1728 + (1/d) Σ γ_v log Nv.
- Take x = c4³/(1728Δ). Since c6² = c4³ − 1728Δ, h(x) ≥ H − log 2. The places counted in rad(x) are those where the three coordinates have unequal ords: bad places, places above 6, and good places dividing c4c6. At good v we have γ_v = 0, so (1/d)Σ_good (α_v + β_v) log Nv ≤ (5/6)H − (1/d) Σ_bad [(3α_v − γ_v)/3 + (2β_v − γ_v)/2] log Nv.
- abc gives H − log 2 ≤ (1+ε)[(5/6)H + (1/d)Σ_bad (1 − α_v − β_v + 5γ_v/6) log Nv + log 6 + logRoot] + C.
- Put M = 6(1+ε)/(1−5ε). Then logMinDisc ≤ M[(1/d)Σ_bad(1 − α − β + 5γ/6) log Nv + logRoot + log 6] + (6/(1−5ε))(C + log 2) − log 1728 + (1/d)Σ γ_v log Nv.

Per bad v ∤ 6 the coefficient of log Nv/d is M(1 − α − β) + γ(5M/6 + 1). We need this to be ≤ M·condExp_v.
- Multiplicative reduction: γ = 0, and the coefficient is ≤ M.
- Additive reduction: since M ≥ 6 we have 5M/6 + 1 ≤ M, so it suffices that γ ≤ α + β + 1. If β ≥ 2α or β ≤ α + 1 this is immediate. Otherwise α + 2 ≤ β ≤ 2α − 2 forces α ≥ 4 and β ≥ 6, which contradicts minimality at v ∤ 6.

At v | 6 the defect is O(e_v), so its total contribution is O(log 6). This is the weakest step.

With ε = 1/(36m+41): M = 6 + 1/(m+1) exactly, and 6/(1−5ε) ≤ 41/6 < 7. So the additive constant is at most 6.84·C + O(1) ≤ 7C + 72. The O(1) is absorbed by the slack 0.16·C, which is astronomically large. Finally sharpConstant(d, n) = tower(100(d+1), d+n) ≥ the FixedDegree constant (§1(c)).

## 4. OverRationals

This is the same computation over Q with the global minimal model and the archimedean size X = max(|c4|³, c6², 1728|Δ|). The rational abc constant at index n+5 (ε = 1/(n+6)) gives X^((1−5ε)/6) ≤ K·(6 rad Δ)^(1+ε)·∏_p p^(γ_p − (α_p+β_p)(1+ε)). At additive p ≥ 5, the factor p^(1+ε) needed is supplied by N_p = p² (the check is the same γ ≤ α + β + 1). This yields X ≤ B^12 with B = sizeRoot. The factors 6^12 and 36 are meant to cover p = 2, 3; that part was not checked.

## 5. Vojta on P¹ ⇒ abc_F

Data over k = Q:
- Charts U0 = A¹ (coordinate t) and U1 = P¹∖{0} (coordinate 1/t); q = s = 1.
- Equations: K on U0 is 1, on U1 is t². D on U0 is t(t−1), on U1 is (t−1)/t². A on U0 is 1, on U1 is 1/t.
- Sections σ = (1, t), m = 1, φ = 1.
- All annihilating integer polynomials have degree ≤ 3 and coefficient sum ≤ 8, so g = 3. The polynomial X T² − T + 1 forces g ≥ 3.

Weil functions are the standard λ_a = log⁺(1/|t−a|_w) and λ_∞ = log⁺|t|_w. They satisfy HasModulus with N = (e!)², because on a chart with |coordinate|_w ≤ bound_w(e!) the discrepancy is ≤ 2 log bound_w(e!).

For x ∈ F, the left-hand side lK + lD has height ≥ h(x) − log 2, and truncatedCount with S = ∅ is exactly rad(x). lA has height h(x).

Apply clause 1 with r = d, ε' = 1/(n+2) (so ⌊1/ε'⌋ = n+2 and (1−ε')^{-1} = 1 + 1/(n+1)), and B = threeFold(3+d, n+2). The exceptional set at level e = max(fiveExponentials 3, B) consists of {0, 1, ∞} together with the algebraic numbers whose minimal polynomial divides a nonzero H with deg H ≤ e and L(H) ≤ 2^e. Those have h ≤ e log 2.

Hence h(x) ≤ (1 + 1/(n+1))(rad(x) + logRoot F) + C_V with C_V ≤ 2(e log 2 + B + 9·2e log e + 3) ≤ e².

## 6–8. Comparisons

- fiveExponentials 3 = tower(5, 1.024·10^19).
- threeFold(d+3, n+2) = tower(3, (n+4)^(2^(2·10^15(d+4)^5))) ≈ tower(5, 2·10^15(d+4)^5).
- Announced abc constants are at most tower(3, (d+3)!^(80(d+1))(n+2)^(d+1)).
- sharpConstant(d, n) ≥ tower(200, n+1) > C_V(d, n)².

For Ridout from Vojta, take D = (α) + (0) + (∞). Then K + D has degree e = deg f, and N^{(1)}_{S^c} ≤ h_D − m_S(D). This gives m_S(D, x/y) ≤ (2+ε')h + err, where err contains 2Σ_{l∈S} log l, and m_S contains −log|α − x/y| − Σ_l log(|x|_l |y|_l). The data size is g ≥ deg f + log₂ L(f) − O(1), because the equation of (α) must satisfy an integer polynomial f(T − X).
