# Residue sequences, Atiyah duality and cobordism across MS ≃ logSH: definitions, statements, proofs

Status: written proof, not independently audited.

## 0. Setting

S is a quasi-compact quasi-separated scheme with trivial log structure. MS(S) is the Nisnevich version of the Annala–Hoyois–Iwasa category [AHI25, AHI-At]; logSH(S) is the Binda–Park–Østvær category in the model on SmlSm_S [BPØ, Cor 3.4.7]. j : Sm_S → SmlSm_S gives the trivial log structure; ω^♯ : MS(S) → logSH(S) is induced by j [BPØ, Constr. 4.0.19], and Φ is its right adjoint (restriction along j).

**Input (P)** (Park, arXiv 2612.15717, Thm 1.1): ω^♯ is a symmetric monoidal equivalence, with inverse Φ.

For E ∈ MS(S) and a log motivic space or spectrum F over S, write E^log(F) := map_{logSH(S)}(Σ^∞F, ω^♯E) and E^{log,p,q}(F) := π_0 map(Σ^∞F, Σ^{p,q}ω^♯E). For X ∈ Sm_S, E^log(X) = E(X).

Thom spaces. For a vector bundle V on X ∈ SmlSm_S, BPØ define Th(V) := V/(Bl_Z V, E) and prove Th(V) ≅ P(V ⊕ O)/P(V) in logH(S) [BPØ, Prop 3.2.13]; Annala–Hoyois–Iwasa define Th_X(V) := P(V ⊕ O)/P(V) for X ∈ Sm_S [AHI25, §1, §3]. Since ω^♯ preserves colimits and sends Y₊ to Y₊ for Y ∈ Sm_S, ω^♯Th^{AHI}_X(V) ≅ Th^{BPØ}(V) for X ∈ Sm_S (as already used in [BPØ, proof of Prop 7.6.2]).

## 1. Residue sequences for every motivic spectrum

**Theorem 1.1.** Let E ∈ MS(S). Let X ∈ SmlSm_S and let Z ⊂ X be a smooth strict closed subscheme having strict normal crossings with ∂X, with normal bundle N_ZX and exceptional divisor E_Z ⊂ Bl_ZX. There is a cofiber sequence of spectra
E^log(Th(N_ZX)) → E^log(X) → E^log(Bl_ZX, ∂̃X + E_Z),
functorial for cartesian squares (X', Z') → (X, Z) as in [BPØ, Rem. 3.2.20]. When ∂X = ∅ (X ∈ Sm_S) the first term is E(Th_Z(N_ZX)), the cohomology of the Annala–Hoyois–Iwasa Thom spectrum, and the middle term is E(X).

*Proof.* [BPØ, Thm 3.2.19 and Rem. 3.2.20] give a cofiber sequence (Bl_ZX, ∂̃X + E_Z)₊ → X₊ → Th(N_ZX) in logH(S), functorial as stated; apply Σ^∞ and map into ω^♯E. The identification of the first term when ∂X = ∅ is the Thom-space comparison of §0. No property of E beyond being an object of MS(S) is used; the log extension ω^♯E exists for every E, and by (P) it is the unique object of logSH(S) restricting to E. ∎

**Theorem 1.2 (oriented case).** Let E ∈ CAlg(hMS(S)) be oriented in the sense of [AHI25, Def. 6.5] (equivalently [AHI25, Rem. 6.10], a class in E^{2,1}(P^∞) restricting to the suspended unit on P¹). Then ω^♯E is oriented in the sense of [BPØ, Def. 7.1.1] (up to the sign convention of [BPØ, Rem. 7.1.2]), and for X ∈ Sm_S and Z ⊂ X smooth closed of pure codimension c there is a long exact sequence
… → E^{p−2c,q−c}(Z) → E^{p,q}(X) → E^{log,p,q}(Bl_ZX, E_Z) → E^{p−2c+1,q−c}(Z) → …
For a smooth divisor D ⊂ X this is the residue sequence E^{p−2,q−1}(D) → E^{p,q}(X) → E^{log,p,q}(X, D) → ⋯. Moreover the projective bundle formula, Thom isomorphism, Whitney sum, excess and self-intersection formulas and the Grassmannian computation of [BPØ, §§7.2–7.4] hold for E^log on all of SmlSm_S.

