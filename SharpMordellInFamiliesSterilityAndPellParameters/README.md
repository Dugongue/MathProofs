# Sharp Mordell in families: no new finiteness by specialisation, and Pell parameters

**Status: written proof, not independently audited.** Results labelled PROVED (announced) use theorems announced by L. Alpöge and collaborator in December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). Each such result names the exact statement it uses.

## Question

The announced Sharp Mordell statement (SharpMordellConjecture.lean) bounds the height of a pointed curve by (1 + ε) times its conductor. The conductor is a sum of log N l over bad primes, each counted once (a radical), plus the field discriminant term. The earlier announced Plane bound (EffectiveMordell.lean) is instead linear in the height of the coefficients, with multiplier (15δd)^{2·10^9 d}. In a family of curves C_t, the conductor of C_t is a truncated counting function of the parameter t. Does this make parametrised genus ≥ 2 strata decidable? Typical strata: equations F(t, x, y) = 0 with genus ≥ 2 fibres, and Pell parameters t = (a, b) with a² − d b² = 1 together with a condition on the fibre over t.

## Results

| # | Statement | Status |
|---|---|---|
| A | Specialisation inequality. Let X → B be a non-isotrivial semistable fibration of genus g ≥ 2 curves over a number field, smooth over B ∖ D, where D has δ geometric points. For t ∈ (B ∖ D)(F) with [F:Q] ≤ s and x ∈ X_t(F): h_{ω_{X/B}}(x) ≤ (1 + ε)(N^{(1)}_D(t) + log\|d_F\|/[F:Q]) + O(1). Here N^{(1)}_D is the truncated counting function (each prime where t meets D counted once). | PROVED (announced: SharpMordellConjecture, `SharpMordellAllWith`) |
| B | **Sterility theorem.** Let Π be a set of parameters with N^{(1)}_{D_i}(t) ≤ h_{D_i}(t)/m_i + O(1) on Π for each point D_i of D (m_i ∈ {1, 2, …, ∞}; m_i = ∞ means integral). If the height-machine argument applied to the inequality of A bounds h(x) on π^{-1}(Π), then the base orbifold (B; m_i at D_i) is hyperbolic: 2q − 2 + Σ(1 − 1/m_i) > 0. In that case Π itself is already finite and computable by Sharp Mordell applied to the base, (B, t, D). So specialising Sharp Mordell never gives finiteness on a fibred surface whose parameter set is infinite. | PROVED (announced: SharpMordellConjecture; plus the canonical class inequality ω²_{X/B} ≤ (2g−2)(2q−2+δ) of Vojta, Szpiro and Tan) |
| C | Pell parameters are exactly on the boundary. For parameters on a Pell conic, integral points correspond to two points at infinity with m = ∞, giving −2 + 2 = 0, so the base is not hyperbolic. Every "Pell parameter × genus ≥ 2 fibre" problem, product × Pell included, is therefore untouched by Sharp Mordell, whatever the extra bad fibres. The same holds for parameters in Z (one point at infinity: −1) and in S-units (two points: 0). | PROVED (from B) |
| D | Power conditions make the base hyperbolic. A Pell value that is an m-th power puts multiplicity m at the two points y = 0 of the conic: −2 + 2 + 2(1 − 1/m) > 0 for m ≥ 2. Explicitly, if x² − d y² = 1 with y = w^m, d > 1 not a square and m ≥ 2, then log y ≤ (m/(2(m − 1)) + O(ε)) log d + C(ε). In particular log y ≤ (3/4 + ε) log d + C for m ≥ 3. Hence if the regulator satisfies R_d > (5/4 + ε) log d + C, no Pell y-value is a cube or higher power (and for squares the threshold is (3/2 + ε) log d). This holds uniformly in d and m, and over number fields with the discriminant term. | PROVED (announced: genus-0 clause of SharpMordellConjecture, `DiscMordell`, which is uniform abc) |
| E | Denef's polynomial-ring encodings over Z[z] and C[z] (Pell tori a² − (z² − 1)b² = 1, parameter n ∈ Z) use non-hyperbolic parameter orbifolds. By B, no Mordell-type input (Plane, Sharp, uniform counts) can make them decidable. The 3-unknown strata over Z fibred in genus ≥ 2 curves over the t-line are likewise untouched, so the bounds on the least number of unknowns for undecidability are unchanged. | PROVED (consistency) |
| F | What Sharp Mordell does add in families: the per-fibre search bound has slope 1 + ε in log rad(Disc(t)), not the Plane multiplier (15δd)^{2·10^9 d} on the coefficient height. This is a complexity gain with no change in decidability. | PROVED (announced) |

## Known versus new

That Vojta-type inequalities restrict to families through truncated counting functions, and the canonical class inequality itself, are classical. The sterility theorem B is a short argument we did not find stated. It pins down exactly why Sharp Mordell, though uniform and linear in the conductor, cannot decide any parametrised stratum beyond those already decided on the base. Result D is an elementary consequence of abc, which we believe is folklore; we did a light search only.

## Weakest step

A identifies the ψ-height of the announced statement (`IsPsiHeight`, any height attached to an ample presentation of the log-canonical class on a pointed family) with the Weil height of ω_{X/B} pulled back by the moduli map, up to O(1). For a semistable fibration the stable model maps to the universal curve over M̄_g, and ψ pulls back to the relative dualising sheaf. We use this identification without checking it against the exact Lean definition of `IsPresentation`. B also uses that a big divisor has positive intersection with the nef and big class ω_{X/B}.

## Open questions

1. Sterility for non-semistable families: the base change to semistable reduction changes the conductor and the discriminant at primes over D. Does B survive with the orbifold multiplicities replaced by the base-change ramification indices?
2. Higher-dimensional parameter spaces (families over surfaces): is the analogous necessary condition log-general type of the base orbifold, with the corresponding Bombieri–Lang statement on the base?

## Credits

L. Alpöge and collaborator, announced statements, December 2026, alpo.ge/statements_only.tar.gz (SharpMordellConjecture.lean, EffectiveMordell.lean, AbcInequalityFields.lean). P. Vojta, L. Szpiro and S.-L. Tan (canonical class inequality, strict form Tan 1995); S. Arakelov and A. N. Parshin (nefness and positivity of the relative dualising sheaf); H. Darmon and A. Granville, and F. Campana (orbifold Mordell from abc); J. Denef (Pell equations over polynomial rings); W. Ljunggren (x² − d y⁴ = 1). Companion package in this repository: EffectiveOrbifoldMordellAndNonSpecialSurfaces.

Proofs: [Proof.md](Proof.md).
