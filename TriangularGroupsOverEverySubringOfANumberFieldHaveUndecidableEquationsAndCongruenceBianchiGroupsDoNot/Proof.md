# Triangular groups over every subring of a number field have undecidable equations, and congruence Bianchi groups do not: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

For a group G, DP(G) is the Diophantine problem with constants: given a finite system of equations w_i(x_1, …, x_m, g_1, …, g_k) = 1 with constants g_j from G (given in a fixed computable presentation), decide whether it has a solution in G. The existential theory with constants also allows inequations w ≠ 1.

For a commutative ring R, B_3(R) is the group of invertible upper triangular 3 × 3 matrices over R (diagonal entries in R^×), U_3(R) its unipotent subgroup (the Heisenberg group over R). E_{ij} are matrix units, u_{ij}(r) := I + r E_{ij}, and [x, y] := x y x^{-1} y^{-1}.

Inputs.

- **(★)** ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(Sub)** From HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField: for every number field K and every subring R ⊆ K, H10(R) is Σ⁰₁-hard; it is Σ⁰₁-complete when R is computable (for example R = O_{K,S} or R = K).
- **(DSL)** From UnitDilationLawOverEveryNumberField: DP(SL_2(K)) is Σ⁰₁-complete for every number field K.
- **(Dah)** F. Dahmani, *Existential questions in (relatively) hyperbolic groups*, Israel J. Math. 173 (2009), Corollary 0.2: the existential theory with constants of a torsion-free group that is hyperbolic relative to finitely generated virtually abelian subgroups is decidable.
- **(Cusp)** The fundamental group of a complete finite-volume hyperbolic 3-manifold is hyperbolic relative to its cusp subgroups, which are free abelian of rank 2 (Farb, Bowditch).

## 1. The ring R is e-interpretable in B_3(R) and in U_3(R)

Fix a commutative ring R in which no nonzero element is a zero divisor (any subring of a field). Fix the constants a := u_{12}(1), c := u_{23}(1), e := [a, c] = u_{13}(1).

**Lemma 1.1 (centralisers).** In G = B_3(R):
(i) C(a) = { [[d, p, q], [0, d, 0], [0, 0, f]] : d, f ∈ R^×, p, q ∈ R };
(ii) C(c) = { [[f, 0, r], [0, h, s], [0, 0, h]] : f, h ∈ R^×, r, s ∈ R };
(iii) Z := C(a) ∩ C(c) = { d I + b E_{13} : d ∈ R^×, b ∈ R }.

*Proof.* For upper triangular g: (g E_{12})_{ij} = g_{i1} δ_{j2} and (E_{12} g)_{ij} = δ_{i1} g_{2j}. Equality gives g_{11} = g_{22} and g_{2j} = 0 for j ≠ 2, which is (i). Similarly g E_{23} = E_{23} g gives g_{22} = g_{33} and g_{i2} = 0 for i ≠ 2, which is (ii). (iii) is the intersection. ∎

**Lemma 1.2 (extracting coordinates).**
(i) For x ∈ C(a) as in 1.1(i), [x, c] = I + (p/f) E_{13} + (d/f − 1) E_{23}. Hence [x, c] ∈ Z if and only if d = f, and then [x, c] = u_{13}(p/d).
(ii) For y ∈ C(c) as in 1.1(ii), [a, y] = I + ((h − f)/h) E_{12} + (s/h − (h − f)s/h²) E_{13}. Hence [a, y] ∈ Z if and only if f = h, and then [a, y] = u_{13}(s/h).
(iii) If x ∈ C(a) with d = f and y ∈ C(c) with f = h, then [x, y] = u_{13}((p/d)(s/h)).

*Proof.* (i) x c x^{-1} = I + x E_{23} x^{-1}. The matrix x E_{23} has third column equal to the second column (p, d, 0)^T of x, and the third row of x^{-1} is (0, 0, 1/f), so x E_{23} x^{-1} = (p/f) E_{13} + (d/f) E_{23}. Multiply by c^{-1} = I − E_{23}, using E_{13} E_{23} = E_{23} E_{23} = 0. Membership in Z forces the E_{23} coefficient to vanish, so d = f.
(ii) a y a^{-1} = (I + E_{12}) y (I − E_{12}) = y + E_{12} y − y E_{12} = y + (h − f) E_{12} + s E_{13}, since E_{12} y has first row equal to the second row (0, h, s) of y, y E_{12} has second column equal to the first column (f, 0, 0)^T of y, and E_{12} y E_{12} = 0. Then [a, y] = I + ((h − f) E_{12} + s E_{13}) y^{-1}. The second and third rows of y^{-1} are (0, 1/h, −s/h²) and (0, 0, 1/h). Membership in Z forces h = f.
(iii) With d = f, x = d·x_0 where x_0 = u_{12}(p/d) u_{13}(q/d) ∈ U_3(R) (its entries lie in R because d is a unit); similarly y = h·y_0 with y_0 = u_{23}(s/h) u_{13}(r/h). Scalars are central, so [x, y] = [x_0, y_0], and in the Heisenberg group [u_{12}(α) u_{13}(*), u_{23}(β) u_{13}(*)] = u_{13}(αβ). ∎

