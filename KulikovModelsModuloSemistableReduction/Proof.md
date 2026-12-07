# Proofs

Notation: R a DVR, K = Frac R, k its residue field. For a finite extension E/K, R_E is the integral closure of R in E.

## 1. Theorem D implies Hypothesis SR

**Hypothesis SR** (hexagon:2612.00677, Hyp. 2.3). R excellent henselian with perfect residue field. For every integral projective flat Z/R with smooth geometrically integral generic fibre of dimension 2, there are a finite E/K and a coherent ideal I ⊂ O_{Z_{R_E}} with V(I) inside the special fibre such that Y = Bl_I(Z_{R_E}) is regular and every y ∈ Y has a **Zariski** open neighbourhood U with an étale R_E-morphism U → Spec R_E[x₀,…,x_r,y₁,…,y_s]/(x₀⋯x_r − ϖ_E).

**Proposition 1.** For R excellent henselian with perfect residue field, Theorem D (as printed) implies SR.

*Proof.* Apply Theorem D to O = R and X = Z, which is flat, separated (projective) and of finite type with smooth generic fibre. It returns E/K, a maximal ideal M of R_E, O' = (R_E)_M, and a blowup π: W → Z_{O'} of an ideal J with V(J) in the special fibre.

(a) *O' = R_E.* R is excellent, hence Nagata, so R_E is finite over R. A finite algebra over a henselian local ring is a finite product of local rings; R_E is a domain, so it is local. Thus M is the only maximal ideal and O' = R_E. (This is Lemma 3.1 of 2612.00677.)

(b) *Regularity.* Theorem D asserts that W → Spec O' is regular semistable, which includes W regular.

(c) *The charts are Zariski charts.* The overview defines "locally standard" as: every point has an open neighbourhood étale over Spec O'[x₀,…,x_r,w₁,…,w_s]/(x₀⋯x_r − ϖ) for some uniformizer ϖ. An open neighbourhood of a point of a scheme is a Zariski open subset. Any other uniformizer ϖ_E differs from ϖ by a unit u ∈ R_E^×, and x₀ ↦ u x₀ is an isomorphism between the two standard schemes, so the uniformizer may be fixed.

So Y := W satisfies SR. ∎

*Remark (why (c) matters).* With Zariski charts every irreducible component C of the special fibre is smooth: if U is a chart and T the standard scheme, C ∩ U is irreducible (open in irreducible C), its generic point lies in exactly one hyperplane {x_i = 0} (the special fibre of T is smooth off the pairwise intersections), so C ∩ U is a component of the pullback of {x_i = 0}, which is smooth, being étale over a smooth k_E-scheme. Hence the model is strictly semistable in the sense of Takamatsu–Yoshikawa, Definition 2.10, which is the hypothesis of their Theorem 5.12(2). Had the charts been étale-local only, components could self-intersect and Theorem 5.12(2) would not apply directly.

## 2. Kulikov models

**Theorem 2.** Let R be excellent henselian with perfect residue field. Every K3 surface X/K acquires a Kulikov model (a minimal strictly semistable model: proper algebraic space over R_L, special fibre a scheme with smooth components, étale-locally strictly semistable, trivial relative dualizing sheaf) over some finite extension L/K, provided Theorem D holds as printed.

*Proof.* By Proposition 1, Hypothesis SR holds, and Theorem 2.4 of hexagon:2612.00677 gives the conclusion. We checked that proof: Lemma 3.2 (scheme-theoretic closure gives an integral projective flat model, integral after any DVR base change), Lemma 3.3 (the blowup is integral, projective, an isomorphism on the generic fibre), Lemma 3.4 (standard charts are regular and flat), and the dimension count r + s = 2, which turns the SR charts into the charts of TY Definition 2.10. Then TY Theorem 5.12(2) (read in arXiv:2012.07324v4: excellent henselian DVR, perfect residue field, K3 surface with a projective strictly semistable scheme model ⇒ a minimal strictly semistable model after a finite separable extension) gives the Kulikov model over L/E. ∎

## 3. Néron–Ogg–Shafarevich in all residue characteristics

**Lemma 3.** A DVR R whose fraction field has characteristic 0 is excellent.

*Proof.* A DVR is excellent if and only if Frac(R̂) is a separable extension of K (standard criterion: R is regular, hence universally catenary; its only nontrivial formal fibre is R̂ ⊗_R K = Frac(R̂); and for a one-dimensional Noetherian local domain geometrically regular formal fibres already give excellence; see EGA IV 7.8.3 and Matsumura, *Commutative Ring Theory*, §32). In characteristic 0 every field extension is separable. ∎

**Theorem 4.** Let R be henselian, K of characteristic 0, k perfect of characteristic p > 0. Assume Theorem D. Then every K3 surface X/K satisfies Assumption (★) of Chiarellotto–Lazda–Liedtke: there is a finite L/K such that X_L has a Kulikov model. Hence their Theorems 1.1, 1.4, 1.5, 1.7, 1.8 hold for every K3 surface over K.

