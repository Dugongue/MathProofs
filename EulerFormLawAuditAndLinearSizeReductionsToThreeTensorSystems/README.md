# The Euler-form phase law, audited; and a linear-size reduction from d-tensors to systems of 3-tensors

**Status line.** Informal, for review.

## Summary

We audit, line by line, the package [EulerFormPhaseLawSignAndZeroSet](../EulerFormPhaseLawSignAndZeroSet/) and the synthesis [PhaseChartsAndWorkingTensorsOneObjectOrTwo](../PhaseChartsAndWorkingTensorsOneObjectOrTwo/), checking the main recalled citations against the primary sources. Most items hold. Four need correction. (1) The order-reduction bound Ω(N^{d/3}) (Theorem 5) is correct, but it is already in Grochow–Qiao (arXiv 1907.00309, Remark 9.1). It bounds side lengths: counted in entries it says only that the output has at least about n^d entries, as many as the input has moduli, so it excludes compressing reductions and nothing else. The package's open question about its tightness is Grochow–Qiao's Open Question 10.8. (2) The reflection law (Theorem 2) is correct and is a direct instance of Sato–Kimura castling for an arbitrary representation, so its claimed generality is not new. (3) The trichotomy (Theorem 3) is stated for shapes with arbitrary variances, but the cited classification theorems cover only shapes whose order-2 part is switching-equivalent to a quiver. An odd-twisted cycle has q(δ) = 0 yet finitely many orbits at δ. We give the repaired scope. (4) The synthesis drops several hypotheses (effective abc, smoothness of the cubic, two cited inputs). **New result (Theorem A).** For every d ≥ 4 and every field there is a linear projection, which reflects and preserves isomorphism, from n×⋯×n d-tensors to representations of a fixed shape all of whose tensors have order 3, or equivalently to block-equivalence of partitioned 3-way arrays with O(d) blocks per leg. It has n^d + O(n^{2⌈d/3⌉}) entries and spaces of dimension O(n^{⌈d/3⌉}). So for d ≥ 5 the parameter-count lower bound n^d − dn² is attained with leading constant 1, and the side bound N^{d/3} is attained when 3 | d. This answers the systems form of Grochow–Qiao's Open Question 10.8. Their single-tensor form is reduced to one linear-size partition-removal lemma, which remains open.

---

## 1. Accuracy audit

### 1.1 EulerFormPhaseLawSignAndZeroSet

