# Explicit multipliers for Manin's Theorem A algorithm, and two corrections to its §6

**Status.** Informal, not independently audited.

**Problem addressed.** F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. 23 (2023), arXiv:2007.10632, §1.3: "there are several steps in which the procedure is to iterate until we find a number that works, with no a priori bound on the size of the number, although it is likely possible to bound it in terms of dimension and other parameters such as the cardinality of the torsion subgroups in the homology of Y." The ineffective step is Lemma 3.3, whose proof "does not produce an effective bound" (§3, after the proof). This package makes Lemmas 3.3, 3.5 and 3.6 effective with explicit multipliers, assigns an explicit value to each of the searched integers q₀, …, q₄ of §6.2, and checks the argument against the known erratum to Lemma 3.4. It also records an error in the coset step of §6.3 (arXiv v3) and a missing relative condition in §4.

## Notation

H is a simply connected, homotopy-associative H-space of finite type, with power maps χ_s = id + ⋯ + id (s terms). For a finite abelian group or integer N and a degree k ≥ 1 put

  e_p(k) = min{ e ≥ 0 : 2p^e > k },  σ(N, k) = ∏_{p^a ∥ N} p^{a·e_p(k)}.

Then σ(N,k) = 1 for k ≤ 1 and σ(N,k) ≤ N^{log₂ k} for k ≥ 2. For an abelian group A, τ(A) is the exponent of its torsion subgroup (1 if there is none).

## Results

**Theorem 1 (effective annihilation by power maps).** Let (U,V) be a pair of spaces of finite type and k ≥ 1.

(a) If A is finite of exponent N, then (χ_s × id)* = 0 on H^k((H,o) × (U,V); A) for s = σ(N,k).

(b) If A is finitely generated and α ∈ H^k((H,o) × (U,V); A) satisfies Nα = 0, then (χ_s × id)*α = 0 for s = σ(N, k−1)·σ(τ(A), k).

(c) (Effective Lemmas 3.5 and 3.6(iii).) Let t = τ(H^k(H × U, o × U; Z)). For every r ≥ 1 and s = r^{⌊k/2⌋}·σ(t, k−1)·σ(τ(A), k),

  (χ_s × id)* H^k(H × U, o × U; A) ⊆ r·H^k(H × U, o × U; A).

(d) (The logarithmic factor is needed.) For H = BU with Whitney sum, χ₂* ≠ 0 on H⁴(BU; F₂), while σ(2,4) = 4 and χ₄* = 0 there.

Part (a) with (U,V) = (pt, ∅) is an effective Lemma 3.3. Part (b) is an effective Lemma 3.6(i), now also for pairs of the form (H,o) × (U,V). Part (c) replaces Manin's route through Lemma 3.4, which is false; see below. The proofs use only convolution powers in the mod-p cohomology Hopf algebra and the rational augmentation filtration, not the telescope argument of Manin's proof of Lemma 3.3.

**Theorem 2 (a search-free Postnikov induction).** Let Y be simply connected of finite type and rationally an H-space through dimension d, with Postnikov stages Y_n and H_n = ∏_{i=2}^{n} K(π_i(Y), i). In the induction of Manin §6.2 the following explicit values work, so no search is needed. For each stage 2 ≤ n ≤ d:

- q₀ = σ(N₀, n)·σ(τ(π_n), n+1), with N₀ = τ(H^{n+1}(H_{n−1}; Z));
- q₁ = σ(N₁, n)·σ(τ(π_n), n+1), with N₁ the exponent of the finite group H^{n+1}((H_n, o) × (M(û), H_n); Z);
- q₂ = σ(N₂, n−1)·σ(τ(π_n), n), with N₂ = τ(H^n(H_n × H_n × Y_n, o × Y_n; Z)).

Only at the top stage n = d:

- q₃ = the exponent of the finite group ⊕_{i≤d} H^{i+1}(M(u_d), H_d; π_i(Y));
- q₄ = τ(⊕_{i≤d} H^i(H_d × Y_d, o × Y_d; π_i(Y))), and r_d = q₃q₄.

Steps 4 and 5 of §6.2 (the maps v_n and the integers r_n) are needed only for n = d. With these choices the action satisfies (4.2) and (4.3) up to homotopy relative to o × Y_d, which is what the action on [X,Y_d]^f relative to A requires.

**Corollary 3 (sizes).** Let E be the least common multiple of N₀, N₁, N₂ over all stages, of q₃, q₄ and of τ(π_i(Y)), i ≤ d. Then r_d ≤ E², each stage multiplier q₀q₁q₂ is at most E^{6 log₂(d+1)}, and the total multiplier of u_d on π_i(Y) is at most E^{6(d−1) log₂(d+1)}. All these groups are computed from the effective-homology data before the multiplier is used, so every searched number becomes an assigned number. N₀, N₂ and q₄ are bounded in terms of d, the torsion of H_{≤ d}(Y) and the torsion of the integral cohomology of the Eilenberg–MacLane spaces K(π_i(Y), i). N₁ and q₃ are exponents of the relative cohomology of the rational equivalences û and u_d. For fixed d, all bit lengths are polynomial in the size of a simplicial Y, under the polynomial-time framework of Čadek et al. (see the companion package [ManinTheoremAComplexity](../ManinTheoremAComplexity/README.md)).

