# Arithmetic-geometry consequences of resolution in positive and mixed characteristic

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.


Sources read (arXiv PDFs):

| file | source | size |
|---|---|---|
| 1207.1883.pdf | https://arxiv.org/pdf/1207.1883 — Esnault, Levine, Wittenberg, *Index of varieties over Henselian fields and Euler characteristic of coherent sheaves* (JAG 2015) | 327,612 B |
| 1009.0178.pdf | https://arxiv.org/pdf/1009.0178 — Berthelot, Esnault, Rülling, *Rational points over finite fields for regular models…* (Annals 2012) | 754,511 B |
| 1711.06456.pdf | https://arxiv.org/pdf/1711.06456 — Česnavičius, *Purity for the Brauer group* (Duke 2019) | 374,461 B |
| 1209.2828.pdf | https://arxiv.org/pdf/1209.2828 — Gabber, Liu, Lorenzini, *The index of an algebraic variety* | 638,326 B |

## Resolution statements used

- **(ThmA)** strictLogResolutionTheorem, overview 957–965.
- **(ThmB-i)** resolutionTheorem, overview 969–971: X reduced Noetherian quasi-excellent (QE), F-finite residue fields at the points of Sing X ⇒ a blowup π: W → X of an ideal J with V(J) ⊆ Sing X, π proper, W regular, π an isomorphism over X ∖ Sing X.
- **(ThmB-ii)** logResolutionOfPairsTheorem, overview 973–974: as (ThmB-i), with Sing X replaced by Z ∪ Sing X for a closed nowhere dense Z, and π⁻¹(Z ∪ Sing X) snc.
- **(ThmC)** resolutionOver / logResolutionOverQuasiExcellent, overview 997–1027, Table 1: resolution and log resolution hold over every QE ring with all residue fields F-finite, over F-finite fields of char p, perfect fields, Z, O_K, W(k), Z_p, complete DVRs of char 0 with F-finite residue field. The F-finite condition is empty in characteristic 0 (overview 928–929).
- **(ThmJ-iv)** WeakFactorizationAndEmbedded.weakFactorization, overview 1167–1171: k perfect of char p, Y integral regular separated of finite type, π: X → Y the blowup of an ideal I ≠ 0 with X regular ⇒ a chain V₀ = X, …, V_l ≅ Y of integral regular blowups of Y, consecutive terms related by a blowup (in one direction or the other) of an ideal C with V(C) regular.
- Two standard facts used repeatedly. (F1) If a scheme X of finite type over a field k is regular at a k-rational point x, then X is smooth over k at x (EGA IV 17.15.1; used in the same way in Poonen JEMS 2009, Lemma 10.1). (F2) The blowup of a coherent ideal on a projective (resp. quasi-projective) scheme over a Noetherian ring is projective (resp. quasi-projective) over it. Conversely (Hartshorne II.7.17), a projective birational morphism from an integral scheme onto a quasi-projective scheme over a Noetherian ring is the blowup of a coherent ideal.

---

## Results, ranked by value

### R1. Esnault–Levine–Wittenberg in residue characteristic p, with no prime-to-p loss — PROVED-MOD-RES

ELW (1207.1883, lines 121–135) prove that ind(X) divides χ(X, E) over the fraction field of a Henselian DVR with algebraically closed residue field of characteristic 0. They state that the restriction to characteristic 0 "is required to ensure that resolution of singularities holds for integral schemes of finite type over R". In residue characteristic p they get only the prime-to-p part, or the full statement when p > dim X + 1 (Theorem 3.2).

**Theorem R1.** Let R be a Henselian DVR with algebraically closed residue field k of characteristic p > 0 and fraction field K.
(a) Suppose R is excellent and either char K = 0 or K is F-finite. Then ind(X) divides χ(X, E) for every proper K-scheme X and every coherent sheaf E on X.
(b) With no condition on R beyond the above: ind(X) divides χ(X, E) for every *smooth* proper K-scheme X and every coherent E.

**Corollary R1.1.** If char K = 0 (for example K = Q_p^nr, or the fraction field of W(F̄_p)), every smooth proper rationally connected K-variety has index 1, for every prime p. ELW Corollary 3.6 had "a power of p", and 1 only when dim X < p − 1.

