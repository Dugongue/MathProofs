# Fine-grained undecidability in algebra and logic. Part II: Genuine partitions

Status: written synthesis with proofs or exact pointers; not independently audited. Informal mathematics. "BB" means assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q. "Sun" means conditional on Sun's universal product system (arXiv 2609.01594).

## Abstract

Part I (package FineGrainedUndecidabilityICollapseTheorem) shows that the standard measures of "how undecidable" collapse on creative Diophantine problems. This part collects the partitions that do not collapse, proves the connecting statements, and organises them along five axes: (1) the arithmetical ladder Σ₁ → D₂ → Π₂ → Σ₃ → Σ₄ → Σ¹₁ of natural variants; (2) degrees strictly below the halting set, realised by H10 over computable fields; (3) the source of undecidability (arithmetic, Galois, residue, topological), measured by Diophantine interpretability; (4) uniformity versus fixed shape (templates, fragments, generic decidability in height boxes); (5) thresholds of fragment families and their laws. We add common definitions (those of Part I, §2, are used throughout), a dependency graph of the theorems, a problem × invariant table with every cell marked, a positioning against the literature, and a ranked list of open problems including the status of three follow-up directions.

## 1. Introduction

A partition of undecidable problems is genuine if it is attached to structure that a computable bijection does not respect. Part I, §7, lists four kinds: quantifier alternation above Σ₁; degrees below 0′ (which cannot occur for creative sets, so the problem must be built or must come from a structure that cannot interpret arithmetic); algebra-respecting reductions (positive-existential interpretations), which see where undecidability comes from; and syntax (templates, shapes, gradings). Sections 2–6 treat these in turn.

## 2. The ladder above Σ₁

**Theorem 2.1 (ladder).** The following natural questions are complete at the stated level (m-reductions). Unconditional unless marked.

| Rung | Question | Level | Source |
|---|---|---|---|
| Σ₁ | H10 over every ring of the stock 𝒮 (Part I, §3) | Σ₁-complete (hypotheses of 𝒮) | Part I |
| Π₁ | "no solution"; zero-set inclusion D_P ⊆ D_Q | Π₁-complete | ArithmeticalLevelsAboveHilbertTenth, 1.1, 2.1(b) |
| D₂ | value set of size exactly k: \|π₁(D_P)\| = k | D₂-complete | ibid. 1.2(c) |
| D₂ | exactly k solutions, Ex_k | in D₂, Π₁-hard; D₂-complete if every c.e. set has a single-fold representation | ibid. 1.1(d), 1.2(b) |
| Π₂ | infinitely many values of a coordinate; inclusion and equality of Diophantine sets; existential equivalence of computable fields; uniform H10 over computable fields | Π₂-complete | ibid. 1.2(c), 2.1(a), 4.1(a,d) |
| Π₂ | infinitely many solutions, Inf_Z | in Π₂, Σ₁-hard, not co-c.e.; Π₂-complete if every primitive recursive relation has a finite-fold representation | ibid. 1.1, 1.2(a) |
| Σ₂ | finite value set | Σ₂-complete | SolvabilityProbabilitiesAreNotRandom, 6(c) |
| Σ₃ | "H10(K) decidable" over computable fields K; "W_e creative" | Σ₃-complete | ArithmeticalLevelsAboveHilbertTenth, 4.1(b); LogicalForm Thm 1 (KNOWN) |
| Σ₄ | "H10(K) Turing complete" over computable fields | Σ₄-complete | ibid. 4.1(c) |
| Π₁…Σ₄ | the corresponding questions about one mapping-degree set D(M, N) | complete, under the uniformity hypothesis (U) | ibid. 3.2 |
| Σ¹₁ | solvability over C⁰/C^k rings (dim ≥ 2), germs at 0 ∈ R^n (n ≥ 3), O(C) | upper bound Σ¹₁ only; Σ₁ under SSP_k | MyhillCollapse 4.1–4.5 |
| Σ¹₁ | isomorphism of computable fields | Σ¹₁-complete (KNOWN: Calvert; Friedman–Stanley) | ArithmeticalLevels, remark in §4 |

*Proof.* Pointers as listed. The common pattern: an index-set completeness result (Soare, Ch. IV, XII) transported by a uniform realisation (DPRM for value sets; the family K_{f(a)} = F_p^{(N_{W_a})} of HilbertTenthDegreesOfComputableFields for computable fields; hypothesis (U) for degree sets). Solution counts differ from value sets because one solution of the target may come with many witnesses; finite-fold and single-fold representations are exactly what is needed to transport counts. ∎

**Proposition 2.2 (Inf over other rings; easy cells of the table).** For every infinite integral domain S (computable or not), Inf(S) := {systems with infinitely many solutions in S} is Σ₁-hard relative to H10(S): Φ ↦ Φ ∪ {z = z} with a fresh unknown z has infinitely many solutions iff Φ is solvable. If S is computable, Inf(S) ∈ Π₂. For S ∈ {C[z], R(t), C(t₁, t₂), Q((t))} with their constants, Inf(S) ∈ Π₂ as well.

*Proof.* Hardness: a solution of Φ extends by any value of z. Upper bound for computable S: ∀m ∃ m distinct solutions. For C[z], C(t₁, t₂), R(t): "there are at least m distinct solutions" is equivalent to "for some degree bound d there are m distinct solutions of degree ≤ d", and for fixed (m, d) this is an existential sentence of the field language with rational constants (coefficients as unknowns, distinctness by inverses). It transfers between C and Q̄, resp. R and R_alg (model completeness of ACF and RCF), exactly as in MyhillCollapseForDiophantineProblems, Prop. 3.2. So Inf(S) = Inf(S₀) for the computable witness ring S₀ = Q̄[z], Q̄(t₁, t₂), R_alg(t), which is Π₂. For Q((t)): Q(t)^h is an elementary substructure (Ax–Kochen–Ershov, ibid. Prop. 3.3) and computably presentable, and "at least m solutions" is first-order. ∎

So the free-variable trick makes Inf Σ₁-hard everywhere, and the real question (Π₂-completeness) is about representations that do not multiply solutions: exactly Matiyasevich's finite-fold problem over Z (Section 10, direction D).

## 3. Below the halting set: realised degree spectra

