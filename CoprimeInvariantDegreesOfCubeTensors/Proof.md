# Proofs

## 0. Notation and standing facts

k is an algebraically closed field. V = kⁿ ⊗ kⁿ ⊗ kⁿ, G = GL_n(k)³ acting by (g₁, g₂, g₃)·T = (g₁ ⊗ g₂ ⊗ g₃)T, S = SL_n(k)³, R = k[V]^S, R_N its degree-N part. π(g) = det g₁ · det g₂ · det g₃. Z = {(aI, bI, cI) : abc = 1} ⊆ G; it acts trivially on V. For T ∈ V put Π(T) = π(Stab_G(T)) ⊆ k^×.

D_n(k) = {d ≥ 1 : R_{dn} ≠ 0} and e = gcd D_n(k). For M ∈ GL_n(k) put r(M) = min_λ rank(M − λI) ∈ {0, …, n − 1}.

**Fact 0.1 (weights).** If 0 ≠ f ∈ R_N, then n | N, and with d = N/n we have f(gT) = π(g)^d f(T) for all g ∈ G and T ∈ V.

*Proof.* G/S is a torus, and R_N is a finite-dimensional rational G/S-module. Pick T₀ with f(T₀) ≠ 0. For g ∈ G write g = c·s with s ∈ S and c = (aI, bI, cI), where aⁿ = det g₁ and so on; this uses that k is algebraically closed. Then f(gT) = f(abc·sT) = (abc)^N f(T). So g ↦ f(gT₀)/f(T₀) is a regular multiplicative function on G, hence a character det₁^α det₂^β det₃^γ, and it is the same character for every T with f(T) ≠ 0. Evaluating at (xI, I, I) gives x^N = x^{nα}. So N = nα, and likewise N = nβ = nγ. ∎

So D_n(k) is a numerical semigroup (f₁f₂ ≠ 0), and the "weight" of an invariant of degree dn is d.

**Classical inputs used** (cited without theorem numbers; all standard):
- (KN) Kempf–Ness (1979), over k = ℂ: if T is a zero of the moment map for SU(n)³ — all three one-mode marginals T_{(i)}T_{(i)}* are multiples of I — then S·T is closed.
- (SEP) For a reductive group acting on an affine variety, disjoint closed invariant subsets are separated by invariant polynomials. This is Hilbert–Mumford in characteristic 0 and follows from geometric reductivity (Haboush) in characteristic p. In particular, if T ≠ 0 has a closed S-orbit, some homogeneous f ∈ R of positive degree has f(T) ≠ 0.
- (ROS) Rosenlicht (1956), any characteristic: for an algebraic group acting on an irreducible variety X there is a nonempty open invariant U ⊆ X and rational invariants φ₁, …, φ_r, all defined on U, such that two points of U lie in one orbit iff all φ_j agree on them.
- (FRAC) k(V)^S = Frac(R). Proof: write φ = a/b with a, b ∈ k[V] coprime. For s ∈ S, (a∘s)·b = a·(b∘s). Unique factorisation and equal degrees give a∘s = χ(s)a and b∘s = χ(s)b with χ(s) ∈ k^×. χ is a character of S, which is trivial because S is semisimple. ∎

## 1. The scalar-symmetry lemma

**Lemma 1.** Let 0 ≠ T ∈ V have a closed S-orbit. Let D(T) = {d : ∃ f ∈ R_{dn}, f(T) ≠ 0}, e_T = gcd D(T), and let e′_T be the largest divisor of e_T prime to char k. Then Π(T) = μ_{e′_T}(k). In particular e′ (the part of e prime to char k) divides |Π(T)|.

*Proof.* D(T) ≠ ∅ by (SEP).

(⊆) If h ∈ Stab_G(T) and d ∈ D(T) with f(T) ≠ 0, then f(T) = f(hT) = π(h)^d f(T), so π(h)^d = 1. Hence π(h) ∈ μ_{e_T}(k) = μ_{e′_T}(k).

