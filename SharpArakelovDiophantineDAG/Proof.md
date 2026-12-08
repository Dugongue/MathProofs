# The Diophantine half of the December 2026 announcement: a reconstructed derivation graph

Status: speculative reconstruction from announced statements only. No proof has been released. This is a written
argument and has not been independently audited.

Source: L. Alpöge and coauthor, announcement and statements, December 2026, alpo.ge/statements_only.tar.gz (41 Lean
files, every proof `sorry`). Every reading of a statement below was checked against the definitions in those files.

Labels:
- **KNOWN**: a published result, cited.
- **KNOWN-IMPLICATION**: a published deduction A ⇒ B, cited, or one checked here by a standard argument.
- **PROVED**: proved in this note.
- **RECONSTRUCTION (p)**: speculative, with a subjective probability p.
- **KILLED**: a candidate mechanism ruled out, with the reason.

---

## 0. Summary

1. **RECONSTRUCTION (0.45). The master statement.** It is a *sharp arithmetic Arakelov inequality*, which can also
   be called an arithmetic Milnor–Wood inequality, for "period maps" from Spec O_{F,S} into moduli and Shimura
   stacks:

       h_L(P) ≤ (a_L + ε) · χ(F,S) + C(ε, [F:Q], data),     χ(F,S) := (log|d_F| + Σ_{v∈S} log Nv) / [F:Q].

   - S is the set of places of bad reduction of P, and each bad place is counted **once**.
   - a_L is the function-field Arakelov slope of the automorphic line bundle L.
   - χ(F,S) plays the role of deg Ω_B(log S) = 2q − 2 + s.

   Four of the released files are instances of this one shape:

   | file | moduli space | line bundle | slope a_L |
   |---|---|---|---|
   | AbcInequalityFields | M_{0,4} = P¹ ∖ {0,1,∞} | O(1) | 1 |
   | SharpMordellConjecture | M_{γ,n} | ψ | 1 |
   | HeightConjecture | A_g | Hodge bundle | g/2, stated sharp |
   | BogomolovMiyaokaYau | stable arithmetic surfaces | ω² | the canonical class inequality |

   "Uniform, optimal to first order" means two things. The leading coefficient a_L is the sharp one. The
   dependence on the field enters only through χ(F,S), with coefficient a_L + ε.

2. **The derivation graph (§3).**
   - abc with discriminant term, Szpiro, Frey's height bound, Lang–Silverman, Roth, Ridout, effective Mordell and
     Siegel, Vojta for curves, Shafarevich and Serre uniformity all hang off the master inequality through
     published deductions or short checked ones.
   - Higher-dimensional Vojta, Bombieri–Lang, Faltings on abelian varieties, the uniform counts and Zilber–Pink
     need a further induction through exceptional loci. The Ackermann-growth constants in exactly those files show
     this induction.

3. **Fingerprints that fix the method (§2).** Four pieces of evidence point the same way:
   - (a) The abc file has two slopes. Slope 2 + ε comes with single-exponential constants, valid in all degrees.
     Slope 1 + ε comes with double- or triple-exponential constants. In function fields this is exactly the split
     between Vojta's effective 2 + ε theorem and the McQuillan–Yamanoi 1 + ε theorem.
   - (b) The arithmetic BMY file reproduces the function-field canonical class inequality term by term. That
     includes Miyaoka's local contribution of 3 per node and the Noether / slope-inequality constant 4g + 2.
   - (c) The archimedean norms are L^{2/m} pluricanonical (Narasimhan–Simha) norms. These are the metrics whose
     relative positivity is known (Berndtsson–Păun; Păun–Takayama). That is the Hermitian input of a
     Kodaira–Spencer / Higgs proof of Arakelov inequalities.
   - (d) Everything is effective. That rules out Thue–Siegel–Roth-type engines and Baker's method as the core
     (§5).

4. **Core argument (§4).** The function-field proofs are written out and transported. The single step that needs
   the new definition is isolated as an interface (I1)–(I4): an absolute logarithmic cotangent line of Spec O_{F,S}
   of degree χ(F,S), a Kodaira–Spencer map into it, and a log-derivative lemma at the archimedean places. With that
   interface, the abc inequality is the arithmetic Riemann–Hurwitz formula. The Faltings-height bound with slope
   g/2 is the arithmetic Arakelov–Faltings–Peters inequality.

5. **PROVED items.**
   - (i) The δ-bounds in the BMY file follow numerically from its κ-bounds, given Noether's formula and the slope
     inequality: 4g + 2 = ((2g+1)/(g−1)) · (2g − 2).
   - (ii) SharpMordell at (γ, n+1), restricted to a fixed fibre, gives Vojta's inequality for (C, x + Δ). The
     truncated counting function and the discriminant term come out with the announced normalisation. It also
     gives effective Mordell and Siegel with heights linear in log|d_F|, matching the released shapes.
   - (iii) The released abc constant implies log c ≤ (1 + O(1/log₂log₂log₂ rad)) · log rad. That is the second-order
     content, and it is very weak.
   - (iv) KILLED: the Kummer / Fermat-cover bootstrap cannot turn a slope-2 inequality into slope 1.

6. **Falsifiable predictions and tensions (§6).**
   - The announced abc is too weak in the degree aspect to give Granville–Stark's "no Siegel zeros". This is
     consistent with the separate ERH route.
   - Higher-dimensional Vojta is open even over C(t). So the proof cannot be a verbatim transport of known
     function-field arguments. Something present over Z but absent over C(t), presumably the Frobenius structure
     also used for ERH, must enter.

---

## 1. What "uniform, optimal to first order" says, read off the statements

