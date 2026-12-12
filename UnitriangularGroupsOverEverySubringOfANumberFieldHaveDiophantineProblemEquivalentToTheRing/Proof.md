# Unitriangular groups over every subring of a number field have Diophantine problem equivalent to the ring: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

R is a commutative unital ring. D(R) is the Diophantine problem of R: solvability in R of finite systems of polynomial equations with coefficients (constants) from R. For a group G, DP(G) is solvability of finite systems of equations w(x̄, constants) = 1, with constants from G and no inequations.

- U_n(R) is the group of upper unitriangular n × n matrices.
- B_n(R) is the group of invertible upper triangular matrices.
- H_{2m+1}(R) is the Heisenberg group R^m × R^m × R with (x, y, z)(x′, y′, z′) = (x + x′, y + y′, z + z′ + x·y′).
- E_ij is the matrix unit, and u_ij(r) = 1 + rE_ij.

Inputs.
- **(★)** ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(Sub)** HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField: H10(R) is Σ⁰₁-hard for every subring R of every number field.
- **(MRDP_R)** DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing: for R = O_{F,S}, HTP(R) ≡ K_{S°}.
- **(T3)** TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot: Lemma 1.2 and Theorem 1.3 (the commutator interpretation of R in U_3(R)).
- **(Rot)** RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, Theorem 3.1 (the lower bound for B_n, n ≥ 3).

## 1. Centralisers of elementary unipotents

**Lemma 1.1.** Let x = 1 + N ∈ U_n(R) with N strictly upper triangular, and i < j. Then x commutes with u_ij(1) iff column i of N vanishes and row j of N vanishes.

*Proof.* N E_ij − E_ij N = 0. The left term is column i of N moved to column j, and the right term is row j of N moved to row i. Comparing entries off position (i, j) gives N_ki = 0 for k ≠ i and N_jl = 0 for l ≠ j. Position (i, j) gives N_ii = N_jj, which holds since both are 0. ∎

**Lemma 1.2 (a definable Heisenberg subgroup).** Let n ≥ 3 and Σ = {u_kn(1), u_1k(1) : 3 ≤ k ≤ n − 1}. Then

C_{U_n(R)}(Σ) = H := {1 + αE_12 + βE_2n + γE_1n : α, β, γ ∈ R} ≅ U_3(R),

via the indices (1, 2, n).

*Proof.* By Lemma 1.1, commuting with u_kn(1) kills column k of N, and commuting with u_1k(1) kills row k. So for 3 ≤ k ≤ n − 1, columns k and rows k vanish. Column 1 and row n vanish anyway, and N_22 = 0 by triangularity. What remains is supported on (1, 2), (1, n) and (2, n). Conversely, such matrices commute with Σ. The map 1 + αE_12 + βE_2n + γE_1n ↦ 1 + αE_12 + βE_23 + γE_13 is an isomorphism H → U_3(R), because E_12E_2n = E_1n and the other products of these units vanish. ∎

For n = 3, Σ is empty and H = U_3(R).

## 2. The ring inside U_3(R), by equations only

Inside H ≅ U_3(R) write a = u_12(1) and c = u_2n(1). For x = 1 + αE_12 + βE_2n + γE_1n ∈ H:
- [x, c] = u_1n(α);
- [a, x] = u_1n(β);
- for x ∈ C_H(a) (β = 0) and y ∈ C_H(c) (α_y = 0), [x, y] = u_1n(α_x β_y).

These are the identities of (T3) Lemma 1.2 transported along Lemma 1.2. They follow from the Heisenberg commutator [(α, β, γ), (α′, β′, γ′)] = (0, 0, αβ′ − α′β).

**Theorem 2.1.** For every commutative ring R and every n ≥ 3, D(R) ≤_m DP(U_n(R)). The reduction is uniform in R and in n.

*Proof.* Encode r ∈ R as u_1n(r), which lies in the centre Z(H) = u_1n(R). Every auxiliary variable is restricted to H by the equations xs = sx, s ∈ Σ.
- *Domain:* "z = [x, c] for some x ∈ H". This holds exactly for z ∈ u_1n(R), and every r arises (take x = u_12(r)).
- *Addition* is the group product in u_1n(R).
- *Multiplication:* z_3 = z_1 ⊙ z_2 :⟺ ∃x, y ∈ H: [x, a] = 1 ∧ [y, c] = 1 ∧ [x, c] = z_1 ∧ [a, y] = z_2 ∧ [x, y] = z_3.

By the identities above, z_3 = u_1n(r_1 r_2) when z_i = u_1n(r_i). Conversely, x = u_12(r_1) and y = u_2n(r_2) witness it. Constants c ∈ R become the group constants u_1n(c). All formulas are conjunctions of equations. ∎

