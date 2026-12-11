# Part I — abc, Szpiro, four-term equation, polynomial values

Assumption (user decision 12-07): every announced statement in [local file] is true. Part Part I statements: AbcInequalityRationals, AbcInequalityFields, AbcInequalityRelative, SzpiroConjecture, SzpiroConjectureSharp, FourTermEquation, PolynomialValues.

## Headline (15 strongest MATCH entries)

1. Fermat–Catalan: finitely many primitive x^p + y^q = z^r with 1/p+1/q+1/r < 1, effectively bounded; Beal has finitely many counterexamples — Darmon–Granville BLMS 1995 / Waldschmidt — AbcInequalityRationals (#1)
2. Effective Mordell over every number field (explicit height bounds for C(K), g ≥ 2) — Elkies IMRN 1991 — AbcInequalityFields (#49)
3. Effective Roth theorem for every algebraic α — Bombieri 1994 / van Frankenhuijsen Mat. Contemp. 1999 — AbcInequalityFields (#50)
4. Vojta's height inequality for algebraic points of bounded degree on curves (with discriminant term) — van Frankenhuijsen JNT 2002 / Mochizuki 2010 — AbcInequalityFields (a) (#52)
5. Erdős–Ulam: no dense rational distance set in the plane — Pasten Monatsh. 2017 — AbcInequality(Rationals|Fields) (#53)
6. Asymptotic Fermat over every number field (ζ₃ ∉ K), effective — Browkin Acta Math. Sin. 2006; also coefficient version via FourTermEquation (#54, #64)
7. Pillai's conjecture (x^p − y^q = k finitely many; gaps of perfect powers → ∞) with Lang–Waldschmidt lower bound — Waldschmidt — AbcInequalityRationals (#2)
8. Infinitely many non-Wieferich primes to every base (≫ log x), also in progressions and in number fields — Silverman JNT 1988; Graves–Murty; Ding CRAS 2019; Graves–Weiss 2025 — AbcInequalityRationals/Fields (#28–#31)
9. Squarefree (and k-free) values of every squarefree polynomial have the expected density; multivariable version; squarefree numbers in [X, X+X^ε]; Erdős #145, #208 — Granville IMRN 1998; Poonen Duke 2003 — AbcInequalityRationals (#21–#24, #46, #47)
10. Brocard–Ramanujan n! + 1 = m² finitely many; P(x) = n! finitely many; Surányi–Hickerson factorial products finitely many — Overholt BLMS 1993; Luca 2002, 2007 — AbcInequalityRationals (#5, #7, #8)
11. Weak Hall: |x³ − y²| ≫ |x|^{1/2−ε}; Mordell-curve integral points |x| ≪ |k|^{2+ε}; Thue equations with polynomial bounds — Nitaj 1996; Langevin 1993 — AbcInequalityRationals (#3, #11)
12. Lang's canonical-height lower bound and Lang's integral-point count C^{1+rank} over Q — Hindry–Silverman Invent. 1988 — SzpiroConjecture (#37, #38)
13. Erdős–Woods (k = 3, finitely many exceptions) and Shorey's AP analogue — Langevin CRAS 1993; Balasubramanian–Langevin–Shorey–Waldschmidt Monatsh. 1996 — AbcInequalityRationals (#13, #14)
14. P(2^n − 1) ≫ n^{2−ε} and the same for all Lucas/Lehmer sequences; finitely many powerful Lucas terms — Murty–Wong 2002; Ribenboim–Walsh JNT 1999 — AbcInequalityRationals (#33, #34)
15. Finitely many triples of consecutive powerful numbers (Erdős #364, Mollin–Walsh); Erdős #366, #936, #937 (r ≥ 4) — AbcInequalityRationals (#17–#19, #9)

Counts: 66 entries — MATCH 58, MATCH VIA CHAIN 4 (#43, #56, #57, #64), PARTIAL 4 (#12, #45, #55, #62); plus 14 near misses listed at the end.

Main fidelity finding: AbcInequalityFields is uniform in the degree only in a weak sense (huge coefficient on the root discriminant + (log degree)^E error), so **Granville–Stark "no Siegel zeros" is NOT discharged by the abc family** (only an effective h(−d) ≫ √d/(log d)^{2^{16384}}); Bombieri's (log q)^{−1/2} refinement of Roth is NOT obtained (constants too large in 1/ε); everything needing Baker's explicit abc (Laishram's full ideal Waring, the complete Goormaghtigh solution list, Shorey–Tijdeman Erdős–Woods ∀k) is NOT discharged. (Correction: Goormaghtigh *finiteness*, and an explicit though unsearchable bound, follow from ε-abc alone; see AbcImpliesGoormaghtighFiniteness.)

## 0. What the announced Part I statements actually say (read from the Lean files)

- **AbcInequalityRationals.** For every n ≥ 0 and coprime a, b ≥ 1 with a + b = c: c ≤ K_n · rad(abc)^{1+1/(n+1)}, with K_n = tower(3, 12n+90) = 2^2^2^(12n+90). So: the ε-abc conjecture over Q, **effective with an explicit (astronomical) constant**, ε = 1/(n+1). Any form "c ≪_ε rad^{1+ε}" is covered; explicit constants exist, so "effective abc" consequences become effective (with tower-sized bounds — "effective" means "computable bound", not "practically computable").
- **AbcInequalityFields.** Three conjuncts.
  (a) SharpInequalityAllDegrees: for all d, n, every number field F of degree d, every x ∈ F \ {0,1}: h(x) ≤ (1+ε)(rad_F(x) + log|D_F|/d) + C(d,ε), ε = 1/(n+1), C(d,ε) = 2^2^2^((d+3)!^{80(d+1)}(n+2)^{d+1}) explicit. Here h = absolute log Weil height, rad_F(x) = (1/d)Σ log N𝔭 over finite 𝔭 with v_𝔭(x) ≠ 0 or v_𝔭(1−x) ≠ 0. This is **Vojta's uniform abc with the root-discriminant term, coefficient (1+ε) on both radical and discriminant, constant depending on degree only, explicit**. It is the form of Elkies / van Frankenhuijsen / Vojta 5.2.6 for P¹−{0,1,∞} with bounded degree.
  (b) SharpInequalityFixedDegree: same with a better constant 2^2^((d+3)!^160 (n+2)^2).
  (c) InequalityFixedDegree (name misleading — it quantifies over ALL number fields): h(x) ≤ (1+ε) rad_F(x) + T(ε)·(log|D_F|/[F:Q] + (1+log[F:Q])^{E(ε)}), T = tower(2, 2^16(t+2)), E = 2^(2^13(t+2)). Radical slope 1+ε uniformly in all degrees, but **discriminant coefficient is a huge constant (not 1+ε) and there is an extra (log degree)^E term**. This is NOT the Granville–Stark "uniform abc for number fields" (which has (1+ε) on the root discriminant and a constant independent of K); it is a weaker all-degree form.
- **AbcInequalityRelative.** (a) Relative form for F/k of relative degree r: h(x) ≤ (1+ε)(rad_F(x) + log|D_F|/[F:Q]) + C(r,ε)(log|D_k|/[k:Q] + (1+log[k:Q])^{E}), all explicit. (b) All-degree slope-2 form: h ≤ (2+ε)(rad + δ_F) + C(t)(1+log deg)^{2^60}. (c) all-degree slope-1 form: h ≤ (1+ε)rad + B(t)δ_F + C(t)(1+log deg)^{E(t)}. δ_F = log|D_F|/[F:Q].
- **SzpiroConjecture.** (OverField) For E/F with [F:Q] = d: log|Δ_min|/d ≤ (6+ε)(log f_tame/d + δ_F) + C(d,ε), explicit, computable (ConstantComputable). Here "tame conductor" = conductor exponent ≤ 2 (0 good, 1 multiplicative, 2 additive) — i.e. Szpiro with the *tame* conductor, which is ≤ the true conductor, so this is **stronger** than Szpiro with the conductor. (OverRationals) For a globally minimal integral Weierstrass model W over Z with conductor N: max(|c₄|³, c₆², 1728|Δ|) ≤ B¹², B = 6(K(36N)^{1+ε})^{1/(2(1−5ε))}, ε = 1/(n+6), K = tower(3, 12n+150). So |Δ_min|, |c₄|³, c₆² ≤ κ(ε) N^{6+ε}: **Szpiro + modified Szpiro (Oesterlé) over Q, explicit**.
- **SzpiroConjectureSharp.** Adds over fields: h(j_E) ≤ (6+ε)(f_tame + δ_F) + C(d,ε) and the "generalised Szpiro" (log Δ_min + archimedean part of h(j)); over Q: stable Faltings height h_F(E) ≤ log B ≈ (1/2+ε) log N + c(ε) (Frey's height conjecture), and Tamagawa product c(E) ≤ (2k)^{2^k} B^{12/k} for all k ≥ 1 (so c(E) ≪_ε N^{ε}).
- **FourTermEquation.** Over every number field F: if Σ_{i=1}^4 c_i x_i^N = 0 with all c_i ≠ 0, N ≥ 7, N ≠ 8, and no two-term sub-sum c_i x_i^N + c_j x_j^N vanishes, then N·h(x) ≤ h(c⁻¹) + A·rad(c) + B(d,·)(1 + log|D_F|), A = ack(13,28), B = ack(13, [F:Q]+29) (Ackermann — explicit). Points of x₁^N... on the diagonal Fermat-type surface off the "pair lines" have bounded height: a 4-term abc / Bombieri–Lang for diagonal surfaces of degree N ≥ 7, N ≠ 8, effective, uniform in coefficients via their height/radical. Note x₄ = 0 is allowed, so it contains generalized Fermat curves c₁x^N + c₂y^N + c₃z^N = 0.
- **PolynomialValues.** (FewValues) If f ∈ Q[x,y] is bounded below on Z², then #{f(m,n) : |f(m,n)| ≤ N} ≪_f N/√(log N) (Landau-type bound; the sum-of-two-squares count is the extremal shape). (Sectors) A real polynomial in 2 variables bijecting the lattice points of a sector (or of {y ≤ αx}) onto N has degree 2 (and α rational) — a Fueter–Pólya-type classification for sectors. (Overlaps Part IV's Fueter–Pólya section.)

Effectivity caveat used throughout: "effective" below means "with a computable (explicit) constant"; the constants are towers of exponentials, so no result becomes *practically* computable unless a separate small-constant argument exists.

Standing fidelity remark for Q-results: almost all classical "abc ⇒ X" over Q use only "∀ε ∃K(ε): c ≤ K(ε) rad(abc)^{1+ε}" (sometimes only a weak form c ≪ rad^{s} for some fixed s, or the Masser–Oesterlé form for a fixed small ε). AbcInequalityRationals gives exactly this with an explicit K(ε), so these are MATCH, and wherever the source's argument is constructive, the conclusion becomes EFFECTIVE (explicit bound), which most sources note as "effective abc would give an effective bound". Results that need Baker's explicit form c < (6/5) rad·(log rad)^ω/ω!, the Robert–Stewart–Tenenbaum refinement, or abc for n > 3 terms are NOT discharged.

## A. Exponential and polynomial Diophantine equations over Z

### 1. Fermat–Catalan: finitely many coprime solutions of x^p + y^q = z^r with 1/p+1/q+1/r < 1
- Source: H. Darmon, A. Granville, "On the equations z^m = F(x,y) and Ax^p + By^q = Cz^r", Bull. London Math. Soc. 27 (1995) 513–543 (remark that abc ⇒ the full Fermat–Catalan conjecture); also Waldschmidt, "Lecture on the abc conjecture and some of its consequences", Springer Proc. Math. Stat. 98 (2015) 211–230, Conj. 11 and the one-line deduction. (Darmon–Granville citation from the Nitaj list + Waldschmidt bibliography; venue verified via Nitaj page.)
- Conditional statement: abc ⇒ the set of (x,y,z,p,q,r) with x^p + y^q = z^r, gcd(x,y,z)=1, xyz ≠ 0, 1/p+1/q+1/r < 1 is finite.
- Hypothesis used: ε-abc over Q for one fixed ε (since 1/p+1/q+1/r ≤ 41/42).
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH — ε = 1/84 suffices; z^r ≤ K (xyz)^{1+ε} ≤ K z^{(1/p+1/q+1/r)(1+ε) r}, bounding z^r explicitly.
- Now proved: Fermat–Catalan conjecture: only finitely many primitive solutions, and all satisfy z^r ≤ K_{83}^{c} with K_n = tower(3,12n+90) — **effective**. Corollary: **Beal's conjecture has only finitely many counterexamples (effectively bounded)**; the **Tijdeman–Zagier** conjecture reduces to a finite (astronomical) check.
- Notes: Darmon–Granville proved finiteness for each fixed (p,q,r) unconditionally (via Faltings, ineffective); the new content is uniformity in exponents + effectivity.

### 2. Pillai's conjecture and its Lang–Waldschmidt strengthening
- Source: Waldschmidt, Lecture (above), Conjectures 5–6 and remark "abc implies"; S. Lang, Elliptic Curves: Diophantine Analysis, Springer Grundlehren 231 (1978), intro to Ch. X–XI (Lang–Waldschmidt conjecture); M. Waldschmidt, "Perfect powers: Pillai's works and their developments", arXiv:0908.4031 (in Collected Works of S. S. Pillai, 2010).
- Conditional statement: abc ⇒ for x^p ≠ y^q, |x^p − y^q| ≥ c(ε) max(x^p, y^q)^{1 − 1/p − 1/q − ε}; hence gaps between consecutive perfect powers → ∞ (Pillai), and x^p − y^q = k has finitely many solutions for each k (p, q ≥ 2, (p,q) ≠ (2,2)).
- Hypothesis used: ε-abc over Q.
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH (direct: apply abc to x^p = y^q + k).
- Now proved: Pillai's conjecture (all k ≥ 1, effectively: solutions bounded by an explicit function of k); Lang–Waldschmidt lower bound for |x^p − y^q| with explicit c(ε).
- Notes: Catalan (k = 1) is Mihăilescu's theorem; the general k is new.

### 3. Hall's conjecture, weak form: |x³ − y²| ≫_ε |x|^{1/2 − ε} for x³ ≠ y²
- Source: A. Nitaj, "La conjecture abc", Enseign. Math. 42 (1996) 3–24; W. M. Schmidt, Diophantine Approximations and Diophantine Equations, LNM 1467 (1991). (Cited in Wikipedia and Nitaj page; venue verified.)
- Hypothesis used: ε-abc over Q.
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH. (The strong Hall form without ε, Waldschmidt Conj. 7, does NOT follow from abc — near miss.)
- Now proved: for every ε > 0, |x³ − y²| ≥ c(ε)|x|^{1/2−ε} with explicit c(ε). Equivalently all integral points on Mordell curves y² = x³ + k satisfy |x| ≤ C(ε)|k|^{2+ε} (effective, polynomial in k; Baker gives only exp(|k|^{10^4})-type bounds).

### 4. Asymptotic generalized Fermat: Ax^n + By^n = Cz^n has no primitive solutions with |xyz| > 1 for n ≥ n₀(A,B,C)
- Source: Granville, Tucker, "It's as easy as abc", Notices AMS 49 (2002) 1224–1231 (FLT for n ≥ 6 from an explicit weak abc; generalized Fermat from abc); Nitaj page item 2.
- Hypothesis used: abc over Q.
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH — effective n₀ explicit in A, B, C.
- Now proved: for fixed nonzero A, B, C, the equation Ax^n + By^n = Cz^n has only trivial primitive solutions (|xyz| ≤ 1) for n ≥ n₀(A,B,C) explicit; combined with Darmon–Granville finiteness for each n < n₀, finitely many primitive solutions in total.
- Notes: FLT itself is Wiles; the coefficient version is new in general (known only for special A,B,C via modularity).

### 5. Brocard–Ramanujan: n! + 1 = m² has finitely many solutions
- Source: M. Overholt, "The Diophantine equation n! + 1 = m²", Bull. London Math. Soc. 25 (1993) 104 (zbMATH 0805.11030). Erdős problem #398.
- Hypothesis used: weak abc (c ≪ rad(abc)^{s} for some s) — weaker than ε-abc.
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH.
- Now proved: finitely many n with n! + 1 a square, effectively bounded (Overholt's argument is explicit given the abc constant). Expected list {4, 5, 7} is now a finite (astronomical) computation away.

### 6. n! + A = y² finitely many solutions for every fixed A (non-square A; and A square via Luca's remark)
- Source: A. Dąbrowski, "On the Diophantine equation x! + A = y²", Nieuw Arch. Wiskd. (4) 14 (1996) 321–324.
- Hypothesis used: weak abc.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: for each A ∈ Z, finitely many (n, y) with n! + A = y², effective.

### 7. P(x) = n! has finitely many solutions for every P ∈ Z[x] of degree ≥ 2
- Source: F. Luca, "The Diophantine equation P(x) = n! and a result of M. Overholt", Glasnik Mat. 37(57) (2002) 269–273.
- Hypothesis used: ε-abc over Q.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: P(x) = n! has finitely many integer solutions (x, n), n > 0, for every P ∈ Z[x], deg P ≥ 2, effective. Consequence (Erdős problem #393; erdosproblems.com: "A result of Luca [Lu02] implies that f(n) → ∞, conditional on the ABC conjecture"): with f(n) the least m such that n! = a₁···a_t, a₁ < ··· < a_t = a₁ + m, now f(n) → ∞ unconditionally (in particular n! is a product of two consecutive integers only finitely often).

### 8. Factorials that are products of factorials: n! = a₁!a₂!···a_k! with n−1 > a₁ ≥ ... has finitely many non-trivial solutions
- Source: F. Luca, "On factorials which are products of factorials", Math. Proc. Cambridge Philos. Soc. (published online Nov 2007; volume/pages not verified). Erdős problem #373 (Surányi–Hickerson).
- Hypothesis used: abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: Erdős #373 / Surányi–Hickerson: only finitely many non-trivial solutions; effective. (Conjectured complete list: 9! = 2!3!3!7!, 10! = 6!7! = 3!5!7!, 16! = 14!5!2!.)

### 9. Powerful numbers near factorials: |x − n!| ≤ k with x powerful has finitely many solutions (each fixed k)
- Source: D. Cushing, J. E. Pascoe, "Powerful numbers and the ABC-conjecture", arXiv:1611.01192 (2016); P. A. CrowdMath, "Applications of the abc conjecture to powerful numbers", arXiv:2005.07321 (2020). Erdős problem #936 (both questions answered under abc per erdosproblems.com).
- Hypothesis used: ε-abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: Erdős #936 ("are 2^n ± 1 and n! ± 1 powerful for only finitely many n?") — YES for both: n! ± 1 (indeed |x − n!| ≤ k, x powerful) by Cushing–Pascoe, 2^n ± 1 by CrowdMath; unconditional, effective.

### 10. Schinzel–Tijdeman: y²z³ = P(x) has finitely many solutions with yz ≠ 0 when P ∈ Q[x] has ≥ 3 simple roots
- Source: P. G. Walsh, "On a conjecture of Schinzel and Tijdeman", in Number Theory in Progress (Zakopane 1997), de Gruyter (1999) 577–582.
- Hypothesis used: abc over Q (via Langevin/Elkies-Belyi radical bound for polynomial values over Q).
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH — the Belyi-type argument for P ∈ Q[x] produces a rational function over Q, so only abc over Q is needed (as Walsh/Langevin state). If the cited proof instead invoked abc over the splitting field, AbcInequalityFields (fixed degree) covers it anyway.
- Now proved: Schinzel–Tijdeman conjecture (P(x) powerful only finitely often). Also "finitely many perfect powers among P(n)" for P with ≥ 3 simple zeros (Beukers, ABC-day slides; Wikipedia item).

### 11. Langevin's radical bound for polynomial values: rad(f(n)) ≫_ε |n|^{deg f − 1 − ε} (f ∈ Z[x] squarefree); for binary forms rad(F(m,n)) ≫ max(|m|,|n|)^{deg F − 2 − ε}
- Source: M. Langevin, "Cas d'égalité pour le théorème de Mason et applications de la conjecture (abc)", C. R. Acad. Sci. Paris Sér. I 317 (1993) 441–444.
- Hypothesis used: abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: the stated radical lower bounds with explicit constants. Corollary (Granville–Langevin conjecture, Mollin 2009 in Wikipedia list): rad(F(m,n)) ≫ max(|m|,|n|)^{deg F − 2 − ε} for squarefree binary forms. Corollary: Thue-type equations F(x,y) = m (deg F ≥ 3) have all solutions with max(|x|,|y|) ≪_ε |m|^{1/(deg F − 2) + ε} — polynomial in m (vs. Baker's exponential bounds).

### 12. Ideal Waring theorem g(k) = 2^k + ⌊(3/2)^k⌋ − 2 for all k ≥ k₀ (effective)
- Source: Waldschmidt, Lecture (above), §3.6: S. David observed that the Dickson–Pillai condition 3^k − 2^k⌊(3/2)^k⌋ ≤ 2^k − ⌊(3/2)^k⌋ − 2 follows from abc for k large; S. Laishram checked that Baker's explicit abc gives it for all k.
- Hypothesis used: ε-abc over Q (for large k); Baker's explicit abc (for all k).
- Discharged by: AbcInequalityRationals.
- Fidelity: PARTIAL/MATCH — MATCH for "all sufficiently large k, effectively" (abc gives ‖(3/2)^k‖ ≫_ε 3^{−εk}, far above (3/4)^k); the "for all k" version via Laishram needs Baker's explicit form, NOT in the announcement. Gap: the explicit k₀ from tower(3, 12n+90) is astronomically beyond the verified range k ≤ 471 600 000.
- Now proved: Mahler's ineffective theorem made effective: g(k) = I(k) for all k ≥ k₀ with k₀ explicit. Full ideal Waring still needs a finite but infeasible check.

### 13. Erdős–Woods conjecture (up to finitely many exceptions)
- Source: Langevin, C. R. Acad. Sci. Paris 317 (1993) (above) and Langevin 1992 preprint; Waldschmidt Lecture Conj. 12.
- Conditional statement: abc ⇒ there is k such that rad(x+i) = rad(y+i) for 0 ≤ i < k implies x = y, apart from finitely many pairs (k = 3 suffices under abc per Langevin).
- Hypothesis: abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: Erdős–Woods with an absolute k and finitely many (effectively bounded) exceptions. Logic consequence (Woods): the first-order theory of (N, S, ⊥) defines + and ×, which is what the conjecture was introduced for, modulo the finitely many exceptions.

### 14. Arithmetic-progression analogue (Shorey's question)
- Source: R. Balasubramanian, T. N. Shorey, M. Langevin, M. Waldschmidt, "On the maximal length of two sequences of integers in arithmetic progressions with the same prime divisors", Monatsh. Math. 121 (1996) 295–308.
- Conditional statement: abc ⇒ positive answer to Shorey's question (two APs of length k ≥ 5 with the same prime divisors termwise coincide, up to finitely many), per abstract and Langevin [Lan 1996].
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: as stated, effective.

### 15. Dressler gaps: consecutive integers with the same set of prime factors a < c satisfy c − a ≫_ε a^{1/2 − ε} (best possible)
- Source: T. Cochrane, R. E. Dressler, "Gaps between integers with the same prime factors", Math. Comp. 68 (1999) 395–401.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: the a^{1/2−ε} gap lower bound, explicit constants. Dressler's conjecture itself ("a prime lies strictly between a and c") is NOT implied: it would need primes in every interval of length a^{1/2−ε}, beyond even RH (≈ √a log a) and Baker–Harman–Pintz (a^{0.525}).

### 16. Luca: p^v − p^w = q^x − q^y has finitely many solutions (distinct primes p, q)
- Source: F. Luca, Indag. Math. (N.S.) 14 (2003) (title not verified; listed on Nitaj's consequences page as "Diophantine equation p^v − p^w = q^x − q^y") (citation partly unverified).
- Hypothesis: abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: as stated (finiteness, effective).

## B. Powerful, squarefree and power-free values

### 17. No three consecutive powerful numbers, up to finitely many (Erdős #364, Mollin–Walsh)
- Source: erdosproblems.com #364 ("The abc conjecture implies there are only finitely many such triples"); Waldschmidt Lecture §7; Nitaj page item 7; R. A. Mollin, P. G. Walsh, "On powerful numbers", Internat. J. Math. Math. Sci. 9 (1986) 801–806 (conjecture).
- Hypothesis: ε-abc over Q (apply to n² − 1 = (n−1)(n+1) with n−1, n, n+1 powerful: rad ≤ (n³)^{1/2}).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: finitely many triples of consecutive powerful numbers, all below an explicit bound (numerically none below 7.38·10²⁸ per OEIS A076445). Erdős #364 thus reduces to a finite (astronomical) check.

### 18. 2-full n with n + 1 3-full: finitely many (Erdős #366)
- Source: erdosproblems.com #366 (comment by D. Turturean: ABC ⇒ finitely many).
- Hypothesis: ε-abc over Q (rad(n(n+1)) ≤ n^{1/2}·n^{1/3}). Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: only finitely many n (known: 8, 12167) — effective.

### 19. Coprime arithmetic progressions of r-full numbers (Erdős #937)
- Source: A. Bajpai, M. A. Bennett, T. H. Chan, "Arithmetic progressions in squarefull numbers" (arXiv:2302.03113, 2023; title as indexed; published version not verified); erdosproblems.com #937.
- Conditional statement: abc ⇒ only finitely many 3-term APs of pairwise coprime r-full numbers for r ≥ 4, and (abc ⇒) Erdős's conjectures on such progressions "in a somewhat nontrivial way" (abstract).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: Erdős's r ≥ 4 conjecture (finitely many coprime 3-term r-full progressions); with BBC's unconditional constructions this settles the r ≥ 4 case of Erdős #937's family.

### 20. Powerful part of consecutive products (Erdős #935, third question)
- Source: erdosproblems.com #935, citing [Fe26] ("it is similarly noted that the ABC conjecture implies a positive answer to the third question") (citation [Fe26] unverified — appears to be a 2026 AI-assisted note).
- Conditional statement: abc ⇒ for ℓ ≥ 2, Q₂(n(n+1)···(n+ℓ))/n^{ℓ+1} → 0, Q₂ = powerful part.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH (one-line abc application). Now proved: the third question of #935.

### 21. Granville: asymptotic count of squarefree values of polynomials
- Source: A. Granville, "ABC allows us to count squarefrees", Internat. Math. Res. Notices 1998 no. 19, 991–1009, DOI 10.1155/S1073792898000592.
- Conditional statement: for f ∈ Z[x] without repeated factors, #{n ≤ N : f(n) squarefree} ~ c_f N (c_f the product of local densities); also squarefree values of binary forms.
- Hypothesis: abc over Q (via Langevin's radical bound, a Belyi-type argument over Q).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: squarefree-value asymptotics for all squarefree f ∈ Z[x] of every degree (unconditionally known only for deg ≤ 3, Hooley/Erdős, and some deg-4/binary-form cases by Helfgott, Browning). Includes: n² + 1 ... (already known), and e.g. x⁴ + 2, x^d + 2 for all d. Error term not given.

### 22. Squarefree integers in very short intervals [X, X + X^ε]
- Source: Granville, IMRN 1998 (above), as reported by later literature (arXiv:2401.13981 and Wikipedia).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: for every ε > 0, every interval [X, X + X^ε] with X ≥ X₀(ε) contains a squarefree integer (unconditional record ≈ X^{1/5+ε} Filaseta–Trifonov).

### 23. Squarefree values of multivariable polynomials: density = product of local densities
- Source: B. Poonen, "Squarefree values of multivariable polynomials", Duke Math. J. 118 (2003) 353–373, arXiv:math/0203292.
- Hypothesis: abc over Q (only through Granville's one-variable result).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: for f ∈ Z[x₁,...,x_n] squarefree as a polynomial, the density (in Poonen's box sense) of x ∈ Z^n with f(x) squarefree equals ∏_p (1 − c_p/p^{2n}). Consequence noted by Poonen: e.g. density of squarefree discriminants in natural families.

### 24. Power-free values: f(n) is k-free for a positive proportion / with the expected density (k ≥ 2)
- Source: Langevin, C. R. Acad. Sci. Paris 317 (1993) (power-free values) [Nitaj item 15]; Granville IMRN 1998.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: expected densities of k-free values of every polynomial without repeated factors.

### 25. Infinitely many squarefree values of (x^n − 1)/(x − 1)
- Source: J. Browkin, "The abc-conjecture", in Number Theory (R. P. Bambah, V. C. Dumir, R. J. Hans-Gill eds.), Trends in Mathematics, Birkhäuser (2000) 75–105, p. 10 (as cited by Wikipedia).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: for each base x ≥ 2... (as stated in Browkin: the repunit-type values are squarefree for infinitely many n). (Statement precision: from secondary source.)

### 26. Number of fields Q(√f(n)): conjecture of Cutter–Granville–Tucker
- Source: P. Cutter, A. Granville, T. J. Tucker, "The number of fields generated by the square root of values of a given polynomial", Canad. Math. Bull. 46 (2003) 71–79, DOI 10.4153/CMB-2003-007-0.
- Conditional statement: abc ⇒ their Conjecture 1 on #{distinct Q(√f(n)) : |n| ≤ N} (asymptotic ~ c_f N for deg f ≥ 3 etc.); A_f(D) ≪ D^{1/2+o(1)} for deg f ≥ 4.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: their Conjecture 1.

### 27. Blocks of consecutive integers: greatest prime factor, ω, greatest squarefree factor, m-th-power-free part (abc-conditional bounds)
- Source: T. N. Shorey, R. Tijdeman, "Arithmetic properties of blocks of consecutive integers", in From Arithmetic to Zeta-Functions, Springer (2016), DOI 10.1007/978-3-319-28203-9_27, arXiv:1612.05438.
- Conditional statements: survey of abc-conditional lower bounds for P, ω, the squarefree kernel and m-th-power-free part of n(n+1)···(n+k−1); plus "explicit abc ⇒ Erdős–Woods for each k > 2".
- Discharged by: AbcInequalityRationals.
- Fidelity: MATCH for the ε-abc results; PARTIAL for the Erdős–Woods-for-every-k > 2 statement, which assumes Baker's *explicit* abc (c < (6/5) rad (log rad)^ω/ω!) — not in the announcement (ε-abc gives Langevin's k = 3 with finitely many exceptions, #13).
- Now proved: the ε-abc bounds of the survey. (Moved out: S. Salami, arXiv:1707.05349, powerful values over number fields, assumes a quantitative *Vojta* conjecture — Part III scope.)

## C. Wieferich primes, Lucas sequences, primitive divisors

### 28. Infinitely many non-Wieferich primes to every base a ≥ 2 (≫ log x of them up to x)
- Source: J. H. Silverman, "Wieferich's criterion and the abc-conjecture", J. Number Theory 30 (1988) 226–237.
- Hypothesis: ε-abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: for every a ≥ 2, #{p ≤ x : a^{p−1} ≢ 1 mod p²} ≫_a log x, with explicit constants. (Wikipedia/Waldschmidt: "known only if one assumes abc".) First unconditional proof that infinitely many primes are non-Wieferich (base 2).

### 29. Non-Wieferich primes in arithmetic progressions p ≡ 1 mod k (≫ log x / log log x, then ≫ log x)
- Source: H. Graves, M. R. Murty, "The abc conjecture and non-Wieferich primes in arithmetic progressions", J. Number Theory 133 (2013) 1809–1813; Y.-G. Chen, Y. Ding, "Non-Wieferich primes in arithmetic progressions", Proc. AMS 145 (2017) 1833–1836 (+ corrigendum 2018); Y. Ding, "Non-Wieferich primes under the abc conjecture", C. R. Math. Acad. Sci. Paris 357 (2019) 483–486, DOI 10.1016/j.crma.2019.05.007. (Graves–Murty title from memory + venue verified via Ding/Graves–Weiss; treat title as unverified.)
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: for every a ≥ 2 and k ≥ 2, ≫ log x non-Wieferich primes p ≤ x with p ≡ 1 mod k.

### 30. Non-Wieferich places in number fields (fixed bases)
- Source: H. Graves, B. Weiss, "The abc conjecture implies infinitely many non-Wieferich places for fixed bases in number fields", arXiv:2503.19144 (2025).
- Hypothesis: abc over the number field K (fixed K). Discharged by: AbcInequalityFields (SharpInequalityAt [K:Q], disc term constant for fixed K). Fidelity: MATCH (assuming the paper uses the standard fixed-field abc; uniform-in-K form not needed for fixed bases).
- Now proved: analogues of Graves–Murty and Ding for non-Wieferich places in every number field; Ding's bound for all bases in rings of integers of imaginary quadratic fields with 31 explicit exceptions.

### 31. Lucas non-Wieferich primes in progressions p ≡ ±1 mod k
- Source: K. Anitha, I. Mumtaj Fathima, A. R. Vijayalakshmi, "Lucas non-Wieferich primes in arithmetic progressions and the abc conjecture", arXiv:2101.04901 (v5 2022).
- Hypothesis: "abc conjecture for number fields" (real/imaginary quadratic field of the Lucas sequence; fixed field). Discharged by: AbcInequalityFields. Fidelity: MATCH (fixed quadratic field).
- Now proved: ≫ log x Lucas non-Wieferich primes p ≤ x with p ≡ ±1 mod k.

### 32. Elliptic non-Wieferich primes (CM curves j = 0, 1728) and over number fields
- Source: Silverman 1988 (above), Theorem 2 (elliptic analogue, cited as [Sil88, Thm 2] in Kühn–Müller); U. Kühn, J. S. Müller, "A height inequality for rational points on elliptic curves implied by the abc-conjecture", arXiv:1210.6543 (2012).
- Hypothesis: Silverman: abc over Q / over the CM field; Kühn–Müller: uniform abc over number fields in Mochizuki's form (bounded degree, log-different + log-conductor with coefficient 1+ε).
- Discharged by: AbcInequalityRationals; AbcInequalityFields (a) — Mochizuki's bounded-degree form is exactly SharpInequalityAt d (log-different of Q(x) ≤ root discriminant term).
- Fidelity: MATCH.
- Now proved: Kühn–Müller's height inequality for rational points on elliptic curves (coordinates constrained in terms of conductor) and the generalized elliptic non-Wieferich theorem.

### 33. Greatest prime factor of Lucas/Lehmer terms: P(u_n) ≫_ε n^{2−ε}; in particular P(2^n − 1) ≫ n^{2−ε}
- Source: M. R. Murty, S. Wong, "The ABC conjecture and prime divisors of the Lucas and Lehmer sequences", in Number Theory for the Millennium III, A K Peters (2002) 43–54 (venue from Murty's web copy; pages unverified).
- Hypothesis: abc over Q (Lucas sequences with rational integer parameters; Lehmer via Q(√…) handled over Q per the paper) — if a quadratic-field abc is used, AbcInequalityFields covers it.
- Discharged by: AbcInequalityRationals (+ Fields). Fidelity: MATCH.
- Now proved: P(2^n − 1) ≥ c(ε) n^{2−ε} (Stewart 2013 proved only n·exp(log n/104 log log n)); same for all non-degenerate Lucas and Lehmer sequences. Erdős's 1965 conjecture P(2^n−1)/n → ∞ in the strong form.

### 34. Finitely many powerful terms in Lucas sequences (positive discriminant) and negative discriminant
- Source: P. Ribenboim, G. Walsh, "The ABC conjecture and the powerful part of terms in binary recurring sequences", J. Number Theory 74 (1999) 134–147; K. Yabuta, Fibonacci Quart. 45 (2007) (negative discriminant extension; title unverified).
- Discharged by: AbcInequalityRationals (+ AbcInequalityFields for the quadratic-field step if used). Fidelity: MATCH.
- Now proved: every non-degenerate Lucas sequence U_n, V_n has only finitely many powerful terms; in particular finitely many powerful Fibonacci numbers, effectively.

### 35. Primitive prime divisors in arithmetic dynamics (dynamical Zsigmondy)
- Source: C. Gratton, K. Nguyen, T. J. Tucker, "ABC implies primitive prime divisors in arithmetic dynamics", Bull. London Math. Soc. 45 (2013) 1194–1208, arXiv:1208.2989.
- Conditional statement: if abc holds for the number field K, then for φ ∈ K(x) of degree ≥ 2 (with conditions: 0 not preperiodic, φ not of the form x^d-twist ...) and α with infinite orbit, φ^n(α) has a primitive prime divisor for all but finitely many n; also a squarefree primitive prime divisor version.
- Hypothesis: abc over a fixed number field K. Discharged by: AbcInequalityFields (a)/(b) at d = [K:Q]. Fidelity: MATCH.
- Now proved: the dynamical Zsigmondy finiteness for all such (φ, α) over all number fields; effective.

### 36. Uniform dynamical Zsigmondy bounds for unicritical polynomials
- Source: N. R. Looper, "The abc-conjecture implies uniform bounds on dynamical Zsigmondy sets", arXiv:1711.01507 (2017); Nitaj page lists Trans. Amer. Math. Soc. 373 (2020) (venue not independently verified).
- Hypothesis: abc over number fields (fixed K, uniform over the family x^d + c).
- Discharged by: AbcInequalityFields. Fidelity: MATCH.
- Now proved: the Zsigmondy set of 0 under x^d + c (c ∈ K) is bounded uniformly in c (depending on d and K).

## D. Elliptic curves (Szpiro family)

### 37. Lang's conjecture on canonical heights: ĥ(P) ≥ c(K) log|N Δ_{E/K}| for non-torsion P ∈ E(K)
- Source: M. Hindry, J. H. Silverman, "The canonical height and integral points on elliptic curves", Invent. Math. 93 (1988) 419–450.
- Conditional statement: ĥ(P) ≥ c(d, σ) log|N_{K/Q}Δ_{E/K}| where c depends on [K:Q] and an upper bound σ for the Szpiro ratio σ_{E/K} = log|NΔ|/log|N f|; Szpiro ⇒ Lang.
- Hypothesis: Szpiro ratio bounded.
- Discharged by: SzpiroConjecture (OverRationals for K = Q; OverField for fixed K).
- Fidelity: MATCH over Q (σ ≤ 6 + ε + c/log 11 for every E/Q, an absolute bound) and for every fixed K. PARTIAL for "uniform over all K of degree d": OverField has the extra root-discriminant term (6+ε)δ_K, so σ is bounded only in terms of d and δ_K.
- Now proved: Lang's height lower bound conjecture over Q (absolute constant) and over each number field (constant depending on K); explicit.
- Notes: Petsche, "Small rational points on elliptic curves over number fields", New York J. Math. 12 (2006) 257–268 (arXiv:math/0508160) gives polynomial-in-(d, σ) versions — now unconditional with σ ≲ 6 over Q.

### 38. Uniform bound for the number of integral points on minimal Weierstrass equations: #E(Z) ≤ C^{1+rank E(Q)}
- Source: Hindry–Silverman 1988 (above); also J. H. Silverman, "A quantitative version of Siegel's theorem: integral points on elliptic curves and Catalan curves", J. reine angew. Math. 378 (1987) 60–100 [Nitaj item 26: Lang's integral point conjecture].
- Hypothesis: Szpiro ratio bounded (+ Lang height bound from #37).
- Discharged by: SzpiroConjecture. Fidelity: MATCH (Q; fixed K).
- Now proved: Lang's conjecture that the number of integral points on a quasi-minimal model of E/Q is ≤ C^{1+rank}, C absolute (Q) / C(K) (fixed K).

### 39. Modified Szpiro and abc are equivalent (Oesterlé), so all of A–C also follow from SzpiroConjecture
- Source: J. Oesterlé, "Nouvelles approches du 'théorème' de Fermat", Sém. Bourbaki 1987/88 exp. 694, Astérisque 161–162 (1988) 165–186.
- Note: SzpiroConjecture.OverRationals contains max(|c₄|³, c₆²) ≪ N^{6+ε}, i.e. modified Szpiro; Oesterlé's equivalence gives abc over Q (with rad^{1.2+ε}-type exponent from the plain Szpiro direction; full abc from modified Szpiro). Consistency check: the announcement's two statements are mutually consistent (both are in the announcement).
- Fidelity: MATCH. Now proved: Szpiro (|Δ_min| ≪ N^{6+ε}), modified Szpiro, Oesterlé's rad^{6/5+ε} consequence — all explicit.

### 40. Hall's conjecture-type and polynomial bounds for elliptic curves of given conductor: |Δ_min| ≤ κ(ε) N^{6+ε}, hence effective Shafarevich over Q with polynomial bounds
- Source: classical; Brumer–Silverman, "The number of elliptic curves over Q with conductor N", Manuscripta Math. 91 (1996) 95–102 (unconditional N^{1/2+ε}); Chan–Koymans (next entry).
- Discharged by: SzpiroConjecture (OverRationals). Fidelity: MATCH (direct).
- Now proved: all E/Q of conductor N have minimal discriminant, c₄³ and c₆² bounded by κ(ε)N^{6+ε}, explicit — a polynomial-height effective Shafarevich theorem over Q (Baker-method bounds are exponential).

### 41. Asymptotic count of elliptic curves over Q by minimal discriminant (power saving)
- Source: S. Chan, P. Koymans, "Counting elliptic curves by discriminant", arXiv:2611.31390 (Nov 2026).
- Conditional statement: assuming abc, #{E/Q : |Δ_min(E)| ≤ X} has an asymptotic formula with power-saving error; unconditionally only for c₄ ≤ X^{8/3−δ}.
- Hypothesis: abc over Q, used to bound c₄ ≪ X^{2+ε} near the cusp c₄³ = c₆² (modified Szpiro).
- Discharged by: AbcInequalityRationals or SzpiroConjecture.OverRationals. Fidelity: MATCH.
- Now proved: the full power-saving asymptotic for elliptic curves ordered by minimal discriminant.

### 42. Frey's height conjecture: Faltings height h_F(E) ≤ (1/2 + ε) log N_E + C(ε)
- Source: Frey's conjecture (G. Frey, "Links between solutions of A − B = C and elliptic curves", in Number Theory (Ulm 1987), LNM 1380 (1989) 31–62 — venue from standard bibliographies, not independently verified; also "Links between elliptic curves and solutions of A−B=C", J. Indian Math. Soc. 51 (1987) 117–145, verified).
- Discharged by: SzpiroConjectureSharp (OverRationals: faltingsHeightInt W ≤ log B, B ≈ (36N)^{(1+ε)/(2(1−5ε))}). Fidelity: MATCH (direct; note faltingsHeightInt is −½ log(area of E(C)) for the integral model — equals the Faltings height for the minimal model up to the standard normalization constant).
- Now proved: h_F(E) ≤ (1/2 + O(ε)) log N + c(ε) for all E/Q, explicit.

### 43. Modular degree bound deg(φ_E : X₀(N) → E) ≪ N^{2+ε} (Frey / Mai–Murty "equivalent to abc")
- Source: Frey and Mai–Murty (the observation "an appropriate asymptotic bound on the modular degree is equivalent to the abc-conjecture" is quoted in A. Agashe, K. Ribet, W. Stein, "The modular degree, congruence number, and multiplicity one", arXiv:0810.5176); original Mai–Murty / Murty ("Bounds for congruence primes", Proc. Sympos. Pure Math. 66, 1999) references (citation unverified).
- Chain: deg φ = (N/(4π²))·L(Sym²E,1)/‖f‖-normalisation ≍ N · L(Sym²E, 1) · e^{2h_F(E)} up to bounded factors at bad primes (Shimura–Zagier formula); L(Sym²E,1) ≪ (log N)^{O(1)} unconditionally; #42 gives e^{2h_F} ≪ N^{1+ε}.
- Discharged by: SzpiroConjectureSharp [+ chain]. Fidelity: MATCH VIA CHAIN (the direction "abc ⇒ degree bound" is the one Frey/Murty note; I have not re-checked the local factors at additive primes — flag for reader).
- Now proved: deg φ_E ≪_ε N^{2+ε} for all E/Q (Watkins' heuristics/data are consistent).

### 44. Tamagawa product c(E) ≪_ε N^{ε}
- Source: (direct in SzpiroConjectureSharp: c(E) ≤ (2k)^{2^k} B^{12/k}); classical consequence of Szpiro via c_p ≤ v_p(Δ) (Hindry, "Why is it difficult to compute the Mordell–Weil group?", in Diophantine Geometry, CRM Series 4, Ed. Norm. Pisa (2007) 197–219, uses such bounds — specific statement there not verified).
- Discharged by: SzpiroConjectureSharp. Fidelity: MATCH (direct).
- Now proved: ∏_p c_p(E) ≪_ε N^ε for E/Q.

### 45. Tate–Shafarevich bound |Ш(E)| ≪ N^{1/2+ε} (Goldfeld–Szpiro–Mai–Murty)
- Source: D. Goldfeld, L. Szpiro, "Bounds for the order of the Tate–Shafarevich group", Compositio Math. 97 (1995) 71–87.
- Hypothesis used: BSD formula (|Ш| expressed via L-value, regulator, Ω, Tamagawa) + Szpiro.
- Discharged by: SzpiroConjectureSharp only partly.
- Fidelity: PARTIAL — for rank-0 curves where BSD's formula is known up to bounded primes (Kolyvagin + Skinner–Urban/Kato-type results for many p) the Szpiro direction gives |Ш| ≪ N^{1/2+ε}·L(E,1)-bound; the general statement needs full BSD, NOT in the announcement. (Also, the exponent 1/2 was questioned; an LSU REU group argued N^{3/4+ε} — unverified.)
- Now proved: (partial) the Szpiro half of the equivalence; the |Ш| bound only modulo BSD.

## E. Squarefree gaps and further Erdős problems (from erdosproblems.com scan of all 621 number-theory pages)

### 46. Squarefree gaps s_{n+1} − s_n ≪_ε s_n^ε (Erdős #208, first question)
- Source: Granville IMRN 1998 (above); erdosproblems.com #208 ("Granville [Gr98] showed that s_{n+1} − s_n ≪_ε s_n^ε ... follows from the ABC conjecture").
- Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: Erdős #208 first part. (Second part, (1+o(1))(π²/6) log s/log log s, NOT implied.)

### 47. Moments of squarefree gaps: lim (1/x) Σ_{s_n ≤ x} (s_{n+1} − s_n)^α exists for every α ≥ 0 (Erdős #145)
- Source: Granville IMRN 1998; erdosproblems.com #145 ("Granville [Gr98] proved that this follows (for all α ≥ 0) from the ABC conjecture"; unconditional record α ≤ 3.75, Chan).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: Erdős #145 in full.

### 48. P(n! + 1) > (1 + o(1)) n log n (Erdős #977 context)
- Source: Murty–Wong 2002 (above), as cited on erdosproblems.com #977 (unconditional best: limsup P(n!+1)/n ≥ 1 + 9 log 2, Lai 2021).
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: the greatest prime factor of n! + 1 exceeds (1+o(1)) n log n.

## F. Number-field abc: Mordell, Roth, Siegel, Vojta for curves

### 49. Effective Mordell (Faltings with an explicit height bound) over every number field
- Source: N. D. Elkies, "ABC implies Mordell", Internat. Math. Res. Notices 1991 no. 7, 99–109, DOI 10.1155/S1073792891000144.
- Conditional statement: abc over K ⇒ for every curve C/K of genus ≥ 2, C(K) is finite; effective abc ⇒ effective height bound (via a Belyi map f : C → P¹ defined over K... composed so that points of C(K) map to x ∈ K with controlled radical: h(x) ≤ (1+ε)rad_K(x)+O(1) contradicts ramification).
- Hypothesis used: abc for the fixed field K (Elkies's form: h ≤ (1+ε) rad + O_{K,ε}(1)); for the effective version, an explicit O_{K,ε}(1). Belyi's map is defined over K, but rational points of C map to K-rational points, so only abc over K is used.
- Discharged by: AbcInequalityFields (a) with d = [K:Q] (disc term constant for fixed K; constant explicit).
- Fidelity: MATCH (effective).
- Now proved: **effective Mordell**: for every number field K and curve C/K of genus ≥ 2, the points of C(K) have height bounded by an explicit (computable) function of K, C, Belyi data. (Consistent with Part III's EffectiveMordell; this is an independent derivation route.)

### 50. Roth's theorem, effective; with an explicit ε(q) refinement
- Source: E. Bombieri, "Roth's theorem and the abc-conjecture", preprint ETH Zürich (1994); M. van Frankenhuysen (van Frankenhuijsen), "The ABC conjecture implies Roth's theorem and Mordell's conjecture", Mat. Contemp. 16 (1999) 45–72 (full proof); Waldschmidt Lecture §6.
- Conditional statement: abc over K = Q(α) ⇒ |α − p/q| > q^{−2−ε} for q ≥ q₀(α, ε), with q₀ effective if abc is effective; Bombieri: abc (with suitable ε-dependence of the constant) ⇒ ε can be replaced by κ(α)(log q)^{−1/2}(log log q)^{−1}.
- Hypothesis used: abc over the number field Q(α) (fixed degree); for Bombieri's refinement, a constant C(ε) growing at most like exp(O(1/ε)) or so.
- Discharged by: AbcInequalityFields (a)/(b) with d = deg α.
- Fidelity: MATCH for **effective Roth** (fixed ε). PARTIAL for Bombieri's (log q)^{−1/2} refinement: the announcement's constant C(d, ε) = 2^2^((d+3)!^160 (n+2)²) is doubly exponential in (1/ε)², which only yields ε(q) ≈ (log log log q)^{−1/2}-type savings, not (log q)^{−1/2}.
- Now proved: **effective Roth theorem** for every algebraic α: all p/q with |α − p/q| < q^{−2−ε} have q ≤ q₀(α, ε) explicit. Consequences: effective Thue for all degrees with polynomial-type bounds (via #11), effective irrationality measure 2 + ε for every algebraic irrational. (Matches Part III's EffectiveRoth; the abc route gives it independently.) Note also K. Müller, M. Taktikos, "From ABC to effective Roth and Ridout constants for cubic roots", arXiv:2601.11376 (2026): explicit Roth/Ridout constants for cube roots from an effective abc — now unconditional with the announcement's constants (numerical values astronomically larger than theirs if they assumed small constants).

### 51. Effective Siegel theorem for S-integral points on curves, with explicit dependence on S
- Source: A. Surroca, "Siegel's theorem and the abc conjecture", Riv. Mat. Univ. Parma (7) 3* (2004) 323–332, arXiv:math/0408168; A. Surroca, "Sur l'effectivité du théorème de Siegel et la conjecture abc", J. Number Theory 124 (2007) 267–290, arXiv:math/0501285 (converse: effective Siegel with good S-dependence ⇒ abc).
- Hypothesis used: effective abc over a number field (fixed K) with explicit constants.
- Discharged by: AbcInequalityFields (a)/(b). Fidelity: MATCH.
- Now proved: explicit height bound for S-integral points on every affine curve of genus ≥ 1 or with ≥ 3 points at infinity, polynomial in the S-data as in Surroca. Combined with Surroca 2007 the equivalence shows the announcement's two statements are consistent.

### 52. Vojta's height inequality for curves (algebraic points of bounded degree)
- Source: M. van Frankenhuijsen, "The ABC conjecture implies Vojta's height inequality for curves", J. Number Theory 95 (2002) 289–302; S. Mochizuki, "Arithmetic elliptic curves in general position", Math. J. Okayama Univ. 52 (2010) 1–28, Thm 2.1 (uniform abc over number fields of bounded degree ⇒ Vojta's height conjecture for curves with log-different term) (Mochizuki venue from standard bibliographies; cited as [Moc10, Thm 2.1] in Kühn–Müller arXiv:1210.6543).
- Conditional statement: for a smooth projective curve X over a number field, canonical divisor K_X, D reduced: for algebraic points P of degree ≤ d not in D, h_{K_X(D)}(P) ≤ (1+ε)(d(P) + N_D(P)) + C(X, D, d, ε), d(P) the log root discriminant of K(P).
- Hypothesis used: uniform abc with root-discriminant term, coefficient (1+ε) on both radical and discriminant, constant depending only on the degree (Mochizuki's form = Vojta 5.2.6 for P¹ − {0,1,∞} with bounded degree).
- Discharged by: AbcInequalityFields (a) SharpInequalityAllDegrees (the d-indexed family), possibly with AbcInequalityRelative (a) for relative degree bookkeeping.
- Fidelity: MATCH — the announced (a) is literally this "uniform abc of bounded degree".
- Now proved: **Vojta's conjecture for curves, algebraic points of bounded degree, with discriminant term, effective**. This is a hub: every "Vojta for curves ⇒" result in Part III's scope becomes a theorem. (Cross-noted to Part III.)

### 53. Erdős–Ulam: no dense rational distance set in the plane
- Source: H. Pasten, "Definability of Frobenius orbits and a result on rational distance sets", Monatsh. Math. 182 (2017) 99–126, DOI 10.1007/s00605-016-0973-2.
- Hypothesis used: abc conjecture (form — over Q or over number fields — not verified from the paper; keywords only). Either form at fixed field is in the announcement.
- Discharged by: AbcInequalityRationals / AbcInequalityFields.
- Fidelity: MATCH (pending check of the exact abc form; any fixed-field form is covered).
- Now proved: **the Erdős–Ulam problem has a negative answer**: no dense subset of R² has all pairwise distances rational. (Shaffaf and Tao had derived this from Bombieri–Lang — Part III's scope.)

### 54. Asymptotic Fermat over number fields: for K with ζ₃ ∉ K, a^p + b^p = c^p has only trivial solutions in K for p ≥ B_K
- Source: J. Browkin, "The abc-conjecture for algebraic numbers", Acta Math. Sin. (Engl. Ser.) 22 (2006) 211–222, DOI 10.1007/s10114-005-0624-3; stated as a consequence in N. Freitas, A. Kraus, S. Siksek, "Class field theory, Diophantine analysis and the asymptotic Fermat's Last Theorem", arXiv:1902.07798, and in E. Ozman, S. Siksek, arXiv:2003.11289 ("S-unit equations and the asymptotic Fermat conjecture over number fields").
- Hypothesis used: abc over the fixed field K.
- Discharged by: AbcInequalityFields. Fidelity: MATCH.
- Now proved: **asymptotic FLT over every number field K not containing ζ₃**, with B_K explicit (effective) — previously known only for special K (Freitas–Siksek totally real with conditions) or under Langlands-programme conjectures (Şengün–Siksek, ineffective). Same for a^p + b^p = c^p generalized-coefficient versions over K.

### 55. Granville–Stark: class number lower bound and no Siegel zeros for L(s, (−d/·))
- Source: A. Granville, H. M. Stark, "ABC implies no 'Siegel zeros' for L-functions of characters with negative discriminant", Invent. Math. 139 (2000) 509–523 (PDF read: wstein.org mirror); C. Táfula, "On Landau–Siegel zeros and heights of singular moduli", Acta Arith. 201 (2021) 1–28, arXiv:1911.07215.
- Conditional statement: the *uniform abc for number fields* — for all ε > 0, a + b + c = 0 in any number field K: H(a,b,c) ≪_ε (Δ_K^{1/[K:Q]} N_K(a,b,c))^{1+ε}, implied constant independent of K — gives h(−d) ≥ (π/3 + o(1)) (√d/log d) Σ_{reduced (a,b,c)} 1/a, hence no Siegel zeros; Táfula sharpens to L(β, χ_D) ≠ 0 for β ≥ 1 − (√5φ + o(1))/log|D|.
- Hypothesis used: uniform abc with coefficient (1+ε) on BOTH the root discriminant and the radical and a constant independent of the field, applied in the Hilbert class field (degree ≍ h(−d) → ∞). GS remark: replacing Δ_K by Δ_K^A still gives "analogous, though slightly weaker, results".
- Discharged by: AbcInequalityFields (c) / AbcInequalityRelative (c) — the only all-degree forms in the announcement: h ≤ (1+ε) rad + B(ε) δ_K + C(ε)(1 + log[K:Q])^{E(ε)}, E(ε) = 2^{2^13(t+2)}. Slope-2 form (b) is useless here (2 · 5/6 > 1 breaks the GS absorption step).
- Fidelity: PARTIAL. Running the GS proof with form (c): the radical of (γ₂³, γ₃², 1728) is ≤ H^{5/6}, (1+ε)(5/6) < 1 so it absorbs; δ_K ≍ ½ log d contributes B(ε) log d; the new term contributes C(ε)(log h(−d))^{E} ≪ (log d)^{E}. Result: (π√d/h) Σ 1/a ≪ (log d)^{E}, i.e.
  **h(−d) ≫ √d/(log d)^{E}, effectively, E = 2^{2^{14}}** (t = 0), equivalently L(1, χ_{−d}) ≫ (log d)^{−E} and 1 − β ≫ (log d)^{−E−2} for real zeros. This is NOT "no Siegel zeros" (which needs 1 − β ≫ 1/log d) but is an effective polylogarithmic Siegel theorem (Siegel gives d^{−ε} ineffectively; Goldfeld–Gross–Zagier gives only h ≫ log d effectively). (Own adaptation of GS's proof — the step should be checked by the reader.)
- Now proved: effective h(−d) ≫ √d/(log d)^{2^{16384}}, explicit constant; GS's precise constant and Siegel-zero exclusion NOT obtained from the abc route. (No-Siegel-zero itself is in Part II's scope via ExtendedRiemannHypothesis if ERH covers Dirichlet L-functions.)

### 56. Euler's idoneal numbers: the list is effectively determinable
- Source: Granville–Stark 2000 (above), introduction: an explicit uniform abc "would determine all of Euler's convenient numbers (numeri idonei)".
- Chain: n idoneal ⇒ the form class group of discriminant −4n has exponent ≤ 2 ⇒ h(−4n) = 2^{ω(n)+O(1)} ≤ n^{o(1)}; entry 55's effective bound h(−4n) ≫ √n/(log n)^E then bounds n explicitly.
- Discharged by: AbcInequalityFields (c) [+ #55 chain].
- Fidelity: MATCH VIA CHAIN (the weaker PARTIAL bound of #55 suffices here, since 2^{ω(n)} is subpolynomial).
- Now proved: Euler's idoneal numbers are finite with an explicit bound (finiteness was Chowla, ineffective; Weinberger: at most one more beyond the 65 known, and none under GRH — Part II). Completeness of the 65-list itself needs the astronomically large check or GRH (Part II).

### 57. Effective solution of the class number problem for imaginary quadratic fields for every h
- Source: Granville–Stark 2000 (Theorem 1 with explicit constants "could be given explicitly"); chain via #55.
- Discharged by: AbcInequalityFields (c) [+ #55 chain]. Fidelity: MATCH VIA CHAIN (PARTIAL bound suffices).
- Now proved: for every h, all imaginary quadratic fields with class number h have |d| ≤ D(h) with D(h) = (h (log h)^{E'})² explicitly (polynomial in h, versus Goldfeld–Gross–Zagier's exponential-type effective bound).

## G. Class groups, units, Iwasawa theory

### 58. Many imaginary quadratic fields with an element of order g in the class group: ≫ x^{1/2 + 1/g}
- Source: M. R. Murty, "The abc conjecture and exponents of class groups of quadratic fields", in Number Theory (Tiruchirapalli 1996), Contemp. Math. 210 (1998) 85–95, DOI 10.1090/conm/210/02785 (title/venue verified via later citations).
- Hypothesis: abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: for fixed g ≥ 3, #{imaginary quadratic K : |d_K| ≤ x, Cl(K) has an element of order g} ≫_g x^{1/2+1/g} (unconditional results give x^{1/2+1/g−ε}-type or smaller exponents; Murty later removed abc for a weaker count).

### 59. Explicit fundamental system of units of real bicyclic biquadratic fields (all but finitely many in the family)
- Source: S. Katayama, "The abc conjecture and the fundamental system of units of certain real bicyclic biquadratic fields", Proc. Japan Acad. Ser. A 75 (1999) (pages not verified).
- Hypothesis: abc over Q. Discharged by: AbcInequalityRationals. Fidelity: MATCH.
- Now proved: Katayama's explicit triple of units is a fundamental system for all but finitely many fields of his parametric family; exceptions effectively bounded.

### 60. Real quadratic fields are p-rational for infinitely many p (Greenberg-conjecture context)
- Source: H. Ichimura, Proc. Amer. Math. Soc. 126 (1998) (note on Greenberg's conjecture and the abc conjecture; exact title not verified); consequence as stated in C. Maire, M. Rougnant (arXiv:1903.11271): "for any real quadratic field K, if the generalized abc-conjecture holds in K, then the set of primes p for which K is p-rational is infinite".
- Hypothesis: abc over the fixed real quadratic field K. Discharged by: AbcInequalityFields (d = 2). Fidelity: MATCH.
- Now proved: every real quadratic field is p-rational for infinitely many primes p (and hence, by the standard p-rationality ⇒ λ_p = μ_p = 0 implication for totally real fields — not re-checked here — Greenberg's conjecture holds for K at infinitely many p).

## H. Short intervals and powerful numbers (continued)

### 61. Powerful and k-full numbers in short intervals
- Source: T. H. Chan, "A note on powerful numbers in short intervals", arXiv:2207.08874 (2022).
- Conditional statement: abc ⇒ #{squarefull n ∈ (x, x+y]} ≪ y/(log y)^{1+ε}·(uniformly), and #{k-full n ∈ (x, x+y]} ≪ y^{(2+ε)/k} for k ≥ 3.
- Discharged by: AbcInequalityRationals. Fidelity: MATCH. Now proved: both uniform short-interval bounds.

## I. FourTermEquation (diagonal four-term equations)

### 62. Equal sums of like powers (Lander–Parkin–Selfridge, cases (2,2) and (3,1)): finitely many primitive solutions for k ≥ 7, k ≠ 8
- Source: L. J. Lander, T. R. Parkin, J. L. Selfridge, "A survey of equal sums of like powers", Math. Comp. 21 (1967) 446–459 (conjecture: a nontrivial Σ_{i≤m} a_i^k = Σ_{j≤n} b_j^k needs m + n ≥ k) (citation from memory — not re-verified in this round; search budget exhausted).
- Chain: x^k + y^k = z^k + w^k is Σ c_i x_i^k = 0 with c = (1,1,−1,−1); a two-term sub-sum vanishes iff the solution is trivial ({x,y} = {z,w} up to sign/order). Same for x^k + y^k + z^k = w^k with c = (1,1,1,−1). FourTermEquation then bounds N·h ≤ const (c fixed), so by Northcott only finitely many primitive solutions, effectively.
- Discharged by: FourTermEquation. Fidelity: PARTIAL vs. LPS (LPS predicts NO nontrivial solutions for k ≥ 5 in case (2,2) and k ≥ 5 in (3,1); the announcement gives finitely many, effectively bounded, for k ≥ 7, k ≠ 8; k = 5, 6, 8 not covered). MATCH for the Bombieri–Lang prediction on these Fermat-type surfaces (rational points off the lines are finite).
- Now proved: for k ≥ 7, k ≠ 8, x^k + y^k = z^k + w^k and x^k + y^k + z^k = w^k have only finitely many primitive nontrivial integer solutions, with explicit height bound (over every number field too). Euler's sum-of-powers conjecture for (3,1) becomes "finitely many counterexamples" for k ≥ 7, k ≠ 8.

### 63. Generalized Fermat curves with arbitrary coefficients: effective, coefficient-uniform height bound
- Statement in announcement (x₄ = 0 allowed): if c₁x^N + c₂y^N + c₃z^N = 0 over a number field F, xyz ≠ 0, N ≥ 7, N ≠ 8, then N h(x:y:z) ≤ h(c⁻¹) + A·rad(c) + B([F:Q])(1 + log|D_F|).
- Literature context: Darmon–Granville 1995 (finiteness for fixed coefficients and exponents via Faltings, ineffective).
- Fidelity: MATCH (direct; stronger than Darmon–Granville for N ≥ 7, N ≠ 8: effective and uniform in the coefficients through h(c⁻¹) and rad(c)).
- Now proved: effective Mordell for all diagonal Fermat curves of degree ≥ 7 (≠ 8) with coefficient-explicit bounds.

### 64. Asymptotic generalized Fermat over every number field, including fields containing ζ₃ (own chain)
- Chain: from #63, h(x) ≤ M(c, F)/N; heights of points of P²(F) of positive height are bounded below by δ_F > 0 (Northcott), so for N > M/δ_F every solution has height 0, i.e. x : y : z are roots of unity up to a common scalar.
- Discharged by: FourTermEquation [+ Northcott]. Fidelity: MATCH VIA CHAIN (one-line standard step).
- Now proved: for every number field F and nonzero c₁, c₂, c₃ ∈ F, for all N ≥ N₀(F, c) explicit, every solution of c₁x^N + c₂y^N + c₃z^N = 0 with xyz ≠ 0 has x : y : z given by roots of unity. Recovers #54 (Browkin/Freitas–Kraus–Siksek asymptotic FLT, ζ₃ ∉ K) and also describes the ζ₃ ∈ K case.

## J. PolynomialValues

### 65. Value sets of bounded-below binary polynomials have Landau size: ≪_f N/√(log N)
- Statement in announcement (FewValues): for every f ∈ Q[x,y] bounded below on Z², the number of distinct values of f on Z² in [−N, N] is ≪_f N/√log N.
- Literature: Landau (1908) / Bernays (1912) for positive definite binary quadratic forms (exact order N/√log N); Erdős–Mahler (1938) for binary forms of degree d ≥ 3 (order N^{2/d}). I could not locate (search budget exhausted) a paper stating this for all bounded-below polynomials as a conjecture or as conditional on abc — recorded as a direct statement only.
- Fidelity: MATCH (direct). Now proved: no bounded-below polynomial in two variables represents a positive proportion of integers, uniformly at the quadratic-form rate.

### 66. Sector Fueter–Pólya: polynomial bijections from lattice points of a sector (or {0 ≤ y ≤ αx}) to N are quadratic (and α rational)
- Statement in announcement (Sectors). Literature: Fueter–Pólya (1923) for the first quadrant; Vsemirnov, Nathanson ("Cantor polynomials for semigroup sectors", J. Algebra Appl. 13 (2014)) on sector analogues (citation from memory, unverified). Belongs to Part IV's Fueter–Pólya part, not counted twice.
- Fidelity: MATCH (direct). Now proved: every polynomial packing function of a lattice sector has degree 2; for the sector {y ≤ αx}, α must be rational.

## Near misses (NOT DISCHARGED or only partly)

- Granville–Stark "no Siegel zeros" / Táfula's 1 − (√5φ+o(1))/log|D| zero-free region — needs uniform abc with (1+ε) root-discriminant coefficient and field-independent constant; announcement's all-degree forms too weak (see #55). Conclusion available from ERH (Part II).
- Bombieri's Roth refinement ε(q) = κ(log q)^{−1/2}(log log q)^{−1} — needs C(ε) ≲ exp(O(1/ε)); announcement's C(d,ε) is doubly exponential in (1/ε)² (#50).
- Laishram: ideal Waring g(k) = I(k) for ALL k — needs Baker's explicit abc (#12).
- Nagell–Ljunggren (x^n−1)/(x−1) = y^q and Goormaghtigh's conjecture complete lists — need Baker's explicit abc (Waldschmidt Lecture §5, ref [39]).
  - Correction: for Goormaghtigh only the complete list needs Baker's explicit abc; finiteness of solutions for every n ≥ 3 follows from ε-abc (AbcImpliesGoormaghtighFiniteness), and the announced explicit abc gives an explicit but unsearchable box.
- Erdős–Woods for every k > 2 (Shorey–Tijdeman 2016) and Erdős #850 (rad(x+i) = rad(y+i), i = 0,1,2 ⇒ x = y) — need Baker's strong/explicit abc.
- Strong Hall conjecture |x³ − y²| ≫ |x|^{1/2} (no ε) — does not follow from abc.
- Goldfeld–Szpiro |Ш(E)| ≪ N^{1/2+ε} — needs BSD (#45).
- Dressler's conjecture (prime between consecutive integers with same prime factors) — needs prime gaps ≤ a^{1/2−ε} (#15).
- Erdős #208 second part (squarefree gaps ≤ (1+o(1))(π²/6) log s/log log s) — beyond abc.
- Lander–Parkin–Selfridge "no solutions" (vs. finitely many) and the degrees k = 5, 6, 8 in FourTermEquation (#62).
- Browkin–Brzeziński n-conjecture (abc for n > 3 terms) and R. Zhang's abcd conjecture (Publ. Math. Besançon 2024; dynamical uniform boundedness, dynamical Lang) — only the diagonal four-term case is in the announcement.
- Robert–Stewart–Tenenbaum refined abc (c < rad·exp(4√(3 log rad/log log rad)(1+o(1)))) and Baker's (log rad)^ω/ω! form — consequences (e.g. sharp counts of abc-hits) not discharged.
- Uniform-in-K (degree d) versions of Lang's height lower bound / Petsche's polynomial torsion bound — the field Szpiro has the extra (6+ε)δ_K term, so the Szpiro ratio is bounded only in terms of d and δ_K (#37).
- Brumer–Silverman conjecture #{E/Q : cond N} ≪ N^ε — not from Szpiro alone (Part II reports it from ClassGroupsAndFields).

