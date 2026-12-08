# Integer-term sections of Diophantine representations

## 0. Motivation

Since NP = D (Adleman–Manders conjecture, proved by Yu, with a short proof by polynomial witnesses), every NP set S has a Diophantine representation U(x, y) with witnesses of polynomial height, and one fixed polynomial represents an NP-complete set. A tempting route to lower bounds is to treat witness-finding as a *section* problem: does the family {U(x, ·) = 0} admit a section y = t(x) built from a restricted class of integer operations, and can the geometry of the fibres rule such sections out, rung by rung, as the class grows?

This note settles the bottom rungs of that ladder. The answer is negative for the programme: the lowest rung is decided by parity, not by NP-hardness, and does not see the fibres at all. Once the operations can both multiply and read bits, the rung is already the TC⁰ frontier, which is open. A geometric reading of "hard fibres are special" also fails as stated.

## 1. Definitions

Languages of integer terms in one input variable x:

- L₀ = {0, 1, +, −, ·, ≤} (ordered ring).
- L₁ = L₀ ∪ {ℓ}, where ℓ(a) is the bit length of |a| (ℓ(0) = 0).
- L_# = L₁ ∪ {#}, where a # b = 2^{ℓ(a)·ℓ(b)} (the smash function of bounded arithmetic).
- L_div = L_# ∪ {⌊a/b⌋} (with ⌊a/0⌋ = 0).

A **Diophantine representation** of S ⊆ N is U ∈ Z[x, y₁, …, y_m] with x ∈ S ⟺ ∃ ȳ ∈ Z^m U(x, ȳ) = 0. No bound on the witnesses is assumed.

An **L-section by cases** of U is a finite list of pairs (φ_i, t̄_i), i = 1..r, with φ_i(x) a quantifier-free L-formula and t̄_i(x) an m-tuple of L-terms, such that for every x ∈ S some i has φ_i(x) true and U(x, t̄_i(x)) = 0.

For A ⊆ N and an interval I, **runs_I(A)** is the number of maximal blocks of consecutive integers of I lying entirely in A or entirely outside A. Write B_n = [2^{n−1}, 2^n) ∩ N (the inputs of bit length n).

## 2. Sections make the set open-definable

**Lemma 1.** If U has an L-section by cases, then S is defined in N by the quantifier-free L-formula

  ψ(x) = ⋁_i ( φ_i(x) ∧ U(x, t̄_i(x)) = 0 ).

*Proof.* If x ∈ S some disjunct holds by the definition of a section. If a disjunct holds, t̄_i(x) is an integer witness, so x ∈ S. ∎

The lemma uses nothing about U: not the witness heights, not the geometry of the fibres, not which representation of S was chosen.

## 3. Rung 1: no bit access

**Lemma 2 (ordered ring).** A quantifier-free L₀-formula whose atoms are p_j(x) ⋈ 0 (⋈ ∈ {=, <, ≤}) with Σ deg p_j = D defines a subset of N with at most 2D + 1 runs.

*Proof.* The truth value of an atom with nonconstant p_j changes between consecutive integers only across a real root of p_j, and each root causes at most two changes (for "= 0" at an integer root). Constant atoms never change. So the formula changes value at most 2D times. ∎

