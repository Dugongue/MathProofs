# S4: meta-theory of the solver lens (2026-12-05)

> **Later corrections.**
> - The padding lemma is proved over fields. Over Z it relies on freeing, which is open ([PeetersAndFreeingOverZ](PeetersAndFreeingOverZ.md)).


Statuses: PROVED (complete informal proof, self-audited) / CONDITIONAL / SKETCH / OPEN / KILLED.
Citation tags: [read] = statement checked in the source PDF this work; [mem] = from memory, not re-read.

Sources read: Shitov, "How hard is the tensor rank?", arXiv 1611.01559v1, Theorems 2, 3, 7, Corollaries 4, 5, Observation 8, Lemmas 9, 11, 13–16 [read]. Koymans–Pagano, arXiv 2412.01768v3, Theorem 1.1: HTP has a negative answer for every infinite ring finitely generated over Z [read]. earlier repository results: Top10CrossoverProofs/BilinearComplexityTrichotomy.md, ComplexityPhaseDiagrams/FrameworkAndLaws.md (laws L1–L6, honest restriction D2, warning W), ProblemsAsDials.md, research/problem-classes-20261203/PhaseDiagramsInCoordinates.md (D_X).

Notation. A commutative ring with polynomial-time arithmetic and equality. For a 3-tensor T over A, rank_A T = least r with T = Σ_{i≤r} a_i⊗b_i⊗c_i, a_i,b_i,c_i over A. A bilinear straight-line algorithm over A with r products computing the bilinear map of T is the same thing (absorb output coefficients into c_i); so BILSYN_A := {(T,r) : rank_A T ≤ r}. HTP(A) := solvability over A of finite polynomial systems with coefficients in A.

---

## 1. Tally barrier

**Theorem A.** Let C be any solver class with a cost function, (T_n) any sequence of targets (no computability assumed), and suppose cost(T_n) ≤ p(n) for a polynomial p. Let L = {(1^n, bin R) : cost(T_n) ≤ R}.
(a) L ≡^p_m S for a sparse set S (provided L ≠ ∅ and L ≠ everything). Hence: L NP-hard under ≤^p_m ⇒ P = NP (Mahaney 1982 [mem]); under ≤^p_btt ⇒ P = NP (Ogihara–Watanabe 1991 [mem]); under ≤^p_T ⇒ NP ⊆ P/poly ⇒ PH = Σ₂^p (Karp–Lipton 1980 [mem]).
(b) The barrier is complexity-theoretic only. Under computable many-one reductions a tally set can be Σ⁰₁-complete ({1^e : e ∈ K}). So "NP-complete" is excluded for a uniform target family, "undecidable" is not.
(c) Succinct form. If the targets T_n are computable in time poly(n) and correctness of a cost-R solver is verifiable in time poly(n) (e.g. rank over F_q), then L ∈ NP, its binary version L_bin = {(bin n, bin R)} ∈ NE, and L ∈ P ⟺ L_bin ∈ E (Book 1974 [mem]). The only meaningful hardness statement for a fixed family is NE-hardness of L_bin; with E ≠ NE it would put L in NP∖P.

Proof. (a) Let S = {(1^n, bin R) ∈ L : R < p(n)}, with binary numerals written without leading zeros. Strings of length k in S number at most k·p(k), so S is sparse. Reduce L to S: on input (1^n, R), if R ≥ p(n) output a fixed member of S, else output the input. S ≤ L by inclusion map plus rejecting R ≥ p(n) to a fixed non-member. Then quote the three theorems. (b) Immediate. (c) A witness is a cost-R solver of size poly(n) = 2^{O(|bin n|)}; Book's correspondence between tally sets in P/NP and binary sets in E/NE. ∎

Consequence for the concept. For the fixed tensors ⟨n,n,n⟩, "MatMul(R) is NP-complete" is false unless P = NP, under m-, btt- and (modulo PH collapse) Turing reductions. A synthesis family Syn(Φ,C) = {(T,R) : T ∈ Φ, cost_C T ≤ R} can be NP-complete (P ≠ NP) only if the target family Φ has superpolynomially many members of encoding length ≤ k for infinitely many k; the census of Syn is at most census(Φ)·poly. Structured families that pass this test and have proved hardness: all tensors (Håstad; Shitov Thm 2), single bilinear forms with don't-care entries at fixed budget 3 (Shitov Thm 7, see §2). Masked/partial matmul sub-tensors of ⟨n,n,n⟩ (2^{n²} targets) pass the census test; their hardness is treated in [S1](SynthesisOverRings.md) question.

