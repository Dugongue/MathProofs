# Proofs

"Announced" refers to the Lean statements released by L. Alpöge and collaborator, December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). Following the convention for this collection, they are used as theorems. For the reading of SharpMordellConjecture.lean (pairs (C, x, Δ), bad primes, conductor, ψ-heights, `discHeight`), see the companion package SharpMordellClausesAbcHallAndOptimality, §0.

Notation. For a number field F, d(F) = log|d_F| / [F:Q]. For a reduced divisor D on a curve B over a number field F_0, and t ∈ (B ∖ D)(F), the truncated counting function is

  N^{(1)}_D(t) = (1/[F:Q]) Σ_{l : t meets D mod l} log N l,

computed on a fixed model of (B, D) over O_{F_0} and up to O(1) for the finitely many primes of bad reduction of that model.

## §1. Specialisation inequality (Result A)

Let π: X → B be a relatively minimal semistable fibration over a number field F_0, with fibres of genus g ≥ 2, non-isotrivial, smooth over B ∖ D. Here D is a reduced divisor with δ geometric points and B has genus q. Fix s and take t ∈ (B ∖ D)(F) with [F:Q] ≤ s, and x ∈ X_t(F).

(i) *Conductor of the fibre.* Spread X → B out to O_{F_0, S_0}. For a prime l of F above l_0 ∉ S_0 where t does not meet D mod l, the fibre of the model over the reduction of t is a smooth proper curve. So X_t has good reduction at l, and the section x (a rational point of a proper smooth model) extends to a section, which is étale. Hence

  conductor(X_t, x, ∅) ≤ N^{(1)}_D(t) + d(F) + c_{S_0},

where c_{S_0} = Σ_{l_0 ∈ S_0} log N l_0 / [F_0:Q] bounds the contribution of S_0 uniformly in F.

(ii) *Height.* Apply `SharpMordellAllWith (nestedBound 24)` (part `Comparisons`) with γ = g and n = 1, to any ψ-height h (`IsHeightOfPsi g 1 h`). This gives h(X_t, x) ≤ (1 + 1/(s+1)) conductor + nestedBound 24 s + c_h. Contract the (−2)-curves in fibres to get the stable model X^{st} → B. Its classifying map X^{st} → M̄_{g,1} = (universal curve over M̄_g) pulls back ψ_1 to ω_{X^{st}/B}, and the contraction is crepant. So the ψ-height restricted to X(Q̄) equals h_{ω_{X/B}} + O(1) (weakest step: identification of `IsPsiHeight` with this Weil height). Together:

  h_{ω_{X/B}}(x) ≤ (1 + ε)(N^{(1)}_D(t) + d(F)) + O_{X,s}(1),  ε = 1/(s+1). ∎

## §2. Sterility (Result B)

Let D_1, …, D_δ be the geometric points of D, and m_i ∈ {1, 2, …, ∞} with 1/∞ = 0. Let Π ⊂ (B ∖ D)(Q̄) be a set of points of degree ≤ s with

  N^{(1)}_D(t) ≤ Σ_i (1/m_i) h_{D_i}(t) + O(1) on Π.   (1)

(This is satisfied, for example, by Campana-orbifold points: t meets D_i with multiplicity ≥ m_i at every prime where it meets D_i at all.) By §1, every x over Π satisfies

  h_L(x) ≤ ε' h_{F}(π x) + d(F) + O(1),  with L = ω_{X/B} − (1+ε) Σ_i (1/m_i) F_i,   (2)

where F_i is the fibre over D_i. All F_i are numerically equal to the fibre class F, and ε' accounts for the difference h_{D_i} − h_F = o(h_F) when q ≥ 1.

