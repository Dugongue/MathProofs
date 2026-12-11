# Proofs

## 0. Setting (as in 4bd2f9a)

A structure M is countable, in a finite relational signature, with elements coded by strings. A device D = (M_N)_{N ≥ 1} is an increasing chain of finite subsets with union M; it is *polynomially coded* if codes of elements of M_N have length ≤ p(N) and membership in M_N **and the atomic relations of M** are decidable in polynomial time. BEX(M, D): given a primitive positive formula φ (a finite conjunction of atoms R(t_1, …, t_r) and t = t′, each t a variable or a parameter given by its code) and N in unary, decide whether the variables can be assigned elements of M_N so that φ holds. Since a certificate is an assignment of codes of length ≤ p(N) and every atom is checked in polynomial time, **BEX(M, D) ∈ NP for every polynomially coded (M, D)**.

A^∧ = {⟨w_1, …, w_k⟩ : k ≥ 0, every w_i ∈ A}.

## 1. The gap (Result 0)

In 4bd2f9a, Proof §1, the structure M_A has universe {0,1}* and relations S_0, S_1, E and U = 1·W ∪ 0·A. For w ∈ {0,1}*, 0w ∈ U ⟺ w ∈ A, so U ∈ P ⟺ A ∈ P (a one-query reduction each way, using a fixed word of 1W). Proof §2 applies M_A to a Ladner set A ∉ P. Hence U ∉ P and (M_A, D) is not polynomially coded; Theorem B's negative direction exhibits a problem outside the class it quantifies over. The text of §1 records this itself ("U is decidable in polynomial time relative to A").

The same holds for Theorem E (A = GI: U ∈ P iff GI ∈ P, and the theorem is only interesting when GI ∉ P) and for Theorem C, where U ⊆ {2^{2^k}} is chosen not in P as a unary set; with binary codes membership costs even more. So B, C and E are not proved in the stated setting. Theorem D (finite devices) is unaffected.

The repair must keep every relation in P and still let one fixed structure carry an NP set that is not in P. The NP witness has to be supplied by the existential variables, not stored in a predicate.

## 2. The structure M_V (Result 1)

Fix A ∈ NP with ∅ ≠ A ≠ {0,1}*. Choose a polynomial-time V and a strictly increasing polynomial p with A = {z : ∃a ∈ {0,1}^{p(|z|)} V(z, a)}. Let A′ = 0A ∪ 1{0,1}*. Then A′ ∈ NP with verifier V′ and the same p:
- V′(1z, a) = 1 for every a;
- V′(0z, a) = 1 iff V(z, a↾p(|z|)) = 1 and the remaining p(|0z|) − p(|z|) bits of a are 0;
- V′(ε, a) = 0.

