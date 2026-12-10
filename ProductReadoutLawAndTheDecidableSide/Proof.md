# The product read-out law and the decidable side: proofs

Status: informal, not independently audited. External inputs: Diekert–Elder arXiv 1701.03297 Thm 14.2 (opened); Lohrey–Zetzsche arXiv 1509.05957 Thm 14 (opened), via ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion (same release); Garreta–Miasnikov–Ovchinnikov arXiv 1805.02573 Def. 3.1–3.2 (opened); Shitov arXiv 1611.01559 Thm 7 (opened). Cited by name, not opened: the Dirichlet–Chevalley–Hasse S-unit theorem, finite generation of S-arithmetic groups (Borel–Serre, Raghunathan), Myasnikov–Sohrabi (DP of SL_n(ℤ), n ≥ 3; Thm 7.1, opened in this collection by FixedSystemsInArithmeticGroupsAndMinimality).

## 0. Interfaces as relational structures

An *interface* is 𝔐 = (Λ; U, V, W; f; C): a commutative ring Λ, Λ-modules U, V, W, a Λ-bilinear map f : U × V → W, and a set C ⊆ W of *named values* (and possibly named constant vectors in U ⊔ V). The *t-term problem* CSP_t(𝔐) asks whether a finite system of equations Σ_{k ≤ t} a_k f(x_{i_k}, y_{j_k}) = c (a_k ∈ ℤ, c ∈ C) has a solution with x's in U and y's in V. For t = 1 this is the problem of pp-sentences of the relational structure

  𝔐^{(1)} = (U ⊔ V; (R_c)_{c ∈ C}),  R_c = {(x, y) : f(x, y) = c},

a constraint satisfaction problem with infinitely many binary relations; t-term systems use relations of arity 2t. Constants matter (RetractionsSettleThePolynomialRingCells, Prop. 3.1): the law is a statement about an interface **with** its named values.

**Ring of scalars.** For f full and non-degenerate, R(f) is the largest commutative ring acting faithfully on U, V, W such that f(λx, y) = f(x, λy) = λf(x, y) (Myasnikov; Garreta–Miasnikov–Ovchinnikov arXiv 1805.02573, Definitions 3.1, 3.2, stated there for U = V). We call f *scalar over Λ* if it is Λ-bilinear and W is a cyclic Λ-module, so that f is a Λ-valued form; its *Λ-rank* ρ is then the rank of its Gram matrix over the fraction field (when Λ is a domain) or componentwise (when Λ is a finite product of domains). Examples: every integral form (Λ = ℤ, ρ = rank); the commutator map of H_{2n+1}(ℤ) (Λ = ℤ, ρ = 2n); of H_3(O) for an order O (Λ ⊇ O, ρ = 2); of H_3 × H_3 (Λ = ℤ × ℤ, ρ = (2, 2)). The wedge map of the free class-two group N_{r,2}, r ≥ 3, is not scalar over any Λ (vector-valued case, §6).

## 1. Statement of the law

**Product read-out.** 𝔐 has a *product read-out* if CSP_t(𝔐) pp-interprets, with the named values, the ring (Λ; +, ×, 1) on a pp-definable set, with every integer m named by a formula whose only dependence on m is through named values entering linearly (the pinned-interface condition of FixedObjectUniversalityForDecisionProblems, Thm 2.1).

**The law (scalar-ring form).** Let f be scalar over Λ = R(f), of Λ-rank ρ, with Λ a ring in which ℤ is Diophantine (every infinite finitely generated ring, by Koymans–Pagano; ℚ and ℤ_(p) by Bhargava–Burungale). Then

  CSP_t(𝔐) is undecidable  ⟺  𝔐 has a product read-out  ⟺  t ≥ 2, or ρ ≥ 3, or (ρ = 2 and LU(Λ) is undecidable),

and in that case there is one fixed system whose answer sets (two named values varying linearly) are exactly the c.e. sets. Here LU(Λ) is the label fragment (UnitCosetsAndRankTwoCompletion, same release): systems x = m, xy = z, αx + βy = γz, x ∈ 1 + mΛ over Λ^×.

