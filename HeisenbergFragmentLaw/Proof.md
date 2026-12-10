# The Heisenberg fragment law: proofs

Status: informal, not independently audited.

## 0. Conventions

R is a commutative ring with 1, given with a computable presentation. H_3(R) is the group of matrices

  (α, β, γ) := [[1, α, γ], [0, 1, β], [0, 0, 1]],  α, β, γ ∈ R,

with product (α, β, γ)(α′, β′, γ′) = (α + α′, β + β′, γ + γ′ + αβ′). Put a = (1, 0, 0), b = (0, 1, 0), z = (0, 0, 1), and for c ∈ R write a^c = (c, 0, 0), b^c = (0, c, 0), z^c = (0, 0, c). For x = (α, β, γ) let x̄ = (α, β) ∈ R². Then

  [x, y] := xyx^{−1}y^{−1} = z^{ω(x̄, ȳ)},  ω((α, β), (α′, β′)) = αβ′ − βα′,

and the centre is Z = {z^c}. In particular [x, b] = z^{α_x}, [x, a] = z^{−β_x}, [x, ab] = z^{α_x − β_x}, [a, y] = z^{β_y}.

**Atoms.** A *commutator atom* is an equation [s, t] = v, where s and t are unknowns or constants of H_3(R) and v is either a constant of Z or an unknown. In the latter case v is called a *value unknown*; it equals a commutator, so it is central. A *central-linear atom* is r_1 r_2 = r_3, where each r_i is a value unknown or a constant of Z. In a system, an unknown is *single-use* if it occurs in exactly one atom. A commutator atom is *bilinear* if both s and t are unknowns that are not single-use.

**Fragments** (systems of atoms of the following kinds):
- CV: commutator atoms with constant right side.
- CV*: commutator atoms, right side constant or a value unknown.
- SU: commutator atoms that are not bilinear (each has a constant argument or a single-use argument), right side constant or a value unknown; and central-linear atoms.
- DP: arbitrary equations with constants.

The same definitions apply to H_{2n+1}(R) (ω the standard symplectic form on R^{2n}).

**pp-interpretation.** A structure N is *pp-interpretable with parameters* in a structure M if there are a positive-primitive formula (an existentially quantified conjunction of atoms of M, with parameters) defining a set D ⊆ M^k, a pp-formula defining an equivalence relation on D, and pp-formulas defining the graphs of the basic relations of N on the quotient, giving an isomorphism with N. If M has decidable pp-theory then so does N, and a fixed universal system of N transports to M. Here "atoms of M" means the atoms of a fragment, so that each fragment is a relational structure and the question "does the fragment interpret X" is meaningful.

## 1. The group form and the ring form coincide

### Proposition 1.1
(ℤ, 0, 1, +, ×) and (H_3(ℤ), ·) (with constants) are mutually pp-interpretable with parameters, and the same holds for H_3(R) and R for every commutative ring R.

*Proof.* H_3(R) in R: triples with the polynomial product. R in H_3(R): the domain is the centre, defined by [g, a] = 1 ∧ [g, b] = 1, and z^c ↦ c. Addition is the group product on Z. For multiplication, z^{mn} is the unique w with

  ∃x, y: [x, a] = 1, [x, b] = z^m, [y, b] = 1, [a, y] = z^n, [x, y] = w.

Indeed the first two equations force x̄ = (m, 0), the next two force ȳ = (0, n), and then [x, y] = z^{mn}. Here z^m, z^n are themselves unknowns of the centre, so the formula defines the graph of multiplication on Z. ∎

So the statement "a problem is universal iff it pp-interprets H_3(ℤ)" is literally the ring statement. A group form of the law says something new only through the **fragments**: which parts of the group law of H_3 a given problem can express. In the proof above the multiplication uses commutator atoms whose right sides are unknowns. That is the starting point of Theorem A.

## 2. Theorem A: shared values are the second term

