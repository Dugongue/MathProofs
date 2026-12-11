# Proof: prescribed commutators are decidable exactly when the Dehn function is cubic

Status: written proof, not independently audited.

## 0. Setting and notation

Throughout, 𝒞 is the class of finitely generated nilpotent groups G of class exactly 2 such that γ₂(G) = [G, G] has Hirsch length 1. Equivalently, γ₂(G) ≅ ℤ × T with T a finite abelian group. Torsion anywhere in G is allowed.

A *commutator-value system* (CV-system) over G is a finite set of equations [U, V] = c, where each of U and V is an unknown or a constant of G, and c ∈ G is a constant. CV(G) is the problem of deciding whether a given CV-system has a solution in G. A *fixed universal system* is one CV-system S(e, n), with all data fixed except two right sides that encode integers e and n, such that S(e, n) is solvable iff n ∈ W_e (the e-th c.e. set). Such a system makes CV(G) undecidable and makes the index sets "finite / cofinite / decidable solution set" Σ⁰₂-, Σ⁰₃-, Σ⁰₃-complete.

δ_G is the Dehn function of a finite presentation of G, up to the usual equivalence ≃ (f ≼ g iff f(n) ≤ C g(Cn + C) + Cn + C). Finitely generated nilpotent groups are finitely presented, and δ_G is a quasi-isometry invariant up to ≃ (Alonso 1990).

For G ∈ 𝒞 put T = tors γ₂(G), let m be the exponent of T, and choose w ∈ γ₂(G) whose image generates γ₂(G)/T ≅ ℤ. Then γ₂(G) = ⟨w⟩ × T. Write every commutator as

  [g, h] = w^{β̄(g,h)} · τ(g, h),  β̄(g, h) ∈ ℤ, τ(g, h) ∈ T.

Since G has class 2, (g, h) ↦ [g, h] is bimultiplicative and alternating, so β̄ and τ are alternating bilinear forms on G/Z(G). In particular [g^m, h] = [g, h]^m = w^{m β̄(g,h)}: an m-th power has commutators free of torsion.

## 1. The invariant: symplectic rank

**Lemma 1.1.** Let G ∈ 𝒞 and let R = {g ∈ G : [g, G] ⊆ T} be the radical of β̄. Then R/Z(G) is the torsion subgroup of G/Z(G), Λ := G/R is free abelian of even rank 2n = h(G/Z(G)) ≥ 2, and β̄ induces a nondegenerate alternating form Λ × Λ → ℤ.

*Proof.* If g^k ∈ Z(G) with k ≥ 1, then [g, h]^k = [g^k, h] = 1, so [g, h] is torsion, i.e. lies in T; hence g ∈ R. Conversely if g ∈ R then [g^m, h] = [g, h]^m = 1 for all h, so g^m ∈ Z(G). So R/Z(G) = tors(G/Z(G)), and Λ = (G/Z)/tors is free abelian of rank h(G/Z). By construction β̄ is nondegenerate on Λ, so the rank is even. If it were 0, then G/Z(G) would be finite, and by Schur's theorem γ₂(G) would be finite, contradicting h(γ₂) = 1. ∎

We call n = h(G/Z(G))/2 the *symplectic rank* of G. By the Frobenius normal form of integral alternating matrices, Λ has a basis p_1, q_1, …, p_n, q_n with β̄(p_i, q_j) = d_i δ_ij, β̄(p_i, p_j) = β̄(q_i, q_j) = 0 and 1 ≤ d_1 | d_2 | ⋯ | d_n.

## 2. The Dehn side

**Lemma 2.1 (Malcev model).** Let G ∈ 𝒞 have symplectic rank n and Hirsch length h. Then G is quasi-isometric to Γ_{n,k} := H_{2n+1}(ℤ) × ℤ^k with k = h − 2n − 1.

