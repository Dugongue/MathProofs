# Four-dimensional extension into a fixed simply connected target: P, NP-complete, or undecidable

**Status.** Written proof, independently re-derived once, not peer reviewed.

**Relation to this repository.** The same trichotomy, for every (k−1)-connected target and source dimension 2k, is already proved in [ManinExtensionComplexity/FirstUnstableTrichotomy.md](../ManinExtensionComplexity/FirstUnstableTrichotomy.md), by a different route (James construction for P, Boolean equations in the adjoint ring for NP-hardness, a finite congruence theorem for NP membership). The case k = 2 below is a second, independent proof. What it adds: an explicit cochain formula for the first k-invariant with torsion in π₂ (§3), a direct certificate argument for NP membership, a CSP/Siggers proof of hardness for general Y, an elementary MQ(F₂) reduction for π₂ = Z, and the explicit family S² ∪_{mη} e⁴.

**Duplicates (not new).** Three general statements obtained alongside this file are earlier repository results and are not claimed here:
- **C_k** (the same trichotomy in source dimension 2k) and its S^k corollaries (odd k ∉ {1,3,7} NP-complete; S³, S⁷ in P): [ManinExtensionComplexity/FirstUnstableTrichotomy.md](../ManinExtensionComplexity/FirstUnstableTrichotomy.md) is the original, for all k; for S³ and S⁷ in every dimension see also [ManinExtensionReach/ExceptionalSpheresAllDimensions.md](../ManinExtensionReach/ExceptionalSpheresAllDimensions.md).
- **NP-M** (a target that is a rational H-space through degree d gives extension in NP at dimension d + 1): [ManinExtensionProgram/FiniteCongruenceModel.md](../ManinExtensionProgram/FiniteCongruenceModel.md) and [ManinExtensionProgram/README.md §1](../ManinExtensionProgram/README.md).
- **Gap corollary** (each fixed-target, fixed-dimension slice is either in NP or c.e.-complete): the same two files.

## Statement

Let Y be a fixed simply connected finite simplicial complex. Put G = π₂Y and π = π₃Y, Q(x) = x∘η (a quadratic map G → π), and β(x,y) = [x,y] (the Whitehead product, symmetric bilinear in degrees (2,2)). Define

  J := ⟨Q(G)⟩ ⊆ π,  W := ⟨[x,y] : x,y ∈ G⟩ ⊆ π.

Since [x,y] = ±(Q(x+y) − Q(x) − Q(y)) and 2Q(x) = ±[x,x], we have 2J ⊆ W ⊆ J. So J is finite iff W is finite.

**Theorem C.** Input: finite simplicial complexes A ⊆ X with dim X ≤ 4 and a simplicial map f: A → Y. Deciding whether f extends to X → Y is
- (i) c.e.-complete if W is infinite;
- (ii) NP-complete if W is finite and nonzero;
- (iii) in P if W = 0.

Case (i) is the threshold-four case of the sharp threshold in [TopThirtyExtensions/Manin.md, Theorem 2](../TopThirtyExtensions/Manin.md): W ⊗ Q = J ⊗ Q is nonzero exactly when Sym²H²(Y;Q) → H⁴(Y;Q) is non-injective, i.e. when the first rational relation is in degree 4.

