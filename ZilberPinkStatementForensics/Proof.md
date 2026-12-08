# Forensics of the 41 statement files, and how effective Zilber–Pink for mixed Shimura varieties falls out

Status: speculative reconstruction from announced statements only; no proof has been released; written argument,
not independently audited. Source: L. Alpöge and coauthor, announcement and statements, December 2026,
alpo.ge/statements_only.tar.gz (41 Lean files, every proof `sorry`).

Labels: KNOWN (cited) / KNOWN-IMPLICATION / RECONSTRUCTION (speculative, confidence given) / PROVED / KILLED.
"Read" below means read from the Lean definitions. Nothing here uses a proof, because there is none.

---------------------------------------------------------------------------------------------------------------

## 0. Summary

1. FORENSIC CORE. Four facts in the files fix most of the architecture:
   (a) Every height inequality has a discriminant term `log|d_F|` (or root discriminant), with coefficient 1+ε
       (bounded degree) or polylog in [F:Q] (all degrees). This is Vojta's conjecture for ALGEBRAIC points, the
       arithmetic counterpart of the "2g(C)−2" term in degree bounds for curves on a variety.
   (b) Three files are visibly ARAKELOV / MILNOR–WOOD inequalities, not Diophantine-approximation statements:
       BogomolovMiyaokaYau (arithmetic Tan–Miyaoka inequality for stable models, namespace `Parshin`),
       HeightConjecture (Faltings height ≤ (g/2+ε)(log N_S + log d_K), with a separate statement that g/2 is
       sharp), and SharpMordellConjecture (namespace `MilnorWood`, heights of pointed curves).
   (c) Hyperbolicity enters ANALYTICALLY: BombieriLangHeights contains chains of holomorphic discs with the
       Poincaré distance (the Kobayashi pseudodistance) and concludes h ≪ 1 + log|d_F| off the degeneracy locus.
       That is an arithmetic form of Demailly's "Kobayashi hyperbolic ⇒ algebraically hyperbolic".
   (d) The constants form a readable ladder. EffectiveFaltingsCosets says outright that
       `jump^[j] V ≤ ack(12+j)`, where `jump G b = G^[G^[99] b] b`. So Ackermann level minus 12 counts nested
       Noetherian-descent steps above a base Vojta constant. Curve-level results (abc, Szpiro, Roth, subspace,
       sum-product, class groups) carry towers of FIXED height. Results in higher dimension carry Ackermann bounds.
2. ZP (RECONSTRUCTION, overall confidence 0.45). The two Zilber–Pink files are an effective Pila–Zannier argument.
   - A count of Pila–Wilkie shape, C(δ,e)·D^{1/e}, survives into the statement, with a tower constant of height
     n²+99 (n² = dimension of the ambient matrix group).
   - A large-Galois-orbits bound appears as "complexity of the special closure ≤ (C·D)^κ".
   - A height bound for zero-dimensional optimal points.
   - The arithmetic input is the uniform Bombieri–Lang / Vojta statement with explicit models, applied to
     level-M covers (3 | M), where hyperbolicity increases with the level.
   The Ackermann bookkeeping is consistent with "ZP = Bombieri–Lang + 3 descent levels": pure ZP 19→22, mixed ZP
   23→26.
3. ODD FILES ARE THE ZP TOOLKIT. Torsion, Serre uniformity, Lang–Silverman, the Faltings height bound, class-group
   torsion and ERH/Artin/Dedekind are exactly the inputs that the classical Pila–Zannier strategy needs for large
   Galois orbits and effectivity. The constant ladder shows, however, that the announced Lang–Silverman (ack 32)
   and Faltings height (ack 28) bounds can NOT be upstream of the ack-26 mixed ZP bound. So ZP must reach them
   another way.
4. PREDICTIONS (section 6). These include:
   - an isogeny / large-Galois-orbit estimate for Shimura varieties of ALL types, exceptional included;
   - effective André–Oort as a special case;
   - effective Zilber CIT for tori;
   - no claim of ZP for non-Hermitian period domains;
   - no claim of ZP uniform in families (the D^{1/e} is the honest residue);
   - the Nevanlinna / function-field analogues (Griffiths with truncation, Green–Griffiths–Lang for
     Kobayashi-hyperbolic varieties) should also hold if the proof is a transport.

---------------------------------------------------------------------------------------------------------------

## 1. The 41 files: shapes, constants, uniformity

Notation: d = [F:Q], ε = 1/(n+1) or 1/(t+1), "disc" = log|d_F|, "rd" = log root discriminant, tower(h,x) =
2^2^…^x (h twos). All bounds are explicit and computable unless stated otherwise.

