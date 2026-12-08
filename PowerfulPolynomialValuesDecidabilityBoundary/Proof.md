# m-full values of polynomials: a complete decidability map, conditional on the announced abc

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

## 0. Setting

**The input.**
- K is a number field and S a finite set of finite places; R = O_{K,S}.
- F ∈ R[t] is non-constant. Over K̄ write F = c ∏_{i=1}^k (t − θ_i)^{e_i}, with the θ_i distinct.
- m ≥ 2.

**The problem.** Define

  P_m(F) := { t ∈ R : F(t) ≠ 0 and v_𝔭(F(t)) ∈ {0} ∪ [m, ∞) for every prime 𝔭 ∉ S }

("F(t) is m-full outside S"). Problem PV_m: given (K, S, F), decide whether P_m(F) ≠ ∅.

**As a Diophantine equation (over Z).**
- An integer N ≠ 0 is m-full iff N = ± ∏_{j=m}^{2m−1} x_j^j for some integers x_j. Every exponent e ≥ m is a sum of one element of [m, 2m − 1] and a multiple of m.
- The sign can be absorbed into whichever of x_m, x_{m+1} has odd exponent.

So

  E_{F,m} :  F(t) = ∏_{j=m}^{2m−1} x_j^j   (m + 1 unknowns; for m = 2: F(t) = x² y³)

has an integer solution iff F has an integer root or P_m(F) ≠ ∅ with R = Z. Integer roots are found trivially.

**Orbifold data.**
- Put μ_i := ⌈m / e_i⌉ ∈ Z_{≥1}, and Δ_{F,m} := [∞] + Σ_i (1 − 1/μ_i)[θ_i] on P¹. The θ_i are grouped into Galois orbits, and μ is constant on each orbit.
- Its degree is deg(K + Δ) = −1 + Σ_i (1 − 1/μ_i).
- Call the **type** of (F, m) the multiset {μ_i : μ_i ≥ 2}.

**Lemma 0 (the types).**
- Σ_i (1 − 1/μ_i) ≤ 1 iff the type is ∅, (μ) for a single μ ≥ 2, or (2, 2).
- Otherwise Σ > 1 and (P¹, Δ_{F,m}) is of general type.

*Proof.* Each term with μ_i ≥ 2 is ≥ 1/2. Two terms sum to ≥ 1, with equality iff both are 1/2. □

Inputs:
- AbcInequalityFields.lean, read as in the companion package EffectiveOrbifoldMordellAndNonSpecialSurfaces §0;
- Theorem 1 of that package (effective Orbifold Mordell).

## 1. General type: finite and computable (CONDITIONAL on AbcInequalityFields)

**Theorem 1.** CONDITIONAL on AbcInequalityFields.lean. If Σ_i (1 − 1/μ_i) > 1, then P_m(F) is finite, and an explicit bound on the heights of its elements is computable from (K, S, F, m). In particular PV_m is decidable for these types, and so is the equation E_{F,m} over Z.

*Proof.*

1. **Good primes.** Let L be the splitting field of F over K. Take S' ⊇ S, finite and computable, containing:
   - the primes dividing c;
   - the primes dividing the discriminant of the reduced polynomial ∏(t − θ_i);
   - the primes ramified in L/K;
   - the primes where some θ_i is not integral.
2. **Campana points.** Let t ∈ P_m(F), 𝔭 ∉ S', and 𝔓 | 𝔭 a prime of L with v_𝔓(t − θ_i) > 0.
   - Then v_𝔓(t − θ_j) = 0 for j ≠ i, since θ_i ≢ θ_j mod 𝔓.
   - Also v_𝔓(c) = 0, and 𝔓 is unramified over 𝔭.
   - So e_i v_𝔓(t − θ_i) = v_𝔓(F(t)) = v_𝔭(F(t)) ≥ m, hence v_𝔓(t − θ_i) ≥ μ_i.
   - t ∈ R never meets ∞ outside S.
   - So t is a (Δ_{F,m}, S')-Campana point.
3. **Conclusion.** deg(K + Δ_{F,m}) = −1 + Σ(1 − 1/μ_i) > 0. Theorem 1 of the companion package gives an explicit height bound H₀. Enumerate t ∈ R with h(t) ≤ H₀ and test membership in P_m(F) by factoring F(t). □

**KNOWN versus new.** For K = Q, S = ∅, m = 2 and F squarefree of degree ≥ 3, finiteness under abc is due to Granville (1998, Thm 6, via rad(F(n)) ≫ n^{deg F − 1 − ε}), as quoted by Subburam–Tanti (arXiv:1902.03734, Lemma 2.1 and Remark 2.2). New here:
- effectivity from the announced constants;
- general m and root multiplicities, with the exact type condition;
- number fields and S-integers;
- the reading as Orbifold Mordell, which makes the boundary of §3 visible.

**Example 1.1 (an explicit bound without Belyi: m = 3, F quadratic and separable).** Here μ = (3, 3) and Σ = 4/3 > 1.

1. **Set-up.** Let L = K(θ_1), of degree d_L ≤ 2[K:Q]. For t ∈ P_3(F) put λ = (t − θ_1)/(t − θ_2) ∈ L ∖ {0, 1}. Then λ − 1 = (θ_2 − θ_1)/(t − θ_2).
2. **The radical.**
   - Outside S'_L (the primes of L over S', which include those dividing θ_1 − θ_2), λ or λ − 1 is a non-unit only at primes dividing t − θ_1 or t − θ_2. By step 2 of the proof above, these occur to exponent ≥ 3.
   - So rad(λ) ≤ s'_L + (1/3)(h(t − θ_1) + h(t − θ_2)) ≤ s'_L + (2/3)(h(t) + h_θ + log 2), where h_θ = max h(θ_i) and s'_L = (1/d_L) Σ_{𝔓∈S'_L} log N𝔓.
