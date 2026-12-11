# Untwisted split interfaces are decidable: proofs

Status: informal, not independently audited. External inputs: Diekert–Elder, arXiv 1701.03297, Theorem 14.2 (existential sentences with rational constraints and constants over a finitely generated virtually free group are decidable; opened earlier in this collection and used in the same form by RankLawForIntegralBilinearForms Thm 1.1). Proposition 5.1 uses Serre, *Trees*, Ch. I §6.5, Corollary 2 (cited by name, not opened). Everything else is elementary linear algebra over ℚ and ℤ.

## 0. Setting and the dual-space dictionary

An *interface* is a finite family 𝒢 of integral bilinear forms G : ℤ^m × ℤ^n → ℤ. An *instance* has unknown rows u_i ∈ ℤ^m, unknown columns v_j ∈ ℤ^n, constant rows and columns (fixed integer vectors written into the instance) and one-term equations G(u, v) = κ (G ∈ 𝒢, κ ∈ ℤ, u a row and v a column, unknown or constant). The question is solvability.

Write U = ℚ^m, V = ℚ^n. For G ∈ 𝒢 let L_G ⊆ U and K_G ⊆ V be the left and right radicals, and

  A_G = L_G^⊥ = {G(·, v) : v ∈ V} ⊆ U*,  B_G = K_G^⊥ = {G(u, ·) : u ∈ U} ⊆ V*,

the *observation spaces*; dim A_G = dim B_G = rank G. Coordinates in ⋂_G K_G are seen by no equation; dividing them out (and replacing ℤ^n by its image, a lattice, with a basis) changes nothing. **We assume throughout ⋂_G L_G = 0 and ⋂_G K_G = 0, i.e. the B_G span V* and the A_G span U*.**

**Realisable subspaces.** Let 𝔘_V = ⋃_G B_G (a finite union of subspaces). A subspace S ⊆ V* is *realisable* if it is spanned by elements of 𝔘_V. An equation G(c, v) = κ with c a constant row is the affine condition φ(v) = κ with φ = G(c, ·) ∈ B_G. So the affine slices b + S^⊥ of V that an instance can impose on one unknown are exactly those with S realisable (over ℚ; integer points are handled in §3). This is the realisability of PortNumberOfBilinearInterfaces §1, written dually: a column carrier b + Q is realisable iff Q^⊥ is.

**Gates and readers, dually** (PortNumber Lemma 1.1 restated). Let λ have rank 2, let Q ⊆ V be a 2-dimensional realisable carrier and S = Q^⊥ (codimension 2 in V*). Then:
- λ is a *gate form* on Q (λ|U×Q has rank 2) iff Q ∩ K_λ = 0 iff S ⊕ B_λ = V*;
- a rank-2 form μ *reads* a nonzero functional on Q iff dim(S ∩ B_μ) = 1, and the functional it reads is the image of B_μ in V*/S = Q*.
Indeed (Q ∩ K_μ)^⊥ = S + B_μ, so Q ∩ K_μ ≠ 0 iff dim(S ∩ B_μ) ≥ 1, and Q ⊆ K_μ iff B_μ ⊆ S; Lemma 1.1 there says μ reads exactly the functionals vanishing on Q ∩ K_μ when Q ∩ K_μ ≠ 0, and nothing otherwise. A rank-one form reads nothing.

The *column side port number* π_V is 1 + the largest dimension of the space of readable functionals over all realisable column carriers of all gate forms (π_V = 0 if no form has rank ≥ 2); π_U is defined with rows and columns exchanged; π = max(π_U, π_V) is the port number of PortNumber §1.

## 1. Rank

### Theorem 1.1
If π ≤ 2 then every form of 𝒢 has rank ≤ 2.

