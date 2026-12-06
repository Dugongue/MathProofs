# Crossovers from the quantum, stochastic and analysis entries

Home entries #4, #6, #11, #15, #16, #17, #19, #23. All proofs below are written informal proofs, self-checked, not independently audited. No Lean, no computation. "Read" means I read the statement and the proof in this repository.

Common notation for #19. Fix a rational 0<δ<1 and let K be the channel of `CountableChannelInversion/CountableChannelInversion.md` (read). I is its countable input alphabet, Δ ⊂ ℓ¹(I) the closed probability simplex (a Polish space), Y = ℓ¹(output alphabet), and K: Δ → Y the continuous affine map. For y ∈ Y put Fib(y) = {p ∈ Δ : Kp = y}, and let R = K(Δ). Items used from #19, all read:
- (19.2) A tree T ⊆ ℕ^{<ℕ} computes y_T, and Fib(y_T) is affinely homeomorphic to P([T]), the Borel probability measures on the branch space. The correspondence is computable in both directions.
- (19.3) R is analytic-complete.
- Kleene-tree paragraph: a computable feasible output whose compatible priors are all non-hyperarithmetic.

---

## Theorem A (#19 × #11). Prior identifiability for one uniformly mixing channel is exactly Π¹₁-complete

**Statement.** For K as above:
1. For every y ∈ Y, Fib(y) is empty, a single point, or has the cardinality of the continuum.
2. ID = {y ∈ Y : |Fib(y)| ≤ 1} ("the prior is identifiable from the exact output") is Π¹₁-complete. This holds boldface under continuous reductions and lightface under computable reductions.
3. UID = {y : |Fib(y)| = 1} is also Π¹₁-complete, already on outputs that are guaranteed feasible.
4. If Fib(y) = {p}, then p is Δ¹₁(y), that is, hyperarithmetic in y. Consequently the computable feasible Kleene-tree output of #19 is not identifiable: its fibre has continuum many priors, none of them hyperarithmetic.

**Entries used.**
- #19, items (19.2) and (19.3) and the Kleene-tree paragraph.
- #11 (`PortfolioCrossoverTheoremsII/SingleScalarODE.md`, read) supplies the notion: global identifiability means singleton fibres of the observation map, together with the singleton-versus-infinite fibre dichotomy, at co-c.e.-complete strength for one ODE sample. Here the observation map is p ↦ Kp, a strict total-variation contraction. The complexity rises exactly one level, from co-c.e. (Π⁰₁) to Π¹₁, and the dichotomy becomes singleton versus continuum.

**Proof.**
1. Fib(y) is convex. If it contains p ≠ q, it contains the segment between them, which has continuum many points. A subset of the Polish space Δ has at most continuum many points.

