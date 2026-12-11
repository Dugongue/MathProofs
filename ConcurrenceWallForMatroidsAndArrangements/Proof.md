# The concurrence wall for matroids and line arrangements — proofs

Status: informal, not independently audited. K is an infinite field of any characteristic unless stated otherwise.

## 0. Definitions and inputs

**Matroids.** A simple rank-3 matroid M on a finite set E is given by its *lines*: subsets of E of size ≥ 3, any two meeting in at most one element. A triple is dependent iff it lies in a line. A *realisation* over K is an injective map φ : E → P²(K) whose collinear triples are exactly the dependent triples. The *degree* of an element is the number of lines containing it. The *realisation scheme* R^str(M) ⊂ (P²_ℤ)^E is cut out by det(φ_a, φ_b, φ_c) = 0 for dependent triples (closed) and by det ≠ 0 for independent triples and φ_a ∧ φ_b ≠ 0 for a ≠ b (open).

**Arrangement form.** Under projective duality a realisation of M is an arrangement of |E| distinct lines in P²(K) in which three lines are concurrent iff the corresponding elements lie in a line of M. A line of M of size k is a point of multiplicity k of the arrangement, and an element of degree d is an arrangement line through exactly d points of multiplicity ≥ 3. So "M realisable" means "the intersection lattice L(M) is realisable", and R^str(M)/PGL₃ is the moduli space of arrangements with lattice L(M).

**Line-schemes.** As in DesarguesForcingAndTheConcurrenceWallAtThree (the *source*): S = (𝒫, ℒ, I). A faithful realisation sends points to points and lines to lines of P²(K), with x_p ∈ y_ℓ ⟺ (p, ℓ) ∈ I, points pairwise distinct and lines pairwise distinct. R(S) denotes the faithful realisation scheme.

**Inputs used.**
- (I1) BoundedDegreeConcurrenceUniversality (BDCU): the masked value program Φ_F, its soundness and completeness (Lemmas 2.1, 2.2), the relay Lemma 1.1 (a relay between placed ports with equal values exists, its parameters (X, Z₁, r) range over an irreducible rational 3-dimensional family, and Z₁ and Z₂ each sweep a dense open subset of P²), and the node placement by independent generic elements of PGL₃.
- (I2) The source: Desargues gadget D(X, Y, Z) (Lemma 1.1 soundness, Lemma 1.2 completion with the parametrisation O, P free, Q ∈ PX, P′ ∈ OP; R = QY ∩ PZ, Q′ = P′X ∩ OQ, R′ = Q′Y ∩ OR; and the external genericity: new points avoid the lines of any given finite set 𝒪, new lines avoid the points of 𝒪 other than X, Y, Z), virtual lines (Cor 1.3), soundness of T_F (Lemma 2.1), with the corrections: flatten the input first (coefficients ±1, no doubling).
- (I3) MinimalCollinearityForcingGadgets Thm 3.2: on each multiplication line (A, U, P, Q, B) use gadgets on {A, U, P}, {B, U, Q}, {B, P, Q}. Then every declared line of T_F has 3 points and every point lies on 3 to 7 declared lines. That theorem is stated for Pappus or Desargues gadgets alike: it uses only that each target carries two gadget lines. **We use Desargues gadgets throughout.**
- (I4) MurphysLawAtPointDegreeThree, Theorem M (for Thm S′ only): R(T_F) ≅ PGL₃ × R₀ with R₀ → X_F = Spec ℤ[x]/(F) smooth and surjective, built as an open subscheme of a tower over the value scheme whose fibres over a value point are open in iterated bundles of rational varieties.

Every declared point of T_F has degree ≥ 3:
- gadget points have degree 3;
- centres have degree 4;
- a wire point carries ≥ 1 ray and gadget load ≥ 2;
- a relay-line point carries 2 rays and load ≥ 2;
- a multiplication-line point carries ≥ 2 rays and load ≥ 2.

T_F is a partial linear space (source §2).

**The matroid M_F.** Its elements are the declared lines of T_F. Its lines are the stars st(p) = {ℓ : (p, ℓ) ∈ I}, one for each declared point p. Each star has 3 to 7 elements, and two stars share at most one element, because two points share at most one declared line. So M_F is a simple rank-3 matroid. Every element (a declared line of T_F, with exactly 3 points, each of degree ≥ 3) lies in exactly 3 lines of M_F, and every line of M_F has ≤ 7 elements.

