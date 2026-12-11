# Proofs

## 0. Setting

Structures M are many-sorted, in a finite or computable relational language, possibly with named constants. A *pp-formula* is ∃ȳ ⋀ (atomic). Th_pp(M) is the set of pp-sentences true in M (the Diophantine problem of M). For the incidence problems of the concurrence wall we also allow ≠ and negated atoms (existential formulas); we write Th_∃ and speak of e-interpretations. Everything below holds verbatim for that variant unless stated.

A *pp-interpretation* of M in N with parameters c̄ consists of, for each sort of M, a pp-definable set D ⊆ N^k and a pp-definable equivalence relation E on D, and for each basic relation of M a pp-definable E-invariant relation, such that the quotient structure is isomorphic to M. (Garreta–Miasnikov–Ovchinnikov call this an e-interpretation; transmission: Th_pp(M) ≤_m Th_pp(N, c̄), ExistentialTransmissionTheorem Lemma 0.1.)

**Levels.**
- M is *affine* (level A) if it is pp-interpretable with parameters in a module (a module over some ring R, in the language (+, 0, scalar multiplications by elements of R)).
- M is *coordinatised* (level C) if it pp-interprets, with parameters, an infinite finitely generated commutative ring, or (incidence case) a field K with Th_∃⁰(K) undecidable.
- M is *free* (level M) if it is not affine, its pp-theory with parameters is decidable, and it pp-interprets no infinite finitely generated ring.

C implies undecidability (ExistentialTransmissionTheorem Thm 1(b), from Koymans–Pagano). So C and M are disjoint, and A and M are disjoint by definition. Level A can overlap C only through the module's own ring (a module over an undecidable ring); in every case below the module is ℤ^n or a vector space over a decidable field.

## 1. Theorem 1 (affine ceiling)

**Lemma 1.1.** Let N be an R-module and φ(x̄) a pp-formula in the module language with parameters from N. Then φ(N) ⊆ N^n is empty or a coset of a subgroup of N^n.

*Proof.* φ is ∃ȳ ⋀_i (Σ_j r_ij x_j + Σ_k s_ik y_k = c_i). The solution set of the system in N^{n+m} is empty or a translate of the solution set of the homogeneous system, which is a subgroup. A projection of a coset is a coset of the projected subgroup. ∎

**Lemma 1.2 (transport).** Let M be pp-interpretable in N with parameters. For each sort s of M there is an abelian group G_s and a bijection of the sort with a coset (a G_s-torsor) such that every pp-definable relation of M, in particular every basic relation, is empty or a coset of a subgroup of the corresponding product of the G_s.

*Proof.* The domain D_s is a coset d + H (Lemma 1.1). E_s ⊆ D_s × D_s is a coset containing the diagonal, hence E_s − (d, d) is a subgroup of H × H containing the diagonal of H; so E_s = {(x, x′) : x − x′ ∈ K_s} with K_s = {h : (h, 0) ∈ E_s − (d, d)} a subgroup of H. The sort is the torsor D_s/E_s ≅ d + H/K_s; put G_s = H/K_s. A pp-definable relation of M pulls back to an E-saturated pp-definable subset of a product of D's, a coset by Lemma 1.1; its image in the product of the quotients is a coset of the image subgroup. ∎

**Theorem 1.** Let M be affine, via a module N.
(a) Every pp-definable relation of M is a coset in the transported group structure (Lemma 1.2).
(b) Let φ(x̄) be a pp-formula of M and let m ↦ ā(m), ℤ^d → M^n, be a marking that is affine in the transported coordinates (for instance, integer right sides entering linear equations of a module). Then {m ∈ ℤ^d : M ⊨ φ(ā(m))} is empty or a coset of a subgroup of ℤ^d. In particular every slice R_e = {n : M ⊨ φ(ā(e, n))} is empty or an arithmetic progression (possibly a single point or all of ℤ), uniformly computable from e; so no fixed pp-formula of M has the sets W_e as its slices.
(c) Th_pp(M, ā) reduces to solvability of linear systems over N with parameters; for N = ℤ^n (or any finitely presented abelian group) this is in P (Smith normal form; Kannan–Bachem).

