# ConstantAmbiguityBarrierForHyperbolicDiophantineProblems

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

NP = D (J. Yu, hexagon 2612.00279; a second proof, verified in Lean, is in the package [ShortProofNPEqualsD](../ShortProofNPEqualsD/)) says that every NP language is the set of parameters x for which one fixed integer polynomial F(x, w) has a short integer zero. The statements announced by L. Alpöge and coauthor (December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public) include **uniform counts**. A variety all of whose subvarieties are of general type has at most a constant number of rational points, and the constant depends only on the degrees.

Put together, these give a barrier. Any Diophantine problem whose solution sets are "hereditarily of general type" has **constant ambiguity**: every yes-instance has between 1 and c witnesses. Such problems lie in UP_{≤c}, and UP_{≤c} ⊆ SPP. So none of them is NP-hard unless NP ⊆ SPP, a collapse that fails relative to an oracle. This answers the question asked in [RationalPointsOnHigherGenusCurvesInNP](../RationalPointsOnHigherGenusCurvesInNP/) (is RAT≥2 NP-hard?), in the negative modulo NP ⊆ SPP, for curves of bounded degree. It also says where the witnesses of any D-representation of an NP-complete language must live.

## Results

Notation. For F ∈ Z[x, w_1, …, w_k] and a polynomial p, L_{F,p} = {x ∈ N : ∃ w ∈ Z^k, |w_i| < 2^{p(ℓ(x))}, F(x, w) = 0}. This is the D-language (the same results hold with w ∈ N^k). V_x = {w ∈ Q̄^k : F(x, w) = 0} is the fibre. A variety over Q̄ is *hereditarily of general type* if every positive-dimensional irreducible closed subvariety of it is of general type. For a curve this means that every geometric component has geometric genus ≥ 2. UP_{≤c} is the class of NP languages that have a verifier with at most c accepting witnesses on every input.

| # | Statement | Status |
|---|---|---|
| 1 | **UP_{≤c} ⊆ SPP** for every constant c. The characteristic function is the GapP function Σ_{j=1}^{c} (−1)^{j+1} C(f, j), where f counts accepting witnesses | KNOWN (contained in FewP ⊆ SPP, Fenner–Fortnow–Kurtz); a self-contained proof is given |
| 2 | **Fixed families.** If V_x is hereditarily of general type for all but finitely many x, then L_{F,p} ∈ UP_{≤B} with B = ack(23, σ+1), σ = max(k, deg F). This holds for every p | PROVED using UniformBombieriLang.lean `Count` |
| 3 | **Bounded-degree curves with the curve in the input.** Fix δ and d. Consider RAT_{δ,d}: decide whether G(u, v) = 0 has a K-point, where K = Q[t]/(f) has degree ≤ d, G ∈ K[u, v] has degree ≤ δ, and the promise is that every geometric component of G = 0 has geometric genus ≥ 2. This problem, and its integral-point version over O_K, lie in PromiseUP_{≤B(δ,d)} | PROVED using UniformBombieriLang.lean `Count` and EffectiveMordellSharp.lean `AllDegrees.Mordell` / `AllDegrees.Siegel` (NP membership from the earlier packages) |
| 4 | **Thue equations of fixed degree r ≥ 4** (form F and m in the input) are in UP_{≤ack(23, r+1)}. **Thue–Mahler equations** of fixed degree r ≥ 4 with a fixed number s of primes (form, m and primes in the input) are in UP_{≤2r^s·ack(23, r+1)} | PROVED, same statements |
| 5 | **Barrier.** If any problem in 2–4 is NP-hard under polynomial-time many-one reductions, then NP ⊆ SPP. That implies NP ⊆ ⊕P and PP^NP = PP, and it fails relative to an oracle | PROVED (from 1–4); the consequences of NP ⊆ SPP are KNOWN (Fenner–Fortnow–Kurtz) |
| 6 | **Where the witnesses of D-universal polynomials live.** Let (F, p) represent an NP-complete language. Unless NP ⊆ SPP, infinitely many fibres V_x contain a positive-dimensional subvariety that is not of general type. Moreover, for every x, all witnesses of x lie on at most B irreducible subvarieties of V_x of degree ≤ B, none of which dominates a positive-dimensional variety of general type. At most B witnesses lie on zero-dimensional ones | PROVED using UniformBombieriLang.lean `Count`, `Lang` |
| 7 | **Sharpness in genus.** The barrier is false for genus 0 and genus 1. The Manders–Adleman instances αy₁² + βy₂ = γ (parabolas, genus 0) are NP-complete with unboundedly many witnesses. Integral points on Mordell curves y² = u³ + k (genus 1) are unbounded in number, by scaling the rational points of a rank-one curve. So genus ≥ 2 is exactly the curve range of the barrier | PROVED, unconditional |
| 8 | Unconditionally (Dimitrov–Gao–Habegger, Kühne, plus a 2-descent rank bound), the number of rational points on a curve in RAT_{δ,1} is at most 2^{O(ℓ/log ℓ)}, where ℓ is the input length. So the ambiguity is subexponential, but not constant | sketch, unconditional |

