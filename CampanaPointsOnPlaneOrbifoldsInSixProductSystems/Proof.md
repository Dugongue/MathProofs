# Campana points on plane orbifolds, and a six-product system that needs the truncated Vojta inequality

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

Status labels: PROVED / KNOWN / KNOWN-IMPLICATION / CONDITIONAL (on what) / OPEN.

## 0. The announced statement used

VojtaConjecture.lean, `Statement = vojtaExplicit ∧ vojtaBothDegrees`. We use only `vojtaExplicit = VojtaExplicitWith fiveExponentials threeFold`. Read exactly, for rational points (F = k = Q, so `finrank k F = 1`, `logRoot Q = 0`) it says:

- **Hypotheses.** V is a smooth proper geometrically integral variety over a number field k. K is a canonical divisor, D a divisor with normal crossings (`IsNormalCrossings`: étale-locally a product of parameters at every closed point), A a big divisor.
- **Data.** There is g and a datum Δ (an atlas with s coordinates on q + 1 affine charts, of "size" g: all chart functions satisfy integer polynomial relations of degree and coefficient-sum ≤ g, 2^g over the base coordinates τ). The search space for Δ is countable and the defining conditions are algebraic, so Δ is found by search for explicit V, K, D, A.
- **Exceptional set.** `Δ.exceptional e` = supp K ∪ supp D ∪ supp A ∪ (complements of charts) ∪ {σ_0 not a unit} ∪ {zeros and poles of H(τ) for every nonzero integer polynomial H of degree ≤ e and coefficient sum ≤ 2^e}. It is a proper closed set, explicitly computable from Δ and e. It contains every point whose coordinates τ satisfy a small polynomial relation, for instance every point with a coordinate τ_i equal to an integer of absolute value < 2^e.
- **Inequality.** For every ε > 0, for local heights (Weil functions) l_K, l_D, l_A with a modulus N (existence asserted; see §5 for computing it), for every finite set S of places and every point P ∉ `Δ.exceptional (max (G g) B)` with B = threeFold(g + 1, ⌊1/ε⌋):

  h_K(P) + h_D(P) ≤ N^{(1)}_{D,S}(P) + ε h_A(P) + B + weilTerm(S, ε, N),

  where N^{(1)}_{D,S}(P) = Σ_{w not over S} min(l_D(P, w), log Nw) is the **truncated counting function** and weilTerm(S, ε, N) = (8 + ε) log N + 2(log 2 + Σ_{v∈S} log Nv).
- **Constants.** G(g) = fiveExponentials(g) = tower(5, 10^16 (g + 1)^5); threeFold(b, j) = tower(3, (j + 2)^{2^{2·10^15 (b+1)^5}}).

Two features matter below. The counting function is truncated at level 1: a prime dividing D(P) to any order contributes log p once. And the exceptional set is explicit, although enormous.

**Fidelity notes.** (i) The archimedean places count in N^{(1)} when S = ∅, but min(l_D, logNorm) = min(l_D, 0) there and l_D is bounded below for effective D, so this changes only constants. (ii) The statement is for divisors with normal crossings on smooth proper V; every application below arranges this explicitly.

## 1. What truncation adds

