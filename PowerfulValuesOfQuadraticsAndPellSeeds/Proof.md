# Powerful values of quadratic polynomials: the Euclidean residue left by the announced abc

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

## 0. Where this sits

The companion package PowerfulPolynomialValuesDecidabilityBoundary classifies the problem "is F(t) m-full for some integer t?" by the orbifold type of (F, m). Conditionally on the announced abc over number fields (AbcInequalityFields.lean), every type is decided except the Euclidean type (2, 2), whose basic instance is

  PV_2(F): given F = at² + bt + c ∈ Z[t] separable, is F(t) powerful (every prime exponent ≥ 2) for some t ∈ Z with F(t) ≠ 0?

This package studies that residue. Section 1 fixes notation. Section 2 proves an exact seed criterion (unconditional). Section 3 gives two explicit sufficient criteria, one decidable. Section 4 states the local–global conjecture it reduces to and the heuristic evidence. Section 5 shows, using the announced abc, that the Euclidean residue of every system of m-full conditions on one integer unknown is exactly this problem.

Conventions. "Powerful" allows the values ±1 and negative values (−N with N powerful); over Z the equation is F(t) = x²y³. D := b² − 4ac ≠ 0. B := the set of primes dividing 2aD.

## 1. Normal form

Choose (κ, X, Δ, λ, β):
- if b is even: X := at + b/2, Δ := b²/4 − ac, κ := a, λ := a, β := b/2;
- if b is odd: X := 2at + b, Δ := D, κ := 4a, λ := 2a, β := b.

Then κ F(t) = X² − Δ, and X ∈ Z comes from an integer t exactly when X ≡ β (mod λ). In both cases λ | κ, and every prime dividing Δ lies in B.

For t₀ ∈ Z with M := F(t₀) ≠ 0 put X₀ := X(t₀), d := κM = X₀² − Δ, and

  N(t₀) := ∏_{p ∥ M} p  (primes dividing M exactly once).

Call t₀ **sporadic** if aM ≤ 0 or aM is a perfect square, i.e. d ≤ 0 or d is a square.

**Lemma 1.1 (sporadic values are few and explicit).** The sporadic t form a finite, explicitly computable set S₀(F).

*Proof.* If d ≤ 0 then X₀² ≤ Δ. If d = z² then (X₀ − z)(X₀ + z) = Δ, so |X₀| ≤ (|Δ| + 1)/2. □

Write P(F) for the set of t with F(t) ≠ 0 powerful, and P^ns(F) := P(F) ∖ S₀(F).

## 2. The seed theorem (unconditional)

**Definition.** t₀ ∈ Z is a **good seed** for F if
- (i) v_p(F(t₀)) ≠ 1 for every p ∈ B;
- (ii) t₀ is not sporadic;
- (iii) some solution (x, y) ∈ Z² of x² − d y² = 1 with y ≠ 0 has gcd(y, N(t₀)) = 1.

**Theorem 1.** PROVED (unconditional).
- (a) If t₀ is a good seed, then P^ns(F) is infinite. More precisely, it contains an explicit sequence t_m (m in one residue class modulo 2N(t₀)) with log|t_m| ≍ m. Hence #{t ∈ P(F) : |t| ≤ x} ≫_F log x.
- (b) Every t* ∈ P^ns(F) is a good seed.
- (c) Consequently P^ns(F) is empty or infinite, and P(F) ≠ ∅ iff S₀(F) ∩ P(F) ≠ ∅ or a good seed exists.
- (d) Condition (iii) holds iff it holds for the fundamental solution (x₁, y₁).

*Proof.*

1. **The orbit.** Let (x₁, y₁) be a solution as in (iii); then x₁ is coprime to d. Define X_m + ℓ_m√d := (X₀ + √d)(x₁ + y₁√d)^m for m ≥ 0. Taking norms, X_m² − d ℓ_m² = X₀² − d = Δ, so

  κ M ℓ_m² = X_m² − Δ.

2. **Integrality of t.** Write (x₁ + y₁√d)^m = x'_m + y'_m√d.
   - Every term of x'_m except x₁^m contains a factor d, so x'_m ≡ x₁^m (mod d).
   - X_m = X₀x'_m + d y'_m ≡ X₀ x₁^m (mod d).
   - λ | κ | d, and x₁² = 1 + d y₁² ≡ 1 (mod d).
   - So for even m, X_m ≡ X₀ ≡ β (mod λ), and t_m := (X_m − β′)/λ′ is an integer, where (β′, λ′) are the constants of the normal form (t = (X − b/2)/a, resp. (X − b)/(2a)).
   - By step 1, κF(t_m) = X_m² − Δ = κMℓ_m², so **F(t_m) = M ℓ_m²**.
