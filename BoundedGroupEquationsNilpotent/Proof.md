# Bounded systems of equations in nilpotent groups: where NP-completeness starts

Written proof, not independently audited.

## 0. Models

A *system over G* is a finite list of equations w_q(X_1, …, X_k) = g_q. Two languages:
- **with constants**: w_q is a word in the unknowns and fixed elements of G;
- **coefficient-free with right sides in Φ**: w_q is a word in the unknowns only, and g_q lies in a fixed finite set Φ ⊆ G.

Words are given as strings over a fixed finite generating set (exponents in unary). Allowing arbitrary right sides in the coefficient-free language is the same as allowing constants (add X_g = g), so the coefficient-free language is interesting only with Φ fixed and finite.

*Boxes.* For a polycyclic group G fix a polycyclic sequence u_1, …, u_h, so that every g ∈ G has a unique normal form g = u_1^{a_1} ⋯ u_h^{a_h}, with a_i ∈ Z on infinite factors and 0 ≤ a_i < r_i on finite ones. The *Mal'cev box* Box_N is the set of g with |a_i| ≤ N on every infinite factor. The *word ball* Ball_R is the set of elements of word length ≤ R. BSys_N(G) asks whether a system has a solution with every unknown in Box_N (or Ball_N; we say which).

## 1. Infinite nilpotent groups: NP-complete already at Hirsch length 1

**Lemma 1.1.** If G is an infinite finitely generated nilpotent group, then G^{ab} is infinite, so there is a surjective homomorphism π: G → Z.

*Proof.* Each factor γ_i(G)/γ_{i+1}(G) is a quotient of (G^{ab})^{⊗i}. If G^{ab} is finite, every factor is finite and G is finite. ∎

Choose the polycyclic sequence adapted to G ⊳ ker π ⊳ …: u_1 with π(u_1) = 1, and u_2, …, u_h a polycyclic sequence of ker π. Then the first normal-form coordinate is a_1(g) = π(g), a homomorphism, and multiplying on the left by u_1^s changes only the first coordinate: a_1(u_1^s g) = a_1(g) + s, a_i(u_1^s g) = a_i(g) for i ≥ 2.

**Theorem A (PROVED).** Let G be a finitely generated polycyclic group with a surjection π: G → Z, with a polycyclic sequence adapted as above (this covers every infinite finitely generated nilpotent group by Lemma 1.1). For every fixed N ≥ 1, BSys_N(G) with the Mal'cev box is NP-complete, already for coefficient-free systems whose right sides lie in the fixed set Φ_N = {1, u_1, u_1^{N}, u_1^{−N}, u_1^{−(N−1)}}.

*Proof.* Membership: guess the coordinates of every unknown (constantly many values each); polycyclic groups are linear over Z, so each equation is checked by multiplying integer matrices (Lipton–Zalcstein: the word problem of a linear group is in logspace).

Hardness, from positive 1-in-3-SAT (Schaefer). Two box facts, both from the remark before the theorem:
- (F1) If X, Y ∈ Box_N and X Y^{−1} = u_1^{N}, then Y = u_1^{−N} X, so a_1(X) − N ≥ −N, i.e. π(X) ≥ 0.
- (F2) If X, W ∈ Box_N and X W^{−1} = u_1^{−(N−1)}, then W = u_1^{N−1} X, so π(X) ≤ 1.
Similarly X Y^{−1} = u_1^{−N} gives π(X) ≤ 0.

For each Boolean variable x introduce X, Y, W with X Y^{−1} = u_1^{N} and X W^{−1} = u_1^{−(N−1)}; then π(X) ∈ {0, 1}. For each clause (x_a, x_b, x_c) introduce P, Q, Q′, Q″ with

  X_a X_b X_c P^{−1} = 1,  P Q^{−1} = u_1,  Q Q′^{−1} = u_1^{N},  Q Q″^{−1} = u_1^{−N}.

The last two force π(Q) = 0, the second gives π(P) = 1, and since π is a homomorphism the first gives π(X_a) + π(X_b) + π(X_c) = 1: exactly one literal true. Conversely, for a satisfying assignment b put X = u_1^{b}, Y = u_1^{b−N}, W = u_1^{b+N−1}, P = u_1, Q = 1, Q′ = u_1^{−N}, Q″ = u_1^{N}: all are powers u_1^s with |s| ≤ N, so they lie in Box_N, and every equation holds. ∎

