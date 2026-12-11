# Proofs: provability of reductions and the logical form of OQ 1.9

Status: informal, not independently audited.

## 0. Conventions

**Instances and witness relations.** An instance x encodes q (a prime p and an irreducible polynomial over F_p), n, and two n×n×n tensors T, T′ over F_q. The witness relations are:
- R_TI(x, g): g ∈ GL_n(q)³ and g·T = T′;
- R_SL(x, h): h ∈ SL_n(q)³ and h·T = T′.

Both are polynomial-time, hence PV function symbols (determinant by Gaussian elimination). TI = {x : ∃g R_TI}, TI_SL = {x : ∃h R_SL}, and witnesses have length ≤ |x|.

More generally, A, B ∈ NP are given by PV-definable relations R_A, R_B with witnesses bounded by a term.

**Reductions.** A reduction is a deterministic oracle machine M with a polynomial clock c. A *transcript* t of M on x is the full run, in which every oracle answer is an arbitrary bit. Then t determines the query strings q_1, …, q_k, the answers a_i, and the output out(t). Write Valid(x, t, w) for the statement that t is a run of M on x and w lists, for every i with a_i = 1, a string w_i with R_B(q_i, w_i). This is quantifier-free, a PV formula.

**Correctness.** Corr(M) is the sentence

∀x ∀t ∀w [Valid(x,t,w) → ( ∃i ∃u (a_i = 0 ∧ R_B(q_i,u)) ∨ (out(t) = 1 ∧ ∃y R_A(x,y)) ∨ (out(t) = 0 ∧ ∀y ¬R_A(x,y)) )].

Read it this way: every run whose YES-answers are certified, and whose NO-answers are not refuted, gives the right output. Over the standard model this holds iff M^B decides A. The true run satisfies the hypothesis, and any run satisfying it agrees with the true run on every answer: a certified YES is true, and an unrefuted NO is true. All quantifiers inside the brackets are bounded by terms in |x|.

## 1. Arithmetical form (Result 1)

**Proposition 1.** Corr(M) is Π⁰₁. OQ 1.9 (deterministic Turing) ⟺ ∃(M, c) Corr(M), which is Σ⁰₂.

*Proof.* Inside ∀x the formula is bounded (Δ⁰₀ in the language with exponentiation, or with smash for the bounded-arithmetic reading). A bounded formula is decidable. ∎

