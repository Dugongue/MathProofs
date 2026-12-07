# Proofs

Ground field k algebraically closed of characteristic 0 (as in hexagon:2612.00669). R = Sym(V*) acts on S = Sym(V) by differentiation. For a 0-dimensional W ⊂ P(V) with saturated ideal I(W): HF_W(j) = dim (R/I(W))_j, len(W) = HF_W(j) for j ≫ 0, and **reg(W) = min{ j : HF_W(j) = len(W) }** (the index of regularity; the Castelnuovo–Mumford regularity of I(W) is reg(W) + 1). Since I(W) is saturated, (R/I(W))_j injects into H⁰(O_W(j)) ≅ O_W, so HF_W(j) = rank of the restriction map ρ_j : R_j → O_W.

## 1. Upper bound from conciseness (unchanged from the first version)

**Lemma 1.** If W ⊂ P^n is 0-dimensional and I(W)_1 = 0, then reg(W) ≤ max(1, len(W) − n).

*Proof.* R/I(W) has depth 1; for a general linear form h, ΔHF_W is the Hilbert function of the standard graded Artinian algebra R/(I(W) + (h)), which, being generated in degree 1, is zero from the first degree where it vanishes. So HF_W increases strictly until it reaches len(W). HF_W(1) = n + 1. ∎

**Lemma 2.** If F is concise and W is apolar to F, then I(W)_1 ⊆ Ann(F)_1 = 0. ∎

**Lemma 3.** F = F_{κ,m}^{(d)} = Σ_r L_r^{d−2} Q_r is concise for d ≥ 3, κ ≥ 2, m ≥ 1. (Separate a first derivative by degree in the U-variables: the degree-2 part forces the P-component of the derivation to kill two non-proportional L_r, the degree-1 part forces the U-component to vanish.) ∎

**Corollary 4.** Every minimal apolar scheme of F_{κ,m}^{(d)} has reg ≤ 2κ − 1 (len ≤ κ(m+2), n = κm + 1). ∎

## 2. Lower bounds

**Lemma 5.** If the reduced support S of W consists of κ points, then HF_W(j) ≤ HF_S(j) + len(W) − κ; hence reg(W) ≥ reg(S). If S consists of κ distinct collinear points, reg(S) = κ − 1.

*Proof.* ρ_j followed by O_W → O_S has image of dimension HF_S(j); the kernel of O_W → O_S has dimension len(W) − κ. Binary forms of degree j separate κ points of a line iff j ≥ κ − 1. ∎

**Lemma 6.** If W spans P^n and len(W) > n + 1, then reg(W) ≥ 2. (HF_W(1) = n + 1 < len W.) ∎

## 3. The block theorem

**Setting.** V = P ⊕ U_1 ⊕ … ⊕ U_κ (P of any dimension ≥ 1, dim U_s = m_s ≥ 1). Points p_s = [L_s] with L_s ∈ P, pairwise distinct. W = ⊔_s W_s with W_s local at p_s, A_s = O_{W_s}, maximal ideal m_s. Choose a basis of V* adapted to the decomposition: forms N_s, (other P*-forms), V_{s,i} (dual basis of U_s*), and V_{q,j} for q ≠ s; take N_s with N_s(L_s) = 1, and complete L_s to a basis of P whose other members are killed by N_s. On the chart N_s ≠ 0, the A_s-valued point of W_s is a vector

x_s = L_s + τ_s,  τ_s ∈ V ⊗ m_s,

whose coordinates are the restrictions of the coordinate forms divided by N_s. Write v_{s,i} ∈ m_s for the restriction of V_{s,i}/N_s.

Hypotheses:
- **(B1)** m_s³ = 0 and m_s² = soc(A_s) is one-dimensional; the v_{s,i} (i = 1..m_s) span m_s modulo m_s².
- **(B2)** For q ≠ s, every V_{q,j} restricts on W_s into m_s².

No hypothesis is made on the restrictions of the P*-forms other than N_s (in the application, the form μ_s vanishing at L_s may restrict to any element of m_s, with any socle component).

**Theorem 7.** Under (B1)–(B2), with S = Supp W:
reg(S) ≤ reg(W) ≤ max(2, reg(S)).
In particular, if the p_s are κ ≥ 3 collinear points, reg(W) = κ − 1; if κ = 2 and len W > dim⟨W⟩ then reg(W) = 2.

*Proof.* Lower bound: Lemma 5. Upper bound: since O_W = ⊕_s A_s, HF_W(j) = len(W) iff the dual map ρ_j* : ⊕_s A_s* → R_j* is injective. We identify R_j* with S_j through the apolarity pairing; under it (characteristic 0), for L, X, Y ∈ V and ∂ ∈ R_j,

∂(L) = ⟨∂, L^j⟩/j!,  (D∂)(L)[X] = ⟨∂, L^{j−1}X⟩/(j−1)!,  (D²∂)(L)[X, Y] = ⟨∂, L^{j−2}XY⟩/(j−2)!.

*Expansion on W_s.* By (B1), choose the basis 1, v_{s,1}, …, v_{s,m_s}, σ_s of A_s (σ_s spanning m_s²). Write v_{s,i}v_{s,k} = γ^{(s)}_{ik} σ_s. The matrix γ^{(s)} is nondegenerate: if v ∈ m_s pairs to zero with all v_{s,k}, then v·m_s = 0, so v ∈ soc = m_s², i.e. v ≡ 0 mod m_s². The coordinates of τ_s: along U_{s,i} it is v_{s,i}; along U_{q,j} (q ≠ s) it lies in kσ_s by (B2); along the P-basis vectors other than L_s it is some element of m_s, i.e. a combination of the v_{s,i} plus a multiple of σ_s. Collecting terms,

