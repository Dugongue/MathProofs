# Proofs

## 0. Input statement

Statement 40 of Alpöge et al. (Dec 2026), `SkolemProblem`, is quoted here in recurrence-agnostic form.

Take an integer recurrence of order N ≥ 1, u_{k+N} = Σ_{j<N} a_j u_{k+j}, with a_j, u_0, …, u_{N−1} ∈ ℤ and all absolute values at most M. (The Lean file lists the coefficients in reversed order; reversing them changes nothing below.) The statement gives:

- (40a) If u has a zero, it has one at some index k ≤ B(N, M) := skolemExplicit(N, M), a computable function.
- (40b) There is a computable map from (a, u_0..u_{N−1}) to a finite list F ⊂ ℕ and a finite list of pairs (r_i, L_i) such that u_k = 0 ⟺ k ∈ F or (k ≥ r_i and k ≡ r_i mod L_i for some i).
- (40c) For simple recurrences there is a computable positivity decision, with explicit thresholds signsExplicit(k, H). A recurrence is simple here when its characteristic polynomial is separable and has nonzero constant term.

No condition on the characteristic polynomial is imposed in (40a) and (40b). Degenerate recurrences, repeated roots and the root 0 are all allowed.

Statement 41, `SkolemPositivity`, adds decidability of positivity and ultimate positivity on the "tame" classes, and for all recurrences of order ≤ 5.

## 1. Theorem A (rational recurrences)

**Theorem A.** Let u_{k+N} = Σ_{j<N} a_j u_{k+j} with a_j ∈ ℚ and u_0, …, u_{N−1} ∈ ℚ. Let D ≥ 1 be a common denominator of the a_j and E ≥ 1 a common denominator of the initial values, and write a_j = α_j / D and u_j = β_j / E. Let H bound all |α_j| and |β_j|. Put v_k = E·D^k·u_k. Then:

1. v is an integer recurrence with coefficients a_j D^{N−j} = α_j D^{N−1−j} and initial values β_j D^j. All of these have absolute value at most H·D^{N−1}.
2. v_k = 0 ⟺ u_k = 0, and sign v_k = sign u_k.
3. χ_v(X) = D^N χ_u(X/D). So v is simple ⟺ u is simple.

Consequently, if u has a zero then it has one at some k ≤ skolemExplicit(N, H·D^{N−1}). The zero set of u is computable. For simple rational u, positivity and ultimate positivity are decidable.

*Proof.* (1) We have v_{k+N} = E D^{k+N} Σ_j a_j u_{k+j} = Σ_j a_j D^{N−j} · (E D^{k+j} u_{k+j}) = Σ_j (α_j D^{N−1−j}) v_{k+j}. Each exponent N−1−j is ≥ 0, so the coefficients are integers. The initial values are v_j = E D^j β_j / E = β_j D^j ∈ ℤ for j < N. Induction on k shows v_k ∈ ℤ for every k. The size bound is immediate because j ≤ N−1.

(2) holds because E D^k > 0.

(3) χ_v(X) = X^N − Σ a_j D^{N−j} X^j = D^N((X/D)^N − Σ a_j (X/D)^j) = D^N χ_u(X/D). The roots of χ_v are D times the roots of χ_u, with the same multiplicities. The constant terms satisfy χ_v(0) = D^N χ_u(0).

The consequences follow from (40a), (40b) and (40c) applied to v. Ultimate positivity of simple v is also decidable: it is clause `ultimatePositivitySimple` of statement 41. It can also be derived from (40c) by shifting. Let N_0 = signsExplicit(k, H). Then u is eventually nonnegative ⟺ u_m ≥ 0 for all m ≥ N_0, by `PositivityThresholdWith`. The latter is the positivity of the shifted simple recurrence (u_{N_0+m})_m, which is decidable by (40c). ∎

## 2. Theorem B (number fields, every order)

**Input format.** The number field K = ℚ(θ) is given by the minimal polynomial of θ over ℚ, of degree d. Elements of K are given as ℚ-linear combinations of 1, θ, …, θ^{d−1}. A finite set of complex algebraic numbers, each given by its minimal polynomial and an isolating disc, generates a number field. A primitive element and these coordinates are computable (classical primitive element algorithm). So "recurrences over ℚ̄" is covered.

**Theorem B.** Let u_{k+N} = Σ_{j<N} a_j u_{k+j} with a_j, u_0, …, u_{N−1} ∈ K, [K:ℚ] = d. Define coordinates w_0(k), …, w_{d−1}(k) ∈ ℚ by u_k = Σ_i w_i(k) θ^i, and set S_k = Σ_i w_i(k)². Then S is a rational recurrence of order m ≤ (dN)², and its coefficients and initial values are computable from the input. Moreover S_k = 0 ⟺ u_k = 0. Hence:

- whether u has a zero is decidable;
- the zero set of u is computable as a finite set together with finitely many progressions;
- if u has a zero, it has one at some k ≤ skolemExplicit(m, H_S·D_S^{m−1}), where D_S and H_S are the denominator data of S as in Theorem A.

*Proof.* Let s_k = (u_k, …, u_{k+N−1}) ∈ K^N and let A ∈ K^{N×N} be the companion matrix, so s_{k+1} = A s_k. Identify K^N with ℚ^{dN} through the basis θ^i e_r. Multiplication by A is then a ℚ-linear map T with a computable matrix in ℚ^{dN×dN}. Its entries come from the multiplication table of θ and the coordinates of the a_j. Let ℓ_i : ℚ^{dN} → ℚ be the coordinate functional picking out the θ^i-coefficient of the first component. Then w_i(k) = ℓ_i(T^k s_0).

