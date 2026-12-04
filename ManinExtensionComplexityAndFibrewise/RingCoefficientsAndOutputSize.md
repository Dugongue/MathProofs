# Coefficients ±1 over any finitely generated ring, the literal reading of Manin's Remark 7.10(1), and exponential output of Theorem A

**Status.** Written proofs, independently re-derived once, not peer reviewed.

Base result: the finite-image dichotomy over finitely generated commutative rings, [PortfolioTop30/ManinExtensions.md §1](../PortfolioTop30/ManinExtensions.md), in which equations Σ a_k B(x_k,y_k) = c have coefficients a_k in the base ring R. Theorem 1 over Z (Manin's Conjecture 7.2) is in [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md) and [TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md).

**What is new.** Theorem Z is a strengthening of the base result, not a new dichotomy: the base file proves it with coefficients in R, and over Z the restriction to coefficients ±1 is already available there (§3), so the new content of Theorem Z is the case R ≠ Z. The remark on the literal reading of Manin's Remark 7.10(1) (§2) and Proposition EXP (§3 below) are new.

## 1. Theorem Z: ring coefficients are dispensable

**Setting.** R is a finitely generated commutative ring; U, V, W are finitely generated R-modules; B: U × V → W is R-bilinear; I = ⟨B(U,V)⟩_R. Q-BLIN_Z(B): given rows Σ_k a_k B(x_k,y_k) = c with a_k ∈ Z and c ∈ W, decide solvability with x_k ∈ U, y_k ∈ V. Q-BLIN_{±1}(B): the same with a_k ∈ {±1}.

**Theorem Z.** If I is finite, Q-BLIN_Z(B) is decidable. If I is infinite, Q-BLIN_{±1}(B) is c.e.-complete. So the finite-image dichotomy holds verbatim with coefficients in {0,±1}; R enters only through the right-hand constants in W.

**Why the base proof does not give this.** In the base proof the general case descends to the domain D = R/𝔭 via B̄ = tB, and hard instances are lifted by multiplying lifted coefficients by t ∈ R. That needs t as a coefficient.

**Proof.** The finite case and the c.e. upper bound are as in the base theorem.

*Infinite case.* As in the base proof, take a prime 𝔭 minimal in Supp I with D = R/𝔭 infinite, and t ∈ R such that: I_𝔭 has finite length, t kills 𝔭U × V and U × 𝔭V, and M := tI ≠ 0 is a torsion-free D-module. Then B̄(ū,v̄) := tB(u,v) is a nonzero D-bilinear map Ū × V̄ → M with Ū = U/𝔭U, and by the domain case its problem with D-coefficients (rows Σ a_k B̄(ū_k,v̄_k) = c, a_k ∈ R) is c.e.-complete. We reduce it to Q-BLIN_{±1}(B).

Notation: U′ = U/U₀ and V′ = V/V₀ (quotients by the radicals); N_U = ker(U′ → U′_𝔭) and N_V likewise; I_τ = {w ∈ I : sw = 0 for some s ∉ 𝔭}. Fix R-generators e_1..e_n of U and f_1..f_J of V and put c_ij = B(e_i,f_j).

*The system.* Unknowns: frame unknowns a_i ∈ U and b_j ∈ V; for each multiplier m in the finite set {t·a_k} unknowns b^{(m)}_j ∈ V; for each term k the instance's u_k, v_k and an extra u′_k. Rows:
1. (frame) B(a_i,b_j) = c_ij;
2. (named multiples) B(a_i,b^{(m)}_j) = m·c_ij, a constant in W with coefficient 1;
3. (linking) B(u′_k,b_j) − B(u_k,b^{(m_k)}_j) = 0 for all j, with m_k = t·a_k;
4. (instance) Σ_k B(u′_k,v_k) = c.

All coefficients are ±1.

*Local frame lemma (domain-free).* Let ψ_b: U′_𝔭 → I_𝔭^J, u ↦ (B(u,b_j))_j, and ψ_f the same with f_j. ψ_f is injective (the f_j generate V and U′ is the radical quotient), so Im ψ_f ≅ U′_𝔭 has finite length ℓ (U′_𝔭 ⊂ I_𝔭^J). Row 1 gives ψ_b(Σ x_i a_i) = ψ_f(Σ x_i e_i), so ψ_b(⟨a_i⟩) = Im ψ_f has length ℓ. Then ℓ ≥ length Im ψ_b ≥ ℓ forces ker ψ_b = 0 and ⟨a_i⟩_𝔭 = U′_𝔭. Symmetrically φ_a: V′_𝔭 → I_𝔭^n, v ↦ (B(a_i,v))_i, is injective. No domain hypothesis is used. (A global count would fail: over Z a module can be isomorphic to a proper submodule, 2Z ≅ Z.)

*Soundness.*
- Row 2 gives φ_a(b^{(m)}_j − m b_j) = 0, so b^{(m)}_j ≡ m b_j mod N_V (and V₀).
- Row 3 gives ψ_b(u′_k − m_k u_k) = (B(u_k,n_j))_j with n_j ∈ N_V; each B(u_k,n_j) lies in I_τ and vanishes in I_𝔭. So u′_k = m_k u_k + ν_k with ν_k ∈ N_U + U₀. The ±1 rows do not force u′ = tu exactly; they force it up to 𝔭-local torsion and the radical, which suffices:
- since B(N_U,V) ⊂ I_τ, row 4 reads tΣ a_k B(u_k,v_k) + τ = c with τ ∈ I_τ;
- c and tΣ… lie in M, so τ ∈ M ∩ I_τ = 0 (if sw = 0 with s ∉ 𝔭 and w ∈ M, then s̄ ≠ 0 in D and M is D-torsion-free).

Hence Σ a_k B̄(ū_k,v̄_k) = c. Lifting coefficient choices is harmless: t(a + π)B(u,v) = taB(u,v) for π ∈ 𝔭.

*Completeness.* Lift a B̄-solution and put a_i = e_i, b_j = f_j, b^{(m)}_j = m f_j, u′_k = m_k u_k. ∎

**Remarks.**
- Over R = Z the ±1 restriction is trivial (a·B(x,y) is |a| copies of ±B(x,y)). The content of Theorem Z is the passage from R-coefficients to ±1 coefficients with W-constants for R ≠ Z, e.g. Z[x], F_p[t] or rings of S-integers.
- Garreta–Miasnikov–Ovchinnikov (arXiv:1805.02573, Thm 3.10 and Lemma 4.1) already give the dichotomy over any finitely generated commutative ring in a language with constants in every sort. Theorem Z is a statement about the raw constant-free, linear-free language.

## 2. The literal reading of Manin's Remark 7.10(1)

Manin's convention for "H10 over R with coefficients in S" puts both the coefficients and the constants in S. Take S = Z, an integral B extended to B_R: R^m × R^n → R^p, and unknowns in R^m, R^n.

- **(a) The naive dichotomy fails.** Take R = F_p[x] and B = multiplication, so I = R is infinite. The problem is decidable: a solution over R maps to one over F_p under x ↦ 0, and F_p ⊂ R, so solvability over R equals solvability over F_p, a finite check. More generally, if R retracts onto a finite subring, the literal problem is decidable for every integral B.
- **(b) Z-points.** If Z ⊆ R and there is a ring map R → Z, the literal problem for B_R is equivalent to Q-BLIN(B) over Z (same retraction argument), hence c.e.-complete for every nonzero integral B by Theorem 1. Example: R = Z[x].
- **(c) p = 1.** Let R be commutative and Z-torsion-free, and B a nonzero integer matrix. Then the literal problem is equivalent to H10_Z(R). Manin's proof of Theorem 7.9 goes through: Lemma 7.4 is stated for any ring; the Smith form is over Z; in ZᵀB′W = B′ one gets (det Z·det W − 1)·det B′ = 0 with det B′ ∈ Z∖{0} a non-zero-divisor, so Z, W ∈ GL(R); the conditions b_ℓℓ u′_ℓ = 0 give u′_ℓ = 0 and b₁₁ cancels, by torsion-freeness. For R = O_K, with Manin's Prop. 7.3 and Koymans–Pagano, this is c.e.-complete.
- **(d) Open.** Rings with no Z-point and no finite-subring retraction that are not finite over Z, e.g. F_p[x, 1/(x^p − x)] (no F_p-point). For p > 1 the frame lemma survives (the frame constants are integral), but named multiples do not, which leaves H10 over the centre with constants only.
  - For Z[1/2] and p = 1, (c) reduces the question to H10 over Z[1/2]. That is undecidable if Z is Diophantine in Z[1/2], which is known (for instance via Z = Z[1/2] ∩ Z_(2) and a Diophantine definition of Z_(2) in Q, J. Robinson); this was cited, not re-checked.

So "integer coefficients over R" must be stated with W-constants (Theorem Z). With Z-constants the answer is governed by the existential theory of R, not by I.

## 3. Proposition EXP: Manin's Theorem A output can be exponential for a fixed target

Let Y = S² ∪_{3η} e⁴ (rational H-space through degree 4; see the trichotomy file), X = #ⁿCP² (O(n) simplices) and A = ∅. Then [X,Y] = [X,Y₄] has at least 3^{n−2} orbits under Manin's acting group [X, H₄].

*Proof.*
- dim X = 4, so [X,Y] = [X,Y₄]. Liftable classes are a ∈ H²(X) = Zⁿ with Σ a_i² ≡ 0 (mod 3); lifts to Y₄ are unobstructed, and every residue ā on the quadric is realised.
- The action has act*x = q·h*ι + g*x in degree 2 (no cross term, since H²(H × Y) = H²H ⊕ H²Y). The orbit of a liftable class stays liftable. Taking a = 0 and h with h*ι = e₁ gives q² ≡ 0 (mod 3), so 3 | q. (This only uses that [X,H] → H²(X) is onto, which holds because Manin's H_d = ∏ K(π_n,n) has a K(Z,2) factor.) So the action preserves a mod 3.
- The number of orbits is at least #{ā ∈ F₃ⁿ : Σ ā_i² = 0}, which is 3^{n−1} for n odd and 3^{n−1} ± 2·3^{n/2−1} for n even, hence ≥ 3^{n−2} for n ≥ 2. ∎

So the output list of Manin's §6.4 algorithm has exponential size for a fixed target, and no algorithm with that output format runs in polynomial time. The bound holds for any H-space action through K(Z,2), not only Manin's choice of q. Steps A–B of §6.4 depend only on Y, step C is a linear Diophantine system (polynomial via HNF; it has no inequalities), and step D runs over r_d^{O(|X|)} cosets, so the algorithm is 2^{O(|X|)} times the cost of Manin's Theorem 5.1(h) for fixed Y, which was not analysed.

## Not included

The structure of [X,Y]_f in the critical dimension (fibre formula, rational derivative formula, computability of each fibre) was also worked out; it is superseded by the finite computable description in [ManinTop20/ManinOpenQuestions.md §2](../ManinTop20/ManinOpenQuestions.md) and is not repeated. The periodicity of the relation columns along orbits is also proved there ("A finite specification of all relation columns"), so it is not an open conjecture.
