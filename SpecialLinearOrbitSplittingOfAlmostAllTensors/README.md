# Special-linear orbit splitting of almost all tensors, and an assessment of eleven claimed results on TI_SL versus TI

Status: informal, for review. Grochow–Qiao Open Question 1.9 (TI_SL ≤ TI) remains open; nothing here settles it.

## Headline

**Best new theorem (N1).** For n ≥ 8 and every prime power q, almost every GL-orbit of n×n×n tensors over F_q splits into the *maximum* possible number (q−1)·γ² of SL-orbits, where γ = gcd(n, q−1). Exactly: #SL³-orbits / #GL³-orbits = (q−1)γ² + O((q−1)·q^{−n²+6n+3}), and for every tensor the number of SL-orbits in its GL-orbit divides (q−1)γ².

**Most important assessment finding.** Item 35 is false. A random tensor's determinant stabiliser always contains the scalar group Z = {(aⁿ, bⁿ, cⁿ) : abc = 1}, of order ((q−1)/γ)². So it is trivial only when (q−1) | n. Random tensors are where the splitting is largest and where every known barrier is proved, so they are not the "easy" case. Item 10's claim that Δ(F(T)) is the full group is also false for q ≥ 4, although its conclusion holds for a different reason. Item 16 is a garbled copy of our own square-zero carrier theorem.

## Notation

- F = F_q.
- G = GL_{n₁}(F) × GL_{n₂}(F) × GL_{n₃}(F) acts on V = F^{n₁}⊗F^{n₂}⊗F^{n₃}.
- S = SL_{n₁} × SL_{n₂} × SL_{n₃}.
- det : G → (F^×)³ is the determinant triple.
- Aut(T) = Stab_G(T).
- Δ(T) = det Aut(T).
- D(T,T′) = det Tr(T,T′), where Tr(T,T′) = {g : gT = T′}.
- K = {(aI, bI, cI) : abc = 1} is the kernel of the action, and Z = det K.
- For cubes (n₁ = n₂ = n₃ = n), γ = gcd(n, q−1).
- TI and TI_SL denote the decision problems "Tr ≠ ∅" and "Tr ∩ S ≠ ∅".
- OQ 1.9 is Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135): is TI_SL ≤ TI? It is open.

## Assessment

| Item | Verdict | Source | One-line reason |
|---|---|---|---|
| 7 | VALID (notation corrected) | ours (SpecialLinearTensorIsomorphismOverInfiniteFields; SpecialLinearTensorIsomorphismReductionTree), and standard | Padding by one unused line per mode gives TI ≤ TI_SL by one many-one query over every field. Write "≤", not "⊆". |
| 8 | VALID | ours (Lemma 0 of SpecialLinearTensorIsomorphismReducesToSearch; Law 1 of ScalarAbsorptionLawForSpecialLinearOrbitProblems) | Tr(T,T′) = g₀·Aut(T), so D(T,T′) = det(g₀)·Δ(T). Given a transporter the extraction is solved (ReducesToSearch). The open part is extraction from decision answers. |
| 9 | VALID-WITH-CORRECTION | ours in substance (ScalarAbsorptionLaw ladder) | "Preserved" must mean every transporter is block-triangular for the decomposition. Then D(T⊕C, T′⊕C) = D(T,T′)·Δ(C) exactly. A proper Δ(C) gives the relative problem "D(T,T′) meets Δ(C)", which is again a determinant-coset problem. |
| 10 | VALID-WITH-CORRECTION (one claim FALSE) | new wording of a folklore gadget | Δ(F(T)) = (F^×)³ is **false** for q ≥ 4 (T = unit tensor: Δ = {XYZ = ±1}). The conclusion that F loses all determinant information is true: block transport has determinant det(g)^{(q−1)³} = 1 (N4). |
| 11 | VALID-WITH-CORRECTION | trivial; strengthened by N3; far exceeded by Theorem G of TensorStructureQueriesSeeOnlyDeterminants | Needs q ≥ 3 and a tensor with Δ(T) ≠ (F^×)³ in the format. Over F₂, F = identity is a correct reduction. N3 gives the exact equivariance group SL³·K. |
| 12 | VALID-WITH-CORRECTION | standard orbit–stabiliser; ours (Law 1) | The count [(F^×)³ : Δ(T)] is right. "Zero padding lands *exactly* in the determinant-full locus" is wrong: padded tensors lie in that locus, but the locus is larger. For example the concise unit tensor ⟨n⟩ over F₃ has full Δ. |
| 13 | VALID | trivial; superseded by Theorem G and by N3 | For every C, T ≅_GL T′ ⇒ T⊕C ≅_GL T′⊕C. So any GL-iso, non-SL-iso pair breaks it. No dichotomy is needed. |
| 14 | VALID-WITH-CORRECTION / SUPERSEDED | ours (SpecialLinearTensorIsomorphismReducesToSearch, Thm 1 and Cor 2) | Search to decision on a G-closed class 𝒞 gives TI_SL ≤ TI *on 𝒞*. It is randomised with one-sided error, and for large q it needs the factorisation of the n₁n₂n₃-coprime part of q−1. Restricting the hypothesis to small-automorphism tensors does not give all inputs: the worst-case tree does not reduce to rigid tensors. |
| 15 | VALID-WITH-CORRECTION (tautological) | — | The three properties are undefined in the item. Under any reading that makes the conclusion true, their conjunction is the definition of a many-one reduction. N3 and Theorem G constrain any such F. |
| 16 | VALID-WITH-CORRECTION (formula garbled) | ours (TISLSquareZeroDirect, earlier/SquareZeroClosure) | Our theorem concerns the square-zero operator carrier 𝒮(A), not "(I_{d+1}⊗M_d(k)) ⊕ kB". Read literally, the printed formula would put TI in P or P/poly (Proposition 16.1). The corrected statement depends on an unaudited cube-zero compiler. |
| 35 | FALSE | — | Δ(T) ⊇ Z, and Z is trivial iff (q−1) \| n. Generically the orbit splits into (q−1)γ² SL-orbits, not (q−1)³. The coset has ((q−1)/γ)² points. Random tensors maximise splitting (N1). |