**Theorem 3.1 (degree spectra; HilbertTenthDegreesOfComputableFields, AlgebraicFieldsHilbertTenthSpectrum, GaloisSourcesOfUndecidability).**
(a) {deg_T H10(K) : K a computable field} = the c.e. Turing degrees, in every characteristic; already realised by algebraic extensions of F_p and by algebraic PAC fields of characteristic 0.
(b) On H10 over computable domains, ≤₁ = ≤_m = ≤_ptt, and the 1-degrees realised are exactly those of PB(A), A c.e.; the map deg_ptt(A) ↦ deg₁(PB(A)) is an order isomorphism.
(c) For algebraic K: Root(K) ≤₁ H10(K) ≤_e Root(K), so H10(K) ≤₁ Root(K)′; the bottom H10 ≡_tt Root holds on a comeager and Haar-conull set (the PAC fields), every Turing degree occurs there, and the exceptional set contains Q (BB).
(d) For every X ⊆ N there is a countable pseudo-finite F_X with H10(F_X) ≡_T X; for X not c.e. it has no computable presentation.
(e) Assuming BB, every subring of Q has 1-complete or (if not computably presentable) Σ₁-hard H10; rings of integers have 1-complete H10. So degree diversity below 0′ never occurs among the arithmetic rings.

**Corollary 3.2 (Post's problem for H10).** There are computable fields with undecidable incomplete H10, with incomparable H10, with H10 forming a minimal pair, low, and so on. None of them has a Diophantine model of Z, even with parameters, if algebraic (DiophantineInterpretabilityBetweenRings, Cor. 2.3).

## 4. Interpretability and the mechanism taxonomy

**Definition 4.1 (sources).** For S with H10(S) undecidable: *arithmetic source* Z ≤_D S; *Galois source* S a field with H10(S) ≡_tt Root(S) (all PAC fields of characteristic 0) and no arithmetic source; *residue inheritance* H10(k) ≤ H10(S) through a valuation with residue field k; *topological / group-theoretic source* realisation of c.e. sets by a geometric construction (degree sets, PL recognition, function rings via word problems).

**Theorem 4.2 (separation of sources).**
(a) A field of characteristic 0 with a linked Diophantine model of Z whose parameters are algebraic is universally uniform: some bounded fragment is Σ₁-hard (GaloisSourcesOfUndecidability, Theorem 1.1).
(b) For every X, F_X has a Galois source only: its theory is supersimple, so no structure with the strict order property (Z, Q, ordered fields, Q_p, Q((t))) is interpretable in it even first-order with parameters (ibid., Theorem 2.5).
(c) At degree 0′ both sources occur: H10(Z) ≤₁ H10(F_K) ≤_T H10(Z), yet no algebra-respecting reduction from H10(Z) to H10(F_K) exists (ibid., Cor. 2.6). Below 0′ only non-arithmetic sources occur among algebraic fields (DiophantineInterpretabilityBetweenRings, Cor. 2.3).
(d) Residue inheritance transmits the source of the residue field when the valuation ring is existentially definable: Q((t)) and every henselian field with residue field Q have a parameter-free linked model of Z (BB; Anscombe–Fehm), while F_X((t)) interprets no Z (Chernikov–Hils transfer of NTP₂). For non-henselian fields between Q and Q((t)) the source is undetermined (Part I, Correction C2).
(e) Z is a Diophantine subset of no henselian field with residue field Q, even with parameters (Fehm), although such fields model Z (BB). "Subset" and "model" differ.

**Theorem 4.3 (Hasse diagram, summary).** Listable rings with a model of Z form one ≡_D-class (Pasten). Among the uncountable rings: R, R(t), Q_p, Q((t)) are not ≤_D any finitely generated C-algebra or finitely generated extension of C (orbit counting, DiophantineInterpretabilityBetweenRings, Theorem 4.2); C ≤_D R, not conversely; the comparisons C(t₁, t₂) vs R(t), C[z] vs R(t), C[z] vs C(t₁, t₂), Q((t)) vs R(t), R vs Q((t)) are open.

**Proposition 4.4 (the four sources are pairwise distinguishable on the stock).** Z (arithmetic, interprets Z), F_K (Galois, simple theory, same Turing degree), Q((t)) (residue-to-arithmetic, BB; uncountable; Z not a Diophantine subset), and the uniform degree-set problem (topological; not of the form H10(S) for a structure on which ≤_D is defined) realise four distinct cells, each with a proof that it lies in no other cell except where the taxonomy itself allows composition (residue → arithmetic).

*Proof.* Theorem 4.2(b), (d), (e) and the definitions. ∎

## 5. Uniform versus fixed-shape undecidability

Three notions are distinct and should not be conflated.

**(U) Uniformity** (D5 of Part I): some template has an undecidable (Σ₁-hard) parameter set. Over a field, uniform iff some fragment H10_{v,d} is undecidable (GaloisSourcesOfUndecidability, Lemma 0.4).

**(F) Fixed-shape generic decidability**: at a fixed shape, decidability off a thin set in height boxes; the undecidability locus UL(P) is the least Zariski-closed set off which P is decidable (GenericDecidabilityAtFixedShape, Theorem 3).

**(G) Grading thresholds**: θ ≤ θ₁ ≤ θ_T along a grading (Section 6).

**Theorem 5.1.**
(a) Non-uniform Σ₁-completeness exists: for P = Q^tr(√−1) and X = K, the computable PAC field K_X = P(2^{1/q_n} : n ∈ X) has 1-complete H10 while every fragment H10_{v,d}(K_X) is decidable; it has no linked model of Z with any parameters (GaloisSourcesOfUndecidability, Theorem 3.1). Uniformity is therefore not invariant under computable isomorphism: H10(K_X) ≅ H10(Z).
(b) For such non-uniform fields, UL = ∅ at every shape: a shape is contained in a fragment, and fragments are decidable. So (F) is trivially positive where (U) fails.
(c) Where (U) holds, (F) can still hold: H10(Z) at a universal shape with n > (d − 1)2^d unknowns and d ≥ 4 is undecidable but decidable off a proper Zariski-closed set, hence on a proportion 1 − O(1/H) of each height box, modulo the quoted inhomogeneous Birch theorem; the undecidability locus is a cone invariant under SL_n^±(C) ⋉ C^n and contains every constant-term line with undecidable value set (GenericDecidabilityAtFixedShape, Theorems 1, 4).
(d) Product systems H_n of shape (s, r, n), k = s − r: generically decidable for k ≥ 3n (congruence argument, unconditional) and k ≤ n (dimension count); undecidable at every shape with n ≥ 99 and k ≥ k₀ (Sun); band n < k < 3n open (ibid., Theorem 2).

*Proof of (b).* An instance of a fixed shape is a system with at most v unknowns and degree at most d for some (v, d) depending on the shape; decidability of the fragment gives decidability of the shape. ∎

**Proposition 5.2 (fragment decidability for F_p^{(N)}; fills a cell of the table).** For every infinite Steinitz number N, every fragment H10_{v,d}(F_p^{(N)}) is decidable. So the fields K_A = F_p^{(N_A)} with H10 of any c.e. degree are non-uniform.

*Proof.* In the proof of HilbertTenthDegreesOfComputableFields, Theorem 2.1, the list (n₁, …, n_r) attached to a system φ consists of the n < n₀ with V(F_{p^n}) ≠ ∅ and the Frobenius orbit lengths d_Z of the members of the finite set 𝒞(V). For systems in v unknowns of degree ≤ d, effective Bézout bounds the number and degrees of the members of 𝒞 in terms of (v, d), hence the orbit lengths (an orbit consists of distinct members) and the Lang–Weil threshold n₀. So all list entries are ≤ B(v, d), computable, and membership of φ is decided by the finite set Div(N) ∩ [1, B(v, d)]. ∎

## 6. Thresholds and their laws

The laws of UndecidabilityThresholdsOfFragmentFamilies, with the corrected hypothesis of Law 6 (Part I, C4):

- Law 1: undecidable and Σ₁-hard grades form up-sets.
- Law 2: germ base dimension is monotone; the C⁰ germ threshold is exactly 3 (decidable for n ≤ 2, undecidable for n ≥ 3), the only sharp threshold known on the list.
- Law 3: generic fibre dimension is monotone.
- Law 4: above θ₁ every c.e. fragment is 1-complete (Myhill).
- Law 5: count-preserving reductions are vacuous; template reductions are the right notion.
- Law 6 (corrected): a linked Diophantine model of Z with algebraic parameters gives a Σ₁-hard fragment of parameter-free H10 with explicit bounds on unknowns and degree; with transcendental parameters, of the existential theory with those parameters. Example (BB): H10(Q) is Σ₁-hard with 11(1 + w) unknowns.
- Law 7: over fields, θ < ∞ iff uniform.

**Theorem 6.1 (non-collapse below θ₁; ibid., Theorem 2.1).** For any X, Y there is a pseudo-finite F with H10(F) ≡_T X ⊕ Y and every fragment of degree ≥ 2 Turing equivalent to Y. With Y of intermediate c.e. degree and X = K: θ = (1, 2), θ₁ = ∞, the whole problem has degree 0′.

**Table 6.2 (known thresholds).** H10(Z) by unknowns: decidable at 1, undecidable from 11 (Sun; over N from 9, Matiyasevich), gap 2–10. By degree of one equation: decidable for d ≤ 2 (Siegel; Grunewald–Segal), undecidable for d ≥ 4, d = 3 open (Gasarch's survey). Product systems: n ≤ 2 decidable (a result of this collection, not audited and not a published theorem), n ≥ 99 undecidable (99 is this collection's count from Sun's system, not stated by Sun, and another package of the collection derives 107; unconditionally, undecidable for some n₁ by Jones and Skolem reduction), gap 3–98 on those counts. (Sun's 2026 preprint claims 9 unknowns over Z in place of 11.) Quadratic systems: k = 1 decidable, k ≥ 51 undecidable (Sun). H10(Q): v = 1 decidable, v ≤ 11(1 + w_BB) undecidable (BB). C[z] by generic fibre dimension: ≤ 1 decidable (conditional on the hyperbolic-curve inputs), ≥ 11 undecidable (≥ 9 under Sun), dimension 2 at least as hard as integer points on plane curves. C⁰ germs: sharp at 3. Galois-source fields: θ = ∞.

## 7. Dependency graph

Nodes are results (package abbreviations: My = MyhillCollapse, Deg = HilbertTenthDegreesOfComputableFields, Lev = ArithmeticalLevels, Ins = InstanceProfiles, Prv = ProvableReductions, Log = LogicalForm, Enc = EncodingSpectraOfUndecidableProblems, Cyl = EncodingSpectraOfCylinders, Gen = GenericDecidabilityAtFixedShape, Sol = SolvabilityProbabilities, Int = DiophantineInterpretability, Gal = GaloisSources, Thr = Thresholds, Alg = AlgebraicFieldsHilbertTenthSpectrum, Tame = TameFieldsHilbertTenthTransfer, Res = HilbertTenthResidueCores). An arrow A → B means B uses A.

External inputs → results:
- Myhill isomorphism → My 1.2–1.3 → Part I A1; Thr Law 4; Enc Thm 2; Cyl Thm 1 → Part I A2, Cor. 6.1.
- Rogers (cylinders) + Deg Lemma 1.1 (H10 over domains is a cylinder, PB-closed) → Cyl Thm 1, Cor 3–4; Deg Thm 3.1(b).
- DPRM (and in EA: Gaifman–Dimitracopoulos) → Ins Thm 2–3 → Ins Thm 8 (with Muchnik–Smullyan) → Part I A6; Prv Thm 5; Log Thm 3.
- Gödel II → Prv Thm 3, Cor 4 → Part I A7; Ins Thm 13 (with Schmerl–Beklemishev).
- Conservation (Friedman, Sieg, Parsons, Harrington) → Prv Thm 9 → Part I A7.
- Mostowski / Shoenfield → Log Thm 6 → Part I A8.
- Barzdin, Kummer, Chaitin → Sol Thm 5 → Part I A5. Kučera–Slaman → Sol Thm 2 → Part I A4.
- Pasten (listable ⇔ p.e. interpretable in N) → Int Cor 1.2 → Part I A9, Thm 4.3.
- Lang–Weil (+ Cafure–Matera) → Deg Thm 2.1 → Deg Thm 2.2 → Deg Thm 3.1 → Lev Thm 4.1(b,c,d) → Thm 2.1 (Σ₃, Σ₄ rungs). Deg Thm 2.1 → Prop 5.2.
- Fried–Jarden (PAC existential theory) → Tame Thm 1, Alg Result 3 → Gal Lemma 2.4 → Gal Thm 2.5, 3.1 → Thr Thm 2.1, Law 7 → Thm 5.1.
- Chebotarev + Ax (pseudo-finite ultraproducts) → Gal Lemma 2.3 → Gal Thm 2.5.
- Hrushovski, Chatzidakis–van den Dries–Macintyre, Shelah (simplicity, SOP) → Gal Thm 2.5(3) → Gal Cor 2.6 → Thm 4.2(b, c).
- Int Lemma 2.1 (antichain) → Int Thm 2.2 (parameter elimination) → Int Cor 2.3, Gal Thm 1.1 → Gal Thm 3.1(3) → Thm 5.1(a).
- Anscombe–Fehm (∃-definable valuation rings, existential AKE) + BB → Int Thm 3.1 → Gal §1 example, Thm 4.2(d); Res item 5 + BB → Res item 8 → My table (fields between Q and Q((t))).
- Fehm (subfields of large fields) → Int Prop 3.2 → Thm 4.2(e).
- Pop (large = e.c. in K((t))) → Int Prop 2.4; Tame Thm 8; Gal Prop 4.1(b).
- Chernikov–Hils (NTP₂ transfer) → Gal Prop 4.1(b) → Thm 4.2(d).
- Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman → O_K rows everywhere.
- BB → Q, Z[S⁻¹], Q((t)) rows; Deg Prop 5.1; Thr Law 6 example; Lev Cor 1.4; Sol Thm 6(c); Alg Results 7–9.
- Sun (arXiv 2609.01594) → H_n, Q_k rows; Enc Cor 6(a); Gen §2 (undecidable regime); Thr Law 5. Sun (11 unknowns, 2021) → Thr table, Gal Thm 1.1.
- Inhomogeneous Birch (Birch; Schmidt) + Lang–Weil → Gen Thm 1 → Gen Thm 4(d) → Thm 5.1(c).
- Noetherianity → Gen Thm 3 → Gen Thm 4(a–c) → Prop 5 (lines) ← Enc Thm 5 (value-set lines).
- Soare index sets → Lev Thm 1.2(c), 2.1, 3.2, 4.1 → Thm 2.1.
- Matiyasevich single-fold (exponential) → Lev 1.3 remark; finite-fold hypothesis → Lev Thm 1.2(a,b), Sol Thm 6(d).
- Coste–Ruiz–Shiota → My Prop 3.5 → C^ω/Nash rows; Ins Remark 5.
- Artin approximation → My Prop 3.4 (germs Σ₁).
- Hypothesis (U) → Lev Cor 3.2, Sol Thm 6(e), Ins Remark 6.
- Hypothesis SSP_k → My Prop 4.2 (function rings Σ₁).

Internal synthesis nodes: Part I Theorem A ← {A1…A9 above}; Part I Theorem B ← Theorem A proofs; Theorem 2.1 ← Lev, Sol; Theorem 3.1 ← Deg, Alg, Gal; Theorem 4.2 ← Gal, Int; Theorem 5.1 ← Gal, Gen; Theorem 6.1 ← Thr.

No cycles: every arrow goes from an external input or an earlier package to a later result. The conditional or quoted nodes are BB, Sun, (U), SSP_k, finite-fold / single-fold (over Z: single-fold with integer unknowns, which the announced theorem over N does not give), inhomogeneous Birch (quoted), Coste–Ruiz–Shiota (quoted; in solution form, so the C¹ caveat is not needed). (Corrected: this list was incomplete. Also used: Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman for rings of integers (the latter gives a Diophantine model only; subset statements rest on the former), Denef 1978, the Anscombe–Fehm hypothesis for residue inheritance, effective Mordell, the exponential hypothesis for entire functions, effective Bézout bounds, and the decidability of two-product systems, which is a result of this collection and has not been audited.)

## 8. Problem × invariant table

Codes: K = known in the literature; P = proved in the cited packages (written proof); C(h) = conditional on hypothesis h; O = open; n/a = the invariant is not defined for this problem (reason given in the column note). Invariants that depend only on the degree (encoding spectrum, information profile, Ω, instance profile with provable reductions) are determined by column 1 through Part I, Theorem A and Corollary 6.1, and are not repeated.

Columns: (1) degree of the problem; (2) level of "infinitely many solutions"; (3) source; (4) uniform (a Σ₁-hard bounded template); (5) fixed-shape generic decidability; (6) Z ≤_D the ring; (7) least known base theory proving completeness.

| Problem | (1) degree | (2) Inf | (3) source | (4) uniform | (5) fixed shape | (6) Z ≤_D | (7) base theory |
|---|---|---|---|---|---|---|---|
| H10(Z) | 1-complete K | Π₂, Σ₁-hard P; Π₂-complete C(finite-fold) | arithmetic K | yes K (11 unknowns; separately degree 4) | universal shapes n > (d−1)2^d: generic decidable P (modulo quoted Birch); low n O | yes K | EA K |
| H10(O_K) | 1-complete K | Π₂, Σ₁-hard P; complete C(finite-fold + finite-fold definition of Z) | arithmetic K | yes P (Law 6) | O | yes K | O (fixed K with certified curve: expected EA) |
| H10(Q) | 1-complete C(BB) | Π₂, Σ₁-hard C(BB); value version Π₂-complete C(BB) | arithmetic C(BB) | yes, ≤ 11(1+w) unknowns C(BB) | O | yes C(BB) | O (EA + BB as a Π₂ sentence suffices) |
| H10(Z[S⁻¹]), S c.e. | 1-complete C(BB) | Π₂, Σ₁-hard P | arithmetic C(BB) | yes C(BB) | O | yes C(BB) | O |
| F_q[t], F_q(t) with t | 1-complete K | Π₂, Σ₁-hard P | arithmetic K | yes K (in the language with t) | O | yes K | O |
| C[z] with z | 1-complete P | Π₂, Σ₁-hard P (Prop. 2.2) | arithmetic K (Denef) | yes K | O | yes K | EA P (not via Pell tori in IΔ₀, P) |
| C(t₁,t₂), R(t) with constants | 1-complete P | Π₂, Σ₁-hard P | arithmetic with transcendental constants K | yes with constants K; parameter-free H10 decidable P | O | yes, with parameters K | O |
| Q((t)), henselian with residue Q | 1-complete C(BB) | Π₂, Σ₁-hard P | residue → arithmetic, linked, parameter-free C(BB) | yes C(BB) | O | yes C(BB); not as a subset P | O |
| non-henselian L, Q ⊆ L ⊆ Q((t)) | Σ₁-hard C(BB); 1-complete if computably presentable | Σ₁-hard P | undetermined O (Correction C2) | O | O | O | O |
| H_n (n ≥ 99), Q_k (k ≥ 51) | 1-complete C(Sun) | n/a (fragment of H10(Z): counts as there) | arithmetic C(Sun) | yes C(Sun) (input in one right-hand side) | k ≥ 3n, k ≤ n generic decidable P; n < k < 3n O | n/a (not a ring) | EA + Sun C |
| d ∈ D(M,N), uniform | 1-complete P | finiteness of D(M,N): Σ₂-complete C(U) | topological P | at a fixed pair the line d = 1, 2, … realises every c.e. set P | n/a (no coefficient space) | n/a | O (needs Mostow, Gromov, Sullivan) |
| PL recognition of S^n, n ≥ 5 | 1-complete K | n/a | topological K | n/a | n/a | n/a | O |
| C^ω(M), Nash, dim M ≥ 2 | 1-complete P (CRS in C¹ quoted) | O | group-theoretic (word problem) P | O | O | O | O (backward half Π¹₁; WKL₀ = RCA₀ for it, P) |
| C⁰, C^k rings dim ≥ 2; C⁰, C^k germs n ≥ 3 | Σ₁-hard P, ≤ Σ¹₁ P; 1-complete C(SSP_k) | O | group-theoretic P | O | O | O | n/a until a Σ₁ bound is known |
| C⁰ germs n ≤ 2; formal / convergent / C^ω / C^∞ germs | C⁰, n ≤ 2: decidable P (earlier package ContinuousGermProblemsInThePlane); other germs: Σ₁ upper bound P | n/a (decidable or not known undecidable) | n/a | n/a | n/a | n/a | n/a |
| O(C) with z | ≤ Σ¹₁ P; Σ₁-hard C(E: {(c, e^{cz})} Diophantine) | O | O | O | O | O | absoluteness of E: Π¹₂ P |
| computable fields K_A = F_p^{(N_A)}, any c.e. degree | ≡_ptt A P | Π₂, Σ₁-hard relative P | Galois-type (Frobenius data) P | no: every fragment decidable P (Prop. 5.2) | decidable at every shape P | no below 0′ P | n/a (not Σ₁-complete unless A is) |
| algebraic PAC fields, char 0, any degree | = deg Root P | Π₂ relative P | Galois P | no P | decidable at every shape P | no below 0′ P | n/a |
| pseudo-finite F_X | ≡_T X P | H10(F_X)-hard (Prop. 2.2), upper level O | Galois only P | no P | decidable at every shape P | no, not even first-order P | n/a |
| K_X = Q^tr(i)(2^{1/q_n} : n ∈ X), X = K | 1-complete P | Π₂, Σ₁-hard P | Galois P | no P | decidable at every shape P | linked: no P; unlinked: O | O |
| F_{X,Y} | ≡_T X ⊕ Y; fragments ≡_T Y P | H10-hard (Prop. 2.2), upper level O | Galois P | uniformly undecidable, never Σ₁-hard: θ = (1,2), θ₁ = ∞ P | fragments of degree ≥ 2 undecidable (≡_T Y) P; generic behaviour O | no P | n/a |
| algebraic fields, general | Root ≤₁ H10 ≤_e Root P; ≡ Root generically P | O | mixed | O | O | O (is Z Diophantine in some infinite algebraic field?) | n/a |

## 9. Relation to the literature

*Surveys of Hilbert's tenth problem over rings.* Poonen's surveys (Hilbert's tenth problem over rings of number-theoretic interest; Undecidability in number theory) and Shlapentokh's monograph (Hilbert's Tenth Problem: Diophantine Classes and Extensions to Global Fields, 2007) organise the field by rings and by the method of defining Z (elliptic curves, norm equations, Diophantine classes). Koenigsmann's survey (Undecidability in number theory, 2014) adds first-order definability. They treat decidable versus undecidable and the definability of Z; they do not attempt a ranking of undecidable cases. Shlapentokh's Diophantine classes and Diophantine generation are an earlier relation between rings, defined by Diophantine definability of one ring over another; our ≤_D (positive-existential interpretation with quotient) is coarser and is the one that collapses on listable rings by Pasten's theorem.

*Interpretability.* Pasten (Notes on the DPRM property for listable structures, arXiv 2012.14054; JSL 2022) proved that p.e. interpretability in N is the same as listability and identified DPRM with p.e. bi-interpretability. Part I (A9) is his theorem; our contributions on this axis are parameter elimination for algebraic parameters, the impossibility of models of Z below 0′, the parameter-free linked model in Q((t)) under BB, and orbit counting for C-algebras.

*Degrees of H10.* Eisenträger, Miller, Park and Shlapentokh (As easy as Q, Trans. AMS 2017) realise degrees of HTP for subrings of Q relative to HTP(Q); Kramer–Miller and Miller study the HTP operator and HTP-complete rings. Assuming BB, every subring of Q has 1-complete or Σ₁-hard H10, so their theorem realises only 0′ there; the degree diversity of Theorem 3.1 comes from fields that cannot interpret arithmetic. Jarden and Shlapentokh (Decidable algebraic fields, JSL 2017) is related to Theorem 3.1(c) and was not compared in detail.

*Generic complexity.* Kapovich–Miasnikov–Schupp–Shpilrain introduced generic-case complexity; Myasnikov and Rybalov proved generic undecidability results with "generic amplification"; Rybalov studied Diophantine problems in several representations and found both generically decidable and generically undecidable parametric families. Part I (A2) and EncodingSpectraOfCylinders show that over arbitrary encodings every behaviour occurs at every m-degree, so the meaningful statements are those at a fixed shape (Section 5), which is the setting of Rybalov's parametric results and of GenericDecidabilityAtFixedShape.

*Fixed degree and number of unknowns.* Gasarch's survey (Hilbert's tenth problem for fixed d and n, BEATCS; Hilbert's tenth problem: refinements and variants, arXiv 2104.07220) tabulates decidable and undecidable (d, n). Section 6 generalises to arbitrary gradings, separates θ from θ₁ and θ_T, and shows they can differ (Theorem 6.1), so the table must record which kind of hardness is proved.

*Counting.* Davis (1972) proved that every nontrivial condition on the number of solutions is undecidable; Matiyasevich's single-fold exponential representation and his programme on finite-fold representations are exactly what is needed to place counts on the ladder (Theorem 2.1).

## 10. Status of three follow-up directions

(This section records the outcome of three follow-up studies. It was revised after they were completed; the packages named below carry the statements and proofs. Results listed as proved there are written arguments not checked by us.)

**Direction B: fixed-shape versus uniform H10, the fragment dichotomy.** Packages: ProductSystemsFixedShapeBand, BoundedGaloisDataGovernFixedShapeHilbertTenth, FragmentDichotomyFailsForLinkedModels. Reported proved: (i) over every commutative ring, the (unknowns, degree) fragment is m-equivalent to the parameter set of its generic template, so θ₁ = θ_T for that grading over all rings (Lemma 0.4 of GaloisSourcesOfUndecidability was for fields); (ii) product systems H_n are generically decidable for k ≥ 2n + 1 (a fibration with affine-linear fibres and a sieve), improving the constant 3 of Theorem 5.1(d) to 2, and also at k = n + 1 by a Runge-type argument, leaving the band n + 2 ≤ k ≤ 2n; (iii) over PAC fields each fragment depends only on a bounded Galois datum, and every uniformly c.e. sequence of sets is realised by the bounded root data of a computable algebraic PAC field. Reported killed: "a linked Diophantine model of Z forces the fragment dichotomy" (counterexample K_Y[T] with K_Y = Q(√p : p ∈ Y), Y c.e. of intermediate degree: a computable ring with 1-complete H10 and a linked model of Z, by Denef, whose fragment with one unknown and degree 2 has the degree of Y), and any proof of the dichotomy from closure properties alone (∧, ∨, padding). Reported conditional: the two-unknown fragment of H10(Z) is decidable under effective Mordell, so an undecidable two-unknown fragment would refute effective Mordell. Also reported proved: for PAC fields, "every fragment decidable but H10 undecidable" holds exactly when each bounded root set is decidable but not uniformly in the bound; the degrees of the fragments of a field form an ascending sequence, and every uniformly c.e. ascending sequence is realised along a cofinal chain of fragments of a computable algebraic PAC field. Consequence for this part: the counterexample K_Y[T] is not a finitely generated ring (K_Y is not), so it shows that the finite-generation hypothesis in Conjecture 4.2 of UndecidabilityThresholdsOfFragmentFamilies is necessary, even in the presence of a linked model of Z; over Z the dichotomy (open problem 3) stands.

**Direction C: escaping Σ₁ (function rings).** Packages: AnalyticCompletenessOfDiophantineProblemsInTwoVariables, SemialgebraicSectionPrincipleScopeAndSmoothFailure. Reported proved: (i) H10 over the ring of entire functions on C², with z₁, z₂, e^{2πiz₁}, e^{2πiz₂} in the language, is Σ¹₁-complete, hence not arithmetical; the same over entire functions on C_p² for every prime p, with z_j and s(z_j) in the language, s(z) = ∏_{n ≥ 0}(1 − pⁿz). The mechanism: modulo e^{2πiz₂} − 1 the ring is an infinite product of one-variable rings, one per line z₂ = n; positive-existential conditions pass to the product line by line, so a one-variable definition of Z puts an integer on every line, and lines in the other direction couple consecutive lines at the points (n, n) and (n + 1, n), which expresses the existence of an infinite path through a computable tree. (ii) Evaluation, interpolation and integrality on N without coupling between points give only Π⁰₂-complete problems. (iii) The semialgebraic section principle fails for C^∞: y² = x g², y(1) = 1 has a C^∞ solution on [−1, 1] and no Nash solution. So the entry "1-complete under SSP" is void for C^∞ rings (it is unchanged for finite k), and SSP_k in the dependency graph and table of this part is to be read for finite k only. (iv) The continuous case of the principle holds for families with finite fibres and for semialgebraically locally trivial families. Reported conditional: if {(c, e^{cz})} is Diophantine in O(C), then O(C²) in the plain language {z₁, z₂} is Σ¹₁-complete; one-variable O(C) is Σ¹₁-complete if integrality on N and the coupling g(n) = f(n + 1) are Diophantine. Reported open: one-variable O(C), the p-adic ring in the plain language, C⁰ germs at 0 ∈ R³, C^∞ rings (conjecture there: witnesses definable in R_exp). Consequence for this part: the Σ¹₁ rung of Theorem 2.1 is now realised by a complete problem, in a language with two exponential constants; open problem 2 remains for the rings of the stock in their plain languages.

**Direction D: finite-fold representations and the Π₂ rung.** Packages: SolutionCountLevelsUnderSingleFoldRepresentations, InfinitelyManyPointsAcrossRings. Reported: a 2026 preprint announces a proof that every c.e. set has a single-fold Diophantine representation over N (with a simplified proof attributed to Cantone–Omodeo, arXiv 2611.38234); we have not verified either, and record it as the hypothesis SF. Under SF, the exact level of {P : #P ∈ M} is determined for every M with M ∩ N computable (finite-change sets: complete at the corresponding level of the difference hierarchy; otherwise Σ₂- or Π₂-complete), extending Davis 1972; the same holds unconditionally over polynomial rings D[T] by Miller–Shlapentokh's finite-fold results (KNOWN for Inf over O_k[T], k totally real: Miller–Shlapentokh 2021). Reported proved: for large perfect computable fields Inf is c.e., and Σ₁-complete when H10 is, a second collapse. Reported open: D₂-completeness of Ex_k over Z (reduced to a single-fold Diophantine definition of N in Z), and Π₂-completeness of Inf over Q, O_K, F_q[t]. Consequence for this part: if SF is accepted, the Π₂ rung for Inf_Z in Theorem 2.1 becomes complete: Theorem 1.2(a) of ArithmeticalLevelsAboveHilbertTenth needs only finite-fold representations over Z of primitive recursive relations, and a single-fold representation over N gives a finite-fold one over Z by writing each natural unknown as a sum of four squares (every n has finitely many such representations). Ex_k still needs a single-fold passage from N to Z, which the four-squares substitution does not provide.

## 11. Ranked open problems

Ranked by how much of the picture each would settle.

1. **Finite-fold representations over Z.** Does every c.e. set have a finite-fold (single-fold) Diophantine representation (Matiyasevich)? A proof over N has been announced (Section 10, direction D); its independent verification, and the passage to single-fold over Z, remain. It decides the Π₂ rung for Inf_Z and the D₂ rung for Ex_k (Theorem 2.1), the information tier of Inf_Z, and the corresponding rungs over O_K and Q. See Section 10, direction D.
2. **Escaping Σ₁.** Is H10 over C⁰ germs at 0 ∈ R³, over C^k rings, over O(C) in Σ₁, or strictly above? A Σ¹₁-complete H10 would be a tier where every collapse of Part I fails. Direction C reports one for entire functions of two variables with e^{2πiz₁}, e^{2πiz₂} in the language (Section 10); the plain-language rings remain open, and the section principle is false for C^∞.
3. **Fragment dichotomy.** Over Z (and finitely generated rings), is every fragment decidable or 1-complete, with θ = θ₁ = θ_T? False for arbitrary fields (Theorem 6.1); any proof must use the arithmetic source. See direction B.
4. **Number fields.** Is H10(F) Σ₁-complete for every number field F (rings of integers: known; fields: only Q, under BB)? By residue inheritance this settles all finitely generated fields of characteristic 0.
5. **Natural intermediate degrees.** Is there a finitely generated ring or field (conjecturally none), or a natural computable field, with H10 of intermediate degree?
6. **Product-system middle band** n < k < 3n: generic decidability. Proved here only outside the band; direction B reports k ≥ 2n + 1 and k = n + 1, leaving n + 2 ≤ k ≤ 2n, where the generic member changes from log Fano to log Calabi–Yau at k = 2n.
7. **Mechanism of non-henselian intermediate fields** Q ⊆ L ⊆ Q((t)) (Correction C2), and whether K_X has an unlinked model of Z.
8. **Uniformity dichotomy for finitely generated fields** (GaloisSourcesOfUndecidability, Conjecture 6.2).
9. **Exact level of "H10(K) is 1-complete"** over computable fields. Settled since: Σ₃-complete, by a finite-injury argument (HilbertTenthIndexSetsAndDegreeSpectra, Theorem 6.2(3)).
10. **Open comparisons in the Hasse diagram** (C(t₁, t₂) vs R(t), C[z] vs R(t), C[z] vs C(t₁, t₂), Q((t)) vs R(t), R vs Q((t))).
11. **Con(T) versus uniform Σ₁-reflection** as the cost of H10 ≤ H10_T.
12. **Information profiles in the difference hierarchy**: lower bound (m + 1) log n.

## 12. Corrections

The cross-package checks and the corrections C1–C8 are in Part I, §9. Those that affect this part: C1 (Theorem 4.2(a) examples: H10(Z) is uniform through two separate fragments), C2 (Theorem 4.2(d), table row for non-henselian L), C3 (Table 6.2, C[z] dimension 2), C4 (Law 6 restated in Section 6). One further cell was missing in the earlier packages and is supplied here with proof: Proposition 5.2 (non-uniformity of F_p^{(N)}), and Proposition 2.2 (Σ₁-hardness and Π₂ upper bound of Inf over the function-field rows).

## 13. Audit of 2026-12-07

The packages this part rests on were audited by adversarial re-derivation, with cited theorems read at the source where possible. This is an internal audit, not human review; each package carries its verdict table. Over the whole collection: about 208 statements, 112 re-derived in full, 53 verified modulo a cited theorem (23 with the source read), 31 gaps repaired, 4 gaps open, 8 false as written and corrected. No main theorem of this part was refuted. What changed for this part:

- **Ladder (Section 2).** The announced single-fold theorem is over N. Exact counts over Z ("exactly k integer solutions" D₂-complete) need single-fold representations with integer unknowns, which is not proved; Π₂-completeness of infinitude over Z needs only finite-fold, which follows from the announced theorem (itself unverified here). "Infinitude is not c.e." is unproved without finite-fold. One part of the count classification over general D[T] is open (proved over Z and over O_k[T], k totally real). "Infinitude is c.e." over a large field holds for computable fields (and "perfect" can be dropped); for the pseudo-finite fields F_X it is false when X is not of c.e. degree, and the correct statement is Σ₁ relative to H10(F_X).
- **Degrees (Section 3).** Verified. No conflict with Ax's theorem (the set X sits in the algebraic part of one field) or with Jarden–Shlapentokh's decidable algebraic fields. New: the index set of computable fields with 1-complete H10 is Σ₃-complete; a computable pseudo-finite field of characteristic p has 1-complete H10 with every fragment decidable.
- **Sources (Section 4).** "Below the halting set only non-arithmetic sources occur" is true for algebraic fields or parameter-free models and false for non-algebraic fields with parameters. "No Diophantine model of Z" in the degree-spectrum fields is parameter-free.
- **Uniform versus fixed shape (Section 5).** Verified. The realisation theorem for bounded root data needs the coding injection to have computable range. "Σ₁-hard fragment iff Σ₁-hard bounded root set" is now proved by an m-reduction. Fragment-degree sequences along a computable chain are exactly the ascending uniformly c.e. ones (FragmentDegreeSequencesOfComputablePACFields).
- **Thresholds (Section 6).** "11 unknowns and degree 4" is not one known fragment. "Degree ≤ 2 decidable" is for single equations, not systems. Table 6.2 annotated above.
- **Σ¹₁ rung.** Both two-variable completeness theorems re-derived in full. The semialgebraic section principle for C^∞ fails globally and holds for germs. H10 over C(t) is open and was wrongly listed as settled in one table.
- **Conditional inputs.** Collected with exact hypotheses in ConditionalReductionsInDiophantineUndecidability. What holds over Q with no assumption that Z is Diophantine in Q is in RationalNumbersWithoutDiophantineIntegers.
- **Uniformity beyond sets.** Weihrauch reducibility separates problems with the same solvable set (decision versus search over the two-variable ring): WeihrauchDegreesOfDiophantineDecisionAndSearch.

## 14. Limits of the picture: later packages

Sixteen further packages push each partition of this part to its limit. They are written proofs, not audited; the statements below are as reported there, with their status. They are listed by the section of this part they extend.

- **Ladder (Section 2).** Over entire functions of two variables the level depends on which witnesses are allowed. Restricting witnesses to a Turing ideal 𝒞 turns solvability into "a computable tree has a path in 𝒞", and one family of equations is Σ⁰₃-complete for computable witnesses (computable points of the Fréchet space), Σ⁰_{n+3}-complete for 0^(n)-computable ones, Π¹₁-complete for hyperarithmetic ones and Σ¹₁-complete for all (WitnessEffectivityLadderForAnalyticHilbertTenth; the variant with computable Taylor coefficients lies between Σ⁰₃ and Σ⁰₄ and is open). A growth bound cuts the level to Σ⁰₂: rings of functions of exponential type, of order ≤ ρ with finite type, of order < ρ, or of finite order are σ-compact by Montel's theorem, and H10 with z_j, e^{2πiz_j} is Σ⁰₂-complete (GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo). The exponential is not special: Σ¹₁-completeness holds for z_j, s(z_j) whenever s has infinitely many simple zeros D and Z is Diophantine over (C; D), for instance sin πz, 1/Γ, the σ-function of Z[i] (ZeroSetCriterionForAnalyticCompleteness; a single exponential without π in the language is open). Above Σ¹₁: a Σ¹_n-presented ring has Σ¹_n H10; there is a ring of Sierpiński type in which 1 = 0 iff the continuum hypothesis holds, so its H10 is independent of ZFC; ultrapowers of Z with one named element have H10 equal to the trace of the ultrafilter on c.e. sets, giving continuum many H10 sets; and H10 sets of domains are closed under conjunction, so no domain has H10 complete for the difference of two c.e. sets (CeilingTheoremsForHilbertTenthProblems; a natural Σ¹₂-complete ring is open).
- **Π₂ rung.** "Infinitely many solutions" over N and over Z are m-equivalent, so finite-fold representations over N suffice for Π₂-completeness over Z; for exponential Diophantine equations it is Π₂-complete unconditionally by Jones–Matiyasevich (1984). N is not Diophantine over Z with one auxiliary unknown, and a symmetry argument blocks the quadratic-form, norm-form and Pell routes to a single-fold definition; a single-fold definition of N in Z, hence the exact-count rung, stays open (InfinitelyManySolutionsAndTwoUnknowns).
- **Degrees (Section 3).** The pairs (degree of the root set, degree of H10) of algebraic fields are exactly the pairs (d, e) with e c.e. in and above d. For every c.e. set A there is a computable algebraic PRC field containing Q^tr with decidable root set and H10 ≡_T A; for A the halting set, H10 is 1-complete already at three unknowns and degree two. The interval law Root ≤₁ H10 ≤_e Root is exact for fields finitely generated over the prime field and fails at transcendence degree 1 (RootAndHilbertTenthDegreePairsOfFields; the weakest step is the Galois group of the trinomials used, and the construction rests on the unaudited PRC transfer of an earlier package).
- **Sources (Section 4).** With coefficients, H10 is 1-complete for every infinite finitely generated commutative ring: undecidability is known (Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman, Zywina, Eisenträger's reduction, and the characteristic-p results of Pheidas, Videla, Shlapentokh, Eisenträger, Daans), and 1-completeness is assembled from positive-existential models. Among finitely generated fields only the number fields remain open. With integer coefficients only, orders of number fields are 1-complete and F_p[t] is decidable (HilbertTenthCompleteForFinitelyGeneratedRings). On the non-arithmetic side: there is a computable pseudo-finite field of characteristic 0 with 1-complete H10, every fragment decidable and no interpretation of Z; the coding field K_X is an abelian extension of Q^tr(√−1), hence ω-free PAC with NSOP₁ theory, and interprets no Z, with or without parameters; for fields between Q and Q((t)) the Bhargava–Burungale formula defines Z under an extra hypothesis on rational points, while Q(C) for a curve of genus ≥ 2 with finitely many rational points is open (PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic). A field with decidable H10 all of whose proper finite extensions have undecidable H10 does not exist.
- **Uniform versus fixed shape (Section 5).** Over computable PAC fields the fragment degrees can jump at any prescribed degrees, including composite ones and off the one-unknown axis, for instance at (2, 2) before (1, 2) and (1, 3) (FragmentJumpPositionsOverPACFields; the m-degree version is a sketch). Two-product systems over Z are decidable by a shift-and-bound lemma that uses only the decidability of one quadratic equation (Siegel; Grunewald–Segal); Baker–Coates is no longer needed. Three-product systems are decidable iff one residual class is (pairs of quadrics with a coupled free direction), inside which Weierstrass cubics are decidable and "product × Pell" systems are open. If H_{n−1} is decidable then H_n is generically decidable at every shape, so at the least undecidable number of products all undecidability sits in a proper Zariski-closed set of instances; the band at n = 3, k ∈ {5, 6}, is closed (ProductSystemsExactRankReduction; for k ≥ 2n + 1 this uses Theorem 2.4 of ProductSystemsFixedShapeBand, unaudited).
- **Thresholds (Section 6).** The two product counts from Sun's system, 107 = 50 + 3·19 and 99 = 50 + 3·14 + 3 + 4, are the same count before and after three sign savings; the least undecidable number of products m* satisfies 3 ≤ m* ≤ 99, the upper bound conditional on Sun's preprint; a route through published sources only gives 241, quoted and not re-derived (UniversalProductCountReconciled).
- **Standard encodings.** For the coefficient-box encoding at fixed (n, d), the density of everywhere locally solvable equations is 0 exactly when n = 1 or (n, d) = (2, 2); running solution search against local-obstruction search is a generic algorithm iff the integral Hasse principle holds for 100% of equations; and for n > (d − 1)2^d the problem is generically decidable unconditionally, by van Ittersum's inhomogeneous Birch theorem (Acta Arith. 194, 2020). Open: two unknowns with degree ≥ 4, and 3 ≤ n ≤ (d − 1)2^d (GenericDecidabilityOfStandardEncodings).
- **Uniformity beyond sets.** On discrete problems Weihrauch reducibility is one-query truth-table reducibility; deciding one system is Weihrauch-equivalent to the characteristic function of the halting set, below LPO and C_N and incomparable with C_2. With real coefficients, one integer unknown is LPO, and one rational or four integer unknowns is LPO′. Over ACA₀, for the two-variable entire ring: existence of solutions corresponds to Σ¹₁-AC₀, decision to Π¹₁-CA₀, separation to ATR₀; the reductions inside ACA₀ are argued, not written out (WeihrauchAndReverseMathematicsOfDiophantineProblems).

Effect on the ranked open problems of Section 11. Problem 1: finite-fold over N now suffices for the Π₂ rung over Z; the exact-count rung still needs single-fold with integer unknowns. Problem 2: the Σ¹₁ rung is robust under change of the transcendental function and collapses under growth or effectivity restrictions on witnesses; the plain-language rings remain open. Problem 4 is now the only open case among finitely generated fields. Problem 5: no finitely generated commutative ring has intermediate degree with coefficients. Problem 6: closed at n = 3; in general reduced to decidability of H_{n−1}. Problem 7, second half: K_X has no model of Z. Problem 11: settled for faithful reductions (uniform Σ₁-reflection, Part I §9b); open for unfaithful ones.

## References

M. Davis (1972); Yu. Matiyasevich (single-fold exponential representations, 1974; Towards finite-fold Diophantine representations, 2010); R. Soare; W. Calvert; H. Friedman, L. Stanley; B. Poonen; A. Shlapentokh; J. Koenigsmann; H. Pasten (arXiv 2012.14054); K. Eisenträger, R. Miller, J. Park, A. Shlapentokh (arXiv 1601.07158); K. Kramer, R. Miller; R. Miller; M. Jarden, A. Shlapentokh; I. Kapovich, A. Miasnikov, P. Schupp, V. Shpilrain; A. Myasnikov, A. Rybalov; A. N. Rybalov; W. Gasarch (arXiv 2104.07220); M. Fried, M. Jarden; S. Lang, A. Weil; A. Cafure, G. Matera; J. Ax; E. Hrushovski; Z. Chatzidakis, L. van den Dries, A. Macintyre; S. Shelah; A. Chernikov, M. Hils; S. Anscombe, A. Fehm; A. Fehm; F. Pop; B. Birch; W. Schmidt; C. L. Siegel; F. Grunewald, D. Segal; J. P. Jones; Z.-W. Sun; J. Denef; K. H. Kim, F. Roush; T. Pheidas; C. Videla; K. Eisenträger; J. Demeyer; P. Koymans, C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; M. Bhargava, A. Burungale (arXiv 2611.16130); M. Coste, J. Ruiz, M. Shiota; M. Artin; C. Fefferman, J. Kollár; P. Novikov; W. Boone. Repository packages named in the text, in particular FineGrainedUndecidabilityICollapseTheorem and EncodingSpectraOfCylinders.
