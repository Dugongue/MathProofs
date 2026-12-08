# Cyclic algebras and special-linear isomorphism of field multiplication tensors: proofs

Throughout, K is a number field given by an explicit power basis, and tensors are trilinear forms in K^n ⊗ K^n ⊗ K^n written as bilinear maps T : V × W → Z. A transporter T → S is a triple (f, g, h) of invertible K-linear maps with S(f x, g y) = h T(x, y). Determinant-one conditions are the same in this bilinear convention and in the covariant convention with inverse transposes on the two inputs. A prescribed triple δ only changes by inversion of two coordinates.

**Class 𝒞(K).** T is in 𝒞(K) if it is isotopic over K to the multiplication map of a field L ⊇ K with [L : K] = n such that L/K is Galois and every Sylow subgroup of G = Gal(L/K) is cyclic. Examples: all cyclic extensions, all Galois extensions of squarefree degree, dihedral extensions of degree 2·odd.

**Problem.** Given T ∈ 𝒞(K), S of the same format, and δ ∈ (K^×)^3, decide whether a transporter T → S with determinant triple δ exists. TI_SL is the case δ = (1, 1, 1).

**Theorem 1 (PROVED, unconditional).** There is a deterministic polynomial-time many-one reduction from this problem to ordinary tensor isomorphism over K. It makes one query, whose tensors encode cyclic algebras over the Sylow fixed fields. Membership in 𝒞(K) is decidable in deterministic polynomial time.

**Theorem 2 (PROVED, unconditional).** Deciding whether a positive rational number is a sum of two rational squares reduces by a deterministic polynomial-time many-one reduction to TI_SL over Q restricted to the single ordinary isomorphism class of the multiplication tensor of Q(i).

No polynomial-time algorithm for sums of two squares is known that avoids factoring the input. So on 𝒞(Q) the problem is not expected to lie in P by any route that does not reduce to an isomorphism problem or to factoring. By Theorem 1, the arithmetic is absorbed by an ordinary isomorphism query.

---

## 1. Lemmas

**Lemma U (unital recovery).** Let T(x, y) = h(f^{-1}x · g^{-1}y) be an isotope of the multiplication of a commutative unital K-algebra A in which every nonzero element is invertible (a field). For any nonzero u_0 ∈ V and v_0 ∈ W, the maps α = T(·, v_0) : V → Z and β = T(u_0, ·) : W → Z are invertible. The product z_1 ⋄ z_2 = T(α^{-1} z_1, β^{-1} z_2) makes Z a field isomorphic to A, and T(x, y) = α(x) ⋄ β(y).

*Proof.* Put a = f^{-1}u_0 and b = g^{-1}v_0, both nonzero. Then α = h ∘ R_b ∘ f^{-1} and β = h ∘ L_a ∘ g^{-1}, both invertible. Compute

  z_1 ⋄ z_2 = h( (b^{-1} h^{-1} z_1)(a^{-1} h^{-1} z_2) ) = h( (ab)^{-1} h^{-1}(z_1) h^{-1}(z_2) ).

So z ↦ (ab)^{-1} h^{-1}(z) is a ring isomorphism (Z, ⋄) → A. The identity T(x, y) = α(x) ⋄ β(y) is the definition. ∎

**Lemma S (self-transporters).** For the multiplication map m of a commutative unital algebra L, the transporters m → m are exactly (aσ, bσ, abσ) with a, b ∈ L^× and σ ∈ Aut_K(L). Their determinant triples are (N(a)ε_σ, N(b)ε_σ, N(ab)ε_σ), where N = N_{L/K} and ε_σ = det_K(σ).

*Proof.* If h(xy) = f(x)g(y), put a = f(1) and b = g(1). Then h(y) = a g(y) and h(x) = f(x) b force a, b to be units, and σ = (ab)^{-1} h is multiplicative and unital. The converse and the determinants are direct. ∎

For L/K Galois, L ≅ K[G] as a G-module (normal basis), so ε_σ is the sign of left multiplication by σ on G: ε_σ = (−1)^{(o−1)n/o}, where o is the order of σ. In particular ε_σ = ±1.

**Lemma R (Sylow localization of norms).** Let L/K be Galois with group G and c ∈ K^×. Then c ∈ N_{L/K}(L^×) if and only if, for every prime p | n and a Sylow p-subgroup P with fixed field F_P = L^P, c ∈ N_{L/F_P}(L^×).

*Proof.* For right cosets G = ⊔_t P t, one has N_{L/K}(x) = N_{L/F_P}(∏_t t x), which gives "only if". Conversely, K^×/N_{L/K}(L^×) = Ĥ^0(G, L^×) is killed by |G|. Restriction to P maps the class of c to its class in Ĥ^0(P, L^×) = F_P^×/N_{L/F_P}(L^×), and cor ∘ res = [G : P]. If every restriction vanishes, the class is killed by every [G : P]. These indices have gcd 1, so the class vanishes. ∎