*Proof.* Choose a torsion-free normal subgroup G₀ of finite index (finitely generated nilpotent groups are virtually torsion-free). By Malcev, G₀ is a cocompact lattice in a simply connected nilpotent Lie group N with rational Lie algebra 𝔩 = log(G₀ ⊗ ℚ) of dimension h.

(i) [𝔩, 𝔩] is the ℚ-span of log γ₂(G₀). Since γ₂(G₀) ≤ γ₂(G) has Hirsch length ≤ 1, dim [𝔩, 𝔩] ≤ 1. It is not 0: otherwise G₀ is abelian, G is virtually abelian, and a finitely generated nilpotent virtually abelian group has finite γ₂ (its Malcev algebra is abelian, so γ₂ ⊗ ℚ = 0). So [𝔩, 𝔩] = 𝔷 is a line, and it is central because G has class 2.

(ii) The centre. If g ∈ Z(G₀) and x ∈ G, then x^j ∈ G₀ for j = [G : G₀], so [g, x]^j = [g, x^j] = 1. Hence [g, x] ∈ T, g ∈ R, and g^m ∈ Z(G). So Z(G₀) and Z(G) ∩ G₀ are commensurable, and dim 𝔷(𝔩) = h(Z(G₀)) = h(Z(G)). Therefore dim 𝔩/𝔷(𝔩) = h(G/Z(G)) = 2n.

(iii) Structure. The bracket induces an alternating form ω : 𝔩/𝔷 × 𝔩/𝔷 → 𝔷 ≅ ℚ whose radical is 𝔷(𝔩)/𝔷. Choose a complement W to 𝔷(𝔩) in 𝔩 (dim W = 2n, ω nondegenerate on W) and a complement A to 𝔷 in 𝔷(𝔩). Then W ⊕ 𝔷 is a subalgebra isomorphic to the Heisenberg algebra 𝔥_{2n+1}, A is central, and 𝔩 = (W ⊕ 𝔷) ⊕ A as Lie algebras. Tensoring with ℝ, N ≅ H_{2n+1}(ℝ) × ℝ^k with k = h − 2n − 1.

(iv) H_{2n+1}(ℤ) × ℤ^k is also a cocompact lattice in N. By the Švarc–Milnor lemma both lattices are quasi-isometric to N with a left-invariant Riemannian metric, and G is quasi-isometric to its finite-index subgroup G₀. ∎

**Proposition 2.2.** Let G ∈ 𝒞 have symplectic rank n. Then δ_G ≃ n³ if n = 1, and δ_G ≃ n² if n ≥ 2. (Here n in δ ≃ n^j denotes the length variable.)

*Proof.* By Lemma 2.1 and QI invariance it suffices to treat Γ = H_{2n+1}(ℤ) × ℤ^k.

n = 1. Upper bound: a finitely generated nilpotent group of class c has δ ≼ length^{c+1} (Gersten–Holt–Riley, GAFA 2003), so δ_Γ ≼ length³. Lower bound: H₃(ℤ) is a retract of Γ, the Dehn function of a retract is dominated by that of the group (see Bridson, "The geometry of the word problem", 2002), and δ_{H₃(ℤ)} ≃ length³ (Epstein et al., Word Processing in Groups, Ch. 8; Gersten). Alternatively, Brick's product formula gives the same.

n ≥ 2. δ_{H_{2n+1}(ℤ)} ≃ length² (Gromov, Asymptotic invariants, 5.A''; proofs by Allcock, GAFA 1998, and Olshanskii–Sapir, 1999). For infinite finitely presented groups, δ_{A×B} ≃ max(δ_A, δ_B, length²) (Brick, Trans. AMS 335, 1993). So δ_Γ ≼ length². Lower bound: Γ contains ℤ², so it is not hyperbolic, and a subquadratic Dehn function forces hyperbolicity (Gromov; Olshanskii; Bowditch; Papasoglu). ∎

## 3. The decision side