## 1. Duality dictionary

Call a faithful realisation of T_F **strict** if three declared lines are concurrent only when they pass through a common declared point. A concurrence of three declared lines at a point that is not a declared point is a **stray triple point**.

**Lemma 1.** M_F is realisable over K iff T_F has a strict faithful realisation over K. Moreover R^str(M_F) is isomorphic to the open subscheme U ⊂ R(T_F) where no stray triple point occurs.

*Proof.*
- (⇐) Given a strict faithful (x, y), put φ(ℓ) := y_ℓ^∗, the dual point. φ is injective because the lines are distinct. A triple of elements is collinear iff the three lines are concurrent iff (strictness) they share a declared point p iff the triple lies in st(p).
- (⇒) Given a realisation φ of M_F, put y_ℓ := φ(ℓ)^∗. For a declared point p, the ≥ 3 elements of st(p) are collinear, so their dual lines meet in one point; call it x_p.
  - Incidence: if x_p ∈ y_ℓ with ℓ ∉ st(p), then ℓ and two elements of st(p) form a collinear triple. Any line of M_F containing it contains two elements of st(p), so it is st(p), which does not contain ℓ. Contradiction.
  - Distinctness: if x_p = x_q with p ≠ q, pick ℓ ∈ st(p) ∖ st(q) (possible since |st(p)| ≥ 3 > 1 ≥ |st(p) ∩ st(q)|) and two elements of st(q). That triple is collinear, but not in any line of M_F, by the same argument.
  - Lines are distinct since φ is injective. Strictness: a concurrent triple of lines is a collinear triple of elements, hence lies in some st(p), and the concurrence point is x_p.
- *Families.* The morphism U → R^str(M_F) forgets the points and dualises the lines. Its inverse sends φ to the lines φ(ℓ)^∗ together with x_p := φ(ℓ₁) × φ(ℓ₂) for two fixed elements ℓ₁, ℓ₂ ∈ st(p). This is nonvanishing because the elements are distinct. Then ⟨x_p, y_ℓ⟩ = det(φ(ℓ₁), φ(ℓ₂), φ(ℓ)), so the incidence equations of T_F and the dependence equations of M_F generate the same ideals. Both open conditions match by the pointwise argument. ∎

So the virtual lines of T_F, which carry several declared points on an undeclared line, become points of P² where several lines of the arrangement meet without that point being an element. The matroid does not see them.

## 2. The triangle lemma

**Lemma 2.** In a faithful realisation of a line-scheme, let ℓ₁, ℓ₂, ℓ₃ be declared lines concurrent at a point z. If ℓ₁ and ℓ₂ share a declared point p, then z = x_p and ℓ₃ ∋ p is a declared incidence. Hence a stray triple point lies on three declared lines that pairwise share no declared point.

*Proof.* Distinct lines meet in one point, so z = ℓ₁ ∩ ℓ₂ = x_p. Then x_p ∈ y_{ℓ₃}, which faithfulness permits only if (p, ℓ₃) ∈ I. ∎

Call two declared lines *non-meeting* if they share no declared point. The *non-meeting graph* of a set of declared lines has an edge for each non-meeting pair. A stray triple point needs a triangle in it.

## 3. The Desargues gadget has no stray triple point

Number the nine lines of D(X, Y, Z):

| # | line | # | line | # | line |
|---|---|---|---|---|---|
| 1 | OPP′ | 4 | PQX | 7 | Q′R′Y |
| 2 | OQQ′ | 5 | P′Q′X | 8 | RPZ |
| 3 | ORR′ | 6 | QRY | 9 | R′P′Z |

The points lie on these lines as follows:
- O: 1, 2, 3; P: 1, 4, 8; Q: 2, 4, 6; R: 3, 6, 8;
- P′: 1, 5, 9; Q′: 2, 5, 7; R′: 3, 7, 9;
- X: 4, 5; Y: 6, 7; Z: 8, 9.

These account for 7·3 + 3·1 = 24 of the 36 pairs. The other 12 are the non-meeting pairs:

  1–6, 1–7, 2–8, 2–9, 3–4, 3–5, 4–7, 4–9, 5–6, 5–8, 6–9, 7–8.

**Lemma 3.** This graph has no triangle.

*Proof.* The neighbourhoods are:
- N(1) = {6, 7}, N(2) = {8, 9}, N(3) = {4, 5};
- N(4) = {3, 7, 9}, N(5) = {3, 6, 8}, N(6) = {1, 5, 9};
- N(7) = {1, 4, 8}, N(8) = {2, 5, 7}, N(9) = {2, 4, 6}.

