# A Stepanov route to ERH, Artin and Dedekind: a speculative reconstruction

Status: speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited.

This package reconstructs how a Stepanov-type (auxiliary polynomial) argument could prove the Riemann hypothesis for
Dedekind zeta functions, Artin holomorphy and the Dedekind conjecture, as announced (statements only) by L. Alpöge
and a coauthor in December 2026. The full argument is in [Proof.md](Proof.md).

## Results

| Item | Statement | Status |
|---|---|---|
| 1 | Artin holomorphy ⇒ Dedekind, compositum form: ζ_{KM} ζ_{K∩M}/(ζ_K ζ_M) entire (the virtual character has multiplicity dim V^{H1∩H2} − dim(V^{H1}+V^{H2}) ≥ 0) | PROVED (short; statements of this type appear in the literature) |
| 2 | Announced ERH ⇒ Artin's primitive root conjecture (Hooley), GRH for Dirichlet and finite-order Hecke L-functions, effective Siegel / Chebotarev / least prime | KNOWN-IMPLICATION |
| 3 | A one-sided Stepanov bound for ψ_K gives RH except for real zeros: the lower-bound (twist) step is exactly where Siegel zeros must be excluded | PROVED (standard Landau argument) |
| 4 | Two-sided Chebotarev-class bounds put zeros AND poles of Artin L-functions on Re s = 1/2 but cannot remove poles on the line; count bounds are blind to the sign of the multiplicity | KNOWN-IMPLICATION + KILLED (counting alone cannot finish Artin) |
| 5 | Transport of Bombieri's proof S1–S7 to Spec O_K: three inputs are known (Arakelov Riemann–Roch, product formula, explicit formula), two are new (a Frobenius-twisted self-product; an additive half-Frobenius for multiplicity). A Frobenius flow supplies √q for free | RECONSTRUCTION (0.5) |
| 6 | "Continuing over the line" = removing poles on the critical line by a pole-tolerant GL(1)-twist converse theorem (cf. Booker 2003, Booker–Krishnamurthy 2014) | RECONSTRUCTION (0.45) |
| 7 | Why ERH but not GRH: Stepanov reaches only L-functions with function-field counterparts; Grössencharacters of infinite order and Maass forms have none | RECONSTRUCTION (0.6) |
| 8 | Why E/Q works: modularity removes the pole problem, so only the bound is needed | RECONSTRUCTION (0.55) |
| 9 | Killed as suppliers of the Frobenius graph: λ-structure on Z alone (Adams operations are trivial on Z), p-derivations alone (no global flow) | KILLED |

## Known versus new

Known: Stepanov's method and Bombieri's version, the explicit formula, Landau's theorem, Artin formalism,
Aramata–Brauer, Uchida–van der Waall, Hooley, Booker's pole theorem. New here: the step-by-step matching of
Bombieri's proof to arithmetic inputs, the isolation of the two missing interfaces, the Siegel-zero localisation of
the twist step, the pole-on-the-line diagnosis of "continuing over the line", and the falsifiable predictions.

## Weakest step

The arithmetic twist step (an absolute base with exact point count x of which Spec O_K is a Galois-twistable
cover). Without it, a Stepanov upper bound cannot exclude Siegel zeros.

## Predictions (not announced)

Artin's primitive root conjecture; effective Siegel and Brauer–Siegel; polynomial least prime in Chebotarev classes;
strong Artin for 2-dimensional representations over Q; RH for L(E,s), E/Q. Not predicted: simplicity of zeros, RH
for Grössencharacters of infinite order or Maass forms.

## Open questions

- Construct the Frobenius-twisted square and half-Frobenius on Spec O_K, or show none exists among known candidates.
- A GL(n) converse theorem with GL(1) twists only, poles allowed on the critical line.
- Uniformity of Arakelov Riemann–Roch error terms in the Frobenius size.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. Classical inputs:
S. A. Stepanov; E. Bombieri; A. Weil; E. Landau; A. E. Ingham; H. Aramata; R. Brauer; K. Uchida; R. W. van der Waall;
H. M. Stark; C. Hooley; J. C. Lagarias, H. L. Montgomery, A. M. Odlyzko; G. L. Miller; E. Bach; A. R. Booker;
M. Krishnamurthy; J. W. Cogdell, I. I. Piatetski-Shapiro; G. van der Geer, R. Schoof; C. Deninger; A. Connes;
J. Borger; A. Buium; V. Drinfeld; M. R. Murty, A. Raghuram; A. Wiles, R. Taylor, C. Breuil, B. Conrad, F. Diamond.
