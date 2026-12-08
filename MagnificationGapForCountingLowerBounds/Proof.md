# The gap between counting-based superlinear lower bounds and hardness magnification

Status: written proof, not independently audited.

**Setting.** A deterministic counter for Boolean tensor networks, or for k-CNFs, running in 2^{O(s/√log s)} time is Theorem D.1 / Theorem 1.1 of OpenAI, "The Exponential Time Hypothesis is False" (October 2026). Through Williams's witness-circuit argument it gives some L ∈ E^NP that needs more than c·m·√log m gates, infinitely often (that paper's Corollary 1.4). The companion package WireCountLowerBoundsFromTensorContraction extends this to wires over a rich basis. Hardness magnification turns lower bounds of size N·polylog N or N^{1+ε}, proved for *specific* problems, into NP ⊄ P/poly. This note measures exactly how far apart the two are.

Notation: N = 2ⁿ is the truth-table length, and s = s(n) ≥ n is the MCSP size parameter.

## 1. The magnification theorems (KNOWN, read from the sources)

**M1 (McKay–Murray–Williams, STOC 2019, Thm 1.4).** Let s(n) ≥ n and A ∈ PH. search-MCSP^A[s] means: output an A-oracle circuit of size ≤ s for a given truth table, or report that none exists.

- (1) If for some ε > 0 and all c, search-MCSP^A[2^{εn/c}] has no N^{1+ε}-size O(1/ε)-depth TC⁰ circuits, then NP ⊄ TC⁰.
- (2) If search-MCSP^A[s] has no circuits of size N·poly(s) and depth O(log N), then NP ⊄ NC¹.
- (3) If search-MCSP^A[s] has no circuits of size N·poly(s) and depth poly(s), then NP ⊄ P/poly.

Thm 1.7 gives the analogous statements for (search-)MKtP, with conclusions such as EXP ⊄ P/poly.

**M2 (MMW Lemma 3.1, unconditional).** Let ℓ ≥ s² and let A be any oracle. search-MCSP^A[s] has a uniform AC circuit of size Õ(N·s²) and depth O(n/log ℓ) built from Circuit-Min-Merge^A[s] gates. Each gate takes ℓ input bits and outputs O(s log s) bits. The gates are arranged as a d-ary tree with d = ℓ/(100 s log s), above 2ⁿ constant-size leaf descriptions, followed by a final AND. Circuit-Min-Merge^A is computable in Σ₃^A.

**M3 (Chen–Jin–Williams, ECCC TR19-118, Thm 1.1).** Let ∃·𝒞 = 𝒞, for example 𝒞 = NP. Suppose for some ε > 0 there are 2^{n^β}-sparse L_β ∈ 𝒞 with L_β ∉ Circuit[n^{1+ε}] for all β ∈ (0,1). Then 𝒞 ⊄ Circuit[n^k] for every k. Their introduction recalls the MCSP[2^{βm}] form: no n^{1+ε} circuits implies NP ⊄ P/poly. Oliveira–Pich–Santhanam is also at N^{1+ε}.

**M4 (Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam, arXiv 1911.08297, §1.3 and Thm 2).** This is the locality barrier. Magnification theorems unconditionally give circuits for the problem Q that contain oracle gates of small fan-in, and many lower-bound techniques extend to circuits with such oracles. Those techniques therefore cannot prove the lower bound that magnification requires.

## 2. Gap (a): size (PROVED)

**Proposition 2.1.** Let 𝓡 be the route "counter with time 2^{O(s/g(s))} + witness-circuit argument". 𝓡 gives lower bounds of size Θ(m·g(m)) and no more (companion package, 4.1). With D.1, g(m) = √log m.

**Proposition 2.2 (what magnification needs, in the same units).**

- **M1(3).** The hypothesis is a lower bound against N·p(s) for every polynomial p. The reason is the proof structure: NP ⊆ P/poly gives circuits of size ℓ^{k} for Circuit-Min-Merge gates, with k unknown, and substituting them into M2 gives N·p(s) circuits with p depending on k. Since s ≥ n = log N, the requirement is a lower bound of N·(log N)^{e} for unboundedly large e. It is at least N·(log N)², because M2's circuit already has about N·s² wires.
- **M1(1), M3, OPS.** The requirement is N^{1+ε}.

**Gap.** The route stops at exponent 1/2 on log, while magnification needs every exponent e (M1(3)) or a polynomial factor N^{ε} (M1(1), M3). Both comparisons hold even if the class problem of §3 is ignored.

## 3. Gap (b): class (PROVED)

**Proposition 3.1 (the route certifies only its diagonal language).** The language whose hardness 𝓡 proves is W. Here W(i) is bit i of the lexicographically first satisfying assignment of the local-reduction 3-CNF φ_n of a language H ∈ NTIME(2ⁿ) \ NTIME(2^{n/2}). Its hardness comes from the hierarchy contradiction, not from any property of a chosen problem. Replacing W by a fixed Q needs Q to serve as a succinct witness for H, which magnification problems (MCSP, MKtP, sparse NP sets) are not known to do.

**Proposition 3.2 (padding loses an exponential).** Suppose L ∈ E^NP needs size S(m) at length m. The only generic route into a polynomial-time class is padding: L′ = {x·1^{2^{K|x|}}}. That gives L′ ∈ P^NP at length N′ ≈ 2^{Km}, with a circuit lower bound of S((log N′)/K) = O(log N′ · √log log N′). This is sublinear in N′. A lower bound at the true input length of a PH problem cannot come from E^NP lower bounds by padding.