An edge uv lies in a triangle iff N(u) ∩ N(v) ≠ ∅. Check the 12 edges:
- N(1) ∩ N(6) = ∅, N(1) ∩ N(7) = ∅;
- N(2) ∩ N(8) = ∅, N(2) ∩ N(9) = ∅;
- N(3) ∩ N(4) = ∅, N(3) ∩ N(5) = ∅;
- N(4) ∩ N(7) = ∅, N(4) ∩ N(9) = ∅;
- N(5) ∩ N(6) = ∅, N(5) ∩ N(8) = ∅;
- N(6) ∩ N(9) = ∅, N(7) ∩ N(8) = ∅. ∎

So in every faithful realisation of a scheme containing D, the nine gadget lines have no stray triple point among themselves (Lemma 2).

*Remark (Pappus).* For the Pappus gadget P(X, Y, Z) of MinimalCollinearityForcingGadgets, in its coordinates (§1.2 there), the non-meeting graph is the edge {ABC, abc} together with two triangles, {AbX, aCY, BcZ} and {aBX, AcY, bCZ}. The determinants of the covectors (0, β′, −1), (γ, 0, −1), (β, γ′, −1) and (β, 0, −1), (0, γ′, −1), (γ, β′, −1) are −ββ′ + β′γ − γγ′ and ββ′ − βγ′ + γγ′. Pappus therefore also works, at the price of two extra open conditions. With the parameters β = β′ = 1, γ = γ′ = g used there, both become g² − g + 1 ≠ 0. That is MacLane's polynomial, which is not a coincidence: these are the Möbius–Kantor closures. We use Desargues.

## 4. Strict completion

All arguments in this section are fibrewise: the value point (the frame values of all ports) is fixed, and only the geometric parameters vary. Parameter spaces are irreducible and rational. A condition "polynomial ≠ 0" that fails only on a proper closed subset is called *generic*. Finitely many generic conditions hold simultaneously at a K-point because K is infinite. To show that a closed condition C is proper on an irreducible family, it suffices to exhibit a curve in the family on which C holds at only finitely many points.

**Sliding principle.** Let f be a fixed line and let m_t be a line through a fixed point c ∉ f that runs through infinitely many members of the pencil at c as t varies. Then q_t = f ∩ m_t runs through infinitely many points of f. So for every line L ≠ f, q_t ∈ L for at most one value of m_t.

### 4.1 Relays

**Lemma 4.** Let a faithful, strict realisation of a partial scheme be given, containing the two port lines h ≠ g of a relay (as virtual lines, with their port points placed) and earlier rays. For generic relay parameters, adding the relay (rays {Z₁, H_k, R_k} and {Z₂, R_k, G_k}, k = 1..4) keeps the realisation faithful and strict.

*Proof.* Faithfulness is BDCU §4. Strictness concerns three kinds of stray triple point:
- *Two old lines and one new ray.* Let q be an old intersection point of two old declared lines. The ray Z₁H_k passes through q ≠ H_k only if Z₁ ∈ line H_kq. That is a proper condition, because Z₁ sweeps a dense open subset of P². The same holds for Z₂G_k.
- *One old line L and two new rays.*
  - The Z₁-rays pairwise meet at Z₁, the Z₂-rays at Z₂, and Z₁-ray k meets Z₂-ray k at R_k. These are new declared points, and they avoid old lines by faithfulness. So by Lemma 2 only the pairs (Z₁-ray k, Z₂-ray j) with j ≠ k remain. They meet at q_{kj}.
  - Fix X and Z₁ and rotate r about X. Then R_j = Z₁H_j ∩ r runs over the line Z₁H_j. G_j ∉ Z₁H_j generically, so the Z₂-ray G_jR_j turns about G_j through infinitely many lines. Also G_j ∉ Z₁H_k generically.
  - By the sliding principle with f = Z₁H_k, q_{kj} ∈ L for only finitely many r, unless L = Z₁H_k. That is impossible, since L is old and Z₁ lies on no old line.
- *Three new rays.* Among the eight rays, any two Z₁-rays meet and any two Z₂-rays meet, so a pairwise non-meeting triple does not exist. ∎

### 4.2 Desargues gadgets