| File | Shape (read from the definitions) | Constant | Uniformity / remarks |
|---|---|---|---|
| AbcInequalityRationals | c ≤ K·rad(abc)^{1+ε} | K = tower(3, 12n+90) | triple exponential in 1/ε |
| AbcInequalityFields | h(x) ≤ (1+ε)(rad + disc/d) + C, fixed d; all-degree form with polylog | 2^2^2^((d+3)!^{80(d+1)}(n+2)^{d+1}); fixed-degree variant 2^2^((d+3)!^160 (n+2)^2) | coefficient 1+ε on BOTH radical and root discriminant ("optimal to first order", "uniform") |
| AbcInequalityRelative | relative k⊂F, slope 1+ε, plus slopes 2 / 1 for all fields | doubly exponential | "constant slope" all-degree versions |
| SzpiroConjecture | log Δ_min ≤ (6+ε)(log tame conductor + rd) + C | tower(100(d+1), d+n) | tame conductor (exponent ≤ 2); over Q via abc constant |
| SzpiroConjectureSharp | same for h(j) and naive height; plus Faltings height and Tamagawa product over Q | 2^2^(…) | Tamagawa product bound: forensic |
| EffectiveRoth | |α−x/y| > y^{−2−ε} beyond log y ≥ 2^(2^64(n+1)^6 log^5)·(1+log‖f‖) | single exponential in poly(1/ε) | effective Roth |
| EffectiveRidout | S-adic Roth | 2^((d+t+2)^{(2d+4)^{24(t+1)^2+2}+2})^16000 | |
| EffectiveSubspace | solutions of height > C(1+h(L)+disc+Σlog Nv) lie in a hyperplane y with h(y) ≤ 4^r(r+1)²(1+h(L)) | 2^((16(n+R+1))^{3n+70}·…) | "large solutions lie in SMALL subspaces": Siegel-lemma-size subspaces; this gives recursion on dimension |
| SkolemProblem | Skolem decidable, zero set computable, first zero ≤ explicit bound; positivity of simple LRS decidable | tower 4 inside factorials | namespace `Arithmetic.Roth.Subspace`: derived from effective subspace |
| SkolemPositivity | positivity decidable for "tame" dominant classes, order ≤ 5, simple LRS; non-simple critical class with 6 dominant roots left open | computable | the open class needs Lagrange constants of TRANSCENDENTAL numbers |
| FourTermEquation | Σ c_i x_i^N = 0, N≥7, N≠8, off lines: N·h(x) ≤ h(c^{-1}) + ack(13,28)·(Σ_{bad v} log Nv) + ack(13,d+29)(1+disc) | ack 13 | truncated counting with absolute coefficient; N=8 excluded |
| PolynomialValues | Landau-type few values; polynomial bijections onto N on sectors have degree 2 | – | namespace `Deduction` |
| FueterPolyaConjecture / Explicit | Fueter–Pólya (polynomial pairings) and injectivity of x^n+3y^n on Q² for odd n ≥ explicit | 41-step κ chain of subspace constants; 2↑↑6 at 421 | via subspace theorem (namespace `Roth.Subspace`) |
| ErdosSzemeredi | |A+B| or |AC| ≥ |A||B|N^{−ε} over number fields; h-fold sums/products | tower(9, …) | |
| ClassGroupsAndFields | ℓ-torsion ≪ |d|^ε; #fields with given disc ≪ D^ε; #fields disc ≤ X ≪ X^{1+ε}; Malle upper; unramified outside m ≪ m^ε | tower 5 / tower 6 | counting via heights with discriminant terms |
| MordellPlaneCurves / EffectiveMordell | h(P) ≤ (15δd)^{2·10^9 d}(1+H+disc) + (15δd)^{4·10^16 d} | polynomial in δ, exponent linear in d | |
| EffectiveMordellSharp | superelliptic and smooth plane; all-degree Mordell & Siegel: h ≤ δ^{2^420}(H + rd + (1+log d)^{2^55}) | coefficient of rd independent of d | Vojta for algebraic points on curves |
| SharpMordellConjecture | namespace `MilnorWood`: pointed curves, discs, "unit mass" pluriforms; `nestedBound n = jump^[n](b ↦ ack(4b+21, b+5))`; also ack 19 versions | NOT primitive recursive in the nestedBound form | Kodaira–Parshin style heights of pointed curves |
| UniformMordellCount | #C(F) ≤ G(g+d), G = jump^[16](b ↦ ack(4b+21,b+5)) | not primitive recursive | namespace `VojtaInequality.EffectiveForm`; Caporaso–Harris–Mazur shape |
| UniformMordellCountSharp | #C(F) ≤ ack(11, g+d+5); small plane model when many points | ack 11 / ack 18 | below the "base 12": not routed through the jump machine |
| EffectiveShafarevich | genus ≥ 2 curves good outside S have plane model of height ≤ ack(28, g+d+5)·(1 + Σ log N/d + disc) | ack 28 | linear in conductor |
| ShafarevichVarieties | Shafarevich for hypersurfaces (d≥3) and canonically polarised / rigid / general-type varieties with counts exp(κ·cond) | computable, (2d)^{G(N+d)} | effective Lawrence–Venkatesh range and beyond |
| BombieriLangConjecture | BL over number fields; height bound off an exceptional set of bounded complexity; Lang–Vojta over f.g. fields; Brody hyperbolic ⇒ finitely many points | ack 17 | |
| BombieriLangHypersurface | all points of degree ≤ d, disc ≤ D on one explicit hypersurface | ack 17 / ack 19 | uniform in degree and discriminant |
| BombieriLangHeights | level structures (`LevelWith`), log general type, Kobayashi chains ⇒ h ≤ C(1+disc), plus an algorithm | ack 19 / ack 21 | arithmetic Demailly |
| UniformBombieriLang | uniform over ALL f.g. fields of char 0 (any transcendence degree) | ack 23 | namespace `DynamicalSetting` |
| VojtaConjecture | full Vojta main conjecture, TRUNCATED counting (min(λ, log Nv)), d(P)=rd coefficient 1 for bounded degree, polylog(d)(1+rd) for all degrees; exceptional set = supports ∪ chart complements ∪ zero loci of integer polynomials of size ≤ e | G = tower(5, 10^16(b+1)^5), T = tower(3, …) | exceptional set of BOUNDED complexity, uniform |
| BogomolovMiyaokaYau | stable models of genus-g curves; κ = deg λ₂ − deg λ₁ (pluricanonical lattices, L^{2/m} norms); κ ≤ (2g−2+ε)disc + (1+ε)Σ min(2g−2,3ν) log N + A; δ ≤ (4g+2+ε)(…) + A; refined τ-version | computable A(g,d,n) | arithmetic Tan–Miyaoka orbifold inequality (section 2.2) |
| EffectiveFaltings / Cosets | effective Mordell–Lang: off cosets, h ≤ a(g)(heights of equations) + B(g,d)(1+disc); `jump^[j] V ≤ ack(12+j)` | ack 17 / 18 | gives the KEY to the ladder |
| HeightConjecture | stable Faltings height ≤ (g/2+ε)(Σ_S log N + disc)/d + ack(28,…); g/2 is SHARP | ack 28 | arithmetic Arakelov inequality |
| LangSilvermanConjecture | ĥ(P) ≥ B^{-1}·max(h_F, log N_S, 1) for P generating A; height gap, counts | B = (2d)^{ack(32, g)} | polynomial in degree |
| TorsionConjecture | #A(K)_tors ≤ (ack(6,g+9)·d)^{ack(6,g+9)}; SAME bound over K·Q^{CM} (complex conjugation central) | ack 6 | polynomial in d; the CM extension is forensic |
| SerreUniformityQuestion | surjective mod p for p > c·d^4 (non-CM); over Q p > 2^2^161 | 2^2^2^20 | polynomial in degree |
| ZilberPinkConjecture | ZP (optimal + atypical finiteness) for pure and MIXED Shimura data written with integral Lie structure constants; effective: #optimal ≤ ack(22, δ+s+1) (pure), ack(26, …) (mixed) | ack 22 / 26 | δ = weight of modular forms cutting V; s = size of the datum |
| ZilberPinkHeights | explicit Baily–Borel models of level M (3 | M) over Z[ζ]; #optimal ≤ C(δ,e)·D^{1/e} with tower(n²+99) constant; special closure complexity ≤ (C·D)^κ; 0-dim optimal points algebraic of size ≤ c(b) | ack 20 iterated 12×, tower(n²+99), ack 26 mixed | section 4 |
| ExtendedRiemannHypothesis | zeros of (s−1)ζ_F in Re s > 0 lie on Re s = 1/2 | – | Dedekind zetas only |
| ArtinHolomorphy | Artin L-functions of nontrivial irreducible ρ are entire | – | |
| DedekindConjecture | ζ_K/ζ_k entire; compositum version | – | |