**Theorem 1.3.** Let R be a subring of a field (more generally, a commutative domain). The structure (R, +, ·, 0, 1) is e-interpretable in B_3(R) and in U_3(R) with constants a, c. Explicitly, with domain Z_0 := u_{13}(R):
- z ∈ Z_0 ⟺ ∃x ([x, a] = 1 ∧ z = [x, c] ∧ [z, a] = 1 ∧ [z, c] = 1);
- addition is the group product on Z_0, 0 ↦ 1, 1 ↦ e;
- z_3 = z_1 ⊙ z_2 (meaning b_3 = b_1 b_2 for z_i = u_{13}(b_i)) ⟺ ∃x, y ([x, a] = 1 ∧ [y, c] = 1 ∧ [x, c] = z_1 ∧ [a, y] = z_2 ∧ [x, y] = z_3).
Consequently H10(R) ≤_m DP(B_3(R)) and H10(R) ≤_m DP(U_3(R)).

*Proof.* First bullet: by Lemma 1.2(i), z = [x, c] with x ∈ C(a) lies in Z exactly when d = f, and then z = u_{13}(p/d). As p ranges over R and d over R^×, p/d ranges over R. Conversely u_{13}(b) = [u_{12}(b), c]. Third bullet: if the right side holds, Lemma 1.2(i), (ii) give z_1 = u_{13}(p/d), z_2 = u_{13}(s/h) (the conditions z_1, z_2 ∈ Z_0 force d = f and f = h), and Lemma 1.2(iii) gives z_3 = u_{13}((p/d)(s/h)). Conversely, for b_1, b_2 take x = u_{12}(b_1), y = u_{23}(b_2). Addition: u_{13}(b) u_{13}(b') = u_{13}(b + b'). In U_3(R) the same formulas hold with all diagonal entries 1. A polynomial system over R is translated by introducing one group variable per ring variable, constrained to Z_0, and rewriting each atomic + or · relation; integer constants are powers of e. ∎

**Corollary 1.4.** For every number field K, every finite set S of primes, and indeed every computable subring R ⊆ K, DP(B_3(R)) and DP(U_3(R)) are Σ⁰₁-complete. For an arbitrary subring R ⊆ K they are Σ⁰₁-hard. In particular DP(B_3(O_K)) and DP(U_3(O_K)) are Σ⁰₁-complete for every K, including every imaginary quadratic K.

*Proof.* Theorem 1.3 and (Sub). Membership in Σ⁰₁: enumerate tuples of matrices over the computable ring R. ∎

**Remarks.** (a) The interpretation does not use any unit of R other than the diagonal entries of the variables, so it is insensitive to whether O_K^× is finite. (b) For R = ℤ the undecidability of DP(U_3(ℤ)) and of DP(T(3, ℤ)) is known (Garreta–Miasnikov–Ovchinnikov, Diophantine problems in solvable groups). The new content is that it holds for every subring of every number field, unconditionally, by (Sub). For R = O_K this already followed from the undecidability of H10(O_K) (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman); for R = K and the intermediate rings O_{K,S} with S infinite or K arbitrary, (★) and (Sub) are needed.

## 2. Consequences for the O_K / K flip table

The package UnitDilationLawOverEveryNumberField, Corollary 3.3, listed for imaginary quadratic K the row "B_n ⊆ GL_n, n ≥ 3: integral side open, field side Σ⁰₁-complete" and its §5 item 2 conjectured undecidability.

**Corollary 2.1.** For every number field K, DP(B_3(O_K)) and DP(B_3(K)) are both Σ⁰₁-complete. So B_3 does not flip over any number field.

So among the triangular groups the flip over imaginary quadratic K is exactly the class-1 phenomenon: Aff and B_2 (virtually abelian integral points) flip; B_3 (Heisenberg integral points) does not.