### Theorem A
(i) CV*(H_3(ℤ)) has a fixed system 𝒮*(e, n), in which the parameters e, n occur only in two constant right sides z^e, z^n, such that 𝒮*(e, n) is solvable iff n ∈ W_e. Hence CV* is Σ⁰₁-complete, with all index-set consequences of fixed-object universality.
(ii) For every infinite finitely generated integral domain R, CV*(H_3(R)) is undecidable.

Every atom of 𝒮* contains exactly one commutator; no product equation occurs.

*Proof.* Represent an integer k by a value unknown w with w = z^k. We express the following relations by CV* atoms.

1. *Constant.* w = z^c: one atom [x, b] = w plus [x, b] = z^c (fresh x). Alternatively [a^c, b] = w.
2. *Reading a value into an argument.* For a value unknown w, a fresh x with [x, a] = 1 and [x, b] = w has x̄ = (k_w, 0). A fresh y with [y, b] = 1 and [a, y] = w has ȳ = (0, k_w).
3. *Product.* w_3 = z^{k_1k_2}: x read from w_1 as in 2 (x̄ = (k_1, 0)), y read from w_2 (ȳ = (0, k_2)), and the atom [x, y] = w_3. Then ω((k_1, 0), (0, k_2)) = k_1k_2.
4. *Shift.* w = z^{k − j} for j ∈ {1, 2}, given w′ = z^k: a fresh x with [x, a] = z^{−1} (so β_x = 1), [x, b] = w′ (so α_x = k), and [x, a^j b] = w. Indeed ω((k, 1), (j, 1)) = k − j.

By J. Robinson's identity, in every integral domain

  (xz + 1)(yz + 1) − (z²(xy + 1) + 1) = z(x + y − z),

so P(x, y, z) := "(xz + 1)(yz + 1) = z²(xy + 1) + 1" holds iff z = 0 or z = x + y. Hence P(x + 1, y, z + 1) ∧ P(x + 2, y, z + 2) ⟺ z = x + y (ThreeMechanismsPhaseDiagram, Thm 1.1). P is a conjunction of products, shifts by +1 (inverse of item 4) and constants. So addition, multiplication and constants are expressible, i.e. every polynomial system over ℤ.

Take the fixed straight-line universal system of FixedObjectUniversalityForDecisionProblems, Lemma 1.1 (DPRM: a fixed system of gates z = x + y, z = xy, z = 1 with two input pins z_E = e, z_N = n, solvable iff n ∈ W_e). Translate each gate as above. The input pins become constant atoms [x_E, b] = z^e, [x_N, b] = z^n with x_E, x_N read into the value unknowns of z_E, z_N. This is 𝒮*(e, n).