### Corrections in full

**Item 7.**
- Statement: TI ≤_m^p TI_SL, by one query, over every field.
- Construction: map T ↦ T̂ ∈ F^{n₁+1}⊗F^{n₂+1}⊗F^{n₃+1}, the zero extension.
- Forward: if gT = T′, then ĝ_i = diag(g_i, (det g_i)^{−1}) ∈ SL and ĝT̂ = T̂′.
- Backward: an isomorphism of T̂ and T̂′ maps the mode-i support (the image of the i-th flattening) of T̂ onto that of T̂′. Those supports are the supports of T and T′. So the concise cores are isomorphic. Two tensors of equal format with isomorphic concise cores are isomorphic: extend along any complements.
- "Open direction TI_SL ≤ TI" is exactly OQ 1.9.

**Item 9.**
- Hypothesis: every g ∈ Tr(T⊕C, T′⊕C) is block lower-triangular with diagonal blocks g_T ∈ Tr(T,T′) and g_C ∈ Aut(C), and every such pair extends.
- Then det g = det g_T · det g_C. So D(T⊕C, T′⊕C) = D(T,T′)·Δ(C), and TI_SL(T⊕C, T′⊕C) ⟺ D(T,T′) ∩ Δ(C) ≠ ∅.
- If Δ(C) is full, this is TI(T,T′).
- If Δ(C) = H is proper, it is the relative problem TI^H, "some transporter has determinant triple in H". It sits between TI and TI_SL.
- Zero padding is the case C = 0 ∈ F⊗F⊗F. Its transporters are triangular, not diagonal, so the hypothesis must allow triangular blocks.

**Item 10.** See N4.
- False part: for T = ⟨n⟩ (n ≥ 1) and either choice of D_d (scalar, or diag(d_i, 1, …, 1)), Δ(F(T)) = {(X,Y,Z) : XYZ = ±1}. This has index (q−1)/2 for odd q and q−1 for even q, so it is proper for every q ≥ 4.
- True part: T ≅_GL T′ ⇒ F(T) ≅_SL F(T′), for every T. Hence F(T) ≅_SL F(T′) ⟺ F(T) ≅_GL F(T′) on every pair, given cancellation for direct sums of tensors (see N4).

**Item 11.** The correct form is N3.
- Hypotheses needed: q ≥ 3, and the format contains a tensor with Δ(T) ≠ (F^×)³. This holds for 1×1×1, and for all n×n×n with n ≥ 8 by Lemma R of TensorStructureQueriesSeeOnlyDeterminants.
- The phrase "input-dependent" has no content beyond non-equivariance.

