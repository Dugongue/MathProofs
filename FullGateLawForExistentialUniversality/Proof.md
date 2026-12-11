# Proofs for the full-gate law

Notation as in the README. "pp" means positive-primitive: ∃ followed by a conjunction of atomic formulas. A pp-interpretation translates pp-formulas of the interpreted structure into pp-formulas of the interpreting one: unknowns become tuples of unknowns in the domain D, equality becomes the pp-relation E, and each atomic formula becomes the pp-preimage of its graph. Existential quantifiers and conjunctions are absorbed. This translation is computable from the finitely many defining formulas, and it preserves truth.

## 1. Torsion removal

**Lemma 1.1.** Let 𝒢 = (A, B, C; +, +, +, f) be a full integral gate. There are an integer N ≥ 1, pp-definable (in 𝒢, without parameters) subgroups A′ = NA, B′ = NB, and a finitely generated free subgroup C′ ≤ C such that f(A′ × B′) ⊆ C′, the groups A′ ≅ ℤ^m and B′ ≅ ℤ^n are free, and the restriction g = f|_{A′ × B′} : ℤ^m × ℤ^n → C′ ≅ ℤ^p is an integral bilinear map with g ≠ 0.

*Proof.* Write A = F_A ⊕ T_A and B = F_B ⊕ T_B with F free and T finite. Let a_1, …, a_k and b_1, …, b_l generate A and B. Then f(A × B) lies in the subgroup C_0 = ⟨f(a_i, b_j)⟩ of C, which is finitely generated, C_0 = F_0 ⊕ T_0. Let N be a common multiple of the exponents of T_A, T_B and T_0. Then NA = NF_A is free, NB = NF_B is free, and f(NA × NB) ⊆ N²C_0 ⊆ NC_0 = NF_0, which is free. Put C′ = NC_0. The set NA = {x : ∃t (x = t + ⋯ + t)} is pp-definable using +_A, and so is NB. Finally f ⊗ ℚ ≠ 0 gives a, b with f(a, b) of infinite order, and then g(Na, Nb) = N² f(a, b) ≠ 0. ∎

C′ itself need not be pp-definable. It is not needed: only right-hand sides from C′ will occur.

## 2. Theorem U

**Manin 7.2 (proved; BilinearDiophantineUndecidability).** For every nonzero integral bilinear map g : ℤ^m × ℤ^n → ℤ^p, the problem of deciding whether a finite system Σ_{i,j} a^{(q)}_{ij} g(u_i, v_j) = c_q (q = 1, …, s; a^{(q)}_{ij} ∈ ℤ, c_q ∈ ℤ^p) has a solution u_i ∈ ℤ^m, v_j ∈ ℤ^n is undecidable. By its proof it is Σ⁰₁-complete, so H10(ℤ) reduces to it.

*Proof of Theorem U.* Fix the pp-interpretation of 𝒢 in M, with parameters b̄. Fix N, A′, B′, C′ and g as in Lemma 1.1, and fix ℤ-bases of A′, B′, C′. Choose elements of M representing the basis vectors of C′; together with b̄ these are the parameters. Given a g-system S, write the following pp-sentence σ_S of 𝒢:

∃u_1 … u_I ∈ A ∃v_1 … v_J ∈ B ∃w_{ij} ∈ C ∃s_i ∈ A ∃t_j ∈ B ( ⋀_i u_i = N s_i ∧ ⋀_j v_j = N t_j ∧ ⋀_{i,j} w_{ij} = f(u_i, v_j) ∧ ⋀_q Σ⁺ a^{(q)}_{ij} w_{ij} = c_q + Σ⁻ |a^{(q)}_{ij}| w_{ij} ).

Here Σ⁺ runs over positive coefficients and Σ⁻ over negative ones. Multiples are written as repeated sums, and c_q is written as an integer combination of the basis parameters of C′ (again moved to the correct side). Every conjunct is an atomic formula of 𝒢 or a pp-formula built from +. So σ_S is pp, and it holds in 𝒢 iff S is solvable: the u_i range exactly over A′ and the v_j over B′, and on A′ × B′ we have f = g. Translating σ_S through the interpretation gives a pp-sentence of (M, b̄, basis parameters). The map S ↦ translation is computable. ∎

