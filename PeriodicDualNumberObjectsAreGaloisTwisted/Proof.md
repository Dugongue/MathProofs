# Proof: periodic dual-number objects are Galois-twisted

Status: written proof, not independently audited. The machine of Theorem 1 is the construction of Hexagon 2612.01270, Sections 4–5 (Q. Tang), used as claimed there. Theorems 3 and 4 and Lemma 5 are self-contained.

## 0. Conventions

k is a field. Algebras are associative and unital. Modules are finitely generated right modules. For an algebra E and modules X, Y, P(X, Y) ⊆ Hom_E(X, Y) is the subspace of maps that factor through a finitely generated projective module, and Hom‾(X, Y) = Hom_E(X, Y)/P(X, Y) is the stable Hom. End‾(X) = Hom‾(X, X).

D is a division ring and τ an automorphism of D. The **twisted dual numbers** are

  R(D, τ) = D[t; τ]/(t²),  with t·d = τ(d)·t.

R is local, rad R = tD = Dt, R/rad R = D, and the sequence 0 → D →(d ↦ td) R → D → 0 is a nonsplit self-extension of the simple R-module D (Hexagon 2612.01270, proof of Thm 1.1).

**Definition (periodic dual-number configuration).** A configuration over k with data (D, τ) is a tuple (E, V, ψ, P) where E is a finite-dimensional k-algebra, V a finite E-module, ψ ∈ End_E(V) and P a finitely generated projective E-module, such that:

- (a) End‾(V) = D ⊕ ψ̄D, where D ⊆ End‾(V) is a division subring, ψ̄ is the class of ψ, ψ̄d = τ(d)ψ̄ for d ∈ D, and ψ̄² = 0;
- (b) there is an exact sequence 0 → V →i V ⊕ P →p V → 0 whose two V → V components are ±ψ;
- (c) every map from V to a finitely generated projective module extends along i.

If E is self-injective, (c) holds automatically, because projectives are injective. Then (b) is equivalent to an exact triangle V →ψ̄ V →ψ̄ V → ΣV in the stable category (up to projective summands in the last term, which do not affect anything below).

## 1. The realisation machine

**Theorem 1 (abstracted from 2612.01270, §§4–5).** Let (E, V, ψ, P) be a configuration with data (D, τ). Then there is a finite-dimensional k-algebra A of finite global dimension with a surjection A ↠ R(D, τ). The simple A-module L = D (inflated) satisfies End_A(L) = D, pd_A L < ∞ and Ext¹_A(L, L) ≠ 0.

*Proof.* We go through Tang's argument and note where his hypotheses enter.

*Freeness (his Lemma 4.1).* For each finite X, the right R-module W = Hom‾(V, X), with R acting by precomposition, satisfies ker(·ψ̄) = im(·ψ̄). Suppose [g]ψ̄ = 0, so gψ = βα with α: V → Q, β: Q → X and Q projective. By (c), α = α′∘i for some α′: V ⊕ P → Q. Then (g, 0) − βα′ kills i, so it factors as h∘p. Restricting to the V summand gives g − βα′|_V = ±h ψ, hence [g] = ±[h]ψ̄. The reverse inclusion holds because ψ̄² = 0. Tang's basis argument (choose a D-basis of im T and preimages) uses only that R = D ⊕ tD with tD = Dt, so it shows that W is free over R.

