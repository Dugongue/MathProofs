# The curve layer of Hilbert's tenth problem: moving invariants and Brauer finiteness one level down

**Status: informal, not independently audited.** Theorems A, B and C(i) are proved (folklore ingredients, assembled here; we found no statement of the Turing equivalences in the literature). Theorem C(ii)–(iii) are proved conditionally, each hypothesis named. Section 5 lists conjectures. Revised 2026-12-10: the effectivity of 2-descent over ℂ(t) (Proof.md E6, case (b)), sketched in the first version, is now proved by an elementary argument (explicit 2-coverings and a finite group of classes unramified outside the bad places), and the genus-one membership test is made explicit by a fibre test (E7).

## The principle

A decision problem "does this variety have a K-point?" is Σ⁰₁ over every computable field K. Whether it is decidable is a question about the *answer set as the variety moves*. For curves we prove that the answer is governed by exactly two moving invariants, and that each is computable as soon as a certain Brauer group, one level below the field K, is finite:

| genus | moving invariant | computable because |
|---|---|---|
| 0 | the Brauer class of the conic (finitely many local invariants) | always (Hasse–Minkowski, Tsen) |
| 1 | the Mordell–Weil rank R(E) of the Jacobian | finiteness of an *arithmetic* Brauer group (Theorem C) |
| ≥ 2 | the finite set C(K) (Faltings set) | effective Mordell |

The surprise is genus one over ℂ(t): the Tate–Shafarevich group there is the geometric Brauer group of the elliptic surface, isomorphic to (ℚ/ℤ)^{b₂−ρ}, which is **infinite** for every elliptic surface with p_g ≥ 1. Yet the layer is decidable on K3 elliptic surfaces. Finiteness of Sha is not what decidability needs. What it needs is computability of the rank, and that comes from finiteness of the Galois-invariant Brauer group of the surface over its number field of definition (the Tate conjecture for divisors), one level down.

## Setting

𝒦 is the class of fields: (a) number fields; (b) ℂ(t), with inputs having coefficients in ℚ̄(t) (equivalently, by conjugation, in ℤ[t]); (c) global function fields F_q(t). The **curve layer** CL_K: given a quasi-projective curve U over K by equations, is U(K) ≠ ∅? CL_K^{≤1} is the same restricted to curves of geometric genus ≤ 1.

- R_K: E ↦ rank E(K) for elliptic curves E/K with K/k-trace zero (in case (b): non-constant E; constant curves are detected and treated separately).
- F_K: C ↦ C(K) for smooth projective curves of genus ≥ 2 with C(K) finite (in case (b), all non-constant C; in case (a), all C by Faltings).

## Main results

**Theorem A (curve-layer decomposition).** For K a number field or ℂ(t),
CL_K ≡_T R_K ⊕ F_K,
uniformly in K (one pair of reductions for all number fields). For K = F_q(t), CL_K^{≤1} ≡_T R_K. The reduction R_K ≤ CL_K is truth-table (n-covering probes); F_K ≤ CL_K uses punctured curves.