**abc over fields** (AbcInequalityFields; both forms checked against the Lean text).

- For x ∈ F ∖ {0,1}, with [F:Q] = d and ε = 1/(n+1):

      h(x) ≤ (1+ε) · (N^{(1)}(x) + log|d_F|/d) + C(d,ε).

  - h is the absolute logarithmic height.
  - N^{(1)}(x) = (Σ log Nv over finite v where x or x − 1 is not a unit) / d.
- Fixed degree: C = 2^{2^{(d+3)!^{160}(n+2)^2}}.
- "All degrees" form: C = 2^{2^{2^{…}}}, with (d+3)!^{80(d+1)}(n+2)^{d+1} at the top.
- BoundedDegree form: (1+ε)·rad + T(ε)·(log|d_F|/d + (1+log d)^{E(ε)}). Here the discriminant coefficient is NOT
  1 + ε.
- AbcInequalityRelative adds two more:
  - a relative form over a base field k;
  - SlopeTwo in all degrees, with A = B = 2 + ε, constant 2^{(4096(t+1))^{864}}, and dependence (1 + log d)^{2^{60}}.

This is P. Vojta's "uniform abc" with discriminant term, the abc case of his conjecture for algebraic points.
- **KNOWN**: Vojta, *Diophantine Approximations and Value Distribution Theory*, LNM 1239 (1987); Vojta, "A more
  general abc conjecture", IMRN 1998.
- "Uniform" means the field enters only through the d(P) = log|d_F|/[F:Q] term.
- "Optimal to first order" means the coefficient of the radical is 1 + ε. The coefficient 1 cannot be lowered.
  **KNOWN**: Stewart–Tijdeman (1986) give infinitely many triples with log c ≥ log rad + c·√(log rad)/log log rad.

**Over Q** (AbcInequalityRationals): c ≤ K_n · rad(abc)^{1+1/(n+1)} with K_n = 2^{2^{2^{12n+90}}}.

**PROVED (second-order content).** Write L = log₂ rad(abc). Take n maximal with 2^{2^{12n+90}} ≤ L/(n+1). Then

    log₂ c ≤ (1 + 2/(n+1)) · L,   with n = (log₂log₂log₂ rad − 90)/12 + O(1).

- Proof: log₂ K_n ≤ L/(n+1), and the radical term contributes (1 + 1/(n+1))L.
- Taking log₂ twice turns the condition into 12n + 90 ≤ log₂log₂ L + o(1). ∎
- So the released constants give log c ≤ (1 + O(1/log₃ rad)) · log rad, writing log₃ for the triple base-2
  logarithm. This is far weaker than the conjectured second-order term √(log rad)-type, and weaker than anything
  usable for, e.g., Erdős–Woods type questions. Prediction: no subexponential second-order abc is in the
  announcement.

---

## 2. Forensics that fix the derivation order

### 2.1 Szpiro is downstream of abc (checked)

- SzpiroConjecture defines the field constant as `7 * C d (36m+40) + 72`, where C is the abc constant.
- The rational version uses `integerConstant (n+5)`, which is the abc-over-Q constant.
- The bound `sizeRoot = 6·(K·(36N)^{1+ε})^{1/(2(1−5ε))}` is the classical deduction from c₄³ − c₆² = 1728Δ.
- SzpiroConjectureSharp's field constant is `7·2^{2^{(d+3)!^{160}(36m+42)²}} + 72`. This is the fixed-degree abc
  constant evaluated at ε-index 36m + 42.
- **KNOWN-IMPLICATION**: abc ⇒ Szpiro, and abc ⇔ modified Szpiro (Oesterlé 1988; Frey 1989).
- The j-height version (`JInvariantHeightFieldSharp`, coefficient 6 + ε on conductor + discriminant) is equivalent
  to abc with discriminant via Frey curves. For y² = x(x−a)(x+b) one has h(j) ≈ 6 log c and conductor ≈ rad(abc).
  So "6 + ε" for the j-height is "1 + ε" for abc.

### 2.2 Three tiers of constants

The levels below are cross-checked with the full ladder in the companion forensics package. These are facts about
the files; their DAG reading is RECONSTRUCTION.

| growth | statements |
|---|---|
| polynomial in the degree δ of the curve | EffectiveMordell, MordellPlaneCurves: (15δd)^{2·10⁹d}·(1 + H + log\|d_K\|); EffectiveMordellSharp: δ^{2^{420}}·(H + log\|d_K\|/[K:Q] + polylog) |
| towers of fixed height | abc, Szpiro, Roth, Ridout, Subspace, Skolem, Vojta (tower 3/5), class groups (5/6), sum-product (9) |
| Ackermann | Torsion (6), uniform Mordell sharp (11), four-term (13), Bombieri–Lang and Faltings (17), SharpMordell (19), Zilber–Pink (20–26), Shafarevich and Height (28), Lang–Silverman (32) |

Reading:
- (a) Results on P¹ and on curves come with no exceptional-set recursion.
- (b) Ackermann levels appear exactly where an exceptional locus has to be descended. The iterator
  `jump G b = G^{[G^{[99]} b]} b` raises the level by one per descent.
- (c) Effective Mordell is polynomial in δ and linear in the height H of the curve. So it is NOT obtained through
  Belyi maps (§5, K4). It comes from a curve-level inequality applied directly.

### 2.3 Two slopes for abc ↔ two theorems in function fields

**KNOWN** (char-0 function fields, algebraic points on curves, d(P) the logarithmic discriminant):
- Vojta proved h_K(P) ≤ (2+ε)·d(P) + O(1), with effective constant (Vojta, "On algebraic points on curves",
  Compositio Math. 78 (1991)).
