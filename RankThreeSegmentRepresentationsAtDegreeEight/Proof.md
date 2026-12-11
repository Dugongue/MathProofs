# Rank-three segment representations at degree eight — proofs

Status: informal, not independently audited.

Throughout, (K, <) is an ordered field (ℝ and ℚ are the cases of interest). Segments, betweenness and convex hulls are taken with respect to the order. A hypergraph H = (V, E) is *linear* if two distinct hyperedges share at most one vertex.

## 0. Definitions (after Dobler–Kobourov–Mondal–Nöllenburg)

Following arXiv 2411.13985 (Section 2, opened), a **segment representation** of H over K consists of an injective map ρ : V → K² and an injective map σ from E to closed nondegenerate segments of K² such that

  ρ(v) ∈ σ(e) ⟺ v ∈ e   for all v ∈ V, e ∈ E.

It is **strict** if any two segments share at most one point. Crossings are allowed. A **line representation** is the same with lines instead of segments; for linear hypergraphs this is exactly a faithful realisation in the sense of DesarguesForcingAndTheConcurrenceWallAtThree (affine form). For e ∈ E with |e| ≥ 2 write L(e) for the line spanned by ρ(e).

## 1. Shrinking and strictness

**Lemma 1.1 (shrinking).** If H has a segment representation (ρ, σ), then τ(e) := conv ρ(e) also gives a segment representation (ρ, τ), for every hypergraph whose hyperedges have ≥ 2 vertices and lie on a line.

*Proof.* ρ(e) ⊂ σ(e) and σ(e) is convex, so ρ(e) ⊂ τ(e) ⊂ σ(e). Hence τ(e) contains every vertex of e and no other vertex. τ(e) is a nondegenerate segment since |e| ≥ 2 and ρ is injective. τ is injective because τ(e) ∩ ρ(V) = ρ(e) determines e. ∎

From now on every segment representation is assumed shrunk: σ(e) = conv ρ(e), so the endpoints of σ(e) are vertices of e.

**Lemma 1.2 (linear ⇒ strict).** Let H be linear and (ρ, σ) shrunk. Then for distinct e, f the set σ(e) ∩ σ(f) is empty or one point. In particular, for linear hypergraphs, strict and non-strict segment representability coincide.

*Proof.* Suppose σ(e) ∩ σ(f) contains two points. Then both segments lie on one line and their intersection is a nondegenerate segment I. Each endpoint of I is an endpoint of σ(e) or of σ(f), hence a vertex of e or of f; it lies in both segments, so it is a vertex of both e and f (a vertex lies in σ(g) only if it belongs to g). The two endpoints of I are distinct, so |e ∩ f| ≥ 2, contradicting linearity. ∎

## 2. Three betweenness lemmas

Let H be linear and (ρ, σ) a shrunk segment representation. We write v for ρ(v).

**Lemma 2.1 (two collinear segments).** If e ≠ f share a vertex v and L(e) = L(f), then σ(e) ∩ σ(f) = {v}, v is an endpoint of both segments, and the two segments lie on opposite sides of v.

*Proof.* By Lemma 1.2 the intersection is {v}. Both segments are nondegenerate, lie on the same line, and contain v. If v were interior to σ(e), then σ(e) would contain a neighbourhood of v in the line, and σ(f) would meet it in more than one point. So v is an endpoint of both. If both left v in the same direction they would share a nondegenerate initial piece. ∎

**Lemma 2.2 (no collinear triangle).** Let e₁, e₂, e₃ be distinct hyperedges and a, b, c distinct vertices with a ∈ e₁ ∩ e₂, b ∈ e₂ ∩ e₃, c ∈ e₃ ∩ e₁. Then L(e₁), L(e₂), L(e₃) are not all equal.

*Proof.* Suppose they are all one line M. Then a, b, c are distinct points of M, so one of them lies strictly between the other two. If b lies between a and c, then b ∈ conv{a, c} ⊂ σ(e₁), so b ∈ e₁. Then e₁ ∩ e₂ ⊇ {a, b}, contradicting linearity. The cases "a between b and c" (then a ∈ σ(e₃), so e₃ ∩ e₁ ⊇ {a, c}) and "c between a and b" (then c ∈ σ(e₂), so e₂ ∩ e₃ ⊇ {b, c}) are the same. ∎

**Lemma 2.3 (fans).** At most two distinct hyperedges containing a vertex v have the same line.

*Proof.* By Lemma 2.1 any two of them lie on opposite sides of v on that line. Three segments cannot be pairwise on opposite sides of v. ∎

## 3. Forcing gadgets survive in the segment model