## 2. Ten fingerprints and what they say

### 2.1 The discriminant term everywhere (KNOWN-IMPLICATION reading, confidence high)
`log|d_F|` appears in abc, Szpiro, Mordell, Siegel, subspace, BL, Faltings, Vojta, Shafarevich and the Height
conjecture, almost always with a coefficient independent of [F:Q] (or polylogarithmic in it).
- This is Vojta's general conjecture for algebraic points (Vojta, LNM 1239 (1987) and "A more general abc
  conjecture", IMRN 1998).
- Its function-field and analytic dictionary entry is the 2g(C)−2 term in the degree bound for curves on X
  (algebraic hyperbolicity: Demailly 1997; Ein; Voisin).
- Every statement holds for points of ALL degrees at once. So the method cannot fix the field of definition.
  Whatever the "right definition" is, it treats Spec O_F for varying F as covers of one base, with Euler
  characteristic `log|d_F|`.

### 2.2 The arithmetic BMY file is Tan–Miyaoka plus Noether plus slope (confidence high on the reading)
- κ = deg λ₂ − deg λ₁, where λ_m = det H⁰(ω^{⊗m}) is metrised by Narasimhan–Simha L^{2/m} norms (the `wedgeNorm`
  and `integral` definitions).
- Mumford's isomorphism λ₂ ≅ λ₁^{13} ⊗ O(−Δ) and the Noether formula 12λ₁ = ω² + δ give, at the level of degrees,
  deg λ₂ − deg λ₁ = 12 deg λ₁ − δ = ω².
- So κ is an arithmetic self-intersection ω̂², defined WITHOUT Arakelov Green's functions: the metrics are the
  intrinsic L^{2/m} metrics on pluricanonical forms.
- The `DegreeIdentities` clause (rescaling the measure by a shifts κ by [E:Q]·(nm/2)·log a) is the consistency check
  of this normalisation.
- The inequality κ ≤ (2g−2+ε)·disc + (1+ε)Σ_v min(2g−2, 3ν_v)·log Nv + A is the arithmetic analogue of the
  function-field Miyaoka–Yau-type inequality K²_{X/B} ≤ (2g−2)(2g_B−2) + Σ_F c_F, with c_F ≤ min(2g−2, 3ν_F)
  (Miyaoka's orbifold BMY, Math. Ann. 268 (1984); Tan, "The minimal number of singular fibers…", 1995; cf. Vojta,
  "Diophantine inequalities and Arakelov theory", in Lang, Intro. to Arakelov theory, 1988).
- The node term Σ 1/(thickness) is the orbifold Euler number of the A_{m−1} singularities of the minimal regular
  model.
- The δ-bound: (4g+2) = ((2g+1)/(g−1))·(2g−2). This is exactly what Noether (δ = 12λ − ω²) together with the slope
  inequality ω² ≥ (4(g−1)/g)·λ (Xiao; Cornalba–Harris; arithmetic version Bost 1994, Moriwaki 1996) produce from
  the κ-bound. PROVED (two lines): substitute λ ≤ (g/(4(g−1)))ω² into δ = 12λ − ω² to get
  δ ≤ (3g/(g−1) − 1)ω² = ((2g+1)/(g−1))ω².
- At g = 1, 4g+2 = 6 = the Szpiro exponent. This is Parshin's programme: arithmetic BMY ⇒ Szpiro ⇒ abc (Parshin,
  "Application of ramified coverings…", Trudy MIAN 1988; Moret-Bailly, Astérisque 183 (1990)).

