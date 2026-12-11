# Proofs

Notation as in the README. Throughout, n ≥ 3, V_F = F^n ⊗ F^n ⊗ F^n, G = GL_n³, and g = (g₁, g₂, g₃) acts by g₁ ⊗ g₂ ⊗ g₃. χ(g) = ∏ det g_i. Z = {(aI, bI, cI) : abc = 1}. Z acts trivially on every tensor, and χ(Z) = 1. φ: Z → G_m³, (a, b, c) ↦ (a^n, b^n, c^n). W = {(x, y, z) ∈ G_m³ : xyz = 1}. For a field (or ring) F,

  Q_F = (F^*)³ / φ(Z(F)),  Kum_F = W(F)/φ(Z(F)) ≅ (F^*/F^{*n})²  via (x, y, z) ↦ (x, y),

and χ induces Q_F / Kum_F ≅ F^* (surjective because (x, 1, 1) has χ = x).

If T is strongly rigid over F (Aut_F(T) = Z(F)) and T′ = g₀T with g₀ ∈ G(F), the F-transporters are g₀Z(F). Their determinant triples form one coset of φ(Z(F)), the charge c(T, T′) ∈ Q_F. TI_SL,F(T, T′) holds iff c = 1, and χ(c) = χ(g₀).

---

## 1. Descent along regular extensions (Result 1)

**Theorem 1.** Let F be a finite field and K ⊇ F a field in which F is algebraically closed. Let H ≤ GL_n³ be a smooth closed F-subgroup and T, T′ ∈ V_F. If some h ∈ H(K) has hT = T′, then some h ∈ H(F) has hT = T′. The same holds for an infinite field F and K = F(t₁, …, t_m).

*Proof (F finite).*

- **The transporter torsor.** Let X ⊆ H be the closed subscheme {h : hT = T′} and S ⊆ H the stabiliser of T. Since F is perfect, S_red is a smooth F-group with S_red(F̄) = S(F̄). X(K) ≠ ∅ gives X(K̄) ≠ ∅, so X_{F̄} is a nonempty scheme of finite type and has an F̄-point x. Left translation by x^{-1} maps X_{F̄} isomorphically onto S_{F̄}. Hence X_red (also (X_red)_{F̄} = (X_{F̄})_red, as F is perfect) is a right S_red-torsor over F, trivialised over F̄. Since Spec K is reduced, every K-point of X factors through X_red. So the class [X_red] ∈ H¹(F, S_red) becomes trivial in H¹(K, S_red).
- **Passing to components.** Let π = S_red / S_red° be the finite étale component group. We have a commutative square:

    H¹(F, S_red) → H¹(K, S_red)
      ↓                 ↓
    H¹(F, π)    → H¹(K, π).

  By Lang's theorem (H¹ of a connected smooth group over a finite field vanishes, and the induced map H¹(F, S) → H¹(F, π) is bijective for smooth S; Serre, *Galois Cohomology*, Ch. III) the left map is a bijection.
- **The bottom map is injective.** π(F̄) = π(K^sep) is a Γ_K-set on which Γ_K = Gal(K^sep/K) acts through restriction Γ_K → Γ_F = Gal(F̄/F). That restriction is surjective: for every finite F′/F, K ⊗_F F′ is a field, since F′/F is separable and F is algebraically closed in K. So [KF′ : K] = [F′ : F]. The bottom map is inflation along a surjection whose kernel acts trivially on π(F̄). Inflation on H¹ is injective, also for nonabelian coefficients: if a cocycle a of Γ_F becomes a coboundary a(σ̄) = b^{-1}·σ(b) on Γ_K, the same b works on Γ_F.
- **Conclusion.** The image of [X_red] in H¹(K, π) is trivial. Hence its image in H¹(F, π) is trivial, hence [X_red] is trivial, hence X_red(F) ≠ ∅.

