# Fibrewise lifting-extension (Manin §1.4): hard examples with H-space base and fibre, a fibrewise Theorem 8.1, and the decidable side

**Status.** Written proofs, independently re-derived once, not peer reviewed. Theorem D additionally relies on Lemma S2′, given as a standard sketch (§7.3). Items marked OPEN are not claimed.

**Source question.** F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. 23 (2023), [arXiv:2007.10632, §1.4](https://arxiv.org/html/2007.10632#S1.SS4): is lifting-extension through a fibration decidable when the fibration is a rational fibrewise H-space, and is the threshold "one more than the first failure"?

**Relation to this repository.** [ManinTop20/ManinOpenQuestions.md §6](../ManinTop20/ManinOpenQuestions.md) already proves decidability when p has a section and the fibrewise rational Postnikov truncation has a fibrewise multiplication, using the power map. [CupPolynomialLifting](../CupPolynomialLifting/CupPolynomialLifting.lean) treats one two-stage family without a section.

**What is and is not new.**
- **Theorem D** is an independent derivation; the result is not new — see Epelbaum ([arXiv:2406.07788](https://arxiv.org/abs/2406.07788), *Immersibility of manifolds is decidable in odd codimension*) for the precedent. The case with a section is ManinOpenQuestions §6 above. The inductive orbit algorithm is a different proof, not a new result.
- **Theorem F overlaps prior work.** Its untwisted hard side (D(V^{<d}) ⊂ ΛW gives undecidability at cd = d + 1) is not claimed as new; CupPolynomialLifting already treats a two-stage family. Theorem F′ (right sides on the base) and the affine form of (F1) are refinements.
- **Prop H** (⇒ direction) uses the same power-map eigenvalue argument as ManinOpenQuestions §6.
- **New here:** Props F and F′, E2 (cup products of degree-3 classes), Lemma R in its relative form, and the erratum to Manin's Lemmas 3.4 and 3.6(ii).
- **Retraction.** An earlier version of this file asserted Manin's guess r_f = d_f + 1 on the hard side and said no lower-twisting obstruction to it was known. That is withdrawn: the naive fibrewise threshold fails in general. A fibration with d_f = 11 whose lifting-extension problem is decidable on all inputs exists; its write-up is not yet in this repository. See §8.

## 1. Conventions and the invariant d_f

p: Y → B is a fibration of simply connected spaces of finite type with simply connected fibre F. (ΛW ⊗ ΛV, D) is a relative minimal model: ΛW models B and V^n ≅ Hom(π_nF, Q). The **V-degree** of a monomial is its number of V-factors; its **P-degree** is its total number of generator factors. P_n is the n-th Moore–Postnikov stage of p, with k-invariant k_{n+1} ∈ H^{n+2}(P_n; π_{n+1}F). An instance of lifting-extension is a finite pair (X,A), maps f: A → Y and g: X → B with pf = g|_A; the question is whether a lift f̃ ⊇ f with pf̃ = g exists.

D is **affine-linear** on V^{≤n} if D(V^{≤n}) ⊂ ΛW ⊗ (Q ⊕ V); write Dv = Lv + c(v) with L: V → ΛW⁺ ⊗ V and c(v) ∈ ΛW. It is **homogeneous-linear** if c = 0 after a change of generators.

**Definition.** d_f(p) is the least n such that no relative minimal model is affine-linear on V^{≤n}. For B = pt this is d₀, the first degree with a nonzero differential, and the threshold statement below specialises to the sharp threshold of [TopThirtyExtensions/Manin.md, Theorem 2](../TopThirtyExtensions/Manin.md).

## 2. Proposition H: what "rational fibrewise H-space" means

**Prop H.** P_n admits a rational fibrewise H-structure (fibrewise pointed and counital; associativity not needed) iff some relative minimal model is homogeneous-linear on V^{≤n}.

*Proof.* (⇐) v ↦ v′ + v″ is a dga map over ΛW to the model of the fibre square: for Dv = Σ b·u it gives Σ b(u′ + u″) on both sides.
(⇒) Let C model the multiplication and μ the cdga multiplication (which models the diagonal). Then φ := μ∘C models the squaring map: a dga endomorphism over ΛW, the identity on ΛW, and by counitality equal to 2 on the relative indecomposables V. Induct on degree: assume the generators of degree < n are generalised 2-eigenvectors of φ. Then monomials b·u₁⋯u_k lie in the generalised 2^k-eigenspace (eigenvalue 1 for k = 0, since φ fixes ΛW), so A_{<n} := (ΛW ⊗ ΛV^{<n})^n, which is finite-dimensional, splits by eigenvalue exactly as by V-length. For v ∈ V^n, φv = 2v + R with R ∈ A_{<n}; put y := −(φ − 2)^{−1} R_{≠2}. Then v + y is a generalised 2-eigenvector and y has V-length 0 or ≥ 2, so v ↦ v + y is a legitimate change of generators. D commutes with φ, so Dv lies in the generalised 2-eigenspace of A_{<n}, which is ΛW⁺ ⊗ V. ∎

Only generalised eigenspaces are used, so no semisimplicity is needed. The affine case (constants c ≠ 0, e.g. Dz = w) is a rational fibrewise torsor, not an H-space: D(v′ + v″) = b(u′ + u″) + 2c differs from the image of Dv when c ≠ 0.

**Credit.** Lupton–Smith (Algebr. Geom. Topol. 2012, [arXiv:1208.4073](https://arxiv.org/abs/1208.4073)), Theorem 3.1, is the special case with no V-linear part (D(V) ⊂ ΛW ⊗ Λ^{≥2}V forces D ≃ d_B ⊗ 1), by the same induction on generators and without parity hypotheses; Prop H generalises it to allow V-linear terms. The repository proof cited above uses the same power-map eigenvalue idea.

## 3. Proposition F: base a Lie group, fibre a rational H-space through dim X, still undecidable

**Space.** Y = T := T(S³,S³,S³) ⊂ (S³)³, the fat wedge (the 6-skeleton, with the 9-cell removed), and p = pr₁: T → S³, replaced by a fibration. The model of T through degree 9 is Λ(β, x, y, w₈) with Dw = βxy (the next generators, in degree 10, kill βw, xw, yw). Over ΛW = Λβ, V = (x, y, w, …), D(V^{≤7}) = 0 and Dw = βxy has V-degree 2, so d_f = 8.
- The fibre model has D = 0 through degree 9 (the first differential, in degree 10, hits xw and yw), so **F is a rational H-space through degree 9**.
- The base S³ is a Lie group, and p has a section (the first axis).

**Proposition F.** Lifting-extension through p is c.e.-complete on pairs with cd(X,A) = dim X = 9.

*Proof.* Reduce from Q-SKEW: Σ_{i<j} a^q_ij (u_i v_j − u_j v_i) = c_q (q = 1..s), unknowns u, v ∈ Z^r, undecidable by Čadek–Krčál–Matoušek–Vokřínek–Wagner ([arXiv:1302.2370](https://arxiv.org/abs/1302.2370), Lemma 2.1, from H10 by a det-one SL₂ normalisation).

*The pair.* A = S³₀ ∨ ⋁_q S⁸_q. X^{(6)} ⊂ Π_{k=0}^r S³_k is the union of the cells with at most two non-base coordinates. For each q attach a 9-cell e_q along 2(Σ_{i<j} a^q_ij φ_ij − ι_q), where φ_ij: S⁸ → T(S³₀,S³_i,S³_j) ⊂ X^{(6)} attaches the top cell of S³₀ × S³_i × S³_j.

*The maps.* g = pr₀ on X^{(6)}, constant on each S⁸_q, and on e_q a null-homotopy (it exists because pr₀∘φ_ij extends over the top cell of the product). f sends S³₀ to the first axis by degree 1 and S⁸_q to c_q ξ ∈ π₈(F), where ξ ∈ π₈T is the top attaching map of (S³)³; p_*ξ = 0, so ξ ∈ i_*π₈F.

*Facts.*
- (a) The section makes ∂: π_{n+1}(S³) → π_nF zero, so i_*: π_nF → π_nT is injective and the lifting obstruction on a cell (in π_nF) vanishes iff [f̃|_∂e] = 0 in π_nT.
- (b) π₈T ⊇ Zξ with torsion of exponent ≤ 2: hofib(T → (S³)³) ≃ Σ²(ΩS³)^{∧3} (Porter) is 7-connected with π₈ = Z, π₈((S³)³) = (Z/2)³, and ∂ from π₉((S³)³) = (Z/3)³ to Z is zero.
- (c) Functional cup invariant: for h ∈ π₈T put H(h) := ⟨βxy, e_h⟩ in C_h = T ∪_h e⁹; well defined since H⁸(T) = H⁹(T) = 0, additive (pinch C_{h₁+h₂} → C_{h₁} ∪_T C_{h₂}), natural, and H(ξ) = ±1 because C_ξ = (S³)³. Hence ker H = Tors and ξ ∉ 2π₈T.

*Lifts.* On S³_i a lift lands in the fibre: a class w_i = u_i ι_x + v_i ι_y ∈ π₃F = Z². The 6-cells always lift (their obstructions are Whitehead products of axis classes in T ⊃ S³ × S³, and [ι₃,ι₃] = 0). On T_{0ij}, f̃*β = β₀ (since pf̃ = pr₀), f̃*x = u_i x_i + u_j x_j and f̃*y = v_i x_i + v_j x_j, so through the cone map

  H(f̃φ_ij) = ⟨β₀(u_i x_i + u_j x_j)(v_i x_i + v_j x_j), top⟩ = ε(u_i v_j − u_j v_i),

with a uniform sign ε, **for every lift**: no indeterminacy and no scaling. By (a)–(c), e_q lifts iff 2(Σ a^q_ij [f̃φ_ij] − c_q ξ) = 0 iff Σ a^q_ij (u_i v_j − u_j v_i) = ±c_q. Conversely a solution gives w_i, the 6-cells lift, and the remaining obstructions are 2·(torsion) = 0. ∎

**Proposition F′ (honest H-spaces).** Let Y′ = hofib(βxy: (S³)³ → K(Z,9)) with p = pr₁∘q. The fibre is (S³)² × K(Z,8), a Lie group times an abelian group, so base and fibre are integral H-spaces. The same proof works: T → Y′ lifts canonically (H⁸(T) = 0), π₈Y′ satisfies the same exact sequence, and H is defined because H⁸(Y′) = H⁹(Y′) = 0 (ι₈ transgresses to βxy). Undecidable at cd = 9.

So "fibre a rational H-space through dim X" does not give decidability even with a Lie group base. Manin's Example 1.3 (base S⁶ × S², not an H-space; fibre (S³)² × S⁷) is the template; F and F′ add an H-space base, a finite target (F), and both ends honest H-spaces (F′), with an exact integral cup-invariant proof and only MRDP as arithmetic input.

## 4. E2: lifting through the pinch S³ × S³ → S⁶

**Theorem E2.** Let π: S³ × S³ → S⁶ be the pinch (or x ∪ y: S³ × S³ → K(Z,6)). Given a finite 6-complex X and g: X → S⁶ (A = ∅), it is undecidable whether g lifts through π. Equivalently, it is undecidable whether γ ∈ H⁶(X;Z) is a cup product a ∪ b with a, b ∈ H³(X;Z).

*Proof.* Let X = ⋁_{i≤r} S³_i ∪ ⋃_q e⁶_q with e_q attached along Σ_{i<j} a^q_ij [ι_i, ι_j]. Then H³ = Z^r, H⁶ = Z^s, x_i² = 0 (2x_i² = 0 and H⁶ is free), and x_i ∪ x_j = ε Σ_q a^q_ij e*_q (the mapping cone of [ι_i,ι_j] is S³ × S³; the cup invariant is additive). Every (u,v) ∈ Z^r × Z^r is realised by a map X → S³ × S³, since a∘(Σ a_ij [ι_i,ι_j]) = Σ a_ij u_i u_j [ι₃,ι₃] = 0. [X,S⁶] = H⁶(X) (Hopf, dim 6) and π*σ = x × y, so π∘(a,b) ≃ g iff Σ_{i<j} a^q_ij (u_i v_j − u_j v_i) = ±c_q for all q: Q-SKEW. A homotopy lift becomes a strict lift after fibrant replacement. ∎

[X, S³ × S³] and [X, S⁶] are both computable and both ends are rational H-spaces through degree ≥ dim X, yet lifting is undecidable at dimension 6. The relative model is Λ(w₆, w₁₁) ⊗ Λ(x, y, v₅, …) with Dv₅ = w₆ − xy, so d_f = 5: the relevant invariant is relative, not a property of the fibre or the ends. **Credit:** the mechanism is the CKMVW Q-SKEW encoding; Manin–Weinberger ([arXiv:1812.09413](https://arxiv.org/abs/1812.09413), Theorem 3.1: lifting through BSO_c → BSO is undecidable) is the nearest precedent.

## 5. Lemma R: the relative Andrews–Arkowitz formula for the top obstruction

**Setting.** Spheres S^{n_1},…,S^{n_κ} with all n_i ≥ 2 and Σ n_i = d + 1; T their fat wedge (dim T ≤ d − 1), ΠS their product, φ the top attaching map. h̄: ΠS → B is a base map and Φ: T → Y a lift of h̄|_T. The fibrewise top obstruction o(Φ) ∈ π_dF is the obstruction to lifting h̄ over the top cell given Φ. Pairings ⟨z, Φ|_{S^{n_i}}⟩ of z ∈ V with fibrewise classes are defined through relative dga maps ΛW ⊗ ΛV → H*(S^{n_i}).

**Lemma R.** Suppose that for v ∈ V^d every monomial of Dv with V-degree ≥ 1 has P-degree ≥ κ. Then

  ⟨v, o(Φ)⟩ = Σ_μ μ(a) + ϕ(D₀v)_top,

where μ runs over the monomials of Dv of P-degree exactly κ with V-degree ≥ 1, μ(a) is the sum over bijections from the factors of μ to the slots (with Koszul signs) of the products of the axis pairings, and D₀v is the pure-W part of Dv, evaluated through a model ϕ of h̄. In particular ⟨v,o(Φ)⟩ does not depend on the lift Φ with given axes. The D₀-term vanishes when h̄ factors through the projection ΠS → Π_{i∈S′} S^{n_i} onto a proper sub-product (or through any formal complex with zero cohomology in degree d + 1).

*Proof.* qΦ extends uniquely over the top cell to Φ̄: ΠS → P_{d−1} over h̄ (π_d and π_{d+1} of the fibre of P_{d−1} vanish). The obstruction to lifting Φ̄ to P_d rel T is Φ̄*k_d ∈ H^{d+1}(ΠS,T;π_dF) = π_dF, i.e. o(Φ). Rationally H^{d+1}(ΠS,T) = H^{d+1}(ΠS) and k_d ⊗ Q = [D|_{V^d}]. ΠS is formal, so Φ̄ is modelled by ϕ: ΛW ⊗ ΛV^{<d} → H*(ΠS) with ϕ|_{ΛW} modelling h̄, and ⟨v,o⟩ = ⟨ϕ(Dv),[ΠS]⟩. Elements of H⁺(ΠS) are combinations of σ_S (|S| ≥ 1, σ_i² = 0), and a product of j factors reaches σ_{[κ]} only through disjoint S_t covering [κ]: impossible for j > κ, and only through axis components for j = κ. Terms with j < κ and V-degree ≥ 1 are excluded by hypothesis. ∎

The hypothesis is needed: a lower-P-degree V-linear term b·z with h̄*b ≠ 0 lets a free choice of Φ on an intermediate face enter the top coefficient. The vanishing of the D₀-term is not claimed for an arbitrary non-formal complex of dimension ≤ d (its model can be nonzero in degree d + 1); only the projection case is used below.

## 6. A fibrewise Theorem 8.1

**Slot setup.** Slots 1 and 2 are variable (fibre classes u ∈ π_{n_1}F, v ∈ π_{n_2}F); slots 3..κ are fixed. Hypothesis (F3): there are α_i ∈ π_{n_i}Y (i ≥ 3) and G: Π_{i≥3} S^{n_i} → Y extending ⋁α_i (automatic if κ ≤ 3). Put h̄ := p∘G∘π_{≥3}; h̄ does not depend on slots 1 and 2.

Hypothesis (F1): D(V^{<d}) ⊂ ΛW.

**Lemma F8.2 (rational).** Under (F1), for all u, v there is a rational lift of h̄ to P_{d−1,(0)} with axes u, v, α_i, equal to G on Π_{≥3}. *Proof.* Define ϕ = π_{≥3}*∘G* on ΛW and ϕ(z) = ⟨z,u⟩σ₁ + ⟨z,v⟩σ₂ + π_{≥3}*G*(z) on z ∈ V^{<d}; ϕ(Dz) = π_{≥3}*G*(Dz) = 0, also for W-linear Dz = w, since ϕ(w) then has no σ₁, σ₂ component. Relative Sullivan theory realises ϕ over B_(0). ∎ B need not be an H-space (this covers Manin's Example 1.3, base S⁶ × S²).

**Lemma F8.4 (integral, uniform).** There are r₁, r₂ > 0, depending only on (n_i) and F, such that for u ∈ r₁π_{n_1}F and v ∈ r₂π_{n_2}F there is a lift Φ: T → Y of h̄|_T with axes u, v, α_i and Φ = G on Π_{≥3}.

*Proof.* Build Φ cell by cell over the cells σ_S of T with S ∩ {1,2} ≠ ∅, by increasing dimension, starting from any partial lift. The obstruction o_S ∈ π_mF has m = dim σ_S − 1 ≤ d − 2. Apply Lemma R to the S-subproduct: by (F1) there are no V-terms (the hypothesis holds vacuously), and the D₀-term vanishes because h̄ restricted to the S-subproduct factors through the projection to Π_{S∩{≥3}}. So o_S is torsion **for every partial lift**, and pinch-multiplying slot 1 (if 1 ∈ S) or slot 2 by |Tors π_mF| kills it. The pinch on slot 1 or 2 preserves "lift of h̄" because h̄ ignores those coordinates; fixed slots are never rescaled. So r₁, r₂ are products of torsion orders. ∎

(The same argument repairs the corresponding step of Manin's own Lemma 8.4, where "maintaining a rational homotopy to the scaled rational lift" would need (u,v)-dependent scaling. For B = pt and Y a rational H-space through d − 1, D(V^{<d}) = 0 and the argument applies verbatim. An independent uniform route to the same step, by lifting a multiplication map, is in [ManinTop20/ManinOpenQuestions.md §1](../ManinTop20/ManinOpenQuestions.md), lines 36–46.)

**Theorem F.** Assume (F1), (F3) and:
- (F2) some v ∈ V^d has Dv containing a monomial μ = (fixed-slot factors)·x·y′ (x, y′ ∈ V) of P-degree κ, κ the minimum P-degree over V-containing monomials of D(V^d); W-factors of μ in fixed slots must be nonzero in W/(im λ + decomposables), where λ is the W-linear part of D (dual to ∂: π_{*+1}B → π_*F);
- (F4) Θ(u,v) := (⟨v_k, o⟩)_k ∈ π_dF/tors, computed by Lemma R, is not identically zero (automatic from (F2) with dual-basis slot classes).

Then lifting-extension through p is c.e.-complete on pairs with cd(X,A) = d + 1 (via Theorem 1 in general; MRDP suffices when Θ has rank-one image or is the determinant).

*Proof.* Manin's Theorem 8.1 construction over a base map. Variable spheres and degree-r mapping cylinders lie over the basepoint, so their lifts are fibre classes. Each fat wedge T_ij has g = h̄. A ⊇ Π_{≥3} (mapped by G) ∨ ⋁ S^d_q with f(S^d_q) = c_q (fibre classes) and g constant there. Equation cells are attached along τ([S_q] − Σ a^q_ij φ_ij), τ the torsion exponent of π_dF, with g the sum of product null-homotopies; additivity in π_{d+1}(M_p,Y) ≅ π_dF gives o_q = τ(c_q − Σ a^q_ij o_ij). Only if: Lemma R gives o_ij ≡ Θ(u_i,v_j) mod torsion for every lift (D₀-term 0 via Π_{≥3}). If: Lemma F8.4. ∎

No hypothesis that π_*Y ⊗ Q → π_*B ⊗ Q is onto is needed: all pairings are fibrewise, and two lifts homotopic in Y but not over B differ by ∂ξ, while the formulas are stated over B.

**Theorem F′ (right sides on the base).** Assume (F1)–(F4) and λ(V^d) ≠ 0. Drop the spheres S^d_q from A, attach e_q along τΣ a^q_ij φ_ij, and let g on e_q be the scaled product null-homotopies summed with c_q·τξ_B, ξ_B ∈ π_{d+1}B. Then o_q = τ(Σ a^q_ij o_ij + c_q ∂ξ_B) (no cross terms with h̄: they would be products of degree > d + 1 on a (d+1)-cell), and e_q lifts iff Σ a^q_ij Θ(u_i,v_j) = −c_q ∂ξ_B in π_dF/tors.
- With A = ∅ (or A = Π_{≥3}) the problem is c.e.-complete whenever im(∂ ⊗ Q) ⊇ span im Θ: force u ∈ N·U by degree-N cylinders so that NΘ(U,V) ⊂ M := ∂π_{d+1}B ∩ span im Θ, and apply Theorem 1 to Θ_M. E2 is the case d = 5, κ = 2, Θ = det, ξ_B = ι₆.
- Without that containment the A = ∅ case is OPEN.

**Examples.** Prop F: d = 8, r_f = 9. E2: d = 5, r_f = 6. Manin's Example 1.3 (V = (x, y, e₇), De = w₆w₂ + xyw₂, fixed slot dual to w₂): r_f = 8.

## 7. The decidable side: Theorem D

Standing assumption: B is a finite simply connected simplicial set.

### 7.1 Integral realisation of the linear part and the group Γ_g

Let π′_n := π_nF/tors. A Maurer–Cartan twisting is β = (β_nj)_{j<n}, β_nj ∈ C^{n+1−j}(B; Hom(π′_j, π′_n)), with δβ + β ∪ β = 0 in the associative dga C*(B) ⊗ End^{>}(⊕π′). Over σ ∈ B_q the fibre of E⁰_β consists of tuples c_j ∈ C^j(Δ^q;π′_j) with δc_n = Σ_j σ*β_nj ∪ c_j. This is a Kan simplicial abelian group bundle (an iterated pullback of E(π′_n,n) → K(π′_n,n+1)), and its k-invariants κ′_n(σ,c) = Σ_j σ*β_nj ∪ c_j are strict fibrewise homomorphisms (cocycles exactly by the MC equation). A rational linear model gives a rational MC element (MC moduli are invariant under the quasi-isomorphisms linking A_PL(B) and C*(B;Q)); conjugating by diag(M^n) scales β_nj by M^{n−j} and clears denominators. The algorithm only searches for integral MC rows satisfying a checkable condition; the rational dictionary guarantees termination.

**Γ_g.** Sections of g*E⁰_d over X vanishing on A are tuples c_j ∈ C^j(X,A;π′_j) with δc_n = Σ g*β_nj ∪ c_j; homotopies are sections over X × Δ¹. So Γ_{g,n} = H⁰(Tw_g) for the finite complex Tw_g = (⊕_j C^{j−*}(X,A;π′_j), δ + g*β∪), computed by Smith normal form, together with κ′_*: Γ_{g,n−1} → H^{n+1}(X,A;π′_n). Γ_g depends on g: for B = S⁴, Dy₆ = w₄x₃, the sequence H²(X,A) → H⁶(X,A) → Γ_g → H³(X,A) → H⁷(X,A) has both outer maps g*w₄ ∪; for X = S⁴ × S³, g = pr₁ one gets Γ_g = 0, and for g constant Γ_g = Z.

### 7.2 Fibrewise scaling lemmas

**CH-lemma.** Let L be a lattice of rank m and T ∈ End(L) with all eigenvalues in r·(algebraic integers). Then T^m ∈ r·End(L). *Proof.* The characteristic-polynomial coefficients satisfy r^i | c_i, and T^m = −Σ c_i T^{m−i}. ∎

**FD-3.6.** Let E → B be a fibrewise simplicial abelian group with zero section o, simply connected fibre and finite type, U → B a fibration of finite type, A a f.g. group.
- (i) If θ ∈ H^n(E ×_B U, o ×_B U; A) is torsion, then (r ×_B id)*θ = 0 for some r.
- (iii) For every r there is s with (s ×_B id)* H^n(E ×_B U, rel; A) ⊂ r·H^n(E ×_B U, rel; A).

*Proof.* (i) The fibrewise telescope T of q on E pulls back along U to the telescope of (q, id). The relative Serre spectral sequence of T ×_B U → U has fibre pair (G[1/q], pt) and E₂ terms that are Z[1/q]-modules, so the abutment is uniquely q-divisible (finite filtration in each degree). Milnor's sequence with the lim¹ fact below and Manin's cycling argument give (i). (iii) Rationally (r ×_B id)* has eigenvalues r^ℓ, ℓ ≥ 1, on the relative cohomology, possibly with Jordan blocks across filtration levels; on H^n/tors of rank m the CH-lemma gives (r^m ×_B id)* ⊂ r·H + torsion (using (r^m) = (r)^m), and (i) kills the torsion. ∎

**lim¹ fact.** lim¹ of a tower of finitely generated abelian groups is q-divisible: lim¹(A[q]) = 0 (finite tower), so lim¹A ≅ lim¹(qA) via q; lim¹(A/qA) = 0, so lim¹(qA) → lim¹A is onto; the composite is multiplication by q.

**FD-4.4 (fibrewise action with exact primitivity).** By induction on n there is act_n: E⁰_n ×_B P_n → P_n over B with (a) act_n(o,x) = x strictly; (b) Manin's (4.2) up to homotopy over B; (c) act_n lifts act_{n−1}; (d) rationally act_n is v ↦ s·v ⊗ 1 + 1 ⊗ v; (e) **exact primitivity**: k_{n+1}∘act_n = k_{n+1}∘pr₂ + m_n·pr₁*(j∘κ′_{n+1}) in H^{n+2}(E⁰_n ×_B P_n, o ×_B P_n; π_{n+1}), with j: π′ → π a fixed splitting.

*Construction.* The model map v ↦ sv ⊗ 1 + 1 ⊗ v is a dga map even with constants (both sides equal Σ b(su_E + u) + c), so the obstruction to lifting act_{n−1}∘(q,id) rel o ×_B P_n is torsion, killed by FD-3.6(i). A rational correction class ζ (e.g. a cross term) is made integral by precomposing with (t, id) (all eigenvalues of (t,id)* are divisible by t; CH-lemma) and subtracted by re-choosing the lift. The (4.2) obstruction is torsion and removed by FD-3.6(i). For (e): the difference act*k − pr₂*k is rationally s·pr₁*[Lv_{n+1}] (constants cancel); choose an integral MC row κ′ with κ′ ⊗ Q = N[Lv] (Lemma S2′), rescale, and kill the remaining torsion difference by a final (r,id), using (r,id)*pr₁*κ′ = r·pr₁*κ′ (κ′ is a strict homomorphism). Every condition is a single class in an effective relative cohomology group, so the parameters (t, ζ, MC row, m, r) can be found by enumeration.

### 7.3 Lemma S2′ and effective homology

**Lemma S2′ (standard; sketch).** For x ∈ Tw := (C*(B) ⊗ Hom(π′_{≤n}, π′_{n+1}), δ + ∘β), Φ(x)(σ,c) := Σ_j σ*x_j ∪ c_j is a chain map Tw → C*(E⁰_n, oB; π′_{n+1}), and Φ ⊗ Q is an isomorphism onto the V-length-1 summand of H*(E⁰_n, oB; Q). *Sketch.* Induct up the tower: E⁰_{n,(0)} has relative model (ΛW ⊗ ΛV_E, Dv_m = Σ b_mj v_j), with b ↔ β under the MC bijection for the nilpotent filtered algebras A_PL(B) ⊗ End^{>} ≃ C*(B;Q) ⊗ End^{>}. Filter both sides by j (finite filtration); on the associated graded both are H*(B;Q) ⊗ Hom(π′_j, Q) and Φ induces the identity. (Brown's twisted tensor product theorem alone is additive and does not see the multiplicative length grading.)

**Effective homology (cited).** E⁰_n and E⁰_n ×_B P_n have effective homology: Čadek–Krčál–Vokřínek ([arXiv:1307.6444](https://arxiv.org/abs/1307.6444)), using Filakovský's effective twisted products (Corollary 12) and their Addendum 3.4 with B′ = E⁰_n. Their Proposition 3.7, which Manin's Theorem 5.1(e) quotes, only requires the pair to carry effective homology, so infinite sources such as E⁰ ×_B P_n are allowed.

### 7.4 Theorem D and the inductive orbit algorithm

*Prior work.* Theorem D is an independent derivation of a known result; see Epelbaum, [arXiv:2406.07788](https://arxiv.org/abs/2406.07788), for the precedent, and [ManinTop20/ManinOpenQuestions.md §6](../ManinTop20/ManinOpenQuestions.md) for the case with a section.

**Theorem D.** Let p: Y → B with B finite and simply connected and F simply connected, and suppose D(V^{≤d}) is affine-linear. Then lifting-extension through p is decidable for cd(X,A) ≤ d + 1, and [X,P_d]^f_g is computed as a finite union of Γ_{g,d}-orbits with finite stabilisers. In particular lifting-extension is decidable for cd ≤ d_f.

*The inductive orbit algorithm (IOA).* Stage 1: [X,P₁]_g = {g}. Given a finite list O_n of orbit representatives at stage n with stabilisers:
- **Linear obstruction.** For α ∈ Γ_{g,n}, (e) gives o_n(act(α,e)) = o_n(e) + m_n κ′_*(α) in H^{n+2}(X,A;π_{n+1}).
- **Decide.** The orbit of e contains a liftable element iff o_n(e) ∈ m_nκ′_*(Γ_{g,n}): subgroup membership, by Smith normal form. If so, pick α₀ and lift act(α₀,e) by Manin's Theorem 5.1(e).
- **New orbits.** The liftable elements are act(β,e), β ∈ α₀ + ker(m_nκ′_*). The image of Γ_{n+1} → Γ_n is q_n ker κ′_*, of finite index in ker(m_nκ′_*) (the quotient embeds in the finite group H^{n+2}[m]). Over a fixed element, H^{n+1}(X,A;π_{n+1}) acts transitively on lifts, and the fibre subgroup of Γ_{n+1} acts through σ_*, where σ ∈ Hom(π′_{n+1}, π_{n+1}) = H^{n+1}(K(π′,n+1) × P, o × P; π) is rationally s ≠ 0, so σ_* has finite cokernel. Hence finitely many new orbit candidates, listed explicitly.
- **Merge.** If act(γ,ẽ₁) ≃ ẽ₂, then γ lies in finitely many cosets of the fibre subgroup modulo the finite group H^{n+1}/σ_*H^{n+1}; test each by Theorem 5.1(g).
- **Stabilisers.** P_(0) is a principal E⁰_(0)-bundle over B_(0), so the action on rational classes is free and stabilisers are torsion; enumerate Tors(Γ_{g,n}) and test each element.
- **Termination.** A lift to P_d exists iff O_d ≠ ∅. For cd ≤ d + 1 there is no further obstruction to lifting to Y. ∎

**Remarks.**
- Theorem D covers the affine case, which has no section (a fibrewise torsor), and the twisted case. Example: B = S⁴, Dy₆ = w₄x₃ has d_f = ∞, so lifting is decidable in every dimension. The Hopf fibration S⁷ → S⁴ (Dx₃ = w₄) is also d_f = ∞; independently, a lift exists iff X → S⁴ → HP^∞ is null, which is decidable.
- With B = pt and E⁰ = Π K(π_n, n), the IOA gives a proof of the decidability part of Manin's Theorem A(1) that does not use his maps u and v.
- As in Manin, the scaling searches have no a priori bound; no complexity bound is claimed.

## 8. Threshold status

- **Decidable side (every p, B finite).** Lifting-extension is decidable for cd(X,A) ≤ d_f (Theorem D with d = d_f − 1).
- **Hard side.** It is c.e.-complete at cd = d_f + 1 whenever the first non-affine degree d = d_f satisfies (F1)–(F4) (untwisted below d), or Theorem F′'s A = ∅ condition holds. Nothing is claimed beyond these hypotheses.
- **Retraction.** An earlier version stated that Manin's guess r_f = d_f + 1 holds in general on the hard side and that no counterexample with lower twisting was known. That is withdrawn. The naive fibrewise threshold fails in general: a fibration with d_f = 11 that is decidable on all inputs exists (its write-up is not yet in this repository). So d_f + 1 is a hardness threshold only under (F1)–(F4), and the correct general invariant is open.

**OPEN.**
- (F3) can fail when κ ≥ 4 and fixed slots interact in a base that is not an H-space, e.g. two S⁴ slots over S⁴ with Dw₇ = w₄² (no S⁴ × S⁴ → S⁴ extends (1,1)). A proposed fix replaces Π_{≥3} by any finite complex with a nonzero product class, which needs Lemma R for a non-formal source.
- The correct threshold invariant when there is lower twisting (where neither h̄*b = 0 nor removability applies); see the retraction above.
- Theorem F′ with A = ∅ when im ∂ does not cover im Θ.
- Bases with effective homology but not finite (e.g. Eilenberg–MacLane bases).

## 9. Erratum (harmless) to Manin's Lemmas 3.4 and 3.6(ii)

Manin's Lemma 3.4 states that for every r > 0, χ_r*(H*(H;Z)) ⊆ r·H*(H;Z) + torsion, for H a simply connected finite-type H-space; the proof asserts that χ_r* is multiplication by some r^k on every class. This fails on mixed classes. Take H = BU with Whitney sum: c(rξ) = c(ξ)^r gives

  χ_r* c₂ = r·c₂ + C(r,2)·c₁²,

and H⁴(BU;Z) = Zc₁² ⊕ Zc₂ is torsion-free, so χ₂*c₂ = 2c₂ + c₁² ∉ 2H⁴. The lemma fails for every even r on BU (and holds for odd r there); rationally c₂ = (c₁² − s₂)/2 mixes eigenvalues r² and r. Lemma 3.6(ii) with U = pt is Lemma 3.4 on reduced cohomology and fails likewise.

Nothing downstream breaks. Lemma 3.4 is used only in 3.5 and 3.6(ii); Lemma 4.4 uses 3.3, 3.6(i) and 3.6(iii). Lemmas 3.5 and 3.6(iii) hold with s = r^m, m = rank H^n/tors, by the CH-lemma (check on BU, r = 2, m = 2: χ₄*c₂ = 4c₂ + 6c₁² ∈ 2H⁴). Lemma 3.3 needs one extra line: the inverse limit being a Z[1/q]-module requires lim¹ H^{n−1} to be q-divisible, which is the lim¹ fact of §7.2.