**Corollary R1.2 (hypersurfaces).** In case (a), every hypersurface X ⊆ P^N_K of degree d has ind(X) | I_{d,N} := gcd(d; d/ℓ for ℓ ∈ {1,…,N} with ℓ | d). In case (b) this holds for smooth hypersurfaces. By ELW Prop. 4.4 the bound is attained by Σ π^i x_i^d = x_0^d. So "every degree-d hypersurface in P^N_K has a zero-cycle of degree 1" holds iff N ≥ max_i p_i^{n_i}, where d = Π p_i^{n_i}, now for every residue characteristic. ELW Theorem 4.1(iii) needed p > N.
Concrete new cases: every sextic surface in P³ and every degree-12 hypersurface in P⁴ over Q_2^nr or Q_3^nr has a zero-cycle of degree 1 (I_{6,3} = gcd(6,6,3,2) = 1 and I_{12,4} = gcd(12,12,6,4,3) = 1). ELW Example 4.2 needed p ≥ 5.

**Lemma R1.0 (regular models).** Let R be as in (a) and Z an integral proper K-scheme. Then there are a regular, proper, flat R-scheme 𝒲 and a proper birational K-morphism 𝒲_K → Z.

*Proof.* Z is separated and of finite type over R, because K = R[1/π] is of finite type over R. By Nagata's compactification theorem there is an open immersion Z ↪ 𝒵′ with 𝒵′ proper over R. Let 𝒵 be the schematic closure of Z in 𝒵′. Then 𝒵 is integral because Z is, proper over R, and flat over R because it is integral and dominates Spec R (over a DVR, torsion-free is the same as flat). Its generic fibre 𝒵_K contains Z as a dense open subscheme. Z is proper over K, so it is also closed in 𝒵_K, and therefore Z = 𝒵_K.
R is QE: it is excellent. Every residue field of 𝒵 is F-finite. Points of the special fibre have residue fields finitely generated over the perfect field k. Points of the generic fibre have residue fields finitely generated over K, which are either of characteristic 0 (no condition) or finitely generated over an F-finite field. So 𝒵 is a reduced Noetherian QE scheme with all residue fields F-finite: this is Table 1, row 1 of (ThmC), "finite type over QE is QE" (overview 936–937). (ThmB-i) gives a blowup 𝒲 → 𝒵 of an ideal J with V(J) ⊆ Sing 𝒵, 𝒲 regular, proper over 𝒵 and hence over R, and an isomorphism over the regular locus. The regular locus is a dense open set because 𝒵 is integral (J-2 plus reducedness). So J is nonzero at the generic point and 𝒲 is integral. 𝒲 dominates R, so it is flat. 𝒲_K → 𝒵_K = Z is proper, and it is an isomorphism over the dense open set Reg 𝒵 ∩ Z, hence birational. ∎

*Proof of Theorem R1(a).* We follow ELW's proof of Theorem 3.1, replacing the Gabber–de Jong alteration by Lemma R1.0 (degree N = 1).
The Grothendieck group G₀(X) is generated by the classes of O_Z for Z ⊆ X integral closed. For such Z, ind(X) | ind(Z) because Z → X is a morphism. So it suffices to show ind(Z) | χ(Z, O_Z) for every integral proper Z. We argue by induction on d = dim Z. If d = 0, then ind(Z) = deg Z = χ(Z, O_Z).
Let d > 0. Take 𝒲 and f: Y := 𝒲_K → Z from Lemma R1.0, and let U ⊆ Z be a dense open set over which f is an isomorphism. Put C = Z ∖ U, so dim C < d. Then R^q f_* O_Y restricted to U is O_U for q = 0 and 0 for q > 0. By the localization sequence G₀(C) → G₀(Z) → G₀(U) → 0, the class of Rf_* O_Y in G₀(Z) is [O_Z] plus the image of some virtual coherent sheaf F on C. Taking Euler characteristics gives χ(Y, O_Y) = χ(Z, O_Z) + χ(C, F).
By induction, applied to the proper K-scheme C and the generators [O_{C′}] of G₀(C), ind(C) divides χ(C, F). Also ind(Z) | ind(C), because C ⊆ Z. Next, ind(Z) | ind(Y) via f, and ind(Y) | χ(Y, O_Y) by ELW Theorem 2.1. That theorem applies because Y is a regular proper K-scheme with a regular proper R-model 𝒲, R is Henselian and k is algebraically closed. Its proof (ELW Lemma 2.3(i) and Prop. 2.4, lines 384–446) uses no hypothesis on char k. Hence ind(Z) | χ(Z, O_Z). ∎