3. **Powerfulness.**
   - v_p(F(t_m)) = v_p(M) + 2v_p(ℓ_m). This is automatically 0 or ≥ 2 unless v_p(M) = 1 and p ∤ ℓ_m.
   - By (i), every prime p ∥ M lies outside B. So p is odd and p ∤ Δ.
   - Since p | d = X₀² − Δ, X₀² ≡ Δ ≢ 0 (mod p), so p ∤ X₀.
   - Modulo p | d, the √d-coefficient satisfies y'_m ≡ m x₁^{m−1} y₁. Hence

     ℓ_m = X₀ y'_m + x'_m ≡ x₁^{m−1}(m X₀ y₁ + x₁) (mod p).

   - By (iii) p ∤ X₀y₁. So p | ℓ_m iff m ≡ −x₁(X₀y₁)^{−1} (mod p).
   - These congruences, for the odd primes p | N(t₀), are compatible with "m even" by the Chinese remainder theorem.
   - For every such m, F(t_m) is powerful. ℓ_m ≠ 0 except for finitely many m, because X_m → ∞.
   - aF(t_m) = aMℓ_m² is positive and not a square, so t_m ∉ S₀(F).
4. **Growth.** |X_m| ≍ (x₁ + y₁√d)^m, giving (a).
5. **Part (b).** If t* ∈ P^ns(F), then N(t*) = 1 and (i) holds. Also d > 0 is not a square, so Pell's equation has a solution with y ≠ 0.
6. **Part (d).** If p | d and p | y₁, the expansion in step 3 shows p | y_j for every solution (x₁ + y₁√d)^j = x_j + y_j√d. The negatives of solutions behave the same way. □

**Remark (relation to the literature).** For F = t² + k this is the mechanism of De Koninck, Doyon and Luca (2011, Proposition 2). There the unit coefficient is required to be coprime to all of M; only the exactly-once primes matter. The count ≫ log x is their remark (7), made for every quadratic.

**Corollary 1.2 (exact form of the obstruction).** Suppose the local conditions (i) can be met, so that there is no local obstruction. Then P^ns(F) = ∅ iff, for every non-sporadic t₀ satisfying (i), some prime p ∥ F(t₀) (necessarily p ∉ B) divides the √d-coefficient of the fundamental unit of norm 1 of Z[√(κF(t₀))].
- For such p, which is ramified in Q(√d), this says that the unit is ≡ rational (mod p√d).
- This is an Ankeny–Artin–Chowla-type congruence. Heuristically it holds with probability about 1/p at each p.
- So PV_2(F) is the Σ₁ question "does some value of F at a locally admissible point avoid AAC-type congruences at all of its simple primes".

## 3. Explicit seeds

**Theorem 2 (Richaud–Degert seeds; decidable sufficient criterion).** PROVED (unconditional). Suppose some residue class of t (modulo an explicit modulus) satisfies both
- (i) v_p(F(t)) ≠ 1 for p ∈ B, and
- (RD) Δ | 2X(t).

Then P(F) is infinite. Whether such a class exists is decidable by a finite computation modulo prime powers of B.

*Proof.*
1. Take t₀ in the class, large enough to be non-sporadic (Lemma 1.1).
2. With d = X₀² − Δ, the element

   u := (X₀ + √d)²/Δ = (2X₀²/Δ − 1) + (2X₀/Δ)√d

   has norm 1. It is integral by (RD), and its √d-coefficient is y = 2X₀/Δ ≠ 0.
3. Let p ∥ M with p ∉ B. If p | y, then p | X₀ (p is odd), and p | d = X₀² − Δ forces p | Δ, a contradiction. So gcd(y, N(t₀)) = 1, and t₀ is a good seed. □

*Where (RD) bites.* On the class (RD), for an odd p | Δ one has v_p(X²) > v_p(Δ). So v_p(κF(t)) = v_p(Δ), and (i) fails whenever v_p(Δ) − v_p(κ) = 1. Theorem 2 therefore covers F whose normalised discriminant has no such prime.