**Remark 2.1 (what is not needed).** M need not be computable, need not be a ring, and need not interpret one. C need not be finitely generated: the trap law (Prop R4) uses C = a whole field. No ring of scalars and no e-interpretation of rings of integers is used. The undecidability enters only through Manin 7.2. That theorem in turn rests on Koymans–Pagano, so the arithmetic input is the same as in GMO Theorem 1.10 plus Koymans–Pagano. The route avoids GMO's construction of the ring of scalars.

## 3. Theorem P

FixedObjectUniversalityForDecisionProblems, Theorem A, proved there modulo the compiler of the 7.2 proof, gives the following. For every integral g with g ⊗ ℚ ≠ 0 there is one fixed g-system pattern Π with coefficients 0, ±1, all right-hand sides fixed except two, which are e·γ_1 and n·γ_2 for fixed γ_1, γ_2 ∈ ℤ^p. Π is solvable iff n ∈ W_e. Apply the translation of §2 to Π, keeping the two variable right sides as free variables s, t of sort C. This gives a pp-formula φ(s, t; parameters) of M with M ⊨ φ(e·p_1, n·p_2) ⟺ n ∈ W_e, where p_1 and p_2 are the images of γ_1 and γ_2 in C′ ⊆ C. ∎

## 4. Theorem T

Let φ, Q, p_1, p_2, b̄ witness programmability. If p_2 had finite order h, the right side would not change when n is replaced by n + h, while some W_e (say {0}) separates 0 from h. So p_2 has infinite order and the elements n·p_2 (n ∈ ℕ) are pairwise distinct. Choose representatives d_n ∈ D ⊆ M^k of n·p_2 and r_e ∈ D of e·p_1. Consider the partitioned formula ψ(x; y) := φ̃(y, x; b̄), where φ̃ is the translated formula on representatives. Let F be any finite subset of {d_n : n ∈ ℕ}, say F = {d_n : n ∈ F_0}, and let F′ ⊆ F with index set F_0′. Since F_0′ is finite it equals W_e for some e. Then ψ(M; r_e) ∩ F = F′. So ψ shatters arbitrarily large finite sets, and M has the independence property. ∎

The listed NIP classes are classical: stable theories (modules, by Baur–Monk; free groups, by Sela; ACF and SCF; free projective planes, by Hyttinen–Paolini as used in ConfinementAndTheConcurrenceWall), o-minimal theories, Presburger arithmetic, p-adically closed fields, and Henselian valued fields of residue characteristic 0 (Delon).

**Corollary 4.1 (gate-free undecidability exists).** Let S be a set of primes, and let G_S = ℤ[1/p : p ∈ S] in the language (+, 0, 1). It is a module, so it is stable, so it is not programmable and (by Theorems U, P) pp-interprets no full integral gate. Yet its existential theory computes S: p ∈ S iff ∃y (p·y = 1). Taking S c.e. and Σ⁰₁-complete makes Th_∃(G_S) Σ⁰₁-complete. So *Σ⁰₁-completeness is not a gate invariant*; programmability is the right notion of universality. (This example is the adversarial note of the cross-run map; the gate conclusion is new.)

## 5. Theorem D

Let M be a full interface whose multi-additive maps of arity ≥ 2 are all rationally zero.

*Step 1 (finite values).* A multi-additive F : A_1 × ⋯ × A_r → A_0 with generators of each A_i has its values in the subgroup generated by the values on generator tuples. By hypothesis these values are torsion, so that subgroup is a finitely generated torsion group, hence finite. Let N be a common multiple of the exponents of these finite groups over all F, and of the torsion subgroups of all sorts.

*Step 2 (dependence on residues).* For x_1′ = x_1 + N y we have F(x_1′, x_2, …) = F(x_1, x_2, …) + N·F(y, x_2, …) = F(x_1, …). The same holds in every argument, so F factors through ∏ A_i/NA_i, a finite group. Homomorphisms h : A_i → A_j map NA_i into NA_j, so reduction mod N commutes with all operations.