*Proof.* (a) is Lemma 1.2. (b) The preimage of a coset under an affine map of abelian groups is empty or a coset. A coset of a subgroup of ℤ² meets each vertical line in an empty set or a coset of a subgroup of ℤ, and from generators of the subgroup and a base point this slice is computable from e. If the slices were all the W_e, the halting set would be decidable. (c) A pp-sentence of M translates (through the interpretation) into a pp-sentence of N, i.e. a linear system. ∎

This is the general form of the affine ceiling of FixedObjectUniversalityForDecisionProblems (Thm C), which treated affine interfaces over ℤ and ℕ.

## 2. Theorem 2 (section test)

**Theorem 2.** Let M be affine and R ⊆ S_1 × S_2 a pp-definable binary relation between two sorts. For a ∈ S_1 put R_a = {b : (a, b) ∈ R}. Then any two nonempty sections R_a, R_{a′} are either equal or disjoint.

*Proof.* By Lemma 1.2, R = (g_1, g_2) + H for a subgroup H ≤ G_1 × G_2 (in torsor coordinates). Put K = {h_2 : (0, h_2) ∈ H}. If R_a ≠ ∅, pick b ∈ R_a; then R_a = b + K, since (a, b′) ∈ R ⇔ (0, b′ − b) ∈ H. So every nonempty section is a coset of the same subgroup K, and two cosets of one subgroup are equal or disjoint. ∎

**Corollary 2.1 (non-affine structures).** The following are not affine.
1. *One-term pairing structures.* For a domain A and r ≥ 1, let P_r(A) have two sorts A^r and relations R_c = {(u, v) : u·v = c}, c ∈ A (plus any constants). The relation R_0 has sections u^⊥ (u ≠ 0) and A^r (u = 0); for r = 1 these are {0} and A. They meet in 0 and differ.
2. *Projective planes.* The incidence relation of any projective plane: the point sets of two distinct lines meet in one point and differ.
3. *(ℤ, +, <)* (sections of < are nested half-lines) and *(ℤ, +, |)* (sections 2ℤ, 3ℤ meet in 0 and differ).
4. *Groups with a pp-definable power constraint.* If x ∈ ⟨y⟩ is pp-definable in a group G with two distinct infinite cyclic subgroups, its sections ⟨a⟩ ≠ ⟨b⟩ meet in 1 and differ.

*Proof.* Theorem 2. ∎

The test is invariant: it only uses that M is pp-interpretable in a module, so it cannot be evaded by re-coordinatising.

**Remark 2.2 (the naive Zilber analogy fails at the pp level).** In model theory, "locally modular" or "one-based" for a group means, roughly, that definable sets are Boolean combinations of cosets (Hrushovski–Pillay). Corollary 2.1(1) shows that every one-term bilinear structure of rank ≥ 1, including all the decidable cells (rank 1 and rank 2 over ℤ, imaginary quadratic rings), fails even the pp-coset property. So the decidable side of the rank threshold is not the "linear" level. The analogy must be with the region where the trichotomy fails.

## 3. Proposition 3 and the placement table

**Proposition 3.** Each of the following is in level M.
(i) P_1(ℤ) and P_2(ℤ), with integer constants.
(ii) (ℤ, +, |) and (ℤ, +, <), with integer constants.
(iii) Every open projective plane, for pp/e-interpretations **without parameters**.

*Proof.* Non-affine: Corollary 2.1.

Decidable. (i) P_1(ℤ): every equation xy = c with c ≠ 0 has finitely many solutions, and xy = 0 means x = 0 or y = 0; a pp-sentence is decided by finite branching on the variables that occur in an equation with nonzero right side (they have finitely many values; substituting them leaves linear divisibility conditions and zero-patterns) — a direct finite search. P_2(ℤ): RankLawForIntegralBilinearForms Thm 1.1 (standard pairing), modulo Diekert–Elder (arXiv 1701.03297, Thm 14.2), and RankTwoIntegerMatrixCompletionIsDecidable. Constants are pinned by one-term equations against e_1, e_2, so parameters add nothing. (ii) Integer linear programming (Presburger) and Lipshitz's theorem on ∃Th(ℤ, +, |) (cited by name). (iii) Hyttinen–Paolini (arXiv 1811.03351, Cor. 1.4): the theory of open projective planes is complete and decidable, so the parameter-free existential theory is decidable; explicitly it is the 3-core test (ConfinementAndTheConcurrenceWall, Thm B).

