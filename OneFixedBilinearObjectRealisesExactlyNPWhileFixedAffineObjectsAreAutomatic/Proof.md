# Proofs

Status: informal, not independently audited. "Base package" means FixedObjectUniversalityForDecisionProblems; its Lemma 1.1, Theorems 1.2, 1.3, 2.1, 3.1 and 4.3 are used as stated there.

## 1. Any uniformly c.e. family on one object

**Lemma 1.1′.** For every c.e. relation 𝒱 ⊆ ℕ² there is a finite system 𝒮_𝒱 of equations of the forms z = x + y, z = x·y, z = 1, z = E, z = N in integer unknowns, with E and N occurring once each, such that 𝒮_𝒱 with E := e, N := n is solvable iff (e, n) ∈ 𝒱.

*Proof.* The proof of the base Lemma 1.1 uses only that {(e, n) : n ∈ W_e} is c.e. and so has a Diophantine representation (DPRM). Apply it to 𝒱. ∎

**Theorem 1.** Let P have a pinned bilinear interface for some B with B ⊗ ℚ ≠ 0, and let (V_e) be uniformly c.e., i.e. 𝒱 = {(e, n) : n ∈ V_e} is c.e. Then there are X* and m_0, m_1, m_2 with R_e = V_e for all e.

*Proof.* The proofs of the base Theorems 1.2 and 1.3 compile the system of Lemma 1.1 into a B-system whose parameters occur only as two right sides. They use nothing about that system beyond its form. Feed them 𝒮_𝒱 and apply base Theorem 2.1. For unimodular B this is complete; for general B it inherits the status of base Theorem 1.3. ∎

**Corollary 1.1 (exactly NP).** Fix a computable enumeration (N_e) of pairs (M, c), M a nondeterministic Turing machine and c ∈ ℕ, and let L_e be the set of n accepted by M within (ℓ(n) + 2)^c steps. Then {L_e} = NP: each L_e is in NP, and each NP language is accepted by some M within such a clock. 𝒱 = {(e, n) : n ∈ L_e} is decidable, so Theorem 1 applies and {R_e : e ∈ ℕ} = NP. The same argument with deterministic machines and polynomial clocks gives P, and with polynomial-space clocks PSPACE. ∎

The base Theorem 2.1 gives "all c.e. sets". Here the set of sections is pinned down exactly, which needs the clock: without it, the sections would include sets outside NP.

## 2. The honest version under NP = D

**NP = D (Yu).** For every NP set Z ⊆ ℤ^m there are G ∈ ℤ[z_1, …, z_m, w_1, …, w_k] and a polynomial p such that: z ∈ Z ⟹ ∃w ∈ ℤ^k with ℓ(w) ≤ p(ℓ(z)) and G(z, w) = 0; z ∉ Z ⟹ G(z, w) ≠ 0 for all w ∈ ℤ^k. (Statement as used in NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers; ℓ of a tuple is the sum of bit lengths.)

**Lemma 2.1 (clock inside the equation).** Let c(e) be the clock exponent of N_e. The set

  Z = {(e, n, T) ∈ ℕ³ : T = 2^{(ℓ(n)+2)^{c(e)}} and N_e accepts n within log₂T steps}

is in NP. *Proof.* The input has length ≥ ℓ(T) = (ℓ(n) + 2)^{c(e)} + 1. Checking the form of T takes time polynomial in the input length. Guess a computation of N_e of log₂ T steps and check it by a universal simulator, in time polynomial in ℓ(e) + log₂ T. ∎

So n ∈ L_e ⟺ ∃T (e, n, T) ∈ Z, and the T is unique, of bit length (ℓ(n) + 2)^{c(e)} + 1.

**Theorem 2.** (a) *Polynomial form.* With G for Z from NP = D: n ∈ L_e ⟺ ∃T, w ∈ ℤ G(e, n, T, w) = 0, and every n ∈ L_e has such a witness with ℓ(T, w) ≤ q_e(ℓ(n)) := (ℓ(n)+2)^{c(e)} + 1 + p(ℓ(e) + ℓ(n) + (ℓ(n)+2)^{c(e)} + 1).
(b) *Standard pairing on ℤ^r, r ≥ 1.* There is one fixed B-system pattern Γ* with right sides c^0 + e ε_{k_E} + n ε_{k_N} whose answer sets are exactly the L_e, and each n ∈ L_e has a solution of bit length ≤ C·(q_e(ℓ(n)) + ℓ(e)) + C for a constant C depending on Γ* only.
(c) *Rank-3 completion.* The same holds for one fixed partial integer matrix with fixed entries in {0, 1} and two entries e and n: it has an integer completion of rank 3 iff n ∈ L_e, and then one whose entries have bit length polynomial in q_e(ℓ(n)) + ℓ(e).

