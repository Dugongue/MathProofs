# Skolem problem: tier collapse, the lax p-adic bridge, and profinite blindness

**Status: informal, not independently audited.** Full proofs are in [Proof.md](Proof.md). The Skolem problem and effective point Dynamical Mordell–Lang remain **OPEN**. This package is a no-go analysis, not progress on decidability.

## Summary

We place the Skolem problem (does a rational linear recurrence vanish somewhere?) in the fidelity hierarchy of reductions. That hierarchy ranks bridges by the truncation level of the solution space they preserve. The solution space here is the zero set Z(u) ⊆ ℕ.

1. **Tier collapse.** Z(u) is discrete, so all tiers ≥ 0 coincide. Deciding Z(u) ≠ ∅ (tier −1), computing |Z(u)| (tier 0) and computing Z(u) itself (labelled tier 0) are Turing-equivalent.
2. **The p-adic bridge is lax.** Skolem–Mahler–Lech interpolation gives an injection of Z(u) into the ℤ_p-zeros of finitely many p-adic analytic functions, together with a Strassmann upper bound. It is not a bijection, because of spurious zeros. Counting the spurious zeros is equivalent to the Skolem problem.
3. **Profinite blindness.** In a family of nondegenerate order-2 recurrences, yes-instances converge to a no-instance, and no-instances to a yes-instance. The convergence holds simultaneously in every ℚ_p, p odd. The full structured zero data agree in the limit:
   - residue class;
   - Strassmann count;
   - zero scheme with Galois and Frobenius structure;
   - position modulo p^m.
   So no algorithm reading only p-adic zero data, at any finite set of primes and to any precision, decides Skolem.
4. **Geometric blindness.** The torus formulation (𝔾_m², H_c) is constant up to automorphism along a family where the Skolem answer varies.

The missing datum is position (a height/archimedean localisation). It is not captured by any truncation level of any solution object.

## Results

| # | Statement | Status |
|---|---|---|
| 1a | S(u) = Z(u) is 0-truncated. Unlabelled tier-n invariants (n ≥ 0) are functions of |Z(u)|. Skolem is tier −1, locating is labelled tier 0 | PROVED |
| 1b | Sk ≡_T Cnt ≡_T Loc, uniformly over rational LRS (enumerate zeros, query emptiness of the shift past the last zero found) | PROVED (folklore in pieces; the LRS case of the DML point-hitting ⇔ effective DML theorem) |
| 2 | p-adic interpolation is a lax tier-0 bridge: an injection Z(u) ↪ ⊔ Z_{ℤ_p}(f_r) and a locally constant upper bound N_p(u). It is exact on the infinite part, an upper bound on the finite part | PROVED (from the cited interpolation and Strassmann) |
| 3a | For u^{(N)}_n = 2^{n−M_N+1} − 1 (yes) and v_n = 2^{n+1} − 1 (no), with M_N = lcm_{p≤N odd} ord_{p^N}(2): u^{(N)} → v in every ℚ_p (p odd). Symmetrically 2^{n+M_N} − 1 (no) → 2^n − 1 (yes) | PROVED |
| 3b | For large N the zero configurations of u^{(N)} and v at p agree in residue class, Strassmann count and zero-scheme type (one simple ℚ_p-rational point). Their positions agree mod p^{v_p(M_N)} → ∞ | PROVED |
| 3c | NO-GO: no type-2 algorithm reading p-adic names of zero configurations at finitely many odd primes decides Skolem, even on this order-2 family | PROVED |
| 4 | The geometric object (𝔾_m², H_c) for u^c_n = λ^n − cμ^n is independent of c up to ℚ-automorphism (étale homotopy type, Galois/ℓ-adic/Frobenius data, all structured truncations). Skolem(u^c) ⇔ c ∈ (λ/μ)^ℕ varies with c | PROVED |
| 5 | Interpretation: decidability on a class ⇔ a computable localisation bound. Known cases (order ≤ 4) get it from Baker-type bounds, an archimedean/height datum, not a tier | PROVED (equivalence); cited (order ≤ 4) |

## Verdict for the fidelity hierarchy on this problem

The hierarchy does **not** earn its existence on the Skolem problem except as a no-go. The solution space is discrete (collapse), and every structured enrichment built from p-adic or geometric data is blind (Theorems 3–4). The real difficulty is the density of ℕ in ℤ_p, and in ℤ̂: a topological position problem, not a homotopical one. For point Dynamical Mordell–Lang the same holds: linear point-hitting is many-one equivalent to Skolem, and point-hitting is equivalent to effective DML. Non-trivial tiers can appear only for positive-dimensional sources, where tier −1 is already Σ⁰₁-complete (J. Bell, arXiv 2610.22123).

## Prior art and credits

Skolem, Mahler, Lech (SML and the p-adic method); Strassmann; Berstel–Mignotte 1976 (decidability of the infinite part); Mignotte–Shorey–Tijdeman and Vereshchagin (order ≤ 4); Baker (linear forms in logarithms); Bell–Ghioca–Tucker (DML for étale maps); J. Bell (arXiv 2610.22123). Companion package `DynamicalMordellLangArithmeticalPositionAndEffectivity` (Theorems C, D). The density observation is elementary. Its use as a no-go for structured p-adic bridges, and the hierarchy placement, are ours.

## Open questions

1. Is there an enrichment of Z(u) that is *not* continuous in finitely many places and *not* a height bound, but still a homotopy or structure invariant, and that transfers Skolem information? Theorems 3–4 exclude the p-adic and geometric candidates.
2. Point DML from positive-dimensional sources: does the solution object S(n) = fⁿ(Z) ∩ V carry a tier-0 invariant, such as the π₀ count of S(n), that is decidable when the tier −1 question is not?
3. Is there a profinite-continuous invariant that decides Skolem on a natural *subclass* strictly larger than the classes with a computable archimedean bound?
