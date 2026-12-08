# SharpArakelovDiophantineDAG

The Diophantine half of the December 2026 announcement (abc, effective Roth, effective Mordell, Vojta and
Bombieri–Lang, Zilber–Pink) is reconstructed here as one derivation graph. It is read off the 41 released Lean
statement files.

**Status:** speculative reconstruction from announced statements only. No proof has been released. This is a
written argument and has not been independently audited.

## The reconstruction

**Master statement (RECONSTRUCTION, 0.45).** A *sharp arithmetic Arakelov (Milnor–Wood) inequality* for maps from
Spec O_{F,S} into moduli and Shimura stacks:

    h_L(P) ≤ (a_L + ε) · (log|d_F| + Σ_{v∈S} log Nv)/[F:Q] + C,

where a_L is the sharp function-field Arakelov slope. Four released files are instances of this one shape:

| file | moduli space | slope |
|---|---|---|
| abc with discriminant term | M_{0,4} | 1 |
| SharpMordellConjecture | M_{γ,n}, ψ-height | 1 |
| HeightConjecture | A_g | g/2, stated sharp |
| BogomolovMiyaokaYau | stable arithmetic surfaces | canonical class inequality |

## Results table

| item | status |
|---|---|
| Szpiro is derived from abc in the released files (constant `7·C(d, 36m+40) + 72`; classical c₄³ − c₆² = 1728Δ step) | checked against the statements |
| abc has two slopes: 2 + ε with single-exponential constants, 1 + ε with towers. This mirrors Vojta's effective 2 + ε versus McQuillan–Yamanoi's 1 + ε in function fields | fingerprint (KNOWN analogue) |
| BMY file = Vojta–Tan–Miyaoka canonical class inequality, term by term; 4g + 2 = ((2g+1)/(g−1))(2g−2) from Noether plus the slope inequality | PROVED (numerical consistency) |
| SharpMordell at (γ, n+1), restricted to a fibre, gives uniform Vojta for curves (truncated, discriminant term), and from it effective Mordell/Siegel linear in log\|d_F\| | PROVED (modulo the height machine) |
| abc at the released constants gives log c ≤ (1 + O(1/log₃ rad)) log rad, and nothing better | PROVED |
| Kummer/Fermat-cover bootstrap from slope 2 to slope 1 | KILLED (computed) |
| Baker, Thue–Siegel–Roth/product theorem, Chabauty–Kim/Lawrence–Venkatesh, Belyi–Elkies as the authors' engine | KILLED (effectivity and shape of bounds) |
| Core argument: abc = arithmetic Riemann–Hurwitz; Faltings height ≤ (g/2+ε)χ = arithmetic Faltings–Peters Arakelov inequality. The new input is isolated as interfaces I1–I7 (absolute log cotangent line of degree χ, Kodaira–Spencer map, archimedean log-derivative lemma) | RECONSTRUCTION |
| Derivation graph to Roth, Ridout, Subspace, Skolem, positivity, Shafarevich, Serre uniformity, torsion, uniform counts, BL, Faltings, Zilber–Pink, class groups | mix of KNOWN-IMPLICATION and RECONSTRUCTION, cited item by item |
| Released abc is too weak in the degree aspect for Granville–Stark (no Siegel zeros) | prediction, consistent with the separate ERH route |
| Higher-dimensional Vojta is open even over C(t), so the proof must use structure specific to Z | tension, falsifiable |

## Known versus new

- **Known:** the function-field theorems (Mason–Stothers; Vojta, Tan, Liu, Miyaoka canonical class inequalities;
  Faltings–Peters–Viehweg–Zuo Arakelov inequalities; McQuillan–Yamanoi) and the classical implications.
- **New:** the forensic readings of the released files and the derivation graph built on them. Also new: the
  fibre-restriction derivation, the second-order abc computation, the slope-bootstrap no-go, and the isolated
  interface.

## Weakest step

How higher-dimensional Vojta and Bombieri–Lang would follow from the curve-level inequality. The proposed route is
induction through fibrations by curves, using the inequality uniformly in the fibre. No function-field proof of this
kind is known.

## Open questions

- Is the slope-two abc the Bogomolov (c₁² ≤ 4c₂) version of the same proof, or a transport of Vojta's 1991 argument?
- What gives the field-counting bounds (X^{1+ε}, D^{ε})?
- Is torsion (Ackermann level 6, below Bombieri–Lang) proved directly on mixed Shimura varieties?

## Credits

- L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz.
- Classical results cited: Vojta; Mason, Stothers; Oesterlé; Frey; Szpiro; Parshin; Tan; K. Liu; Miyaoka; Faltings;
  Peters; Deligne; Viehweg and Zuo; McQuillan; Yamanoi; Elkies; Bombieri; Hindry and Silverman;
  Caporaso, Harris and Mazur; Pacelli; Abramovich; Várilly-Alvarado; Poonen; Ellenberg and Venkatesh; Evertse;
  Ouaknine and Worrell; Habegger and Pila; Daw and Ren; Binyamini, Schmidt and Yafaev; Granville and Stark;
  Berndtsson and Păun; Păun and Takayama; Osgood; J. T.-Y. Wang; Stewart and Tijdeman; Bost, Mestre and Moret-Bailly.

See [Proof.md](Proof.md).