(⊇) Let ζ be a primitive e′_T-th root of unity and λ ∈ k^× with λⁿ = ζ. For homogeneous f ∈ R_{dn}: if f(T) = 0 then f(λT) = λ^{dn} f(T) = 0; if f(T) ≠ 0 then e′_T | d and f(λT) = ζ^d f(T) = f(T). So no invariant separates T from λT. Scalar multiplication commutes with S, so S·λT = λ·(S·T) is closed. By (SEP) the two closed orbits coincide: λT = sT with s ∈ S. Then h = (λ^{−1}s₁, s₂, s₃) fixes T and π(h) = λ^{−n} = ζ^{−1}. So ζ ∈ Π(T).

The last sentence holds because D(T) ⊆ D_n(k), so e | e_T. ∎

**Lemma 1′ (generic form).** Suppose Stab_G(T) = Z for all T in a nonempty open subset of V. Then e′ = 1. Moreover there is a nonempty open U such that e′_T = 1 for every T ∈ U.

*Proof.* Let f₁, …, f_m be homogeneous generators of R with weights d_i, and L = lcm(d_i). By (ROS) and (FRAC) choose generators φ_j = a_j/b_j of k(V)^S with a_j, b_j ∈ R, and a nonempty open U₀ on which all b_j ≠ 0 and the φ_j separate S-orbits. Let U = ⋂_{λ ∈ μ_{nL}} λ^{−1}U₀ ∩ {Stab = Z}°, where {Stab = Z}° is the given open set. U is a finite intersection of nonempty opens, so it is nonempty.

For T ∈ U, every nonzero invariant at T involves a monomial in generators nonvanishing at T, so e_T = gcd{d_i : f_i(T) ≠ 0}, which divides L. Take ζ primitive of order e′_T and λ ∈ μ_{n e′_T} ⊆ μ_{nL} with λⁿ = ζ. Each homogeneous component a_{j,N} of a_j is an invariant. If a_{j,N}(T) ≠ 0 then e_T | N/n and λ^N = 1, so a_j(λT) = a_j(T); likewise b_j(λT) = b_j(T). So φ_j(λT) = φ_j(T) with T, λT ∈ U₀, hence λT = sT for some s ∈ S. As in Lemma 1, (λ^{−1}s₁, s₂, s₃) ∈ Stab_G(T) = Z. So s₁ = λaI, s₂ = bI, s₃ = cI with abc = 1 and (λa)ⁿ = bⁿ = cⁿ = 1. Multiplying, λⁿ = 1, so ζ = 1 and e′_T = 1. Since e | e_T, also e′ = 1. ∎

## 2. Witnesses

### 2.1 Unit tensors: e | 2 for every n

⟨n⟩ = Σ e_i ⊗ e_i ⊗ e_i. Its mode-3 slice space is the diagonal matrices. If g fixes ⟨n⟩ then g₁·Diag·g₂ᵀ = Diag. The rank-one elements of Diag are the multiples of the E_ii, so g₁e_i and g₂e_i are proportional to e_{σ(i)} for one permutation σ. Using the other modes gives the same σ for g₃. Hence

Stab_G(⟨n⟩) = {(D₁P, D₂P, D₃P) : P a permutation matrix, D_i diagonal, D₁D₂D₃ = I},

and π = sgn(P)³·det(D₁D₂D₃) = sgn(P). So Π(⟨n⟩) = {±1} for n ≥ 2. All marginals of ⟨n⟩ equal I, so (KN) makes the orbit closed, and Lemma 1 gives **e | 2 for every n ≥ 2** (k = ℂ).

