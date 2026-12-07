# Rank-one surfaces over polynomial rings: proofs

Written proof, not independently audited.

## 0. Setting and what is already known

k = Q̄ (equivalently C for existence questions), K = k(z). A finite system S over k[z] defines V ⊂ A^n_{k[z]}; a polynomial solution lies on a horizontal component Z with generic fibre Z_η over K. Fibre dimension = max dim Z_η. Known in this repository:

- fibre dimension ≤ 1: decidable unconditionally (`UnconditionalPolynomialSectionsOfCurveFamilies`);
- degree principle: components finite over products of hyperbolic curves and split tori have polynomial points of computably bounded degree (`SurfaceFibresOverPolynomialRings`, Theorem A);
- two Pell tori T × T linked at one ramified point encode P(x, y) = 0 over Z, an open problem (`ProductsOfPellToriOverPolynomialRings`, Theorem 1; `SurfaceFibresOverPolynomialRings`, Corollary B1);
- for T × G_m^e, existence of polynomial points reduces to finitely many one-integer problems; fibre dimension 1 + e contains Σ_{j ≤ e+1} c_j λ_j^n = 0 (`SurfaceFibresOverPolynomialRings`, Theorem D). The case T × G_m (e = 1) was left open.

Throughout, T denotes a *rank-one torus*: the norm-one torus a² − d b² = 1 of K(√d) with deg d even and d not a square (∞ split). Its polynomial points (for any affine model) are ε·w·u^n, ε = ±1, w in a finite computable list, n ∈ Z, u a fundamental unit (`PolynomialPointsOnTwistedTori`; `PellExponentialLinksOverPolynomialRings`, Proposition D).

Heights: h denotes the absolute logarithmic Weil height on Q̄.

## 1. One-integer equations in two exponential bases

**Lemma 1.1 (one base).** Let η ∈ Q̄^* not a root of unity and Q_c ∈ Q̄[ν] (c in a finite set C ⊂ Z), not all zero. Then the set of n ∈ Z with Σ_c Q_c(n) η^{cn} = 0 is finite, and a bound for |n| is computable.

*Proof.* Choose a number field L containing η and all coefficients, and a place v of L with |η|_v > 1 (exists: otherwise |η|_w ≤ 1 for every place w, so by the product formula |η|_w = 1 everywhere and η is a root of unity by Kronecker's theorem). Let c⁺ be the largest c with Q_c ≢ 0. For n > 0 large, Q_{c⁺}(n) ≠ 0 and, being a non-zero element of L of height O(log n), satisfies |Q_{c⁺}(n)|_v ≥ n^{−A} (Liouville inequality) for a computable A, while every other term is ≤ B n^{A'} |η|_v^{(c⁺ − 1)n}. So the dominant term exceeds the rest once |η|_v^n > B' n^{A + A'}, which gives a computable bound. For n → −∞ use the smallest c with Q_c ≢ 0. ∎

**Lemma 1.2 (two bases).** Let λ, μ ∈ Q̄^* and F ∈ Q̄[ν, x^{±1}, y^{±1}]. The set

  Z(F) := { n ∈ Z : F(n, λ^n, μ^n) = 0 }

is effectively computable in the form: a finite set, together with finitely many residue classes r mod N on which n ↦ F(n, λ^n, μ^n) vanishes identically. If λ and μ are multiplicatively independent and F ≠ 0, then Z(F) is finite and a bound for |n| is computable.

*Proof.* The multiplicative relations between λ and μ are computable (Masser). Three cases by the rank of ⟨λ, μ⟩.

*Rank 0.* λ, μ are roots of unity of order dividing N; on each class n ≡ r mod N, F(n, λ^n, μ^n) is a polynomial in n: identically zero or finitely many roots.

*Rank 1.* Compute η (not a root of unity), roots of unity ζ, ζ' and integers a, b with λ = ζη^a, μ = ζ'η^b; let N be a common order of ζ, ζ'. On n ≡ r mod N, F(n, λ^n, μ^n) = Σ_c Q_{r,c}(n) η^{cn} with computable polynomials Q_{r,c}. Either all Q_{r,c} ≡ 0 (identically zero on the class) or Lemma 1.1 applies.