*Proof (F infinite, K = F(t)).* Let h ∈ H(K) with hT = T′. The entries of h and h^{-1} are rational functions. The product of their denominators is a nonzero polynomial, so it has a non-root a ∈ F^m. Then h(a) ∈ GL_n(F)³, h(a)^{-1} = h^{-1}(a), and h(a) satisfies the polynomial equations defining H. Also h(a)T = T′. ∎

**Corollary 1.1.** For F, K as in Theorem 1 and H ∈ {GL³, SL³}: TI_F and TI_SL,F are the restrictions of TI_K and TI_SL,K to F-rational inputs, with the same yes-sets. In particular OQ 1.9 over K, restricted to F-rational inputs, is OQ 1.9 over F.

**Corollary 1.2 (constant slice).** The map Q_F → Q_K is injective. Kum_F → Kum_K is injective, since an a ∈ K with a^n ∈ F is algebraic over F, hence in F. For F finite, every valuation v of K is trivial on F^* (torsion). So v(χ(c)) = 0 for every charge of an F-rational pair.

*Remark (non-regular extensions).* For K = F_{q^k} the bottom map of the square is restriction to an open subgroup and need not be injective. This is exactly how the Kummer part dies (Section 3).

---

## 2. n-th powers in the degree-n extension (Result 2)

**Lemma 2.** F_q^* ⊆ (F_{q^n}^*)^n. Hence F_q^* ⊆ (F_{q^{mn}}^*)^n for every m ≥ 1.

*Proof.* F_{q^n}^* is cyclic of order N = q^n − 1, and F_q^* is its subgroup of order q − 1. The n-th powers form the subgroup of order N / gcd(n, N). So we need (q − 1) | N / gcd(n, N). Write N = (q − 1)S with S = 1 + q + … + q^{n−1}; we need gcd(n, N) | S. Let ℓ be a prime dividing gcd(n, N). There are three cases.

- ℓ ∤ q − 1: then v_ℓ(S) = v_ℓ(N) ≥ v_ℓ(gcd(n, N)).
- ℓ odd and ℓ | q − 1: lifting the exponent gives v_ℓ(N) = v_ℓ(q − 1) + v_ℓ(n), so v_ℓ(S) = v_ℓ(n) ≥ v_ℓ(gcd(n, N)).
- ℓ = 2 and 2 | q − 1. If n is odd, v_2(gcd) = 0. If n is even, lifting the exponent gives v_2(N) = v_2(q − 1) + v_2(q + 1) + v_2(n) − 1. So v_2(S) = v_2(q + 1) + v_2(n) − 1 ≥ v_2(n).

The second claim holds because n-th powers in F_{q^n} remain n-th powers in F_{q^{mn}}. ∎

---

## 3. Base change kills exactly the Kummer part (Result 3)

**Theorem 3.** Let E = F_{q^{mn}}. Let T, T′ ∈ V_{F_q}, with T strongly rigid over E. Then

  TI_SL,E(T, T′) ⟺ TI_{F_q}(T, T′) ∧ χ(g₀) = 1  (g₀ any F_q-transporter).

*Proof.*
(⇐) Let g₀ ∈ G(F_q) with g₀T = T′, d_i = det g₀,i and d₁d₂d₃ = 1. By Lemma 2 there are a, b ∈ E^* with a^n = d₁^{-1} and b^n = d₂^{-1}. Put c = (ab)^{-1}; then c^n d₃ = d₁d₂d₃ = 1. So g₀·(aI, bI, cI) ∈ SL_n(E)³ is a transporter.

(⇒) Let g ∈ SL_n(E)³ with gT = T′, and let F be the q-power Frobenius, a generator of Γ = Gal(E/F_q). Since T and T′ are F_q-rational, F(g) is also a transporter. So z = g^{-1}F(g) ∈ Aut_E(T) = Z(E). The map σ ↦ g^{-1}σ(g) is a 1-cocycle of Γ in Z(E) ≅ (E^*)² (via (a, b, (ab)^{-1}) ↦ (a, b)), a product of two copies of E^*. By Hilbert 90, H¹(Γ, E^*) = 0, so z = u·F(u)^{-1} for some u ∈ Z(E). Then h = gu satisfies F(h) = F(g)F(u) = g z F(u) = g u = h. So h ∈ G(F_q) and hT = T′, giving TI_{F_q}(T, T′). Since every E-transporter lies in hZ(E), χ(h) = χ(g) = 1. ∎