For n = 2 the G-orbit of ⟨2⟩ is dense: Stab has dimension 4 = 12 − 8. So every nonzero invariant f is nonzero at ⟨2⟩. The swap (P, P, P) then gives f = (−1)^d f, so every d ∈ D_2 is even. With e | 2 this gives **e = 2 for n = 2**: invariants of 2×2×2 tensors have degree divisible by 4, as the Cayley hyperdeterminant ring shows.

### 2.2 n = 3: the determinant tensor

ε = Σ ε_{ijk} e_i ⊗ e_j ⊗ e_k. For any g ∈ GL₃ we have (g, g, g)·ε = det(g)·ε. Hence

Stab_G(ε) ⊇ {(ag, bg, cg) : abc·det g = 1}.

**Equality.** Let (g₁, g₂, g₃) fix ε. Put u = g₂g₁^{−1} and v = g₃g₁^{−1}. Then (I, u, v)·ε = det(g₁)^{−1}ε =: κε. The mode-1 slices of ε span the space Λ of antisymmetric 3×3 matrices, so uAvᵀ = κA for every A ∈ Λ. Transposing gives vAuᵀ = κA as well. Every nonzero A ∈ Λ has rank 2 with kernel spanned by some w, and every line ⟨w⟩ occurs. Since ker(uAvᵀ) = v^{−T}ker A, v^{−T} fixes every line, so v is scalar; by the transposed identity u is scalar too. So g₂, g₃ are scalar multiples of g₁, which gives the displayed form.

Therefore π = (a³ det g)(b³ det g)(c³ det g) = (abc·det g)³ = 1, so Π(ε) = {1}. The marginals Σ_{jk} ε_{ijk}ε_{i′jk} = 2δ_{ii′} are multiples of I, so (KN) applies. By Lemma 1, **e = 1 for n = 3**. (Consistent with the invariant degrees 6, 9, 12, i.e. d = 2, 3, 4, reported by Vinberg and Nurmiev for 3×3×3 tensors; this was not re-checked.)

### 2.3 Semisimple matrix algebras

Let A be a finite-dimensional unital associative algebra over k with basis (b_α) and structure constants b_αb_β = Σ c^γ_{αβ} b_γ. Put T_A = Σ c^γ_{αβ} e_α ⊗ e_β ⊗ e_γ, viewed as the multiplication map m: A ⊗ A → A with modes 1 and 2 dualised. Then (P, Q, R)·T_A corresponds to (x, y) ↦ R·m(Pᵀx, Qᵀy). So (P, Q, R) fixes T_A iff (f, g, h) = (P^{−T}, Q^{−T}, R) is an **autotopism**: h(xy) = f(x)g(y) for all x, y. In that case π(P, Q, R) = det h / (det f · det g).

**Lemma 2 (autotopisms of unital associative algebras).** Every autotopism has the form f = R_a∘ψ, g = L_{a^{−1}}∘R_c∘ψ, h = R_c∘ψ, with a, c ∈ A^× and ψ ∈ Aut(A). Here R_c(x) = xc and L_u(x) = ux.

*Proof.* Put a = f(1) and b = g(1). From h(x) = f(x)b and the surjectivity of h, Ab = A, so b is invertible (finite dimension). Likewise aA = A. Hence f(x) = h(x)b^{−1} and g(y) = a^{−1}h(y), so h(xy) = h(x)b^{−1}a^{−1}h(y). Put c = ab and ψ(x) = h(x)c^{−1}. Then ψ(xy) = h(x)c^{−1}h(y)c^{−1} = ψ(x)ψ(y), and ψ(1) = h(1)c^{−1} = f(1)g(1)c^{−1} = 1. So ψ is an automorphism, h = R_cψ, f = R_{cb^{−1}}ψ = R_aψ, and g = L_{a^{−1}}R_cψ. ∎

Now let A = ⊕_i M_{k_i}(k), so n = Σ k_i². For u ∈ A^× put N(u) = Π det(u_i)^{k_i}. Then det L_u = det R_u = N(u), since left multiplication acts on k_i columns and right multiplication on k_i rows. Lemma 2 gives