*Proof.* Let rank G = ρ ≥ 3. Choose a subspace H ⊆ B_G of codimension 2 in B_G and elements f_1, …, f_k of 𝔘_V completing a basis of B_G to a basis of V* (possible since 𝔘_V spans V*). Put S = H ⊕ ⟨f_1, …, f_k⟩: it is realisable (H ⊆ B_G ⊆ 𝔘_V), of codimension 2, and S ∩ B_G = H. So Q = S^⊥ satisfies Q ∩ K_G = 0 and dim(Q/(Q ∩ K_G)) = 2 < ρ; by PortNumber Lemma 1.1, G is a gate form on Q and reads every functional on Q. So π_V = 3. ∎

From now on all forms have rank ≤ 2. The distinct planes B_λ (λ of rank 2) are the *right views* 𝒫_V; the distinct planes A_λ are the *left views* 𝒫_U. Rank-one forms contribute lines to 𝔘 but no views.

## 2. The side characterisation: no readable functional ⟺ split

Let σ_V : ⊕_{P ∈ 𝒫_V} P → V* be the sum map.

**Definition.** The family is *V-split* if for every realisable S ⊆ V*,

  σ_V^{−1}(S) = ⊕_{P ∈ 𝒫_V} (S ∩ P).

Equivalently: for every realisable S and every P ∈ 𝒫_V, P ∩ (S + Σ_{P′ ≠ P} P′) = P ∩ S. (A relation Σ p_{P′} ∈ S with every p_{P′} ∈ S is already in ⊕(S ∩ P′).) With S = 0: the right views are linearly independent. *U-split* is the same on the row side.

*Meaning.* Let β : V → ⊕_P F_P, F_P = V/K_P, be the joint view map. For a realisable S the image W = β(S^⊥) has annihilator {(p_P) : Σ_P p_P ∈ S} = σ_V^{−1}(S) in ⊕_P P = (⊕_P F_P)*. A subspace of a direct sum is a product of subspaces of the factors iff its annihilator is. So V-split says: **whatever pins an instance puts on one unknown column, the views of that column remain independent of each other.**

**A simple sufficient criterion.** If V* = (⊕_P P) ⊕ C for some subspace C such that every rank-one line lies in a single summand (some P or C), the family is V-split: a realisable S is spanned by vectors each lying in one summand, so S is the direct sum of its intersections with the summands, and σ_V^{−1}(S) splits accordingly.

### Theorem 2.1
For a family of forms of rank ≤ 2: π_V ≤ 1 ⟺ the family is V-split. Symmetrically π_U ≤ 1 ⟺ U-split. Hence π ≤ 1 ⟺ split on both sides.

*Proof of ⇐.* Let Q be a realisable carrier of a gate form λ, S = Q^⊥, and μ a rank-2 form. If B_μ = B_λ then S ∩ B_μ = 0 and μ is not a reader. Otherwise, W = β(Q) is a product by splitness: W = ⊕_P (W ∩ F_P). Since Q ∩ K_λ = 0, β_λ maps Q isomorphically onto F_λ, so dim W = 2 = dim pr_λ(W) = dim(W ∩ F_λ), hence W = W ∩ F_λ and β_μ(Q) = 0, i.e. Q ⊆ K_μ, i.e. B_μ ⊆ S. So μ reads nothing. Rank-one forms read nothing. Hence π_V ≤ 1.

*Proof of ⇒.* Suppose the family is not V-split. A *witness* is a triple (S, P, p) with S realisable, P ∈ 𝒫_V, p ∈ P ∖ S, and p ∈ S + Σ_{P′ ≠ P} P′. Choose a witness with dim S maximal.

(a) *S is a hyperplane.* For x ∈ 𝔘_V, if x ∉ S and p ∉ S + ⟨x⟩, then (S + ⟨x⟩, P, p) is a witness with larger S (S + ⟨x⟩ is realisable). So x ∈ S or p ∈ S + ⟨x⟩; in both cases x ∈ S + ⟨p⟩. As 𝔘_V spans V*, V* = S + ⟨p⟩, and p ∉ S.

