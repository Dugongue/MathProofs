# Fixed configurations are universal only arithmetically — proofs

Status: informal, not independently audited. Notation and inputs as in ConcurrenceWallForMatroidsAndArrangements (written CW below): the faithful scheme T_F, the matroid M_F of stars, and Lemmas 1–5 and Proposition 6 there. BDCU is BoundedDegreeConcurrenceUniversality.

## 0. Marked pencils

Let M be a simple rank-3 matroid, and let L₁, …, L₄ be four of its lines that are concurrent in every realisation, at a point that need not be an element. The *pencil cross-ratio* is the cross-ratio of the four lines through their common point. It equals the cross-ratio of the four dual points on the dual line, so it is a projective invariant and a regular function on R^str(M).

In M_F, a port (W₁, W₂, W₃, W₄) of T_F lying on a virtual line w gives four lines st(W₁), …, st(W₄) of M_F. In every realisation of M_F they are concurrent at the dual of w (Lemma 1 of CW: the dual points x_{W_k} are collinear on w). Their pencil cross-ratio, in the ordering fixed by the port, is the frame value fv(W₁, W₂, W₃; W₄).

## 1. Programs with parameters

Let S(v; x) be a finite system over ℤ in parameters v = (v₁, …, v_m) and unknowns x. Flatten it: introduce one fresh unknown per subterm and one unknown x_{w_i} per parameter, so that S becomes a conjunction of equations of the forms

  x = y + z,  x = y·z,  x = 1,  x_{w_i} = v_i.

Solutions correspond bijectively.

**The program Φ_S.** It is the program Φ of BDCU §2, built from the polynomials g(a − b) of the equations of the first three forms, together with the following.
- For each i, a **parameter port** variable w_i.
- For each equation x_{w_i} = v_i, the polynomial (a_k − b_k) − w_i, written with the monomials a_k, b_k and w_i, all of degree 1. Its program is: running sum R := τ_g; R := Add(R, a_k); R := Add(R, Neg(b_k)); R := Add(R, Neg(w_i)); finally R_fin = τ_g.

The parameter w_i never enters a product. It is used only through Neg(w_i), whose triple has β = 1 − w_i and α = w_i/(w_i − 1), both twists of the port w_i, and γ = −w_i. The output −w_i is then used as the second argument T of Add(R, T).

**Lemma 1.1 (soundness).** If an assignment in K ∖ {0, 1} satisfies Φ_S with w = v, then x := a − b is a solution of S(v; x).

*Proof.* As in BDCU Lemma 2.1: every relation is a field identity among nonzero quantities, and R_fin = τ_g + (the polynomial). ∎

**Lemma 1.2 (completeness, every admissible parameter).** Let K be infinite and v ∈ K^m with every v_i ∉ {0, 1, −1}. If S(v; ξ) = 0 for some ξ, then Φ_S has a solution in K ∖ {0, 1} with w = v.

*Proof.* Put b = a − ξ with a and τ free. We must show that no program variable is identically 0 or 1 as a function of (a, τ).
- The variables of the first three equation forms are as in BDCU Lemma 2.2.
- Parameter ports: w_i = v_i ∉ {0, 1}.
- Neg(w_i): 1 − v_i ∉ {0, 1} and v_i/(v_i − 1) ∉ {0, 1}, because v_i ≠ 0, 1. Also −v_i ∉ {0, 1}, because v_i ≠ 0, −1. These are constants, and they are admissible.
- Add(R, −v_i), with R = τ_g + G(a) nonconstant in τ_g: q = −v_i/R, n = −q, m = 1 + q and s = R − v_i are all nonconstant in τ_g, so they are generically ∉ {0, 1}.
- The final relation holds identically, because (a_k − b_k) − v_i = ξ_k − v_i = 0.

Finitely many proper hypersurfaces are avoided at a K-point. ∎

(In characteristic 2, −1 = 1, so the condition reads v_i ∉ {0, 1}.)

**The offsets are salts.** The combinatorial object built from Φ_S below depends on S only. For each admissible v and each solution ξ, a generic choice of offsets (a, τ) gives a program solution all of whose values avoid 0 and 1. This is the property that FixedMatroidUniversality had to engineer with split shifts. Here it comes for free from the masked program.

## 2. Theorem F1 and its corollaries

