# Torus groups and their inversion extensions have decidable existential theory over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions

K is a number field. A K-torus T is given by a finite Galois splitting field L/K and the action of Gal(L/K) on its character lattice X = ℤ^n; then T(L) ≅ (L^×)^n (coordinates = values of a basis of X) and T(K) = T(L)^{Gal(L/K)}. Elements of T(K) are given by their L-coordinates, so equality and the group law are computable.

The existential theory with constants ∃Th(G) of a group G is the set of true sentences ∃x̄ Φ(x̄), Φ a Boolean combination of equations and inequations between words in the variables and constants from G.

We write T(K) additively when convenient.

## 1. Structure and algorithms for T(K)

**Lemma 1.1.** (a) The torsion subgroup T(K)_tors is finite, and T(K)/T(K)_tors is free abelian (of countable rank).
(b) If dim T ≥ 1, T(K) is infinite, and for every integer m ≠ 0 the subgroup mT(K) is infinite.
(c) Given c ∈ T(K) and d ≥ 1, the finite set {x ∈ T(K) : dx = c} is computable; in particular T(K)[d] is computable and "c ∈ dT(K)" is decidable.

*Proof.* (a) T(K) ⊆ (L^×)^n. The map L^× → P_L onto the group of principal fractional ideals has kernel O_L^×, and P_L is free abelian as a subgroup of the free abelian group I_L of fractional ideals; so the sequence splits and L^× ≅ O_L^× × P_L ≅ μ_L × ℤ^{r} × P_L. Hence (L^×)^n ≅ μ_L^n × F with F free abelian. A subgroup H of μ × F (μ finite) has finite torsion H ∩ μ, and H/(H ∩ μ) embeds in F, so it is free (subgroups of free abelian groups are free).
(b) T is a connected linear group over the infinite perfect field K and is unirational over K, so T(K) is Zariski dense in T, hence infinite when dim T ≥ 1. Multiplication by m has finite kernel T(K)[m] ⊆ T(K)_tors, so mT(K) is infinite.
(c) Coordinatewise, x_i^d = c_i in L^× has at most d solutions in L, computable by factoring X^d − c_i over L. Among the finitely many tuples, keep those fixed by Gal(L/K) (acting through its action on X). ∎

**Lemma 1.2 (Neumann).** A group is not a finite union of cosets of subgroups of infinite index (B. H. Neumann 1954).

## 2. Decidability for T(K)

**Theorem 2.1.** For every K-torus T, ∃Th(T(K)) is decidable, uniformly in (K, T).

*Proof.* Put Φ in disjunctive normal form; it suffices to decide one conjunction
M x = c (M ∈ ℤ^{N×k}, c ∈ T(K)^N), N_j · x ≠ e_j (j = 1, …, J; N_j ∈ ℤ^k, e_j ∈ T(K)),
since every word is, in the abelian group T(K), an integer linear combination of variables plus a constant.

*Equations.* Compute the Smith normal form P M Q = D = diag(d_1, …, d_r, 0, …) with P, Q unimodular, and put y = Q^{-1}x, c′ = Pc. The equations become d_i y_i = c′_i (i ≤ r) and 0 = c′_i (i > r). If some c′_i ≠ 0 with i > r, or some c′_i ∉ d_i T(K), the conjunction is false (Lemma 1.1(c)). Otherwise the solution set is Y = ∏_{i≤r} R_i × T(K)^{k−r}, where R_i = {y : d_i y = c′_i} is finite and computable.

*Inequations.* In y-coordinates, N_j x = N_j Q y = Σ_i m_{ji} y_i. Enumerate the finitely many choices ρ ∈ ∏ R_i of the determined coordinates. For fixed ρ, the inequation j reads Σ_{i>r} m_{ji} y_i ≠ e_j − Σ_{i≤r} m_{ji} ρ_i =: e_j(ρ).
- If m_{ji} = 0 for all i > r, the inequation is a closed condition e_j(ρ) ≠ 0, decided directly.
- Otherwise the set of free tuples violating it is a coset of the kernel of the homomorphism φ_j: T(K)^{k−r} → T(K), y ↦ Σ_{i>r} m_{ji} y_i, whose image contains m_{ji}T(K) for some m_{ji} ≠ 0 and is therefore infinite (Lemma 1.1(b); if dim T = 0 then T(K) is trivial and everything is a finite check). So ker φ_j has infinite index.
By Lemma 1.2, the free coordinates can avoid all the violating cosets of the second kind at once. Hence the conjunction holds iff for some ρ all inequations of the first kind hold. This is a finite computation. ∎