Open (honest residue). L_Z = {(1^n,R): rank_Z⟨n,n,n⟩ ≤ R} and L_Q are c.e. (enumerate decompositions). L_C, L_R are decidable (Tarski / ACF elimination). Whether n ↦ rank_Z⟨n,n,n⟩ or rank_Q⟨n,n,n⟩ is computable: OPEN (no algorithm known to us). By (a) neither is NP-hard under ≤^p_m unless P = NP, even though neither is known to lie in NP.

Status: PROVED (cited theorems [mem]). Novelty: application of standard theorems; not new as mathematics.

---

## 2. Synthesis ≡ Diophantine transfer and the ring dichotomy

**Theorem B.**
(i) For every commutative A: BILSYN_A ≤^p_m HTP(A). [Trivial: T = Σ a_i⊗b_i⊗c_i is a cubic system in 3r·dims unknowns.]
(ii) A an integral domain: HTP(A) ≤^p_m BILSYN_A (Shitov Thm 2/3 [read]).
(iii) For every commutative A: HTP(A) ≡^p_m MASKSYN_{3,A}, where MASKSYN_{3,A} = {incomplete matrices M over A ∪ {*} admitting a completion of rank ≤ 3 over A} = "is there a 3-product bilinear algorithm over A for some bilinear form agreeing with the specified coefficients". (Shitov Thm 7 / Cor 12 [read]; Shitov states it for commutative rings R ⊆ S with zero divisors allowed.)
(iv) NEW (extension). A = A_1 × … × A_m a finite product of integral domains with effective arithmetic: HTP(A) ≤^p_m BILSYN_A.
(v) Retraction monotonicity. If ρ: A → D, σ: D → A are ring maps with ρσ = id, then rank_A(σT) = rank_D(T); so BILSYN_D ≤^p_m BILSYN_A.

Proof of (iv). Run Shitov's construction on F over A: incomplete matrix B(F) (Definition 10) and Derksen tensor T(B) with ℓ stars, threshold ℓ+3. Whether ψ(u,v) is constant or equal to some f ∈ F is decided over A (effective equality). Project to A_j: B_j has the same star set, specified entries are projections. Decompositions over A are exactly tuples of decompositions over the A_j padded with zero terms, so rank_A T ≤ ℓ+3 ⟺ ∀j rank_{A_j} T_j ≤ ℓ+3. For each j: (1) If ξ solves F_j then W(ξ) completes B_j: a specified entry is ψ = c over A, so ψ_j(ξ) = c_j, or ψ = f ∈ F, so ψ_j(ξ) = f_j(ξ) = 0. (2) Conversely Lemma 11's proof uses only the identity E-block, entries that are formally zero polynomials (e.g. (−h,g,g)·(g,0,h)), and the zeros at ((0,0,1),(1,0,f)) for f ∈ F; all are specified in B_j, so every rank-3 completion of B_j yields a solution of F_j. (3) Lemmas 13–16 for the domain A_j use only Lemma 11, the E-block and the fact that every column of U has a constant entry, so rank_{A_j} T_j ≤ ℓ+3 ⟺ B_j has a rank-3 completion. Chain: rank_A T ≤ ℓ+3 ⟺ ∀j F_j solvable over A_j ⟺ F solvable over A. ∎
Proof of (v). σ is injective. ≤ by applying σ to a D-decomposition; ≥ by applying ρ to an A-decomposition of σT. ∎