Of the three clauses, t ≥ 2 is mechanism M1, ρ ≥ 3 is M2, and LU is M3 in its correct form. **Proved:** product read-out ⇒ fixed-object universal (Thm 2.1, always); each clause ⇒ product read-out (M1: ThreeMechanismsPhaseDiagram 1.1 over domains; M2: Shitov for standard free forms over every commutative ring, RankLaw 2.1 for every integral form; M3: UnitCosetsAndRankTwoCompletion Thm 2.1 and the units package Thm 2); and the converse "no clause ⇒ decidable" for Λ = ℤ (every integral form), for Λ an imaginary quadratic ring of integers (standard form), and for Λ a finite product of these. **Reduced:** for every ring of S-integers Λ, the converse holds if exponent systems over SL_2(Λ) are decidable (Thm 4.1). **Open:** the converse for real quadratic O_K and ℤ[1/p], where the law predicts decidability, weakly, since (O, +, |) is undecidable there by Martínez-Ranero arXiv 2611.05687 (LU is decidable there, UnitCosetsAndRankTwoCompletion Prop. 4.1) and the Borel criterion predicts undecidability.

## 2. Product read-out gives fixed-object universality

### Theorem 2.1
If 𝔐 has a product read-out and ℤ is Diophantine over Λ, there is one fixed t-term system Σ*(e, n), in which only two named values depend (linearly) on parameters e, n ∈ ℕ, with Σ*(e, n) solvable iff n ∈ W_e.

*Proof.* Take the fixed DPRM system 𝒮 with parameter pins z_E = e, z_N = n (FixedObjectUniversalityForDecisionProblems, Lemma 1.1), transported to Λ via a Diophantine definition of ℤ in Λ (adding the defining system for every variable). Each ring equation of the transported system is translated through the pp-interpretation into a fixed conjunction of atoms; the two pins become atoms whose named values depend linearly on e and n by the linearity clause. Solutions correspond under the interpretation. ∎

## 3. The decidable side: transfer sets

### Theorem 3.1 (transfer-set reduction)
Let 𝔐 = (X; (R_c)_{c ∈ C}) be a relational structure with binary relations, and let a group Γ act on X preserving every R_c. Assume:

(T1) *Typing.* From a pp-sentence φ one can compute finitely many typings τ, each assigning to every variable z of φ an element x_τ(z) ∈ X (and to every named constant k an element h_k ∈ Γ with k = h_k x_τ(k)), such that φ is satisfiable iff for some τ it has a solution with every z in the orbit Γx_τ(z). A typing may also set a variable equal to a Γ-fixed element (such as the zero vector); its atoms are then evaluated directly and deleted.

(T2) *Exponent-expressible transfer sets.* For representatives x, y and c ∈ C, S(x, y, c) = {g ∈ Γ : R_c(x, gy)} is the set of values of finitely many computable exponent expressions with integer variables (repetitions allowed), and so is every stabiliser Γ_x.

(T3) Γ is finitely generated and finite systems of exponent equations over Γ (repeated variables allowed), Exp(Γ), are decidable.

Then CSP(𝔐) is decidable (Turing reducible to Exp(Γ) under (T1), (T2) alone).

Variant: (T2′) every S(x, y, c) and every Γ_x is a rational subset of Γ, computably; (T3′) Γ is finitely generated virtually free. Then CSP(𝔐) is decidable.

*Proof.* Fix a typing τ. Write each variable as z = A_z x_τ(z) with A_z ∈ Γ (possible by orbit choice; A_z is determined up to right multiplication by Γ_{x_τ(z)}), and each constant k with A_k ∈ h_kΓ_{x_τ(k)}. Since Γ preserves R_c, R_c(Ax, A′y) ⟺ R_c(x, A^{−1}A′y) ⟺ A^{−1}A′ ∈ S(x, y, c). So φ is satisfiable in type τ iff the system

  A_z^{−1}A_{z′} ∈ S(x_τ(z), x_τ(z′), c) for each atom R_c(z, z′),  A_k ∈ h_kΓ_{x_τ(k)} for each constant,

is solvable in Γ. Under (T2) guess one exponent expression for each membership, choose a spanning forest of the atom graph, put A_root = 1 in components without constants (the simultaneous left translation A ↦ gA preserves every constraint) and A_root = h_kΓ_{x_τ(k)} at a constant otherwise, express all A_z through tree paths, and turn every non-tree atom and every further constant into one exponent equation. This is a finite system of exponent equations over Γ with repeated variables, decided by (T3). Under (T2′)–(T3′) the memberships are rational constraints and the system is an existential sentence with rational constraints over a virtually free group, decided by Diekert–Elder Thm 14.2. ∎

