# The abc-core law for Diophantine decision

**Status: conditional on effective abc over Q (explicit computable constant C(ε)), except where a statement is marked unconditional. Theorem D(iii) additionally uses uniform abc over number fields (Vojta's form). Informal, not independently audited.** Results quoted from the literature are marked "quoted". Earlier packages of this repository are cited by name and commit. They are informal and unaudited.

> **Update (2026-12-08).** Open question 1, the inf-multiplicity case of Proposition B4, is answered in InfMultiplicityInertnessOfAffineHypersurfaces (`4447df6`), unconditionally. Let X̄ be smooth projective with q = 0 and D smooth irreducible ample. Every morphism X̄ ∖ D → curve with hyperbolic inf-orbifold base then comes from a base-point-free fibration X̄ → P¹ (Bogomolov–Sommese). Hence all smooth tame surfaces in A³ of degree ≤ 4 or Picard number 1, and all smooth tame hypersurfaces in A^N for N ≥ 4, are inert also in the inf-multiplicity sense. Separately, the bound d(Z) ≤ 8 used elsewhere in the abc series is corrected to d(Z) ≤ 10, since the nine-unknown theorem is over N. See ManinLawsAndAbcCorrectionsLedger.

This package upgrades SpecialCoreLawForDiophantineDecision (`46e6077`). That law reduces Diophantine decision to the log-special core under announced effective log Lang–Vojta. Here we ask what is left when the only input is abc. abc is a statement about one log general type curve, P¹ ∖ {0, 1, ∞}. Through Belyi maps it reaches every curve. The question is how far it reaches beyond curves.

## 0. The law in one paragraph

Under effective abc, every gain in decidability comes through a morphism to a curve whose *log orbifold base* is hyperbolic (Lemma 1, an orbifold form of Elkies' argument). Varieties that can be cut down by a tower of such morphisms to curves form a class 𝒜. Integral-point existence is decidable on every computable family inside 𝒜 (Theorem A). Everything outside 𝒜 is the **abc-core**, and abc gives no information there by any argument that applies it to values of rational functions. The abc-core strictly contains the special core of `46e6077`:
- **log-special varieties** are abc-inert (Campana; Theorem B(ii)). This covers the QS(4) cores Γ and Δ, the H_3 strata, sums of three cubes, and the witness surfaces for Diophantine definitions of Z in Q.
- **fibration-free varieties of log general type**, for instance smooth tame surfaces f(x, y, z) = 0 of degree ≥ 4, are abc-inert in the gcd sense (Theorem B(iii), unconditional). Lang–Vojta would decide them. abc does not.

So abc replaces Lang–Vojta exactly on the curve-fibred part. The sharp boundary is Theorem C: abc settles the rows of the special-core table whose open part lives on curves or on hyperbolically curve-fibred varieties, and no others.

## Results

| # | Statement | abc form | Status |
|---|---|---|---|
| Lemma 1 | A hyperbolic morphism φ over Q has finitely many values on X(Z), with a computable superset | abc_Q^eff | proved (Elkies' height estimates quoted) |
| Thm A | Integral-point existence is decidable on every computable family inside 𝒜. Undecidable families have infinitely many members with an abc-core of dim ≥ 2. On 𝒜, integral points are curve-like (finite ∪ A¹/Pell curves) | abc_Q^eff (finiteness: abc_Q) | proved |
| Thm B(i) | Curves: abc-inert ⟺ log-special. Genus-one curves are inert for rational points | none | proved, unconditional |
| Thm B(ii) | Log-special varieties (log CY, rationally connected, …) are abc-inert | none | proved from Campana's theorem (quoted) |
| Thm B(iii)–(iv) | π₁ = 1, constant units and q = 0 ⇒ gcd-inert. Every smooth surface in A³ transversal at infinity is gcd-inert, including the log general type ones (d ≥ 4) | none | proved, unconditional (Broughton quoted) |
| Prop B4 | Inf-multiplicity hyperbolic functions on such surfaces have degree ≤ 6(d − 2), so inertness is a finite check | none | proved, unconditional |
| Thm C | Row-by-row boundary on the special-core table: settled = curves and 𝒜; untouched = special and fibration-free log general type | abc_Q^eff | proved row by row; two rows open, one row sketch |
| Cor C2 | Closing loci of genus ≥ 2 in universal incidence calculi over Q are decidable (upgrades `46e6077` P1(c) from announced effective Mordell) | abc_Q^eff | proved |
| Cor C3 | Two-unknown equations over Z are decidable, so ν(Z) ≥ 3 | abc_Q^eff | folklore, written out |
| Thm D | Ineffective abc gives no algorithm (only ≤_T the optimal-constant sequence). Effective abc over Q handles Q-fibrations. The uniform number-field form handles Q̄-fibrations | as stated | proved |

## 1. Forms of abc

- **abc_Q (ineffective):** for every ε > 0 there is C(ε) with max(|a|, |b|, |c|) ≤ C(ε)·rad(abc)^{1+ε} for coprime integers a + b = c.
- **abc_Q^eff:** the same with ε ↦ C(ε) computable. This is the form used throughout unless stated otherwise.
- **abc_K^unif (Vojta's form):** for number fields K of degree ≤ d, h(a:b:c) ≤ (1+ε)(N^{(1)}_S(a,b,c) + log|D_K|/[K:Q]) + C(ε, d), with truncated counting function N^{(1)} and discriminant term.
- **Mason–Stothers** (unconditional): abc over C(t), and over F_q(t) for triples that are not all p-th powers. It is used once below, as an unconditional tool (Proposition B4).

## 2. Log orbifold bases of morphisms

Let X be a normal integral affine scheme of finite type over Z with geometrically integral generic fibre X_Q. Let φ: X_Q → B° be a dominant morphism over Q to a smooth geometrically integral curve B° with smooth completion B̄ of genus g, and assume φ has connected generic fibre (Stein factorise if not). For a closed point b ∈ B°, let m_b be the *inf-multiplicity* of φ^*(b): the minimum multiplicity of the components of the divisor φ^*(b) on X_Q, with m_b = ∞ if φ^{-1}(b) = ∅. The **log orbifold base** is

  Δ_φ = Σ_{b ∈ B̄ ∖ B°} b + Σ_{b ∈ B°} (1 − 1/m_b)·b,

and φ is **hyperbolic** if deg(K_B̄ + Δ_φ) = 2g − 2 + deg Δ_φ > 0. Missing values (m_b = ∞) count as punctures. Only finitely many b have m_b > 1, and they are computable from equations by primary decomposition of the critical fibres. If the multiplicity is defined instead as the gcd of the component multiplicities, we speak of the **gcd-base** Δ_φ^{gcd} ≤ Δ_φ.

Two facts are used repeatedly.

**(F1) Stein factorisation preserves hyperbolicity.** If φ = π ∘ φ' with π: B' → B finite, then the coefficient of K_{B'} + Δ_{φ'} − π^*(K_B̄ + Δ_φ) at b' ∈ π^{-1}(b) is e_{b'}/m_b − 1/m'_{b'} ≥ 0, because m_b = min_{b'} e_{b'} m'_{b'}. So hyperbolic downstairs implies hyperbolic upstairs. *Proof:* orbifold Riemann–Hurwitz, coefficient by coefficient. ∎

**(F2) Curves.** For a finite morphism ψ: C → B̄ of curves, with log structure on C given by a set of punctures, 2g_C − 2 + #punctures ≥ deg ψ · (2g_B − 2 + deg Δ_ψ). This is the same computation as (F1).

## 3. Lemma 1 (orbifold Elkies)

**Lemma 1.** Assume abc_Q^eff. Let φ: X_Q → B° be a hyperbolic morphism defined over Q. Then φ(X(Z)) is finite, and a finite set containing it is computable from equations for X and φ.

*Proof.* (a) *Integral model.* Replace X by a resolution X̃ → X, which is proper over Z[1/N] for a computable N. Points of X(Z) off the singular locus lift to X̃(Z[1/N]) by the valuative criterion. Points on the singular locus are treated recursively in Theorem A. Enlarge N so that φ extends to a morphism X̃_{Z[1/N]} → B̄°_{Z[1/N]} (an integral model of B°), every fibre component and every point of supp Δ_φ has good reduction, and the boundary B̄ ∖ B° is étale over Z[1/N]. For P ∈ X(Z), t = φ(P) ∈ B°(Z[1/N]). For b ∈ B° with local parameter u_b and a prime 𝔭 ∤ N of the field of definition of b at which t meets b, write φ^*u_b = w·∏_j f_j^{a_j} in the regular local ring at the reduction of P, with a_j ≥ m_b and w a unit. Then v_𝔭(u_b(t)) = Σ_j a_j v(f_j(P)) ≥ m_b. For b ∈ B̄ ∖ B°, integrality of t means that t never meets b modulo primes not dividing N.

(b) *Belyi and abc.* By Belyi's theorem there is β: B̄ → P¹ over Q, unramified outside {0, 1, ∞}, with supp Δ_φ ⊆ E := β^{-1}{0, 1, ∞}. Let n = deg β. By Riemann–Hurwitz, |E| = n + 2 − 2g. Put m_e = 1 for e ∈ E ∖ supp Δ_φ, m_e = m_b on supp Δ_φ, and 1/m_e = 0 at punctures. Write β(t) = a/c with coprime integers a, c and set b = c − a. As in Elkies' proof, a prime p ∤ N dividing abc contributes log p to log rad(abc), and by (a) it contributes at least m_e·log p to the counting function N_e(t) of the point e that t meets. Hence

  log rad(abc) ≤ Σ_{e ∈ E} (1/m_e)·N_e(t) + O(1) ≤ (n + 2 − 2g − deg Δ_φ)·h(t) + O(√h(t) + 1),

using N_e(t) ≤ h_e(t) + O(1) and h_e = h + O(√h + 1) on B̄. The constants are effective; for g ≥ 1 the √h term comes from the Néron–Tate comparison on the Jacobian. Also log max(|a|, |b|, |c|) = n·h(t) + O(√h(t) + 1). Then abc_Q^eff gives

  n·h(t) ≤ (1 + ε)(n + 2 − 2g − deg Δ_φ)·h(t) + O_ε(√h(t) + 1).

Put δ = 2g − 2 + deg Δ_φ > 0. With (1 + ε)(n − δ) ≤ n − δ/2, the inequality bounds h(t) by an explicit function of C(ε), N and the height of β. ∎

*Remarks.* (i) For B̄ = P¹ and Δ supported on three points with multiplicities (m₀, m₁, m_∞), β = id and the proof is two lines. With t = a/c, the m-fullness of a, c − a and c outside N gives rad(abc) ≤ N·|a|^{1/m₀}|c − a|^{1/m₁}|c|^{1/m_∞} ≤ N·M^{χ}, where M = max and χ = Σ 1/m < 1. abc then bounds M. (ii) Lemma 1 with Δ_φ = boundary only (no multiple fibres) is Elkies' theorem when B° = B̄ (Mordell), and effective Siegel for B° affine. Elkies 1991 proved the case of rational points on curves. Campana 2005 proved the orbifold case for rational points on orbifold curves (ineffective form). The integral-point and family form above, with explicit constants, is the version needed for decision problems. *Status: proved, with the standard height estimates of Elkies' paper quoted.*

## 4. Theorem A (abc-core reduction)

**Definition (the class 𝒜 and its certificates).** Define 𝒜 by induction on dimension. Every scheme of dimension ≤ 1 is in 𝒜. A scheme X of dimension k ≥ 2 is in 𝒜 if every irreducible component Y satisfies the following: the singular locus of Y and the exceptional locus of a resolution Ỹ → Y lie in 𝒜; there is a hyperbolic morphism φ_Y: Ỹ_Q → B° defined over Q; and every fibre of φ_Y over a point of B°(Q) lies in 𝒜. A **certificate** for X is the finite tree of explicit equations (components, resolutions, morphisms, multiplicity data) witnessing this, but containing only the fibres that the algorithm below actually visits.

**Theorem A.** Assume abc_Q^eff.
1. (Promise decidability.) For every computable family 𝒳 ⊆ 𝒜, the problem X(Z) ≠ ∅ is decidable, uniformly in a description of 𝒳. When X(Z) is finite, it is computable.
2. (Where undecidability must live.) If a computable family 𝒳 has undecidable integral-point existence, then infinitely many members of 𝒳 lie outside 𝒜. Every such member has an irreducible piece, of dimension ≥ 2, met by the recursion, that admits no hyperbolic morphism over Q. That piece is the member's **abc-core**.
3. (Curve-like integral points.) For X ∈ 𝒜, X(Z) is a finite set together with the integral points of finitely many curves of genus 0 with at most two points at infinity, which are A¹- or norm-torus (Pell) curves. The finiteness part needs only ineffective abc_Q plus Siegel's theorem. Computing the decomposition needs abc_Q^eff.

*Proof.* (1) Given X, search all candidate certificate nodes. Each node can be checked mechanically: that φ is a morphism (an ideal-membership check), the fibre multiplicities (by primary decomposition of the finitely many critical fibres), and that 2g − 2 + deg Δ > 0. The search terminates because X ∈ 𝒜. Apply Lemma 1 to get a computable finite T ⊇ φ(X(Z)). Recurse on the fibres over T, and on the singular and exceptional loci, all of smaller dimension and in 𝒜 by hypothesis. At dimension 1, integral points on affine curves over Z are computable under abc_Q^eff:
- genus 0: classical. With ≥ 3 points at infinity, unit equations (Baker). With ≤ 2, A¹ or a binary quadratic norm equation.
- genus 1: Baker–Coates, unconditional.
- genus ≥ 2: C(Z) ⊆ C̄(Q), and C̄(Q) is computable by Lemma 1 with φ = identity, which is Elkies' effective Mordell.

Components defined over a number field K ≠ Q contain their Z-points in the intersection with a Galois conjugate, which has smaller dimension.
(2) If only finitely many members were outside 𝒜, hard-code their answers and apply (1).
(3) Lemma 1 confines X(Z) to finitely many fibres at each level. At the bottom, a curve with infinitely many integral points has genus 0 and at most two points at infinity by Siegel's theorem. ∎

**Rational points.** The same recursion over Q, with leaves of genus 0 (Hasse–Minkowski) and genus ≥ 2 (Lemma 1), reduces rational-point existence on 𝒜_Q to the oracle **G1**: "does a genus-one curve over Q have a rational point?". Under abc the genus-one leaf is the *only* non-geometric residue.

## 5. Theorem B (abc-inertness)

Call X **abc-inert** if it admits no hyperbolic morphism over Q̄, and **gcd-inert** if it admits none whose gcd-base is hyperbolic. Inert pieces are exactly where the recursion of Theorem A stops. Lemma 1 gives nothing on them, and no argument that applies abc to the values of rational functions on X can bound X(Z): such an argument factors through a morphism to P¹ whose orbifold base is not hyperbolic.

**Theorem B.**
- **(i) Curves (unconditional).** A curve is abc-inert exactly when it is log-special. For integral points, these are genus 0 with ≤ 2 punctures. For rational points on complete curves, genus ≤ 1. *Proof:* (F2) with 2g_C − 2 + #punctures ≤ 0. ∎ In particular **genus-one curves are abc-inert for rational points**, with or without congruence conditions.
- **(ii) Special varieties (quoted input: Campana).** If (X̄, D) is special in Campana's sense, then X is abc-inert. *Proof:* Campana's theorem says that a special orbifold pair has no fibration onto an orbifold base of general type, with inf-multiplicities and boundary components counted with multiplicity ∞. By (F1), Stein factorisation reduces any hyperbolic φ to such a fibration. Our Δ_φ equals Campana's base: components of D are vertical with multiplicity ∞, and the fibres over B̄ ∖ B° lie in D. ∎ Log Calabi–Yau pairs (κ̄ = 0), rationally connected varieties and their log versions are special (Campana; quoted).
- **(iii) Fibration-free log general type (unconditional).** Let X be smooth affine over Q̄ and suppose (a) π₁(X(C)) is trivial, (b) O(X)^* = Q̄^*, and (c) X has a compactification X̄ with rational singularities and H¹(X̄, O) = 0. Then X is gcd-inert.

  *Proof.* Let φ: X → B° have hyperbolic gcd-base. If B̄ has genus ≥ 1, φ extends to X̄ → B̄, because rational maps from varieties with rational singularities to curves of positive genus extend. Then Alb(X̄) → Jac(B̄) is nonzero, contradicting (c). So B̄ = P¹. Two finite punctures would make a nonconstant unit, contradicting (b). So B° = A¹, Δ^{gcd} = ∞ + Σ(1 − 1/m_i)c_i, and Σ(1 − 1/m_i) > 1. Let C → P¹ be the Kummer cover given by the fibre product of y_i^{m_i} = t − c_i. It is ramified with index exactly m_i over c_i. Because each component of φ^*(c_i) has multiplicity divisible by m_i, the normalised pullback X' → X is étale in codimension 1, hence étale by Zariski–Nagata purity, hence trivial by (a). So φ lifts to X → C° := C ∖ (over ∞). Since χ(C°) = deg·χ^{orb} < 0, C° is hyperbolic. Genus ≥ 1 contradicts (c). Genus 0 with ≥ 3 punctures gives a nonconstant unit, contradicting (b). ∎

- **(iv) Example: tame surfaces in A³ (unconditional).** Let f ∈ Q[x, y, z] have degree d ≥ 1, let X = {f = 0} be smooth, and suppose the leading form defines a smooth plane curve (transversal at infinity). Then (a)–(c) hold:
  - (a) f is tame, so X is a bouquet of 2-spheres (Broughton 1988, quoted).
  - (b) The boundary D = X̄ ∩ H_∞ is an irreducible plane curve. A unit has divisor supported on D, hence equal to kD, and degree forces k = 0.
  - (c) X̄ is a smooth surface in P³.

  So **every smooth surface in A³ transversal at infinity is gcd-inert.** It is log general type exactly for d ≥ 4. d = 3 is log Calabi–Yau (special, so inert by (ii) as well), and d ≤ 2 is log Fano.

**Proposition B4 (inf-multiplicities: a finite check, unconditional).** In the situation of (iv), let g be a regular function on X such that g: X → A¹ has a hyperbolic inf-base, i.e. finite values c₁, …, c_k with inf-multiplicities m_i and Σ(1 − 1/m_i) > 1. Then the pole order e of g along D satisfies e ≤ 6(d − 2). In particular g is the restriction of a polynomial of degree ≤ 6(d − 2).

*Proof.* Restrict g to a general plane section Γ. This is a smooth curve of genus γ = (d − 1)(d − 2)/2 with d points at infinity. It meets each fibre component transversally, so every point of g|_Γ^{-1}(c_i) has multiplicity ≥ m_i. Riemann–Hurwitz for g|_Γ: Γ → P¹, of degree de, summed over c₁, …, c_k and ∞, gives

  de·Σ(1 − 1/m_i) + (de − d) ≤ 2de + 2γ − 2.

So de·(Σ(1 − 1/m_i) − 1) ≤ d² − 2d. The least positive value of Σ(1 − 1/m_i) − 1 is 1/6, attained at (2, 3). Hence e ≤ 6(d − 2). Sections of O(e) on a hypersurface are polynomials of degree ≤ e modulo f. ∎

This is the function-field analogue of abc (Riemann–Hurwitz on a curve section, the same inequality as Mason–Stothers). So for each X, inertness in the inf sense is a finite algebraic computation over polynomials of degree ≤ 6(d − 2). Whether it holds for every very general X is **open**. The unconditional function-field abc bounds the only fibrations that number-field abc could use.

## 6. Theorem C (the sharp boundary on the special-core table)

Each row of the 16-row instance table of `46e6077` falls into exactly one of three classes. **Settled**: the open part lives on curves or on 𝒜. **Untouched**: the open part lives on inert pieces. **Mixed**.

| Row of `46e6077` | Geometry of the open part | Under abc_Q^eff | Reason |
|---|---|---|---|
| QS(4) core Σ (`e27b48c`, `26959ff`) | curves of genus 2–5 | **settled** | Lemma 1 with φ = id (prior: `e27b48c`) |
| QS(4) core Γ (`4a4fa31`, `673fef7`) | genus-one quartic, rational points | **untouched** | B(i): genus one is inert; residue = the G1 oracle with congruences |
| QS(4) core Δ (`b35f180`, `f05dea0`) | log quartic del Pezzo, K + H_∞ ∼ 0 | **untouched** | B(ii): log CY is special |
| TwoUnknownEquationsAndMordellWeilRanks `b9311ad` | plane curves | **settled up to G1** | D₂(Q) ≡_T G1 now under abc_Q^eff instead of announced effective Mordell |
| BilinearThreeLeftUnknownsUnderAnnouncedHeights `f707483`, BLIN_3 `9507e84` | curve strata + log surfaces of κ̄ ∈ {0, 1} | **mixed: same residue as under heights** | curve strata of genus ≥ 2 settled. κ̄ = 1 non-special: the log Iitaka fibration (fibres C* or elliptic; Kawamata, quoted) has a hyperbolic orbifold base, so Lemma 1 confines points to finitely many fibres. Those fibres are norm tori (decidable) or genus-one curves (G1). Residue = special pieces of κ̄ ≤ 1 ⊕ G1 (sketch) |
| ThreeUnknownEquationsDecidableOutsideDegreeThree `82660e2` | tame surfaces in A³, d ≥ 4 | **untouched** (gcd sense) | B(iii)–(iv). Lang–Vojta decides them; abc does not |
| SpecialStrataOfThreeProductAndBilinearSystems `66bfeca`, ThreeProductSystemsStrata `636b5fd` | H_3 strata, log CY | **untouched** | B(ii) |
| OrbifoldFibrationsOfThreeProductSurfaces `867c055` | orbifold fibrations | **settled where hyperbolic** | Lemma 1 is the orbifold Mordell input. Where Baker already decides, abc adds nothing |
| EffectiveOrbifoldMordellAndNonSpecialSurfaces `7a1145e` | non-special surfaces | **mixed** | non-special and fibred over a hyperbolic orbifold curve: settled. Log GT without fibration: untouched |
| PointsOffSpecialSubvarietiesDecidable `57ba08d` | GT subvarieties of dim ≥ 2 | **mixed** | settled exactly on 𝒜 |
| FixedDiophantineFamiliesAndLogSpecialLoci `2c59123` | hardness locus | **upgraded** | Theorem A(2): hardness needs dim ≥ 2 abc-core components. The core is larger than the special core |
| IntegralPointsInManyUnknownsUnderAnnouncedLangVojta `176b977` | ν(Z) | **partly** | abc gives ν(Z) ≥ 3 only (curves); B(iv) blocks the fibration route to 4 |
| WhereHonestDefinitionsOfIntegersInTheRationalsCanLive `ac6cea9` | special witness surfaces | **untouched** | B(ii) |
| EssentialFibres `bffff41`, CurveLikeDiophantineSetsAreInP `a7a8b9c` | closure of integral points | **settled on 𝒜** | Theorem A(3): on 𝒜 the integral points are curve-like |
| EtaleDescentBarrier `88fc2c8` | special leaves under covers | **consistent** | Belyi maps are ramified and used downstairs. Specialness is cover-invariant, so the abc-core contains every special leaf |
| ProductSystemsBandUnderUniformBombieriLang `a4bb319` | band k ∈ [n+2, 2n] | **open** | the boundary has 2^n components, so units and hyperbolic morphisms may exist. Whether generic band instances lie in 𝒜 is not decided here |
| RationalDistanceProblemsAndCuboidsModuloRanks `441f39b` | r ≥ 3 centres, log GT surfaces | **open** | settled iff hyperbolically fibred, not checked |
| RationalPointsOnGeneralTypeVarietiesDimensionShift `d8add96` | Proposition R | **stays true** | unconditional, so under abc rational points on GT surfaces remain at least as hard as G1 |

**Corollary C1 (the two cores differ).** Under abc_Q^eff the abc-core strictly contains the log-special core. Tame smooth surfaces of degree ≥ 4 in A³ are log general type and gcd-inert. So the joint prediction "curves never carry undecidability of integral points" of `46e6077` (Corollary B2 there) holds under abc alone. Its higher-dimensional companion, "hereditarily log general type families are decidable", does not follow from abc by any fibration argument.

**Corollary C2 (closing loci; upgrades `46e6077` P1(c)).** In a universal incidence calculus over Q (ClosingAlgebraLawForRealisationSpaces `33720e7`), realisability of programs whose closing locus is a curve of geometric genus ≥ 2 is decidable under abc_Q^eff. Genus 0 is decidable unconditionally, and genus 1 is ≤_T G1.

**Corollary C3 (D_2 over Z, folklore made explicit).** One equation, or a system, in two unknowns over Z is decidable under abc_Q^eff. So ν(Z) ≥ 3, where ν(Z) is the least number of unknowns for which H10 over Z is undecidable. *Prior art:* the implication "effective Mordell ⇒ two-unknown equations decidable" is folklore. The route through Elkies is due to Elkies.

## 7. Theorem D (which form of abc does what)

- **(i) Ineffective abc_Q** gives finiteness in Lemma 1 and Theorem A(3), but no algorithm. The decision problems of Theorem A are Turing reducible to the sequence of optimal constants C_k = C(1/k), which is left-c.e. (approximable from below), so the problems are ≤_T 0′, as they already were. They are decidable as soon as k ↦ C_k has a computable upper bound, which is abc_Q^eff.
- **(ii) abc_Q^eff** handles morphisms defined over Q, as in Lemma 1. This is enough for every curve over Q, because Belyi maps can be chosen over Q, and for every Q-fibration.
- **(iii) Uniform abc over number fields** lets Lemma 1 use morphisms defined over a number field K, since φ(P) ∈ B(K) for P ∈ X(Z). So 𝒜 may be built from Q̄-fibrations, and the rational-point version extends to curves over number fields. By Vojta's 1998 analysis, the uniform form also controls algebraic points of bounded degree on curves, so it reaches some higher-dimensional varieties (symmetric powers of curves) that are not in 𝒜. We record this as the one known way past the boundary of Theorem C and do not pursue it here.

## 8. Open questions

1. **Inf-inertness.** Is every very general smooth surface of degree ≥ 4 in A³ inert for inf-multiplicities? Proposition B4 reduces each instance to a finite check.
2. **Band instances.** Do generic H_n band instances (k ∈ [n+2, 2n]) admit hyperbolic morphisms coming from the units supported on their 2^n boundary components?
3. **Beyond fibrations.** Is there any implication from abc to finiteness of integral points on a fibration-free log general type surface? Uniform abc over number fields applied to bounded-degree points of curves is the only candidate mechanism we know.
4. **Rational points on 𝒜_Q.** Is G1 the exact degree of rational-point existence on 𝒜_Q under abc_Q^eff (≥ holds via plane models of genus-one curves)?

## 9. Credits and prior art

Belyi (three-point maps over Q); Elkies 1991, "ABC implies Mordell" (the main mechanism); Campana 2004, 2005, 2011 (special varieties, orbifold bases, abc ⇒ orbifold Mordell for orbifold curves); Bombieri, Langevin, Granville, Moret-Bailly, van Frankenhuysen (abc consequences); Vojta 1998 ("A more general abc conjecture"); Mason and Stothers (abc over function fields); Baker, Baker–Coates, Siegel, Faltings; Broughton 1988 (topology of tame polynomials); Zariski–Nagata purity; Noether–Lefschetz. Repository packages cited by commit are earlier informal, unaudited work of this repository. The new content here is the orbifold base of a morphism as the exact interface between abc and decision problems (Lemma 1, Theorem A), the inertness criteria (Theorem B(iii)–(iv), Proposition B4) and the row-by-row boundary (Theorem C).