(b) Since p ∉ S but p ∈ S + Σ_{P′ ≠ P} P′, some P_μ ≠ P =: P_λ satisfies P_μ ⊄ S. Also P_λ ⊄ S. So ℓ_λ = P_λ ∩ S and ℓ_μ = P_μ ∩ S are lines.

(c) *Case ℓ_λ = ℓ_μ.* Then the distinct planes P_λ, P_μ meet in the line ℓ_λ. Take s ∈ P_μ ∖ P_λ and elements f_i ∈ 𝔘_V with P_λ ⊕ ⟨s⟩ ⊕ ⟨f_i⟩ = V*. Put S′ = ⟨s, f_i⟩: realisable, codimension 2, S′ ⊕ P_λ = V*, so λ is a gate form on Q = S′^⊥. S′ ∩ P_μ ∋ s, and S′ ⊉ P_μ (else P_μ ∩ P_λ ⊆ S′ ∩ P_λ = 0). So dim(S′ ∩ P_μ) = 1: μ is a reader.

(d) *Case ℓ_λ ≠ ℓ_μ.* Let f_1 span ℓ_μ and f_2 span ℓ_λ (both lie in 𝔘_V, being vectors of P_μ, P_λ). S is spanned by elements of 𝔘_V ∩ S; extend {f_1, f_2} by such elements f_3, …, f_k to a basis of S, and put H = ⟨f_1, f_3, …, f_k⟩. H is realisable, of codimension 2 in V*, H ∩ P_λ ⊆ S ∩ P_λ = ℓ_λ and ℓ_λ ⊄ H, so H ∩ P_λ = 0 and H ⊕ P_λ = V*: λ is a gate form on H^⊥. And ℓ_μ ⊆ H ∩ P_μ ⊆ S ∩ P_μ = ℓ_μ: μ is a reader.

In both cases π_V ≥ 2. ∎

### Remarks 2.2
1. *Realisability is essential.* Without it, two rank-2 forms with different right radicals always produce a reader (choose any 2-dimensional Q with Q ∩ K_λ = 0 and Q ∩ K_μ a line). With it, the *fan* u·y, u·y′ on ℤ² × ℤ⁴ (one left view, two independent right views) is split and has no reader. So "no readable functional on either side" is not the same as "all rank-2 forms share both radicals (one pencil)": split families include pencils, fans, trees and cycles of views, direct sums, and rank-one forms inside summands.
2. *Diagonal families.* For Σ_{b ∈ S_λ} c_{λb}u_bv_b with supports of size ≤ 2, the views are the coordinate planes of the edges of the support graph. Split on both sides ⟺ the support graph is a matching (overlapping coordinate planes are non-split by (c)). This recovers PortNumber Thm 1.4's π ≤ 1 clause.
3. *What non-split looks like.* By the proof, non-splitness always shows up either as two overlapping views (the 2-edge path type, now known to be universal: TwoEdgePathIsUniversal, same release) or as a realisable hyperplane on which two views leave different traces (for instance a rank-one form whose line crosses two independent views, or three pairwise transversal planes in a 4-space; see OneSidedThreePortGateIsUniversal, same release, for the latter).

## 3. Untwisted split interfaces are decidable

**Views and their lattices.** For A ∈ 𝒫_U put E_A = U/L_A (L_A the common left radical of the forms with left view A) with the lattice E_A(ℤ) = image of ℤ^m; similarly F_B = V/K_B ⊇ F_B(ℤ) for B ∈ 𝒫_V. A rank-2 form λ with views (A, B) induces a nondegenerate pairing λ̄ : E_A × F_B → ℚ, integral on the natural lattices. The *view graph* is the bipartite multigraph on 𝒫_U ⊔ 𝒫_V with one edge A–B for each rank-2 form λ with views (A, B).

