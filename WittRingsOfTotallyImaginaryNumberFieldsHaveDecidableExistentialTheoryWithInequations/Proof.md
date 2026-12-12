# Witt rings of totally imaginary number fields have decidable existential theory with inequations: proofs

Status: written proof, not independently audited.

## 0. Setting

K is a totally imaginary number field and W = W(K). ∃Th(W) is the set of true sentences ∃x̄ Φ(x̄) with Φ a Boolean combination of polynomial equations P = 0 and inequations P ≠ 0 over W with constants (given as diagonal forms). Notation, the standard facts (W1)–(W5), the coordinates (ε, a, ι) ∈ F_2 × G × Br_2, the normal form of polynomial values, symbol systems, the set S, A, Λ, G_S, φ(q), configurations and the conditions (L), (Rc), (E) are those of WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem (cited as [D]), §§0–4.

## 1. Reduction to symbol systems with inequations

A **symbol system with inequations** consists of:
- a symbol system (unknowns z ∈ G^m, equations Q_r(z) = e^r, r ≤ R) as in [D] §2;
- **G-inequations** c_k · Π_j z_j^{n_{kj}} ≠ 1 (k ≤ R_G; c_k ∈ G, n_k ∈ F_2^m);
- **symbol inequations** Q′_{r′}(z) ≠ e′^{r′} (r′ ≤ R′), where each Q′_{r′} has the same shape as the Q_r: Σ_{i<j} b′_{ij}(z_i, z_j) + Σ_i (z_i, d′_i).

**Lemma 1.1.** There is an algorithm that turns an existential sentence over W into finitely many symbol systems with inequations, such that the sentence is true iff one of them is solvable.

*Proof.* Put Φ in disjunctive normal form and treat one conjunction of equations P_1 = 0, …, P_N = 0 and inequations P′_1 ≠ 0, …, P′_M ≠ 0. Branch over ε̄ ∈ {0, 1}^n as in [D] Lemma 2.1. By [D] Lemma 1.2, each P′_l(x̄) has coordinates (ε_l, g_l, β_l), where ε_l ∈ F_2 is fixed, g_l = g_{l,0}Π a_k^{m_{lk}}, and β_l = Σ_k ℓ_{lk}ι_k + ψ_l(ā) with ψ_l of symbol shape. By Lemma 1.1 of [D] (uniqueness of coordinates), P′_l ≠ 0 iff ε_l = 1 or g_l ≠ 1 or β_l ≠ 0. If ε_l = 1 the inequation is true and is dropped. Otherwise branch over the two alternatives "g_l ≠ 1" and "β_l ≠ 0".

*The ι's.* The equations give the F_2-linear system M ῑ = (right-hand sides depending on ā) on ῑ ∈ Br_2^n. Br_2 is an F_2-vector space and M acts coordinatewise. Let ℓ_l ∈ F_2^n be the ι-coefficient vector of a Br_2-inequation β_l ≠ 0.
- If ℓ_l ∈ rowspace(M), say ℓ_l = λM, then on every solution of the equations β_l = λ·(right-hand sides) + ψ_l(ā), which is ι-free and of symbol shape in ā.
- If ℓ_l ∉ rowspace(M) = (ker M)^⊥, pick u ∈ ker M ⊆ F_2^n with ℓ_l · u = 1. For fixed ā the ι-solutions form a coset ι⁰ + H with H = ker M ⊗ Br_2, and ι ↦ Σ ℓ_{lk}ι_k maps H onto Br_2 (take ι = u ⊗ b). Since Br_2 is infinite, the set of ι in the coset with β_l = 0 is a coset of a subgroup of infinite index in H.
By Neumann's lemma (a group is not a finite union of cosets of subgroups of infinite index), all inequations of the second kind can be satisfied simultaneously as soon as the equations are solvable. They are dropped.

*The a's.* As in [D] Lemma 2.1, the G-equations give a = a* · N z with z ∈ G^m free. Substitution turns each G-inequation g_l ≠ 1 into c·Π z_j^{n_j} ≠ 1, and each remaining β-inequation into a symbol inequation in z (bilinear expansion as in [D]). ∎

## 2. The finite criterion

Choose S as in [D] §3, and in addition containing every place where a constant c_k, d′_i or a representative of e′^{r′} has odd valuation or is ramified. Then every c_k lies in G_S ([D] Lemma 3.1(a)), and e′^{r′}_v = 0 for v ∉ S.

For a configuration (s, P, labels (σ_q, τ_q), bits f) as in [D] §4 and a symbol form Q′, define, for q ∈ P,

V′(q) := Σ_{q′≠q} B′(σ_q, σ_{q′}) f_{q′q} − κ′(σ_q, τ_q, s) ∈ F_2^{R′},

with B′, κ′ formed from the coefficients b′, d′ exactly as B, κ are formed from b, d in [D] §4.

An admissible configuration **meets the inequations** if:
- (G≠) for every G-inequation (c, n): some q ∈ P has ⟨σ_q, n⟩ = 1, or c·Π_j s_j^{n_j} ≠ 1 in G;
- (Br≠) for every r′: Q′_{r′,v}(ξ) ≠ e′^{r′}_v for some v ∈ S, or the r′-component of V′(q) is 1 for some q ∈ P.