## 3. Congruence Bianchi groups

Let K be imaginary quadratic, O_K its ring of integers. For a rational integer m ≥ 1, Γ(m) := ker(SL_2(O_K) → SL_2(O_K / m O_K)).

**Lemma 3.1.** For m ≥ 5, Γ(m) is torsion-free.

*Proof.* Let g ∈ Γ(m) have finite order. Its eigenvalues are roots of unity ζ, ζ^{-1}, so t := tr g = ζ + ζ^{-1} is a real algebraic integer in every complex embedding of K, hence in O_K ∩ ℝ = ℤ, and |t| ≤ 2. Since g ≡ I mod m, t ≡ 2 mod m, so t − 2 ∈ {−4, …, 0} ∩ mℤ = {0}. Then both eigenvalues equal 1, g is unipotent of finite order in characteristic 0, so g = I. ∎

**Theorem 3.2.** For every imaginary quadratic K and every m ≥ 5, the existential theory with constants of Γ(m), and in particular DP(Γ(m)), is decidable. The same holds for every torsion-free finite-index subgroup of SL_2(O_K).

*Proof.* Let Γ ≤ SL_2(O_K) be torsion-free of finite index. Then −I ∉ Γ, so Γ maps isomorphically onto its image in PSL_2(ℂ) = Isom⁺(ℍ³). SL_2(O_K) is a non-cocompact lattice (Bianchi; Borel–Harish-Chandra), so Γ is a torsion-free non-cocompact lattice and ℍ³/Γ is a complete finite-volume hyperbolic 3-manifold. By (Cusp), Γ is hyperbolic relative to its cusp subgroups, which are ℤ². Γ is finitely generated. Apply (Dah). ∎

**Corollary 3.3 (congruence flip for SL_2).** For every imaginary quadratic K and m ≥ 5: DP(Γ(m)) is decidable, while DP(SL_2(K)) is Σ⁰₁-complete by (DSL), and Γ(m) is Zariski dense in SL_2. Over any number field with infinite unit group no such congruence flip exists for SL_2 by the methods of the dilation law: every finite-index subgroup of SL_2(O_K) then contains u(𝔞) ⋊ ⟨diag(ε, ε^{-1})⟩ with ε of infinite order, a polycyclic group that is not virtually abelian, so (Dah) gives nothing; moreover SL_2(O_K) is then an irreducible lattice in a product of r_1 + r_2 ≥ 2 rank-one groups, and its finite-index subgroups are not relatively hyperbolic with abelian parabolics. Whether DP is decidable for some finite-index subgroup there is open.

**Remark 3.4.** The full Bianchi group SL_2(O_K) has torsion (−I, and elements of order 3, 4 or 6), and (Dah) as cited does not cover it. A finite-index argument would need the twisted-equation version (as in Dahmani–Guirardel for virtually free and hyperbolic groups) for relatively hyperbolic groups. DP(SL_2(O_K)) and DP(PSL_2(O_K)) therefore remain open here, but their torsion-free congruence subgroups are decidable.

## 4. Summary table (every number field K)

| group | integral side | field side |
|---|---|---|
| U_3, B_3 | Σ⁰₁-complete over every subring R ⊆ K (Cor. 1.4) | Σ⁰₁-complete |
| Γ(m) ≤ SL_2(O_K), K imaginary quadratic, m ≥ 5 | decidable, with inequations (Thm 3.2) | SL_2(K): Σ⁰₁-complete |
| SL_2(O_K), K imaginary quadratic | open (torsion) | Σ⁰₁-complete |
| Aff(O_K), O_K^× infinite (Sol type for real quadratic K) | open | Σ⁰₁-complete |

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. P. Koymans, C. Pagano (2025); L. Alpöge, M. Bhargava, W. Ho, A. Shnidman (2025). F. Dahmani, Existential questions in (relatively) hyperbolic groups, Israel J. Math. 173 (2009) 91–124. F. Dahmani, V. Guirardel, Foliations for solving equations in groups, J. Topology 3 (2010). B. Farb, Relatively hyperbolic groups, GAFA 8 (1998). B. Bowditch, Relatively hyperbolic groups, IJAC 22 (2012). A. Garreta, A. Miasnikov, D. Ovchinnikov, Diophantine problems in solvable groups, Bull. Math. Sci. (2020). L. Bianchi (1892); A. Borel, Harish-Chandra (1962). Companion packages: UnitDilationLawOverEveryNumberField, HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField.
