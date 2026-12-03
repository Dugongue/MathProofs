# The isomorphism-group phase diagram

**Summary.** We treat tensor isomorphism under a group G as one point in a parameter space, with coordinates for the acting group, the field, the format and any promise. We then ask which laws of complexity phase diagrams hold there.

What the diagram looks like:
- **Ceiling.** Every point lies between P and NP ∩ SZK.
- **Subgroup inclusion.** It is a dial, not a restriction order: it has hard islands.
- **Finite index.** Moves of bounded index are anti-monotone.
- **Classical groups over a finite field.** They organise into finite "charge sheets". Each sheet has exactly one open corner: SL_n, the spinor kernel Ω_n, or SU_n. The corner's position decides the whole sheet, and the symplectic sheet has no corner.

The order parameters:
- **Marker arity of the spinor kernel.** It grows with the field size: it is at least m(q−1)/2, and computes to exactly 6 for Ω_4^+(F_3) and 12 for Ω_4^+(F_5). By contrast, the determinant charge of SL_n costs arity n at every q ≥ 3.
- **Levi sections.** Within parabolic, wreath-product and classical families, assuming a weak exponential-time hypothesis for tensor isomorphism, a family is TI-hard exactly when it has a GL_{n^{Ω(1)}}-Levi section. The hard phase is principal ("a Levi section is the polymorphism of hardness"). Marker arity is only a one-sided parameter for the "at most TI" cut.

Boundaries and junctions:
- Under the same hypothesis, every boundary is a band containing infinitely many natural intermediate degrees.
- A wreath family realises a natural P / GI / TI triple junction, smeared into such a band.

**Status:** Written proofs. Results 4, 5 and 11 were checked independently; see the audit notes at the end.

