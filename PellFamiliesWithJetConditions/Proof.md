# Proofs

## 0. Setting and conventions

K is a number field, C an affine curve over K (given by equations), D ∈ K[C][x] of degree 2g + 2 in x, g ≥ 1, squarefree over K(C). C⁰ ⊂ C is the open set of good parameters (D(c) squarefree of full degree); its complement is finite and computable. For c ∈ C⁰ write P_{D(c)} = [∞⁺ − ∞⁻] ∈ J_{D(c)}, as in the package PellFamiliesOverPolynomialRingsEffectiveUnlikelyIntersections (cited below as PFE). We use the Masser–Zannier trichotomy (Acta Math. 225 (2020), Thm 1.1) as recalled there: (a) P_D non-torsion and no elliptic curve of J_D contains a positive multiple of P_D; (b) some elliptic E_D ⊂ J_D contains nP_D; (c) P_D torsion. Which case holds is decidable (Masser–Zannier, remark after Thm 1.1).

**The class of systems (generic fibre dimension 2 over C[z]).** Unknowns: a constant point c on C (over C[z] a constant unknown is forced by c·(c·u − 1) = 0 coordinatewise, or by membership in a curve given by equations in constants, exactly as in PFE Cor. 4), polynomials A, B ∈ C[z], and auxiliary h_1, …, h_q ∈ C[z]. Equations:

    A² − D(c, z) B² = 1,  B ≠ 0 (expressed as usual),   (z − z_i)^{M_i} h_i = Q_i(c, z, A, B)   (i = 1, …, q),

with z_i ∈ K̄, M_i ≥ 1, Q_i ∈ K̄[c][z, A, B]. We call the last equations *jet conditions*: they say v_{z_i}(Q_i(c, z, A, B)) ≥ M_i. This is the class of PFE Cor. 4.