## 3. Inversion extensions

**Setting.** G is a group with a subgroup T(K) of index 2 and an element s ∉ T(K) such that s t s^{-1} = t^{-1} for all t ∈ T(K) and s² = c_0 ∈ T(K) (then c_0 = s c_0 s^{-1} = c_0^{-1}, so c_0² = 1). Elements are written t s^ε, ε ∈ {0, 1}.

**Theorem 3.1.** ∃Th(G) is decidable, uniformly.

*Proof.* For each variable x guess ε_x ∈ {0, 1} and write x = t_x s^{ε_x} with t_x ∈ T(K) a new unknown; constants are written the same way. Using s t = t^{-1} s and s² = c_0, every word w evaluates to (Σ_x ±t_x + constant) · s^{ε(w)}, where the signs and ε(w) ∈ {0, 1} are determined by the guess. An equation w = u holds iff ε(w) = ε(u) (decided) and a linear equation over T(K) holds; an inequation w ≠ u holds iff ε(w) ≠ ε(u) or a linear inequation holds. Distributing the disjunctions, each branch is a Boolean combination of linear literals over T(K), decided by Theorem 2.1. There are finitely many guesses. ∎

## 4. Examples over every number field K

| Group | Structure | ∃Th with constants |
|---|---|---|
| K^×, L^× (L/K finite) | T = G_m, R_{L/K}G_m | decidable |
| norm-one groups R^1_{M/K}G_m(K) | torus | decidable |
| SO(q)(K), dim q = 2 | norm-one torus of K(√−disc q) | decidable |
| O(q)(K), dim q = 2 | SO(q)(K) ⋊ reflection, reflection inverts | decidable (Theorem 3.1) |
| U(1) for L/K quadratic | norm-one torus | decidable |
| SU(⟨p⟩) of a rank-one skew-hermitian form over a quaternion division algebra Q, p pure | K(p)^1 | decidable |
| U(⟨p⟩) | K(p)^1 ⋊ ⟨x⟩, x pure with xp = −px, Nrd x = −1, so x² = 1 and x inverts K(p)^1 | decidable (Theorem 3.1) |
| SO(q)(K), dim q ≥ 3 | contains SL_1 of a quaternion algebra over K or over K(√disc) | Σ⁰₁-complete (earlier packages) |

For U(⟨p⟩) = {x ∈ Q : x̄px = p}: taking reduced norms, Nrd(x) = ±1. If Nrd x = 1 then x̄ = x^{-1}, so x commutes with p and x ∈ K(p)^1. If Nrd x = −1 then x^{-1}px = −p, so x anticommutes with p, x is pure, x² = −Nrd(x) = 1, and x y x^{-1} = ȳ = y^{-1} for y ∈ K(p)^1. Such x exist (pure elements orthogonal to p represent every value of the binary form q|_{p^⊥}, and −1 need not be represented; if it is not, U(⟨p⟩) = K(p)^1 and Theorem 2.1 applies).

**Corollary 4.1 (dimension threshold for rotation groups).** Over every number field K, ∃Th(SO(q)(K)) is decidable for dim q ≤ 2 and Σ⁰₁-complete for dim q ≥ 3 (the latter by RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField); ∃Th(O(q)(K)) is decidable for dim q ≤ 2. The threshold is the first dimension at which SO(q) is non-commutative.

## 5. Remarks

1. Theorem 2.1 uses no arithmetic beyond computing roots in L; it holds over any computable field of characteristic 0 in which T(K) has finite torsion and free torsion-free quotient, e.g. every finitely generated field.
2. Twisting by a finite group F acting on T(K) by automorphisms other than ±1 gives linear systems over the ℤ[F]-module T(K); these are not treated here.

## References

B. H. Neumann, Groups covered by permutable subsets, J. London Math. Soc. 29 (1954) 236–248. A. Borel, *Linear Algebraic Groups*, 18.3 (density of rational points). L. Fuchs, *Infinite Abelian Groups*, Vol. I (subgroups of free abelian groups). J. Neukirch, *Algebraic Number Theory*. Companion packages: RotationGroupsOfEveryQuadraticFormOfDimensionAtLeastThreeHaveUndecidableExistentialTheoryOverEveryNumberField, NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField.
