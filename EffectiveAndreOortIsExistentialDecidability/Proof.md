# Effective André–Oort is existential decidability: definitions and proofs

Status: written proof, not independently audited.

## 1. Special structures

Fix a quasi-projective variety S over ℚ̄, with explicit equations in some A^N (finitely many charts are handled by disjunction). A *special structure* on S is a family (Σ_k)_{k≥1}, where Σ_k is a set of irreducible closed subvarieties of S^k_ℂ satisfying the following.

- (S1) Every Z ∈ Σ_k is defined over ℚ̄, and Σ_k is computably enumerable uniformly in k (by ℚ̄-equations).
- (S2) Let P_k be the set of points {x} ∈ Σ_k. Then P_k = P_1^k.
- (S3) Density: P_k ∩ Z is Zariski dense in Z for every Z ∈ Σ_k.
- (AO) For every closed V ⊆ S^k defined over ℚ̄, the Zariski closure cl(V ∩ P_k) is a finite union of members of Σ_k.

Write P = P_1 (the special points). Examples:
- S = G_m, Σ = torsion cosets, P = μ_∞. (AO) is Laurent's theorem.
- S = G_m with Σ = translates of subtori by points of Γ_div for a finitely generated Γ, and P = Γ. (AO) is Laurent's theorem for finite-rank groups; restrict Σ_k to cosets meeting Γ^k so that (S3) holds.
- S = A an abelian variety over ℚ̄, Σ = torsion cosets of abelian subvarieties. (AO) is Manin–Mumford (Raynaud).
- S a Shimura variety in a ℚ̄-embedding, Σ = special subvarieties, P = special points. (AO) is André–Oort (Pila–Shankar–Tsimerman with Esnault–Groechenig; Pila for Y(1)ⁿ; Tsimerman for A_g). (S3) holds because special points are dense in special subvarieties.
- S a Shimura variety, Σ = weakly special subvarieties containing a point of the generalized Hecke orbit H(x₀), P = H(x₀). (AO) is André–Pink–Zannier (Richard–Yafaev; uniform form in Hexagon 2612.01192).

The relevant theory is ∃⁺Th(ℂ, P): positive-existential sentences of (ℂ, +, ·, ℚ̄-constants, P ⊆ S(ℂ) ⊆ ℂ^N).

## 2. The transfer theorem

**Theorem A.** For a special structure on S, the following are equivalent.
1. ∃⁺Th(ℂ, P) is decidable.
2. The closure map V ↦ cl(V ∩ P_k), from ℚ̄-subvarieties of S^k to finite lists of members of Σ_k, is computable uniformly in k.

Suppose in addition that a complexity function c: Σ_k → ℕ is computable and satisfies the *listing property*:
- (L) {Z ∈ Σ_k : c(Z) ≤ D} is finite and computable from (k, D).

Then 1 and 2 are also equivalent to:

3. There is a computable B(V) bounding c(Z) for every irreducible component Z of cl(V ∩ P_k).

*Proof.*

(2 ⇒ 1). Write a sentence in disjunctive normal form and replace each predicate atom P(t) by a fresh u ∈ P with u = t. A disjunct becomes ∃u ∈ P^k ∃y (F(u, y) = 0 ∧ G(u, y) ≠ 0). Let W ⊆ S^k × ℂ^m be the constructible set it defines, and let π(W) ⊆ S^k be its projection. By effective quantifier elimination over ℚ̄, π(W) is a computable constructible set ⋃_l (V_l ∖ V′_l), with V_l and V′_l closed. The disjunct holds iff for some l there is x ∈ P^k ∩ V_l ∖ V′_l.

We claim this holds iff cl(V_l ∩ P^k) ⊄ V′_l. If such an x exists, it lies in the closure but not in V′_l. If none exists, then V_l ∩ P^k ⊆ V′_l, so the closure is contained in the closed set V′_l. The closure is given as a finite list of ℚ̄-varieties, and containment between ℚ̄-varieties is decidable (radical membership), so the condition is decidable.

(1 ⇒ 2). Given V ⊆ S^k, enumerate finite sets {Z_1, …, Z_r} ⊆ Σ_k (using S1), and keep those with every Z_i ⊆ V (decidable). For each kept candidate, ask the decision procedure whether

  ∃x ∈ P^k (x ∈ V ∧ x ∉ Z_1 ∪ … ∪ Z_r).