**Definition (untwisted).** The family is *untwisted* if one can choose a homothety class of lattices [Λ_A] in each E_A and [Λ_B] in each F_B such that, for every rank-2 form λ with views (A, B), λ̄ restricted to Λ_A × Λ_B is a nonzero rational multiple of a unimodular pairing. In bases of the chosen lattices, λ̄ has matrix c_λU_λ with c_λ ∈ ℚ^× and U_λ ∈ GL_2(ℤ).

Each edge transports lattice classes bijectively (Λ_A determines the class of its λ̄-dual in F_B), so on a view forest one can always propagate a choice: **a family whose view graph is a forest is untwisted.** Two forms on the same pair of views are compatible iff their "ratio" M_λM_μ^{−1} fixes a lattice class (§5).

### Theorem 3.1
Every interface over ℤ that is split on both sides and untwisted is decidable. More precisely, an instance is solvable iff one of finitely many computable existential sentences with rational constraints and constants over GL_2(ℤ) is true; these are decided by Diekert–Elder Theorem 14.2.

*Proof.* Fix an instance. All steps are finite guesses ("guess" = finite disjunction, computable).

*Step 1: rank-one equations become pins.* An equation φ(u)ψ(v) = κ for a rank-one form G = φ ⊗ ψ (φ, ψ integral, primitive up to a fixed integer factor absorbed into κ) is, for κ ≠ 0, the disjunction over the divisors δ of κ of (φ(u) = δ ∧ ψ(v) = κ/δ), and for κ = 0 the disjunction (φ(u) = 0) ∨ (ψ(v) = 0). Equations G(c, v) = κ with c constant are pins ψ(v) = κ with ψ = G(c, ·) ∈ B_G. Equations between two constants are checked. After guessing, the instance consists of rank-2 equations λ(u, v) = κ between unknowns and a finite set of pins φ(z) = δ on each unknown z, every φ lying in 𝔘.

*Step 2: per-unknown view constraints.* Fix an unknown column v with pin set Φ_v; let S_v = span Φ_v (realisable) and Λ_v = {v ∈ ℤ^n : φ(v) = δ_φ for φ ∈ Φ_v}, an affine lattice (emptiness is decided by Hermite normal form). Every remaining equation depends on v only through its views β_B(v) ∈ F_B. The set β(Λ_v) of joint views is an affine lattice c_v + M_v in ⊕_B F_B, with M_v spanning W_v = β(S_v^⊥). By V-splitness W_v = ⊕_B W_{v,B} with W_{v,B} = pr_B(W_v). Let M_{v,B} = pr_B(M_v), a full lattice in W_{v,B}. Then M_v ⊆ ⊕_B M_{v,B} with finite index; let N_v be a positive integer with N_v·⊕_B M_{v,B} ⊆ M_v. A tuple (y_B) lies in c_v + M_v iff each y_B ∈ pr_B(c_v) + M_{v,B} and the tuple of residues of y_B − pr_B(c_v) modulo N_vM_{v,B} lies in the (computable, finite) image of M_v. Guess the residue tuple. What remains is a *separate* constraint on each view vector:

  y_{v,B} ∈ c_{v,B} + N_vM_{v,B},  an affine lattice of rank 0, 1 or 2 in F_B,

and the views of v are otherwise unrelated: every family of view vectors satisfying these constraints comes from some v ∈ Λ_v, and all equations see v only through its views. Rows are treated the same way, using U-splitness.

*Step 3: coordinates from untwistedness.* Choose lattices in the untwisted classes, scaled so that Λ_B ⊇ F_B(ℤ) (and Λ_A ⊇ E_A(ℤ)), and bases identifying them with ℤ². All view vectors are now integral, every view constraint is an affine-lattice condition inside ℤ², and an equation λ(u, v) = κ between an unknown row u and column v reads

  c_λ x^T U_λ y = κ,  x = view of u in A_λ, y = view of v in B_λ;

