# The discrete-trap law: where undecidability enters expansions of fields

**Status:** informal, not independently audited. Theorem A, Theorem B and its corollaries, Proposition C(i) and the refutations in Section 7 are proved here, mostly by assembling classical theorems that are credited where used. Proposition C(ii)–(iii) and Conjectures 1–3 are conjectures. Novelty is marked row by row in the instance table.

## 0. The law in one paragraph

Over a field the closing pair (+, ×) is already present, so the only missing ingredient for undecidability is a **trap**: a definable infinite set on which the field operations generate an infinite finitely generated ring. The right uniform hypothesis is algebraic, not topological. *A definable infinite finitely generated subgroup of (K, +)* ignites over every field of characteristic 0, and it ignites the existential theory too whenever it is existentially definable (Theorem A). "Discrete" is only the archimedean shadow of "finitely generated". In R and C the definable closed f.g. subgroups are exactly the discrete ones. In Q_p no infinite f.g. subgroup is discrete, yet the law holds unchanged. A discrete set that is not a group becomes a trap in R exactly when the order lets a definable map spread it densely (Theorem B, from Hieronymi 2010). That gives a growth criterion: a discrete zero set with consecutive ratios tending to 1 always ignites. A *multiplicative* trap of finite rank does not ignite in characteristic 0 (van den Dries; van den Dries–Günaydın; Mariaule). It does ignite in characteristic p, because Frobenius makes multiplicative scales additive (Pheidas; Gitin). Under the dictionary "field multiplication = closing relation, f.g. additive group = discrete read-out", this is the field-side half of the discrete ignition law: over Z the read-out is free and the closing pair must be forced; over a field the closing pair is free and the read-out must be forced.

## 1. Setting and definitions

A **closing base** is a field K of characteristic 0 with its ring operations. An **expansion** 𝔐 = (K, +, ·, F) adds operations, relations or constants. "Definable" means first-order definable in 𝔐, with parameters unless we say ∅-definable.

- An **additive trap** is a definable infinite subgroup Γ ≤ (K, +) that is finitely generated as an abelian group. A **monoid trap** is a definable infinite submonoid M ≤ (K, +) contained in a finitely generated subgroup; then Γ = M − M is an additive trap, definable by ∃a,b ∈ M (x = a − b).
- A **multiplicative trap** is a definable infinite finitely generated subgroup G ≤ K^×.
- For K = R, a **closed discrete trap** is a definable infinite closed discrete subset D ⊆ R.
- For Γ ≤ (K, +), the **multiplier ring** is O_Γ = {x ∈ K : xΓ ⊆ Γ}.

## 2. Theorem A: additive traps ignite over every field of characteristic 0

**Theorem A.** Let 𝔐 expand a field K of characteristic 0 and let Γ be an additive trap of rank r ≥ 1.

1. O_Γ is an order in a number field of degree at most r, and it is definable in 𝔐. Hence 𝔐 interprets an infinite finitely generated integral domain, and Th(𝔐) is undecidable, in fact hereditarily undecidable.
2. If Γ is existentially definable with parameters, then O_Γ is existentially definable using a Z-basis g_1, …, g_r of Γ as parameters. Hilbert's tenth problem H10(O_Γ) then many-one reduces to the existential theory of 𝔐 with those parameters, which is therefore Σ⁰₁-hard.
3. If K is ordered archimedean (K ⊆ R) and Γ is discrete, then r = 1 and O_Γ = Z. In particular Z itself is definable (∃-definable from the generator if Γ is ∃-definable).

*Proof.* (1) O_Γ is closed under +, −, × and contains 1, so it is a subring of K. Since char K = 0, the elements n·1 are distinct and nΓ ⊆ Γ, so Z ⊆ O_Γ and O_Γ is infinite. Since K is a field and Γ ≠ 0, the map O_Γ → End_Z(Γ), x ↦ (γ ↦ xγ), is injective. Γ is torsion-free (char 0) of rank r, so End_Z(Γ) ≅ M_r(Z), and O_Γ is a commutative subring of M_r(Z). It is therefore a free Z-module of rank ≤ r and a domain, hence an order in the number field Q·O_Γ of degree ≤ r. It is defined by φ(x) := ∀γ (γ ∈ Γ → xγ ∈ Γ). The theory of an order in a number field is undecidable, and Robinson's arithmetic Q is interpretable in it (J. Robinson 1959 for rings of algebraic integers; for arbitrary infinite finitely generated commutative rings, interpretation of (N, +, ×) is due to Noskov and, in bi-interpretable form, to Aschenbrenner–Khélif–Naziazeno–Scanlon 2020). Interpretations transfer hereditary undecidability.