**Proposition 3.1 (Desargues forcing for segments).** Let H be linear and contain the Desargues gadget D(X, Y, Z): new vertices O, P, Q, R, P′, Q′, R′ and hyperedges

  OPP′, OQQ′, ORR′, PQX, P′Q′X, QRY, Q′R′Y, RPZ, R′P′Z.

In every segment representation of H over an ordered field, X, Y, Z are collinear.

*Proof.* Pass to K³ ⊃ K² ≅ {z = 1}, with representative vectors o, p, …. We check the hypotheses used in Lemma 1.1 of the source package (steps (i)–(iv)) using only segment data.

(i) P, Q, R are not collinear. Otherwise L(PQX) = L(QRY) = L(RPZ) is the line PQR. These three hyperedges pairwise share the distinct vertices Q, R, P, which contradicts Lemma 2.2. The same argument with P′Q′X, Q′R′Y, R′P′Z shows that P′, Q′, R′ are not collinear.

(ii) O is not on the line PQ. Otherwise L(OPP′), L(OQQ′), L(PQX) are all the line PQ. They pairwise share O, Q, P, contradicting Lemma 2.2. Likewise O ∉ QR (use OQQ′, ORR′, QRY) and O ∉ RP (use ORR′, OPP′, RPZ). So o, p, q are linearly independent, and similarly o, q, r and o, r, p; with (i), o, p, q, r are in general position.

(iii) P′ lies on L(OPP′) = OP and P′ ≠ O, P (ρ is injective). So p′ = p + a·o with a ≠ 0, after scaling. Similarly q′ = q + b·o and r′ = r + c·o with b, c ≠ 0.

(iv) L(PQX) ≠ L(P′Q′X). Otherwise P′ ∈ PQ. But P′ ∈ OP, and OP ∩ PQ = {P} because O ∉ PQ. So P′ = P, a contradiction. Hence X is the meet of the distinct lines PQ and P′Q′. Writing x = αp + βq = γp′ + δq′ = γp + δq + (γa + δb)o and using independence of o, p, q, we get x ∝ bp − aq. In the same way (using L(QRY) ≠ L(Q′R′Y), L(RPZ) ≠ L(R′P′Z), proved identically) y ∝ cq − br and z ∝ ar − cp.

(v) c(bp − aq) + a(cq − br) + b(ar − cp) = 0 is a nontrivial linear relation between representatives of the distinct points X, Y, Z. So they are collinear. ∎

**Proposition 3.2 (Pappus forcing for segments).** Let H be linear and contain the Pappus gadget with fixers p₁, …, p₆ and anchors p₇, p₈, p₉ (hyperedges p₁p₂p₃, p₄p₅p₆, p₁p₄p₈, p₁p₅p₉, p₂p₄p₇, p₂p₆p₉, p₃p₅p₇, p₃p₆p₈; Dobler–Kobourov–Mondal–Nöllenburg, Definition 1). In every segment representation the anchors are collinear.

