# Strong semilattices of groups and rings as back ends for the bilinear theorem

**Status:** informal, not independently audited. Written proofs. The hard directions rest on the integral bilinear undecidability theorem (Manin's Conjecture 7.2 as proved in [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/PROOF.md), hence on Koymans–Pagano where a residue field of the centre is not Q) through the back ends already in this repository. Nothing here is Lean.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Push-down lemma: for any strong semilattice S = [Y; G_α; φ] (groups or rings, any Y), a system whose right sides all lie in one component G_γ is solvable in S iff the same system is solvable in G_γ | proved |
| 2 | Transfer: every bridge (B1)–(B3) into equations of a component is a bridge into S, with the same compiler | proved (corollary of 1) |
| 3 | Clifford dichotomy: Y finite, components finitely generated virtually nilpotent, structure maps computable. Equations with constants over S are decidable iff every component is virtually abelian; otherwise coefficient-free systems with right sides in a fixed finite set are Σ⁰₁-complete | proved, given the bilinear theorem |
| 4 | Ring dichotomy: Y finite, components rings with finitely generated additive group. Bilinear systems over S are decidable iff every ⟨R_α R_α⟩ is finite; otherwise chain systems (two terms, ±1, fixed finite right sides) are Σ⁰₁-complete | proved, given the bilinear theorem |
| 5 | Finiteness of Y is needed for the decidable directions: with all groups trivial, S = Y, and there are computable semilattices with Σ⁰₁-complete equations | proved in the companion package SemilatticeRowGadgetNoGo |

So for these classes the semilattice is invisible to decidability: S is Σ⁰₁-complete iff some component is. The companion package CliffordGluingCreatesBilinearHardness shows that this fails once components with decidable but non-virtually-nilpotent groups (free groups) are allowed: the structure maps can then manufacture a bilinear bridge that no component has.

---

## 0. The bridge interface (recalled, self-contained)

Fix a nonzero Z-bilinear map β: U × V → W of finitely generated free abelian groups. A *raw system* over β is a finite list of rows Σ a^q_{ij} β(u_i, v_j) = c_q (a^q_{ij} ∈ Z, c_q ∈ W, unknowns u_i ∈ U, v_j ∈ V). A *chain system* has at most two pairing terms per row, coefficients ±1, and right sides in a fixed finite set F_β depending only on β.

- (M) Raw systems over β are Σ⁰₁-complete: [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/PROOF.md) §1.
- (M2) Chain systems over β are Σ⁰₁-complete: [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §3.

A **bridge** from β to a decision problem P is: sets L, R with maps λ: L → U, ρ: R → V whose images U′, V′ are subgroups (B1); β′ = β|_{U′×V′} ≠ 0 (B2); a computable τ from chain systems over β′ to instances of P with τ(S) ∈ P iff some x_i ∈ L, y_j ∈ R satisfy the rows with u_i = λx_i, v_j = ρy_j (B3). *Transfer:* a bridge makes P Σ⁰₁-hard, because U′, V′ are free of finite rank and (M2) applies to β′. ("Raw bridge": same with raw systems and (M).)

**Row-gadget criterion.** For equation-type problems (a structure G, a class of term expressions closed under substitution, permitted constants G_0), a bridge is produced by: (G1) expressions X, Y with value sets L, R and maps λ, ρ onto subgroups U′, V′; (G2) β(U′, V′) ≠ 0; (G3) an injective map ι from a subgroup W″ ⊇ ⟨β(U′,V′)⟩ into G with ι(F_{β′}) ⊆ G_0; (G4) for each choice of signs an expression T_ε with T_{ε₁ε₂}(x_1,y_1,x_2,y_2) = ι(ε₁β(λx_1,ρy_1) + ε₂β(λx_2,ρy_2)) and T_ε(x,y) = ι(εβ(λx,ρy)). The compiled instance sends each row to T(X(z), Y(w), …) = ι(c) with fresh variables per unknown.

**Lemma C (torsion on the output side).** Let β_0: U_0 × V_0 → W_0 be biadditive on finitely generated abelian groups, T the torsion of W_0, e its exponent. Then β_0 induces a bilinear β̄ on the torsion-free quotients, w + T ↦ ew is an injective homomorphism ι: W_0/T → W_0, e·Σ a_{ij}β_0(u_i,v_j) = ι(Σ a_{ij}β̄(ū_i, v̄_j)), and β̄ ≠ 0 iff ⟨β_0(U_0,V_0)⟩ is infinite. (If nt = 0 then nβ_0(t,v) = 0, so torsion pairs into T; eT = 0 gives well-definedness; ew = 0 forces w ∈ T.)

**Corollary 0 (rings).** For a ring A with finitely generated additive group and ⟨AA⟩ infinite, bilinear systems Σ a_{ij} x_i y_j = c over A have a bridge (hence chain systems compiled into A are Σ⁰₁-complete): take X = Y = identity, λ = ρ = the quotient by torsion, ι from Lemma C, T(x_1,y_1,x_2,y_2) = e(ε₁x_1y_1 + ε₂x_2y_2). If ⟨AA⟩ is finite the problem is decidable (the finite case of the dichotomy in ManinExtensions §1; also Theorem 4(a) below with |Y| = 1).

---

## Setting

A **strong semilattice of groups** (Clifford semigroup) S = [Y; G_α; φ_{α,β}] consists of a semilattice Y (written with meet ∧, α ≥ β iff α∧β = β), pairwise disjoint groups G_α (α ∈ Y), and homomorphisms φ_{α,β}: G_α → G_β for α ≥ β with φ_{α,α} = id and φ_{β,γ}∘φ_{α,β} = φ_{α,γ}. On S = ⊔ G_α:

  a·b = φ_{α,α∧β}(a) φ_{β,α∧β}(b) for a ∈ G_α, b ∈ G_β,   a⁻¹ = inverse in G_α.

This is an inverse semigroup with central idempotents e_α (the identities of the G_α), and every such semigroup arises this way (Clifford; see Howie, *Fundamentals of Semigroup Theory*, Thm 4.2.1). Terms are built from unknowns and constants with · and ⁻¹. A free-group word w is read as the corresponding term (inverse letters become ⁻¹).

A **strong semilattice of rings** [Y; R_α; φ] is the same with rings (not necessarily unital or associative) and ring homomorphisms; sum and product are defined by pushing both arguments to R_{α∧β}. It is an additively inverse semiring (a Clifford semiring). A bilinear row is Σ a_{ij} x_i y_j = c with integers a_{ij} not all zero, terms with a_{ij} = 0 omitted, n·t meaning t + ⋯ + t and (−n)·t its additive inverse in its component.

For γ ∈ Y write S_{≥γ} = ⊔_{α≥γ} G_α and π_γ: S_{≥γ} → G_γ, a ↦ φ_{α,γ}(a) for a ∈ G_α.

## 1. Push-down lemma

**Lemma 1.1.** S_{≥γ} is a subsemigroup closed under ⁻¹ (subsemiring in the ring case), and π_γ is a homomorphism preserving ⁻¹ (a semiring homomorphism).

*Proof.* α, β ≥ γ implies α∧β ≥ γ. For a ∈ G_α, b ∈ G_β: π_γ(ab) = φ_{α∧β,γ}(φ_{α,α∧β}(a)φ_{β,α∧β}(b)) = φ_{α,γ}(a)φ_{β,γ}(b) by the composition rule. Same for + in the ring case, and inverses are preserved by homomorphisms. □

**Lemma 1.2 (component of a term).** If the unknowns and constants occurring in a term t take values in components α_1, …, α_k, the value of t lies in G_{α_1∧⋯∧α_k}. In the ring case the same holds for a row Σ a_{ij}x_iy_j with the meet over all unknowns occurring in a term with nonzero coefficient.

*Proof.* Induction on t, from the multiplication rule; ⁻¹ preserves the component. □

**Theorem 1 (push-down).** Let Σ be a finite system of equations t_q = g_q (groups: terms with constants; rings: bilinear rows) with every right side g_q in one component G_γ, and every left side containing at least one unknown or constant. Then Σ is solvable in S iff it is solvable in G_γ (unknowns and the constants read in G_γ via π_γ, which fixes constants already in G_γ).

*Proof.* (⇐) G_γ ⊆ S and the operations of S restrict to those of G_γ. (⇒) Let s be a solution in S. By Lemma 1.2 the value of t_q lies in the component of the meet of the components of its letters, and it equals g_q ∈ G_γ, so every unknown and constant occurring in t_q lies in S_{≥γ}. Unknowns occurring in no equation are irrelevant. Apply π_γ: by Lemma 1.1, π_γ(t_q(s)) = t_q(π_γ(s)) computed in G_γ, and π_γ(g_q) = g_q. □

Remarks. (i) No pinning equation such as x x⁻¹ = e_γ is needed. (ii) A free-group word that reduces to 1 still forces its letters into S_{≥γ}; that is harmless. (iii) Constants of S outside S_{≥γ} cannot occur in a solvable equation with right side in G_γ.

**Corollary 2 (transfer).** Let P_γ be a problem of systems over G_γ with right sides in G_γ (coefficient-free group systems, systems with constants from S_{≥γ}, bilinear rows) and P_S the same problem over S. The identity map on instances is a many-one reduction P_γ ≤ P_S. Hence every bridge (B1)–(B3) into P_γ (§0) is a bridge into P_S with the same τ, and the transfer statement of §0 applies to S.

## 2. Groups: the Clifford dichotomy

**Theorem 3.** Let Y be finite, each G_α a finitely generated virtually nilpotent group given effectively (a finite presentation together with a finite-index normal free abelian or nilpotent subgroup and coset representatives), and the φ_{α,β} given by images of generators.

(a) If every G_α is virtually abelian, solvability of finite systems of equations with constants over S is decidable, uniformly in this data.

(b) If some G_γ is not virtually abelian, there are a fixed finite set Φ ⊂ G_γ and coefficient-free words w_q (part of the input) such that solvability of systems w_q(X) = g_q, g_q ∈ Φ, over S is Σ⁰₁-complete. There is also a fixed word tuple and g_0, g_1 ∈ G_γ^s with {t : g_0 g_1^t ∈ w(S^k)} Σ⁰₁-complete.

*Proof of (b).* [GroupEquations](../ManinThresholdCompanions/GroupEquations.md), Theorem (b), gives both statements for G_γ, with Φ and g_0, g_1 in the centre of a finite-index subgroup H of G_γ, in particular in G_γ. By Theorem 1 the same systems have the same solvability over S (the coordinatewise right sides g_0g_1^t lie in G_γ). Solvability over S is c.e. since S is computable. □

*Proof of (a).* Fix a system Σ with unknowns x_1, …, x_n.

Step 1 (components). Guess the component α_i of each x_i (|Y|^n choices). By Lemma 1.2 the component of every term is now determined; discard the guess unless both sides of every equation lie in the same component. An equation of component γ becomes the group equation t̄ = t̄′ in G_γ obtained by replacing each x_i by φ_{α_i,γ}(x_i) and each constant c ∈ G_α by φ_{α,γ}(c).

Step 2 (normal forms). For each α choose a finite-index normal subgroup A_α ≅ Z^{n_α} of G_α. Replace A_α by A′_α = A_α ∩ ⋂_{γ≤α} φ_{α,γ}^{-1}(A_γ): an intersection of finitely many finite-index normal subgroups, so finite-index, normal, free abelian, and computable (each φ^{-1}(A_γ) is the kernel of the computable map to the finite group G_γ/A_γ). Then φ_{α,γ}(A′_α) ⊆ A_γ for all γ ≤ α, which is all that is used. Fix coset representatives r_{α,f} of G_α/A′_α (f in the finite quotient F_α). Write every element of G_α as v·r_{α,f} with v ∈ A′_α, and every element of G_γ as v·r with v ∈ A_γ and r a representative of G_γ/A_γ.

Step 3 (linearisation). Guess the coset f_i of each x_i, so x_i = v_i r_{α_i,f_i} with unknown v_i ∈ A′_{α_i} ≅ Z^{m_i}. Then φ_{α_i,γ}(x_i) = M_{i,γ}(v_i)·φ_{α_i,γ}(r_{α_i,f_i}), where M_{i,γ}: A′_{α_i} → A_γ is the integer matrix of φ restricted to A′_{α_i} and the second factor is a known element of G_γ. Every letter of t̄ is now of the form (lattice element linear in the v's)·(known element). In G_γ = A_γ·{representatives}, moving all lattice parts to the left uses only the conjugation action of known elements on A_γ (integer matrices) and the finite cocycle; so the value of t̄ is (an affine-linear integer expression in the v's)·(a known representative), and the representative part depends only on the guesses. An equation t̄ = t̄′ therefore holds iff the representative parts agree (checked) and an integer affine-linear system in the v's holds.

Step 4. The union over all equations is one integer linear system Mv = d, decidable by Smith normal form. Σ is solvable iff some guess passes Steps 1–4. All guesses range over finite sets computed from the data. □

Comment. The proof of (a) is the standard reduction of equations in virtually abelian groups to integer linear algebra (compare Ciobanu–Holt–Rees, J. Algebra 545 (2020), Prop. 2.2, and Dahmani 2009), with one addition: the structure maps are absorbed by passing to the finite-index subgroups A′_α. The structure maps couple components (an unknown of G_α can occur in equations of several lower components), and the coupling stays linear.

## 3. Rings: the finite-image dichotomy over a finite semilattice

**Theorem 4.** Let Y be finite and each R_α a ring with finitely generated additive group, given by structure constants, with the φ_{α,β} given as integer matrices. Consider bilinear systems Σ_q Σ_{ij} a^q_{ij} x_i y_j = c_q, c_q ∈ S.

(a) If every ⟨R_α R_α⟩ (the additive subgroup generated by products) is finite, solvability is decidable.

(b) If ⟨R_γ R_γ⟩ is infinite for some γ, chain systems over a nonzero integral bilinear map, compiled into rows with right sides in a fixed finite subset of R_γ, are Σ⁰₁-complete over S.

*Proof of (b).* Corollary 0 gives Σ⁰₁-completeness for R_γ with right sides ι(F_β) ⊂ R_γ. Theorem 1 transfers it to S. □

*Proof of (a).* Guess components as in Theorem 3(a), keeping guesses where each row and its right side have the same component γ. In component γ the row reads Σ a_{ij} φ(x_i) φ(y_j) = c. Let e be the least common multiple of the exponents of the finite groups ⟨R_α R_α⟩. The product map R_γ × R_γ → ⟨R_γR_γ⟩ is biadditive into a group of exponent dividing e, so p(x + ez, y) = p(x, y) + e·p(z, y) = p(x, y), and the same in y: products depend only on residues modulo eR_γ. Since φ is additive, φ(eR_α) ⊆ eR_γ, so the value of every row depends only on the residues of the unknowns modulo eR_{α_i}. Each R_α/eR_α is finite. Enumerate all residue assignments and check every row. □

## 4. What the semilattice contributes, and what it cannot

- Theorems 1–4 say that, for components inside the classes where the dividing line is known (virtually nilpotent groups; rings with finitely generated additive group), the decidability of S is the join over the finitely many components. In bridge language: the semilattice neither creates nor destroys a bridge; it only indexes where the read-out ι of (G3) lands.
- Theorem 1 holds for every Y. The decidable directions need Y finite (or at least a semilattice whose own equations are decidable): with all G_α trivial, S is Y itself, and the companion package SemilatticeRowGadgetNoGo constructs a computable semilattice with a Σ⁰₁-complete family of equations.
- Outside these classes the join rule fails: CliffordGluingCreatesBilinearHardness glues a free group (decidable, Makanin) onto a free abelian group of rank 2 (decidable, linear) along the abelianisation and gets Σ⁰₁-complete equations. There the structure map supplies exactly the injective read-out (G3) that free groups lack by themselves.

## Open questions

1. Infinite Y with decidable semilattice equations and virtually abelian components: is the problem decidable? (Theorem 3(a) uses the finite guess of components.)
2. Strong semilattices of rings that are finitely generated modules over an infinite central subring (Z[x] components): the push-down lemma holds verbatim; is there a decidable side beyond finite products?
3. Inverse semigroups whose idempotents are not central (E-unitary, bicyclic-type): no push-down homomorphism onto a single group exists in general; where does the dividing line sit?

## Credits and prior art

Clifford's structure theorem for semigroups that are semilattices of groups (1941), in Howie's textbook form. Equations in virtually abelian groups: Ciobanu, Holt and Rees, J. Algebra 545 (2020), Proposition 2.2, adapted from Dahmani, Israel J. Math. (2009), Lemma 5.4. The hard directions are transcriptions of this repository's [GroupEquations](../ManinThresholdCompanions/GroupEquations.md) and of the ring case of the finite-image dichotomy ([PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §1, §3), recast through the bridge interface of §0, all resting on the proof of Manin's Conjecture 7.2 in [BilinearDiophantineUndecidability](../BilinearDiophantineUndecidability/PROOF.md) and on Koymans–Pagano. New here: the push-down lemma as the transfer mechanism, and the decidable side in the presence of structure maps.