*Proof.* (a) Soundness and completeness are those of NP = D for Z, plus uniqueness of T. Since G and T do not depend on n except through Z, the bound is as stated.
(b) Write G(z_E, z_N, T, w) = 0 as a straight-line program from the unknowns and the constant 1 (base Lemma 1.1, without the four-squares step, because the unknowns of NP = D are already integers). The program has fixed length L and fixed degree d. If all inputs have bit length ≤ β, every intermediate value has bit length ≤ d·β + L' for a constant L' (each multiplication at most adds bit lengths, each addition adds one bit, and the program is fixed). Base Theorem 1.2 compiles this into Γ*: in the standard frame E_a = F_a = ε_a, the unknown u_z = v_z = z ε_1, so the B-solution has the same entries as the program values, plus 0 and 1. With β = max(ℓ(e), ℓ(n), q_e(ℓ(n))), the bound follows. Conversely every B-solution gives a solution of the program after the frame change, so the answer sets are exactly the L_e.
(c) Base Theorem 4.3 compiles the same program into a one-term pattern of rank 3. In its construction every carrier coordinate is ± a program value or a constant in {0, 1}, every link is a copy up to sign, and the multiplication gadget stores −xy. So with the standard frame the completion constructed from a program solution has entries of bit length ≤ max program value + 1. Equivalence with solvability is base Theorem 4.3 with Lemma 1.1′ in place of Lemma 1.1. ∎

**Converse.** Suppose some H ∈ ℤ[e, n, w] has the property: for every L ∈ NP there is e with L = {n : ∃w H(e, n, w) = 0}, and every n ∈ L has such a w of bit length ≤ q(ℓ(n)) for a polynomial q depending on L. Then each NP set L ⊆ ℕ is honestly Diophantine via H(e_L, ·, ·), which is NP = D for subsets of ℕ. ∎

Remark. In (b) and (c), "witness" means a solution of the fixed system or a completion of the fixed matrix with the given (e, n), not a pair (T, w). A *bounded* object ("a completion with entries of bit length ≤ q_e(ℓ(n)) exists") has the same answer sets for each e. A single budget q independent of e cannot work for all e at once, by the nondeterministic time hierarchy theorem.

## 3. Affine ceiling, automatic form

**Theorem 3.** Let Γ be an affine pattern with integer unknowns (or natural unknowns), and c^0, d_1, d_2 fixed. Let A = {(e, n) ∈ ℕ² : ∃x Σ_i a_{k,i} x_i = c^0_k + e d_{1,k} + n d_{2,k} for all k}. Then A is definable in (ℕ; +), and hence recognised by a synchronous two-tape finite automaton on base-2 expansions (padded to equal length). Each section A_e is ultimately periodic.

*Proof.* Base Theorem 3.1: for integer unknowns, A is the intersection of ℕ² with a coset of a subgroup of ℤ² (or empty); a subgroup of ℤ² is given by finitely many linear congruences and linear equations with integer coefficients, all Presburger-definable. For natural unknowns, A is semilinear, i.e. Presburger-definable (Ginsburg–Spanier). Presburger-definable subsets of ℕ^k are exactly the subsets recognisable by synchronous automata in every base b ≥ 2 (Büchi 1960 for definable ⇒ recognisable, which is the direction used; Bruyère–Hansel–Michaux–Villemaire 1994 and Cobham–Semenov for the full characterisation). A section of a semilinear subset of ℕ² is a semilinear subset of ℕ, which is a finite set together with finitely many arithmetic progressions, hence ultimately periodic. The automaton is computable from the Presburger formula, which is computable from Γ by Smith normal form or quantifier elimination. A synchronous automaton runs in linear time with constant memory. ∎

**Corollary 3.1.** Bilinear patterns in which one argument of every product is a fixed vector are affine (base Corollary 3.2). So for a problem with an affine interface, no fixed object has a section outside the ultimately periodic sets; for one with a bilinear interface (B ⊗ ℚ ≠ 0), Theorem 1 gives a fixed object with every c.e. set as a section and another with exactly NP. ∎

## 4. Remark on ETH

ETH false means that 3-SAT with N variables is solvable in time 2^{o(N)}. A fixed answer set L_e with clock t(n) = (ℓ(n) + 2)^{c(e)} reduces to 3-SAT by Cook–Levin with the oblivious simulation of Pippenger–Fischer, with Θ(t log t) variables. This gives time 2^{o(t log t)} for L_e, while trying all certificates takes 2^{O(t)}. So the falsity of ETH transfers to fixed objects only through linear-size reductions, which are not available in general. We state no theorem here.