So on such pairs the *geometric part* of the F_q-charge (the question χ(g₀) = 1) is the same problem as TI_SL over E on F_q-rational inputs. The Kummer part over F_q is exactly the kernel of Q_{F_q} → Q_E, as DeterminantChargeLangDescent Theorem 2 predicts.

*Algebraic closure and Frobenius.* Letting m → ∞ gives the same statement over F̄_q. Over F̄_q the SL-transporters of an F_q-pair with χ = 1 form a torsor under ker φ ≅ μ_n² (finite). The Kummer class over F_q is the class of the Frobenius action on that torsor in H¹(F_q, μ_n)² = (F_q^*/F_q^{*n})². This is Lang descent, recorded for completeness.

---

## 4. TI over an extension reduces to TI over the base (Result 4)

**Theorem 4.** Let E = F_{q^k}, given by an irreducible polynomial over F_q. There is a Las Vegas polynomial-time many-one reduction from TI_E on n×n×n tensors to TI_{F_q} on tensors of dimension poly(n, k).

*Construction.* View A ∈ V_E as an E-trilinear form A: V₁ × V₂ × V₃ → E, with V_i = E^n. As F_q-spaces, dim V_i = nk; let W = E as an F_q-space (dim k). Build the F_q-tensor system Σ(A) on sorts W, V₁, V₂, V₃, L₁, …, L_r (dim L_j = 1) with:

- μ ∈ W* ⊗ W* ⊗ W: multiplication of E;
- m_i ∈ W* ⊗ V_i* ⊗ V_i: scalar multiplication E × V_i → V_i (i = 1, 2, 3);
- t_A ∈ V₁* ⊗ V₂* ⊗ V₃*: t_A = Tr_{E/F_q} ∘ A;
- w_j ∈ L_j* ⊗ W: the map L_j → W sending a basis vector to θ_j, for chosen θ₁, …, θ_r ∈ E.

Σ(B) is the same with t_B. An isomorphism Σ(A) → Σ(B) is a tuple (α ∈ GL(W), h_i ∈ GL(V_i), λ_j ∈ F_q^*) preserving each tensor.

*Step 1: α is a field automorphism.* Preserving μ means α(xy) = α(x)α(y), so α is a ring automorphism of E fixing F_q, i.e. α = σ ∈ Gal(E/F_q). (α(1)α(y) = α(y) gives α(1) = 1.)

*Step 2: h_i is σ-semilinear.* Preserving m_i means h_i(xv) = σ(x)h_i(v).

*Step 3: the marks kill σ.* Preserving w_j means σ(θ_j) = λ_jθ_j with λ_j ∈ F_q^*. Call θ *bad for σ* = Frob^s (1 ≤ s < k) if θ^{q^s − 1} ∈ F_q^*, i.e. θ^{(q^s−1)(q−1)} = 1.
- The bad set for σ is the subgroup of E^* of order gcd((q^s − 1)(q − 1), q^k − 1) ≤ (q^{gcd(s,k)} − 1)(q − 1). Its density in E^* is at most 1/2 for every k ≥ 2:
  - k ≥ 4: gcd(s, k) ≤ k/2, so the density is ≤ (q − 1)(q^{k/2} − 1)/(q^k − 1) = (q − 1)/(q^{k/2} + 1) < 1/2, because q^{k/2} + 1 ≥ q² + 1 > 2(q − 1).
  - k = 3: the density is ≤ (q − 1)²/(q³ − 1) = (q − 1)/(q² + q + 1) < 1/2.
  - k = 2: the order is exactly (q − 1)·gcd(q − 1, q + 1) = (q − 1)·gcd(q − 1, 2), so the density is gcd(q − 1, 2)/(q + 1) ≤ 1/2.