τ_s = Σ_i v_{s,i} X_{s,i} + σ_s Θ_s,  X_{s,i} = U_{s,i} + (a vector of P),  Θ_s ∈ V arbitrary.

Because m_s³ = 0 and σ_s m_s = 0, the Taylor expansion of a degree-j form terminates:

∂(x_s) = ∂(L_s) + Σ_i v_{s,i} (D∂)(L_s)[X_{s,i}] + σ_s [ (D∂)(L_s)[Θ_s] + ½ Σ_{i,k} γ^{(s)}_{ik} (D²∂)(L_s)[X_{s,i}, X_{s,k}] ].

So, for the dual basis (ε_s, ψ_{s,i}, φ_s) of A_s*, ρ_j* sends

- ε_s ↦ L_s^j / j!,
- ψ_{s,i} ↦ L_s^{j−1} X_{s,i} / (j−1)!,
- φ_s ↦ G_s := L_s^{j−1}Θ_s/(j−1)! + (1/(2(j−2)!)) L_s^{j−2} Σ_{i,k} γ^{(s)}_{ik} X_{s,i}X_{s,k}   (j ≥ 2).

*Independence for j ≥ max(2, reg S).* S_j = ⊕ Sym^{a}P ⊗ Sym^{b_1}U_1 ⊗ … ⊗ Sym^{b_κ}U_κ is graded by the U-multidegree (b_1, …, b_κ). Suppose Σ_s (α_s ε_s + Σ_i β_{s,i} ψ_{s,i} + δ_s φ_s) maps to 0.

(i) Multidegree 2e_s. Among all the images, only G_s has a component there, namely (1/(2(j−2)!)) L_s^{j−2} Σ γ^{(s)}_{ik} U_{s,i}U_{s,k}, which is nonzero (L_s ≠ 0, γ^{(s)} ≠ 0, polynomial ring is a domain). Indeed X_{s',i} ∈ U_{s'} ⊕ P, so G_{s'} for s' ≠ s has U_s-degree ≤ 1, and the ε, ψ images have total U-degree ≤ 1. Hence δ_s = 0 for every s.

(ii) Multidegree e_s. Now only the ψ_{s,i} contribute, with components L_s^{j−1}U_{s,i}/(j−1)!, which are linearly independent in Sym^{j−1}P ⊗ U_s. Hence β_{s,i} = 0.

(iii) Multidegree 0. Σ_s α_s L_s^j = 0; the forms L_s^j are independent iff S imposes independent conditions on degree-j forms, i.e. iff j ≥ reg(S). Hence α = 0.

So ρ_j* is injective and HF_W(j) = len W for j ≥ max(2, reg S). The final sentence follows with Lemmas 5 and 6. ∎

## 4. Application to the family F_{κ,m}^{(d)}

**Corollary 8.** Let d ≥ 3, κ ≥ 2, m > κ³ + 11κ² + 12κ. Every minimal apolar scheme W of F_{κ,m}^{(d)} has reg(W) = max(2, κ − 1).

*Proof.* hexagon:2612.00669, §4.2–4.4 (proof of Theorem 1.1(1)–(4)), shows for every minimal apolar W: Supp W = {p_1, …, p_κ} (collinear, on P(P)); each A_s is local Gorenstein with Hilbert function (1, m, 1), m_s³ = 0, m_s² = soc(A_s); m_s = Ū_s ⊕ soc(A_s), where Ū_s is the image of U_s* (so the v_{s,i} span m_s modulo m_s²): this is (B1). In Step 3/4 it shows that every linear form in U* vanishing on V_{p_s} restricts into soc(A_s), and that V_{p_s} = U_s, so every V_{q,j} with q ≠ s restricts into soc(A_s) = m_s²: this is (B2). Theorem 7 with κ collinear points gives reg = κ − 1 for κ ≥ 3. For κ = 2, len W = 2(m + 2) > 2m + 2 = n + 1, and W spans P^n since F is concise (Lemma 2), so reg = 2. ∎

**Corollary 9 (moduli family, unconditional as a statement about the schemes).** For κ ≥ 3 every scheme W(w) of the (κ − d)κm-dimensional affine family of 2612.00669 (and the natural scheme Z = W(0)) has reg = κ − 1: the defining generators of I(W_r(w)) give (B1) and (B2) directly. (This was proved in the first version of this package by an explicit construction of separating forms, which needed the extra condition that μ_r vanish on W_r; Theorem 7 removes it.) ∎

## 5. Remarks

- Corollary 8 makes the regularity of minimal apolar schemes of F_{κ,m}^{(d)} a function of F alone: the minimal and the maximal regularity over all minimal apolar schemes coincide, and are independent of d and m. Since n = κm + 1 and the threshold forces m ≈ κ³, this family has reg ≈ n^{1/4} for every minimal apolar scheme.
- The obstruction recorded in the first version (μ_r restricting to a nonzero socle element) is real for the *product-of-linear-forms* construction: in that case no linear form vanishes on W_r without vanishing at all the p_s. Theorem 7 shows it does not affect the Hilbert function. The dual computation is what makes the difference.
- Theorem 7 is a general statement about socle-degree-2 Gorenstein clusters with separated tangent blocks: such a cluster has the regularity of its support, except that it is at least 2.
