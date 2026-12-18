# Subgroup membership, identity, group and freeness problems in Artin and braid groups after Kazachkov's pentagon theorem

Audited repository notes:

- **ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups** (an equivalence for every Artin group on a finite labelled graph: decidable subgroup membership, coherence, effective coherence, and a graph condition; otherwise a fixed finitely generated subgroup with c.e.-complete membership).
- **SemigroupFreenessIsUndecidableForPositivePureFourBraids** (semigroup freeness for a fixed number of positive pure 4-braids of equal exponent sum is co-c.e.-complete).
- **IdentityAndGroupProblemsAreUndecidableInFourStrandBraids** (identity and group problems are c.e.-complete in B_n and P_n for n >= 4).

All three rest on I. Kazachkov, *The membership problem for right-angled Artin groups and mapping class groups*, arXiv 2611.37215 (below: Kazachkov). Other sources: R. D. Gray and C.-F. Nyberg-Brodda, *Membership problems in braid groups and Artin groups*, arXiv 2409.11335 (below: GNB); S.-K. Ko and I. Potapov, *Composition problems for braids: membership, identity and freeness*, arXiv 1707.08389 (below: KP); K. Jankiewicz and K. Schreve, *Right-angled Artin subgroups of Artin groups*, arXiv 2010.06046 (below: JS); T. Koberda, *Right-angled Artin groups and a generalized isomorphism problem for finitely generated subgroups of mapping class groups*, arXiv 1007.1118 (below: Koberda); I. Kapovich, R. Weidmann, A. Miasnikov, *Foldings, graphs of groups and the membership problem*, arXiv math/0302206 (below: KWM).

Conventions. A(Γ) is the Artin group of a labelled simple graph Γ; vertices are generators, an edge with label m >= 2 imposes the alternating relation of length m, a missing edge imposes nothing. An edge is *heavy* if its label is at least 3. R_m = A(C_m) is the right-angled Artin group (RAAG) of the m-cycle; R_4 = F_2 x F_2. B_n is the braid group, P_n its pure subgroup, σ_1,...,σ_{n-1} the Artin generators, Δ_n^2 the full twist. For a group G and finite X ⊂ G: *subgroup membership* asks g ∈ ⟨X⟩; the *identity problem* asks whether 1 is a nonempty product of elements of X; the *group problem* asks whether the semigroup X^+ is a group.

---

## Audit verdict

