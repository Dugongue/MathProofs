# Proofs

G is a group with finite symmetric generating set S, |·| the word length, B_N the ball of radius N. For a finite D ⊆ G with 1 ∈ D, Γ_D = (D; M_D, {c} for c ∈ D) with M_D = {(x, y, z) ∈ D³ : xy = z}. A polymorphism of Γ_D is a map F: D^n → D such that F(c, …, c) = c for all c (it preserves the singletons) and, whenever (x_k, y_k, z_k) ∈ M_D for k = 1, …, n, also (F(x), F(y), F(z)) ∈ M_D, i.e. F(x)F(y) = F(z). For g ∈ D and 1 ≤ i ≤ n write e_i(g) for the tuple with g in position i and 1 elsewhere.

**Fact (Bulatov–Jeavons–Krokhin, SIAM J. Comput. 34 (2005); in the form used by Larose–Zádori, IJAC 16 (2006), Theorem 2.4).** If a finite relational structure containing all singletons has no Taylor polymorphism, its CSP is NP-complete. A Taylor operation is an n-ary t satisfying, for every i ≤ n, some identity t(u_1, …, u_n) ≈ t(v_1, …, v_n) with all u_j, v_j ∈ {x, y}, u_i = x and v_i = y.

**Reduction to bounded equations.** An instance of CSP(Γ_{B_N}) is a set of atoms M(x, y, z) and x = c; mapping them to equations xy = z and x = c gives an instance of bounded equation solving with radius N with the same solutions. So NP-hardness of CSP(Γ_{B_N}) for one N gives NP-hardness of bounded equation solving restricted to that radius. If the word problem is in P, a solution (words of length ≤ N for the variables) is checked in polynomial time, so the problem is in NP.

## 1. Commuting factorisation (Theorem W1)

Let F be an n-ary polymorphism of Γ_D, where 1 ∈ D and D generates G. Put φ_i(g) = F(e_i(g)) for g ∈ D.

(a) *Factorisation.* For g_1, …, g_n ∈ D, the tuples x = e_1(g_1), y = (1, g_2, …, g_n), z = (g_1, …, g_n) lie in D^n and satisfy x_k y_k = z_k in every coordinate, so F(z) = φ_1(g_1)·F(1, g_2, …, g_n). Repeating, F(g_1, …, g_n) = φ_1(g_1)φ_2(g_2)⋯φ_n(g_n). (Every intermediate tuple (1, …, 1, g_k, …, g_n) lies in D^n because 1 ∈ D; no smallness of the g_i is needed.)

(b) *Commutation.* For i ≠ j and g, h ∈ D, the tuple t with g in position i and h in position j equals e_i(g)·e_j(h) and e_j(h)·e_i(g) coordinatewise, all within D. Hence φ_i(g)φ_j(h) = F(t) = φ_j(h)φ_i(g).

(c) *Diagonal.* F(g, …, g) = g gives φ_1(g)⋯φ_n(g) = g for g ∈ D, and F(1, …, 1) = 1 gives φ_i(1) = 1.