## 3. The upper bound and the equivalence

**Proposition 3.1.** For every commutative ring R and n ≥ 1:
- DP(U_n(R)) ≤_m D(R);
- DP(B_n(R)) ≤_m D(R);
- DP(H_{2m+1}(R)) ≤_m D(R).

*Proof.* Replace each group variable by its n(n − 1)/2 entries. For B_n, use n(n + 1)/2 entries plus n new unknowns e_i with d_i e_i = 1 for the diagonal entries. Multiplication is polynomial with integer coefficients. The inverse is polynomial: (1 + N)^{-1} = Σ_{k<n} (−N)^k, and for B_n write g = diag(d)(1 + N′) with N′ expressed through the e_i. A word equation w = 1 becomes n² polynomial equations in the entries, with constants the entries of the group constants. Heisenberg groups are the same with coordinates. ∎

**Theorem 3.2.** For every commutative ring R:
- for n ≥ 3, DP(U_n(R)) ≡_m D(R) and DP(B_n(R)) ≡_m D(R);
- for m ≥ 1, DP(H_{2m+1}(R)) ≡_m D(R).
For n ≤ 2, U_n(R) is abelian, and DP(U_2(R)) is the linear problem over (R, +).

*Proof.* The upper bounds are Proposition 3.1.

Lower bound for U_n: Theorem 2.1.

Lower bound for B_n: (Rot) Theorem 3.1 gives H10(R) ≤_m DP(B_n(R)). With constants the same construction gives D(R): ring constants are u_13(c) in the first block.

Lower bound for H_{2m+1}: commuting with (e_k, 0, 0) and (0, f_k, 0) for 2 ≤ k ≤ m kills y_k and x_k. What is left is (x_1, y_1, z) ≅ H_3(R) = U_3(R), and Theorem 2.1 applies with n = 3. ∎

## 4. Consequences over number fields

**Corollary 4.1.** Let F be a number field, R ⊆ F any subring, n ≥ 3 and m ≥ 1. Then:
- DP(U_n(R)), DP(B_n(R)) and DP(H_{2m+1}(R)) are Σ⁰₁-hard, by (Sub);
- they are Σ⁰₁-complete when R is computable;
- for R = F they are Σ⁰₁-complete by (★).

**Corollary 4.2 (degrees).** For R = ℤ[S^{-1}] with S any set of primes, constants from R are rationals a/b, pinned by the integer equation b·x = a. So D(R) ≡_m HTP(R), and by (MRDP_R):

DP(U_n(ℤ[S^{-1}])) ≡_m HTP(ℤ[S^{-1}]) ≡ K_{S°}.

The Turing degrees of DP(U_n(R)), R ⊆ ℚ, are therefore exactly the cone above 0′. For R = O_{F,S} with F ≠ ℚ, DP(U_n(R)) ≡_m D(R) with constants from R. We have not checked whether D(R) with constants coincides with HTP(R) (integer coefficients) in general. Each constant is algebraic over ℚ and is pinned by its minimal polynomial up to conjugates, so the two agree whenever the constants can be separated by integer conditions (for example, R stable under a Galois group acting trivially on the constants).

**Comparison.**
- For f.g. nilpotent groups, Garreta–Miasnikov–Ovchinnikov (arXiv 1805.04085) with Koymans–Pagano gives undecidable equations with constants in every finitely generated, non-virtually-abelian, virtually nilpotent group. This is the GroupEquations companion of the Manin threshold programme, and VirtuallyNilpotentExtension §2.
- Theorem 3.2 covers groups that are not finitely generated: U_n(F), U_n(O_{F,S}) for infinite S, U_n(R) for every intermediate ring. It gives the exact many-one degree, not only hardness.
- Right-angled Artin groups have decidable equations with constants (Diekert–Muscholl). So graph products of ℤ stay decidable, while every unitriangular group of size ≥ 3 over every subring of a number field is undecidable.

## 5. Open

- Theorem 3.2 for unipotent radicals of parabolics in Chevalley types other than A.
- Equations without constants (coefficient-free) in U_n(F): the GroupEquations companion handles finitely generated groups only.
- Whether D(O_{F,S}) with constants is many-one equivalent to HTP(O_{F,S}) for every F and S (Corollary 4.2).

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. A. Garreta, A. Miasnikov, D. Ovchinnikov, arXiv 1805.04085. P. Koymans, C. Pagano (2025). V. Diekert, M. Muscholl, Int. J. Algebra Comput. 16 (2006). Companion packages: TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot, RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing.