Products of coordinates are linear functionals of tensor powers: w_i(k)² = (ℓ_i ⊗ ℓ_i)((T ⊗ T)^k (s_0 ⊗ s_0)). Put λ = Σ_i ℓ_i ⊗ ℓ_i, a functional on ℚ^{dN} ⊗ ℚ^{dN} = ℚ^m with m = (dN)². Then S_k = λ(U^k σ) with U = T ⊗ T and σ = s_0 ⊗ s_0.

Let χ_U(X) = X^m − Σ_{j<m} b_j X^j ∈ ℚ[X] be the characteristic polynomial of U. It is computable, for example by Faddeev–LeVerrier or as the determinant over ℚ[X]. By Cayley–Hamilton, U^{k+m} = Σ_j b_j U^{k+j}. Applying λ(· σ) gives S_{k+m} = Σ_j b_j S_{k+j}. The initial values S_0, …, S_{m−1} are computable rationals.

Finally, w_i(k) ∈ ℚ, so S_k = Σ w_i(k)² = 0 ⟺ every w_i(k) = 0 ⟺ u_k = 0, because 1, θ, …, θ^{d−1} is a ℚ-basis.

Apply Theorem A to S. ∎

*Remarks.* (i) Restricting U to the symmetric square gives order ≤ dN(dN+1)/2. The norm trick N_{K/ℚ}(u_k) also works, with order ≤ N^d. Both are classical reductions, and we use the tensor form only because it is the shortest to write. (ii) The reduction does not preserve simplicity or signs. This is why positivity is treated separately in §4. (iii) Nothing above uses the size of the order: Theorem B holds for every N.

## 3. Corollary C (variants)

All of the following are decidable for recurrences over a number field K, given as above. Where relevant, the zero set or the answer set is computable.

1. **Target value.** Given α ∈ K, does u_k = α for some k? The sequence u_k − α satisfies the recurrence with characteristic polynomial (X − 1)χ_u(X), of order N+1. Apply Theorem B.
2. **Finite target set.** Given α_1, …, α_s, does u_k lie in the set for some k? Hadamard products of recurrences are recurrences: the tensor construction of §2 applied to the sequences u − α_i gives a recurrence for Π_i (u_k − α_i) of order ≤ (N+1)^s. Apply Theorem B.
3. **Simultaneous zeros.** Given u^{(1)}, …, u^{(r)}, is there a k with u^{(1)}_k = … = u^{(r)}_k = 0? Take the direct sum of the state spaces and sum the squares of all ℚ-coordinates of all r sequences. The proof of Theorem B goes through verbatim.
4. **Equality at the same index.** u_k = v_k is the zero problem of u − v, which is a recurrence of order ≤ N_u + N_v.
5. **Infinitude and count.** By (40b), the zero set is a finite set plus progressions. It is infinite iff the progression list is nonempty, and otherwise its size is computable.

## 4. Theorem D (positivity: exact scope)

**(i) Simple rational recurrences.** Positivity and ultimate positivity are decidable (Theorem A and statement 40/41).

**(ii) Simple real-algebraic recurrences.** These are decidable as well. This is Lemma 1 of the earlier package LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity, which turns a simple real-algebraic positivity instance into simple integer instances by the reduction of Karimov, Kelmendi, Nieuwveld, Ouaknine and Worrell. We do not re-prove it here. The root 0 is handled by a shift: if χ = X^e χ_0 with χ_0(0) ≠ 0, then (u_{k+e}) satisfies χ_0, and the first e terms are checked directly.

**(iii) Non-simple recurrences.** Statement 41 decides positivity and ultimate positivity for every integer recurrence all of whose residue classes, modulo skolemPeriod(k), are tame. A class is tame when it is Stable, Oscillating, has dominant count ≤ 5 or = 7, or has count 6 and is not critical. It also decides every recurrence of order ≤ 5, which Ouaknine and Worrell already proved unconditionally. By the earlier package AnnouncedSkolemAndPositivityStatementsConsistency (Prop. 3.3), the non-tame residue consists of two kinds of class:
- count-6 classes with one real double root and one conjugate pair of double dominant roots in the critical relation 0 < |B| < 7A;
- classes of dominant count ≥ 8 that are neither Stable, nor Oscillating, nor simple-dominant.

For the first kind, Ouaknine and Worrell showed that deciding positivity on these classes would compute the Lagrange constant L(θ) = liminf n·‖nθ‖ of θ = arg(λ)/2π for algebraic λ on the unit circle that are not roots of unity. Such θ is irrational, and e^{2πiθ} = λ is algebraic. By Gelfond–Schneider, θ is therefore transcendental: if θ were algebraic and irrational, then (−1)^{2θ} = λ would be transcendental.

Every Diophantine-approximation statement among the 41 (EffectiveRoth, EffectiveRidout, EffectiveSubspace) bounds approximations to **algebraic** numbers, or to linear forms with algebraic coefficients evaluated at algebraic points. Baker's theorem gives only ‖nθ‖ ≥ n^{−C}, which is far from the precision needed for L(θ). So none of the 41 statements, and no combination of them that we know of, yields positivity in this residue. This is an assessment of method, not an independence proof. The entry's positivity companion therefore remains **open exactly on the non-tame non-simple classes**.

## 5. Remark: two independent indices

The problem "u_k = v_l for some k, l" is a different problem, not covered by any of the above. Already for u_k = 2^k and v_l = c·3^l it is an exponential equation in two exponents. Effective treatment of such equations in general requires effective S-unit/Subspace arguments in several exponents. The equation's terms are exponential polynomials, not points of bounded height in a fixed hyperplane arrangement, so EffectiveSubspace does not apply verbatim. We leave it open.