- Choose θ₁, …, θ_r independently and uniformly from E^* with r = ⌈log₂ k⌉ + 2. For a fixed σ ≠ 1, the probability that all θ_j are bad for σ is < 2^{-r}. A union bound over the k − 1 nontrivial σ leaves failure probability < 1/4.
- Whether some σ ≠ 1 has all θ_j bad is checkable in polynomial time (k − 1 values of s, r fast exponentiations), so we resample until it fails: Las Vegas, expected O(1) rounds.
- With good marks, σ = 1, so each h_i is E-linear. In fact λ_j = 1 also.

*Step 4: the trace form recovers A.* With E-linear h_i, preserving t means Tr(B(h₁v₁, h₂v₂, h₃v₃)) = Tr(A(v₁, v₂, v₃)) for all v. Replacing v₁ by e·v₁ (e ∈ E) gives Tr(e·[B(hv) − A(v)]) = 0 for all e. The trace form is nondegenerate, so B ∘ (h₁, h₂, h₃) = A. That is an E-isomorphism in the trilinear-form convention, which is equivalent to TI_E(A, B). Conversely, an E-isomorphism with α = id and λ_j = 1 is an isomorphism of systems.

*Step 5: compile.* The system has r + 4 sorts of dimension ≤ nk and r + 5 tensors of order ≤ 3 (r = O(log k)). Isomorphism of such systems reduces to TI_{F_q} by the compiler of Chen–Grochow–Qiao–Tang–Zhang, Theorem 4.1 (Futorny–Grochow–Sergeichuk 2019, Theorem 1.1). That compiler was checked over every field, including systems whose number of tensors grows with the input, in the update to NormChainReductionForSpecialLinearTI. ∎

**Charge under this map.** For E-linear h_i, det_{F_q}(h_i) = N_{E/F_q}(det_E h_i) (standard). On the sorts W, L_j the forced maps are the identity. So the special-linear question for the system (determinant 1 on every sort) asks for an E-transporter with N(det h_i) = 1. For strongly rigid A this depends only on the image of c(A, B) under the map Q_E → Q_{F_q} induced by N.

---

## 5. Transfer down the tower (Result 5)

**Corollary 5.** Fix n, q, m and E = F_{q^{mn}}. Suppose there is a randomised polynomial-time Turing reduction from TI_SL,E to TI_E that is correct on all pairs (T, T′) with T strongly rigid over E. Then there is a randomised polynomial-time Turing reduction from GEO_{F_q} (given F_q-tensors T, T′, decide whether some F_q-transporter has χ = 1) to TI_{F_q}, correct on all pairs with T strongly rigid over E. If gcd(n, q − 1) = 1, the same holds with TI_SL,F_q in place of GEO_{F_q}.

*Proof.*
- By Theorem 3, GEO_{F_q}(T, T′) = TI_SL,E(T, T′) on these pairs. Run the assumed reduction and answer each TI_E query through Theorem 4. Each such query costs one TI_{F_q} query, Las Vegas.
- If gcd(n, q − 1) = 1, then F_q^* = F_q^{*n}, so Kum_{F_q} = 1. Strong rigidity over E implies strong rigidity over F_q, because Aut_{F_q}(T) = Aut_E(T) ∩ G(F_q) = Z(F_q). Hence TI_SL,F_q(T, T′) ⟺ c = 1 ⟺ χ(g₀) = 1 together with TI. ∎

*Reading.* The hypothesis is OQ 1.9 (rigid core) over a field of size q^{mn}, for any one m. That field can be taken as large as desired while keeping log|E| polynomial. So the geometric part over a small field is implied by OQ 1.9 over large fields. Since Weil restriction acts on charges by the norm (Section 4), the converse transfer is not available this way (Section 7).

---

## 6. Lifts (Results 6 and 7)

Let R be F_q[ε]/(ε²) or W₂(F_q) (Witt vectors of length 2; ℤ/p² when q = p). Write 𝔪 for the maximal ideal (εR or pR), with 𝔪 ≅ F_q and 𝔪² = 0. Assume p ∤ n.