**Theorem 3.1 (symplectic rank 1 is decidable).** If G ∈ 𝒞 has n = 1, CV(G) is decidable.

*Proof.* This is Theorem 2 of OneCommutatorSystemsInClassTwoGroups (any finitely generated group of class ≤ 2 with h(G/Z(G)) ≤ 2, any torsion), which rests on Diekert–Elder (arXiv 1701.03297, Thm 14.2). ∎

**Theorem 3.2 (symplectic rank ≥ 2 is universal, torsion allowed).** If G ∈ 𝒞 has n ≥ 2, then CV(G) has a fixed universal system. In particular CV(G) is undecidable.

The case T = 1 is Theorem 3 of OneCommutatorSystemsInClassTwoGroups. That package lists the case T ≠ 1 as open question 3: the torsion part τ of a commutator depends on residues of the solution. We remove the obstruction by running the construction inside the subgroup of m-th powers and adding *guard* unknowns that force divisibility by m.

*Proof.* Fix the Frobenius basis of Λ and lifts P_i, Q_i ∈ G of p_i, q_i. Put P̂_i = P_i^m, Q̂_i = Q_i^m, and k = d_2/d_1 ≥ 1. All constants of the system below are the P̂_i, Q̂_i (and powers of w on right sides).

*Coordinates.* For ξ = Σ(a_i p_i + b_i q_i) ∈ Λ, β̄(ξ, q_j) = d_j a_j and β̄(ξ, p_j) = −d_j b_j. Hence an equation [X, Q̂_j] = w^{m d_j α} says a_j(X) = α, and [X, P̂_j] = w^{−m d_j α} says b_j(X) = α. In particular [X, P̂_j] = 1 says b_j(X) = 0. This holds for every X ∈ G, whatever its torsion data.

*Rows and columns.* As in the T = 1 proof, an unknown is a *row* if it carries the confinement equations [X, P̂_2] = 1 and [X, P̂_i] = [X, Q̂_i] = 1 for i ≥ 3. Its *G-slots* are σ = (a_1, b_1, a_2) ∈ ℤ³, and its image in Λ is σ_1 p_1 + σ_2 q_1 + σ_3 p_2. A *column* Y carries [Q̂_2, Y] = 1 and [P̂_i, Y] = [Q̂_i, Y] = 1 for i ≥ 3. Its G-slots are θ = (b′_1, −a′_1, b′_2), and its image is −θ_2 p_1 + θ_1 q_1 + θ_3 q_2. For a row X and a column Y,

  β̄(X, Y) = d_1 N(σ, θ),  N(σ, θ) = σ_1θ_1 + σ_2θ_2 + k σ_3θ_3.

*The scaled carrier system.* Take the fixed system S(e, n) of the T = 1 proof: the carrier types R, A, A′, S, K, D; the basic relations (KD), (AD), (A′D), (RD), (SD), (SD₀); and the encoding of the integer system 𝒮 of FixedObjectUniversalityForDecisionProblems, Lemma 1.1. Every unknown there is a *main* unknown here, and the equations are transformed as follows.
- Every main–main equation [X, Y] = w^{d_1 c} becomes [X, Y] = w^{m² d_1 c}.
- Every pin of a slot to α, written [X, C] = w^{d_j α} or [C, Y] = w^{d_j α} with C ∈ {P_1, Q_1, P_2, Q_2}, becomes the same equation with C replaced by Ĉ and right side w^{m · d_j · mα}. It pins the G-slot to mα.
- Confinement equations use the hatted constants, as above.

