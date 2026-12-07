# Entire sections of twisted tori over C(z): proofs

**Status: written proof, not independently audited.**

## 0. Setting

- O = O(C) is the ring of entire functions and M its fraction field (meromorphic functions on C).
- K = C(z).
- T is an algebraic torus over K of rank n, of any kind: split, a norm-one torus R¹_{L/K}G_m of a non-split extension, or a product of such.
- L̂/K is a finite Galois extension splitting T, with group Γ.
- Ŷ is the normalisation of A¹_z in L̂, an irreducible smooth affine curve with a finite map π: Ŷ → A¹. Γ acts on Ŷ by deck transformations over A¹.
- X^*(T) is the character module, a Γ-lattice of rank n.

Fix an integral model of T over the complement U = C ∖ B of a finite set B: a closed embedding T_U ⊂ A^N_U that is a smooth group scheme over U. An *entire section* is a point s ∈ T(M) whose coordinates are entire. A system of polynomial equations over C[z] in unknowns lying on a K-torus (with any polynomial coupling) defines a closed K-subvariety V ⊂ T. Its entire solutions are the entire sections of T lying on V.

The classical results this extends are:
- Borel (1897) and Green (1975): the Zariski closure of an entire curve in (C^*)^n is a translate of a subtorus.
- The folder `ExponentialsAndTorusFibresOverEntireFunctions` (Theorem 2 there): the Zariski closure over K of a tuple of units of O is a monomial coset. This is the split case.
- `PellEquationsOverEntireFunctions`: the rank-one twisted case.

The question is the twisted case of every rank.

**Cited input (B̂): Borel's theorem on a finite ramified covering of C.** Let Y be a smooth irreducible affine curve over C with a finite map to A¹, and F = C(Y). Let u₁, …, u_p be nowhere-vanishing holomorphic functions on Y with u_i/u_j ∉ F for i ≠ j, and A_j ∈ F with Σ A_j u_j ≡ 0. Then all A_j = 0.

This is Borel's theorem in its small-function form, for holomorphic curves from a finite ramified covering of C. It follows from Cartan's second main theorem on such coverings: J. Noguchi, *Meromorphic mappings of a covering space over C^m into a projective variety and defect relations*, Hiroshima Math. J. 6 (1976); also J. Noguchi and J. Winkelmann, *Nevanlinna Theory in Several Complex Variables and Diophantine Approximation* (2014). Two facts make it apply here:
- elements of F have characteristic O(log r);
- a holomorphic unit on Y that is not in F has an essential singularity at a puncture, so its characteristic grows faster than any multiple of log r.

Cited, not reproved.

**Fact (A).** A meromorphic function on Y that is algebraic over F lies in F. It is single-valued and of moderate growth at the punctures, hence meromorphic on the compactification.

## 1. The coset theorem

**Theorem 1 (closure is a K-coset).** Let s ∈ T(M) be holomorphic over U, i.e. a U-point of the model; entire sections are examples. Then there are a K-subtorus T′ ⊂ T and t ∈ T(K) such that the Zariski closure of s over K is t·T′.

*Proof.*

1. *Units on Ŷ.* Choose a Z-basis χ₁, …, χ_n of X^*(T). Enlarge B so that it contains the branch points of π and T_U is a torus over U split by the étale cover π^{−1}(U) → U. Then each χ_i is a regular invertible function on T_U ×_U π^{−1}(U). So u_i := χ_i(s) is a nowhere-vanishing holomorphic function on Y := π^{−1}(U), a smooth affine curve with F = C(Y) = L̂. For γ ∈ Γ, (γ^*)u^m = u^{γm}, because s is fixed by Γ (its coordinates are functions on C).

2. *The lattice of algebraic monomials.* Put Λ := {m ∈ X^*(T) : u^m ∈ F^*}. It is a Γ-stable subgroup. It is saturated: if km ∈ Λ, then u^m is algebraic over F, so u^m ∈ F by (A).