Conventions:
- X_G is isomorphism of 3-tensors under G acting independently on each mode (action (i) of Chen–Grochow–Qiao–Tang–Zhang), over F_q with q fixed unless said otherwise. TI = X_GL.
- λ(G), the Levi rank, is the largest m such that G has a GL_m-Levi section. That means a decomposition U' ⊕ U'' such that every g ∈ GL(U') extends to some P ∈ G preserving both summands, with P|_{U'} = g.
- ar_T is tensor marker arity and ar_⊕ is direct-sum marker arity, as in the marker-arity note of this collection.
- Literature recalled without re-checking is marked [recall].

## Dependencies

- **Theorem S (Levi hardness).** λ(G_n) ≥ n^ε implies TI ≤ X_G, for all five classical actions and over every field. See [LeviHardnessStandalone.lean](../LeviHardnessStandalone.lean).
- **Bounded-arity marker compilation.** If G is the stabiliser of tensors of arity ≤ r, then X_G ≤ TI with size poly(n^r). See [LinearStructureUniversality](../LinearStructureUniversality) and the marker-arity note.
- **Block-triangular algorithm.** Subgroups of block-upper-triangular groups whose diagonal block images have order ≤ s are decided in poly(L, s, p). See [SLMidpointAlgorithms](../SLMidpointAlgorithms), parabolic part.
- **Classical TI-completeness.** TI_O ≡ TI over non-formally-real fields ([OrthogonalTIStandalone.lean](../OrthogonalTIStandalone.lean)); TI_U(F_{q²}) ≡ TI ([ClassicalTensorOpenQuestions](../ClassicalTensorOpenQuestions)); TI_Sp ≡ TI ([TIEqTISp.lean](../TIEqTISp.lean)).
- **Determinant characters reduce to SL.** Every determinant-character-constrained problem reduces many-one to SL-TI. See [SLCharacterNormalization](../SLCharacterNormalization).
- **Fixed-characteristic field independence.** See [FixedCharacteristicTensorIsomorphism](../FixedCharacteristicTensorIsomorphism).
- **Phase-diagram laws.** L1 (convexity), L2 (Lipschitz boundaries), Theorem A (wqo gives a finite basis) and the padding criterion. See [ComplexityPhaseDiagrams](../ComplexityPhaseDiagrams).

## Results

### 1. Ceiling (PROVED, 85%; general form of a known pattern)

**Statement.** For G_n ≤ GL_n(F_q) given by generators, under any of the five actions, X_G ∈ NP ∩ SZK. Hence no X_G is NP-complete unless PH = Σ₂.

**Proof.**
- **NP.** A witness is a straight-line program of length ≤ (1 + log|G|)² (Babai–Szemerédi [recall]).
- **SZK.** Babai's random generation [recall] gives ε-uniform group elements. The orbit distributions of A and B are then 2ε-close if A ∼ B, and (1 − 2ε)-far otherwise. So non-isomorphism is an instance of Statistical Difference (Sahai–Vadhan [recall]), and SZK is closed under complement.
- **Collapse.** An NP-complete problem in coAM collapses PH to Σ₂ (Boppana–Håstad–Zachos [recall]). ∎

### 2. Subgroup inclusion is a dial (PROVED, 95%)

**Statement.** In format n×n×1:
- X_{{1}} is in P;
- X_{S_n} is GI-complete;
- X_{GL_n} is in P, since rank is a complete invariant.

So {1} ⊂ S_n ⊂ GL_n carries a hard island, and convexity fails along inclusion.

**Proof.** For permutation groups the problem is bipartite graph isomorphism with fixed sides. ∎

### 3. Finite index is anti-monotone (PROVED, 95%)

**Statement.** If H ≤ G has index k with a computable transversal, then X_G ≤_dtt X_H with k³ queries.

**Proof.** A ∼_G B holds if and only if cA ∼_H B for some transversal triple c. ∎

The diagram therefore has a monotone *symmetry* axis (Levi sections) and an anti-monotone *charge* axis (finite-index kernels).

### 4. Classical charge sheets have one corner each (PROVED, 85%)

**Setting.** Over F_q (q odd for the orthogonal case), let G₀ ∈ {GL_n, O_n, U_n(F_{q²}), Sp_n} and D = [G₀, G₀]. D is SL_n, Ω_n, SU_n or Sp_n respectively. The sheet of G₀ is the finite lattice of groups between D and G₀.

**Statement.**
- (a) Every group in the sheet is TI-hard.
- (b) Every group in the sheet reduces to X_D by dtt reductions with ≤ (q+1)³ queries. For GL the reduction is many-one, by the determinant-character result.
- (c) X_{G₀} ≡ TI.
- (d) Hence the sheet collapses to TI if and only if X_D ≤ TI.

Within these four sheets (one group used on all three modes), the open points over F_q are therefore generated by three corners: SL_n, Ω_n and SU_n. Sp is perfect, so its sheet is a point. Similitude groups, scalar extensions and per-mode mixtures are not covered.

SL_n, SO_n and SU_n were already listed as open in the [marker-arity note](../Top100InformalProofs/54/marker-arity.md). The new corner is Ω_n.

**Proof of (a).** D contains a large Levi section:
- **SL_n.** Use g ↦ diag(g, det g^{-1}).
- **Ω^+_{2m}.** Take a hyperbolic basis e_i, f_i and map g ∈ GL_{m−1} to g on ⟨e_1..e_{m−1}⟩, g^{-T} on ⟨f_1..f_{m−1}⟩, and diag(det g, det g^{-1}) on ⟨e_m, f_m⟩.
  - This lies in SO.
  - Its spinor norm is (det g)², a square. Spinor norm is trivial on SL_{m−1}, which is generated by transvections of odd order p, and equals ∏t_i on the torus.
  - So it lies in Ω.
- **SU_n.** Use g ⊕ (det g)^{-1} on an isotropic subspace W, acting as (h, h̄^{-T}) on W ⊕ W'. Its determinant is (det h)^{1−q} = 1.

Each section has size about n/2, so Theorem S applies.

**Proof of (b) and (d).** Part (b) follows from result 3. Part (d) follows from (a), (b) and (c). ∎

### 5. The spinor kernel carries an arithmetic charge (bound PROVED, 85%; exact values computed)

**Statement.**
- (a) For q odd, ar_T(Ω^+_{2m}(F_q)) ≥ m(q−1)/2.
- (b) ar_T(Ω_4^+(F_3)) = 6, ar_T(Ω_4^+(F_5)) = 12 and ar_T(Ω_4^+(F_7)) > 14.
- (c) Over an algebraically closed field Ω is dense in SO, so no tensor cuts it out.

By contrast, ar_T(SL_n(F_q)) = n for every q ≥ 3 (for q = 2, SL_n = GL_n). The bound in (a) concerns tensor markers; it does not cover subspace markers.

**Proof of (a).**
- Let T be the split torus, of order prime to p. Then SO = Ω·T, because the spinor norm of t is ∏t_i modulo squares.
- An Ω-invariant tensor splits into T-isotypic parts that are invariant under the index-2 subgroup T ∩ Ω. Each part has weight class either 0 or ((q−1)/2)·𝟙 modulo q−1.
- A weight vector of the second kind has every |w_i| ≥ (q−1)/2. A weight vector in V^{⊗r} has |w|₁ ≤ r.
- So for r < m(q−1)/2 the tensor is T-invariant, hence SO-invariant. ∎

**Method for (b).**
- **Model.** Ω_4^+(q) is the image of SL_2 × SL_2 on F²⊗F². SO_4^+ = Ω·⟨t⟩ with t = diag(c,1) ⊗ diag(c^{-1},1), where c is a nonsquare.
- **Reduction to SL_2.** Fix_Ω(V^{⊗r}) = W_r ⊗ W_r, where W_r is the space of SL_2(F_q)-invariants in (F²)^{⊗r}. The element D = diag(c,1) acts on W_r with weights c^k, and k ≡ r/2 or r/2 + (q−1)/2 because D² acts as c^r. The element t acts on W^{(k1)} ⊗ W^{(k2)} as c^{k1−k2}.
- **Criterion.** Ω and SO separate in arity r exactly when the twisted weight class appears in W_r.
- **Computation.** A short C++ program computes the kernel of (u − 1, w − 1) on each weight block, where u and w generate SL_2(F_q). It was cross-checked against brute force over all of SL_2(F_q): for q = 3 both give dimensions 1, 2, 6 and 22 at r = 2, 4, 6 and 8.
- **Results.** The first separation is at r = 6 for q = 3 (fixed-space dimension 36 versus 26) and at r = 12 for q = 5 (17689 versus 17425). For q = 7 there is none up to r = 14.
- **From separation to arity.** The quadratic form (arity 2) and ε (arity 4) are invariants. So the stabiliser of the invariants up to the separating arity lies in SO, contains Ω and is not SO, hence equals Ω.

**Conjecture.** ar_T(Ω_4^+(F_q)) = 3(q−1).

### 6. Scalar absorption on the determinant dial (PROVED, 95%)

**Statement.** On n×n×n tensors, X_G depends only on D(G³)·N ≤ (F_q^*)³, where N = {(a^n, b^n, c^n) : abc = 1}. If gcd(n, q−1) = 1, only the product of the three determinants matters. In particular X_{SL×SL×GL} = TI.

**Proof.** Scalar triples with abc = 1 act trivially. When gcd(n, q−1) = 1, x ↦ x^n is a bijection of F_q^*, so N = {xyz = 1}. ∎

### 7. Format dichotomy (PROVED, 90%; likely folklore)

**Statement.** TI on format (s, n₁, n₂) with s the smallest mode:
- is in P if q^{s²} ≤ poly(n);
- is TI-complete if s ≥ n^ε;
- lies between TI_s and q^{s²}·poly otherwise.

**Proof.**
- **Upper bound.** Enumerate GL_s(F_q). The remainder is module isomorphism for the s-Kronecker quiver, which is in polynomial time over finite fields (Brooksbank–Luks; Chistov–Ivanyos–Karpinski [recall]).
- **Lower bound.** Zero-pad. ∎

This dichotomy is essentially in Grochow–Qiao, arXiv 1907.00309, §3.1.

### 8. Wreath products: frames give GI (PROVED, 90%)

**Setting.** W(b,k) = GL_b(F_q) ≀ S_k is the stabiliser of an unordered decomposition into k blocks of dimension b.

**Statement.**
- (a) Every subgroup H ≤ W(b,k) given by generators reduces to string isomorphism on 3k·|GL_b(F_q)| frames. So X_H runs in quasipolynomial time in n·q^{b²} (Babai [recall]).
- (b) X_W is GI-complete for b ≤ c√(log_q n).
- (c) X_W is TI-complete for b ≥ n^ε.

**Proof.**
- **(a)** Encode a tensor as the string of its block coordinates in all frame triples. Then x_{gT}(gf) = x_T(f).
- **(b), upper bound.** The frame structure has automorphism group exactly W³. Its ingredients are the same-block relation, the labels f^{-1}f' ∈ GL_b and the mode colours. A label-preserving map on one block satisfies π(f') = π(f₀)f₀^{-1}f'.
- **(b), lower bound.** Take a graph on k vertices, padded so that 2|E| ≠ k. Let u_i be the first basis vector of block i and set T = Σ_E u_i⊗u_j⊗u_1 + Σ_i u_i⊗u_i⊗u_2.
  - The slice space span{A_E, I} is moved by (σ₁, σ₂) on block-support patterns.
  - The nonzero members have patterns of sizes 2|E|, k and 2|E| + k. So the diagonal pattern goes to itself, which forces σ₁ = σ₂, and σ is then a graph isomorphism.