**Lemma 3 (piecewise structure of L_#-terms).** For every L_#-term t(x) there are constants c, e, d (depending only on t) such that for every n ≥ 1, B_n splits into at most c·n^e intervals, on each of which t(x) = P(x) for some P ∈ Z[x] with deg P ≤ d, and |t(x)| ≤ 2^{c·n^e} on B_n.

*Proof.* Induction on t.

- x and constants: one interval, degree ≤ 1, |x| < 2^n.
- t = t₁ ± t₂ or t₁·t₂: take the common refinement of the two partitions (at most the sum of the two counts). Degrees add for products; the height bounds add in the exponent.
- t = ℓ(s): on each interval J of the partition for s, s = P(x) with |P| ≤ 2^M, M = c_s n^{e_s}. ℓ(P(x)) changes value only where |P(x)| crosses some 2^j with 0 ≤ j ≤ M + 1, i.e. at real roots of P(x) − 2^j or P(x) + 2^j, or where P(x) = 0. There are at most (2(M + 2) + 1)·d_s such roots, so J splits into polynomially many (in n) subintervals on which ℓ(s) is constant, of value ≤ M + 1. The new degree is 0.
- t = s₁ # s₂: refine so that ℓ(s₁) and ℓ(s₂) are both constant (previous case). Then t is constant, equal to 2^{ℓ(s₁)ℓ(s₂)} ≤ 2^{(M₁+1)(M₂+1)}, and the exponent is still polynomial in n. The new degree is 0.

All counts and exponents stay polynomial in n, and the degree d never depends on n. ∎

**Lemma 4.** For every quantifier-free L_#-formula ψ(x) there are C, E with runs_{B_n}({x : ψ(x)}) ≤ C·n^E for all n.

*Proof.* Rewrite each atom t ⋈ s as (t − s) ⋈ 0. By Lemma 3, on each of polynomially many intervals the atom is a polynomial sign condition of degree ≤ d, which changes value at most 2d times there (Lemma 2). Sum over atoms and intervals. ∎

**Theorem A (rung 1 collapses at parity).** Let S ⊆ N satisfy: for every k, runs_{B_n}(S) > n^k for infinitely many n. Then no Diophantine representation of S, whatever its witness bound, has an L_#-section by cases.

*Proof.* Lemma 1 and Lemma 4. ∎

**Corollary A1.** The even numbers have no L_#-section in any Diophantine representation (for example x = 2y): runs_{B_n}(2N) = 2^{n−1}. Yet 2N is decided by reading the last bit, an AC⁰ (indeed DLOGTIME) task.

**Corollary A2.** For every NP-complete S, the set Ŝ = {4x + 1 : x ∈ S} ∪ {4x + 2 : x ∈ N} is NP-complete (it is polynomial-time equivalent to S), has at least 2^{n−3} runs in B_n, and so has no L_#-section in any Diophantine representation.

**Reading.** Rung 1 is unconditional but empty for the purpose of separating classes. It separates sets that alternate superpolynomially often within one input length from sets that do not, and parity already alternates maximally. The obstruction is the absence of bit access. It is the integer-term form of Shepherdson's 1964 observation that open induction does not prove every number is even or odd. Lemmas 3–4 are a small extension of that observation to ℓ and #, and are very likely folklore.

## 4. Rung 2: bit access plus multiplication is already TC⁰

**Proposition B.** If U has an L_div-section by cases, then S is in DLOGTIME-uniform TC⁰.

*Proof.* By Lemma 1, S is defined by a fixed quantifier-free L_div-formula. A fixed L_div-term evaluated at an n-bit input produces values of n^{O(1)} bits (the # and ℓ bounds of Lemma 3 carry over, since ⌊a/b⌋ does not increase bit length). Each of +, −, ·, ≤, ℓ, # and ⌊a/b⌋ on poly(n)-bit integers is in uniform TC⁰ (division by Hesse–Allender–Barrington 2002, the rest classical), and a fixed composition of TC⁰ functions is in TC⁰. ∎

**Remarks.**

1. Multiplication is TC⁰-hard under AC⁰ reductions (Chandra–Stockmeyer–Vishkin 1984). So once the term language contains · and any bit access (⌊a/2⌋, or a mod 2^k), its power sits at TC⁰ and there is no natural term rung between AC⁰ and TC⁰. In particular the intermediate circuit classes AC⁰[p] and ACC⁰ do not arise as term languages containing multiplication.
2. Below TC⁰, lower bounds against sections do exist, for example against AC⁰ or AC⁰[p] sections whenever a representation forces a witness coordinate to equal a product of input-dependent numbers. But these are lower bounds for multiplication (via parity and majority: Furst–Saxe–Sipser, Ajtai, Razborov, Smolensky). They depend on the representation's arithmetic overhead and say nothing about NP-hardness.
3. At TC⁰ the section question is a lower bound for an explicit NP search problem against FTC⁰. Taking S = N and witnesses that encode the full computation of a polynomial-time function f(x) shows: if the universal NP representation had an FTC⁰ section, then FP ⊆ FTC⁰. Conversely an unconditional proof that it has none would be an explicit superpolynomial TC⁰ lower bound for an NP search problem, which is open; even NEXP ⊄ TC⁰ is open (Williams' theorem reaches ACC⁰, not TC⁰).

So the first rung where NP-hardness can matter is exactly the TC⁰ frontier. The integer-term reformulation adds no leverage there by itself.

## 5. "Hard fibres are special" fails as stated

A geometric version of the programme would say that Diophantine representations of NP-complete sets must have *special* fibres (in Campana's sense: rational, tori, abelian, Calabi–Yau and their combinations), because general-type fibres have few, Zariski-degenerate rational points (Bombieri–Lang; uniform and effective Mordell).

**Proposition C (corrected).** Every S with a Diophantine representation by a system U = 0 has a representation by a system whose nonempty fibres are all non-special, with the same witnesses up to a constant tuple. Polynomial-height and FTC⁰ sections transfer between the two.

*Proof.* Fix a smooth affine curve C: G(z₁, z₂) = 0 of genus ≥ 2 with an integral point (a, b), and take the system {U(x, ȳ) = 0, G(z₁, z₂) = 0}. Its fibre over x is the scheme V_x × C, where V_x is the fibre of U. Projection to C is a fibration onto a curve of general type, so V_x × C is not special when V_x ≠ ∅. Witnesses: (ȳ, a, b) ↦ ȳ. ∎

*Correction to the first version.* The first version used the single equation U² + G² = 0 and called its fibre V_x × C. That is right for real, rational and integral points, but not as a complex variety: over C the fibre of U² + G² is {U + iG = 0} ∪ {U − iG = 0}, whose geometry is not that of V_x × C. The statement therefore holds for systems (equivalently, for the scheme {U = G = 0}), not for the variety of the single summed equation.

*Remark.* The trick is invisible to the Zariski closure of the integral witnesses. C has finitely many integral points (Siegel), so the closure is the closure for U times a finite set. The follow-up packages EssentialFibresOfDiophantineRepresentations and EssentialFibresUnderLangVojta take that closure as the essential fibre.

So "special" is not an invariant of the set or of its witness complexity. Any meaningful version must concern an *essential part* of the fibres, for example the Zariski closure of the witness set or the part of V_x not split off by factors with constant sections. Bombieri–Lang already pushes rational points of a general-type factor into finitely many fibres; that is a statement about all Diophantine sets, not about NP-hardness. No such invariant is proposed here.

## 6. Consequences for the section programme

- Rung 1 (ring operations, bit length, smash; no division): unconditionally no sections for any set alternating superpolynomially, parity included. The obstruction ignores the fibres and cannot separate complexity classes.
- Rung 2 (adding floor division or any bit access together with multiplication): exactly the TC⁰ level, where the question is open and the reformulation adds no new handle.
- Fibre geometry: any argument that works for every representation (as Lemma 1 does) cannot use the fibres. An argument that uses the fibres must first fix a representation-invariant notion of essential fibre (Proposition C).

Effective Mordell, Vojta / Bombieri–Lang and the uniform Mordell counts (announced December 2026, proofs not yet public) bound rational points on fixed or uniformly bounded general-type fibres. By Proposition C those fibres can be attached to any NP set at no cost. So these statements cannot by themselves witness NP-hardness or its absence.