| Note | Verdict |
|---|---|
| ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups | **CONFIRMED**, conditional on Kazachkov (whose proofs I checked, see A.1). The equivalence of conditions 2 and 4 is **KNOWN** (C. McA. Gordon, *Artin groups, 3-manifolds and coherence*, Bol. Soc. Mat. Mexicana 10 (2004), Theorem 1.1, together with Wise's incoherence of type H_3); the note says so. The equivalence with condition 1 and the hardness statement are new relative to all supplied sources (GNB, end of Section 4, states that the classification of Artin groups with decidable subgroup membership is unknown). One citation precision (A.2, step S10). |
| SemigroupFreenessIsUndecidableForPositivePureFourBraids | **CONFIRMED**, conditional on Kazachkov and Koberda Theorem 1.1. KP leave freeness in B_4 open (KP, table in Section 1 and Conclusion). Section 5 (bilinear families) depends on an external repository theorem not audited here; it is not needed for the main theorem. |
| IdentityAndGroupProblemsAreUndecidableInFourStrandBraids | **CONFIRMED**, conditional on Kazachkov and Koberda Theorem 1.1. GNB (Section 3, discussion after their theorem on B_4, and end of Section 4) and KP state these problems open for B_4. Same remark on the bilinear paragraph. |

**Position of B_4.** B_4 = A(A_3) is the Artin group of the triangle with labels 3, 3, 2. Its unique maximal clique contains two heavy edges, so condition 4 fails and the classification puts B_4 on the **undecidable** side. This is consistent with everything known: B_4 contains no F_2 x F_2 (Akimenkov 1991, quoted in KP Section 1 and GNB Section 3), and the obstruction the note actually uses is R_5, which contains no F_2 x F_2 either (a RAAG contains F_2 x F_2 iff its graph has an induced square). B_4 contains R_5 (JS Theorem 1.2 for type A_3; New result 1 below gives a self-contained proof with explicit generators). Hence, granting Kazachkov, **subgroup membership in B_4 is undecidable, with a fixed finitely generated free subgroup whose membership is c.e.-complete**. This answers the question GNB leave open at the end of their Section 4 ("it remains open whether the braid group B_4 has decidable subgroup membership problem"). The argument is complete; see New result 1.

### A.1 The input: what Kazachkov proves

Statements used (numbering of the TeX source: theorem counter per section):

- Theorem 2.1 (from Sapir, Theorem 2.3(a)): for every c.e. X ⊆ N there is a deterministic two-counter machine whose run from (1, 2^m, 0) reaches (0,0,0) iff m ∈ X.
- Proposition 3.3: finitely many progression rules (α_i, p_i, β_i, q_i), p_i, q_i > 0, with pairwise disjoint source progressions α_i + p_i Z, and an injective computable encoding E with E(ξ) ~ E(η) iff the machine reaches the terminal configuration η from ξ. Here ~ is connectivity in the undirected graph on Z with edges {α_i + p_i k, β_i + q_i k}.
- Proposition 4.1: in P = A(path a-b-c-d), U = ⟨z_0,...,z_r, w_1,...,w_r⟩ with z_i = a^i b^{p_i} c^{-q_i} a^{-i}, w_i = a^i b^{α_i} c^{-β_i} d^{-i}, z_0 = bc^{-1} is free on these generators, and U b^n L = U b^m L iff n ~ m, where L = ⟨a, d⟩.
- Proposition 5.1: in the centralizer extension K̂ = ⟨K, e | e centralizes S⟩, g e g^{-1} ∈ ⟨V, e⟩ iff g ∈ VS.
- Proposition 6.1: if t lies in no source progression, U_t = b^{-t} U b^t meets L trivially and H = ⟨U_t, e⟩ is free of rank 2r+2.
- Theorem 1.5: in R_5 = ⟨P, e | [e,a] = [e,d] = 1⟩, b^{-k} e b^k ∈ H iff t - k ~ t; undecidable. Theorem 7.2: the same for R_N, N >= 6, via chains of cylinders.

Check. I read Sections 2 to 7 line by line.
- Proposition 3.3: the table of rules is correct; source domains at one state are disjoint because determinism allows at most one increment or a zero/nonzero pair on one counter; f(E(ξ)) = E(δ(ξ)) by the divisibility tests 2 | N, 3 | N. The sink lemma (component of a sink in the graph of a partial function is its forward basin) is correct: adjacent vertices have eventually equal forward orbits, a relation that is transitive, and the only forward orbit through t is {t}.
- Proposition 4.1: the square complex Y (planes Π_A in (b,a), Π_D in (d,c), cylinders R^2_{b,c}/Z(p_i, -q_i)) maps to the Salvetti complex X of P. Link check at every vertex type: plane vertex off attaching lines (two labels), attaching-line vertex (b,a,c or d,c,b), crossing vertex in a cylinder (a,b,c,d). In each case each signed label occurs once and the squares present are exactly a-b, b-c, c-d, the commuting pairs. So Y → X is a local isometry and π_1(Y) embeds (Haglund-Wise Lemma 2.11). The rank count 2r+1 by attaching Π_D along r+1 disjoint lines is correct. In the double coset argument the paper uses that "the preimage of Y is convex"; this needs the preimage of Y in the universal cover of X to be connected. It is: Y ⊂ X_U induces an isomorphism on π_1, so the preimage of Y under the universal covering of X_U is the universal cover of Y, which is convex. With this one-line addition the argument (a freely reduced word in a, d labels a combinatorial geodesic, hence stays in the convex subcomplex) is complete.
- Lemma 4.2 and Proposition 6.1: a-lines lie in Π_A and d-lines in Π_D, and a-line λ_n meets d-line μ_m exactly at v_n (when m = n) and at one rule intersection per rule pairing n with m. Correct.
- Proposition 5.1: correct (Britton's lemma; ⟨V, e⟩ = V *_{V∩S} (V∩S x ⟨e⟩) embeds since reduced words stay reduced).
- Section 7: the paper says "just as in Section 4, one can show". I checked the needed facts: at a vertex on the line where C_{i,j} (labels c_{j-1}, c_j) is glued to C_{i,j+1} (labels c_j, c_{j+1}) the link contains c_{j-1}, c_j, c_{j+1} with squares exactly for the commuting pairs (c_{j-1} and c_{j+1} do not commute), so the local isometry holds; each transfer cylinder R^2/Z(1,-1) identifies parameter m on its horizontal line with parameter m on its vertical line, so the incidence relation (7.1) is exactly the rule relation; the rest of Section 4 and Proposition 6.1 apply verbatim.

Conclusion: the pentagon theorem is a complete proof; the longer cycle theorem is complete after the routine checks just listed. The reduction m ↦ k(m) = t - E(1, 2^m, 0) is computable, so for X c.e.-complete the membership problem of the fixed subgroup is c.e.-complete under many-one reductions. All three notes use Kazachkov within these hypotheses (disjoint source progressions, t a sink; the braid notes re-derive the needed facts for their own rule lists, which satisfy the hypotheses, see B and C).

### A.2 ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups: step table

Condition 4 of the note: Γ (edges = finite labels) is chordal, each maximal clique contains at most one heavy edge, and each heavy edge lies in only one maximal clique.

| Step | Verdict | Reason |
|---|---|---|
| S1 Statement; membership is c.e. in a finitely presented group | correct | Enumerate words in the subgroup generators and consequences of relators. |
| S2 Induced cycle of length k >= 4 gives R_{k+h} (h = heavy edges on the cycle) | correct | The cycle parabolic (van der Lek) has no spherical triple, so it is locally reducible; JS Theorem 1.1 (N = 2) embeds the RAAG of equation (1.1) of JS; its commutation graph on vertices and heavy edges is the cycle with each heavy edge subdivided once (a heavy edge commutes with a third vertex only through a triangle). |
| S3 Two heavy edges sharing a vertex in a clique | correct | Restrict to the triangle. Nonspherical: JS Theorem 1.1; spherical (types A_3, B_3, H_3, the only rank 3 spherical types with two heavy edges): JS Theorem 1.2 (Generalized Tits Conjecture for all spherical types except E_n). Discarding the generator of the whole triple is passing to an induced subgraph of the RAAG graph, which gives a subgroup. Result: R_5 (two heavy edges) or R_6 (three, nonspherical only). |
| S4 Two disjoint heavy edges in a clique | correct | All cross labels are 2 (otherwise S3 applies), so the parabolic is A(I_2(m)) x A(I_2(m')), containing F_2 x F_2 (Crisp-Paris: squares of the two generators of a dihedral Artin group with label >= 3 freely generate). |
| S5 A heavy edge uv in two maximal cliques C, C' | correct | Pick x ∈ C, y ∈ C' nonadjacent; then x, y ∉ C ∩ C'. Labels xu, xv, yu, yv are 2 because C and C' contain only the heavy edge uv (S3, S4 excluded). The parabolic on {u,v,x,y} is A(I_2(m_{uv})) x F(x,y) ⊇ F_2 x F_2. |
| S6 Droms: R_m (m >= 4) incoherent, hence 2 ⇒ 4 | correct | Known (Gordon 2004, Theorem 1.1). |
| S7 1 ⇒ 4 and hardness: Kazachkov for m >= 5, Mikhailova for m = 4 | correct | Kazachkov Theorems 1.5 and 7.2 with c.e.-complete X; Mikhailova's fibre product over a finitely presented group with c.e.-complete word problem. Membership transfers along an injective homomorphism with fixed images of generators. |
| S8 Lemma on graphs of groups (KWM) | correct | The four conditions of a benign graph of groups (KWM, Definition "benign") are verified: intersection K ∩ gD nonempty iff 1 ∈ K^{-1} g D (a rational subset), witness by enumeration; edge groups Z^d are Noetherian with decidable membership; K ∩ D computed by the ascending chain with the rational complement D \ J (a finite union of coordinate conditions after Smith normal form). KWM's membership theorem then gives decidability, and KWM's presentation theorem (part (b) of the theorem on folded A-graphs) gives effective coherence. |
| S9 Clique tree decomposition of A(Γ) for chordal Γ | correct | Standard amalgam along a clique tree; edge maps injective (free abelian into dihedral times free abelian). |
| S10 Vertex groups have decidable rational subset membership | correct; citation precision | Vertex groups are A(I_2(m)) x Z^k or Z^k. The clean citation is GNB Theorem 4.1 (every group in the class A(S), generated from rank <= 2 Artin groups by free products and direct products with Z, has decidable rational subset membership), proved from GNB Lemmas 4.2, 4.3. GNB Theorem 4.4 is the submonoid classification and also covers it, so the note's citation is not wrong. |
| S11 Section 4, effective presentations at the vertices | correct | Kernel description: for K ≤ F x Z^d with lifts ℓ_i of a basis of the free projection, K = ⟨ℓ_i⟩ x (K ∩ Z^d), and the differences generate K ∩ Z^d because a word in the ℓ_i with trivial free projection is freely trivial. Finite-index passage by Schreier rewriting is standard. |
| S12 Section 5, two exponents in F_2 x F_2 | correct | Checked: w_p = B(-p)A(p) (p ≠ 0) is a free family in Z^2 * Z^2; Britton for the centralizer extension; Higman; Mikhailova fibre product; the computation x^{i+1} y^{j+1} z y^{-(j+1)} x^{-(i+1)} ∈ H iff [z_0, w_p] = 1. The remark that one exponent alone gives only cosets is correct. The application to an external bilinear theorem is outside this report. |
| S13 Section 6, twisted RAAGs | correct | I checked the defining relations of v ↦ (v, σ_v) and the injectivity argument: on a directed edge u → v, moving u^ε across v^δ in the reading rule flips ε and fixes δ, matching x^ε y^{±1} = y^{±1} x^{-ε} in T; cancellations pull back because σ_v fixes v. The even-parity subgroups of T and R are isomorphic of finite index; v ↦ v^2 embeds R in T. |

No gap. The decidable side holds for every coherent Artin group, including those built from large-type pieces: for large type, condition 4 says Γ is a forest, which agrees with Kazachkov's Corollary (2).

### A.3 SemigroupFreenessIsUndecidableForPositivePureFourBraids: step table

| Step | Verdict | Reason |
|---|---|---|
| T1 Counter machine with a clock register; prime-power encoding n = s + MN; rules with 0 <= α_i < P_i | correct | Source domains are disjoint (one instruction per state; zero branch residues d ∈ [1, p) versus 0). Valid configurations give k >= 0 and outputs >= 0. The clock makes every rejected run injective, so the component of n_j contains no cycle (a cycle would be periodic yet share a tail with the injective forward orbit); with loops and multiplicities kept, components are trees. |
| T2 Facts 1, 2 | correct | Kazachkov Proposition 4.1 for this rule list. |
| T3 Fact 3: if the component of n is a tree then b^{-n} U b^n ∩ L = 1 | correct (new, generalizes Kazachkov Proposition 6.1) | The union of a-lines and d-lines in Y is a graph whose pattern of intersections is the bipartite incidence graph; contracting the level-zero matching gives the progression multigraph, so a tree component gives a tree of lines, which has no reduced closed path. Reduced (a,d)-loops at v_n stay in Y by convexity (A.1). |
| T4 u_{n,m} = z_i^k w_i (z_0^{-1})^m = b^n a^i d^{-i} b^{-m}, positive in the alphabet (z_0^{-1}, z_i, w_i) | correct | Verified: z_i^k w_i = a^i b^n c^{-m} d^{-i}; c commutes with d, a with b. Then x_n u_{n,m} = u_{n,m} x_m since e commutes with a, d. |
| T5 Rejection: (A, x_t, x_{n_j}) is a free basis | correct | Britton pinch between opposite stable letters needs b^{-n} v b^{m} ∈ L with v ∈ U; different indices contradict fact 2, equal indices give v = 1 by fact 3, then free reduction is contradicted. |
| T6 Distinctness, shortest ambiguity length |u|+1 | correct | Killing e shows the A-parts agree; the cumulative-product argument in the free group on (A, x_t) is valid. |
| T7 Embedding of R_5 in P_4 | correct | Koberda Theorem 1.1 on the 5-punctured sphere; lift to the 4-punctured disk by twisting (a homomorphism, disjoint curves commute in B_4); the capping homomorphism B_4 → Mod(S_{0,5}) composed with the lift is Koberda's embedding, so the lift is injective. See New result 1 for the explicit braids. |
| T8 Central padding to positive braids of equal exponent sum | correct | Twists about 2- and 3-puncture curves have exponent sums 2 and 6 per power; a power divisible by 6 suffices for multiples of 12. σ_i^{-1}Δ^2 is positive. Any relation among padded braids maps, after capping, to a relation among the unpadded images in Mod(S_{0,5}), hence in R_5; the accepting relation survives because x_{n_j}, x_t are conjugate (equal exponent sums). Equal lengths make the generators atoms, so abstract freeness equals freeness on the tuple. |
| T9 Co-c.e.-completeness, h = 2r+3 | correct | Nonfreeness is c.e. (braid word problem); reduction from the complement of a c.e.-complete set. |
| T10 Section 5 (bilinear families) | not audited (external input) | The combinatorial part (a shortest collision has |p| = |u| and one extra letter per side, hence p = u) is correct. |

### A.4 IdentityAndGroupProblemsAreUndecidableInFourStrandBraids: step table

| Step | Verdict | Reason |
|---|---|---|
| U1 Semigroup lemma: if x = u y u^{-1} with u positive then S^+(D ∪ {x}) = H; if a homomorphism ⟨H, x⟩ → Z kills H and sends x to 1 then 1 ∉ S^+ | correct | x u (y^{-1}u^{-1}y) y^{-1} = 1; second part: no x, then y-exponent sum excludes y^{-1}, and alternating blocks of positive A-words and y^{-1}(positive)^{-1}y are reduced. |
| U2 Arithmetic input | correct | As T1; no clock is needed here. |
| U3 Oriented basis for every cycle length N = s+5, telescoping identity u_{n,m} = b^n a^i d^{-i} b^{-m} | correct | Verified: the v_{i,l}^m product telescopes to g_i c_0^m c_s^{-m} g_i^{-1}; the v_{0,l}^{-m} product (descending) is c_s^m c_0^{-m}. Uses Kazachkov Theorem 7.2's basis. |
| U4 Rejected inputs: homomorphism G → V ⋊ P, V = Z[P/L], e ↦ (δ_L, 1); summing coefficients over the U-orbit of b^n L | correct | Respects [e,a] = [e,d] = 1 since L fixes the coset L; the orbit sum is a homomorphism on V ⋊ U because U permutes the orbit; it kills U and x_t exactly when U b^n L ≠ U b^t L, and sends x_n to 1. Elegant; this avoids fact 3. |
| U5 Transfer to P_4, all n >= 4 | correct | As T7; adding strands is injective. |
| U6 Upper bounds; decidability for n <= 3 | correct | Both problems are c.e.; B_3 has decidable rational subset membership (GNB Section 3). |
| U7 Bilinear paragraph | not audited (external input) | Not used by the main statement. |

---

## New results

| # | Statement | Status |
|---|---|---|
| 1 | For all large N the pure braids σ_1^{2N}, (σ_1σ_2)^{3N}, σ_2^{2N}, (σ_2σ_3)^{3N}, σ_3^{2N} generate R_5 (in this cyclic order). Hence for n >= 4, B_n and P_n contain a fixed finitely generated free subgroup with c.e.-complete membership; subgroup membership in B_n is decidable iff n <= 3. | PROVED (inputs: Kazachkov Theorem 1.5, Koberda Theorem 1.1) |
| 2 | The exponent N = 1 fails: [ (σ_1σ_2)^{-3}σ_1^2σ_2^2 , (σ_2σ_3)^{-3}σ_3^2σ_2^2 ] = 1 in B_4, while the corresponding word in R_5 is nontrivial. | PROVED |
| 3 | For a spherical-type Artin group the following are equivalent: decidable subgroup membership; decidable identity problem; decidable group problem; decidable submonoid membership; decidable rational subset membership; the Coxeter diagram has at most one edge. In the other cases there is a fixed finitely generated subgroup with c.e.-complete membership. | PROVED (inputs: Kazachkov, JS Theorem 1.2, Bell-Potapov via GNB, GNB Theorem 4.1, the audited identity note) |
| 4 | Every incoherent Artin group has undecidable identity problem and undecidable group problem. | PROVED (same inputs, plus Gordon's characterization or the audited Artin note) |

### Result 1. The pentagon RAAG in P_4 and subgroup membership in B_n

**Setting.** Let D_4 be a closed disk with four punctures 1, 2, 3, 4 on a horizontal diameter, and identify B_4 with the mapping class group of D_4 fixing the boundary pointwise, σ_i being the half twist exchanging punctures i and i+1. For a subset J of consecutive punctures let c_J be the boundary of a thin regular neighbourhood of the segment through them, and T_J the left Dehn twist about c_J. Standard identities: T_{i,i+1} = σ_i^2, T_{123} = (σ_1σ_2)^3 = Δ_3^2 and T_{234} = (σ_2σ_3)^3 (the full twist of the strands inside the curve). All five are pure braids.

**Theorem 1.** There is N_0 such that for every N >= N_0 the homomorphism φ_N: R_5 → P_4 defined on the cyclically ordered generators z_1, ..., z_5 by

z_1 ↦ T_{12}^N, z_2 ↦ T_{123}^N, z_3 ↦ T_{23}^N, z_4 ↦ T_{234}^N, z_5 ↦ T_{34}^N

is well defined and injective. Consequently:
(a) For every n >= 4, B_n and P_n contain a fixed free subgroup of finite rank whose membership problem is c.e.-complete under many-one reductions.
(b) Subgroup membership (uniform or for a fixed subgroup) in B_n is decidable if and only if n <= 3; the same holds for P_n.

*Proof.* Disjointness in D_4: c_{12} and c_{34} are disjoint; nested curves (c_{12} ⊂ c_{123}, c_{23} ⊂ c_{123}, c_{23} ⊂ c_{234}, c_{34} ⊂ c_{234}) can be chosen disjoint. Every other pair intersects: c_{12}, c_{23} (and c_{23}, c_{34}) share one puncture, and c_{123}, c_{234}, as well as c_{12}, c_{234} and c_{34}, c_{123}, split the punctures in crossing ways, so their geometric intersection number is positive. Hence the disjointness graph on the five curves is the 5-cycle c_{12} - c_{123} - c_{23} - c_{234} - c_{34} - c_{12}, and since twists about disjoint curves commute, φ_N is a homomorphism for every N.

Cap the boundary of D_4 by a once-punctured disk (new puncture 5). This gives a homomorphism κ: B_4 → Mod(S_{0,5}) with κ(T_J) the twist about the image curve. In S_{0,5} the five curves bound the pairs {1,2}, {4,5}, {2,3}, {5,1}, {3,4} respectively (the complement of {1,2,3} is {4,5}, of {2,3,4} is {5,1}), i.e. the five consecutive pairs of five points on a circle. They are pairwise non-isotopic essential curves, so the twists form an irredundant collection of Dehn twists; two such twists commute iff the curves are disjoint (Farb-Margalit, Fact 3.9), so the coincidence graph is again the 5-cycle. By Koberda Theorem 1.1 there is N_0 such that for N >= N_0 the map z_i ↦ (twist)^N is an isomorphism of R_5 onto its image. This map equals κ ∘ φ_N, so φ_N is injective.

(a) Kazachkov Theorem 1.5, applied with X a c.e.-complete set, gives a fixed free subgroup H ≤ R_5 of rank 2r+2 and a computable k(m) with m ∈ X iff b^{-k(m)} e b^{k(m)} ∈ H. Since φ_N is injective, g ∈ H iff φ_N(g) ∈ φ_N(H), and φ_N(H) is generated by fixed braids; P_4 ≤ P_n ≤ B_n by adding trivial strands. Membership is c.e. because B_n is finitely presented. 
(b) For n >= 4 use (a). B_1 is trivial, B_2 = Z, and B_3 has decidable rational subset membership (GNB Section 3; B_3 is virtually F x Z), hence decidable uniform subgroup membership; subgroups inherit this. ∎

*Remarks.* (i) The result was not stated in any supplied source: GNB list it as open; Kazachkov treats Mod(S_{0,5}) (his Theorem 1.2) but not B_4; the Artin note implies it through its classification. (ii) It also follows from JS Proposition (type A_n) and GNB's remark that B_4 contains R_5; Theorem 1 just makes the generators explicit. (iii) No F_2 x F_2 is involved, consistent with Akimenkov.

### Result 2. The exponent N = 1 is not enough

**Proposition 2.** In B_4,

[ T_{123}^{-1} T_{12} T_{23} , T_{234}^{-1} T_{34} T_{23} ] = 1,

whereas [ z_2^{-1} z_1 z_3 , z_4^{-1} z_5 z_3 ] ≠ 1 in R_5. Hence φ_1 is not injective.

*Proof.* In B_3 = ⟨σ_1, σ_2⟩, the braid relation gives (σ_1σ_2)^3 = σ_1(σ_2σ_1σ_2)σ_1σ_2 = σ_1σ_1σ_2σ_1σ_1σ_2 = σ_1^2 σ_2 σ_1^2 σ_2 = σ_1^2 σ_2^2 (σ_2^{-1}σ_1^2σ_2). Since Δ_3^2 = (σ_1σ_2)^3 is central in ⟨σ_1, σ_2⟩,

T_{123}^{-1} T_{12} T_{23} = Δ_3^{-2} σ_1^2 σ_2^2 = (σ_2^{-1}σ_1^2σ_2)^{-1} = σ_2^{-1} σ_1^{-2} σ_2.

Symmetrically, (σ_2σ_3)^3 = (σ_3σ_2)^3 = σ_3^2 σ_2 σ_3^2 σ_2 = σ_3^2 σ_2^2 (σ_2^{-1}σ_3^2σ_2), and (σ_2σ_3)^3 is central in ⟨σ_2, σ_3⟩, so T_{234}^{-1} T_{34} T_{23} = σ_2^{-1} σ_3^{-2} σ_2. The commutator of these is σ_2^{-1} [σ_1^{-2}, σ_3^{-2}] σ_2 = 1. (Geometrically these are the lantern relations; the two resulting curves around {1,3} and {2,4} are disjoint.) In R_5, z_2 and z_4 are not adjacent, so the retraction R_5 → ⟨z_2, z_4⟩ ≅ F_2 killing z_1, z_3, z_5 is a homomorphism sending the word to [z_2^{-1}, z_4^{-1}] ≠ 1. ∎

This sharpens JS Example (braids, N = 1), which uses all irreducible spherical subsets including the cone generator: the failure already occurs on the five generators of R_5.

### Result 3. Spherical-type Artin groups

For spherical type all labels are finite, so the graph of the Artin note is complete and its heavy edges are exactly the edges of the Coxeter diagram (labels >= 3).

**Theorem 3.** Let A be an Artin group of spherical type with Coxeter diagram Δ. The following are equivalent:
(i) uniform subgroup membership is decidable; (ii) the identity problem is decidable; (iii) the group problem is decidable; (iv) submonoid membership is decidable; (v) rational subset membership is decidable; (vi) Δ has at most one edge, i.e. A ≅ A(I_2(m)) x Z^k or A ≅ Z^k.
If (vi) fails, A contains a fixed finitely generated subgroup with c.e.-complete membership. In particular every irreducible spherical Artin group of rank >= 3 (types A_n (n >= 3), B_n (n >= 3), D_n (n >= 4), E_6, E_7, E_8, F_4, H_3, H_4) has all five problems undecidable, and the dihedral groups have all five decidable.

*Proof.* (vi) ⇒ (v): A(I_2(m)) x Z^k lies in the class A(S) of GNB, so GNB Theorem 4.1 applies. (v) ⇒ (i), (ii), (iii), (iv): ⟨X⟩ = (X ∪ X^{-1})^*, X^* and X^+ are rational subsets; 1 ∈ X^+ decides (ii); X^+ is a group iff x^{-1} ∈ X^+ for every x ∈ X, which decides (iii).

Not (vi) ⇒ not (i), ..., not (v). If Δ has two edges sharing a vertex, the three vertices span a connected 3-vertex subdiagram of a spherical diagram, which is spherical and therefore of type A_3, B_3 or H_3; by van der Lek the corresponding parabolic subgroup is that Artin group. A(A_3) = B_4 contains R_5 by Theorem 1, and A(B_3), A(H_3) contain R_5 by JS Theorem 1.2 (Generalized Tits Conjecture for B_n and H_3 with large N; the generators of the singletons and of the two edges span an induced 5-cycle in the RAAG of JS equation (1.1)). If Δ has two disjoint edges with no edge between them, the parabolic is A(I_2(m)) x A(I_2(m')) ⊇ F_2 x F_2. In the first case subgroup membership fails by Kazachkov Theorem 1.5 (c.e.-complete fixed subgroup), and the identity and group problems are c.e.-complete by the audited note IdentityAndGroupProblemsAreUndecidableInFourStrandBraids, whose Sections 1 to 4 apply verbatim to R_5 and transfer to any group containing R_5 (a finite subset of a subgroup is a finite subset of the group, and S^+ is the same). In the second case Mikhailova gives a fixed subgroup with c.e.-complete membership and Bell and Potapov give undecidable identity and group problems in F_2 x F_2 (as recorded in GNB, Section 3). Failure of (i) implies failure of (iv) and (v). The list of irreducible types follows because each connected diagram with at least three vertices contains a connected 3-vertex subdiagram. ∎

### Result 4. Incoherent Artin groups

**Corollary 4.** If an Artin group A(Γ) on a finite graph is incoherent, its identity problem and its group problem are undecidable; whenever A(Γ) contains R_m for some m >= 5 (for instance in every case of steps S2, S3 of the Artin note except an induced 4-cycle without heavy edges), both problems are c.e.-complete.

*Proof.* Incoherence implies that condition 4 fails (contrapositive of 4 ⇒ 3 ⇒ 2 in the Artin note, or Gordon's theorem). By steps S2 to S5 of the Artin note, A(Γ) contains R_m for some m >= 4. For m >= 5 the audited identity note (Sections 1 to 4 with s = m - 5, using Kazachkov Theorem 7.2 for m >= 6) gives c.e.-complete identity and group problems in R_m, which transfer to A(Γ). For m = 4, Bell and Potapov's undecidability in F_2 x F_2 transfers. ∎

The converse is open: the coherent group A(P_4) is the standard example where the identity problem is unknown (GNB).

---

## Enumeration-only data

Two C++ programs, each running well under one second: an exact word-problem solver for B_4 through the faithful Artin action on F_4, and a program computing a representation of B_4 over Z/(2^61 - 1) from Bigelow's Lawrence-Krammer formulas with random parameters, together with the Burau representation (braid relations verified in both).

- Exact: [T_{123}^{-N} T_{12}^N T_{23}^N, T_{234}^{-N} T_{34}^N T_{23}^N] is trivial in B_4 for N = 1 (agreeing with Proposition 2) and nontrivial for N = 2, 3. Sanity: σ_1σ_2σ_1σ_2^{-1}σ_1^{-1}σ_2^{-1} trivial, [σ_1^2, σ_2^2] nontrivial.
- Of 16 variants of the commutator (two orderings of each lantern-type product, and their inverses rewritten), both representations give the identity for 8, including Proposition 2's relation, and a non-identity matrix for the other 8 (for example [T_{123}^{-1}T_{12}T_{23}, T_{234}^{-1}T_{23}T_{34}] is nontrivial), so the order of the factors matters.
- For N = 1, 2, 3: among the 664300 freely reduced words of length 1 to 6 in z_1^{±1}, ..., z_5^{±1}, none is nontrivial in R_5 and mapped to the identity matrix by φ_N in the Lawrence-Krammer specialization. So for N = 1 the shortest kernel element of φ_1 has length > 6 (Proposition 2 gives one of length 12).

## Open questions

1. What is the least N with φ_N: R_5 → B_4 injective? Proposition 2 gives N >= 2; no kernel element of length <= 6 exists for N = 2, 3, and the lantern commutator is nontrivial for N = 2.
2. What is the least h such that semigroup freeness for h-element subsets of P_4 (or B_4) is undecidable? The audited construction gives h = 2r+3 with r the number of progression rules of a universal machine. Is freeness of 2-generator subsemigroups of B_4 decidable?
3. Can the fixed subgroup of B_4 with undecidable membership be taken free of rank 2? (Theorem 1 gives rank 2r+2.)
4. For coherent Artin groups (condition 4), are the identity and group problems decidable? The first open case is the RAAG A(P_4), equivalently its copy in B_4 generated by σ_2^2, (σ_2σ_3σ_2)^2, σ_3^2, σ_1^2 (Droms, Lewin, Servatius); GNB show that a fixed-target variant is undecidable there.
5. Is the B_4 membership problem undecidable already for subgroups generated by positive braids, as freeness is by the audited note?