**Lemma C (cyclic algebras; classical).** If P = ⟨σ⟩ is cyclic of order m, then c ∈ N_{L/F_P}(L^×) if and only if the cyclic algebra (L/F_P, σ, c), with F_P-basis ℓ u^j (ℓ in an F_P-basis of L, 0 ≤ j < m), relations u ℓ = σ(ℓ) u and u^m = c, is isomorphic over F_P to M_m(F_P). (Pierce, *Associative Algebras*, §15.1.)

**Lemma Z (forgetting the centre).** Let F/K be finite and A a central simple F-algebra of degree m. Then A ≅_F M_m(F) if and only if A ≅ M_m(F) as K-algebras.

*Proof.* A K-algebra isomorphism ψ maps centre to centre, inducing a K-automorphism τ of F. It is then an F-isomorphism from A to the τ-twist of M_m(F), and the τ-twist of M_m(F) is F-isomorphic to M_m(F) by applying τ^{-1} to matrix entries. ∎

**Lemma A (Albert; isotopy of unital associative algebras).** Unital associative algebras A, B whose multiplication tensors are isotopic are isomorphic.

*Proof.* Let h(xy) = f(x) g(y) and put a = f(1), b = g(1). Then h(y) = a g(y) and h(x) = f(x) b, so a and b are invertible (h is bijective and the algebras are finite-dimensional). Hence h(xy) = h(x) c h(y) with c = b^{-1}a^{-1}. The map φ = c·h satisfies φ(xy) = φ(x)φ(y) and φ(1) = c·ab = 1. ∎

**Lemma W (Wedderburn uniqueness).** Finite direct sums of simple K-algebras are isomorphic if and only if their simple summands match up to isomorphism and permutation. The simple summands are the minimal two-sided ideals.

## 2. Proof of Theorem 1

*Recognition and normal form.* Pick nonzero basis vectors u_0, v_0. If α or β is singular, or the product ⋄ of Lemma U is not commutative, associative and unital, then T ∉ 𝒞(K). Otherwise (Z, ⋄) is an explicit commutative K-algebra. Test that it is a field and compute Aut_K by factoring the minimal polynomial of a primitive element over K and then over (Z, ⋄) itself. Factoring over number fields is deterministic polynomial time (A. K. Lenstra 1983; Landau 1985). Galois means |Aut| = n. G is given by explicit matrices, so its Sylow subgroups (|G| = n ≤ input size) and their cyclicity are checked directly. By Lemma U, a tensor isotopic to a field multiplication passes with every nonzero choice of u_0, v_0, so the test is exact.

*Ordinary transporter.* Run the same normal form on S. If it fails, or (Z_S, ⋄_S) is not K-isomorphic to L_T = (Z_T, ⋄_T), then S is not ordinarily isomorphic to T, and the reduction outputs a fixed pair of non-isomorphic tensors. Otherwise compute a K-algebra isomorphism φ : L_T → L_S by factoring the minimal polynomial of a generator of L_T over L_S. Then

  g_0 = (α_S^{-1} φ α_T, β_S^{-1} φ β_T, φ)

is a transporter T → S, since S(α_S^{-1}φα_T x, β_S^{-1}φβ_T y) = φ(α_T x) ⋄_S φ(β_T y) = φ(T(x, y)). Let d = det g_0 ∈ (K^×)^3.

*Determinant condition.* Every transporter is g_0 composed with a self-transporter of T. Self-transporters of T are those of the multiplication of L_T, conjugated by (α_T, β_T, id), and conjugation does not change determinants. By Lemma S, a transporter with determinants δ exists if and only if there are σ ∈ G and a, b ∈ L^× with

  N(a) ε_σ = c_1,  N(b) ε_σ = c_2,  N(a) N(b) ε_σ = c_3,  where c_i = δ_i / d_i.

Multiplying the first two and using ε_σ² = 1, the third equation becomes ε_σ = c_3/(c_1 c_2). So the condition is:

  (i) ε := c_3/(c_1c_2) ∈ {ε_σ : σ ∈ G} ⊆ {±1}, and (ii) c_1 ε ∈ N(L^×) and c_2 ε ∈ N(L^×).

Condition (i) is computed directly. If it fails, output the fixed no-instance.

*The single query.* For each prime p | n choose a Sylow subgroup P_p = ⟨σ_p⟩ of order m_p = |P_p|, with fixed field F_p = L^{P_p}. Let

  Q_1 = ⊕_{p | n} [ (L/F_p, σ_p, c_1ε) ⊕ (L/F_p, σ_p, c_2ε) ],  Q_2 = ⊕_{p | n} [ M_{m_p}(F_p) ⊕ M_{m_p}(F_p) ],

