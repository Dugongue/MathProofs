# Part 1. Transfer theorems in root language, the exact frontier, barriers (2026-12-06)

Status: informal proofs, checked by the author only. The target NEXP ⊄ non-uniform TC⁰ is **OPEN**, and nothing here proves it. What this file contains: (A) the state of the art from primary sources; (B) transfer theorems in the language of short integer programs, with exact operation counts; (C) the converse and the barriers; (D) kills of the treated-as-proved inputs.

## 0. Definitions

A *k-op program* P on N-bit inputs is a straight-line program of at most k instructions r_t := r_i ∘ r_j, where ∘ ∈ {+, −, ×, ⌊/⌋} (⌊u/0⌋ := 0) and r_i, r_j are earlier registers: the input x, integer constants, or earlier results. PROG(k, B) is the class of such programs in which every register has at most B bits on all inputs x < 2^N. "PROG(k)" means PROG(k, N^{O(1)}) with the polynomial fixed for each family. A language or function family is *in PROG(k)* if for every N some program in PROG(k, N^a) (fixed a) computes it on {0,…,2^N−1}; an N-bit string is read as a binary integer, most significant bit first. The *division depth* j(P) is the largest number of ⌊/⌋ on a path of the instruction DAG.

- ROOT(k, B): given P ∈ PROG(k, B), decide whether some x < 2^N has P(x) = 0.
- GAP-ROOT: the same, under the promise that there is either no root or at least 2^N/4 roots.
- ε-CAPP(k, B): given a 0/1-valued P, output v with |v − Pr_x[P(x) = 1]| < ε.
- Nontrivial: deterministic (nondeterministic suffices wherever stated) time 2^N/N^{ω(1)}, or 2^N/N^{c₀} for an absolute c₀ where stated.