| Item | Verdict | Correction / note |
|---|---|---|
| Prop. 1 (q_H = dim aut − dim Def) | CORRECT | Rank–nullity. Elementary. For prehomogeneous spaces it is the classical dim G − dim V count, and for quivers it is Ringel's identity. |
| Cor. 1.1 (mod ≥ κ − q_H) | CORRECT | Holds in every characteristic if group stabilisers are used in place of Lie algebras (the kernel torus lies in every stabiliser). |
| Prop. 1.2 (Euler form is not a 2-tensor) | CORRECT | Elementary. |
| Thm 2 (reflection–castling law) | CORRECT; ALREADY KNOWN | The orbit bijection is Sato–Kimura castling (1977) applied to G′ acting on W = ⊕_{e∋v} X_e. Castling is defined for every rational representation, and the extra summand R′, on which GL(U_v) acts trivially, changes nothing. The sentence "we did not find it stated in this generality" should go. |
| Thm 3 (trichotomy) | CORRECT WITH GAP | The cited theorems (Gabriel, Donovan–Freislich, Nazarova, Drozd) are about quivers. The definition of a shape allows a 2-element hyperedge with equal variances (a bilinear form). A cycle with an odd number of such edges ("unbalanced") is not switching-equivalent to a quiver, and no cited result covers it (Proposition B below). **Repaired statement:** Theorem 3 holds verbatim for shapes whose order-2 part is balanced. In general (F) holds verbatim, since Dynkin graphs are trees, and so does the order-≥3 part of (W). The cases "unbalanced, λ_max = 2" and "unbalanced, λ_max > 2, no wild balanced subshape" rest on Sergeichuk's reduction of systems of forms and linear maps to quivers with involution. That reduction is recalled here, not checked. |
| Thm 3, wildness for order ≥ 3 | CORRECT | Belitskii–Sergeichuk, arXiv 0709.2488, Thm 4.2 (m×n×3 arrays contain matrix pairs) checked in the source. Variances do not matter on the subclass Z. |
| Cor. 3.1 (Turner) | CORRECT | Unbalanced cycles can occur in tensor diagrams; Turner's theorem (arXiv 1705.03448) covers them. |
| Thm 4 (moduli growth) | CORRECT | Upper and lower bounds checked. For an unbalanced extended-Dynkin cycle the (T) lower-bound family must be taken at 2δ, not δ (Proposition B), so c = 2|δ|. |
| Cor. 4.1 (format m×a×b) | CORRECT; one remark OVERSTATED | Exponents 0, 1, 2 are correct. "Isomorphism in m×a×b over 𝔽_q is in P for fixed m" holds only for fixed q (or q given in unary). Enumerating GL_m(𝔽_q) costs q^{m²}, which is exponential in log q. |
| Thm 5 (Ω(N^{d/3})) | CORRECT; ALREADY KNOWN; OVERSTATED as a "blow-up" | The fibre-dimension proof is right, and it makes rigorous over algebraically closed fields the dimension count of Grochow–Qiao, arXiv 1907.00309, Remark 9.1. That remark is heuristic over infinite fields and rigorous over finite fields by orbit counting (Fortnow–Grochow). The bound concerns **side lengths**. In **entries** it says dim Rep′ ≥ n^d − dn² + d − 1, which is about the size of the input, so no blow-up is forced: it excludes only compressing reductions. The package's open question 3 is Grochow–Qiao Open Question 10.8. Its systems form is answered by Theorem A below. |
| Thm 5, second bullet (3-tensors → quivers) | CORRECT | Matrix pairs are a quiver with loops, which §0 excludes. The argument does not use the exclusion. |
| Thm 6 (harmonic vector) | CORRECT | (i)–(iv) re-derived. Elementary; the trichotomy in (iv) is classical. |
| §6 bridge (Lenzing) | CORRECT | arXiv 1612.02960, (2.2)–(2.3) checked: 2⟨⟨𝒪,𝒪⟩⟩ is the orbifold Euler characteristic. |
| Thm 7, row R2 | CORRECT | Gregory, arXiv 1603.03284, Cor. 9.3 checked: wild ⇒ strictly wild [Lenzing–Meltzer 5.7] ⇒ undecidable [Prest 1996]; domestic ⇒ tame concealed [Lenzing–de la Peña 7.1] ⇒ decidable [Prest 1988, 17.17]; tubular decidable. |
| Prop. 7.1 (group algebra) | CORRECT; table entry slightly OVERSTATED | For χ ≤ 0 the proof gives quadratic modality growth and containment of matrix pairs up to a finite-to-one ambiguity (Ind from a normal finite-index subgroup). That is "not tame", not strict wildness. For Γ = ℤ² strict wildness holds (Gelfand–Ponomarev). |
| Thm 8(a) (abc ⇒ hyperbolic generalised Fermat decidable) | CORRECT; known in substance | gcd bound g ≤ \|ABC\| and the height inequality re-derived. This is the standard abc ⇒ Fermat–Catalan argument (Darmon–Granville 1995), made effective. |
| Thm 8(b) (curves) | CORRECT; hypothesis can be weakened | The announced effective abc input is over ℚ. For a curve over ℚ that is enough: Belyi's construction keeps the field of definition, so the Belyi map can be taken over ℚ, and Elkies's argument then applies abc only to rational values. "Effective abc over number fields" is more than is needed. |
| Thm 8(c) | CORRECT | The χ = 0 signatures reduce to genus one. |
| §9 F1 (2×4×4 etc.) | CORRECT | All three counterexamples checked. The Kronecker example is a counterexample to "modality is a function of q", not to a sign law. The other two refute the pointwise sign law. |
| §9 F3–F6 | CORRECT | Integral points: Siegel finiteness is a sign law. The decidability levels at χ° = −2 differ ((0,4) decidable by Baker; (2,0) open). |
| Conj. B inputs (r = 2 decidable, r ≥ 12 undecidable) | consistent with the repository record | Not re-derived. See Remark D for what the wall law can and cannot predict here. |