3. **The height of λ.** h(λ) ≥ h(t) − c_θ, with c_θ = 2h_θ + 3 log 2 (a Möbius map with explicit coefficients).
4. **abc.** `SharpInequalityAt d_L (1/3) C(d_L, 2)` gives

   h(t) ≤ 9 [ (4/3)(s'_L + (2/3)(h_θ + log 2) + log|disc L|/d_L) + C(d_L, 2) + c_θ ],

   since (4/3)(2/3) = 8/9 < 1.

So "F(t) is cube-full" has finitely many, explicitly bounded solutions t ∈ R for every separable quadratic F. Over Z this is the 4-unknown equation F(t) = x³ y⁴ z⁵.

For m = 2 and three simple roots the four special points {θ_1, θ_2, θ_3, ∞} require a Belyi map, and the bound comes from the general Theorem 1 of the companion package.

## 2. Types ∅ and (μ): decidable unconditionally, and infinite when non-empty

**Theorem 2.** PROVED (unconditional). Suppose the type is ∅, or (μ) with a single θ (necessarily θ ∈ K, since the orbifold points form Galois orbits and the orbit has one element). Then:
- P_m(F) ≠ ∅ iff for each of the finitely many primes 𝔭 ∈ S' ∖ S there is t_𝔭 ∈ O_𝔭 with v_𝔭(F(t_𝔭)) ∈ {0} ∪ [m, ∞) and F(t_𝔭) ≠ 0;
- this condition is decidable;
- when it holds, P_m(F) is infinite.

*Proof.*

1. **Necessity.** Clear.
2. **The good primes take care of themselves.** At 𝔭 ∉ S', the condition on t ∈ R reads:
   - v_𝔓(t − θ) ∈ {0} ∪ [μ, ∞) at the orbifold point θ (if the type is (μ));
   - nothing at the other roots θ_j, since e_j ≥ m.
3. **Type ∅.** Every t ∈ R that lies, for each 𝔭 ∈ S' ∖ S, in the open set Ω_𝔭 := { t ∈ O_𝔭 : v_𝔭(F(t)) ∈ {0} ∪ [m, ∞), F(t) ≠ 0 } belongs to P_m(F).
   - Ω_𝔭 is a non-empty open set by hypothesis.
   - Strong approximation for R (the Chinese remainder theorem) gives infinitely many such t.
4. **Type (μ).** Fix t_𝔭 ∈ Ω_𝔭 for 𝔭 ∈ S' ∖ S, with t_𝔭 ≠ θ (possible since Ω_𝔭 is open). Look for t of the form

   t = θ + δ · z_μ^μ · z_{μ+1}^{μ+1},

   where δ ∈ R has support in S' ∖ S with v_𝔭(δ) = v_𝔭(t_𝔭 − θ), and z_μ, z_{μ+1} ∈ R are 𝔭-units for 𝔭 ∈ S' ∖ S.
   - At good primes, v_𝔭(t − θ) = μ v(z_μ) + (μ + 1) v(z_{μ+1}), which is 0 or ≥ μ. So the good-prime condition holds automatically.
   - At 𝔭 ∈ S' ∖ S, the unit u_𝔭 := (t_𝔭 − θ)/δ is attained as z_μ^μ z_{μ+1}^{μ+1} with z_{μ+1} := u_𝔭 and z_μ := u_𝔭⁻¹, modulo any power of 𝔭.
   - Choose z_μ, z_{μ+1} ∈ R by the Chinese remainder theorem so that t ∈ Ω_𝔭 for all 𝔭 ∈ S' ∖ S (Ω_𝔭 is open, so a congruence modulo a high power of 𝔭 suffices).
   - Infinitely many choices remain, and all but finitely many avoid the roots of F.
   - (δ needs a generator of a product of primes of S' ∖ S; if R is not principal, replace δ by an element of the right valuations at S' ∖ S that is a unit away from S' ∪ {some auxiliary prime 𝔮 ∉ S'}, and impose z ≡ 0 mod 𝔮^μ to absorb 𝔮. This is routine.)
5. **Decidability of the local conditions.** Ω_𝔭 ≠ ∅ is decided modulo a bounded power of 𝔭 (Hensel, via the 𝔭-adic Newton polygon of F at each residue class). □

## 3. The Euclidean type (2, 2): the exact remaining case, a Pell family

**Proposition 3.** The type is (2, 2) exactly when two roots θ_1, θ_2 have m/2 ≤ e_i < m and every other root has e_j ≥ m. Then (P¹, Δ_{F,m}) = (P¹, [∞] + ½[θ_1] + ½[θ_2]) has deg(K + Δ) = 0. The orbifold is Euclidean: neither Theorem 1 nor Theorem 2 applies.

The basic case is m = 2 with F = at² + bt + c separable, i.e. "F(t) = x² y³". Put D = b² − 4ac. Then

  F(t) = x² y³  ⟺  (2at + b)² − 4a y³ · x² = D, with 2at + b ≡ b mod 2a.

For each fixed y this is a Pell-type conic in (X, x) = (2at + b, x). So PV_2 for quadratic F asks whether **some member of the one-parameter family of Pell conics X² − (4a y³) x² = D, with discriminant parameter y free**, has a solution with X ≡ b (mod 2a).

- Instances are non-trivial: for t² + 1, y = 5 gives the Pell equation t² − 125x² = −1, which has infinitely many solutions (from t² − 5u² = −1 with 5 | u, e.g. (t, u) = (682, 305)).
- Local obstructions occur: for F = 4t² + 4t + 2 one has v_2(F(t)) = 1 for every t, so P_2(F) = ∅.
- Status: OPEN. No announced statement applies (Euclidean orbifold, special surface), and our methods do not decide it.

**Comparison with the H_3 product × Pell stratum.**
- Same shape: the integral points of the surface {F(t) = x² y³} fibre over the y-line into Pell conics with unbounded parameter.
- In the H_3 stratum pq = L(r, t), r² − dt² = up + vq + w, the fibres over q = κ are Pell conics with fixed discriminant d and moving right-hand side and congruence conditions.
- Here the discriminant moves.
- Both are the "Euclidean-base" situation in which Theorem 2 of the companion package is silent.

## 4. The resulting map

| type of (F, m) | Σ(1 − 1/μ_i) | status of PV_m (and of E_{F,m} over Z) |
|---|---|---|
| ∅ | 0 | decidable, unconditional; infinite when non-empty (Thm 2) |
| (μ), μ ≥ 2 | 1 − 1/μ | decidable, unconditional; infinite when non-empty (Thm 2) |
| (2, 2) | 1 | OPEN; equivalent to solvability in a discriminant-parameter Pell family (Prop 3) |
| anything else | > 1 | finite, explicit height bound, decidable — CONDITIONAL on AbcInequalityFields (Thm 1) |

Special cases:
- m = 2, F squarefree: deg F = 1 decidable; deg F = 2 OPEN; deg F ≥ 3 decidable (cond.).
- m ≥ 3, F squarefree: deg 1 decidable; deg ≥ 2 decidable (cond.).

## 5. Reverse direction and consistency

- The announced abc is used at one fixed degree with ε = 1/3 (Example 1.1) or ε chosen from the Belyi degree (Theorem 1). This is the standard use; there is no tension with known results.
- Finiteness in Theorem 1 cannot be unconditional with present methods. For m = 2 and deg F = 3, finiteness of powerful values is open unconditionally (Granville's result is abc-conditional).
- The infinite families of Theorem 2 show the type condition is sharp on the decidable-and-infinite side. Example: F = t(t − 1)(t + 1)² has type (2, 2) for m = 2 (the double root has μ = 1), so it lies on the open line, not the finite one.

## 6. Self-check

- *Ramification.* Step 2 of Theorem 1 needs 𝔓 unramified over 𝔭 so that v_𝔓(F(t)) = v_𝔭(F(t)). The ramified primes are in S'.
- *Integral versus S-integral.* For E_{F,m} over Z we use S = ∅. The primes dividing c and the discriminant are then **not** in S, which is why they appear as the local conditions in Theorem 2 and as the finite set absorbed in the abc constant (via S') in Theorem 1. Enlarging S to S' only enlarges the point set.
- *Height of t versus F(t).* We bound h(t); F(t) then has bounded height too. The x_j in E_{F,m} are determined up to finitely many choices by F(t).
- *Weakest step.* Theorem 1 for types needing Belyi (e.g. m = 2, three simple roots): it inherits the effective height comparison of the companion package, which on P¹ is elementary but whose constants were not written out. Example 1.1 is fully explicit.

## References

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityFields.lean).
A. Granville, *ABC allows us to count squarefrees*, IMRN 1998, no. 19.
S. Subburam, J. Tanti, *On the Diophantine equations f(x) = g(y)*, arXiv:1902.03734, Lemma 2.1 and Remark 2.2.
F. Campana (orbifold bases); A. Smeets (abc ⇒ Orbifold Mordell); G. V. Belyi.
Companion package: EffectiveOrbifoldMordellAndNonSpecialSurfaces.