**Corollary B′ (solver-lens ring dichotomy).** Let A ≠ 0 be finitely generated over Z.
- A finite: BILSYN_A and MASKSYN_{3,A} ∈ NP. MASKSYN_{3,A} is NP-complete. BILSYN_A is NP-complete whenever A ≅ A_1 × A′ with A_1 retracting (unital ring maps) onto a finite field, e.g. finite products of finite fields and of equicharacteristic finite local rings (Cohen/Teichmüller coefficient field). Use rank_A(T,0) = rank_{A_1}(T) componentwise, then (v). Note that a product factor is not itself a unital retract.
- A infinite: MASKSYN_{3,A} is undecidable (Thm 7 + Koymans–Pagano Thm 1.1 [read]). BILSYN_A is undecidable when A is a domain, a finite product of domains with one infinite factor, or retracts onto an infinite domain (e.g. Z[ε]/(ε²), Z[x,y]/(xy), any ring with a ring map to Z).
Proof. NP-hardness of HTP(A) for any nonzero commutative A: Shitov Obs. 8's 3-SAT system y²=y, clause polynomials = 1; a solution reduced modulo a maximal ideal is Boolean. Membership in NP is a finite witness. Undecidability: HTP(A) is undecidable (KP 1.1), apply (iii)/(ii)/(iv)/(v); for the product case embed the infinite-factor instance with zeros elsewhere. ∎
OPEN: NP-hardness of BILSYN_{Z/4} (mixed-characteristic finite local rings); undecidability of BILSYN_A for A = Z[x]/((x²+1)²). Its only infinite domain quotient is Z[i]; no section exists, since solving y²+1 = 0 with y ≡ x needs 2x·a ≡ −1 in Z[i]. Shitov's Lemma 16 uses a fraction field and is the obstacle.

Comparison with the Manin dichotomy (the bilinear-systems trichotomy in this repository): fixed B, raw systems Σ a_ij B(u_i,v_j) = c; zero image ⇒ trivial, finite nonzero ⇒ NP-c, infinite ⇒ c.e.-complete. Taking B = μ_A (multiplication A×A→A) the image is A itself. So the solver-lens dichotomy for "bilinear algorithms over A" is the Manin dichotomy at B = μ_A, phase for phase: decidable ⟺ A finite, NP-complete when finite and nonzero. The solver-lens analogue of the image subgroup is the coefficient ring of the solver class. The equivalence is via HTP(A) on both sides (computable many-one for c.e.-completeness; polytime for the finite branch).

Status: (i),(ii),(iii) cited [read]; (iv),(v), B′ PROVED. Weakest step: (iv) step (2)/(3), where I checked which entries and hypotheses Shitov's Lemmas 11/13/16 use, not every line of his proof; Thm 7 for non-domains is taken from Shitov's statement.

---

## 3. Monotonicity

Setting. Order the problem's coordinates (budget r, tensor order d, coefficient ring A). Per law D2 of [ComplexityPhaseDiagrams](https://github.com/Dugongue/MathProofs/tree/main/ComplexityPhaseDiagrams), a coordinate is honest (and the phase map order-preserving) when moving down is a P-recognisable restriction of instances. The budget axis is not of this kind: Syn_r ⊆ Syn_{r+1} as sets, but nested languages carry no complexity order.

**Lemma W (padding).** Over any field F, rank(T ⊕ ⟨1⟩) = rank T + 1, and zero-padding preserves rank.
Proof. If T ⊕ e⊗e′⊗e″ = Σ_{i≤s} a_i⊗b_i⊗c_i, contracting with the new third coordinate φ gives Σ φ(c_i) a_i⊗b_i = e⊗e′ ≠ 0, so some φ(c_s) ≠ 0. Let ψ: W⊕F → W be the projection onto W along c_s. Apply ψ in mode 3, then the coordinate projections U⊕F→U, V⊕F→V killing e, e′. The result is T, written with s−1 terms. Zero-padding: project back. ∎ (The same proof works over local rings, since some φ(c_i) is a unit.)