*Proof of Theorem R1(b).* Let R̂ be the completion. Then R̂ is complete, hence excellent, with the same residue field k. Its fraction field K̂ has characteristic 0 or equals k((t)), and k((t)) is F-finite because k is perfect. So (a) applies to X_{K̂}. ELW Lemma 3.3 (lines 578–589, valid for smooth X over any Henselian DVR) gives ind(X) = ind(X_{K̂}). Also χ(X_{K̂}, E_{K̂}) = χ(X, E) by flat base change. ∎

*Proof of R1.1.* In characteristic 0 a rationally connected smooth proper X has H^i(X, O_X) = 0 for i > 0, so χ(X, O_X) = 1. Apply (b). ∎

*Proof of R1.2.* This is ELW's proof of Theorem 4.1 verbatim. Apply R1 to the linear sections X_n = X ∩ P^n (1 ≤ n ≤ N), using ind(X) | ind(X_n) and χ(O_{X_n}) = 1 − (−1)^n C(d−1, n). Then use their Lemma 4.3: gcd_n χ(O_{X_n}) = I_{d,N}. For smooth X in case (b), first pass to K̂ by Lemma 3.3. ∎

*Prior art.* One search found no later statement of the all-p version. Status: new as far as checked, but resting on the unverified PDF.
*Exchange rate.* Index is the zero-cycle shadow of local solubility. Decidability.md gets a clean statement about Q_p^nr in every residue characteristic. Our hypersurface gets exact zero-cycle thresholds N₀(d) over Q_p^nr for all p; the rational-point version (C₁ for Q_p^nr) remains open.

### R2. Poonen JEMS 2009 §11 over global function fields: the "regular" upgrade — resolution part PROVED-MOD-RES; overall CONDITIONAL on CTSSD over k

Poonen (JEMS 2009, text-extraction lines 658–688) lists two obstacles over a global function field k of characteristic p > 2: (1) the Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem on Châtelet surfaces [CTSSD87] is proved only over number fields, and (2) "the proof of Theorem 1.3 uses resolution of singularities". He concludes that, if (1) extends, then no algorithm decides whether a projective geometrically integral k-variety has a k-point, "and if we moreover assume resolution of singularities, we can add the adjective 'regular'".

**Theorem R2.** Let k be a global function field of characteristic p > 2. Assume [CTSSD87] extends to k in the form Poonen uses, together with the effectivity remarks of his §11 (Samuel's theorem and Szpiro's height bounds in place of Faltings and Parshin). Then:
(i) for every projective k-variety X and open U ⊆ X there is a regular projective k-variety Y and a morphism π: Y → X with π(Y(k)) = U(k), computable from (X, U);
(ii) there is no algorithm deciding whether a regular projective geometrically integral k-variety has a k-point.

Obstacle (2) is removed by:

**Lemma R2.1 (resolution step).** Let Y₀ be a projective k-variety. There is a regular projective k-variety Y and a morphism Y → Y₀ that is an isomorphism above the smooth locus of Y₀. This is exactly what Poonen's proof of Theorem 1.3 uses at line 552.
*Proof.* Pass to (Y₀)_red. This does not change Y₀ above its smooth locus, because smooth implies reduced. The field k has [k : k^p] = p < ∞, so (ThmC), row "field of char p, [k:k^p] finite", gives a blowup Y → (Y₀)_red of an ideal J with V(J) ⊆ Sing (Y₀)_red, Y regular, and Y → (Y₀)_red an isomorphism over the regular locus. The regular locus contains the smooth locus. Y is projective by (F2). ∎