For (ii), the same translation works over R with constants a^c (c ∈ R), so polynomial systems with coefficients in R reduce to CV*(H_3(R)). By Koymans–Pagano (arXiv 2412.01768: Hilbert's tenth problem is undecidable for every infinite finitely generated ring), the latter is undecidable. ∎

**Remark (the matrix twin).** Under x ↦ x̄, CV* is the problem of one-family rank-2 determinant systems over R² in which a prescribed determinant may be an *unknown shared between several equations*. Equivalently, it is partial skew-symmetric rank-2 completion with equalities between unspecified entries. Without the shared unknowns this is the decidable CV (over ℤ). The only added freedom is that a pairing value may occur linearly in a second equation, which is the second term of mechanism (M1).

**Remark (relation to round 1).** OneCommutatorSystemsInClassTwoGroups Thm 4 showed CV plus commutator-free product equations P = QR universal in H_3. Theorem A shows that the product equations are not needed. The point is not the number of commutators per equation, but whether a commutator value may be an unknown.

## 3. Theorem B: the single-use fragment is Lipshitz's divisibility structure

### Theorem B
For every commutative ring R, SU(H_3(R)) with constants from H_3(R) and the positive-existential theory of (R, 0, 1, +, |) with constants from R are computably reducible to each other (each system translates in polynomial time into a finite disjunction of systems of the other kind). For R = ℤ (resp. R ⊆ ℚ) the constants on the right may be taken in ℤ (resp. linear coefficients in R). Consequently:
(a) SU(H_3(ℤ)) with integer-coordinate constants is decidable;
(b) SU(H_3(ℚ)) is decidable; (b′) SU(H_3(ℤ_(p))) with integer-coordinate constants is decidable;
(c) for every number field K and finite set S of places containing the archimedean ones with O_{K,S}^× infinite (e.g. ℤ[1/p], O_K for K real quadratic), SU(H_3(O_{K,S})) is undecidable;
(d) for every n ≥ 1, SU(H_{2n+1}(ℤ)) is decidable; more generally, for every integral bilinear form G on ℤ^m (any rank), systems of linear equations among the coordinates of unknown vectors u_i ∈ ℤ^m and scalars, together with atoms "y = uᵀG t" with t a single-use unknown vector, are decidable.

*Proof.* **SU → (R, +, |).** Replace every unknown s by its coordinates (α_s, β_s, γ_s). A value unknown v satisfies v̄ = 0 (it is a commutator), so it is replaced by one coordinate γ_v. Atoms translate as follows.
- [s, g] = v with g = (g_1, g_2, g_3) constant: α_s g_2 − β_s g_1 = γ_v (or = c). Linear. Similarly [g, s].
- [s, t] = v with t single-use: since t occurs nowhere else, the atom says γ_v ∈ {α_s β_t − β_s α_t : α_t, β_t ∈ R} = α_s R + β_s R, i.e. ∃ p, q: α_s | p ∧ β_s | q ∧ γ_v = p + q.
- r_1 r_2 = r_3 between value unknowns: γ_3 = γ_1 + γ_2 (no cocycle term since r̄_i = 0).
- If both arguments are constants, the atom is a linear condition on v.
By the definition of SU every commutator atom is of one of these kinds. The result is a positive-existential formula in (R, 0, 1, +, |) with linear terms whose coefficients are coordinates of the constants. It is equivalent to the system, because the γ-coordinates of non-value unknowns occur nowhere.

**(R, +, |) → SU.** For each variable y take a value unknown r_y (meaning r_y = z^y). Constants: [a^c, b] = r_y. Linear equations: central-linear atoms r_1 r_2 = r_3 and constants. For an atom x | y take fresh unknowns s, t with

  [s, a] = 1, [s, b] = r_x, [s, t] = r_y,

with t single-use. The first two force s̄ = (x, 0); the third says y = ω((x, 0), t̄) = x β_t for some β_t, i.e. x | y. No atom is bilinear: [s, a], [s, b] have a constant argument and [s, t] has the single-use argument t.

*(a).* For R = ℤ and integer constants the translation gives linear forms with integer coefficients. The positive-existential theory of (ℤ, 0, 1, +, |) is decidable (Lipshitz; Bel'tyukov), as recalled in arXiv 2611.05687, §1, display (1).

*(b).* In ℚ, x | y ⟺ (x ≠ 0 ∨ y = 0). Replace each divisibility atom by a guessed disjunct (finitely many guesses). Each case is a system of linear equations over ℚ with finitely many disequations x_i ≠ 0. It is solvable iff the solution space of the equations is nonempty and is contained in none of the hyperplanes x_i = 0. An affine space over an infinite field is not a finite union of proper affine subspaces. Both conditions are decidable by linear algebra.

*(b′) R = ℤ_(p), integer-coordinate constants: decidable.* In ℤ_(p), x | y ⟺ (x = 0 ∧ y = 0) ∨ (x ≠ 0 ∧ v_p(x) ≤ v_p(y)). Guess a disjunct per atom. A case is a system Σ: linear equations with integer coefficients, disequations x ≠ 0, and conditions v_p(x) ≤ v_p(y) for the x guessed nonzero. *Claim:* Σ has a solution in ℤ_(p) iff it has one in ℤ_p. (⇒) is clear. (⇐): the solutions of the linear equations in ℤ_p^n are V(ℚ_p) ∩ ℤ_p^n for an affine subspace V defined over ℚ, and V(ℚ) ∩ ℤ_p^n = V(ℚ) ∩ ℤ_(p)^n is dense in it. The remaining conditions define an open subset, since v_p(x) is locally constant on x ≠ 0 and v_p(y) ≥ k is open. A nonempty open subset contains a point of the dense set. Σ over ℤ_p is an existential sentence in the ring language (v_p(x) ≤ v_p(y) ⟺ ∃c: y = xc), and the existential theory of ℤ_p is decidable (Ax–Kochen, Ershov; cited by name). This observation was also made in the companion adversarial analysis of this study.

*(c).* By Martínez-Ranero, arXiv 2611.05687, Theorem 1.1 and Corollary 1.2, the positive-existential theory of (O_{K,S}, 0, 1, +, |) (integer constants) is undecidable whenever O_{K,S}^× is infinite. The second translation uses only the integer constants a, b, z^c, so SU(H_3(O_{K,S})) is undecidable. For K = ℚ, S = {∞, p}: O_{K,S} = ℤ[1/p], with units ±p^ℤ. For K real quadratic, S = {∞_1, ∞_2}: O_K^× has rank 1.

*(d).* For H_{2n+1}(ℤ): [s, t] = v with t single-use says γ_v ∈ ω(s̄, ℤ^{2n}). Since ω is unimodular, this is the ideal generated by the coordinates of s̄, i.e. ∃ p_1, …, p_{2n}: s_k | p_k, γ_v = Σ p_k. The other atoms are linear. For a general form G: uᵀG t ranges over the ideal generated by the entries of uᵀG, which are integer linear forms ℓ_1(u), …, ℓ_m(u), so y = uᵀGt ⟺ ∃ p_k: ℓ_k(u) | p_k, y = Σ p_k. Decidable by Lipshitz–Bel'tyukov. ∎

**Remark (why γ_2 must be cyclic).** In a class-two group with γ_2 ≅ ℤ^k, k ≥ 2, the atom [s, t] = v with t single-use says v ∈ {β(s̄, t̄)}, a system of k bilinear conditions with the *same* t̄. Then t is effectively used k times: with one coordinate of the value pinned, t̄ becomes readable. This is how Roman'kov's single equation [X, Y] = g becomes undecidable. So "single-use" must be counted per coordinate of γ_2.

## 4. Theorem C: the pinned fragment is rank-2 completion

### Theorem C (collected)
CV(H_3(R)) is the problem of one-family determinant systems ω(ū_i, ū_j) = c_ij, ω(ū_i, ḡ) = c over R². It contains rank-2 matrix completion over R with a pinned 2×2 identity block (rows and columns as two disjoint families; anchors given by the constants a, b; w ↦ Jw). Hence:
- R = ℤ: decidable (OneCommutatorSystemsInClassTwoGroups Thm 2; RankTwoIntegerMatrixCompletionIsDecidable, first in the public ManinAIFrontiers/completion);
- R = ℚ: undecidable (public RankTwoRationalMatrixCompletionIsUndecidable with Bhargava–Burungale; RankTwoCompletionAndTheUnitsOfTheRing Thm 2);
- R = ℤ_(p), p ≥ 11: undecidable (same package, Cor 3);
- CV(H_{2n+1}(ℤ)), n ≥ 2: one fixed universal system (OneCommutatorSystemsInClassTwoGroups Thm 3; OneCommutatorSystemsAndFibres 1.1).

*Proof.* The coordinate translation x ↦ x̄ (γ is irrelevant to every atom). ∎

## 5. Theorem D: the fragment table and what it says about the mechanisms

### Theorem D
(1) Over ℤ the four fragments LIN, CV, SU, CV* are decidable, decidable, decidable and universal respectively. CV ∪ SU-type expressivity (bilinear atoms plus readable values) is exactly CV*.
(2) *The third coordinate acts only on CV.* For every n ≥ 1, SU(H_{2n+1}(ℤ)) is decidable, while CV(H_{2n+1}(ℤ)) is universal for n ≥ 2. For every integral form of rank ≥ 3, single-use systems are decidable, while one-term (CV-type) systems are universal (RankLawForIntegralBilinearForms).
(3) *Units act on both, in opposite regimes.* Over ℚ (all nonzero elements units) and over ℤ_(p) (a unit coset 1 + pℤ_(p)): CV universal, SU decidable. Over ℤ[1/p] and real quadratic O_K (units infinite and finitely generated; not a field): SU undecidable. Over ℤ and imaginary quadratic O_K (finite units): SU decidable (for ℤ: Theorem B(a)).
(4) *No single ring invariant decides both fragments.* There is no property 𝒫 of rings such that, for all R ∈ {ℤ, ℚ, ℤ[1/p]}, CV(H_3(R)) is undecidable iff 𝒫(R) and SU(H_3(R)) is undecidable iff 𝒫(R). Indeed ℚ is undecidable for CV and decidable for SU.

*Proof.* (1) LIN: linear algebra over ℤ. CV: Theorem C. SU: Theorem B(a). CV*: Theorem A. (2) Theorem B(d) and Theorem C. (3) Theorems B(b), B(b′), B(c), C, and for CV over ℤ_(p) the companion package UnitCosetsAndRankTwoCompletion (p ≥ 11 already in RankTwoCompletionAndTheUnitsOfTheRing). (4) From (3). ∎

### 5.1 The three mechanisms, located
The Heisenberg cocycle w′ = w + xy has three ingredients: a bilinear term xy in two **reusable** unknowns, a **readable** value w′, and **addition**. CV has reusable factors but no readout; SU has readout and addition but only one reusable factor. Each mechanism supplies what is missing.
- **(M1) second term.** It is the readout itself: CV* = CV + readable values. In group terms it is the Heisenberg group law, the gap between CV(H_3) and DP(H_3).
- **(M2) third coordinate.** It synthesises a readout inside CV. A pinned frame of rank ≥ 3 has the Heisenberg group U_3 as the unipotent radical of its stabiliser, and the pairing (0, 1, s)·(y, w, 1) = w + s reads w off. It cannot synthesise reusability, so it does nothing in SU (Thm D(2)).
- **(M3) units.** In CV over fields and local rings the unit gates (xu = 1) transport a scalar across, which synthesises the readout. In SU over S-integers, Martínez-Ranero's proof synthesises reusability: a unit ε of infinite order with a | ε − 1 (Lemma 4.9 there), together with the Evertse–Schlickewei–Schmidt uniform bound for unit equations (Prop 3.2 there), recovers multiplication on units and then squaring (Thm 5.1 there). Over a field the second synthesis is impossible: divisibility is trivial.

### 5.2 The minimal solvable kinds, corrected
- (i) The group of M1 is H_3 itself with its full law, i.e. CV* or DP of H_3. It is not H_5. CV(H_5) is an instance of (ii).
- (ii) The group of M2 is the Heisenberg group defined by equations from a rank-3 frame: U_3 inside SL_3 (FixedSystemsInArithmeticGroupsAndMinimality Thm 1), or H_5 = H_{2n+1} with n ≥ 2 in the pinned fragment.
- (iii) The group of M3 is the affine group R^× ⋉ R **with readable addition**. On its own, its Diophantine problem is open for R = ℤ[1/p] (BS(1, p); KLM arXiv 1903.10068v3 proves only quadratic equations decidable). With exponent equations, i.e. integers reusable both as exponents of the unit and additively, it is undecidable (Ganardi–Lohrey–Zetzsche arXiv 2002.03837 Thm 5.1, from Büchi–Senger's ∃-theory of (ℕ, +, x·q^y)). With divisibility, it is undecidable (Theorem B(c)).

So "e-interprets" must mean pp-interpretation of the multiplication graph **within the fragment's own atoms**. Under this meaning CV(H_3(ℤ)) does not interpret H_3(ℤ): otherwise CV would be undecidable, contradicting Theorem C. CV*(H_3(ℤ)) does (Theorem A with Prop 1.1). Mere containment of H_3 does not suffice: compare FixedSystemsInArithmeticGroupsAndMinimality Prop 3(a), Myasnikov–Sohrabi Thm 7.9.

### 5.3 The Borel criterion is a statement about CV only
Round 1 conjectured: for r ≥ 2, rank-r completion over R is decidable iff the Borel subgroup of SL_r(R) is virtually abelian. As a law for bilinear problems in general this fails.

*Proposition 5.3.* (a) The structure V_r = (ℤ^r, ℤ; +, +, 0, 1, D), with D(u, y) ⟺ y ∈ content(u)ℤ, has automorphism group exactly GL_r(ℤ) (acting on the first sort) and decidable positive-existential theory with parameters, for every r. (b) SU(H_3(ℚ)) is decidable although the torus of the Borel subgroup of SL_2(ℚ) (which acts on SU by automorphisms through det-one changes of basis of ℚ²) is infinite.

*Proof.* (a) An automorphism is a pair (g, h) with h an automorphism of (ℤ, +, 0, 1), so h = id, and g ∈ Aut(ℤ^r, +) = GL_r(ℤ). Every g ∈ GL_r(ℤ) preserves content, so it preserves D. Decidability: write vectors in coordinates; D(u, y) ⟺ ∃ p_k: u_k | p_k ∧ y = Σ p_k; Lipshitz–Bel'tyukov. For r ≥ 3 the Borel subgroup of GL_r(ℤ) contains the non-abelian unitriangular group, as for rank-r completion, which is universal. (b) Theorem B(b). An element g ∈ SL_2(ℚ) acts on H_3(ℚ) by (x̄, γ) ↦ (g x̄, γ + q_g(x̄)) for a suitable quadratic correction q_g, an automorphism preserving every commutator; the diagonal torus is infinite. ∎

So the unipotent part of the Borel subgroup creates universality only when partners are reusable, and the torus part does so only in a fragment-dependent regime. The Borel criterion should be read as a conjecture about CV (completion) alone. There its r ≥ 3 half is proved, and its r = 2 half is open exactly at ℤ[1/p] and real quadratic O_K (see the companion package SIntegerBorelCell).

## 6. The unified statement

**Heisenberg fragment law.** For a scalar bilinear interface over R (equivalently, a fragment of the equations over a class-two group with cyclic commutator subgroup over R), the fragment is universal iff it pp-synthesises the full Heisenberg pattern: a bilinear atom in two reusable unknowns with a readable value. The synthesis is by (M1) readable values, (M2) a rank-3 frame inside CV, or (M3) units, which act in CV when they are ample (fields, local rings) and in SU when they are infinite in a non-field (S-integers).

*Proved:* every synthesis yields universality (Theorems A, B(c), C and round 1). Absence of synthesis yields decidability over ℤ in all four fragments, over ℚ and ℤ_(p) in SU, and over imaginary quadratic rings in CV (round 2, modulo Lohrey–Zetzsche and Wise). *Open:* CV over ℤ[1/p] and real quadratic O_K, where the two unit regimes disagree in what they suggest. *Verdict:* at the level of the group the three mechanisms are one law, synthesising the Heisenberg pattern. At the level of rings they are not one invariant (Theorem D(4)).