- **(c)** Theorem S gives hardness, using the section g ⊕ id on one block. For the upper bound, the span of the block idempotents is an arity-2 marker. ∎

### 9. Sandwich lemma: infinitely many natural degrees (PROVED assuming weak TI-ETH, 85%)

**Assumption.** For some δ > 0, TI on m×m×m tensors is not in time 2^{m^δ}.

**Lemma.** Suppose a family X_s satisfies TI_{s(n)} ≤ X_s and X_s ∈ TIME(2^{O(s² + log n)^C}). Put X_k = X_s with s = (log n)^k. Then:
- X_k ∉ P for k > 1/δ;
- no X_k is TI-complete;
- X_{k'} ≰ X_k whenever k'δ > 2Ck.

**Proof.** Embed TI_m with m = (log N)^{k'} and compare running times: poly(N) = 2^{O(m^{1/k})} for the first bullet, quasi-polynomial for the second, and 2^{O(m^{2Ck/k'})} for the third. ∎

**Instances.** Format ((log n)^k, n, n); parabolic groups with largest Levi block (log n)^k; wreath products with b = (log n)^k.

**Consequence.** Every boundary in the group diagram is a band of growth classes containing infinitely many natural intermediate degrees. The Lipschitz-hypersurface law holds only after each band is coarsened to a point.