π = N(c)·det ψ / ( N(a)·det ψ · N(a)^{−1}N(c)·det ψ ) = 1/det ψ.

By Skolem–Noether every automorphism of A is an inner automorphism composed with a permutation of isomorphic simple factors. Inner automorphisms L_uR_{u^{−1}} have determinant 1. Swapping two factors of size k permutes k² pairs of basis vectors, so its determinant is (−1)^{k²} = (−1)^k. Hence:

**Π(T_A) = {1} if each odd k_i occurs at most once, and {±1} otherwise.**

**Closed orbit.** Scale block i by k_i^{−1/2}. Using the matrix-unit basis, the basis vector E_{ab} of block i in mode 1 meets exactly the k_i terms (E_{bc}, E_{ac}) for c = 1, …, k_i, and different E_{ab} have disjoint partner sets. So the mode-1 marginal is diagonal with entries k_i·(k_i^{−1/2})² = 1. Modes 2 and 3 work the same way. All marginals equal I, so (KN) closes the S-orbit of the scaled tensor. It is in the G-orbit of T_A, and closedness of S-orbits and the group Π are both constant along G-orbits.

**Coverage.** Squares of even k may repeat; odd squares 1, 9, 25, … are used at most once each. Since 4 = 2², every n ≥ 4 with n ≡ 0 (mod 4) is covered, as is every n ≥ 5 with n ≡ 1 (mod 4) (n = 1 + 4j). So is n ≡ 2 (mod 4) with n ≥ 10 (n = 1 + 9 + 4j), and n ≡ 3 (mod 4) with n ≥ 35 (n = 1 + 9 + 25 + 4j). In particular **n = 4** (M₂) and **n = 5** (M₂ × k) give e = 1, as does every n = m² (M_m, the matrix multiplication tensor).

### 2.4 Generic tensors, n ≥ 6 (any characteristic)

**Proposition 3.** For n ≥ 6 and any algebraically closed k, the set Bad = {T : Stab_G(T) ≠ Z} lies in a proper closed subset of V.

*Proof.* If all g_i are scalar, g fixes a nonzero T iff g ∈ Z. Otherwise put r = max_i r(g_i) ≥ 1. The set {M : r(M) ≤ r} has dimension at most r(2n − r) + 1.

Fixed-space bound. Fix(g) is the space of n × n² matrices X with g₁X = XB, where B = ((g₂ ⊗ g₃)ᵀ)^{−1}. This is an intertwiner space, and its dimension is Σ_λ Σ min(s, t), summing over pairs of Jordan blocks of sizes s (of g₁) and t (of B) at λ. This formula is module theory over k[x] and holds in every characteristic. For each λ it is at most (number of blocks of g₁ at λ)·(multiplicity of λ in B) ≤ (n − r(g₁))·n² in total. By symmetry, codim Fix(g) ≥ r·n².

The pairs (g, T) with gT = T and g in the stratum r therefore form a set of dimension at most 3(r(2n − r) + 1) + n³ − rn². This is < n³ iff 3r(2n − r) + 3 < rn².
- For n ≥ 7 this holds for every r ≥ 1, since 6nr − 3r² + 3 ≤ 6nr < n²r.
- For n = 6 it holds for 2 ≤ r ≤ 5 (63 < 72, 84 < 108, 99 < 144, 108 < 180). Only r = 1 is tight (36 = 36).