BoundedIntegerOperations Theorem 1 (ours; informal proof, author-checked) is used as a black box in the following explicit form. A depth-d threshold circuit with polynomial weights whose inputs are the indicators [x ≡ r mod q] converts in time poly(size) into a program of at most 14(d+1)+8 operations. The bits of x are computed from these indicators by a fixed threshold circuit of absolute depth d₀ (Beame–Cook–Hoover; Hesse–Allender–Barrington). So a depth-d circuit on the bits of x costs at most 14(d+d₀+1)+8 operations. Every construction step in BoundedIntegerOperations §2 (primes, CRT idempotents, interpolation coefficients modulo D', G, Y) is polynomial-time computable from the circuit, so the conversion is effective. Two absolute constants follow:

- c_π := cost of a literal projection y ↦ Σ_i 2^i ℓ_i(y) (each ℓ_i an input bit, a negated input bit or a constant): a depth-1 circuit, so c_π ≤ 14d₀ + 36;
- c_D := cost of an NC⁰ map whose output bits are decision trees of absolute depth t₀ (a DNF of at most 2^{t₀} terms, so depth 2): c_D ≤ 14d₀ + 50.

## A. State of the art (verified 2026-12-06)

Lower bounds against uniform classes, threshold-type circuits:

| result | source | read |
|---|---|---|
| NEXP ⊄ ACC⁰ | Williams, JACM 2014  | full text, §1, §3 |
| NQP ⊄ ACC⁰∘THR (quasi-poly size, THR at the bottom) | Murray–Williams STOC'18, ECCC TR17-188, Thm 1.3 | intro + theorem statements |
| E^NP ⊄ THR∘THR with n^{2.5−ε} gates (also SYM∘THR) | Chen–Tal–Wang, ECCC TR26-039 (March 2026), Thm 1.1 | abstract, §1, §2 overview |
| E^NP ⊄ THR∘THR with n^{2−ε} gates | Tamaki TR16; Alman–Chan–Williams FOCS'16 | via CTW26 and Part 4 |
| a P-function needs Ω(n^{1.5}/log² n) gates and Ω(n^{2.5}/log^{2.5} n) wires in THR∘THR | Kane–Williams STOC'16; improved in ECCC TR26-330 (Nov 2026) | TR26-330 abstract only |
| near-cubic wires for SYM∘THR, THR∘THR, E^NP | ECCC TR26-167 (Nag) | abstract; **unvetted** (public comment by Goldreich: largely LLM-generated, a reinterpretation of CTW26) |
| NEXP^NP ⊄ P/poly | Kannan 1982 | standard |

**OPEN:** NEXP ⊄ TC⁰; NEXP, NQP, E^NP ⊄ poly-size THR∘THR (CTW26 and Chen 1805.10698 call this the frontier); MAJ∘MAJ∘MAJ against NEXP (contained in the THR∘THR question only after Goldmann–Håstad–Razborov-type simulations, so also open). hexagonmath.org searches ("threshold circuits", "circuit lower bound", "complexity", 46 items listed, "satisfiability") show no Boolean TC⁰, ACC or NEXP lower bound. The only nearby entries are proof-complexity (2612.00453, 2612.00197) and an ETH remark in 2611.00132.

Circuit-analysis algorithms: #SAT for SYM∘THR and THR∘THR with n^{2−ε} gates (Tamaki; ACW16); CAPP for XOR of two n^{2.5−ε}-gate THR∘THR in 2^{n−n^{Ω(ε)}} time (CTW26 Thm 1.2); depth-d threshold circuits with n^{1+ε_d} wires (Chen–Santhanam–Srinivasan 2016; cited, not reread); cn wires (Impagliazzo–Paturi–Schneider; per Part 4). **Nothing nontrivial is known for poly-size THR∘THR.** Chen–Williams CCC'19 (read: abstract, §1.2–1.3, §2.1): 1/poly-error CAPP for poly-size THR∘THR is equivalent to the same for MAJ∘MAJ, and SAT for THR∘THR to SAT for THR∘MAJ.

## B. Transfer theorems

### B.1 Equivalence of ROOT and TC⁰-SAT

**Lemma 1.** (i) For every k there is d(k) = O(k) such that ROOT(k, N^a) reduces in poly(N^a) time to SAT of depth-d(k) threshold circuits of size poly(N^a) on the same N inputs. The same holds for GAP-ROOT and CAPP. (ii) Conversely, SAT (resp. CAPP) for depth-d, size-s threshold circuits on N inputs reduces in poly(s) time to ROOT (resp. CAPP) for programs of at most 14(d+d₀+1)+9 operations with poly(s)-bit registers.

*Proof.* (i) Each operation on N^a-bit integers is a constant-depth polynomial-size threshold circuit (addition and multiplication classically; division by Reif–Tate, uniformly by Hesse–Allender–Barrington), and these circuits are constructible in polynomial time. Compose k of them and output the NOR of the bits of P(x), which is 1 iff P(x) = 0. (ii) Convert C by BoundedIntegerOperations Theorem 1 into P_C with P_C(x) = C(x). Then C is satisfiable iff 1 − P_C (one more operation) has a root, and Pr[C = 1] = Pr[P_C = 1]. ∎

**Theorem 2 (coarse transfer).**
(a) There is an absolute c₀ such that: if for every k and a, ROOT(k, N^a) is solvable in time O(2^N/N^{c₀}), then NTIME[2^n] ⊄ TC⁰.
(b) There is an absolute ε > 0 such that, for each fixed d: if ε-CAPP for programs of 14(d+d₀+1)+8 operations with poly-bit registers is solvable in time 2^N/N^{ω(1)}, then NEXP ⊄ LT_d (depth-d threshold circuits of polynomial size).
(c) If for some δ > 0 and all k, GAP-ROOT for k-op programs with 2^{N^δ}-bit registers is solvable in nondeterministic time O(2^{N−N^δ}), then NQP ⊄ TC⁰ (quasi-polynomial size).
(d) If for some δ > 0 and all k, GAP-ROOT for k-op programs with 2^{δN}-bit registers is solvable in nondeterministic time O(2^{(1−δ)N}), then for every a there is c with NTIME[n^{c a⁴/δ}] ⊄ TC⁰-of-size-n^a.

*Proof.* By Lemma 1(ii) the hypotheses give the corresponding algorithms for TC⁰ circuits, with constant-length polynomial overhead in the conversion. Then apply: (a) Williams JACM'14 Thm 1.3 (C = TC⁰ contains AC⁰ and is closed under composition); (b) Chen–Williams Thm 9; (c), (d) Murray–Williams Thms 1.2 and 1.1 (TC⁰ is typical: evaluatable, closed under negation and under conjunction). For (c) and (d), "2^{N^δ}-size circuits" convert to programs whose registers have poly(2^{N^δ}) bits; rescale δ. ∎

The savings ladder, then: 2^N/N^{c₀} exact gives NEXP; Gap with 2^N·s^{O(1)}/N^{polylog N} gives NEXP against n^{log n} size (Santhanam–Williams, Ben-Sasson–Viola, as quoted in MW18 §1; not read); 2^{N−N^δ} gives NQP; 2^{(1−δ)N} gives a fixed polynomial lower bound for NP. Throughout, the program may have exponentially long registers in the last two, so a single evaluation already costs 2^{O(N^δ)} or 2^{O(δN)}. Nondeterministic algorithms suffice (MW18; CW19 Remark 7). In root language that means **certificates of rootlessness checkable in time 2^N/N^{ω(1)}**. A remark for Part 2: for a division-free P, "P(x) ≢ 0 mod m for every residue x mod m" is such a certificate of size m. Floor division destroys the dependence of P(x) mod m on x mod m.

### B.2 Fine transfer, E^NP route (exact accounting)

**Theorem 3.** There are absolute constants c₀, a_D such that for all k ≥ 1, a ≥ 1: if ROOT(3k + c_D + 36, C·N^{max(a, a_D)}) is solvable in time O(2^N/N^{c₀}) (C a constant depending on a), then some language in E^NP is not in PROG(k) with N^a-bit registers. The programs fed to the ROOT algorithm satisfy:

- division depth ≤ j + j_D + 5, where j is the division depth of the hypothetical k-op programs and j_D that of the clause-map program;
- every division added outside the clause-map program is by a constant (2^v or 2).

*Proof.* Suppose, for contradiction, that every language in E^NP is computed, for all large input lengths m, by k-op programs with registers of at most m^a bits. Let L ∈ NTIME[2^n] \ NTIME[2^n/n²]. This exists by the nondeterministic time hierarchy (Žák): 2^{n+1}/(n+1)² = o(2^n). Let M be a verifier for L running in time T = 2^n·poly(n) on (x, y).

*Clause map.* By Jahanjou–Miles–Viola, *Local reductions* (arXiv 1311.3171, Thm 1, read) with r = 1: given x one computes in poly(n) time a circuit D_x : {0,1}^ℓ → {0,1}^{3v+3}, with ℓ = n + c₂ log n and v = O(n). D_x outputs the i-th clause of a 3-CNF φ_x that is satisfiable iff x ∈ L, as three v-bit variable indices and three sign bits. Each output bit is a decision tree of absolute depth t₀ in the bits of i. Permute D_x's output bits so that

 c(i) = a₁ + a₂2^v + a₃2^{2v} + s₁2^{3v} + s₂2^{3v+1} + s₃2^{3v+2},

with s_j = 1 meaning that literal j is the positive variable a_j. By BoundedIntegerOperations Theorem 1, c(i) is computed by a program Π_x of at most c_D operations, with registers of n^{a_D} bits, constructed in poly(n) time.

*Witness.* Let LEX = {(x, u) : φ_x is satisfiable and bit u of its lexicographically first satisfying assignment is 1}, on strings of length m = n + v. LEX ∈ E^NP: fix the assignment's 2^v bits one at a time, each step one NP query of length 2^{O(n)} that writes φ_x out explicitly. By hypothesis LEX_m is computed by a k-op program R. Put K = x·2^v (a constant).

*The program Q(i)*, N = ℓ inputs:
1. c := Π_x(i): c_D operations.
2. q₁ = ⌊c/2^v⌋, a₁ = c − 2^v q₁; q₂ = ⌊q₁/2^v⌋, a₂ = q₁ − 2^v q₂; q₃ = ⌊q₂/2^v⌋, a₃ = q₂ − 2^v q₃; q₄ = ⌊q₃/2⌋, s₁ = q₃ − 2q₄; s₃ = ⌊q₄/2⌋, s₂ = q₄ − 2s₃: 15 operations.
3. R_j := R(K + a_j), j = 1, 2, 3: 3 + 3k operations.
4. A_j := R_j − 2⌊R_j/2⌋ ∈ {0,1}: 9 operations. (A_j = R_j whenever R_j ∈ {0,1}. For an arbitrary integer R_j it is still 0 or 1, because floor division rounds down.)
5. e_j := (s_j − A_j)²: 6 operations. Then e_j = 1 iff literal j is false under the assignment u ↦ A(u) := R(K+u) mod 2.
6. Q := 3 − (e₁ + e₂ + e₃): 3 operations.

Total 3k + c_D + 36. Always Q ≥ 0, and Q(i) = 0 iff clause i is violated by the Boolean assignment A. Registers have at most max(m^a, n^{a_D}) + O(n) bits, and m = O(N), which gives the bit bound in the statement. Division depth: c has depth j_D; a₃ has depth j_D + 3 and s₂, s₃ have j_D + 5; R_j has depth ≤ j + j_D + 3 and A_j ≤ j + j_D + 4. Steps 2 and 4 divide only by 2^v and 2.

*Algorithm B on x.* Compute Π_x. Guess R: at most k instructions and at most 2k constants of at most m^a bits each, so poly(n) bits. Build Q and run the ROOT algorithm. Accept iff Q has no root.
- If x ∈ L, then on the path that guesses the true R, A is the lexicographically first satisfying assignment. Every clause is satisfied, so Q has no root and B accepts.
- If x ∉ L, then φ_x is unsatisfiable. For every guess R, A is some Boolean assignment, so some clause i is violated, Q(i) = 0, and B rejects on every path.

Time: poly(n) + O(2^ℓ/ℓ^{c₀}) = O(2^n·n^{c₂−c₀}) ≤ O(2^n/n²) once c₀ ≥ c₂ + 2 plus the RAM-versus-multitape loss. Williams handles that loss through Gurevich–Shelah (JACM'14 §2), and it is absorbed into c₀. So L ∈ NTIME[2^n/n²], a contradiction. Hence for infinitely many m, LEX_m has no such program. ∎

### B.3 Fine transfer, CAPP route

**Theorem 4.** Let ε > 0 be the absolute constant of Chen–Williams Thm 5. If ε-CAPP for programs of 2k + 2c_π + 1 operations with poly-bit registers is solvable in time 2^N/N^{ω(1)} (nondeterministic in the sense of CW19 Remark 7 suffices), then NEXP ⊄ PROG(k). With OR₂ the count is 2k + 2c_π + 3, and with XOR₂ it is 2k + 2c_π + 4. If, for some δ > 0, ε-CAPP for 2k + 2c_π + 1 operations with 2^{δN}-bit registers runs in time 2^{(1−δ)N}, then for every a, NP ⊄ PROG(k, n^a) (CW19 Thm 6).

*Proof.* Let C_k = {P∘π : P ∈ PROG(k), π a literal projection {0,1}^N → {0,1}^N}, with description size = |P| + |π|. C_k is typical in the sense of CW19 §2.1: substituting x_i ← x_j ⊕ b or x_i ← b composes π with another literal projection, size preserved, in poly time. Negation is not needed for the CAPP bullet (CW19 Thm 5, last sentence). An AND₂∘C_k circuit P₁(π₁(y))·P₂(π₂(y)) is a program of c_π + c_π + k + k + 1 operations: compute π₁(y) and π₂(y) by BoundedIntegerOperations Theorem 1, run P₁ and P₂, and take one product. (OR: P₁ + P₂ − P₁P₂, +2. XOR: P₁ + P₂ − 2P₁P₂, +3.) CAPP for the circuit is CAPP for this program. CW19 Thm 5 gives NEXP ⊄ C_k ⊇ PROG(k). ∎

**What the integer language changes.** The Boolean gluing of the reductions is nearly free: an OR of many nonnegative terms is their sum, AND₃ of literals is "3 − Σe_j = 0", AND₂ is one product, and negation is one subtraction. A *projection*, free for circuits, costs c_π operations (and the clause map c_D), because rearranging the binary digits of x is not an arithmetic operation. In Theorems 3–4 the additive constant is entirely wiring: φ(k) = 2k + 2c_π + 1 or 3k + c_D + 36. **Not proved:** a PCP of proximity, or a local reduction, whose query maps are arithmetic (field extractions ⌊x/2^a⌋ mod 2^b, affine maps). With one, φ(k) would become 2k + O(1) with an explicit small constant. A second consequence: Theorems 3–4 do **not** transfer inside the constant-divisor class of Part 3, because c_π and c_D use computed divisors (Lemma 6 of BoundedIntegerOperations). If Part 3 proves that bounded constant-divisor programs cannot compute digit parity, they cannot compute literal projections either. A transfer for that class needs an arithmetic clause map, and none is known.

## C. Converse and barriers

**C.1 Converse.** Williams, *Natural proofs versus derandomization* (arXiv 1212.1891, Thm 1.2, read), with C = TC⁰ typical, says: NEXP ⊄ TC⁰ iff there is a poly(2^n)-time algorithm on 2^n-bit truth tables that, for every k and infinitely many n, accepts some table and rejects the table of every k-op program with poly-bit registers (via Lemma 1). That is the only known converse: a *constructive, possibly non-large* property. The algorithmic converse, NEXP ⊄ TC⁰ ⇒ nontrivial ROOT/SUM, is **open**. Williams notes that even the IKW-type equivalence (lower bound ⟺ nondeterministic subexponential CAPP with advice) is not known for ACC⁰, and I found none for TC⁰.

**C.2 Natural proofs, translated.**

*Proposition 5.* Assume DDH is hard for 2^{λ^η}-time adversaries for some η > 0. Then there is an absolute k₀ such that PROG(k₀) contains a pseudorandom function family on n-bit inputs, secure against 2^{O(n)}-time oracle adversaries. Consequently there is no property of truth tables decidable in time 2^{O(n)}, true for at least a 2^{−O(n)} fraction of all functions, and false for every k₀-op program with poly-bit registers.

*Proof.* Naor–Reingold (JACM 2004; not downloaded, cited via Williams 1212.1891 §1, which lists TC⁰ PRFs [NR04, KL01, MV12]) give a PRF computable by fixed-depth TC⁰ circuits of size poly(λ). Take key length λ = n^{⌈2/η⌉} and restrict the input to n bits. Make the output Boolean by an inner product with a random key vector (still TC⁰). Then BoundedIntegerOperations Theorem 1 gives k₀ = 14(d_NR + d₀ + 1) + 8. A 2^{O(n)}-time adversary runs in 2^{o(λ^η)} time. The second sentence is Razborov–Rudich: the property would distinguish the PRF from random by reading the whole truth table with 2^n queries. ∎

*What this forbids, and what it does not.*
- *Black-box ROOT is dead unconditionally*, with no barrier needed. Q_α(x) = 1 − ⌊1/((x−α)²+1)⌋ has 5 operations and a unique root α, and with evaluation access only it needs 2^n − 1 deterministic and Ω(2^n) randomized queries.
- *Black-box Gap-SUM.* The randomized version is trivial (sampling). The deterministic version is exactly an explicit hitting set for PROG(k). PRFs do not forbid it, but by CW19 Thm 5 (Gap-UNSAT bullet) it already yields NEXP ⊄ PROG(k'), so it is as hard as the target.
- *Forbidden at k ≥ k₀:* any lower-bound argument of structure-versus-randomness type, "every k-op program has an efficiently testable structural property Π that a 2^{−O(n)} fraction of random functions also have". This includes equidistribution, correlation with nilsequences, Gowers-norm or Fourier-concentration certificates when Π is decidable in 2^{O(n)} time. The same goes for SUM algorithms that first learn a simpler representation from evaluations, since a successful learner is a distinguisher.
- *Not forbidden:* white-box algorithms that use the constants and the instruction DAG (Williams-type polynomial method, CRT decomposition of layers as in Part 4), followed by the hierarchy theorem. The resulting lower bound is constructive but not large, which C.1 says is unavoidable anyway.
- *Constant divisors (for Part 3).* NR needs iterated multiplication modulo a fixed number. With computed divisors this costs O(1) operations; with constant divisors only, BoundedIntegerOperations states O(log n) operations suffice for all of TC⁰. So PRFs exist (under subexponential DDH) in constant-divisor programs with C·log n operations. A natural (equidistribution) lower bound for constant-divisor programs therefore must stop below C·log n operations for some absolute C. It is not obstructed at any bounded k by anything known.

**C.3 Relativization.** There are oracles A with NEXP^A ⊆ ACC⁰^A, so also ⊆ TC⁰^A (Wilson 1985; algebrizing version Aaronson–Wigderson 2008; cited from Vyas–Williams ITCS'23 fn. 5, read). So no relativizing argument proves NEXP ⊄ TC⁰. In program language: an argument that goes through when the programs may also call an arbitrary oracle operation (with the hard class relativized) fails. Moreover the *transfer itself* does not relativize: VW23 Thm 11 gives an oracle with CAPP ∈ P^A while E^{NP^A} has polynomial-size A-circuits. Any root-language transfer must therefore use the non-relativizing locality step (JMV local reductions or PCPs of proximity), as Theorems 3–4 do.

**C.4 Algebrization.** By Aaronson–Wigderson (abstract-level for the TC⁰/ACC⁰ case, via VW23 fn. 5), there are A, Ã with NEXP^Ã inside polynomial-size A-oracle constant-depth circuits. The ingredients of Theorems 2–4 (hierarchy theorem, local reductions, PCPPs) are of the kind AW show to algebrize. So the non-algebrizing content of any proof along this route must sit **in the ROOT/SUM algorithm**. The algorithm must use specific arithmetic of ⌊/⌋ and × that an oracle operation with low-degree-extension access lacks, for instance carries, the base-Y digit structure of Lemma 6, or residues. This is an informal statement: "technique" is not formalized beyond AW's definition.

## D. Treated-as-proved inputs (killed for TC⁰)

**D.1 ETH refutation.** Claimed form (an announced OpenAI preprint of 2026-10-25, Thm 1.1; not verified here): deterministic exact #k-SAT, fixed k, in (n+m)^{O_k(1)}·2^{O_k(n log log n/√log n)}. Feed a circuit of s fan-in-2 gates through Tseitin: a 3-CNF on n+s variables with O(s) clauses and the same number of models. The bound is 2^{n/2} as soon as s ≤ c·n√log n/log log n for a small absolute c. So:

*Corollary 6 (given the refutation).* (i) Nontrivial (2^{n/2}) #SAT for fan-in-2 circuits of at most c·n√log n/log log n gates, any depth; since MAJ of fan-in f has O(f)-size adder circuits, also for MAJ circuits with that many wires. (ii) E^NP ⊄ SIZE[c'·n√log n/log log n] for general circuits. (Williams Thm 3.2 with JMV: the SAT instance is three copies of a size-S(O(n)) circuit plus an O(n)-size NC⁰ clause map.) This refines the bound E^NP ⊄ SIZE(O(n)) announced with the refutation.

For TC⁰ this is useless. One threshold gate of fan-in n with polynomial weights already needs Θ(n)–O(n log n) Tseitin variables, so poly-size TC⁰ is far out of range. At fixed depth, Chen–Santhanam–Srinivasan's n^{1+ε_d} wires is stronger. **KILLED.**

**D.2 Ineffective VP ≠ VNP** (hexagon 2611.00954). It asserts non-existence without bounds and supplies no algorithm. The known implications run from Boolean separations to algebraic ones (Bürgisser), never back. The permanent is already outside uniform TC⁰ (Allender 1999; BoundedIntegerOperations). **KILLED.**

## E. What is not proved; weakest steps

Not proved: NEXP ⊄ TC⁰; NEXP or E^NP ⊄ THR∘THR; any new ROOT/SUM algorithm. Theorems 2–4 are reformulations plus accounting: they move the whole difficulty into a nontrivial algorithm for programs of a fixed number of operations, which is exactly as open as TC⁰-SAT. No program class with a new nontrivial algorithm was found here.

Weakest steps:
1. Everything rests on BoundedIntegerOperations Theorem 1 (author-checked only), including its input step: residues to bits, of depth d₀ via BCH/HAB, which is not written out there. c_π and c_D are therefore absolute but not numerically certified. The bounds 14d₀ + 36 and 14d₀ + 50 inherit BoundedIntegerOperations's layer normalization.
2. Theorem 3 uses JMV Thm 1 with r = 1 for T = 2^n·poly(n). I read the statement and the NC⁰ remark ("for T = 2^{Ω(n)} we get that D is in NC⁰"), not the full proof. The machine-model loss is absorbed into c₀ as Williams does.
3. Theorem 4 relies on CW19 Thm 5 exactly as stated: CAPP for AND₂∘C, with C typical in their §2.1 sense. I checked that C_k meets that definition but did not reread the PCPP proof.
4. Proposition 5 cites NR04 through Williams' survey sentence, not from the paper itself. d_NR is not computed.
5. Theorem 2(c)(d) quote MW18 Thms 1.1–1.2. The "2^{εn}-size" hypothesis there becomes 2^{εN}-bit registers; I assume that size–length correspondence, which is polynomial both ways.

Papers consulted: eccc26-039 (CTW26), arxiv-1805.10698 (Chen 2018), arxiv-2612.00720 (Tomar 2026, MOD/THR depth two, partly conditional), arxiv-1212.1891 (Williams 2013), eccc17-188 (MW18), eccc19-031 (Chen 2019), cw19 (Chen–Williams CCC'19), arxiv-1311.3171 (JMV), vw23-oracles (Vyas–Williams), eccc26-330.html (abstract).