*Proof.* ω^♯ is symmetric monoidal, so ω^♯E ∈ CAlg(h logSH(S)); it preserves Pⁿ, P^∞ = colim Pⁿ and P¹/pt, so E^{2,1}(P^∞, pt) = (ω^♯E)^{2,1}(P^∞, pt) compatibly with restriction to P¹, and an orientation of E is the same datum as a Chern orientation of ω^♯E. By the Thom isomorphism [BPØ, Thm 7.3.8] for ω^♯E, E^{log,p,q}(Th(N_ZX)) ≅ E^{p−2c,q−c}(Z). Insert this into Theorem 1.1 and take homotopy groups. The last sentence is [BPØ, §§7.2–7.4] applied to the oriented ω^♯E. ∎

**Remark 1.3.** E^log is invariant under admissible blow-ups along smooth centers, under X × (Pⁿ, Pⁿ⁻¹) → X and under dividing covers [BPØ, Thm 1.3.1], and over a perfect field with resolution of singularities under all admissible blow-ups [BPØ, Thm 3.2.21]. Thus every non-A¹-invariant cohomology theory representable in MS(S) (e.g. those listed in [AHI-At, Thm 1.5], and any theory with the projective bundle formula [AHI25, Rem. 1.7]) acquires residue sequences and log blow-up invariance, without a separate log construction.

## 2. Six-functor fragments transported to logSH