Refined r = 1 count. Here each non-scalar g_i is λ₀I + (rank one), of Jordan type D = diag(λ₀^{(n−1)}, β) with β ≠ λ₀, or U = J₂(λ₀) ⊕ λ₀I_{n−2}. The non-scalar ones form a set of dimension ≤ 2n each, the scalar ones of dimension 1. Let s be the number of non-scalar components.
- (Two-factor bound.) For M, M′ each of type D or U and any c, dim{X ∈ k^{n×n} : MX = XM′} ≤ (n − 1)² + 1. The block-pair count gives (n−1)² + 1 for D/D, (n−1)² for D/U, and (n−2)² + 2(n−2) + 2 = (n−1)² + 1 for U/U.
- s = 1: codim ≥ n² against stratum dimension ≤ 2n + 2.
- s = 2, say g₃ = cI: Fix(g) = {X : g₁Xg₂ᵀ = c^{−1}X} ⊗ kⁿ. By the two-factor bound its codimension is ≥ n(n² − (n−1)² − 1) = 2n² − 2n, against stratum dimension ≤ 4n + 1.
- s = 3: in the block-pair sum for g₁ against B, a type-U g₁ contributes at most n per block of B at λ₀. A type-D g₁ contributes n − 1 per block of B at λ₀ and 1 per block at β. The number of Jordan blocks of B at λ is dim{X : g₂ᵀXg₃ = λ^{−1}X} ≤ (n−1)² + 1 by the two-factor bound, because r is unchanged by transpose, inverse and scaling. So dim Fix(g) ≤ n((n−1)² + 1) and codim ≥ 2n² − 2n, against stratum dimension ≤ 6n.

For n = 6: 14 < 36, 25 < 60, 36 < 60. So every stratum contributes dimension < n³, and Bad, being the image of these sets in V, has dimension < n³. ∎

By Lemma 1′ (k = ℂ), **e = 1 for every n ≥ 6**.

## 3. Main theorem

**Theorem 1.** Over ℂ, gcd D_n = 1 for every n ≥ 3, and D_2 = 2ℤ_{>0}.

*Proof.* n = 3: §2.2. n = 4, 5: §2.3. n ≥ 6: §2.4 with Lemma 1′. n = 2: §2.1, and R_4 contains the Cayley hyperdeterminant, so 2 ∈ D_2 and D_2 = 2ℤ_{>0}. ∎

Since D_n is a numerical semigroup of gcd 1, it contains every integer beyond its Frobenius number. So for every n ≥ 3 there are nonzero invariants of degree dn for all large d.

**Theorem 2 (every characteristic).** For every prime p and n ≥ 3, D_n(ℂ) ⊆ D_n(F̄_p). Hence gcd D_n(F̄_p) = 1, and for every q = p^a there is an SL_n³-invariant f with F_p coefficients, of degree dn with gcd(d, q − 1) = 1. It satisfies f(gT) = π(g)^d f(T) for g ∈ GL_n(F_q)³.

*Proof.* S and V are defined over ℚ, and S-invariance over ℂ is a family of ℚ-linear conditions (the Lie algebra conditions, S being connected). So R_N(ℂ) has a ℚ-basis. Take 0 ≠ f ∈ R_N(ℚ), scaled to primitive integer coefficients. The identity f(s·T) − f(T) = 0 holds in ℚ[SL_n³ × V], hence in ℤ[SL_n³ × V]. This ring is torsion-free: det − 1 is not divisible by any prime p in the factorial ring ℤ[x_ij], so p·h ∈ (det − 1) forces h ∈ (det − 1). Reducing mod p, f̄ ≠ 0 is an SL_n(F̄_p)³-invariant of the same degree. Fact 0.1 gives the character. Choose d ∈ D_n(ℂ) prime to q − 1: since gcd D_n = 1, the semigroup contains all large integers, including primes not dividing q − 1. ∎

## 4. What invariants see of the charge

**Theorem 3 (visible charge).** Let T ∈ V(F_q) have a closed S-orbit over k = F̄_q, and let T′ = gT with g ∈ G(F_q). The ratios {f(T′)/f(T) : f ∈ R homogeneous, f(T) ≠ 0} determine π(g) modulo Π(T) ∩ F_q^×, and nothing more.