### 10. A natural P / GI / TI triple junction (PROVED assuming GI ∉ P and TI ≰ GI, 85%)

**Family.** G(b, r) = (GL_b ≀ S_r) × GL_b^{k−r}.

**Statement.** The family is:
- TI-complete for b ≥ n^ε;
- GI-complete for b ≤ c√(log_q n) and r ≥ n^ε;
- in P for b ≤ c√(log_q n) and r ≤ log n / log log n.

**Proof.** Results 8(b) and 8(c) give the first two cases. For the P case, enumerate the (r!)³ block permutations and apply the block-triangular algorithm with s = q^{b²}. ∎

The three phases meet only through the band where both b and r are n^{o(1)}. This refines the empirical observation that worst-case diagrams have no clean triple points: here the junction exists, and it is filled with intermediate degrees.

### 11. Two order parameters and the single-formula analogue (kills PROVED; characterisation PROVED assuming weak TI-ETH, 80%)

**The two cuts.**
- **Floor (TI-hard).** λ ≥ n^ε is sufficient, by Theorem S.
- **Ceiling (≤ TI).** Bounded ar_T is sufficient, by marker compilation.

**Neither parameter decides the phase.**
- ar_⊕ = 1 occurs at P (Borel), TI-complete (O, Sp) and GI-type points.
- λ ≈ n/2 occurs at the TI-complete points (GL, O, U, Sp) and at the open corners (SL, Ω, SU).
- ar_T = ∞ for Borel groups, although they are in P.

**Characterisation.** On the class 𝒞 consisting of parabolic families, wreath-interpolation families and classical sheets, assume weak TI-ETH and regular growth. Then X_G is TI-hard if and only if λ(G) ≥ n^{Ω(1)}.