**Lemma R2.2 (the resolution is computable).** In Lemma R2.1 an admissible J can be found by an algorithm.
*Proof.* (ThmC) guarantees that some J exists. Enumerate finitely generated ideals J of the homogeneous coordinate ring, with coefficients in k = F_q(t) (or a finite extension, given explicitly). For each J, compute the blowup by the Rees algebra. Check that V(J) ⊆ Sing Y₀ and that the blowup is regular. Both checks are decidable for schemes of finite type over an F-finite field. By Kunz's theorem a Noetherian ring A of characteristic p is regular iff Frobenius is flat. For A of finite type over k, F_*A is a finite A-module with an explicit presentation (generated by t^a x^b with 0 ≤ a, b_i < p). Flatness of a finite module over a Noetherian ring, and its non-flat locus, are computable from Fitting ideals of a presentation. So Sing is a computable closed set, and regularity of each chart of the blowup is decidable. The search terminates because some J exists. ∎
(This is the only place in this report where effectivity matters. The Lean statements are non-constructive, overview 346; Lemma R2.2 turns existence plus decidable verification into an algorithm. Effectivity.md should check it independently.)

*Proof of Theorem R2.* (i) Follow Poonen's proof of Theorem 1.3 (lines 523–564). Every step except line 552 is characteristic-free or covered by his §11, under the stated hypothesis. Line 552 is Lemma R2.1, and its computability is Lemma R2.2. In detail: suppose t ∈ U(k). Then Y₀ → Spec k is smooth above t. So Y → Y₀ is an isomorphism above t, and the fibre over t, which has a k-point by the choice of Z, lifts. Points over X(k) ∖ U(k) do not exist, by the choice of Z.
(ii) Hilbert's tenth problem over k is undecidable (Pheidas, Shlapentokh, Videla, Eisenträger, cited by Poonen at line 684). Given an affine U, take its projective closure X and apply (i) to get a regular projective Y with Y(k) ≠ ∅ ⟺ U(k) ≠ ∅. Compute the connected components of Y. A component with a k-point is geometrically integral, by Poonen's Lemma 10.1, which is proved over any field (lines 611–632). Geometric integrality is decidable, so a decider for regular projective geometrically integral varieties would decide H10(k). ∎

**Lemma R2.3 (a CTSSD-free sufficient condition; OPEN whether it can be met).** Suppose 𝔉 is a computable family of projective k-varieties such that Sing(X)(k) = ∅ for every X ∈ 𝔉, and point existence on 𝔉 is undecidable. Then point existence on regular projective k-varieties is undecidable, with no CTSSD hypothesis.
*Proof.* Let Y → X be the computable resolution of Lemmas R2.1–R2.2, with X reduced. It is an isomorphism over Reg X ⊇ X(k). So every k-point of X lifts, and every k-point of Y maps to a k-point of X. Hence Y(k) ≠ ∅ ⟺ X(k) ≠ ∅. ∎

**No-go R2.4 (PROVED).** Poonen's Châtelet family cannot be replaced by a family that has points over A¹(k) through a rational section. If Z → P¹ is proper and has a rational section over A¹, the section extends over ∞ by the valuative criterion (P¹ is a regular curve and Z is proper), so the fibre at ∞ has a k-point. Poonen's construction needs exactly the opposite: points in every fibre over A¹(k), none over ∞, and therefore no section. That is the arithmetic content supplied by CTSSD.

*Exchange rate.* For Decidability.md: over global function fields, undecidability now reaches regular projective varieties modulo CTSSD_k; smooth projective stays out of reach, because over the imperfect field k regular is not smooth. For our Q12(iii) item: see Kill K1.

### R3. Regular snc models and a local solubility criterion in all dimensions — PROVED-MOD-RES

Poonen's book (Rational Points on Varieties, text-extraction lines 4915–4917) conjectures: "a nice K-variety X of any dimension has a regular proper R-model… resolution of singularities for arithmetic schemes."