- R^* = F_q^* × (1 + 𝔪) via the Teichmüller lift ω (for F_q[ε] the inclusion F_q ⊂ R). Also 1 + 𝔪 ≅ (F_q, +), via 1 + u ↦ u. Write x = ω(x̄)(1 + add(x)).
- n-th powers: (1 + u)^n = 1 + nu, and n is invertible, so 1 + 𝔪 is uniquely n-divisible.
- GL_n(R) = ω(GL_n(F_q))·(1 + M_n(𝔪)) for F_q[ε]. For W₂, every g is ĝ₀(1 + X) with ĝ₀ any lift of ḡ₀ and X ∈ M_n(𝔪). Also (1 + X)·T = T + X·T̄, where X·T̄ = (X₁ ⊗ 1 ⊗ 1 + 1 ⊗ X₂ ⊗ 1 + 1 ⊗ 1 ⊗ X₃)T̄ is the Lie-algebra action. Moreover det(1 + X_i) = 1 + tr X_i.

Hypothesis on T₀ = T̄ ∈ V_{F_q}: strongly rigid over F_q, and **infinitesimally rigid**: Der(T₀) = {X : X·T₀ = 0} equals Lie Z = {(αI, βI, γI) : α + β + γ = 0}. Infinitesimal rigidity is a rank condition, checkable by linear algebra; it is Zariski-open.

**Theorem 6.**
(a) Aut_R(T) = Z(R) for every lift T of T₀.
(b) Q_R ≅ Q_{F_q} × (F_q, +). The second coordinate of the charge of (T, T′) is U = add(χ(g)) for any transporter g. For F_q[ε] and g = g₀(1 + X) with g₀ ∈ G(F_q), U = Σ tr X_i.
(c) TI_SL,R(T, T′) ⟺ TI_R(T, T′) ∧ c_{F_q}(T₀, T′₀) = 1 ∧ U = 0.
(d) Constant lifts (T, T′ ∈ V_{F_q} ⊂ V_R): TI_SL,R ⟺ TI_SL,F_q.
(e) If T′₀ = T₀: TI_R(T, T′) ⟺ the 𝔪-part of T′ − T lies in the tangent space {X·T₀}. In that case U = Σ tr X_i for any solution X. Both are linear algebra.
(f) Let f be an SL_n³-invariant of degree dn, p ∤ d, defined over R (for W₂: over ℤ_p), with f̄(T₀) ≠ 0. Then f(gT) = χ(g)^d f(T) identically. Hence χ̄(g₀)^d = f̄(T′₀)/f̄(T₀) and d·U = add(f(T′)) − add(f(T)).
(g) Scalar shift: (1 + s, 1, 1)·T′ (s ∈ 𝔪) has the same F_q-charge and U + ns. So deciding U = 0 and computing U are equivalent with q queries.

*Proof.*
(a) Let g ∈ Aut_R(T). Its reduction lies in Aut(T₀) = Z(F_q). The lift of that reduction in Z(R) (Teichmüller, which is multiplicative, so the product condition survives) acts trivially. So we may assume g = 1 + X. Then T = gT = T + X·T₀ forces X·T₀ = 0, so X ∈ Lie Z and 1 + X ∈ Z(R).

(b) Q_R = (R^*)³/φ(Z(R)) = (F_q^*)³/φ(Z(F_q)) × F_q³ / {n(α, β, γ) : α + β + γ = 0}. The second factor is identified with F_q by the sum map, since n is invertible. The charge of g has second coordinate Σ add(det g_i) = add(χ(g)). For g = g₀(1 + X) with constant g₀ this is Σ tr X_i.

(c) The charge is trivial iff both coordinates are.

(d) A constant transporter g₀ has X = 0. Conversely, reduction mod 𝔪 maps SL_n(R) to SL_n(F_q).

(e) By (a) and rigidity of T₀, every transporter of (T, T′) reduces into Z(F_q). Absorbing it, it has the form 1 + X. Then T′ = T + X·T₀. U is well defined because Σ tr vanishes on Lie Z: it equals n(α + β + γ) = 0.

