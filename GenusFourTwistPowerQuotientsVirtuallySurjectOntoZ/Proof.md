# Proof: genus-four twist-power quotients and non-rigid finite-image representations

Status: written proof, not independently audited.

## Notation and named inputs

G = Mod(Σ₄), the mapping class group of the closed oriented genus-four surface. For k ≥ 1 let D_k ⊴ G be the normal closure of the k-th powers of **all** Dehn twists about simple closed curves, and Γ₄(k) = G / D_k (Funar's notation, Γ_g(p) = Γ_g / Γ_g[p]). Let D_k^ns ⊆ D_k be the normal closure of k-th powers of nonseparating twists.

**Named input (W. Yang, Hexagon 2612.00945: Theorem A, Lemma 2.1, Proposition 4.2 with (4.2), Proposition 5.2, Corollary 1.1(5)).** There is a homomorphism (R, b): G → Aff(V), V = ℚ(ζ₃)^81, with the following properties:

- R has finite image, and N = ker R is normal of index 3⁹·|Sp₈(F₃)|;
- b|_N : N → V is a homomorphism whose image is free abelian of rank 162;
- (R, b)(t) = (D₁, 0) has order 3 for a nonseparating twist t, so D₃^ns ⊆ ker(R, b);
- R(f) ρ₄(x) R(f)⁻¹ = ρ₄(f·x) for all f, where ρ₄ is the Heisenberg representation of the free group F₈ through the group H₄. This is identity (4.2) of Yang's paper, after descent.
- Scalars of determinant one in R(G) lie in μ₃.

**Classical inputs.**

- (Ch) Chain relations. If c₁, …, c_{2h} is a chain of curves, consecutive ones meeting once and all others disjoint, and d is the boundary of a regular neighbourhood, then (T_{c₁} ⋯ T_{c_{2h}})^{4h+2} = T_d (Farb–Margalit, *Primer*, Prop. 4.12).
- (Cox) Coxeter: B_n / ⟨⟨σ₁^k⟩⟩ is finite when 1/n + 1/k > 1/2. In particular it is finite for (n, k) = (3, 3) and (5, 3).
- (J) Johnson: τ(T_c) = 0 for separating c.
- Property (T) passes to quotients and finite-index subgroups and forces finite abelianization.

## Lemma 1. (R, b) kills the cube of every Dehn twist. Hence D₃ ⊆ ker(R, b) ⊆ N.

*Proof.* Nonseparating twists are covered by the named input. Let c be separating in Σ₄. One side of c has genus h ∈ {1, 2}, since the two sides have genera summing to 4. Choose a chain c₁, …, c_{2h} of nonseparating curves on that side with T_c = (T_{c₁} ⋯ T_{c_{2h}})^{4h+2}, by (Ch).

The subgroup ⟨T_{c₁}, …, T_{c_{2h}}⟩ is a quotient of the braid group B_{2h+1}, by the braid and commuting relations. Its image under (R, b) is a quotient of B_{2h+1} / ⟨⟨σ₁³⟩⟩, because all σ_i are conjugate and each T_{c_i}³ maps to 1. That group is finite by (Cox) with n = 3 or 5. So (R, b)(T_c) has finite order.

By (J) and the commutator formula in Yang's §5, f = T_c acts trivially on the Heisenberg quotient: ρ₄(f·x) = ρ₄(x). So R(T_c) commutes with the absolutely irreducible group H₄ and is a scalar of determinant one, hence in μ₃, and R(T_c³) = I. Then (R, b)(T_c³) = (I, v) is a translation of finite order in a characteristic-zero vector space, so v = 0. ∎

## Theorem 1 (all multiples of three)

For every k divisible by 3, Γ₄(k) = G / D_k has the finite-index normal subgroup N / D_k, which surjects onto ℤ^162. Hence Γ₄(k) is infinite, does not have Kazhdan's property (T), and has finite-index subgroups with infinite abelianization. The same holds for G / D_k^ns.

*Proof.* Let k = 3m. Each generator T^{3m} = (T³)^m lies in D₃, so D_k^ns ⊆ D_k ⊆ D₃ ⊆ ker(R, b) by Lemma 1. Thus (R, b) factors through G / D_k. On N / D_k, of index |R(G)|, b induces a surjection onto b(N) ≅ ℤ^162. ∎

**What is new.** Yang states k = 3 for nonseparating cubes. Lemma 1 extends this to all twists. For k = 12, infiniteness of Γ₄(12) lies outside Funar's theorem (infinite for g ≥ 3, k ∉ {1, 2, 3, 4, 6, 8, 12}; Pacific J. Math. 188, 1999) and outside Funar–Kohno (free subgroups for k ∉ {3, 4, 8, 12, 16, 24}). For k = 6 infiniteness was known, but virtual surjection onto ℤ was not. For every k ≡ 0 mod 3, the virtual surjection onto ℤ^162 and the failure of (T) for Γ₄(k) are new.

**Status in genus four.** Γ₄(k) is infinite for all k ∉ {1, 2, 4, 8}. Γ₄(1) is trivial. Γ₄(2) is finite (S. P. Humphries, *Normal closures of powers of Dehn twists in mapping class groups*, Glasgow Math. J. 34, 1992). The cases k = 4 and k = 8 remain open.

## Theorem 2 (a finite-image representation that is not locally rigid)

Let ρ₀ = R ⊕ 1 : G → GL₈₂(ℚ(ζ₃)), a representation with finite image. Then ρ₀ is not locally rigid. Moreover H¹(G; V_R) ≠ 0 and H¹(G; ad ρ₀) ≠ 0.

*Proof.* Let ρ_s(g) be the block matrix [[R(g), s·b(g)], [0, 1]]. The cocycle identity for b makes each ρ_s a homomorphism. For s ≠ 0 the image contains the translations s·b(N) ≅ ℤ^162, so it is infinite, and ρ_s is not conjugate to ρ₀. As s → 0, ρ_s → ρ₀ on generators. So the conjugation orbit of ρ₀ is not open in the representation variety.

If [b] = 0 in H¹(G; V_R), then b(g) = (R(g) − 1)w for some w, so b|_N = 0, which is false. Finally, V_R ≅ V ⊗ 1* is a direct summand of ad ρ₀ = End(V ⊕ 1). ∎

**Context.** L. Funar (arXiv:2009.05961, Remark 3.2) proposes proving local rigidity of finite-image SU(2)/SO(3) quantum representations for g ≥ 3 by showing H¹(ker ρ_p; gl_n) = 0. Ivanov's conjecture would have made every finite-image representation of Mod(Σ_g) infinitesimally rigid. Theorem 2 shows this fails for g = 4, so local rigidity of finite-image quantum representations of Mod(Σ₄) must depend on their specific kernels. The mechanism linking virtual b₁ to non-rigidity is standard; what is added here is only that Yang's example feeds it.

## Theorem 3 (unipotent-free with infinite, virtually abelian image)

The representation ρ₁ is unipotent-free in Funar's sense (Definition 1.1 of arXiv:2009.05961): every Dehn twist maps to an element of finite order dividing 3, hence to a diagonalizable element. Its image is infinite and virtually ℤ^162.

*Proof.* Lemma 1 gives ρ₁(T_c)³ = 1 for every c. The translations b(N) have finite index R(G) in the image. ∎

So the infinite unipotent-free images allowed by Funar's Propositions 1.1 and 1.3 already occur for g = 4 through the quotient Γ₄(3), with virtually abelian image. Funar's Proposition 1.3 also forces the Torelli image to have finite index in ρ₁(G). This is consistent with Yang's Remark 7.1: point pushes in Torelli carry nonzero translations.
