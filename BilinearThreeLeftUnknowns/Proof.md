References to Parts I–IV, Theorems 3–6, Lemmas 1–2, Lemma II.1 and Theorem II.2 are to [FewLeftUnknownsThreeToFive](../FewLeftUnknownsThreeToFive/Proof.md); Lemmas 1.1, 1.2, 2.1 and Cor. 3.3 are to [FewLeftUnknownsPinning](../FewLeftUnknownsPinning/Proof.md); Theorem A is in [FewLeftUnknowns](../ManinThresholdCompanions/FewLeftUnknowns.md).

# Part A. The variable-base Lucas family inside BLIN_3 (undecidability side)

Notation as in K0. Lucas pair: (X,d) = (u_n(2T), u_{n−1}(2T)), |T| ≥ 2, equivalently 2Xd | X²+d²−1 with T the quotient (Part I, Lemma R2.1). α = α_T = T + √(T²−1) (the root with |α| > 1), L_T = Q(√(T²−1)), α² = 2Tα − 1, α^n = Xα − d. Informal proofs, not audited.

**Top finding.** In BLIN_3 the index n of a variable-base Lucas pair is visible only modulo a fixed polynomial in the base. For each instance there are C, T_0 and a nonzero Q ∈ Z[T] with this property: for |T| > T_0 and |n| > C, whether (T,n) is a solution depends only on T and on (u_n(2T), u_{n−1}(2T)) mod Q(T). So the solution set is invariant under n ↦ n + p(T), with p(T) ≤ Q(T)² (Theorem A.1). The exponential band of Theorem II.2 disappears: the window is a constant, not C log|z|. Every r.e.-encoding that reads n as an integer is dead at r = 3. That includes Matiyasevich–Robinson 3-unknown exponential Diophantine equations, base-2T digit masking and register machines. L3 is decidable iff one residual "channel II" problem is decidable; that problem is about prime factors of Q(T) and discrete logarithms of α_T modulo Q(T). That problem is OPEN.

---

## R1. Budget: there is no free z at r = 3 (K1 correction to the task premise). PROVED-informal for Lemma 3.1-type pins

**Proposition A.0.** The variable-base Lucas family available in BLIN_3 is exactly
  L3 := ∃(X,d) ∈ Z²: 2Xd | X²+d²−1 ∧ Σ(X,d), with Σ any PolyLin_2 system