### 2.3 Arakelov / Milnor–Wood (confidence medium-high)
- HeightConjecture: h_F^{st}(A) ≤ (g/2+ε)(log N_S + log d_K)/[K:Q] + C, together with "SlopeSharp", which says
  g/2 cannot be lowered. This is the arithmetic form of the Arakelov inequality
  deg f_*ω_{A/B} ≤ (g/2)(2g_B − 2 + s) for families of abelian varieties over a curve (Faltings 1983; Peters;
  Deligne). Equality there characterises Shimura curves (Viehweg–Zuo 2004).
- The Arakelov inequality is the variation-of-Hodge-structure form of the Milnor–Wood inequality
  |e(ρ)| ≤ |χ(Σ)| (Milnor 1958, Wood 1971), with the Toledo invariant as the bridge.
- SharpMordell's namespace `MilnorWood` names this directly.
- At g = 1, slope 1/2 on h_F is equivalent to Szpiro with exponent 6, since 12 h_F ≈ log|Δ|.

So abc, Szpiro, BMY, the Height conjecture and Mordell (via Kodaira–Parshin, which feeds the Arakelov inequality)
are ONE inequality read in three normalisations. RECONSTRUCTION (0.6): the master statement is an arithmetic
Arakelov / Milnor–Wood inequality,
  "degree of the Hodge bundle of an arithmetic variation over Spec O_{F,S} ≤ (rank/2)·χ(Spec O_{F,S})",
with χ(Spec O_{F,S}) := log|d_F| + Σ_{v∈S} log Nv, and with the truncated (orbifold) local terms of 2.2.

### 2.4 Kobayashi hyperbolicity gives heights (confidence high on the reading)
- `HyperbolicModulo` uses chains of holomorphic discs weighted by log((1+|a|)/(1−|a|)): the Kobayashi
  pseudodistance.
- `HyperbolicWith` and `BombieriLangConjecture.HyperbolicFinite` conclude an explicit h(y) ≤ C(1+log|d_F|) for
  points of a variety that is Kobayashi hyperbolic modulo Δ.
- This is Lang's conjecture "hyperbolic ⇒ Mordellic" in its strong (algebraic-points) form. The function-field
  analogue is Demailly's theorem (Kobayashi hyperbolic ⇒ algebraically hyperbolic, Proc. Symp. Pure Math. 62
  (1997)).