(2) Since Γ = Zg_1 ⊕ … ⊕ Zg_r, we have xΓ ⊆ Γ ⟺ ⋀_i x g_i ∈ Γ. This is a finite conjunction of existential formulas when Γ is ∃-definable, so O_Γ is ∃-definable with parameters g_1, …, g_r. A polynomial system over O_Γ has a solution in O_Γ iff the same system, with every unknown relativised to the ∃-formula for O_Γ, holds in 𝔐. This gives H10(O_Γ) ≤_m Th_∃(𝔐, g). H10 is undecidable for every ring of integers O_F (Koymans–Pagano, arXiv:2412.01768). It passes to orders: let O ⊆ O_F have conductor index f. Then fO ⊆ fO_F ⊆ O. Membership y ∈ fO_F is equivalent to a finite disjunction ⋁_c ∃z (y = c + fz), over representatives c of fO_F / fO, and disjunctions of equations are products. A solution x ∈ O_F^n of P = 0 corresponds to y = fx ∈ O^n with P(y/f) = 0 (clear denominators) and y_i ∈ fO_F. So H10(O_F) ≤_m H10(O). When O_Γ = Z this is just MRDP.

(3) A discrete subgroup of R is cyclic, Γ = gZ, so O_Γ = {x : xg ∈ gZ} = Z. ∎

**Corollary A′ (subfield traps).** If 𝔐 defines an infinite subfield L that is finitely generated over Q, then Th(𝔐) is undecidable (J. Robinson 1949 for Q; Rumely 1980 for global fields). If L = Q is existentially definable, the existential theory with parameters is Σ⁰₁-hard, because Z is Diophantine in Q (arXiv:2612.08971).

**What Theorem A does not need.** It needs neither discreteness nor an order. A dense trap such as Γ = Z + Z√2 ⊆ R gives O_Γ = Z[√2]. A trap in Q_p is never discrete, since every infinite f.g. subgroup of Q_p is relatively compact, yet it ignites by the same proof. This is the first sign that the topological reading of "discrete trap" is the wrong generality.

## 3. Theorem B: order amplification and a growth criterion

In R a closed discrete set need not be a group. The order can still manufacture a trap.

**Theorem (Hieronymi 2010, PAMS 138, arXiv:0906.4972).** If D ⊆ R is closed and discrete and f : D^n → R has somewhere dense image, then (R, +, ·, f) defines Z.

**Lemma B.1.** Let d_1 < d_2 < … be positive with d_n → ∞ and d_{n+1}/d_n → 1. Then {d_k/d_l : k ≥ l} is dense in [1, ∞).

*Proof.* Fix t > 1 and ε > 0. Choose L with d_{n+1}/d_n < 1 + ε for all n ≥ L. The ratios d_k/d_L (k ≥ L) increase from 1 to ∞, and consecutive ones differ by a factor < 1 + ε. Some ratio therefore lies in [t, t(1 + ε)). ∎

**Theorem B (growth criterion).** Let 𝔐 expand (R, +, ·) and define a set D = {d_1 < d_2 < …} with d_n → ∞ and d_{n+1}/d_n → 1, or the image of such a set under x ↦ −x. Then 𝔐 defines Z, so Th(𝔐) is undecidable.

*Proof.* D is closed and discrete. The map (x, y) ↦ x/y is semialgebraic, so its restriction to D² is definable, and by Lemma B.1 its image is dense in [1, ∞). Hieronymi's theorem applies. ∎

**Corollaries (zero-set traps).** In each case the definable zero set, cut to a half-line by a parameter, satisfies the hypothesis.