**Theorem R3.1.** Let R be a QE DVR such that every residue field of every R-scheme of finite type is F-finite. Examples: complete DVRs of characteristic 0 with F-finite residue field, such as Z_p, W(k) with k perfect, and the rings of integers of p-adic fields; F-finite DVRs of characteristic p, such as F_q[[t]] and F_q[t]_(t). Let K = Frac R and let X be a smooth proper K-variety. Then X has a regular proper flat R-model 𝒲 whose reduced special fibre is an snc divisor. If X is projective, 𝒲 can be taken projective. The same holds globally: over Z or O_K for smooth proper varieties over number fields (this is (ThmC) strictNormalCrossingsModelRingOfIntegers, overview 1003–1006), and over a smooth projective curve C over a finite field for smooth proper varieties over F_q(C), with snc fibres over any prescribed finite set of points.

*Proof.* Take the schematic closure 𝒳 of X in a proper R-model, exactly as in Lemma R1.0. For X projective, take the closure in P^n_R. 𝒳 is reduced, flat and QE with F-finite residue fields. Its special fibre Z is nowhere dense because 𝒳 is flat. Sing 𝒳 ⊆ Z, because the local rings of 𝒳 at points of X are those of the regular scheme X. (ThmB-ii) with this Z gives a blowup 𝒲 → 𝒳, centred inside Z, with 𝒲 regular and π⁻¹(Z) snc, which is an isomorphism over 𝒳 ∖ Z = X. Projectivity follows from (F2).
For the global case over C: a projective model 𝒳 → C is of finite type over the perfect field F_q. Apply the perfect-field row of (ThmC), in log form (Theorem M with D = the fibres over the finite set T, overview 1228–1236). ∎

**Theorem R3.2 (local solubility test).** Let R be henselian, with residue field κ, and let 𝒲 be a regular proper flat R-model of X with reduced special fibre an snc divisor. Then X(K) ≠ ∅ if and only if 𝒲_κ has a κ-rational point x lying on exactly one irreducible component of the special fibre, and that component has multiplicity one.

*Proof.* At a point x of 𝒲_κ, the snc hypothesis provides a regular system of parameters containing z_1, …, z_r, local equations of the components through x, with π ∈ (z_1 ⋯ z_r)-radical. O_{𝒲,x} is a UFD and the z_i are primes, so π = u z_1^{m_1} ⋯ z_r^{m_r} with u a unit and m_i ≥ 1 the multiplicities.
(⇒) By properness X(K) = 𝒲(R). A section s: Spec R → 𝒲 meets the special fibre at a point x, and gives a local homomorphism φ: O_{𝒲,x} → R. The residue field of x embeds in κ and contains κ, so x is κ-rational. Applying the valuation v of R: 1 = v(π) = Σ m_i v(φ(z_i)), with each v(φ(z_i)) ≥ 1. So r = 1 and m_1 = 1.
(⇐) If r = 1 and m_1 = 1, then near x the special fibre is V(z_1), and O_{𝒲,x}/(z_1) is regular because z_1 is part of a regular system of parameters. So 𝒲_κ is regular at the κ-point x, hence smooth over κ at x by (F1). 𝒲 is flat over R and its closed fibre is smooth at x, so 𝒲 → Spec R is smooth at x (EGA IV 17.5.1). Hensel's lemma (EGA IV 18.5.17) lifts x to a section, giving a K-point. ∎

*Comment.* The criterion is classical once such models exist. In residue characteristic p and dimension ≥ 3 it was conditional (Lipman for dim 2, Cossart–Piltant for dim 3). Local solubility was already decidable without it (our ArithmeticGeometry.md Thm 1, and R7 below), so the gain is structural: an explicit geometric certificate of solubility, in every dimension.
*Exchange rate.* Decidability.md and Effectivity.md: a certificate format for local points (a component of multiplicity one plus a κ-point) that a Lean statement could carry as a hypothesis.

### R4. Unramified and totally unramified Brauer groups equal Br of any regular proper model, including p-torsion — model-independence PROVED; existence PROVED-MOD-RES

Here Br means the cohomological Brauer group H²_ét(−, G_m).