**Item 12.**
- Every GL-orbit splits into [(F^×)³ : Δ(T)] SL-orbits, because SL-orbits in G·T correspond to G/(S·Aut T) ≅ (F^×)³/Δ(T).
- Zero padding lands *inside* the determinant-full locus, not exactly on it.
- For cubes, the number always divides (q−1)γ² (N1(a)).

**Item 14.**
- Corrected statement: if search-TI reduces to TI in polynomial time on a G-closed class 𝒞, then TI_SL ≤ TI on 𝒞. The reduction is randomised with one-sided error, uses 1 + O(log q) search calls, and needs the hypothesis (H) of ReducesToSearch when q is superpolynomial.
- If 𝒞 is all tensors, TI_SL ≤_R TI everywhere. Together with item 7 this makes the two problems equivalent.
- The missing step "find one determinant-coset element" is exactly one search call. The rest (uniform automorphism sampling, then Pohlig–Hellman membership) is done in ReducesToSearch.

**Item 15.** Read the properties as follows:
- SL-completeness: T ≅_SL T′ ⇒ F(T) ≅ F(T′).
- GL-faithfulness: F(T) ≅ F(T′) ⇒ T ≅_GL T′.
- Determinant transparency: when F(T) ≅ F(T′), every transporter between them certifies some transporter of T to T′ with trivial determinant triple.

Under this reading their conjunction is T ≅_SL T′ ⟺ F(T) ≅ F(T′). That is the definition of a many-one reduction, so the "theorem" is tautological. The real content lies in the constraints on such an F:
- it must separate [(F^×)³ : Δ(T)] GL-classes inside each image orbit (N3);
- it cannot be a structure-query construction of subexponential size (Theorem G of TensorStructureQueriesSeeOnlyDeterminants).

**Item 16.** Corrected statement (ours: TISLSquareZeroDirect, file earlier/SquareZeroClosure, and its RESULTS).
- Setting: over F₃, let A = F₃1 ⊕ X ⊕ Z be local with radical J = X ⊕ Z, J² = Z, JZ = 0, dim X even, dim Z odd. The product X×X → Z is a symmetric bimap β with spanned output and zero radical. Let 𝒮(A) = {N_{a,b} : (u,v,w) ↦ (0, 0, au+bv)} ⊆ End(A²⊕A). Every product of two of its operators is zero.
- Equivalence: deterministic polynomial-time many-one TI_SL ≤ TI over F₃ holds if and only if "determinant-one conjugacy of such carriers, promised ordinarily conjugate" compiles to one TI instance.
- Mechanism:
  - every conjugator has determinant det φ for an induced algebra isomorphism φ : A → A′, since units and GL₂(A) have determinant 1 because dim A is even;
  - seven character applications of a weighted cube-zero compiler and one ordinary conjunction recover TI_SL;
  - conversely, multiplication tensors realise the carrier problem.
- Other fixed fields: the source sketches F_q with dim A divisible by q−1 and q−1 domain copies. This is the "q−1 | d" of the item.
- Dependence: the equivalence rests on the unaudited weighted cube-zero compiler.
- The printed family "(I_{d+1}⊗M_d(k)) ⊕ kB, B² = 0, rank B = d" does not occur in our sources. Proposition 16.1 shows why it cannot be read literally.

**Proposition 16.1 (PROVED).** Let ℱ be a family of tensors and Π_ℱ the restriction of TI_SL to pairs from ℱ. Suppose TI_SL ≤_T^p Π_ℱ (deterministic, polynomial time).
- (a) If ℱ consists of 2×m×n tensors (pencils), then TI ∈ P.
- (b) If q is fixed, ℱ contains for each size parameter d only tensors in one GL-orbit G·T_d, and transporters from T_d to members of ℱ are computable in polynomial time, then TI ∈ P/poly.

*Proof.*
- TI ≤ TI_SL by item 7.
- (a) TI_SL on 2×m×n tensors is in deterministic polynomial time (TISLPencilsAndOrbits, pencil theorem). So Π_ℱ ∈ P.
- (b) For T = g_T·T_d and T′ = g_{T′}·T_d, item 8 gives TI_SL(T,T′) ⟺ det(g_T)^{−1}det(g_{T′}) ∈ Δ(T_d). The group Δ(T_d) is one of the finitely many subgroups of (F^×)³ (a constant number, since q is fixed), and it serves as O(1) bits of advice per d. ∎