**The structure.** Universe W = {0, 1, #}*. One binary relation

R = {(x, #·x·a) : x ∈ {0,1}*, a ∈ {0,1}^{p(|x|)}, V′(x, a) = 1}.

Device: M_N = words of length ≤ N, coded by themselves (two bits per letter). Membership in M_N is a length check. R ∈ P: given (x, y), check that x ∈ {0,1}*, that y = #·x·a with |a| = p(|x|) and a ∈ {0,1}*, and run V′. So (M_V, D) is polynomially coded.

**Fact (parent determined).** If (x, y) ∈ R then x is determined by y: |y| = 1 + |x| + p(|x|), and ℓ ↦ 1 + ℓ + p(ℓ) is strictly increasing, so |x| is determined by |y| and x is the block of y after the #.

**Lemma 2.1.** A ≤_m BEX(M_V, D).
*Proof.* z ↦ (φ_z, N_z) with φ_z = R(0z, v) (parameter 0z, one variable v) and N_z = 2 + |z| + p(|z| + 1). A solution is a word #·0z·a with V′(0z, a), of length exactly N_z; it exists iff 0z ∈ A′ iff z ∈ A. ∎

**Lemma 2.2.** BEX(M_V, D) ≤_m A′^∧, and hence ≤_m A^∧.
*Proof.* Given (φ, N), run the following polynomial-time procedure. "Reject" means output ⟨ε⟩ (ε ∉ A′); otherwise the output is a tuple of words.

1. *Parameters in range.* Any parameter equated (directly or through equalities) to a variable must have length ≤ N; atoms R(c, c′) between two parameters are checked directly. Reject on failure.
2. *Equalities.* Union–find on the equality atoms. A class containing two distinct parameters: reject. A class with one parameter is *pinned* to it.
3. *Types.* A class is of *first type* if it occurs as first argument of an R-atom and of *second type* if it occurs as second argument. First-type values lie in {0,1}*, second-type values begin with #; a class of both types: reject. A pinned class whose parameter has the wrong shape: reject.
4. *Merge parents.* For each second-type class Y, all classes X with an atom R(X, Y) take the same value in any solution (Fact). Merge them; after merging, recheck step 2 (distinct parameters in one class: reject) and step 3. Merging only joins first-type classes, so it terminates after fewer merges than there are classes. Now every second-type class Y has a unique parent X(Y).
5. *Pinned children.* For each pinned second-type Y with parameter y: if y ∉ {#x a : |a| = p(|x|)} reject; else x(y) is determined; check V′(x(y), a(y)) (reject if false); pin X(Y) to x(y) (reject on conflict with an existing pin; recheck shape and length ≤ N).
6. *Unpinned children.* For each first-type class X with at least one unpinned child:
   - if X is pinned to x: reject unless 1 + |x| + p(|x|) ≤ N; then emit x;
   - if X is unpinned: reject unless 2 + p(1) ≤ N (the shortest member of A′ has length 1, ε ∉ A′, and a child of a length-ℓ parent has length 1 + ℓ + p(ℓ)); emit nothing.
7. Output the tuple of emitted words.

*Correctness.* If every emitted x lies in A′, build a solution: pinned classes get their parameter; an unpinned first-type class with children gets the word 1 (in A′, all witnesses accepted); other unpinned first-type classes and unconstrained classes get ε; an unpinned child Y of X gets #·val(X)·a with V′(val(X), a), which exists because val(X) ∈ A′ (by emission or by the choice 1). Lengths are ≤ N by the checks in 1, 5, 6. Pinned children were verified in 5. Every atom holds. Conversely, in a solution every pinned parent x with an unpinned child has a child #·x·a with V′(x, a), so x ∈ A′; and every rejection step only fires when no solution exists. So (φ, N) ∈ BEX iff the output lies in A′^∧.

To reach A^∧: drop the emitted words that begin with 1; if some emitted word is ε, output a fixed tuple ⟨w_0⟩ with w_0 ∉ A; strip the leading 0 from the rest. ∎

Lemmas 2.1 and 2.2 give Result 1. If A^∧ ≤_m A (A closed under conjunction), then BEX(M_V, D) ≡_m A.

## 3. Dichotomy ⇔ P = NP (Result 2)

*If P = NP:* every BEX(M, D) is in NP = P.

*If P ≠ NP:* Ladner's theorem (J. ACM 22 (1975), in its polynomial-time Turing form) gives A ∈ NP with A ∉ P and SAT ≰^p_T A. Take M_V for this A (A is neither ∅ nor everything, as A ∉ P).
- BEX(M_V, D) ∈ NP (§0).
- It is not in P: A ≤_m BEX (Lemma 2.1) and A ∉ P.
- It is not NP-complete: if SAT ≤_m BEX, compose with Lemma 2.2 and answer the tuple by querying A on each coordinate. This gives SAT ≤^p_T A, a contradiction. ∎

## 4. Graph isomorphism (Result 3)

GI (pairs of isomorphic graphs) is in NP and closed under conjunction (4bd2f9a §3: tag components by rigid pendant gadgets and take disjoint unions). So Result 1 gives BEX(M_V, D) ≡_m GI with V the obvious verifier (the witness a is a permutation). ∎

## 5. Small slices (Result 4)

4bd2f9a §4 takes U = {2^{2^k} : k ∈ K} with K ∉ DTIME(2^{O(2^k)}), so U ∉ P even for unary codes. Elements are coded in binary in the setting, which makes membership harder still. The structure is therefore outside the class. Our repair does not transfer: it uses words of length ≤ N, hence exponentially large slices. The status of Theorem C in the stated setting is open.

## 6. Relativization (Results 5, 6, 7)

**Relativized setting.** For an oracle O, "polynomially coded relative to O" means that membership in M_N and the atomic relations are in P^O; then BEX ∈ NP^O.

*Claim: Result 2 holds relative to every O.* Every step relativizes: the parameters V and p of §2 become a P^O verifier for A ∈ NP^O, so R ∈ P^O; Lemmas 2.1 and 2.2 are oracle-free syntactic reductions plus calls to R; Ladner's theorem relativizes (if P^O ≠ NP^O there is A ∈ NP^O \ P^O with SAT^O ≰^{p,O}_T A, by the same delayed-diagonalization proof run with an oracle; here SAT^O is any NP^O-complete set). The direction P^O = NP^O ⇒ dichotomy is trivial.

Hexagon 2612.00981 proves, relative to every oracle O: every P^O-computable complete invariant has a P^O-computable canonical form ⟺ P^O = NP^O. Combining: **Result 5.**

**Result 6.** Let O_1 be PSPACE-complete, so P^{O_1} = NP^{O_1}; let O_2 be the Baker–Gill–Solovay oracle with P^{O_2} ≠ NP^{O_2}. By Result 5 the dichotomy and the canonical-form statement both hold relative to O_1 and both fail relative to O_2. A proof (or refutation) that relativizes would hold relative to both. ∎

**Result 7.** In the pair world "dichotomy ∧ some polynomial-time complete invariant has no polynomial-time canonical form", Result 2 gives P = NP, and then 2612.00981 gives canonical forms for every complete invariant, a contradiction. The mirror pair world "¬dichotomy ∧ every complete invariant has a canonical form" gives P ≠ NP and P = NP. ∎

## Rules used
- Ladner's theorem, polynomial-time Turing form, and its relativization: proved (Ladner 1975).
- Baker–Gill–Solovay oracles: proved (SIAM J. Comput. 4 (1975)).
- Invariants versus canonical forms ⟺ P = NP relative to every oracle: proved in D. Ganz, Hexagon 2612.00981.
- Closure of GI under conjunction: proved in 4bd2f9a §3 (elementary).
