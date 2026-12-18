# Dimension five in Grothendieck's cartographic recognition problem

## Headline

Hexagon 2612.00478 (F. Alderliefste, *Grothendieck's finite cartographic sets: normalized cells, recognition, and isotopy*) shows that recognizing flag sets of cell-filtered manifolds is decidable for n ≤ 4 and undecidable for n ≥ 6. It leaves n = 5 open and says (§ "What remains open") that "no equivalence with a separate four-sphere recognition problem is asserted here". We prove that equivalence. Recognition in dimension five is many-one equivalent to one four-dimensional problem: deciding simple connectivity of finite polyhedral integral homology 4-spheres, which may be singular at vertices. It is at least as hard as topological recognition of S⁴ among triangulated 4-manifolds, and hence at least as hard as the triviality problem for balanced presentations of perfect groups. So the open case is exactly the classical four-dimensional problem. An algorithm in dimension five would recognize S⁴; an undecidable family of balanced perfect presentations would make dimension five undecidable.

## Results

| # | Statement | Source question | Status |
|---|---|---|---|
| 1 | REC₅ ≡ₘ SC4ʰᵒᵐ: cartographic recognition in dimension 5 is many-one equivalent to simple connectivity of polyhedral integral homology 4-spheres | 2612.00478, Thm "Decision and undecidability" and § "What remains open": dimension five | PROVED |
| 2 | TRIVᵇᵃˡ ≤ₘ S4REC ≤ₘ REC₅: balanced perfect presentation triviality ≤ topological S⁴-recognition ≤ dimension-five recognition | same; the paper's remark that no S⁴ equivalence is asserted | PROVED |
| 3 | Every π₁ of a polyhedral homology 4-sphere is π₁ of a closed topological homology 4-manifold sphere. Singular vertex links add no groups beyond Freedman's world | same (which groups the dimension-5 link test can see) | PROVED |
| 4 | If TRIVᵇᵃˡ is undecidable, then REC₅ is undecidable. If REC₅ is decidable, then S⁴ is algorithmically recognizable (TOP) and TRIVᵇᵃˡ is decidable | same | CONDITIONAL (corollary of 1–2) |
| 5 | Is SC4ʰᵒᵐ ≡ S4REC, and is either decidable? | — | OPEN |

---

### Setting and notation (from Hexagon 2612.00478)

A *finite cartographic set* of dimension n is a finite set F with involutions σ₀,…,σₙ. Each σᵢ is fixed-point-free, and σᵢσⱼ = σⱼσᵢ for |i−j| ≥ 2. The paper defines:

- the chamber complex K_d(Q) of a set Q with d+1 involutions (Definition "Chambers and lower quotients");
- the lower quotients Fᵢ = F/⟨σᵢ₊₁,…,σₙ⟩ and boundary complexes B(i,O) = K_{i−1}(O) for lower orbits O ⊂ Fᵢ;
- for a finite pure d-dimensional simplicial complex L, the link test 𝓜_d(L). It requires every nonempty simplex τ to have H̃_*(lk τ; ℤ) ≅ H̃_*(S^{d−dim τ−1}; ℤ) and, if d ≥ 3, every vertex link to be simply connected.

**Exact recognition (2612.00478, Main Theorem "Exact recognition").** F is the flag set of a filtered n-manifold iff (S) every B(i,O) ≅ S^{i−1}, (R) orthogonality L_j f ∩ H_j f = {f} holds, and (M) the barycentric subdivision of K_n(F) satisfies 𝓜_n.

**Manifold test (2612.00478, Lemma "The manifold test").** A finite pure d-dimensional simplicial complex is a closed topological d-manifold iff it satisfies 𝓜_d. For d ≥ 5 this is Edwards's polyhedral characterization.

**Low-dimensional tests (2612.00478, Prop. "Effective tests").** S^d for d ≤ 3 and 𝓜_d for d ≤ 4 are decidable on arbitrary finite simplicial complexes.

Let REC₅ be the set of finite cartographic sets of dimension 5 that are flag sets of filtered 5-manifolds.

**Definition (SC4ʰᵒᵐ).** A *polyhedral homology 4-sphere* is a finite simplicial complex P that is pure of dimension 4. Every nonempty simplex σ of P has H̃_*(lk_P σ; ℤ) ≅ H̃_*(S^{3−dim σ}; ℤ), and H̃_*(P; ℤ) ≅ H̃_*(S⁴; ℤ). Vertex links are integral homology 3-spheres and need not be simply connected, so P need not be a manifold. SC4ʰᵒᵐ is the set of finite simplicial complexes that are polyhedral homology 4-spheres with π₁ = 1. Membership in the promise class is decidable by Smith normal form, so SC4ʰᵒᵐ is an ordinary decision problem.

**Definition (S4REC).** The set of finite simplicial complexes whose realization is homeomorphic to S⁴.

**Definition (TRIVᵇᵃˡ).** The set of finite group presentations with equally many generators and relators, abelianization 0, and trivial group.

---

### Lemma A (connected sum)

Let P₁, P₂ be polyhedral homology 4-spheres. Remove the open star of a 4-simplex Δᵢ from each, and glue along a simplicial isomorphism ∂Δ₁ ≅ ∂Δ₂. The result P₁#P₂ is a simplicial complex and a polyhedral homology 4-sphere, and π₁(P₁#P₂) ≅ π₁(P₁) * π₁(P₂).

*Proof.*

1. **It is a simplicial complex.** In Pᵢ' = Pᵢ ∖ int Δᵢ, a simplex whose vertices all lie in ∂Δᵢ is a proper face of Δᵢ, because a simplicial complex has at most one simplex per vertex set. So gluing along ∂Δ creates no duplicate vertex sets.
2. **Links.** Links of simplices off ∂Δ are unchanged. For a k-face τ of ∂Δ (0 ≤ k ≤ 3), lk τ is obtained from lk_{P₁}τ and lk_{P₂}τ. Remove the open (3−k)-simplex opposite τ from each and glue along its boundary. This is a connected sum of two integral homology (3−k)-spheres, or for k = 3 two points minus one plus one. By Mayer–Vietoris it is again an integral homology (3−k)-sphere.
3. **Homology.** Mayer–Vietoris on P₁' ∪ P₂' with intersection ∂Δ ≅ S³ gives H̃_*(P₁#P₂) ≅ H̃_*(S⁴).
4. **Fundamental group.** Pᵢ = Pᵢ' ∪ Δᵢ with Pᵢ' ∩ Δᵢ = S³ simply connected, so π₁(Pᵢ') = π₁(Pᵢ) by van Kampen. Van Kampen again along S³ gives the free product. ∎

### Lemma B (suspensions of polyhedral homology 4-spheres)

Let P be a polyhedral homology 4-sphere and ΣP = P * {a₋, a₊} its simplicial suspension. Then:

- (i) the full flags F(ΣP), with the rank-changing involutions, form a cartographic set of dimension 5;
- (ii) K₅(F(ΣP)) ≅ |ΣP|;
- (iii) F(ΣP) satisfies (S) and (R);
- (iv) F(ΣP) ∈ REC₅ iff π₁(P) = 1.

*Proof.*

(i) Every 4-simplex of ΣP lies in exactly two 5-simplices:
- if it contains an apex, its link is the link in P of a 3-simplex, which is two points;
- if it lies in P, its link is the suspension of the empty link of a top simplex, which is S⁰.

The argument of 2612.00478, Lemma "Flags recover these suspensions" (second paragraph), then gives free involutions with distant commutation. That argument uses only this two-incidence property.

(ii) The proof of the same lemma uses only two facts: ΣP is connected, and every positive-dimensional simplex link of ΣP is connected, recursively. It then applies the pseudomanifold clause of 2612.00478, Lemma "Connectivity of normal residues". Here the links of ΣP are:
- P itself;
- lk_P σ, an integral homology sphere, connected whenever it is positive-dimensional;
- Σ lk_P σ, connected.

The same holds recursively, because links of links are links. So the lemma's proof applies verbatim and K₅(F(ΣP)) ≅ |sd ΣP| ≅ |ΣP|.

(iii) By the residue connectivity just used, Fᵢ is the set of partial flags τ₀ ⊂ … ⊂ τᵢ, and the lower orbit of such a flag is the set of full flags of the simplex τᵢ.
- **(S):** B(i,O) is the flag complex of ∂τᵢ, i.e. sd ∂Δⁱ ≅ S^{i−1}.
- **(R):** an element of L_j f has the same τ_j,…,τ₅ as f, and an element of H_j f has the same τ₀,…,τ_j. A flag in both has all its simplices equal to those of f, so it is f. This is orthogonality, which is equivalent to (R) by 2612.00478, Remark "The classical orthogonality form of (R)".

(iv) By (iii) and Exact recognition, F(ΣP) ∈ REC₅ iff (M) holds. By (ii) and the manifold test, (M) holds iff |ΣP| is a topological 5-manifold, iff 𝓜₅(ΣP) holds. The manifold test is used twice, for sd K₅ and for ΣP, so subdivision invariance is never needed. Now check 𝓜₅(ΣP):

- **Homology of links.**
  - lk a_± = P has the homology of S⁴.
  - For σ ⊂ P with apex, lk(σ*a_±) = lk_P σ has the homology of S^{3−dim σ} = S^{5−dim(σ*a)−1}.
  - For σ ⊂ P, lk_{ΣP} σ = Σ lk_P σ has the homology of S^{4−dim σ} = S^{5−dim σ−1}.

  All homology conditions therefore hold for every polyhedral homology 4-sphere P.
- **Vertex links.**
  - For a vertex v of P, lk v = Σ lk_P v, the suspension of a connected complex, which is simply connected by van Kampen.
  - The apex link is P.

So 𝓜₅(ΣP) holds iff π₁(P) = 1. ∎

Without the suspension, a polyhedral homology 4-sphere with non-simply-connected vertex links is not a manifold. After one suspension its singular vertices become harmless: their links become Σ(homology 3-sphere), which is simply connected. Only the apex link P carries π₁.

### 1. Theorem (PROVED). REC₅ ≡ₘ SC4ʰᵒᵐ.

*Proof of SC4ʰᵒᵐ ≤ₘ REC₅.* Given a finite simplicial complex P:
- If P is not a polyhedral homology 4-sphere (decidable), output a fixed non-member of REC₅. One choice is F = {a,b} with σ₀ = … = σ₅ the transposition. Then F₁ = F/⟨σ₂,…,σ₅⟩ is a singleton, so B(1,O) is one point and (S) fails, as in 2612.00478, Prop. "The known two-dart example".
- Otherwise output F(ΣP), which is computable from the face lists.

By Lemma B(iv), the output is in REC₅ iff π₁(P) = 1.

*Proof of REC₅ ≤ₘ SC4ʰᵒᵐ.* Given F of dimension 5:

1. **Finite checks.** Check the involution, freeness and commutation conditions. Check (R), which is finite (orthogonality). Check (S) for i ≤ 4: these are sphere tests in dimension ≤ 3, decidable by the low-dimensional tests. Compute S' = sd K₅(F) and check the homology conditions of 𝓜₅ on all simplex links (Smith normal form). If any check fails, output a fixed non-member of SC4ʰᵒᵐ, e.g. a single point.

2. **(S) for i = 5.** For each lower orbit O ⊂ F₅, let S_O be the face-poset subdivision of B(5,O). It is an ordinary simplicial complex by 2612.00478, Lemma "The coordinate quotient". Decide 𝓜₄(S_O), connectedness and H̃_*(S_O) ≅ H̃_*(S⁴). If any fails, (S) fails, so output a point. Otherwise S_O is a closed topological 4-manifold by the manifold test (dimension 4), with the integral homology of S⁴. In particular S_O is a polyhedral homology 4-sphere. Such an S_O is homeomorphic to S⁴ iff π₁(S_O) = 1:
   - if π₁ = 1, Hurewicz gives π₄ ≅ H₄ ≅ ℤ, and a generator S⁴ → S_O is a homology isomorphism of simply connected spaces, hence a homotopy equivalence (Whitehead);
   - Freedman's theorem (J. Differential Geom. 17 (1982), Thm 1.6: a closed topological homotopy 4-sphere is homeomorphic to S⁴) gives a homeomorphism;
   - the converse is clear.

3. **Vertex links for (M).** For each vertex v of S', let L_v = lk_{S'} v. The homology conditions already verified give the following. L_v is pure of dimension 4 because S' is pure. Each nonempty simplex ρ of L_v has lk_{L_v} ρ = lk_{S'}(ρ * v), with the homology of S^{3−dim ρ}. And H̃_*(L_v) ≅ H̃_*(S⁴). So L_v is a polyhedral homology 4-sphere, and (M) holds iff π₁(L_v) = 1 for all v.

4. **Output.** Output the iterated connected sum (Lemma A) of all S_O and all L_v. With no factors, output ∂Δ⁵. By Lemma A its π₁ is the free product of the factors' π₁, which is trivial iff every factor is trivial.

By Exact recognition, F ∈ REC₅ iff every finite check passes and every factor is simply connected, iff the output is in SC4ʰᵒᵐ. Every step is effective. ∎

### 2. Theorem (PROVED). TRIVᵇᵃˡ ≤ₘ S4REC ≤ₘ REC₅.

*Proof of S4REC ≤ₘ SC4ʰᵒᵐ.* Given L, decide 𝓜₄(L), connectedness and the homology of S⁴. If any fails, L ≇ S⁴, so output a point. Otherwise output L itself: by step 2 of Theorem 1, L ≅ S⁴ iff π₁(L) = 1. Composing with Theorem 1 gives S4REC ≤ₘ REC₅.

*Proof of TRIVᵇᵃˡ ≤ₘ S4REC.* Given a balanced presentation π = ⟨x₁,…,x_g | r₁,…,r_g⟩, decide whether its abelianization vanishes (the g×g exponent matrix has determinant ±1). If it does not, output a non-sphere, e.g. a point. Otherwise:

1. **Acyclic 2-complex.** Let K be a triangulated presentation 2-complex of π. Then H₁(K) = 0 and χ(K) = 1 − g + g = 1. H₂(K) is free, being the top homology of a 2-complex, of rank χ(K) − 1 + rank H₁ = 0, so K is acyclic.
2. **Embedding and neighbourhood.** Map the vertices of K to distinct points of the moment curve in ℝ⁵. Any 2-complex embeds linearly this way, since 2·2+1 = 5. Let N be the simplicial (second derived) neighbourhood of K in a triangulation of a large 5-simplex containing it. N is a compact PL 5-manifold collapsing to K, and ∂N is a closed PL 4-manifold, all computable.
3. **Fundamental group.** K has codimension 3 in N. By general position π₁(N ∖ K) ≅ π₁(N) ≅ π₁(K) = π, and ∂N ↪ N ∖ K is a homotopy equivalence (collar of the regular neighbourhood). So π₁(∂N) ≅ π.
4. **Homology.** N ≃ K is acyclic. Lefschetz duality H_q(N,∂N) ≅ H^{5−q}(N) is ℤ for q = 5 and 0 otherwise. The exact sequence of (N,∂N) then gives H̃_*(∂N) ≅ H̃_*(S⁴).

So ∂N is a simply connected homology 4-sphere iff π = 1, and by Freedman's theorem (as above) ∂N ≅ S⁴ iff π = 1. Output a triangulation of ∂N. ∎

This construction is the classical one of Kervaire (Trans. AMS 144 (1969)) for groups of homology spheres, made effective.

### 3. Proposition (PROVED). π₁ of polyhedral homology 4-spheres is π₁ of topological homology 4-spheres.

Let P be a polyhedral homology 4-sphere. There is a closed topological 4-manifold P′ with H_*(P′) ≅ H_*(S⁴) and π₁(P′) ≅ π₁(P).

*Proof.*

1. **Singular set.** Every edge link of P is a 2-dimensional integral homology sphere and hence S², by the graph-and-surface argument of 2612.00478, Lemma "The manifold test". So P is a topological manifold off its vertex set. A vertex v is a manifold point iff lk v is a simply connected homology 3-sphere; since lk v is then a closed 3-manifold, this means lk v ≅ S³ by Perelman. Let v₁,…,v_k be the remaining vertices. Their links Σᵢ are closed 3-manifolds that are integral homology spheres.
2. **Surgery on the cones.** Remove small open cone neighbourhoods c(Σᵢ) to get a compact 4-manifold M with ∂M = ⊔Σᵢ. By Freedman (1982, Thm 1.4′), each Σᵢ bounds a contractible topological 4-manifold Cᵢ. Put P′ = M ∪ ⋃Cᵢ.
3. **Comparison.** Van Kampen gives π₁(P′) = π₁(M)/⟨⟨π₁Σᵢ⟩⟩ = π₁(P), since both the cones and the Cᵢ are simply connected and attached along Σᵢ. Mayer–Vietoris gives H_*(P′) ≅ H_*(P), since both the cones and the Cᵢ are acyclic. ∎

Consequently, any group whose triviality is undecidable inside SC4ʰᵒᵐ already comes from closed topological homology 4-spheres. The extra freedom of singular links in the dimension-five test (𝓜₅ asks only for homology on 4-dimensional vertex links) produces no new fundamental groups. The construction of P′ is not effective, since Cᵢ need not be triangulable, which is why Theorem 1 is stated for SC4ʰᵒᵐ rather than S4REC.

### 4. Corollary (CONDITIONAL). Consequences for dimension five

- (a) If TRIVᵇᵃˡ is undecidable, then REC₅ is undecidable. This would complete the dichotomy "decidable for n ≤ 4, undecidable for n ≥ 5".
- (b) If REC₅ is decidable, then topological S⁴ is algorithmically recognizable among finite simplicial complexes, and triviality of balanced presentations of perfect groups is decidable. No algorithm is known for either problem.

*Proof.* Theorems 1 and 2. ∎

---

## What is new relative to the sources

1. Hexagon 2612.00478 proves decidability for n ≤ 4 and undecidability for n ≥ 6, and states that it asserts no equivalence for n = 5. Theorem 1 gives the exact equivalence of n = 5 with the 4-dimensional problem SC4ʰᵒᵐ. Lemma B extends the paper's suspension lemma from closed manifolds to singular homology manifolds; this is the step that makes the reduction two-sided.
2. Theorem 2 gives the lower bounds TRIVᵇᵃˡ ≤ S4REC ≤ REC₅. They show that settling dimension five either way would settle a classical open problem about S⁴ or about balanced presentations.
3. Proposition 3 shows that the singular homology-manifold links allowed by the dimension-five link test realize only groups of topological homology 4-spheres.

The results are in the same family as our undecidability work in manifold topology, for example the repository package OneAsphericalNineManifoldRealizesAllMappingDegreeSets. There, as here, an undecidable word-problem family is moved into a geometric recognition problem of fixed dimension.

## Enumeration-only data

None. All results are proved by hand and no program was run.

## Open questions

1. **(OPEN)** Is SC4ʰᵒᵐ ≡ₘ S4REC? That is, can a polyhedral homology 4-sphere be replaced effectively by a triangulated 4-manifold with the same fundamental group? The obstruction is that Freedman's contractible fillings in Proposition 3 need not be triangulable and are not constructed effectively. A PL acyclic filling of each singular link would suffice. Then π₁ trivial ⇔ π₁ trivial also requires that π₁Σ → π₁(filling) be trivial, so the filling must be simply connected.
2. **(OPEN)** Is SC4ʰᵒᵐ decidable? By Theorem 1 this is the same question as decidability of cartographic recognition in dimension five (Hexagon 2612.00478). By Theorem 2 a positive answer would decide topological S⁴ recognition and the triviality of balanced presentations of perfect groups.
3. **(OPEN)** Which finitely presented superperfect groups are fundamental groups of polyhedral homology 4-spheres? By Proposition 3 they lie among the fundamental groups of topological homology 4-spheres. Every perfect group with a balanced presentation occurs (Theorem 2). An undecidable family inside this class would make REC₅ undecidable.