*Remarks.* (i) For G = Z this is the classical NP-completeness of bounded integer linear feasibility (Karp); the content is only that the first coordinate of a suitable polycyclic presentation is a homomorphism, so nothing about the class or the Hirsch length enters. (ii) For nilpotent G membership also holds with N in binary, since normal-form coordinates of products are polynomials (Hall polynomials) in the coordinates of the factors. For polycyclic groups of exponential growth and N in binary we do not claim membership. (iii) Contrast: a *single* subset-sum equation is in polynomial time (even NL) in every virtually nilpotent group (Myasnikov–Nikolaev–Ushakov; König–Lohrey–Zetzsche). The NP-hardness above comes from many equations sharing unknowns.

## 2. The bounded dichotomy for nilpotent groups

**Theorem B (PROVED, the finite part KNOWN).** Let G be a finitely generated nilpotent group and N ≥ 1 fixed. Bounded solvability of systems with constants (Mal'cev box) is
- in P if G is finite abelian;
- NP-complete if G is finite non-abelian (Goldmann–Russell 2002: systems with constants over a finite group are in P if it is abelian and NP-complete otherwise; the box is vacuous);
- NP-complete if G is infinite (Theorem A).

So in the bounded world the P / NP-complete boundary sits between finite abelian groups and everything else. There is no threshold in nilpotency class or Hirsch length beyond "Hirsch length 0 versus ≥ 1". This is to be contrasted with the unbounded world, where the boundary is "virtually abelian versus not" (decidable versus Σ⁰₁-complete; Garreta–Miasnikov–Ovchinnikov with Koymans–Pagano, and the coefficient-free refinement in ManinThresholdCompanions/GroupEquations). For Z the two worlds disagree the other way round: unbounded systems are in P (Smith normal form), bounded ones NP-complete.

## 3. The coefficient-free language with central right sides

In this language Theorem A does not apply to non-abelian G (its right sides u_1^s are not central). The bilinear route does.

**Theorem C (PROVED, given the two cited packages).** Let G be a finitely generated virtually nilpotent group that is not virtually abelian, and let H, E, ι, Φ be as in ManinThresholdCompanions/GroupEquations (H ⊴ G of finite index, Φ ⊂ Z(H) a fixed finite set). There are constants R_G, M_G and a polynomial-time map φ ↦ Σ_φ from 3-CNF formulas to coefficient-free systems over G with right sides in Φ, each equation of constant length, such that

  φ satisfiable ⟺ Σ_φ solvable in G ⟺ Σ_φ has a solution in Ball_{R_G}

(and, for nilpotent G, ⟺ a solution with all Mal'cev coordinates ≤ M_G). Consequently, for every R ≥ R_G, bounded coefficient-free solvability with right sides in Φ is NP-complete; and on the family {Σ_φ} the unbounded problem, Σ⁰₁-complete in general, is NP-complete with constant-size witnesses.

*Proof.* GroupEquations, Steps 0–3, produce a nonzero integral bilinear map β′: U″ × V′ → W̄ of free abelian groups of finite rank, words X (values ranging exactly over U″) and Y (values ranging exactly over V′) in fresh unknowns, and the identity

  (∏_{i,j} [X_i, Y_j]^{a_{ij}})^E = ι(Σ a_{ij} β′(x̄_i, ȳ_j)),  ι injective with central image.

Apply FeasibleManinBilinearSystems, Construction 1.2, to B = β′ (in chosen bases), obtaining S_φ. Its right sides lie in the fixed finite set {0} ∪ {β′(ẽ_i, f̃_j)}, its coefficients are bounded by a constant depending on β′, and each row involves a bounded number of unknowns. Replace each left unknown by a fresh copy of the X-word, each right unknown by a fresh copy of the Y-word, and each row Σ a_{ij} β′(u_i, v_j) = c by (∏[X_i, Y_j]^{a_{ij}})^E = ι(c). This is Σ_φ; Φ ⊇ ι({0} ∪ frame values) after enlarging Φ by this fixed finite set.

(⇒ from a group solution to φ.) Any solution of Σ_φ gives values in U″, V′ solving S_φ (injectivity of ι). By Proposition 1.4 of FeasibleManinBilinearSystems, which uses no box, φ is satisfiable.

(⇐) A satisfying assignment gives a normalised solution of S_φ whose classes lie in a fixed finite set F_U ⊂ U″, F_V ⊂ V′ (Lemma 1.3 there: frame vectors, the columns of the primitive idempotent, and 0). Fix once and for all an input tuple of group elements realising each class of F_U by the X-word and each class of F_V by the Y-word. All unknowns of Σ_φ then take values in a fixed finite set of group elements; R_G (resp. M_G) is the largest word length (resp. Mal'cev coordinate) occurring.

Membership in NP for fixed R: guess words of length ≤ R; the word problem of a finitely generated virtually nilpotent group is in logspace (it is linear over Z). ∎

## 4. Finite nilpotent groups, coefficient-free

**Theorem D (PROVED, given the finite branch of the bilinear trichotomy).** Let G be a finite nilpotent non-abelian group of class c ≥ 2. There is a fixed finite set Φ ⊆ γ_c(G) ⊆ Z(G) such that solvability of coefficient-free systems with right sides in Φ is NP-complete; hardness holds already for equations of the shape [X_1, Y_1]^{±1}[X_2, Y_2]^{±1} = g with X_i fixed words in fresh unknowns.

*Proof.* Membership is clear (finite group). The map β: γ_{c−1}(G)/γ_c(G) × G^{ab} → γ_c(G), (x, y) ↦ [x, y], is a well-defined nonzero Z-bilinear map of finite abelian groups, because [γ_c, G] = 1, [γ_{c−1}, γ_2] ⊆ γ_{c+1} = 1, and γ_c = [γ_{c−1}, G] ≠ 1. Its value module is finite and nonzero, so by the finite branch of Top10CrossoverProofs/BilinearComplexityTrichotomy (with R = Z) solvability of β-systems with two signed pairing terms per row and right sides in the fixed table {0} ∪ {β(e, f)} is NP-complete. Realise a left unknown by the word X = ∏_{κ=1}^{K} [Z_{κ,1}, …, Z_{κ,c−1}] (fresh unknowns Z; X = Z_{1,1} when c = 2), where K = |γ_{c−1}/γ_c|: every element of γ_{c−1}/γ_c is a product of at most K images of weight-(c−1) commutators, and unused factors can be made trivial, so the values of X modulo γ_c range exactly over γ_{c−1}/γ_c. Realise a right unknown by a raw unknown Y. Bilinearity of the commutator on γ_{c−1} × G (class c) turns each row into the displayed group equation, with right side in Φ := {0} ∪ {β(e, f)} ⊂ γ_c(G). ∎

*Relation to prior work.* Goldmann–Russell prove NP-completeness of systems over every finite non-abelian group using constants on the left. For nilpotent groups single equations with constants are in P (Goldmann–Russell; see also Nuspl, Földvári–Horváth). Theorem D says that for nilpotent groups the coefficient-free fragment with right sides in a fixed finite set of central elements is already NP-complete for systems. We did not find this statement in the literature; it may be folklore.

## 5. Self-check and weakest steps

- Theorem A: the shift identity a_1(u_1^s g) = a_1(g) + s needs u_1 to be the *first* element of the polycyclic sequence and G/⟨u_2, …, u_h⟩ = G/ker π ≅ Z; both hold by construction. The box constraint on P (the product X_aX_bX_c) is harmless in the completeness direction because the witness takes P = u_1.
- Theorem C: the only new step is that the satisfying solutions of S_φ use finitely many classes, independent of φ, so a fixed realisation suffices. The weakest inherited steps are GroupEquations Step 3 (words with exact value lattices) and the frame lemma of FeasibleManinBilinearSystems.
- Theorem D: the weakest inherited step is the finite branch of the trichotomy; the group-theoretic content is the bilinearity of [γ_{c−1}, G] and the exact value set of X modulo γ_c.
- Different boxes (Mal'cev box versus word ball) give different problems. Theorem A is stated for the Mal'cev box only; for the word ball of a non-cyclic group the interval argument (F1)–(F2) does not apply verbatim.

## References

M. Goldmann, A. Russell, The complexity of solving equations over finite groups, Inform. and Comput. 178 (2002). R. J. Lipton, Y. Zalcstein, Word problems solvable in logspace, J. ACM 24 (1977). A. Myasnikov, A. Nikolaev, A. Ushakov, Knapsack problems in groups, Math. Comp. 84 (2015). D. König, M. Lohrey, G. Zetzsche, Knapsack and subset sum problems in nilpotent, polycyclic, and co-context-free groups (arXiv 1507.05145). P. Nuspl, A. Földvári, G. Horváth (single-equation solvability over finite groups). A. Garreta, A. Miasnikov, D. Ovchinnikov (Diophantine problems in nilpotent groups); P. Koymans, C. Pagano (Hilbert's tenth problem over rings of integers). T. J. Schaefer (1-in-3-SAT). R. M. Karp (integer programming). Repository packages: FeasibleManinBilinearSystems, ManinThresholdCompanions (GroupEquations), Top10CrossoverProofs (BilinearComplexityTrichotomy).
