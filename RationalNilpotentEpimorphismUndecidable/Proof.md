# Proofs

Throughout, F is a field (Q or F_q). A finite-dimensional Lie algebra L over F of class ≤ 2 is written L = V ⊕ Z with Z = [L,L], V a chosen complement, and bracket [v+z, v′+z′] = β(v, v′) for an alternating bilinear β: V×V → Z whose values span Z. Z is central because the class is ≤ 2. Write 𝒜(L) = {ζ∘β : ζ ∈ Z*}, a space of alternating forms on V. The map ζ ↦ ζ∘β is injective because the values of β span Z, so dim 𝒜(L) = dim Z.

Conversely, a space 𝒜 of alternating forms on V with basis α_1, …, α_w defines L_𝒜 = V ⊕ F^w with β(u,v) = (α_l(u,v))_l. Then 𝒜(L_𝒜) = 𝒜.

## 1. Epimorphism criterion

**Lemma 1.1.** Let L = V ⊕ Z and L′ = V′ ⊕ Z′ be as above. Then L maps onto L′ if and only if there are a surjective linear ā: V → V′ and a linear d: Z → Z′ with d∘β = β′∘(ā×ā).

*Proof.*
(⇒) Let φ be an epimorphism. Then φ(Z) = φ([L,L]) = [L′,L′] = Z′. Let π′: L′ → V′ be the projection along Z′ and put ā = π′∘φ|_V. Since π′(Z′) = 0, we get π′φ(L) = π′φ(V), so ā is surjective. Put d = φ|_Z. For u, v ∈ V, Z′ is central, so

  d β(u,v) = φ[u,v] = [φu, φv] = β′(π′φu, π′φv).

(⇐) Define φ(v+z) = āv + dz. Then φ[v+z, v′+z′] = dβ(v,v′) = β′(āv, āv′) = [φ(v+z), φ(v′+z′)]. Also d(Z) is spanned by d(β(V,V)) = β′(V′,V′), which spans Z′, and ā(V) = V′, so φ is onto. ∎

**Corollary 1.2.** If dim V = dim V′ (equal abelianisation dimension), then L ↠ L′ ⟺ there is g ∈ GL(V) with g*𝒜(L′) ⊆ 𝒜(L), where (g*α)(u,v) = α(gu, gv).

*Proof.* With equal dimensions ā is invertible. The identity d∘β = β′∘(ā×ā) says: for every ζ′ ∈ Z′*, ā*(ζ′∘β′) = (ζ′∘d)∘β ∈ 𝒜(L). Conversely, suppose ā*𝒜(L′) ⊆ 𝒜(L). For each ζ′ let δ(ζ′) ∈ Z* be the unique element with ā*(ζ′∘β′) = δ(ζ′)∘β (unique by injectivity of ζ ↦ ζ∘β). δ is linear, and d := δ* satisfies the identity. ∎

**Corollary 1.3.** Let L′_ρ = V ⊕ F with bracket J_ρ, an alternating form of rank 2ρ ≥ 2 on V, so that L′_ρ ≅ 𝔥_{2ρ+1} ⊕ F^{dim V − 2ρ}. Then L_𝒜 ↠ L′_ρ ⟺ 𝒜 contains a form of rank exactly 2ρ.

*Proof.* Both algebras have abelianisation V because ρ ≥ 1. By Corollary 1.2 the condition is: ∃g ∈ GL(V) with g*J_ρ ∈ 𝒜. Alternating forms over a field are classified up to congruence by their rank (in every characteristic). So the forms g*J_ρ are exactly the forms of rank 2ρ. ∎

## 2. Alternating doubling

**Lemma 2.1.** For X ∈ F^{n×n}, the alternating matrix D(X) = [[0, X], [−Xᵀ, 0]] on F^{2n} has rank 2·rank X. The map X ↦ D(X) is linear and injective.

*Proof.* D(X) is block anti-diagonal with blocks X and −Xᵀ, each of rank rank X. ∎

## 3. Theorem A

*Proof of Theorem A.*
1. Take Construction 3.2 of the companion package TensorRestrictionDecidabilityLadder (Proof.md). From a quadratic system it produces a matrix space 𝒮 ⊆ F^{n×n} and an integer ρ such that 𝒮 contains a matrix of rank exactly ρ ⟺ the system is solvable in F (its Proposition 3.3, valid over every field).
2. Let 𝒜 = D(𝒮), a space of alternating forms on V = F^{2n}. By Lemma 2.1, 𝒜 contains a form of rank 2ρ ⟺ 𝒮 contains a matrix of rank ρ.
3. By Corollary 1.3, L_𝒜 ↠ L′_ρ ⟺ the system is solvable.

Hardness follows:
- Over Q, H10(Q) is Σ⁰₁-complete by Bhargava–Burungale and Matiyasevich–Robinson–Davis–Putnam.
- Over F_q, quadratic systems are NP-complete.

Upper bounds:
- The epimorphism condition of Lemma 1.1 is existential. A surjective ā is witnessed by a right inverse, and the condition is a system of polynomial equations in the entries of ā, a right inverse and d. So it is in Σ⁰₁ over Q and in NP over F_q.

Fixed target and fixed source dimension: Corollary 3.6 of the companion package gives a fixed-shape family with parameter a, in which a enters one linear condition ℓ′ − a·ℓ″ of 𝒦. The span of the remaining (fixed) conditions together with ℓ′ − aℓ″ has dimension r or r+1. It is r exactly when ℓ′ − aℓ″ lies in the span of the fixed conditions, an affine condition on a. This holds for no a, for exactly one a, or for all a. Hence dim 𝒦_a, and so dim L_𝒜 = 2n + dim 𝒦_a, is constant except for at most one value of a. Removing one point from an undecidable set leaves it undecidable. The target L′_ρ depends only on n and ρ, which are fixed. ∎