reject if κ/c_λ ∉ ℤ. With J = (0 1; −1 0) we have x^TU y = det(x, C_λ y) for C_λ = J^{−1}U_λ ∈ GL_2(ℤ).

*Step 4: group form.* Guess which view vectors are 0; for those, evaluate their equations (value 0) and delete them. Every other view vector is x = g·Ae_1 with g ≥ 1 its content and A ∈ SL_2(ℤ). Contents: if x occurs in an equation with κ ≠ 0, or its affine constraint is a line not through 0, or a point, then g lies in an explicit finite set (it divides κ/c_λ, resp. det(c, m) for the line c + ℤm, resp. is the content of the point); guess it. Otherwise all equations of x have right side 0 and are homogeneous in g, and the only condition on g is the affine-lattice constraint, which depends on g only through g mod N for a suitable N (for a line through 0, through the arithmetic progression in which g must lie); guess the residue class, which contains positive integers. In every case the constraint on x becomes A ∈ R_x for a rational subset R_x ⊆ SL_2(ℤ):
- a congruence condition (rank-2 affine lattice, given g): a finite union of cosets of the principal congruence subgroup Γ(N), finitely generated of finite index, hence rational;
- a line condition φ(Ae_1) = δ′ (rank ≤ 1, given g): with φ = h·φ_0, φ_0 primitive and C ∈ SL_2(ℤ) with first row φ_0, this is A ∈ C^{−1}{X : X_11 = δ′/h}, a translate of a finite union of double cosets ⟨T⟩X⟨T⟩ (as in SupportGraphDichotomyForDiagonalInterfaces Thm 3), intersected with a congruence condition if needed (intersections are handled by copies A = A′ carrying one constraint each).

An equation det(gAe_1, C_λ hBe_1) = κ′ (κ′ = κ/c_λ) becomes, since det(Ae_1, w) = (A^{−1}w)_2 for A ∈ SL_2(ℤ),

  A X = C_λ B,  X ∈ L^±(κ′/(gh)) = {X ∈ GL_2(ℤ) : X_21 = κ′/(gh)}

(reject if gh ∤ κ′; if κ′ = 0 the contents drop out). L^±(d) is rational in GL_2(ℤ) (RankLaw, proof of Thm 1.2).

*Step 5.* The instance is solvable iff for some guess the resulting existential sentence with rational constraints and constants C_λ over GL_2(ℤ) ≅ D_4 ∗_{D_2} D_6 holds. Conversely a solution of the group sentence gives view vectors x = gAe_1 satisfying every view constraint and every equation, hence (Step 2) unknowns u, v solving the instance. GL_2(ℤ) is finitely generated and virtually free; Diekert–Elder Theorem 14.2 decides the sentence. ∎

### Corollary 3.2 (cells recovered and new)
(a) Every integral form of rank ≤ 2 (RankLaw Thm 1.1: one view on each side, one edge).
(b) Diagonal matchings with sign-proportional weights (SupportGraph Thm 3): split by Remark 2.2(2); two forms c u_bv_b + c′u_{b′}v_{b′}, e u_bv_b + e′u_{b′}v_{b′} on one edge have ratio diag(c/e, c′/e′), which fixes a lattice class iff (c/e)/(c′/e′) = ±1 (diag(1, r) with r = ±s², s = a/b in lowest terms, has integral trace after scaling iff (b² ± a²)/(ab) ∈ ℤ, i.e. a = b = 1). So sign-proportional ⟺ untwisted, and Thm 3.1 is exactly SupportGraph Thm 3 on matchings.
(c) Finite products and direct sums of decidable cells (ProductReadoutLaw Cor 3.2(c) for Λ = ℤ × ℤ).
(d) **New:** every split untwisted family, diagonal or not. Examples: fans (one left view, any number of independent right views, e.g. u·y_1, …, u·y_k on ℤ² × ℤ^{2k} with any unimodular-up-to-scalar matrices); view trees; even view cycles with trivial holonomy, e.g. the four forms u_{[1]}·v_{[1]}, u_{[1]}·v_{[2]}, u_{[2]}·v_{[1]}, u_{[2]}·v_{[2]} on ℤ⁴ × ℤ⁴ (u_{[1]} = (u_1, u_2) etc.); rank-one forms added inside the summands of a decomposition as in §2.