(f) The identity f(gT) = χ(g)^d f(T) is a polynomial identity over the ring of definition, so it holds over R. Taking the residue and the additive part of f(T′) = χ(g)^d f(T) (both sides are units) gives the two claims.

(g) Immediate from (b). ∎

**Proposition 6.1 (no low-degree polynomial reader of U).** Let R = F_q[ε]/(ε²), n ≥ 3, p ∤ n. Let ρ be the proportion of T₀ ∈ V_{F_q} that are not both strongly and infinitesimally rigid. Suppose Λ(T₀, T₁) is linear in T₁ and polynomial of total degree D in T₀, and satisfies

  U(T, T′) = Λ(T′₀, T′₁) − Λ(T₀, T₁) for all R-isomorphic pairs with rigid reduction.

Then D + 1 ≥ (1 − ρ)q.

*Proof.* Take T′ = (1 + ε, 1, 1)·T. Then T′₀ = T₀, T′₁ = T₁ + T₀ and U = tr(I) = n. Linearity gives P(T₀) := Λ(T₀, T₀) = n on every rigid T₀. Decompose Λ = Σ_k Λ_k with Λ_k homogeneous of degree k in T₀; then P is a sum of homogeneous parts of degree k + 1 ≥ 1. So P − n is a nonzero polynomial (constant term −n ≠ 0) of degree ≤ D + 1. It vanishes on a (1 − ρ)-fraction of F_q-points. By Schwartz–Zippel it vanishes on at most a (D + 1)/q fraction. ∎

*Remark.* The same argument applied to Λ = A/B with B nonvanishing on rigid points shows A(T₀, T₀) − nB(T₀) vanishes there. So for low degree, B(0) = 0: any low-degree reader needs a denominator vanishing at the origin. The log-derivative Df/(d·f) of a semi-invariant in Theorem 6(f) is such a reader, and by Lemma R of TensorStructureQueriesSeeOnlyDeterminants ρ is tiny for n ≥ 8. The additive charge is therefore no cheaper than evaluating semi-invariants, the same obstruction as for the geometric part.

**Proposition 7 (orthogonality).** |Q_{F_q}| = (q − 1)·gcd(n, q − 1)² is prime to p, while (F_q, +) is a p-group. Hence there are no nonzero homomorphisms between them in either direction. In particular no map of charge groups compatible with the decomposition Q_R = Q_{F_q} × F_q transfers information between the two factors. ∎

---

## 7. Kummer conservation under change of coefficients (Result 8)

**Theorem 8.** Let ψ: F^* → F′^* be any group homomorphism (F, F′ fields or the rings R above). Then ψ³ = ψ × ψ × ψ maps φ(Z(F)) into φ(Z(F′)) and W(F) into W(F′). It therefore induces ψ̄: Q_F → Q_{F′} with ψ̄(Kum_F) ⊆ Kum_{F′} and χ′ ∘ ψ̄ = ψ ∘ χ.

*Proof.* ψ³(a^n, b^n, c^n) = (ψ(a)^n, ψ(b)^n, ψ(c)^n) with ψ(a)ψ(b)ψ(c) = ψ(abc) = 1. If xyz = 1 then ψ(x)ψ(y)ψ(z) = 1. Finally χ′(ψ³(x, y, z)) = ψ(xyz). ∎

**The moves are of this form.** Let (T, T′) be a strongly rigid F-pair and (T*, T′*) its image under a move. In each case the special-linear answer for the image depends only on ψ̄(c(T, T′)). If the image is strongly rigid over the target, it equals [ψ̄(c) = 1]. If not, it is ψ̄(c) ∈ det Aut, which is still a function of ψ̄(c).