(the quotient T may enter Σ polynomially through monomial chains). L3 ≤ BLIN_3 uses the third left unknown as the anchor of Lemma 1.1. "Lucas pair + one more free integer z" is PolyLin_3 ≤ BLIN_4, not BLIN_3.
- *The Lucas pair cannot be its own anchor.* Cor. 3.3 / Lemma 3.1 need a pin form G with constant coefficients. The Lucas relation X²+d²−2TXd = 1 has the variable quotient T as a coefficient, and T is defined only through the constant 1, which is what the anchor supplies. That is circular.
- *A different constant-coefficient pin G(X,d,z) = ±1 kills one of the two freedoms.* Suppose some coefficient of z^j (j ≥ 1) in G is a nonzero binary form g_j(X,d). For fixed (X,d) with g_j(X,d) ≠ 0, G = ±1 is a nontrivial polynomial equation in z, so z takes finitely many values (z is algebraic over (X,d), not free). The remaining points lie on g_j(X,d) = 0, a finite union of lines through 0. If G does not involve z, then G(X,d) = ±1 is a binary form value. In both cases (u_n, u_{n−1}) is restricted to a curve {F(X,d) = 0} with F not a power of X²−2TXd+d² (F has constant coefficients). By the dominance argument of R2 (step 0), that forces |n| ≤ C for |T| > T_0. So at most one of {index freedom, free z} survives.
- *Anchor-free projective variant.* Homogenising "1" as z² gives 2Xd | X²+d²−z² with gcd(X,d,z) = 1, i.e. X² − 2T'Xd + d² = z². For each (T', z) its solutions are the representations of z² by a binary quadratic form of discriminant 4(T'²−1), and these have unboundedly many classes. This is the general W ≠ ∅ main stratum of Part III (D_1 = 2Xd, H_1 = X²+d²−z², W = {(±1:0:1),(0:±1:1)} ≠ ∅), not "Lucas × Z". Note: L3 itself lives on the Markoff-type cubic surface X²+d²−2TXd = 1, inside the open W ≠ ∅ stratum. That placement is consistent with Part III.

Status: PROVED-informal for pins of Lemma 3.1 / Cor. 3.3 shape. That no other anchor-free BLIN_3 construction produces Lucas × Z is not proved in general, but such a construction would be a new pinning lemma.

---

## R2. Theorem A.1 (variable-base index invisibility). PROVED-informal

**Theorem A.1.** Let Σ(T,X,d) be a PolyLin system, and S = {(T,n) : |T| ≥ 2, Σ(T, u_n(2T), u_{n−1}(2T)) solvable}. One can compute C, T_0 and a nonzero Q ∈ Z[T] such that:
(i) if |T| ≤ T_0, the section S_T is a finite set plus a periodic set in n (Lemma II.1 with m = 0, since T²−1 is not a square);
(ii) if |n| ≤ C, the section S^n = {T : (T,n) ∈ S} is a finite set plus a periodic set in T (Lemma 2.1: Σ(T, u_n(2T), u_{n−1}(2T)) is PolyLin_1 in T);
(iii) if |T| > T_0, then either S_T ⊆ [−C, C], or there is a set R_T of residue pairs mod Q(T) such that for |n| > C:
  (T,n) ∈ S ⟺ (u_n(2T), u_{n−1}(2T)) mod Q(T) ∈ R_T.
  Hence S_T ∖ [−C,C] is a union of classes mod p(T) := ord(α_T in (Z[α_T]/Q(T))^×) ≤ Q(T)².

*Proof.* Lemma II.1, with the fixed unit ε and the parameter z replaced by one transcendental α. The unit then varies with the parameter.
- *Setting.* Put K = Q(α) with α transcendental, T = (α+α⁻¹)/2 and β = α^n. Then u_n(2T) = (β−β⁻¹)/(α−α⁻¹) and u_{n−1}(2T) = (βα⁻¹−β⁻¹α)/(α−α⁻¹). Every datum of Σ becomes an element of K[β^{±1}], which is a PID whose units are cβ^k. Specialising α ↦ α_T is a ring map Q[α^{±1}] → L_T. The conjugation of L_T acts as α ↦ α⁻¹, so N_{L_T/Q}(P(α_T)) = P(α_T)P(α_T⁻¹) is a polynomial in T of degree ≤ c·deg P. α_T is a unit and |α_T| ∈ [|T|, 2|T|].
- *Step 0 (dominance; equations).* Let P(α,β) = Σ_{j=j0}^{j1} p_j(α)β^j ∈ Q[α^{±1}][β^{±1}] be nonzero with p_{j1}, p_{j0} ≠ 0. There are N_0, T_0 such that P(α_T, α_T^n) ≠ 0 for |n| > N_0 and |T| > T_0. Proof: the p_j(α_T) are bounded above by c|α_T|^e and, off finitely many T, |p_{j1}(α_T)| ≥ c'|α_T|^{−e}. For n > 2e + O(1) the term β^{j1} beats the sum of the others; n < 0 is symmetric with j0. N_0 does not depend on T. This bounds n on rank drops, on roots of (ρ+1)-minors and on polynomial equations.
- *Generic exclusions.* Each Bezout identity of Lemma II.1 (for the M_i', the H_l', and G_1, H_1) holds in Q[α^{±1}][β^{±1}] after multiplying by a nonzero E(α), E'(α), R(α), q(α). Leading and trailing coefficients are nonzero off finitely many T, and those finitely many T go into T_0.
- *Local bound.* For a prime λ of L_T put K_λ := v_λ(dEE'Rq(α_T)). Then Q_0(T) := N(dEE'Rq(α_T)) ∈ Z[T] is nonzero, and Π_λ Nλ^{K_λ} ≤ |Q_0(T)| ≤ c|T|^k. As in II.1, Heger's criterion forces v_λ(G_1(α_T,α_T^n)) ≤ 3K_λ, with equality to 0 where K_λ = 0.
- *G_1 a nonunit* (β-exponents a < b). F_n := N(dG_1(α_T, α_T^n)) is a nonzero rational integer for |n| > N_0 (Step 0), so |F_n| ≤ |Q_0(T)|³ ≤ c|T|^{3k}. Also F_n = G_1(α_T,α_T^n)·G_1(α_T⁻¹,α_T^{−n}) is a Laurent polynomial in β of β-span ±(b−a), with extreme coefficient g_b(α)g_a(α⁻¹) ≠ 0. By Step 0, |F_n| ≥ c|α_T|^{(b−a)|n| − e} for |n| > N_0. Since |α_T| ≥ |T|, we get (b−a)|n| ≤ 3k + e + O(1). So S_T ⊆ [−C, C] with C independent of T. (In II.1 the unit was fixed and the bound was poly(|z|), giving |s| ≤ C log|z|. Here the unit grows with the parameter, and the window collapses to a constant.)
- *G_1 a unit.* For λ with K_λ = 0 the criterion holds automatically. For λ | Q_0(T) it depends on v_λ of finitely many fixed elements of d⁻¹Z[α^{±1}, β^{±1}] at (α_T, α_T^n), truncated at 3K_λ+1. That is a function of α_T^n mod λ^{3K_λ+1+v_λ(d)}, and λ^{3K_λ+1+v_λ(d)} | dQ_0(T)⁴. Take Q := dQ_0⁴ and use α^n = Xα − d. ∎

**Sanity checks (K2).**
- X | P(T,d): mod X we have d² ≡ 1, so X | P_0(T)² − P_1(T)², which forces bounded n (the nonunit case).
- u_n(2T) ≡ n mod 2T−2, so (2T−2) | X ⟺ (2T−2) | n. This is the unit case with Q = 2T−2.
- Part I: on lines X = c the solution set is finite.
- Lemma II.1 and Lemma 2.1 are the sections (i) and (ii).

## R3. Corollaries and kills. PROVED-informal

**Corollary A.2.**
- (a) *The index is not a free quotient.* No PolyLin system can force a quotient w = R(T,X,d) to equal n on a solution set with unbounded n. Proof: by A.1(iii), (T, n+kp(T)) are also solutions, so R(α_T, α_T^{n+kp}) = n + kp for all k. As k → ∞ the left side either grows exponentially or converges (by Step 0), while the right side grows linearly. Contradiction. KILLED.
- (b) No L3 instance pins n to a finite set per T containing some |n| > C. In particular none defines n = f(T) with f unbounded, n ≤ g(T), or "n is the base-(2T−2) reading of something".
- (c) *Small-index property.* If (T,n) ∈ S with |T| > T_0, then some (T,n') ∈ S has |n'| ≤ C + Q(T)². So the only unbounded search is over the base T.
- (d) *Kill list.*
  - Matiyasevich's "n ≡ X mod 2T−2, then compare with n < 2T−2": there is no second coordinate to compare with.
  - Matiyasevich–Robinson 3-unknown exponential Diophantine equations: they need the exponent as an integer coordinate.
  - Base-2T binomial masking (the digits of u_n(2T) are ±C(n−1−k,k)): extracting digit k needs (2T)^k with k ≠ n, i.e. a second Lucas pair. Modulo (2T−2)^k one only sees Σ_j C(n+j,2j+1)(2T−2)^j, a polynomial in n modulo a fixed polynomial in T.
  - Register machines / Fractran, and step-down arguments.
  All are KILLED at r = 3 by A.1 and (a)–(b).
- (e) *What the Matiyasevich facts give, exactly.* Mod (2T−m): X ≡ u_n(m). Mod u_k(2T): k | n. Mod (2T−2)^k: the low base-(2T−2) digits of n, set equal to constants. All of these are instances of channel II, with Q(T) a product of such polynomials.

## R4. Reduction of L3 to channel II. PROVED-informal (reduction); decidability OPEN

**Proposition A.3.** The parts (i) and (ii) of A.1, and the nonunit branch of (iii), are decidable, by Lemma II.1 (m = 0) and Lemma 2.1, which have computable windows and periods. So L3, and with it the whole Lucas family of BLIN_3, is decidable iff the following channel-II problem is decidable: given Laurent data in Z[α^{±1}, β^{±1}] and Q, decide

  ∃T (|T| > T_0) ∃n: for every prime λ | Q(T) of L_T, a fixed valuation comparison holds at (α_T, α_T^n), truncated at the level v_λ(Q(T)).

The primes involved are exactly those dividing a fixed polynomial value Q(T), and the shared index n couples them through α_T^n.
- *Lower bound (content).* Channel II contains ∃T,n: Q(T) | u_n(2T)² + 1. That forces every odd prime factor of Q(T) to be ≡ 1 mod 4 (Lemma N1), plus a discrete-log condition. So channel II carries Landau / Schinzel-type prime-factor existence questions for polynomial values. These are the same kind of obstruction as Part I's (H_R). No known undecidable problem has this shape.
- *Expected decidable subcase (not proved):* all irreducible factors of Q linear, as the analogue of Theorem 5(b). Choose T so that Q(T) is supported on a finite prime set B, and work ℓ-adically. The exponents v_ℓ(Q(T)) are unbounded, and periodicity of the local conditions in them is not checked.

Status: reduction PROVED-informal; channel-II decidability OPEN.

## Prior art
- Internal: Lemma II.1 / Theorem II.2 (fixed Δ). A.1 is its variable-base analogue; the new point is the constant window. Lemma 2.1, Lemma R2.1 and Lemma N1 are internal.
- Literature: Matiyasevich 1979 (3-unknown exponential Diophantine, quoted from Part II R1; not reread); Bombieri–Masser–Zannier would give Step 0 for general curves in G_m², but the elementary dominance argument suffices because our points are (α, α^n) with α ≈ 2T. No primary source was downloaded: none was used beyond the internal lemmas.


# Part B. The main stratum of BLIN_3 by the degree of D₁

Notation as in [FewLeftUnknownsThreeToFive/Proof.md](../FewLeftUnknownsThreeToFive/Proof.md) Part III (Theorem 4): Case II, instance after the content loop, ρ, m_k = D m_k′, Z₁ = V(m_k′), g′, h_l = H h_l′, Z_e, e, C = gcd(D,H), D = C D₁, H = C H₁, W = V(D₁) ∩ (V(H₁) ∪ Z_e). Main-stratum condition at a point P (primitive, D(P) ≠ 0, P ∉ Z₁):

(⋆) D₁(P)·g′(P) | H₁(P)·e(P).

"Quoted" means used without rereading the proof. All proofs informal, unaudited.

**Top finding.** Every main stratum with deg D₁ ≤ 2 and W = ∅ is decidable, including the case Z₁ ≠ ∅ that Prop 5(c) left CONDITIONAL. Together with Theorem 5 (deg D₁ ≤ 1, any W) and Theorem A run on lines and conics, this gives Theorem R5: **a BLIN_3 instance is decidable whenever all its determinantal data has degree ≤ 2**, i.e. deg D₁ ≤ 2 with W = ∅ when deg D₁ = 2, and every curve stratum has components of degree ≤ 2. The proof is modulo quoted inputs: Cao–Huang APSA for Spin, the classical theory of spinor norms, and decidability of Th(Q_ℓ). The degree-2 main stratum with W ≠ ∅ remains OPEN, but it is log Fano type. It is decidable conditional on SA-with-BM for one explicit log del Pezzo surface (R3). The degree trichotomy of D₁ is ≤ 2 log Fano / 3 log CY / ≥ 4 log general type.

---

## R1. W = ∅ forces H₁ constant (Bezout). PROVED

**Lemma R1.** If deg D₁ ≥ 1, then W = ∅ iff H₁ is a constant and Z_e ∩ V(D₁) = ∅ over Q̄.

*Proof.* Two plane curves meet in P²(Q̄) (Bezout), so V(D₁) ∩ V(H₁) ≠ ∅ when deg H₁ ≥ 1. ∎

*Consequences.*
- W ≠ ∅ is the generic case.
- In the W = ∅ case, (⋆) reads D₁(P)g′(P) | h·e(P) with h ∈ Z fixed.
- Moreover e(P) has only primes from a fixed finite set on the points of the main stratum with D₁(P) = d: at ℓ ∤ d, P mod ℓ ∉ V(D̄₁), and V(D̄₁) ∩ Z̄_e = ∅ for ℓ outside the primes of a resultant.
- So the only unbounded quantity left is g′(P), that is, Z₁-avoidance at almost all primes.

## R2. D₁ a conic, W = ∅: decidable for every Z₁. PROVED modulo quoted inputs

Prop 5(c) gives D₁(P) = d for finitely many computable d. Fix d ≠ 0. Let S be a finite computable set of primes containing:
- 2, ℓ | d·disc(D₁)·h, and the B of Theorem 5;
- the primes where V(m_k′ mod ℓ) ≠ reduction of Z₁;
- the primes where Z̄_e meets V(D̄₁);
- the primes where the closure of Y below has bad reduction.

For ℓ ∈ S let U_ℓ ⊂ X_d(Z_ℓ) be the set of primitive P with D(P) ≠ 0, g′(P) ≠ 0 and (⋆) holding ℓ-adically. Here X_d : D₁(x) = d ⊂ A³. U_ℓ is open and first-order definable in Q_ℓ (min of valuations of polynomials), and nonemptiness of definable sets is decidable (Ax–Kochen–Ershov; quoted, as in Theorem 5). Let Y := X_d ∩ Cone(Z₁ ∖ V(D₁)). It is a finite set of closed points, since a line through 0 meets X_d in ≤ 2 points. Cone(Z₁ ∩ V(D₁)) ∩ X_d = ∅.

**Local reduction.**
- For ℓ ∉ S, a point P ∈ X_d(Z_ℓ) satisfies (⋆)_ℓ if P mod ℓ ∉ Ȳ_ℓ. Indeed v_ℓ(d) = 0 and v_ℓ(g′(P)) = 0.
- Every P ∈ X_d(Z_ℓ) is primitive at ℓ ∤ d.
- So a global solution with D₁(P) = d is exactly a point x ∈ X_d(Z) with x ∈ U_ℓ (ℓ ∈ S), x ∉ V(D), and, for ℓ ∉ S, either x mod ℓ ∉ Ȳ_ℓ or compensation in (⋆)_ℓ.

Classify D₁ by its rank over Q.

**(i) rank 1, D₁ = κL².** Theorem 5(b).

**(ii) rank 2, split, D₁ = L₁L₂.**
- L₁ ≁ L₂: D₁(P) = d gives finitely many pairs L₁(P) = d₁, L₂(P) = d₂. Each is an affine line in Z³; apply Lemma 2.1 (periodic up to a finite set). Decidable.
- L₁ ∼ L₂: this is case (i).

**(iii) rank 2, Q-irreducible (the cylinder).** In a unimodular basis D₁ = q(x₁,x₂) with q an anisotropic binary form, and x₃ is free. If q is definite, finitely many (a,b) remain, each giving a line: Lemma 2.1. If q is indefinite:
- q(a,b) = d has finitely many orbits {±γ^k v_j} (Lemma A.3).
- Let w₀ kill the torsion of γ in Π_{ℓ∈S} T(Z_ℓ), T the norm-one torus. The closure of {γ^{r+w₀k}} in Π_{ℓ∈S} T(Z_ℓ) is γ^r Π_ℓ H_ℓ with H_ℓ an open subgroup of T(Z_ℓ). Reason: γ^{w₀} lies in the pro-ℓ parts ≅ Z_ℓ, and Ẑ → Π_{ℓ∈S} Z_ℓ is onto.
- H_ℓ is computable (the level j with γ^{w₀} ∈ T_j ∖ T_{j+1}) and defined by congruences.

*Algorithm.* Answer YES iff for some (j, r mod w₀) and every ℓ ∈ S the first-order sentence ∃τ ∈ H_ℓ ∃t ∈ Z_ℓ: (γ^r τ v_j, t) ∈ U_ℓ holds.
- *Necessity:* clear.
- *Sufficiency, step 1.* The good set is open, so pick a ball and an integer k realising it at all ℓ ∈ S at once (CRT on k mod a period, t mod Q_S). This fixes (a,b).
- *Step 2.* The primes ℓ ∉ S with (a,b) mod ℓ ∝ (z₁,z₂) mod ℓ for some z ∈ Z₁ ∖ V(D₁) are finitely many. At each, at most N₁ < ℓ residues of t are excluded; the vertex [0:0:1] is harmless because q(a,b) = d is a unit.
- *Step 3.* Finitely many t avoid V(D). Choose t by CRT. ∎

**(iv) rank 3, definite.** X_d(Z) is finite: enumerate.

**(v) rank 3, indefinite (the main case).** Let G = Spin(D₁). It has dimension 3, G(R) is noncompact, and it acts on X_d with stabilisers 1-dimensional tori. Put δ := −det(D₁)·d and K = Q(√δ).

*Lemma R2.1 (orbit lifting).* Let x₀ ∈ X_d(Q), and let S′ ⊇ S contain the primes where x₀ is non-integral or x₀ mod ℓ ∈ Ȳ_ℓ. Suppose U_ℓ ∩ G(Q_ℓ)x₀ ≠ ∅ for ℓ ∈ S, and x* ∈ G(Q_ℓ)x₀ with x* ∈ X_d(Z_ℓ) ∖ Ȳ_ℓ for ℓ ∈ S′ ∖ S. Then there is x ∈ G(Q)x₀ ∩ X_d(Z) with x ∈ U_ℓ (ℓ ∈ S), x mod ℓ ∉ Ȳ_ℓ (ℓ ∉ S) and x ∉ V(D).
- *Proof.*
  - The orbit map π: G → X_d, g ↦ gx₀, is smooth with 1-dimensional fibres. So 𝒵 := π^{-1}(Y) has codimension 2 in G.
  - Add an auxiliary prime ℓ₀ ∉ S′ and require g_{ℓ₀}x₀ mod ℓ₀ ∉ (V(D) ∩ X_d ∪ Ȳ)(F_{ℓ₀}). This is possible for large ℓ₀: the 𝒢(F_ℓ)-orbit has ≥ (ℓ² − ℓ)/2 points, against O(ℓ) bad ones.
  - Cao–Huang, Thm 1.6(i) (APSA off ∞ for Spin(q), n ≥ 3, q isotropic at ∞; quoted): G(Q) is dense in (G ∖ 𝒵)(A_f).
  - Approximate the adelic point with g_ℓ chosen at S ∪ (S′ ∖ S) ∪ {ℓ₀}, and g_ℓ = 1 elsewhere. This is legal: x₀ is integral and avoids Ȳ at those ℓ.
  - Then x = gx₀ is integral, avoids Ȳ_ℓ at every ℓ ∉ S, lies in U_ℓ at ℓ ∈ S since U_ℓ is open, and is off V(D) by ℓ₀. ∎

*Spinor bookkeeping (classical; Kneser, O'Meara §55, §92; quoted).* Fix a base point x* ∈ X_d(Q); one exists iff X_d(Q_v) ≠ ∅ for all v (Hasse–Minkowski).
- For P ∈ X_d(Q_ℓ), σ_P := τ_{P+x*}τ_{x*} ∈ SO maps x* to P, with spinor norm θ(σ_P) ≡ 2d(d + B(P,x*)) mod squares.
- The G(Q_ℓ)-orbit of P is determined by ε_ℓ(P) := (2d(d+B(P,x*)), δ)_ℓ, since θ(Stab P) = N(K_ℓ^*)Q_ℓ^{*2}.
- At ℓ ∉ S every P ∈ X_d(Z_ℓ) has ε_ℓ(P) = 1. Reason: SO(Z_ℓ³) is transitive on X_d(Z_ℓ) for ℓ ∤ 2d·det, θ(SO(Z_ℓ³)) ⊂ Z_ℓ^*Q_ℓ^{*2}, and units are norms from the unramified K_ℓ.
- Globally θ(SO(V)(Q)) = Q^*, because V is indefinite. A family (ε_v) is the class family of some x₀ ∈ X_d(Q) iff Π_v ε_v = 1, with ε_v = 1 wherever δ ∈ Q_v^{*2} (Hilbert reciprocity plus existence of t with prescribed symbols).

*Algorithm (v).* For ℓ ∈ S compute E_ℓ := {ε_ℓ(P) : P ∈ U_ℓ}, a first-order question over Q_ℓ.
- YES iff every E_ℓ ≠ ∅ and either (δ < 0) or (δ ∈ Q^{*2}) or (Π_{ℓ∈S} ε_ℓ = 1 for some choice ε_ℓ ∈ E_ℓ).
- *Necessity.* A global solution x gives ε_ℓ(x) ∈ E_ℓ. Also ε_ℓ(x) = 1 for ℓ ∉ S, and ε_∞ = 1 when δ > 0. So the product formula forces the condition.
- *Sufficiency.* Choose x₀ in the global class (ε_ℓ for ℓ ∈ S, 1 elsewhere, ε_∞ free when δ < 0). Then apply Lemma R2.1, with x* serving at the new bad primes of x₀ (same class there). ∎

This is exactly the Colliot-Thélène–Xu Brauer–Manin bit (one Z/2), now with Z₁-avoidance at all good primes.

**Theorem R2.** In Case II with D₁ of degree 2 and W = ∅, the existence of a main-stratum solution is decidable, uniformly. Status: PROVED modulo the quoted inputs (Cao–Huang Thm 1.6(i); Kneser's spinor norm facts; Th(Q_ℓ) decidability). This removes the CONDITIONAL tag on "conic, Z₁ ≠ ∅" in Prop 5(c).

*Prior art.*
- Kneser and Eichler: spinor genus.
- Colliot-Thélène–Xu, Compositio 145 (2009): BM for integral points on ternary quadrics; not downloaded, no free e-print found.
- Cao–Huang, arXiv:1906.06967, Remark 1.8(1): claims APSA with BM for q(x₁,x₂,x₃) = a₀, no displayed proof. Cao–Huang–Zhang, arXiv:2509.23320, repeat the claim. Lemma R2.1 plus the bookkeeping is a self-contained derivation of the special case we need, from their fully stated Thm 1.6(i).

## R3. W ≠ ∅: what is decidable, and the exact open core

**Lemma R3.1 (trivial YES).** If some component Γ of V(H₁) with Γ ⊄ V(D) has infinitely many rational points, the instance is solvable. At P ∈ Γ(Q) ∖ (Z₁ ∪ V(D)), the right side of (⋆) is 0. PROVED. This covers every linear factor of H₁, and every conic factor with a rational point (Hasse–Minkowski decides which).

**Lemma R3.2 (archimedean cut).** Suppose deg m_k′ = 0 (so Z₁ = ∅) and V(D)(R) = ∅. Then the solutions are finite and computable.
- *Proof.* d_ρ(M(P)) = |D(P)|g′(P) divides every h_l(P). Here deg D = ρ and deg h_l = ρ − 1.
- Points with all h_l(P) = 0 lie on V(H) ∪ Z_e. The finite part is checked directly; V(H) is a curve stratum. ∎
- PROVED.

**Lemma R3.3 (bounded part).** For deg D₁ = 2 and any W, "∃ solution with D₁(P) | N" is decidable for each N. R2 applies verbatim with d | N: at ℓ ∉ S, avoidance of Ȳ_ℓ is still sufficient, and in the necessity direction the components outside S can be replaced freely. PROVED (same inputs as R2).

**The core (deg D₁ = deg H₁ = 2, Z_e = ∅, V(H₁)(Q) finite).**
- (⋆) gives E′H₁(P) = tD₁(P) with t ∈ Z. So the solutions are the rational points of the conics C_t : E′H₁ − tD₁ = 0 with t ∈ Z, under local conditions at S and Z₁-avoidance.
- Equivalently, these are the integral points of U = Bl_W P² ∖ C̃_∞, a conic bundle over A¹_t with projective fibres and 3 geometric degenerate fibres.
- Here K + C̃_∞ = π^*(−H), so U is log Fano. With higher contact the iterated blow-ups keep K + D = π^*(−H), since D₁ is smooth at W.
- Decidable for each fixed t. Without the integrality of t (rational t) there is nothing to decide: X is rational.
- The integral-t version is a Schinzel/Dickson-type fibration problem. Green–Tao–Ziegler and Harpaz–Skorobogatov–Wittenberg need two base variables, and integral t collapses this to prime-tuples.
- An extra-prime trick (force P ≡ λw mod ℓ₁ for w ∈ W ∖ Z₁, with D₁(P) = ±d_S ℓ₁, sign chosen so that δ < 0) kills the spinor bit. It fails when no admissible ℓ₁ class meets the splitting field of W. Example: W defined over Q(√2), Q_S = 8. So a vertical Brauer obstruction can occur.
- **Status: CONDITIONAL.** Decidable assuming strong approximation with Brauer–Manin obstruction off ∞ for integral points of U, plus the computable finite Br(U)/Br(Q) of a rational surface. Unconditionally OPEN. No reduction of a known hard problem into this shape was found.

**Cubic D₁ with W ≠ ∅: the Markoff–Hurwitz shape.** D₁ = xyz, H₁ = Q quadratic: xyz | Q(P), i.e. Q(x,y,z) = t·xyz with t free.

*Proposition R3.4.* If the diagonal coefficients of Q are ±1 and Z₁ = ∅, existence with congruence conditions modulo a fixed N is decidable.
- *Proof.*
  - Vieta involutions x ↦ x′ = ±(rest)/x are integral. If |x| ≥ |y| ≥ |z| and |x| > c|y|, they lower max|·|.
  - At a fundamental point, |t||z| ≤ Cc. So finitely many (z,t), each a binary conic in (x,y): Lemma A.3.
  - The group generated by the involutions acts on (Z/N)³ compatibly with reduction, so the reachable residues of each fundamental point (or Pell family, periodic mod N) form a computable finite set. ∎
- PROVED-informal. For Q = x²+y²+z² this is Hurwitz (t ∈ {±1, ±3}).
- Non-unit diagonal coefficients give no involution: OPEN.
- With Z₁ ≠ ∅, avoidance along Vieta orbits is a gcd problem for orbit coordinates: OPEN.

Ghosh–Sarnak Hasse failures for x²+y²+z² − xyz = k concern fixed k; existence there is decidable by the same descent (Mordell; Ghosh–Sarnak fundamental sets). This is prior art, not a BLIN contribution.

## R4. deg D₁ ≥ 3, W = ∅: the form-representation frontier. PROVED (reduction) / OPEN (decision)

By R1, H₁ is constant. By Prop 5(c) the stratum is: ∃ primitive P with D₁(P) = d (finitely many d), local conditions at S, and Z₁-avoidance at ℓ ∉ S. That is FormRep(D₁, d) with congruences and avoidance. Conversely Theorem 3 puts FormRep(G, m) for any ternary G into BLIN_3. I did not verify that the image instance has D₁ = G.

Decidable subcases:
- (α) D₁ a product of linear and quadratic factors over Q (line·conic, three lines). Each factor value is bounded, which cuts to a line or to a Pell conic in a plane. Lemma 2.1, or the cylinder argument (iii) with the free coordinate replaced by the Pell orbit on a line, gives periodicity. PROVED-sketch.
- (β) D₁ the norm form of a totally real cubic field. The unit rank is 2 = dim T, so the closure of the unit orbit at S is open and congruence-definable. But Z₁-avoidance along a Zariski-dense unit orbit is not reduced: decidable for Z₁ = ∅ only. For a complex cubic the unit rank is 1 < 2 and the closure is a 1-dim ℓ-adic analytic subgroup (Skolem's setting): OPEN even with Z₁ = ∅. NEW observation: Z₁-avoidance on norm-form strata is a gcd-of-linear-recurrences problem (Corvaja–Zannier gcd bounds are not sharp enough).
- **Minimal open instance:** D₁ = x³ + y³ + z³, d = k cube-free (Corollary 3.1). Here P² ∖ (cubic) is log Calabi–Yau, and deg D₁ ≥ 4 is log general type.

## R5. Completeness on the whole instance (the "degree ≤ 2" theorem)

**Definition.** A BLIN_3 instance (after the content loop) is of *quadratic type* if:
- Case I: every 1-dimensional Q-irreducible component of V(J) has degree ≤ 2.
- Case II: every Q-irreducible component of V(D) = V(C) ∪ V(D₁) has degree ≤ 2, and W = ∅ if deg D₁ = 2.
- Recursively, the same holds for the restricted instances on the curve strata. These are automatic: the strata curves are lines and conics, handled whole by Theorem A.

Quadratic type is computable (factor the forms, compute W by resultants).

**Theorem R5.** BLIN_3 restricted to instances of quadratic type is decidable.
- *Proof.*
  - *Main stratum.* deg D₁ = 0 or 1: Theorem 5(a)/(b), valid for any W since that proof uses only local data of one global solution. deg D₁ = 2: Theorem R2.
  - *Finite exceptional sets* (Z₁, the 0-dim part of V(J), points of V(D) not on curve components): finitely many fixed integer linear systems.
  - *Curve strata.* A Q-irreducible line Γ has saturated lattice basis (u,v), and x = su + tv gives a BLIN_2 instance: Theorem A.
  - A Q-irreducible conic Γ is smooth. If Γ(Q) = ∅ there is nothing to check. Otherwise Γ ≅ P¹ via quadratic forms φ(s,t), with primitive P = φ(s,t)/κ and κ | κ₀ fixed. The finitely many κ are congruence classes on (s,t).
  - On Γ the instance becomes M(φ(s,t))y = c, a homogeneous binary pencil of degree 2. The proof of Theorem A uses only Heger, Lemma A.2 and Lemma A.3, which are stated for binary forms of any degree, so it applies verbatim.
  - This handles all of Γ, including its own lower-rank points, with no normalisation step. So the unchecked singular-point reduction of Theorem 6 is not needed (lines and smooth conics only).
  - The strata cover all solutions (Theorem 4), so answer YES iff some piece says YES. ∎
- Status: PROVED modulo the R2 inputs.

*K2 consistency.*
- Lemma 2.1: no plane periodicity is claimed. The rank-3 conic case is local-global with a BM bit, the hyperboloid example of Part III §4.
- Lemma II.1: the cylinder case is a fixed-discriminant Pell orbit plus one free integer. It is decided without reading the exponent, using only the closure of the orbit.
- Theorem A: the r = 2 Hasse failure (Example A.4) reappears as the Pell-closure and spinor-bit conditions, which are not purely local.
- Barriers: quadratic type excludes Theorem 3 with deg G ≥ 3 and Cor 3.4. Those encodings need deg D₁ ≥ 3 or a curve stratum of genus ≥ 1.

## Weakest steps
1. Lemma R2.1 depends on Cao–Huang Thm 1.6(i), including the Q-anisotropic ternary case (their §4). Quoted; the statement was read in the PDF, the proof was not checked.
2. The reduction compatibilities at "good" primes (V(m_k′ mod ℓ) = Z̄₁, Ȳ, π^{-1}). I assert they fail at only finitely many computable primes, by generic flatness plus explicit resultants; this is not written out.
3. R4(α) and R3.4 are sketches.


# Part C. Closing the sandwich LGD_3 ≤ BLIN_3 ≤ RGD_3 ≤ PolyLin_3

Notation as in FewLeftUnknownsThreeToFive Part III (cited "III") and FewLeftUnknownsPinning (cited "P"). S = Z[x_1,x_2,x_3], graded. A *graded system* is a matrix A whose column j consists of forms of degree a_j ≥ 0, together with a constant vector c. Its problem is: ∃ primitive P ∃ λ ∈ Z^n with A(P)λ = c.

---

## Lemma 0 (graded systems are BLIN_r). PROVED-informal

For every graded system (A, c) in r variables, "∃ primitive P ∃ λ: A(P)λ = c" ≤_m BLIN_r, and the reduction keeps the same left unknowns P.

*Proof.*
- Row 0 pin: x·y = 1.
- Column j with a_j ≥ 1: chain unknowns v^j_μ for the monomials μ of degree a_j − 1, with the proportionality rows of P Lemma 3.1. At primitive P this gives v^j_μ = λ_j μ(P) with λ_j ∈ Z.
- Write A_{ij} = Σ_t x_t A_{ij,t}. Row i is Σ_j Σ_t x_t A_{ij,t}(v^j) = c_i, exactly as in III Lemma 1.
- Column with a_j = 0 (a constant vector w): use the three columns x_1w, x_2w, x_3w. Their span at primitive P is Zw.
- Completeness is clear. ∎

So BLIN_r with the pin is exactly the graded systems with no row shifts and constant right-hand side.

---

## Theorem 1 (the top of the sandwich collapses: RGD_r ≤_m BLIN_r, hence BLIN_r ≡_m RGD_r). PROVED-informal

**Statement.** For every r, RGD_r ≤_m BLIN_r, uniformly and keeping the same left unknowns. With III, BLIN_3 ≡_m RGD_3.

**Normalisation of RGD.** For x = gP (P primitive) and deg F = deg G + 1, the condition reads g·gcd F(P) | gcd G(P). If some g works then g = 1 works, and x = 0 is excluded. So

  RGD_r = ∃ primitive P: ⋀_j gcd_k F_{jk}(P) | gcd_l G_{jl}(P),

with the degrees now arbitrary. A conjunction is a direct sum below, so it suffices to treat one conjunct.

**Construction.**
1. Let I = (F_1, …, F_K) ⊆ S and choose g ≥ max deg G_l. Replace each G_l by the family {μ·G_l : deg μ = g − deg G_l}. At primitive P this family has the same gcd as G_l, because the monomials of a fixed degree are coprime at P. So assume all G_l have degree g.
2. Let Mon_g be the monomials of degree g, m = |Mon_g|. Define the graded map
   φ: S^m ⊕ S^L → (S/I)(g),  e_μ ↦ μ, e'_l ↦ G_l.
   It is surjective in every degree ≥ 0.
3. Let K = ker φ. It is a finitely generated graded submodule of S^{m+L}, and its generators k_1, …, k_n are computable (syzygies with Gröbner bases over Z). The generators have degrees a_j ≥ 0, since S^{m+L} has nothing in negative degree.
4. The BLIN instance is the graded system with matrix A = [k_1 … k_n] (rows indexed by Mon_g ∪ {1..L}), together with the right-hand sides c = e'_l, one system per l. Each of these is a conjunct of a single BLIN instance with the variables shared; take the direct sum. By Lemma 0 this is BLIN_r.

**Claim.** For primitive P: e'_l ∈ Σ_j Z·k_j(P) ⟺ gcd F(P) | G_l(P).

*Proof.*
- Sheafify on P^{r−1}_Z to get 0 → K̃ → O^{m+L} → 𝒬 = (O/I)(g) → 0 exact, and ⊕O(−a_j) ↠ K̃.
- Pull back along P: Spec Z → P^{r−1}_Z. P^* is right exact, so ⊕Z → Z^{m+L} → P^*𝒬 → 0 is exact. The first map is evaluation of the k_j at P.
- Trivialise P^*O(1) ≅ Z by evaluation at the primitive vector P. Then P^*𝒬 = Z/gcd F(P), and the second map is e_μ ↦ μ(P), e'_l ↦ G_l(P) mod gcd F(P).
- Hence e'_l lies in the span of the k_j(P) iff G_l(P) ≡ 0 mod gcd F(P). (gcd F(P) = 0 gives the correct reading G_l(P) = 0.) ∎

**Hand check (F = x_1, G = x_2).**
- Generators of K: (1,0,0,0), (0,1,0,−1), (0,x_1,0,0), (0,0,x_1,0), (0,x_3,−x_2,0).
- e_0 in the span ⟺ ∃ b, c, d: b x_1 + d x_3 = 1 and c x_1 = d x_2. This says d is a unit mod x_1 and x_1 | d x_2, i.e. x_1 | x_2.
- At primitive P, x_1 | x_2 forces gcd(x_1, x_3) = 1, so the converse holds.
- The "n coprime to gcd F(P)" that III §4 flagged as needing a product of right unknowns is supplied here by a **Bezout combination of monomials**: the row b x_1 + d x_3 = 1 is linear in right unknowns with linear coefficients.

**Consequences.**
- The sandwich now reads LGD_3 ≤_m BLIN_3 ≡_m RGD_3 ≤_m PolyLin_3. Every reduction except the last keeps the same left unknowns.
- K2:
  - r = 2: RGD_2 ≡ BLIN_2, decidable (Theorem A). Consistent.
  - RGD restricted to a line is a PolyLin_1 set, so Lemma 2.1 is consistent.
  - Lemma II.1 is not involved.
- Prior art: the reduction is Serre's correspondence (graded modules ↔ coherent sheaves) plus right exactness of pullback, standard (Hartshorne II.5). It is not new mathematics. Its use to close the sandwich is new relative to III, which listed this direction as "Not found".

---

## Theorem 2 (sharpening of III Theorem 4: H_1 is a constant). PROVED-informal

**Statement.** In Case II of III Thm 4, H_1 is a nonzero integer dividing κ = content(c). The main-stratum condition is D_1(P)g′(P) | H_1·e(P), with no horizontal factor on the right. Consequently W = V(D_1) ∩ Z_e in III Prop 5(c).

*Proof.*
- A unimodular row operation preserves the ideal of ρ-minors and the ideal of through-c minors (Cauchy–Binet), so take c = κe_1.
- A through-c ρ-minor equals ±κ times a (ρ−1)-minor of M′ (M without row 1), or 0.
- A ρ-minor of M, expanded along row 1 (if row 1 is used) or along any other of its rows, lies in the ideal generated by the (ρ−1)-minors of M′.
- So gcd_{Z[x]}((ρ−1)-minors of M′) divides every m_k. Hence H | κD and H_1 = H/gcd(D,H) divides κ. ∎

**Intrinsic form.** BLIN_r ≡ "∃P: the order t(P) of e_1 in coker M(P) divides κ", with t(P) = d_ρ(M(P))/d_{ρ−1}(M′(P)) = gcd u(P)(ker_Z M′(P)), where u is row 1 of M. Unbounded primes on the right come only from e(P), i.e. from P being ℓ-adically close to the finite set Z_e. In Theorem 1 these are the points where the RGD numerator and denominator meet; e.g. Z_e ∋ (0:0:1) for x_1 | x_2.

---

## Theorem 3 (named classes). PROVED-informal for (i)–(ii), PROVED-sketch for (iii)

(i) **BLIN_r ≡_m VS(P^{r−1}_Z).** VS is: given a coherent sheaf 𝒬 on P^{r−1}_Z by a graded presentation and a section s: O → 𝒬, decide ∃ P ∈ P^{r−1}(Z) with P^*s = 0 in the abelian group P^*𝒬.
- ≤ BLIN: present 𝒬 with an O-summand mapping to s, with the other generators O(−b_i), b_i ≥ 0. This exists by Serre's global generation after twisting up. Every graded relation module then has row shifts ≥ 0. A row family μ·B_i, over all monomials μ of degree b_i, realises a shift-b_i row with the same integer solution set. Then apply Lemma 0.
- ≥ BLIN: t(P) | κ ⟺ P^*(κē_1) = 0 in P^*coker M.

(ii) **≡_m IdealCont(P^{r−1}_Z).** IdealCont is: given ideal sheaves I, J, decide ∃P: P^*J ⊆ P^*I. This is RGD restated.
- J = O: integral points of P^{r−1}_Z ∖ V(I), where V(I) may have vertical (fibral) components. This is how the congruence gadget (III Lemma 2) arises.
- J = (c), constant: this is exactly LGD.

(iii) **Log-surface form (r = 3).** On the curve strata (P^*I = 0) the problem reduces to III Thm 6. Off those strata, BLIN_3 ≡_m "∃ P ∈ P²(Z) whose strict lift P̃ ∈ X(Z) misses A". Here π: X → P²_Z is a blow-up along an ideal sheaf, with centres that may be horizontal (points of P²(Q̄)) or vertical, and A is an effective Cartier divisor on X.
- Sketch, one direction:
  - blow up IJ, so that I = O(−E_I) and J = O(−E_J);
  - write E_I − E_J = A_0 − B_0;
  - blow up the base ideal (A_0, B_0), making A′ and B′ disjoint;
  - then v_ℓ(P^*I) ≤ v_ℓ(P^*J) ⟺ (P̃·A′)_ℓ = 0.
- Sketch, the other direction: a projective birational X → P²_Z is a blow-up (Hartshorne II.7.17). Choose I_A with π^{-1}I_A·O_X = O(−A − nE) and J = I_0^n.
- **LGD_3 is exactly the case where every horizontal centre is absent.** Then off finitely many fibres the condition is "P misses a closed subscheme".

So the precise named class asked for in (b) is: **integral points on arithmetic log pairs (X, A), X an (iterated) blow-up of P²_Z, A effective Cartier, horizontal plus vertical.** The vertical part encodes the finitely many local conditions. The horizontal blow-up centres encode the W ≠ ∅ phenomena of III (e.g. "abc | Φ"). The weakest step is (iii): the iterated-blow-up bookkeeping over Z, which is a 3-dimensional arithmetic scheme, possibly non-normal. Statements (i) and (ii) do not need it.

---

## Theorem 4 (no-go: LGD_3 ⊊ BLIN_3 at the level of definable sets). PROVED-informal

**Invariant.** For an LGD_3 instance (a conjunction of gcd_k F_{jk}(P) | c_j, including the congruence-gadget rows), put N = Π c_j. The solution set is S′ = {P primitive : P ∈ S′_ℓ for all ℓ}, where:
- for ℓ ∤ N, S′_ℓ depends only on P mod ℓ: ℓ ∤ gcd_k F_{jk}(P) for every j;
- for ℓ | N, S′_ℓ depends only on P mod ℓ^{v_ℓ(N)+1}.

**Claim.** T = {P primitive : x_1 | x_2}, which is BLIN_3 by Theorem 1, is not the solution set of any LGD_3 instance.

*Proof.*
- Suppose T = S′, and take a prime p ∤ N, with k = max_ℓ v_ℓ(N) + 1.
- Let w ≡ p^{-1} mod N^k and E = (p², p²w, 1) ∈ T. Then E ≡ (p², p, 1) mod N^k and E ≡ (0,0,1) mod p.
- Let Q = (p², p, 1). Check Q ∈ S′_ℓ for every ℓ:
  - ℓ | N: Q ≡ E mod ℓ^k and E ∈ S′.
  - ℓ = p: Q ≡ E mod p.
  - other ℓ: x_1(Q) = p² is a unit mod ℓ. The class (p², p, 1) mod ℓ contains an element of T: take x_1 = q, a prime ≡ p² mod ℓ (Dirichlet), x_2 ≡ p mod ℓ with x_2 ≡ 0 mod q (CRT), and x_3 = 1. That element is in S′ ⊆ S′_ℓ, and S′_ℓ is a union of classes mod ℓ.
- So Q ∈ S′ = T, but p² ∤ p. Contradiction. ∎

**Meaning.**
- No reduction LGD_3 ← BLIN_3 that keeps the left unknowns P exists.
- The invariant is "level 1 at almost all primes". It fails exactly when the instance needs a horizontal blow-up centre (Theorem 3(iii)).
- This does **not** rule out a non-uniform many-one or Turing reduction. That would be a decidability statement, which is OPEN.
- Part (b), "BLIN_3 ≡_T LGD_3": OPEN. The best obtainable route would be a birational, non-linear change of the ambient plane (e.g. a Cremona transformation) that converts horizontal centres into boundary components. Integrality is not preserved by such maps, so I did not pursue it.

---

## Proposition 5 (part (c): PolyLin_2 vs BLIN_3). PROVED-informal for (i)–(ii); main question OPEN

(i) PolyLin_2 ≡_m BLIN_3^{line}, the BLIN_3 instances that contain the row x_3·y = 1 (boundary ⊇ the line x_3 = 0).
- ≤ is P Lemma 1.1.
- ≥: on x_3 = ±1, dehomogenise. A graded system becomes an arbitrary polynomial system in (x_1, x_2) with constant right-hand side, and PolyLin_2 contains that. The sign is handled by evenness or two instances.
- So **PolyLin_2 = integral points on log pairs over A²_Z = P²_Z ∖ line**, and BLIN_3 = the same over P²_Z.

(ii) The chart route is dead. For any finite family of linear forms L_1, …, L_m there is a primitive P with no L_i(P) = ±1. Proof: pick distinct primes p_i, choose P ≡ (a point of L_i = 0) mod p_i, combine by CRT, and keep P primitive. So no finite union of affine charts covers P²(Z) integrally, and BLIN_3 ≤ PolyLin_2 cannot come from splitting into charts.

(iii) OPEN: whether BLIN_3 ≤_m PolyLin_2. The test case is three cubes (III Cor 3.1), whose boundary is a smooth cubic and contains no line.
- A reduction would have to move a boundary containing no line to one containing a line, preserving integral points.
- GL_3(Z) cannot do this.
- Cremona maps do not preserve integrality.

---

## Top finding

**BLIN_r ≡_m RGD_r for every r (Theorem 1), keeping the same left unknowns.** The supposedly missing "product of right unknowns" is supplied by a Bezout combination of monomials, by way of a syzygy presentation of (O/I)(g).

Consequences:
- The r = 3 problem is exactly integral points on arithmetic log pairs (blow-up of P²_Z, effective Cartier boundary) (Theorem 3), equivalently vanishing of a section of a coherent sheaf at an integral point.
- LGD_3 is the strictly smaller "no horizontal blow-up" subclass, by the level-1 no-go (Theorem 4).
- PolyLin_2 is the subclass whose boundary contains a line (Prop 5).
- Side correction to III Thm 4: H_1 is always a constant (Theorem 2).

Sources: only standard textbook facts (Serre FAC / Hartshorne II.5, II.7.17; Gröbner bases over Z). Nothing was downloaded, because no paper was used.


# Part D. Curve strata, relative decidability, literature

Notation follows Part III of [FewLeftUnknownsThreeToFive/Proof.md](../FewLeftUnknownsThreeToFive/Proof.md). The instance is M(x) = Σ x_i A_i and c ≠ 0 (c = 0 is trivial). Write x = gP with P primitive and g | content(c), and put c_g = c/g. Everything below is done for each of the finitely many g. "Form" means a homogeneous polynomial in Z[s,t,u].

---

## R1. Theorem 6′ (curve strata, every singularity). PROVED-informal

**Theorem 6′.** Let Γ ⊂ P² be a Q-irreducible curve. Then one can compute:
- a finite set F_0 ⊂ Γ(Q);
- the normalisation ν: Γ̃ → Γ;
- a finite set of primes S;
- for each ℓ ∈ S, a set U_ℓ ⊂ Γ̃(Q_ℓ) that is a finite union of balls minus a finite set;
- a reduced, Galois-stable effective divisor E⁺ on Γ̃;
- a finite set F ⊂ Γ̃(Q).

With these, the instance restricted to x ∈ Γ is solvable iff one of the following holds:
- (i) some point of F_0 solves the instance (tested by Heger);
- (ii) there is Q̃ ∈ Γ̃(Q) ∖ F with Q̃ ∈ U_ℓ for every ℓ ∈ S, whose reduction mod ℓ misses the closure Ē⁺ for every ℓ ∉ S, i.e. Q̃ is (S, E⁺)-integral.

E⁺ is the set of points a where ord_a A > ord_a B, i.e. where the left side of Heger vanishes to higher order than the right side. Here A and B are defined in Step 2 below.

*Proof.*

**Step 0 (Γ not geometrically irreducible).** If Γ is not geometrically irreducible, Γ(Q) lies in the intersection of two conjugate geometric components. That set is finite and computable, so it goes into F_0. From now on Γ is geometrically integral.

**Step 1 (one rank step, no recursion).**
- Let ρ_Γ be the rank of M over the function field Q(Γ).
- Let m_k be the ρ_Γ-minors of M; not all of them vanish on Γ. Let h_l be the ρ_Γ-minors of [M | c_g] through c_g, and J_Γ the (ρ_Γ+1)-minors of [M | c_g] through c_g.
- If J_Γ does not vanish identically on Γ, every solution lies in the finite set Γ ∩ V(J_Γ), which goes into F_0.
- Otherwise c_g lies in the Q-column space at every point P of rank ρ_Γ. Let X = Γ ∩ V(all m_k); it is finite and goes into F_0.
- For P ∉ X, Heger (Lemma A.1) says the instance is solvable at P iff, for every prime ℓ, min_k v_ℓ(m_k(P)) ≤ min_l v_ℓ(h_l(P)).
- Part III's "recursion on the rank" is not needed: on a curve, one generic rank suffices.

**Step 2 (normalisation and divisors).**
- Γ̃ is smooth and projective, and computable (integral closure of the function field).
- Rational points of Γ̃ off ν⁻¹(Sing Γ) correspond bijectively to points of Γ(Q) ∖ Sing. Sing Γ goes into F_0, and ν⁻¹(X ∪ Sing)(Q) goes into F.
- Put L = ν*O(1), and define
  - A = min_k div(ν*m_k), a divisor of sections of L^ρ;
  - B = min_l div(ν*h_l).
- If every h_l vanishes on Γ, put B = +∞; then E⁺ = ∅ and condition (ii) has no integrality part.
- supp A ⊂ ν⁻¹(X).
- For a point a lying over a singular point p, ord_a ν*m equals ord_t m(γ_a(t)) for a Puiseux parametrisation γ_a of the branch. That is the "local intersection multiplicity with the branch" that Part III checked only at nodes.

**Step 3 (good primes).** Choose a finite S, containing the primes of g and of c_g, such that over R = Z[1/S] the following hold:
- (a) Γ̃ has a smooth proper model 𝒢, and ν extends to ν_R: 𝒢 → P²_R;
- (b) the sections ν_R*(m_k) generate L^ρ(−Ā), and the sections ν_R*(h_l) generate L^{ρ−1}(−B̄), where Ā and B̄ are the flat closures (no vertical components);
- (c) the closure of supp A ∪ supp B is étale over R, and its geometric points stay distinct modulo every ℓ ∉ S.

Each condition holds at the generic point, hence over a dense open subset of Spec Z (spreading out, EGA IV §8). Each is certified by finitely many resultant, discriminant or ideal-membership computations, so S is computable.

Now let ℓ ∉ S and Q̃ ∈ Γ̃(Q).
- By properness, Q̃ extends to Q̄ ∈ 𝒢(Z_ℓ), and ν∘Q̄ is the Z_ℓ-point represented by the primitive vector P.
- Hence v_ℓ(F(P)) = ord Q̄*ν*F for every form F. In particular min_k v_ℓ(m_k(P)) = (Q̄·Ā)_ℓ and min_l v_ℓ(h_l(P)) = (Q̄·B̄)_ℓ.
- By (c), Q̄ meets at most one point a of supp A ∪ supp B mod ℓ, with a single multiplicity i = (Q̄·ā)_ℓ. Both sides are then ord_a(A)·i and ord_a(B)·i.
- So Heger holds at ℓ ⟺ i = 0 or ord_a A ≤ ord_a B ⟺ Q̄ does not meet Ē⁺ mod ℓ.

The singularity type never enters, and neither does the conductor. Valuations of forms at a primitive point can be computed on any proper model that maps to P² (valuative criterion). Cusps, tacnodes and non-planar branches are all covered.

**Step 4 (bad primes).** For ℓ ∈ S let U_ℓ be the set of Q̃ ∈ Γ̃(Q_ℓ) ∖ ν⁻¹(X ∪ Sing) with min_k v(m_k(νQ̃)) ≤ min_l v(h_l(νQ̃)). Valuations are normalised by primitivity: v(F(P)) − deg F · min_i v(P_i).
- U_ℓ is definable in Q_ℓ, so membership and emptiness are decidable (Ax–Kochen–Ershov / Macintyre).
- U_ℓ is clopen. The left side is locally constant and finite. Where the right side is infinite it tends to ∞ nearby, so the condition holds on a neighbourhood. Elsewhere both sides are locally constant.
- Near a point a ∈ ν⁻¹(X), with t = v(local parameter) → ∞, the difference "left minus right" equals (ord_a A − ord_a B)·t plus a locally constant term.
- Hence U_ℓ is a finite union of balls minus finitely many points.

Conversely, any Q̃ satisfying (ii) gives a point P where Heger holds at every prime, i.e. a solution. ∎

*K2 (consistency checks).*
- Γ = P¹ with E⁺ given by a binary form recovers Theorem A (Lemmas A.2 and A.3).
- Restricting Theorem 6′ to a line recovers the periodic set of Lemma 2.1.

---

## R2. Genus 0 is decidable in all cases; genus 1 is decidable when E⁺ ≠ ∅. PROVED-informal (quoting effective Baker-type bounds)

**Genus 0.**
- Decide whether Γ̃(Q) is non-empty (Legendre). If it is, compute an isomorphism Γ̃ ≅ P¹ over Q.
- Let F_E be the binary form whose zero set is E⁺: the product of the homogenised minimal polynomials, with content 1.
- For ℓ ∉ S and primitive (s,t), the point is (S, E⁺)-integral iff ℓ ∤ F_E(s,t). So the condition is: F_E(s,t) = ±(an S-unit), (s : t) ∈ U_ℓ for ℓ ∈ S, and (s : t) ∉ F.
- Let n = #E⁺(Q̄).
  - **n ≥ 3:** this is a Thue–Mahler equation. It has finitely many solutions, with an effective bound (Coates 1969–70; Bugeaud–Győry 1996). Enumerate and test.
  - **n = 0:** every non-empty U_ℓ is infinite, and weak approximation for P¹ plus CRT then gives a solution off F. So the answer is yes iff every U_ℓ is non-empty.
  - **n = 1:** move E⁺ to (1 : 0), so F_E = t. Then t = ±Π_{ℓ∈S} ℓ^{e_ℓ} and s is free in Z, coprime to t. By Step 4, U_ℓ is eventually uniform near (1 : 0). So membership depends on min(e_ℓ, E_ℓ), on the unit part of t mod ℓ^k (periodic in the other exponents), and on congruences on s. The admissible exponent vectors form a Presburger set, and Presburger arithmetic is decidable.
  - **n = 2, split:** F_E = st, with s and t both S-units of disjoint support. The conditions are thresholds on e_ℓ(s) − e_ℓ(t) together with periodic residue conditions. Presburger again.
  - **n = 2, conjugate pair over K = Q(√δ):** first enlarge S by the leading coefficient a_0 and the conductor of the order. Then α = a_0 s − t·a_0ω lies in O_{K,S}^× ∩ O_K, a finitely generated group. Membership in the order, primitivity of (s,t), and U_ℓ become conditions on S-adic valuations (linear in the exponent vector) and on residues in finite quotients (periodic). Presburger again.
- This extends Lemma A.3 from a bounded value to S-unit values.

**Genus 1, E⁺ ≠ ∅.**
- Pick a ∈ supp E⁺ and let K = Q(a). Then (Γ̃_K, a) is an elliptic curve, and a Weierstrass model sending a to ∞ is computable.
- An (S, E⁺)-integral Q-point is an S_K-integral point of that model, after enlarging S.
- S-integral points on elliptic curves over number fields have effective height bounds (Baker–Coates 1970; Bugeaud 1997 for S-integers over number fields; quoted). Enumerate and test U_ℓ.
- **Unconditional.** This needs neither a known rational point nor Sha.

**Genus 1, E⁺ = ∅.**
- **CONDITIONAL** on the divisible part of Sha(Jac Γ̃) being trivial. This is exactly Stoll's Main Conjecture in genus 1 (Stoll 2007, §9).
- Under it, Stoll shows that "∃ rational point satisfying finitely many clopen local conditions" is decidable.
- **Unconditional** when Jac Γ̃ has analytic rank ≤ 1 (Gross–Zagier–Kolyvagin gives finite Sha). Then E(Q) is computable, and its image in the finite group Π_{ℓ∈S} E(Q_ℓ)/E_k(Q_ℓ) decides the question.

---

## R3. Genus ≥ 2 under Stoll's Main Conjecture. CONDITIONAL (Stoll MC); one sub-case also needs C(Q) to be computable

**Theorem.** Assume Stoll's Main Conjecture for Γ̃ (genus ≥ 2). Then problem (ii) of Theorem 6′ is decidable whenever F ∩ K = ∅, where K is the set defined below. Whether F ∩ K = ∅ is itself decidable: F is finite and explicit.

*Proof.*
- **E⁺ = ∅.** The target set is a basic clopen adelic set. Stoll 2007 (§9, the local-conditions form of the Main Conjecture) gives a procedure that terminates iff no rational point lies in it; searching for points semi-decides the other side.
- **E⁺ ≠ ∅.** Integrality at the infinitely many ℓ ∉ S is not an open adelic condition, so Stoll's statement does not apply directly. Compactness fixes this.
  - Let K = Π_{ℓ∈S} U_ℓ × Π_{ℓ∉S} (Γ̃(Q_ℓ) ∖ the residue discs meeting Ē⁺) × π₀(Γ̃(R)). K is closed in a compact space, hence compact.
  - Γ̃(Q) is finite (Faltings). If Γ̃(Q) ∩ K = ∅, cover K by finitely many basic clopen sets that miss Γ̃(Q). Their union V satisfies V ⊇ K and Γ̃(Q) ∩ V = ∅.
  - The inclusion V ⊇ K is decidable, because V involves only finitely many places and the projection of K to those places is computable.
  - Algorithm: dovetail (1) a search for rational points in K, where integrality at all ℓ ∉ S is a finite resultant check, with (2) an enumeration of candidate sets V, running Stoll's emptiness procedure on each. ∎

**Residual gap.** Suppose some f ∈ F (a rank-drop or singular preimage with ord A ≤ ord B) lies in K. We then have to decide whether Γ̃(Q) ∩ K ⊋ F ∩ K, i.e. certify that f is isolated.
- Finite-level descent sets never isolate a point: they are full at almost all places.
- So this sub-case needs C(Q) to be computable: effective Mordell (implied by effective abc, Elkies), or Chabauty–Coleman plus Mordell–Weil sieve termination (Poonen's heuristic).

**Corollary (curve oracle).** Assume Stoll's MC for all curves over Q together with computability of C(Q) in genus ≥ 2. Then every curve stratum of BLIN_3 is decidable. Genus 0 needs no hypothesis, and neither does genus 1 with E⁺ ≠ ∅.

---

## R4. The main stratum is exactly S-integral points on a log rational surface. PROVED-informal

**Theorem.** Consider Case II of Theorem 4 and condition (⋆): D_1(P)g′(P) | H_1(P)e(P).
- There is an explicit iterated blow-up π: X → P² over Q at closed points of W_full ∪ Z_1 ∪ Z_e ∪ Sing(V(D_1H_1)), followed by further blow-ups at crossing points. Here W_full := (V(D_1) ∪ Z_1) ∩ (V(H_1) ∪ Z_e).
- There is a reduced divisor 𝔅 ⊂ X and a finite S such that, for P off V(D) ∪ Z_1:
  - (⋆) holds at every ℓ ∉ S ⟺ π⁻¹(P) is S-integral with respect to 𝔅;
  - at ℓ ∈ S, (⋆) is a definable clopen condition.
- So the main stratum is the problem: an S-integral point of the log rational surface U = X ∖ 𝔅, with clopen local conditions at S, lying off the curve π⁻¹(V(C)).

*Proof.*
- **Principalise.** Choose π so that the pullbacks of the ideals (D_1 m′_k)_k and (H_1 h′_l)_l are invertible: π*O(ρ)(−𝒟) and π*O(ρ−1)(−ℋ), with supp(𝒟 + ℋ) a simple normal crossings (SNC) divisor. On each component E put φ(E) = coeff_E 𝒟 − coeff_E ℋ ∈ Z.
- **Local form at a crossing.** Take a crossing E ∩ E′. A Z_ℓ-point reducing to the crossing point has intersection numbers a, b ≥ 1 with E and E′. There (⋆)_ℓ reads φ(E)a + φ(E′)b ≤ 0. This is a cone condition.
- **Separate the signs.** If φ(E) > 0 > φ(E′), blow up along the toric subdivision that contains the rational ray where φ = 0. Coefficients on the new components are linear in the ray, so afterwards every 2-cone has rays of weakly equal sign, and components on the zero ray have φ = 0.
- **Read off 𝔅.** Put 𝔅 = ⋃{E : φ(E) > 0}.
  - A point reducing generically into one component E satisfies (⋆)_ℓ iff φ(E) ≤ 0.
  - A point reducing to a crossing satisfies (⋆)_ℓ iff neither component lies in 𝔅. If one does, the other has φ ≥ 0, so the left side is positive.
  - A point reducing off every component has both sides 0.
- **Good primes.** Spread out over Z[1/S] exactly as in R1, Step 3.
- **Bad primes.** Definability, as in R1, Step 4. ∎

*Remarks.*
- 𝔅 always contains the strict transform of V(D_1).
- W_full ≠ ∅ is exactly the case where some exceptional component over a point of V(D_1) ∪ Z_1 has φ ≤ 0. Through such components, integral points approach V(D_1) at unboundedly many primes.
- If some birational morphism X → P² has all its exceptional curves inside 𝔅, then U is an open subset of P², and the problem becomes P² minus a curve, with bounded values. Otherwise the Cox ring of X has more than 3 generators, and U is not a ternary-form problem.

---

## R5. The relative theorem: BLIN_3 versus a surface oracle plus a curve oracle. PROVED-informal (parts (a), (b), (c), (e)); CONDITIONAL (part (d)); equivalence OPEN with two named gaps

**Definitions.**
- **CURVE:** the problems (ii) of Theorem 6′.
- **LOGRAT:** given X → P² (an explicit iterated blow-up over Q), a reduced divisor 𝔅, a finite S, definable clopen sets U_ℓ, and a curve Y ⊂ X, decide whether there is P ∈ X(Q) ∖ Y with P ∈ Π U_ℓ that is S-integral with respect to 𝔅.
- **LGDC_3:** decide whether there is a primitive P ∈ Z³ with ∧_j gcd_k F_{jk}(P) | c_j and P mod Q ∈ Σ. Here the F_{jk} are forms, and Σ is a product over ℓ | Q of arbitrary subsets of P²(Z/ℓ^{e_ℓ}).
- **LGDC_3^Y:** the same, with the extra condition P ∉ Y for a given plane curve Y.
- **PRC_3:** primitive representation G(P) = ±m by a ternary form, with congruence conditions.

**Theorem 9.**
- **(a)** BLIN_3 ≤_T LOGRAT ⊕ CURVE, uniformly.
  - *Proof.* Theorem 4 splits the instance into Case I and Case II.
  - Case I gives finitely many points plus the components of V(J), and each component is handled by Theorem 6′.
  - Case II gives the main stratum, which R4 turns into a LOGRAT query with Y = π⁻¹(V(C)). The components of V(D) are handled by Theorem 6′.
- **(b)** Instances with W_full = ∅ satisfy BLIN_3 ≤_T LGDC_3^{V(C)} ⊕ CURVE. If moreover C is constant, the oracle is plain LGDC_3.
  - *Proof.* The forms {D_1 m′_k} and {H_1 h′_l} have no common zero over Q̄. By the ternary Nullstellensatz (as in Part III, Prop 5(c)), gcd(D_1(P)g′(P), H_1(P)e(P)) divides a computable N for every primitive P.
  - Hence (⋆) ⟺ [gcd_k(D_1 m′_k)(P) | N] ∧ [P mod Q_N ∈ Σ]. The second bracket holds because the comparison at ℓ | N only involves valuations ≤ v_ℓ(N), which depend on P mod ℓ^{v_ℓ(N)}.
  - Exclusions: on V(D_1) the gcd is 0, so those points fail automatically; on Z_1, g′ = 0, so those fail too. Only V(C) has to be excluded explicitly. ∎
- **(c)** PRC_3 ≤_m LGDC_3 ≤_m BLIN_3. This is Theorem 3 together with Lemmas 1–2; there is nothing new here.
- **(d)** Under the hypotheses of the R3 Corollary, the CURVE oracle is decidable. Hence:
  - BLIN_3 ≤_T LOGRAT;
  - LGDC_3 ≤_m BLIN_3 ≤_T LGDC_3^{V(C)} on W_full = ∅ instances;
  - and with no oracle beyond curves when C is constant.
- **(e)** Partial converse for curves: "∃ P ∈ Γ(Q) with G(P) = ±m, plus congruences" ≤_m BLIN_3, where deg G = deg F and Γ = V(F).
  - *Construction.* Use one pinned base v (scalar λ) and three rows: row 0 (primitivity), the row λF(P) = 0, and the row λG(P) = m. Then λ ≠ 0, so F(P) = 0 and G(P) | m. Lemma 2 rows force m | G(P).
  - So integral-point problems on curves, with E⁺ cut out by a form, already sit inside BLIN_3.

**Answer to the requested equivalence.** "BLIN_3 ≡_T ternary representation with local conditions (mod curves)" is **not** what this route gives, and PRC_3 is the wrong oracle.
- The correct lower oracle is LGDC_3. It contains PRC_3, and also point-avoidance conditions such as gcd(L_1(P), L_2(P)) | N, which are S-integrality on Bl_w P². No reduction of LGDC_3 to PRC_3 is known.
- The exact statement proved is: **LGDC_3 ≤_m BLIN_3 ≤_T LOGRAT ⊕ CURVE.** On W_full = ∅ instances, BLIN_3 ≤_T LGDC_3^{V(C)} ⊕ CURVE.
- BLIN_3 ≡_T LGDC_3 (mod curves) would follow from two named lemmas, both **OPEN**:
  - **(G1) curve avoidance:** LGDC_3^Y ≤_T LGDC_3 ⊕ CURVE.
    - Killed attempts: an LGD row can force C(P) ≠ 0 only by bounding |C(P)|. Turing disjunction over auxiliary forms G_i also fails, because P can be near different bad points at different primes.
    - Only the semantic exclusion that BLIN's own rank drop performs is known.
  - **(G2) W_full ≠ ∅ strata** ≤_T LGDC_3 ⊕ CURVE. These are integral points on non-P² log rational surfaces (R4). The example abc | a²+b²+c² gives the inhomogeneous Markoff surfaces a²+b²+c² = ±3abc.

---

## R6. Markoff-type strata are decidable, but not by Brauer–Manin. PROVED-informal (example) plus prior art

- **The example condition.** The condition abc | a²+b²+c² on primitive P (W_full ≠ ∅ shape) can be solved outright.
  - Write a²+b²+c² = k·abc. By Hurwitz, k ∈ {1, 3} up to sign. For k = 1 we get 3 | a, b, c, so a primitive solution forces k = 3.
  - So the solution set is the set of primitive Markoff triples (all non-zero, infinitely many). I did not check that this condition is realised as the main stratum of a BLIN_3 instance.
- **Markoff surfaces in general.** For the surfaces U_m: u_1²+u_2²+u_3² − u_1u_2u_3 = m, existence of integral points is decidable for every m. The Markoff–Hurwitz–Mordell descent under the Vieta involutions reaches a finite, computable fundamental set (Ghosh–Sarnak, §§2–4).
- **But Brauer–Manin is not enough.** Loughran–Mitankin (Prop. 5.20) give infinitely many m where integral Hasse fails and the integral Brauer–Manin obstruction does **not** explain it. Ghosh–Sarnak's Prop 8.1(iii) failures are likewise unexplained (Colliot-Thélène–Wei–Xu).
- **Consequence for BLIN_3.** On the log Calabi–Yau core, "integral Brauer–Manin is the only obstruction" is false as a general principle, so it cannot be the route to decidability. Decidability comes from an infinite automorphism group (Vieta descent).
- **Contrast with three cubes.** x³+y³+z³ = k has finite automorphism group, no descent, and no Brauer–Manin obstruction (Colliot-Thélène–Wittenberg 2012). There is nothing to decide with, and it stays open.

---

## R7. Literature: status of the surface oracle. Prior art

- **Three cubes.**
  - After Booker 2019 (k = 33) and Booker–Sutherland 2021 (k = 42 and 3; k = 579 found Jan 2021), the open k < 1000 are **114, 390, 627, 633, 732, 921, 975** (Booker–Sutherland, final section).
  - A web search in Dec 2026 found no later solution. "Still open in 2026" rests on that negative search only.
  - All seven are cube-free and ≢ ±4 mod 9. By Cor 3.1 they are explicit BLIN_3 instances with unknown answer.
- **Conditional decidability on the three-cubes family.**
  - Heath-Brown's 1992 density conjecture predicts infinitely many solutions iff k ≢ ±4 mod 9.
  - Colliot-Thélène–Wittenberg: no integral Brauer–Manin obstruction for this family.
  - So that conjecture implies three cubes is decidable (answer = the local test). This does not extend to general ternary cubic forms, because the second Colliot-Thélène–Wittenberg family has genuine obstructions.
- **Log K3 surfaces.** Harpaz (2017) gives explicit *sufficient* conditions for integral points on conic log K3 surfaces (fibration method plus descent). This is not a decision procedure.
- **Curves.** Stoll 2007, §9: the Main Conjecture is equivalent to "Brauer–Manin is the only obstruction to weak approximation on curves", and it implies decidability with finitely many local conditions (read: pp. 38–39).
- **Split of the surface oracle by log Kodaira dimension κ̄ of U.**
  - κ̄ = −∞ (V(D_1) a line or conic, W = ∅): Theorem 5 and Prop 5(c) handle it, unconditionally or conditional on strong approximation.
  - κ̄ = 2 (degree ≥ 4, log general type): Lang–Vojta predicts the integral points are not Zariski dense, but in an ineffective form. Known cases (Corvaja–Zannier, via the Subspace theorem) are ineffective too.
    - An *effective* Vojta inequality with a computable exceptional set would give a height bound off finitely many curves. Then CURVE finishes, so this piece would be decidable under effective Lang–Vojta plus curve effectivity.
  - κ̄ ∈ {0, 1} (degree 3, e.g. three cubes; Markoff; blow-up strata with W ≠ ∅): no known conjecture gives decidability, and integral Brauer–Manin provably does not suffice (R6). **This is the irreducible core of BLIN_3.**
- **Files.** 1903.04284 (Booker), 2007.01209 (Booker–Sutherland), math_0606465 (Stoll), 1706.06712 (Ghosh–Sarnak), 1807.10223 (Loughran–Mitankin), 1808.01584 (Colliot-Thélène–Wei–Xu), 1511.04876 (Harpaz).
- **Not downloaded, quoted only:** Colliot-Thélène–Wittenberg 2012 (Amer. J. Math., not on arXiv), Coates, Bugeaud, Bugeaud–Győry, Baker–Coates.

---

## Top finding

Theorem 6′ is now complete for every singularity type. The singular-point step reduces to the valuative criterion on the normalisation plus spreading out; bad primes are handled by definable clopen sets; the conductor never enters.
- Genus 0 is unconditionally decidable for every boundary divisor E⁺.
- Genus 1 with E⁺ ≠ ∅ is unconditionally decidable.
- Genus 1 with E⁺ = ∅, and genus ≥ 2, follow from Stoll's Main Conjecture. In genus ≥ 2 there is one residual case: isolating rank-drop points needs computable C(Q).

The main stratum is exactly S-integral points on a log rational surface (R4, via toric sign separation). This gives LGDC_3 ≤_m BLIN_3 ≤_T LOGRAT ⊕ CURVE, and on W_full = ∅ instances BLIN_3 ≤_T LGDC_3^{V(C)} ⊕ CURVE.

The requested "≡_T ternary representation" is the wrong size: the right oracle is LGDC_3, and equivalence reduces to two named gaps, G1 (curve avoidance) and G2 (W_full ≠ ∅ blow-up strata). The irreducible core is κ̄ ∈ {0, 1} log surfaces. Markoff-type cases there are decidable by Vieta descent even though Brauer–Manin provably fails; three cubes, with finite automorphism group, is not.