## 4. Twisted split interfaces: the group they reduce to

### Theorem 4.1
Let the family be split on both sides (untwisted or not). Choose any lattices in the views; let C_λ ∈ GL_2(ℚ) be the matrices of the forms in these bases (as in Step 3, with c_λ = 1), and let M be the product of the primes dividing a denominator or the determinant of some C_λ. Then instances are Turing-reducible to existential sentences with rational constraints and constants over the finitely generated group G_M = GL_2(ℤ[1/M]), in which the unknowns are constrained to the subgroup SL_2(ℤ).

*Proof.* Steps 1, 2 and 4 of Theorem 3.1 do not use untwistedness. An equation becomes det(gAe_1, hC_λBe_1) = κ with A, B ∈ SL_2(ℤ). Write C_λ = r·C_0 with r ∈ ℚ^× and C_0 ∈ M_2(ℤ) primitive (entries coprime), det C_0 = n_0. Then det(Ae_1, C_0Be_1) = (A^{−1}C_0B)_21, so the equation is

  A X = C_0 B,  X ∈ Z(n_0, e) := {X ∈ M_2(ℤ) primitive : det X = n_0, X_21 = e},  e = κ/(ghr),

because A^{−1}C_0B runs through SL_2(ℤ)C_0SL_2(ℤ), which is the set of primitive integer matrices of determinant n_0 (Smith normal form). Z(n_0, e) is invariant under left and right multiplication by ⟨T⟩ (T = (1 1; 0 1) changes neither row 2 nor column 1), and it is a finite union of double cosets ⟨T⟩X⟨T⟩: for e ≠ 0, X = (a b; e d) is determined in its double coset by a mod e and d mod e (then b = (ad − n_0)/e); for e = 0, ad = n_0 has finitely many solutions and b matters only modulo gcd(a, d). All these matrices lie in G_M (their determinant n_0 is a unit of ℤ[1/M]). So Z(n_0, e) is a rational subset of G_M, SL_2(ℤ) is a finitely generated subgroup hence rational, and the view constraints of Step 4 are rational subsets of SL_2(ℤ), hence of G_M. ∎

*Remarks.* (1) If the family is untwisted the lattices can be chosen with every C_0 ∈ GL_2(ℤ), M = 1, and Theorem 3.1 is recovered. (2) The smallest twisted split families are twisted pencils (two non-sign-proportional forms on one pair of views; the twisted matching u_1v_1 + u_2v_2, u_1v_1 + 2u_2v_2 of SupportGraph §4(b)), and, for one-family systems, a single non-unimodular binary form such as ⟨1⟩ ⊕ ⟨2⟩ (§6). G_M = GL_2(ℤ[1/M]) is an amalgam of two copies of GL_2(ℤ) over a congruence subgroup when M = p, and contains the exponent equations of BS(1, p²); this is the same group to which ProductReadoutLawAndTheDecidableSide Thm 4.1 reduces rank-two completion over ℤ[1/p]. **So the twisted cell over ℤ and the S-integer cell meet in one group problem.** Rational constraints over G_M are not covered by Diekert–Elder (G_M is not virtually free) and we do not decide them.

## 5. Deciding untwistedness

