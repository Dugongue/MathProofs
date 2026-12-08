# Proofs

## 0. Statements used

`EffectiveSubspace.lean` (exists_hyperplane_of_singleBound), read exactly (see also the companion package
EffectiveMahlerFractionalPartsAndIdealWaring, §0): number field F, dimension r ≥ 2, forms L_1..L_R ∈ F^r, finite set T
of finite places, at each infinite place w and each v ∈ T a choice of r linearly independent forms. If x ∈ F^r ∖ {0}
satisfies

  (hle) ∏_{w|∞} ∏_i (|L_{w,i}(x)|_w / max_j |x_j|_w)^{m_w} · ∏_{v∈T} ∏_i |L_{v,i}(x)|_v / max_j |x_j|_v ≤ H(x)^{−(r + 1/(t+1))},

where H(x) = ∏_{w|∞} max_j |x_j|_w^{m_w} · ∏_{v finite} max_j |x_j|_v is the relative multiplicative height, and

  (hlt) h(x) > singleBound(r, R, [F:Q], t) · (1 + h(L) + log|D_F| + Σ_{v∈T} log Nv),

then x lies on a hyperplane b·x = 0 with b ≠ 0 and h(b) ≤ 4^r (r+1)² (1 + h(L)).

`SkolemProblem.lean` (SkolemZeroSet): the zero set of any integer LRS is computable as a finite set plus finitely many
arithmetic progressions. By the norm-and-scale reduction (companion package
LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity, Theorem 3 Steps 2–3) the same holds for every exponential
polynomial Σ c_i β_i^n with c_i, β_i in a number field.

## 1. Setting

G_n = Σ_{i=1}^k g_i α_i^n, an integer LRS with separable characteristic polynomial (so the g_i are constants in the
splitting field), α₁ > |α_i| for i ≥ 2, g₁ ≠ 0, k ≥ 2. The α_i are algebraic integers (monic integer recurrence);
α₁ > 1, since otherwise every conjugate of every root lies in the closed unit disc and Kronecker's theorem would make
the nonzero roots roots of unity, contradicting strict dominance. Put θ = max_{i≥2} |α_i|/α₁ < 1 and
ε_n = Σ_{i≥2} (g_i/g₁)(α_i/α₁)^n, so |ε_n| ≤ C₀ θ^n.

Fix q ≥ 2 and a residue ρ ∈ {0..q−1}; write n = q n' + ρ.

## 2. The expansion

For n large, G_n has the sign of g₁, and a solution of G_n = y^q with y ∈ Z gives |y| = |g₁|^{1/q} α₁^{n/q} (1 + ε_n)^{1/q}
(for q even g₁ > 0 is forced for large n; for q odd y has the sign of g₁). Fix J ≥ 1. Taylor's theorem gives

  (1 + ε)^{1/q} = Σ_{j=0}^{J} binom(1/q, j) ε^j + R_J(ε), |R_J(ε)| ≤ C_J |ε|^{J+1} for |ε| ≤ 1/2.