The theorem isolates what the decidable side needs: **binary atoms** (one value per equation), **finite typing**, **transfer sets of bounded shape**, and **one tame group**. Each of M1–M3 destroys one of these (§5).

### Corollary 3.2 (cells covered)
Theorem 3.1 gives, uniformly:
(a) one-term systems for every integral form of rank ≤ 2 (Γ = SL_2(ℤ) or GL_2(ℤ), variant (T2′)–(T3′); the lattice condition is a union of Γ(N)-cosets: RankLaw Thm 1.1, 1.2);
(b) rank-two determinant systems over every imaginary quadratic O_K, and CV-systems in H_3(O_K) (Γ = SL_2(O_K), virtually special; ExponentEquationsInVirtuallySpecialGroupsAndBianchiCompletion Thm 2.6, Cor. 3.1);
(c) Λ = a finite product Λ_1 × ⋯ × Λ_s of rings from (a), (b): a Λ-scalar form of componentwise rank ≤ 2 splits into the factors (idempotents of Λ act on U, V, W, and f(e_iu, e_jv) = e_ie_jf(u, v) = 0 for i ≠ j). A system is solvable iff each projected system is. Example: H_3 × H_3, and H_3(ℤ) × H_3(ℤ[i]).
(d) the single commutator equation in class-two graph groups (Γ = SL_2(ℤ) acting on pairs, via SingleCommutatorEquationAndPluckerSections Thm 2).

## 4. The rank-two cell over every ring of S-integers

### Theorem 4.1 (sandwich)
Let O = O_{K,S} be the ring of S-integers of a number field K (S finite, containing the archimedean places). For one-term rank-two systems over O (determinant systems det(x_i, x_j) = c, det(x_i, g) = c, c ∈ O; equivalently, completion with a pinned identity block):

  LU(O) ≤ COMPL_2(O) ≤_T Exp(SL_2(O)).

Consequently COMPL_2(O) is decidable whenever finite systems of exponent equations over SL_2(O) are, and the law's converse in the rank-two cell reduces, for every number ring, to one question about the S-arithmetic group SL_2(O).

*Proof.* The left reduction: LU(O) ≤ COMPL_2(O) by the label gadgets (UnitCosetsAndRankTwoCompletion §4, built from the anchored gadgets of RankTwoCompletionAndTheUnitsOfTheRing §1, valid over every commutative ring).

For the right reduction we verify (T1), (T2) of Theorem 3.1 with X = O² and Γ = SL_2(O), which is finitely generated (S-arithmetic). O is a Dedekind domain with finite class group, finite quotients O/(c) for c ≠ 0, and finitely generated unit group O^× = μ × ⟨ε_1, …, ε_r⟩ (S-unit theorem). Lemmas 2.1, 2.2 and 2.5 of the Bianchi package hold verbatim for every Dedekind domain (their proofs use only projectivity of ideals and the class group), so (T1) holds: the orbits of nonzero vectors are the content ideals; for a variable in an equation with c ≠ 0 the content is one of the finitely many ideals dividing (c); otherwise it is replaced by a class representative.

*Torus elements.* For v with 𝔠(v) = 𝔞, write O² = 𝔞^{−1}v ⊕ N_v as in Lemma 2.2 there, and for u ∈ O^× let t_u = t_u^{(v)} act as u on 𝔞^{−1}v and u^{−1} on N_v. The computation of Lemma 2.2 shows det(t_ux, t_uy) = det(x, y), so t_u ∈ SL_2(O), t_uv = uv, and u ↦ t_u is a homomorphism. A direct computation gives t_s p_τ t_s^{−1} = p_{s²τ}, where p_τ(x) = x + τ det(v, x)v.

