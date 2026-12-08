# Gaussian main terms of threshold circuits

Status: **written proof, not independently audited.** Informal mathematics only.

On the Boolean cube the Hardy–Littlewood circle method is exact Fourier analysis modulo a large M. Its main term (the major arc at 0) is the acceptance probability of the same threshold circuit under Gaussian inputs, which is the singular integral. This package shows that computing this main term is already the whole problem, one layer down, even for the most regular bottom layer possible. It also identifies the programme's "rank dichotomy recursion" with the known regularity-lemma plus invariance-principle method, and states exactly what that method can count.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Exact circle-method identity for Σ_x h(Ax) over {0,1}^n; it gives exact #SAT for any function of k threshold gates of polynomial weight in Õ(n·M^k) time, nontrivial only for k = o(n/log n) | KNOWN (folklore; equivalent to dynamic programming) |
| 2a | Sign gadget: D ∘ [x_i ≥ ½] equals D on the cube, and its Gaussian main term equals acc(D) exactly (error 0) | PROVED |
| 2b | Hadamard gadget: D ∘ (±1-weight Hadamard layer) has the most regular bottom layer possible (τ = n^{−1/2}), and its Gaussian main term equals acc(D) | PROVED |
| 3 | Computing Gaussian main terms of depth-(d+1) threshold circuits, even with a ±1 bottom layer, is at least as hard as CAPP for depth-d threshold circuits (n a power of 2; general n with the sign gadget). For d = 2 this is at least as hard as THR∘THR CAPP, the current frontier | PROVED |
| 4 | "High rank equidistributes, low rank recurses" on the cube = PTF/halfspace regularity lemma + invariance principle; table of what is known | KNOWN (cited) |
| 5 | F_p route: one MAJ gate forces degree Ω(√n) (Smolensky), while equidistribution and PRGs for F_p polynomials are known only up to degree ≈ log n (Viola; Bogdanov–Viola; Lovett) | KNOWN facts; the comparison is a PROVED one-line consequence |
| – | Deterministic Gaussian CAPP for polynomial-size depth-2 threshold circuits | OPEN (not found in the literature) |

## Known versus new

KNOWN: Proposition 1 (as dynamic programming), the invariance principle and regularity lemmas, the derandomisation results in the table, Smolensky's bound, Viola's generator, and the depth-2 algorithms of Tamaki, Alman–Chan–Williams and Chen–Tal–Wang. Not found in the literature: Theorem 2 and Corollary 3 as statements about the circle-method or invariance main term. Both are short, and the sign-gadget half is close to folklore. We found no previous work applying the Hardy–Littlewood circle method to circuit satisfiability or CAPP.

## Weakest step

The identification of "the circle-method main term" with the Gaussian probability M_G. The frequency-0 major arc gives the lattice-discretised Gaussian, and M_G is its continuum limit. Theorem 2 is exact for M_G as defined; a main term that also keeps the lattice and arithmetic corrections is a different (more complicated) quantity, and the hardness statement is not proved for it.

## Verdict

The circle-method estimator cannot supply the "cheap main term" the programme needs. For TC⁰ as a whole, evaluating the main term in 2^n/n^{ω(1)} time already implies TC⁰-CAPP in that time (on n = 2^j inputs), so the route is circular at the main-term step. No new count was obtained. Everything the method does count is already known. NEXP and NQP versus TC⁰ remain open; nothing here bears on them beyond closing this route.

## Open questions

1. Is there a deterministic algorithm, nontrivial in any sense, for the Gaussian acceptance probability of polynomial-size THR∘THR circuits? (Theorem 2 gives no hardness at depth 2.)
2. Does Theorem 2(b) survive if the main term keeps the arithmetic (singular-series) corrections of the Boolean circle method?

## Credits

E. Mossel, R. O'Donnell, K. Oleszkiewicz; I. Diakonikolas, R. Servedio, L.-Y. Tan, A. Wan; A. De; P. Gopalan, Y. Wu, D. Zuckerman; P. Harsha, A. Klivans, R. Meka; R. O'Donnell, R. Servedio, L.-Y. Tan; R. Smolensky; E. Viola, A. Bogdanov, S. Lovett; S. Tamaki; J. Alman, T. M. Chan, R. Williams; L. Chen, A. Tal, Y. Wang; B. Green, T. Tao, T. Kaufman, A. Bhowmick, L. Milićević, A. Bhattacharyya (polynomial regularity).
