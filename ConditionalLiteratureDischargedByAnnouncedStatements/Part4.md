# Part IV — torsion, Serre uniformity, Lang–Silverman, Zilber–Pink, Skolem/Positivity, BMY, sum–product, Fueter–Pólya

Status: DONE 12-07. 72 entries (~26 MATCH, ~31 MATCH VIA CHAIN, ~11 PARTIAL, 4 not-new/not-discharged) + 17 near misses.
Lane statements: TorsionConjecture, SerreUniformityQuestion, LangSilvermanConjecture, ZilberPinkConjecture, ZilberPinkHeights, SkolemProblem, SkolemPositivity, BogomolovMiyaokaYau, ErdosSzemeredi, FueterPolyaConjecture, FueterPolyaExplicit.
All Lean definitions read in [local file] Assumption of the round: every announced statement is true.
Search budget note: the shared WebSearch budget ran out partway through (after ~45 Part IV queries); later entries were verified by direct arXiv/abstract fetches or against the 2026 Skolem/Positivity survey's bibliography, and anything I could not check is marked "(citation unverified)".

## Headline (15 strongest MATCH entries)

1. Skolem's problem is decidable for every integer LRS, zero sets computable, explicit bound on zeros — Skolem 1934 problem / Bacik et al. 2026 survey — SkolemProblem (#38).
2. Positivity is decidable for simple LRS of every order (previously order ≤ 9) — Ouaknine–Worrell ICALP 2014 — SkolemProblem/SkolemPositivity (#49).
3. The subspace orbit problem (does Aⁿx enter a given subspace?) is decidable in every dimension — Chonev–Ouaknine–Worrell JACM 2016; Bacik–Varonka 2601.18349 — SkolemProblem (#43).
4. Zilber–Pink for all pure and mixed Shimura varieties, with effective bounds; via Gu–Huang it also holds for semiabelian varieties, which covers CIT and the Bombieri–Masser–Zannier torsion-anomalous conjecture — Pink 2005; Gu–Huang 2410.17755 — ZilberPinkConjecture (#24–#28).
5. Fully effective André–Oort for every Shimura variety, with no Siegel–Tatuzawa exception — Binyamini 1809.05302; Binyamini–Masser 2101.06412 — ZilberPinkHeights (#32).
6. Kirby–Zilber: ECF is exactly the elementary class of pseudo-exponential fields, which gives an axiomatisation of Th(B_exp) — APAL 2014, 1108.1075 — ZilberPinkConjecture via CIT (#30).
7. Strong uniform boundedness of prime-degree isogenies for non-CM elliptic curves over fields of degree d, with p ≤ c·d⁴ — Banwait–Derickx 2302.08350 question; Larson–Vaintrob's GRH result now unconditional — SerreUniformityQuestion (#12, #13).
8. Serre's uniformity question over Q in its weak form: every non-CM E/Q has surjective mod-p image for p > 2^2^161 — Serre 1972 — SerreUniformityQuestion (#8).
9. Uniform torsion conjecture for abelian varieties with an explicit bound in (g, [K:Q]), and the bound holds even over K·Q^CM, which contains K(μ_∞) and the totally real fields (uniform Ribet and Zarhin) — Merel 1996 for g = 1; Ribet 1981; Zarhin 1997 — TorsionConjecture (#1–#3).
10. Uniform Rasmussen–Tamagawa conjecture: there are no abelian varieties with constrained ℓ-power torsion once ℓ > bound(g, [K:Q]) (open even under GRH in the uniform form) — Rasmussen–Tamagawa 2008/2013 — TorsionConjecture (#4).
11. Lang's height lower-bound conjecture for elliptic curves and Silverman's abelian-variety version, uniform in [K:Q], plus Lang's regulator conjecture — LangSilvermanConjecture (#16–#18).
12. Erdős Problem #52 ($250) over Z, its many-fold version, and a negative answer to Solymosi's three-set question over Q — ErdősSzemerédi 1983; Chang 2006 — ErdosSzemeredi (#58–#60).
13. Full Fueter–Pólya conjecture: the Cantor polynomials are the only polynomial pairings N² → N — Fueter–Pólya 1923; Lew–Rosenberg 1978 — FueterPolyaConjecture (#65).
14. Friedman–Poonen question: there is a polynomial injection Q × Q → Q (x^n + 3y^n for large odd n), so Q^m injects into Q by polynomials for every m — Poonen, Acta Arith. 2010 — FueterPolyaConjecture (#66, #68).
15. Poonen's surjection question: no polynomial maps Z² onto N. Rawson had this conditionally on Vojta; also no polynomial bijections Z² → Z or Q² → Q — Rawson 2403.09440 — FueterPolyaConjecture (#70–#72).

## 0. What the announced statements actually say (exact Lean definitions)

- **TorsionConjecture** = `Torsion ∧ CMFieldProperties`. `Torsion`: for every number field K ⊂ Q̄ with [K:Q] ≤ d and every abelian variety A/K (group object over Spec K, proper, geometrically integral) of dimension ≤ g, two bounds hold. (i) #A(K)_tors ≤ bound(g,d) = (ack(6,g+9)·d)^{ack(6,g+9)}. (ii) The number of torsion points of A(Q̄) fixed by every σ ∈ Gal(Q̄/K) that fixes all "CM numbers" is ≤ bound(g,d). A CM number is an x for which there is a y with e(y) = conj(e(x)) for every embedding e. These form Q^CM, the maximal CM field. `CMFieldProperties` records that Q^CM contains all roots of unity and every totally real or CM number field, so Q^ab ⊂ Q^CM and Q^tr ⊂ Q^CM. The statement is **effective, explicit and uniform in (g, [K:Q])**. Because of (ii) it is much stronger than the classical torsion conjecture: it bounds torsion uniformly over K·Q^CM.
- **SerreUniformityQuestion** = `LargeImageAbove(2^2^2^20) ∧ StrongUniformity ∧ SerreUniformity ∧ SerreUniformityRatAbove(2^2^161)`. All parts concern a non-CM E over a number field F, where non-CM means End = Z after every complex embedding.
  - (a) If p > c·[F:Q]⁴ with c = 2^2^2^20, the image of ρ̄_{E,p} contains SL₂(F_p), and equals GL₂(F_p) when p ∤ disc F.
  - (b) If p > 2^2^2^(360d²+13), the image contains SL₂(F_p), and equals GL₂(F_p) when p ∤ disc F.
  - (c) If p > 2^2^(252500·2^d+8)·(2+log₂|disc F|)^120 and p ∤ disc F, the image is GL₂(F_p).
  - (d) Over Q, the image is GL₂(F_p) for p > 2^2^161.

  **These are uniform with explicit (astronomical) bounds. This is NOT the sharp "p > 37" form.**
- **LangSilvermanConjecture** = `LangSilverman ∧ OverGround ∧ HeightGap`. Set B = (2[K:Q])^{ack(32, dim A)}; the statements cover every abelian variety A/K and every projective embedding (canonical height ĥ).
  - `LangSilverman`: if End(A)·P is Zariski dense up to finite index, then B·ĥ(P) is ≥ 1 and bounds the stable Faltings height, the log-conductor Σ_{bad v} log Nv, and the semistable/Néron model data. In short, h_F(A) + log N_A ≤ B·ĥ(P).
  - `OverGround`: adds a version for generating sets of bounded height and the regulator form h(A) ≤ (Br)^r·Reg(P₁..P_r).
  - `HeightGap`: ĥ(P) ≥ 1/B for every non-torsion P, and #{P ∈ Γ : ĥ(P) ≤ T} ≤ B(√(BT)+1)^r for every subgroup Γ of rank ≤ r.

  **The bounds are effective, polynomial in [K:Q] for fixed g, and uniform.**
- **ZilberPinkConjecture** asserts ZP in the Habegger–Pila "optimal subvarieties" form, plus finiteness of maximal atypical components. It covers **all pure Shimura varieties and all mixed Shimura varieties**, encoded by Lie lattices, Hermitian domains and Γ-automorphic forms. Mixed data carry weights 0, 1, 2; the weight-2 directions enter through exponential characters, which gives torus fibres. The statement also gives **effective bounds**: the number of optimal subvarieties and the weight of forms cutting them out are ≤ ack(22, ·) in the pure case and ack(26, ·) in the mixed case. Everything is over C.
- **ZilberPinkHeights**: effective ZP in explicit projective models. Optimal subvarieties are cut out by integer polynomials of Ackermann-bounded size, and **zero-dimensional optimal points have algebraic coordinate ratios of explicitly bounded degree and height**. It also asserts the existence of models with bounded equations, and level-N versions.
- **SkolemProblem**:
  - Skolem is decidable for **all** integer LRS, with no simplicity assumption.
  - The zero set is computable (a finite set plus finitely many arithmetic progressions).
  - An explicit computable bound skolemExplicit(N,M) (tower type) bounds the first zero; past it the zero set is periodic with period skolemPeriod(N).
  - Positivity is decidable for **simple** LRS.
  - For simple LRS there is an explicit threshold signsExplicit (7-fold exponential): eventual non-negativity implies non-negativity from that index on, and non-negativity up to that index implies non-negativity everywhere.
- **SkolemPositivity**: Positivity and Ultimate Positivity are decidable when every residue-class "dominant part" is *tame*. Tame means one of: stable; oscillating; dominant count ≤ 5 or = 7; or dominant count 6 and **not critical**. Critical means the dominant part has the form ρ^m((Ax+C)(1−Re(l^m/z)) + B·Im(l^m/z)) with 0 < |B| < 7A. In addition, order ≤ 5 is fully decided, simple LRS are fully decided, and the sign threshold is computable. **General Positivity is NOT asserted. The excluded critical order-6 class is exactly the Ouaknine–Worrell class tied to Lagrange constants (see #57).**
- **BogomolovMiyaokaYau** is an arithmetic BMY (Parshin–Moret-Bailly–Vojta type) inequality. It applies to stable models over O_E of base changes of curves C/F with g ≥ 2 and [F:Q] ≤ d, with a computable A(g,d,ε). The main bounds are:
  - κ ≤ (2g−2+ε)·log|d_F| + (1+ε)·Σ_ℓ min(2g−2, 3ν_ℓ)·log Nℓ + A, where κ = ω² is computed through determinant degrees of pluricanonical lattices.
  - δ ≤ (4g+2+ε)·(log|d_F| + Σ_{bad ℓ} log Nℓ) + A, where δ is the node sum.

  It also includes refined τ-versions, Noether-type identities, and the existence of a stable curve over Z of genus ≥ 2. Note that it carries the ε and field-discriminant terms. These are the terms that avoid the Bost–Mestre–Moret-Bailly counterexample to the naive version.
- **ErdosSzemeredi**: works over number fields F with [F:Q] ≤ d.
  - Three-set form: take nonempty A, B, C ⊂ F (0 ∉ A, C) of size ≤ N, with N ≥ tower(9, 10⁹(n+1)²+d). Then |A+B| > |A||B|N^{−1/(n+1)} or |AC| > |A||C|N^{−1/(n+1)}.
  - Many-fold form: |A|^{h−1/(n+1)} ≤ c(h,d,n)·max(|hA|, |A^{(h)}|).

  **This is only for number fields of bounded degree, NOT for R or C.** The threshold grows with d. That is consistent with Bloom–Sawin–Schildkraut–Zhelezov (arXiv 2605.28781, May 2026), who disprove the sum-product conjecture over R using sets of algebraic integers in fields of degree ≍ log|A|.
- **FueterPolyaConjecture** has five parts.
  - (i) PairingUnique: every real polynomial f such that f|_{N²} is a bijection N² → N is one of the two Cantor polynomials.
  - (ii) NotOntoNat: no f ∈ Q[x,y] has f(Z²) = N.
  - (iii) NoIntPairing: no f ∈ Q[x,y] is a bijection Z² → Z.
  - (iv) NoRatPairing: no f ∈ Q[x,y] is a bijection Q² → Q.
  - (v) x^n + 3y^n is injective on Q² for every odd n > 24 + 2·termsConst.

  **FueterPolyaExplicit** gives injectivity for every odd n ≥ 2^2^2^2^2^2^421. This is explicit, but it does **not** cover Zagier's n = 7.

---

## A. Uniform torsion (TorsionConjecture)

### 1. Torsion conjecture for abelian varieties, explicit and uniform in (g, [K:Q])
- Source: the folklore conjecture, proved for g = 1 by L. Merel, "Bornes pour la torsion des courbes elliptiques sur les corps de nombres", Invent. Math. 124 (1996). It is stated as the uniform-boundedness conjecture in M. Orr, A. Skorobogatov, Yu. Zarhin, "On uniformity conjectures for abelian varieties and K3 surfaces", Amer. J. Math. 143 (2021), arXiv 1809.01440, verified. That paper also cites Rémond's implication Coleman ⇒ torsion bound. (Merel citation: standard, not re-checked online.)
- Conditional statement (as in source): there is η(g,d) such that #A(K)_tors ≤ η(g,d) for every abelian variety of dimension g over every number field of degree d.
- Hypothesis used: the conjecture itself.
- Discharged by: TorsionConjecture (`Torsion`, part (i)).
- Fidelity: MATCH. The announced form is stronger: it is explicit and effective.
- Now proved: #A(K)_tors ≤ (ack(6,g+9)·[K:Q])^{ack(6,g+9)}.
- Notes: all known partial results (Cadoret–Tamagawa p-primary uniformity in 1-parameter families, Silverberg's CM bounds, Clark–Xarles local bounds) are superseded in the uniform sense.

### 2. Uniform Ribet: torsion over K(μ_∞) is uniformly bounded
- Source: K. Ribet, "Torsion points on abelian varieties in cyclotomic extensions", appendix to N. Katz–S. Lang, "Finiteness theorems in geometric classfield theory", Enseign. Math. 27 (1981). Verified by search; the title wording varies slightly between "on" and "of".
- Conditional statement (as in source): unconditional finiteness of A(K(μ_∞))_tors. There was no uniform version.
- Hypothesis used: none (finiteness). The uniform version was open.
- Discharged by: TorsionConjecture `Torsion` (ii), using Q(μ_∞) ⊂ Q^CM (`CMFieldProperties`, first clause).
- Fidelity: MATCH. Every torsion point rational over K(μ_∞) is fixed by Gal(Q̄/K·Q^CM).
- Now proved: #A(K(μ_∞))_tors ≤ bound(g,[K:Q]). More generally #A(K·Q^ab)_tors ≤ bound(g,[K:Q]).
- Notes: for CM abelian varieties A(K^ab)_tors is infinite (Ruppert, arXiv math/9803169). This does not contradict the announcement, because K^ab ⊄ K·Q^CM in general: ring class fields are not CM. Check made: Q^ab ⊂ Q^CM, and the announcement's bound is for K·Q^ab, not K^ab.

### 3. Uniform Zarhin: torsion over K·(totally real field) is uniformly bounded
- Source: Yu. Zarhin, "Torsion of abelian varieties, Weil classes and cyclotomic extensions", arXiv alg-geom/9708007 (verified by search). It proves TORS(X(L)) finite for L totally real, for any X.
- Conditional statement: finiteness, unconditional, not uniform.
- Hypothesis used: none. The uniform version was open.
- Discharged by: TorsionConjecture (ii) with `CMFieldProperties` (totally real fields ⊂ Q^CM).
- Fidelity: MATCH (uniform strengthening).
- Now proved: #A(K·Q^tr·Q^ab)_tors ≤ bound(g,[K:Q]) for every A/K.

### 4. Uniform Rasmussen–Tamagawa conjecture
- Source: C. Rasmussen, A. Tamagawa, "A finiteness conjecture on abelian varieties with constrained prime power torsion", Math. Res. Lett. 15 (2008) (cited as [RT08, Conj. 1] in Ishii, arXiv 2510.14306, verified). The uniform form with C = C(g,[K:Q]) is stated in that literature. See also Rasmussen–Tamagawa, "Arithmetic of abelian varieties with constrained torsion", arXiv 1302.1477 (finiteness under GRH; verified).
- Conditional statement: 𝒜(K,g,ℓ) is the set of isomorphism classes of g-dimensional A/K with good reduction away from ℓ such that K(A[ℓ^∞])/K(μ_ℓ) is pro-ℓ. It is empty for ℓ > C(g,[K:Q]).
- Hypothesis used: open conjecture. The non-uniform finiteness is known under GRH (RT 2013).
- Discharged by: TorsionConjecture (ii) + a one-line chain. Gal(K(A[ℓ])/K(μ_ℓ)) is an ℓ-group acting on A[ℓ] ≅ F_ℓ^{2g}, so it fixes a nonzero vector. That gives an ℓ-torsion point rational over K(μ_ℓ) ⊂ K·Q^CM. Its ℓ multiples are ℓ distinct torsion points fixed by Gal(Q̄/K·Q^CM), so ℓ ≤ bound(g,[K:Q]).
- Fidelity: MATCH VIA CHAIN (standard fixed-point lemma for p-groups).
- Now proved: 𝒜(K,g,ℓ) = ∅ for every ℓ > (ack(6,g+9)·[K:Q])^{ack(6,g+9)}. This is effective and uniform.
- Notes: this supersedes Ishii's 2025 proof for abelian fivefolds over Q (arXiv 2510.14306), Ozeki's cases, and the GRH-conditional results. The pro-ℓ hypothesis alone suffices; unramifiedness is not needed for emptiness.

### 5. Morton–Silverman uniform boundedness for Lattès maps coming from abelian varieties
- Source: N. Fakhruddin, "Questions on self maps of algebraic varieties", J. Ramanujan Math. Soc. 18 (2003), arXiv math/0212208 (verified by search). He proved Morton–Silverman ⇒ torsion conjecture; the converse holds on the Lattès subfamily.
- Conditional statement: there is κ(D,N,d) bounding #PrePer(φ, P^N(K)) for every degree-d morphism φ over a field of degree D.
- Hypothesis used: Morton–Silverman (open).
- Discharged by: TorsionConjecture (i) applied over quadratic extensions. Preperiodic points of a Lattès map induced by [m] on A (or on A/±1) are images of torsion points, and a K-point of the quotient lifts to a point over an extension of degree ≤ 2.
- Fidelity: PARTIAL. This is only the Lattès sub-case of Morton–Silverman; general Morton–Silverman is NOT in the announcement.
- Now proved: #PrePer(φ, P^N(K)) ≤ 2·bound(g, 2[K:Q]) for every Lattès map φ induced from an endomorphism of a g-dimensional abelian variety over K.

### 6. Uniform bound on torsion degree / no small-degree torsion of large order (Merel-type) for abelian varieties
- Source: this is the dimension-g analogue of Merel's theorem: a point of prime order p on A has [K(P):K] ≥ p^{1/?}-type growth.
- Discharged by: TorsionConjecture (i). If P has order p and is defined over L with [L:Q] ≤ D, then p ≤ bound(g,D).
- Fidelity: MATCH (immediate).
- Now proved: every torsion point of order n on a g-dimensional abelian variety over Q̄ has degree [Q(P):Q] ≥ D whenever n > bound(g,D). Since bound(g,D) is polynomial in D for fixed g, the degree of definition of points of order n grows at least like n^{1/ack(6,g+9)}.

### 7. Banwait–Derickx corollary: uniform torsion over unramified extensions (now for every g)
- Source: B. Banwait, M. Derickx, "Towards strong uniformity for isogenies of prime degree", arXiv 2302.08350 (verified). Their corollary is uniform torsion over unramified extensions for elliptic curves.
- Discharged by: TorsionConjecture only for extensions of bounded degree. Unramified extensions of unbounded degree are NOT covered.
- Fidelity: PARTIAL. Torsion over the maximal unramified extension is not bounded by the announcement, except for the part inside K·Q^CM.
- Now proved: the bounded-degree case only.

---

## B. Serre's uniformity question (SerreUniformityQuestion)

### 8. Weak Serre uniformity over Q (exists a constant)
- Source: J.-P. Serre, "Propriétés galoisiennes des points d'ordre fini des courbes elliptiques", Invent. Math. 15 (1972), §4.3. Restated in D. Zywina, "Explicit open images for elliptic curves over Q", arXiv 2206.14959, Intro (verified, text read).
- Conditional statement: is there C such that ρ̄_{E,p} is surjective for every non-CM E/Q and every p > C?
- Discharged by: SerreUniformityQuestion `SerreUniformityRatAbove(2^2^161)`.
- Fidelity: MATCH (weak form). The sharp form p > 37 (Serre 1981), and Zywina's Conjecture 1.2 (p > 13 with four exceptions), are NOT given.
- Now proved: ρ̄_{E,p}(G_Q) = GL₂(F_p) for every non-CM E/Q and every prime p > 2^2^161. Effective.

### 9. Rational points on X_ns^+(p) for large p
- Source: classical reformulation, by Bilu–Parent–Rebolledo and D. Zywina, "On the possible images of the mod ℓ representations associated to elliptic curves over Q", arXiv 1508.07660 (title/author verified). For ℓ > 37 a non-surjective image lies in the normaliser of a non-split Cartan.
- Conditional statement: X_ns^+(p)(Q) consists of CM points for all large p ⇔ weak uniformity.
- Discharged by: SerreUniformityRatAbove + this reduction.
- Fidelity: MATCH VIA CHAIN.
- Now proved: for every prime p > 2^2^161, every non-cuspidal point of X_ns^+(p)(Q) is a CM point. The remaining open range is 37 < p ≤ 2^2^161.

### 10. Weak Serre uniformity over every number field, with polynomial dependence on the degree
- Source: the uniformity conjecture over number fields (constant C(K)), as stated in G. C. Ţurcaş, "On Serre's modularity conjecture and Fermat's equation over quadratic imaginary fields of class number one", J. Number Theory (2019), arXiv 1908.11690 (verified). There §5 states it with C = C(K) and notes it follows from abc over number fields.
- Discharged by: `LargeImageAbove`, `StrongUniformity`, `SerreUniformity`.
- Fidelity: MATCH. The announced constant depends only on [K:Q] (and disc K, through the p ∤ disc condition for full GL₂), which is stronger than C(K).
- Now proved: for non-CM E/K and p > 2^2^2^20·[K:Q]⁴, the image of ρ̄_{E,p} contains SL₂(F_p), and equals GL₂(F_p) if p ∤ disc K.

### 11. Uniform bound on the degree of p-torsion points over Q
- Source: Á. Lozano-Robledo, "On the field of definition of p-torsion points on elliptic curves over the rationals", Math. Ann. (2013), DOI 10.1007/s00208-013-0906-5 (verified by search). Its sharp lower bounds for large p use the image classification.
- Discharged by: #8.
- Fidelity: MATCH VIA CHAIN for p > 2^2^161. A surjective image acts transitively on nonzero vectors.
- Now proved: [Q(P):Q] = p² − 1 for every point P of order p on a non-CM E/Q with p > 2^2^161.

### 12. Strong uniform boundedness of prime-degree isogenies for non-CM elliptic curves
- Source: Banwait–Derickx, arXiv 2302.08350 (verified). They ask for a bound on p depending only on d = [k:Q] such that a non-CM E/k has no k-rational p-isogeny, and prove it under a signature condition.
- Hypothesis used: the open strong-uniformity question.
- Discharged by: `LargeImageAbove`. An image containing SL₂(F_p) is irreducible, so there is no p-isogeny.
- Fidelity: MATCH.
- Now proved: no non-CM elliptic curve over a number field of degree d has a rational isogeny of prime degree p > 2^2^2^20·d⁴. Effective, polynomial in d.

### 13. Larson–Vaintrob: Mazur's isogeny bound generalised to number fields (was under GRH)
- Source: E. Larson, D. Vaintrob, "Determinants of subquotients of Galois representations associated with abelian varieties", J. Inst. Math. Jussieu (2014), arXiv 1110.0255 (verified). Conditionally on GRH, they generalise Mazur's bound on rational isogenies of prime degree to number fields.
- Hypothesis used: GRH (for the isogeny corollary).
- Discharged by: SerreUniformityQuestion (#12) for non-CM curves. CM curves over fields containing the Hilbert class field have infinitely many isogeny primes, so the statement is about non-CM curves.
- Fidelity: MATCH (non-CM part), by a different route that does not use ERH.
- Now proved: for each K, the set of primes p such that some non-CM E/K has a K-rational p-isogeny is finite, and contained in [2, c·[K:Q]⁴].
- Notes: Part II's ERH also gives this via Larson–Vaintrob.

### 14. Uniform boundedness of the adelic index for non-CM E/Q
- Source: Zywina, "Possible indices for the Galois image of elliptic curves over Q", arXiv 1508.07663 (verified), Thm 1.3. As restated in Zywina 2206.14959 Intro: "Assuming Conjecture 1.2, the indices [GL₂(Ẑ):ρ_E(G_Q)] are uniformly bounded."
- Hypothesis used: Conjecture 1.2 (surjectivity for ℓ > 13 with four exceptions). This is a sharp form.
- Discharged by: SerreUniformityRatAbove gives only p > 2^2^161.
- Fidelity: PARTIAL. The proof of Thm 1.3 plausibly runs with any uniform constant C: the relevant levels are then supported on primes ≤ C, there are finitely many modular curves of genus ≥ 2 (handled by Faltings), and finitely many exceptional j. That would give a uniform but ineffective bound on the index. This adaptation is NOT checked here.
- Now proved (if the adaptation goes through): sup over non-CM E/Q of [GL₂(Ẑ):ρ_E(G_Q)] is finite. The explicit set of 38 values (or 48, per 2206.14959 Conj. 1.5), with maximum 2736, remains conditional on the sharp conjecture.

### 15. Classification of images / Serre's constants
- Sources: Zywina 2206.14959 (complete classification of ρ_E(G_Q) ∩ SL₂(Ẑ) and of the indices, up to uniformity and rational points on finitely many genus ≥ 2 modular curves; verified). H. Daniels, E. González-Jiménez, "Serre's constant of elliptic curves over the rationals", arXiv 1812.04133 (verified). The latter determines the Serre constants that occur infinitely often, assuming uniformity.
- Hypothesis used: uniformity with the sharp bound (ℓ > 37, or Serre's "C_E < 41").
- Discharged by: SerreUniformityRatAbove (2^2^161 only).
- Fidelity: PARTIAL. The primes 37 < p ≤ 2^2^161 stay open, so these classifications remain conditional.
- Notes: González-Jiménez–Lozano-Robledo's list of 63 mod-p images, "complete if Serre's uniformity has a positive answer", is in the same position: PARTIAL (citation unverified, seen only in a secondary snippet).

---

## C. Lang–Silverman height lower bounds (LangSilvermanConjecture)

### 16. Lang's height conjecture for elliptic curves over number fields
- Source: S. Lang's conjecture, in the form ĥ(P) ≥ C·log|N Δ_{E/K}| for minimal models. It is stated as in K. Stange, "Integral points on elliptic curves and explicit valuations of division polynomials", Canad. J. Math. (2015), DOI 10.4153/CJM-2015-005-0, arXiv 1108.3051 (verified), with references to Lang 1978 and Silverman AEC Conj. VIII.9.9.
- Hypothesis used: ĥ(P) ≥ c(K)·max(1, log N(Δ_min), h(j)) for non-torsion P.
- Discharged by: LangSilvermanConjecture (`LangSilverman`, `HeightGap`) for g = 1.
- Chain: "Generates {P}" holds for non-torsion P on an elliptic curve. `Below` bounds the stable Faltings height and log N_E by B·ĥ(P). By the standard comparison 12[K:Q]·h_F(E) = log N(Δ_min) − Σ_{v|∞} log(|Δ(τ_v)|·(Im τ_v)^6), whose archimedean term is ≥ −O([K:Q]), together with h(j) ≪ h_F + log(2+h_F), one gets the minimal-discriminant and j-height forms. Changing the projective embedding only rescales ĥ by a positive constant, and B is uniform over embeddings.
- Fidelity: MATCH VIA CHAIN.
- Now proved: ĥ(P) ≥ c(d)·max(1, log N_{K/Q}(Δ_min), h(j_E)) for all non-torsion P ∈ E(K), [K:Q] ≤ d, where c(d)^{-1} = O((2d)^{ack(32,1)}). Effective.

### 17. Lang–Silverman conjecture for abelian varieties
- Source: J. Silverman's generalisation of Lang's conjecture to abelian varieties: ĥ(P) ≥ c(g,d)·max(1, h_F(A)) for P with Zariski-dense End(A)·P. (Silverman, "Lower bounds for height functions", Duke Math. J. 51 (1984): citation unverified, budget exhausted.)
- Discharged by: `LangSilverman`.
- Fidelity: MATCH. The Lean "Generates {P}" is exactly the End-module density hypothesis, and the Faltings height bound is part of `Below`.
- Now proved: h_F(A) + log N_A ≤ (2[K:Q])^{ack(32,g)}·ĥ_L(P) for every abelian variety A/K of dimension g and every P with Zariski-dense End(A)·P.

### 18. Lang's regulator conjecture (lower bound for the Mordell–Weil regulator)
- Source: S. Lang, "Conjectured diophantine estimates on elliptic curves", in Arithmetic and Geometry I (Progr. Math. 35, 1983) (citation unverified).
- Hypothesis used: Reg(E/K) ≥ c·h(E)^r for linearly independent points.
- Discharged by: `OverGround` third clause: h(A) ≤ (Br)^r·Reg(P₁..P_r) for Zariski-generating independent points.
- Fidelity: MATCH for the lower bound in the form Reg ≥ h(A)/(Br)^r. Lang's companion upper-bound conjectures (for example on generator heights) are NOT given.
- Now proved: Reg(P₁,…,P_r) ≥ max(1, h_F(A))·(Br)^{−r}.

### 19. Uniform bounds on points of small height in Mordell–Weil groups (the HeightGap counting bound)
- Source: this is the standard consequence of a Lang lower bound plus the lattice geometry of (E(K)⊗R, ĥ), used by Hindry–Silverman 1988 and by David–Philippon/Rémond.
- Discharged by: `HeightGap`.
- Fidelity: MATCH (direct).
- Now proved: #{P ∈ Γ : ĥ(P) ≤ T} ≤ B(√(BT)+1)^{rank Γ}, uniformly in A and K for fixed g and [K:Q].

### 20. Everest–Ingram–Mahé–Stevens: uniform primality conjecture for EDS from isogeny images
- Source: G. Everest, P. Ingram, V. Mahé, S. Stevens, "The uniform primality conjecture for elliptic curves", Acta Arith. 134 (2008), DOI 10.4064/aa134-2-7, arXiv 0712.2696 (verified).
- Conditional statement: over Q, an elliptic divisibility sequence generated by a point in the image of a non-trivial rational isogeny has a number of prime terms bounded independently of the curve, the point and the isogeny degree.
- Hypothesis used: Lang's conjecture over Q.
- Discharged by: #16 (K = Q).
- Fidelity: MATCH VIA CHAIN.
- Now proved: that uniform bound, unconditionally.

### 21. Stange: an absolute bound on large integral multiples
- Source: Stange, arXiv 1108.3051 / Canad. J. Math. 2015 (verified).
- Conditional statement: there is an absolute C such that a non-torsion point on a minimal E/Q has at most one integral multiple nP with n > C. Corollary: ĥ(P)/h(E) is bounded for integer points with two large integral multiples (Hall–Lang type).
- Hypothesis used: Lang's lower bound on heights of non-torsion points.
- Discharged by: #16.
- Fidelity: MATCH VIA CHAIN.
- Now proved: both statements, with C effective (from B = 2^{ack(32,1)}).

### 22. Hindry–Silverman: uniform counts of integral multiples / integral points
- Source: M. Hindry, J. Silverman, "The canonical height and integral points on elliptic curves", Invent. Math. 93 (1988) 419–450 (verified). They prove Lang's conjecture when the Szpiro ratio is bounded, and deduce uniform bounds on integral points among multiples. See also J. Silverman, "A quantitative version of Siegel's theorem: integral points on elliptic curves and Catalan curves", J. reine angew. Math. 378 (1987) 60–100 (verified bibliographically): #S-integral points ≤ C^{1+r+s}, with C depending on K and on the Szpiro ratio through the height lower bound.
- Hypothesis used: Szpiro or abc, used only to get Lang's lower bound.
- Discharged by: #16 directly. Szpiro is also in Part I's announcement.
- Fidelity: MATCH VIA CHAIN. Exactly how C depends on the Lang constant should be checked in Silverman 1987: the statement there was not read.
- Now proved: #{S-integral points on a quasi-minimal model of E/K} ≤ C(K)^{1+rank E(K)+#S}, with C(K) depending only on [K:Q] (via B) (subject to the check above).

### 23. Uniform Mordell bound c^{1+r} via Lang–Silverman (David–Philippon / Rémond route)
- Source: G. Rémond, "Décompte dans une conjecture de Lang", Invent. Math. 142 (2000) (citation unverified), with David–Philippon. Lang–Silverman implies #C(K) ≤ c(g,[K:Q])^{1+rank}.
- Discharged by: #17.
- Fidelity: MATCH VIA CHAIN. This is SUPERSEDED: Dimitrov–Gao–Habegger and Kühne proved it unconditionally in 2021 (citation from memory).
- Now proved: the c(g,d)^{1+r} bound, now with c effective in terms of B. Effectivity of c is new compared with DGH, whose constants are effective too (not checked).

---

## D. Zilber–Pink and unlikely intersections (ZilberPinkConjecture, ZilberPinkHeights)

### 24. Zilber–Pink for pure Shimura varieties (optimal-subvariety form), effective
- Source: R. Pink, "A combination of the conjectures of Mordell–Lang and André–Oort", in Geometric Methods in Algebra and Number Theory, Progr. Math. 235 (2005) (verified bibliographically). Habegger–Pila, "O-minimality and certain atypical intersections", arXiv 1409.0771 (verified) gives the optimal-subvariety formulation. The Ann. Sci. ENS 2016 venue is per secondary citation and was not confirmed.
- Discharged by: ZilberPinkConjecture `PureShimura.ZilberPink` + `PureShimuraBounds.EffectiveBound`.
- Fidelity: MATCH. The Lean encoding uses Hermitian symmetric domains from Lie lattices and Γ-automorphic forms, with closed sets defined as zero loci of forms (algebraic by Baily–Borel).
- Now proved: ZP for every pure Shimura variety. The number of optimal subvarieties of V and the weights of the forms cutting them out are ≤ ack(22, δ+s+1).

### 25. Pink's conjecture for mixed Shimura varieties
- Source: Pink 2005 (as above).
- Discharged by: `MixedShimura.ZilberPink` + `MixedShimuraBounds.EffectiveBound`.
- Fidelity: MATCH. The mixed datum has weights 0, 1, 2, with weight-2 directions quotiented by exponential characters, so torus-type fibres are covered.
- Now proved: Pink's conjecture, effectively (ack(26, ·)).

### 26. Zilber–Pink for semiabelian varieties
- Source: K. Gu, C. Huang, "On special subvarieties of the universal semi-abelian scheme and Zilber–Pink conjectures", arXiv 2410.17755 (verified). They prove that ZP for mixed Shimura varieties implies ZP for semiabelian varieties, correcting an unpublished argument of Pink.
- Discharged by: #25 + Gu–Huang.
- Fidelity: MATCH VIA CHAIN.
- Now proved: ZP for all semiabelian varieties over C, including abelian varieties and algebraic tori. Effectivity is not transported automatically.
- Notes: Bertrand's counterexample concerns Pink's *relative semiabelian* formulation. Gu–Huang's corrected statement is what follows.

### 27. Zilber's Conjecture on Intersections with Tori (CIT)
- Source: B. Zilber, "Exponential sums equations and the Schanuel conjecture", J. London Math. Soc. 65 (2002) (citation from the Aslanyan survey's bibliography; not separately checked).
- Discharged by: #26 (tori are semiabelian).
- Fidelity: MATCH VIA CHAIN.
- Now proved: CIT in all dimensions.

### 28. Bombieri–Masser–Zannier torsion-anomalous conjecture (TAC) and torsion finiteness in tori
- Source: Bombieri–Masser–Zannier, "Anomalous subvarieties—structure theorems and applications", IMRN 2007 (bibliographic record not retrieved; content as restated in S. Checcoli, F. Veneziano, E. Viada, "On torsion anomalous intersections", arXiv 1204.1435, verified).
- Conditional statement: an irreducible V ⊂ G_m^n (or an abelian variety) has only finitely many maximal V-torsion anomalous subvarieties.
- Discharged by: #26.
- Fidelity: MATCH VIA CHAIN. TAC is the ZP statement with special = torsion cosets.
- Now proved: TAC for tori and abelian varieties, in all dimensions and codimensions. This supersedes the codimension-2 and CM-product cases.

### 29. Pink ⇒ uniform Mordell–Lang for curves (Stoll §2)
- Source: M. Stoll, "Uniform bounds for the number of rational points on hyperelliptic curves of small Mordell–Weil rank", arXiv 1307.1773 (verified; §2 "Zilber–Pink implies uniform Mordell–Lang for curves", from Pink's Conj. 6.1 for families of abelian varieties).
- Discharged by: #25 (families of abelian varieties are Kuga-type mixed Shimura).
- Fidelity: MATCH VIA CHAIN. SUPERSEDED by the unconditional uniform Mordell–Lang (Gao–Ge–Kühne; citation from memory).

### 30. Kirby–Zilber: exponentially closed fields
- Source: J. Kirby, B. Zilber, "Exponentially closed fields and the conjecture on intersections with tori", Ann. Pure Appl. Logic 165 (2014) 1680–1706, arXiv 1108.1075 (verified).
- Conditional statement: ECF (axiomatised in the paper) is exactly the elementary class of Zilber's pseudo-exponential fields **iff CIT holds**. So under CIT, the first-order theory of B_exp is axiomatised by ECF and is superstable over arithmetic.
- Hypothesis used: CIT.
- Discharged by: #27.
- Fidelity: MATCH VIA CHAIN (the iff's "if" direction).
- Now proved: Th(B_exp) = the theory axiomatised by ECF.
- Notes: whether C_exp ≅ B_exp still needs Schanuel and strong exponential closure. NOT DISCHARGED (near misses).

### 31. Large Galois Orbits conclusions (Habegger–Pila, Daw–Ren)
- Sources: Habegger–Pila arXiv 1409.0771 (ZP for curves in Y(1)^n and abelian varieties conditional on LGO); C. Daw, J. Ren, "Applications of the hyperbolic Ax–Schanuel conjecture", Compositio Math. 154 (2018) 1843–1888 (verified), which reduces ZP for Shimura varieties to LGO plus point counting.
- Discharged by: #24 gives the *conclusions* directly. LGO itself is a Galois-orbit lower bound and is NOT implied.
- Fidelity: MATCH (conclusions).
- Now proved: all ZP-for-curves statements these papers derive from LGO.

### 32. Effective André–Oort for every Shimura variety
- Source: G. Binyamini, "Some effective estimates for André–Oort in Y(1)^n", J. reine angew. Math. (2019), arXiv 1809.05302 (verified). It is effective except for one possible Siegel–Tatuzawa exceptional field. G. Binyamini, D. Masser, arXiv 2101.06412 (verified) treats curves in Hilbert modular varieties under conditions. There was no fully effective AO in general.
- Discharged by: ZilberPinkHeights (`OptimalHeights`, `Heights`). A special point of V that is not contained in a positive-dimensional special subvariety of V is a zero-dimensional optimal subvariety. Its coordinate ratios in the explicit model are algebraic with size ≤ ackermannBound^[12](b+s).
- Fidelity: MATCH (Ackermann-effective).
- Now proved: for every subvariety V of a Shimura variety given by bounded data, the isolated CM points of V are effectively computable. The maximal special subvarieties of V are effectively bounded in number and degree. This removes the Siegel–Tatuzawa exception in Binyamini's Y(1)^n theorem.

### 33. Habegger–Jones–Masser: "six unlikely intersection problems in search of effectivity"
- Source: P. Habegger, G. Jones, D. Masser, Math. Proc. Cambridge Philos. Soc. 162 (2017) 447–477, arXiv 1509.06573 (verified).
- Conditional statement: in the Legendre family E_t they pair four properties (torsion, CM, etc.). Some of the six problems are solved only ineffectively.
- Discharged by: ZilberPinkHeights for the universal (Legendre) elliptic curve over Y(2), a Kuga-type mixed Shimura variety. The points t are zero-dimensional optimal points, so they have explicitly bounded height.
- Fidelity: MATCH VIA CHAIN (effective in the Ackermann sense; "list all t" becomes a finite search in principle).
- Now proved: effective versions of all six problems.

### 34. Masser–Zannier relative Manin–Mumford, effective
- Source: D. Masser, U. Zannier (simultaneous torsion in the Legendre family, Amer. J. Math. 2010; citation from memory). The effective version is treated in HJM (#33).
- Discharged by: ZilberPinkHeights (mixed Kuga case).
- Fidelity: MATCH VIA CHAIN.
- Now proved: an effective list of t with P_t and Q_t simultaneously torsion, for any fixed pair of sections.

### 35. Effective bounds for maximal special subvarieties (degree)
- Source: Binyamini 1809.05302 and Binyamini–Daw arXiv 2105.12760 ("effective bounds for weakly optimal subvarieties"; verified only by search snippet).
- Discharged by: `EffectiveBound` / `Heights`.
- Fidelity: MATCH. These are superseded and extended to all mixed Shimura varieties.

### 36. Conditional model theory around the modular j-function
- Sources: V. Aslanyan, "The Existential Closedness and Zilber–Pink conjectures" (survey), Model Theory 3 (2024), arXiv 2403.09304 (verified, text read). S. Eterović, arXiv 2209.12192 (verified by search snippet): MSC + MZP + MEC ⇒ SMEC. Survey §2: SEC ⇔ EC given SC + CIT ([Ete22, KZ14]); MZP + MSC ⇒ uniform MSC.
- Discharged by: the MZP / CIT halves are discharged (#24, #27). The Schanuel-type halves (SC, MSC, MSCD) are NOT in the announcement.
- Fidelity: PARTIAL. Each result still needs (modular) Schanuel.
- Now proved: nothing new unconditionally. Each implication loses one hypothesis.

### 37. ZP ⇒ Mordell–Lang and Manin–Mumford for semiabelian varieties
- Source: Pink 2005; the Zilber–Pink Wikipedia entry (secondary).
- Discharged by: #26.
- Fidelity: MATCH VIA CHAIN. These are already theorems (Faltings, Vojta, McQuillan, Raynaud). Recorded only for completeness; not new.

---

## E. Skolem, Positivity and decision problems for linear recurrences (SkolemProblem, SkolemPositivity)

Main source for this section: P. Bacik, T. Karimov, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser, J. Worrell, "A Survey of the Skolem and Positivity Problems for Linear Recurrence Sequences" (2026). PDF at people.mpi-sws.org/~joel/publications/skolem_and_positivity_survey26.pdf, read in full. Local copy: [local file]

### 38. The Skolem problem (all integer LRS)
- Source: T. Skolem 1934. The survey's Problem 1 and Theorem 25 say decidability is known only at order ≤ 4 (Mignotte–Shorey–Tijdeman, J. reine angew. Math. 349 (1984); Vereshchagin; P. Bacik, "Completing the picture for the Skolem problem on order-4 linear recurrence sequences", TheoretiCS 4 (2025)).
- Discharged by: SkolemProblem `SkolemDecidable`, `SkolemZeroSet`, `skolemBound_explicit`, `computable_skolemExplicit`.
- Fidelity: MATCH. This is the problem itself, for every order and including degenerate and non-simple LRS.
- Now proved: Skolem is decidable. The zero set of any integer LRS is computable. Any zero satisfies k ≤ skolemExplicit(N,M) (tower type in N, polynomial in M for fixed N).

### 39. Conditional decidability results become unconditional (simple LRS)
- Sources: Y. Bilu, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser, J. Worrell, "Skolem meets Schanuel", MFCS 2022, LIPIcs 241, 62:1–62:15. Decidable for simple LRS under the exponential local-global principle plus weak p-adic Schanuel.
- Also: R. Lipton, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser, J. Worrell, "On the Skolem problem and the Skolem conjecture", LICS 2022. Order ≤ 5 under ELGP; orders 6 and 7 per the survey's [95]. Both verified via the survey bibliography.
- Discharged by: #38 gives the conclusions. The hypotheses (ELGP, p-adic Schanuel) are NOT implied.
- Fidelity: MATCH (conclusions only).
- Notes: the "skolem" tool's certificates stay unconditionally correct. Its termination is now guaranteed only in the sense that some algorithm exists. The announcement does not say the leapfrogging algorithm terminates.

### 40. Bi-Skolem problem (two-sided LRBS)
- Source: survey §6.1, Problem 6. It reduces to Skolem by splitting into n ≥ 0 and n ≤ 0; decidability was previously known only under ELGP for simple LRBS (Prop. 29).
- Discharged by: #38.
- Fidelity: MATCH VIA CHAIN.
- Now proved: Bi-Skolem is decidable for all rational LRBS.

### 41. Simultaneous Skolem problem
- Source: survey Problem 37 / Theorem 38, previously conditional on p-adic Schanuel. Also Bacik–Varonka (#43).
- Chain: u_n = v_n = 0 ⇔ u_n² + v_n² = 0, and u² + v² is an integer LRS (closure under products and sums, survey Prop. 18).
- Fidelity: MATCH VIA CHAIN.
- Now proved: Simultaneous Skolem is decidable for any finite family of LRS, with computable common-zero sets.

### 42. Skolem for algebraic LRS (over number fields)
- Source: survey §3.5 ("Algebraic LRS"); Bacik 2025 (order 4 for algebraic LRS).
- Chain: write u_n = Σ_i u_n^{(i)} ω_i in an integral basis. Each u^{(i)} is a rational LRS (via the companion matrix over Q), and u_n = 0 ⇔ Σ_i (u_n^{(i)})² = 0, which is an LRS. Scale to Z.
- Fidelity: MATCH VIA CHAIN.
- Now proved: Skolem is decidable over Q̄.

### 43. Subspace Orbit Problem (target subspace of any dimension)
- Sources: V. Chonev, J. Ouaknine, J. Worrell, "On the complexity of the orbit problem", J. ACM 63(3) (2016): decidable for target dimension ≤ 3. P. Bacik, A. Varonka, "On the subspace orbit problem and the simultaneous Skolem problem", arXiv 2601.18349, LICS 2026 (verified): decidable for logarithmic target dimension; linear dimension is Skolem-hard; "4-dimensional target in Q^5 open".
- Chain: Aⁿx ∈ V ⇔ ℓ_j(Aⁿx) = 0 for a basis ℓ_1..ℓ_k of V^⊥. That is a simultaneous zero of k rational LRS (#41).
- Fidelity: MATCH VIA CHAIN.
- Now proved: the Subspace Orbit Problem is decidable in every dimension, including point-to-hyperplane reachability (equivalent to Skolem).

### 44. Algebraic model checking of discrete linear dynamical systems
- Source: F. Luca, J. Ouaknine, J. Worrell, "Algebraic model checking for discrete linear dynamical systems", FORMATS 2022, LNCS 13465, pp. 3–15 (verified via survey bibliography and search). The algorithms are relative to a *Skolem oracle* that returns the finite exceptional zero set.
- Discharged by: `SkolemZeroSet` is exactly such an oracle, and it is computable.
- Fidelity: MATCH VIA CHAIN.
- Now proved: the model-checking problems they decide relative to the oracle are now decidable outright.

### 45. Survey-level: everything "decidable relative to a Skolem oracle"
- Source: T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, "What's decidable about discrete linear dynamical systems?", Principles of Systems Design, LNCS 13660 (2022), arXiv 2206.11412 (verified). It treats reachability, model checking and invariant generation unconditionally and relative to Skolem oracles.
- Fidelity: MATCH VIA CHAIN (umbrella entry).
- Now proved: every result there stated relative to a Skolem oracle.

### 46. MSO theory of (N, <, Z(u)) for any LRS zero set
- Chain: Z(u) is computable and ultimately periodic (SkolemZeroSet). The MSO theory of (N, <, P) is decidable for ultimately periodic P (Büchi; Elgot–Rabin).
- Fidelity: MATCH VIA CHAIN (elementary).
- Now proved: MSO(N, <, {n : u_n = 0}) is decidable, uniformly in u.

### 47. Markov chains: exact-probability hitting
- Sources: S. Akshay, T. Antonopoulos, J. Ouaknine, J. Worrell, "Reachability problems for Markov chains", Inform. Process. Lett. 115(2) (2015). M. Vahanwala, "Skolem and positivity completeness of ergodic Markov chains", Inform. Process. Lett. 186 (2024) 106481, arXiv 2305.04881 (verified).
- Chain: P(X_n = s) = r for some n ⇔ the rational LRS e_sᵀMⁿx − r has a zero.
- Fidelity: MATCH VIA CHAIN for the Skolem-type (equality) variants. The threshold/Positivity variants are only PARTIAL (#50–#52).
- Now proved: deciding whether the distribution of a finite Markov chain ever puts exactly probability r on a given state (or set of states, by summing) is decidable.

### 48. Linear loops with equality guards
- Source: J. Ouaknine, J. Worrell, "On linear recurrence sequences and loop termination", ACM SIGLOG News 2(2) (2015) (verified via survey bibliography).
- Chain: termination of `x := x_0; while cᵀx ≠ 0 do x := Ax` (or `= 0` guards) from a given x_0 is Skolem.
- Fidelity: MATCH VIA CHAIN.
- Now proved: decidable for all rational A, c, x_0.

### 49. Positivity for simple LRS of every order
- Source: J. Ouaknine, J. Worrell, "On the Positivity Problem for simple linear recurrence sequences", ICALP 2014, LNCS 8573, 318–329, arXiv 1309.1550 (verified). They proved order ≤ 9. The survey (Thm 50, §8.4) says order ≥ 10 is open, with a concrete order-10 example.
- Discharged by: SkolemProblem `positivityDecision`, SkolemPositivity `positivitySimple`, plus the explicit threshold `positivity_explicit`.
- Fidelity: MATCH.
- Now proved: Positivity is decidable for simple integer LRS of any order. If a simple LRS is ≥ 0 at all indices m ≤ 2↑↑7-type(k!+H+490) then it is ≥ 0 everywhere.
- Notes: by survey Theorem 52, simple-LRS Positivity at order 10 ⇒ Skolem at order ≤ 5. This is moot given #38. Ultimate Positivity for simple LRS was already known (Ouaknine–Worrell, arXiv 1309.1914).

### 50. Termination of simple linear loops with an inequality guard from a given input
- Source: Ouaknine–Worrell SIGLOG News 2015; survey §9.2.
- Chain: `while cᵀx > 0 do x := Ax` terminates from x_0 iff the LRS cᵀAⁿx_0 is not positive. If A is diagonalisable with distinct nonzero eigenvalues on the relevant cyclic subspace, the minimal recurrence of cᵀAⁿx_0 is simple. (Zero eigenvalues can be removed by shifting n.)
- Fidelity: MATCH VIA CHAIN for "simple" instances. For general A the case is PARTIAL: decided exactly when all dominant classes are tame (SkolemPositivity).
- Now proved: termination is decidable for such loops whenever the induced LRS is simple or tame.

### 51. Positivity/Ultimate Positivity beyond order 5 for tame dominant structure
- Source: J. Ouaknine, J. Worrell, "Positivity problems for low-order linear recurrence sequences", SODA 2014, arXiv 1307.2779 (verified). It covers order ≤ 5 and shows order 6 is hard.
- Discharged by: SkolemPositivity `PositivityTame`, `PositivityStableOrOscillating`, `PositivitySimpleDominant`.
- Fidelity: MATCH for the classes listed. Order ≤ 5 (`PositivityOrderFive`) reproves the known theorem.
- Now proved: Positivity and Ultimate Positivity are decidable for every integer LRS whose residue-class dominant parts are stable, oscillating, simple-dominant (dominant degree 0), of dominant count ≤ 5 or = 7, or of count 6 and non-critical. All of these have computable thresholds.

### 52. Positivity-complete and Positivity-hard verification problems (sequential decomposition, MDPs, Petri nets, semi-Markov)
- Sources (via the survey bibliography): D. Fried, A. Legay, J. Ouaknine, M. Vardi, "Sequential relational decomposition", LMCS 18(1) (2022) — interreducible with Positivity. J. Piribauer, C. Baier, "Positivity-hardness results on Markov decision processes", TheoretiCS 3 (2024), arXiv 2302.13675. J. Piribauer, C. Baier, "On Skolem-hardness and saturation points in MDPs", ICALP 2020.
- Discharged by: only the instances whose LRS are simple or tame.
- Fidelity: PARTIAL (Fried et al.). The rest are NOT DISCHARGED: hardness reductions go *from* Skolem/Positivity *to* these problems, so decidability of Skolem says nothing about them.

---

## F. Arithmetic Bogomolov–Miyaoka–Yau (BogomolovMiyaokaYau)

### 53. Arithmetic BMY ⇒ Szpiro's conjecture for elliptic curves
- Source: L. Moret-Bailly, "Hauteurs et classes de Chern sur les surfaces arithmétiques", Astérisque 183 (1990) 37–58 (verified bibliographically). Its introduction says Parshin's arithmetic analogue of Bogomolov–Miyaoka would imply Szpiro's conjecture. See also L. Weng, MPI Bonn preprint 1990-102 ("a direct consequence of the arithmetic Miyaoka–Yau inequality is the Szpiro inequality"; per search snippet, scanned PDF not read).
- Hypothesis used: an arithmetic BMY of the shape ω² ≤ (2g−2+ε)(log d_F + log N) + O(1). The Szpiro deduction goes through Parshin/Kodaira-type covers of genus ≥ 2.
- Discharged by: BogomolovMiyaokaYau `ComputableBounds`. The κ-bound has exactly this shape, with constant depending on (g,d,ε), computable and uniform in degree.
- Fidelity: MATCH VIA CHAIN, with a caveat: the exact form of the covering argument (which genus, which field-degree growth) was not checked against the Lean constants. The covers raise the degree of the field, but A(g,d,n) is uniform in d, so this should be fine.
- Now proved: Szpiro's inequality (also in Part I's announcement as SzpiroConjecture; overlap noted).

### 54. Arithmetic BMY ⇒ effective Mordell (Parshin)
- Source: A. N. Parshin, "On the application of ramified coverings in the theory of Diophantine equations", Mat. Sb. 180:2 (1989) 244–259; English in Math. USSR-Sb. 66 (1990) 249–264 (verified bibliographically). The keywords are "Van de Ven–Bogomolov–Miyaoka–Yau inequality; torsion; Tate height; number of integral points; Mordell conjecture". Under the inequality, a Kodaira–Parshin covering bounds the height of K-rational points.
- Discharged by: `ComputableBounds`.
- Fidelity: MATCH VIA CHAIN (theorem statements were not read, only metadata and secondary descriptions).
- Now proved: effective Mordell with computable height bounds. This overlaps Part III's EffectiveMordell, so the entry is a second route, not new.

### 55. Szpiro's discriminant conjecture for semistable curves of genus g
- Source: L. Szpiro, "Sur les propriétés numériques du dualisant relatif d'une surface arithmétique", Grothendieck Festschrift III (1990) (citation unverified).
- Conditional statement: for a semistable curve of genus g ≥ 2 over F, Σ_v δ_v log Nv ≤ c(g)(log N + log d_F) + O(1), together with ω² bounds of the same shape.
- Discharged by: the `BoundsWith` δ-clause, δ ≤ (4g+2+ε)(log|d_F| + Σ_{bad} log Nℓ) + A.
- Fidelity: MATCH (direct).
- Now proved: that bound, with computable A(g,d,ε).

### 56. Upper bound for the arithmetic self-intersection ω² of the relative dualising sheaf
- Source: U. Kühn, "On an upper bound for the arithmetic self-intersection number of the dualizing sheaf on arithmetic surfaces", UAB preprint (2005) (seen via search; Belyi-type special cases).
- Discharged by: the κ-clause.
- Fidelity: MATCH (general upper bound linear in log d_F + log N).
- Now proved: ω² ≪_{g,d,ε} log|d_F| + log N for stable curves.

### 57. Faltings height of Jacobians bounded by the conductor (Frey–Parshin height conjecture) via Noether's formula
- Chain: Noether's formula 12·deg det π_*ω = ω² + δ_fin + δ_Fal − 4g·log(2π)·[F:Q] (Faltings 1984; Moret-Bailly 1989). The announcement bounds ω² and δ_fin. It does NOT bound the archimedean δ_Fal from above, and δ_Fal is unbounded as curves degenerate.
- Fidelity: PARTIAL. The archimedean term is missing. Part III's HeightConjecture/EffectiveShafarevich covers the full statement.

---

## G. Sum–product (ErdosSzemeredi)

### 58. Erdős Problem #52 (sum–product over Z), $250
- Source: erdosproblems.com/52 (fetched 2026-12-08). Erdős–Szemerédi 1983 [ErSz83]: for A ⊂ Z, max(|A+A|, |AA|) ≫_ε |A|^{2−ε}. Best previous bound |A|^{1962/1469−o(1)} (Cushman 2025).
- Discharged by: ErdosSzemeredi `ThreeSets` with d = 1, A = B = C.
- Fidelity: MATCH (over Z and Q).
- Now proved: for every n, max(|A+A|, |AA|) > |A|^{2−1/(n+1)} as soon as |A| ≥ tower(9, 10⁹(n+1)² + 1), for 0 ∉ A. Including 0 changes things only by O(|A|). The threshold is explicit, and the conjecture holds in its ≫_ε form.
- Notes: the same holds over any number field of degree ≤ d (threshold tower(9, 10⁹(n+1)²+d)).

### 59. Many-fold Erdős–Szemerédi conjecture over Z
- Source: Erdős–Szemerédi [ErSz83], restated on erdosproblems.com/52: max(|mA|, |A^m|) ≫ |A|^{m−o(1)}. Bourgain–Chang, "On the size of k-fold sum and product sets of integers", J. Amer. Math. Soc. 17 (2004) 473–497 (verified), proved max(|kA|,|A^k|) > |A|^b for k ≥ k(b).
- Discharged by: `ManyTerms`.
- Fidelity: MATCH (Z, Q, and bounded-degree number fields).
- Now proved: |A|^{h−1/(n+1)} ≤ tower(9, 10⁹h⁴(n+1)² + d + 1)·max(|hA|, |A^{(h)}|).

### 60. Solymosi's three-set question
- Source: M.-C. Chang, "Sum and product of different sets", Contrib. Discrete Math. 1(1) (2006) (verified by search). It is motivated by Solymosi's question: are there A, B, C of size n with |A+B| < n^{2−c} and |AC| < n^{2−c}?
- Discharged by: `ThreeSets` (exactly this form, sets of size ≤ N).
- Fidelity: MATCH over Q and bounded-degree number fields.
- Now proved: NO for Q and for number fields of bounded degree. Every c > 0 fails once n is large (explicit threshold).
- Notes: over R the BSSZ construction with A = B = C answers YES. So the answer depends on the field, which is a striking contrast.

### 61. Weak Erdős–Szemerédi ("few products, many sums") over Q and bounded-degree number fields
- Source: B. Murphy, M. Rudnev, I. Shkredov, Yu. Shteinikov, "On the few products, many sums problem", J. Théor. Nombres Bordeaux 31(3) (2019) 573–602, arXiv 1712.00410 (verified). For integers the best result was Bourgain–Chang's, which uses unique factorisation.
- Conditional statement: |AA| ≤ K|A| ⇒ |A+A| ≫_{K,ε} |A|^{2−ε}.
- Discharged by: `ThreeSets` with B = C = A. If |AA| ≤ K|A| < |A|^{2−1/(n+1)} then |A+A| > |A|^{2−1/(n+1)}.
- Fidelity: MATCH VIA CHAIN (for K ≤ |A|^{1−1/(n+1)}, which covers the bounded-K question).
- Now proved: the weak ES conjecture over any number field of bounded degree.

### 62. Erdős Problem #53 and Bourgain–Chang-type statements
- Source: erdosproblems.com/53 (fetched). Already solved by Chang [Ch03].
- Fidelity: not new.

### 63. Erdős–Szemerédi over R or C
- Source: erdosproblems.com/52; T. Bloom, W. Sawin, C. Schildkraut, D. Zhelezov, "The sum-product conjecture is false for real numbers", arXiv 2605.28781 (May 2026; verified). Their sets have max(|A+A|,|AA|) ≤ |A|^{2−c}, in fields of degree ≍ log|A|.
- Fidelity: NOT DISCHARGED, and false. Recorded because it confirms that the announcement's degree-dependent threshold is essential.

### 64. Erdős Problem #808 (graph version)
- Source: erdosproblems.com/808 (fetched). It was disproved by Alon–Ruzsa–Solymosi [ARS20].
- Fidelity: not implied (and false). The announcement's ThreeSets is a full-product-set statement, consistent with ARS.

---

## H. Polynomial pairings and injections (FueterPolyaConjecture, FueterPolyaExplicit)

### 65. Fueter–Pólya conjecture (all degrees)
- Sources: R. Fueter, G. Pólya (1923), quadratic case. J. S. Lew, A. L. Rosenberg, "Polynomial indexing of integer lattice-points I, II", J. Number Theory 10 (1978) (verified bibliographically): no packing polynomial of degree 3 or 4. M. Nathanson, "Cantor polynomials for semigroup sectors", arXiv 1305.2538 (verified via search) states the general case as open since Fueter–Pólya.
- Discharged by: FueterPolyaConjecture `PairingUnique`.
- Fidelity: MATCH (real coefficients, any degree, bijection N² → N).
- Now proved: the only polynomials f ∈ R[x,y] mapping N² bijectively onto N are ((x+y)² + 3x + y)/2 and ((x+y)² + x + 3y)/2.
- Notes: a 2018 arXiv preprint (1809.09871) claimed this; its status is unverified. Sector generalisations (Nathanson; Stanton) are NOT covered beyond the quadrant. Cross-note: part S already pushed sector packages in an earlier round.

### 66. Friedman's question / Poonen: there is a polynomial injection Q × Q → Q
- Source: B. Poonen, "Multivariable polynomial injections on rational numbers", Acta Arith. 145 (2010) 123–127, arXiv 0902.3961 (verified). The question is H. Friedman's. Poonen shows Bombieri–Lang for surfaces ⇒ such an f exists (for every number field). He notes Zagier's x⁷ + 3y⁷, and that generalised abc ⇒ x^n + 3y^n works for large odd n. H. Pasten, arXiv 1811.02416 (verified), says the question was still open.
- Hypothesis used: Bombieri–Lang (or generalised abc).
- Discharged by: `RationalCase`: `RatInjective(24 + 2·termsConst)`, and explicitly FueterPolyaExplicit.
- Fidelity: MATCH (over Q).
- Now proved: f(x,y) = x^n + 3y^n is injective on Q × Q for every odd n ≥ 2^2^2^2^2^2^421. So polynomial injections Q × Q → Q exist.

### 67. Zagier's x⁷ + 3y⁷
- Source: Poonen 2010 (Zagier's suggestion).
- Fidelity: PARTIAL. The announced threshold is astronomically larger than 7.
- Now proved: not this case.

### 68. Polynomial injections Q^m → Q for every m
- Chain: F_m(x_1,…,x_m) = f(F_{m−1}(x_1,…,x_{m−1}), x_m) is injective if f is.
- Fidelity: MATCH VIA CHAIN.
- Now proved: for every m there is an explicit polynomial Q^m → Q that is injective.

### 69. Poonen's number-field version
- Source: Poonen 2010 (BL ⇒ every number field k has an injection k × k → k).
- Discharged by: the announcement is only over Q in FueterPolya. A FourTermEquation route over number fields appears in Part I and in the earlier package on injective diagonal binary forms over number fields.
- Fidelity: PARTIAL here (Q only); see Part Part I/F packages.

### 70. Poonen's surjection question: no polynomial maps Z² onto N
- Source: J. Rawson, "On a problem posed by Bjorn Poonen", arXiv 2403.09440 (verified). It answers the question in the negative assuming Vojta's conjecture.
- Discharged by: `NotOntoNat` (f ∈ Q[x,y] with f(Z²) = N impossible).
- Fidelity: MATCH (direct). This also discharges Rawson's Vojta hypothesis.
- Now proved: no polynomial f ∈ Q[x,y] satisfies f(Z × Z) = N.

### 71. No polynomial bijection Z² → Z
- Source: the folklore question (cf. Pasten 1811.02416 intro; attribution of the question unverified).
- Discharged by: `NoIntPairing`.
- Fidelity: MATCH.
- Now proved: no f ∈ Q[x,y] is a bijection Z² → Z.

### 72. No polynomial bijection Q² → Q
- Source: the companion question to Friedman's injectivity question (Poonen 2010 discussion; the specific attribution is unverified).
- Discharged by: `NoRatPairing`.
- Fidelity: MATCH.
- Now proved: no f ∈ Q[x,y] induces a bijection Q × Q → Q. Injections exist (#66) but bijections do not.

---

## Near misses (NOT DISCHARGED / too weak), one line each

- Sharp Serre uniformity (surjective for p > 37, or Zywina's Conj. 1.2) — the announcement gives only p > 2^2^161 over Q. Zywina's index set {…, 2736}, the RSZB ℓ-adic image classification, Daniels–González-Jiménez's Serre constants and the "63 mod-p images" list all stay conditional (#14–#15).
- Asymptotic FLT over imaginary quadratic fields (Ţurcaş 1908.11690) — needs Serre's *modularity* conjecture over K. Uniformity is discharged but modularity is not.
- Lagrange constants / approximation types of t = arg(p+qi)/2π are computable (Ouaknine–Worrell SODA 2014, survey Thm 51) — it needs Positivity / Ultimate Positivity at order 6 on exactly the critical class (count 6, B/A < 7) that `IsTameClass` excludes. **The announced SkolemPositivity is precisely too weak for this famous hardness consequence.**
- General Positivity (all integer LRS), polyhedron hitting, and the MDP/Markov threshold problems — not in the announcement. Only simple and tame instances are covered.
- "No large zeros" (every zero of an LRS is ≤ doubly exponential in the height; Luca–Ouaknine–Worrell, "Conjectural decidability of the Skolem problem", arXiv 2607.15510) — the announcement's skolemExplicit is a tower-type bound, so this is PARTIAL.
- The Exponential Local-Global Principle (Skolem's 1937 conjecture) and p-adic Schanuel — not implied, although their algorithmic consequences are.
- Continuous Skolem / Skolem–Pisot for exponential polynomials (Chonev–Ouaknine–Worrell) — discrete LRS only.
- Holonomic (P-recursive) Skolem problem — not covered.
- Coleman–Oort conjecture on the Torelli locus — the literature (arXiv 2502.06366 snippet) says it is not a consequence of AO or ZP.
- Zilber–Pink for general variations of Hodge structure (Baldi–Klingler–Ullmo) — the announcement covers only (mixed) Shimura varieties.
- C_exp ≅ B_exp (Zilber's quasiminimality) and SEC ⇔ EC — both need Schanuel's conjecture (Aslanyan survey §2).
- Macintyre–Wilkie decidability of R_exp — needs real Schanuel.
- The uniform Brauer-group conjectures Br(AV) and Br(K3) of Orr–Skorobogatov–Zarhin / Várilly-Alvarado — they need Coleman/Shafarevich-type endomorphism uniformity, not torsion.
- Full Morton–Silverman uniform boundedness — only the Lattès sub-case follows (#5).
- Uniform torsion over K^ab or over the maximal unramified extension — not given (the announcement is over K·Q^CM).
- Erdős–Szemerédi over R or C — false (BSSZ 2026). The announcement is for bounded-degree number fields only.
- Frey–Parshin height bound for Jacobians from BMY alone — it misses the archimedean Faltings δ term.
- Packing polynomials on general lattice sectors (Nathanson, Stanton) — the announcement covers only the quadrant N².