Examples:
- t² ± 1 and t² ± 2. For t² + 1 the seed t₀ = 2 gives d = 5, unit 9 + 4√5 (y = 4 is coprime to 5); its square gives 682² + 1 = 5³·61² (in the 4a-normalisation: d = 20, unit 9 + 2√20).
- (t + 2)(t − 1), with Δ = 9:
  - (RD) is t ≡ 4 (mod 9) and (i) at 2 is t ≢ 0, 3 (mod 4); the seed is t₀ = 13, F = 180 = 2²3²5, N = 5.
  - d = 720, u = 161 + 6√720, and m = 2 gives t = 1395373.
  - Then (t + 2)(t − 1) = 2²·3²·5³·61²·341² is powerful, even though neither factor is powerful (3 ∈ B).
- It fails for t² + t + 1 (Δ = −3) and for t² + k with k having a prime p ∥ k, p odd. There Theorem 1 still applies to any solution found by other means, e.g. 18² + 18 + 1 = 7³.

**Theorem 3 (every good seed is a divisor seed).** PROVED (unconditional). For integers s ≥ 1 and e | 1 − Δs², put e' := (1 − Δs²)/e and X₀ := (e' − e)/(2s). If X₀ ∈ Z, X₀ ≡ β (mod λ), the corresponding t₀ satisfies (i) and (ii), and gcd(s, N(t₀)) = 1, then t₀ is a good seed: x := (e + e')/2, y := s solve x² − (X₀² − Δ)y² = 1. Conversely, every good seed arises this way, with s the coefficient of a unit as in (iii) and e = x − sX₀.

*Proof.*
- x² − (X₀² − Δ)s² = ((e + e')² − (e' − e)²)/4 + Δs² = ee' + Δs² = 1.
- x is an integer because e + e' = 2sX₀ + 2e.
- Conversely, from a unit (x, s) put e := x − sX₀ and e' := x + sX₀. Then ee' = x² − s²X₀² = 1 − Δs². □

- If every prime of s lies in B, the condition gcd(s, N) = 1 is automatic. For F = t² + k and s = 12 this is the seed used by De Koninck–Doyon–Luca to prove P(t² + k) ≠ ∅ for a density-one set of k.
- e = ±1 recovers Theorem 2.
- So PV_2(F) is equivalent to: **∃ s, e with e | 1 − Δs², in prescribed residue classes, with a coprimality side condition.** This is a "divisors of a quadratic in progressions" question, not a finite search. The smallest solutions can be huge: for t² + 17 the smallest known has 18 digits (DKDL Table 1).

## 4. The local–global conjecture

**Conjecture LG.** For separable quadratic F ∈ Z[t], P(F) ≠ ∅ iff for every p ∈ B there is t_p ∈ Z_p with F(t_p) ≠ 0 and v_p(F(t_p)) ≠ 1.

- For F = t² + k there is never a local obstruction, and LG is the conjecture of De Koninck–Doyon–Luca (that every such k occurs).
- LG implies that PV_2 for quadratics is decidable: the right side is a finite computation.
- Conversely, Theorem 1 shows LG fails iff some locally admissible F has AAC-type congruences at a simple prime of every admissible value.

**Evidence: no Brauer–Manin obstruction is expected.** Let U = A¹ ∖ {F = 0}. Br U / Br Q is infinite, generated modulo constants by corestrictions of (t − θ, α).
- At a good prime p, a Campana point with v_𝔓(t − θ) = e ≥ 2 has local invariant e·inv(α).
- This takes both values as e runs through 2, 3.
- So every non-constant class is prolific at infinitely many places with respect to Campana points. This is the situation where the semi-integral Brauer–Manin obstruction of Mitankin–Nakahara–Streeter imposes nothing (their Theorem 1.1(i) is stated under finiteness of Br U / Br K, so this is a heuristic, not a citation).
- Counting heuristic: the expected number of t ≤ x is ≍ log x, the Euclidean borderline rate.

Status: LG OPEN. The announced statements do not reach it (the orbifold is Euclidean, the surface F(t) = x²y³ is rational and Campana-special).

**Abc consistency (cond. AbcInequalityRationals).** For a solution F(t) = x²y³ with y squarefree, apply abc to X² = κx²y³ + Δ, with radical ≤ |X|·|x y|·C_F. This gives y ≪_ε |t|^{4ε}: the cube kernel is small compared with t. In the orbits of Theorem 1 the kernel is fixed while t grows, so there is no tension.

## 5. Systems on one unknown: abc leaves exactly this residue

Let F₁, …, F_r ∈ Z[t] and m₁, …, m_r ≥ 2, and ask for t with every F_i(t) ≠ 0 m_i-full.
- At each root θ of ∏F_i put μ(θ) := max_i ⌈m_i / e_i(θ)⌉, over the i with F_i(θ) = 0.
- The **type** is the multiset of μ(θ) ≥ 2.
- Outside a computable finite set of primes, t is a solution iff t is a Campana point of (P¹, [∞] + Σ(1 − 1/μ(θ))[θ]), by the argument of the companion package, §1 step 2.

**Theorem 4.**
- (a) CONDITIONAL on AbcInequalityFields.lean, through Theorem 1 of EffectiveOrbifoldMordellAndNonSpecialSurfaces: if Σ(1 − 1/μ(θ)) > 1, the solution set is finite with a computable height bound.
- (b) PROVED: types ∅ and (μ) are decided by local conditions and are infinite when non-empty (companion Theorem 2; the proof is unchanged for systems).
- (c) PROVED: in type (2, 2) the system is PV_2 for the quadratic F̃ := ∏_{μ(θ)=2}(t − θ) (rational after clearing the content), plus finitely many p-adic open conditions on t. Theorem 1 extends:
  - choose the even m also ≡ 0 modulo the period of t_m modulo the relevant prime powers;
  - that period has prime factors in an explicit finite set B'' depending only on those primes, not on d;
  - impose v_p(F̃(t₀)) ≠ 1 for p ∈ B'' in (i).

So, conditionally on the announced abc, **deciding every system of m-full conditions on one integer unknown is equivalent to deciding PV_2 for quadratics** (with congruence conditions). That residue is open, with the exact obstruction of Corollary 1.2.

*Examples on the finite side (cond.):*
- t and t² + 1 both powerful (type (2, 2, 2));
- F(t) and F(t) + 1 both powerful for quadratic F;
- t² + k cube-full (type (3, 3)).

*Examples on the open line:* t² + k powerful; (t + h)(t − 1) powerful (powerful-times-powerful at fixed distance, up to B); "F(t) powerful and t ≡ r (mod q)".

## 6. Consequences and non-consequences

- **Few unknowns.** PV_2(F) is the 3-unknown equation F(t) = x²y³. Its decidability would follow from decidability of all 3-unknown equations over Z (ν(Z) ≥ 4 in the project's notation). It is a concrete undecided family on a rational, Campana-special surface, consistent with Cor 5.1 of EffectiveOrbifoldMordellAndNonSpecialSurfaces.
- **Degree sets** (in the project's topological sense): no arithmetic input; no consequence.
- **Number fields.** Theorem 1 uses only a unit of infinite order in Z[√d] and the expansion modulo ramified primes. Over O_K the relative quadratic order has unit rank ≥ 1 and the same argument should go through; not written out.

## 7. Self-check

- *Sign and size.* Positivity of d is needed for an infinite unit group. Sporadic t are finite (Lemma 1.1).
- *Prime 2.* (i) excludes 2 ∥ M. Otherwise the requirement "m even" from step 2 would clash with p = 2.
- *Unit versus fundamental unit.* Proved in (d), so condition (iii) is checkable.
- *Integrality in the even-b normalisation.* λ = a divides κ = a = d/M.
- *Weakest step.* Theorem 4(a) inherits the explicit Belyi height comparison of the companion package, whose constants are not written out. Theorems 1–3 are elementary and complete. LG is conjectural.

## References

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityFields.lean, AbcInequalityRationals.lean).
- J.-M. De Koninck, N. Doyon, F. Luca, *Powerful values of quadratic polynomials*, J. Integer Seq. 14 (2011), Art. 11.3.3.
- V. Mitankin, M. Nakahara, S. Streeter, *Semi-integral Brauer–Manin obstruction and quadric orbifold pairs*, arXiv:2209.15582.
- N. C. Ankeny, E. Artin, S. Chowla (1952); C. Richaud; G. Degert (units of norm one of Richaud–Degert type).
- R. A. Mollin, P. G. Walsh (1986); W. L. McDaniel (1982) on differences of powerful numbers.
- Companion packages: PowerfulPolynomialValuesDecidabilityBoundary; EffectiveOrbifoldMordellAndNonSpecialSurfaces.