**Theorem R4.** (a) Let F be a finitely generated field. Put Br_tot(F) = ∩ Br(A), the intersection over all DVRs A with fraction field F, taken inside Br(F). For every regular proper integral 𝒳 over Z, or over F_p when char F = p, with function field F, Br(𝒳) = Br_tot(F) inside Br(F). Such an 𝒳 exists (MOD-RES).
(b) Let K/k be a function field. Put Br_nr(K/k) = ∩ Br(A), the intersection over DVRs A ⊇ k with Frac A = K. For every regular proper integral k-variety W with k(W) = K, Br(W) = Br_nr(K/k). Such a W exists when k is F-finite or of characteristic 0 (MOD-RES). For k perfect, W can be taken smooth projective.

*Proof.* Let 𝒳 be regular, proper and integral over a base S (S = Spec Z, Spec F_p or Spec k). For regular integral Noetherian schemes the map Br(𝒳) → Br(F) is injective (Grothendieck). We work inside Br(F).
(⊆) Let A be a DVR in the relevant class. It contains the image of O_S: this is automatic for Z and F_p, and is the hypothesis A ⊇ k in (b). The valuative criterion of properness extends Spec F → 𝒳 to Spec A → 𝒳. Let x be the image of the closed point; then O_{𝒳,x} → A is a local homomorphism. So Br(𝒳) → Br(O_{𝒳,x}) → Br(A) → Br(F) commutes, and Br(𝒳) ⊆ Br(A).
(⊇) For each height-one point x of 𝒳, O_{𝒳,x} is a DVR of F in the relevant class, because it contains O_S. So Br_tot (resp. Br_nr) ⊆ ∩_{ht x = 1} Br(O_{𝒳,x}). This intersection is Br(𝒳) by Česnavičius, Theorem 1.2 (1711.06456: for X Noetherian, integral and regular, H²(X, G_m) = ∩_{x of height 1} H²(O_{X,x}, G_m), all torsion including p-primary).
Existence: for (a) in characteristic 0, take a proper model over Z (Nagata plus closure) and resolve over Z by (ThmC). In characteristic p, take a proper model over F_p and use the perfect-field row. For (b), use the corresponding rows of (ThmC). For k perfect, regular varieties are smooth over k. For projectivity, take the projective closure and use (F2). ∎

*Kill attached (K5).* "Weak factorization gives birational invariance of Br, including p-torsion" is not a new result. Purity already gives it for regular proper models. Resolution contributes only existence. As a consequence, Artin's finiteness conjecture for Br of regular proper arithmetic schemes is now a statement about every finitely generated field.

### R5. R-equivalence is a birational invariant of smooth projective varieties over perfect fields of characteristic p — PROVED-MOD-RES (prior art not located)

**Theorem R5.** Let k be perfect of characteristic p, and let X, X′ be smooth projective geometrically integral k-varieties that are birational over k. Then X(k)/R ≅ X′(k)/R.

**Lemma R5.1.** Let V be a smooth k-variety, C ⊆ V a smooth closed subscheme, and b: V′ = Bl_C V → V. If V is proper, then b induces a bijection V′(k)/R → V(k)/R.
*Proof.* V′ is smooth and proper. Components of C of codimension 1 contribute nothing, so assume every component has codimension c ≥ 2. Over a point z ∈ C(k) the fibre is P(N_{C/V,z}) ≅ P^{c−1}_k; over points outside C, b is an isomorphism.
Surjectivity: every fibre over a k-point has a k-point.
Well-definedness and injectivity both follow from two facts.
(α) Two k-points of V′ in the same fibre are directly R-equivalent: they are equal, or both lie in one P^{c−1}_k and are joined by a line.
(β) Every k-rational map f: P¹ ⇢ V lifts to a morphism g: P¹ → V′. If f(P¹) ⊄ C, the composite P¹ ⇢ V′ is defined generically and extends, because P¹ is a regular curve and V′ is proper. If f(P¹) ⊆ C, then f*(N_{C/V}) splits as a sum of line bundles on P¹, so P(f* N) → P¹ has a section, and this section composed into V′ ×_V C ⊆ V′ is a lift.
Now, if b(a) ~_R b(a′) through a chain x_0 = b(a), …, x_n = b(a′), with x_{i−1} and x_i joined by f_i: P¹ → V, lift each f_i to g_i by (β). Then g_i(∞) and g_{i+1}(0) lie over the same point x_i and are R-equivalent by (α); likewise a ~ g_1(0) and g_n(∞) ~ a′. So a ~_R a′. Conversely, R-equivalences in V′ push forward to V. ∎