### Proposition 5.1
Untwistedness is decidable (modulo Serre's fixed-point lemma, cited by name).

*Proof.* Work in one connected component of the view graph; fix a root view E_r and a spanning tree. Transport along an edge λ from A to B sends a lattice Λ ⊆ E_A to its λ̄-dual in F_B; in bases (λ̄(x, y) = x^TMy, Λ = gℤ²) the dual is M^{−1}g^{−T}ℤ², and transporting A → B → A′ along λ, then λ′ backwards, is induced by the linear map M′^{−T}M^T. Since the view graph is bipartite, every closed walk based at r has even length and its transport is induced by an element h ∈ GL(E_r)(ℚ) ≅ GL_2(ℚ). The family is untwisted iff the group H generated by the holonomies h_1, …, h_k of the fundamental cycles (finitely many) fixes a homothety class of lattices in E_r: propagate that class along the tree.

A lattice class is determined by its completions at all primes, chosen independently at finitely many primes. Let 𝔭 be the finite set of primes dividing an entry, a denominator or the determinant of some h_i^{±1}. For p ∉ 𝔭 every h_i lies in GL_2(ℤ_p) and fixes the standard vertex of the Bruhat–Tits tree X_p of PGL_2(ℚ_p). For p ∈ 𝔭, H fixes a vertex of X_p iff (i) every h_i has v_p(det h_i) even (an element of odd determinant valuation exchanges the two vertex types, so it fixes no vertex), and (ii) the action, now without inversions, has a global fixed point; by Serre's lemma (a group generated by s_1, …, s_k acting on a tree without inversion has a fixed point if every s_i and every s_is_j has one) this holds iff every h_i and h_ih_j is elliptic. An element h with v_p(det h) = 2a is elliptic iff p^{−a}h has characteristic polynomial in ℤ_p[t] (that is, iff p^{−a}h lies in a compact subgroup, hence in a conjugate of GL_2(ℤ_p)). All tests are finite computations with rational numbers. ∎

## 6. One-family systems

For one-family systems (U = V, unknowns u_i, equations G(u_i, u_j) = κ including i = j) the same proof works with one family of views: the view graph is an arbitrary graph with loops, and a loop or an odd cycle transports a lattice class by duality. Untwisted then requires, for a loop with form G on the view E, a lattice Λ ⊆ E with G|Λ×Λ a rational multiple of a unimodular form. Splitness is the one-sided condition for the one view family. Step 4 uses GL_2(ℤ) and the identity det(Ae_1, MAe_1) = det(A)(A^{−1}MA)_21 as in RankLaw Thm 1.2. **So the open non-unimodular one-family Gram cell of RankLaw §3 is exactly the twisted case.** For example, for G = ⟨1⟩ ⊕ ⟨2⟩ and Λ = gℤ² (g ∈ GL_2(ℚ)) the Gram matrix g^TGg has determinant 2·det(g)², while c·U with U unimodular has determinant ±c²; since 2 is not ± a rational square, G is twisted; it reduces by Theorem 4.1 to GL_2(ℤ[1/2]).

## 7. Invariance

Are the classes involved artefacts of the presentation?

### Proposition 7.1
V-splitness, U-splitness and untwistedness are invariant under (a) GL_m(ℤ) × GL_n(ℤ) changes of coordinates, (b) transposition (exchanging the two sides), (c) multiplying forms by nonzero integers, (d) adding or removing coordinates seen by no form, (e) pullback along surjective linear maps φ : ℤ^{m′} → ℤ^m, ψ : ℤ^{n′} → ℤ^n (forms G∘(φ × ψ)), (f) direct sums of interfaces. They are preserved by (g) passing to a subfamily and (h) restricting the columns (or rows) to a realisable subspace.

*Proof.* (a)–(d) change neither the observation spaces up to isomorphism nor the views and their lattices up to commensurability (untwistedness only involves lattice classes chosen freely). (e) ψ* : V* → V′* is injective and maps every B_G onto B_{G∘(φ×ψ)}, so realisable subspaces, planes and σ correspond, and the views F_B are unchanged. (f) Realisable subspaces of a direct sum are direct sums (they are spanned by vectors lying in one summand), σ^{−1} splits accordingly, and lattice classes are chosen summandwise. (g) Adding forms never destroys a gate with a reader: a witness (S, λ, μ) of π_V ≥ 2 for a subfamily, with S realisable in the span V_0* of the subfamily's observation spaces, extends to S ⊕ F with F spanned by elements of 𝔘_V complementing V_0*; then (S ⊕ F) ∩ V_0* = S, so the gate and reader conditions are unchanged. So π_V(subfamily) ≤ π_V(family), and Theorem 2.1 transfers splitness; untwistedness restricts. (h) If Q_0 = S_0^⊥ with S_0 realisable, the observation spaces of the restricted family are (B_G + S_0)/S_0 ⊆ V*/S_0, its realisable subspaces are (S″ + S_0)/S_0 with S″ ⊇ S_0 realisable, a plane P with P ∩ S_0 = 0 maps to a plane P′ = (P + S_0)/S_0 with P′ ∩ (S″/S_0) = (P ∩ S″ + S_0)/S_0 ≅ P ∩ S″ (as S_0 ⊆ S″ and P ∩ S_0 = 0), and codimensions are preserved, and planes meeting S_0 drop to rank ≤ 1. So gates and readers of the restriction come from gates and readers of the family, and π_V can only drop; on the row side observation spaces shrink inside the old ones, and the old splitness relation restricts. ∎

So the decidable class of Theorem 3.1 is closed under every *linear* construction used in the universality proofs of this collection (pullback onto minors, subfamilies, slices, sums).

**What cannot be invariant.** (1) The port number itself is not invariant under pp-definitional expansion: adjoining the pp-definable 4-ary block relation of the 2-edge path raises π from 2 to 3 (TwoEdgePathIsUniversal, same release; the 2-edge path is universal although π = 2). So π was never the right necessity invariant. (2) Under arbitrary computable reductions no invariant can separate more than "universal / not universal": any two decidable nontrivial problems are many-one equivalent. (3) The invariant that is meaningful is the class of the interface under pp-constructions; "split on both sides and untwisted" is a sufficient syntactic condition for the decidable class, closed under the linear constructions above. Whether it is also closed under adjoining arbitrary pp-definable one-term relations is equivalent to deciding the open cells of §8 below.

## 8. The escape set: exactly which interfaces are not covered

For one-term families over ℤ:

| class | readable dimension (column side, row side) | status |
|---|---|---|
| some form of rank ≥ 3 | single-equation gate with 2 readable directions | universal (RankLaw 2.1) |
| split both sides, untwisted | (0, 0) | **decidable (Thm 3.1)** |
| split both sides, twisted | (0, 0) | reduces to rational constraints over GL_2(ℤ[1/M]) (Thm 4.1); open |
| non-split one side only, every carrier with ≤ 1 readable direction | (≤ 1, 0) | open (smallest: u·(v_1, v_2), u·(v_3, v_2) on ℤ² × ℤ³) |
| non-split one side, a carrier with 2 readable directions (π = 3) | (2, 0) | universal in the example of OneSidedThreePortGateIsUniversal (same release); general π = 3 compile not written |
| readable directions on both sides, forming a readable pair with λ* ≠ 0 | (≥ 1, ≥ 1) | universal for the 2-edge path and all non-matching diagonal families (TwoEdgePathIsUniversal, same release); general two-sided criterion: DualPairingCriterionForRankTwoBlocks (same release) |
| readable directions on both sides, λ* = 0 | (≥ 1, ≥ 1) | **corrected:** not known to be universal. The alternating two-edge path (DualPairingCriterionForRankTwoBlocks Ex. 3.2) is of this kind; it interprets positive existential (ℤ; +, \|) (AlternatingTwoPathInterpretsDivisibilityArithmetic), so it is NP-hard and not semilinear, and is conjecturally decidable (IsotropicBlocksAreLocallyTame) |

The proved necessity statement of this package is the second line. The genuinely open necessity cells are the third and fourth lines.