No infinite f.g. ring. If M pp-interprets such a ring with parameters ā, then Th_pp of the ring reduces to Th_pp(M, ā) (transmission), and the former is undecidable (ExistentialTransmissionTheorem Thm 1(b), Koymans–Pagano). This contradicts decidability with parameters in (i), (ii), and parameter-free decidability in (iii) for parameter-free interpretations. ∎

For (iii) with parameters we do not claim decidability of the existential theory of π_4 with named elements, so the statement is restricted.

### Placement table

| cell | level | governing object | source |
|---|---|---|---|
| affine interfaces (one argument constant), over ℤ or ℕ | A (ℤ), semilinear (ℕ) | ℤ-module | FixedObjectUniversality Thm C; Theorem 1 |
| one-term rank 1 over every domain | M (ℤ); decidable | — | Prop 3 |
| one-term rank 2 over ℤ, every integral form; imaginary quadratic O_K | M | SL_2(ℤ) virtually free; SL_2(O_K) virtually special | RankLaw 1.1; Bianchi package (modulo Lohrey–Zetzsche, Wise) |
| one-term rank 2 over ℚ, ℤ_(p) (p ≥ 11), fields with ≥ 8 elements | C | Borel K^× ⋉ K (affine group of the field) | RankTwoCompletionAndTheUnitsOfTheRing; UnitCosets |
| one-term rank 2 over ℤ[1/p], real quadratic O_K | **open** | Borel contains BS(1, p²), resp. a Sol lattice | ExponentialUnitEquationsInsideRankTwoCompletion; OrderRelationsAndClosedRoutesForSIntegerCompletion; Conj 5 |
| one-term rank ≥ 3 over ℤ; 3-tensors of rank 2; two-edge path; triangle | C | SL_3(ℤ) ⊃ H_3(ℤ); block gates | RankLaw 2.1; TensorRankTwo; TwoEdgePath; DualPairing |
| two-term systems, any rank | C | ring itself (Robinson's identity) | ThreeMechanismsPhaseDiagram 1.1 |
| CV-systems: H_3(ℤ), H_3 × H_3, N_{r,2} | M (decidable) | rank-2 commutator pairing | OneCommutatorSystems packages |
| CV-systems in H_5(ℤ); DP of every f.g. non-virtually-abelian nilpotent group | C | Mal'cev ring | FixedSystemUniversalityInNilpotentGroups; GMO |
| equations in virtually free / hyperbolic groups | M | free / hyperbolic | Diekert–Elder; Dahmani–Guirardel |
| equations in SL_n(ℤ), n ≥ 3 | C | H_{2n−3}(ℤ) | FixedSystemsInArithmeticGroupsAndMinimality; Myasnikov–Sohrabi |
| point–line schemes, point-degree ≤ 2, any infinite plane | trivial (PLS test) | none (open configurations) | ConfinementAndTheConcurrenceWall Thm A |
| point–line schemes, any degree, open/free plane | M | free plane | ConfinementAndTheConcurrenceWall Thm B |
| point-degree 3, P²(K), K with undecidable Th_∃⁰ (ℚ, number fields modulo H10) | C | the field, via Desargues/Pappus (Hilbert coordinatisation) | DesarguesForcing Thm B; FieldClassification |
| point-degree 3, P²(K), K algebraically closed or real closed | decidable, coordinatised by a field with decidable Th_∃ | the field | FieldClassification |
| fixed matroids, fixed CW pairs, fixed lattices with partial Gram data | C (fixed universal object) | the ring, via the bilinear interface | FixedMatroidUniversality; FixedObjectUniversality Thm B |

The last-but-one row shows that "coordinatised" must be read relative to the coordinate field: over ℂ or ℝ the wall is still the passage to field behaviour, but the field's existential theory is decidable (∃ℝ, Hilbert's Nullstellensatz). The decision-theoretic trichotomy is therefore: A, M, and C(K) where the complexity of C(K) is that of Th_∃⁰(K).