*Proof of Theorem R5.* Let Γ ⊆ X × X′ be the closure of the graph of the birational map, an integral projective variety. By (ThmC), perfect-field row, there is a blowup W → Γ with W regular, hence smooth (k perfect), and projective by (F2). The composite W → X is projective and birational with W integral. By Hartshorne II.7.17 it is the blowup of a nonzero coherent ideal I on the quasi-projective X. (ThmJ-iv) applies with Y = X: X is integral, regular, separated and of finite type over the perfect field k, and W is regular. It gives a chain W = V₀, V₁, …, V_l ≅ X of integral regular blowups of X, with consecutive terms related by blowups of regular, hence smooth, centres. Each V_i is projective over X, hence over k. Lemma R5.1 gives V_i(k)/R ≅ V_{i+1}(k)/R at each step, so W(k)/R ≅ X(k)/R. Symmetrically W(k)/R ≅ X′(k)/R. ∎

*Limits.* (ThmJ-iv) is stated only over perfect fields, so this says nothing over global function fields or F_q((t)). *Prior art.* Colliot-Thélène–Sansuc's birational invariance uses Hironaka; I did not locate an unconditional char-p proof, but the search was not exhaustive. *Exchange rate.* MotivicFallout.md: the same template (an invariant unchanged under one smooth blowup, then weak factorization) works for any invariant with a projective-bundle formula over k-points, for example universal CH₀-triviality or the set of R-equivalence classes on all field extensions of k.

### R6. Berthelot–Esnault–Rülling without the model hypothesis — PROVED-MOD-RES (corollary)

BER Theorem 1.1 (1009.0178, lines 61–72) assumes a regular proper flat model 𝒳 over a mixed-characteristic DVR R with perfect residue field. By R3.1 (Z_p, or a complete DVR of characteristic 0 with F-finite residue field), every smooth proper, geometrically connected X_K over a p-adic field K with H^q(X_K, O) = 0 for q ≥ 1 has such a model, and for it |𝒳_k(k′)| ≡ 1 mod |k′| for every finite extension k′/k. *Proof.* R3.1 plus BER Theorem 1.1. For a non-complete R, pass to the completion; this does not change K-smoothness or the residue field. ∎
*Kill attached (K7).* This does not give K-points. Smooth pointless conics over Q_p are Fano. The κ-point produced on the special fibre need not satisfy the criterion of R3.2.

### R7. Local solubility of smooth projective hypersurfaces over a global function field is decidable — PROVED (unconditional; uses no resolution)