| Move | Image instance | ψ |
|---|---|---|
| Regular extension F → K (Section 1) | same tensors over K | inclusion F^* ⊂ K^* |
| Base change F_q → F_{q^k} (Section 3) | same tensors over F_{q^k} | inclusion |
| Weil restriction F_{q^k} → F_q (Section 4, at the level of the system) | Σ(A), Σ(B) | norm N_{F_{q^k}/F_q} |
| Constant lift F_q → R (Section 6) | same tensors over R | Teichmüller / inclusion |
| Reduction R → F_q | reductions T₀, T′₀ | residue map |

**Corollary 8.1 (no change-of-coefficients route to the Kummer part).** Let ψ be any composite of these moves, and let ρ′ be any function of target pairs that depends only on χ′ of the target charge. Examples are relative invariants f(T′*)/f(T*), capacities at any place, and any reader of the geometric part. Then ρ′ ∘ ψ is constant on cosets of Kum_{F_q}. So when gcd(n, q − 1) > 1, no such composite decides TI_SL,F_q on strongly rigid pairs, even with a perfect geometric-part oracle on the target.

*Proof.* If c₁c₂^{-1} ∈ Kum_{F_q}, then ψ̄(c₁)ψ̄(c₂)^{-1} ∈ Kum_{F′} by Theorem 8, so χ′ agrees. Every class of Q_{F_q} occurs as the charge of a pair inside any strongly rigid orbit: take T′ = gT with g of any prescribed determinant triple. So c₁ = 1 and c₂ ∈ Kum ∖ {1} both occur, and ρ′ ∘ ψ cannot separate them. ∎

This is the change-of-field companion of Theorem 2 (algebraic constructions over one field) of RigidChargeSplittingAndKummerConservation. Together they say: the Kummer part of the F_q-charge survives every algebraic construction and every change of coefficients as Kummer data, or dies. It is never converted into geometric data.

---

## 8. Torsion invisibility (Result 9)

**Proposition 9.** Let ψ: Q_{F_q} → K^* be a homomorphism into the unit group of a field K with an absolute value |·|_v (archimedean or not). Then |ψ(c)|_v = 1 for all c.

*Proof.* Q_{F_q} is finite of order N. So ψ(c)^N = 1 and |ψ(c)|_v^N = 1, hence |ψ(c)|_v = 1. ∎

*Consequence.* The capacity covariants of SpecialLinearTensorIsomorphismOverInfiniteFields read |χ|_v. After any coefficient-homomorphism transfer they are constant on images of F_q-charges. The only transfer that might give them content is a *compatible lift*: a pair (T̃, T̃′) over a number ring with T̃′ = g̃T̃ and g̃ ≡ g₀ mod 𝔭. Its charge χ(g̃) ∈ K^* is not a homomorphic image of χ(g₀); it is a lift, and |χ(g̃)|_v carries information about it. But producing a compatible lift from (T, T′) is the obstacle. A random pair of lifts is K-isomorphic with probability 0, since the orbit has codimension n³ − 3n² + 2 > 0. From a compatible lift, rational transporter search recovers g₀ by reduction, so compatible lifting already contains a search problem. This is the lifting block of NormChainReductionForSpecialLinearTI row 4, now stated for every valued field at once.

---

## 9. Summary of the transfer lattice

| From → to | TI | Geometric part | Kummer part |
|---|---|---|---|
| F_q → K regular (F_q(t), F_q((t)), function fields) | preserved exactly (Thm 1) | injected; valuations trivial on it | injected |
| F_q → F_{q^{mn}} or F̄_q | preserved on strongly rigid pairs (Thm 3) | preserved (Thm 3) | killed (Lemma 2) |
| F_{q^k} → F_q (Weil restriction) | reduction (Thm 4) | norm | norm (Kummer → Kummer) |
| F_q ↔ F_q[ε], ℤ/p² | constant slice exact (Thm 6) | Teichmüller factor | Teichmüller factor |
| any homomorphic transfer into a valued field | — | absolute values trivial (Prop 9) | Kummer → Kummer (Thm 8) |

No path in this lattice turns the Kummer part of the F_q-charge into geometric data. The only path that moves the geometric part to another finite field is base change upward, and it carries it unchanged.