- McQuillan and Yamanoi proved the 1 + ε inequality. One is algebro-geometric (foliations, tautological
  inequality); the other is Nevanlinna-theoretic. See Yamanoi, "Algebro-geometric version of Nevanlinna's lemma on
  logarithmic derivative and applications", Nagoya Math. J. 173 (2004), and McQuillan, "Old and new techniques in
  function field arithmetic".
- McQuillan's survey records that the 2 + ε version has an effective constant, while the 1 + ε proofs pass through
  less effective steps.

The released abc files show the same two-tier structure.
- SlopeTwo: A = B = 2 + ε in all degrees, single-exponential constant.
- Slope 1 + ε: double or triple exponential.

**RECONSTRUCTION (0.6)**: the authors transported both function-field arguments. The cheap "2" argument comes from a
canonical class / Bogomolov-type inequality. The "1 + ε" argument needs a log-derivative lemma (§4.1, step I4).

There is an alternative reading of the 2. Replacing Miyaoka's c₁² ≤ 3c₂ by Bogomolov's c₁² ≤ 4c₂ in the
computation of §4.3 doubles the base-curve coefficient: ω² ≤ 2(2g−2)(2q−2) + 4Σν. So "slope two" may be the
Bogomolov version of the same proof. Either way, the 2 is a function-field fingerprint.

### 2.4 The BMY file is the Vojta–Tan–Miyaoka canonical class inequality, term by term

The arithmetic invariant:
- BogomolovMiyaokaYau defines κ = deg det H⁰(ω²) − deg det H⁰(ω).
- The determinant degrees use L^{2/m} norms ∫|η|^{2/m} of m-pluricanonical forms, at scale a = 2.
- By Mumford's isomorphism, λ₂ − λ₁ = κ₁ = (ω·ω). So κ is an arithmetic self-intersection of the relative dualising
  sheaf.

It asserts, for C over F with [F:Q] ≤ d, after semistable base change to E and normalised by [E:F]:

    κ ≤ (2g−2+ε)·log|d_F| + (1+ε)·Σ_l min(2g−2, 3ν_l)·log Nl + A,
    κ ≤ (2g−2+ε)·log|d_F| + Σ_l (τ_l + ε)·log Nl + A,
    δ ≤ (4g+2+ε)·(log|d_F| + Σ_{ν_l≠0} log Nl) + A,
    δ ≤ (4g+2+ε)·log|d_F| + Σ_l ((2g+1)/(g−1)·τ_l + ε)·log Nl + A.

Here:
- ν_l is the number of nodes in the fibre at l.
- τ_l = ρ(g, Σ_nodes 1/m_q), where m_q is the thickness of the node q (étale-locally xy = π^{m_q}).
- ρ(g,s) = 3s if 3s ≤ g − 1, and ρ(g,s) = 2g − 2 − (g−1)²/(3s) otherwise.

The function-field analogue, for a semistable fibration X → B of genus g ≥ 2 over a curve of genus q:
- (i) **Vojta's canonical class inequality**: ω²_{X/B} ≤ (2g−2)(2q−2+s), with s the number of singular fibres. It
  is obtained from the logarithmic Miyaoka–Yau inequality with the singular fibres in the boundary. **KNOWN**:
  Vojta, appendix to Lang's *Introduction to Arakelov Theory* (1988). Strictness: Tan (1995), K. Liu (1996).
- (ii) **Miyaoka's orbifold inequality** gives instead ω² ≤ (2g−2)(2q−2) + Σ_q 3/(μ_q+1), summed over the A_{μ_q}
  singular points. **KNOWN**; see the discussion in Tan, "On the invariants of base changes of pencils of curves,
  II".
- Choosing, fibre by fibre, the better of (i) and (ii) gives the local term min(2g−2, 3ν). The refinement ρ
  interpolates.

Correspondence:
- log|d_F| = deg ω_{O_F/Z} (the different) plays 2q − 2.
- log Nl plays a point of B.

**PROVED (numerical consistency).**
- Noether's formula reads 12λ = κ + δ, and the slope inequality reads κ ≥ ((4g−4)/g)·λ (Xiao; Cornalba–Harris).
  Together they give

      δ = 12λ − κ ≤ (12g/(4g−4) − 1)·κ = ((2g+1)/(g−1))·κ,   and   ((2g+1)/(g−1))·(2g−2) = 4g+2.

- So the third and fourth inequalities are the first two multiplied by (2g+1)/(g−1), coefficient by coefficient.
  This uses an arithmetic Noether formula (**KNOWN**: Faltings 1984; Moret-Bailly 1989), and an arithmetic slope
  inequality in the file's normalisation (**RECONSTRUCTION (0.7)**: the authors have one).
- At g = 1, 4g + 2 = 6 is Szpiro's exponent.

### 2.5 SharpMordell is the hub, and it is an Arakelov inequality for ψ

SharpMordellConjecture works with triples P = (C, x, Δ):
- C has genus γ, x is a marked point, and Δ is a reduced divisor of degree n − 1 away from x.
- The condition is 3 < 2γ + n.
- P has good reduction at l if (C, {x} ∪ Δ) has an étale model there.
- `conductor(P) = (Σ_{bad l} log Nl + log|d_F|)/[F:Q]`. This is χ(F, bad(P)), and each bad prime is counted once.

The heights:
- A "ψ-height" is any Weil height attached, through a family with finite moduli map, to the ample "log" class of the
  pointed family.
- `discHeight` is the height of the root differences of Δ in the normalised expansion at x.
- `PsiFibre` asserts that a ψ-height exists on M_{0,4}.