Isomorphism over Q: Lie algebras are finite-dimensional Q-algebras, so Sarkisyan's theorem (Corollary 4.4 of arXiv 2512.21182) decides isomorphism.

## 4. Malcev groups and virtual epimorphism

**Recalled facts (standard; from memory: Malcev's theory, as in Segal, *Polycyclic groups*, Ch. 6, or Kargapolov–Merzljakov).**
- (M1) The functors exp/log, via the Baker–Campbell–Hausdorff formula, give an equivalence between finite-dimensional nilpotent Lie algebras over Q and radicable torsion-free nilpotent groups of finite rank. They are bijections on underlying sets, so surjective homomorphisms correspond. For class 2 the group law on L is x∗y = x + y + ½[x,y], and the group commutator equals the Lie bracket.
- (M2) A f.g. torsion-free nilpotent group G embeds in its Malcev completion G^Q, and every element of G^Q has a positive power in G. A homomorphism G → K into a radicable torsion-free nilpotent group extends uniquely to G^Q.
- (M3) Let G be f.g. nilpotent and K ≤ G a subgroup such that every element of G has a positive power in K. Then |G : K| < ∞. Finite-index subgroups G₀ ≤ G satisfy G₀^Q = G^Q.
- (M4) Two f.g. torsion-free nilpotent groups are commensurable ⟺ their Malcev completions are isomorphic.

*Proof of Theorem B.* By (M1) the problem is the Lie algebra problem of Theorem A. ∎

*Proof of Theorem C.* We show that G virtually maps onto H ⟺ G^Q ↠ H^Q.

(⇐) Let Φ: G^Q ↠ H^Q and K = Φ(G), a f.g. subgroup of H^Q.
- For h ∈ H^Q write h = Φ(x) with x ∈ G^Q. Some x^m lies in G (M2), so h^m ∈ K.
- Hence every element of H has a power in K ∩ H, so |H : K∩H| < ∞ by (M3).
- Every element of K has a power in H (M2 for H), so |K : K∩H| < ∞.
- Put H₀ = K ∩ H and G₀ = G ∩ Φ⁻¹(H₀). Since Φ|_G: G → K is onto, |G : G₀| ≤ |K : H₀| < ∞, and Φ maps G₀ onto H₀.

(⇒) An epimorphism G₀ ↠ H₀ extends to G₀^Q = G^Q → H₀^Q = H^Q (M2, M3). The image is a radicable subgroup containing H₀, hence it contains every root of every element of H₀. By (M2, M3) applied to H₀ ≤ H^Q, that is all of H^Q.

Groups for the reduction. For a space 𝒜 = D(𝒮) with an integral basis α_l = D(X_l), let U_l = [[0, X_l],[0, 0]], so that U_l − U_lᵀ = α_l. Define G_𝒜 on Z^{2n} × Z^w by

  (x,z)(x′,z′) = (x+x′, z+z′+(xᵀU_l x′)_l).

This is a torsion-free nilpotent group of class ≤ 2, with commutator [(x,0),(x′,0)] = (0, (α_l(x,x′))_l). Its Malcev Lie algebra is L_𝒜 over Q (M1: class 2, log of central elements is additive). Likewise H₀ = G_{⟨J_ρ⟩} ≅ H_{2ρ+1}(Z) × Z^{2n−2ρ} has Lie algebra L′_ρ. So Theorem A transfers.

The upper bound follows from the Lie algebra equivalence: the Lie algebra of a class-2 group given by a consistent presentation is computable from the commutator exponents. Commensurability is decidable by (M4) and Sarkisyan's theorem. ∎

## 5. The embedding problem (open), reduced

Let L = V ⊕ Z and L′ = V′ ⊕ Z′ with dim Z = dim Z′. An injective φ maps Z into Z′, and φ|_Z is injective. With equal dimensions d = φ|_Z is bijective, so the central components of φ on V can be absorbed into d(Z) = Z′. Hence φ is injective ⟺ ā = π′φ|_V is injective. The criterion becomes: ∃ injective ā with ā*𝒜(L′) = 𝒜(L) and ā* injective on 𝒜(L′).

This is restriction of alternating tensors with the two V-modes free (but injective, applied diagonally) and the central mode invertible. It is the alternating form of the one-invertible-mode pattern, which the companion package leaves open.

For the Heisenberg source 𝔥_3 (ρ = 1) the problem is trivial: 𝔥_3 embeds in L′ ⟺ L′ is non-abelian. If [x,y] ≠ 0, then x, y, [x,y] are linearly independent. Indeed, [x,y] = ax + by bracketed with x and with y gives b = a = 0. They therefore span a copy of 𝔥_3.

## 6. Remarks

- Over Z, the integral version of Construction 3.2 (Smith form diag(I_ρ,0)) together with the integral symplectic normal form shows the following. Deciding whether a lattice of integral alternating forms contains a form integrally congruent to J_ρ is Σ⁰₁-complete. Turning this into group epimorphism over Z needs care with torsion in abelianisations, and we do not claim it. Remeslennikov's theorem covers the group statement.
- Over F_q with p odd, the Baer correspondence turns Theorem A into: epimorphism between p-groups of class 2 and exponent p, given by structure constants (succinctly, not by Cayley tables), is NP-complete. Isomorphism of the same objects is TI-complete (Grochow–Qiao). We have not checked whether this is already in the literature.