*Proof.* R is excellent by Lemma 3, so Theorem 2 applies and gives a finite L/K and a minimal strictly semistable model of X_L. CLL (Introduction, §1.4) define a Kulikov model as a flat proper algebraic space with generic fibre X, strict normal crossing special fibre, and trivial relative canonical divisor; TY Definition 5.11 is modelled on the same definition (cited there as "cf. [CL16, Definition 5.1]") and its conditions (special fibre a scheme with smooth components, étale cover by strictly semistable schemes, trivial relative dualizing sheaf) give exactly these properties. So (★) holds. The CLL theorems are stated for henselian R with perfect residue field and K of characteristic 0 under (★), with no restriction on p. ∎

## 4. Equal characteristic p

Here R is an excellent henselian DVR, K = Frac R of characteristic p > 0, k perfect. References "CLL19" are to Chiarellotto–Lazda–Liedtke, *Good reduction of K3 surfaces in equicharacteristic p*, arXiv:1902.02630 (Ann. Sc. Norm. Super. Pisa, 2022).

The first version of this package recorded equal characteristic as open, because Theorem D does not say that E/K is separable and the 2017 CLL paper (§1.11) needed a separable extension. That was a prior-art gap on our side. CLL19 removes the separability requirement: their Assumption (★) asks only for a finite extension L/K, any L, with a Kulikov model of X_L over O_L, meaning the special fibre is a reduced strict normal crossing divisor and the relative canonical divisor is trivial. The key input is their Corollary 3.6: smooth models of K3 surfaces descend along finite purely inseparable extensions. Their Proposition 4.1 then shows that (★) and the separable version (★s) are equivalent once H² is unramified.

**Theorem 5.** Assume Theorem D. Every K3 surface X over K satisfies (★) of CLL19. Consequently, for every K3 surface X/K, both of the following hold.
- (CLL19, Theorem 3.) The following are equivalent: H²_ét(X_{K^s}, Q_ℓ) is unramified for some (equivalently all) ℓ ≠ p; H²_rig(X/R) (Robba-ring coefficients) admits a basis of horizontal sections; X has good reduction over a finite unramified extension of K; X has a model that is projective over O_K whose special fibre is a K3 surface with at worst RDP singularities.
- (CLL19, Theorem 4.) X has good reduction over K itself if and only if H² is unramified and is isomorphic, as a G_k-representation, to H² of the canonical reduction. The canonical reduction is the minimal resolution of the RDP special fibre. CLL19 also give the p-adic version of this criterion.

*Proof.* Theorem 2 applies to R. Proposition 1 holds for every excellent henselian DVR, whatever the characteristic of K. Hypothesis SR of 2612.00677 allows E/K to have an inseparable part (2612.00677 states that its Theorem 2.4 applies in every residue characteristic, and its Remark 4.1 records the tower K ⊂ E ⊂ L with only L/E separable). Takamatsu–Yoshikawa Theorem 5.12(2) is stated for an excellent henselian DVR with perfect residue field and no restriction on the characteristic of K. Its input, their Theorem 1.1 (MMP for strictly semistable threefolds), is proved over an arbitrary excellent Dedekind scheme. We apply it over R_E. R_E is excellent and henselian (finite over R), and its residue field is a finite extension of the perfect field k, hence perfect. So X_L has a minimal strictly semistable model for some finite L/K. As in the proof of Theorem 4, such a model is a Kulikov model in the sense of CLL19, so (★) holds. CLL19 prove Theorems 3 and 4 for every K3 surface over K satisfying (★). ∎

**Remark (the Frobenius twist satisfies the separable assumption).** We record a small fact that does not need CLL19. Let L/K be the finite extension of Theorem 5 over which X_L has a Kulikov model, and let L_s be its maximal separable subextension over K, so that L/L_s is purely inseparable. Because R is excellent, [K : K^p] = [K̂ : K̂^p] = p, and the same holds for the finite extension L_s. A field of p-degree 1 has a unique purely inseparable extension of each degree p^k, namely L_s^{1/p^k}. So L = L_s^{1/p^k} exactly, where p^k = [L : L_s]. No base change is needed; base change would destroy semistability. The field isomorphism φ: L_s^{1/p^k} → L_s, a ↦ a^{p^k}, carries R_L onto R_{L_s}. Composing φ with the inclusion L_s ⊂ L gives the p^k-power Frobenius of L_s. So φ carries X_L to the Frobenius twist (X_{L_s})^{(p^k)} = (X^{(p^k)})_{L_s}, and it carries a Kulikov model of X_L to a Kulikov model of (X^{(p^k)})_{L_s}. Hence, assuming Theorem D, the Frobenius twist X^{(p^k)} satisfies (★s), with the separable extension L_s/K. H² of X and of X^{(p^k)} are isomorphic as G_K-modules, because the relative Frobenius is a universal homeomorphism.

**What is still open.** Whether (★s) holds for every K3 surface over K, i.e. whether Theorem D can produce a separable E/K. CLL19 Proposition 4.1 gives (★s) when H² is unramified. For the criteria above this question no longer matters.

