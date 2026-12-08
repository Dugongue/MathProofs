# Zilber–Pink statement forensics: what the 41 announced statements reveal about the method

**Status:** speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited.

**Input:** L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz. There
are 41 Lean statement files and every proof is `sorry`. This package reads all 41 files as evidence about the
underlying method and reconstructs how effective Zilber–Pink for mixed Shimura varieties could follow. Full text:
[Proof.md](Proof.md).

## Results

| # | Claim | Status |
|---|---|---|
| 1 | Every height inequality carries a log-discriminant term with a coefficient independent of the degree (or polylogarithmic in it). These are Vojta-for-algebraic-points statements. | read from the statements |
| 2 | The arithmetic BMY statement has three parts. First, κ = deg λ₂ − deg λ₁, metrised by L^{2/m} pluricanonical norms; by Mumford's isomorphism and Noether's formula this is an arithmetic ω². Second, the inequality is an arithmetic Tan–Miyaoka orbifold inequality. Third, its slope 4g+2 is exactly what Noether's formula plus the slope inequality produce. | reading; slope identity PROVED (two lines) |
| 3 | The Height conjecture (Faltings height ≤ (g/2+ε)(conductor + discriminant), with g/2 sharp) is an arithmetic Arakelov / Milnor–Wood inequality. At g = 1 it is Szpiro with exponent 6, which matches the slope 4g+2 = 6 of item 2. | reading, KNOWN-IMPLICATION |
| 4 | Kobayashi pseudodistance chains appear in the hypotheses of a height bound h ≪ 1 + log disc. That is an arithmetic form of Demailly's "Kobayashi hyperbolic ⇒ algebraically hyperbolic". | read |
| 5 | Constant ladder. One file states jump^[j] V ≤ ack(12+j). So Ackermann level minus 12 counts nested Noetherian descents above a base Vojta constant. Curve-level results carry towers of fixed height. Pure ZP = Bombieri–Lang(19) + 3 levels; mixed ZP = uniform Bombieri–Lang over finitely generated fields(23) + 3 levels. | read; DAG inference |
| 6 | The ZP files encode an effective Pila–Zannier proof. There is a C(δ,e)·D^{1/e} count with a tower constant of height n²+99, a large-Galois-orbits bound (complexity ≤ (C·D)^κ), and bounded height of 0-dimensional optimal points on explicit level-M Baily–Borel models with 3 \| M. | RECONSTRUCTION (0.45) |
| 7 | Killed explanations: a pure height-inequality proof of ZP (the D^{1/e} rules it out); Ackermann coming from effective geometric ZP (Binyamini–Daw give polynomial bounds); ZP passing through the announced Faltings-height and Lang–Silverman statements (their constants, ack 28 and ack 32, exceed ZP's ack 26). | KILLED |
| 8 | ERH + Artin + Dedekind give effective Brauer–Siegel (Stark 1974). That is the effectivity input for special points on the classical route. | KNOWN-IMPLICATION; relevance 0.4 |
| 9 | Ten falsifiable predictions (section 6 of Proof.md). Examples: large Galois orbits for Shimura varieties of all types including E₆ and E₇; effective André–Oort; effective Zilber CIT for tori; no family-uniform ZP; no ZP for non-classical period domains; Nevanlinna analogues if the proof is a transport. | predictions |

## Known versus new

- **Known:** the Pila–Zannier strategy and its reduction of ZP to Ax–Schanuel plus large Galois orbits (Daw–Ren,
  Habegger–Pila); hyperbolic and mixed Ax–Schanuel (Mok–Pila–Tsimerman; Gao; Gao–Klingler; Chiu); effective
  geometric ZP in the pure case (Binyamini–Daw); increasing hyperbolicity with the level (Brunebarbe;
  Bakker–Tsimerman; Abramovich–Várilly-Alvarado); Parshin's arithmetic-BMY ⇒ Szpiro programme; Stark's effective
  Brauer–Siegel.
- **New here:** the fingerprint table of all 41 statements; the identification κ = arithmetic ω² via Mumford's
  isomorphism; the reading of the Ackermann ladder as descent depth and the resulting dependency constraints; the
  level-cover reconstruction of large Galois orbits for all Hermitian types, with the one missing step isolated as an
  interface ("uniform Vojta on level covers with constants depending on log M"); the predictions.

## Weakest step

Step 3a of the reconstruction (Proof.md 4.3): large Galois orbits via Vojta / Bombieri–Lang on level-M covers. It
needs two things that are open or not known in this generality:
- an adelic open-image statement for Mumford–Tate groups up to bounded index for all Shimura types;
- Vojta constants growing at most primitive-recursively in log M.

## Open questions

- Why does the four-term equation statement exclude exponent N = 8?
- Does the mixed datum, as written, include G_m^r (trivial pure part)? Read with confidence 0.6.
- Which archimedean structure (hyperbolic metric / Schwarz lemma) in a candidate "absolute" definition produces the
  Kobayashi-to-height statement?
- Why is torsion over K·Q^{CM} (complex conjugation central) bounded by the same constant as K-rational torsion?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. Classical inputs:
- Pila–Zannier, Pila–Wilkie, Habegger–Pila, Daw–Ren, Mok–Pila–Tsimerman, Gao, Gao–Klingler, Chiu,
  Baldi–Klingler–Ullmo, Binyamini–Daw, Binyamini–Novikov, Klingler–Ullmo–Yafaev, Orr, Richard–Yafaev;
- Brunebarbe, Bakker–Tsimerman, Abramovich–Várilly-Alvarado, Vojta, Demailly, Parshin, Moret-Bailly, Miyaoka, Tan,
  Xiao, Cornalba–Harris, Bost, Moriwaki, Mumford;
- Faltings, Viehweg–Zuo, Milnor, Wood, Masser–Wüstholz, Gaudron–Rémond, Stark, Ellenberg–Venkatesh, Ribet, Zarhin,
  Ouaknine–Worrell, Schmidt, Evertse–Schlickewei, Caporaso–Harris–Mazur, Bombieri–Masser–Zannier, Habegger, Zilber.