### 1.2 PhaseChartsAndWorkingTensorsOneObjectOrTwo (synthesis): does each row match?

| Row / sentence | Verdict | Correction |
|---|---|---|
| Verdict-table rows 1–4, 6–8 | MATCH | Same statements and statuses as the four packages. |
| Row 5 ("rational tensor rank undecidable over Q, decidable over C, identical spectral data") | MATCH, qualifier dropped | The exponent package marks this PROVED MODULO Shitov, Bhargava–Burungale **and field invariance of asymptotic restriction**. The synthesis should say so. |
| Law 1 | MATCH | — |
| Law 2 ("asymptotic rank sees only finite or cofinite sets") | MATCH, qualifier dropped | Modulo Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam (arXiv 2411.15789), as in the source package. |
| Law 3: "arithmetic decidability is open exactly on the wall χ = 0" | OVERSTATED | Correct form: *under effective abc (an announced input, over ℚ), every cell of the generalised-Fermat and curve charts off χ = 0 is decidable.* "Exactly" would also need undecidability or openness to be proved on χ = 0, and it is not. |
| Law 3: "finite / tame / wild separated by the sign" | MATCH, inherits the Theorem 3 scope gap | Add "balanced" (see 1.1). |
| Law 3 by-product Ω(N^{d/3}) | OVERSTATED | This is a side-length bound already due to Grochow–Qiao (Remark 9.1). In entries it is linear, and for systems it is attained (Theorem A). |
| Law 4 | MATCH | — |
| "Cells settled": the 3×3×3 rank-4 cell | OVERSTATED | The 2-torsion conclusion needs a **smooth** determinantal cubic (source Thm 6.3). The K-point conclusion needs nothing. |
| "Cells settled": Shannon capacity closed form | MATCH, qualifier dropped | Modulo the cited min-over-arc formula. |
| Open questions, Inputs | MATCH | Grochow–Qiao (arXiv 1907.00309) should be added to the inputs. |

### 1.3 A published summary of these results: ratings