2, upper bound. y ∉ ID iff ∃p,q ∈ Δ (Kp = y ∧ Kq = y ∧ p ≠ q). The matrix of this formula is Borel in (y,p,q): it is closed and open conditions, and K is continuous. Its projection is Σ¹₁, so ID is Π¹₁. Lightface: K is computable (#19, "the operator is computable"), equality of ℓ¹ points is Π⁰₁ in their names, and p ≠ q is Σ⁰₁. The projection is lightface Σ¹₁.

2 and 3, hardness. Given a tree T, put T* = {∅} ∪ {0^k : k ≥ 1} ∪ {1⌢s : s ∈ T}. This is a tree, and its characteristic function is computable from that of T. Its branches are 0^∞ together with 1⌢x for x ∈ [T]. So [T*] is a singleton iff [T] = ∅, and [T*] ≠ ∅ always. By (19.2), Fib(y_{T*}) ≅ P([T*]). P(Z) is a singleton iff Z is a singleton, and it is empty iff Z = ∅. Therefore
  T well-founded ⇔ y_{T*} ∈ ID ⇔ y_{T*} ∈ UID,
and y_{T*} is always feasible. T ↦ y_{T*} is computable, hence continuous. The set WF of well-founded trees is Π¹₁-complete: its complement IF is Σ¹₁-complete (Kechris, *Classical Descriptive Set Theory*, Thm 27.1; lightface by Kleene). This proves hardness for both ID and UID.

4. Suppose Fib(y) = {p}. The set A = Fib(y) is Π⁰₁(y) in the computably presented Polish space ℓ¹(I): Δ is Π⁰₁ (nonnegative coordinates summing to 1), and Kp = y is Π⁰₁(y,p). So A is Σ¹₁(y). For each basic open ball N_n of ℓ¹(I):
  p ∈ N_n ⇔ ∃z (z ∈ A ∧ z ∈ N_n) ⇔ ∀z (z ∉ A ∨ z ∈ N_n).
The first form is Σ¹₁(y) and the second is Π¹₁(y). Hence {n : p ∈ N_n} is Δ¹₁(y), and a fast Cauchy name of p is obtained from it by an arithmetical search, so p is Δ¹₁(y).

3, upper bound. By 4, y ∈ UID ⇔ y ∈ ID ∧ ∃p ∈ Δ¹₁(y) (p ∈ Δ ∧ Kp = y). The second conjunct is Π¹₁(y) by Kleene's restricted-quantification theorem: quantifying over Δ¹₁(y) reals preserves Π¹₁ (Moschovakis, *Descriptive Set Theory*, §4D, Kleene/Spector–Gandy; cited, not re-read). Boldface follows by relativization.

Consequence for the Kleene tree. Its output is feasible and computable, and no compatible prior is hyperarithmetic (#19). If it were identifiable, 4 would make the unique prior hyperarithmetic. So the fibre is not a singleton, and by 1 it has continuum many points. ∎

**Why new.** I grepped this repository for "identifiab", "Pi^1_1", "unique branch" and "selector", and checked `CountableChannelInversion/` and unpublished working notes. #19 treats feasibility (Σ¹₁) and selection (closed choice), never uniqueness. The unique-branch device T ↦ T* is already used in `ManinLensExactBranchSpaces/ExactBranchSpaces.md` (line 93) for affine lens families. The statement for priors of a contracting channel, with the hyperarithmetic-uniqueness corollary, does not appear.

**Weakest step.** Part 3's upper bound depends on the cited Kleene restricted-quantification theorem; I did not re-read its proof. Parts 1, 2 and 4 are self-contained apart from Kechris 27.1.

---

## Theorem B (#19 × #3). A continuous complete invariant with no Borel canonical form

**Statement.** On Δ let p E q iff Kp = Kq. Then:
1. E is a closed equivalence relation, and K is a continuous complete invariant for E (a reduction of E to equality on Y).
2. There is no Borel canonical form for E: no Borel map s: Δ → Δ with s(p) E p for all p and s(p) = s(q) whenever p E q.
3. There is no Borel transversal for E: no Borel B ⊆ Δ meeting every E-class in exactly one point.
4. A σ(Σ¹₁)-measurable, hence universally measurable, canonical form exists.

So for this single, strictly positive, arbitrarily contractive channel, the conversion from a complete invariant to a canonical form fails at the Borel level, relative to every oracle (the statement is boldface). This is the descriptive-set-theoretic counterpart of #3. There, the conversion from a polynomial-time complete invariant to a polynomial-time canonical form is equivalent to P = NP relative to every oracle.

**Entries used.**
- #19, item (19.3) (R is analytic-complete, hence not Borel) and continuity of K.
- #3 (`CanonicalFormsAndPNP/PROOF.md`; I used only its headline as stated in the crosswalk) supplies the invariant-versus-canonical-form question that is transferred.

**Proof.**
1. E = (K×K)⁻¹(diagonal) is closed because K is continuous. By definition K(p) = K(q) iff p E q.

2. Suppose s is a Borel canonical form. Let F = {p : s(p) = p}. F is Borel: it is the preimage of the diagonal under the Borel map p ↦ (p, s(p)). For any p, s(p) E p, so canonicity gives s(s(p)) = s(p). Thus s(p) ∈ F and K(s(p)) = K(p), which gives K(F) = R. K is injective on F: if p,q ∈ F and Kp = Kq, then p E q, so p = s(p) = s(q) = q. By the Lusin–Souslin theorem (Kechris 15.1 and 15.2), a continuous injective image of a Borel subset of a Polish space is Borel, so R is Borel. But R is analytic-complete by (19.3). An analytic-complete set is not Borel, because non-Borel analytic sets exist (Kechris 14.2) and Borel sets are closed under continuous preimages. This is a contradiction.

3. If B is a Borel transversal, then K|_B is injective and K(B) = R, so Lusin–Souslin again makes R Borel.

4. The set G = {(y,p) ∈ Y×Δ : Kp = y} is closed, with projection R. By the Jankov–von Neumann uniformization theorem (Kechris 18.1) there is a σ(Σ¹₁)-measurable f: R → Δ whose graph lies in G. Put s = f∘K. Then s(p) ∈ Fib(Kp), so s(p) E p, and s depends only on Kp. Preimages of σ(Σ¹₁) sets under the continuous K are σ(Σ¹₁), so s is σ(Σ¹₁)-measurable. ∎

**Remarks.**
- Part 2 is not a consequence of #19's Weihrauch statement. A canonical form receives a prior as input; it does not have to produce one from an output.
- The abstract argument (a closed relation whose projection is non-Borel has no Borel transversal) is standard descriptive set theory. The new content is the instance, a uniformly mixing Markov channel kernel, and its reading as invariant versus canonical form.

**Why new.** I grepped this repository for "Lusin", "Souslin", "selector", "transversal" and "canonical". Lusin–Souslin appears only in `ManinLensExactFibers/SynchronousLensFibers.md`, for Borelness of images of lens fibres. That file even notes "a computable canonical lift" in its own setting, so the opposite phenomenon for #19 is not recorded.

**Weakest step.** None of substance. It uses three textbook theorems (Lusin–Souslin, Jankov–von Neumann, existence of non-Borel analytic sets) and #19's analytic completeness, which I read.

---

## Theorem C (#11 × #15 × #16). Identifiability from the stationary output of finite-memory sources is decidable

**Setting.** Data:
- a semialgebraic parameter set Θ ⊆ ℝ^k, given by a quantifier-free formula with rational coefficients;
- a memory dimension d and a finite alphabet X;
- for each θ ∈ Θ, either
  - (quantum output) Kraus operators K_x(θ) ∈ M_d(ℂ), or
  - (classical output) CP maps E_x(θ) on M_d, as for hidden quantum Markov models (classical HMMs are the diagonal case);
- entries polynomial in θ with Gaussian-rational coefficients; trace preservation of the summed map on Θ; and a unique stationary state σ(θ) for each θ ∈ Θ.

The source ω_θ is the stationary output: all block densities ρ_n(θ)_{w,v} = Tr(K_w σ K_v*) in the quantum case, or all word probabilities Tr(E_w(σ)) in the classical case.

**Statement.**
1. Each of the following is decidable uniformly from the data:
   - global identifiability: θ ≠ θ' ⇒ ω_θ ≠ ω_θ' on Θ;
   - generic identifiability: the set of θ with a non-singleton fibre has empty interior, equivalently measure zero;
   - generic finiteness: the set of θ with an infinite fibre has empty interior.
2. All three are coC=L-hard under logspace reductions, even for a binary, strictly positive, classical edge-emitting HMM with uniform stationary law, Θ = [0,1], and outcome matrices affine in θ.

Contrast with #11, which shows that one ODE sample (and, in `MemoryInvariantTransfers/SampledODE.md`, even linear constant-coefficient ODEs at prescribed times) makes all three notions undecidable, while the full trajectory always identifies the parameter. In discrete time with finite memory, the full output is pinned by one finite polynomial block, and identifiability is decidable. The undecidability in #11 therefore comes entirely from transcendental time evaluation.

**Entries used.**
- #16, `QuantumMemoryComplexity/Equality.md` (read): the membership argument. The word-reachable span of the direct-sum paired-letter system stabilizes by length N−1, where N = d₁²+d₂², and shorter marginals are partial traces. The binary classical hardness: outcome matrices J/2 ± εB with ε = 1/(4q²), where for g = 0 every nonempty B-run vanishes and for g ≠ 0 the all-zero word of length p differs by ε^p g.
- #15, `QuantumMemoryHorizon/README.md` (read): the finite horizon itself, D²+2D−2 for primitive pure-ancilla sources, which can replace 2d²−1 in that class.
- #11: the three identifiability notions (Marsh–Dufresne–Byrne–Harrington Definition 5, as used in #11).

**Proof.**

*Step 1 (finite horizon).* Let θ, θ' ∈ Θ. On V = M_d ⊕ M_d (complex dimension 2d²) use the letters L_a = T_a(θ) ⊕ T_a(θ'). Here a ranges over paired letters (x,y), with T_{(x,y)}(Z) = K_x Z K_y*, in the quantum case, and over x, with T_x = E_x, in the classical case. Start from v₀ = (σ(θ), σ(θ')) and use the functional φ(Z,Z') = Tr Z − Tr Z'. Let S_m be the span of L_w v₀ over words with |w| ≤ m. Then S_{m+1} = S₀ + Σ_a L_a S_m. So S_m = S_{m+1} implies stabilization, and the dimension bound 2d² gives S_∞ = S_{2d²−1}. Hence φ vanishes on every L_w v₀ iff it vanishes for |w| ≤ 2d²−1. Shorter words are marginals of words of length H = 2d²−1, because appending the summed letter preserves the trace (trace preservation). So ω_θ = ω_θ' iff the length-H blocks agree. This is #16's argument with two parameter values in place of two models.

*Step 2 (first-order expression).* Write every complex entry as two real variables. "σ is a stationary state for θ" is the conjunction of: σ Hermitian, σ = ZZ* for some Z (equivalently PSD), Tr σ = 1, and Σ_x K_x(θ)σK_x(θ)* = σ (or the E-version). This is a first-order formula with rational coefficients, and by hypothesis it has the unique solution σ(θ). Let Eq(θ,θ') be the formula ∃σ,σ' (σ stationary for θ ∧ σ' stationary for θ' ∧ ⋀_{|w|=|v|=H} Tr(K_w(θ)σK_v(θ)*) = Tr(K_w(θ')σ'K_v(θ')*)). It is a finite conjunction of polynomial equations; in the classical case, use words w only.
- Global identifiability is the sentence ∀θ,θ' ∈ Θ (Eq(θ,θ') → θ = θ').
- Let NS = {θ ∈ Θ : ∃θ' ∈ Θ (θ' ≠ θ ∧ Eq(θ,θ'))}. This is a definable set. Generic identifiability is "NS has empty interior": ¬∃c ∃r>0 ∀θ (|θ−c| < r → θ ∈ NS). For semialgebraic sets, empty interior is equivalent to measure zero, since dim < k.
- Write Fib(θ) for {θ' ∈ Θ : Eq(θ,θ')}. A semialgebraic set is infinite iff it has a non-isolated point, because zero-dimensional semialgebraic sets are finite. So "Fib(θ) is infinite" is ∃θ' ∈ Fib(θ) ∀ε>0 ∃θ'' ∈ Fib(θ) (0 < |θ''−θ'| < ε). Generic finiteness is again an empty-interior sentence.
All three are sentences of the first-order theory of real closed fields with rational parameters, which is decidable (Tarski–Seidenberg; Tarski 1951). The sentence is computed from the data.

*Step 3 (hardness).* Take #16's binary classical instance: a cycle of length p with gap g, Hadamard conjugate B, J = 11ᵀ/q. Define outcome matrices M_±(θ) = J/2 ± θεB for θ ∈ [0,1]. All entries stay strictly positive (|θεB_ij| ≤ εq < 1/(2q)), the sum is J, and the stationary law is uniform for every θ.
- Expanding a word probability in J and θεB, each isolated run of k copies of B contributes (±θε)^k (M^k)₀₀. This vanishes unless p | k, in which case it equals g^{k/p}.
- If g = 0, every θ gives the same output. Every fibre is all of [0,1], so global identifiability, generic identifiability and generic finiteness all fail.
- If g ≠ 0, the all-zero word of length p has probability 2^{−p} ± θ^p ε^p g (#16's computation with ε replaced by θε). This is strictly monotone in θ ∈ [0,1], so all three properties hold.
The map from the instance to the family is logspace, as in #16. So each property holds iff g ≠ 0, and the complement of a C=L-complete problem reduces to each. ∎

**Remark.** The same proof applies to discrete-time linear systems x_{t+1} = A(θ)x_t with polynomial A(θ), observed at all times, and to the bias u of #17 (its finite-horizon block is polynomial in u). The identifiability of u is decidable even though the entanglement of ω_u is not (Theorem D).

**Why new.** I grepped this repository for "identif", "Tarski" and "decidab" in `QuantumMemoryComplexity/`, `QuantumMemoryHorizon/` and `MemoryInvariantTransfers/`. Only the undecidable ODE results appear. `GeometryOfPartiallyObservedLaws/Inference.md` treats exact LP identifiability of linear responses for a single finite law, not parametrized stationary sources. In the literature, identifiability of finite HMM parameters is studied via algebraic statistics. A decidability statement in this exact form is plausibly folklore, so the novelty claim is modest. The coC=L-hardness on [0,1] is new to the portfolio.

**Weakest step.** Step 3 relies on #16's expansion ("each isolated run of k copies of B contributing (M^k)₀₀"). I read it but did not re-derive the boundary terms; the uniform stationary vector absorbs them. Steps 1 and 2 are routine.

---

## Theorem D (#17 × #16 × #15). A finite marginal pins the chain, but the chain's entanglement is undecidable

**Setting.** Let ω_u (u ∈ [0,1]) be the qubit chain of #17 (`PortfolioCrossoverTheoremsIII/QubitStationaryEntanglement.md`, read): one fixed primitive pure-ancilla source with memory dimension d, followed at every site by one fixed local channel Λ_u to a qubit, polynomial of degree ≤ 2 in u. Let H = 2d²−1.

**Statement.**
1. For rational u, the H-site marginal ρ_H(u) is a 2^H×2^H matrix with rational entries, polynomial in u and computable from u.
2. Uniqueness: every stationary finitely correlated qubit chain of memory dimension ≤ d whose H-site marginal equals ρ_H(u) is equal to ω_u.
3. The promise problem "given ρ in {ρ_H(u) : u ∈ ℚ∩[0,1]}, is some consecutive marginal of its unique extension NPT across the first qubit?" is c.e.-complete. In the yes case every sufficiently long marginal is NPT; in the no case all finite marginals are fully separable.
4. The NPT onset length L(u) (the least n with ρ_n(u) NPT across the first qubit) is not bounded by any computable function of u on yes-instances. In particular, for infinitely many yes-instances ρ_H(u) itself is PPT.

So within memory ≤ d, a fixed finite exact block determines the infinite chain, as #15 and #16 promise, but the entanglement of the determined chain is undecidable and appears only beyond every computable horizon.

**Entries used.**
- #17, the Theorem (items 1–3) and the description of the fixed source and local postprocessing ("The local postprocessing discards that environment and the indicator, applies D_{λ_j(u)} only at a closing payload, and returns the single qubit").
- #16 (Equality.md, read): reachable-span horizon N−1 = d₁²+d₂²−1, valid "for general rational completely positive emission maps with fixed accessible output".
- #15: the observation-horizon concept and its upper bound, which concern pure-ancilla sources. #16's general bound is what applies here, because Λ_u makes the emission maps mixed.

**Proof.**
1. Write V: ℂ^d → ℂ^d ⊗ H_out for the fixed isometry and σ for the fixed faithful stationary state. For a qubit observable A set E^u_A(Z) = Tr_out[(I ⊗ Λ_u*(A)) VZV*]. Then ω_u(A₁⊗…⊗A_n) = Tr(E^u_{A_n}∘…∘E^u_{A_1}(σ)). This is linear in each A_i and determined by the four letters A ∈ {e_ab}. All data are rational, and Λ_u is polynomial in u, so the entries of ρ_n(u) are rational polynomials in u.
2. Let ω' be any finitely correlated chain with memory dimension d' ≤ d, letters E'_A and stationary state σ', with E'_I trace preserving. Apply Step 1 of Theorem C to the direct sum M_d ⊕ M_{d'} (dimension ≤ 2d²) with the four letters E_{e_ab} ⊕ E'_{e_ab}. Agreement at length H gives agreement of all length-n blocks for every n: blocks longer than H by span stabilization, and shorter blocks by appending I letters, which preserve the trace.
3. Reduction: the halting index t maps to u = 1/(t+1) and then to ρ_H(u), which is computable. #17 shows that the answer for ω_u is "yes" iff t halts. Membership: given ρ in the promised image, search rational u with ρ_H(u) = ρ (equality of rational matrices is decidable, and such u exists). By 2, every such u gives the same chain, so the answer is well defined. Then run #17's semi-decision. The tail statement and the separable no-case are #17 item 3.
4. Suppose a computable b bounds L(u) on yes-instances. Given u, compute ρ_{b(u)}(u) and test PPT across the first qubit exactly: PSD-ness of a rational Hermitian matrix is decidable, for example by the signs of the characteristic-polynomial coefficients. NPT at length b(u) iff yes, by #17's monotonicity (prefix marginals of PPT states are PPT). This decides a c.e.-complete set, a contradiction. If only finitely many yes-instances had ρ_H(u) NPT, then "ρ_H(u) is NPT, or u is one of finitely many exceptions" would decide the problem. ∎

**Why new.** I grepped this repository for "horizon", "finitely correlated" and "reachable span" in the #17 and #12 directories. The horizon results (#15, #16) and the entanglement results (#17, `TensorHaltingThresholds/`) are never combined. `Top30InformalProofs/12/` has resource variants (steering, stabilizer) but no finite-marginal uniqueness.

**Weakest step.** Part 2 needs E'_I to be trace preserving and the chain to be consistent. Both are part of the definition of a finitely correlated state, so they are not extra hypotheses. The memory dimension d of #17's source is fixed but not stated numerically in #17, so H is explicit only in principle.

---

## Theorem E (#16 × #5). Simultaneous unitary similarity of matrix tuples is C=L-complete

**Statement.** USIM: given k-tuples A = (A_i), B = (B_i) of n×n matrices with Gaussian-rational entries, decide whether ∃U unitary with UA_iU* = B_i for all i.
1. USIM ∈ C=L, with k part of the input.
2. USIM is C=L-hard under deterministic logspace many-one reductions, already for k = 2 and instances (K₀,K₁) versus (K₀,−K₁) of real rational matrices that form the Kraus pair of a primitive unital channel.
3. On these instances, GL_n(ℂ)-similarity (equivalently GL_n(ℚ)-similarity, by Noether–Deuring), orthogonal similarity and unitary similarity coincide.

This places a unitary three-tensor isomorphism problem, the action (U, Ū, id) on k×n×n tensors, which is the matrix-tuple case of the unitary problems of #5, exactly in C=L over ℂ. #5 gives zero-error expected-polynomial algorithms for orthogonal and unitary three-tensor isomorphism over finite fields on a recognized source class.

**Entries used.**
- #16 (Equality.md, read): the "Binary pure-ancilla hardness" section, K₀ = CQ, K₁ = sCT with c = 3/5, s = 4/5. Its facts: both tuples are primitive with common unital channel; Tr K₀ = c ≠ 0 forces the gauge phase to be 1; g = 0 yields an explicit orthogonal S with SK₀S⁻¹ = K₀ and SK₁S⁻¹ = −K₁; and the stationary outputs differ when g ≠ 0. Also its membership counting argument (GapL sums over synchronized paths).
- #5 (`Problem18/README.md`, headline only) supplies the problem class (unitary and orthogonal tensor isomorphism). It is used as the target object, not as a tool.

**Proof.**

1, the trace criterion (Specht–Wiegmann). A ≅_U B iff Tr W(A,A*) = Tr W(B,B*) for every word W in the 2k letters A_i, A_i* (empty word included). Necessity is clear. For sufficiency, let π_A and π_B be the induced *-representations of the free unital *-algebra F on ℂ^n. The image 𝒜 = (π_A⊕π_B)(F) is a finite-dimensional C*-algebra ⊕_j M_{m_j}, and π_A ≅ ⊕_j μ_j^A ρ_j, π_B ≅ ⊕_j μ_j^B ρ_j, where ρ_j are the inequivalent irreducible representations of 𝒜. Finite-dimensional *-representations decompose orthogonally because invariant subspaces have invariant complements. Choose x ∈ F mapping to the central projection of block j. Then Tr π_A(x) = μ_j^A m_j and Tr π_B(x) = μ_j^B m_j, so μ^A = μ^B. Equivalent *-representations are unitarily equivalent, so some unitary U satisfies UA_iU* = B_i.

1, finite test. Tr W = vec(I)ᵀ(M_W ⊗ I)vec(I), so f(W) = Tr W(A) − Tr W(B) is computed by a weighted automaton of dimension N = 2n². By the span argument of Theorem C, Step 1, f ≡ 0 iff f vanishes on all words of length ≤ N−1. Add a padding letter acting as the identity in both copies. Then f ≡ 0 iff Z = Σ_{|W|=N−1} |f(W)|² = 0 over the padded alphabet; each short word is repeated, but all terms are nonnegative. Clear denominators by one common Gaussian integer. Then |f|² = (Re f)² + (Im f)², and the sum over W of products of two path-counts along the same guessed W is a GapL function: a logspace machine guesses W letter by letter and runs two synchronized paths, exactly as in #16's membership proof. So USIM = {Z = 0} ∈ C=L.

2. #16's logspace reduction maps a C=L-complete instance (gap g) to (K₀,K₁).
- If g = 0, #16's explicit gauge S (orthogonal, built from reflections transported by orthogonal gates) satisfies SK₀S* = K₀ and SK₁S* = −K₁.
- If g ≠ 0, the stationary outputs of (K₀,K₁) and (K₀,−K₁) differ (#16). A unitary similarity would preserve the common stationary state I/dim and hence the output. So no unitary similarity exists.
Thus (K₀,K₁) ≅_U (K₀,−K₁) iff g = 0.

3. Suppose S ∈ GL satisfies SK_iS⁻¹ = K'_i with K' = (K₀,−K₁). Trace preservation of K' gives Σ K_i*(S*S)K_i = S*S, so S*S is a fixed point of the dual channel E*. E is irreducible with a unique stationary state, so its eigenvalue 1 is simple (Evans–Høegh-Krohn), and the same holds for E*. Since E*(I) = I, S*S = cI with c > 0, and S/√c is unitary.
- Over ℚ versus ℂ: similarity of modules over ℚ⟨x,y⟩ after field extension implies similarity over ℚ (Noether–Deuring; Curtis–Reiner 29.7).
- Orthogonal versus unitary for real tuples: if UA_iU* = B_i with A, B real, then S = UᵀU is a symmetric unitary commuting with all A_i and A_iᵀ. Take R, the symmetric unitary square root of S that is a polynomial in S (simultaneous orthogonal diagonalization of Re S and Im S). Then O = UR⁻¹ satisfies OᵀO = I and O*O = I, so O is real orthogonal, and OA_iOᵀ = UA_iU* = B_i. ∎

**Known versus new.** Hoang–Thierauf (CCC 2000) prove that single-matrix GL-similarity is AC⁰(C=L)-complete. So C=L-hardness of GL-similarity of pairs is not new, and part 3's GL clause is only structural. Membership of unitary similarity in C=L (Specht–Wiegmann plus automaton equivalence) is plausibly folklore. I found no statement of C=L-hardness for unitary or orthogonal similarity of tuples. The repo grep for "unitary similarity", "Wiegmann" and "Specht" found nothing relevant. The hardness, on primitive unital Kraus pairs, is the claimed content.

**Weakest step.** Part 2 takes from #16 that the gauge S built when g = 0 is orthogonal and fixes K₀ exactly. I read that construction ("assign α=1 to f … transport this symmetry along the clock by the prescribed gates"), but I did not re-verify every swap.

---

## Status summary

| Thm | Entries | Status |
|---|---|---|
| A | #19 × #11 | PROVED (upper bound for UID cites Kleene restricted quantification) |
| B | #19 × #3 | PROVED |
| C | #11 × #15 × #16 | PROVED (decidability possibly folklore; hardness new) |
| D | #17 × #16 × #15 | PROVED |
| E | #16 × #5 | PROVED (unitary hardness new; GL part known, Hoang–Thierauf) |

Killed and known candidates are in the candidate log.