This is Theorem 1 of arXiv 2411.13985 (stated there for strict and non-strict segment representations, by reference to Pappus' theorem). We record the degenerate cases explicitly. Let l = L(p₁p₂p₃) and m = L(p₄p₅p₆).

*Proof.* Case l = m. Every remaining hyperedge contains one of p₁, p₂, p₃ and one of p₄, p₅, p₆, two distinct points of l, so it lies on l. All nine points are on l and the claim holds.

Case l ≠ m. No fixer lies on the other line:
- p₄ ∈ l: then p₁p₄p₈, p₂p₄p₇ and p₁p₂p₃ all lie on l and pairwise share p₄, p₂, p₁. Lemma 2.2.
- p₅ ∈ l: use p₁p₅p₉, p₃p₅p₇, p₁p₂p₃ (shared p₅, p₃, p₁). p₆ ∈ l: use p₂p₆p₉, p₃p₆p₈, p₁p₂p₃.
- p₁ ∈ m: use p₁p₄p₈, p₁p₅p₉, p₄p₅p₆. p₂ ∈ m: use p₂p₄p₇, p₂p₆p₉, p₄p₅p₆. p₃ ∈ m: use p₃p₅p₇, p₃p₆p₈, p₄p₅p₆.

So p₁, p₂, p₃ are distinct points of l ∖ m and p₄, p₅, p₆ distinct points of m ∖ l. The lines p₂p₄ and p₃p₅ are distinct (the first meets l only in p₂), so p₇ = p₂p₄ ∩ p₃p₅; likewise p₈ = p₁p₄ ∩ p₃p₆ and p₉ = p₁p₅ ∩ p₂p₆. Pappus' theorem over the field K gives collinearity of p₇, p₈, p₉. ∎

## 4. Relays survive

**Lemma 4.1.** Let h and r be lines carrying distinct vertices H₁, …, H₄ ∈ h and R₁, …, R₄ ∈ r, and let Z be a vertex with four distinct hyperedges {Z, H_k, R_k}. In a segment representation of a linear H: Z ∉ h, Z ∉ r, h ≠ r, and R_k is the image of H_k under the perspectivity h → r with centre Z.

*Proof.* If Z ∈ h then L({Z, H_k, R_k}) = ZH_k = h for all k, so four distinct hyperedges through Z share a line, contradicting Lemma 2.3. Likewise Z ∉ r (via R_k). If h = r, then L({Z, H_k, R_k}) contains the distinct points H_k, R_k of h, so equals h and contains Z, contradicting Z ∉ h. Finally R_k lies on the line ZH_k and on r, and ZH_k ≠ r, so R_k = ZH_k ∩ r. ∎

## 5. The theorem

Let T_F be the scheme of DesarguesForcingAndTheConcurrenceWallAtThree, §2: rays of the degree-4 construction of BoundedDegreeConcurrenceUniversality kept as declared 3-point lines, every line of size ≥ 4 replaced by a virtual line made of chained Desargues gadgets. As a hypergraph, T_F is linear, 3-uniform, and every vertex has degree ≤ 8 (source, §2).

**Theorem 5.1.** For every ordered field (K, <) and every finite F ⊂ ℤ[x₁, …, x_n], the following are equivalent:
1. T_F has a segment representation over K;
2. T_F has a strict segment representation over K;
3. T_F has a line representation (faithful realisation) over K;
4. F has a common zero in K^n.

*Proof.* (2) ⇒ (1) is trivial. (1) ⇒ (2) is Lemma 1.2 after shrinking.

(1) ⇒ (4). Take a shrunk segment representation. By Proposition 3.1 each Desargues gadget makes its three targets collinear; consecutive triples of a chain share two distinct points, so every virtual line of T_F is a genuine line through its (distinct) points. Every port is therefore an ordered quadruple of distinct collinear points, every multiplication line forces its product relation, and by Lemma 4.1 every relay acts by perspectivities at both centres. This is exactly the input to step 3 of Lemma 2.1 of the source package, which yields a zero of F via the value program of BoundedDegreeConcurrenceUniversality (its Lemma 2.1). None of these steps used the absence of further vertices on the line of a declared hyperedge; only Lemmas 2.1–2.3 above were needed to replace the "distinct declared lines" arguments.

(4) ⇒ (3). Lemma 2.2 of the source package gives a faithful realisation over the infinite field K in P²(K). Since K is infinite, some line of P²(K) avoids the finitely many points, and we use it as the line at infinity to obtain an affine faithful realisation.

(3) ⇒ (2). Put σ(e) = conv ρ(e). It lies on the declared line of e, which contains no other vertex; so σ(e) contains exactly the vertices of e. Two segments on distinct declared lines meet in at most one point. ∎

**Corollary 5.2 (complexity).**
- Over ℝ: deciding whether a linear 3-uniform hypergraph of maximum degree 8 has a segment representation (equivalently, a strict one) is ∃ℝ-complete. Membership: by Lemma 1.1 it suffices to place the vertices; "v ∈ conv ρ(e)" is an existential condition (convex coefficients) and "v ∉ conv ρ(e)" is existential (a strictly separating affine functional), injectivity is a set of inequations. Hardness: Theorem 5.1 with Theorem A of the source.
- Over ℚ (segments with rational endpoints): Σ⁰₁-complete, by the same reduction and Corollary 1 of the source (Bhargava–Burungale).
- Over every ordered field: Th_∃⁰(K) ≤ Seg₃,₈(K, <) ≤ Th_∃(K, <) (existential theory of the ordered field), uniformly.

**Remark 5.3 (degree 7).** MinimalCollinearityForcingGadgets (Theorem 3.2) lowers the degree bound of the line version from 8 to 7 by a different schedule of forcing gadgets on the multiplication lines. If that schedule uses only Desargues and Pappus gadgets with relays as above, then Propositions 3.1–3.2 transfer it verbatim and degree 7 holds for segments. We have not re-checked that schedule; degree 7 is stated as "modulo MinimalCollinearityForcingGadgets, Thm 3.2".

## 6. What this does not cover

- The dual side (every vertex of degree 3, hyperedges of size ≤ 8) for segments: point–line duality does not preserve segments, and the dual Desargues gadget would need its own betweenness analysis.
- Crossing-free representations (Dobler–Kobourov–Mondal–Nöllenburg, Table 2; open for lines).
- Rank 3 and degree 3 together (geometric 3-configurations; Pisanski's question, compendium CG-Open15).
