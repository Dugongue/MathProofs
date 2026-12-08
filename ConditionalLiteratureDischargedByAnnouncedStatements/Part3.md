# Part III — Mordell, Bombieri–Lang, Vojta, effective Roth/Subspace, Shafarevich, heights

Assumption (user, 12-07): every announced statement in [local file] is TRUE. This file catalogues conditional theorems in the literature whose hypothesis is discharged by the Part III statements. Unaudited literature catalogue; no proofs attempted.

## Headline

Tally: 60 entries — MATCH 42, MATCH VIA CHAIN 15, PARTIAL 3; 12 near misses listed at the end. Unaudited catalogue.

1. No dense rational-distance set in the plane (Erdős–Ulam) — Shaffaf DCG 2018 / Tao 2014 — BombieriLangConjecture (#11)
2. Büchi's n-squares problem with M = 8, over every number field — Vojta, Contemp. Math. 270 (2000) — BombieriLangConjecture (#15)
3. No polynomial bijection Q×Q → Q — Bresciani, Amer. J. Math. 2025 — BombieriLangConjecture (#16)
4. #C(K) ≤ ack(11, g+[K:Q]+5) for all genus-g ≥ 2 curves (CHM, Pacelli, Abramovich quadratic) — JAMS 1997 / Duke 1997 — UniformMordellCount(Sharp) (#1, #2, #59)
5. Every rational Diophantine m-tuple has m ≤ 5 + ack(11,8) — Dujella–Kazalicki–Mikić–Szikszai — UniformMordellCountSharp (#13, chain)
6. Effective Mordell with explicit height bound linear in log|disc K| — Faltings 1983 / Astérisque 183 — EffectiveMordell (#45)
7. Effective Siegel for every hyperbolic affine curve over every number field — Siegel 1929 / Levin JTNB 2012 — EffectiveMordellSharp (#47)
8. Effective Roth over Q (effective irrationality exponent 2) — Roth 1955 / Waldschmidt ODP — EffectiveRoth (#35)
9. Effective Mordell–Lang for subvarieties of abelian varieties — Faltings Annals 1991 — EffectiveFaltings(Cosets) (#48)
10. Uniform stably-integral-point bounds on elliptic curves — Abramovich Invent. 1997, Pacelli PAMS 1999 — LangVojtaGenerated (#6, #7)
11. Uniform bound on full level-p structures of ppav (dimension g, field K) — Abramovich–Madapusi Pera–Várilly-Alvarado, Compositio 2017 — VojtaConjecture (#21)
12. Javanpeykar–Loughran Shafarevich conjecture for smooth hypersurfaces of degree ≥ 3, effective — Math. Ann. 2017 — ShafarevichVarieties (#53)
13. Shafarevich conjecture for canonically polarised varieties / minimal surfaces of general type — Krämer–Maculan, Javanpeykar–Sun–Zuo — ShafarevichVarieties (#54)
14. Frey's height conjecture with sharp slope g/2, number fields; effective Shafarevich for abelian varieties — Pasten / von Känel 1310.7263 — HeightConjecture (#55, #51)
15. Vojta's "more general abc" (truncated, discriminant term, bounded degree) and all Silverman/Yasufuku/Huang Vojta-conditional gcd theorems — IMRN 1998; Monatsh. 2005/2011/2020 — VojtaConjecture (#25–#29)

Strongest via-chain results: effective n-variable S-unit equations and norm-form equations (#42, #43), effective Mahler ‖(r/s)^n‖ and the ideal-Waring exceptional set made explicit (#38) — all through EffectiveSubspace, NOT through the weaker EffectiveRoth/EffectiveRidout files.

## 0. What the Part III statements actually say (read from the Lean files)

Notation: d = [F:Q], `logRoot F` = log|disc F|/[F:Q], `ack` = Ackermann. All heights are absolute logarithmic Weil heights unless stated.

- **EffectiveMordell / MordellPlaneCurves** (identical content). For every number field K of degree d, every plane curve G(x,y)=0 over K of total degree ≤ δ whose normalisation has genus ≥ 2, with coefficient heights ≤ H: every K-point (x,y) has h(x),h(y) ≤ (15δd)^{2·10⁹d}(1+H+log|disc K|) + (15δd)^{4·10¹⁶d}. EXPLICIT, all number fields, linear in H and in log|disc K| (Moret-Bailly/Elkies "uniform effective Mordell" shape). Plus: the genus-via-Riemann–Roch definition agrees with the scheme genus.
- **EffectiveMordellSharp.** (i) Smooth plane curves of degree N ≥ 4 and superelliptic curves s^N = f(t) (genus ≥ 2 cases), same shape of bound with coefficient-height sum. (ii) AllDegrees.Mordell: h(P) ≤ δ^{2^{420}}(H + logRoot K + (1+log d)^{2^{55}}) — dependence on [K:Q] only through logRoot K and polylog(d). (iii) **AllDegrees.Siegel: effective Siegel** — for an affine plane curve with g, n (n = number of places at infinity), 2g+n > 2, every S-integral point has h ≤ δ^{2^{420}}(H + Σ_{v∈S} log Nv/d + logRoot K + (1+log d)^{2^{55}}). EXPLICIT effective Siegel for all hyperbolic affine curves over all number fields.
- **UniformMordellCount.** #C(F) ≤ G(g + [F:Q]) for every smooth proper geometrically integral curve C of genus g ≥ 2 over a number field F, G an explicit primitive-recursive-tower function (jump^{16} of an Ackermann seed). **UniformMordellCountSharp:** #C(F) ≤ ack(11, g+[F:Q]+5); and if #C(F) > ack(18, g+5) then C has a plane model of degree ≤ ack(18,g+5) and height ≤ G(g+d)(1+log|disc F|). Uniform in genus and DEGREE (Pacelli/Abramovich form, stronger than CHM's (g,K) form), with an explicit constant.
- **BombieriLangConjecture.** (a) BombieriLang: for every projective variety V over a number field k whose function field is of general type (positive dimension), V(F) is not Zariski dense for every number field F ⊇ k. (b) BombieriLangWith: effective height bound h(x) ≤ ack(17,g+5+[F:Q])·(1+log|disc F|) off an explicit exceptional hypersurface of bounded complexity. (c) LangVojtaGenerated: for (Y, boundary g=0) of LOG general type over a finitely generated char-0 field k, there is ONE hypersurface G (depending only on Y) such that for every finitely generated F/k and every finite T, the set of T-integral points off G is FINITE (strong Lang–Vojta, exceptional set independent of F,S). (d) HyperbolicFinite: a projective variety over a number field admitting no non-constant entire curve (Brody hyperbolic) has finitely many F-points for every number field F (Lang's conjecture for Brody-hyperbolic varieties).
- **BombieriLangHeights.** Effective height bounds (ack(19..21)) of the same shape for general-type, special, hyperbolic and log-general-type situations; plus HyperbolicAlgorithm: a partial-recursive procedure that, for a hyperbolic projective variety and degree d, outputs C with h(y) ≤ C(1+log|disc F|) for all points over degree-d fields (rational points on hyperbolic varieties are COMPUTABLE).
- **BombieriLangHypersurface.** Uniformly-sized single hypersurface containing all points over all fields of degree ≤ d and |disc| ≤ D (explicit size), for general-type V.
- **UniformBombieriLang.** Over any algebraically closed char-0 k, for K a finite extension (degree ≤ σ) of Q(t) with t algebraically independent (so all finitely generated fields of char 0, incl. number fields), and X cut out in degree ≤ σ: (Uniform) if X dominates a general-type variety, K-points lie in a hypersurface of degree ≤ ack(23,σ+1); (Lang) K-points are covered by ≤ ack(23,σ+1) irreducible subvarieties none dominating a variety of general type; (Count) if every subvariety of X is of general type (X "Mordellic"), #X(K) ≤ ack(23,σ+1). This is the CHM/Abramovich–Voloch/Hassett uniformity with explicit constant, over finitely generated fields.
- **VojtaConjecture.** Vojta's MAIN conjecture in its strongest standard form: V smooth projective over number field k, D normal crossings, A big, K canonical: for points of degree ≤ r over k off a proper closed Z (Z depends on r, ε, not on S): h_K(P) + h_D(P) ≤ N^{(1)}_{D,S}(P) + ε h_A(P) + logRoot(F) + C (truncated counting function, discriminant term with coefficient 1). Also an explicit version (tower(5) constants) and an all-degrees version with error C·log(2[F:Q])^B·(1+logRoot F).
- **EffectiveFaltings / EffectiveFaltingsCosets.** Effective Mordell–Lang for subvarieties X of abelian varieties over number fields: a point of X(F) either lies in a translate P+H ⊂ X with H infinite, or has height ≤ a(g)·(coefficient heights) + B(g,[F:Q])(1+log|disc F|), a computable, ≤ ack 17. Cosets version: explicit coset list, uniform.
- **EffectiveRoth.** OVER Q ONLY: α real algebraic of degree ≥ 2, x/y ∈ Q: |α − x/y| > y^{−2−1/(n+1)} once log y ≥ 2^{2^{64}(n+1)^6(log(e(n+1))+2)^5}(1+log‖f‖₁). Explicit.
- **EffectiveRidout.** OVER Q, archimedean only, α IRRATIONAL real algebraic (degree d ≥ 2): |α−x/y|·∏_{l∈S}|x|_l|y|_l > y^{−2−ε} once log y ≥ C(d,t)(1+log‖f‖+Σ_{l∈S} log l). Explicit. NB: rational α and p-adic α are NOT covered by this file (relevant to Mahler, see §6).
- **EffectiveSubspace.** Over every number field K, finite set T of finite places: solutions x of the Schmidt–Schlickewei subspace inequality with exponent r + 1/(n+1) and h(x) > explicit bound lie in a hyperplane y·x = 0 with h(y) ≤ 4^r(r+1)^2(1+h(L)). EXPLICIT; induction on dimension makes every subspace application effective (hyperplanes of bounded height are finitely many and listable). In dimension r=2 it gives effective p-adic Roth including rational α (used in §6).
- **EffectiveShafarevich.** Every smooth proper curve of genus g ≥ 2 over F with good reduction outside S has a plane model of degree ≤ 8g−8 and coefficient height ≤ ack(28, g+[F:Q]+5)·(1 + Σ_{S} log Nv/d + log|disc F|). Effective Shafarevich for curves (all g, all F).
- **ShafarevichVarieties.** (a) Smooth hypersurfaces of degree ≥ 3 in any P^{n−1} with good reduction outside S: explicitly height-bounded representatives, count ≤ exp((2d)^{G(n+deg)}·cond S) — the Javanpeykar–Loughran Shafarevich conjecture for hypersurfaces, effective. (b) Smooth projective varieties of general type with good reduction outside S: finitely many birational classes (≤ exp(κ·cond)), and canonically polarised varieties / minimal surfaces of general type: finitely many isomorphism classes; effective.
- **HeightConjecture.** For every abelian variety A/K of dimension g with good reduction outside S: stable Faltings height h(A) ≤ (g/2 + 1/(n+1))·(Σ_{S} log Nv + log|disc K|)/[K:Q] + ack(28, g+n+[K:Q]+5); and the slope g/2 is sharp. (Frey-type "height conjecture", sharp form; effective Shafarevich for abelian varieties in Faltings-height form.)
- **SharpMordellConjecture.** Heights on M_{γ,n}-type pairs (curve + marked divisor + point): h(P) ≤ (1+ε)·conductor(P) + C, conductor = (Σ_{bad} log Nv + log|disc|)/[F:Q], uniformly for [F:Q] ≤ r, explicit C = ack(19, s+5); the (γ,n)=(0,4) case is abc-type. This is Vojta's "sharp Mordell"/Elkies–Moret-Bailly conductor form.

Fidelity warnings found while reading:
1. EffectiveRoth and EffectiveRidout are Q-only and α-irrational-only. Number-field Roth and p-adic Roth must go through EffectiveSubspace (which is over every number field and includes finite places), so they are MATCH VIA CHAIN, not direct.
2. UniformMordellCount bounds depend on g and [F:Q] (not on F itself): this matches Pacelli (degree-only) and is stronger than CHM. It does NOT give a bound independent of [F:Q] (no such bound can exist).
3. Lang–Vojta in the announcement is the strong finiteness form with exceptional hypersurface independent of F and S, over finitely generated fields; integral points over f.g. rings are covered.
4. EffectiveShafarevich is for CURVES (plane-model height bound); effective Shafarevich for abelian varieties comes from HeightConjecture (Faltings height bound), not from EffectiveShafarevich.

## 1. Uniform bounds for rational points on curves and general-type varieties (Bombieri–Lang ⇒ uniformity)

### 1. Uniform bound on #C(K) for curves of genus g ≥ 2 (CHM)
- Source: L. Caporaso, J. Harris, B. Mazur, "Uniformity of rational points", J. Amer. Math. Soc. 10 (1997), 1–35, DOI 10.1090/S0894-0347-97-00195-1. Corrections: arXiv:2012.14461.
- Conditional statement: assuming Lang's (weak) conjecture, for each number field K and g ≥ 2 there is B(g,K) with #C(K) ≤ B(g,K) for all curves C/K of genus g.
- Hypothesis used: weak Lang (BL non-density) for varieties of general type over K (fibered powers).
- Discharged by: UniformMordellCount, UniformMordellCountSharp (directly); also BombieriLangConjecture + CHM proof.
- Fidelity: MATCH (direct, stronger: bound depends only on g + [K:Q], explicit ack(11, g+[K:Q]+5)).
- Now proved: #C(K) ≤ ack(11, g + [K:Q] + 5) for every smooth proper geometrically integral curve of genus g ≥ 2 over every number field K.
- Notes: the CHM correction (2012.14461) concerns finiteness of K-isomorphism classes with many points; not needed here.

### 2. Bound depending only on g and [K:Q] (Pacelli; Abramovich)
- Source: P. L. Pacelli, "Uniform boundedness for rational points", Duke Math. J. 88 (1997), 77–102, DOI 10.1215/S0012-7094-97-08803-7, arXiv:alg-geom/9601004. Also D. Abramovich, "Uniformity of rational points over all quadratic fields", arXiv:alg-geom/9411015.
- Conditional statement: Lang's conjecture ⇒ #C(K) ≤ B(g,d) for all curves of genus g ≥ 2 over all number fields of degree d.
- Hypothesis used: weak Lang (non-density) for general-type varieties over number fields.
- Discharged by: UniformMordellCount(Sharp) directly.
- Fidelity: MATCH (direct; explicit).
- Now proved: B(g,d) ≤ ack(11, g+d+5).

### 3. Uniformity for all varieties of general type (Abramovich; Abramovich–Voloch)
- Source: D. Abramovich, J. F. Voloch, "Lang's conjectures, fibered powers, and uniformity", New York J. Math. 2 (1996), 20–34; D. Abramovich, "Lang's conjectures, Conjecture H, and uniformity", arXiv:alg-geom/9505020.
- Conditional statement: weak Lang + Conjecture H (fibered power theorem) ⇒ uniform bounds on rational points of families of varieties all of whose subvarieties are of general type (GeM).
- Hypothesis used: weak Lang over number fields; Conjecture H (geometric; later proved by Abramovich 1997 "A high fibered power of a family of varieties of general type dominates a variety of general type", Invent. Math. 128).
- Discharged by: UniformBombieriLang (Count) directly.
- Fidelity: MATCH (direct: #X(K) ≤ ack(23, σ+1) whenever every subvariety of X is of general type, uniform in the degree/complexity σ and over finitely generated K).
- Now proved: uniform explicit bound on #X(K) for Mordellic X of bounded complexity over fields of bounded degree over Q(t).

### 4. Surfaces of general type: uniform bound off rational/elliptic curves (Hassett)
- Source: B. Hassett, "Correlation for surfaces of general type", Duke Math. J. 85 (1996), DOI 10.1215/S0012-7094-96-08504-X, arXiv:alg-geom/9507015.
- Conditional statement: Lang ⇒ uniform bound on rational points of a surface of general type not lying on rational or elliptic curves (Thm 6.2).
- Hypothesis used: weak Lang.
- Discharged by: BombieriLangConjecture (+ Hassett's proof); also UniformBombieriLang (Lang part) directly gives the covering by ≤ B special subvarieties.
- Fidelity: MATCH.
- Now proved: Hassett Thm 6.2 unconditionally (with explicit bound via UniformBombieriLang).

### 5. Height uniformity for algebraic points on curves (Ih)
- Source: S.-I. Ih, "Height uniformity for algebraic points on curves", Compositio Math. 134 (2002), 35–57.
- Conditional statement: Vojta's conjecture ⇒ heights of points of bounded degree on curves of genus ≥ 2 in a family are bounded linearly in the height of the fibre.
- Hypothesis used: Vojta's main conjecture for algebraic points (on fibered powers / total spaces).
- Discharged by: VojtaConjecture; directly also EffectiveMordell (h(P) ≤ c(δ,d)(1+H+log|disc|), linear in coefficient height H).
- Fidelity: MATCH (directly by EffectiveMordell, explicit constants).
- Now proved: linear height uniformity in families, explicit.

### 6. Uniformity of stably integral points on elliptic curves (Abramovich)
- Source: D. Abramovich, "Uniformity of stably integral points on elliptic curves", Invent. Math. 127 (1997), 307–317, arXiv:alg-geom/9505038.
- Conditional statement: Lang–Vojta ⇒ there is N(K,S) bounding the number of stably S-integral points on every elliptic curve E/K; in particular the number of integral points on semistable elliptic curves over Q (minimal model) is uniformly bounded.
- Hypothesis used: Lang–Vojta non-density of integral points on varieties of log general type (fibered powers of the universal elliptic curve minus zero section), over number fields.
- Discharged by: BombieriLangConjecture (LangVojtaGenerated).
- Fidelity: MATCH.
- Now proved: uniform bound N(K,S) on stably integral points on elliptic curves; uniform bound on integral points of semistable elliptic curves over Q.

### 7. Uniform bounds for stably integral points, field-degree form (Pacelli 1999)
- Source: P. L. Pacelli, "Uniform bounds for stably integral points on elliptic curves", Proc. Amer. Math. Soc. 127 (1999), no. 9, DOI 10.1090/S0002-9939-99-05429-5.
- Conditional statement: Lang–Vojta ⇒ bound depending only on [K:Q] and #S.
- Hypothesis used: Lang–Vojta over number fields.
- Discharged by: BombieriLangConjecture (LangVojtaGenerated).
- Fidelity: MATCH.
- Now proved: as stated.

### 8. Stably integral points on principally polarised abelian surfaces (Abramovich–Matsuki)
- Source: D. Abramovich, K. Matsuki, "Uniformity of stably integral points on principally polarized abelian surfaces", arXiv:math/9809023.
- Conditional statement: Lang–Vojta ⇒ uniform bound on stably integral points in the complement of the theta divisor on principally polarised abelian surfaces.
- Hypothesis used: Lang–Vojta.
- Discharged by: BombieriLangConjecture (LangVojtaGenerated).
- Fidelity: MATCH.
- Now proved: as stated.

### 9. Uniformity for stable pointed curves / log general type surfaces (Ascher–DeVleming–Turchet)
- Source: K. Ascher, K. DeVleming, A. Turchet, "Hyperbolicity and uniformity of varieties of log general type", arXiv:1807.05946 (Int. Math. Res. Not. — journal unverified).
- Conditional statement: Lang–Vojta ⇒ uniform bound on stably S-integral points on curves of log general type and on surfaces of log general type with almost ample log cotangent sheaf.
- Hypothesis used: Lang–Vojta.
- Discharged by: BombieriLangConjecture (LangVojtaGenerated).
- Fidelity: MATCH.
- Now proved: as stated.

### 10. Height uniformity for integral points on elliptic curves (Ih)
- Source: S.-I. Ih, "Height uniformity for integral points on elliptic curves", Trans. Amer. Math. Soc. 358 (2006), 1657–1675.
- Conditional statement: Vojta's conjecture ⇒ heights of stably integral points on elliptic curves are bounded linearly in the height of the curve.
- Hypothesis used: Vojta's main conjecture (with normal-crossings boundary).
- Discharged by: VojtaConjecture; also directly EffectiveMordellSharp.Siegel (g=1, n≥1: h ≤ δ^{2^{420}}(H + S-term + field term)).
- Fidelity: MATCH.
- Now proved: as stated, with explicit constants via EffectiveMordellSharp.

## 2. Combinatorial / geometric applications of Bombieri–Lang

### 11. Erdős–Ulam: no dense rational distance set in the plane (Shaffaf; Tao)
- Source: J. Shaffaf, "A solution of the Erdős–Ulam problem on rational distance sets assuming the Bombieri–Lang conjecture", Discrete Comput. Geom. (2018), arXiv:1501.00159. Independently T. Tao, blog post "The Erdos-Ulam problem, varieties of general type, and the Bombieri-Lang conjecture" (Dec 2014, terrytao.wordpress.com) (blog citation not separately re-fetched).
- Conditional statement: BL for surfaces ⇒ no dense rational distance subset of R².
- Hypothesis used: BL (non-density) for surfaces of general type over Q.
- Discharged by: BombieriLangConjecture.
- Fidelity: MATCH.
- Now proved: **The Erdős–Ulam problem (1945) has a negative answer: there is no dense subset of the plane with all pairwise distances rational.** Moreover (with Solymosi–de Zeeuw) a rational distance set has all but finitely many... points on a line or circle (structure as in Shaffaf/Tao).

### 12. Uniform bound for rational distance sets in general position (Ascher–Braune–Turchet)
- Source: K. Ascher, L. Braune, A. Turchet, "The Erdős–Ulam problem, Lang's conjecture and uniformity", Bull. London Math. Soc. 52 (2020), 1053–1063, DOI 10.1112/blms.12381, arXiv:1901.02616.
- Conditional statement: Lang ⇒ rational distance sets in general position (no 3 on a line, no 4 on a circle) have uniformly bounded size.
- Hypothesis used: weak Lang + uniformity (CHM/Abramovich–Voloch type).
- Discharged by: BombieriLangConjecture + UniformBombieriLang.
- Fidelity: MATCH.
- Now proved: uniform bound on rational distance sets in general position (explicit in principle via ack(23,·)).

### 13. Rational Diophantine m-tuples have bounded size
- Source: A. Dujella, M. Kazalicki, M. Mikić, M. Szikszai, "There are infinitely many rational Diophantine sextuples", Int. Math. Res. Not. IMRN 2017, arXiv:1507.00569 (introduction).
- Conditional statement: Lang ⇒ (via CHM) every rational Diophantine m-tuple has m ≤ 5 + B(2,Q) (also ≤ 4 + B(4,Q)).
- Hypothesis used: CHM uniform bound B(2,Q).
- Discharged by: UniformMordellCountSharp (Count).
- Fidelity: MATCH VIA CHAIN (CHM-type bound is directly the announced count).
- Now proved: every rational Diophantine m-tuple has m ≤ 5 + ack(11, 2+1+5) = 5 + ack(11,8). (Known: sextuples exist infinitely often; no septuple known.)

### 14. D(n)-quadruples for many n
- Source: A. Dujella, V. Petričević, "Diophantine quadruples with the properties D(n₁) and D(n₂)", arXiv:1902.00777 (2019), introduction.
- Conditional statement: Lang ⇒ for fixed distinct integers {a,b,c,d}, #{n : {a,b,c,d} is a D(n)-quadruple} ≤ max(B(2,Q),B(3,Q),B(4,Q)).
- Hypothesis used: CHM bound.
- Discharged by: UniformMordellCountSharp.
- Fidelity: MATCH VIA CHAIN.
- Now proved: that set has size ≤ ack(11, 9+... ) = ack(11, 4+1+5) uniformly.

### 15. Büchi's n-squares problem (Vojta)
- Source: P. Vojta, "Diagonal quadratic forms and Hilbert's tenth problem", in: Hilbert's Tenth Problem: Relations with Arithmetic and Algebraic Geometry (Ghent 1999), Contemp. Math. 270 (2000), 261–274.
- Conditional statement: BL for surfaces ⇒ Büchi's problem holds with M = 8 (any sequence of ≥ 8 squares with constant second difference 2 is trivial, x_n² = (x+n)²), over Q and over any number field.
- Hypothesis used: BL for surfaces of general type (Vojta's proof; Vidaux's survey).
- Discharged by: BombieriLangConjecture.
- Fidelity: MATCH.
- Now proved: **Büchi's problem (M=8).** Consequence (Büchi): there is no algorithm deciding solvability over Z of systems of diagonal quadratic forms; i.e. positive-existential theory of (Z; +, x↦x², 0,1) is undecidable (Büchi's reduction; Xiao arXiv:2412.16740 claims to complete the reduction — not checked).
- Notes: undecidability consequence.

### 16. No polynomial bijection Q × Q → Q (Bresciani)
- Source: G. Bresciani, "A higher dimensional Hilbert irreducibility theorem", Amer. J. Math. 147 (2025), 779–794, arXiv:2101.01090; question from T. Tao blog "Ruling out polynomial bijections over the rationals via Bombieri-Lang?" (June 2019).
- Conditional statement: weak BL ⇒ Hilbert irreducibility for families of geometrically Mordellic varieties ⇒ no polynomial bijection Q×Q→Q.
- Hypothesis used: weak Bombieri–Lang over number fields.
- Discharged by: BombieriLangConjecture.
- Fidelity: MATCH.
- Now proved: **There is no polynomial f ∈ Q[x,y] inducing a bijection Q×Q → Q** (open MathOverflow question).

### 17. Perfect cuboids lie on finitely many curves
- Source: R. van Luijk, "On perfect cuboids", undergraduate thesis, Utrecht 2000 (cited by later papers; not fetched); M. Stoll, D. Testa, "Curves on the surface of cuboids" (earlier title "The surface parametrizing cuboids"), arXiv:1009.0388, Math. Comp. (2026); E. Freitag, R. Salvati Manni, "Parametrization of the box variety by theta functions", arXiv:1303.6495 (Michigan Math. J. 2016 — journal unverified).
- Conditional statement: the cuboid surface is of general type, so BL ⇒ rational points (perfect cuboids) are not Zariski dense.
- Hypothesis used: BL for surfaces.
- Discharged by: BombieriLangConjecture.
- Fidelity: PARTIAL — BL gives non-density only: perfect cuboids lie on finitely many curves; whether there is ANY perfect cuboid is not decided. With BombieriLangHeights (effective height bound off an explicit exceptional set) the points off the exceptional curves are effectively bounded.
- Now proved: perfect cuboids (if any) lie on a finite union of curves of genus ≤ 1 on the cuboid surface, plus finitely many explicitly height-bounded points.

### 18. Büchi-type sequences of k-th powers (Garcia-Fritz)
- Source: N. Garcia-Fritz, "Sequences of powers with second differences equal to two and hyperbolicity", Trans. Amer. Math. Soc., DOI 10.1090/tran/7040 (Zbl 1440.11110); companion arXiv:1610.05340 "Quadratic sequences of powers and Mohanty's conjecture".
- Conditional statement: BL for surfaces ⇒ there is an absolute M such that only finitely many sequences of length M of rational k-th powers have second differences equal to 2 (and, in 1610.05340, for every k ≥ 3 an absolute bound on the length of k-th-power sequences with constant second differences).
- Hypothesis used: BL for surfaces of general type over Q.
- Discharged by: BombieriLangConjecture.
- Fidelity: MATCH.
- Now proved: as stated (Mohanty-type conjecture in the form of 1610.05340).

### 19. Explicit hyperbolic complete-intersection surfaces have finitely many rational points (Garcia-Fritz–Urzúa)
- Source: N. Garcia-Fritz, G. Urzúa, "Families of explicit quasi-hyperbolic and hyperbolic surfaces", arXiv:1804.07671.
- Conditional statement: their explicit surfaces (smooth complete intersections in P^{n+2}, n ≥ 8, all degrees ≥ 2) are Brody hyperbolic; under Lang/BL their rational points are finite (and for the quasi-hyperbolic ones, finite outside the listed curves of genus ≤ 1).
- Hypothesis used: Lang's conjecture for (quasi-)hyperbolic surfaces.
- Discharged by: BombieriLangConjecture (HyperbolicFinite for the hyperbolic ones; BombieriLang + BombieriLangHeights for the quasi-hyperbolic ones).
- Fidelity: MATCH.
- Now proved: those surfaces have finitely many F-rational points over every number field F (and with BombieriLangHeights.HyperbolicAlgorithm the points are computable).

### 20. No full level-p^r structures on ppav of dimension g over K (Abramovich–Várilly-Alvarado)
- Source: D. Abramovich, A. Várilly-Alvarado, "Level structures on abelian varieties, Kodaira dimensions, and Lang's conjecture", arXiv:1601.02483 (Adv. Math., journal unverified).
- Conditional statement: Lang's conjecture ⇒ for fixed prime p, number field K, g, there is r with no principally polarised g-dimensional A/K having full level-p^r structure.
- Hypothesis used: weak Lang for subvarieties of A_g with level structure (general type by Zuo/Brunebarbe).
- Discharged by: BombieriLangConjecture.
- Fidelity: MATCH.
- Now proved: as stated.

### 21. Uniform bound on full level structures via Vojta (Abramovich–Madapusi Pera–Várilly-Alvarado)
- Source: D. Abramovich, K. Madapusi Pera, A. Várilly-Alvarado, "Level structures on abelian varieties and Vojta's conjecture", Compositio Math. (2017), arXiv:1604.04571.
- Conditional statement: Vojta ⇒ there is m₀(g,K) such that for all primes p > m₀ no ppav A/K of dimension g has full level-p structure (A[p] ⊂ A(K)).
- Hypothesis used: Vojta's main conjecture for algebraic points of bounded degree.
- Discharged by: VojtaConjecture.
- Fidelity: MATCH.
- Now proved: uniform bound: A[p](K) = A[p] forces p ≤ m₀(g,[K:?]) — a uniform "full p-torsion" boundedness for all abelian varieties of dimension g over K (weak form of the torsion conjecture).
- Notes: relevant to Part IV TorsionConjecture (already announced directly); here it is a consistency check.

### 22. Campana-type ε-conjecture ⇒ level structures on semistable abelian varieties
- Source: D. Abramovich, A. Várilly-Alvarado, "Campana points, Vojta's conjecture, and level structures on semistable abelian varieties", J. Théor. Nombres Bordeaux 30 (2018), 525–532, arXiv:1608.05651.
- Conditional statement: Vojta (quantitative, integral points) ⇒ ε-Campana conjecture ⇒ for fixed g there is m₀ such that no ppav of dimension g with semistable reduction outside S has full level-m structure for m > m₀.
- Hypothesis used: Vojta's conjecture with normal crossings boundary (integral points).
- Discharged by: VojtaConjecture.
- Fidelity: MATCH.
- Now proved: the ε-Campana conjecture (as formulated there) and the semistable level-structure bound.

### 23. Uniform height bounds in families of algebraically hyperbolic varieties (Ascher–Javanpeykar)
- Source: K. Ascher, A. Javanpeykar, "Bounding heights uniformly in families of hyperbolic varieties", New York J. Math. 23 (2017), 1791–1808, arXiv:1609.05091.
- Conditional statement: Vojta's height conjecture ⇒ heights of rational points on algebraically hyperbolic varieties are bounded uniformly (linearly in the height of the fibre) in families; constructibility of the hyperbolic locus.
- Hypothesis used: Vojta's main conjecture.
- Discharged by: VojtaConjecture.
- Fidelity: MATCH.
- Now proved: as stated (extends entry 5 to higher dimension).

### 24. Points of A_g-type moduli / Lang–Vojta survey consequences (Javanpeykar)
- Source: A. Javanpeykar, "The Lang–Vojta conjectures on projective pseudo-hyperbolic varieties", in: Arithmetic Geometry of Logarithmic Pairs and Hyperbolicity of Moduli Spaces, CRM Short Courses (2020), 135–196, arXiv:2002.11981; A. Javanpeykar, J. Xie, "Finiteness properties of pseudo-hyperbolic varieties", arXiv:1909.12187.
- Conditional statement: the arithmetic Lang–Vojta conjecture (pseudo-hyperbolic ⇒ arithmetically pseudo-hyperbolic) implies persistence of finiteness under field extension, finiteness of dominant rational self-maps' fixed points sets etc.; Javanpeykar–Xie prove arithmetic consequences conditional on it.
- Hypothesis used: Lang–Vojta for projective pseudo-hyperbolic varieties over number fields (and over f.g. fields of char 0).
- Discharged by: BombieriLangConjecture (HyperbolicFinite covers Brody-hyperbolic projective varieties; BombieriLang covers general type, i.e. pseudo-hyperbolicity in the Lang sense; LangVojtaGenerated covers finitely generated fields).
- Fidelity: PARTIAL — the announcement proves finiteness for Brody-hyperbolic and non-density for general type over number fields; "pseudo-hyperbolic ⇔ general type" (Green–Griffiths–Lang) is a separate complex-analytic conjecture NOT in the announcement, so statements phrased via pseudo-(Brody/Kobayashi) hyperbolicity only transfer where the paper uses general type or Brody hyperbolicity.
- Now proved: all survey statements whose hypothesis is "general type" (rational points not dense) or "Brody hyperbolic" (finite), over number fields; and the finitely-generated-field versions for log general type integral points.

## 3. Vojta's main conjecture: gcds, dynamics, abc

### 25. Vojta's conjecture with truncated counting functions (Vojta's "more general abc")
- Source: P. Vojta, "A more general abc conjecture", Int. Math. Res. Not. 1998, 1103–1116, arXiv:math/9806171.
- Conditional statement: the conjecture with truncated counting function N^{(1)} for algebraic points of bounded degree; it contains the Masser–Oesterlé abc conjecture (P¹, D = [0]+[1]+[∞]) and is implied by the untruncated conjecture.
- Hypothesis used: —
- Discharged by: VojtaConjecture (the announcement states exactly the truncated, discriminant-term, bounded-degree form).
- Fidelity: MATCH (direct).
- Now proved: Vojta's general abc conjecture; specialising to P¹ with three points gives abc over every number field, uniformly for points of bounded degree, with discriminant term — overlaps Part I (AbcInequalityFields).

### 26. Generalised gcd bounds on varieties (Silverman)
- Source: J. H. Silverman, "Generalized greatest common divisors, divisibility sequences, and Vojta's conjecture for blowups", Monatsh. Math. 145 (2005), 333–350, DOI 10.1007/s00605-005-0299-y, arXiv:math/0407415.
- Conditional statement: Vojta on blowups ⇒ (i) gcd bounds on P^n generalising Bugeaud–Corvaja–Zannier to number fields, (ii) bounds on generalised gcds on abelian varieties, (iii) bounds on divisibility sequences attached to abelian varieties of dimension ≥ 2.
- Hypothesis used: Vojta's main conjecture (rational points, blowups of smooth varieties along smooth centres; normal crossings boundary).
- Discharged by: VojtaConjecture.
- Fidelity: MATCH (blowups of smooth projective varieties along smooth subvarieties are smooth projective; exceptional divisors are normal crossings).
- Now proved: all of Silverman's conditional theorems in that paper.

### 27. Vojta on blowups of P^n, gcds and abc (Yasufuku)
- Source: Y. Yasufuku, "Vojta's conjecture on blowups of P^n, greatest common divisors, and the abc conjecture", Monatsh. Math. 163 (2011), 237–247, DOI 10.1007/s00605-010-0242-8.
- Conditional statement: Vojta for specific blowups of P^n ⇒ gcd estimates and abc-type statements.
- Hypothesis used: Vojta for blowups of P^n.
- Discharged by: VojtaConjecture.
- Fidelity: MATCH.
- Now proved: as stated.

### 28. Integral points in orbits on P^N are not Zariski dense (Yasufuku)
- Source: Y. Yasufuku, "Integral points and relative sizes of coordinates of orbits in P^N", Math. Z. (2015/16), DOI 10.1007/s00209-015-1406-y, arXiv:1501.03567.
- Conditional statement: Vojta ⇒ for morphisms φ of P^N satisfying a geometric condition (dimension-1 analogue: φ² not a polynomial), the (S,D)-integral points in every orbit are not Zariski dense (higher-dimensional Silverman theorem).
- Hypothesis used: Vojta's conjecture on P^N (with normal crossings D).
- Discharged by: VojtaConjecture.
- Fidelity: MATCH (if D is not normal crossings the paper's use would need a log resolution; standard).
- Now proved: higher-dimensional Silverman integral-points-in-orbits theorem.

### 29. gcds along orbits of rational functions (Huang)
- Source: K. Huang, "Generalized greatest common divisors for the orbits under rational functions", Monatsh. Math. 191 (2020), 103–123, arXiv:1702.03881.
- Conditional statement: Vojta ⇒ gcd(f^n(a), g^n(b)) ≤ exp(ε·max height) for polynomials/rational functions of degree ≥ 2 (outside exceptional families).
- Hypothesis used: Vojta's conjecture (on P¹×P¹ blown up).
- Discharged by: VojtaConjecture.
- Fidelity: MATCH.
- Now proved: as stated.

### 30. Heights along subschemes in orbits (Matsuzawa)
- Source: Y. Matsuzawa, "Vojta's conjecture, heights associated with subschemes, and primitive prime divisors in arithmetic dynamics", arXiv:2012.04693.
- Conditional statement: Vojta ⇒ a sufficient condition for lim h_Y(f^n x)/h_H(f^n x) = 0 (Y of codim ≥ 2) for surjective self-morphisms of smooth projective X; truncated-Vojta applications to primitive prime divisors.
- Hypothesis used: Vojta's main conjecture, including truncated counting functions.
- Discharged by: VojtaConjecture.
- Fidelity: MATCH.
- Now proved: the conditional theorem; the paper's further conjecture (⇒ Dynamical Mordell–Lang for endomorphisms of P²) is NOT discharged.

## 4. Additive combinatorics and distance problems via Bombieri–Lang uniformity

### 31. Sumsets of squares and squares in generalised APs (Shkredov–Solymosi)
- Source: I. D. Shkredov, J. Solymosi, "The uniformity conjecture in additive combinatorics", arXiv:2005.11559 (2020) (journal unverified).
- Conditional statement: assuming CHM-uniformity for y^k = f(x) (their Conjecture 4, a corollary of BL via CHM): (Thm 1) |A ∩ H| ≪ 8^d |H|^{...} for A ⊂ squares, H a proper d-dimensional generalised AP; (Thm 2) an AP of length N contains ≤ N^{1/2} exp(−c log^{1/3} N) k-th powers (k > 3); (Thm 3) for n pairs (a_i,b_i), |{a_i+b_i}| + |{a_i b_i}| = Ω(n^{3/5}).
- Hypothesis used: uniform bound on the number of rational/integral points on curves y^k = f(x) of genus ≥ 2 depending only on deg f and k.
- Discharged by: UniformMordellCountSharp (the curves are over Q, genus bounded in terms of k, deg f; the count is ≤ ack(11, g+1+5)).
- Fidelity: MATCH VIA CHAIN (their Conjecture 4 is the CHM count restricted to superelliptic curves; need genus ≥ 2, which is their range).
- Now proved: Theorems 1–3 of Shkredov–Solymosi unconditionally (with astronomically large but explicit implied constants).

### 32. Sumsets of squares and Rudin-type bounds (Cilleruelo–Granville)
- Source: J. Cilleruelo, A. Granville, "Lattice points on circles, squares in arithmetic progressions and sumsets of squares", in Additive Combinatorics, CRM Proc. Lecture Notes 43, AMS (2007), 241–262, arXiv:math/0608109.
- Conditional statement: BL ⇒ Σ_n r²_{E+A}(n) bounded in terms of |A|,|E| for E a set of squares; Σ r²_{E+E}(n) ≪ |E|^{11/4}; and σ(k) ≪ k^{4/5} (squares in an AP of length k).
- Hypothesis used: BL via CHM uniform bound for genus ≥ 2 curves over Q.
- Discharged by: UniformMordellCountSharp.
- Fidelity: MATCH VIA CHAIN.
- Now proved: as stated (note σ(k) ≪ k^{3/5+o(1)} is already unconditional by Bombieri–Zannier; the sumset bounds are new).
- Notes: arXiv:1510.05260 ("Hilbert cubes in arithmetic sets") cites Cilleruelo–Granville for "BL ⇒ bounded dimension of Hilbert cubes in the squares" (citation not separately checked).

### 33. Sum–product along matchings (Alon–Angel–Benjamini–Lubetzky)
- Source: N. Alon, O. Angel, I. Benjamini, E. Lubetzky, "Sums and products along sparse graphs", arXiv:0905.0135 (Israel J. Math., journal unverified), Corollary 4.
- Conditional statement: BL ⇒ for every matching M of size n, SP_Z(M) = Ω(n^{4/7}).
- Hypothesis used: BL (rational points on the genus ≥ 2 curves/surfaces attached to translates of integers into squares).
- Discharged by: BombieriLangConjecture (+ UniformMordellCount).
- Fidelity: MATCH.
- Now proved: SP_Z(M) = Ω(n^{4/7}); improved to Ω(n^{3/5}) by entry 31.

### 34. Points at rational distance from ≥ 4 given points (Corvaja–Turchet–Zannier)
- Source: P. Corvaja, A. Turchet, U. Zannier, "Rational distances from given rational points in the plane", Geom. Dedicata 219 (2025), DOI 10.1007/s10711-025-01019-0, arXiv:2403.02030.
- Conditional statement: for r ≥ 4 given points the problem is governed by rational points on a surface of general type, "hence conjecturally not Zariski dense".
- Hypothesis used: BL for that surface.
- Discharged by: BombieriLangConjecture.
- Fidelity: MATCH.
- Now proved: for r ≥ 4 prescribed rational points in the plane, the points at rational distance from all of them are not Zariski dense in the associated surface (they lie on finitely many curves).

## 5. Effective Diophantine approximation: Roth, Ridout, Subspace

### 35. Effective Roth theorem over Q
- Source: K. F. Roth, "Rational approximations to algebraic numbers", Mathematika 2 (1955), 1–20 (classical; ineffective); effectivity listed as a main open problem in M. Waldschmidt, "Open Diophantine problems", Moscow Math. J. 4 (2004), 245–305, arXiv:math/0312440, §2.2.
- Conditional statement (open problem): find, for algebraic α and ε > 0, an explicit q₀(α,ε) with |α − p/q| > q^{−2−ε} for q > q₀.
- Discharged by: EffectiveRoth (direct).
- Fidelity: MATCH (Q only; real α of degree ≥ 2; ε = 1/(n+1)).
- Now proved: |α − x/y| > y^{−2−1/(n+1)} whenever log y ≥ 2^{2^{64}(n+1)^6(log₂(d(n+1))+2)^5}(1 + log‖f‖₁). In particular the effective irrationality exponent of every real algebraic irrational is 2.
- Notes: Waldschmidt records Mignotte's suggestion that an effective Subspace theorem may be impossible, and Bombieri's remark that ineffectivity of Roth would put effective abc out of reach; both are now moot under the announcement.

### 36. Effective solution of Thue inequalities |F(x,y)| ≤ c·|y|^{d−2−ε}
- Source: consequence of Roth recorded in Waldschmidt, op. cit. §2.2; Bombieri (Acta Math. "On the Thue–Siegel–Dyson theorem", 1982) on the absence of effective Roth-type bounds (citation via search, not fetched).
- Conditional statement: an effective Roth theorem would make all solutions of Thue inequalities |F(x,y)| ≤ m·max(|x|,|y|)^{d−2−ε} (F irreducible binary form of degree d ≥ 3) computable; Baker's method only handles d−2−ε replaced by a much smaller exponent.
- Hypothesis used: effective Roth over Q.
- Discharged by: EffectiveRoth.
- Fidelity: MATCH VIA CHAIN (standard factorisation F(x,y) = a∏(x − α_i y), one factor must be ≪ y^{−1−ε}·…).
- Now proved: solutions of such Thue inequalities are effectively computable (explicit height bound).

### 37. Effective Roth over number fields and p-adic Roth (LeVeque/Ridout/Lang form)
- Source: standard (Lang, Fundamentals of Diophantine Geometry, Ch. 7); Schlickewei's p-adic subspace theorem (1977) as the general form. Ineffective classically.
- Conditional statement (open): effective number-field / S-adic Roth.
- Hypothesis used: —
- Discharged by: EffectiveSubspace with r = 2 (a hyperplane in K² is a point, so "x lies in a hyperplane of bounded height" bounds h(x) itself).
- Fidelity: MATCH VIA CHAIN (r = 2 case of the announcement's subspace statement; it includes finite places T and arbitrary K, and rational α).
- Now proved: effective S-adic Roth over every number field K: Π_{v∈S} min(1,|α_v − x|_v) > H(x)^{−2−ε} for H(x) > explicit bound.
- Notes: EffectiveRidout in the announcement is weaker (Q, archimedean, irrational α); entry 38 needs this chain version.

### 38. Effective Mahler: ‖(p/q)^n‖ > C^n for n > n₀ effective; ideal Waring
- Source: K. Mahler, "On the fractional parts of the powers of a rational number II", Mathematika 4 (1957), 122–124 (citation via Bugeaud arXiv:2101.08989, Thm 1.1: Mahler "applied Ridout's p-adic extension of Roth's theorem"; page numbers unverified). Waring consequence: g(k) = 2^k + ⌊(3/2)^k⌋ − 2 whenever ‖(3/2)^k‖ > (3/4)^k; Mahler's theorem gives this for k ≥ K with K ineffective (Farhi, arXiv:math/0611622, notes no upper estimate for n₀ is known).
- Conditional statement: an effective Ridout theorem (with rational α and both archimedean and p-adic places) makes n₀ computable.
- Hypothesis used: effective Ridout in the form |1 − x/y|·|x|₂|y|₃ type with α = 1 (rational) — i.e. an S-unit-type two-variable subspace inequality with places {∞,2,3}.
- Discharged by: EffectiveSubspace (r = 2, T = {2,3}, forms X₁−X₂, X₂ at ∞ and X₁, X₂ at 2,3) — NOT by EffectiveRidout, which excludes rational α.
- Fidelity: MATCH VIA CHAIN (the announcement's EffectiveRidout file alone is too weak; the subspace file suffices).
- Now proved: for every rational r/s > 1 non-integer and every C < 1 there is an EXPLICIT n₀ with ‖(r/s)^n‖ > C^n for n > n₀. Consequently the ideal Waring formula g(k) = 2^k + ⌊(3/2)^k⌋ − 2 holds for all k beyond an explicit (astronomical) bound; the full ideal Waring conjecture is reduced to a finite (infeasible) computation (Kubina–Wunderlich verified k ≤ 471,600,000 — figure from memory, unverified).

### 39. Powers of algebraic numbers close to integers (Corvaja–Zannier)
- Source: P. Corvaja, U. Zannier, "On the rational approximations to the powers of an algebraic number: solution of two problems of Mahler and Mendès France", Acta Math. 193 (2004), 175–191, arXiv:math/0403522.
- Conditional statement: (ineffective) if ‖α^n‖ < θ^n for infinitely many n then some power of α is Pisot; for non-Pisot-root α, ‖α^n‖ > θ^n for n > n₀ (n₀ ineffective).
- Hypothesis used: p-adic Subspace theorem (S-unit fractional-part bound).
- Discharged by: EffectiveSubspace.
- Fidelity: MATCH VIA CHAIN (n₀ becomes effective; the qualitative theorem was already unconditional).
- Now proved: n₀(α,θ) computable.

### 40. gcd(a^n − 1, b^n − 1) ≤ exp(εn) with effective n₀ (Bugeaud–Corvaja–Zannier)
- Source: Y. Bugeaud, P. Corvaja, U. Zannier, "An upper bound for the G.C.D. of a^n − 1 and b^n − 1", Math. Z. 243 (2003), 79–84, DOI 10.1007/s00209-002-0449-z.
- Conditional statement: for multiplicatively independent a, b, gcd(a^n−1, b^n−1) < exp(εn) for n ≥ n₀(a,b,ε), n₀ ineffective (Subspace).
- Hypothesis used: Subspace theorem over Q with finite places.
- Discharged by: EffectiveSubspace.
- Fidelity: MATCH VIA CHAIN.
- Now proved: n₀(a,b,ε) explicit.

### 41. Heights of rational functions at S-unit points; gcd(u−1, v−1) (Corvaja–Zannier)
- Source: P. Corvaja, U. Zannier, "A lower bound for the height of a rational function at S-unit points", Monatsh. Math. 144 (2005), 203–224, arXiv:math/0311030.
- Conditional statement: h(p(u,v)/q(u,v)) ≥ h(1:p:q) − ε max(h(u),h(v)) outside a proper Zariski-closed set, ineffectively; gcd(u−1,v−1) < max(H(u),H(v))^ε.
- Hypothesis used: Subspace theorem.
- Discharged by: EffectiveSubspace (effectivity of the exceptional set and of the finitely many exceptions); and also VojtaConjecture (Silverman's Vojta-blowup framework, entry 26, gives the same qualitative statements).
- Fidelity: MATCH VIA CHAIN.
- Now proved: effective version.

### 42. Effective S-unit equations in any number of variables
- Source: J.-H. Evertse, H. P. Schlickewei, W. M. Schmidt, "Linear equations in variables which lie in a multiplicative group", Ann. of Math. 155 (2002), 807–836, arXiv:math/0409604 (explicit COUNT of non-degenerate solutions ≤ exp((6n)^{4n(r+1)}), solutions not computable); effectivity is an open problem in Waldschmidt, op. cit.
- Conditional statement: effective Subspace ⇒ non-degenerate solutions of a₁x₁+…+a_nx_n = 1 in S-units are effectively computable.
- Hypothesis used: effective Subspace theorem with finite places.
- Discharged by: EffectiveSubspace + standard induction on dimension (the hyperplanes of bounded height are finitely many and listable; restrict and recurse).
- Fidelity: MATCH VIA CHAIN (the induction is the standard Schmidt/Evertse argument; I did not find a single paper that states "effective Subspace ⇒ effective S-unit" verbatim — Evertse–Győry, Unit Equations in Diophantine Number Theory (CUP 2015), is the natural reference, not fetched).
- Now proved: all non-degenerate solutions of n-variable S-unit equations over number fields are computable (for n = 2 this was Győry/Baker).
- Notes: cross-reference — this yields decidability of the Skolem problem for non-degenerate LRS by the standard reduction; Part IV has SkolemProblem directly.

### 43. Effective norm form equations (Schmidt)
- Source: W. M. Schmidt, "Norm form equations", Ann. of Math. 96 (1972), 526–551, DOI 10.2307/1970824 (finiteness iff non-degenerate; ineffective); Schlickewei's S-adic extension (1977).
- Conditional statement: an effective Subspace theorem would make solutions of non-degenerate norm form equations N(x₁α₁+…+x_nα_n) = m computable.
- Hypothesis used: effective Subspace.
- Discharged by: EffectiveSubspace (+ induction).
- Fidelity: MATCH VIA CHAIN.
- Now proved: solutions of non-degenerate norm form equations (and decomposable form equations, Evertse–Győry) are effectively computable.

### 44. Siegel's theorem via Subspace, now effective (Corvaja–Zannier)
- Source: P. Corvaja, U. Zannier, "A subspace theorem approach to integral points on curves", C. R. Math. Acad. Sci. Paris 334 (2002), 267–271, DOI 10.1016/S1631-073X(02)02240-9.
- Conditional statement: Siegel's theorem (finiteness of S-integral points on affine curves with ≥ 3 points at infinity) via Subspace, ineffective.
- Discharged by: EffectiveSubspace (their proof becomes effective) and directly EffectiveMordellSharp (Siegel part, all hyperbolic affine curves).
- Fidelity: MATCH.
- Now proved: effective Siegel (see entry 47 for the direct statement).

## 6. Effective Mordell, Siegel, Faltings, Shafarevich

### 45. Effective Mordell (Faltings' theorem with explicit height bound)
- Source: G. Faltings, "Endlichkeitssätze für abelsche Varietäten über Zahlkörpern", Invent. Math. 73 (1983), 349–366 (ineffective finiteness; classical, citation from standard knowledge, not re-fetched); "effective Mordell" is the explicit goal of Szpiro's seminar, Astérisque 183 (1990) ("à la recherche de «Mordell effectif»").
- Conditional statement (open problem): bound the heights of K-points on a genus ≥ 2 curve explicitly.
- Discharged by: EffectiveMordell / MordellPlaneCurves / EffectiveMordellSharp (direct).
- Fidelity: MATCH.
- Now proved: h(P) ≤ (15δd)^{2·10⁹d}(1+H+log|disc K|) + (15δd)^{4·10¹⁶d} for all K-points of a plane model of degree δ, coefficient height H, over any K of degree d; so C(K) is computable for every explicitly given curve.
- Notes: consequences include the effective determination of rational points on any given modular curve X_0(N), X_1(N), X_ns^+(N) of genus ≥ 2 (algorithmic; the uniform question across N is Part IV's SerreUniformity).

### 46. Uniform effective Mordell ⇒ abc (Moret-Bailly; Elkies converse)
- Source: L. Moret-Bailly, "Hauteurs et classes de Chern sur les surfaces arithmétiques", Astérisque 183 (1990), 37–58 (Numdam AST_1990__183__37_0). Preface of the volume: Bogomolov–Miyaoka-type inequality ⇒ strong effective Mordell ⇒ Szpiro ⇒ abc.
- Conditional statement: an effective Mordell bound for points of a fixed curve over varying number fields, linear in log|disc|, applied to a ramified cover of P¹, implies abc.
- Hypothesis used: "uniform effective Mordell" (height ≤ a(d)·log|disc K(P)| + b(d) on a fixed curve).
- Discharged by: EffectiveMordell (linear in log|disc K| with constant depending only on d and the curve's degree/height).
- Fidelity: MATCH VIA CHAIN for abc in the "weak" form (some fixed exponent); the full ε-form of abc is instead given by SharpMordellConjecture (γ,n) = (0,4) and by VojtaConjecture (entry 25). Overlaps Part I, not counted as a Part III headline.
- Now proved: abc (consistency chain; abc itself is announced in Part I).

### 47. Effective Siegel theorem for all hyperbolic affine curves
- Source: C. L. Siegel (1929) (classical, ineffective for genus ≥ 2 and for genus 1 beyond Baker-type cases); A. Levin, "Siegel's theorem and the Shafarevich conjecture", J. Théor. Nombres Bordeaux 24 (2012), 705–727, DOI 10.5802/jtnb.818, arXiv:1109.6070 (effective Siegel for genus 2 is "an open problem"); A. Surroca, "Sur l'effectivité du théorème de Siegel et la conjecture abc", J. Number Theory 124 (2007), 267–290, arXiv:math/0501285.
- Conditional statement: (Levin) effective Shafarevich for Jacobians of hyperelliptic curves of genus g ⇒ effective Siegel for hyperelliptic curves of genus g; (Surroca) a refined (uniform) effective Siegel ⇒ abc.
- Hypothesis used: effective Shafarevich for abelian varieties (Levin); —
- Discharged by: EffectiveMordellSharp.AllDegrees.Siegel directly (all affine curves with 2g+n > 2, all number fields, explicit). Levin's chain also via HeightConjecture (Faltings-height bound for Jacobians with good reduction outside S).
- Fidelity: MATCH (direct). Surroca's "refinement" direction: PARTIAL — the announcement's Siegel bound is linear in Σ_S log Nv/d with constant δ^{2^{420}}; whether this is the precise refinement Surroca needs was not checked.
- Now proved: every S-integral point P on an affine plane curve with 2g + n > 2 satisfies h(P) ≤ δ^{2^{420}}(H + Σ_{v∈S} log Nv/[K:Q] + logRoot K + (1+log[K:Q])^{2^{55}}). Integral points on all hyperbolic affine curves are computable.

### 48. Effective Faltings / Mordell–Lang for subvarieties of abelian varieties
- Source: G. Faltings, "Diophantine approximation on abelian varieties", Ann. of Math. 133 (1991), 549–576, DOI 10.2307/2944319 (ineffective; finiteness of X(K) off translates of abelian subvarieties).
- Conditional statement (open): effective version.
- Discharged by: EffectiveFaltings, EffectiveFaltingsCosets (direct).
- Fidelity: MATCH.
- Now proved: points of X(F) not on a coset P+H ⊂ X (H infinite) have height ≤ a(g)·(coefficient heights) + B(g,[F:Q])(1+log|disc F|), a computable ≤ ack 17; and the cosets are explicitly listable (Cosets version).

### 49. Generalised Fermat Ax^p + By^q = Cz^r and z^m = F(x,y): solutions computable (Darmon–Granville)
- Source: H. Darmon, A. Granville, "On the equations z^m = F(x,y) and Ax^p + By^q = Cz^r", Bull. London Math. Soc. 27 (1995), 513–543, DOI 10.1112/blms/27.6.513.
- Conditional statement: via Faltings (ineffective): for 1/p+1/q+1/r < 1 finitely many primitive solutions; for F with ≥ 3 simple roots and m ≥ max(2, 7−k), finitely many coprime solutions. Effectivity would follow from effective Mordell over the number fields produced by the descent (Chevalley–Weil).
- Hypothesis used: effective Mordell over number fields of bounded (computable) degree and discriminant.
- Discharged by: EffectiveMordell (all number fields, explicit in log|disc K|) + effective Chevalley–Weil.
- Fidelity: MATCH VIA CHAIN.
- Now proved: for each fixed hyperbolic signature (p,q,r) and fixed A,B,C, all primitive solutions are computable; same for z^m = F(x,y). (Finiteness over ALL signatures — Fermat–Catalan — needs abc: Part I.)

### 50. Effective Shafarevich conjecture for curves
- Source: Faltings (1983) proves finiteness ineffectively; effective special cases: R. de Jong, G. Rémond, "Conjecture de Shafarevitch effective pour les revêtements cycliques", Algebra Number Theory 5 (2011), 1133–1143 (cyclic prime-degree covers of P¹); R. von Känel, "An effective proof of the hyperelliptic Shafarevich conjecture", J. Théor. Nombres Bordeaux 26 (2014), 507–530, DOI 10.5802/jtnb.877, arXiv:1310.6727.
- Conditional statement (open in general): effective height bound for curves of genus g with good reduction outside S.
- Discharged by: EffectiveShafarevich (direct).
- Fidelity: MATCH.
- Now proved: every genus-g ≥ 2 curve over F with good reduction outside S has a plane model of degree ≤ 8g−8 and height ≤ ack(28, g+[F:Q]+5)(1 + Σ_S log Nv/[F:Q] + log|disc F|); all such curves are listable.

### 51. Effective Shafarevich for abelian varieties ⇒ effective Mordell (von Känel; Rémond)
- Source: R. von Känel, "Modularity and integral points on moduli schemes", arXiv:1310.7263 (states: effective Shafarevich conjecture for abelian varieties ⇒ effective Mordell for genus ≥ 2 over any number field); R. von Känel, A. Kret, "Integral points on Hilbert moduli schemes", arXiv:1904.03503 (attributes the implication to an explicit Kodaira construction of Rémond). Also R. von Känel, "Effective Shafarevich conjecture for abelian varieties of GL₂-type", Forum Math. Sigma (2021); L. Alpöge, "Modularity and effective Mordell I", arXiv:2109.07917.
- Conditional statement: effective Shafarevich (AV): h_F(A) ≤ c(K,S,g) explicit for A/K with good reduction outside S ⇒ effective Mordell.
- Hypothesis used: effective Shafarevich for abelian varieties (stable Faltings height form).
- Discharged by: HeightConjecture (StableHeightWith: h(A) ≤ (g/2+1/(n+1))·(Σ_S log Nv + log|disc K|)/[K:Q] + ack(28, g+n+[K:Q]+5)).
- Fidelity: MATCH (the hypothesis exactly; conclusion also announced directly — a consistency chain).
- Now proved: the effective Shafarevich conjecture for abelian varieties (all g, all K), and the implication's conclusion.

### 52. Effective Siegel for hyperelliptic curves from effective Shafarevich (Levin)
- Source: A. Levin, "Siegel's theorem and the Shafarevich conjecture", J. Théor. Nombres Bordeaux 24 (2012), 705–727, arXiv:1109.6070.
- Conditional statement: effective Shafarevich for Jacobians of hyperelliptic genus-g curves ⇒ effective Siegel for hyperelliptic curves of genus g; effective Shafarevich for abelian surfaces ⇒ effective Siegel for genus 2.
- Hypothesis used: effective Shafarevich for (Jacobian) abelian varieties.
- Discharged by: HeightConjecture.
- Fidelity: MATCH.
- Now proved: as stated (also direct from EffectiveMordellSharp, entry 47).

### 53. Shafarevich conjecture for smooth hypersurfaces (Javanpeykar–Loughran Conj. 1.4)
- Source: A. Javanpeykar, D. Loughran, "Complete intersections: moduli, Torelli, and good reduction", Math. Ann. 368 (2017), 1191–1225, arXiv:1505.02249.
- Conditional statement: (Conj. 1.4) finitely many smooth hypersurfaces (complete intersections) of given type over K with good reduction outside S, up to linear change; (Thm 1.5) Lang–Vojta ⇒ the conjecture for hypersurfaces/complete intersections of general type; proved unconditionally for Hodge level ≤ 1.
- Hypothesis used: Lang–Vojta for the moduli stack (integral points).
- Discharged by: ShafarevichVarieties (Hypersurfaces: Count + Szpiro, all degrees ≥ 3, all n — direct and effective); complete-intersection general-type case via BombieriLangConjecture.LangVojtaGenerated + JL Thm 1.5.
- Fidelity: MATCH (hypersurfaces direct, effective; complete intersections of general type MATCH VIA CHAIN).
- Now proved: Javanpeykar–Loughran's Shafarevich conjecture for smooth hypersurfaces of degree ≥ 3 in every dimension, effectively (count ≤ exp((2[K:Q])^{G(n+d)}·cond S)); and for complete intersections of general type.
- Notes: their follow-ups "The moduli of smooth hypersurfaces with level structure" (arXiv:1511.09291) and "Good reduction of Fano threefolds and sextic surfaces" (arXiv:1512.07189) contain further Lang–Vojta-conditional statements (not individually checked).

### 54. Shafarevich conjecture for canonically polarised varieties and minimal surfaces of general type
- Source: statement as in T. Krämer, M. Maculan, "Arithmetic finiteness of very irregular varieties", arXiv:2310.08485, and "The Shafarevich conjecture for varieties with globally generated cotangent", arXiv:2503.20570 (both prove special cases; note the equivalence with Lang–Vojta for the moduli stack); A. Javanpeykar, R. Sun, K. Zuo, "The Shafarevich conjecture revisited: finiteness of pointed families of polarized varieties", arXiv:2005.05933.
- Conditional statement (open): finitely many K-isomorphism classes of smooth projective canonically polarised varieties with fixed Hilbert polynomial and good reduction outside Σ.
- Discharged by: ShafarevichVarieties (Varieties: rigid = canonically polarised or minimal surfaces of general type: ≤ exp(κ·cond S) isomorphism classes; general type: ≤ exp(κ·cond S) birational classes) — direct. Also via LangVojtaGenerated applied to the moduli stacks (log general type, Viehweg–Zuo / Campana–Păun).
- Fidelity: MATCH (direct; check: announcement fixes ambient P^{N−1}, degree d generators — equivalent to fixing the Hilbert polynomial up to pluricanonical embedding of bounded degree, by boundedness (Matsusaka/Kollár); minor translation step).
- Now proved: Shafarevich conjecture for canonically polarised varieties, effectively; birational finiteness for general-type varieties with good reduction outside S.

## 7. Heights of abelian varieties (HeightConjecture) and sharp Mordell

### 55. Frey's height conjecture (h_F(E) ≪ log N_E), sharp slope, over number fields
- Source: H. Pasten, "Shimura curves and the abc conjecture", arXiv:1705.09251 (Conj. 1.3 "Height conjecture": h_F(E) ≪ log N_E for E/Q; attributed to Frey); M. R. Murty, H. Pasten, "Modular forms and effective Diophantine approximation", J. Number Theory 133 (2013) (journal unverified; partial results). Frey: "Links between elliptic curves and solutions of A−B=C", J. Indian Math. Soc. 51 (1987), 117–145.
- Conditional statement: open conjecture; it implies Szpiro (and abc via Frey–Hellegouarch curves).
- Discharged by: HeightConjecture (g=1).
- Fidelity: MATCH — stronger: slope 1/2 + ε (sharp, SlopeSharp), over every number field, uniform in [K:Q] via the explicit constant.
- Now proved: h_stable(E) ≤ (1/2 + ε)·(log N_E + log|disc K|)/[K:Q] + C(ε,[K:Q]) for all E/K; abelian-variety version with slope g/2.
- Notes: Szpiro/abc consequences are Part I; Hindry–Silverman's Lang height lower bound from Szpiro is Part I.

### 56. Uniform isogeny bounds in terms of the conductor (Gaudron–Rémond + height bound)
- Source: É. Gaudron, G. Rémond, "Théorème des périodes et degrés minimaux d'isogénies", Comment. Math. Helv. 89 (2014), 343–403, DOI 10.4171/CMH/322, arXiv:1105.1230 (isogeny degree bounded polynomially in max(1, h_F(A)) and [K:Q], g).
- Conditional statement: (unconditional theorem in terms of h_F) — combined with a conductor bound on h_F gives isogeny bounds in terms of the conductor.
- Hypothesis used: h_F(A) bounded by conductor (Frey-type height conjecture for abelian varieties).
- Discharged by: HeightConjecture.
- Fidelity: MATCH VIA CHAIN.
- Now proved: if A, A' are K-isogenous abelian varieties of dimension g with good reduction outside S, there is an isogeny of degree ≤ c(g,[K:Q])·(log N_S + log|disc K| + 1)^{κ(g)} (explicit).
- Notes: relevant to Serre-uniformity programmes (Part IV).

### 57. Sharp Mordell (Vojta's conjecture on M_{g,n}, conductor form, slope 1+ε)
- Source: P. Vojta's height inequality conjecture for algebraic points on curves (Vojta, Diophantine Approximations and Value Distribution Theory, LNM 1239, Springer 1987 — classical; not re-fetched); the "sharp" conductor form is the Elkies/Moret-Bailly shape (Astérisque 183).
- Conditional statement (open): heights of (curve, divisor, point) data bounded by (1+ε) × conductor + O(1).
- Discharged by: SharpMordellConjecture (direct).
- Fidelity: MATCH.
- Now proved: h(P) ≤ (1+ε)·cond(P) + C uniformly for [F:Q] ≤ r, explicit C = ack(19, s+5) (ExplicitInequalities).
- Notes: (γ,n) = (0,4) recovers abc with discriminant term (see Part I).

### 58. Szpiro's small points conjecture for cyclic covers (Javanpeykar–von Känel)
- Source: A. Javanpeykar, R. von Känel, "Szpiro's small points conjecture for cyclic covers", arXiv:1311.0043 (journal unverified).
- Conditional statement: they prove the first cases (cyclic prime-degree covers of P¹, incl. genus 2 and hyperelliptic); the general Szpiro small points conjecture (a curve of genus g with good reduction outside S has an algebraic point of height ≪ conductor) is open.
- Hypothesis used: —
- Discharged by: EffectiveShafarevich (plane model of height ≤ A·cond(S) gives points of height ≪ A·cond(S)); also ShafarevichVarieties-style.
- Fidelity: PARTIAL — the announcement gives a point of height linear in cond(S) with an Ackermann constant; Szpiro's conjecture asks for a specific (polynomial-in-g) constant in some formulations; the qualitative linear-in-conductor form is MATCH.
- Now proved: every genus-g curve with good reduction outside S has an algebraic point of height ≤ c(g,[K:Q])·cond(S) (c Ackermann-size).

## 8. Further Bombieri–Lang / Vojta classics

### 59. Uniform bound on quadratic points over all quadratic fields (Abramovich)
- Source: D. Abramovich, "Uniformity of rational points over all quadratic fields", arXiv:alg-geom/9411015 (CRAS note "Uniformité des points rationnels des courbes algébriques sur les extensions quadratiques et cubiques", 1995 — journal details unverified).
- Conditional statement: Lang's conjecture ⇒ the number of K-points on curves of genus g ≥ 2 is bounded uniformly over ALL quadratic (and cubic) fields K.
- Hypothesis used: weak Lang for varieties of general type (fibered powers of symmetric squares).
- Discharged by: UniformMordellCount(Sharp) directly (bound depends only on g + [K:Q]).
- Fidelity: MATCH.
- Now proved: #C(K) ≤ ack(11, g+2+5) for all quadratic K, ≤ ack(11, g+3+5) for cubic K.

### 60. Vojta's conjecture ⇒ Bombieri–Lang and Lang–Vojta (Vojta 1987)
- Source: P. Vojta, Diophantine Approximations and Value Distribution Theory, Lecture Notes in Math. 1239, Springer 1987 (classical; not re-fetched this session).
- Conditional statement: Vojta's main conjecture (with A ample and D normal crossings) ⇒ rational points of general-type varieties are not Zariski dense; integral points on log-general-type pairs are not Zariski dense.
- Hypothesis used: Vojta's main conjecture.
- Discharged by: VojtaConjecture (and BombieriLangConjecture directly).
- Fidelity: MATCH (both conclusions are also announced directly — consistency chain).
- Now proved: BL and Lang–Vojta (non-density forms).

## Near misses (NOT DISCHARGED or only partly)

- Mahler ‖(3/2)^n‖ from the announcement's EffectiveRidout file alone — NOT (EffectiveRidout requires α irrational of degree ≥ 2; Mahler applies Ridout with rational α and p-adic places). Rescued via EffectiveSubspace (entry 38).
- Number-field / p-adic Roth from EffectiveRoth alone — NOT (Q only). Rescued via EffectiveSubspace (entry 37).
- Granville–Stark (uniform abc ⇒ no Siegel zeros for imaginary quadratic L-functions; Invent. Math. 2000, citation from memory, unverified) via VojtaConjecture — NOT DISCHARGED by the Vojta file: the CM points live in Hilbert class fields of unbounded degree; the announcement's coefficient-1 discriminant term is only for degree ≤ r, and the all-degrees clause has error C·log(2[F:Q])^B·(1+logRoot F) (multiplicative in the discriminant term). Part I must decide via AbcInequalityFields.
- Hindry's conjectural Sha·Reg ≈ N^{1/2} / Lang's conjecture on Sha via Szpiro — needs BSD; NOT DISCHARGED (HeightConjecture supplies only the Szpiro half).
- Matsuzawa's conjecture ⇒ Dynamical Mordell–Lang for endomorphisms of P² — the extra conjecture is not in the announcement.
- Garcia-Fritz–Pasten (arXiv:2604.04850): long APs on elliptic curves bounded if ranks are uniformly bounded — uniform boundedness of ranks NOT in the announcement.
- Green–Griffiths–Lang (pseudo-hyperbolic ⇔ general type) and the Kobayashi/hyperbolicity side of Lang's conjectures — complex-analytic, NOT in the announcement; only Brody-hyperbolic ⇒ finite and general type ⇒ non-dense transfer (entry 24).
- Existence of a perfect cuboid — not decided (BL only gives non-density; entry 17).
- Büchi's undecidability consequence relies on Büchi's reduction (claimed completed by S. Y. Xiao, arXiv:2412.16740, under review) — the Büchi-problem part is discharged, the logic reduction is not audited.
- Szpiro's small points conjecture with polynomial-in-g constant — PARTIAL only (entry 58).
- Surroca's "refined Siegel ⇒ abc": whether the announcement's Siegel shape is the exact refinement needed is unchecked (entry 47).
- Uniform torsion / Serre uniformity / dynamical uniform boundedness — Part IV scope (TorsionConjecture etc.), not counted here.