Expanding ε_n^j by the multinomial theorem and using α₁^{n/q} = α₁^{ρ/q} α₁^{n'}, we get

  y = Σ_{μ∈Λ_J} c_μ γ_μ^{n'} + O(α₁^{n'} θ^{q(J+1) n'}),

where Λ_J = {a = (a₂..a_k) ∈ N^{k−1} : Σ a_i ≤ J}, γ_a = α₁ ∏_{i≥2} (α_i/α₁)^{q a_i}, and c_a ∈ F with
F = Q(α_i, g_i, (±g₁)^{1/q}, α₁^{1/q}) embedded in C by a fixed embedding w₀ (real, the one in which α₁ is the dominant
root). Note F does not depend on J.

*Non-degeneracy splitting.* Let L₀ = |μ(F)| (number of roots of unity in F). Split n' by residue modulo L₀; on each class
n' = L₀ n'' + σ the monomials become (γ_a^{L₀})^{n''} with coefficients c_a γ_a^σ; merge monomials with equal γ_a^{L₀}. After
merging, any two remaining bases have a ratio that is not a root of unity: if γ_a^{L₀}/γ_b^{L₀} were a root of unity,
then γ_a/γ_b ∈ F would be a root of unity, of order dividing L₀, so γ_a^{L₀} = γ_b^{L₀} and the two were merged. Write the
result as y = Σ_{s=0}^{m} c_s β_s^{N} + O(A^N Θ^N), N = n'', A = α₁^{L₀}, Θ = θ^{q L₀ (J+1)}, with β_0 = α₁^{L₀} (the
monomial a = 0) and β_1 = (α₁ (α₂/α₁)^q)^{L₀} among the bases.

## 3. Application of the subspace statement

Let x = (y, β_0^N, …, β_m^N) ∈ F^{m+2}, r = m + 2. T = finite places of F at which some α_i (i.e. some β_s) is not a unit.
Forms: at w₀ use Λ₀ = X₀ − Σ c_s X_{s+1} and X₁, …, X_{m+1}; at every other infinite place and at every v ∈ T use the
coordinate forms. Each choice is linearly independent.

*Finite norms.* For v ∉ T all β_s^N are v-units and y ∈ Z, so max_j |x_j|_v = 1; hence H(x) = ∏_{v ∈ T ∪ ∞} max_j |x_j|_v^{(m_v)}.

*Left side.* By the product formula each S-unit β_s^N has ∏_{v∈T∪∞} |β_s^N|_v^{(m_v)} = 1. So

  LHS = [∏_{v∈T∪∞} |y|_v^{(m_v)}] · (|Λ₀(x)|_{w₀} / |y|_{w₀})^{m_{w₀}} / H(x)^{r}.

Now ∏_{v∈T∪∞}|y|_v^{(m_v)} ≤ ∏_{w|∞} |y|^{m_w} = |y|^{[F:Q]} (finite |y|_v ≤ 1), |y| ≤ 2|g₁|^{1/q} α₁^{n/q} ≤ C₁ A^{N}, and
|Λ₀(x)|_{w₀}/|y|_{w₀} ≤ C₂ Θ^N. So (hle) holds as soon as

  C₁^{[F:Q]} C₂ · A^{[F:Q] N} Θ^N ≤ H(x)^{−1/(t+1)}.                                           (∗)

*Height growth.* log H(x) ≤ N (c₁ + c₂ J) + c₃ with computable c_i independent of J and N (the bases are monomials of
total degree ≤ qL₀J in the α_i^{±1}), and log H(x) ≥ log H(β_0^N : β_1^N) = N h((α₁/α₂)^{q L₀}) ≥ N c₄, c₄ > 0 effective
(α₁/α₂ is not a root of unity since α₁ > |α₂|; Voutier's lower bound for heights).

*Order of choices.* Choose t with (c₂/(t+1)) < ½ q L₀ log(1/θ), then J with
q L₀ (J+1) log(1/θ) > [F:Q] L₀ log α₁ + (c₁ + c₂ J)/(t+1) + 1 (possible by the first choice). Then (∗) holds for all
N ≥ N₁ (computable). Therefore every solution with N ≥ N₁ and h(x) above the (hlt) bound lies on one of the finitely many
hyperplanes b·x = 0 with h(b) ≤ 4^r (r+1)² (1 + h(L)); these b ∈ F^{r} form a computable finite list (Northcott with
explicit counting in F^r). Solutions with h(x) below the (hlt) bound have N ≤ (bound)/c₄; solutions with N < N₁ are finite.

## 4. The hyperplanes

Let b·x = 0, i.e. b₀ y + Σ_s b_{s+1} β_s^N = 0.

*b₀ = 0.* Then Σ b_{s+1} β_s^N = 0 with not all b zero and pairwise non-torsion ratios: a non-degenerate exponential
polynomial that is not identically zero (distinct bases give linearly independent functions of N). By Skolem–Mahler–Lech
its zero set is finite, and by SkolemZeroSet it is computable.

*b₀ ≠ 0.* Then y = E(N) := −Σ (b_{s+1}/b₀) β_s^N and G_n = y^q becomes Φ(N) := G_{q(L₀N+σ)+ρ} − E(N)^q = 0, an exponential
polynomial in N with constant coefficients in F. SkolemZeroSet computes its zero set: a finite set plus progressions on
which Φ vanishes identically; on those progressions G_n = E(N)^q is an identity family.

Collecting the finitely many residue classes (ρ, σ), the finitely many hyperplanes, the small-height and small-N
solutions, Theorem 1 follows. ∎

## 5. Corollaries 2 and 3

Pethő's Theorem 4 (2001; after Shorey–Stewart 1983), unconditional and effective via Baker–Waldschmidt bounds: under
simple roots and α₁ > |α₂| ≥ |α_i|, every solution of G_n = y^q with |y| ≥ 2 has q < c₂, c₂ explicit. Applying
Theorem 1 to each q < c₂ gives Corollary 2.

For Corollary 3, Pethő's proof of his Theorem 6 (Section 2.2 of his 2001 paper) shows, by an algebraic argument that uses
no subspace theorem (van der Poorten–Schlickewei growth, the S-unit structure of an identity, and comparison of moduli
of the three conjugate roots), that for a third-order recurrence with irreducible characteristic polynomial and a
dominating root there is no progression on which G_n = H_n^q identically with H an LRS of algebraic numbers and q ≥ 2.
Our identity families are of exactly this form (E(N) is an LRS in N over F). Hence no identity families occur and the
set of perfect powers is finite and computable. The Tribonacci sequence T₀ = T₁ = 0, T₂ = 1, T_{n+3} = T_{n+2} + T_{n+1} + T_n
has characteristic polynomial X³ − X² − X − 1, irreducible with dominant root ≈ 1.839 and a complex pair of modulus
< 1, so it qualifies. ∎

## 6. Self-check

- y is a rational integer: used for ∏_{v finite}|y|_v ≤ 1 and for |y|_w = |y| at all archimedean w. If one replaced Z by
  O_K the archimedean contribution would change; not claimed.
- The Lean statement bounds the height of the hyperplane only through h(L), which here is the height of the c_s (fixed
  once J is fixed); no dependence on N. Good.
- Merging step: all bases β_s are L₀-th powers of elements of F, so a torsion ratio forces equality; correct.
- Effectivity: every constant (C_J, c_i, N₁, the hyperplane list, the zero sets) is computable; we do not claim a usable
  numerical bound.