**Proposition 4 (erratum to §6.3, arXiv v3).** Manin's coset set S = {ψ_N = ψ₀ + v_d u_d φ_N : N ∈ G/r_dG} lies in a single orbit of the pushed-forward action, since v_d u_d ≃ χ_{r_d} gives ψ_N = ψ₀ + r_d a_N. The correct set is S = {ψ₀ + φ_N}. As printed, the algorithm returns only the extensions whose v_d-image lies in the orbit of ψ₀. Already for X = S², A = ∅ and Y = S² ∪_{3η} e⁴ (d = 4), the true answer [S², Y] = Z has Q ≥ 3 orbits, where Q is the degree of u_d on π₂ and is divisible by 3. The printed procedure returns one orbit and misses the class of the inclusion S² ⊂ Y. The fix is to delete v_d u_d.

**Proposition 5 (relative homotopies in §4).** The pushed-forward formula v_d(α·e) = r_dα + v_d e in [X, H_d]^{v_d f}, which §6.3 uses relative to A, needs the right square of (4.3) to commute up to homotopy relative to o × Y_d. Similarly, the action needs (4.2) relative to o × o × Y_d. Both maps agree strictly on these subspaces, and the choices of q₂ and q₄ in Theorem 2 kill the relative difference classes. Manin's text kills only the absolute classes. A homotopy that is not relative can move the rel-A class by the image of H^{i−1}(A; π_i(Y)).

## Check of the erratum to Lemmas 3.4 and 3.6(ii)

The erratum in [FibrewiseLifting.md §9](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md) is correct. For BU we have χ₂*c₂ = 2c₂ + c₁², which is not in 2H⁴(BU; Z) + torsion, and H⁴(BU; Z) = Zc₁² ⊕ Zc₂. The argument for Theorem A survives. Lemma 4.4 uses only Lemmas 3.3, 3.6(i) and 3.6(iii), and Theorem 1 proves these with explicit constants without Lemma 3.4. Theorem 1(c) gives s = r^{⌊k/2⌋} times torsion killers. For BU, k = 4 and r = 2 it gives χ₄*c₂ = 4c₂ + 6c₁² ∈ 2H⁴, which agrees with that file. The earlier file states "s = r^m with m = rank H^n/torsion" for Lemma 3.6(iii). That statement omits the torsion factor σ(t, k−1)·σ(τ(A), k) whenever H^k(H × U, o × U; Z) or the coefficients have torsion, and its exponent m can be replaced by ⌊k/2⌋. Theorem 1(b) also removes the lim¹ point that the same file raises about Manin's proof of Lemma 3.3, because it does not use that proof.

## Prior art

- The convolution-power argument (χ_{p^e}* = ε + ρ^{*p^e} on mod-p cohomology) is standard Hopf-algebra reasoning. In this repository it appears for products of Eilenberg–MacLane spaces with free coefficients in [FiniteCongruenceModel.md](../ManinExtensionProgram/FiniteCongruenceModel.md) and [EffectiveCongruenceTables.md](../ManinExtensionComplexity/EffectiveCongruenceTables.md). New here are the general H-space version for pairs (H,o) × (U,V), the explicit σ(N,k), the sharpness example and the effective form of Lemma 3.6(iii) with exponent ⌊k/2⌋.
- [EffectiveCongruenceTables.md §4](../ManinExtensionComplexity/EffectiveCongruenceTables.md) gives an explicit universal congruence modulus for a different decision procedure, the finite congruence model, using factorial and tower-type bounds. It does not bound the integers of Manin's own §6.2.
- Proposition 4 was found by reading the arXiv v3 LaTeX source of §6.3. We did not check the journal version.

## Open questions

- An a priori bound for N₁ and q₃ purely in terms of d, the torsion of H_*(Y) and π_{≤d}(Y). This needs a quantitative Hurewicz theorem modulo exponents for a rational equivalence whose effect on π_i is known to be multiplication by explicit integers.
- For products of Eilenberg–MacLane spaces the mod-p cohomology is primitively generated (Cartan; Milnor–Moore, cited by name, not opened). If so, σ(N,k) can be replaced by N there. This is plausible but not proved here.

## Credits

F. Manin (the algorithm and Lemmas 3.3–3.6). M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek, U. Wagner (polynomial-time Postnikov systems, arXiv:1211.3093). The erratum to Lemma 3.4 is from an earlier package in this repository.
