# Additive Arc-Floer for all isolated hypersurface singularities: audit and consequences

Status: **Informal, for review.**

## Summary

The Hexagon preprint "The Arc-Floer Conjecture" (hexagon:2612.04158v1, part of N. Budur's *Loops and mirrors* project) proves the multiplicative Arc-Floer conjecture for complex isolated hypersurface singularities. Its Theorem 10.3 is the additive statement: for every m > 0 the cap map C_m : SH^j_m(f) = HF^j(φ^m,+;Q) → AH^j_m(f) = H_c^{2md+j}(R_m;Q) is an isomorphism. This settles the conjecture of Budur, Fernández de Bobadilla, Lê and Nguyen (arXiv:1911.08213, Conj. 1.5) with the degree correction of de la Bodega and de Lorenzo Poza (arXiv:2308.00051). The source paper says plainly that its AI-generated content has not yet been verified. Everything below that uses Theorem 10.3 is labelled PROVED MODULO it.

This note does two things. (1) It audits the degree, sign and Euler-characteristic bookkeeping of §§2, 6, 7, 9, 10 and 14 against A'Campo, Denef–Loeser, McLean, BFLN and dlB–dLP, and lists the analytic steps that could not be checked line by line. (2) It derives what the additive theorem gives:
- a dictionary that turns McLean's Floer formulas for multiplicity and log canonical threshold into contact-locus statements, which turn out to be Mustaţă-type formulas;
- contact invariance of all Betti numbers of restricted contact loci;
- an exact rank formula for the top Floer group;
- transported mixed Hodge, Galois and Frobenius structures on HF(φ^m,+);
- an equivariant Lefschetz identity, with a conjectured equivariance of the cap map;
- constancy of dim R_m in μ-constant families;
- the Zariski multiplicity question restated through contact loci, with a full answer for plane curves;
- a gap in a published spectral-sequence degeneration claim.

## Notation

f : (C^N,0) → (C,0) has an isolated critical point, with N = d+1 ≥ 2. V_m = (zC[z]/(z^{m+1}))^N is the space of centred m-jets. R_m = {γ ∈ V_m : f(γ) ≡ z^m mod z^{m+1}} is the restricted contact locus (BFLN's X_m(f,{0})). The gradings are those of hexagon:2612.04158: AH^j_m = H_c^{2md+j}(R_m;Q), and SH^j_m = HF^j(φ^m,+;Q) with j = d − μ_CZ.

Fix an m-separating embedded resolution p : Y → C^N (E_i ∩ E_j ≠ ∅, i ≠ j ⇒ N_i + N_j > m, strict transform included with N = 1). Write div(f∘p) = Σ N_i E_i and ν_i − 1 = ord_{E_i} K_{Y/C^N}, so ν_i is the log discrepancy. I_m = {exceptional i : N_i | m}, k_i = m/N_i, E_i° = E_i minus the other components, and T_i → E_i° is the N_i-fold angular cover (Ẽ_i° in McLean and BFLN). Put

  μ_m := min_{i ∈ I_m} k_i ν_i   (= ∞ if I_m = ∅).

This is McLean's μ_m, independent of the resolution (McLean, arXiv:1608.07541, §2). Ord(f) := {ord_z f(γ) : γ centred arc} is the set of contact orders.

## Results table (most important first)

| # | Statement | Status |
|---|---|---|
| 1 | The BFLN conjecture (corrected shift) holds for every isolated hypersurface singularity, including the isomorphism of the two spectral sequences from E_1 on, in the Floer model of the source paper | PROVED MODULO Thm 10.3 of hexagon:2612.04158 |
| 2 | Every Betti number dim H_c^k(R_m;Q), every m and k, is an invariant of the embedded contact type of the link. In particular dim R_m and the number of irreducible components of R_m of maximal dimension are contact invariants | PROVED MODULO Thm 10.3 + McLean's contact invariance of HF(φ^m,+) |
| 3 | Top-degree formula: the top nonzero Floer degree is j_max(m) = 2m + 2d − 2μ_m, and rank SH^{j_max(m)}_m = Σ_{i∈I_m, k_iν_i = μ_m} #π_0(T_i). McLean proved only that this group is nonzero | PROVED MODULO Thm 10.3 (formula for j_max: PROVED, arc side) |
| 4 | Dictionary: mult(f) = min Ord(f); Ord(f) = {m : SH_m ≠ 0} = {m : R_m ≠ ∅}; codim(R_m ⊂ V_m) = μ_m − d; lct_0(f) = min(1, lim_{L∣m} codim(R_m⊂V_m)/m), L = lcm of the exceptional N_i. McLean's Floer formulas for mult and lct are the transport of these arc-side identities | PROVED (arc side); the Floer reading is McLean's theorem, now matched term by term |
| 5 | Euler characteristic, grading and sign consistency of the source paper with A'Campo and Denef–Loeser, and with the curve and A_1 cases | PROVED (consistency check passes) |
| 6 | Equivariant Lefschetz: for ζ = e^{2πi/m} acting by γ(z) ↦ γ(ζz), R_m^{ζ^k} = R_{gcd(k,m)}, so the supertrace of ζ^k on H_c^*(R_m) is Λ(φ^{gcd(k,m)}) | PROVED |
| 7 | C_m intertwines the μ_m-action on R_m with the Z/m action of φ on HF(φ^m,+) | CONJECTURE (consistent with #6) |
| 8 | HF^*(φ^m,+;Q) carries a mixed Hodge structure; for f over a number field it carries ℓ-adic Galois actions; for almost all primes, Σ_k (−1)^k Tr(Frob_q ∣ SH^k_m ⊗ Q_ℓ) = #R_m(F_q), and the generating series in m is rational | PROVED MODULO Thm 10.3 + generic base change + Denef–Loeser |
| 9 | μ-constant families: μ_m(f_t), dim R_m(f_t) and Ord(f_t) are independent of t for every m | PROVED MODULO the spectral sequence of Fernández de Bobadilla–Pełka (arXiv:2204.07007) + McLean's parity lemma |
| 10 | Betti numbers of R_m(f_t) are constant in μ-constant families | CONJECTURE; equivalent via Thm 10.3 to constancy of HF(φ_t^m,+) |
| 11 | Topological version: the Betti numbers of R_m are embedded topological invariants. This would imply Zariski's multiplicity conjecture for isolated hypersurface singularities | CONJECTURE; PROVED for N = 2 (MODULO Thm 10.3 or dlB–dLP) |
| 12 | If χ({g = 1}) ≠ 0, where g is the initial form, then mult(f) is an embedded topological invariant | PROVED (elementary; probably folklore, no novelty claimed) |
| 13 | The BFLN claim that their contact-locus spectral sequence has nonzero differentials only on the first N pages: the printed weight argument does not bound the page number. The correct weight statements are given in §7 | OBSTRUCTION (gap in a cited proof); corrected weaker statement PROVED |

## 1. The additive theorem and what it settles

**Theorem 1 (PROVED MODULO hexagon:2612.04158, Thm 10.3).** For every isolated hypersurface singularity and every m > 0, HF^j(φ^m,+;Q) ≅ H_c^{2md+j}(R_m;Q). The cap map C_m is filtered for the action filtration on the Floer complex built from the end model of §8 and for the filtration {ord_γ a ≤ v} on relative jet chains, and it is an isomorphism on every graded piece. Hence it induces an isomorphism of the two spectral sequences from E_1 on.

*Proof that the spectral sequences agree.* Thm 10.3 is proved by showing that the quotient of C_m at weight v_i, followed by the Thom isomorphism for S_i ⊂ U_{v_i}, is chain homotopic to Morse evaluation on T_i, which is an isomorphism (§10, handle induction). Then use induction over the finite filtration. A map of finitely filtered complexes that is an isomorphism on E_1 is an isomorphism on every E_r and on the abutment. ∎

*What this changes in the literature.*
- BFLN Conjecture 1.5 asked for both the isomorphism and "the two spectral sequences are isomorphic". In the dlB–dLP corrected form, both now hold for all isolated hypersurface singularities.
- This supersedes the plane-curve case (dlB–dLP, arXiv:2308.00051), the semihomogeneous ranges of de Lorenzo Poza–Huang (arXiv:2506.18805), and McLean's announced polynomial case.
- The case m = mult(f) was already known (BFLN, the proposition on the multiplicity case).

Caveat: the Floer filtration is the source paper's (special end data of §8). That its spectral sequence coincides with McLean's own construction is plausible, since the E_1 pages and the filtering by leading weights match, but it is not proved there.

The additive theorem uses [hexagon:2612.04147] only for the definition of the target groups. The fusion product enters only Theorem A, so the additive statement is independent of that paper.

## 2. Audit of the source paper (§§2, 6, 7, 9, 10, 14)

**Degrees (checked).**
- Cap index: Prop. 5.1 gives real index 2n − Σ|y_ℓ|. For b = 1 and n = m the cap space C_y has dimension 2m − |y|, and evaluation lands in C_{2m−j}(V_m, V_m∖R_m). Duality: dim_R V_m = 2mN, and H_{2m−j}(V_m, V_m∖R_m) ≅ H_c^{2mN−2m+j}(R_m) = H_c^{2md+j}(R_m), as in (2.1). ✓
- Arc graded piece (7.5): S_i has complex codimension c_i = k_iν_i − d (Prop. 7.1) and retracts to T_i (real dimension 2d). With a_i = k_i(ν_i − N_i) = k_iν_i − m one gets 2m − j − 2c_i = 2d − j − 2a_i, so the piece is H_{2d−j−2a_i}(T_i) ≅ H_c^{j+2a_i}(T_i). ✓
- Floer graded piece (8.5): |x| = ind_x(−h_i) − 2a_i, so the Morse cochains of −h_i compute H_c^{j+2a_i}(T_i), and in Thm 10.3, q_y = 2d − |y| − 2a_i = 2m − |y| − 2c_i. ✓ Both sides have the same E_1, as observed in the BFLN remark comparing with McLean.
- Comparison with the literature. McLean's E_1 has total degree α with H_{d−α−2k_iν_i}(T_i), which matches H_c^{j+2a_i}(T_i) exactly when j = α + d + 2m. Then H_c^{2md+j} = H_c^{α + 2mN + N − 1}, which is BFLN's shift. Likewise HF^j (paper) ↔ HF_{j−d} (dlB–dLP homological convention, H_c^{•+d(2m+1)} ≅ HF_•). The three normalisations agree. ✓

**Signs (checked).**
- Section 3.3: d = (−1)^j d_0 and μ = (−1)^{jk} μ_0, intertwined by (−1)^{C(j,2)}, using C(j+1,2) − C(j,2) = j and C(j+k,2) − C(j,2) − C(k,2) = jk. ✓
- §14 end: C̃_n μ(Y,Z) = (−1)^{C(j+k,2)} C_m Y ⋆_rel C_ℓ Z = (−1)^{C(j+k,2)+jk} C_m Y ⋆ C_ℓ Z = C̃_m Y ⋆ C̃_ℓ Z, since C(j+k,2) + jk ≡ C(j,2) + C(k,2) mod 2. ✓
- Graded commutativity μ_{m,ℓ}(x,y) = (−1)^{jk} μ_{ℓ,m}(y,x) is then forced by graded commutativity of fusion. ✓

**Euler characteristics (checked, Result 5).** By (8.5), χ(SH_m) = Σ_{i∈I_m} Σ_{x ∈ Crit h_i} (−1)^{ind(−h_i)} = Σ_i χ(T_i) = Σ_i N_i χ(E_i°) = Λ(φ^m) (A'Campo). By Prop. 7.1, χ(AH_m) = χ_c(R_m) = Σ χ_c(S_i) = Σ χ(T_i), using the affine bundles and χ_c = χ for complex varieties. This is Denef–Loeser's χ_c(X_{m,1}) = Λ(φ^m). The two agree. McLean's χ(HF) = (−1)^d Λ in his grading is consistent, because j − α = d + 2m ≡ d.

**Examples (checked).**
- f = xy (Example 2.2): the piece of order type (a, m−a) is C^* × C^m. This gives one class in each of j = 1, 2, (m−1) of each at order m, and R_1 = ∅. That matches HF of powers of a Dehn twist on the annulus.
- Cusp x² + y³: divisors (N,ν) = (2,2), (3,3), (6,5), and for m ≥ 7 the separating divisors (6+s, 5+s). Then μ_2 = 2, μ_3 = 3, μ_4 = 4, μ_6 = 5, μ_m = m − 1 for m ≥ 7, and R_1 = R_5 = ∅. The formula j_max = 2m + 2 − 2μ_m gives 2, 2, 2, 4, 4. That matches the table of Example 15.3 (top classes p̂, q̂, r̂ at j = 2; γ̂ and t̂ at j = 4; nothing at m = 1, 5). ✓

**Steps not verifiable line by line** (the text extraction drops many symbols; the authors flag the whole paper as unverified):
1. Lemma 6.2 (barrier at small slope for caps with no negative end) and Prop. 6.3 (comparison across slopes and tubes). These are the substitute for a maximum principle on a cap and are the most delicate new analytic input.
2. Prop. 9.3 (confinement by the "last traversal" argument together with the oscillation Lemma 9.2). It avoids any uniform spectral gap; the logic is sound in outline.
3. Prop. 10.1 (transversality of evaluation to S_i), via the exact sequence 0 → X_lift → X_full → N_i → 0. The constant rank of the normal space is what is needed, and Example 7.3 shows the scalar rank can jump; the argument handles this correctly in outline.
4. §10.4 (correcting the cap from J_i to J by a contraction with Hardy's inequality), and Appendices A and B (corners, coherent chains). These are standard in kind but long.
5. Prop. 7.1 claims locally trivial affine bundles S_i → T_i. BFLN and Denef–Loeser have piecewise-trivial fibrations; the stronger form is used only to get a homology equivalence, for which piecewise triviality plus properness of the fibres would also suffice.

No step was found to be false. Items 1–3 deserve independent refereeing.

## 3. Contact invariance of contact-locus cohomology (Results 2, 3)

**Theorem 2 (PROVED MODULO Thm 10.3 and McLean).** Let f, g be isolated hypersurface singularities whose links are embedded contactomorphic. Then dim H_c^k(R_m(f);Q) = dim H_c^k(R_m(g);Q) for all m, k.

*Proof.* McLean (arXiv:1608.07541, invariance lemma for links, stated for polynomials) shows HF^*(φ^m,+) depends only on the embedded contact type. Analytic germs are finitely determined, and R_m depends only on f mod (x)^{m+1}, so one may take polynomials. Apply Theorem 1 to both. ∎

**Lemma 3 (PROVED).** dim R_m = mN + d − μ_m, so codim(R_m ⊂ V_m) = μ_m − d. Also H_c^{2 dim R_m}(R_m;Q) ≅ Q^{c}, where c = Σ_{i∈I_m, k_iν_i=μ_m} #π_0(T_i) is the number of irreducible components of maximal dimension.

*Proof.* By Prop. 7.1 (or BFLN / Denef–Loeser), R_m^{[r]} = ⊔_{i∈I_m} S_i with S_i smooth of codimension k_iν_i − d in V_r and S_i → T_i an affine bundle. Projection V_r → V_m is an affine bundle with fibre C^{N(r−m)}, which gives the dimension. For any complex variety X of pure or mixed dimension D, H_c^{2D}(X;Q) has a basis indexed by the D-dimensional irreducible components. Those of R_m are the closures of the connected components of the S_i of dimension D, and π_0(S_i) = π_0(T_i). ∎

**Corollary 4 (PROVED MODULO Thm 10.3).** The top nonzero degree of SH_m is j_max(m) = 2(dim R_m − md) = 2m + 2d − 2μ_m, and rank SH^{j_max}_m = c as in Lemma 3. Consequently μ_m, dim R_m and the number of maximal-dimensional components of R_m (the count in the embedded Nash problem) are contact invariants.

McLean (Cor. 1.3, via his parity Lemma) proved only that HF^{j_max} ≠ 0. On the Floer side the full survival of all top-degree E_1 terms (H_0(T_i) for every minimising i) is new. On the arc side it is immediate.

## 4. The multiplicity / lct dictionary (Result 4)

**Proposition 5 (PROVED, arc side).**
(a) R_m ≠ ∅ ⇔ m ∈ Ord(f). Also Ord(f) = ⋃_σ {Σ_{j∈σ} k_jN_j : k_j ≥ 1}, over cells σ of the dual complex of div(f∘p) that contain an exceptional vertex.
(b) mult(f) = min Ord(f), and R_e ≅ F_g × C^{N(e−1)} with e = mult(f) and F_g = {g = 1} for the initial form g. Hence AH^j_e ≅ H_c^{j+2(N−e)}(F_g).
(c) lct_0(f) = min(1, lim_{m→∞, L∣m} μ_m/m) = min(1, lim_{L∣m} codim(R_m ⊂ V_m)/m).

*Proof.*
(a) An arc lifting to a point of E_I° with contact orders k_j has ord f(γ) = Σ k_jN_j, and conversely each such vector is realised. Rescaling z ↦ λz normalises the angular component to 1.
(b) ord f(γ) ≥ e·ord γ, with equality at ord γ = 1 when g(γ_1) ≠ 0. For m = e the condition is g(γ_1) = 1 with γ_2, …, γ_e free. The shift is 2ed + j − 2N(e−1) = j + 2(N−e).
(c) If L ∣ m then every exceptional i lies in I_m, so μ_m/m = min_exc ν_i/N_i. The strict transform has ν = N = 1, so lct_0 = min(1, min_exc ν_i/N_i). The codimension version uses Lemma 3. ∎

Transported by Theorem 1:
- {m : HF(φ^m,+) ≠ 0} = Ord(f);
- mult = min of that set (McLean, Cor. 1.4, which proved Seidel's question);
- McLean's liminf formula lct_0 = liminf inf{−α/2m}, with α = j − d − 2m, becomes exactly (c).

So McLean's Floer-theoretic lct formula and the Mustaţă-type jet formula for lct (Mustaţă; Ein–Lazarsfeld–Mustaţă) are the same statement under Arc-Floer, term by term. For the cusp, Ord = N∖{1,5}, which matches the vanishing of SH_1 and SH_5 in Example 15.3.

## 5. Equivariance (Results 6, 7)

**Proposition 6 (PROVED).** Let ζ = e^{2πi/m} act on R_m by γ(z) ↦ γ(ζz). For every k, R_m^{ζ^k} = R_{g} with g = gcd(k,m), and Σ_s (−1)^s Tr(ζ^k ∣ H_c^s(R_m;Q)) = χ_c(R_g) = Λ(φ^g).

*Proof.* ζ^k has order e = m/g. A jet is fixed iff its z^s-coefficient vanishes for e ∤ s, i.e. γ(z) = β(z^e) with β ∈ (wC[w]/w^{g+1})^N. Then f(β(z^e)) is a series in z^e, and its coefficients of z^s, s < m, vanish with the z^m-coefficient equal to 1 iff f(β(w)) ≡ w^g mod w^{g+1}. So R_m^{ζ^k} = R_g. For an automorphism of finite order of a complex variety, the supertrace on H_c equals χ_c of the fixed locus (standard; stratify by stabiliser type). Finally use Denef–Loeser, χ_c(R_g) = Λ(φ^g). ∎

**Conjecture 7.** Under C_m the μ_m-action corresponds to the Z/m-action on HF(φ^m,+) induced by φ (the cyclic symmetry of the iterate).

*Evidence.* At chain level φ^k permutes Fix(φ^m), and the generators it fixes are Fix(φ^g), whose signed count is Λ(φ^g). That is the same number as Prop. 6. The source paper (Remark 15.4) notes that an equivariant comparison needs operations with moving markers; it is not proved there.

With Conjecture 7, the equivariant Hodge realisations of {R_m} would put a Floer-theoretic origin on the Hodge spectrum. Denef–Loeser show that the Hodge spectrum is the Hodge realisation of S_f = −lim_{T→∞} Σ_m [R_m] L^{−mN} T^m in the μ̂-equivariant Grothendieck ring.

## 6. Transported structures on HF(φ^m,+) (Result 8)

**Proposition 8 (PROVED MODULO Thm 10.3).**
(a) HF^j(φ^m,+;Q) carries the mixed Hodge structure of H_c^{2md+j}(R_m;Q), with weights in [0, 2md+j]. Its weight-graded dimensions are invariants of f up to contact equivalence of germs. BFLN anticipated this consequence.
(b) If f has coefficients in a number field K, then SH^j_m ⊗ Q_ℓ ≅ H^{2md+j}_{c,ét}(R_{m,K̄}, Q_ℓ) carries a continuous Gal(K̄/K)-action.
(c) For f ∈ O_K[x] and all but finitely many primes 𝔭 (residue field F_q), Σ_j (−1)^j Tr(Frob_q ∣ SH^j_m ⊗ Q_ℓ) = #R_m(F_q). Since 2md is even no sign appears. The series Σ_m #R_m(F_q) T^m is rational, given by the point-count specialisation of the Denef–Loeser formula Σ_I (L−1)^{|I|−1}[Ũ_I] ∏_{i∈I} L^{N−ν_i}T^{N_i}/(1 − L^{−ν_i}T^{N_i}) at good-reduction primes (normalised so that [X_{m,1}] has coefficient L^{−mN}T^m).

*Proof of (c).* By constructibility and generic base change (SGA 4½, Th. finitude), the ℓ-adic H_c of the fibres of R_m over Spec O_K[1/S] is locally constant on a dense open. Use comparison with the complex fibre and the Grothendieck–Lefschetz trace formula. Rationality follows from Denef–Loeser at primes where an embedded resolution has good reduction. ∎

The counts #R_m(F_q) are the truncated F_q[[t]]-arc counts of f restricted to angular component 1. So (c) identifies the Frobenius-weighted Floer Euler characteristics with the coefficients of the F_q((t))-Igusa-type zeta function of the reduction, which is rational here unconditionally because the resolution comes from characteristic 0. The poles are among T^{N_i} = q^{ν_i}, so monodromy-conjecture questions can now be phrased on the Floer side.

## 7. Spectral sequence degeneration (Result 13)

BFLN (arXiv:1911.08213, proposition on degeneration) state that after ⊗Q only the first N pages of their spectral sequence can have nonzero differentials. The printed proof shows only that E_1 in total degree k has weights in [k−d, k], with d = N−1, and that the d_r are morphisms of mixed Hodge structures. Since d_r: E^{p,q} → E^{p+r,q−r+1} raises the total degree by one for every r, this window constrains d_r independently of r and does not bound the page number. **OBSTRUCTION: the stated degeneration does not follow from the given argument.** If it were proved, it would transport verbatim to the Floer spectral sequence of the source paper by Theorem 1.

**What the weight argument does give (PROVED, and transported MODULO Thm 10.3):**
(i) every class of weight exactly k − d in total degree k is a permanent cycle, because the target has weights ≥ k+1−d;
(ii) no class of weight exactly k in total degree k is ever a boundary, because the source has weights ≤ k−1;
(iii) in top degree 2 dim R_m every E_1 term survives (Lemma 3).

## 8. μ-constant families (Results 9, 10)

**Proposition 9 (PROVED MODULO Fernández de Bobadilla–Pełka and McLean).** If (f_t) is a μ-constant family of isolated singularities, then μ_m(f_t), dim R_m(f_t) and Ord(f_t) are independent of t, for every m.

*Proof.* Fernández de Bobadilla–Pełka (arXiv:2204.07007) build, for small t, a spectral sequence converging to HF(φ_0^m,+). Its E_1 page is McLean's E_1 for f_t: the extra terms from the cobordism component B_0 vanish because the cobordism is homologically trivial. McLean's parity Lemma (each column's top degree ≡ d mod 2) applies to any spectral sequence with this E_1 and gives max{j : HF^j(φ_0^m) ≠ 0} = d − 2μ_m(f_t) in his grading, nonvanishing iff μ_m(f_t) < ∞. The same holds for f_0. Conclude with Lemma 3 and Prop. 5(a). ∎

The paper of Fernández de Bobadilla–Pełka records the case of the smallest m (equimultiplicity); the argument gives every m.

**Conjecture 10.** dim H_c^k(R_m(f_t);Q) is constant in μ-constant families. By Theorem 1 this is equivalent to HF(φ_t^m,+) ≅ HF(φ_0^m,+). That would follow if the B_0 part were acyclic at chain level, i.e. if the subcomplex/quotient argument in their spectral sequence held with Q-coefficients. Constancy of E_1 alone does not give it.

## 9. Zariski's multiplicity question through contact loci (Results 11, 12)

**Conjecture 11 (topological Arc-Floer invariance).** dim H_c^k(R_m;Q) depends only on the embedded topological type of (C^N, f^{−1}(0), 0). By Prop. 5(b), already the topological invariance of the set Ord(f) = {m : R_m ≠ ∅} implies Zariski's multiplicity conjecture for isolated hypersurface singularities. By Theorem 1, Conjecture 11 is equivalent to topological invariance of dim HF^*(φ^m,+;Q).

**Proposition 11a (PROVED for N = 2, MODULO Thm 10.3 or dlB–dLP).** For plane curves the Milnor fibre is a surface. The topological type determines the Milnor open book, hence the class of φ in the mapping class group rel boundary. In dimension 2, compactly supported exact symplectomorphisms that are smoothly isotopic rel boundary are exact-symplectically isotopic (Moser), so HF(φ^m,+) is a topological invariant. Apply Theorem 1, or dlB–dLP's theorem for curves. ∎

**Proposition 12 (PROVED; probably folklore).** If χ(F_g) ≠ 0, then mult(f) = min{m : Λ(φ^m) ≠ 0} is an embedded topological invariant. Here χ(F_g) = e·(N − χ(X_g)), X_g = {g = 0} ⊂ P^{N−1}.

*Proof.* Λ(φ^m) = χ_c(R_m) (Denef–Loeser) vanishes for m < e because R_m = ∅. Also Λ(φ^e) = χ(F_g) by Prop. 5(b). The Milnor fibration up to fibre homotopy, hence each Λ(φ^m), is a topological invariant (Lê). ∎

**Contact version of the BFLN tangent-cone conjecture (PROVED MODULO McLean and BFLN proposition on the multiplicity case; it does not need hexagon:2612.04158).** H_*(F_g;Q) ≅ H_c^{2d−*}(F_g;Q) ≅ SH^{2d−*−2(N−e)}_e. Hence the rational homology of the Milnor fibre of the tangent cone is an invariant of the embedded contact type of the link. BFLN conjecture the topological, homotopy-level version.

## 10. Effect on earlier entries

- The motivic, F_q((t))-Igusa rationality and threshold packages of this collection concern non-isolated or characteristic-p settings. None depended on Arc-Floer, and none changes.
- One addition: §6(c) gives the truncated F_q[[t]]-arc counts of a characteristic-0 isolated singularity, at good-reduction primes, a Floer–Frobenius interpretation.
- The earlier no-go results "fpt = lct = 1 for det, per and multilinear forms" concern non-isolated singularities, outside the scope of hexagon:2612.04158.

## Open questions

1. Referee Lemma 6.2, Prop. 6.3, Prop. 9.3 and Prop. 10.1 of hexagon:2612.04158 independently.
2. Is the source paper's action-filtered spectral sequence literally McLean's? Does either degenerate at a bounded page (§7)?
3. Conjecture 7 (equivariance of the cap map) and a Floer-intrinsic Hodge spectrum.
4. Conjecture 10 (Betti numbers constant in μ-constant families) and Conjecture 11 (topological invariance; it implies Zariski).
5. Is the transported mixed Hodge structure on HF(φ^m,+) invariant under the contact-invariance isomorphisms, i.e. are weight-graded dimensions contact invariants?
6. A Floer-side proof of rationality of Σ_m Str(Frob ∣ SH_m) T^m and of the location of its poles (monodromy conjecture).

## Credits

- *The Arc-Floer Conjecture*, hexagon:2612.04158v1 (Loops and mirrors project, N. Budur). The source of Theorems A and 10.3, all of §§2–15 used here. **The paper states that its AI-generated content has not yet been verified.**
- N. Budur, *Fusion product on compactly supported cohomology of arc contact loci*, hexagon:2612.04147: the definition of AH and the fusion product (not needed for the additive statements).
- N. Budur, J. Fernández de Bobadilla, Q. T. Lê, H. D. Nguyen, *Cohomology of contact loci*, arXiv:1911.08213: Conjecture 1.5, the spectral sequence, proposition on the multiplicity case, the tangent-cone conjecture, and the degeneration proposition discussed in §7.
- J. de la Bodega, E. de Lorenzo Poza, *The Arc-Floer conjecture for plane curves*, arXiv:2308.00051: corrected shift, the curve case.
- E. de Lorenzo Poza, J. Huang, *Contact loci of semihomogeneous singularities*, arXiv:2506.18805.
- M. McLean, *Floer cohomology, multiplicity and the log canonical threshold*, arXiv:1608.07541: spectral sequence, Cor. 1.3/1.4, parity lemma, contact invariance.
- J. Fernández de Bobadilla, T. Pełka, *Symplectic monodromy at radius zero and equimultiplicity of μ-constant families*, arXiv:2204.07007.
- N. A'Campo (Lefschetz numbers of monodromy); J. Denef, F. Loeser (Lefschetz numbers of iterates and truncated arcs; motivic zeta functions; Hodge spectrum); M. Mustaţă and L. Ein–R. Lazarsfeld–M. Mustaţă (jet schemes, contact loci and lct); Lê Dũng Tráng (topological invariance of the Milnor fibration); O. Zariski (multiplicity question); P. Seidel (fixed-point Floer cohomology); P. Deligne (mixed Hodge theory; SGA 4½).