The statement (`SharpMordellAll`, `SharpMordellExplicit`): h_ψ(P) ≤ (1+ε)·conductor(P) + C(γ, n, [F:Q], ε). The
explicit version has C = ack(19, s+5).

**KNOWN-IMPLICATION (checked here; the abc case).**
- At (γ,n) = (0,4), take P = (P¹, ∞, {0, 1, λ}). Then discHeight ≈ h(λ), and the bad primes are those dividing
  λ(1−λ), together with the primes of the discriminant.
- So SharpMordell(0,4) is abc with discriminant term, with slope 1 + ε.

**PROVED (fibre restriction gives Vojta for curves, uniformly).** Fix P₀ = (C, x, Δ) over F₀ with
2γ − 2 + n > 0. Let F ⊇ F₀ with [F:Q] ≤ r, and let y ∈ C(F) ∖ ({x} ∪ Δ).

- **Step 1: the bad primes.** P_y = (C, x, Δ + y) has degree n. Its bad primes are:
  - the bad primes of P₀ (a fixed finite set B₀, after base change);
  - the primes l at which y reduces onto x or onto Δ.

  So Σ_{bad(P_y)} log Nl ≤ [F:Q]·N^{(1)}_{x+Δ}(y) + [F:Q]·c(B₀). Here N^{(1)} is the counting function truncated
  at multiplicity one, the same truncation as in the Vojta file.
- **Step 2: the height.** On the universal curve M̄_{γ,n+1} → M̄_{γ,n}, the class ψ_{n+1} is ω_π(Σ_{i≤n} σ_i)
  (Arbarello–Cornalba). Its restriction to the fibre over P₀ is K_C + x + Δ. So h_ψ(P_y) = h_{K_C+x+Δ}(y) + O_{P₀}(1).
- **Step 3: combine.** Applying SharpMordell at (γ, n+1):

      h_{K_C + D}(y) ≤ (1+ε)·( N^{(1)}_D(y) + log|d_F|/[F:Q] ) + C'(P₀, ε, r),     D = x + Δ.

  This is Vojta's main conjecture for curves, with truncated counting function and discriminant term, for
  algebraic points of degree ≤ r. Every curve enters only through C' and through its own conductor. That is the
  meaning of "uniform".
- **Step 4: consequences.**
  - (Mordell, γ ≥ 2, n = 1.) Use N^{(1)}_x(y) ≤ h_x(y) + O(1), and note that K_C + x has degree 2γ − 1. Then

        (2γ − 2 − ε)·h_x(y) ≤ (1+ε)·log|d_F|/[F:Q] + C''.

    So h(y) is bounded **linearly in log|d_F|**, effectively if C'' is effective. This is the shape of
    EffectiveMordell and EffectiveMordellSharp.Mordell.
  - (Siegel, 2γ − 2 + n > 0.) If y is S-integral with respect to D, then N^{(1)}_D(y) ≤ Σ_{v∈S} log Nv / [F:Q].
    This gives the released shape h ≤ c·(H + Σ_S log Nv/[K:Q] + log|d_K|/[K:Q] + polylog). ∎

The released constants show that SharpMordell (ack 19) is not the source of abc (tower 3). In the authors' library,
abc is proved by a cheaper specialisation of the same method, and SharpMordell by an induction on (γ, n) costing
Ackermann growth. RECONSTRUCTION (0.6).

### 2.6 HeightConjecture: the Arakelov–Faltings inequality with sharp slope g/2

The file states:
- `ForAllVarieties`: h_F^{st}(A) ≤ (g/2 + 1/(n+1)) · (Σ_{v∈S} log Nv + log|d_K|)/[K:Q] + ack(28, g+n+d+5), for A of
  dimension g with good reduction outside S.
- `SlopeSharp`: for every a < g/2 and every C there is an A with h_F^{st}(A) > a·χ + C.

**KNOWN** (function fields): Arakelov's inequality deg f_*ω_{A/B} ≤ (g/2)·(2q − 2 + s) for semistable families of
abelian varieties.
- References: Faltings, "Arakelov's theorem for abelian varieties", Invent. Math. 73 (1983); Deligne; Peters.
- Equality characterises Shimura curves: Viehweg–Zuo, J. Differential Geom. 2004 and 2007.
- The inequality is the variation-of-Hodge-structure form of the Milnor–Wood inequality (Toledo invariant).
- SharpMordell's namespace `Arithmetic.MilnorWood` names this connection directly.
- At g = 1, h_F ≈ (1/12) log|Δ_min|, so slope 1/2 is Szpiro's exponent 6.

---

## 3. The derivation graph

Arrows are labelled with their status. "M" is the master inequality of §0. Cases of M are written M(stack, L).

### 3.1 Curves and P¹

- **M(M_{0,4}, O(1)) = abc with discriminant term** (fixed-degree and relative forms). The all-degree forms are M
  with field-degree uniformity.
- **abc ⇒ Szpiro, Szpiro over fields, j-height Szpiro, generalised Szpiro.** KNOWN-IMPLICATION (Oesterlé; Frey);
  the constants match the file (§2.1).
- **Szpiro ⇒ Lang's lower bound ĥ(P) ≥ c(d,σ)·h(E) for elliptic curves.** KNOWN-IMPLICATION (Hindry–Silverman,
  Invent. Math. 93 (1988)). The released LangSilverman (ack 32) is the abelian-variety version. For it,
  M(A_g, Hodge) (= HeightConjecture) plus the Hindry–Silverman argument with Néron local heights is the natural
  route. RECONSTRUCTION (0.5).
