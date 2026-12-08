# Real solutions of fixed-form Manin bilinear systems

Status: written proof, not independently audited.

Over Z, Manin's bilinear systems for a fixed form B are undecidable, and in a box they are NP-complete. Over ℝ the question becomes which real complexity class they capture. The centre compiler behind feasible Manin 7.2 answers this in two regimes, and an explicit form shows that the centre alone does not decide.

| # | Statement | Status |
|---|---|---|
| 1.1 | If the centre C ⊗ ℝ of the adjoint algebra of B has a real point, real feasibility of B-systems is ∃R-complete, also with a binary box | PROVED |
| 2.1 | If B is of complex type (central J with J² = −1, making B ℂ-bilinear onto its image span), real feasibility is polynomial-time equivalent to Hilbert's Nullstellensatz over ℂ. Example: complex multiplication. | PROVED |
| 2.2 | So for complex-type B the problem is in AM under GRH, and ∃R-hardness would put ∃R in AM under GRH | PROVED (conditional consequence) |
| 3.1 | An explicit nondegenerate B_K: Z⁴ × Z⁴ → Z⁷ with centre Z[i] (no real point) whose real feasibility is still ∃R-complete: a real line in the kernel of the pairing forces reality | PROVED |
| 4.1 | Dichotomy: ∃R-complete, or equivalent to HN_ℂ exactly for complex type | CONJECTURE |

Known versus new. ∃R-completeness of bilinear feasibility for the scalar form uv is known (see arXiv:2604.17061 and the ∃R compendium of Schaefer–Cardinal–Miltzow). The fixed-form statements, the complex-type equivalence and the counterexample B_K were not found in the literature.

Weakest step. Two results are quoted rather than re-proved: ∃R-completeness of bounded-ball feasibility (Schaefer–Štefankovič) and Koiran's AM bound for HN_ℂ under GRH. The adjoint-algebra computation for B_K uses a Fourier separation in which two frequencies are conjugate; this is handled explicitly in the proof.

Open questions.
- Conjecture 4.1 for forms whose centre has no real point and which are not of complex type.
- Relation to real tensor isomorphism: TI over ℝ in the bit model lies in ∃R, and no ∃R-hardness is known. Within one complex orbit, the real orbits are classified by the finite set H¹(ℝ, Stab), so the centre-compiler route to ∃R-hardness does not apply directly to TI.

Credits. Manin (Conjecture 7.2, arXiv:2007.10632). Schaefer, Cardinal, Miltzow, Štefankovič (∃R). Koiran (HN_ℂ in AM under GRH).

[Proof](Proof.md)