**Lemma 5.** Let a faithful, strict realisation of a scheme S be given, with distinct collinear declared points X, Y, Z, of which no two lie on a common declared line of S. For generic gadget parameters, S + D(X, Y, Z) is faithful and strict.

*Proof.* Faithfulness is source Lemma 1.2, applied with 𝒪 = all points and lines of S together with **all intersection points of pairs of declared lines of S** (a finite set).
- *Two old lines and one new line.* An old double point q ∉ {X, Y, Z} is in 𝒪, so it avoids every new line (Lemma 1.2). If q ∈ {X, Y, Z}, the concurrence is at a declared point.
- *Three new lines.* Lemma 3.
- *One old line L and two new lines.*
  - If the two new lines meet at a new gadget point, that point avoids L (Lemma 1.2).
  - If they meet at a target, say X, then L ∋ X is a declared incidence, and the concurrence is at a declared point.
  - Otherwise the pair is one of the 12 non-meeting pairs of §3. Use the parametrisation of source Lemma 1.2 and the sliding principle:
    - *Pairs 1–6, 2–8, 3–4.* Fix P and Q, hence R and the lines 4 = PQ, 6 = QR and 8 = RP. Move O generically, letting P′ follow on OP. Line 1 = OP turns about P, line 2 = OQ about Q, and line 3 = OR about R. By faithfulness P ∉ line 6, Q ∉ line 8 and R ∉ line 4. So the intersections slide along the fixed lines 6, 8, 4.
    - *Pairs 1–7, 2–9, 3–5, 4–7, 4–9, 5–6, 5–8, 6–9, 7–8.* Fix O, P and Q, so lines 1, 2, 3, 4, 6, 8 are fixed. Move P′ along OP.
      - Line 5 = P′X turns about X, since X ∉ OP.
      - Q′ = P′X ∩ OQ moves along OQ (the perspectivity from X), so line 7 = Q′Y turns about Y, since Y ∉ OQ.
      - Line 9 = P′Z turns about Z, since Z ∉ OP.
      - In each listed pair one line is fixed and the other turns about a centre that is not on the fixed line. The required non-incidences are Y ∉ 1, Z ∉ 2, X ∉ 3, Y ∉ 4, Z ∉ 4, X ∉ 6, X ∉ 8, Z ∉ 6 and Y ∉ 8, all of which faithfulness guarantees.
    - The old line L is not the fixed new line. So in each case the intersection lies on L for only finitely many parameter values on the curve, and the condition is proper. ∎

### 4.3 The strict realisation

**Proposition 6.** If F has a zero in K, then T_F has a strict faithful realisation over K, and M_F is realisable over K. More precisely, for every point s of the value scheme Sol with residue field κ, the strict locus is a nonempty open subset of the fibre over s, base-changed to κ̄.

*Proof.* Build in the order of BDCU and the source:
1. Place the nodes (wires and multiplication lines, now virtual) by independent generic projectivities. No declared line exists yet, so the configuration is strict.
2. Add the relays one at a time (Lemma 4).
3. Add the Desargues gadgets one at a time (Lemma 5). Their targets are three points of one virtual line, and no two of them lie on a common declared line. This is a combinatorial fact about T_F: a ray contains one port point, one relay-line point and a centre, which lie on three different virtual lines (or on none), and a gadget line contains exactly one target.

The result is faithful (source Lemma 2.2) and strict. Lemma 1 gives the matroid realisation. Every step is fibrewise, so the second claim follows: the fibre is irreducible (I4), and the strict conditions are generic on it. ∎

## 5. Theorems

**Theorem S.** For every infinite field K, the following are polynomial-time many-one equivalent, by reductions independent of K:
- (a) realisability over K of simple rank-3 matroids in which every element lies on exactly 3 lines and every line has at most 7 elements;
- (b) realisability over K of the intersection lattice of a line arrangement in which every line passes through exactly 3 points of multiplicity ≥ 3, all multiplicities being ≤ 7;
- (c) Th_∃⁰(K).

*Proof.*
- (a) ⟺ (b) is duality.
- Membership in (c): a realisation is a witness for an existential sentence with integer coefficients (determinants = 0, determinants ≠ 0 by Rabinowitsch, distinctness as a disjunction of nonzero minors).
- Hardness: flatten the sentence to a system F (source CORRECTIONS §1) and output M_F, which is polynomial in |F|. If M_F is realisable, then by Lemma 1 T_F is faithfully realisable, so F has a zero (source Lemma 2.1). If F has a zero, M_F is realisable (Proposition 6). ∎