3. *Closure over L̂.* Let W_u := {τ ∈ T_{L̂} : τ^m = u^m for all m ∈ Λ}. Since Λ is saturated, this is a coset of the connected subtorus H with X^*(T/H) = Λ. We claim W_u is the Zariski closure of s over L̂.

   It contains s. Conversely, let P = Σ_m c_m τ^m ∈ L̂[X^*] vanish at s. Group the exponents of P into classes modulo Λ, and pick a representative m₀ in each class. For m in the class of m₀, u^m = κ_m·u^{m₀} with κ_m := u^{m−m₀} ∈ F^*. Then

   0 = P(s) = Σ_{classes} (Σ_{m ∼ m₀} c_m κ_m) u^{m₀}.

   The u^{m₀} for distinct classes have ratios outside F. So by (B̂) each inner sum vanishes. Each inner sum is the value of P restricted to the class of m₀ on all of W_u, since τ^m = κ_m τ^{m₀} on W_u. So P vanishes on W_u.

4. *Descent.* Γ acts semilinearly on T(M_Ŷ) and fixes s, so it maps W_u to the closure of γ(s) = s. Hence W_u is Γ-stable and descends to a closed K-subvariety W with W_{L̂} = W_u. W is the closure of s over K: any K-closed set containing s contains W_u after base change.

   Λ is Γ-stable, so H descends to a K-subtorus T′, and W is a K-torsor under T′. K = C(z) has cohomological dimension 1 (Tsen), so H¹(K, T′) = 0 for every K-torus T′ (Steinberg's theorem for connected linear groups over perfect fields of cohomological dimension ≤ 1). Hence W(K) ≠ ∅ and W = t·T′ with t ∈ T(K). ∎

**Corollary 2 (subvarieties).** If V ⊂ T is a closed K-subvariety and s is an entire section lying on V, then t·T′ ⊂ V. So every entire solution of a system on a K-torus lies on a K-coset of a K-subtorus that is entirely contained in the solution variety.

## 2. Non-rigidity

Call a set of entire functions D ⊂ O^k *finitely determined* if some finite set Σ ⊂ C and order N have the following property: two elements of D with the same N-jets at Σ are equal. The set E = {(c, e^{cz})} is finitely determined (Σ = {0}, N = 1).

**Theorem 3 (non-rigidity of torus witnesses).** Let D ⊂ O^k be Diophantine, defined by a system whose solution variety is a closed subvariety V of a K-torus T, with any integral model, and with D the projection to some coordinates x. Let x ∈ D have a witness s with some coordinate of x transcendental over K. Then for every finite Σ ⊂ C and every N there is x′ ∈ D with x′ ≠ x and the same N-jets as x on Σ. In particular D is not finitely determined.

*Proof.*

1. By Theorem 1, the closure of s is t·T′ ⊂ V, and dim T′ ≥ 1 since x is transcendental. Embed T ⊂ GL_{n′, K} as a closed subgroup.
2. Choose a K-basis ξ₁, …, ξ_r of the Lie algebra Lie(T′) ⊂ gl_{n′}(K) with polynomial entries (clear denominators). Enlarging B, assume that for z ∈ U the ξ_j(z) form a basis of the Lie algebra of the fibre group T′_z. Let ℓ ∈ C[z] vanish to order N′ at every point of B ∪ Σ.
3. For ε ∈ C^r put g_ε := exp(ℓ Σ_j ε_j ξ_j), an entire matrix function. For z ∈ U, the matrix ℓ(z)Σ ε_jξ_j(z) lies in Lie(T′_z), so g_ε(z) ∈ T′_z, and g_ε is a holomorphic U-point of T′. Then s_ε := s·g_ε is a holomorphic U-point of t·T′ ⊂ V.
4. Near b ∈ B ∪ Σ, g_ε = 1 + O((z − b)^{N′}). The coordinates of s_ε are polynomials in the entries of s and g_ε, with coefficients rational in z. So for N′ larger than the pole orders of these coefficients plus N, s_ε is holomorphic at B and has the same N-jets as s on Σ. Thus s_ε is an entire solution, and x_ε := x(s_ε) ∈ D.
5. x_ε ≠ x for some ε. Let x₁ be a transcendental coordinate, a regular function on t·T′ with coefficients in K. Suppose x₁(s_ε) = x₁(s) for all ε.
   - Fix z₁ ∈ U outside B ∪ Σ with ℓ(z₁) ≠ 0, outside the poles of the coefficients, and such that the fibre (t·T′)_{z₁} = s(z₁)·T′_{z₁} is defined. The exponential map of the complex torus T′_{z₁} ≅ (C^*)^r is surjective. So the points s_ε(z₁) = s(z₁)·exp(ℓ(z₁)Σ ε_jξ_j(z₁)) exhaust the fibre (t·T′)_{z₁}.
   - Hence x₁ is constant, with value x₁(s)(z₁), on the fibre of t·T′ over z₁. This holds for all z₁ in a dense open set.
   - The K-point t lies on t·T′, so this constant is x₁(t)(z₁). The regular function x₁ − x₁(t) on t·T′, where x₁(t) ∈ K, therefore vanishes on the fibres over a dense set of z₁, hence on all of t·T′. Then x₁(s) = x₁(t) ∈ K, a contradiction.

   So some ε gives x₁(s_ε) ≠ x₁(s), and x_ε ≠ x. ∎

**Corollary 4.** Witnesses lying on subvarieties of K-tori of any rank, split or twisted, with any polynomial coupling, cannot define the exponential set E = {(c, e^{cz})}, nor any finitely determined Diophantine set with a transcendental member. Examples are:
- norm-one tori of cubic and higher extensions of C(z);
- products of Pell tori for different d;
- unit equations over finite extensions of C(z).

By Theorem 1 of `ExponentialsAndTorusFibresOverEntireFunctions`, defining E would make H10 over O(C) undecidable. So that route must use witnesses whose Zariski closure is not contained in a torus. This removes the first of the three remaining cases listed there ("twisted tori of rank ≥ 2").

## 3. Decidability: what the coset theorem gives

**Proposition 5 (reduction).** Let V ⊂ T be as above. V has an entire point iff there are a K-subtorus T′ ⊂ T and t ∈ T(K) with t·T′ ⊂ V such that t·T′ contains an entire point.

*Proof.* Theorem 1 gives "only if", and "if" is trivial. ∎

For the entire-point problem on a single K-coset:
- rank ≤ 1 is decided by jets: for a split torus, by `ExponentialsAndTorusFibresOverEntireFunctions` and its companion; for a twisted torus, by Theorem 5 of `PellEquationsOverEntireFunctions`;
- for higher rank, the following is expected but **not proved here**. The exponential sequence 0 → Y(1) → Lie → 𝒯 → 0 of the torus sheaf over U, with Y the cocharacter local system, has H¹(U, Lie) = 0 and H²(U, Y) = 0. So the only global constraint should be the image of H¹(U, Y) in the local groups H¹(D_b^*, Y) at the bad points, the analogue of the sign–parity law of the Pell case. Together with jet freedom from exp(ℓ·Lie), this would make the entire-point problem on cosets decidable.

Making this rigorous needs a description of the local integral structure at ramified bad points, the analogue of the component group of a Néron model, and a bound on the relevant cosets in V. Both are left open.

## 4. Status

- Cited, not reproved: (B̂) Borel's theorem on finite ramified coverings, via Cartan's second main theorem there (Noguchi 1976; Noguchi–Winkelmann 2014); Steinberg's theorem on H¹ of connected linear groups over fields of cohomological dimension ≤ 1; Tsen's theorem.
- Used from earlier folders (only in §3 and for context): Theorems 1 and 4 of `ExponentialsAndTorusFibresOverEntireFunctions` and Theorem 5 of `PellEquationsOverEntireFunctions`.
- Everything else is proved above.

## References

- É. Borel, Sur les zéros des fonctions entières, Acta Math. 20 (1897).
- M. Green, Some Picard theorems for holomorphic maps to algebraic varieties, Amer. J. Math. 97 (1975).
- J. Noguchi, Meromorphic mappings of a covering space over C^m into a projective variety and defect relations, Hiroshima Math. J. 6 (1976).
- J. Noguchi, J. Winkelmann, Nevanlinna Theory in Several Complex Variables and Diophantine Approximation, Springer (2014).
- R. Steinberg, Regular elements of semisimple algebraic groups, Publ. IHÉS 25 (1965); J.-P. Serre, Galois Cohomology, III.2.3.
- C. Tsen (1933).
