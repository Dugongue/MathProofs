# Proofs

Notation as in UniformAdelicGaloisIndexOverFieldsOfBoundedDegree. E/K is non-CM with [K:ℚ] ≤ d, G = ρ_E(G_K), and G' is the closed commutator subgroup of G. S = {ℓ ≤ P(d)}.

## Lemma 1 (fixed points of a subgroup of bounded index)

Let Γ ⊆ SL₂(Ẑ) be closed of index J, and let T ⊆ (ℚ/ℤ)² be the subgroup fixed by Γ.

First, T is finite. Take a point x of exact order m, so x lies in (ℤ/m)². SL₂(ℤ/m) acts transitively on the vectors of exact order m (primitive vectors), and there are m²∏_{p|m}(1 − p^{−2}) ≥ (6/π²)m² of them. So [SL₂(Ẑ) : Stab(x)] ≥ (6/π²)m². If Γ fixes x then Γ ⊆ Stab(x), and therefore m² ≤ (π²/6)J. This bounds the order of every element of T, so T is finite.

Now T is a finite subgroup of (ℚ/ℤ)². Let m be its exponent. Then T ⊆ (ℤ/m)² and T contains a point of exact order m. Hence |T| ≤ m² ≤ (π²/6)J. ∎

## Theorem 1

Gal(K̄/K^{ab}) is the closed commutator subgroup of G_K. Since ρ_E is continuous and G_K is compact, ρ_E(Gal(K̄/K^{ab})) = G'. Hence E(K^{ab})_tors = E_tors^{G'}.

The proof of Theorem A in UniformAdelicGaloisIndexOverFieldsOfBoundedDegree shows G' = G'_S × ∏_{ℓ∉S} SL₂(ℤ_ℓ), with [SL₂(ℤ_S) : G'_S] ≤ (∏_{ℓ∈S} ℓ)^{12} I_S(d)^{6|S|} = J(d). The ingredients are 33 for the tail, Goursat with the Jordan–Hölder comparison, and Lemmas 2–3 of that package for G'_S. So [SL₂(Ẑ) : G'] ≤ J(d), and Lemma 1 gives #E(K^{ab})_tors ≤ (π²/6)J(d).

The subfields K(μ_∞) ⊆ K·ℚ^{ab} ⊆ K^{ab} inherit the bound. J(d) is computable exactly when I_S(d) is, i.e. given 20. ∎

## Theorem 2

Let x have exact order N. Then [K(x):K] = |G_N·x|, where G_N = G mod N ⊆ GL₂(ℤ/N). For any finite group Γ acting on a set and any subgroup G_N of Γ, |G_N·x| = |G_N|/|Stab_{G_N}(x)| ≥ |G_N|/|Stab_Γ(x)| = |Γ·x|/[Γ:G_N]. Take Γ = GL₂(ℤ/N). It acts transitively on the vectors of exact order N, whose number is ≥ (6/π²)N², and [Γ : G_N] ≤ [GL₂(Ẑ) : G] ≤ I(d). So [K(x):K] ≥ (6/π²)N²/I(d).

Likewise [K(E[N]):K] = |G_N| ≥ |GL₂(ℤ/N)|/I(d). ∎

## Corollary 3

If x of exact order N is rational over an extension L/K with [L:K] ≤ D, then [K(x):K] ≤ D, so N² ≤ (π²/6)D·I(d). The exponent of the finite group E(K^{ab})_tors is m with m² ≤ (π²/6)J(d), by the proof of Lemma 1. ∎

## Proposition 4 (unconditional)

(a) Let E have CM by an order in F with F ⊆ K. Then G_K acts on E_tors through a commutative group (the Cartan image ⊆ (O ⊗ Ẑ)^*), so K(E_tors) ⊆ K^{ab} and E(K^{ab})_tors = E_tors is infinite. Hence the non-CM hypothesis in Theorem 1 cannot be dropped.

(b) Serre curves over ℚ (index 2; they exist, e.g. by Daniels' and Jones' results, cited by name) have [ℚ(x):ℚ] ≥ (3/π²)N² for x of exact order N, by the argument of Theorem 2 with I = 2. So the exponent 2 is attained. Now let E have CM by the maximal order O of F, with F ⊆ K, and let p be a prime split in F. Then G_K acts on E[p] ≅ O/p ≅ F_p × F_p through (O/p)^* = F_p^* × F_p^*, acting diagonally. The orbit of x = (1, 0) lies in F_p^* × {0}, so [K(x):K] ≤ p − 1. CM curves thus have degree exponent 1 along split primes, and Theorem 2 needs the non-CM hypothesis.

(c) Statement 32 bounds #A(L)_tors in terms of dim A and [L:ℚ]. A point of E(K^{ab})_tors is defined over a finite abelian extension L/K, but [L:ℚ] is unbounded as the point varies: in Theorem 2, [K(x):K] grows like N². Any bound of the form #E(L)_tors ≤ f([L:ℚ]) therefore gives no uniform bound over K^{ab}. Conversely, Theorem 2 implies a bound of the shape of 32 for non-CM elliptic curves: N ≤ ((π²/6)I(d)[L:K])^{1/2}. ∎