**Theorem B (ℂ(t)).** F_{ℂ(t)} is computable (Tan's explicit height inequality for non-isotrivial curves, de Franchis for isotrivial ones). Hence
CL_{ℂ(t)} ≡_T R_{ℂ(t)} ≡_T ρ,
where ρ is the Picard-number function on Jacobian elliptic surfaces X → P¹ over ℚ̄ (Shioda–Tate: ρ = R + 2 + Σ_v (m_v − 1)). In particular a decision procedure for Hilbert's tenth problem over ℂ(t) restricted to curves would compute the Picard number of every Jacobian elliptic surface over P¹_ℚ̄, which is not known unconditionally.

**Theorem C (Brauer finiteness one level down).** In all three cases R_K is left-c.e., and:
1. (ℂ(t), unconditional part) for E with surface X_E: Sha(E) ≅ Br(X_E) ≅ (ℚ/ℤ)^{b₂−ρ}, infinite when p_g(X_E) ≥ 1. The genus-one layer is decided **unconditionally** on all curves whose Jacobian surface is rational (χ = 1, where moreover Sha = 0 and the Hasse principle holds) or K3 (χ = 2, Sha infinite, ρ computable by Poonen–Testa–van Luijk 1210.3720).
2. (ℂ(t), general) one uniform algorithm decides CL_{ℂ(t)}^{≤1} on every input whose Jacobian surface X, defined over a number field k, satisfies the Tate conjecture for divisors T¹(X/k,ℓ), equivalently finiteness of Br(X_{k̄})^{G_k}(ℓ).
3. (F_q(t)) the analytic rank u(E) = ord_{s=1} L(E,s) is computable and R ≤ u; one uniform algorithm decides CL^{≤1} on every input whose Jacobian has finite Sha, equivalently whose elliptic surface over F_q satisfies T¹, equivalently finite Br(X). Known: rational and K3 elliptic surfaces, Ulmer's curves y² + xy = x³ − t^d.
4. (number fields; ours, afb184d over ℚ, extended verbatim) one uniform algorithm decides the genus-one layer on every E with some Sha(E)[p^∞] finite; Sha(E) is the Brauer group of the regular model over O_K.

So in each case the decidability hypothesis is finiteness of a Brauer group of the elliptic surface over the arithmetic base *below* K (O_K, F_q, or the number field of definition k ⊂ ℂ), never of the geometric Brauer group over K's algebraic closure of constants.

## Corollary table

| Prior result | How it is a special case |
|---|---|
| Hasse–Minkowski; Tsen | genus-0 row (invariant always computable) |
| G1 ≡_T RANK ≡_T MW over ℚ (ours, GenusOneLayerTuringEquivalencesAndHypothesisLadder `afb184d`) | Theorem A(a) genus-one part for K = ℚ; Theorem C(4) |
| (Γ) core decidable in analytic rank ≤ 1 (ours, GammaCoreDecidableInAnalyticRankAtMostOne `4a4fa31`) | Theorem C(4) on the locus where Kolyvagin gives finite Sha |
| Under effective abc the open part is genus one plus surfaces (ours, ManinDecidabilityMapUnderEffectiveAbc `7c6bb1b`; UniformABCCurvesNumberFieldsAndTowers `c7e14e1`) | Theorem A: effective abc ⇒ F_K computable (Elkies), so CL_K ≡_T R_K |
| PolynomialSectionsOfHyperbolicCurveFamilies (ours): H10 over O(ℂ) decidable in generic fibre dimension ≤ 1 modulo effective Mordell | Theorem B's genus ≥ 2 step is the unconditional ℂ(t) analogue (Tan's bound) |
| Poonen–Testa–van Luijk 1210.3720: ρ computable under T¹, unconditionally for K3 | Theorem B converts it into decidability statements for H10(ℂ(t)) restricted to curves |
| Tate, Milne, Kato–Trihan: over F_q(t), R = u ⟺ Sha finite ⟺ T¹ | Theorem C(3) |
| **New.** CL_{ℂ(t)} ≡_T ρ; decidable unconditionally over rational and K3 elliptic surfaces | Theorem B, C(1) |
| **New.** Refutation of "decidable ⟺ Sha finite": over ℂ(t), K3 Jacobians have Sha ≅ (ℚ/ℤ)^{22−ρ}, infinite, and their layer is decidable | Theorem C(1) |
| **New.** Every number field: CL_K ≡_T R_K ⊕ F_K, uniform in K | Theorem A |
| **New.** The genus ≤ 1 layer of H10(F_q(t)) is ≡_T rank and decidable modulo T¹ for elliptic surfaces over F_q, while full H10(F_q(t)) is undecidable (Pheidas 1991, q odd; Videla 1994, char 2) | Theorem A(c), C(3) |

## Consequences for the location of undecidability

- Over ℚ and totally real fields H10 is undecidable (Bhargava–Burungale 2611.16130, 2612.08971). By Theorem A, if Sha[p^∞] is finite for one p per curve and effective Mordell holds, this undecidability is carried by varieties of dimension ≥ 2 only. Conversely, a proof that some curve layer CL_K is undecidable would refute either finiteness of Sha for some E (for every p) or effective Mordell over K.
- Over F_q(t), modulo T¹ for elliptic surfaces over F_q, the undecidability of H10 found by Pheidas and Videla is not carried by curves of genus ≤ 1.
- Over ℂ(t), the classical open problem (Denef 1978; called "the most annoying piece of our ignorance" in Koenigsmann's survey 1309.0441) restricted to curves is exactly the problem of computing Picard numbers of elliptic surfaces.

## Open questions and conjectures (Section 5 of Proof.md)

1. **Conjecture M (moving invariant principle, surfaces).** For K ∈ 𝒦, the existence problem for K-points on surfaces over K is Turing-equivalent to computing a finite list of moving invariants of the surface and of its curve fibrations (Néron–Severi and Brauer data, ranks over the base points, Faltings sets, special cores). Over ℚ this is forced to be undecidable by Bhargava–Burungale, so the conjecture predicts that some invariant attached to a *family* (a rank function t ↦ R(E_t) over the base points of an elliptic surface over ℚ) is non-computable.
2. Is R_K ≤_T F_K or F_K ≤_T R_K for number fields? We expect the two invariants to be Turing-independent problems, both computable.
3. Is ρ (on Jacobian elliptic surfaces over P¹_ℚ̄) computable for χ = 3 without T¹? Equivalently by Theorem B: is CL_{ℂ(t)} decidable on those inputs?
4. Genus ≥ 2 over F_q(t): isotrivial curves can have infinitely many points via Frobenius; the right invariant there is not a finite set.

## Credits

Tsen; Lang–Néron; Shioda–Tate; Grothendieck (Brauer group III); Tan, Height inequality of algebraic points on curves over functional fields, Crelle 461 (1995), alg-geom/9502011; Poonen–Testa–van Luijk, Computing Néron–Severi groups and cycle class groups, Compositio 151 (2015), 1210.3720; Cassels and Cremona–Fisher–O'Neil–Simon–Stoll (explicit n-descent); Siksek (saturation); Tate, Milne, Kato–Trihan (BSD over global function fields); Ulmer, Annals 155 (2002); Faltings; Denef 1978; Pheidas 1991; Videla 1994; Koenigsmann 1309.0441; Bhargava–Burungale 2611.16130, 2612.08971.