*Rank 2.* Write F = Σ_{(a,b) ∈ S} P_{ab}(ν) x^a y^b with every P_{ab} ≢ 0. Let L be a number field containing all data and v a place with ℓ := (log|λ|_v, log|μ|_v) ≠ (0, 0) (exists as in Lemma 1.1). Treat n → +∞; n → −∞ is the same with −ℓ. Let M := max_{S} ⟨(a, b), ℓ⟩ and S_M the set where the maximum is attained; δ > 0 the gap to the next value. S_M lies on a line orthogonal to ℓ, so S_M ⊂ (a_0, b_0) + Z·(p, q) with (p, q) primitive and ⟨(p, q), ℓ⟩ = 0 when |S_M| ≥ 2. Put ω := λ^p μ^q; then |ω|_v = 1, and ω is not a root of unity (independence). For n large,

  F(n, λ^n, μ^n) = λ^{a_0 n} μ^{b_0 n} · f_n(ω^n) + R(n),  |R(n)|_v ≤ B n^{A} e^{(M − δ)n},

where f_n(X) = Σ_j P_j(n) X^j, the P_j being the P_{ab} with (a, b) = (a_0, b_0) + j(p, q) ∈ S_M (shift j so that j ≥ 0). So a zero forces |f_n(ω^n)|_v ≤ B n^{A} e^{−δn}.

If |S_M| = 1, f_n = P_0(n) and |P_0(n)|_v ≥ n^{−A''} for large n (Liouville), which bounds n.