| Claim | Rating | Correct version |
|---|---|---|
| 1. order law; one ∃ "is the exact threshold where computability breaks down" | OVERSTATED | The ∃-block statement is accurate. Undecidability happens only over ℚ, number fields and ℤ. Over algebraically closed, real closed and finite fields 3-tensor rank charts stay decidable. |
| 2. "all undecidability and rank gaps live on the escape locus; away from infinity rank is as clean as matrix rank" | OVERSTATED | Off the escape locus rank is decidable over number fields by a finite-fibre elimination, which is neither field-independent nor polynomial-time like matrix rank. |
| 3. "phase transitions in complexity = faces of the spectral body, with Euler forms dictating where the boundaries sit" | WRONG (conflation) | The face law covers amortized exponent charts only, and the packages prove that discrete complexity charts are *not* functions of spectral data. The Euler-form law covers representation type and module-theory decidability over orbifold families. No package links the two. The Gibbs–Legendre formula is an accurate thermodynamic formalism for asymptotic rank (extending Strassen 1988), but it does not determine ω. |
| 4. "geometry cannot see arithmetic" | ACCURATE in substance | Modulo the field-invariance input; "completely overrides" is rhetoric. |
| 5. "continuous group orbits are not computational phases" | OVERSTATED | GL₂-orbits are not phases. Orbit closures of the reduction-compatible group O_q do determine phases (the quotient factorisation theorem). |
| 6. "pinning the first undecidable rank at 4" | OVERSTATED | Only r* ≥ 4 is proved; whether rank ≤ 4 is decidable over ℚ is open. |
| 7. "elliptic curves and Selmer groups" | OVERSTATED | Plane cubics and 2-torsion in the Jacobian. No Selmer group appears. |
| 8. "H10 over ℚ, one of the biggest open problems" | WRONG | H10(ℚ) is undecidable (Bhargava–Burungale, arXiv 2611.16130), and the packages use it as a proved input. |
| 9. Ω(N^{d/3}) "rules out cheap reductions" | OVERSTATED | It is a side-length bound, linear in entries, and already in Grochow–Qiao. It excludes only compressing reductions, and linear-size reductions to 3-tensor systems exist (Theorem A). The border-rank statement is accurate as an obstruction to one route (domain-change encodings), modulo Ganz. It does not show that the problem is hard. |
| 10. "periodic table / impossibility boundary"; "foundational" | OVERSTATED | The packages mostly assemble known theorems into charts. Their new content is real but specific: the Gibbs–Legendre formula, rank ≤ 3 decidability, the H10 line, the escape-locus localisation, and the theorem below. Several headline items are known (castling, Grochow–Qiao Remark 9.1), and no global classification is proved. |

---

## 2. New results

| # | Statement | Status |
|---|---|---|
| A | Linear-size, isomorphism-reflecting projection from d-tensors to a fixed shape H′_d of order-3 tensors (equivalently, partitioned 3-arrays with O(d) blocks per leg), over every field | PROVED |
| A.1 | The Grochow–Qiao parameter-count bound is tight for shape targets: entries n^d(1 + o(1)) for d ≥ 5 (factor 2 for d = 4); vertex dimension Θ(n^{d/3}) for 3 \| d | PROVED |
| A.2 | Grochow–Qiao Open Question 10.8 (single 3-tensor) follows from a linear-size removal of a bounded partition from 3-way arrays | PROVED (reduction); the lemma itself OPEN |
| B | Unbalanced cycles: q(δ) = 0, finitely many orbits at δ, a modulus at 2δ (congruence). Hence the scope gap in Theorem 3 and the 2δ correction in Theorem 4 | PROVED |
| C | Order-3 representations have undecidable theories, at least for alternating 3-tensors over 𝔽_p | PROVED MODULO recalled results (Ershov; Mekler; Baer correspondence) |
| D | The wall data of the r-Kronecker category cannot determine the bilinear-systems threshold β* | PROVED (OBSTRUCTION), with Ganz 2612.00860 for r ≥ 12 |

### Theorem A (linear-size reduction to 3-tensor systems). PROVED.

Fix d ≥ 4 and write d = a₁ + a₂ + a₃ with a₁ ≥ a₂ ≥ a₃ ≥ 1 and a₁ − a₃ ≤ 1. Split {1, …, d} into consecutive groups G₁, G₂, G₃ of sizes a₁, a₂, a₃, and write the legs of group g as V_{g,1}, …, V_{g,a_g}.

**The shape H′_d.** Its vertices are all V_i, and for each group g and 2 ≤ j ≤ a_g a vertex W_{g,j}. Put W_{g,1} := V_{g,1}. Its hyperedges, all of order 3, are:
- μ_{g,j} on {W_{g,j}, W_{g,j−1}, V_{g,j}} with variances (−, +, +), for 2 ≤ j ≤ a_g;
- τ on {W_{1,a₁}, W_{2,a₂}, W_{3,a₃}} with variances (+, +, +).