**Theorem C (budget window, F = F_q).** For N×N×N tensors over F_q and a polytime r(·) (N in unary), let RANK_r = {T : rank T ≤ r(N)}.
(a) r bounded by a constant: RANK_r ∈ P.
(b) r(N) ≥ N²: every tensor qualifies (T = Σ_{i,k} e_i⊗T(i,·,k)⊗e_k); P.
(c) If N^ε ≤ r(N) and N − r(N) ≥ N^ε for large N (e.g. r = ⌊αN⌋, 0<α<1): RANK_r is NP-complete.
So along the budget axis the phase sequence is P → NP-c → (open for N < r < N²) → P. Hardness is not monotone in the budget, and nothing is undecidable at any r.
Proof. (a) Reject if a flattening rank exceeds r (rank ≥ flattening rank). Otherwise restrict to the flattening images U′⊗V′⊗W′ (dims ≤ r); projections that fix U′, V′, W′ preserve rank, so brute-force over ≤ q^{3r²} tuples. (c) NP: witness decomposition. Hardness: 3-SAT → system over F_q (Obs. 8) → Shitov tensor T of format H×H×(ℓ+1), threshold ℓ+3 (Thm 2, F_q a domain). Let D = max(|H|, ℓ+1), c = D − ℓ − 3. Pick the least N with r(N) ≥ ℓ+3 and N − r(N) ≥ c (polynomial by the N^ε bounds). Set k = r(N) − ℓ − 3 and output T ⊕ ⟨k⟩ zero-padded to N³ (fits since N ≥ D + k). By Lemma W, its rank ≤ r(N) ⟺ rank T ≤ ℓ+3. ∎