This is the function-field analogue of an earlier result of ours over number fields. Let k be a global function field, F ∈ k[x_0..x_n] a form of degree d defining a smooth hypersurface, n ≥ 2.
(1) *Smoothness certificate.* By the Nullstellensatz there are e ≥ 1, a nonzero M in the ring O_S of S-integers for a finite set S of places, and forms A_{ij} with M x_i^e = Σ_j A_{ij} ∂_jF for every i. Such data can be found by search, and its existence characterizes smoothness. Enlarge S so that F and the A_{ij} have O_S-coefficients.
(2) *Almost all places.* At v ∉ S with v(M) = 0, the reduction F̄ defines a smooth hypersurface over the residue field F_v, of cardinality Q. By Deligne, #X̄(F_v) ≥ (Q^{n} − 1)/(Q − 1) − b Q^{(n−1)/2} with b = ((d−1)^{n+1} + (−1)^{n+1}(d−1))/d. This is positive once Q^{(n−1)/2} > b. A point of X̄(F_v) is a smooth point and lifts by Hensel. Only finitely many places have Q below the bound, and they can be listed.
(3) *Remaining finitely many places.* Let x ∈ X(k_v) be scaled primitive. Pick i with x_i a unit. Then v(M) ≥ min_j v(∂_jF(x)). So any approximate zero modulo π_v^{2v(M)+1} with this Jacobian bound lifts, by Hensel's lemma in Newton form, and every genuine zero yields one. This is a finite search.
(4) *Conclusion.* So local solubility at all places is decidable. ∎
*Exchange rate.* Together with an undecidability statement for smooth hypersurfaces over k (the F_q(t)-version of Poonen's Q12(iii), OPEN), our ArithmeticGeometry.md Theorem 2 transfers verbatim: undecidability would force infinitely many Hasse failures.

---

## Kills (deliverables)

- **K1 (top kill).** Resolution in characteristic p or mixed characteristic cannot affect the hypersurface étale-Brauer–Manin item or Poonen's Q12(iii) over Q or number fields. Both are characteristic-0 statements, where Hironaka has long been available. The new theorems enter number-field arithmetic only through integral models, and local solubility over Q_p was already decidable (an earlier result of ours). Even over F_q(t), resolution destroys the hypersurface shape (a blowup of a hypersurface is not a hypersurface), so R2 cannot reach Q12(iii). *Buys:* nobody should spend time trying to route Q12(iii) through the Bhatt–Kollár results.
- **K2.** Scheme of lines F₁: nothing changes. The PDFs state nothing for non-reduced schemes (overview 160–161), and non-reducedness of F₁ at L is the tangent space H⁰(N_{L/X}), which no modification of anything changes. Side facts checked here. The N ≤ 3 impossibility is characteristic-free (N_{L/X} = O(2−d) on a surface). Hermitian hypersurfaces x_0^{q+1} + … + x_N^{q+1} in characteristic p have F₁ of dimension 2N−6, above the expected 2N−3−d, but F₁ is smooth there: the map H⁰(O(1)^{N−1}) → H⁰(O(q+1)) has image span{u^{q+1}, u^q v, u v^q, v^{q+1}} of rank 4, so h⁰(N) = 2N−6. They are not characteristic-p counterexamples to the frontier d ≥ N ≥ 4. The characteristic-p frontier itself stays OPEN.
- **K3.** Semistable reduction (Thm D) gives no local solubility test, because the base change to E loses K-rationality, and only one maximal ideal of the integral closure is controlled.
- **K4.** Weight–monodromy via Thm D: de Jong's alterations already reduced the problem to the semistable case, and the semistable case in dimension ≥ 3 in mixed characteristic remains open. Nothing new.
- **K5.** See R4: birational invariance of Br does not need weak factorization.
- **K6.** p-th-power forms give no Hasse failures over k = F_q(t): k^p = k ∩ ∩_v k_v^p. Proof: s ∈ k_v^p iff ds = 0 in Ω_{k_v}. For every finite v the element t is not a p-th power in k_v (t − a is a uniformizer up to a unit, with a a root of the defining polynomial of v). So Ω_{k_v} = k_v dt, and ds = s′(t) dt vanishes iff s′ = 0 iff s ∈ k^p. At ∞ use 1/t. Hence Σ t^i x_i^p (0 ≤ i < p) is anisotropic both globally and locally, and these forms are not smooth anyway.
- **K7.** See R6: the BER congruence does not upgrade to K-points.
- **K8.** Weak BSD ledger: no route reopens. The ledger is over Q; its function-field candidate uses only surfaces (resolution known since Lipman), and Kato–Trihan needs no models.
- **K9.** No-go R2.4: no section-based replacement for Poonen's Châtelet family.

## Open, stated exactly

1. CTSSD87 over global function fields of characteristic > 2. This is the only remaining hypothesis in R2(ii).
2. A computable family as in Lemma R2.3 (projective, with no singular k-points, and undecidable) over F_q(t). It would make R2(ii) unconditional modulo resolution.
3. The F_q(t)-version of Q12(iii) for smooth hypersurfaces. Over imperfect k, regular ≠ smooth, so R2 does not give it even for smooth projective varieties.
4. Rational points (not just index) on rationally connected varieties over Q_p^nr: R1.1 gives index 1 for all p, and the point question is untouched.
5. The scheme-of-lines frontier in characteristic p.