- **abc (uniform, number fields) ⇒ effective Roth.** KNOWN-IMPLICATION (Bombieri, "Roth's theorem and the abc
  conjecture", 1994; van Frankenhuijsen). However, the released Roth threshold is
  2^{2^{64}(n+1)^6(log₂(e(n+1))+2)^5}, single exponential, better than the double-exponential abc constant. So
  Roth is proved directly by the same method on P¹ with many points, not through abc. RECONSTRUCTION (0.7).
  - Ridout: the same, with p-adic places.
- **M(M_{γ,n}, ψ) = SharpMordell ⇒ uniform Vojta for curves ⇒ effective Mordell and Siegel** (linear in log|d_F|).
  PROVED in §2.5, modulo standard height-machine facts.
- **abc ⇒ Mordell** (Elkies, IMRN 1991) and **abc for algebraic points ⇒ Vojta for curves** (Vojta, Amer. J. Math.
  122 (2000)). Both KNOWN-IMPLICATION, but NOT the authors' route; see K4.
- **M ⇒ effective Shafarevich for curves.**
  - SharpMordell `DiscHeightAt` bounds the height of a pointed curve of genus g with good reduction outside S by
    (1+ε)χ + ack(19, ·).
  - Converting to a plane model of degree 8g − 8 costs a further explicit step; the file has ack(28, g + d + 5).
  - KNOWN-IMPLICATION for the shape (Parshin 1968: Shafarevich ⇒ Mordell; the converse direction here is the height
    bound itself).
- **M(A_g) ⇒ effective Shafarevich and Frey height bounds for abelian varieties** (HeightConjecture). This is
  immediate.
- **M (BMY case) ⇒ genus-g Szpiro** δ ≤ (4g+2+ε)(…). PROVED-consistent (§2.4).
- **Serre uniformity.** RECONSTRUCTION (0.4):
  - Uniform Vojta on the modular curves X_{ns}^+(p), X_{split}(p) and X_0(p) (the curve-uniform form of §2.5,
    whose constant depends on the curve only through its conductor, which involves only p) gives h(j(P)) ≪ log p +
    d(F) for non-CM points.
  - An effective isogeny / Galois-image theorem (Masser–Wüstholz; Gaudron–Rémond; Lemos/Le Fourn-type bounds)
    gives p ≪ (h + d(F))^c when the image is not surjective.
  - Together these bound p. This is the Bilu–Parent–Rebolledo template, with Runge's method replaced by uniform
    Vojta.
  - It is consistent with the released threshold 2^{2^{252500·2^d+8}}·(2 + log|d_F|)^{120}: polynomial in log|d_F|
    and independent of E.

### 3.2 P^n and linear recurrences

- **Effective Subspace** = M-type inequality for P^n with hyperplanes. KNOWN: the Subspace theorem is Vojta's
  conjecture for (P^n, hyperplanes in general position). The new content is the **height of the exceptional
  hyperplanes**: h(y) ≤ 4^r(r+1)²(1 + h(L)), which is effective.
- **Effective subspace ⇒ Skolem decidable, zero set computable, explicit bound.** KNOWN-IMPLICATION. Zeros of a
  non-degenerate recurrence are solutions of S-unit equations; an effective subspace theorem bounds them. See
  Evertse, van der Poorten–Schlickewei; and the Ouaknine–Worrell surveys.
- **Effective subspace ⇒ positivity for simple recurrences of all orders.** KNOWN-IMPLICATION in ineffective form:
  Evertse, "On sums of S-units and linear recurrences", Compositio 53 (1984) gives |u_m| ≥ |λ|^{m(1−ε)}. With
  effectivity this becomes decidability (Ouaknine–Worrell, SODA 2014). The open critical order-6 class
  (non-simple) needs Lagrange constants of transcendental numbers, which a height method cannot reach.

### 3.3 Higher dimension: Vojta, Bombieri–Lang, Faltings, uniformity, Zilber–Pink

- **Vojta file** (all smooth projective V, normal crossings D, truncated counting function, d(P) with coefficient 1
  in bounded degree, explicit bounded-complexity exceptional set).
  - RECONSTRUCTION (0.35): obtained from the curve-uniform inequality of §2.5 by fibring V (after modification) by
    curves over a lower-dimensional base and inducting on dimension. The fibre's moduli point is controlled by M on
    the moduli stack of the fibres.
  - The towers (3 and 5) and the exceptional set "zero loci of integer polynomials of size ≤ e" fit such an
    induction.
  - No published function-field proof of this exists (§6, T2). This is the weakest link of the reconstruction.
- **Vojta ⇒ Bombieri–Lang** (D = 0, K big, with recursion through the exceptional set). KNOWN-IMPLICATION for
  non-density. The effective version with explicit exceptional set needs the recursion, and the Ackermann constant
  ack 17 appears.
- **BL ⇒ Faltings off cosets** (ack 17, the same level). KNOWN-IMPLICATION through Ueno–Kawamata. The released
  files also route through log cotangent bundles (`LogCotangent`, `AmpleCotangent`, `GeneratedCotangent`
  namespaces), in the manner of Moriwaki and Vojta.
- **BL ⇒ uniform Mordell counts.** KNOWN-IMPLICATION:
  - in g: Caporaso–Harris–Mazur, J. Amer. Math. Soc. 10 (1997);
  - in the field degree: Pacelli, Duke 1997; Abramovich 1997.

  The non-primitive-recursive `jump^[16]` constant is the fibred-power induction.
- **BL / Vojta ⇒ x⁷ + 3y⁷ injective on Q².** KNOWN-IMPLICATION: Poonen, Acta Arith. 2010 shows Bombieri–Lang ⇒ an
  injective polynomial Q × Q → Q of this shape. The file has a tower-6 threshold for odd exponents, under
  `Arithmetic.Deduction`.
- **Vojta on moduli with level structure ⇒ uniform torsion.** KNOWN-IMPLICATION: Abramovich–Várilly-Alvarado,
  "Level structures on abelian varieties and Vojta's conjecture", Compositio 2017. The released bound (ack 6) sits
  below the BL level. This suggests a direct route from M on mixed Shimura varieties. RECONSTRUCTION (0.3).
- **Zilber–Pink for mixed Shimura varieties.**
  - KNOWN-IMPLICATION schema (Habegger–Pila 2016; Daw–Ren 2018; Binyamini–Schmidt–Yafaev): ZP ⇐ (Ax–Schanuel,
    known by Mok–Pila–Tsimerman and Gao) + (large Galois orbits) + (height bounds for optimal points) + counting.
  - M on the (mixed) Shimura variety supplies the height bound: for a point in an unlikely intersection, the
    conductor is controlled by the field. Isogeny estimates turn the height bound into large Galois orbits.
  - The details are in the companion forensics package. RECONSTRUCTION (0.5).

### 3.4 Counting fields, class groups, sum-product

- **ClassGroupsAndFields**: ℓ-torsion ≪ |d_K|^{ε}, discriminant multiplicity ≪ D^{ε}, fields unramified outside m
  ≪ m^{ε}, X^{1+ε} for all degrees, Malle upper bound X^{1/a+ε}.
  - **KNOWN-IMPLICATION**: discriminant multiplicity at degree ℓd ⇒ ℓ-torsion in degree d. Unramified cyclic
    degree-ℓ extensions of K have discriminant d_K^ℓ (Ellenberg–Venkatesh, IMRN 2007; Duke).
  - The released ℓ-torsion constant is the field-count constant evaluated at degree (d+1)·ℓ. **Checked: the
    reduction is used verbatim.**
  - The field counts themselves: RECONSTRUCTION (0.3). The `Pair` objects of SharpMordell with C = P¹ and Δ a
    Galois orbit (`LineHeightWith`) are exactly "degree-d étale algebras unramified outside S embedded in P¹". The
    sharp inequality bounds the root-difference height of a generator by (1+ε)χ + B, and counting such generators
    gives the m^{ε} and D^{ε} bounds. Monogenicity obstructions at primes < d are bounded.
- **Erdős–Szemerédi over number fields** (tower 9, `Corollaries.SumProduct`). RECONSTRUCTION (0.2): through
  uniform bounds for unit equations / curve points that are uniform in the rank (Chang-type argument).

---

## 4. The core argument, transported, with the new input isolated

### 4.1 abc as an arithmetic Riemann–Hurwitz formula

**Function field** (k algebraically closed, char 0). Let x : C → P¹ be non-constant of degree h, with C of genus g.
- Set η = dx/(x(x−1)) ∈ H⁰(P¹, Ω¹(log{0,1,∞})) ≅ O(1). Then x^*η is a nonzero section, since dx ≠ 0, of
  Ω¹_C(log x^{-1}{0,1,∞}).
- Comparing degrees: h = deg x^*O(1) ≤ deg Ω¹_C(log) = 2g − 2 + #x^{-1}{0,1,∞}.
- That is Mason–Stothers: h(x) ≤ N^{(1)}(x) + (2g−2) exactly. The truncation (each point counted once) comes from
  log poles being simple.

**Arithmetic transport.** The dictionary is C ↔ Spec O_F, 2g − 2 ↔ log|d_F|, h ↔ [F:Q]·h(x). It needs:

- **(I1) Absolute log cotangent line.** A metrised line bundle Ω_F(log S) on "Spec O_F over the absolute base" with
  Arakelov degree [F:Q]·χ(F,S).
  - The relative part Ω_{O_F/Z} (the different, of length log|d_F|) is KNOWN.
  - What is new is an absolute Ω_{Z} of degree 0 with log poles of residue 1 at the primes in S.
- **(I2) Absolute log-derivative.** A map x ↦ "dx/x(x−1)" from F ∖ {0,1} to sections of x^*O(1)^∨ ⊗ Ω_F(log S_x),
  where S_x = primes dividing x(1−x).
  - It must be nonzero unless x is "constant": a root of unity, or the analogue of k. This is the arithmetic
    non-isotriviality.
  - Its divisor at finite places must have simple poles only. This is truncation.
- **(I3) Degree comparison.** A nonzero section of a metrised line bundle has nonnegative finite-part degree, up to
  the archimedean contribution.
- **(I4) Log-derivative lemma at infinity.** The archimedean norm of x^*η is ≤ ε·h(x) + C(ε, [F:Q]).
  - This is the arithmetic analogue of Nevanlinna's lemma on the logarithmic derivative.
  - It is the source of the ε and of the constant. In Nevanlinna theory the same lemma gives the ε·T(r) error in
    the second main theorem for three points.

**PROVED (conditional on I1–I4).** For x ∈ F ∖ {0,1}:

    [F:Q]·h(x) = deg x^*O(1) ≤ deg Ω_F(log S_x) + (archimedean error) ≤ [F:Q]·χ(F,S_x) + ε·[F:Q]·h(x) + C.

Dividing by [F:Q](1−ε) gives h(x) ≤ (1+2ε)·(N^{(1)}(x) + log|d_F|/[F:Q]) + C', the uniform abc inequality. ∎

The step that needs the new definition is (I1) together with (I2): an absolute differential on Spec Z. **KNOWN
obstruction:** Z has no nonzero additive derivation. Buium's p-derivations are non-additive and live one prime at a
time. So the definition must produce an object that is "imperfect of degree one over an absolute base" at all
primes simultaneously, plus infinity.

### 4.2 The Arakelov inequality (slope g/2) via Higgs bundles

**Function field** (Faltings 1983; Peters; Viehweg–Zuo). Let A → B be semistable of dimension g. Set E = E^{1,0} ⊕
E^{0,1}, with E^{1,0} = f_*Ω¹_{A/B}, and Higgs field θ: E^{1,0} → E^{0,1} ⊗ Ω¹_B(log S), the Kodaira–Spencer map.
- (i) Griffiths: the kernel N of θ is a flat-type subbundle, and deg N ≤ 0.
- (ii) Semistability: (E, θ) is a semistable Higgs bundle of degree 0, and the sub-Higgs sheaves N ⊕ E^{0,1} and
  θ-saturations have degree ≤ 0 (Simpson; this is the standard route in Peters and Viehweg–Zuo). In the
  maximal-Higgs-field case, θ: E^{1,0} ≅ E^{0,1} ⊗ Ω_B(log S). Together with deg E^{0,1} = −deg E^{1,0}, this gives

      deg E^{1,0} ≤ (rank/2)·deg Ω_B(log S) = (g/2)(2q−2+s),

  with equality iff θ is an isomorphism (the uniformising case).

**Arithmetic transport.** Replace Ω_B(log S) by Ω_F(log S) of (I1), of degree [F:Q]·χ(F,S).
- (I5) The arithmetic Kodaira–Spencer map θ_P: ω_A → ω_{A^∨}^∨ ⊗ Ω_F(log S) exists and is nonzero on the
  non-isotrivial part.
- (I6) Arithmetic Griffiths negativity: subsheaves on which θ_P vanishes have Arakelov degree ≤ ε·h + C.
  - The L^{2/m} Narasimhan–Simha / Bergman metrics of the released files are the natural hermitian structures,
    because their relative curvature semipositivity is known (Berndtsson–Păun 2008; Păun–Takayama 2018).
- Then h_F^{st}(A) ≤ (g/2 + ε)χ(F,S) + C. This is HeightConjecture.
  - For the Legendre family over M_{0,4} = X(2), it gives Szpiro (6 + ε) and hence abc.
  - For ψ on M_{γ,n}, the same argument on the 1-jet of the marked section gives SharpMordell.

RECONSTRUCTION (0.45) that this is the authors' core. It explains in one stroke:
- the coefficient 1 in abc;
- 6 in Szpiro;
- g/2 in HeightConjecture, with sharpness;
- the namespace `MilnorWood`;
- the L^{2/m} metrics.

### 4.3 Canonical class inequality (the BMY file)

**Function field.** Let K_X = ω_{X/B} + f^*K_B. Then K_X² = ω² + 2(2g−2)(2q−2) and e(X) = (2g−2)(2q−2) + Σ_F ν_F.

- Miyaoka–Yau, K_X² ≤ 3e(X), gives ω² ≤ (2g−2)(2q−2) + 3Σν.
- The log version with D = ⊔ singular fibres, (K_X + D)² ≤ 3e(X∖D), uses e(X∖D) = (2g−2)(2q−2+s). It gives
  ω² ≤ (2g−2)(2q−2+s).
- The local orbifold form takes the minimum fibre by fibre and weights a node of thickness m by 1/m.
- Bogomolov's c₁² ≤ 4c₂ instead gives ω² ≤ 2(2g−2)(2q−2) + 4Σν: the "slope two" variant.

**Arithmetic transport** needs (I1) and:
- (I7) a rank-2 absolute cotangent sheaf Ω_{X} of the arithmetic surface, sitting in
  0 → f^*Ω_F(log) → Ω_X(log) → ω_{X/O_F} → (nodes) → 0;
- an arithmetic c₂ equal to (2g−2)·log|d_F| + Σ ν_l log Nl;
- a Bogomolov/Miyaoka semistability theorem for Ω_X.

KNOWN context: Parshin ("On the application of ramified coverings in the theory of Diophantine equations", Math.
USSR Sb. 66 (1990)) showed that such an arithmetic BMY would give effective Mordell and Szpiro. Explicit genus-2
computations (Bost–Mestre–Moret-Bailly, Astérisque 183 (1990)) show that the most naive normalisations fail. This is
recalled and not re-checked here. It is consistent with the released ε, the constant A, and the special L^{2/m}
metrics.

---

## 5. Kill list

- **K1. Baker's method as the engine.** Linear forms in logarithms give Feldman-type effective improvements of
  Liouville only. They cannot reach the Roth exponent 2 + ε, and they do not give rational points on curves of
  genus ≥ 2. The released EffectiveRoth (2 + ε) and EffectiveMordell (rational points) are out of reach. KNOWN
  limits.
- **K2. Thue–Siegel–Roth non-vanishing, Roth's lemma or the Faltings product theorem as the engine.** All of these
  need two or more independent large solutions, which is the source of ineffectivity. The announcement is effective
  throughout (Roth, Ridout, Subspace with exceptional hyperplanes of explicit height, Mordell).
  - In char-0 function fields, Roth and Subspace are effective by the Wronskian, i.e. derivation, method (Osgood
    1975; J. T.-Y. Wang 1996), which needs no second solution.
  - So the arithmetic proof must replace auxiliary-polynomial non-vanishing by a derivation-type argument at a
    single point. That again requires (I2).
- **K3. Chabauty–Kim or Lawrence–Venkatesh as the engine.** Neither gives uniform height bounds linear in log|d_F|
  for algebraic points of all degrees, nor abc.
- **K4. Belyi maps (Elkies) as the authors' route to effective Mordell.**
  - The Belyi degree grows exponentially in the heights of the branch points (Khadjavi's effective Belyi). So
    Elkies' route gives bounds super-polynomial in the height H of the curve.
  - The released bound is linear in H and polynomial in δ.
- **K5. Kummer / Fermat-cover bootstrap from slope 2 to slope 1. PROVED that it gives no gain.**
  - Let u = x^{1/n}, v = (1−x)^{1/n} on the Fermat curve u^n + v^n = 1 (K = O(n−3), h_{O(1)}(u:v:1) = h(x)/n +
    O(1)).
  - The discriminant satisfies d(u,v) ≤ d(F) + (1−1/n)·N^{(1)}(x(1−x)·∞) + log n.
  - A slope-A curve inequality h_K ≤ A·d + C_n then gives ((n−3)/n)·h(x) ≤ A·(d(F) + rad) + C_n, i.e. abc with
    slope A·n/(n−3) > A.
  - So the slope-1 abc requires a genuinely sharper curve inequality.
- **K6. "Arithmetic BMY alone is the master".** It is downgraded, not killed. It covers only fibred arithmetic
  surfaces. By itself it does not give Vojta in higher dimension or Zilber–Pink. It is one instance of M.

---

## 6. Predictions and tensions

- **P1 (consistency, checked).** M predicts sharp-slope statements for every moduli or Shimura stack with an
  automorphic line bundle. The released set covers M_{0,4}, M_{γ,n}, A_g and stable surfaces. Predicted but not
  announced: sharp Arakelov slopes for orthogonal Shimura varieties, giving effective Shafarevich for K3 surfaces
  with slope from the weight-2 Arakelov inequality. Also for Hilbert modular varieties.
- **P2.** M_{1,1} is excluded from SharpMordell (3 < 2γ + n fails), and Szpiro has 6 instead of 12·1 = 12. This is
  consistent with the orbifold point / stack correction of the elliptic case. Prediction: the authors treat M_{1,1}
  only through A_1 (slope 1/2).
- **P3 (tension with Siegel zeros).** KNOWN-IMPLICATION (Granville–Stark, Invent. Math. 139 (2000)): uniform abc for
  number fields with constants independent of the degree implies no Siegel zeros for L(s, χ_D), D < 0. The released
  forms do not reach that strength:
  - the fixed-degree constants are triple-exponential in d;
  - the all-degree slope-one form has a huge discriminant coefficient;
  - SlopeTwo has coefficient 2.

  Prediction: the authors do NOT get Siegel-zero exclusion from abc, consistent with ERH being proved by a separate
  Stepanov argument.
- **P4 (tension with function fields).** Vojta's conjecture in dimension ≥ 2, even Bombieri–Lang, is open over
  C(t). The released VojtaConjecture and UniformBombieriLang (over finitely generated fields of characteristic 0)
  therefore go beyond every known function-field theorem. Two consequences:
  - (a) the core cannot be a verbatim transport of known function-field arguments;
  - (b) the extra structure must be specific to Z, most plausibly the Frobenius / self-product structure that also
    drives the Stepanov proof of ERH.

  Falsifiable: if the proof appears and the Diophantine half uses only derivation-type structure, then it would
  give new function-field results of Green–Griffiths–Lang type too.
- **P5 (effectivity profile).** Single exponential for P¹ with fixed ε (Roth, SlopeTwo, Subspace). Double
  exponential for the sharp slope on P¹ with ε → 0. Towers for the general Vojta inequality. Ackermann for every
  statement needing descent through exceptional loci. A released proof that lowered BL or ZP to tower constants
  would contradict the descent reading.
- **P6.** Effective Mordell–Lang and Faltings via (log) cotangent bundles are predicted and present. Predicted but
  not announced: an explicit Lang-type bound "h ≪ 1 + log|d_F|" for algebraic points on Kobayashi-hyperbolic
  varieties. The forensics package finds this in BombieriLangHeights, `HyperbolicWith`.

---

## 7. Ranking of competing reconstructions

| # | master statement | engine | probability |
|---|---|---|---|
| R1 | sharp arithmetic Arakelov / Milnor–Wood inequality on moduli and Shimura stacks (abc, SharpMordell, HeightConjecture, BMY are instances) | arithmetic Kodaira–Spencer / Higgs with L^{2/m} metrics, interface I1, I2, I5, I6 | 0.45 |
| R2 | full truncated Vojta for algebraic points in all dimensions, proved directly | arithmetic second main theorem: tautological inequality plus log-derivative lemma (McQuillan–Yamanoi transport), interface I1, I2, I4 | 0.25 |
| R3 | arithmetic orbifold BMY on arithmetic surfaces (Parshin's programme) ⇒ genus-g Szpiro ⇒ abc ⇒ curves | Miyaoka-type semistability of an absolute Ω_X, interface I7 | 0.15 |
| R4 | no single inequality; a common definition feeding several separately proved results | — | 0.15 |

R1 and R2 are compatible: R2 may be the proof engine behind R1's statements. Neither explains higher-dimensional
Vojta without an argument beyond known function-field technology (P4).

---

## 8. What was not checked

- The exact statements of Vojta's 2 + ε theorem and of the McQuillan–Yamanoi theorem (constants, effectivity) were
  taken from secondary descriptions.
- The Bost–Mestre–Moret-Bailly counterexample is recalled.
- The arithmetic slope inequality in the BMY normalisation is assumed.
- The field-count and sum-product derivations (§3.4) and the Serre-uniformity route (§3.1) are sketches.
- Nothing about the definition itself is claimed beyond the interface (I1)–(I7).