## 4. Theorem 4 (no trichotomy for arbitrary Diophantine structures)

**Theorem 4.** There is a structure A = (ℕ, 0, S, f) whose domain and basic relations are Diophantine subsets of ℤ (so A is pp-definable in (ℤ, +, ×)), whose pp-theory is Σ⁰₁-complete, and which interprets no (ℤ, +, ×) with first-order formulas and parameters.

*Proof.* Take A_H of ExistentialTransmissionTheorem Theorem 4.2: f computable and injective, pe theory Σ⁰₁-complete, Th(A_H, ā) ≤_T 0″ for every ā by Gaifman locality, so no first-order interpretation of (ℤ, +, ×), whose theory is not arithmetical. The graphs of S and f are decidable sets, hence Diophantine (MRDP), and ℕ is Diophantine in ℤ (four squares). So A_H is pp-definable in (ℤ, +, ×). ∎

So within the structures pp-definable in arithmetic itself there are undecidable problems with no interpreted ring, just as Hrushovski's construction gives strongly minimal sets that are neither locally modular nor field-like. Any trichotomy must restrict the relations, e.g. to algebraic (bounded-degree polynomial) relations; Conjecture 5 restricts to bilinear fibres. The unary algebra A_H is not algebraic in this sense: f is not a polynomial map.

## 5. Conjecture 5 (trichotomy for algebraic interfaces)

An *algebraic interface* over a ring of S-integers O is a structure whose sorts are O^{r_i}, whose basic relations are fibres {(u, v) : B(u, v) = c} of finitely many O-bilinear maps B with values in O^k, together with named constants and (optionally) ≠.

**Conjecture 5.** Every algebraic interface is in exactly one of A, M, C. It is in A iff every bilinear map has one argument ranging over a finite set of constants. It is in C iff it pp-interprets O, and then it has a fixed universal object. In particular, no algebraic interface has an undecidable pp-theory without pp-interpreting an infinite ring.

*Evidence.* Every settled cell in the table of §3 obeys it; the decidable cells are all in M (Prop 3 and the cited decidability results), the undecidable ones all in C (by explicit pp-interpretations in the cited packages). The "A iff" clause holds by Theorem 2 in one direction (any genuinely bilinear fibre R_0 with both arguments free fails the section test when both sorts carry a nonzero pairing value 0 with non-equal sections), and by FixedObjectUniversality Thm C in the other.

*Where it could fail.* (1) Rank-two one-term interfaces over ℤ[1/p] and real quadratic rings (§3, open row): their lower bound contains exponent equations with order constraints, their upper bound equations in SL_2(ℤ[1/p]), above the open DP(BS(1, p²)). A proof that this cell is undecidable by a non-interpretational argument would refute the last sentence of the conjecture. (2) Twisted split families over ℤ (UntwistedSplitInterfacesAreDecidable, §4): reduced to rational-constraint equations over GL_2(ℤ[1/M]). Both failure modes lie in the same group, SL_2 over a ring with infinitely many units, whose Borel subgroup is solvable and not virtually abelian. At the first-order level, Ershov–Noskov–Romanovskii put exactly such groups on the undecidable side.

## 6. Self-check

- Lemma 1.2: the equivalence relation is pp-definable and a coset containing the diagonal; that it is then a congruence of the subgroup structure uses only that a coset containing all (x, x) for x in a coset d + H, translated by (d, d), contains the diagonal of H, hence is a subgroup containing Δ_H. Checked.
- Theorem 2 needs nothing about definability of a, a′.
- Prop 3(i): the rank-1 decision procedure is crude but correct: variables in an equation with right side c ≠ 0 range over divisors of c; after substitution every remaining equation is xy = 0, x·d = c′ (a divisibility condition on one variable, or a constant test) or a constant; a conjunction of "x ∈ {0} ∪ ..." and "d | c′"-type conditions with zero-patterns is decided by trying x = 0 or x ≠ 0 for each variable in a zero-equation.
- Prop 3(iii) is stated without parameters only.
- Corollary 2.1(4) is a side remark; the main uses are (1)–(3).