**Construction.** From Φ_S build S_{Φ_S} (BDCU §3), then T := T_{Φ_S} (source §2, with Desargues gadgets and the line-size-7 triple schedule), then the matroid M := M_T of stars (CW §0). For each i, choose one wire of the copy path of w_i, and let its port (in the identity ordering) be the marked pencil P_i of M.

**Theorem F1′.** Let K be infinite and v ∈ (K ∖ {0, 1, −1})^m. M has a realisation over K whose marked pencil cross-ratios are v iff S(v; x) has a solution in K.

*Proof.*
- (⇒) By CW Lemma 1, a realisation of M gives a faithful realisation of T. By the source's soundness argument (Lemma 2.1, through virtual lines and relays), the port values satisfy Φ_S. The marked port values are the pencil cross-ratios (§0), so w = v. Apply Lemma 1.1.
- (⇐) Lemma 1.2 gives a program solution with w = v. Then BDCU completeness gives a faithful realisation of S_{Φ_S}, which is placed by node projectivities and relays and does not depend on the particular values. CW Proposition 6 adds the gadgets, keeps strictness, and applies at every value point, constant parameter ports included: node placement uses only that the values avoid 0 and 1. CW Lemma 1 turns the strict faithful realisation into a realisation of M. The marked cross-ratios equal the port values w = v. ∎

**Theorem F1.** Take S* = S*(v₁, v₂; x) from FixedMatroidUniversality §1: a fixed system over ℤ, built from the DPRM system of FixedObjectUniversalityForDecisionProblems Lemma 1.1 and the Diophantine definition of ℤ in ℚ (Bhargava–Burungale, arXiv 2611.16130), which is solvable in ℚ at (e + 2, −(n + 2)) iff n ∈ W_e. Then M* := M built from S* has a rational realisation with pencil cross-ratios (e + 2, −(n + 2)) iff n ∈ W_e. Every element of M* lies on exactly 3 lines of ≤ 7 elements.

*Proof.* Apply F1′ with K = ℚ and v = (e + 2, −(n + 2)). Both coordinates avoid 0, 1 and −1, since e + 2 ≥ 2 and −(n + 2) ≤ −2. The degree statements are those of CW §0. ∎

**Corollary F1.1 (spectra).**
- Given a Diophantine set D ⊂ (K ∖ {0, 1, −1})^m, write D = {v : ∃x S(v; x)}, intersected with the admissible region. Theorem F1′ gives a matroid M_D whose spectrum, intersected with the admissible region, is D.
- Conversely, the spectrum is the image under the regular map "marked cross-ratios" of the K-points of R^str(M). That set is defined by polynomial equations and by inequations, which are existential by Rabinowitsch. So the spectrum is Diophantine over K. ∎

**Corollary F1.2.** R_e = W_e by Theorem F1. The index-set complexities are those of {e : W_e ∈ 𝒞} (as in FixedObjectUniversalityForDecisionProblems, Cor 2.2). ∎

## 3. Theorem F2

Let C be a line-scheme (or a matroid), with realisation scheme R(C) ⊂ 𝔸_C := (P²_ℤ)^𝒫 × (P²*_ℤ)^ℒ (or ⊂ (P²_ℤ)^E). Put D := dim of the fibres of 𝔸_C over ℤ, that is 2(|𝒫| + |ℒ|) or 2|E|. Let μ : R(C) → A^m be the marked cross-ratios, assumed regular, as for marked pencils or marked ports. For a field K and v ∈ K^m, the fibre R_v := μ⁻¹(v) is a locally closed subscheme of 𝔸_C ⊗ K.

**Embedding codimension.** For a point x of a locally noetherian scheme X, put ec(X, x) := embdim O_{X,x} − dim O_{X,x} ≥ 0. It vanishes iff X is regular at x.

**Lemma 3.1 (invariance).** If f : (X, x) → (Y, y) is smooth at x, then ec(X, x) = ec(Y, y).

*Proof.* O_{X,x} is flat over O_{Y,y}, with regular closed fibre F := O_{X,x}/m_y O_{X,x} of dimension s. Then:
- dim O_{X,x} = dim O_{Y,y} + s (dimension formula for flat local homomorphisms);
- embdim O_{X,x} = embdim O_{Y,y} + s, because m_x = m_y O_{X,x} + (t₁, …, t_s), with t_j lifting a regular system of parameters of F, and the induced sequence 0 → m_y/m_y² ⊗ κ(x) → m_x/m_x² → m_F/m_F² → 0 is exact for flat local homomorphisms with regular closed fibre.