**Theorem C′ (masked budget profile over Z; earlier repository results + Shitov).** For integer matrix completion (masked single-form synthesis), with N×N partial matrices:
- budget 2: NP-complete ([ManinAIFrontiers](https://github.com/Dugongue/MathProofs/tree/main/ManinAIFrontiers); not re-audited here);
- every fixed budget r ≥ 3: undecidable. For r = 3 this is Shitov Thm 7 with A = Z plus MRDP. For r > 3, adjoin an (r−3)×(r−3) identity block in a direct sum with all off-diagonal entries specified 0: every completion is block-diagonal [X,0;0,I]. Over the PID Z, the factorisation rank equals rank_Q (Smith form), which adds on block-diagonal matrices, so the rank is ≤ r ⟺ rank X ≤ 3. PROVED.
- r(N) ≥ N: trivial (P).
Reading upward from r = 1 (status of budget 1 over Z not checked): ? → NP-c → undecidable → … → P. Squeezing the budget from 3 to 2 makes the problem easier, which is the reverse of the concept's "over-compression ⇒ undecidable".

**Theorem D (which axes are monotone).**
(1) Order axis: monotone. T ↦ T⊗e_1 embeds order-d rank into order-(d+1) rank, rank-preserving over any ring. The jump d = 2 → 3 is the honest k-SAT analogue: matrix rank is in P over every field (Gaussian elimination) and over Z (Smith normal form, polytime by Kannan–Bachem [mem]; for PIDs rank_A = rank over the fraction field). Order 3 is NP-c over F_q and undecidable over Z (Shitov Cor 4). So over Z the order axis goes P → undecidable with no NP step.
(2) Ring axis: monotone along retractions (Thm B(v)), not along inclusions. F_p ⊂ F̄_p goes from NP-c to decidable (ACF elimination); Q ⊂ R goes from ≡ HTP(Q) (open) to ∃R-complete; Z ⊂ Q goes from undecidable to open.
(3) Budget axis: not monotone (Theorem C). Over Z: r = 1 decidable, r part of the input undecidable, r ≥ N² trivial.
(4) No undecidability from budget alone. If, for a solver class C, cost-≤R solvers for size-n targets are strings of length ≤ poly(n,R) over a finite alphabet and correctness is polytime verifiable, then Syn_C(r(·)) ∈ NP for every polytime r. Undecidability in a synthesis problem therefore needs either infinitely many solvers at fixed cost (an infinite coefficient domain, i.e. HTP(A)), or undecidable correctness (loops, Rice). The concept's Regime 3 is not a budget phenomenon for straight-line classes. Loop/register classes are treated in [S2](RegisterBudgets.md).
Status: Lemma W, Thm C, Thm D PROVED. "P → NP-c → undecidable is universal": KILLED by C and D(1),(2),(3). Weakest step: C(c) relies on Shitov Thm 2 over F_q (read); the range N < r(N) < N² is OPEN.

---

## 4. The five implications

I1 "Complexity is a property of the channel; uniform objects become undecidable when the solver is squeezed." KILLED as stated, rescued as Theorem A: for a uniform target family NP-completeness is impossible (P ≠ NP). Undecidability is not excluded, but no instance is known: over F_q, R, C it is decidable, and over Z, Q it is OPEN. Hardness is a property of the pair (target family, solver class), and needs a dense target family.

I2 "Surplus → critical → over-compression = P → NP → Halting." KILLED: Theorem C (both ends P over F_q), Theorem D(4) (budget alone never yields undecidability for finite-description classes), D(3) over Z.

I3 "AlphaTensor below 49 navigates NP-c rank, and further hits non-constructive Regime 3." KILLED. rank_{F_2}⟨4,4,4⟩ is one fixed instance: decidable by finite search over ≤ 2^{48·48} candidates, so no complexity class attaches to it. AlphaTensor's 47-product F_2 decomposition (Fawzi et al. 2022 [mem]) is an upper bound; the exact value is unknown but finite and constructive. The rescued content is only Theorem A(c): the succinct family is in NE, and the general-tensor problem is NP-hard (Håstad / Shitov), which is a different problem.

I4 "R as inverse temperature; critical R = spin glass; low R frozen with uncomputable ground state." KILLED as a complexity statement. Complexity is non-monotone in R (Theorem C), so no monotone map R ↦ phase exists. Below rank the solution set is empty, not frozen-uncomputable. earlier repository results's order parameters D_X (PhaseDiagramsInCoordinates.md) are for counting classes and explicitly do not cover decision phases. SKETCH of the only physics content that survives: at R = rank the solution variety can be a single symmetry orbit (de Groote 1978 [mem]: rank-7 decompositions of ⟨2,2,2⟩ form one orbit), i.e. "ground-state degeneracy = symmetry group". Above rank it is positive-dimensional. This is a geometry fact, not a complexity phase.

I5 "Caps force an optimiser into NP-hard search, then Turing-complete steganographic state reuse." KILLED: a fixed benign objective is a uniform family (Theorem A: not NP-hard unless P = NP), and caps on straight-line resources never yield undecidability (D(4)).

---

## 5. Solver lens versus object lens

**Theorem E (reparameterisation).** (1) Every synthesis problem "∃ solver s ∈ C_R ∀ input x: s(x) = f_T(x)" is an object-lens problem whose instance is the target T and whose template is the structure (C_R, correctness). It has one extra ∀-block over inputs. (2) For algebraic straight-line classes over an infinite integral domain, correctness is a polynomial identity. By the identity theorem it is equivalent to equality of coefficients, so the ∀-block collapses and synthesis is existential, i.e. Diophantine over A. With Theorem B(ii) the solver lens for (bilinear, A) and the object lens HTP(A) are polytime-equivalent; with B′ and earlier repository results, it matches Manin at B = μ_A phase for phase. (3) The collapse is specific: over finite rings, functional and formal correctness differ for non-multilinear products (x^q = x), so functional synthesis is a genuinely different (Σ₂-shaped, finite) problem. For loop classes the ∀-block survives (Π⁰₁ correctness), giving Σ⁰₂-shaped synthesis. Its existence-vs-verification split is treated in [S2](RegisterBudgets.md).
Verdict: the duality is a reparameterisation, not a new axis of phenomena. The solver class plays the role of a template (as in CSP(Γ)), the target is the instance, the coefficient ring is the "image module", and the budget R is the number-of-variables/shape coordinate of a Diophantine system, which is non-monotone (Theorem C). The one thing the solver lens adds is the ∃∀ shape, which matters only off the algebraic straight-line case. Status: PROVED (1),(2). (3) is an observation. Novelty: program-synthesis-as-∃∀ is standard (CEGIS literature [mem]).

---

## Novelty search
A repository search for mahaney / tally / sparse set / direct sum conjecture / JaJa / shitov found no collision. ComplexityPhaseDiagrams already has the general order laws (L1–L6, warning W); nothing here contradicts them. Theorem C is the solver-lens instance of "non-honest coordinates need not be monotone". Theorem B(iv)/(v), Corollary B′ in its unmasked form, and the Manin(μ_A) identification were not found in earlier repository results. Their mathematical depth is low.