*The only route from (2) to finiteness is bigness of L.* If L is big, then the height machine gives h_A ≤ c h_L + O(1) outside the augmented base locus of L, for an ample A. Combined with (2) (absorb ε' by replacing L with L − ε'F, which is still big for ε' small), this bounds h_A(x) for x over Π outside a proper closed subset, at fixed field degree.

*Claim: if L is big, then 2q − 2 + Σ_i (1 − 1/m_i) > 0.*

Proof. Semistable and non-isotrivial gives that ω := ω_{X/B} is nef (Arakelov) and big, ω² > 0 (Parshin–Arakelov). Write the big divisor L as L = A + E with A ample and E effective (Kodaira's lemma, Q-coefficients). Since ω is nef and not numerically trivial, ω·A > 0 and ω·E ≥ 0, so L·ω > 0. Now ω·F = 2g − 2, so

  0 < L·ω = ω² − (1+ε)(2g − 2) Σ_i 1/m_i.

The canonical class inequality (Vojta; Szpiro; strict form Tan 1995) gives ω² ≤ (2g − 2)(2q − 2 + δ). Hence

  2q − 2 + δ − (1+ε) Σ_i 1/m_i > 0, that is, 2q − 2 + Σ_i (1 − 1/m_i) > ε Σ_i 1/m_i ≥ 0. ∎

*Π is then already finite, through Sharp Mordell on the base.* Suppose the orbifold (B; m_i) is hyperbolic. Then 2q − 2 + δ > 0, so for t ∈ Π the pair (B_F, t, D_F) is admissible (2q + (δ + 1) > 3). Its conductor is at most N^{(1)}_D(t) + d(F) + O(1). Its ψ-height at t is h_{K_B + D}(t) + O(1), because on the fibre B of the forgetful map M̄_{q,δ+1} → M̄_{q,δ}, ψ_{δ+1} restricts to ω_B(D). Sharp Mordell and (1) give

  (2q − 2 + δ) h_F(t) ≤ (1+ε) Σ_i (1/m_i) h_F(t) + d(F) + o(h_F(t)) + O(1).

So (2q − 2 + Σ(1 − 1/m_i) − ε Σ 1/m_i) h_F(t) ≤ d(F) + o(h) + O(1), with positive leading coefficient once ε = 1/(s+1) is small enough (enlarge s). Therefore h_F is bounded on Π at each field, and Π ∩ B(F) is finite by Northcott. When q = 0 the genus-0 clause of `DiscMordell` is explicit (the height is the projective height of the difference vector), so the bound, and hence Π ∩ B(F), is computable. ∎

Conclusion. Whenever specialisation of Sharp Mordell proves finiteness over Π, the parameter set Π was already finite and, for q = 0, effectively listable. No fibred surface with infinitely many admissible parameters gains anything.

Consistency. If the Claim failed, Sharp Mordell would bound points on surfaces such as y² = f(x) + t g(x) (genus ≥ 2 fibres, parameter t ∈ Z). These carry infinitely many integral points: for every integer x_0 with g(x_0) ≠ 0, choose t with f(x_0) + t g(x_0) a square. The canonical class inequality is exactly what prevents this.

## §3. Pell parameters and other boundary cases (Result C)

* Pell conic Q_d: a² − d b² = 1, d > 1 not a square. Then B = Q_d ≅ P¹ over Q(√d), with points at infinity ∞_± (a = ±√d b). Integral points t = (a, b) ∈ Q_d(Z) do not meet ∞_± modulo any prime outside 2d. So (1) holds with m = ∞ at ∞_±, and with m_i = 1 at every other bad fibre of any family over Q_d. The orbifold Euler characteristic is −2 + 2·1 + Σ 0 = 0: not hyperbolic. By §2 no family X → Q_d of genus ≥ 2 curves (or of pointed genus-0 curves with ≥ 4 points) becomes decidable over the Pell points by specialising Sharp Mordell. This covers the product × Pell systems: the product conditions define the fibre, and the Pell solution is the parameter.
* Parameters t ∈ Z (or O_S) on the line: P¹ with ∞ of multiplicity ∞, giving −2 + 1 = −1. Parameters in S-units: −2 + 2 = 0. Both are sterile. So three-unknown equations F(t, x, y) = 0 over Z fibred in genus ≥ 2 curves over the t-line are not decided by Sharp Mordell, and the bounds on the least undecidable number of unknowns over Z are unchanged.
* Denef's encodings over Z[z] and C[z] are indexed by Pell-torus points (a_n, b_n) with a_n + b_n √(z² − 1) = (z + √(z² − 1))^n, specialised at integers. In the language above they are parametrised by the boundary case of the first bullet, and §2 is consistent with their undecidability. Over C[z] no number-field statement applies at all.

## §4. Pell values that are perfect powers (Result D)

Let d > 1 be a non-square, m ≥ 2, and x² − d y² = 1 with y = w^m, w ≥ 2. Then x² = 1 + d w^{2m} with gcd(1, d w^{2m}) = 1. Apply the genus-0, four-point clause of `DiscMordell` (which is uniform abc; companion package §1) over Q with ε = 1/(s+1):

  log(x²) ≤ (1+ε)(log rad(d) + log w + log x) + C(ε).

Use log x² ≥ log d + 2m log w, log x ≤ ½ log d + m log w + ½ log 2, and rad(d) ≤ d:

  (m − 1 − ε(m+1)) log w ≤ (1/2 + 3ε/2) log d + C′(ε).

Hence log y = m log w ≤ (m/(2(m − 1)) + O(ε)) log d + C″(ε). This is (1 + O(ε)) log d for m = 2 and (3/4 + O(ε)) log d for m ≥ 3.

Regulator form. Let ε_d = x_1 + y_1 √d be the fundamental unit and R_d = log ε_d. Every solution has y ≥ y_1, and log y_1 = R_d − ½ log d + O(1). So a Pell y-value that is an m-th power, m ≥ 3, forces R_d ≤ (5/4 + O(ε)) log d + C. For squares it forces R_d ≤ (3/2 + O(ε)) log d + C. The same argument over a number field F of degree ≤ s, with d ∈ O_F, adds the term (1+ε) d(F). In orbifold terms this is the hyperbolic base of §2: multiplicity m at the two points b = 0 of the conic, −2 + 2 + 2(1 − 1/m) > 0.

Status and comparison. For a fixed d, finiteness and effectivity of perfect powers in Pell sequences are unconditional (Pethő; Shorey and Stewart, via linear forms in logarithms). The case m = 2 is Ljunggren's equation x² − d y⁴ = 1. What the announced statement adds is the bound polynomial in d and uniform in m. ∎

## §5. What does change (Result F)

On a fibre X_t of a plane family G(t; u, v) = 0 with coefficient height H_t ≍ h(t), Plane gives h(x) ≤ (15δd)^{2·10^9 d}(1 + H_t + log|d_F|) + const. Sharp Mordell gives h_{ω}(x) ≤ (1+ε)(N^{(1)}_D(t) + d(F)) + O(1), and N^{(1)}_D(t) ≤ δ h(t) + O(1). Converting h_ω to coordinates costs a factor depending only on the family (ω_{X/B} + cF is ample on the stable model after contracting (−2)-curves). The per-fibre search space therefore has size polynomial in rad(Disc(t)) with an exponent depending only on the family, against an exponent (15δd)^{2·10^9 d} for Plane. The set of decidable problems does not change.