*Stabilisers.* As in Lemma 2.3 there, Γ_v = {p_τ : τ ∈ 𝔞^{−2}} ≅ (𝔞^{−2}, +), where 𝔞^{−2} is now a fractional O-ideal. If S has no finite place, 𝔞^{−2} is a lattice with ℤ-basis τ_1, …, τ_d and Γ_v = {p_{τ_1}^{a_1}⋯p_{τ_d}^{a_d}}. Otherwise choose s ∈ O^× ∩ O_K whose prime ideal support is the set of finite places in S, so O = O_K[1/s], and a fractional O_K-ideal 𝔟 with 𝔟O = 𝔞^{−2}. Then 𝔞^{−2} = ⋃_k s^{−2k}𝔟, and with a ℤ-basis τ_1, …, τ_d of 𝔟,

  Γ_v = { t_s^{−k} p_{τ_1}^{a_1}⋯p_{τ_d}^{a_d} t_s^{k} : k ∈ ℕ, a ∈ ℤ^d },

an exponent expression in which k is repeated.

*Transfer sets.* As in Lemma 2.4 there, P_v∖S(v, w, c)/P_w ≅ P_v∖Y with Y = {y : 𝔠(y) = 𝔠(w), det(v, y) = c}. For c ≠ 0, Y lies in one coset of 𝔞^{−1}v, P_v translates by c𝔞^{−2}v, and 𝔞^{−1}/c𝔞^{−2} is finite (O/(c) is finite); so S is a finite union of double cosets P_v g P_w, each an exponent expression by the stabiliser formula. For c = 0, y = λv with λ generating 𝔠(w)𝔞^{−1}; either there is none, or λ ∈ λ_0O^×. Pick g_0 with g_0w = λ_0v. Then gw = λ_0uv iff g ∈ t_u g_0 P_w, so

  S(v, w, 0) = ⋃_{ζ ∈ μ} t_ζ t_{ε_1}^{k_1}⋯t_{ε_r}^{k_r} g_0 P_w  (k ∈ ℤ^r),

again exponent-expressible. So (T2) holds, and Theorem 3.1 gives COMPL_2(O) ≤_T Exp(SL_2(O)). ∎

### Corollary 4.2
(a) O = ℤ or O_K with K imaginary quadratic: Exp(SL_2(O)) is decidable (virtually special), so COMPL_2(O) is decidable.
(b) For every other number ring O (O^× infinite, e.g. real quadratic O_K, ℤ[1/p]), SL_2(O) is not virtually special. So (a)'s route closes. But COMPL_2(O) is decidable as soon as Exp(SL_2(O)) is, and LU(O) is decidable (UnitCosetsAndRankTwoCompletion Prop. 4.1). **The rank-two cell over every number ring is now sandwiched between two concrete problems: the bottom one is decidable, the top one is a group-theoretic question.**
(c) Exp(SL_2(ℤ[1/p])) contains the exponent equations of the subgroup BS(1, p²) = ⟨diag(p, p^{−1}), T(1)⟩, whose Diophantine problem is open (reported open in Kharlampovich–Miasnikov arXiv 2502.09442, not opened here). So the top of the sandwich for ℤ[1/p] is at least as hard as exponent systems over a solvable Baumslag–Solitar group (exponent equations, not general equations).

## 5. What the decidable side needs, and can "virtually free" be weakened?

**Necessity of each hypothesis of Theorem 3.1 (each mechanism kills one).**
- *Binary atoms.* With two terms (M1), atoms are 4-ary relations f(x, y) + f(x′, y′) = c that are not unions of products of binary transfer constraints. The reduction to Γ breaks, and Robinson's identity pp-interprets the ring (ThreeMechanismsPhaseDiagram 1.1).
- *Tame group.* In rank ≥ 3 (M2), the pair group contains SL_3(ℤ), whose Diophantine problem is undecidable (Myasnikov–Sohrabi). The carrier construction is a computation in its Heisenberg radical (FixedSystemsInArithmeticGroupsAndMinimality, Thm 1). (T1), (T2) still hold, and (T3) fails.
- *Bounded transfer shapes.* Over ℤ_(p) or a field (M3), the stabiliser T(Λ) and the group SL_2(Λ) are not finitely generated. The unit-coset gadgets turn the c = 0 transfer set (the Borel subgroup, an affine group Λ^× ⋉ Λ with a rich unit group) into a ring. (T2) and (T3) fail.