*Approximations (Lemma 4.2), the finite completion (§5.1, Iyama's radical-image iteration), the two-term tilting complex and Rickard's theorem (§5.2, Lemma 5.1), and the corner computation A/A(1−e)A ≅ End‾(V) (Lemma 5.2).* These use only freeness, (c), and the fact that P is a summand of some E^n. They give A of finite global dimension and A ↠ End‾(V) = R.

*Self-extension.* Inflate 0 → D → R → D → 0 along A ↠ R. The extension stays nonsplit, since an A-linear section would be R-linear. L is simple with End_A(L) = D, exactly as in the proof of Tang's Theorem 1.1. ∎

## 2. The twist law

Write F = Z(D), assume F/k is separable, and recall the decomposition Ext¹_A(L, L) = untwisted ⊕ twisted. Here the untwisted part is the part on which the target and source actions of F agree (NoLoopsOnlyInGaloisTwistedComponents, ee36323, §0.1).

**Lemma 2.** In R(D, τ), the class ξ of 0 → D → R → D → 0, inflated to A, satisfies a·ξ = ξ·τ^{±1}(a) for a ∈ F. In particular, if τ|_F = id, then ξ is untwisted.

*Proof.* The submodule tD ≅ D (via d ↦ td) and the quotient R/tD = D carry the actions of a ∈ F ⊆ End_R(D) by left multiplication. Left multiplication by a on R sends t·d to a·t·d = t·τ^{-1}(a)·d. So the endomorphism of the extension that restricts to a on the quotient restricts to τ^{-1}(a) on the sub. This means a acting on the source equals τ^{-1}(a) acting on the target. ∎

**Theorem 2 (periodic dual-number objects are Galois-twisted).** Let (E, V, ψ, P) be a configuration over k with data (D, τ), where F = Z(D) is separable over k. Then τ|_F ≠ id. In particular:

1. Over an algebraically closed field (so D = k) no configuration exists.
2. For E self-injective over any field: if V has stable endomorphism ring D[t; τ]/(t²) and an exact triangle V →t V →t V → ΣV, then τ acts nontrivially on Z(D) whenever Z(D)/k is separable.

*Proof.* By Theorem 1, L has finite projective dimension and ξ ≠ 0. By Theorem 3.1 of NoLoopsOnlyInGaloisTwistedComponents (which rests on Igusa–Liu–Paquette 2011), the untwisted part of Ext¹_A(L, L) vanishes. By Lemma 2, τ|_F = id would put ξ in the untwisted part, a contradiction. ∎

**Corollary 2.1 (no finite model of the cusp).** Let k be algebraically closed. No full triangulated subcategory of the stable category of a finite-dimensional self-injective k-algebra contains an object V with End‾(V) ≅ k[t]/(t²) and an exact triangle V →t V →t V → ΣV. By Theorem 3 (τ = id), the stable category of maximal Cohen–Macaulay modules over the cusp k[[t², t³]] contains such an object, namely its normalisation. So it admits no fully faithful triangle functor into the stable category of a finite-dimensional self-injective algebra.

*Proof.* A fully faithful triangle functor carries the triangle and the endomorphism ring along, and Theorem 2(1) excludes the image. Theorem 3 below, with τ = id, gives the object. Its triangle comes from the exact sequence (3.2), which is a sequence of MCM modules over the Gorenstein ring k[[t², t³]]. ∎

## 3. Twisted cusps carry the configuration for every τ

Fix (D, τ) with τ of finite order. Let Ō = D[[t; τ]] (twisted power series, t·d = τ(d)·t), a noncommutative local domain, and let

  O = O_τ = { Σ a_i t^i ∈ Ō : a_1 = 0 },

the **τ-twisted cusp**. O is a subring: the t¹-coefficient of a product is a_0 b_1 + a_1 τ(b_0) = 0. O contains D, s = t², b = t³. The element t² is normal (t²Ō = Ōt²). Ō is a right O-module.

**Theorem 3.**
1. Ō is generated by v₁ = t and v₂ = 1, with defining relations v₂·b = v₁·s and v₁·b = v₂·s².
2. Hom_O(Ō, O) = { left multiplication by c : c ∈ t²Ō } and End_O(Ō) = { left multiplication by c : c ∈ Ō }.
3. The sequence 0 → Ō →i Ō ⊕ O →p Ō → 0, with i(w) = (tw, t²w) and p(w, e) = tw − e, is exact (3.2). Every O-linear map Ō → O extends along i.
4. P(Ō, Ō) = t²Ō, so End‾_O(Ō) = Ō/t²Ō = D ⊕ Dt ≅ R(D, τ), with ψ = left multiplication by t.

So (O, Ō, t·, O) satisfies (a)–(c), except that O is not finite-dimensional.

*Proof.* (1) Write C = D[[s; τ²]] ⊆ O. Then O = C ⊕ bC as a right C-module, because b normalises C (t³d = τ³(d)t³). Ō = C ⊕ tC. The relations hold in Ō (1·t³ = t·t², t·t³ = 1·t⁴). Using them and the normality of b, any v₁x + v₂y (x, y ∈ O) reduces to v₁C + v₂C. So the presented module surjects onto Ō = tC ⊕ C and is no larger, hence equals it.

(2) An O-map φ: Ō → N (N = O or Ō) is given by p = φ(v₂), q = φ(v₁) with p·t³ = q·t² and q·t³ = p·t⁴. Right multiplication by powers of t leaves left coefficients alone. Comparing coefficients of t^{m}: q_{m−2} = p_{m−3} for all m. So q_0 = 0 and q = p·t, which means φ is left multiplication by p. For N = Ō, p is arbitrary. For N = O we need p, pt ∈ O, i.e. p_1 = 0 and p_0 = 0, so p ∈ t²Ō.

(3) p∘i(w) = t·tw − t²w = 0. i is injective. p is onto, since Ō = tŌ + O (O contains 1 and every t^i with i ≥ 2). If tw = e ∈ O, then the t-coefficient of tw is τ(w_0) = 0, so w = tw′ and (w, e) = i(w′). Extension: let c ∈ t²Ō, c = Σ_{i≥2} c_i t^i. Put B = c_2 ∈ D ⊆ O and A = Σ_{i≥3} c_i t^{i−1} ∈ t²Ō. Then α′(w, e) = Aw + Be is O-linear Ō ⊕ O → O and α′∘i(w) = (At + Bt²)w = cw. For maps into O^n, extend componentwise, and for summands of free modules project.

(4) Maps through O^n are sums of composites Ō → O → Ō, i.e. left multiplications by y·c with y ∈ Ō, c ∈ t²Ō. These span Ō t² Ō = t²Ō. So End‾ = Ō/t²Ō. Its classes 1 and t give D ⊕ Dt with t d = τ(d) t and t² = 0. ∎

**Remark (Tang's algebra is a deformed twisted cusp).** Take D = F₈, τ(d) = d² (Frobenius), and N = 8. Then O/s⁸O and Ō/s⁸Ō, with v₁ = t, v₂ = 1, are exactly the algebra E and module V of 2612.01270 (2.4), (2.7) with x = 0 and δ = 0. The checks:
- s = t² is τ²-semilinear (τ²(d) = d⁴, Tang's σ).
- b = t³ is D-linear, because τ³ = 1.
- (u, v)b = (sv, s²u).
- ψ(u, v) = (v, su) is left multiplication by t.
- r(u, v) = bu + sv is left multiplication by t², and j is the inclusion.
- The D-action (d⁴u, dv) is left multiplication by d, since t d = d² t and therefore d t = t d⁴.
- Tang's relation ψ(d) = (d²)ψ is t d = τ(d) t.

So τ³ = 1 is what makes Tang's b commute with D. For τ of order 2 (the real case), b = t³ is antilinear.

## 4. Plain truncations never work

**Theorem 4 (doubling).** For any (D, τ) and N ≥ 2, let E_N = O/s^N O (a two-sided ideal, since t^{2N} is central up to τ-twist and normal) and V_N = Ō/s^N Ō. Then End‾_{E_N}(V_N) has left D-dimension 4, namely D ⊕ Dt ⊕ Dε₁ ⊕ Dε₂, where ε₁, ε₂ are given by v₂ ↦ 0, v₁ ↦ t^{2N−2} and v₂ ↦ 0, v₁ ↦ t^{2N−1}. Hence (E_N, V_N) never satisfies (a), for any τ.

*Proof.*
- E_N has D-basis t^i, i ∈ I = {0, 2, 3, …, 2N−1, 2N+1}, because s^N O = {Σ_{i≥2N, i≠2N+1} a_i t^i}. V_N has D-basis t^0, …, t^{2N−1}. The presentation of Theorem 3(1) remains valid over E_N (same reduction, dimension count 2N).
- *End.* With p = φ(v₂), q = φ(v₁) ∈ V_N, the relations give q_j = p_{j−1} for 0 ≤ j ≤ 2N−3, while p is free and q_{2N−2}, q_{2N−1} are free (their relation coefficients fall beyond t^{2N−1}). So dim_D End = 2N + 2: the left multiplications by Ō/t^{2N} (q = pt) plus ε₁, ε₂.
- *Maps to E_N.* For φ: V_N → E_N, comparing the coefficients of t^m (m ∈ I) in p t³ = q t² and q t³ = p t⁴ gives p_0 = 0, q_0 = q_2 = 0, q_j = p_{j−1} for 3 ≤ j ≤ 2N−1, with p_2, …, p_{2N−1}, p_{2N+1}, q_{2N+1} free (2N parameters, as Frobenius duality predicts).
- *Composites.* Composing with E_N → V_N, 1 ↦ y, gives v₂ ↦ yp̂ and v₁ ↦ yp̂t, where p̂ = Σ_{2≤i≤2N−1} p_i t^i (t^{2N+1} acts as 0 on V_N). So P(V_N, V_N) is the set of left multiplications by t²Ō/t^{2N}. It contains neither ε₁ nor ε₂, since they are not left multiplications.

So End‾ = (Ō/t^{2N}) / t² ⊕ Dε₁ ⊕ Dε₂, of dimension 4. ∎

*Interpretation.* The extra classes are the image of Hom‾_O(Ō, ΣŌ) = Hom‾(Ō, Ō) under reduction. Reduction by any element acting as zero on stable Homs adds this second copy. The triangle Ō → Ō → Ō → ΣŌ has a nonzero third map, so the copy cannot vanish. This is why 2612.01270 replaces the plain truncation by a deformation (the nilpotent x with x s⁴ = ω²s⁷ and the derivation δ). Theorem 4 shows that this step is necessary, not cosmetic.

## 5. The real case

**Lemma 5 (descent).** Let K/k be a quadratic Galois extension with conjugation c. Suppose B is a k-algebra with an automorphism θ of order 2, and S₁ is an absolutely simple B-module such that S₂ = θ*S₁ ≇ S₁, pd S₁ < ∞ and Ext¹_B(S₁, S₂) ≠ 0. Then the twisted form A = {x ∈ B ⊗_k K : (θ ⊗ c)(x) = x} has a simple module L with End_A(L) ≅ K, pd L < ∞ and Ext¹_A(L, L) ≠ 0. That is, strong no loop fails over k with a quadratic endomorphism field.

*Proof.*
- θ ⊗ c is a c-semilinear algebra involution of B_K, so by Galois descent A ⊗_k K ≅ B_K.
- The A-module L whose base change is S₁K ⊕ S₂K is simple, because θ⊗c swaps the two summands. End_A(L) ⊗ K = K × K with the factors swapped, so End_A(L) ≅ K.
- Projective dimension and Ext are compatible with flat base change, and Ext¹(S₁, S₂) ⊆ Ext¹_{B_K}(L_K, L_K). ∎

**Lemma 6 (monomial obstruction).** In Lemma 5, B cannot be a monomial algebra kQ/I with θ induced by a quiver automorphism.

*Proof.*
- Let a: 1 → 2 be an arrow, where 2 = θ(1), and let b = θ(a): 2 → 1. The infinite path abab… must contain a relation. The relations inside it are alternating words, and θ maps those starting with a to those starting with b. So both alternating words of the minimal length ℓ are relations.
- In the Green–Happel–Zacharia chain for S₁, the summand aB of Ω S₁ has, as a direct summand of its syzygy, the module generated by the alternating word q₁ of length ℓ−1 starting with b. That word is a basis path, and q₁·(next letter) is the relation of length ℓ starting with b. So the next chain term is a single arrow, the one after is an alternating word of length ℓ−1, and so on.
- Every term of this branch has a straddling alternating relation, so no term is projective and pd S₁ = ∞. ∎

So over R (and over every field with a quadratic extension) the question is now precisely: find a finite configuration with data (ℂ, conj), or a non-monomial θ-symmetric algebra as in Lemma 5. The twisted cusp O_conj = ℂ⟨⟨t², t³⟩⟩ ⊂ ℂ[[t; conj]] carries the configuration (Theorem 3), and its plain truncations fail (Theorem 4).