**Lemma 2.1.** For a morphism f : S' → S of qcqs schemes, ω^♯_{S'} f^* ≅ f^* ω^♯_S. If f is smooth, ω^♯_S f_♯ ≅ f_♯ ω^♯_{S'}. Hence Φ_S f_* ≅ f_* Φ_{S'} and ω^♯_S f_* ≅ f_* ω^♯_{S'}.

*Proof.* At the level of presheaves, f^* is left Kan extension along Y ↦ Y ×_S S', and j_{S'}(Y ×_S S') = j_S(Y) ×_S S'; so j_{S'!}f^* ≅ f^*j_{S!} on representables, hence on all presheaves by left Kan extension, and the equivalence descends to the localizations and P¹-stabilizations because all four functors preserve the generating local equivalences. For smooth f, f_♯ is left Kan extension along composition with f, which commutes with j. The statements for f_* follow by passing to right adjoints (f_* is right adjoint to f^*), using that ω^♯ and Φ are mutually inverse by (P). ∎

**Theorem 2.2 (ambidexterity and Atiyah duality in logSH).** Let f : X → S be smooth projective. Then:
1. f_♯ ≅ f_*Σ^{T_f} as functors logSH(X) → logSH(S);
2. for every ξ ∈ K(X), Th_X(ξ) ∈ logSH(S) is dualizable with dual Th_X(−ξ − T_f); in particular Σ^∞X₊ is dualizable in logSH(S) with dual Th_X(−T_f).

*Proof.* (1) is [AHI-At, Thm 1.1(i)] in MS, transported by Lemma 2.1 and the symmetric monoidality of ω^♯ (Σ^{T_f} = Th_X(T_f) ⊗ −). (2) is [AHI-At, Cor 5.15], transported by ω^♯, which preserves duality data since it is symmetric monoidal, and Thom spectra by §0. ∎

## 3. Cobordism and K-theory

BPØ proved ω^♯MGL ≅ logMGL [BPØ, Prop 7.6.2]. Put KGL^log := ω^♯KGL, where KGL ∈ MS(S) represents algebraic K-theory of all smooth S-schemes [AHI25, §8].

**Theorem 3.1.** For every qcqs S:
1. logMGL is the initial oriented object of CAlg(h logSH(S)) and logPMGL := ω^♯PMGL the initial periodic oriented one;
2. logMGL is lisse (a colimit of dualizable objects) and is the colimit of the Thom spectra of the tautological bundles over Grassmannians;
3. (homological Conner–Floyd) for every F ∈ logSH(S) there is an isomorphism of bigraded rings, natural in F,
logMGL_{**}(F) ⊗_L ℤ[β^{±1}] ≅ KGL^log_{**}(F);
4. (Landweber exactness) for every graded L-module M classified by a flat map to the moduli stack of formal groups there is E^log_M ∈ logSH(S) with E^log_M{}_{**}(F) ≅ logMGL_{**}(F) ⊗_L M naturally in F.

*Proof.* Each item is the image under the symmetric monoidal equivalence ω^♯ of a statement in MS(S): (1) [AHI25, Thm 7.5, Cor 7.8]; (2) [AHI-At, Prop 7.2, Cor 7.7] together with ω^♯Gr = Gr and the Thom-space comparison of §0; (3) [AHI-At, Thm 1.8 / Cor 7.8], since every F ∈ logSH(S) is ω^♯ of Φ F and homology F ↦ π_{**}(E ⊗ F) is preserved by a symmetric monoidal equivalence; (4) [AHI-At, §8], transported likewise. Item (1) for logMGL also follows from [BPØ, Thm 7.6.11]. ∎

**Remark 3.2.** Over regular S, BPØ's logKGL satisfies map(Σ^∞X₊, logKGL) ≅ K(X − ∂X) [BPØ, Thm 6.5.7], and Chen extended the comparison log K(S) ≅ K(S) to all qcqs S [Chen, Thm 14.1]. Over regular S, logKGL and KGL^log have the same restriction to Sm_S on the level of spectrum-valued presheaves; we do not claim here that the Bott structure maps agree, which is what is needed for logKGL ≅ KGL^log via (P).

## 4. Status of earlier questions

* [BPØ, Constr. 4.0.19] (ω^* fully faithful): proved by Chen (Cor 12.6); ω^♯ an equivalence: Park (P).
* [BPØ, Rem. 2.5.8] (independence of the compactification for log cohomology on proper pairs): for theories in logSH(k), k perfect with resolution, this follows from Park's HHA comparison; for every E ∈ MS(k) the value is the A¹-colocalization E^♭ of the interior (companion package LogCohomologyIsA1Colocalization).
* [BPØ, Rem. 7.7.3] (does Σ^∞X₊ ≅ ω^*ω_♯Σ^∞X₊ hold in logSH(k) for proper X?): yes, Park, HHA 2025, Thm 1.1(2).
* [BPØ, Qn 4.0.4, Qn 4.0.17, Conj. 6.5.10]: settled by Chen (Cor 9.4, Thm 12.1, Thm 14.1).
* [BPØ, Rem. 4.0.20] (describe the unstable image H^{SmAdm}(S) without log structures): not settled by the stable equivalence; still open.

## References

* [Park26] D. Park, Motivic spectra are logarithmic, arXiv:2612.15717.
* [Park25] D. Park, On the log motivic stable homotopy groups, Homology Homotopy Appl. 27 (2025); arXiv:2308.07683.
* [AHI25] T. Annala, M. Hoyois, R. Iwasa, Algebraic cobordism and a Conner–Floyd isomorphism for algebraic K-theory, J. Amer. Math. Soc. 38 (2025); arXiv:2303.02051.
* [AHI-At] T. Annala, M. Hoyois, R. Iwasa, Atiyah duality for motivic spectra, arXiv:2403.01561v2.
* [BPØ] F. Binda, D. Park, P. A. Østvær, Logarithmic motivic homotopy theory, arXiv:2303.02729v3.
* [Chen] X. Chen, Logarithmic Suslin rigidity and comparisons of logarithmic motives, arXiv:2611.39983.