Square-zero matrices of fixed rank and size form a single conjugacy class, with transporters computed from Jordan form. So the literal reading of item 16 falls under (b), and item 16 as printed would put TI, and hence graph isomorphism (via GI ≤ TI, Grochow–Qiao), in P/poly. Our corrected statement has no such consequence, because the carriers 𝒮(A) carry the whole bimap β as input data.

**Item 35.** The exact statement is N1.
- Strongly rigid tensors have Aut(T) = K (Lemma R, n ≥ 8, probability ≥ 1 − 64q^{−n²+6n+3}).
- So Δ(T) = Z, |Z| = ((q−1)/γ)², and the GL-orbit has (q−1)γ² SL-orbits.
- D(T,T′) is a coset with ((q−1)/γ)² elements.
- Item 35 holds as printed exactly when (q−1) | n, which includes q = 2 and q = 3 with n even. It fails for every other (n, q).
- The final sentence is backwards. Large Δ means fewer SL-orbits; full Δ makes SL- and GL-isomorphism coincide on the orbit. The generic rigid tensors carry the largest charge group, and they are where Theorem G and charge pseudorandomness (ChargePseudorandomnessForSpecialLinearTI) are proved.

## Summaries of valid items

**Item 7 (zero padding).** Extending each mode by an unused coordinate lets the extra coordinate absorb the determinant: diag(g_i, det g_i^{−1}). Restricting to supports reverses it. So TI ≤ TI_SL over every field. OQ 1.9 asks for the converse. Ours and standard.

**Item 8 (determinant coset).** All transporters from T to T′ form one left coset g₀·Aut(T). Their determinant triples form the coset det(g₀)·Δ(T), and T ≅_SL T′ exactly when this coset contains (1,1,1). Δ(T) always contains Z = det K. Given one transporter, Δ(T) can be sampled with O(log q) search calls (SpecialLinearTensorIsomorphismReducesToSearch). The open problem is to extract the coset from decision answers alone.

**Item 9 (direct-sum carriers, corrected).** If all transporters of T⊕C respect the decomposition, determinant cosets multiply: D(T⊕C, T′⊕C) = D(T,T′)·Δ(C). A carrier with full Δ turns TI_SL into TI. A carrier with proper Δ(C) = H turns it into the relative problem TI^H. Neither removes the coset problem.

**Item 10 (orbit-sum padding, corrected).** For F(T) = ⊕_{d∈(F^×)³} D_d·T, a GL-transporter g of T to T′ gives the blockwise transporter (D_d g D_d^{−1})_d, whose determinant triple is det(g)^{(q−1)³} = 1. So F maps GL-isomorphic inputs to SL-isomorphic outputs and is useless as a reduction. Its determinant image need not be full.

**Item 11 (no equivariant reduction, corrected).** A correct many-one reduction cannot be GL-equivariant up to isomorphism when q ≥ 3. N3 gives the exact symmetry group it may have.

**Item 12 (orbit splitting).** Orbit–stabiliser for the normal subgroup S with abelian quotient: G·T splits into [(F^×)³ : Δ(T)] S-orbits.

**Item 13 (no fixed carrier).** T ≅_GL T′ ⇒ T⊕C ≅_GL T′⊕C. So T ↦ T⊕C fails on every GL-iso, non-SL-iso pair, which exists whenever q ≥ 3 and some Δ(T) is proper.

**Item 14 (search suffices, corrected).** Ours: TI_SL ≤_R SEARCH-TI on every input, with 1 + O(log q) queries in the input's own format. So polynomial search-to-decision for TI, on a G-closed class, gives TI_SL ≤ TI on that class.

**Item 15 (tautology).** A map that is SL-complete, GL-faithful and determinant-transparent is, by definition, a many-one reduction. Constraints on it: N3 and Theorem G.

**Item 16 (square-zero carrier, corrected).** Ours. Over F₃, compiling TI_SL to TI is equivalent to compiling determinant-one conjugacy of the square-zero operator spaces 𝒮(A) built from cube-zero local algebras with dim X even and dim Z odd. The proof rests on the unaudited cube-zero compiler.

## New results from crossing