*Step 3 (normal form).* Take a pp-sentence ∃x̄ ⋀_k (t_k = t_k′), with constants as parameters. Each term is built from variables, constants, +, homomorphisms and the maps F. Fix a residue vector ρ ∈ ∏ A_{s(x)}/NA_{s(x)} for the unknowns; there are finitely many. Under x ≡ ρ, the value of every subterm whose head symbol is some F is a fixed element κ(ρ), computable from ρ by Step 2 (by recursion on the term: its arguments' residues are computable from ρ). So every term equals L(x̄) + κ_t(ρ), where L is a ℤ-combination of homomorphic images of the variables. Each equation becomes a linear equation over finitely generated abelian groups, plus the congruence x ≡ ρ (mod N), i.e. x = ρ̃ + N y with y a new unknown. Systems of linear equations over finitely generated abelian groups with given presentations are decidable by Smith normal form. The sentence holds iff some ρ gives a solvable linear system.

*Step 4 (definable sets).* For fixed ρ the solution set of the linear system is a coset of a subgroup of the product of sorts. A projection of a coset is a coset. So every pp-definable set is a finite union of cosets. ∎

## 6. Theorem F

(iv) ⇒ (iii): let F have arity r ≥ 2 and a value F(a_1, …, a_r) of infinite order. Then (x, y) ↦ F(x, y, a_3, …, a_r) is biadditive on A_1 × A_2 with values in A_0, and its value at (a_1, a_2) has infinite order. Its graph is pp-definable with parameters a_3, …, a_r. The sorts with their additions are basic. So M pp-interprets a full integral gate.
(iii) ⇒ (i) is Theorem P. (i) ⇒ (ii) holds because W_e-membership reduces to the pp-theory. (ii) ⇒ (iv) is the contrapositive of Theorem D. ∎

## 7. Propositions R (recoveries)

**R1 (interface degree).** A polynomial map P : ℤ^m → ℤ^n of degree d is a sum of multi-additive pieces. Its degree-2 polarisation B(x, y) = P(x + y) − P(x) − P(y) + P(0) is pp-definable from P and +. If P has degree exactly 2 over ℚ, B ≠ 0 over ℚ, and Theorem U applies. If deg P ≤ 1, P is affine and Theorem D applies. This is InterfaceDegreeLaw's dichotomy; that package's complexity statement (degree 1 in P) is not recovered here.

**R2 (GMO Theorem 1.1, both directions).** Let A be a ring, possibly nonassociative and nonunital, finitely generated as an abelian group, in the language of rings with constants. If A² is finite, the products are torsion, so Theorem D gives decidability. If A² is infinite, then not all products are torsion: otherwise A² would be generated by finitely many torsion products f(a_i, a_j) of generators and would be finite. So multiplication is a full integral gate on (A, A, A), and Theorem U gives undecidability. This is GMO's dichotomy, with the undecidable side through Manin 7.2 instead of a ring of integers.

**R3 (class-two nilpotent groups).** Let G be a finitely generated class-2 group that is not virtually abelian. Z(G) = ⋂_i C_G(g_i) for generators g_i is pp-definable. The relation x ∼ y ⟺ ∃z (z ∈ Z(G) ∧ x = yz) is pp, and G/Z(G) is a finitely generated abelian group whose addition is induced by multiplication. In class 2 the commutator [x, y] depends only on the classes of x and y and is biadditive into Z(G). If every commutator were torsion, G′ = ⟨[g_i, g_j]⟩ would be a finitely generated torsion abelian group, hence finite. A finitely generated group with finite G′ has finite conjugacy classes (x^G ⊆ xG′), so it is an FC-group, so its centre has finite index and it is virtually abelian. That is a contradiction. So (G/Z, G/Z, Z(G); commutator) is a full integral gate, and Theorems U and P give a fixed universal system of equations with constants. The general nilpotent case needs the second-centre argument of FixedSystemUniversalityInNilpotentGroups.

**R4 (trap law in every ring).** Let R be any ring (associative or not, unital or not, any characteristic), and let M expand (R; +, ·). If Γ ≤ (R, +) is a pp-definable finitely generated subgroup such that some product γγ′ (γ, γ′ ∈ Γ) has infinite additive order, then (Γ, Γ, R; +, +, +, ·) is a full integral gate. By Theorems U and P, the pp-theory of M with parameters is Σ⁰₁-hard and M is programmable. For K a field of characteristic 0 and Γ infinite, γ·γ ≠ 0 has infinite order for any γ ≠ 0. This is DiscreteTrapLaw Theorem A(2), obtained without the order O_Γ and without number fields. In characteristic p no element has infinite additive order. This is the source's Frobenius exception, seen as the absence of a gate.

**R5 (ignition depth bound).** If M interprets a full integral gate by Σ_n formulas (domain, equivalence and graphs all Σ_n), the translation of §2 sends pp-sentences of the gate to Σ_n sentences of M, because ∃ and ∧ preserve Σ_n. So ι(M) ≤ n. In (ℕ; +, |), lcm(a, b) = c is Π_1-definable (a | c ∧ b | c ∧ ∀d (a | d ∧ b | d → c | d)). Then x(x + 1) = lcm(x, x + 1) for x ≥ 1 gives squares and, by polarisation, products by a Σ_2 formula. ℤ is pp-interpreted as differences. So the multiplication gate is Σ_2-interpretable and ι ≤ 2. Lipshitz's theorem (the existential theory of (ℤ; +, |) is decidable) gives ι ≥ 2. So ι(ℕ, +, |) = 2 = gate depth, as in IgnitionDepth.

**R6 (no fixed universal configuration in free planes; affine ceiling).** Free projective planes and modules are stable (§4), so Theorem T applies. This recovers ConfinementAndTheConcurrenceWall's absence of a wall in free planes in the "no fixed universal object" form. Their linear-time decidability is not recovered. It also recovers the affine ceiling (FixedObjectUniversality Theorem C) in the "no fixed universal object" form.

## 8. Necessity: what fails and what is conjectured

- For Σ⁰₁-completeness, necessity fails for modules (Corollary 4.1), for unary algebras (ExistentialTrichotomy Theorem 4), and for structures of minimal degree (ExistentialTransmissionTheorem 4.1).
- For programmability and arbitrary relations, consider (ℕ; S, U) with U = {(e, n) : n ∈ W_e}. It is programmable by the atomic formula U. We do not know whether it pp-interprets a full integral gate. We conjecture that it does not, and it then shows that "algebraic" must be in the hypothesis of Conjecture G.
- Conjecture G is supported by every settled cell of bilinear interfaces. These are rank ≤ 2 one-term (decidable, no gate: the confinement to SL_2(ℤ) leaves no output addition) versus rank ≥ 3 (gate by move 2). Others are 3-tensors, cyclic-γ_2 class-two CV-systems, free N_{r,2} CV-systems (decidable), untwisted split families, and the triple-product dichotomy on 3-manifolds (CupProductGatesOnThreeManifolds). Its first test is the alternating two-edge path (λ* = 0). The conjecture predicts that it is decidable unless a gate is found.

## 9. Adversarial checks run on the law

1. *ℕ with signs.* (ℕ; +) is not a group, so a full gate is not available, and PositivityKillsTheProductReadout's decidable linear read-out on ℕ is consistent. A signed second term gives ℤ-differences, a gate appears, and the source finds universality.
2. *Fields.* (ℝ; +, ×) has a nonzero bilinear map ℝ × ℝ → ℝ but no finitely generated sorts. It is o-minimal and not programmable. So the f.g. hypothesis on A, B cannot be dropped. ℚ pp-interprets ℤ (Bhargava–Burungale), so it has a full integral gate: consistent.
3. *Bounded problems.* A box gives no group, so there is no gate. Bounded problems are decidable, which is consistent with the adelic compactness law.
4. *Virtually free groups.* SL_2(ℤ) has decidable equations (Diekert–Elder). If it pp-interpreted a full gate, Theorem U would contradict that. So SL_2(ℤ) pp-interprets no full integral gate, which is an unconditional nonexistence statement obtained for free.
5. *Rank-2 completion over ℤ[1/p].* The gate law converts the open cell into a question: does the one-term rank-2 interface over ℤ[1/p] pp-define addition on values? It makes no prediction beyond that. This is honest: move 3 needs units that generate the ring additively, and S-units do not do so boundedly (UnitDilationLaw).