| Expansion of (R, +, ·) by | trap | why the ratios tend to 1 |
|---|---|---|
| sin x (Z = {x : sin(πx) = 0}, with π the least positive zero) | πZ | an additive trap (Theorem A also applies) |
| sin(x^a), any a > 0 | (πk)^{1/a} | ratio = (1 + 1/k)^{1/a} |
| sin(log² x) | e^{√(πk)} | exponent differences → 0 |
| Bessel J_ν on (0, ∞), any real ν | j_{ν,k} = π(k + ν/2 − 1/4) + O(1/k) (McMahon) | bounded gaps |
| Airy Ai(−x) | a_k ~ (3πk/2)^{2/3} | ratio → 1 |
| Hardy's function Z(t) (ζ on the critical line) | its real zeros | there are infinitely many (Hardy 1914), gaps O(γ^{1/4+ε}) (Hardy–Littlewood 1921) |
| 1/Γ (entire) | −N | a monoid trap, so Theorem A gives Z = N − N |
| ζ on R \ {1} (any value at 1) | −2N_{>0} | the real zeros are the trivial zeros, a monoid trap after x ↦ −x/2 |

**Proposition C (the sin∘h trichotomy).** Let h : (a, ∞) → R be C¹ and eventually strictly increasing with h → ∞. Let f = sin∘h. The zeros x_k = h^{-1}(πk) satisfy

log x_{k+1} − log x_k = ∫_{πk}^{π(k+1)} dy / (x h′(x)), where x = h^{-1}(y).

- **(i) proved.** If x h′(x) → ∞, then (R, +, ·, f) defines Z. *Proof:* the integral tends to 0, so x_{k+1}/x_k → 1, and Theorem B applies. ∎ (Examples: h = x^a, log² x, x log x.)
- **(ii) boundary.** If h = c log x + b exactly, the zero set is a coset of the cyclic group e^{(π/c)Z}. The trap is multiplicative of rank 1, and the reduct (R, +, ·, zero set) is tame and decidable for computable data (van den Dries 1985). The behaviour of the full (R, +, ·, f), and of perturbations h = c log x + b + o(1), is open.
- **(iii) conjecture.** If x h′(x) → 0 and h is definable in an o-minimal expansion R′ of the real field (for example h = log log x), then (R′, f) is d-minimal and defines no trap. Evidence: the zeros grow super-geometrically, so every semialgebraic image of D^n is nowhere dense. This is the sparse regime of Friedman–Miller (2001, 2005), and restricted sine is o-minimal.

So sin∘log is the exact borderline: sin∘log² ignites, while sin∘log only produces a rank-1 multiplicative trap.

## 4. The tame side, and the two exceptions

**Theorem D (multiplicative traps do not ignite in characteristic 0; known).**
- (R, +, ·, λ^Z) is model complete, and decidable when λ is computable (van den Dries 1985).
- For every finitely generated G ≤ C^× (or G ≤ R_{>0}), G has the Mann property (van der Poorten–Schlickewei 1982; Evertse 1984; Laurent 1984). (C, G) and (R, G) are tame: stable in the complex case, NIP in the real case (van den Dries–Günaydın 2006; Günaydın–Hieronymi). In particular they define no additive trap.
- (Q_p, n^Z) is decidable for every integer n (Mariaule, JSL 2017).
- Hieronymi–Walsberg–Xu (arXiv:1809.02273): for an infinite discrete Γ ≤ GL_n(C), (R, <, +, ·, Γ) is either interdefinable with (R, <, +, ·, λ^Z) or defines Z.

**Exception E (Frobenius).** In characteristic p a single multiplicative scale ignites even the existential theory: (F_q((t)), t, {t^n : n > 0}) (Pheidas 1987), and likewise for every α of positive valuation (Gitin, arXiv:2408.13900). The law explains this: x ↦ x^p is additive, so on a multiplicative scale the exponent map n ↦ pn interacts with addition in K, and an additive read-out appears. In characteristic 0 there is no additive endomorphism of K that acts on a scale this way.

**Exception F (data, not structure).** Decidability also needs computable data. (R, +, ·, λ^Z) with λ non-computable is tame and undecidable. Every statement of the form "no trap ⇒ decidable" must be read for computable operations. Even then it can be conditional: R_exp is o-minimal (Wilkie 1996) and has no trap, but its decidability is known only under Schanuel's conjecture (Macintyre–Wilkie 1996).

**Theorem E (dichotomy form in R; known).** Fornasiero–Hieronymi–Miller (arXiv:1105.2946): an expansion of (R, <, +, ·) either defines Z or has every nonempty bounded nowhere dense definable set of Minkowski dimension 0. This is the proven "trap or tame" converse for R.

## 5. The unified statement

**Discrete-Trap Law.** Let 𝔐 expand a field K of characteristic 0 by computable operations.