| # | Statement | Status |
|---|---|---|
| N1 | Cubes, n ≥ 8, every q. (a) For every T, [(F^×)³ : Δ(T)] divides (q−1)γ², with equality iff Δ(T) = Z. (b) #S-orbits / #G-orbits on V = (q−1)γ² + θ with \|θ\| ≤ 252(q−1)q^{−n²+6n+3}. (c) At least a 1 − 252q^{−n²+6n+3} fraction of tensors have GL-orbits splitting into exactly (q−1)γ² SL-orbits, with D(T,T′) of size ((q−1)/γ)². | PROVED |
| N2 | Exact orbit identities in every format: #S-orbits = Σ over G-orbits O of [(F^×)³ : Δ(O)] = (1/\|S\|) Σ_{s∈S} \|Fix(s)\|. | PROVED (elementary) |
| N3 | Charge faithfulness. If Φ is any map, of any complexity, with T ≅_SL T′ ⟺ Φ(T) ≅_GL Φ(T′), then for every T the rule det(h)Δ(T) ↦ [Φ(hT)] is a bijection from (F^×)³/Δ(T) onto the GL-classes of Φ(G·T). The symmetry group {h : Φ(hT) ≅ Φ(T) ∀T} equals det^{−1}(⋂_T Δ(T)). This is S·K for n×n×n, n ≥ 8, and for 1×1×1. | PROVED |
| N4 | Orbit sums. (a) Δ(⊕_d D_d⟨n⟩) = {XYZ = ±1}, proper for q ≥ 4. (b) For every m ≡ 0 mod (q−1) and all h_j ∈ G, Φ(T) = ⊕_{j≤m} h_jT satisfies T ≅_GL T′ ⇒ Φ(T) ≅_SL Φ(T′). (c) Φ(T) ≅_SL Φ(T′) ⟺ Φ(T) ≅_GL Φ(T′) on all pairs. | (a), (b) PROVED; (c) CONDITIONAL on cancellation T^{⊕m} ≅ T′^{⊕m} ⇒ T ≅ T′ for 3-tensors |
| N5 | Proposition 16.1: under the literal readings, item 16 would put TI in P (pencil family) or P/poly (single-orbit family). | PROVED |

### N1 and N2: maximal splitting is generic

*Setting.* Cubes, n₁ = n₂ = n₃ = n. γ = gcd(n, q−1). N_G and N_S are the numbers of G-orbits and S-orbits on V. For g ∈ G, Fix(g) = {T : gT = T}.

**Lemma 1.** |K| = (q−1)², |K ∩ S| = γ², |Z| = ((q−1)/γ)², and [(F^×)³ : Z] = (q−1)γ².

*Proof.*
- K ≅ {(a,b,c) : abc = 1} ≅ (F^×)², because the action has kernel exactly K (a tensor product of scalars is scalar).
- (aI, bI, cI) ∈ S iff aⁿ = bⁿ = cⁿ = 1. This forces a, b ∈ μ_γ, which has γ elements in the cyclic group F^×, and then c = (ab)^{−1} ∈ μ_γ. So |K ∩ S| = γ².
- det|_K has kernel K ∩ S, so |Z| = (q−1)²/γ².
- The index of Z is (q−1)³/|Z| = (q−1)γ². ∎

**Theorem N1(a).** For every T ∈ V, the number of S-orbits in G·T equals [(F^×)³ : Δ(T)]. This number divides (q−1)γ², with equality iff Δ(T) = Z.

*Proof.*
- S is normal with G/S ≅ (F^×)³ abelian. The S-orbits in G·T are the S·Aut(T)-cosets in G, so their number is [G : S·Aut T] = [(F^×)³ : Δ(T)].
- K ⊆ Aut(T), so Z ⊆ Δ(T). Hence [(F^×)³ : Δ(T)] divides [(F^×)³ : Z] = (q−1)γ² (Lemma 1), with equality iff Δ(T) = Z. ∎

**Theorem N2 (orbit identities, any format).** N_S = Σ_{O ∈ V/G} [(F^×)³ : Δ(O)], and |H|·N_H = Σ_{h∈H} |Fix(h)| for H ∈ {G, S}.

*Proof.* The first identity sums N1(a) over G-orbits (Δ is constant on an orbit, because conjugation preserves determinants). The second is Burnside's lemma. ∎

