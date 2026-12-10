# SecantSemiregularityNoGoOnAbelianFourfolds: definitions, statements, proofs

Written proofs only. Labels: PROVED, CONDITIONAL on X, OPEN, KILLED. Nothing here proves a new case of the Hodge conjecture. The main result is negative: condition (M4) of WeilFrontierObstacleErasure, §10, cannot hold for simple objects.

---

## 0. Setting and notation

Y is a complex abelian variety of dimension n. Throughout, n = 4 unless stated otherwise.

- V = H¹(Y,ℚ) ⊕ H¹(Y,ℚ)^* carries the split form ((w,y),(w',y')) = y(w') + y'(w). S = H^*(Y,ℚ) = ∧^•H¹(Y,ℚ) is its spin module. H¹ acts by wedge and H¹^* = H₁ acts by contraction (Clifford action). The Mukai pairing is ⟨x,y⟩ = ∫_Y x^∨ y, with x^∨ = (−1)^k x on H^{2k}.
- U = H⁰(T_Y) ⊂ H₁(Y,ℂ), W = H^{1,0} and W̄ = H^{0,1} = H¹(𝒪_Y). U pairs perfectly with W and trivially with W̄. Hence **L := U ⊕ W̄ ⊂ V_ℂ is maximal isotropic**, of dimension 2n.
- HT¹(Y) = H⁰(T) ⊕ H¹(𝒪) = L and HT²(Y) = H⁰(∧²T) ⊕ H¹(T) ⊕ H²(𝒪) = ∧²L, of dimension C(2n,2), which is 28 for n = 4. HH_{−i}(Y) = ⊕_p H^{p+i}(Ω^p). The contraction action of HT^• on HH_• = H^*(Y,ℂ) is the Clifford action of ∧^•L on S_ℂ. (On ∧²L it is the Clifford product: elements of U anticommute with elements of W̄ because ⟨U,W̄⟩ = 0.)
- For F ∈ D^b(Y), κ^i_F: HT^i → Ext^i(F,F) is the bulk–boundary map. κ¹ is the derivative of the translation and Pic⁰ action; κ² is Markman's ob_F. τ^i_F: Ext^i(F,F) → HH_{−i} is the boundary–bulk map, with τ²_F = σ_F the Buchweitz–Flenner semiregularity map.
- **(MOD) Module property.** τ_F(κ_F(ξ)) = ξ ⌟ ch(F) for ξ ∈ HT^i, i = 1, 2. For abelian varieties td = 1, so the Kontsevich twist is trivial. For i = 2 this is the commutativity of Markman's "extended semiregularity diagram" (2502.03415, proof of the Lemma "criterion for semiregularity"; it rests on Buchweitz–Flenner Prop. 4.2). For i = 1 the same trace identity applies to (j+1)Tr(⟨ξ,at⟩at^j) = ⟨ξ,Tr at^{j+1}⟩. General form: Căldăraru–Willerton (2010); Calaque–Rossi–Van den Bergh. Put A^i_F(ξ) := ξ ⌟ ch(F). Then A^i_F = τ^i_F ∘ κ^i_F.
- **Markman K-secant (Assumption of 2502.03415 §2.4).** P ⊂ ⊕_p H^{p,p}(Y,ℚ) is a rational plane, non-isotropic for ⟨,⟩, and ℙ(P) meets the even pure spinor variety in two conjugate points [s], [s̄] defined over K = ℚ(√−d). Write L_s, L_{s̄} = conj(L_s) for their annihilators. Since ⟨s,s̄⟩ ≠ 0, L_s ∩ L_{s̄} = 0. Markman's f acts on V_K as √−d on L_s and −√−d on L_{s̄}. It defines a split Weil structure η_P on Y × Ŷ, with invariant 2-form Ξ_P(x,y) = (f x, y) and g_P(x,y) = Ξ_P(Ix, y).
- **Polarized secant.** P is *polarized* if g_P is definite. This is equivalent to ±Ξ_P being ample. It is necessary for (Y×Ŷ, η_P) to be a point of the polarized Weil family Sh(n, split) in which the Weil classes stay Hodge, because H²(Y×Ŷ,ℚ)^{Spin(V)_P} has rank 1 and is spanned by Ξ_P (2502.03415 §2.4 and Prop. "polarized abelian variety of Weil type"). Markman's planes Re/Im of exp(λΘ), with Θ ample and λ ∈ K∖ℚ, are polarized (loc. cit.).

---

## 1. Lemma 1 (Hodge pure spinors split L): PROVED

Let s be a pure spinor whose components are all of type (p,p), and let L_s ∩ L_{s̄} = 0. Then L = L₋ ⊕ L₊ with L₋ := L ∩ L_s and L₊ := L ∩ L_{s̄}, and dim L₋ = dim L₊ = n.

*Proof.* Let h ∈ so(V_ℝ) be the generator of the Hodge circle action. It acts on V_ℂ by −i on L and +i on L̄ (with the weight convention of 2502.03415, Lemma "decomposition into 4 direct summands"). On S its spin action is the derivation action, since tr(h|H¹) = 0, so h acts on H^{p,q} by i(p−q) and hs = 0. If v ∈ L_s, then h(v)·s = h(v·s) − v·(hs) = 0. So L_s is h-stable, hence L_s = (L_s∩L) ⊕ (L_s∩L̄), and likewise for L_{s̄}. Since V_ℂ = L_s ⊕ L_{s̄}, the −i-eigenspace splits as L = (L∩L_s) ⊕ (L∩L_{s̄}).

For the dimensions, use the model S ≅ ∧^•L_{s̄}, with s = 1 and L_s acting by contraction. An element of gl(L_s) ⊂ so(V) acts on s by the scalar ½·tr(·|L_s). If k = dim L∩L_s, then tr(h|L_s) = −ik + i(2n−k) = 2i(n−k). So hs = 0 forces k = n. (This is Markman's Lemma "decomposition into 4 direct summands", reproved in the form needed here.) ∎

## 2. Proposition 2 (rank law for A²): PROVED

Under Lemma 1, for every F with 0 ≠ ch(F) ∈ P (P ⊗ ℂ = ℂs ⊕ ℂs̄), the map A²_F: HT² → HH_{−2} has kernel exactly L₊ ⊗ L₋ (dimension n²) and rank exactly 2·C(n,2). For n = 4 the rank is 12 and the kernel has dimension 16. For n = 3 the rank is 6, which agrees with Markman's rank-6 obstruction map.

*Proof.* Write ch(F) = c s + c̄ s̄. Then c ≠ 0, since ch(F) is real and nonzero. Decompose ∧²L = ∧²L₊ ⊕ (L₊⊗L₋) ⊕ ∧²L₋.

(i) Take x ∈ L₊, y ∈ L₋. Then x∧y acts as the Clifford product xy, because ⟨x,y⟩ = 0. So (xy)·s = x·(y·s) = 0, since y ∈ L_s. Also (xy)·s̄ = −y·(x·s̄) = 0, since x ∈ L_{s̄}. Hence L₊⊗L₋ ⊂ ker A².

(ii) ∧²L₋ kills s, and ∧²L₊ kills s̄. So A²(ξ₊ + ξ₋) = c ξ₊·s + c̄ ξ₋·s̄. In the model S = ∧^•L_{s̄} with s = 1, ξ₊ ↦ ξ₊·s is the inclusion ∧²L₊ ↪ ∧²L_{s̄}, which is injective. Symmetrically, ξ₋ ↦ ξ₋·s̄ is injective.

(iii) Let J ∈ so(V_ℂ) be a on L_s and −a on L_{s̄}, a ≠ 0. On ∧^kL_{s̄} it acts by na − ka (the scalar on s is ½·tr(J|L_s) = na, and each wedge factor from L_{s̄} adds −a). So ξ₊·s lies in eigenvalue na − 2a. The class s̄ spans ∧^{2n}L_{s̄}, with eigenvalue −na, and contraction by L_s adds +a, so ξ₋·s̄ lies in eigenvalue −na + 2a. These are distinct for n ≠ 2. The two images are therefore independent, and rank A² = 2·C(n,2). ∎

## 3. Proposition 3 (A¹ injective; ext¹ ≥ 2n): PROVED

Under the same hypotheses, A¹_F: L → HH_{−1} is injective. Hence κ¹_F is injective, and ext¹(F,F) ≥ 2n. Equivariant version: let G be a finite group of translations and F G-equivariant. Then κ¹ lands in Ext¹(F,F)^G, because translations act trivially on HT^• and HH_•, so ext¹_G ≥ 2n. Also, if Ext¹(F,F)^G = κ¹(L), then τ¹ is injective on Ext¹(F,F)^G.

*Proof.* For v = x + y with x ∈ L₊, y ∈ L₋: A¹(v) = c x·s + c̄ y·s̄. The J-eigenvalues are na − a for x·s and −na + a for y·s̄. These are distinct for n ≠ 1, so A¹(v) = 0 forces x·s = 0 and y·s̄ = 0. The first gives x ∈ L_s ∩ L_{s̄} = 0, and similarly y = 0. Injectivity of A¹ = τ¹∘κ¹ gives injectivity of κ¹. If κ¹ is onto Ext¹_G, then κ¹ is an isomorphism and τ¹ = A¹∘(κ¹)^{−1} is injective. ∎

## 4. Proposition 4 (semiregularity criterion): PROVED

Let G be a finite group of translations and F a G-equivariant object. Then σ_F restricted to Ext²(F,F)^G is injective ⟺ ext²_G(F,F) = rank A²_F.

*Proof.* A² = σ^G∘κ^G, since κ² lands in the G-invariants. By WeilFrontierObstacleErasure, Theorem 10(a) (Serre duality), σ^G injective ⟺ κ^G surjective.
- (⇒) If σ^G is injective, then κ^G is surjective, so rank A² = rank σ^G = ext²_G.
- (⇐) rank A² ≤ rank σ^G ≤ ext²_G. Equality forces σ^G to be injective. ∎

In addition, κ^G(L₊⊗L₋) ⊂ ker σ^G, and rank κ^G ≤ dim κ^G(L₊⊗L₋) + 12. Since rank σ^G = rank κ^G, this gives **dim ker σ^G ≥ (ext²_G − 12)/2** for n = 4.

## 5. Lemma 5 (positivity of χ on polarized secants, n = 4): PROVED

Let P be polarized. Then:
- s ∝ e^{b+iω} with b and ω real (1,1)-classes and ±ω a Kähler class;
- ⟨s,s̄⟩ = |coefficient|²·(16/24)∫ω⁴ > 0;
- for every 0 ≠ v ∈ P_ℝ, χ(v,v) := ⟨v,v⟩ > 0.

For Y principally polarized and s = exp((ρ+τ√−d)Θ/q), this gives χ = 8dq⁴τ²(a²τ²d + b²) for v = aα + bβ. That is Markman's formula (2502.03415 §6.1), and it equals the formula χ = 8Dδ(δA² + B²) of the earlier repository computation, with D = ∫Θ⁴/4! and δ = d, q = τ = 1.

*Proof.* (a) **Type 0.** Let E = H¹(Y,ℝ) ⊂ V_ℝ, which is isotropic and I-stable. Suppose θ ∈ L_s ∩ E_ℂ. Since L_s and E are I-stable, we may take θ to be an I-eigenvector, Iθ = εiθ. Put x = θ + θ̄ ∈ E. Then fIx = εi√−d·x, a real multiple of x. So g_P(x,x) is a multiple of (x,x) = 0, and definiteness gives x = 0. Hence L_s ∩ E_ℂ = 0. So L_s is a graph {(−ι_yB, y)} over H₁ ⊗ ℂ with B ∈ ∧²E_ℂ, and s ∝ e^B. Since s is Hodge, B ∈ H^{1,1}, so B = b + iω with b, ω real (1,1)-classes.

(b) The real B-field e^{−b} lies in Spin(V_ℝ). It commutes with I (b is of type (1,1)) and preserves ⟨,⟩. It moves s to e^{iω} and transports g_P, so definiteness is preserved and ⟨s,s̄⟩ is unchanged.

(c) For s = e^{iω}, Markman's computation in the proof of Prop. "polarized abelian variety of Weil type" uses about Θ only that it is a real (1,1)-class. Applied with √−dΘ replaced by iω, it gives g_P(x,x) = −4√d·(ω(a∧Ia) + ω(c∧Ic)) for y = a + ic. So g_P is definite ⟺ ω(·, I·) is definite ⟺ ±ω is Kähler.

(d) ⟨e^{b+iω}, e^{b−iω}⟩ = ∫e^{−b−iω}e^{b−iω} = ∫e^{−2iω} = (−2i)⁴∫ω⁴/4!. This is > 0, since ∫ω⁴ > 0 for ±ω definite and n = 4 is even. Pure spinors are isotropic, so ⟨v,v⟩ = 2|c|²⟨s,s̄⟩ > 0 for v = cs + c̄s̄ ≠ 0.

(e) The explicit formula: expand α = Re e^{√−dΘ} = 1 − dΘ²/2 + d²Θ⁴/24 and β = Θ − dΘ³/6. Then ∫α² = 8d², ∫β² = −8d, and the cross terms cancel under ∨. So χ(aα+bβ) = 8d(da² + b²). ∎

*Remark.* Without polarization the sign can flip. On Y = E⁴ with ω = x₁+x₂+x₃−x₄, ∫ω⁴ < 0. So positivity genuinely uses the polarization hypothesis.

## 6. Theorem 6 (Secant semiregularity no-go on abelian fourfolds): PROVED

Let Y be an abelian fourfold, P a polarized Markman K-secant plane, G ⊂ Y a finite group of translations, and F a simple G-equivariant object (End_G(F) = ℂ) with 0 ≠ ch(F) ∈ P. Then:

ext²_G(F,F) = χ_G − 2 + 2·ext¹_G ≥ χ_G + 14 > 12 = rank A²_F,

where χ_G = χ(F,F)/|G| > 0. Hence σ_F is **not** injective on Ext²(F,F)^G, and dim ker σ^G ≥ (χ_G + 2)/2 ≥ 3/2, so the kernel has dimension at least 2.

*Proof.* G acts freely, so F descends to F̄ on the abelian fourfold Y/G, with Ext(F̄,F̄) = Ext(F,F)^G. Also χ(F,F) = Σ_{characters} χ(F̄, F̄⊗L_χ) = |G|·χ(F̄,F̄), by Riemann–Roch with td = 1. Serre duality on Y/G gives ext⁰ = ext⁴ = 1 and ext³ = ext¹, which yields the formula for ext²_G. Then:
- ext¹_G ≥ 8 by Proposition 3;
- χ_G > 0 by Lemma 5;
- rank A² = 12 by Proposition 2.

Conclude with Proposition 4 and its kernel bound. ∎

**Corollary 7 ((M4) KILLED for simple objects).** Condition (M4) of WeilFrontierObstacleErasure, §10, with simple G_i-equivariant F_i, is never satisfied, on any abelian fourfold and for any K, d, and finite translation groups G_i. In particular it fails for genus-4 Jacobians with every secant sheaf of 2502.03415, Examples "secant sheaf on Jacobian of genus 4 curve" and the e_*I_{Z_d}(Θ) example: F_d, the G-invariant union Z, the partial normalization F′, and their descents. For those, NS(J(C)) = ℤΘ for a very general curve, so every K-secant of Hodge classes is spanned by exp(kΘ), exp(k̄Θ) (2502.03415, Lemma "orbit of pure spinors"), and is polarized. By Theorem 9 of WeilFrontierObstacleErasure, the descended Orlov image Φ(F₁^∨⊠F₂) is then never semiregular. So Markman's mechanism, applied verbatim to simple objects, cannot produce (S₈). PROVED.

*Sanity checks.*
- n = 3: χ ≡ 0 and ext²_G = ext¹_G ≥ 6 = rank A². Semiregularity ⟺ ext¹_G = 6, which is exactly what Markman achieves in genus 3 (3 translation directions + 3 Pic⁰ directions). No contradiction.
- n = 4: the obstruction comes from χ > 0 together with the self-dual Ext².

**Corrections to the record.**
1. WeilFrontierObstacleErasure §0.4 called the repository's "conservation law" (dim ker σ ≥ 4Dδ(δA²+B²)+1) overclaimed, on the grounds that ext² should be compared with 28, not with 12. That correction is itself wrong. The relevant comparison is with rank(σ∘κ) = 12 (Proposition 4). The repository's bound is correct, now with ext¹ ≥ 8 proved (Proposition 3) rather than assumed, and extended to the equivariant case and to all polarized secants.
2. The "low-χ window" of WeilFrontierObstacleErasure §10 (χ_G ≤ 14 − ...) is empty for simple objects: semiregularity would need χ_G + 2·ext¹_G = 14 with ext¹_G ≥ 8 and χ_G > 0.
3. The CONDITIONAL χ formula is now PROVED (Lemma 5(e)).

## 7. What survives: OPEN

1. **Non-simple objects.** With e_i = dim Ext^i_G, semiregularity needs χ_G − 2e₀ + 2e₁ = rank A² ≤ 12, hence e₀ ≥ (χ_G + 4)/2 + (e₁ − 8). Theorem 9 of WeilFrontierObstacleErasure also requires τ⁰ to be injective on End_G(F), so End_G(F) needs at least 3 endomorphisms with linearly independent twisted Chern characters, while ch(F) ∈ P. Not excluded here. OPEN.
2. **Unpolarized secants.** For indefinite ω, χ < 0 and the window reopens (e.g. χ = −8, ext¹ = 11). Such planes give no point of the polarized Weil family. It is OPEN whether some other compatible polarization or a degeneration argument can use them.
3. **Objects not of the form Φ(F₁^∨⊠F₂).** Direct (S₈) objects on the eightfold (tensor-rank-2 cones, mixed B-fields) are untouched by Theorem 6.
4. **n = 5 (split tenfolds, for non-split eightfolds).** χ ≡ 0 for odd n, but Ext² is no longer self-dual (it pairs with Ext³). The analogue of Proposition 4 needs the full Serre-dual pair. Not done. OPEN.

## Credits

Markman, arXiv 2502.03415 (secant planes, Orlov's equivalence, the genus-3 semiregular sheaf, the genus-4 examples, the χ formula, the semiregularity diagram), 2509.23079, 2509.23403. Buchweitz–Flenner, Duke Math. J. 2003. Bloch, Invent. Math. 1972. Căldăraru–Willerton 2010; Calaque–Rossi–Van den Bergh. Chevalley, The algebraic theory of spinors. Gualtieri (generalized Kähler geometry; the normal form in Lemma 5 is an instance). Project packages: WeilFrontierObstacleErasure (Theorems 8–10, §10), HodgeSandwichAndUniformWitnessReductions.