1. *(Sufficiency, proved: Theorem A.)* If 𝔐 defines an additive trap, a monoid trap or a f.g. subfield, then Th(𝔐) is undecidable. If the trap is ∃-definable, the existential theory with parameters is Σ⁰₁-hard.
2. *(Amplification, proved for R: Theorem B.)* When K = R, every closed discrete set with a somewhere dense definable image yields Z. Sufficient: consecutive ratios tend to 1.
3. *(Multiplicative inertness, known in char 0: Theorem D.)* A finite-rank multiplicative trap alone defines no additive trap over R, C or Q_p. In characteristic p it does (Exception E).
4. *(Converse, conjectural except in R.)* An expansion of R, C or Q_p by computable operations that defines no additive trap has a decidable theory, possibly modulo Schanuel-type conjectures. For R, Theorem E is the proven structural form.

Exceptions to the naive form: multiplicative scales (rank 1 everywhere in char 0; any rank over C); non-computable parameters; Schanuel-conditional cases; characteristic p, where one multiplicative scale suffices. The companion law ComparisonLawForIndependentScales covers what happens when *two* multiplicative scales meet.

**Dictionary with the discrete ignition law.** Over Z, Q or finitely generated rings the read-out is free (the base is Z or contains it). Undecidability then needs forceable and gluable atoms x + y = z and xy = z, a length-3 cancellative relation, or rank-2 bilinear read-out (BilinearReadOutIgnitionLaw, LengthThreeClosingRelationLaw, ClosingAlgebraLawForRealisationSpaces in this repository). Over a field the atoms are free and the read-out must be forced. In both directions ignition happens when *a closing pair acts on an infinite finitely generated additive read-out*. Theorem A is exactly this statement when the closing pair is given.

## 6. Instance table

| # | Known result | How it is a case of the law | Novelty |
|---|---|---|---|
| 1 | Tarski: (R, +, ·) decidable | no trap (o-minimal) | classical |
| 2 | (R, +, ·, Z) undecidable (Gödel/Robinson) | additive trap Z | classical |
| 3 | (R, +, ·, sin) defines Z | period group πZ = trap, A(3) | folklore |
| 4 | Richardson 1968; Wang 1974; Laczkovich 2003: root/positivity undecidable for terms in x, sin x^n, sin(x·sin x^n) | ∃-definable trap: the composition sin(x·sin x^n) forces a product to land in πZ, giving ∃-read-out, A(2) | classical; reading new |
| 5 | Laczkovich, Elem. Math. 80 (2025): roots of the ring generated by 1, sin x^n, cos x^n decidable under Schanuel | traps x^n ∈ πZ ± θ with no closing composition: law predicts no ∃-ignition | consistent |
| 6 | (C, +, ·, exp) undecidable | ker exp = 2πiZ, A(1); ∃-hard with parameter 2πi, A(2) | classical |
| 7 | (C, σ_Λ) or a theta function | zero set Λ, O_Λ = Z or an imaginary quadratic order (CM), A(1) | folklore |
| 8 | Wilkie; Macintyre–Wilkie: R_exp o-minimal, decidable under Schanuel | real exp has no trap; complex exp has one (row 6) | classical |
| 9 | van den Dries–Speissegger 2000: Γ on (0, ∞) and ζ on (1, ∞) o-minimal | restricted: no trap. Total 1/Γ and total ζ on R \ {1} have monoid traps −N, −2N (Section 3) | contrast new as stated |
| 10 | J. Robinson 1949: Z definable in Q | subfield trap, A′ | classical |
| 11 | Z Diophantine in Q (arXiv:2612.08971); Koymans–Pagano (2412.01768) | ∃-clause of A and A′ | recent |
| 12 | ResidueGroupsAndDifferentialUndecidability (this repository): residue group Z or Z[1/S] ⇒ undecidable; equal to constants in DCF_0 and transseries ⇒ decidable | the residue group is a definable additive subgroup: f.g. ⇒ trap (A); divisible ⇒ no trap | repository |
| 13 | van den Dries 1985: (R, ·, +, 2^Z) decidable | rank-1 multiplicative trap, D | classical |
| 14 | van den Dries–Günaydın 2006: Mann pairs tame | multiplicative traps of any rank, D | classical |
| 15 | Mariaule 2017: (Q_p, n^Z) decidable | D, p-adic | classical |
| 16 | Hieronymi 2010: (R, +, ·, α^Z, β^Z) defines Z when log_α β ∉ Q | two scales + order ⇒ dense ratios ⇒ trap (B mechanism) | classical |
| 17 | Hieronymi–Walsberg–Xu: discrete Γ ≤ GL_n(C) | λ^Z or Z: rank-1 multiplicative inert, everything else amplified | classical |
| 18 | Pheidas 1987; Gitin 2024: (F_q((t)), α^N) ∃-undecidable | Exception E | classical |
| 19 | Fornasiero–Hieronymi–Miller dichotomy | converse in R | classical |
| 20 | PseudoExponentiationTheoryIsTrueArithmetic (this repository): ∃-theory of B_exp Σ₁-hard | the kernel of a pseudo-exponential is a trap | repository |
| 21 | Bessel, Airy, Hardy-Z, sin(x^a), sin(log² x), 1/Γ, ζ define Z | Theorem B / Proposition C(i) | **new as stated** (immediate from Hieronymi 2010) |
| 22 | sin∘h trichotomy at x h′(x) → ∞ / c / 0 | Proposition C | **new**; (i) proved, (iii) conjectured |

