# Partial planes in finite Desarguesian planes — proofs

Status: informal, not independently audited.

## 0. Definitions

A **partial linear space** (PLS) Γ = (𝒫, ℒ, I) is a finite incidence structure in which two distinct points lie on at most one common line (equivalently, two distinct lines share at most one point). An **embedding** of Γ in a projective plane π is a pair of injections 𝒫 → points(π) and ℒ → lines(π) that preserves incidence. It is **strong** if it preserves incidence in both directions (P ∈ ℓ ⟺ φ(P) ∈ φ(ℓ)). In the language of our earlier packages, a strong embedding in P²(K) is a faithful realisation.

**Erdős' question (EQ).** Does every finite PLS embed in a finite projective plane? It is open. G. E. Moorhouse (slides "Embedding finite partial linear spaces in finite projective planes" and "On the complexity of embedding configurations in finite planes", opened) records it as open and proves:
- the weak and strong versions of EQ are equivalent, via saturation: a PLS is *saturated* if no flag can be added without a 4-cycle in the incidence graph, every finite PLS embeds strongly in a finite saturated PLS, and an embedding of a saturated PLS is automatically strong;
- for every d, some finite PLS embeds in no André plane of dimension d over its kernel;
- finding an embedding in a finite classical plane is at least as hard as factoring;
- the least q with an embedding in PG(2, q) can be doubly exponential in the size of Γ.

He also asks for a good criterion for embeddability in a finite Desarguesian plane, and whether some finite PLS embeds in no translation net of dimension 2 over its kernel.

## 1. The exact equivalence

Let 𝓛 be the two-sorted language with an incidence relation and equality. For a class 𝒦 of projective planes, let Sat_∃(𝒦) be the set of existential 𝓛-sentences true in at least one member of 𝒦.

**Proposition 1.1.** An existential sentence ∃x̄ φ(x̄) belongs to Sat_∃(all projective planes) iff some complete diagram of the witnesses satisfies φ and is a PLS. A complete diagram is a choice of which witnesses are equal and which incidences hold among them. This is decidable in NP, and NP-hard.

*Proof.* (⇒) Witnesses in a plane, with their induced incidence, form a PLS satisfying φ. (⇐) Add a quadrangle disjoint from the diagram. By Hall's free closure, every PLS embeds strongly in a projective plane (Moorhouse, first slide deck, "Theorem. Every PLS is strongly embeddable in an infinite projective plane. Proof: use free closure"). The witnesses then satisfy the complete diagram, hence φ. Guessing the diagram is the NP certificate. Letting atoms "p_i ∈ ℓ_j" encode Boolean variables gives NP-hardness. ∎

**Theorem 1.2 (EQ as a statement about existential theories).**
EQ ⟺ Sat_∃(finite planes) = Sat_∃(all planes).