## Known versus new

KNOWN: UP_{≤c} ⊆ FewP ⊆ SPP, SPP low for PP, SPP ⊆ ⊕P (Fenner–Fortnow–Kurtz 1994; Köbler–Schöning–Torán); Manders–Adleman NP-completeness; Faltings; Dimitrov–Gao–Habegger and Kühne uniform bounds in terms of rank; Caporaso–Harris–Mazur (uniformity as a consequence of Bombieri–Lang). NP membership for genus ≥ 2 points, Thue and Thue–Mahler equations is from the earlier packages RationalPointsOnHigherGenusCurvesInNP and IntegralPointsThueMahlerAndTwoUnknownComplexity.

New here: the observation that the announced uniform count turns the hyperbolic Diophantine problems into constant-ambiguity NP problems. From this come the barrier (Results 2–5), the localisation of witnesses for D-universal polynomials (Result 6), and the exact genus threshold (Result 7). A literature search found no complexity-theoretic use of uniform boundedness of rational points.

## Weakest step

The identification of the Lean predicate `GeneralType` in UniformBombieriLang.lean (pluricanonical forms regular at every discrete valuation ring of the function field, with ratios generating it) with "of general type". The hypothesis of `Count` quantifies over all points ξ of X over all extension fields. We read this as "every irreducible closed subvariety of X_{Q̄} is of general type", with zero-dimensional ones satisfying the predicate trivially (checked in Proof.md §2). If `GeneralType` were stronger than general type, Results 2–6 would apply to a smaller class. The barrier itself (Result 5) would then still be proved, but for fewer problems.

## Open questions

1. Is RAT≥2(Q) NP-hard when the degree of the curve is part of the input? Uniform counts grow with the degree (ack(23, δ+1)), so the barrier does not apply. Is there a polynomial-in-δ count?
2. Genus 1 and genus 0 with two places at infinity (Pell type) carry no ambiguity barrier. Is any fixed family of genus-one curves NP-complete? See the companion package FewestUnknownsForNPCompleteFixedDiophantineFamilies.
3. Is NP ⊆ UP_{≤c} known to collapse the polynomial hierarchy?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz: UniformBombieriLang.lean (`Count`, `Lang`), EffectiveMordellSharp.lean (`AllDegrees.Mordell`, `AllDegrees.Siegel`), UniformMordellCountSharp.lean (`Count`, for the smooth-curve variant). J. Yu (NP = D, hexagon 2612.00279); K. Manders and L. Adleman; S. Fenner, L. Fortnow and S. Kurtz; J. Köbler, U. Schöning and J. Torán; L. Caporaso, J. Harris and B. Mazur; V. Dimitrov, Z. Gao and P. Habegger; L. Kühne; G. Faltings; A. Thue; K. Mahler. Companion packages: RationalPointsOnHigherGenusCurvesInNP, IntegralPointsThueMahlerAndTwoUnknownComplexity, ShortProofNPEqualsD.