*Guards.* For each main row X we add one fresh unknown U_X (a *guard*), a column, with the column confinement equations (hatted constants) and two slot pins, and one equation [X, U_X] = 1:
- X of type R, G-slots (σ_1, m, m) with σ_1 free: U_X has θ_1 = 1, θ_3 = 0, θ_2 = u free. Then N(σ, θ) = σ_1 + m u, so [X, U_X] = 1 forces σ_1 = −m u.
- X of type A or S, G-slots (mk, 0, σ_3) or (mk, mk, σ_3): U_X has θ_1 = u free, θ_2 = 0, θ_3 = 1. Then N = mk u + k σ_3 = k(mu + σ_3), so the equation forces σ_3 = −m u.
- X of type A′, G-slots (0, mk, σ_3): U_X has θ_1 = 0, θ_2 = u, θ_3 = 1, and again σ_3 = −m u.
- The fixed row K is fully pinned and needs no guard.
Guards occur in no other equation, and never meet each other or an unhatted constant.

*Soundness.* Suppose the new system has a solution in G. Only the β̄-components of the equations are used. The guards force every free G-slot of every main row into mℤ, and pins put every pinned G-slot into mℤ. Columns: in the encoding every free slot y of a column D(y, v) is either pinned, or tied by (AD), (SD₀) or a copy gadget to the free third slot of a row, via a relation k(y + σ_3)·m = 0 of the same shape as above. The second slot v is tied by (KD) or (A′D) to such a quantity, or determined by (RD): σ_1 y + m v = 0, where σ_1 and y are both in mℤ, so v ∈ mℤ. Hence every G-slot of every main unknown lies in mℤ. Divide all of them by m. Since the main–main right sides were multiplied by m² and the pins by m, the quotient slot values satisfy exactly the relations of the T = 1 system. By the soundness half of that proof they solve 𝒮 with E = e, N = n, so n ∈ W_e.

*Completeness.* Suppose n ∈ W_e. The T = 1 proof gives integer slot values s for all carriers, satisfying all relations. Realise each main row by X = P̂_1^{s_1} Q̂_1^{s_2} P̂_2^{s_3} and each main column by Y = P̂_1^{−t_2} Q̂_1^{t_1} Q̂_2^{t_3}. Their G-slots are m·s. Realise each guard by the column with the required G-slots, using unhatted constants, e.g. U_X = P_1^{−u} Q_1 for an R-row (θ = (1, u, 0)), with u = −s_1(X), and similarly u = −s_3(X) for A, A′, S rows. Check every equation exactly in G, torsion included:
- Main–main and main–constant: both arguments lie in ⟨P̂_i, Q̂_i⟩. By bimultiplicativity the commutator is a product of [P_i^m, Q_j^m]^{±…} and [P_i^m, P_j^m]^{±…} etc. Each such factor equals [P_i, Q_j]^{m²} = w^{m² d_i δ_ij}, since τ^{m²} = 1, and [P_i^m, P_j^m] = τ(P_i,P_j)^{m²} = 1 because β̄(p_i, p_j) = 0. So [X, Y] = w^{m² β̄(x̄, ȳ)} computed on the unscaled slots, which is w^{m² d_1 N(s, t)}. This is the required right side.
- Guard–constant: [Ĉ, U] = [C, U]^m = w^{m β̄(C, U)}, which is the pinned value.
- Main–guard: X is a product of m-th powers, so τ(X, U) = 0 by bilinearity, and β̄(X, U) = 0 by the choice of u. So [X, U] = 1.
Hence the system is solvable.

The system is fixed: only the two parameter pins carry e and n, as right sides w^{m² d_1 e} and w^{m² d_1 n}. ∎

## 4. The equivalence

**Theorem 4.1.** For every G ∈ 𝒞 the following are equivalent:
1. CV(G) is decidable;
2. CV(G) has no fixed universal system;
3. the symplectic rank of G is 1, i.e. h(G/Z(G)) = 2;
4. δ_G ≃ length³;
5. δ_G is not ≼ length²;
6. G is quasi-isometric to H₃(ℤ) × ℤ^k for some k.

The negations are equivalent to: CV(G) has a fixed universal system; h(G/Z(G)) ≥ 4; δ_G ≃ length²; G is quasi-isometric to H_{2n+1}(ℤ) × ℤ^k with n ≥ 2.