Here "x ∉ Z" is the positive disjunction ⋁_g g(x) ≠ 0 over generators g of the ideal of Z. Output the first candidate for which the answer is no. The empty candidate is allowed.

If the answer is no, then V ∩ P^k ⊆ ⋃Z_i, so cl(V ∩ P^k) ⊆ ⋃Z_i. Conversely, each Z_i ⊆ V, and P^k is dense in Z_i by (S3), so Z_i ⊆ cl(V ∩ P^k). So the output is the closure. The search terminates because, by (AO), the components of the true closure form such a candidate, and they are members of Σ_k contained in V.

(3 ⇒ 2). Using (L), list all Z ∈ Σ_k with c(Z) ≤ B(V) and Z ⊆ V. Their union U satisfies U ⊆ cl(V ∩ P^k) by (S3). Every component of the closure is a member of Σ_k inside V with c ≤ B(V), so it appears in the list. Hence U is the closure.

(2 ⇒ 3). Compute the closure and put B(V) = max c over its components. ∎

**Remark A.1.** The direction 1 ⇒ 2 uses (AO) only for termination. So an ineffective André–Oort theorem together with *any* decision procedure, however it was obtained, yields an effective André–Oort theorem. Effectivity and existential decidability are the same problem.

**Remark A.2 (negated atoms).** For the full existential theory one also needs to decide whether constructible sets contain points avoiding P. P is countable, so an irreducible constructible set C meets the complement of the coordinate condition "y_j ∈ P" unless y_j is constant on C, with a special value. Combined with decidability of P-membership for ℚ̄-points, this reduces the full existential theory to 2 as well. We do not write this out; for Y(1)ⁿ the full first-order theory is in Scanlon (below).

## 3. The listing property for Y(1)ⁿ

**Proposition B.** For Y(1)ⁿ = Aⁿ with Σ = special subvarieties, let c(Z) be the degree of the union of the Gal(ℚ̄/ℚ)-conjugates of Z. Then (L) holds unconditionally. Consequently, effective André–Oort for Y(1)ⁿ in the form "a computable bound on the Galois-orbit degree of the maximal special subvarieties" is equivalent to decidability of ∃⁺Th(ℂ, CM).

*Proof.* A special subvariety of Y(1)ⁿ is defined by the following data (Edixhoven; Pila):
- a partition of the coordinates into blocks;
- in each non-constant block, modular relations Φ_N(x_a, x_b) = 0 linking the coordinates to one free coordinate;
- constant coordinates equal to singular moduli.

The degree of Φ_N in each variable is ψ(N) ≥ N, and a constant singular modulus of discriminant Δ contributes its Galois orbit, of size h(Δ). So c(Z) ≤ D bounds every N by D and every class number h(Δ) by D.

By the effective solution of the class number problem (Goldfeld's method with Gross–Zagier's L-function; explicit constants by Oesterlé), {Δ : h(Δ) ≤ D} is finite and computable. The finitely many resulting special subvarieties can be written down explicitly, and their ℚ̄-conjugates have degree computable by elimination. The final equivalence is Theorem A. ∎

## 4. Instances