- Two forensic consequences:
  - The method has an ARCHIMEDEAN curvature / Schwarz-lemma input. The analytic hypothesis is used directly; there
    is no detour through "all subvarieties are of general type", which is the open Green–Griffiths–Lang
    implication.
  - Together with the L^{2/m} Narasimhan–Simha metrics (2.2) and BMY (proved over C through Kähler–Einstein metrics
    and Yau's Schwarz lemma), the analytic toolbox is the Kähler–Einstein / Ahlfors–Schwarz one.

### 2.5 The Vojta file: truncation 1 and bounded-complexity exceptional set (confidence high on the reading)
- The truncated counting function is min(λ_D(P,w), log Nw): truncation at level 1, the strongest form.
- The exceptional set is given explicitly. It is the supports of K, D, A, the complements of the atlas charts, the
  zeros of σ₀, and the zero loci of nonzero integer polynomials of total degree ≤ e and coefficient sum ≤ 2^e in
  fixed coordinates, with e = max(G(g), T(g + r[k:Q], ⌊1/ε⌋)).
- So the exceptional set depends on ε and the degree r only through a complexity bound. This uniform
  "bounded-complexity" exceptional set is what makes Noetherian descent (2.8) effective.

### 2.6 "Large solutions lie in small subspaces" (EffectiveSubspace)
- Every x of height above an explicit threshold lies in a hyperplane y·x = 0 with h(y) ≤ 4^r(r+1)²(1+h(L)), a
  Siegel-lemma-sized bound.
- Classically (Schmidt; Evertse–Schlickewei) the NUMBER of exceptional subspaces is explicit but their heights are
  not. Bounding the heights of the subspaces is the effective content. It makes Skolem decidable by recursion on
  the dimension (KNOWN-IMPLICATION: Skolem–Mahler–Lech plus an effective subspace theorem; cf. Ouaknine–Worrell
  surveys).

### 2.7 What the method does NOT reach (SkolemPositivity)
- Positivity is claimed for "tame" classes, for order ≤ 5, and for simple recurrences of all orders.
- One class is left OPEN: non-simple, dominantCount = 6, with |B| < 7A ("critical"). Ouaknine–Worrell (SODA 2014)
  show that this class encodes Lagrange constants of transcendental numbers (of the form log λ / 2π).
- Forensic: the method controls Diophantine approximation by ALGEBRAIC numbers effectively (Roth, Ridout, subspace)
  but not approximation of TRANSCENDENTAL numbers. Consistent with a height-inequality method. Inconsistent with any
  hypothetical method that would give effective linear-forms-in-logarithms bounds of a new strength.

### 2.8 The constant ladder (confidence high on the facts; DAG reading medium)
EffectiveFaltingsCosets states `jump^[j] V ≤ ack(12+j)`, where `jump G b = G^[G^[99] b] b`. That is: iterate G a
number of times given by a 99-fold iterate, which is the signature of a descending chain of closed sets whose length
and complexity are both controlled by the previous step. Each jump raises the Ackermann level by one. Reading the
files with this key:

| level | statements |
|---|---|
| towers of fixed height (elementary) | abc (3), Vojta G/T (5/3), class groups (5/6), sum-product (9), Szpiro over fields (tower of height 100(d+1)), Roth, Ridout, subspace, Skolem |
| ack 6 | torsion |
| ack 11 | uniform Mordell count (sharp) |
| ack 13 | four-term equation |
| ack 17 | Bombieri–Lang (forms), effective Faltings off cosets |
| ack 18 | coset list; small model for curves with many points |
| ack 19 | BL from equations; level structures; sharp Mordell |
| ack 20 (iterated 12×) | ZP heights for pure Shimura data |
| ack 21 | BL special / hyperbolic |
| ack 22 | pure ZP count |
| ack 23 | uniform BL over f.g. fields |
| ack 26 | mixed ZP (count, models, heights) |
| ack 28 | effective Shafarevich (curves), Height conjecture |
| ack 32 | Lang–Silverman exponent |
| not primitive recursive | uniform Mordell count and sharp Mordell (`ack(4b+21, b+5)` inside jumps) |

Inferences:
- (i) Curve and P¹ results (abc, Szpiro, Roth, subspace) are direct consequences with no exceptional-set recursion.
  On P¹ the exceptional set is finite and known.
- (ii) Every higher-dimensional statement is "master inequality + k descents".
- (iii) Pure ZP = BL(19) + 3 and mixed ZP = uniform BL(23) + 3. Uniform BL over f.g. fields is exactly what a
  MIXED Shimura variety needs, because the fibres (abelian schemes, torus bundles) live over the function field of
  the pure base.
- (iv) Torsion (6) and the sharp Mordell count (11) sit BELOW the base 12. They are not routed through
  jump-descents; they come from a curve-level / BMY-level route.
- (v) Lang–Silverman (32) and Height (28) are ABOVE mixed ZP (26). Their stated constants cannot feed the ZP
  constants. So, as stated, ZP is not derived from those two files.
- (vi) Several files exist in two versions (e.g. UniformMordellCount, non-primitive-recursive, versus Sharp, ack 11).
  The project iterated, and the "Sharp" files supersede.

### 2.9 Torsion over K·Q^{CM}
TorsionConjecture bounds torsion fixed by Gal(Q̄ / K·Q^{CM}) by the SAME bound as K-rational torsion. Here
Q^{CM} = {x : complex conjugation is central on the Galois closure}, the compositum of all CM and totally real
fields.
- Finiteness over K·Q^{ab} is KNOWN (Ribet 1981, appendix to Katz–Lang; Zarhin 1987).
- Finiteness over K·Q^{CM} with a bound independent of the infinite extension is much stronger.
- Since Weil q-numbers lie in CM fields, a uniform bound "insensitive to adjoining CM fields" points to a positivity
  / Rosati / Weil-type argument that only uses central complex conjugation.
- RECONSTRUCTION (0.3): the torsion bound comes from the Arakelov / BMY route (2.3) applied to level-N covers. The
  archimedean place enters only through a Hodge metric, which is invariant under the CM compositum.

### 2.10 Shimura data written by Lie structure constants
The ZP files define Shimura data from integral structure constants c_{ij}^k:
- J with ad(J)³ = −ad(J) and −Kill(1 + 2ad(J)²) positive definite gives the Hermitian symmetric domain;
- a weight element w with ad(w) having eigenvalues in {0,1,2} gives the 3-step weight filtration of a mixed datum;
- a subspace u ⊂ grade 2 is quotiented by complex translations;
- "Fourier–Jacobi" characters χ give the forms.
Consequences:
- The statement covers ALL Hermitian types, including E₆ and E₇ (non-abelian type), where no moduli / motivic
  interpretation, no Faltings height and no isogeny theorem are available.
- Heights in the ZP files are NAIVE heights in explicit Baily–Borel coordinates given by modular forms θ.
- The models (`ProjectiveModel`, `Model`) are written in exactly the input format of the Bombieri–Lang statements
  (equations over Z[ζ] of bounded size, coordinates of bounded size, general-type forms). This is the clearest
  wiring between files.

## 3. KILLED / ruled out by the files

- KILLED: "the Diophantine results come from a new Thue–Siegel–Roth non-vanishing argument." Every bound is
  effective. Roth-type ineffectivity enters through the non-vanishing (Roth's lemma), which yields only a count,
  never a height bound. The effective subspace bound (2.6) is of geometry-of-numbers / height-inequality type.
- KILLED: "ZP is proved purely by height inequalities without point counting." The C(δ,e)·D^{1/e} count with a
  tower constant of height n²+99 in ZilberPinkHeights.ModelBound is the T^ε of Pila–Wilkie, made effective by an
  effective cell decomposition in dimension ≈ n² (cf. Binyamini–Novikov, Ann. Math. 2019; effective Pila–Wilkie for
  Pfaffian / Noetherian sets by Binyamini, Jones, Schmidt, Thomas, Novikov, Zack). Pure height inequalities would
  give a bound independent of D, or polynomial in log D.
- KILLED: "the Ackermann bounds in ZP come from effective geometric ZP." Binyamini–Daw (J. Eur. Math. Soc. 2025,
  arXiv 2105.12760) give POLYNOMIAL degree bounds for weakly optimal subvarieties (pure case, geometric part only).
  The Ackermann levels must come from arithmetic descent (2.8).
- KILLED: "ZP is reached through the announced Faltings-height / Lang–Silverman statements." See 2.8(v): the
  constants are incompatible. (A weaker, cheaper form of those inputs could still be used internally.)
- KILLED (as a full explanation): "the L-function results are unrelated to the Diophantine ones." See 4.4: ERH +
  Artin / Dedekind give effective Brauer–Siegel (Stark 1974), which is exactly what the CM-point case of effective
  André–Oort / ZP needs on the classical route.

## 4. Effective Zilber–Pink for mixed Shimura varieties: reconstruction

### 4.1 What the statement asserts (read)
For a mixed datum D (Lie lattice L, weight w, subspace u), a base point μ₀ and an arithmetic Γ ⊂ GL_n(Z):
- WellDefined: Γ-orbits are subvarieties; special sets are subvarieties; Krull dimension equals the complex
  dimension minus dim u; every subvariety has a least special set containing it.
- OptFinite: each subvariety V has finitely many OPTIMAL subvarieties, in the Habegger–Pila sense of strict defect
  drop (Habegger–Pila, Ann. Sci. ENS 2016).
- AtypFinite: atypical components of V ∩ T lie in finitely many maximal atypical ones.
- Effective form: if V is cut out by forms of weight ≤ δ and the datum has size ≤ s, then
  #optimal ≤ ack(26, δ+s+1), and each optimal W is a component of a set cut out in weight ≤ ack(26, δ+s+1).
- Heights file (pure case, levels M ≤ s with 3 | M):
  - explicit Baily–Borel models of Γ ∩ Γ(M) over Z[ζ] with size ≤ ack(20, s+9);
  - for V defined over a f.g. field K of "degree" D (transcendence allowed),
    #optimal ≤ C(δ,e)·D^{1/e} for every e;
  - each special closure has complexity ≤ (C(δ,1)·D)^κ;
  - zero-dimensional optimal points are algebraic of size ≤ ack(20,·)^{[12]}(b+s), where b is the size of V's
    integer equations.
- Mixed heights file: the same with ack(26,·) and level N subgroups.

### 4.2 Which parts are classical (KNOWN / KNOWN-IMPLICATION)
- Geometric part: positive-dimensional weakly optimal subvarieties come in finitely many families. Hyperbolic
  Ax–Schanuel (Mok–Pila–Tsimerman, Ann. Math. 2019) gives this in the pure case (Daw–Ren, Compos. Math. 2018);
  mixed Ax–Schanuel (Gao, Compos. Math. 2020; Gao–Klingler; Chiu) gives it in the mixed case; the geometric
  Zilber–Pink of Baldi–Klingler–Ullmo (Invent. 2024) is the Hodge-theoretic version. EFFECTIVE degree bounds in
  the pure case: Binyamini–Daw (JEMS 2025).
- Reduction: ZP ⇐ Ax–Schanuel + o-minimal counting + large Galois orbits (LGO) for optimal points (Daw–Ren 2018;
  Habegger–Pila 2016 for Y(1)^n; Pila's book "Point-counting and the Zilber–Pink conjecture", CUP 2022).
- Definability of uniformisation on Siegel sets: Klingler–Ullmo–Yafaev (Publ. IHÉS 2016); mixed: Gao.
- Hyperbolicity grows with the level: for M large, every subvariety of S_{Γ(M)} not in the boundary is of
  (log) general type (Brunebarbe, "Increasing hyperbolicity…", 2020; Bakker–Tsimerman, Compos. Math. 2018 for ball
  quotients; Abramovich–Várilly-Alvarado, Compos. Math. 2017 for A_g).
- Vojta / BL on level covers ⇒ uniform torsion (Abramovich–Várilly-Alvarado 2017).

### 4.3 The reconstruction (RECONSTRUCTION, confidence 0.45 overall; per step in brackets)

Notation: S = Γ\X⁺ (pure or mixed), V ⊂ S, T special of complexity Δ (height of a Q-basis of the subalgebra U
defining it).

Step 1 [0.7] (geometric reduction, effective). By effective Ax–Schanuel, the positive-dimensional optimal
subvarieties of V are members of finitely many families of weakly special subvarieties, with polynomial degree
bounds (Binyamini–Daw; mixed version predicted). By induction on dim V, it suffices to bound the optimal POINTS
x ∈ V ∩ T with T special and dim V + dim T < dim S (zero-dimensional atypical intersections), plus their families.

Step 2 [0.6] (counting). Fix a fundamental Siegel set F ⊂ X⁺ and lift V to Ṽ = π^{-1}(V) ∩ F, which is definable
in a Pfaffian / Noetherian structure with explicit format (Fourier–Jacobi expansions of the θ's). Write the
pre-special sets as g·X_U with g ∈ G(Q). The set
  Σ(V) = {g ∈ G(R) : g X_U ∩ Ṽ is atypical of the given dimension}
is definable in a matrix group of dimension ≤ n². Every Galois conjugate σ(x) of an optimal point x over K is again
optimal and gives a rational point g_σ ∈ Σ(V)(Q) of height ≤ c·Δ^{c} (Orr's bound for heights of representatives,
Orr, Compos. Math. 2018). Effective Pila–Wilkie (tower(n²+O(1)) constants) gives:
- either #{σ} ≤ C(δ,e)·Δ^{1/e},
- or the points lie on a positive-dimensional semialgebraic block. By Ax–Schanuel the latter is already contained
  in a positive-dimensional weakly optimal family (Step 1).
Hence [K(x):K] ≤ C(δ,e)·Δ^{1/e}. Uniformly over the f.g. field K, the counting constant depends on [K₀ : Q(t)] only
through the format, which is the source of the D^{1/e} in `ModelBound`.

Step 3 [0.35] (large Galois orbits, the arithmetic input). One needs
  Δ ≤ (C·[K(x):Q]·(1 + h(V)))^κ (`ComplexityAtMost (C·D)^κ`).
Two candidate routes:
- (3a) Level-cover route (fits the constant ladder; this is my top-ranked reconstruction). The Mumford–Tate group of
  an atypical x is contained in H = MT(T), of complexity Δ. Galois acts on the fibre of S_{Γ(M)} → S over x through
  H(Z/M) (up to bounded index, by the adelic open-image theorem for the MT group, KNOWN in abelian type up to
  bounded index; predicted in general). So x lifts to S_{Γ(M)} over an extension of degree ≤ c·M^{dim H}, while the
  fibre has ≍ M^{dim G} points. For M ≍ Δ^{c'} (the level at which the special T becomes "visible", i.e. where
  Hecke translates of T separate), the uniform BL / Vojta statement with discriminant term on the level-M cover
  V_M (of general type for M ≥ M₀ by increasing hyperbolicity) bounds the height of the lift by
  G·(1 + rd(K(x_M))). The ramification of K(x_M)/K(x) lies over M and the bad places of x, so
  rd(K(x_M)) ≤ rd(K(x)) + log M. Northcott in bounded degree plus the explicit bounded-complexity exceptional set
  (2.5) then forbids x_M unless [K(x):Q] ≥ c·M^{dim G − dim H} ≥ Δ^{δ}. The `3 | M`, `M ≤ s`, `ProjectiveModel`
  for Γ ∩ Γ(M) and the "+3 levels over BL" are exactly what this route needs. Abramovich–Várilly-Alvarado did the
  torsion case of this (atypical point = point with level structure).
- (3b) Isogeny route (abelian type only). Masser–Wüstholz isogeny and endomorphism estimates (effective:
  Gaudron–Rémond) give Δ ≤ c([K:Q]·max(1, h_F(A_x)))^κ. The arithmetic Arakelov inequality (HeightConjecture)
  gives h_F(A_x) ≤ (g/2+ε)(log N_S(x) + rd(K)) + C, where N_S(x) is the truncated count of x towards the boundary,
  itself controlled by Vojta on (V̄, ∂V). For CM points (potentially good reduction) this gives h_F ≪ log Δ with no
  averaged-Colmez input and no Brauer–Siegel, hence effective LGO for CM points. It fails for exceptional types,
  and its constants clash with the ladder (2.8(v)). Rank: second.

Step 4 [0.6] (conclusion). Steps 2 and 3 give Δ^{δ} ≤ C·Δ^{1/e}. Taking e > 1/δ bounds Δ effectively, so only
finitely many T occur, each of bounded complexity. The optimal points have bounded degree (Step 2) and bounded
height (Step 3a), which is `OptimalHeights`. Atypical finiteness follows from optimal finiteness (Habegger–Pila's
formal argument, which carries over verbatim to the datum). Bookkeeping: induction on dim V (Step 1), recursion over
levels M (Step 3a) and recursion over the exceptional set of BL (2.5). That makes three nested descents, i.e. three
Ackermann levels over the BL constant: 19→22 pure, 23→26 mixed. [0.5]

Step 5 (mixed) [0.4]. A mixed Shimura variety is a torus-bundle over an abelian scheme over a pure S. The fibrewise
part is ZP for semiabelian schemes:
- the torsion orbit part is relative Manin–Mumford / uniform torsion (2.9, ack 6, so cheap);
- the non-torsion part uses BL over the function field of the base, which is exactly UniformBombieriLang
  (f.g. fields, ack 23);
- the torus part, as far as I can read the datum, includes G_m^r (trivial pure part, U = weight-2 part, Γ ∩ U a
  lattice), i.e. Zilber's CIT for tori (Zilber 2002; Bombieri–Masser–Zannier 1999–2008; Habegger's bounded height,
  Invent. 2009). That is why mixed ZP sits on the f.g.-field BL constant.

### 4.4 Where the L-function results enter (KNOWN-IMPLICATION; relevance RECONSTRUCTION 0.4)
On the classical Pila–Zannier route, LGO for CM / special points needs a lower bound for class numbers or Brauer–
Siegel quantities, which is ineffective (Siegel). Stark (Invent. Math. 23 (1974)) made Brauer–Siegel effective for
fields where ζ_K/ζ_k is entire (Dedekind) or Artin's conjecture holds, with a GRH-type zero-free region removing
Siegel zeros. So ERH + Artin + Dedekind make effective, for all number fields at once:
- h_K R_K ≫_n |d_K|^{1/2−ε};
- class-group torsion bounds (cf. Ellenberg–Venkatesh, IMRN 2007);
- least-prime / Chebotarev bounds used in open-image arguments.
So the "separate" L-function items are, at minimum, an independent certificate of effectivity for the special-point
part of ZP. If Step 3a is the route, they are not needed there. If 3b is, they are needed exactly here.

### 4.5 The step that needs the new definition, isolated as an interface
INTERFACE ZP-LGO. For every Shimura datum (all types) and every level M ≥ M₀ divisible by 3:
  (Vojta on level covers, uniform in M) for every subvariety Y ⊂ S_{Γ(M)} not in the boundary and every algebraic
  point y ∈ Y outside an exceptional set of complexity ≤ G(size), h(y) ≤ G(size)·(1 + rd(Q(y)) + N^{(1)}_∂(y)),
  where size = size(Y) + log M, i.e. with G growing at most like a fixed primitive recursive function of log M.
Everything else in 4.3 is classical or effective-classical. The "log M" uniformity is the delicate point. Plain
Vojta with constants depending on S_{Γ(M)} as a variety is not enough, because the degree of the level-M model grows
like M^{dim G}. One needs the constant to depend on the size of the equations, which is exactly how BombieriLangWith
is written (`V.M + m ≤ g`, `AlgOfSize g`, height bound G(g + [F:Q])(1 + log|d_F|)).

### 4.6 Competing reconstructions of the ZP proof, ranked
1. (0.45) Pila–Zannier with an effective count + LGO via uniform BL / Vojta on level covers (3a). Fits: D^{1/e},
   tower n²+99, 3 | M models, the +3 Ackermann levels, uniform BL over f.g. fields for mixed, all Hermitian types.
2. (0.25) Pila–Zannier with LGO via isogeny estimates + the arithmetic Arakelov height bound (3b), extended to
   non-abelian types by an unannounced "Shimura isogeny theorem" (Hecke-orbit heights, cf. Richard–Yafaev, Compos.
   Math. 2024). Fits abelian-type intuition; clashes with the constant ladder and with exceptional types unless that
   theorem exists.
3. (0.15) A purely Hodge-theoretic route: an arithmetic Arakelov / Milnor–Wood inequality for the restriction of the
   canonical VHS to V, giving bounded height of atypical points directly (Habegger-style "bounded height theorem"
   for Shimura varieties), then Northcott plus counting only for the degree. Fits 2.3; does not explain the
   D^{1/e}.
4. (0.15) Something not visible in the statements.

## 5. Consistency: does the reconstruction predict the announced list and the normalisations?

- Item 5 ("effective ZP for ALL mixed Shimura varieties"). Predicted, provided the master inequality is (i) uniform in
  degree (discriminant term), (ii) has a bounded-complexity exceptional set, and (iii) is valid over f.g. fields. All
  three are visible in the Vojta / BL files.
- Ackermann rather than tower bounds for ZP: predicted (three descents over BL).
- "Optimal" (Habegger–Pila) rather than "maximal atypical" as the primary notion: predicted by the counting
  formulation, because optimality is the notion stable under Galois and suited to Pila–Wilkie.
- Restriction to Hermitian symmetric domains (ad(J)³ = −ad(J) with Killing positivity): predicted. Baily–Borel models,
  modular forms, level covers and Hecke structure are used; a general period domain has no algebraic structure on Γ\D.
- The odd inclusions (torsion, Serre uniformity, Lang–Silverman, Height, class groups, ERH / Artin / Dedekind):
  predicted as the classical LGO / effectivity toolkit. The constants show they are siblings, not parents, of ZP.

## 6. Predictions not in the announcement (falsifiable)

1. A large-Galois-orbits theorem for atypical points of Shimura varieties of all types, including E₆ and E₇. It is
   formally contained in ZilberPinkHeights (complexity ≤ (CD)^κ) but not announced as such.
2. Effective André–Oort for all Shimura varieties, with Ackermann-type bounds (special case; unconditional, unlike
   the ineffective Pila–Shankar–Tsimerman proof).
3. Effective Zilber CIT for subvarieties of G_m^r and effective relative Manin–Mumford for semiabelian schemes
   (mixed case with trivial pure part), if my reading of the datum is right.
4. NO claim of ZP uniform in families. The D^{1/e} is the residue of point counting. A family-uniform count
   (independent of the field of definition) would be a new phenomenon and is not predicted.
5. NO claim of ZP for non-classical period domains (Hodge loci of general VHS). If a ZP for general VHS appears, the
   level-cover / Baily–Borel mechanism is wrong.
6. Effective mixed Ax–Schanuel degree bounds (mixed Binyamini–Daw).
7. Since the method reads analytic hyperbolicity (Kobayashi chains) arithmetically, the Nevanlinna analogues should
   hold if the proof is a transport:
   - Griffiths' conjecture with truncation-1 counting on general-type varieties;
   - the degree form of Green–Griffiths–Lang for Kobayashi-hyperbolic varieties (the second is known, Demailly).
   If only arithmetic statements exist and their Nevanlinna analogues stay open, the proof is not a transport of a
   function-field or analytic argument.
8. An increasing-hyperbolicity theorem for MIXED Shimura varieties with explicit level M₀.
9. Effective Brauer–Siegel for all number fields (from ERH + Artin + Dedekind, Stark 1974). KNOWN-IMPLICATION, so not
   a test of the method, but certainly true if the announcement is.
10. Positivity for the non-simple dominant-6 critical class stays open (2.7). A proof of it would show the method
   also controls transcendental approximation, contradicting 2.7.

## 7. Cross-check with the companion packages StepanovRouteERHArtinDedekind (L-functions) and AbsoluteShtukaRequirementsAndCandidates (the definition)

- The L-function package finds that Stepanov transports to ERH / Artin / Dedekind and not to GRH for infinite-order
  characters. That fits 4.4: the L-function items are exactly the finite-order (Galois) ones that Stark's effective
  Brauer–Siegel needs. No conflict. Its prediction "effective Siegel / Littlewood class number bounds" coincides with
  prediction 9 here.
- The definition package finds that the right object must carry both a Frobenius and a derivation, with the single relation
  θψ_m = mψ_mθ. Forensically, 2.2 and 2.3 demand of the definition: an Euler characteristic χ(Spec O_{F,S}) =
  log|d_F| + Σ log Nv with orbifold (truncated) local terms, a Kodaira–Spencer map for families over it (Arakelov /
  Milnor–Wood), and an archimedean hyperbolic-metric / Schwarz-lemma component (2.4). Its prismatic Sen operator
  ("derivation along the leg") is a candidate Kodaira–Spencer direction at finite places. Nothing there supplies the
  ARCHIMEDEAN Kobayashi / Schwarz input that BombieriLangHeights requires. I flag this as the main gap any candidate
  definition must fill.

## 8. What I did not check

- I did not verify that every file's statement is internally consistent (e.g. non-vacuity of the `Model` structures),
  except the `GlobalModel` sanity clause of the BMY file. That clause is TRUE: genus-2 curves over Q with
  semistable reduction everywhere exist (squarefree conductor).
- The reading "the mixed datum includes G_m^r and semiabelian schemes" is from the shape of `Datum` / `Pure`, not
  from a full analysis of the positivity clause for degenerate grade-0 parts. Confidence 0.6.
- The explanation of N ≠ 8 in FourTermEquation is not found.
- The literature on effective Pila–Wilkie constants (exact tower heights) was not re-checked line by line.