**Lemma 2 (fixed-space count; the method of Lemma R of TensorStructureQueriesSeeOnlyDeterminants, with explicit constants).** For n ≥ 8,

  η_n := q^{−n³} Σ_{g ∈ G∖K} |Fix(g)| ≤ 252·q^{−n²+6n+3}.

*Proof.*
- For g_i ∈ GL_n, let r_i = min_{λ∈F̄} rank(g_i − λ), and let r = max_i r_i.
- *Codimension.* Identify V with Hom(F^{n²}, F^n). Then Fix(g) is the space of intertwiners between g₁ and (g₂⊗g₃)^{−T}. Its dimension is the sum, over pairs of Jordan blocks with equal eigenvalue, of the smaller size. That is at most Σ_λ dim ker(g₁−λ)·a_λ, where a_λ is the algebraic multiplicity of λ on the n²-dimensional side. Since dim ker(g₁−λ) ≤ n − r₁ and Σ_λ a_λ = n², we get codim Fix(g) ≥ r₁n². By symmetry of the modes, codim Fix(g) ≥ rn².
- *Case r = 0.* Every g_i is scalar, g = (aI, bI, cI), and g acts on V as the scalar abc. If g ∉ K then abc ≠ 1 and Fix(g) = {0}. These g contribute at most (q−1)³.
- *Case 1 ≤ r < n/2.*
  - If rank(g_i − λ) ≤ r and rank(g_i − μ) ≤ r with λ ≠ μ, then the two kernels are independent with total dimension ≥ 2(n−r) > n, which is impossible. So the minimising λ is unique. It is fixed by Frobenius, so λ ∈ F_q, and g_i = λI + M with rank M ≤ r.
  - The number of n×n matrices of rank exactly k is ∏_{i<k}(qⁿ−qⁱ)²/(q^k−qⁱ) ≤ q^{k(2n−k)}/∏_{j≥1}(1−2^{−j}) ≤ 3.47·q^{k(2n−k)}.
  - Consecutive terms grow by the factor q^{2n−2k−1} ≥ 4 for k < r < n/2, so the number of rank ≤ r matrices is at most (4/3)·3.47·q^{r(2n−r)} ≤ 5q^{r(2n−r)}.
  - Hence at most (5q·q^{r(2n−r)})³ ≤ 125q^{6nr+3} triples have max r_i ≤ r. Each fixes at most q^{n³−rn²} tensors.
  - The total over r ≥ 1 is at most 125q^{n³+3} Σ_{r≥1} q^{−r(n²−6n)} ≤ 250q^{n³−n²+6n+3}, since n² − 6n ≥ 16 for n ≥ 8.
- *Case r ≥ n/2.* There are at most |G| ≤ q^{3n²} triples, each fixing at most q^{n³−n³/2} tensors. Their contribution is at most q^{n³+3n²−n³/2} ≤ q^{n³−n²} for n ≥ 8.
- *Sum.* Dividing by q^{n³}: η_n ≤ 250q^{−n²+6n+3} + q^{−n²} + (q−1)³q^{−n³} ≤ 252q^{−n²+6n+3}. ∎

**Theorem N1(b).** For n ≥ 8 and every q, |N_S/N_G − (q−1)γ²| ≤ 252(q−1)·q^{−n²+6n+3}.

*Proof.*
- Every g ∈ K fixes all of V. By Burnside (N2):
  - |G|·N_G = q^{n³}((q−1)² + e_G), with e_G = η_n;
  - |S|·N_S = q^{n³}(γ² + e_S), with e_S = q^{−n³}Σ_{s∈S∖K}|Fix(s)|;
  - 0 ≤ e_S ≤ e_G ≤ η_n.
- Since |G|/|S| = (q−1)³, N_S/N_G = (q−1)³(γ² + e_S)/((q−1)² + e_G).
- Upper bound: N_S/N_G ≤ (q−1)(γ² + η_n).
- Lower bound: N_S/N_G ≥ (q−1)γ²/(1 + η_n/(q−1)²) ≥ (q−1)γ² − (q−1)η_n·γ²/(q−1)² ≥ (q−1)γ² − (q−1)η_n, using γ ≤ q−1.
- Apply Lemma 2. ∎