*Proof.* (3) ⇒ (1) is Theorem 3.1. Not (3) ⇒ not (2) ⇒ not (1) is Theorem 3.2. Since (1) ⇒ (2) is trivial, (1) ⇔ (2) ⇔ (3). (3) ⇔ (4) ⇔ (5) is Proposition 2.2. For (3) ⇔ (6): (3) ⇒ (6) is Lemma 2.1. For (6) ⇒ (3), a group quasi-isometric to H₃(ℤ) × ℤ^k has cubic Dehn function, so (4) holds, hence (3). ∎

**Corollary 4.2.** On 𝒞, decidability of CV is a quasi-isometry invariant, and in particular a commensurability invariant.

## 5. Why the same invariant controls both sides

On both sides the mechanism is a pair of β̄-orthogonal hyperbolic planes in Λ, that is, a 2-dimensional isotropic subspace of the horizontal space W.
- **Fillings.** For n ≥ 2, a horizontal loop in H_{2n+1}(ℝ) bounds a horizontal (Legendrian) disc of quadratic area. The central "area" of one symplectic plane can be transported into a second plane, which is orthogonal to it. For n = 1 no 2-dimensional isotropic subspace exists, and the enclosed signed area must be paid for by a central word of cubic cost.
- **Encodings.** For n ≥ 2, rows and columns live in different 3-dimensional subspaces, (p_1, q_1, p_2) and (p_1, q_1, q_2). The pairing between them is the three-term form N = σ_1θ_1 + σ_2θ_2 + kσ_3θ_3. A three-term pairing is the rank-3 carrier that interprets multiplication. For n = 1 every pairing is a 2 × 2 determinant, whose configuration space is governed by the virtually free group SL₂(ℤ).

So the equivalence is not a renaming. The decision side uses Diekert–Elder and DPRM. The Dehn side uses Malcev theory, Švarc–Milnor and Gromov–Allcock. The two meet only in the symplectic rank. The direction of monotonicity is reversed: more room makes fillings cheaper and equations harder.

## 6. The new case: torsion in the commutator subgroup

Let G_tw be the set ℤ⁴ × (ℤ × ℤ/2) with product (x, c)(x′, c′) = (x + x′, c + c′ + φ(x, x′)). Here φ is the bilinear map with φ(e_1, e_2) = (1, 0), φ(e_3, e_4) = (1, 1), and all other basis values 0. Equivalently,

  G_tw = ⟨a_1, b_1, a_2, b_2, z, t | [a_1, b_1] = z, [a_2, b_2] = z t, t² = 1, z, t central, all other commutators of generators trivial⟩.

The commutator form is ω(x, x′) = φ(x, x′) − φ(x′, x). Its ℤ-component is the standard symplectic form on ℤ⁴, so Z(G_tw) = 0 × (ℤ × ℤ/2), G_tw/Z ≅ ℤ⁴ and γ₂(G_tw) = ⟨(1,0), (1,1)⟩ = ℤ × ℤ/2. So G_tw ∈ 𝒞 with n = 2 and T = ℤ/2.

- G_tw is not covered by Theorem 3 of OneCommutatorSystemsInClassTwoGroups, because γ₂ is not infinite cyclic.
- It is not covered by the product corollary there either. Suppose G_tw ≅ G′ × K with γ₂(G′) ≅ ℤ. Then γ₂(K) ≅ ℤ/2, so K is non-abelian with finite γ₂. Being finitely generated, K is then centre-by-finite (Baer–Neumann), with K/Z(K) nontrivial and finite. But G_tw/Z(G_tw) ≅ G′/Z(G′) × K/Z(K) is torsion-free. This is a contradiction.

**Corollary 6.1.** CV(G_tw) has a fixed universal system, and δ_{G_tw} ≃ length². More generally, Theorem 3.2 settles open question 3 of OneCommutatorSystemsInClassTwoGroups.
