# Kulikov models and the Néron–Ogg–Shafarevich criterion for K3 surfaces in every characteristic, modulo the Resolution project's semistable reduction

**Status: written proof, not independently audited.** Revised version (December 2026). It supersedes the first version, which listed equal characteristic p as open. That case follows from published work we had missed (Chiarellotto–Lazda–Liedtke 2019, see below). Everything is conditional on Theorem D of the Resolution Lean project (as printed in its overview) and on published theorems (Takamatsu–Yoshikawa; Chiarellotto–Lazda–Liedtke 2017 and 2019).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Theorem D of the Resolution project, as printed, implies Hypothesis 2.3 (SR) of hexagon:2612.00677 for every excellent henselian DVR. Its "open neighbourhood" charts are Zariski charts, so the models are *strictly* semistable. | PROVED (statement comparison) |
| 2 | R excellent henselian DVR with perfect residue field, K = Frac R of any characteristic: every K3 surface over K has a Kulikov model (minimal strictly semistable model in the sense of Takamatsu–Yoshikawa) after a finite extension of K. | PROVED modulo Theorem D |
| 3 | Mixed characteristic (0, p), p = 2, 3 included, no polarisation-degree restriction: Assumption (★) of CLL 2017 holds for every K3 surface. Hence good reduction after an unramified extension ⇔ H² unramified for one/all ℓ ≠ p ⇔ H²(Q_p) crystalline, and the CLL 2017 Néron–Ogg–Shafarevich criterion (their Thm 1.7) and Theorems 1.4, 1.5, 1.8 hold. | PROVED modulo Theorem D |
| 4 | **Equal characteristic p** (R excellent henselian, K of characteristic p, perfect residue field): Assumption (★) of CLL 2019 holds for every K3 surface. Hence, for every K3 surface X/K: H² unramified for one/all ℓ ≠ p ⇔ H²_rig(X/R) has a basis of horizontal sections ⇔ good reduction after a finite unramified extension ⇔ a projective model with RDP K3 special fibre. Moreover X has good reduction over K itself iff H² is unramified and isomorphic to H² of the canonical reduction (CLL 2019, Thm 4). | PROVED modulo Theorem D (replaces the open item of the first version) |
| 5 | Equal characteristic: the Frobenius twist X^{(p^k)} (k determined by the inseparable degree of the extension) satisfies the separable assumption (★s), with H² unchanged. | PROVED modulo Theorem D (elementary) |
| 6 | Does every K3 surface in equal characteristic satisfy (★s), i.e. can the extension in Theorem D be taken separable? | OPEN. It is no longer needed for items 3–4. CLL 2019 Prop. 4.1 gives it when H² is unramified. |

Before this, (★) was known in residue characteristic 0, and in mixed characteristic when X has an ample line bundle with L² < p − 4. In equal characteristic p it was known when X has potential scheme-theoretic semistable reduction and p ≥ 5 (CLL 2019 introduction, citing Liedtke–Matsumoto and Maulik).

## Conditions, named

- **Theorem D** (Resolution Lean project overview, §2.2.3, "Semistable reduction over every DVR"). For any DVR O and X → Spec O flat, separated, of finite type with smooth generic fibre, there are: a finite extension E/F; a DVR O′ = (O_E)_M; and a blowup W → X_{O′} with centre in the special fibre, such that W is regular semistable with Zariski-local étale charts to O′[x, w]/(x₀⋯x_r − ϖ). We use the statement as printed and did not read the Lean code.
- **Takamatsu–Yoshikawa**, *Minimal model program for semi-stable threefolds in mixed characteristic*, J. Algebraic Geom. 32 (2023), arXiv:2012.07324, Theorem 5.12(2). Its MMP input, Theorem 1.1, holds over any excellent Dedekind scheme.
- **Chiarellotto–Lazda–Liedtke**, *A Néron–Ogg–Shafarevich criterion for K3 surfaces*, arXiv:1701.02945 (mixed characteristic), and *Good reduction of K3 surfaces in equicharacteristic p*, arXiv:1902.02630, Ann. Sc. Norm. Super. Pisa (2022), Theorems 3 and 4, Corollary 3.6, Proposition 4.1.

## Open questions

1. Item 6: separability of E/F in Theorem D.
2. Can the Kulikov model be reached after a tamely ramified extension, as for curves and abelian varieties with semistable reduction?

## Credits

hexagon:2612.00677, *Conditional existence of Kulikov models*. The Resolution Lean project (anonymous; hosted by B. Bhatt and J. Kollár, 6 December 2026), Theorem D. T. Takamatsu and S. Yoshikawa; B. Chiarellotto, C. Lazda and C. Liedtke; C. Liedtke and Y. Matsumoto; Vik. S. Kulikov.

Full text: [Proof.md](Proof.md).