## 7. Refuted candidate laws

1. **"Any infinite discrete definable set gives Z."** False: (R, +, ·, 2^N) is decidable (van den Dries 1985). A discrete set needs a closing image (Theorem B) or a group structure (Theorem A).
2. **"Discreteness is the invariant."** False in Q_p. No infinite f.g. subgroup of Q_p is discrete, yet (Q_p, +, ·, Z) is undecidable by Theorem A. Conversely p^Z is discrete in Q_p \ {0} and inert (Mariaule 2017). The invariant is finite generation of an *additive* group.
3. **"Dense data are tame."** False: (R, +, ·, Z + Z√2) defines Z[√2] (Theorem A), and (R, +, ·, Q) defines Q, hence Z. Density is tame only for *multiplicative* or divisible data: dense pairs (van den Dries 1998) and Mann pairs.
4. **"One multiplicative scale never ignites."** False in characteristic p (Exception E). True in characteristic 0 (Theorem D).
5. **"Sparse means tame" on N (the discrete analogue).** False as a density statement. Let E be the set of sums of distinct powers of 4. Then E ∪ 2E has density 0, is an additive basis of order 2 (E + 2E = N), and (N, +, E ∪ 2E) is decidable because the set is 2-automatic (Büchi). Conversely the squares have density 0 and (N, +, squares) defines multiplication: y² is the unique square z such that z + 2y + 1 is the next square, and 2xy = (x + y)² − x² − y². Density does not separate the cases; automaticity does. That is the subject of the companion scale law.

## 8. Open questions and conjectures

- **Conjecture 1** (Proposition C(iii)): sin∘h with x h′(x) → 0 and h o-minimally definable gives a d-minimal structure.
- **Conjecture 2** (complex converse): an expansion of (C, +, ·) by entire functions that defines no additive trap and no real structure (no definable R) is stable and, for computable data, decidable. Test case: f(z) = ∏ (1 − z/2^n), whose zero set is a multiplicative scale.
- **Conjecture 3** (∃-ignition requires an ∃-trap): for expansions of R by computable analytic operations, the existential theory is decidable (mod Schanuel) unless an additive trap is ∃-definable. Laczkovich's decidable ring S_2 (row 5) is consistent with this.
- Open: the full structure (R, +, ·, sin∘(c log x + b + r(x))) for small perturbations r; whether Theorem B has a p-adic analogue with "somewhere dense" replaced by "has nonempty interior in Q_p".

## 9. Credits

Hieronymi (2010; 2016); Hieronymi–Walsberg–Xu; Fornasiero–Hieronymi–Miller; van den Dries (1985; 1998); van den Dries–Günaydın; van den Dries–Macintyre–Marker; van den Dries–Speissegger; Wilkie; Macintyre–Wilkie; Friedman–Miller; Miller; Mariaule; Pheidas; Gitin; Richardson; Wang; Laczkovich; J. Robinson; Rumely; Noskov; Aschenbrenner–Khélif–Naziazeno–Scanlon; Koymans–Pagano; Matiyasevich and Davis–Putnam–Robinson; van der Poorten–Schlickewei; Evertse; Laurent; Hardy; Littlewood; McMahon; Büchi; Tarski. The trap formulation, Theorem A as a single statement over every field of characteristic 0 with its existential clause, Theorem B's growth criterion with its corollaries, Proposition C, and the refutations in Section 7 are the contributions of this package.