**Theorem N1(c).** At least a 1 − 252q^{−n²+6n+3} fraction of T ∈ V satisfy Aut(T) = K. For these T:
- Δ(T) = Z;
- G·T splits into exactly (q−1)γ² S-orbits;
- every D(T,T′) with T′ ∈ G·T is a coset of size ((q−1)/γ)²;
- that coset is a single point iff (q−1) | n.

*Proof.*
- If Aut(T) ≠ K, then T ∈ Fix(g) for some g ∉ K. The number of such T is at most Σ_{g∉K}|Fix g| = η_n·q^{n³}.
- The remaining claims follow from N1(a), Lemma 1 and item 8.
- Z is trivial iff aⁿ = 1 for all a ∈ F^×, that is, iff (q−1) | n. ∎

*Reading.* Random tensors are the tensors of maximal splitting, and on average over orbits nothing else matters. Item 35 is the special case (q−1) | n. The repository barrier theorems are proved on exactly these tensors, so they are the hard core of OQ 1.9, not an easy case.

### N3: charge faithfulness of any correct reduction

**Theorem N3.** Fix a format and q. Let Φ : V → V′ be any map into any tensor space with T ≅_SL T′ ⟺ Φ(T) ≅_GL Φ(T′) for all T, T′ ∈ V. Then:

1. For every T, the rule det(h)·Δ(T) ↦ [Φ(hT)]_GL (h ∈ G) is a well-defined bijection from (F^×)³/Δ(T) onto the set of GL-classes meeting Φ(G·T). So Φ(G·T) meets exactly [(F^×)³ : Δ(T)] GL-classes.
2. E(Φ) := {h ∈ G : Φ(hT) ≅_GL Φ(T) for all T} = det^{−1}(Δ_∩), where Δ_∩ = ⋂_{T∈V} Δ(T) ⊇ Z.
3. If some T has Δ(T) = Z, then E(Φ) = S·K. This holds for n×n×n with n ≥ 8 (N1(c)) and for 1×1×1.
4. Hence, for q ≥ 3 in such formats, no correct Φ satisfies Φ(hT) ≅ Φ(T) for any h with det h ∉ Z. In particular, no correct Φ is of the form T ↦ T⊕C, T ↦ ⊕_j h_jT, or any construction that is GL-invariant up to isomorphism. This gives items 11 and 13.

*Proof.*
1. For h, h′ ∈ G: Φ(hT) ≅ Φ(h′T) ⟺ hT ≅_SL h′T.
   - If s ∈ S and shT = h′T, then a := h′^{−1}sh ∈ Aut(T) and det a = det h / det h′. So det h·Δ(T) = det h′·Δ(T).
   - Conversely, if det h / det h′ = det a with a ∈ Aut(T), then s := h′ah^{−1} ∈ S and shT = h′aT = h′T.
   - So the rule is well defined and injective. It is onto the classes of Φ(G·T) by construction.
2. Take h ∈ E(Φ). For each T, Φ(hT) ≅ Φ(T) ⟺ det h ∈ Δ(T) by (1) with h′ = 1. So E(Φ) = {h : det h ∈ Δ(T) ∀T}.
3. Δ_∩ = Z when some Δ(T) = Z. Then det^{−1}(Z) = S·K: if det h = det k with k ∈ K, then hk^{−1} ∈ S.
   - For 1×1×1 tensors, Aut(λ) = K for λ ≠ 0, so Δ = Z.
4. For q ≥ 3, |Z| ≤ (q−1)² < (q−1)³, so G ≠ S·K, and any h ∉ S·K violates E(Φ). ∎

Theorem G of TensorStructureQueriesSeeOnlyDeterminants is a far stronger complexity statement about query algorithms. N3 is the exact algebraic invariant every correct many-one reduction must carry, whatever its complexity. On a rigid orbit it must produce (q−1)γ² pairwise non-isomorphic GL-classes.

### N4: orbit sums lose the determinant, but not because Δ is full

**N4(a).** Let M ≥ 2. The stabiliser of the unit tensor ⟨M⟩ = Σ_j e_j⊗e_j⊗e_j is {(D_aP_σ, D_bP_σ, D_cP_σ) : σ ∈ S_M, a_jb_jc_j = 1 for all j}.
- Reason: by Kruskal's theorem the rank-one decomposition of ⟨M⟩ is unique up to order and scaling (each factor matrix has k-rank M, and 3M ≥ 2M + 2). Kruskal's theorem holds over every field. The same description is edge M of SpecialLinearTensorIsomorphismReductionTree.
- Its determinant image is Δ(⟨M⟩) = {(X,Y,Z) : XYZ ∈ {±1}}:
  - det(D_aP_σ) = sgn(σ)∏a_j, and similarly for b and c, so XYZ = sgn(σ)³ = sgn σ;
  - conversely, XYZ = 1 is realised with σ = id, and XYZ = −1 with a transposition.