**Other versions.**
- Many-one: a special case.
- Randomised (bounded error): Corr_R(M) := ∀x [#{r ∈ {0,1}^{|x|^c} : the run on (x, r) is correct} ≥ (2/3)·2^{|x|^c}]. The count is a bounded computation of x, so Corr_R is again Π⁰₁ and OQ 1.9 is again Σ⁰₂.
- Almost every orbit, with an explicit rate, for example "the bad fraction of rigid orbits of size parameter n is ≤ 1/n": Π⁰₁ correctness, Σ⁰₂ overall.
- With an unspecified o(1) rate the shape becomes ∃M ∀k ∃n₀ ∀n ≥ n₀ (Σ⁰₄); fixing a rate removes this.

*Consequences.*
(i) If OQ 1.9 is false, every (M, c) satisfies ¬Corr(M), a true Σ⁰₁ sentence. By Σ⁰₁-completeness, Robinson's Q proves it.
(ii) Arithmetic sentences have the same truth value in every transitive model of ZF with the same ω. So forcing cannot change OQ 1.9, and an independence from ZFC would be of Gödel type.

## 2. Weak refutations prove P ≠ NP (Result 2)

**Proposition 2.** Let A ∈ NP with relation R_A. Let CL be the Cook–Levin map, sending x to a CNF φ_x, with PV functions tab (a tableau from a witness) and ext (a witness from an assignment). Then PV proves:
- R_A(x, y) → φ_x(tab(x, y)) = 1;
- φ_x(a) = 1 → R_A(x, ext(x, a)).

*Proof.* Cook's construction of PV was designed for exactly this, and both implications are verified by induction on the tableau rows (open induction available in PV). ∎

**Corollary 3.** For each clock c there is c′ with PV ⊢ ∀S [Corr_SAT,c(S) → Corr(M_S)], where:
- Corr_SAT,c(S) := ∀φ ∀a [φ(a) = 1 → Eval_c(S, φ) = 1] ∧ ∀φ [Eval_c(S, φ) = 1 → ∃a φ(a) = 1];
- M_S is the zero-query machine x ↦ Eval_c(S, φ_x), with clock c′.

*Proof.* Put the two implications of Proposition 2 into Corr(M_S). For a zero-query machine, Valid is trivial and Corr reduces to "out = 1 ↔ ∃y R_A". ∎

Applied with A = TI_SL: if T ⊇ PV proves ¬Corr(M) for every machine M with clock c′, then T proves ¬Corr_SAT,c(S) for every S. That is, T proves that SAT is not decided within clock c. Taken as schemes over clocks, T ⊢ ¬OQ 1.9 implies T ⊢ P ≠ NP. ∎

## 3. Refuters (Result 3)

**Proposition 4.** Let ψ(M, x) := ¬[the formula under ∀x in Corr(M)], with clock c fixed. Then ψ is Σ^b_2. If S²₂ ⊢ ∀M ∃x ψ(M, x), there is an FP^NP function R such that ψ(M, R(M)) holds for all M, and |R(M)| ≤ poly(|M|).

*Proof.* Pull the negation inside:

∃t ∃w [Valid ∧ ∀i ∀u (a_i = 0 → ¬R_B(q_i,u)) ∧ ((out = 1 ∧ ∀y ¬R_A(x,y)) ∨ (out = 0 ∧ ∃y R_A(x,y)))].

Merge the inner ∃y into the leading block. What remains is ∃ bounded ∀ bounded quantifier-free, which is Σ^b_2.

S²₂ is axiomatised by bounded formulas, so Parikh's theorem gives a term τ with S²₂ ⊢ ∀M ∃x ≤ τ(M) ψ(M, x). The formula ∃x ≤ τ ψ is Σ^b_2. Buss's witnessing theorem for S²₂ says that the Σ^b_2-definable multifunctions are computable in FP^{Σ^p_1} = FP^NP. Its proof witnesses the whole leading existential block, x included. The length bound comes from τ. S¹₂ ⊆ S²₂, so S¹₂-proofs are covered. ∎

*Remark.* Checking one candidate x is already in FP^NP: run M, answer its TI queries with the NP oracle, and decide TI_SL(x) with the NP oracle. The content of the refuter is *finding* x, which is naively a Σ^p_2 search. For SAT algorithms such refuters can come from self-reducibility. For TI_SL-to-TI reductions no such device is known, because search-to-decision for TI_SL is open.

## 4. Witness production (Result 4)

**Theorem 5.** Let M be a Turing reduction from A to B (both in NP via PV relations), and suppose PV ⊢ Corr(M). Then there is a polynomial-time W with the following property. For all x, t, w with Valid(x,t,w) and out(t) = 1, W(x,t,w) outputs y with R_A(x,y), or a pair (i, u) with a_i = 0 and R_B(q_i, u).

*Proof.* Put Corr(M) into prenex form. Write z = (x,t,w), v = (i,u,y) and y′ for the universally quantified variable of the last disjunct:

∀z ∃v ∀y′ θ(z, v, y′),

where θ := ¬Valid ∨ (a_i = 0 ∧ R_B(q_i,u)) ∨ (out = 1 ∧ R_A(x,y)) ∨ (out = 0 ∧ ¬R_A(x,y′)) is quantifier-free (bounded quantifiers are absorbed by the PV terms bounding v and y′).

PV is a universal theory, so the KPT witnessing theorem applies. There are PV terms f_1, …, f_k such that PV proves

θ(z, f_1(z), y′_1) ∨ θ(z, f_2(z, y′_1), y′_2) ∨ … ∨ θ(z, f_k(z, y′_1, …, y′_{k−1}), y′_k)

for all y′_1, …, y′_k. This disjunction is then true in ℕ.

Fix z with Valid and out = 1. Then θ(z, v, y′) = [(a_i = 0 ∧ R_B(q_i,u)) ∨ R_A(x,y)] does not depend on y′. Take y′_1 = … = y′_k = 0. One of v_j := f_j(z, 0, …, 0) satisfies θ. Let W compute v_1, …, v_k and return the first one that passes the (polynomial-time) check. ∎

**Corollary 6 (OQ 1.9).** If a reduction M of TI_SL to TI has a PV-proof of correctness, then there is a polynomial-time W with the following property. Let (T, T′) be any instance on which M answers YES, and supply TI transporters for M's YES queries. Then W returns an SL³-transporter T → T′; it cannot return a refutation, because the true oracle's NO answers are correct.

*Meaning.* The certificates of M's own YES queries must determine an SL-transporter. On a strongly rigid T this is weak, since one GL-transporter plus a root extraction gives the SL-transporter. On tensors with large Aut(T) it forces M's YES queries to certify enough of det Aut(T) to correct the charge. Model S does not provide such queries cheaply (Corollary C of TensorStructureQueriesSeeOnlyDeterminants concerns decision-to-search, so it does not exclude this directly; README, Open question 3).

## 5. Provability of the known reductions (Result 5)

**Zero padding.** For T ∈ (F^n)^{⊗3}, let P(T) ∈ (F^{n+1})^{⊗3} be T with zero coordinates appended. Claim: PV proves R_TI(T,T′) ⟺ ∃h R_SL(P(T), P(T′)) by explicit witness maps.

(→) Given g, put h_i = g_i ⊕ (det g_i)^{−1}. Then h·P(T) = P(g·T) = P(T′), because the appended coordinate of P(T) is 0 in every slot. It remains to show det h_i = 1. With det defined by Gaussian elimination with a fixed pivot rule, run on g_i ⊕ (d): the last row and column are zero outside the corner. So the elimination of the first n columns uses only the first n rows and performs exactly the steps it performs on g_i, and the last pivot is d. Hence det(g_i ⊕ (d)) = det(g_i)·d. This is proved in PV by induction on the number of elimination steps (open induction on a PV-defined step function).

(←) Given h, let U_i(T) ⊆ F^n be the mode-i support of T: the span of the mode-i fibres, computed by Gaussian elimination as the column space of the mode-i flattening. Equivariance gives h_i U_i(P(T)) = U_i(P(T′)), and U_i(P(T)) = U_i(T) ⊕ 0. Extend h_i|U_i(T) to g_i ∈ GL_n by completing bases; the completions are computed by elimination. Since T ∈ U_1⊗U_2⊗U_3 and g agrees with h there, g·T = T′. Every step is a polynomial-time map whose output is checked by matrix multiplication. Its correctness is an open statement about the output of Gaussian elimination, which PV proves by induction on the elimination steps.

Status: the PV-formalisation of Gaussian elimination is standard but was not written out here. The proof is a sketch at that level.

**Classification of the other repository reductions.** This is by inspection, not by formal proof.
- *Transporter-converting reductions.* Examples: one-query reductions by norm chains and cyclic algebras over number fields; two-commutative-mode reductions; torus-kernel and rank-frame reductions; the conditional geometric-part reduction (Theorem 7 of RigidChargeSplittingAndKummerConservation). Each correctness proof multiplies transporters and uses det(gh) = det g·det h for general matrices. So each is provable in PV + DET_mult plus the field-specific algebra it uses: norm maps, Albert's theorem and Smith normal form are classical algebra with polynomial-time witnesses. For the number-field reductions the arithmetic of number fields enters. We have not checked that all of it is PV-provable, and do not claim it.
- *Almost-everywhere statements.* Examples: Lemma R (random tensors are strongly rigid), Theorem 2 of ChargePseudorandomnessForSpecialLinearTI, the generic results of CoprimeInvariantDegreesOfCubeTensors. These assert bounds on fractions of exponentially large sets, so their natural formalisations need approximate counting, beyond PV.
- *Barrier theorems.* Example: Theorem G. For each (n, q) these are Π⁰₁ statements about finite groups, proved using Landazuri–Seitz. They are not statements about reductions in the sense of Section 0; they bound query models.

## 6. Independence (Result 6)

(a) Corollary 3 in contrapositive: if PV + "SAT ∈ DTIME(n^c)" is consistent for some c, then PV ⊬ ¬OQ 1.9.

(b) Suppose OQ 1.9 is true and no correct reduction has a PV-proof. Theorem 5 is a necessary condition for a PV-proof, not a sufficient one, so this does not follow merely from the absence of witness-producing reductions. What does follow is that any PV-provable resolution yields the witness map W of Corollary 6.

(c) A refutation in S²₂ yields the FP^NP refuter of Proposition 4. Such a refuter is a uniform, explicit witness to the separation, which is stronger than the bare Π⁰₂ statement.