**The map.** Let K be any field and T ∈ V₁ ⊗ ⋯ ⊗ V_d with dim V_i = n_i. Define F(T) ∈ Rep_{H′}(n′) by:
- W_{g,j} := W_{g,j−1} ⊗ V_{g,j}, concretely K^{Π n} with the Kronecker basis;
- on μ_{g,j}: the identity map id ∈ Hom(W_{g,j}, W_{g,j−1} ⊗ V_{g,j}) = W_{g,j}^* ⊗ W_{g,j−1} ⊗ V_{g,j};
- on τ: T itself, under V₁ ⊗ ⋯ ⊗ V_d = W_{1,a₁} ⊗ W_{2,a₂} ⊗ W_{3,a₃}.

Every coordinate of F(T) is a coordinate of T or a constant 0 or 1, so F is a projection in Valiant's sense.

**Claim.** For d-tensors T, T′ of the same format, T ≅ T′ under Π GL(V_i) if and only if F(T) ≅ F(T′) as representations of H′_d.

*Proof.* The group (h_{g,j−1}, g_{g,j}, h_{g,j}) acts on Hom(W_{g,j}, W_{g,j−1} ⊗ V_{g,j}) by φ ↦ (h_{g,j−1} ⊗ g_{g,j}) ∘ φ ∘ h_{g,j}^{−1}. So it fixes id if and only if

  h_{g,j} = h_{g,j−1} ⊗ g_{g,j}.  (∗)

(⇒) Given (g_i) with T′ = (g₁ ⊗ ⋯ ⊗ g_d)T, put h_{g,1} = g_{g,1} and define h_{g,j} by (∗). Every μ_{g,j} is preserved. On τ the group acts by h_{1,a₁} ⊗ h_{2,a₂} ⊗ h_{3,a₃} = g₁ ⊗ ⋯ ⊗ g_d, which sends T to T′.

(⇐) Let an isomorphism F(T) → F(T′) be given by (g_i) on the V_i and (h_{g,j}) on the W_{g,j}. Every μ_{g,j} carries the same constant id on both sides, so (∗) holds for all g, j. Induction on j gives h_{g,a_g} = g_{g,1} ⊗ ⋯ ⊗ g_{g,a_g}. Then the τ-component says T′ = (g₁ ⊗ ⋯ ⊗ g_d)T. ∎

The construction is functorial on isomorphisms and has the section (g_i, h_{g,j}) ↦ (g_i), as in Grochow–Qiao §6.2(4). Isomorphisms of H′_d-representations are exactly the simultaneous isomorphisms of a system of tensors in the sense of Futorny–Grochow–Sergeichuk (arXiv 1810.09219).

**Partitioned-array form.** Colour W_{g,a_g} with leg g. Colour each lower W_{g,j} differently from W_{g,j+1}, and colour V_{g,j} with the remaining colour of μ_{g,j}. Every hyperedge then meets the three legs once each. Placing each hyperedge tensor in its block gives a partitioned 3-way array, and block-equivalence of these arrays (FGS, (10)) is exactly isomorphism of H′_d-representations.

**Sizes (cubical formats n_i = n ≥ 2).**
- Entries: dim Rep_{H′}(n′) = n^d + Σ_g Σ_{j=2}^{a_g} n^{2j} ≤ n^d + 4 n^{2a₁}, with a₁ = ⌈d/3⌉.
- Vertex dimensions: the largest is n^{a₁} = n^{⌈d/3⌉}, and the total is |n′| = dn + Σ_g Σ_{j=2}^{a_g} n^j = O(n^{⌈d/3⌉}).
- Partitioned array: leg c has dimension at most n^{a_c} + d·n^{a₃} + dn ≤ (2d + 1) n^{a_c}, because lower W's have dimension ≤ n^{a₁−1} ≤ n^{a₃}. So the ambient array has at most (2d + 1)³ n^d entries.

### Corollary A.1 (tightness of the parameter count). PROVED.