**Corollary C.**
(a) G_m^n with μ_∞: 2 holds, unconditionally. Aliev–Smyth give an algorithm computing the maximal torsion cosets of a variety. So ∃⁺Th(ℂ, μ_∞) is decidable (also known in full first order: Zilber; van den Dries–Günaydın).
(b) Y(1)ⁿ: 2 holds (Binyamini's effective André–Oort; full first-order decidability is in Scanlon, arXiv 2508.17485). Recovered as special cases are the effective theorems on singular moduli on lines and curves (Kühne; Bilu–Masser–Zannier; Allombert–Bilu–Pizarro-Madariaga), each being "the closure for one V".
(c) Finitely generated Γ ⊆ ℚ̄^× of rank ≤ 2: 2 holds, unconditionally (effective Laurent for rank ≤ 2 via Bombieri–Gubler 5.4.5, as in FixedBaseExponentialEquationsAndPellToriDecidability Thm D). For all ranks this is CONDITIONAL on the effective Subspace Theorem announced by Alpöge et al. (EffectiveMordellLangForFinitelyGeneratedGroups, Prop 3 for tori).
(d) A_g: CONDITIONAL on the announced effective inputs as used in Hexagon 2612.01220. Their genus-only bounds on the number, complexity and endomorphism discriminants of maximal special subvarieties give 3 with c = complexity, and the CM-discriminant bound gives (L).
(e) Orthogonal Shimura varieties (K3 of every degree, K3^[t]-type, cubic fourfolds): CONDITIONAL on Hexagon 2612.01229 as above. In particular the following are decidable for a family of quasi-polarized K3 surfaces over a ℚ̄-variety B, given by its period image V:
  - whether the family contains a CM member;
  - whether it contains infinitely many;
  - whether it contains a member with ρ = 20 (these are the special points with rank-2 transcendental lattice, by the computation in the companion package).
(f) Hecke orbits: for x₀ ∈ S(ℚ̄) in a pure Shimura variety, ∃⁺Th(ℂ, H(x₀)) is decidable. This is CONDITIONAL on the uniform effective André–Pink–Zannier of Hexagon 2612.01192. Here one uses the isolated-point height bounds and the weight-only counts there as the bound in 3.

*Proof.* Each item supplies 2 or 3 for the relevant special structure, and Theorem A applies. For (e), membership in the closure is decided from its list of components. "Infinitely many CM members" means that V contains a positive-dimensional special subvariety, which is read off the list. "ρ = 20" means a special point lying on the finitely many maximal special components that are points, or inside a positive-dimensional component whose generic transcendental rank is decidable from its Shimura datum. ∎

## 5. Picard jumps and genus-one equations over ℂ(t)

**Corollary D (CONDITIONAL on Hexagon 2612.01229).** Let f: X → B be a family of quasi-polarized K3 surfaces over a ℚ̄-variety B of dimension k, whose period image has smallest special closure equal to its generic Noether–Lefschetz locus (the hypothesis of 2612.01229). Then the locus

  {b ∈ B(ℂ) : ρ(X_b) ≥ ρ_gen + k + 1}

is contained in a computable proper closed subset. If one assumes further that the optimal cover of 2612.01229 is computed with its Picard ranks, the locus itself is computable.

If moreover X → B is a family of elliptic K3 surfaces (genus-one curves over ℂ(t) of Euler characteristic χ = 2 with coefficients depending on b), the locus where the ℂ(t)-Mordell–Weil rank jumps by at least k + 1 is likewise computable. This holds because the Shioda–Tate formula rank MW = ρ − 2 − Σ_v (m_v − 1) has a fibre-component term that is constant on a computable stratification of B.

*Proof.* 2612.01229 states that the optimal components covering these Picard jumps are finitely many, with bounds on their complexity. By Theorem A (3 ⇒ 2, with Σ the special subvarieties of the orthogonal Shimura variety), they are computable. The second part combines this with Shioda–Tate, as in HilbertTenthForCurvesOverCtAndPicardNumbers (curve layer of H10(ℂ(t)) ≡_tt Picard numbers). ∎

Jumps of size ≤ k are typical, so their locus is in general a countable dense union. This is the Hodge-theoretic form of the typical/atypical split. Only the atypical part is a finite, computable object.

## 6. Frontier: rational points

**Proposition E.** For S = Aⁿ and P = ℚ, the closure map V ↦ cl(V ∩ ℚⁿ) is not computable, and ∃⁺Th(ℂ, ℚ) is Σ⁰₁-complete.

*Proof.* cl(V ∩ ℚⁿ) is empty iff V(ℚ) = ∅, which is undecidable (Bhargava–Burungale). The same holds for any special structure that contains infinitely many ℚ-points on a line, because such a structure fails (AO). ∎

*Not-a-renaming check.* Theorem A implies statements that none of its instances contains:
- Any decision procedure for systems of equations in CM points of A_g or of K3 moduli yields effective André–Oort for those varieties.
- For Y(1)ⁿ, effective André–Oort is exactly a computable degree bound (Proposition B).
- The Hecke-orbit and rank ≤ 2 group cases fit the same algorithm.

## 7. Open problems

1. Full first-order decidability of (ℂ, CM_{A_g}) and of (ℂ, CM_K3), the analogue of Scanlon for A_g and orthogonal varieties, given the announced inputs.
2. Mixed structures, for instance (ℂ, CM, μ_∞) jointly (Y(1)ⁿ × G_m^m). This needs effective mixed André–Oort, which does not follow from the factors.
3. Unconditional (L) for A_g (effective class-number lower bounds for CM fields, without a possible exceptional field).