Let H_i = ⟨φ_i(D)⟩. By (b) the H_i commute pairwise, so H_1⋯H_n is a subgroup; by (c) it contains D, hence equals G. Each H_i is normal (it is normalised by itself and centralised by the others). If h ∈ H_i ∩ ∏_{j≠i} H_j then h commutes with H_i (as an element of ∏_{j≠i} H_j) and with every H_j (as an element of H_i), so h ∈ Z(G). Passing to Ḡ = G/Z(G) and the images H̄_i: they commute, generate Ḡ, and H̄_i ∩ ∏_{j≠i} H̄_j = 1. (If h̄ lies in both, choose h ∈ H_i and h' ∈ ∏_{j≠i} H_j with h' = hz, z central; then h = h'z⁻¹ commutes with H_i and with every H_j, so h is central and h̄ = 1.) Hence Ḡ = H̄_1 × ⋯ × H̄_n internally. Let p_i: Ḡ → H̄_i be the projections. Since ḡ = ∏_j φ̄_j(g) with φ̄_j(g) ∈ H̄_j, we have φ̄_i(g) = p_i(ḡ), and therefore

  F(g_1, …, g_n) Z(G) = p_1(ḡ_1) p_2(ḡ_2) ⋯ p_n(ḡ_n).  ∎

## 2. Nonabelian groups (Theorem W2)

Let G be nonabelian, D ∋ 1 a finite generating subset, and suppose t is an n-ary Taylor polymorphism of Γ_D. Take its factorisation from §1. Fix i and the Taylor identity t(u) ≈ t(v) with u_i = x, v_i = y. Evaluate at arbitrary x, y ∈ D and reduce modulo Z(G): ∏_j p_j(ū_j) = ∏_j p_j(v̄_j) in the direct product, so comparing H̄_i-components, p_i(x̄) = p_i(ȳ). Taking y = 1 gives p_i(x̄) = 1 for every x ∈ D; as D generates G, p_i is trivial and H̄_i = 1. This holds for every i, so Ḡ = ∏ H̄_i = 1, i.e. G = Z(G) is abelian, a contradiction. Hence Γ_D has no Taylor polymorphism and CSP(Γ_D) is NP-complete by the Fact. With D = B_N, N ≥ 1, this is bounded equation solving at radius N. ∎

Remark. With D = G finite this is the Goldmann–Russell theorem (systems of equations over a finite nonabelian group are NP-complete), reproved through polymorphisms; Larose–Zádori Cor. 3.15 gives another polymorphism proof via congruence modularity.

## 3. Groups with infinite abelianisation (Theorem W3)

Assume Hom(G, Z) ≠ 0 (true for every infinite abelian finitely generated group). V = Hom(G, R) ≅ R^r, r ≥ 1, contains the lattice Λ = Hom(G, Z). Define ‖χ‖ = max_{s∈S} |χ(s)|, a norm on V (S generates). Its unit ball P = {χ : |χ(s)| ≤ 1 for all s} is a polytope defined by rational inequalities, so it has a vertex χ₀ with rational coordinates; every vertex of a polytope is exposed, so there is a linear functional ϕ on V with ϕ(χ) ≤ ‖χ‖ for all χ, equality exactly on the ray R_{≥0}χ₀. Let π be the primitive vector of Λ on that ray, L = ‖π‖ ≥ 1.

**Choice of N₀.** Let R = ker(Z^S → G^{ab}) (with s⁻¹ identified with −s). R is a finitely generated abelian group, so finitely many relators r_1, …, r_k of G (words equal to 1) have abelianisations generating R. Put N₀ = max(1, |r_1|, …, |r_k|) (word lengths of the relator words).

**Lemma 3.1.** Let N ≥ N₀ and let χ: B_N → Z satisfy χ(xy) = χ(x) + χ(y) whenever x, y, xy ∈ B_N. Then χ is the restriction of an element of Λ.

*Proof.* Put a(s) = χ(s). For any word w = s_1⋯s_m with m ≤ N representing g, all prefixes represent elements of B_N, so induction gives χ(g) = a(s_1) + ⋯ + a(s_m). Applied to s s⁻¹ (length 2 ≤ N, value 1, and χ(1) = 0 from 1·1 = 1) it gives a(s⁻¹) = −a(s), so a defines a homomorphism Z^S → Z; applied to each r_j it gives a(r_j) = χ(1) = 0, so a vanishes on R and factors through G^{ab}, i.e. a ∈ Λ, and a agrees with χ on B_N. ∎

Now let N ≥ N₀ and F an n-ary polymorphism of Γ_{B_N}, with φ_i as in §1. Each φ_i is a partial endomorphism of B_N (apply F to e_i(x), e_i(y), e_i(xy)), so χ_i = π∘φ_i satisfies the hypothesis of Lemma 3.1; hence χ_i ∈ Λ.

- From §1(c), π(g) = Σ_i χ_i(g) for g ∈ B_N, so π = Σ_i χ_i in Λ.
- Since |π(h)| ≤ L|h|, every value of F has |π(F(g_1, …, g_n))| ≤ LN. For each i choose s_i ∈ S with χ_i(s_i) = ‖χ_i‖ (possible as S is symmetric) and put g_i = s_i^N ∈ B_N. Then π(F(g_1, …, g_n)) = Σ_i χ_i(s_i^N) = N Σ_i ‖χ_i‖ (Lemma 3.1, with the word s_i^N of length N). Hence Σ_i ‖χ_i‖ ≤ L = ‖π‖.
- Then ‖π‖ = ϕ(π) = Σ_i ϕ(χ_i) ≤ Σ_i ‖χ_i‖ ≤ ‖π‖, so ϕ(χ_i) = ‖χ_i‖ for each i, and every χ_i lies on the ray R_{≥0}π: χ_i = c_i π with c_i ≥ 0 and Σ c_i = 1. As χ_i ∈ Λ and π is primitive, c_i ∈ Z. So exactly one c_{i₀} = 1 and all other χ_i = 0.

Therefore π(F(g_1, …, g_n)) = π(g_{i₀}) for all tuples in B_N^n. If F were Taylor, the identity for coordinate i₀ evaluated at x, y gives π(x) = π(y) for all x, y ∈ B_N, false since π(s) ≠ 0 for some s ∈ S. So Γ_{B_N} has no Taylor polymorphism, and CSP(Γ_{B_N}) is NP-complete. ∎

Remark (other convex devices). The same argument works for boxes D = [−N, N]^r in Z^r with respect to a basis: partial characters on a box are linear by the prefix argument along coordinate paths, the relevant norm is the ℓ¹ norm on characters, and π can be a coordinate functional. This recovers the box case of f909488.

## 4. Theorem W4

Every infinite finitely generated group is either nonabelian (W2, any N ≥ 1) or infinite abelian (W3, N ≥ N₀). In both cases some fixed radius already gives an NP-complete finite CSP that is a restriction of bounded equation solving, so the latter is NP-hard; it lies in NP when the word problem is in P (codes: words of length ≤ N; the device is polynomially coded exactly when the word problem restricted to B_N is polynomial). ∎

## 5. Examples

- Z with S = {±1}: N₀ = 1. At N = 1, x + x' = 1 forces {x, x'} = {0, 1}, and u = x + y, u + w = 1 express "exactly one of x, y, w is 1" (u ∈ B_1 forbids x = y = 1): one-in-three SAT, matching W3.
- Z with S = {±2, ±3}: the dual norm of π = id is 3, the vertex argument still applies; balls are intervals with holes near 0, and no box structure is needed.
- Z² with king-move generators (balls are ℓ^∞ squares): the binary operation F((a, b), (c, d)) = (a, d) is a polymorphism that is not a projection, as W1 allows (G = Z² = H_1 × H_2), but π = first coordinate is on a vertex ray of the dual ℓ¹ ball and W3 rules out Taylor polymorphisms.
- Grigorchuk group, any infinite Burnside group, Thompson's groups, Z ≀ Z, SL_n(Z): nonabelian, NP-complete at radius 1 for every generating set.
