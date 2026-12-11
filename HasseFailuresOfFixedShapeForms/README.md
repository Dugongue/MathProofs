# Hasse failures of fixed-shape forms: rare but not enumerable

Status: informal, not independently audited.

## New arXiv inputs combined with our results

- T. Browning, A. Zanoli, arXiv:2611.33932, Theorem 1.1: almost all cubic surfaces satisfy the Hasse principle. Together with Browning–Le Boudec–Sawin (Ann. of Math. 2023, Theorem 1.1) this completes the Poonen–Voloch conjecture (Conjecture 2.2(ii)) throughout the Fano range.
- M. Bhargava, A. Burungale, *Hilbert's tenth problem over totally real number fields*, arXiv:2612.08971, Corollary `cor:main`(2): one fixed quartic U(T, W) in a fixed number of variables reduces integer solvability to solvability over every subring of a totally real field, with integer witnesses on the positive side.
- Our side: the project's programme of fixed-shape Hilbert's tenth problem over ℚ (packages ExistentialRankAndIsolatedPointsManinCrossover, HypersurfaceHassePrinciple, GenericDecidabilityAtFixedShape), which asks how undecidability sits inside a family whose generic member is well understood.

## Main theorem

Let n be the number of witness variables of the Bhargava–Burungale quartic for K = ℚ (padded to n ≥ 4) and N_0 = 4n + 1. For every N ≥ N_0 and every even d ≥ 14:

1. Deciding whether an integral form of degree d − 6 or d in N variables has a nonzero rational zero is Σ⁰₁-complete.
2. The set HPF(d, N) of everywhere locally soluble forms of shape (d, N) with no nonzero rational zero is Π⁰₁-hard; in particular it is not recursively enumerable and no algorithm decides the Hasse principle for ELS forms of this shape. The reduction t ↦ F_t lands entirely inside ELS forms.
3. If d ≤ N − 1 (Fano range), HPF(d, N) has density 0 among ELS forms (Poonen–Voloch conjecture, now proved by BLS + Browning–Zanoli).
4. No computable function of the coefficient norm bounds the least height of a rational point on every solvable form of shape (d, N).

The construction: homogenize U, force the homogenizing variable to be nonzero with the 2-adically anisotropic gadget X_1² + X_2² + X_3² − 7W² − 2Z_0² (solvable at Z_0 = 1 for every integer W by Legendre's three-square theorem), take a sum of fourth powers, and multiply by S(v_1, v_2, v_3)² + Σ v_i⁶ with S Selmer's cubic 3x³ + 4y³ + 5z³, which is anisotropic over ℚ and supplies a local point everywhere.

## Results table

| Statement | Status |
|---|---|
| Lemma 1: x² + y² + z² − 7w² anisotropic over ℚ_2 | proved |
| Lemma 2: 7w² + 2 is a sum of three squares for all integers w | proved (Legendre) |
| Lemma 3: degree-8 encoding G_t, rational zero ⇔ t ∈ S | proved modulo arXiv:2612.08971 Corollary `cor:main`(2) and its proof |
| Lemma 4: Selmer factor anisotropic over ℚ, ELS | proved (Selmer 1951) |
| Theorem (1), (2), (4) | proved modulo the same input |
| Theorem (3), density zero | proved modulo BLS Thm 1.1 and arXiv:2611.33932 Thm 1.1 |
| HPF(d, N) Π⁰₁-complete | needs decidability of everywhere local solubility (not proved here) |
| Smooth Hasse failures of fixed Fano shape not r.e. | open; would refute Colliot-Thélène's conjecture |

## Why it matters

The Poonen–Voloch theorem says that, in each Fano shape, the Hasse principle is a theorem for almost every form. The result above shows that this almost-sure statement cannot be upgraded to a decision procedure at the same fixed shape: the exceptional set is thin in density but maximally complicated in the arithmetic hierarchy, and the typical least-height bounds of Browning–Zanoli (Theorem 1.2) cannot hold uniformly with any computable bound. Density and decidability separate at a single fixed degree and dimension.

## Prior art

- Undecidability of rational solvability of forms is immediate once ℤ is Diophantine in ℚ (Bhargava–Burungale 2611.16130); a fixed-ambient projective version is Theorem 1 of the package ExistentialRankAndIsolatedPointsManinCrossover (via Fehm–Hu arXiv:2612.13457). The present construction is independent and gives a fixed degree as well as a fixed dimension.
- HypersurfaceHassePrinciple treats smooth hypersurfaces; it does not contain the ELS-forcing product or the density comparison.
- Using an anisotropic ELS factor to force local solubility is a standard trick; we claim no novelty for it individually.

## Open questions

- Is HPF(d, N) Π⁰₁-complete, i.e. is everywhere local solubility of an arbitrary integral form decidable (uniformly in the form)?
- Smallest shape: can d = 14 be lowered, or odd degrees reached, with a fixed number of variables?
- Smooth members: is there any fixed Fano shape in which the smooth Hasse failures are not recursively enumerable? (Colliot-Thélène's conjecture says there are none for dimension ≥ 3.)
- Quantitative: is there a computable ψ with least height ≤ ψ(‖F‖) for all but a density-zero, non-r.e., set of solvable forms of shape (d, N)?

## Credits

Browning–Zanoli (arXiv:2611.33932) and Browning–Le Boudec–Sawin for the density input; Bhargava–Burungale (arXiv:2611.16130, arXiv:2612.08971) for the fixed quartic; Poonen–Voloch for the conjecture; Selmer for the anisotropic cubic.