That exactness is standard (Matsumura, *Commutative Ring Theory*, §23, cited by name, not opened). Subtract the two equalities. ∎

So ec is an invariant of singularity types in the sense of Lee–Vakil.

**Theorem F2.**
- (a) For every field K, every v ∈ K^m and every x ∈ R_v, ec(R_v, x) ≤ D. Hence no singularity type with ec > D occurs on any fibre. For example the fat point Spec k[t₁, …, t_{D+1}]/(t)² does not occur, nor does (Spec k[t₁, …, t_{D+1}]/(t)²) × A^r for any r. Murphy's law fails for the family of fibres of any fixed marked configuration.
- (b) Over ℝ, the fibres R_v(ℝ), v ∈ ℝ^m, fall into finitely many homeomorphism classes. Over ℂ, the fibres R_v(ℂ) fall into finitely many topological types.

*Proof.*
- (a) R_v is locally closed in 𝔸_C ⊗ K, which is smooth of dimension D. So embdim O_{R_v,x} ≤ embdim O_{𝔸,x} = dim O_{𝔸,x} ≤ D, and ec ≤ embdim ≤ D. By Lemma 3.1, a scheme smoothly equivalent at a point to one with ec > D cannot occur. The fat point Spec k[t₁, …, t_N]/(t)² has dimension 0 and embedding dimension N.
- (b) μ restricted to the real points is a semialgebraic map. Hardt's triviality theorem (cited by name) gives a finite semialgebraic partition of ℝ^m over each piece of which μ is semialgebraically trivial. Over ℂ, generic topological triviality of algebraic maps (Thom–Mather, Verdier; cited by name) gives a finite constructible stratification of A^m_ℂ over whose strata μ is topologically locally trivial. ∎

**Corollary F2.1 (trichotomy for a fixed object).** For a fixed marked configuration (C, μ):
1. *Geometry is bounded:* (a) and (b) above.
2. *Answer sets over tame fields are tame:* A_K := μ(R(C)(K)) is constructible when K is algebraically closed (Chevalley) and semialgebraic when K = ℝ (Tarski–Seidenberg). Membership of algebraic points is decidable.
3. *Answer sets over ℚ can be universal:* Theorem F1.

So a fixed object never carries geometric universality. Arithmetic universality of its answer sets needs a field whose Diophantine sets are not tame. Over ℚ such a field is available by Bhargava–Burungale, and Theorem F1 realises it at point-degree 3. (We do not claim a characterisation of the fields that admit a universal fixed configuration.) ∎

## 4. Remarks

- The varying families of the Murphy theorems must have unbounded ambient dimension. By Lemma 3.1, to realise a singularity type of embedding codimension c one needs D ≥ c, i.e. a configuration with at least c/2 objects. The constructions of CW and MurphysLawAtPointDegreeThree have size linear in |F|, so this is attained up to a constant factor (c ≤ number of variables of F).
- Theorem F1 is not a consequence of FixedMatroidUniversality, which has unbounded point-degree (all value points on one line and on many gadget lines). Nor is it a consequence of CW Theorem S, which varies the matroid. The new ingredient is the observation that the masked program's offsets already act as salts, together with parameter ports read only through Neg.

## 5. Self-check

- In Lemma 1.2 the only constant values are v_i, 1 − v_i, v_i/(v_i − 1) and −v_i. All lie outside {0, 1} under the stated admissibility. Every other value contains a free offset.
- In F1 (⇐), the strict completion (CW Prop 6) never uses that port values are nonconstant. Node placement applies a generic projectivity to a standard model with points 0, ∞, 1, v, which needs only v ∉ {0, 1, ∞}.
- Lemma 3.1 uses the standard exact sequence for flat local maps with regular fibre, which is cited, not reproved. For the fat-point example only the easy direction is needed: a smooth morphism of relative dimension r raises embedding dimension by at most r and dimension by exactly r. So a point of a fibre of C, with ec ≤ D, can never be smoothly equivalent to the fat point of embedding dimension N > D in the direction X → (fat point) × A^r → (fat point).