*Proof.* By Fact 0.1 the ratios are π(g)^d for d ∈ D(T). These determine π(g)^{e_T} and nothing finer. The map x ↦ x^{p^a} is a bijection of F_q^×, so this is the same as π(g)^{e′_T}, i.e. π(g) modulo μ_{e′_T}(k) ∩ F_q^×. By Lemma 1, μ_{e′_T}(k) = Π(T). ∎

The geometric part of the special-linear charge is π(g) modulo π(Aut_{F_q}T) ⊆ Π(T) ∩ F_q^×. So the invariant-invisible part of the geometric charge is exactly the finite group (Π(T) ∩ F_q^×)/π(Aut_{F_q}T). It is trivial when the geometric stabiliser is Z.

**Theorem 4 (generic tensors over F_q).** Let n ≥ 6 and fix p. There is a nonempty open U ⊆ V, defined over F_p, such that for every q = p^a and every T ∈ U(F_q):
(i) Stab_{G(F̄_p)}(T) = Z;
(ii) some invariant f with F_p coefficients has f(T) ≠ 0 and weight d prime to q − 1;
(iii) if gcd(n, q − 1) = 1, then for every T′: TI_SL(T, T′) ⟺ TI(T, T′) ∧ f(T′) = f(T).
The complement of U has at most δ_n·q^{n³−1} points over F_q, with δ_n depending only on n (ineffective).

*Proof.* Proposition 3 and Lemma 1′ over k = F̄_p give a nonempty open U₁ with Stab = Z and e′_T = 1. Everything is defined over a finite field, so intersecting the finitely many Frobenius conjugates gives a nonempty open U defined over F_p.

(ii) The weights of generators nonvanishing at T have gcd a power of p. Products of such generators are nonvanishing at T, and their weights fill all large multiples of p^b, among them p^b·ℓ for primes ℓ ∤ q − 1. These weights are prime to q − 1.

(iii) TI gives T′ = gT, and f(T′) = π(g)^d f(T) with d invertible mod q − 1, so f(T′) = f(T) ⟺ π(g) = 1. Aut_{F_q}(T) = Z(F_q) has determinant image {(aⁿ, bⁿ, cⁿ) : abc = 1}. When gcd(n, q − 1) = 1 this image is {xyz = 1}, so some transporter in g·Aut(T) has all three determinants equal to 1 iff π(g) = 1.

Point count: the complement lies in a hypersurface of some degree δ_n, and Schwartz–Zippel bounds its F_q-points. ∎

**Corollary 5 (ℂ).** For n ≥ 6 and T in a dense open subset of V(ℂ), there are invariants f₁, f₂ of coprime weights with f_i(T) ≠ 0. For these T, TI_SL(T, T′) ⟺ TI(T, T′) ∧ f₁(T′) = f₁(T) ∧ f₂(T′) = f₂(T). (Over ℂ the Kummer part is trivial, and π(g)^{d₁} = π(g)^{d₂} = 1 forces π(g) = 1.)

## 5. Remarks on scope

- Before Theorem 2, the only invariants with a nontrivial F_q-character in odd characteristic were the Chevalley–Warning family f_{p,s}, of weight p^s − 1. That weight is always even, so never prime to q − 1 for odd q. Coprime weights were known only computationally, for n ≤ 9.
- Theorems 2–4 remove the algebraic obstruction to the conditional reduction (Theorem 7 of RigidChargeSplittingAndKummerConservation) for all n ≥ 3, and for n ≥ 6 on generic inputs. They say nothing about evaluating such f in polynomial time. Under the pseudorandom-action assumption, no oracle-free polynomial-time evaluation exists (Theorem 7 of GeometricChargeInvariantsOfThreeTensors). With a TI oracle, the remaining question (iii) is exactly the promise problem: decide f(T′) = f(T) given T′ ∈ GL·T.
- When gcd(n, q − 1) > 1, Theorem 3 still decides the geometric part; the Kummer part is untouched (Kummer conservation).
