# The geometric charge of three-tensors: semi-invariants in characteristic p, the 3D permanent, and a cryptographic barrier

Status: informal, for review. Written proofs, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.** OQ 1.9 asks whether special-linear 3-tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI over the same field.

On strongly rigid tensors (almost all tensors for n ≥ 8) with gcd(n, q − 1) = 1, TI_SL ≤ TI follows from a polynomial-time routine GEO. GEO computes the geometric part d_1d_2d_3 = π(g) of a hidden transporter g (package RigidChargeSplittingAndKummerConservation, Theorem 7). A polynomial-time semi-invariant of character π^d with gcd(d, q − 1) = 1 would serve as GEO. This package determines which semi-invariants exist, especially in positive characteristic, how hard the natural one is, and what blocks an oracle-free GEO.

| Result | Statement | Status |
|---|---|---|
| Theorem 1 (Chevalley–Warning invariants) | In characteristic p, f_{p,s}(T) = coefficient of Π x_i^{p^s−1} in det(Σ x_i M_i)^{p^s−1} (M_i the slices) is a nonzero SL_n^3-invariant of degree n(p^s − 1) with character π^{p^s−1} | proved; exact control checks |
| Theorem 2 (degree n) | Degree-n invariants of n×n×n tensors: none if char ≠ 2. In characteristic 2 they form a single line, spanned by the 3D permanent per3(T) = Σ_{σ,τ} Π_i T_{iσ(i)τ(i)}, whose character is π (d = 1) | proved |
| Proposition 3 (degree data) | Exact char-0 dimensions g((d^n)^3) for n ≤ 9, d ≤ 7. Minimal d is 2, 2, 2, 3, 3, 4, 3, 3 for n = 2, …, 9. n = 7 has no invariant with d = 3. For 3 ≤ n ≤ 9 there are invariants of coprime d, so there is no algebraic obstruction to GEO, only a complexity one. In characteristic p the family f_{p,s} determines π only modulo F_p^*, which is nothing over a prime field. Frobenius twists add nothing | computation (exact modular arithmetic, three known rows reproduced) |
| Theorem 4 (hardness) | per3 over F_2 is ParityP-complete: it is the parity of perfect 3D matchings. It is random self-reducible over F_{2^k}. So in characteristic 2 the unique minimal-degree route to the geometric part is ParityP-hard, and has no poly-size circuits unless PH = Σ_2 | proved, citing ASP-completeness of 3DM |
| Proposition 5 (relative vs absolute) | GEO ∈ FP^NP. So GEO is not ParityP-hard unless PH ⊆ Σ_3. In characteristic 2 the geometric part is relative evaluation of per3, which is strictly easier than evaluation unless PH collapses | proved |
| Lemma 6 (mode-3 contraction) | Contracting mode 3 against a polynomial dual covariant yields only characters that the same covariant already gives as an invariant ⟨T, x(T)⟩. Blow-ups against a "dual copy" buy nothing | proved |
| Theorem 7 (barrier) | Any polynomial-time semi-invariant with nontrivial character on F_q^* breaks the pseudorandom-action assumption PRA(2) of Ji–Qiao–Song–Yun for 3-tensors. Any oracle-free polynomial-time GEO breaks PRA(1) or PRA(2). So under that assumption the conditional route needs the TI oracle in an essential way | proved (conditional barrier) |
| Proposition 8 (character sums) | Σ_x χ(det T(x)) is a G(F_q)-semi-invariant with character χ(d_2d_3). It vanishes unless χ^n = 1, so it is empty when gcd(n, q − 1) = 1. When gcd > 1 it reads the Kummer class of d_1: an explicit, natural non-algebraic Kummer reader, of size q^n | proved; exact control checks |

**Answers to the three questions posed.**
(1) Minimal invariant degree: n in characteristic 2 (per3, unique), at most n(p − 1) in characteristic p, and in characteristic 0 the values in the table (at least n⌈√n⌉ for odd order). Whether some invariant with coprime character has polynomial-size circuits is Open Problem 2 of Garg–Ikenmeyer–Makam–Oliveira–Walter–Wigderson over C. We answer it negatively only in the minimal degree in characteristic 2.
(2) Hardness: the natural semi-invariant route is ParityP-hard in characteristic 2. GEO itself cannot be ParityP-hard unless PH collapses, and an oracle-free GEO is ruled out by the Ji–Qiao–Song–Yun assumption.
(3) Ratios f(T′)/f(T) = π(g)^d recover π modulo μ_{gcd(d, q−1)}. Characteristic p supplies d = p^s − 1 (always divisible by p − 1), so only π mod F_p^*. p-th powers and Frobenius twists add nothing.

Known versus new. The tensor invariant theory over C, the Kronecker-coefficient description, the n⌈√n⌉ bound, ParityP- and #P-completeness of 3DM, and the PRA assumption are from the literature. New here, as far as we found: the Chevalley–Warning invariants of three-tensors in characteristic p, the exact degree-n classification (only in characteristic 2, spanned by the 3D permanent), its role as the geometric-charge semi-invariant and its hardness, the relative-versus-absolute separation, the dual-covariant lemma, the PRA barrier for GEO, and the explicit Kummer-reading character sums. A web search found no treatment of the characteristic-2 degree-n invariant of three-tensors.

Weakest step: Theorem 4(a) relies on the ASP-completeness of 3DM (Bosboom et al.) and on ASP-reductions being parsimonious. Theorem 7 is conditional on PRA and says nothing about GEO with a TI oracle. Proposition 3 is a finite computation.

Open questions: a polynomial-time semi-invariant with odd d in characteristic 2 beyond per3^d (e.g. d = 3), or any polynomial-time invariant over C (the GIMOWW problem); hardness of f_{p,1} for odd p; GEO with a TI oracle using data read from T′; whether the character semigroup has gcd 1 for all n ≥ 3.

Proofs: [Proof.md](Proof.md).

Credits: X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9); A. Garg, C. Ikenmeyer, V. Makam, R. Oliveira, M. Walter, A. Wigderson (invariant-ring circuit questions); Z. Ji, Y. Qiao, F. Song, A. Yun (pseudorandom group actions on tensors); J. Bosboom, E. D. Demaine, M. L. Demaine, A. Hesterberg, R. Kimball, J. Kopinsky, and T. Yato, T. Seta (ASP-completeness); L. G. Valiant, V. V. Vazirani, S. Toda, R. M. Karp, R. J. Lipton; C. Chevalley, E. Warning; A. M. Garsia, N. Wallach, G. Xin, M. Zabrocki; A. Amanov, D. Yeliussizov; J. M. Landsberg, G. Ottaviani, V. Strassen; W. Castryck, J. Sotáková, F. Vercauteren.