- With D_d = (d₁I, d₂I, d₃I) or (diag(d₁,1,…,1), …), F(⟨n⟩) = ⊕_d D_d⟨n⟩ is a diagonal tensor of size M = n(q−1)³ with nonzero diagonal entries. So it equals (Λ, I, I)·⟨M⟩ for an invertible diagonal Λ. Conjugating stabilisers preserves determinants, so Δ(F(⟨n⟩)) = {XYZ = ±1}.
- This has index (q−1)/2 for odd q and q−1 for even q. It is proper for q ≥ 4. Item 10's claim Δ(F(T)) = (F^×)³ is therefore false.

**N4(b).** Let m be divisible by q−1, h₁, …, h_m ∈ G, and Φ(T) = ⊕_j h_jT. If gT = T′, then g̃ := ⊕_j h_jgh_j^{−1} maps Φ(T) to Φ(T′), with det g̃ = (det g)^m = (1,1,1). For item 10's F, m = (q−1)³. ∎

**N4(c)** (CONDITIONAL on cancellation). Suppose Φ(T) ≅_GL Φ(T′) implies T ≅_GL T′. This follows from Krull–Schmidt cancellation for direct sums of 3-tensors, which we cite and have not re-proved; it is used, for instance, in the Futorny–Grochow–Sergeichuk tensor-to-quiver functor. Then (b) gives Φ(T) ≅_SL Φ(T′) ⟺ Φ(T) ≅_GL Φ(T′) on every pair. That is item 10's conclusion. The only unconditional part needed for "useless as a reduction" is (b), together with N3.

### N5

Proposition 16.1 above, with its proof.

## What is new relative to the sources

- N1: the explicit-constant maximal-splitting theorem and the orbit-average law N_S/N_G → (q−1)γ². Repository notes had |Q| = (q−1)γ² for rigid tensors and Lemma R, but not the orbit count or the divisibility statement.
- N2: elementary bookkeeping, recorded for the orbit-count form.
- N3: the exact equivariance group S·K of every correct reduction, and the bijection with (F^×)³/Δ(T). It turns items 11 and 13 into one statement.
- N4: the counterexample Δ(F(⟨n⟩)) = {XYZ = ±1} to item 10, and the correct mechanism (multiplicity divisible by q−1).
- N5: the literal readings of item 16 would give TI ∈ P or P/poly. This identifies item 16 as a garbled copy of the square-zero carrier theorem.

## Enumeration-only data

- Program `unitdelta.cpp` (C++, g++ -O2) enumerates GL₂(F_p)³ and computes the stabiliser of ⟨2⟩:
  - p = 3: |Aut⟨2⟩| = 32 and |Δ| = 8 = |(F₃^×)³| (full, as N4(a) predicts for q = 3);
  - p = 5: |Aut⟨2⟩| = 512 = 16²·2 and |Δ| = 32, index 2 in (F₅^×)³, with every element satisfying XYZ = ±1.
  - Both agree with N4(a).
- No other computation was used.

## Open questions

1. Cancellation for 3-tensors under GL³ (T^{⊕m} ≅ T′^{⊕m} ⇒ T ≅ T′), with a self-contained proof. It is needed only for N4(c).
2. N1 for 3 ≤ n ≤ 7, where Lemma 2's counting does not apply. Is the orbit average still (q−1)γ² asymptotically in q?
3. The relative problems TI^H for subgroups Z ⊆ H ⊆ (F^×)³ (item 9). Is TI^H ≤ TI^{H′} whenever H ⊇ H′? Which H are realisable as Δ(C) by a carrier C whose direct sums keep the decomposition preserved?
4. OQ 1.9 itself, in the form of the repository's splitting theorem: GEO ≤ TI and KUM ≤ TI. Nothing in items 7–16 or 35 shrinks either leaf. Item 16, corrected, gives an equivalent form over F₃ that is no smaller.