**Theorem 2.1.** A symbol system with inequations is solvable iff some admissible configuration meets the inequations.

*Proof.* (⇒) Take a solution z and its configuration as in the proof of [D] Theorem 4.1 (z_i = s_i Π α_q^{σ_{q,i}}, τ_q the S-class of α_q, f_{q′q} = (α_{q′}/q)).
- G-inequation: w := cΠz_j^{n_j} = (cΠs_j^{n_j}) · Π_q α_q^{⟨σ_q,n⟩} modulo squares. If ⟨σ_q, n⟩ = 0 for all q, then w ≡ cΠs_j^{n_j}, and w ≠ 1 gives (G≠).
- Symbol inequation: Q′_{r′}(z) ≠ e′^{r′} in Br_2, so by (W3) some place v has different local invariants. At v ∉ S ∪ P all z_i and constants are units at an odd place, so both sides vanish. At v ∈ S this is the first alternative of (Br≠). At v = q ∈ P, the computation in the proof of [D] Theorem 4.1, applied to Q′ in place of Q, gives Q′_{r′,q}(z) = V′(q)_{r′} and e′^{r′}_q = 0. This is the second alternative.

(⇐) Realise the configuration by primes and generators as in [D] Theorem 4.1 (⇐). The z constructed there has exactly the prescribed local data at S and at the q's. So the same local computation gives Q′_{r′,v}(z) for v ∈ S ∪ P, and (Br≠) gives Q′_{r′}(z) ≠ e′^{r′}. For (G≠): if ⟨σ_q, n⟩ = 1 then w has odd valuation at q (v_q(α_q) = h is odd), so w is not a square; otherwise w ≡ cΠs_j^{n_j} ≠ 1. ∎

**Lemma 2.2 (pumping with witnesses).** Let an admissible configuration meet the inequations, and suppose some label (σ, τ) occurs at least R′ + 3 times. Then deleting two suitably chosen vertices of that label, and modifying the bits at a third as in [D] Lemma 4.2, gives an admissible configuration that still meets the inequations.

*Proof.* For each r′ whose (Br≠) is met only at vertices, fix one witness vertex. There are at most R′ witnesses, so at least 3 non-witness vertices q_1, q_2, q_3 carry the label (σ, τ). Pump them as in [D] Lemma 4.2. Admissibility is preserved by [D]. ξ is unchanged, so the S-witnesses of (Br≠) survive. For a vertex p ∉ {q_1, q_2, q_3}, the argument of [D] Lemma 4.2 for (E) at p uses only that the deleted edge terms carry the coefficient B(σ_p, σ) and are moved onto the edge q_3p, which has the same coefficient. It applies verbatim to B′, so V′(p) is unchanged and the vertex witnesses survive. (G≠) depends only on s and on the set of labels, and the label (σ, τ) is still present at q_3. ∎

**Theorem 2.3.** ∃Th(W(K)) is decidable for every totally imaginary number field K, uniformly in K.

*Proof.* By Lemma 1.1, Theorem 2.1 and Lemma 2.2, a sentence is true iff, for one of finitely many computable symbol systems with inequations, there is an admissible configuration meeting the inequations in which every label occurs at most R′ + 2 times. These configurations form a finite computable set, and every condition on them is a finite computation of local Hilbert symbols and F_2-linear algebra ([D] Theorem 4.3). ∎

**Corollary 2.4 (flip).** For a number field K, ∃Th(W(K)) is decidable iff K is totally imaginary. If K has a real place, already D(W(K)) is Σ⁰₁-complete (GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations).

## 3. Consequences

1. Existential questions mixing membership and non-membership become decidable. For example: whether some x with given polynomial constraints lies in I ∖ I², or in I² ∖ {0}; and whether a system has a solution in which given polynomials take nonzero values.
2. The positive-existential theory and the existential theory have the same complexity (both decidable). So inequations cannot be the source of undecidability for Witt rings of totally imaginary fields, in contrast with the anisotropic groups, where inequations are still needed.

## 4. Still open

The full first-order theory Th(W(K)) for totally imaginary K. Universal quantifiers over G range over infinite sets of places, and the configuration method has no analogue for them. The structure (places, square classes, Hilbert pairing) is "random-like" by Chebotarev and Grunwald–Wang, which suggests decidability by a quantifier elimination in a language naming local square classes. Neither direction is proved here.

## References

B. H. Neumann, J. London Math. Soc. 29 (1954). T. Y. Lam, *Introduction to Quadratic Forms over Fields* (2005). O. T. O'Meara, *Introduction to Quadratic Forms*. J. Neukirch, *Algebraic Number Theory*. Companion packages: WittRingsOfTotallyImaginaryNumberFieldsHaveDecidableDiophantineProblem, GroupAlgebrasEnvelopingAlgebrasAndWeylAlgebrasOverEveryNumberFieldHaveUndecidableEquations.
