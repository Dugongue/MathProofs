# General laws from the newest Hexagon works (2612.01193–01270), ranked

Status: index of six packages; every entry is a written proof, not independently audited. No law reaches the 7+ band of standing questions many would cite.

The 68 works posted to Hexagon between 2612.01193 and 2612.01270 were crossed with each other and with the Manin/decidability programme (Manin Conjecture 7.2, the decidability frontier, K₀(Var), invariants vs canonical forms, earlier law collections). A candidate counted as a law only if it recovers at least four earlier results, proves a new case, and implies something none of its instances implies alone.

## Ranking (score 10 = famous problem settled, 7–8 = standing question many would cite, 5–6 = named specialist question)

| # | Package | Law | Status | Score |
|---|---|---|---|---|
| 1 | [UniformizationFlipsDecidabilityOfSpecialPoints](../UniformizationFlipsDecidabilityOfSpecialPoints/) | Uniformization flips decidability: special (CM) points on the uniformizing domain have Σ⁰₁-complete existential theory (ℚ = {x : x+i and x+√−2 are imaginary quadratic numbers in the upper half-plane}; extends to 𝔥ⁿ, Hilbert, Siegel, type IV/K3, cubic fourfolds; torus analogue). On the quotient: decidable for Y(1)ⁿ, μ_∞, rank ≤ 2 | Upstairs PROVED (via Bhargava–Burungale); downstairs for A_g / orthogonal / Hecke CONDITIONAL on announced effective Zilber–Pink (Alpöge et al., as in 2612.01192, 01220, 01229) | 6.5 |
| 2 | [EffectiveAndreOortIsExistentialDecidability](../EffectiveAndreOortIsExistentialDecidability/) | For every André–Oort setting: deciding equations in special points ⇔ computing special closures ⇔ (with listing) a computable complexity bound; a decision procedure plus ineffective André–Oort yields effective André–Oort | Equivalence PROVED; Y(1)ⁿ unconditional; K3 CM/ρ=20 membership, Picard-jump and ℂ(t) rank-jump loci CONDITIONAL on 2612.01229 + announced inputs | 5.5 |
| 3 | [RankBoundsTransferToColouringAndPurePairs](../RankBoundsTransferToColouringAndPurePairs/) | Any bound D(M) ≤ φ(rank M) transfers with the same exponent to colouring (χ ≤ 2^{φ(r+1)}), pure pairs, and Fourier sparsity on finite abelian groups (XOR functions, Cayley graphs) | Transfer PROVED for every φ; exponent 1/3 uses 2612.01226 as input (1/2 unconditionally via Sudakov–Tomon) | 5.5 |
| 4 | [NoLoopsOnlyInGaloisTwistedComponents](../NoLoopsOnlyInGaloisTwistedComponents/) | Over any field with separable endomorphism centre, finite projective dimension kills the untwisted part of Ext¹(S,S); strong-no-loop counterexamples (2612.01270) are exactly Galois-twisted and become oriented cycles of length ord σ over the closure | PROVED (Igusa–Liu–Paquette cited); new: over F_q only Frobenius-twisted loops, over ℝ no loops for End(S) ∈ {ℝ, ℍ} | 5 |
| 5 | [DiophantineExponentQuestionsHierarchyLaw](../DiophantineExponentQuestionsHierarchyLaw/) | On computable reals: irrationality, μ ≥ r, Liouville Π⁰₂-complete; bad approximability Σ⁰₂-complete; μ ≤ r and μ = 2 Π⁰₃-complete; hence no Σ⁰₂/Π⁰₂ certificate (incl. bounded Hankel gaps) captures exponent two | PROVED; reductions near folklore | 4 |
| 6 | [QLegendreFormulaForCyclotomicContent](../QLegendreFormulaForCyclotomicContent/) | Cyclotomic content of Padé approximants along orders divisible by m has degree M²/(2ψ(m)) + O(M); prime-power case is a q-deformation of Legendre's formula; recovers the M²/6 saving of 2612.01210 / 01216 | PROVED | 3.5 |

## Common thread

The two top laws say the same thing from two sides: for special points, **decidability of the existential theory is the same as effectivity of the finiteness theorem**, and passing to the uniformizing domain destroys it (ℚ becomes definable, so Hilbert's tenth problem over ℚ embeds). This places the effective unlikely-intersection wave (2612.01192, 01194, 01220, 01229) exactly on the decidable side of the Manin 7.2 frontier.

## Killed during the search
- Fixed-game universality for impartial games (core is Larsson–Wästlund 2013; fixed form is a renaming of fixed-object universality).
- A P-position reflection law suggested by 2612.01256 (refuted by the subtraction set {1,4}).
- K₀(Var) nilpotents as separativity defects (already published as GrothendieckRingNilradical).
- Smoothability decidability from 2612.01258 (relabelling of the compactness law); witness-degree transfer from 2612.01202 (standard).
- Littlewood is Π⁰₂ (already in ArithmeticalFormsOfSixAnalyticConjectures); a mod-p Hankel law (renaming of the 2612.01211/01215 method).
- Th(ℂ, CM) decidable (proved by Scanlon, arXiv 2508.17485; cited as an instance); a product law for Y(1)ⁿ × G_mᵐ; a Hodge-locus law beyond Shimura type.

## Open questions
- Existential theory of (ℂ, graph of j); the partial quotient by U(ℤ) (q-coordinates of CM points); compact Shimura data upstairs; full first-order theory of (ℂ, CM points of A_g).
- Do large pure pairs imply the log-rank bound (converse transfer)?
- A strong-no-loop counterexample with quadratic endomorphism field (is strong no loop true over ℝ?).
- Is μ = 2 still Π⁰₃-complete restricted to Mahler or Lambert values?

## Credits
Hexagon works 2612.01192, 01194, 01201, 01202, 01206, 01210, 01211, 01215, 01216, 01220, 01226, 01229, 01237, 01238, 01240, 01251, 01256, 01258, 01270 and their authors; Bhargava–Burungale (arXiv 2611.16130); Scanlon (arXiv 2508.17485); Igusa–Liu–Paquette; Sudakov–Tomon; Lovász–Saks; Nisan–Wigderson; Sanyal; Larsson–Wästlund. Announced results of Alpöge et al. are used as named inputs.