If |S_M| ≥ 2, let J := max j and assume P_J(n) ≠ 0 (finitely many exceptions). Factor f_n(X) = P_J(n) ∏_{i ≤ J}(X − ρ_i(n)); each ρ_i(n) is algebraic, of degree ≤ J·[L : Q], and of height ≤ C log n (its minimal polynomial divides one whose coefficients are polynomial values at n). Since |P_J(n)|_v ≥ n^{−A''} and each factor is ≤ 1 + |ρ_i(n)|_v ≤ n^{C'}, some i satisfies

  |ω^n − ρ_i(n)|_v ≤ e^{−δ' n}  (n ≥ n_1, computable).

If ω^n ≠ ρ_i(n), this contradicts Baker's theory for n large: at an archimedean v, the linear form n·log ω − log ρ_i(n) − 2πik (|k| ≤ n + 1) is non-zero and, by the Baker–Wüstholz theorem, of absolute value ≥ exp(−C'' · max(1, h(ρ_i(n))) · log n) ≥ exp(−C''' (log n)²); at a non-archimedean v, Yu's p-adic theorem gives the same lower bound for |ω^n ρ_i(n)^{−1} − 1|_v. Both constants are computable, so n is bounded. If ω^n = ρ_i(n), then n·h(ω) = h(ρ_i(n)) ≤ C log n with h(ω) > 0 (ω not a root of unity), so n is bounded again.

Hence |n| is computably bounded on Z(F) in the rank-2 case, and Z(F) is found by evaluating F at the finitely many remaining n. ∎

**Corollary 1.3.** Every set in the Boolean algebra generated by the sets Z(F) (fixed λ, μ, all F) is computable as "a finite set modified by finitely many residue classes"; emptiness is decidable. In particular the Bi-Skolem problem (zeros n ∈ Z) is decidable for linear recurrence bi-sequences over Q̄, simple or not, whose characteristic roots generate a multiplicative group of rank ≤ 2.

*Proof.* A bi-sequence u_n = Σ_j Q_j(n) α_j^n with α_j in ⟨λ, μ⟩ (choose generators λ, μ of the free part and absorb the torsion by residue classes) is F(n, λ^n, μ^n) on each residue class. ∎

*Status.* The method is the classical one (Mignotte–Shorey–Tijdeman, Vereshchagin; and the "product of cosines" bound of Bilu, Luca, Nieuwveld, Ouaknine, Purser and Worrell, *Skolem meets Schanuel*, Appendix A, as described in the 2026 survey of Bacik, Karimov, Luca, Nieuwveld, Ouaknine, Purser and Worrell): a two-dimensional Newton polygon has only vertices and edges as faces, so the dominant part is always a polynomial in a single unimodular exponential ω^n, which Baker's theorem in two logarithms controls. We did not find Corollary 1.3 stated in this form; the survey lists rank one as the solved case of the Exponential Local-Global Principle (Bartolomé–Bilu–Luca), which is a different statement. We record it as proved here, not as new.

## 2. T × G_m and one constant

**Reduction (from `SurfaceFibresOverPolynomialRings`, Theorem D(i)).** Let Z be a horizontal component with Z_η ≅ T × G_m over K. Its polynomial points correspond to tuples (ε, w, n, m, γ) with ε, w, m from finite computable lists, n ∈ Z, γ ∈ k^*, subject to finitely many conditions at finitely many bad points β, each a polynomial equation in Taylor coefficients. At a split point β of T the two branches of u take the values λ_β and λ_β^{−1} (norm one), and the Taylor coefficients of the T-coordinates are of the form P(n) λ_β^n + P'(n) λ_β^{−n} with polynomials P, P'; at a ramified point they are (±1)^n·P(n); the Taylor coefficients of the G_m-coordinate γ·m(z) are γ times constants. Hence, after fixing parity, ε, w and m:

  (★) decide whether ∃ n ∈ Z, γ ∈ k^* with Φ_β(n, λ_β^n, γ) = 0 for all β ∈ B,

where B is finite, each Φ_β is a finite set of Laurent polynomials in (ν, x, γ) over Q̄, and the λ_β ∈ Q̄^* are computable (λ_β := 1 at ramified points).

**Lemma 2.1 (one constant on a curve).** Let Γ be an irreducible affine curve over Q̄ (for instance G_m), B a finite set, λ_β ∈ Q̄^* and, for each β, a closed subset W_β ⊂ A¹_ν × G_m(x) × Γ given by explicit equations. Then it is decidable whether there exist n ∈ Z and γ ∈ Γ(Q̄) with (n, λ_β^n, γ) ∈ W_β for every β.

*Proof.* *Step 0 (classes).* Compute the multiplicative relations among the λ_β. Group the β with λ_β a root of unity into class 0, and the others into classes c of pairwise dependent λ's. For each class c ≠ 0 choose η_c not a root of unity and an integer N such that λ_β = ζ_β η_c^{a_β} with ζ_β^N = 1 for β ∈ c (and λ_β^N = 1 in class 0). Fix a residue class r mod N; on it, the conditions of class c become (n, η_c^n, γ) ∈ W_c for an explicit closed W_c ⊂ A¹ × G_m(y) × Γ, and those of class 0 become (n, γ) ∈ W_0 ⊂ A¹ × Γ. Different non-zero classes c ≠ c' have η_c, η_{c'} multiplicatively independent.

*Step 1 (vacuous loci).* U_c := {(ν, y) : {(ν, y)} × Γ ⊂ W_c} is closed and computable. By Lemma 1.1 (and the rank-1 case of Lemma 1.2), {n : (n, η_c^n) ∈ U_c} is a computable finite set modified by residue classes. Refining N, we may assume that on our class each U_c-condition holds either for all n or for finitely many n. Finitely many exceptional n are checked one by one: for fixed n the question is whether finitely many explicit algebraic equations in γ have a common solution on Γ, which is decidable. Drop the classes that are vacuous on the whole residue class. For the remaining classes c ≠ 0 and all but finitely many n in the class, the fibre of W_c over (n, η_c^n) is a finite subset of Γ.

*Step 2 (pairs of classes).* Put V_c := {(ν, γ) : {ν} × G_m(y) × {γ} ⊂ W_c}, closed and computable. For two remaining classes c ≠ c' let I := W_c ×_{A¹ × Γ} W_{c'} ⊂ A¹ × G_m(y) × G_m(y') × Γ and π: I → A¹ × G_m × G_m the projection to (ν, y, y').

(a) The union I_1 of the irreducible components of I with non-dense π-image has π(I_1) inside a proper closed subset; pick a non-zero G ∈ Q̄[ν, y^{±1}, y'^{±1}] vanishing on it. If (n, η_c^n, η_{c'}^n, γ) ∈ I_1, then G(n, η_c^n, η_{c'}^n) = 0, which by Lemma 1.2 (independent bases) happens for finitely many computable n.

(b) Let I_2 be a component of I with dense π-image, so dim I_2 ≥ 3. Let D be the closure of its image in A¹ × Γ. The fibre of I over (ν, γ) is A × A' with A := {y : (ν, y, γ) ∈ W_c}, A' := {y' : (ν, y', γ) ∈ W_{c'}}, each either finite or all of G_m. If dim D = 2, the generic fibre of I_2 → D has dimension ≥ 1, so for (ν, γ) in a dense subset of A¹ × Γ one of A, A' is all of G_m; then W_c (or W_{c'}) contains a dense subset of A¹ × G_m × Γ, hence equals it, so U_c (or U_{c'}) is everything and that class is vacuous, which was excluded. If dim D = 1, the generic fibre has dimension ≥ 2, so A = A' = G_m over a dense subset of D, i.e. D ⊂ V_c ∩ V_{c'}. dim D = 0 is impossible since the fibres have dimension ≤ 2.

So outside a finite computable set of n, every solution γ for the pair c, c' satisfies (n, γ) ∈ V_c ∩ V_{c'}.

*Step 3 (conclusion).* If at least two non-zero classes remain, then for n outside a finite computable set: a solution exists iff ∃ γ with (n, γ) ∈ W_0 ∩ ⋂_{c ≠ 0} V_c (the converse direction: points of V_c satisfy the class-c condition for every value of y). The projection of W_0 ∩ ⋂ V_c to the ν-line is constructible, hence finite or cofinite, and the question on the residue class is decided. If exactly one non-zero class c remains, the condition is (n, η_c^n) ∈ the projection of W_c ∩ (W_0 × G_m(y)) to A¹ × G_m, a constructible set, and Lemma 1.2 (rank 1) decides it. If none remains, the condition is a constructible condition on n. ∎

**Theorem 2.2.** H10 over C[z] (coefficients in Q̄[z]) is decidable for horizontal components with Z_η ≅ T × G_m. More generally it is decidable for Z_η ≅ T × C where C is one of:
1. G_m, or an affine curve C_0 ⊗_k K obtained from a curve C_0 over k by base change, provided its polynomial points are the constant points C_0(k) together with finitely many computable non-constant ones;
2. A¹;
3. a curve whose polynomial points (for the given model, i.e. integral over A¹ ∖ B) are finite and computable, e.g. a non-isotrivial hyperbolic curve or the norm-one torus with ∞ non-split.

*Proof.* (1) The reduction above with Γ = G_m (or Γ = C_0, the constant points entering the Taylor expansions as constants), then Lemma 2.1; the finitely many non-constant points of C are treated as in (3). (2) The A¹-coordinate f of a polynomial point lies in c^{−1}k[z] for a fixed c, and its Taylor data at distinct bad points (a polar part and finitely many coefficients at each) can be prescribed independently (Chinese remainder theorem). So the conditions decouple: at each β, "∃ jets of f with Φ_β = 0" is, by quantifier elimination over k, a constructible condition on (n, λ_β^n). The set of n meeting it is computable by Lemma 1.2 (one base), and the intersection over β is computable by Corollary 1.3. (3) For each of the finitely many points of C (round-1 bounded-degree search, Lemma 1.1(a) of `SurfaceFibresOverPolynomialRings` and Theorem 3.1 of `UnconditionalPolynomialSectionsOfCurveFamilies`), the remaining problem has fibre dimension 1 and is decidable. ∎

**Theorem 2.3 (two-dimensional tori of rank ≤ 1).** Let Z_η ≅ 𝒯, a two-dimensional torus over K, and let r be the rank of the group of its polynomial points modulo the constant points (`PellExponentialLinksOverPolynomialRings`, Proposition D: r ≤ 2). If r ≤ 1, existence of polynomial points on Z is decidable.

*Proof (sketch).* Polynomial points lie in finitely many cosets w·𝒰 of 𝒰 = 𝒯(k)_{const} · u^Z, where 𝒯(k)_{const} = Hom_{Gal}(X^*(𝒯), k^*) is the group of constant points, a k-group of dimension s ≤ 2 − r. Fix a basis χ_1, χ_2 of X^*(𝒯) over a splitting field L. At a bad point β the Taylor data of a point γ·w·u^n are polynomial in n, in the values at β of χ_1(u), χ_2(u) along the places of L above β (raised to the power n), and in γ.
- r = 0: points lie in finitely many cosets of the constant group; the conditions are polynomial in γ alone; decidable over k (as for split tori, `SurfaceFibresOverPolynomialRings`, Corollary A1).
- r = 1, s = 0: no constants. At each β the data involve n and at most two exponential bases (the values of χ_1(u), χ_2(u) at one place above β; the other places give products of these and their inverses since the character group has rank 2), so each condition is an equation F_β(n, λ_β^n, μ_β^n) = 0; Lemma 1.2 computes each solution set and Corollary 1.3 intersects them.
- r = 1, s = 1: one character χ_s defined over K is trivial on u up to a constant (χ_s(u) is a unit of k[z], hence in k^*), so after replacing γ by γ·χ_s(u)^n (a bijection of the constant group onto itself for each fixed n, up to a finite index handled by residue classes) the data at β are (n, one base λ_β, γ) as in (★), and Lemma 2.1 applies with Γ the one-dimensional constant group. ∎

(The case r = 1, s = 1 contains T × G_m and also non-product tori such as the Weil restriction R_{K(√d)/K} G_m with ∞ split.)

## 3. Products of two curves in fibre dimension 2

Over K, a smooth geometrically integral affine curve C is one of: A¹ (genus 0, one point at infinity); a form of G_m (genus 0, two geometric points at infinity): the split torus G_m, a rank-one torus T (∞ split), the norm-one torus with ∞ non-split, or a torsor of these; or hyperbolic (2g − 2 + r > 0).

**Theorem 3.1.** Let Z be a horizontal component with Z_η ≅ C_1 × C_2 over K, each C_i a smooth geometrically integral affine curve. Existence of polynomial points on Z is decidable unless both C_1 and C_2 are rank-one tori (∞ split). In that remaining case the problem contains integer solvability of P(x, y) = 0 for every P ∈ Z[x, y] (two copies of the Pell torus), an open problem.

*Proof.* A torsor without K-points has no polynomial points; a torsor with a K-point is the torus. Cases:
- Both factors among {hyperbolic, split G_m}: degree principle (`SurfaceFibresOverPolynomialRings`, Theorem A).
- A factor A¹: the A¹-coordinate decouples per bad point as in Theorem 2.2(2), leaving a fibre-dimension-1 problem with constructible local conditions; for the other factor this is decidable: finitely many points (hyperbolic non-isotrivial, non-split norm-one torus), constants with constructible conditions (G_m, constant curves: quantifier elimination over k), or Lemma 1.2 / Corollary 1.3 (T).
- A norm-one torus with ∞ non-split: its polynomial points are finitely many and computable; the rest has fibre dimension 1.
- T × G_m, T × hyperbolic: Theorem 2.2 (1), (3). For a hyperbolic factor whose polynomial points are not finite (isotrivial case), the polynomial points of the hyperbolic factor are constant points plus finitely many others (`UnconditionalPolynomialSectionsOfCurveFamilies`, §4); the constant points form a one-parameter family Γ and Lemma 2.1 applies.
- T × T': excluded; the lower bound is Theorem 1 of `ProductsOfPellToriOverPolynomialRings` with r = 2. ∎

So, among products of curves and among tori, **fibre dimension 2 is decidable except exactly in the presence of two free integers.** A free constant together with one free integer (T × G_m) is harmless.

## 4. Sharpness: what T × G_m and T × G_m² contain

**Proposition 4.1.** For algebraic λ_1, λ_2 ∈ Q̄^* ∖ {±1}, any Laurent polynomial G ∈ Q̄[x_1^{±1}, x_2^{±1}] and any H ∈ Q̄[ν, x_1^{±1}], there is an explicit system of fibre dimension 2 (generic fibre T × G_m, T: a² − (z² − 1)b² = 1) solvable in C[z] iff ∃ n ∈ Z with G(λ_1^n, λ_2^n) = 0 and H(n, λ_1^n) = 0.

*Proof.* Put z_j := (λ_j + λ_j^{−1})/2, s_j := (λ_j − λ_j^{−1})/2 (so s_j² = z_j² − 1, z_j ≠ ±1). The system

  a² − (z² − 1)b² = 1,  (z − 1) | (a − 1),  γδ = 1,
  (z − z_1) | (a + s_1 b − γ),
  (z − z_2) | G̃(γ, δ, a + s_2 b, a − s_2 b),
  (z − 1) | H̃(b, γ, δ),

with G̃, H̃ polynomials representing G and H (x_1^{−1} ↦ δ, x_2^{−1} ↦ a − s_2 b) and every divisibility written with a quotient unknown, has generic fibre T × G_m. Polynomial solutions have (a, b) = (T_n(z), U_{n−1}(z)) (sign fixed by the condition at z = 1), γ ∈ k^*; then (a ± s_j b)(z_j) = λ_j^{±n} (from (t + √(t² − 1))^n = T_n(t) + √(t² − 1) U_{n−1}(t) and (z_j + s_j)(z_j − s_j) = 1), so γ = λ_1^n; b(1) = n. The two remaining conditions read G(λ_1^n, λ_2^n) = 0 and H(n, λ_1^n) = 0. Conversely, given n, take these values. ∎

So the decision procedure of Theorem 2.2 necessarily contains Corollary 1.3: **T × G_m is at least as hard as the Bi-Skolem problem for simple bi-sequences with roots in a rank-2 group, and Lemma 1.2 is exactly what is needed.**

**Proposition 4.2 (fibre dimension 3 reaches the Skolem frontier).** For algebraic λ_1, λ_2, λ_3 and any Laurent polynomial G in three variables, there is an explicit system with generic fibre T × G_m² (fibre dimension 3) solvable iff ∃ n ∈ Z: G(λ_1^n, λ_2^n, λ_3^n) = 0.

*Proof.* As in 4.1 with γ_i = λ_i^n imposed at z_i (i = 1, 2) and G̃(γ_1, δ_1, γ_2, δ_2, a + s_3 b, a − s_3 b) at z_3. ∎

The 2026 survey cited above identifies as the outstanding hard configuration at order 5 the simple sequences whose dominant roots are two complex-conjugate pairs α, ᾱ, β, β̄ of equal modulus plus a real root of smaller modulus, and exhibits a concrete integer sequence with roots −4 ± 7i, 8 ± i, 1 whose Skolem problem it cannot currently solve. Equal modulus means αᾱ = ββ̄, so such roots lie in ⟨α, ᾱ, β⟩, a group of rank ≤ 3. By Proposition 4.2 with λ_1 = α, λ_2 = ᾱ, λ_3 = β, **the bi-infinite zero problems of this whole configuration sit inside fibre dimension 3** (generic fibre T × G_m²). We do not know the status of the bi-infinite version of that sequence; the survey states that the Bi-Skolem problem is decidable for simple sequences only under the Exponential Local-Global Principle.

Picture in fibre dimension ≤ 3 for tori-type components:

| fibre dim | component | contains | status |
|---|---|---|---|
| 2 | T × T | P(x, y) = 0 over Z | open (two-variable H10) |
| 2 | T × G_m, rank-1 2-tori | rank-2 Bi-Skolem | decidable (Theorem 2.2, 2.3) |
| 3 | T × G_m² | rank-3 Bi-Skolem, incl. the order-5 frontier configuration | open; decidable under the Exponential Local-Global Principle only for the contained instances |
| 5 | T × G_m⁴ | all simple order-5 Bi-Skolem instances (round-1 Theorem D(ii)) | open |

## 5. Weakest steps

1. Lemma 1.2: the Liouville and Baker inputs are standard, but the bookkeeping for ρ_i(n) (degree and height uniform in n) is written briefly; in the p-adic case one must also check that |ρ_i(n)|_v = 1, which follows from |ω^n − ρ_i(n)|_v < 1.
2. Lemma 2.1, Step 2(b): the dimension count uses that the fibres A, A' are finite or all of G_m (true since they are closed in an irreducible curve). If Γ is reducible, apply the lemma to each component.
3. Theorem 2.3 is a sketch; the case r = 1, s = 1 for non-split tori uses an isogeny to a product up to finite index, not written out.
4. Theorem 3.1 in the isotrivial hyperbolic case relies on the description (constant points plus finitely many others) from the round-1 package; twisted isotrivial curves have finitely many constant points, which only simplifies the argument.

## References

- M. Mignotte, T. N. Shorey, R. Tijdeman, The distance between terms of an algebraic recurrence sequence, J. reine angew. Math. 349 (1984); N. K. Vereshchagin, The problem of appearance of a zero in a linear recurrence sequence, Mat. Zametki 38 (1985).
- A. Baker, G. Wüstholz, Logarithmic forms and group varieties, J. reine angew. Math. 442 (1993); K. Yu, p-adic logarithmic forms and group varieties III, Forum Math. 19 (2007).
- D. Masser, Linear relations on algebraic groups, in New Advances in Transcendence Theory (1988).
- P. Bacik, Completing the picture for the Skolem problem on order-4 linear recurrence sequences, arXiv:2409.01221.
- P. Bacik, T. Karimov, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser, J. Worrell, survey on the Skolem and Positivity problems (2026), including the Bi-Skolem problem, the Exponential Local-Global Principle (rank-one case by B. Bartolomé, Y. Bilu, F. Luca), and the order-5 hard configuration.
- J. Denef, Trans. AMS 242 (1978).
- Same repository: `SurfaceFibresOverPolynomialRings`, `ProductsOfPellToriOverPolynomialRings`, `PellExponentialLinksOverPolynomialRings`, `PolynomialPointsOnTwistedTori`, `UnconditionalPolynomialSectionsOfCurveFamilies`.