**Examples.** Y_m = S² ∪_{mη} e⁴ has π₃ = Z/m (Whitehead's exact sequence: H₄ = Z maps to Γ(Z) = Z by Hopf invariant m). Here Q(aι) = a²q and [aι,bι] = ±2ab·q, with q the generator.
- m = 0 (Y = S²): undecidable.
- m ∈ {1,2}: in P. For m = 2 the obstruction is Sq²(α mod 2), which is additive.
- m ≥ 3: NP-complete. In particular S² ∪_{4η} e⁴ is NP-complete while S² ∪_{2η} e⁴ is in P.

Y_3 is a rational H-space through degree 4 (Y_3 ≃_Q CP², minimal model Λ(x₂,y₅), dy = x³), so the NP-complete case lies strictly inside the range where Manin's Theorem A applies. S² × S² is case (i): [ι₁,ι₂] = 0 there, but [ι_i,ι_i] = ±2η_i has infinite order.

## 1. Hardness when π₂Y = Z

Let q = Q(ι) and m = ord q with 3 ≤ m < ∞. Take A = S²₀ with f the generator, and

  X = S²₀ ∨ ⋁_{v=1}^n S²_v ∪ (4-cells),

each 4-cell attached by φ = n₀η₀ + Σ_v n_vη_v + Σ_{u<v} m_uv[ι_u,ι_v] + Σ_v m_0v[ι₀,ι_v] (Hilton basis of π₃ of the wedge). A map on the 2-skeleton rel A is a vector of degrees a_v ∈ Z with a₀ = 1. There are no 3-cells, so f extends iff g∘φ = 0 for every 4-cell. By naturality (aι)∘η = a²q and [aι,bι] = ±2ab·q, so each 4-cell imposes

  n₀ + Σ n_v a_v² ± 2Σ m_uv a_u a_v ± 2Σ m_0v a_v ≡ 0 (mod m).

The sign is absorbed into the free integers m_uv.

- **m = 2^e, e ≥ 2.** Multiply all coefficients by 2^{e−2}; the constraint now reads mod 4 and depends only on x = a mod 2. With n_v = 2ℓ_v, n₀ = 2c and a² ≡ a (mod 2) it becomes c + Σ(ℓ_v + m_0v)x_v + Σ m_uv x_u x_v ≡ 0 (mod 2): an arbitrary quadratic polynomial over F₂. MQ(F₂) is NP-complete (3-SAT: per clause, an auxiliary y with y = (1+l₁)(1+l₂) and y(1+l₃) = 0). The sign convention for [ι₂,ι₂] = ±2η is irrelevant, since −2 ≡ 2 (mod 4).
- **An odd prime p divides m.** Multiply by m/p. Since 2 is invertible mod p, the constraints are arbitrary quadratics over F_p in a mod p, and MQ(F_p) is NP-complete.
- **Size.** Each attaching map is a sum of O(n²) basic maps with bounded coefficients; generalized mapping cylinders (Čadek–Krčál–Matoušek–Vokřínek–Wagner, arXiv:1302.2370, Lemma 6.8) triangulate X in polynomial size. ∎

For m = 2 the constraint is Σ n_v a_v + n₀ ≡ 0 (mod 2), which is linear.

## 2. Hardness for every Y with 0 ≠ W finite

Let L = {l ∈ G : Q(l) = 0 and β(l,G) = 0}. With N = exp J we have N·G ⊆ L, since Q(Nz) = N²Q(z) = 0 and β(Nz,·) = Nβ(z,·) = 0. So Ḡ := G/L is finite, and Q, β are L-invariant (Q(z+l) = Q(z) + Q(l) + β(z,l) = Q(z)).

**Constraint language Γ on Ḡ:** R₊ = {(a,b,c) : a+b = c}, all singletons {c}, and R_β = {(a,b) : β(a,b) = 0}.

**Realisation.** Variables are spheres S²_v. A contains one sphere S²_g for each element of a fixed set of representatives of Ḡ (fixed size, since Y is fixed), including generators g_i of G.
- L-membership of an auxiliary sphere l: a 4-cell attached by η_l (Q(l) = 0) and 4-cells attached by [ι_l, ι_{g_i}].
- R₊(z₁,z₂,z₃): an auxiliary l ∈ L and a 3-cell attached by a map S² → ⋁S² of degrees (1,1,−1,−1) on (z₁,z₂,z₃,l).
- {c}(z): an auxiliary l ∈ L and a 3-cell z − l − ι_c.
- R_β(z₁,z₂): a 4-cell attached by [ι₁,ι₂].

Every 3- and 4-cell is attached to the 2-skeleton, a wedge of 2-spheres, so obstructions do not interact: 3-cells impose exact linear relations in G, and 4-cell values depend only on the map on the 2-skeleton. Hence f extends iff the CSP(Γ) instance is solvable over Ḡ (lift a solution and put l := z₁ + z₂ − z₃ ∈ L, similarly for constants). The construction is polynomial (Lemma 6.8 of arXiv:1302.2370).

**No Siggers polymorphism.** Let s: Ḡ⁴ → Ḡ preserve R₊ and the singletons. Then s = Σφ_i(x_i) with φ_i ∈ End(Ḡ) and Σφ_i = id. If s preserves R_β, applying it to (a·e_k, b·e_l) with k ≠ l (each coordinate pair is in R_β) gives β(φ_k a, φ_l b) = 0 for k ≠ l. The Siggers identity s(a,r,e,a) = s(r,a,r,e) gives φ₂ = φ₁ + φ₄ = φ₁ + φ₃ and φ₃ = φ₄. Then β(φ₃·,φ₃·) = β(φ₃·,φ₄·) = 0 and β(φ₁·,φ₁·) = β(φ₁·,φ₂·) − β(φ₁·,φ₃·) = 0. Since id = 2φ₁ + 3φ₃,

  β(a,b) = 4β(φ₁a,φ₁b) + 6β(φ₁a,φ₃b) + 6β(φ₃a,φ₁b) + 9β(φ₃a,φ₃b) = 0,

where the two middle terms vanish by the k ≠ l step (indices 1 ≠ 3). This contradicts W ≠ 0.

So Γ has no Siggers (equivalently no Taylor) polymorphism, and CSP(Γ) is NP-complete: Barto–Krokhin–Willard, *Polymorphisms, and how to use them* (Dagstuhl Follow-Ups 7, 2017), Corollary 42 (from Bulatov–Jeavons–Krokhin, SIAM J. Comput. 34, 2005) and Theorem 41 (Siggers, Algebra Universalis 64, 2010; Kearnes–Marković–McKenzie, Algebra Universalis 72, 2014). The domain Ḡ and the language are finite. ∎

## 3. NP membership for every 4-dimensional pair, W finite

**Postnikov model.** Y₃ = K(G,2) ×_κ E(π,3): simplices are pairs (z,c) with z ∈ Z²(Δⁿ;G), c ∈ C³(Δⁿ;π) and δc = κ(z). The class of κ is k₃ ∈ H⁴(K(G,2);π) = Hom(Γ(G),π) (since H₃(K(G,2)) = 0), the map Γ(G) → π induced by Q (Whitehead).

**Cochain formula for κ.** Write G = Z^r ⊕ ⊕_i Z/n_i with generators g_i and components z_i of z. Then

  κ(z) = Σ_i (Qg_i)_* 𝔓_i(z_i) + Σ_{i<j} [g_i,g_j]_* (z_i ∪ z_j),

where:
- free summand: 𝔓(u) = u ∪ u, with coefficients 1 ↦ Q(g);
- Z/n, n even: 𝔓(u) = ũ ∪ ũ ± ũ ∪₁ δũ ∈ Z⁴(−;Z/2n), the Pontryagin square, with the sign that makes it a cocycle for the chosen ∪₁ convention. Cocycle check: δ(ũ∪ũ) ∓ δ(ũ∪₁δũ) = 2δũ ∪ ũ ≡ 0 mod 2n. Lift independence: ũ ↦ ũ + nt changes it by multiples of 2n plus n²t∪t, and n² ≡ 0 mod 2n. Coefficients 1 ↦ Q(g) are well defined because ord Q(g) | 2n (Γ(Z/n) = Z/2n);
- Z/n, n odd: the same formula. It is ambiguous mod 2n by n·t∪t, which (Qg)_* kills, because nQ(g) = 0 (2nQ(g) = nβ(g,g) = β(ng,g) = 0 and n²Q(g) = Q(ng) = 0, so ord Q(g) divides gcd(2n,n²) = n);
- cross terms: the cup product into Z/n_i ⊗ Z/n_j = Z/(n_i,n_j); ord [g_i,g_j] divides (n_i,n_j); read Z/∞ as Z.

Correctness: Γ(A ⊕ B) = Γ(A) ⊕ Γ(B) ⊕ A ⊗ B (Künneth for H₄(K(A,2) × K(B,2)); the Tor terms vanish since H₁ = H₃ = 0). So a natural operation H²(−;G) → H⁴(−;π) is determined by its values on the cyclic summands and the cross terms, and the formula evaluates to Q(g_i) on γ(g_i) and to [g_i,g_j] on g_i ⊗ g_j. Sign conventions are harmless: o and −o have the same zero set. The formula is natural and costs O(1) per 4-simplex. (Ingredients: Pontryagin 1942 and Whitehead 1949.)

**Reduction to Y₃.** Fix once a simplicial map φ: Y → Y₃ that is the actual Postnikov section (computed once per Y by effective Postnikov towers; size O(1)). The choice matters: the cochain c_Y with δc_Y = κ(z_Y) must come from this section, since different choices differ by Z³(Y;π) and change relative obstructions. Y → Y₃ is 4-connected, so relative obstructions lie in H^{≥5}(X,A;·) = 0, and f extends iff φ∘f extends to X → Y₃. As Y₃ is Kan, this holds iff

  ∃ z ∈ Z²(X;G), z|_A = z_A, and c ∈ C³(X;π), c|_A = c_A, with δc = κ(z).  (★)

**Certificate.** Smith/Hermite normal forms (Kannan–Bachem; polynomial time and bit size) give a solution z₀ of the linear part, if any, and relative cocycles δ₁,…,δ_b generating H²(X,A;G). Coboundary changes are homotopies rel A. The relative obstruction o(z) ∈ H⁴(X,A;π) varies as

  o(z + δ) = o(z) + θ(δ) + β_*(z ∪ δ),

with θ the relative quadratic operation. Changing z by N·δ′ changes o by N²θ(δ′) + Nβ_*(z ∪ δ′), which lies in the image of H⁴(X,A;J) and is killed by N = exp J. So it suffices to consider z = z₀ + Σ ε_i δ_i with ε_i ∈ [0,N). The certificate is ε. Verification: evaluate κ(z) simplex by simplex, then solve δc = κ(z) − δĉ_A over the fixed f.g. abelian group π (HNF). ∎

## 4. Polynomial time when W = 0

If β ≡ 0, the cross term vanishes and o(z₀ + δ) = o(z₀) + Θ(δ), with Θ: H²(X,A;G) → H⁴(X,A;π) a homomorphism.
1. Solve the linear part for z₀; if impossible, answer no.
2. Compute θ_i := κ(z₀ + δ_i) − κ(z₀); each vanishes on A and represents Θ(δ_i).
3. Decide whether ∃ m ∈ Z^b and c ∈ C³(X,A;π) with κ(z₀) − δĉ_A − Σ m_i θ_i = δc: one linear Diophantine system, solved by HNF.

(★) is solvable iff o(z₀) ∈ Im Θ. All bit sizes stay polynomial (Kannan–Bachem), so the problem is in P for simplicial input into a fixed triangulation (or a fixed subdivision) of Y. ∎

## 5. Special cases recorded earlier in the same work

- **Graph 3-colouring gadget for Y_3.** For X_Γ = S²₀ ∨ ⋁_v S²_v ∪ ⋃_{uv∈E} e⁴_uv with φ_uv = (ι_u − ι_v)∘η − ι₀∘η, naturality gives g∘φ_uv = ((a_u − a_v)² − 1)·η_Y, so f extends iff a_u ≢ a_v (mod 3) on every edge. Write φ_uv in this convention-free form: expanding it as η_u + η_v − η₀ − [ι_u,ι_v] presupposes [ι₂,ι₂] = +2η; with the other sign the constraint becomes (a_u + a_v)² ≡ 1, which a_v ≡ 1 satisfies, and the reduction collapses.
- **Odd torsion in J.** If J is finite and J ⊗ Z[1/2] ≠ 0, the same gadget with f representing d₀ = 2^e x₁ (2^e killing the 2-part of J) reduces graph homomorphism to the Cayley graph Cay(G/L, {s : Q(s) = Q(d₀)}), which is loopless, undirected and has an odd closed walk of length ord Q(d₀); Hell–Nešetřil gives NP-hardness. This is subsumed by §2, since J ⊗ Z[1/2] ≠ 0 implies W ≠ 0.
- For S² ∪_{2^e η} e⁴ the single-edge gadget gives a bipartite Cayley graph, so it cannot show hardness. The multi-term attaching maps of §1 do.

## 6. Prior work

- Čadek–Krčál–Matoušek–Vokřínek–Wagner (arXiv:1302.2370, J. ACM 2014): extension is polynomial for dim X ≤ 2k − 1 into (k−1)-connected Y (for simply connected Y: dim X ≤ 3), and undecidable for Y = S² at dim 4. Their introduction announces NP-hardness of "|[X,Y]| > 1" for even k, with X and Y both part of the input, proved in Krčál's thesis.
- Krčál, PhD thesis (Charles University, 2013), Theorem 2.1.2: NP-hardness of deciding nontrivial X → Y with X and Y both input, via infinite-order Whitehead products; polynomial time for dim X ≤ 2d + 1. It has no fixed-target result, no finite-order products, no NP membership and no P result at dimension 2d + 2.
- Čadek–Krčál–Vokřínek (arXiv:1307.6444) and Vokřínek (arXiv:1401.3758) give decidability results only.
- Credit: Krčál and CKMVW for the Whitehead-product encoding of quadratic systems and the polynomial constructions; Whitehead and Pontryagin for k₃ and 𝔓; Bulatov–Jeavons–Krokhin, Siggers and Kearnes–Marković–McKenzie for CSP hardness.
- Within this repository the theorem itself first appears in [ManinExtensionComplexity](../ManinExtensionComplexity/FirstUnstableTrichotomy.md), which is the original; this file is a second proof. See the notes at the top.

## Open

- Dimension 5 inside Manin's decidable range: complexity when Y is a rational H-space through degree 5.
- Counting versions and enumeration of [X,Y]_f.