**Theorem S′ (Murphy's law, strict).** For every flattened F, the realisation scheme R^str(M_F) is isomorphic to PGL₃ × U₀, where U₀ → X_F is smooth and surjective. Consequently every singularity type of a finite-type ℤ-scheme occurs on:
- (i) the realisation space modulo PGL₃ of a simple rank-3 matroid with every element on exactly 3 lines of ≤ 7 points;
- (ii) the corresponding thin Schubert cell Gr_M ⊂ Gr(3, n);
- (iii) the moduli space of line arrangements with the corresponding intersection lattice.

*Proof.*
- By Lemma 1, R^str(M_F) ≅ U, which is open and PGL₃-stable in R(T_F) ≅ PGL₃ × R₀ (I4). So U ≅ PGL₃ × U₀ with U₀ ⊂ R₀ open.
- U₀ → X_F is the restriction of a smooth morphism to an open set, hence smooth.
- It is surjective: by Proposition 6, every fibre of R₀ over a point of Sol, hence over every point of X_F (I4: Sol → X_F is surjective), meets U₀ after passing to κ̄.
- (ii) Let V_M ⊂ A^{3×n} be the open subscheme of matrices with matroid M. Then V_M → Gr_M is a GL₃-torsor and V_M → R^str(M) is a G_m^n-torsor. Both are smooth and surjective, so Gr_M and R^str(M) have the same singularity types.
- (iii) is (i) read through duality.
- For an arbitrary pointed finite-type ℤ-scheme (Y, y), argue as in MurphysLawAtPointDegreeThree Cor M′: take an affine neighbourhood, present it as X_F with F flattened, and choose a point of U₀ over y. ∎

The construction is characteristic-free. The only new conditions are the sliding conditions of §4, which are non-identities over every field.

## 6. Corollaries

**S.1.** Over ℚ (and totally real number fields), (a) is Σ⁰₁-complete, by Bhargava–Burungale (arXiv 2611.16130). Over ℝ, (a) is ∃ℝ-complete. This refines the ∃ℝ-completeness of rank-3 matroid realisability (Kim–de Mesmay–Miltzow, arXiv 2301.03221, abstract read) to element degree exactly 3 and line size ≤ 7. Over every field, the field-by-field table of FieldClassificationOfTheConcurrenceWallAtThree transfers verbatim, because the reduction is the same.

**S.2 (many Galois-conjugate components).**
- Let F be a flattening of the cyclotomic polynomial Φ_m. Over ℂ, X_F is reduced and consists of φ(m) points.
- U₀ → X_F is smooth, hence open. Its fibre over each ℂ-point is a nonempty open subset of an irreducible iterated bundle of rational varieties (I4), hence connected. So U₀(ℂ), and the moduli space of arrangements with lattice L(M_F), has exactly φ(m) connected components, one over each primitive m-th root of unity.
- Since M_F is defined over ℚ, Aut(ℂ) permutes the components through its action on the roots, that is, through Gal(ℚ(ζ_m)/ℚ), simply transitively.
- By Randell's lattice-isotopy theorem (cited by name, not opened), the topology of the complement is constant on each component. Whether it differs between components is open.

**S.3.** The strict wall is exactly at 3. With every element on ≤ 2 lines, every simple rank-3 matroid is realisable over every infinite field, and its realisation space is smooth, irreducible and rational (RealisationSpacesBelowTheConcurrenceWall, Thm B).

## 7. What is most likely wrong

- The inherited completeness of BDCU and the scheme-theoretic tower of MurphysLawAtPointDegreeThree, both unaudited.
- Lemma 4 uses "G_j ∉ Z₁H_k for generic Z₁". That holds because Z₁ sweeps an open set and G_j ≠ H_k, ports on different lines being disjoint. It also uses that rotating r about X moves R_j through infinitely many points of Z₁H_j. That holds because r ranges over the pencil at X and X ∉ Z₁H_j generically.
- Lemma 5 assumes that targets on a virtual line share no declared line. This holds in T_F as argued in Prop 6; the proof of Lemma 5 does not actually use it beyond faithfulness.
- Ray points: a wire point H_k lies on its wire (virtual) and on rays; the corresponding R_k lies on the relay line (virtual). If some construction step ever placed two points of one virtual line on a common ray, the argument would need revisiting. BDCU's relays never do, because Z₁ ∉ h and Z₁ ∉ r.