Let K be algebraically closed. By Theorem 5 of the audited package (= Grochow–Qiao Remark 9.1, made rigorous), every isomorphism-reflecting morphism from n^{×d} tensors to representations of **any** shape satisfies dim Rep′ ≥ mod′ ≥ κ − q = n^d − dn² + d − 1. Theorem A gives:
- dim Rep′ = n^d + O(n^{2⌈d/3⌉}). For d ≥ 5 we have 2⌈d/3⌉ < d, so the ratio of upper to lower bound tends to 1. For d = 4 it is at most 2.
- When 3 | d, |n′| = Θ(n^{d/3}), which matches the side bound c·N^{d/3}.

So the package's open question 3 has a positive answer for systems of 3-tensors: the bound is attained, by a linear reduction, over every field.

### Proposition A.2 (what remains of Grochow–Qiao Open Question 10.8). PROVED as a reduction.

Grochow–Qiao ask for a reduction d-TI → 3-TI (a **single** 3-tensor) with output dimension poly(d)·n^{(d/3)(1+o(1))}. By Theorem A it suffices to have the following.

**Partition-removal lemma (OPEN).** There is a constant c(k) such that block-equivalence of partitioned N₁×N₂×N₃ arrays with at most k blocks per leg reduces to equivalence of unpartitioned arrays of size c(k)N₁ × c(k)N₂ × c(k)N₃.

With k = O(d) and c(k) = poly(k), this gives output sides poly(d)·n^{⌈d/3⌉} = poly(d)·n^{(d/3)(1+O(1/d))}.

The FGS partition removal (arXiv 1810.09219, Lemma 2.2, eq. (24)) tags **every slice** with an identity block of size min(N_i, N_j) + 1, so it multiplies leg sizes instead of adding to them. A linear version needs a different tag.

One obstacle to the naive tag should be recorded. For S = μ ⊗ I_r + T with the gadget and the data sharing a leg, the rank of slices forces the induced map on the gadget leg to be a rank preserver. Hence it has the standard form x ↦ PxQ or Px^tQ (Frobenius; Marcus–Moyls). But off-diagonal blocks can still add terms Σ_i α_i ⊠ β_i to T. So rank tags alone do not remove the partition.

### Proposition B (unbalanced cycles). PROVED.

Let C_m be the m-cycle with edges {i, i+1} of variance (−, +) for i < m and the edge {m, 1} of variance (+, +). Switching (reversing all incidences at a vertex) preserves the parity of the number of equal-variance edges on a cycle, so C_m is not switching-equivalent to a quiver. Its Euler polynomial is that of Ã_{m−1}, with q(δ) = 0 at δ = (1, …, 1).

At δ, the scalars transform by a_i ↦ λ_i^{−1}λ_{i+1}a_i for i < m and a_m ↦ λ_mλ_1a_m. If all a_i ≠ 0, normalise a₁ = ⋯ = a_{m−1} = 1. That forces λ_i = λ₁, and a_m ↦ λ₁²a_m, which over K = K̄ can be normalised to 1. So there are at most 2^m orbits. For the quiver Ã_{m−1} the monodromy Π a_i is instead a modulus.

At 2δ, normalise the m − 1 invertible linear maps to identities. The residual GL₂ acts on the last 2×2 matrix B by congruence B ↦ gBg^t. The similarity class of the cosquare B^{−t}B is a congruence invariant, and its trace varies continuously, so there is a modulus.

Hence C_m has infinite representation type, the (T) lower bound of Theorem 4 must use 2δ, and the representation type of C_m is not given by the quiver theorems the package cites. ∎

### Remark C (first-order theory of order-3 representations: the package's open question 2). PROVED MODULO recalled results.

For p odd, the Baer correspondence identifies 2-step nilpotent groups of exponent p with alternating bilinear maps β: V × V → W over 𝔽_p, which are alternating 3-tensors. The two are mutually interpretable: V = G/Z(G) and W = Z(G) are interpretable in G, and conversely G = V × W with the Baer product is interpretable in (V, W, β).