*Proof.* Any circuit for L at length m, with the padding hard-wired, computes L′ at length N′. Conversely, a circuit for L′ at length N′ restricted to padded inputs computes L at length m. So C_{L′}(N′) ≤ C_L(m) + O(1), and nothing larger can be inferred. ∎

**Proposition 3.3 (Murray–Williams NQP does not help).** The only algorithmic-method lower bounds for classes inside NEXP need savings of 2^{n^ε} on circuits of size 2^{n^ε}, or on all polynomial sizes. The 2^{O(s/√log s)} counter gives nothing there (companion package, 4.2). NP-level targets are therefore not reached through NQP either.

## 4. Gap (c): the route is local (PROVED)

Write **G_N** for circuits on N inputs whose gates are any of:

- binary gates;
- symmetric gates and threshold gates (weights of ≤ N^{0.8} bits) of any fan-in;
- arbitrary Boolean functions of fan-in ≤ N^{0.8}.

Size is the wire count.

**Lemma 4.1 (unconditional).** Let s(n) ≥ n be time-constructible with s(n)² ≤ N^{0.8}, and let A be any oracle. Then search-MCSP^A[s] on N = 2ⁿ bits has G_N-circuits with O(N·(s log s)²) wires. For s = n^c this is N·(log N)^{2c+o(1)}.

*Proof.* Take M2 with ℓ = s². The tree has at most 2N/d Circuit-Min-Merge gates, where d = s/(100 log s) ≥ 2 for large n. Replace each of the O(s log s) output bits of each gate by one arbitrary gate of fan-in ℓ = s² ≤ N^{0.8}. That uses (2N/d)·O(s log s)·s² = O(N(s log s)²) wires. The leaf descriptions consist of constants and literals T(x), so they add no gates. The final AND of the N first output bits is one symmetric gate with N wires. The search output (AND of the final bit with O(s log s) description bits) adds O(s log s) wires. ∎

**Proposition 4.2.** Consider any counter whose cost depends only on the number of edges of a tensor network with arbitrary vertex tensors of degree ≤ s^{9/10}. Theorem D.1 is such a counter, and so is every improvement of its time bound with the same interface. Every lower bound such a counter yields through the witness-circuit argument holds in the G-wire model. The companion package's Theorem 3.1 is the instance.

*Proof.* The argument guesses a circuit from the class the counter handles and counts the satisfying inputs of the test circuit. By the companion package's Lemmas 2.1–2.2, every G-circuit becomes such a network at a constant-factor wire cost. So the hierarchy contradiction excludes G-circuits of the stated wire size, not only B2 circuits. ∎

**Corollary 4.3 (the locality barrier applies to this route).** Suppose a proof built on a counter of the kind in Proposition 4.2 were aimed at search-MCSP^A[n^c] (Proposition 3.1 says it cannot be). It would prove a lower bound in the G-wire model. By Lemma 4.1, such a lower bound is false above O(N(log N)^{2c}(log log N)²) wires. M1(3), however, needs N·(log N)^{e} for every e. So no improvement of the D.1 time bound, whether to 2^{s/(log s)^{10}} or to 2^{s/g(s)} for any g, can by itself carry this route to NP ⊄ P/poly. The same holds for M1(1) and M3 at N^{1+ε}, since G contains threshold gates and arbitrary polylog-fan-in gates.

**Remark.** Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam point to indirect diagonalization (Oliveira 2019) as a possible non-local technique. Here the diagonalization is not what makes the route local. Locality comes from the counter: the counter is insensitive to gate type. An escape would need a counter whose speed uses the algebra of specific gates (B2, AND/OR, XOR) and fails for arbitrary gates of fan-in polylog N. The OpenAI engine has no such dependence: its cost is the number of edges. We did not find this observation in the literature.

## 5. What would be needed (exact statement)

To turn counting-based lower bounds into NP ⊄ P/poly via M1(3), all three of the following are needed. The ETH paper supplies none of them.

1. **Size.** A counter with time 2^{s}/2^{ω(s/(log s)^{e})} on size-s circuits, for every e. Equivalently, the route's lower bound must reach m(log m)^{e} for every e. The paper reaches e = 1/2.
2. **Non-locality.** The counter's guarantee must fail for circuits with arbitrary gates of fan-in polylog N (Corollary 4.3).
3. **Class transfer.** A hardness transfer from the diagonal witness language to search-MCSP^A (A ∈ PH), or to a 2^{n^{o(1)}}-sparse NP language, at the same input length (Propositions 3.1–3.2).

Item 1 alone, without 2 and 3, gives only E^NP ⊄ SIZE(m(log m)^{e}). That is still a fixed-class, fixed-size lower bound with no magnification consequence.

## 6. Status summary and weakest step

| Item | Status |
|---|---|
| M1–M4 statements | KNOWN (cited, read from the sources) |
| 2.1, 2.2 size gap | PROVED |
| 3.1, 3.2, 3.3 class gap | PROVED (3.1 is a structural description of the argument, not an impossibility theorem) |
| 4.1 G-wire upper bound for search-MCSP | PROVED (from MMW Lemma 3.1) |
| 4.2, 4.3 locality of the route | PROVED |
| Closing the gap | OPEN, no route found |

**Weakest step.** Proposition 3.1 says the route cannot be aimed at a fixed Q. That is a description of the known argument, not a theorem that every variant fails. Corollary 4.3 is the rigorous part: it applies to every variant that keeps D.1's edge-only cost interface.