**Units.** In case (c) let m be the order of P_D. For c ∈ C⁰ the order of P_{D(c)} divides m, and it equals m off a finite computable set E_1 (the locus where it divides a proper divisor m' of m is closed, and proper because the generic order is m; it is computed by elimination of the condition "Pell solvable with deg A = m'"). Over a finite étale cover π : C' → C⁰ ∖ E_1, computable by elimination, there is a family ε = A_ε + B_ε √D with A_ε, B_ε ∈ K[C'][z], deg A_ε = m, A_ε² − D B_ε² = 1. For c' ∈ C' over c, the full solution set of Pell's equation for D(c) is {±ε_{c'}^n : n ∈ Z} (Fact 0.1 of PFE: a unit with divisor supported at ∞^± has divisor k(∞⁻ − ∞⁺) with m | k; two such units with the same k differ by a constant of square 1). B ≠ 0 means n ≠ 0.

## 1. Proposition 1 (structure of jet conditions in a family)

**Proposition 1.** In case (c) there are a finite computable set E ⊂ C⁰, a finite étale cover U → C⁰ ∖ E (through C'), and a finite list of *conjunctions*, such that for c ∉ E, (c, ±ε_c^n) satisfies all jet conditions iff for some point c̃ ∈ U over c, some sign and some conjunction in the list, all of the following hold:

- a parity condition n ≡ r (mod 2);
- multiplicative conditions (M_j): α_j(c̃)^n = κ_j(c̃), j ∈ I;
- linear conditions (L_l): n · ℓ_l(c̃) = λ_l(c̃), l ∈ L;

where α_j ∈ O(U)^× (units), κ_j, ℓ_l, λ_l ∈ O(U), all computable.

*Proof.* Fix one jet point z_i =: z_b with uniformiser t = z − z_b.

*Split for generic c* (D(c, z_b) ≢ 0 on C'): after removing the finitely many c with D(c, z_b) = 0, √D is a unit at both places over z_b, and the image φ of ε^n at one place is ε_c(t)^n with ε_c(t) = α(c) exp(ℓ(c, t)), α(c) = ε_c(z_b) and ℓ ∈ t·K[C'][[t]] (logarithm of the normalised unit). α is a unit on C' since ε_c(z_b⁺) ε_c(z_b⁻) = 1. Thus φ = α^n exp(nℓ): the leading coefficient is α^n, the valuation is 0, and the log-coefficients are n ℓ_κ(c).

For a fixed c, Proposition 2 of PolynomialPointsOnTwistedTori shows that the allowed set {φ : v(Q_i(R(φ))) ≥ M_i} is a finite union of balls {v(φ) = μ, φ ≡ κ mod t^{μ + j}}, and that it depends only on the truncated jet of φ modulo t^H for an H computed from the Puiseux data. Apply that proposition over the algebraic closure of the function field K(C'): the generic fibre of the closed set of allowed truncated jets is a finite union of balls whose centres are algebraic over K(C'). Spread out: on a dense open subset of a finite cover U (where the Puiseux data have constant valuation pattern and the primary decomposition specialises), the fibre over every c̃ is the same union of balls with centres κ(c̃) regular on U. The complement is finite and computable (elimination). Since v(φ) = 0, only balls with μ = 0 matter. Writing the ball centre as κ_0(c̃) exp(Σ λ_κ t^κ), a ball condition with j ≥ 1 becomes α^n = κ_0 (type M) together with n ℓ_κ = λ_κ for κ < j (type L), as in Section 3 of PolynomialPointsOnTwistedTori.

*Ramified for generic c* (D(c, z_b) ≡ 0, i.e. z_b is a root of D for every c): ε_c = δ exp(n g_c(s)) locally with s² = t, δ = ±1 and g_c odd in s with coefficients regular on C'. Balls become a sign condition (parity of n) and linear conditions n g_{c,κ} = λ_κ.

Distribute the finite unions over the jet points: each choice of one ball per point gives one conjunction. The sign ± of the Pell solution is one more binary choice. ∎

## 2. Theorem 2 (case (c) is decidable)

**Theorem 2.** In case (c), solvability of a system of the class above is decidable. No announced statement is used.

*Proof.* The finitely many parameters in E ∪ E_1 ∪ (C ∖ C⁰), and their preimages, are handled one by one by Fact 0.2 of PFE (single D with jet conditions: Theorem B of PolynomialPointsOnTwistedTori). It remains to decide, for one conjunction from Proposition 1, whether some c̃ ∈ U and n ∈ Z ∖ {0} satisfy it. Write Ū for the smooth projective model and S∞ = Ū ∖ U.

Two standard tools are used.

(T1) *Height machine on curves.* For f ∈ K(Ū) non-constant and a fixed ample divisor of degree 1 with height h_Ū: h(f(P)) = deg(f) h_Ū(P) + O(√h_Ū(P) + 1), with constants computable from f (Néron's quasi-equivalence, made explicit by Riemann–Roch; Bombieri–Gubler, Heights in Diophantine Geometry, Ch. 4).

(T2) *Mason's abc for function fields.* If u, v ∈ K̄(Ū) are S-units (S a finite set of places), u + v = 1, and u is non-constant, then deg u ≤ 2g(Ū) − 2 + |S| (Mason; Brownawell–Masser, Voloch).

*Case A: some ℓ_l ≢ 0.* Then on U minus the zeros of ℓ_l, n = ν(c̃) := λ_l/ℓ_l. The other linear conditions are either identities or cut out finitely many c̃ (handled as above). So the conjunction becomes: ν(c̃) ∈ Z ∖ {0}, the parity, and the M-conditions.

- ν constant: n is fixed; the M-conditions are algebraic equations on U; decidable by elimination.
- ν non-constant and no M-condition: ν omits only finitely many values on U (computed as its values at S∞), so it takes infinitely many integer values of the required parity. Answer yes.
- ν non-constant, some α_j not a constant root of unity. We show |n| is bounded by a computable N_0; then finitely many algebraic systems remain. Let H = h_Ū(c̃). From h(ν(c̃)) = log|n| and (T1), deg(ν) H = log|n| + O(√H + 1); so |n| → ∞ forces H → ∞, and H ≤ (log|n|)/deg(ν) + O(√log|n| + 1).
 - If α_j is non-constant: |n| h(α_j(c̃)) = h(κ_j(c̃)) gives |n| (deg(α_j) H − O(√H + 1)) ≤ deg(κ_j) H + O(√H + 1), so for H beyond a computable H_0 we get |n| ≤ deg(κ_j) + 1. Combined with the previous line this bounds |n|.
 - If α_j = α is a constant that is not a root of unity: h(α) > 0, and |n| h(α) = h(κ_j(c̃)) ≤ deg(κ_j) H + O(√H + 1) ≤ C log|n| + C', which bounds |n|. (If κ_j is also constant, α^n = κ_j has at most one solution n, found by Masser's or Ge's algorithm.)
- ν non-constant, every α_j a constant root of unity: split n by its residue modulo the common order q. For each residue r, each M-condition becomes κ_j(c̃) = α_j^r, which is either an identity on U or cuts out finitely many points. In the identity case it remains to know whether ν takes infinitely many values in r + qZ, which holds (it omits finitely many values). Decidable.

*Case B: every ℓ_l ≡ 0.* Each L-condition is λ_l(c̃) = 0, either an identity or finitely many points. So we have a pure M-problem with s = |I| conditions. If s = 0 the answer is yes (U ≠ ∅). Let Φ : U → G_m^{2s}, c̃ ↦ (α_j(c̃), κ_j(c̃))_j (shrink U by the finitely many zeros and poles of the κ_j, which are handled separately), and H_n = {(x, y) : y_j = x_j^n for all j}, an algebraic subgroup of codimension s. We need Φ(c̃) ∈ H_n for some admissible n ≠ 0.

If Φ is constant, this is a question about finitely many algebraic numbers, decided by computing their multiplicative relation lattice (Masser; Ge).

Otherwise X = closure of Φ(U) is a curve. Let G' be the smallest algebraic subgroup of G_m^{2s} containing X up to a torsion translate. It is computable: the characters that are constant on X form the lattice of relations among the divisors (on Ū) of the coordinate functions, which is linear algebra over Z, and the constant values are then evaluated. Translate by a torsion point and identify G'° ≅ G_m^d, so that X ⊂ G_m^d is contained in no proper algebraic subgroup. The subgroup H_n ∩ G' has codimension r(n) in G'. Here r(n) is the rank of a family of characters of G' whose coordinates are affine-linear in n. So r(n) equals a constant r* except for finitely many computable n, namely the common roots of the minors of order r*. The exceptional n are handled one at a time, since for fixed n we have algebraic equations on U.

- r* ≥ 2: every relevant point of X lies in an algebraic subgroup of G'° of codimension ≥ 2. By Maurin's theorem (curves not contained in a proper algebraic subgroup; new proof by Bombieri, Habegger, Masser and Zannier), these points form a finite set. By the effective height bounds of Habegger (arXiv 1201.3255), which give an effective version of Maurin's theorem, the set is computable: height and degree are bounded, so Northcott enumeration works and each candidate is tested by computing its relation lattice. For each point found, the admissible n are computed (Masser; Ge).
- r* = 0: G' ⊂ H_n for all generic n, so every c̃ ∈ U works. Answer yes.
- r* = 1: for generic n the characters defining H_n ∩ G' span a rank-one lattice. Each defining character has the form a + nb (in the character group of G'), and these vectors are pairwise parallel for all n. Comparing the coefficients of the 2 × 2 minors, which are quadratic in n, there are two possibilities. Either all of them are rational multiples λ_i(a + nb) of one affine family, or all of them lie on one fixed line Zp.
 - In the first case the conditions say Φ(c̃)^{a+nb} ∈ μ_e for an explicit e (the common denominator of the λ_i). Each value in μ_e gives one single condition γ(c̃) β(c̃)^n = ζ, with γ = Φ^a and β = Φ^b.
 - In the second case they say Φ(c̃)^p is a root of unity of order dividing gcd_i(a_i + n b_i).

 A single condition γ β^n = ζ is decided as follows. If β is non-constant, put F_n = γ β^n − ζ on U' = U ∖ (zeros and poles of γ, and the finite exceptional sets). If F_n had no zero on U', then u = γ β^n / ζ and v = −F_n/ζ would be S-units with u + v = 1 for S = Ū ∖ U', a set independent of n. By (T2), |n| deg β − deg γ ≤ deg u ≤ 2g(Ū) − 2 + |S|. So for |n| beyond an explicit bound F_n has a zero on U', and the answer is yes. If β is constant and not a root of unity, γ(c̃) = ζβ^{−n}: a non-constant γ omits finitely many values, so all but finitely many n work; a constant γ is decided by the relation lattice. If β is a root of unity, finitely many residue classes reduce to algebraic equations.
 In the "fixed line" case, the root-of-unity condition is decided directly. Let w = Φ^p. If w is non-constant it takes every root-of-unity value outside a finite computable set. The orders allowed are the divisors of G(n) = gcd_i(a_i + n b_i), where the a_i + n b_i are integers. If two of these affine forms are not proportional, their gcd divides the non-zero integer a_i b_j − a_j b_i, so G is bounded and finitely many values remain to test. If all of them are rational multiples of one non-constant form, G(n) is unbounded, w takes a value of admissible order, and the answer is yes. If all of them vanish identically, every c̃ works. If w is constant, test its order.

The parity condition only restricts n to a residue class. All the "|n| large ⇒ yes" arguments above work inside any residue class, so it is respected throughout. ∎

**Corollary 3.** The fibre-dimension-2 class "constant point on a curve × one Pell torus, with jet conditions" over C[z] is decidable in Masser–Zannier case (c), unconditionally. Together with PFE (case (a), conditional), the only part of the class not yet decided is case (b).

*Proof.* Theorem 2, plus the decidable case distinction. ∎

## 3. Theorem 4 (case (b), value conditions)

Assume case (b): nP_D ∈ E_D for an elliptic subscheme E_D ⊂ J_D, n ≥ 1 minimal, and nP_D is non-torsion. (In the constant-isogeny sub-case there are no Pell parameters at all; see PFE Cor. 3.) The Pell parameters form the infinite set T_b = {c : nP_{D(c)} is torsion on E_{D(c)}}. For c ∈ T_b let m_c be the order of P_{D(c)} and ε_c the corresponding unit. A *value condition* at a split point z_b is a ball condition of radius one: A(z_b), B(z_b) are prescribed by algebraic functions of c. By Section 3 of PolynomialPointsOnTwistedTori it becomes ε_c(z_b⁺)^k = κ(c) for the exponent k of the solution ±ε_c^k, with κ algebraic on a finite cover U of the base.

**Generalised Jacobian reformulation.** For c with D(c, z_b) ≠ 0, let G_c be the generalised Jacobian of y² = D(c, x) with modulus z_b⁺ + z_b⁻. It is an extension 1 → G_m → G_c → J_c → 0 whose class is the point z_b⁺ − z_b⁻ of J_c^∨ = J_c. Let P̃_c ∈ G_c be the class of ∞⁺ − ∞⁻. A function f with div f = k(∞⁻ − ∞⁺) exists iff kP_c = 0, and then kP̃_c is the image of f(z_b⁺)/f(z_b⁻) ∈ G_m. For f = ε^k we have f(z_b⁻) = f(z_b⁺)^{-1}, so kP̃_c = t(ε_c(z_b⁺)^{2k}) with t : G_m → G_c the inclusion. Put Q_c = t(κ(c)²). Then the value condition implies kP̃_c = Q_c, and conversely kP̃_c = Q_c implies the value condition up to the sign ±κ, which is a harmless second branch. So the problem is:

    find (c, k), k ≠ 0, with k P̃_c = Q_c,

for two sections P̃, Q of the semiabelian scheme 𝒢 → U. Equivalently, the section (P̃, Q) of 𝒢 ×_U 𝒢 meets the subgroup scheme Σ_k = {(x, y) : kx = y}, of relative codimension g + 1.

**Non-degeneracy hypothesis (ND).** The smallest subgroup scheme of 𝒢 ×_U 𝒢 containing a multiple of (P̃, Q) generically has relative dimension 3. It always has relative dimension ≤ 3: the abelian part of P̃ generates E_D up to multiples, which gives at most 2 for a G_m-extension of E_D, and Q adds at most 1 from G_m. ND fails exactly when the G_m-extension restricted to E_D splits along P̃ up to torsion (a Ribet-type or split situation), or when κ² is constant and multiplicatively dependent on the extension data.

**Theorem 4.** Assume case (b) and (ND). The set of c for which a value condition at a split point admits a Pell solution is finite and computable, CONDITIONAL on the announced statement ZilberPinkConjecture.lean (parts MixedShimura.ZilberPink and MixedShimuraBounds.EffectiveBound).

*Proof.* (i) *Optimality.* The universal object over which (J, extension class, P̃, Q) live is a mixed Shimura variety M of Kuga–Poincaré type: the fibre product of two copies of the G_m-torsor (Poincaré biextension) over the Kuga variety of pairs (abelian variety, point), over A_{g} with level. Its unipotent weight −2 part is one copy of Q(1) for each copy of G_m. We take the datum with u = 0 in the Lean notation (u is allowed to be zero), so that the G_m-directions are seen by special subvarieties. The section gives a curve V ⊂ M, after a finite base change of the computable cover U.

Let x_c ∈ V be the point of a solution (c, k), with base point b_c ∈ A_g. Since kP_c = 0, P̃_c lies in a torsion translate of the G_m-fibre. Since Q_c = kP̃_c, the pair lies in a torsion translate of the one-dimensional subgroup {(τ, τ^k)} of G_m². By Pink's description of special subvarieties of Kuga-type mixed Shimura varieties (properties (P1)–(P3) of PFE, in their mixed form), dim⟨x_c⟩ ≤ dim⟨b_c⟩ + 1.

On the other hand ⟨V⟩ lies over S_Y = ⟨image of U in the base⟩. By (ND) its fibre part has dimension 3, so δ(V) ≥ dim S_Y + 3 − 1 = dim S_Y + 2 > dim⟨b_c⟩ + 1 ≥ δ(x_c). The only subvariety of the curve V strictly containing x_c is V, so x_c is optimal in V.

(ii) *Count.* By EffectiveBound, the number of optimal points of V is at most ack(26, δ + s + 1). Here s bounds the datum and δ is a weight in which V is cut out. Hence there are at most e'·ack(26, δ + s + 1) parameters c, with e' the degree of the cover.

(iii) *Degree.* The solution set is Gal(Q̄/K)-stable, because the conditions are algebraic over K. So [K(c) : K] ≤ e'·ack(26, δ + s + 1).

(iv) *Height.* c ∈ T_b means that the section nP_D of the elliptic scheme E_D, which is non-torsion, specialises to a torsion point. By Silverman–Tate (Tate 1983, "Variation of the canonical height of a point depending on a parameter"; Silverman 1983, specialisation), ĥ(nP_{D(c)}) = ĥ(nP_D)·h(c) + O(√h(c) + 1). Since ĥ(nP_D) > 0, h(c) is bounded by a constant computable from explicit equations.

(v) *Enumeration.* By Northcott, finitely many algebraic c have bounded degree and bounded height, and they can be listed. For each such c, test whether P_{D(c)} is torsion and find m_c (Fact 0.2 of PFE). Then find all k with ε_c(z_b⁺)^k = ±κ(c), a relation among finitely many algebraic numbers (Masser; Ge). ∎

*Caveats (shared with PFE).* Bounding δ requires an explicit model of M by forms of known weight. We also read the Lean datum as Pink's mixed Shimura variety without checking line by line. The torus case of the Lean datum is checked in full in the companion package AnnouncedZilberPinkForTori. The constants in (iv) are explicit in principle but were not written out.

**Remark (consistency).** Without a value condition, T_b is infinite (Masser–Zannier case (b)). In case (c) the same defect count gives δ(V) = dim S_Y + 1, because P̃ then generates only the G_m-part, so x_c is never optimal. This matches the infinitely many (c, n) produced in Theorem 2 for a single M-condition. The announced Zilber–Pink statement therefore predicts exactly the dichotomy found unconditionally in Section 2.

## 4. What stays open, with the exact reduction

**Higher-order jets and ramified jets in case (b).** A ball of radius ≥ 2 at a split point, or any ball at a ramified point, adds linear conditions k·m_c·λ_κ(c) = λ'_κ(c) (Proposition 1 with ε_c of degree m_c). In case (b) the coefficients λ_κ(c) are the Taylor coefficients of the normalised third-kind differential d log ε_c / m_c. At parameters c ∈ T_b these are algebraic, but they are not algebraic functions of c: they come from the transcendental normalisation of periods. They are torsion-type conditions in the *additive* (vectorial) extension of J_c with modulus 2z_b⁺ + 2z_b⁻, or ramified analogues. Vectorial extensions are not mixed Shimura varieties: the Lean datum's weight-2 part carries characters e(χ·s), which are multiplicative. So the announced Zilber–Pink statement does not apply. The natural target is a relative Manin–Mumford statement for additive extensions of elliptic schemes, in the spirit of work of H. Schmidt on additive extensions and Bertrand–Masser–Pillay–Zannier on semiabelian surfaces. OPEN.

**Degenerate case (b) (ND fails).** The value condition becomes a torsion question for a section of a G_m-extension of an elliptic scheme. This is relative Manin–Mumford for semiabelian surface schemes (Bertrand, Masser, Pillay, Zannier), where Ribet sections give genuine exceptions with infinitely many torsion values. A decision procedure would have to recognise Ribet sections and handle them. OPEN.

## 5. Self-check

- Quantifiers. In Theorem 2 every bound (N_0, the Mason bound, the exceptional n) is computed from the input before any search; the search is over a finite, explicit set.
- Effectivity. Theorem 2 uses (T1) with explicit constants, (T2), Masser/Ge relation lattices and the effective Maurin theorem; none is announced. Theorem 4 uses the count (not the height part) of the announced statement, plus KNOWN Silverman–Tate.
- Field. All parameters are algebraic. A C-solution c in case (c) with generic jets yields Q̄-solutions by the Nullstellensatz applied to the algebraic system for fixed n; in Case A and Case B every argument produced algebraic c.
- Weakest step. Proposition 1: the spreading out of Proposition 2 of PolynomialPointsOnTwistedTori over a dense open of the parameter curve (uniformity of the ball decomposition). This is standard constructibility, but it is sketched, not written in full. In Theorem 4: the optimality computation rests on Pink's classification for the biextension-type mixed Shimura variety, which is quoted.