**Weakening "virtually free".** Yes. The decidable side needs only (T3): decidable exponent systems with repeated variables. Every finitely generated virtually special group has them (Bianchi package Thm 1.3), and Bianchi groups are virtually special but not virtually free. Intrinsically, for S-integers the whole cell is governed by Exp(SL_2(O)) (Thm 4.1). Two weaker-looking conditions are *not* sufficient as stated:
- "SL_2(Λ) contains no non-virtually-abelian solvable subgroup" (the Borel criterion's hypothesis). It holds exactly when Λ^× is finite, but finiteness of units is not necessary for decidability: ℤ_p (p-adic integers) has infinite units and decidable COMPL_2 (UnitCosets Cor. 3.4, Ax–Kochen–Ershov). Whether it is necessary among finitely generated rings is exactly the open real quadratic / ℤ[1/p] question.
- "Rational transfer sets." These hold over real quadratic O_K: the stabilisers are ℤ², and the c = 0 set is a coset of the finitely generated Borel subgroup. Rational constraint equations over the Hilbert modular group are not known to be decidable.

**Is "finite units + rank 2 + one value per equation" exactly what is needed?** For the decidable side it suffices over number rings via Theorem 4.1 + virtual specialness: finite units ⟺ O ∈ {ℤ, imaginary quadratic} ⟺ the Bianchi/modular route works. The law predicts it is *not* necessary: the predicted dividing line is LU(Λ), not finiteness of Λ^×. For the predicted decidable cells with infinite units (ℤ[1/p], real quadratic), a proof must use the free coordinates (the barrier of UnitCosetsAndRankTwoCompletion Prop. 4.1), i.e. go through SL_2(O) as in Theorem 4.1.

## 6. Class-two groups: the scalar-ring form, and the vector-valued boundary

**Corollary 6.1.** Let G be a finitely generated class-two group whose commutator map f : G/Z × G/Z → γ_2 is scalar over Λ = R(f) (γ_2 ⊗ ℚ a cyclic Λ ⊗ ℚ-module, after removing torsion), with Λ-rank ρ.
- ρ ≥ 3 over Λ = ℤ: one fixed universal CV system (γ_2 ≅ ℤ, h(G/Z) ≥ 4: round-1 OneCommutatorSystemsInClassTwoGroups Thm 3, OneCommutatorSystemsAndFibres 1.1).
- ρ = 2 over Λ = ℤ, an imaginary quadratic ring of integers, or a finite product of these: CV-systems decidable (round-1 Thm 2; Bianchi package Cor. 3.1; §3(c)).
- ρ = 2 over Λ ⊇ a real quadratic order or a ring with infinite units: open; the law predicts decidability for f.g. Λ (LU decidable), and the Borel criterion predicts undecidability. H_3(O_K) with K real quadratic is the cleanest test.

The Plücker conjecture of round 1 fails exactly because it computed ranks over ℤ (Bianchi package Cor. 3.3).

**Vector-valued maps.** For f with W not cyclic over R(f) (free class-two groups N_{r,2}, graph groups, Roman'kov's group, G_λ), a one-term atom f(x, y) = c is a system of scalar equations in one pair. Then universality can come from M1 hidden inside one atom (G_λ: one equation, two unknowns, universal; SingleCommutatorEquationAndPluckerSections Thm 1). The decidable examples (N_{r,2}, graph groups) are those in which every nonzero named value confines the pair to a rank-2 scalar sub-interface: x ∧ y = c ≠ 0 pins the plane of c. We do not have an intrinsic criterion for the vector-valued case. The natural candidate, *every nonzero named value c has a fibre {(x, y) : f(x, y) = c} contained in a scalar sub-interface of rank ≤ 2 over its ring of scalars, and the zero relations are coordinate*, is stated as a question.

## 7. The pp-interpretation dichotomy in the settled cells

In every settled universal cell the interface pp-interprets the ring Λ itself, not merely some ring: rank ≥ 3 (Shitov's gadgets interpret Λ), two terms (Robinson), ℚ and fields (unit gates, |k| ≥ 8), every ℤ_(p) and semilocal ℤ_S (unit cosets 1 + 2qΛ), 3-tensors of rank 2 (TensorRankTwoCompletionIsUndecidable), Heisenberg groups with ρ ≥ 3. So in every settled cell, CSP_t(𝔐) is either decidable or polynomial-time equivalent to POLY(Λ). There is no intermediate behaviour, and the decidable cells are exactly those where the reduction of Theorem 3.1 lands in a tame group. A cell with decidable POLY(Λ) (ℤ_p, ℝ, finite fields) can still carry a product read-out. There the read-out shows up as hardness (∃Th-completeness, NP-completeness), not undecidability.