The theory of this class of groups is hereditarily undecidable (Ershov; Mekler 1981 interprets every nice graph uniformly; recalled, not checked). So the common theory of alternating order-3 representations over 𝔽_p is undecidable. This fits "wild ⇒ undecidable".

For the general three-sorted format shape (U₁, U₂, U₃, β) a bipartite form of Mekler's coding should work, but we have not checked it: CONJECTURE.

### Remark D (what the wall law cannot decide about Conjecture B). PROVED (OBSTRUCTION).

The Kronecker form q_r(a, b) = a² + b² − rab and the finite/tame/wild type of the r-Kronecker category are the same over every algebraically closed field. Bilinear-system solvability with r left unknowns is decidable over every algebraically closed field for all r, because it is an existential sentence, and decidable over finite fields. Over ℤ it is undecidable for r ≥ 12 (Ganz 2612.00860).

So β*(ℤ) is not a function of the wall data, and Conjecture B (β* = 3) cannot be derived from the Euler form alone. If it is true, the coincidence with the Kronecker wall must come from arithmetic input, which in the known analyses is the genus-one oracle on BLIN₃. This is consistent with the package's own warning that the zero law may win this row.

---

## 3. Open questions

1. The partition-removal lemma of A.2, and with it Grochow–Qiao Open Question 10.8 for single 3-tensors. For 3 ∤ d, can a construction that is not a product construction reach side n^{d/3} rather than n^{⌈d/3⌉}?
2. For d = 4, is the constant 2 in A.1 necessary for shape targets? It would follow if every isomorphism-reflecting gadget pinning GL(V₁) ⊗ GL(V₂) inside GL(V₁ ⊗ V₂) through order-3 hyperedges needed n⁴ entries.
3. Representation type of unbalanced shapes, via Sergeichuk's reduction: does the sign trichotomy of Theorem 3 hold verbatim?
4. Conjecture B, Conjecture Z, and Prest's conjecture: unchanged by this audit. Remark D shows that B needs arithmetic input.

---

## Credits

- J. A. Grochow and Y. Qiao, *Isomorphism problems for tensors, groups, and cubic forms: completeness and reductions*, arXiv 1907.00309 (Theorem B, Remark 9.1, §6.2, Open Question 10.8); L. Fortnow and J. A. Grochow (orbit counting).
- V. Futorny, J. A. Grochow and V. V. Sergeichuk, *Wildness for tensors*, arXiv 1810.09219 (systems of tensors; Theorem 1.1, Lemma 2.2); G. R. Belitskii and V. V. Sergeichuk, arXiv 0709.2488 (Thm 4.2, Thm 4.4); V. V. Sergeichuk (systems of forms and linear maps; recalled).
- M. Sato and T. Kimura (castling); I. N. Bernstein, I. M. Gelfand and V. A. Ponomarev; P. Gabriel; P. Donovan and M. R. Freislich; L. A. Nazarova; Yu. A. Drozd; J. H. Smith; C. M. Ringel.
- J. Turner, arXiv 1705.03448; H. Lenzing, arXiv 1612.02960; H. Lenzing and H. Meltzer; H. Lenzing and J. A. de la Peña; L. Gregory, arXiv 1603.03284; M. Prest; G. Geisler; W. Baur.
- G. Frobenius; M. Marcus and B. N. Moyls (rank preservers); R. Baer; Yu. L. Ershov; A. H. Mekler.
- H. Darmon and A. Granville; F. Beukers; N. Elkies; G. V. Belyi; A. Baker and J. Coates; C. L. Siegel; B. J. Birch.
- D. Ganz, Hexagon 2612.00860 and 2612.03193. A. Bhargava and A. Burungale, arXiv 2611.16130. Effective abc over ℚ is an announced input and is named wherever it is used.