**Lemma 1.1 (truncation is vacuous on integral points).** Let U = V ∖ D and P ∈ U(O_{k,S'}) for a finite S' ⊇ S containing the primes of bad reduction of a model. Then N^{(1)}_{D,S}(P) ≤ Σ_{w ∈ S'∖S} log Nw + O(1). So on integral points of U the truncated inequality is the log Lang–Vojta inequality h_{K+D} ≤ ε h_A + O(1). PROVED.

*Proof.* For w ∉ S', integrality gives l_D(P, w) = 0. That holds exactly, by the modulus clause of the Lean statement: |l_D + log|f|_w| ≤ log max(|N|_w, |N|_w^{-1}) = 0 at w ∤ N with w-integral chart coordinates. The other places contribute at most log Nw each. □

So the truncated form says nothing new about integral points of a variety *as such*. Its new content enters through **Campana conditions**: points where D is met only to high order. In product systems these arise from fibrations whose fibres over a divisor are all multiple.

**Theorem 1.2 (effective Campana degeneracy). CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`).** Let X be smooth projective over Q and D = Σ D_i a normal-crossings divisor. Let m_i ∈ {2, 3, …} ∪ {∞}, Δ = Σ (1 − 1/m_i) D_i, and assume K_X + Δ is big. Call P ∈ X(Q) ∖ D a (Δ, S)-Campana point if, for every prime p ∉ S, the intersection multiplicity n_p(D_i, P) is 0 or ≥ m_i (with m_i = ∞ meaning 0). Then one computes from the equations:
- a proper closed subset Z ⊊ X;
- a number H_0;

such that every (Δ, S)-Campana point off Z has height ≤ H_0.

The qualitative statement (Vojta ⇒ Campana points of a general-type snc orbifold are not Zariski dense) is KNOWN-IMPLICATION: Abramovich and Várilly-Alvarado, arXiv:1608.05651, Corollary 3.3 (in an ε-form). New here: the exceptional set and the height bound are explicit from the Lean constants.

*Proof.* Kodaira's lemma gives n ≥ 1 and an effective divisor E with n(K + Δ) ∼_Q A + E, where A is ample; both are found by search. Apply the inequality to (X, K, D, A) with ε = 1/(2n). For a Campana point P and a prime p ∉ S ∪ S_0 (S_0 the primes dividing the modulus N), min(l_D(P, p), log p) is log p if some n_p(D_i, P) > 0 and 0 otherwise. By the Campana condition it is at most Σ_i (1/m_i) n_p(D_i, P) log p = Σ_i (1/m_i) l_{D_i}(P, p). Primes in S_0 contribute at most log N. Summing:

 N^{(1)}_{D,S}(P) ≤ Σ_i (1/m_i) N_{D_i}(P) + log N ≤ Σ_i (1/m_i) h_{D_i}(P) + C_1,

because the proximity part of h_{D_i} is bounded below by an explicit constant. Hence h_{K+Δ}(P) ≤ ε h_A(P) + C_2 off the exceptional set. Off supp E, h_{K+Δ} ≥ (1/n) h_A − C_3. So h_A(P) ≤ 2n(C_2 + C_3). Take Z := `Δ.exceptional(max(G g, B))` ∪ supp E. □

## 2. Plane orbifolds with a smooth Campana curve

Fix F ∈ Z[a, b] of degree δ. Assume:
- the affine curve C° = {F = 0} is smooth;
- its closure C ⊂ P² meets the line at infinity L_∞ transversally in δ distinct points (equivalently, the leading form of F is squarefree).

Then L_∞ + C has normal crossings. Write P = (a, b) and h(P) = log max(|a|, |b|, 1).

**Theorem 2.1. CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`).** Let m ≥ 2 with δ(1 − 1/m) > 2. Then there are an explicit proper closed Z_F ⊊ A² and an explicit H_0 such that every (a, b) ∈ Z² ∖ Z_F with F(a, b) nonzero and m-full satisfies h(a, b) ≤ H_0. The same holds when F is reducible, as long as C° is smooth and L_∞ + C has normal crossings (e.g. F = ℓ_1ℓ_2ℓ_3 with three affine forms in general position). The condition is then on the value F(a, b), not on the separate factors.

*Proof (direct, which also handles reducible F).* Take X = P², D = L_∞ + C, A = H, S = ∅.
- h_K = −3h + O(1) and h_D = h + δh + O(1).
- At a prime p ∉ S_0, l_D(P, p) = v_p(F(a, b)) log p, since L_∞ does not meet integral points at finite places. So N^{(1)}_D(P) ≤ log rad F(a, b) + log N.
- For m-full values, rad F(a, b) ≤ |F(a, b)|^{1/m} ≤ (c_F e^{δh})^{1/m}.

The inequality becomes

 (δ − 2) h ≤ (δ/m) h + ε h + C, i.e. (δ(1 − 1/m) − 2 − ε) h ≤ C,

for P off the exceptional set. Choose ε = (δ(1 − 1/m) − 2)/2. □

The numerical condition δ(1 − 1/m) > 2 is exactly "K_{P²} + L_∞ + (1 − 1/m)C is big". Its first cases are:

| δ | least m | example |
|---|---|---|
| 3 | 4 | cubic values that are 4-full |
| 4 | 3 | quartic values that are 3-full |
| ≥ 5 | 2 | quintic values that are powerful |

For δ = 3, m = 3 the orbifold is log Calabi–Yau and nothing follows.

**Example 2.2 (consistency with the shape of Z).** F = ab(a + b + 1), m = 4: "a, b, a + b + 1 with 4-full product". The lines b = −1 and a = −1 carry infinitely many solutions, e.g. b = −1, a = x⁴ with x ∈ Z. They have small coefficients, so they lie in the Lean exceptional set: no conflict. In general, for every curve carrying infinitely many solutions, the announced statement forces that curve into Z. A curve of degree and height polynomial in those of F always qualifies, since e is a tower in g ≥ log H(F).

## 3. The six-product system

Let M_4 := {c⁴d⁵ : c, d ∈ Z}. These are the integers whose prime exponents all lie in the numerical semigroup ⟨4, 5⟩ = {0, 4, 5, 8, 9, 10, 12, 13, …}. Every element of M_4 is 4-full, and c⁴d⁵ = (cd)⁴·d.

**Proposition 3.1 (encoding). PROVED.** For affine forms ℓ_0, ℓ_1, ℓ_2, ℓ_3 in (a, b), the equation ℓ_1ℓ_2ℓ_3 + ℓ_0 = c⁴d⁵ is the following H_6 instance (six product constraints):

 ℓ_1·ℓ_2 = P, P·ℓ_3 = Q, c·d = e, e·e = E, E·E = E', E'·d = Q + ℓ_0.

The solution set is isomorphic, by projection, to U_F := {(a, b, c, d) : F(a, b) = c⁴d⁵} with F = ℓ_1ℓ_2ℓ_3 + ℓ_0, a threefold in A⁴. For general ℓ_i (squarefree leading form, smooth affine cubic), F satisfies the hypotheses of §2 with δ = 3. Linear and congruence side conditions on (a, b, c, d) are allowed in H_n and are carried along.

**Theorem 3.2 (decision procedure). CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`), together with effective Siegel for curves (EffectiveMordellSharp.lean, or AbcInequalityRationals.lean via the Elkies–Surroca route, as in the package AnnouncedAbcCrossoverIndexAndDependencyWeb) and the effective Orbifold Mordell of EffectiveOrbifoldMordellAndNonSpecialSurfaces (AbcInequalityFields.lean).** For F as in §2 with δ = 3 (or any δ, m with δ(1 − 1/m) > 2 and gadget c^m d^{m+1}), the solution set of F(a, b) ∈ M_4, with congruence conditions on (a, b), is computable relative to one oracle: the **Euclidean (2, 2) problem** "does c₀(t − α)^{k_1}(t − β)^{k_2} ∈ M_4 have a solution t in a given residue class", with k_1, k_2 ∈ {2, 6, 7, 11}. With m ≥ 5 and gadget c^m d^{m+1}, weight-1/2 roots can still occur, so the same residue remains.

*Proof.*
1. **Points off Z_F.** By Theorem 2.1 they have height ≤ H_0: finite search.
2. **Points on Z_F.** Z_F is an explicit finite union of curves Γ. Decompose and normalise; for each Γ:
   - **(a) Γ = C** (F = 0; then c = 0 or d = 0). C° is an affine cubic with three places at infinity, so it is finite and computable by Baker–Coates (genus 1) or Baker (genus 0).
   - **(b) Γ ≠ C with infinitely many integral points.** Siegel's theorem limits this to genus 0 with ≤ 2 places at infinity. All other Γ have finitely many integral points, found by effective Siegel (conditional as stated).
   - **(c) Γ ≅ A¹ over Q** (one place at infinity). The integral points form finitely many cosets t ∈ t_0 + (1/D)Z under a polynomial parametrisation (a(t), b(t)). Put G(t) = F(a(t), b(t)). A root of G of multiplicity k imposes, at primes not dividing a fixed integer, k·v_p(t − t_j) ∈ ⟨4, 5⟩. The least admissible positive valuation is v = 4 for k = 1, 2 for k = 2, 3 for k = 3, and 1 for k ∈ ⟨4, 5⟩. This gives Campana weights 3/4, 1/2, 2/3, 0, and 1/2 for k ∈ {6, 7, 11}. The base orbifold is (P¹, [∞] + Σ_j w_j[t_j]):
     - **Σ w_j > 1 (general type):** finitely many t, computable by effective Orbifold Mordell (cited, conditional on AbcInequalityFields.lean).
     - **Σ w_j ≤ 1 with at most one root of positive weight (type (μ)):** the condition reads c₀u^k·(units at finitely many primes) ∈ M_4 for u in a residue class. That is decidable: the local conditions are finitely many congruence conditions at the primes dividing c₀D, and Dirichlet's theorem plus CRT realise any locally admissible u with u's other prime exponents chosen in a sufficiently divisible class. PROVED (standard; the same argument as type (μ) in PowerfulPolynomialValuesDecidabilityBoundary).
     - **Σ w_j = 1 with two roots of weight 1/2:** the Euclidean (2, 2) problem, the oracle.
   - **(d) Γ with two places at infinity** (Γ ≅ G_m over Q, or a Pell conic). If G has a root, the base orbifold (P¹, [∞_1] + [∞_2] + w[t_0]) has degree > 2: finite and computable. If G has no root on Γ°, then G is a unit on Γ°, hence a constant c on Γ°(Z): decide whether c ∈ M_4 and enumerate.
3. Congruence conditions restrict each step to residue classes and change nothing above. □

The Euclidean (2, 2) problem is the residue identified for one unknown in PowerfulValuesOfQuadraticsAndPellSeeds (Thm 4: type (2, 2) is a quadratic with congruences being powerful). There it is reduced to a local–global conjecture (Conj LG), which would make it decidable. So Theorem 3.2 is a full decision procedure under that conjecture.

## 4. Why the earlier announced-statement methods do not reach U_F

**Proposition 4.1 (not log general type). PROVED.** κ̄(U_F) ≤ 2 < 3 = dim U_F. So the log Lang–Vojta statements (BombieriLangHeights `LogarithmicHeights.Special`, used for integral points of log general type in IntegralPointsInManyUnknownsUnderAnnouncedLangVojta and earlier packages) say nothing about U_F.

*Proof.* The projection π : U_F → A²_{(a,b)} has general fibre {c⁴d⁵ = F(a, b)} ≅ G_m over Q̄ (gcd(4, 5) = 1), with κ̄ = 0. Iitaka's easy addition gives κ̄(U_F) ≤ κ̄(fibre) + dim(base) = 2. □

Remark: U_F is a hypersurface of degree 9 in A⁴, so the degree criterion "Σ d_i ≥ n + 1 ⇒ log general type" (IntegralPointsInManyUnknownsUnderAnnouncedLangVojta, 1.1) would predict log general type. That criterion needs smooth closure and smoothness at infinity, both of which fail here. The example shows the hypothesis is essential.

**Proposition 4.2 (no general-type orbifold fibration over a curve through the boundary fibre).**
- (a) Every fibration f : U_F ⇢ B onto a curve whose Campana orbifold base is of general type factors through π. PROVED.
- (b) Among the pencils g on A² (so f = g ∘ π), none whose fibre over one point lies entirely at infinity (that is, g a polynomial map A² → A¹) has a general-type orbifold base. PROVED.
- (c) For pencils with no fibre supported at infinity, Riemann–Hurwitz on a general line leaves only finitely many identity types, of degree N ≤ 42. Each type can be checked for a given F by elimination. We did not trace them. OPEN in general; we expect none for general F.

*Proof.*
- **(a)** The fibres of π over F ≠ 0 are curves with normalisation G_m. By the orbifold Riemann–Hurwitz lemma (OrbifoldFibrationsOfThreeProductSurfaces, Result 1), such curves lie in fibres of any GT-orbifold fibration. π has connected fibres over a normal base, so f factors through π. Over a general point of C the fibre of π is {c = 0} (multiplicity 4) ∪ {d = 0} (multiplicity 5). So the orbifold base of f is the Campana base of the pair (P², L_∞ + (3/4)C) under g, with L_∞ as boundary (weight 1).
- **(b) Weights.** Let P = g be a polynomial; its fibre at ∞ has weight 1. A GT base needs finite fibres with total weight > 1. On a general line, P has degree N and is totally ramified at ∞. Riemann–Hurwitz gives Σ_{finite t}(N − #P^{-1}(t)) ≤ N − 1. A fibre all of whose components have multiplicity ≥ 2 contributes ≥ N/2. So at most one such fibre exists, of weight 1 − 1/m_0 with m_0 ≥ 2. The only other fibre of positive weight contains C.
  - Write the C-fibre as P − t_1 = λF^j R, with R the remaining part. If R has a reduced component, the fibre has weight 0. If R is empty, then N = 3j.
  - Riemann–Hurwitz with both special fibres forces j = 1 (compute: N − 1 ≥ N/2 + (N − 3 − (N − 3j)/2) gives j ≤ 4/3).
  - With j = 1 and R empty, N = 3 is odd and m_0 = 2 is impossible. m_0 = 3 means F − t_0 = λℓ³, contradicting the squarefree leading form.
  - With j = 1 and R of multiplicity r ≥ 2, total weight > 1 forces (r, N) = (3, 6), i.e. an identity λQ² = Fℓ³ + c with Q a cubic and ℓ linear.
- **(b) Excluding the identity.** Then c ≠ 0, since F is irreducible and not a square factor. In k̄[a, b]: Fℓ³ = (√λ Q − √c)(√λ Q + √c), with coprime factors. ℓ³ divides one of them, which has degree 3, so that factor is κℓ³. The other is F/κ, and their difference is the constant 2√c. So F = κ²ℓ³ + const, whose leading form is a cube: contradiction. (For reducible F = ℓ_1ℓ_2ℓ_3 + ℓ_0 the same argument applies with "irreducible" replaced by "squarefree".)
- **(c)** The Riemann–Hurwitz inequality bounds the total weight of the non-C fibres by 2 − (1 + contribution of the C-fibre)/N. Going through the multiplicity of R (r = 2: none; r = 3: N ≤ 42; r = 4: N ≤ 25; r ≥ 5 or j ≥ 2: N bounded similarly) leaves finitely many identity types λ_1Q_1^{m_1} + λ_2Q_2^{m_2} = F·R^r of bounded degree. □

So for the fibrations most likely to exist (polynomial pencils), the effective Orbifold Mordell from the announced abc does not decide U_F. It also does not decide U_F via the log Lang–Vojta statement. The decision uses the two-dimensional orbifold (P², L_∞ + (3/4)C), which only the truncated Vojta inequality reaches.

**Corollary 4.3 (product counts). PROVED (counting), with 4.2(c) as caveat.**

| step | products |
|---|---|
| abc first essential (PowerfulPellCoordinatesInProductSystems, within the "Pell + monomial" family) | 5 |
| truncated Vojta in dimension 2 first essential (this package) | **≤ 6** |

The six products of Proposition 3.1 are optimal among the gadgets c^m d^{m+1} = (cd)^m d combined with curves of degree δ built from products of affine forms:
- the gadget costs 3, 4, 4, 5 for m = 2, 3, 4, 5;
- a degree-δ curve ℓ_1⋯ℓ_δ + ℓ_0 costs δ − 1;
- δ(1 − 1/m) > 2 forces (δ, m) ∈ {(5, 2), (4, 3), (3, 4), …}, with totals 7, 7, 6, ….

Whether 5 products suffice for a truncation-essential instance is OPEN.

## 5. Self-check

- **Quantifiers.** The Lean statement quantifies "∃ g, Nonempty (Data …)" and then "∀ Δ", so any found Δ works. "∃ N, IsModulus" is existence only. N is computed from Δ by the effective Nullstellensatz applied to the chart transitions, which makes the Weil functions explicit. This is standard, but we did not write it out: **weakest step 1**.
- **Rational, not integral.** Theorem 2.1 uses rational points of P² with integrality along L_∞. The archimedean place is in the LHS heights and contributes ≤ 0 to the truncated count, which is harmless.
- **Normal crossings.** Needed for L_∞ + C. It holds by assumption (transversal at infinity, C° smooth) and is decidable from F.
- **Effectivity of Z_F.** Z_F is a finite union of curves of degree ≤ e with e a tower exponential. It is explicit, not small. The recursion in Theorem 3.2 runs over all its components. This is "computable" in principle only.
- **Proposition 4.2(c)** is not traced: **weakest step 2**. It affects only the claim that abc alone does not suffice, not Theorem 3.2.
- **Unconditional status.** We know no unconditional proof that cubic values F(a, b) are 4-full only on finitely many curves plus a finite set. Counting results give density zero only. OPEN unconditionally.

## 6. Consequences for the project's thresholds

- **m*(H).** Unchanged: 3 ≤ m* ≤ 99. Theorem 3.2 decides a class inside H_6, not all of H_6, and H_3 stays open: the H_3 surface strata are settled negatively in OrbifoldFibrationsOfThreeProductSurfaces; higher strata in the companion package TruncatedVojtaOnLogCalabiYauProductStrata.
- **ν(Z) accounting.** IntegralPointsInManyUnknownsUnderAnnouncedLangVojta (3.1) locates ν(Z) at varieties not of log general type. Theorem 3.2 shows that this residual class still contains equations in 4 unknowns, such as F(a, b) = c⁴d⁵, that the truncated inequality decides (modulo the Euclidean oracle). So the conditional residue for ν(Z) is smaller: varieties not of log general type *and* not fibred over a general-type Campana orbifold of any dimension. The bounds 3 ≤ ν(Z) ≤ 11 do not move.
- **Reverse direction.** No conflict with undecidability. If a Diophantine family U → A^k realises a non-recursive set W ⊂ Z^k and its Campana base (P^k, H_∞ + Δ_f) is of general type, Theorem 1.2 puts W inside the explicit Z up to a finite set. So the undecidability is carried by a proper subfamily, and by recursion by a subvariety whose induced orbifold is not of general type. The known universal constructions (Pell tori, products of conics, one-parameter families with base A¹ and no multiple fibres) have such bases.

## References

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (VojtaConjecture.lean; AbcInequalityFields.lean, AbcInequalityRationals.lean, EffectiveMordellSharp.lean as named).
- D. Abramovich, A. Várilly-Alvarado, Campana points, Vojta's conjecture, and level structures on semistable abelian varieties, arXiv:1608.05651.
- P. Vojta, Diophantine Approximations and Value Distribution Theory, LNM 1239.
- F. Campana, orbifolds and special varieties (Ann. Inst. Fourier 2004; J. Inst. Math. Jussieu 2011).
- S. Iitaka (easy addition); A. Baker, J. Coates; C. L. Siegel; R. C. Mason, W. W. Stothers (polynomial abc).
- Companion packages: EffectiveOrbifoldMordellAndNonSpecialSurfaces, OrbifoldFibrationsOfThreeProductSurfaces, PowerfulPellCoordinatesInProductSystems, PowerfulValuesOfQuadraticsAndPellSeeds, PowerfulPolynomialValuesDecidabilityBoundary, IntegralPointsInManyUnknownsUnderAnnouncedLangVojta, AnnouncedAbcCrossoverIndexAndDependencyWeb, ThreeProductSystemsStrata.