**Proof of the hard direction (⇒).**
- **Parabolics.** λ(P_F) equals the largest block. Let H stabilise U' ⊕ U'' and map onto GL(U') = GL_m(q). The unipotent radical maps to a normal p-subgroup of GL_m(q), hence trivially. So PSL_m(q) is a composition factor of a subgroup of ∏GL_{b_i}(q), hence a section of a single GL_{b_i}(q). Comparing p-parts, q^{m(m−1)/2} ≤ q^{b_i(b_i−1)/2}, so m ≤ max b_i. Small λ then means time 2^{n^{o(1)}}. This step relies on the parabolic algorithm in [SLMidpointAlgorithms](../SLMidpointAlgorithms), which has not been independently audited.
- **Wreath families.** λ ≤ max(b, O(log_q n)). A composition factor PSL_m(q) either lies in the base, which gives m ≤ b as above, or is a section of S_r. Minimal faithful permutation degree does not increase on passing to a quotient without abelian normal subgroups (Kovács–Praeger [recall]). With μ(PSL_m(q)) = (q^m − 1)/(q − 1) (Cooperstein [recall]), this gives m = O(log_q r). The same running-time argument applies. ∎

**Reading.** In finite CSP, easiness is the cone above one symmetry (a Siggers polymorphism). Here the polarity is reversed: hardness is the cone above one symmetry, a GL_{n^ε}-Levi section. The hard phase on 𝒞 therefore has a basis of size one without any well-quasi-order.

### 12. Phase-law audit

**Honest coordinates.**
- Format, by zero padding.
- Levi block size, by Levi transfer. Let L⁺_G(U) = {P|_U : P ∈ G, PU = U}; then X_{L⁺_G(U)} on U-concise tensors reduces to X_G by the identity embedding.
- The field within one characteristic, which is a flow.

**Other axes.**
- **Dials:** subgroup inclusion and the characteristic.
- **Anti-monotone:** finite index.

**The laws.**
- **L1** holds on honest coordinates and fails on inclusion.
- **L2** holds in exponent coordinates after coarsening the bands.
- **Theorem A** is trivial on the finite charge lattices. It fails on growth classes, which have infinite antichains under eventual domination; oscillating growth gives incomparable degrees assuming weak TI-ETH (sketch, 60%). Its role is taken by the principal hard phase of result 11.
- **Padding criterion.** For formats the padding cone is the orthant. This is meaningful only in exponent coordinates.

## Where TI_SL sits

**Placement.**
- TI ≤ TI_SL ∈ NP ∩ SZK.
- TI_SL is the top of the GL charge sheet, and its position decides that sheet.
- When gcd(n, q−1) = 1, only the product charge remains.
- Over F_2 the corner disappears.

**No known arrow type can place it below TI.**
- Levi transfer: assuming the Levi-image barrier (padding transfers exactly the Levi image, and SL_n is not the Levi image of any bounded-arity group), not proved here.
- Finite index: points the other way. SL_n(F_q) also has no proper subgroup of polynomial index (Landazuri–Seitz [recall]).
- Marker compilation: needs arity ≥ ⌈n/2⌉.

So cone propagation leaves TI_SL undetermined. A new kind of reduction is needed.

## No-gos

- Marker arity is not the order parameter of hardness.
- Levi rank does not see the ceiling.
- Subgroup inclusion is not monotone.
- Theorem A does not apply directly to growth-indexed families.
- No point of the diagram is NP-complete unless PH collapses.

## Open questions

1. Is TI_Ω ≤ TI over F_q? How do the three corners SL, Ω and SU relate?
2. Is ar_T(Ω_4^+(F_q)) = 3(q−1)? Is ar_T(Ω^+_{2m}(F_q)) = Θ(mq)?
3. **A test of the Levi-rank dichotomy.** Consider the Weil restriction of SL_2 from F_{q^m} to F_q acting on F_q^{2m}. Its Levi rank is at most 2, but its order is exponential. Is it TI-hard?
4. Does inclusion produce a hard island in the cubic format? A candidate is a subgroup of the monomial group whose problem is string-isomorphism-hard.
5. Is there a critical endpoint for the continuous exponent log log(time) / log log n in a two-knob group family?

## Audit notes

- An independent check recomputed the exact arities in result 5 by two separate methods. The first uses the SL_2 × SL_2 model. The second works directly on F_q^4, with Ω built as the commutator subgroup of the group generated by reflections. Both give 6 for q = 3 and 12 for q = 5, and find no separation for q = 7 up to arity 14.
- The same check corrected three points. It replaced a perfectness argument in result 4 that fails for SL_2(F_3). It added q ≥ 3 to the SL arity statement. And it rewrote the upper bounds on Levi rank in result 11 so that they treat Levi sections as quotients of subgroups, not as subgroups.
