# Kulikov models and the Néron–Ogg–Shafarevich criterion for K3 surfaces, modulo the Resolution project's semistable reduction

**Status: written proof, not independently audited.** Conditional on Theorem D of the Resolution Lean project (as printed in its overview), and on two published theorems (Takamatsu–Yoshikawa; Chiarellotto–Lazda–Liedtke).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem D of the Resolution project, as printed in its overview, implies Hypothesis 2.3 (SR) of hexagon:2612.00677 for every excellent henselian DVR. In particular its "open neighbourhood" charts are Zariski charts, so the models it produces are *strictly* semistable. | PROVED (statement comparison) |
| 2 | Let R be an excellent henselian DVR with perfect residue field and K = Frac R. Every K3 surface over K has a Kulikov model (a minimal strictly semistable model in the sense of Takamatsu–Yoshikawa) after a finite extension of K. | PROVED modulo Theorem D (hexagon:2612.00677 + item 1) |
| 3 | Let R be a henselian DVR with perfect residue field k of characteristic p > 0 and K = Frac R of characteristic 0. Then Assumption (★) of Chiarellotto–Lazda–Liedtke holds for every K3 surface over K. Consequently, for every K3 surface X/K: X has good reduction after a finite unramified extension ⇔ H²_ét(X_K̄, Q_ℓ) is unramified for one (all) ℓ ≠ p ⇔ H²_ét(X_K̄, Q_p) is crystalline; and the Néron–Ogg–Shafarevich criterion of CLL (their Theorem 1.7), together with their Theorems 1.4, 1.5, 1.8, hold with no restriction on p (p = 2, 3 included) and no restriction on polarisation degree. | PROVED modulo Theorem D |
| 4 | Equal characteristic p (K of characteristic p): the argument gives Kulikov models after a possibly *inseparable* finite extension, which is not what CLL need. | OPEN; the missing statement is "the extension E/F in Theorem D can be chosen separable" |

Before this, (★) was known in residue characteristic 0, and in mixed characteristic (0, p) when X has an ample line bundle of self-intersection < p − 4 (CLL, §1.4, citing Liedtke–Matsumoto).

## Conditions, named

- **Theorem D** (Resolution Lean project overview, §2.2.3, "Semistable reduction over every DVR"): for any DVR O and X → Spec O flat, separated, of finite type with smooth generic fibre, there are a finite extension E/F, a maximal ideal M of the integral closure O_E with O' = (O_E)_M a DVR, and a blowup π: W → X_{O'} of an ideal with centre in the special fibre, π proper and an isomorphism over the generic fibre, with W → Spec O' regular semistable and locally standard: every point has an open neighbourhood étale over Spec O'[x₀,…,x_r,w₁,…,w_s]/(x₀⋯x_r − ϖ). We use the statement as printed; we did not read the Lean code.
- **Takamatsu–Yoshikawa**, *Minimal model program for semi-stable threefolds in mixed characteristic*, J. Algebraic Geom. 32 (2023); arXiv:2012.07324, Theorem 5.12(2).
- **Chiarellotto–Lazda–Liedtke**, *A Néron–Ogg–Shafarevich criterion for K3 surfaces*, arXiv:1701.02945 (v5), Theorems 1.1, 1.4, 1.5, 1.7, 1.8, all stated under their Assumption (★).

## Open questions

1. Separability of E/F in Theorem D (needed for equal characteristic p; CLL §1.11 isolates the same point).
2. Does Theorem D give Kulikov models over the original field after an *unramified* or tamely ramified extension when H² is unramified? (CLL show an unramified extension can be necessary for good reduction.)

## Credits

hexagon:2612.00677, *Conditional existence of Kulikov models* (reduction of Kulikov existence to a semistable-reduction hypothesis). The Resolution Lean project (anonymous; hosted by B. Bhatt and J. Kollár, 6 December 2026), Theorem D. T. Takamatsu and S. Yoshikawa; B. Chiarellotto, C. Lazda and C. Liedtke; C. Liedtke and Y. Matsumoto; Vik. S. Kulikov.

Full text: [Proof.md](Proof.md).