*Proof.* The inclusion ⊆ always holds. (⇒) If ∃x̄φ is true in some plane, a PLS diagram satisfying φ embeds strongly in a finite plane (EQ in its strong form, Moorhouse's equivalence), so the sentence is true there. (⇐) For a finite PLS Γ, write its strong diagram as an existential sentence: all incidences, all non-incidences, all distinctness. It is true in some plane by Prop. 1.1, hence in a finite plane, which yields a strong embedding. ∎

**Proposition 1.3 (the free-plane form of the statement is false; corrected form).** Let π_n (4 ≤ n ≤ ω) be the free projective planes.
(a) A finite PLS embeds strongly in π_n iff it is *open*, i.e. it has no nonempty subconfiguration in which every element is incident with ≥ 3 elements of the subconfiguration. Hence Th_∃(π_n) is the set of existential sentences that admit an open PLS diagram.
(b) The statement "Th_∃(finite planes) = Th_∃(free planes)" is false in both readings. In the reading "true in some finite plane", the sentence describing the Fano plane PG(2, 2) strongly is in Sat_∃(finite planes) but not in Th_∃(π_n), because the Fano plane is not open. In the reading "true in all finite planes", the sentence "there are 5 points with no 3 collinear" is in Th_∃(π_n) but fails in PG(2, 2).
(c) Corrected form: EQ restricted to open PLS ⟺ Th_∃(π_4) ⊆ Sat_∃(finite planes). EQ itself is (c) together with EQ for PLS that contain a confined subconfiguration.

*Proof.* (a) is Theorem 1.2 of our FreePlanesHaveNoConcurrenceWall. It uses Hall's theorems as recalled in Hyttinen–Paolini (arXiv 1811.03351, opened): Definition 2.9 (open), Fact 2.10 (free ⇒ open; open and finitely generated ⇒ free), Fact 2.13 (finite open partial planes are HF-constructible), Fact 2.8 (free planes contain one another). Openness passes to subconfigurations, which gives "only if". (b) The Fano plane is a closed configuration (every element on 3 others). PG(2, 2) has no 5-arc, since an arc in PG(2, q) with q even has at most q + 2 = 4 points. In π_n, the PLS consisting of 5 points and their 10 joining lines (two points per line) is open, so by (a) it embeds strongly, which gives 5 points with no 3 collinear. (c) follows from (a) as in Theorem 1.2. ∎

## 2. Finite Desarguesian planes: a criterion and decidability

For a finite PLS Γ define the ideal I_Γ ⊂ ℤ[X]. Its variables are a vector x_P of 3 variables for each point, y_ℓ for each line, and auxiliary vectors and scalars. Its generators are:
- x_P·y_ℓ for every flag (P, ℓ);
- z_{Pℓ}·(x_P·y_ℓ) − 1 for every antiflag;
- w_{PP′}·(x_P × x_{P′}) − 1 for every pair of distinct points (this also forces x_P ≠ 0), dually for lines, and u_P·x_P − 1 if Γ has a single point (dually for a single line).

**Lemma 2.1.** For every field K, the K-points of V(I_Γ) map onto the strong embeddings of Γ in P²(K).

*Proof.* A K-point gives nonzero vectors with pairwise non-proportional point vectors and line vectors, and with x_P·y_ℓ = 0 exactly on flags. Conversely, choose representatives of an embedding. A nonzero vector x × x′ admits w with w·(x × x′) = 1, and a nonzero x·y admits z with z(x·y) = 1. ∎

**Theorem 2.2 (criterion).** For a finite PLS Γ the following are equivalent:
(i) Γ embeds strongly in PG(2, q) for some prime power q;
(ii) Γ embeds strongly in P²(K) for some commutative field K;
(iii) 1 ∉ I_Γ.

Moreover the set of characteristics of fields K as in (ii) is either all primes except finitely many (exactly when Γ embeds strongly in P²(ℂ)) or a finite set of primes.

*Proof.* (i) ⇒ (ii): trivial.
(ii) ⇒ (iii): a K-point is a ring homomorphism ℤ[X]/I_Γ → K, so this ring is nonzero.
(iii) ⇒ (i): A = ℤ[X]/I_Γ is a nonzero finitely generated ℤ-algebra. Take a maximal ideal m. Then A/m is a field that is finitely generated as a ring, hence finite (the general Nullstellensatz: ℤ is a Jacobson ring, and a field finitely generated over ℤ is finite). The images of the variables give an F_q-point of V(I_Γ), hence an embedding in PG(2, q) by Lemma 2.1.
Characteristics: suppose I_Γ ∩ ℤ = (N). If N ≠ 0, then a K-point forces N = 0 in K, so char K divides N. If N = 0, then 1 ∉ I_Γ ⊗ ℚ (clearing denominators would put a nonzero integer in I_Γ). So V(I_Γ) has a point over a number field F with coordinates in O_F[1/D] for some D, and reducing modulo the primes of O_F not dividing D gives points over F̄_p for every p ∤ D. ∎

**Corollary 2.3 (EQ for the Pappian class).** Every finite PLS that embeds strongly in a Desarguesian plane over a commutative field embeds strongly in a finite Desarguesian plane, for all but finitely many characteristics if the field has characteristic 0.

**Corollary 2.4 (decidability).** It is decidable whether a finite PLS embeds, strongly or weakly, in some finite Desarguesian plane.

*Proof.* Strong: "1 ∈ I_Γ" is c.e., by searching for a certificate 1 = Σ g_i f_i over ℤ. Condition (i) is c.e., by searching over q and coordinates. One of the two holds. Weak: Γ embeds weakly iff one of the finitely many PLS obtained from Γ by adding flags embeds strongly. ∎

**Theorem 2.5 (complexity).** Let HN_ℤ be the problem: given finite F ⊂ ℤ[x_1, …, x_k], decide whether 1 ∉ (F) (equivalently, whether F has a zero modulo some prime). The problem DES, "does Γ embed strongly in some finite Desarguesian plane?", is polynomial-time equivalent to HN_ℤ. This holds already for PLS with every line of 3 points, and for PLS with every point on 3 lines.
Status: DES ≤_p HN_ℤ is proved. HN_ℤ ≤_p DES is proved modulo the completeness of the inherited degree-4 construction (BoundedDegreeConcurrenceUniversality), which is unaudited.

*Proof.* (≤) Γ ↦ I_Γ, Theorem 2.2. (≥) Theorems A and B of DesarguesForcingAndTheConcurrenceWallAtThree, with its correction note (flattening, so the reduction is uniform in every characteristic), give a polynomial-time map F ↦ T_F into PLS of the stated shapes. For every infinite field K, T_F embeds strongly in P²(K) iff F has a zero in K. Apply this with K = F̄_p: T_F ∈ DES iff F has a zero in some F̄_p. By the argument of Theorem 2.2 applied to the ideal (F), this holds iff 1 ∉ (F). The input of Theorems A and B allows inequations; HN_ℤ instances are equations only, which is a special case. ∎

**Remarks.**
1. Moorhouse's factoring hardness concerns *finding* an embedding. Theorem 2.2 shows that *deciding* needs no prime: it is ideal triviality over ℤ. Both problems are NP-hard (x² = x encodes SAT in HN_ℤ). We do not know whether HN_ℤ lies in PSPACE.
2. The doubly exponential least q (Moorhouse) matches DoublyExponentialCoordinatesAtPointDegreeThree, and agrees with the fact that the primes in Theorem 2.2 are the divisors of N, which can have exponentially many digits.

## 3. A no-go for boundedly twisted planes (Moorhouse's argument, extended)

A **generalized André system** on E = F_{p^h} is a map λ: E* → Aut(E) such that x∘m = x^{λ(m)} m (and x∘0 = 0) makes (E, +, ∘) a quasifield (Lüneburg). The plane A_λ has:
- affine points (x, y) ∈ E²;
- lines x = c and y = x∘m + b;
- the points at infinity (m) and (∞), and the line at infinity ℓ∞.

The family contains Desarguesian planes (λ ≡ 1), André planes (λ factoring through the norm to a subfield) and the Dickson nearfield planes.

**Lemma 3.1 (Moorhouse, from Nešetřil–Rödl; cited).** For every finite PLS Γ and every k ≥ 1 there is a finite PLS Γ′ such that, for every colouring of the lines of Γ′ with k colours, some embedded copy of Γ in Γ′ has all of its lines of one colour.

**Theorem 3.2.** For every d ≥ 1 there is a finite PLS that embeds (weakly) in no plane A_λ with log_p |E| ≤ d, for any prime p.

*Proof.* *Choice of Γ₀.* Let Π be the Pappus configuration with its ninth line deleted, plus a new point W and a declared line through W and two of the three points that Pappus forces to be collinear. In a Pappian plane the third point would lie on that declared line, so Π embeds strongly in no Pappian plane. (This is the witness construction of the correction note of BoundedDegreeConcurrenceUniversality.) Let Γ₀ be a finite saturated PLS containing Π strongly (Moorhouse's saturation). Every embedding of Γ₀ is strong, so Γ₀ embeds in no Pappian plane, and in particular in no finite Desarguesian plane. Γ₀ contains a triangle (three lines meeting pairwise in three distinct points), and every point of Γ₀ lies on a line.

*Colouring.* Let k = d + 2 and let Γ′ be as in Lemma 3.1 for Γ₀. Suppose Γ′ embeds in some A_λ with h = log_p |E| ≤ d. Colour each line of Γ′ by its image:
- colour i if the image is y = x∘m + b with λ(m) = Frob_p^i (0 ≤ i < h);
- colour "vertical" if the image is x = c;
- colour "∞" if the image is ℓ∞.

Take a monochromatic copy of Γ₀.
- Its colour is not "∞", since Γ₀ has more than one line.
- Its colour is not "vertical". The three lines of a triangle would then all pass through (∞), so their pairwise meets, which are distinct points of the copy, would all equal (∞).

So every line of the copy has the form y = x^σ m + b with λ(m) = σ, for one fixed σ. No point of the copy is (∞), since (∞) lies only on vertical lines and ℓ∞. A point (m) of the copy lies on a copy line, so λ(m) = σ.

*Untwisting.* Map affine points (x, y) ↦ (x^σ, y), points (m) ↦ (m), and lines y = x^σ m + b ↦ Y = Xm + b in PG(2, E). The point (x, y) lies on y = x^σ m + b iff (x^σ, y) lies on Y = Xm + b. The point (m) lies on the image of every copy line of slope m. Both maps are injective. So Γ₀ embeds in the Desarguesian plane PG(2, E), a contradiction. ∎

The argument is Moorhouse's proof for André planes, unchanged. The only remark is that it uses nothing about λ beyond the number of values it takes.

## 4. Skew fields: embedding in finite translation nets

An **affine translation net of dimension m** over a field K consists of:
- points V × V, where V = K^m (row vectors);
- a set 𝒮 ⊂ M_m(K) of slopes with g − g′ invertible for g ≠ g′;
- lines: the cosets of the components S_g = {(v, vg)} for g ∈ 𝒮, and of S_∞ = {0} × V.

**Theorem 4.1.** Let D be a division ring of degree m over its centre Z (dim_Z D = m²). If a finite PLS Γ embeds strongly in the projective plane over D, then Γ embeds strongly in a finite affine translation net of dimension m over some F_q.

*Proof.* If D is finite it is a field (Wedderburn), m = 1, and Theorem 2.2 applies. Enlarge q so that a line of PG(2, q) avoids the finitely many points, which places Γ in an affine Desarguesian plane, a translation net of dimension 1.

Let D be infinite.
1. *Into the affine part.* A line of the plane missing the finitely many points of Γ exists, because finitely many pencils do not exhaust the lines of an infinite plane. Take it as the line at infinity. Γ then embeds strongly in the affine plane coordinatised by D, with lines y = xm + b and x = c. With the opposite convention the same holds with D replaced by D^op, which has the same degree.
2. *Splitting.* Fix an algebraic closure Z̄ of Z. Then D ⊗_Z Z̄ ≅ M_m(Z̄), which gives an injective ring homomorphism ρ: D → M_m(Z̄). For d ≠ 0, ρ(d) is invertible with inverse ρ(d⁻¹). Fix a nonzero e ∈ Z̄^m and map:
   - points (x, y) ↦ (eρ(x), eρ(y));
   - lines y = xm + b ↦ (0, eρ(b)) + S_{ρ(m)};
   - lines x = c ↦ (eρ(c), 0) + S_∞.

   The slopes ρ(m) have invertible differences ρ(m − m′). The map is injective on points: eρ(x − x′) = 0 forces x = x′, since otherwise ρ(x − x′) is invertible. Incidence is preserved in both directions: (eρ(x′), eρ(y′)) lies on the image of y = xm + b iff eρ(y′ − x′m − b) = 0 iff y′ = x′m + b; the vertical case is the same. Distinct lines go to distinct cosets. So Γ embeds strongly in a translation net of dimension m over Z̄.
3. *Descent to a finite field.* Fix the combinatorial type: which lines are vertical and which non-vertical lines are parallel. Strong embeddability of that type in a net of dimension m over a field K is the solvability over K of a finite system over ℤ. Its unknowns are u_P, w_P ∈ K^m for each point, and for each line either a slope matrix g_ℓ (shared by parallel lines) with an offset b_ℓ, or c_ℓ if the line is vertical. Its equations are the incidences w_P = u_P g_ℓ + b_ℓ, or u_P = c_ℓ. Its inequations, made into equations by Rabinowitsch variables, are the non-incidences, distinctness, and det(g_ℓ − g_ℓ′) ≠ 0 for non-parallel lines. Step 2 gives a solution over Z̄, so 1 is not in the ideal, and the proof of Theorem 2.2 gives a solution over a finite field F_q. ∎

**Corollary 4.2 (EQ for skew-field-realisable PLS, reduced to partial spreads).** Let Γ embed strongly in the plane over a division ring of degree m. Let 𝒮 ⊂ M_m(F_q) be the finite slope set produced by Theorem 4.1. If 𝒮 is contained in a spread set of M_m(F_{q^k}) for some k (that is, a set of q^{km} matrices with pairwise invertible differences), then Γ embeds strongly in a finite translation plane of order q^{km}.

*Proof.* Extension of scalars keeps the equations w = ug + b and every inequation, so the embedding persists in the net over F_{q^k}. That net is contained in the affine translation plane of the spread, and Γ stays strongly embedded in its projective completion. ∎

**Remarks.**
1. For m = 1 the hypothesis of Cor. 4.2 holds trivially (F_q ⊂ F_{q^k}), which recovers Cor. 2.3.
2. On Moorhouse's question about nets of dimension 2: by Theorem 4.1 with m ≤ 2, together with AG(2, F_{q²}) viewed as a dimension-2 net over F_q, a finite PLS that embeds in no dimension-2 translation net must embed in no Pappian plane and in no plane over a quaternion division algebra.

## 5. What the method cannot do

- Every argument above passes through a structure that has an algebraic coordinate ring: a field, a matrix algebra, or a twisted field with boundedly many twists. Open PLS, the ones realisable in free planes, include the anti-Desargues configuration (BidegreeThreeConfigurationsHaveOneClosingEquation, Remark 3.3) and the anti-Pappus configuration Π. They embed in no Desarguesian plane. By Theorem 3.2, PLS built from them by Ramsey blow-up embed in no generalized André plane of bounded dimension. Our frame-scheme and ternary-ring machinery gives no finite plane for such PLS.
- We found no reduction of EQ to its open case (Prop. 1.3(c)), nor the converse.