as K-algebras given by structure constants. Their K-dimensions are Σ_p 2 m_p n ≤ 2n². Output the pair of their multiplication tensors.

*Correctness.* Both algebras are unital and associative. By Lemma A, the output pair is TI-isomorphic iff Q_1 ≅ Q_2 as K-algebras. By Lemma W, this holds iff the simple summands match. A summand for p has K-dimension m_p n and centre F_p. Summands for different primes have different dimensions, so matching is within each p. Within p, both summands of Q_1 must be K-isomorphic to M_{m_p}(F_p), i.e. split over F_p by Lemma Z. By Lemma C this says c_1ε, c_2ε ∈ N_{L/F_p}(L^×) for all p, which by Lemma R is condition (ii). ∎

## 3. Proof of Theorem 2

Let L = Q(i), T its multiplication tensor in the basis (1, i), and for a positive rational δ put D = diag(δ, 1) and S(x, y) = D T(D^{-1}x, y). The triple (D, I, D) is a transporter T → S with d = (δ, 1, δ). For δ = (1,1,1) we get c = (δ^{-1}, 1, δ^{-1}), so ε = 1, which is ε of the identity. Condition (ii) says δ^{-1} ∈ N(Q(i)^×), i.e. δ is a sum of two rational squares. A positive integer M is a sum of two rational squares iff it is a sum of two integer squares (Davenport–Cassels, or directly from the prime-factor criterion), and a rational δ = a/b is one iff ab is. ∎

## 4. Boundary of the method

- **Non-cyclic Sylow subgroups.** For L = Q(√13, √17), the element 25 is a norm from each quadratic subfield and a local norm everywhere, but not a global norm from L (Tate's example; it appears in an earlier note on local-global failures for TI_SL). Hence no conjunction of cyclic-algebra splittings over the cyclic subextensions or their fixed fields detects condition (ii). For G = (Z/2)^2, Ĥ^0(G, L^×) is not a relative Brauer group. Bounded degree is nevertheless not an obstruction. For a Sylow subgroup P of bounded order m, the condition c ∈ N_{L/F_P}(L^×) is an isomorphism question for a tensor system: L pinned pointwise (by the ordered-idempotent gadget used for geometric rank frames), M = L as an L-module, F_P pinned pointwise, and an F_P-volume form Ω : M^m → F_P scaled by c. This system has arity m + 1 and size n^{O(m)}. Its isomorphisms are multiplications by a ∈ L^× with N_{L/F_P}(a) = c^{±1}. It compiles to ordinary three-tensor isomorphism by the fixed-signature compiler for bounded arity. This is the standard volume-marker trick, polynomial only for bounded m. Combined with Lemma R, it gives a conjunctive (non-adaptive) TI-Turing reduction for every Galois L/K whose non-cyclic Sylow subgroups have bounded order; biquadratic fields are included. The genuinely OPEN case is non-cyclic Sylow subgroups of unbounded order, e.g. multiquadratic fields K(√a_1, …, √a_k) with k growing, where n^n is superpolynomial and no cyclic-algebra encoding exists. (This bounded-arity remark relies on the scope of the compiler for arity m + 1, which we did not re-derive.)
- **Étale algebras.** For A = ∏ L_i, condition (ii) becomes c ∈ ∏ N_{L_i}(L_i^×), a product of norm groups, and Aut(A) permutes isomorphic factors. Products of norm groups are not in general detected by splitting of finitely many cyclic algebras. Not treated.
- **Role of the announced statements.** None is used. `ExtendedRiemannHypothesis` would make Bach-type certificates for local norm conditions short. It does not remove the need to factor c_i and the discriminant for a direct decision, which is exactly what Theorem 1 avoids. `EffectiveSubspace` and `FourTermEquation` concern additive S-unit relations. `SkolemProblem`, `ZilberPinkConjecture` and the abc statements concern Diophantine height and recurrence questions. The determinant condition here is purely multiplicative (norm groups), decidable unconditionally, so none of these statements bears on it. `ClassGroupsAndFields` bounds ℓ-torsion of class groups by |disc|^{1/(g+1)} (tower constants). That bounds sizes but gives no algorithm for norm-group membership. KILLED as inputs for this problem.

## 5. Self-check

- Lemma S assumes every transporter of a field multiplication has invertible a, b. Yes, since f, g, h are bijective.
- The reduction must not depend on the choice of u_0, v_0. It does not: Lemma U holds for all nonzero choices, and the final condition is intrinsic.
- Galois groups and Sylow subgroups: n = [L : K] is at most the input dimension, so brute force over G is polynomial.
- **Weakest step:** Lemma Z together with Lemma W when several primes share the same fixed field. They cannot share the same summand dimension m_p n for distinct p, so the argument is safe. The other delicate point is that "isomorphic multiplication tensors" means isotopy over K in all three slots, which Lemma A converts to algebra isomorphism only for unital associative algebras, which both query algebras are.
