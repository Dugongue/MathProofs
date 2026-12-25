# The Murray–Williams transfer for log-treewidth #SAT: an audit, and NEXP lower bounds by the direct route

**Status:** informal and written for review. Every lower bound below is conditional on the deterministic counting theorems of an AI-generated, unverified manuscript (paper 02 below). Section 2 withdraws a previously stated NQP consequence because it does not follow.

## Sources

- **[EFC]** is paper 02 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), Hexagon 2612.07895: exact #SAT for formulas, wide branching programs and log-treewidth circuits. It is AI-generated and unverified. We use:
  - **[EFC, Thm "Logarithmic gate treewidth"(ii)] (log gate treewidth).** Fix α, β, γ ≥ 0 and C₁ ≥ 1 with ξ = 1 − max(α+β, γ) > 0, and fix k. For large n, every single-output acyclic circuit of truth-table gates is counted exactly and deterministically, provided it has gate treewidth ≤ α log n + C₁, at most C₁n^β gate inputs and C₁n^γ direct input reads per gate, and S ≤ n^k gates. The time is 2^{n − n·2^{−7(log n)^{2/3}(log log n)^{O(k/ξ)}}} + poly(|C|)·2^{n^{1−o(1)}}. Here the *gate graph* has the gates as vertices and the gate-to-gate wires as edges; raw input variables are not vertices.
  - **[EFC, Cor. (wide BPs)].** Layered, not necessarily oblivious, branching programs (BPs) of length ≤ n^k are counted in time 2^{n − n^{1−o(1)}}. This holds for deterministic BPs of width ≤ n^{1−ε} and for parity BPs of width ≤ n^{1/2−ε}. In this model every node reads its own variable, and each edge out of a node is consistent with a value of that variable or is unconditional.
- **[MW]** C. Murray and R. Williams, *Circuit lower bounds for nondeterministic quasi-polytime: an easy witness lemma for NP and NQP*, STOC 2018 (ECCC TR17-188). Statements are checked against the authors' copy.
- **[JMV]** H. Jahanjou, E. Miles and E. Viola, *Local reductions*, ICALP 2015 (arXiv 1311.3171).
- **[IKW]** R. Impagliazzo, V. Kabanets and A. Wigderson, *In search of an easy witness*, JCSS 2002.
- **[Wil]** R. Williams, *Improving exhaustive search implies superpolynomial lower bounds* (SICOMP 2013) and *Nonuniform ACC circuit lower bounds* (JACM 2014).
- **[Žák]** S. Žák, the nondeterministic time hierarchy theorem (1983).
- **[LTBP]** is the earlier package *JetComplexity_LogTreewidthBranchingPrograms_20261225* in this repository. Its Theorem E is audited here.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | The exact hypotheses of [MW] Theorems 1.1 and 1.2 | quoted from the source |
| 2 | [LTBP] Theorem E (NQP ⊄ log-treewidth circuits) does **not** follow from [EFC] and [MW]: three independent gaps | proved; Theorem E withdrawn |
| 3 | **Theorem E′.** For every α < 1: NEXP ⊄ poly-size bounded-fan-in circuits of gate treewidth ≤ α log n + O(1) | conditional on [EFC] |
| 4 | **Theorem F.** For every ε > 0: NEXP ⊄ poly-length deterministic layered BPs of width n^{1−ε}, and NEXP ⊄ poly-length parity layered BPs of width n^{1/2−ε} | conditional on [EFC] |
| 5 | Why padding to NE, and the passage to NQP, both fail in this setting | proved (obstructions) |

## 1. What Murray–Williams actually assume

**Typical classes ([MW], Preliminaries).** A circuit class 𝒞, that is, a set of circuit descriptions, is *typical* if it has three properties:
- it is *evaluatable*: given C ∈ 𝒞 and a 0/1 assignment a to some of the inputs, a 𝒞-description of the subcircuit C(a) can be found in polynomial time;
- it is closed under negation, in polynomial time;
- it is closed under conjunction: given n circuits from 𝒞 on the same n inputs, a 𝒞-circuit for their AND is found in polynomial time.

GAP-𝒞-UNSAT is the promise problem of distinguishing unsatisfiable circuits from circuits with at least 2^n/4 satisfying assignments. It may be solved nondeterministically, with yes/no/don't-know outputs and no contradictory paths.

- **[MW, Thm 1.1].** Let 𝒞 be typical and ε ∈ (0,1). Suppose GAP-𝒞-UNSAT on n-input circuits of size **2^{εn}** is in nondeterministic O(2^{(1−ε)n}). Then there is c such that for all k, NTIME[n^{ck⁴/ε}] has no n^k-size 𝒞-circuits.
- **[MW, Thm 1.2].** Let 𝒞 be typical and ε ∈ (0,1). Suppose GAP-𝒞-UNSAT on n-input circuits of size **2^{n^ε}** is in nondeterministic O(2^{n−n^ε}). Then for all k there is c such that NTIME[2^{log^{ck⁴/ε} n}] has no 2^{log^k n}-size 𝒞-circuits.

[LTBP] recalled (MW-T) with "n^k-size circuits" and with closure "under AC⁰ on both sides". Neither matches. The size in the hypothesis is exponential (Thm 1.1) or subexponential (Thm 1.2), not polynomial. The closure needed is evaluatable + negation + conjunction.

## 2. Theorem E of [LTBP] does not follow

Let 𝒞_α be the class of circuits with n inputs, constant fan-in, poly(n) gates and gate treewidth ≤ α log n + O(1).

**Gap 1 (size).** [EFC] counts log-treewidth circuits only up to n^{(1−α)cF(n)} gates, where F(n) = log log n / log log log n. That is 2^{O(log n · F(n))}, far below the 2^{n^ε} that [MW, Thm 1.2] requires.

**Gap 2 (typicality).** The treewidth budget of 𝒞_α is tied to the circuit's own input count. Fixing all but n′ of the n inputs leaves treewidth α log n, which exceeds α log n′ + O(1) once n′ ≤ n^{1−Ω(1)}. So 𝒞_α is not evaluatable in the sense of [MW]. Defining the budget by the gate count does not help either: the treewidth is then α log S, which exceeds log n as soon as S ≥ n^{1/α}.

**Gap 3 (inside the proof).** In the proof of [MW, Thm 1.2], the circuits handed to GAP-UNSAT are conjunctions of copies of an EVAL-GATE circuit E. E is a 𝒞-circuit on an input of length N^{O(k³)}, with the descriptions of the PCP circuit and of the witness circuit fixed. Its free inputs number ℓ = log t + O(log log t) = Θ((k⁴/ε) log N). The treewidth that 𝒞_α grants E is α·O(k³)·log N = Θ(ℓ). That is linear in the number of free variables, outside every regime of [EFC]. The small-cut theorem of [EFC] also needs at most ℓ^{2−o(1)} total direct reads, while E has 2^{Θ(εℓ)} gates.

**Conclusion.** The NQP statement of [LTBP] Theorem E, and its NQP corollary for BPs of width n^δ with δ < 1/2, are **withdrawn as unsupported**. Section 3 replaces them with NEXP statements proved by a route that avoids all three gaps.

## 3. Theorem E′: NEXP versus log-treewidth circuits

**Class.** Fix α ∈ [0,1) and C₁ ≥ 1. 𝒞_α(C₁) consists of families of circuits on n inputs with these properties: truth-table gates of fan-in ≤ C₁; at most C₁ direct input reads per gate; poly(n) gates; and gate treewidth ≤ α log n + C₁. Formulas (treewidth 1) and, by [LTBP] Theorem A, deterministic BPs of width n^δ with δ < 1/2 (treewidth ≤ 2δ log n + 1) are contained in such classes.

**Theorem E′.** Assume [EFC, Thm "Logarithmic gate treewidth"(ii)]. Then for every α < 1 and C₁, NEXP ⊄ 𝒞_α(C₁).

**Two tools.**
- *[JMV] local reduction ([JMV] Theorem 1, checked against arXiv 1311.3171v3).* Let M run in time T ≥ n on inputs (x, y) with |x| = n. Given x, one can output in time poly(n, log T) a circuit D_x : {0,1}^ℓ → {0,1}^{3v+3}. D_x maps an index to a clause (three v-bit variable indices and three signs) of a 3-CNF φ_x, and:
  - φ_x is satisfiable iff some y ∈ {0,1}^T has M(x, y) = 1;
  - for any r ≤ n, one can take ℓ = max(log T, n/r) + O(log n) + O(log log T), and then each output bit of D_x is a decision tree of depth O(log r) in the index.

  So x is hardwired into D_x. The authors note that depth O(log r) is needed only to index the bits of x. For T = 2^N N² we take r = 1, which gives ℓ′ := ℓ = N + O(log N) and decision trees of depth O(1). So each output bit of D_x is an O(1)-junta of the index i, D_x is built in poly(N) time, and v ≤ ℓ′. The three-copies check below is the pattern of [JMV] Section 6, which carries it out for E^NP and ACC.
- *Pendant gluing.* Two operations do not increase treewidth beyond max(tw, 1): attaching a new vertex by one edge, and joining disjoint graphs by a new vertex adjacent to one vertex of each.

**Proof.** Suppose NEXP ⊆ 𝒞_α(C₁).

*Step 1 (witnesses in the class).* 𝒞_α(C₁) ⊆ P/poly, so NEXP ⊆ P/poly, and [IKW] gives NEXP = EXP and poly-size (unrestricted) witness circuits for every NEXP verifier. Fix L ∈ NTIME[2^N N²] \ NTIME[2^N], which exists by [Žák] because 2^{N+1} = o(2^N N²). Apply [JMV] with T = 2^N N², so ℓ′ = N + O(log N).

The following map is in EXP:
- on input (x, j), enumerate circuits of size N^c in lexicographic order;
- take the first whose truth table satisfies φ_x, which is checked clause by clause in time 2^{O(N)};
- output bit j of that truth table, or 0 if no such circuit exists.

By [IKW] such a circuit exists whenever x ∈ L. This map is in EXP = NEXP ⊆ 𝒞_α(C₁). So at input length m = N + ℓ_var ≤ 2ℓ′ it has a circuit W of size m^K, for a fixed K, with gate treewidth ≤ α log m + C₁ ≤ α log ℓ′ + C₁ + 1. Here ℓ_var ≤ ℓ′ is the variable-index length of φ_x.

*Step 2 (the checking circuit).* Fix x and let W_x be W with x fixed. Fixing inputs leaves the gate graph unchanged and turns direct reads of x into constants. Build D on clause indices r ∈ {0,1}^{ℓ′} as follows.
- Take three disjoint copies of W_x.
- In copy t, each direct read of the s-th address bit is replaced by a gate input from a new private gate g. That gate computes the s-th bit of the t-th variable index of clause r, an O(1)-junta of r, by reading those O(1) bits of r directly. Each such g is a pendant vertex.
- One output gate takes the three copy outputs as gate inputs. It also reads the O(1) bits of r that determine the three signs, and outputs 1 iff the clause is **violated** by the assignment W_x.

Then D has ℓ′ inputs and O(m^K) ≤ ℓ′^{K+1} gates. Fan-in and direct reads per gate are ≤ C₁′ = O(C₁ + 1). By pendant gluing, the gate treewidth is ≤ α log ℓ′ + C₁ + 1. The truth table of W_x satisfies φ_x iff #D = 0.

*Step 3 (contradiction).* Here is a nondeterministic algorithm for L:
- guess a circuit W of size m^K;
- build D in poly(N) time;
- run the [EFC] counter on D;
- accept iff #D = 0.

If x ∈ L, the circuit from Step 1 makes #D = 0. If x ∉ L, then φ_x is unsatisfiable, so every guess has #D > 0. The running time is

2^{ℓ′ − ℓ′^{1−o(1)}} + poly(N)·2^{ℓ′^{1−o(1)}} = 2^{N + O(log N) − N^{1−o(1)}} = o(2^N).

So L ∈ NTIME[2^N], a contradiction. ∎

**Remarks.**
- No PCP or gap is needed, because [EFC] counts exactly.
- The savings of [EFC] are n^{1−o(1)} in the exponent. The direct route needs only ω(log ℓ′), so it is robust to large losses in [EFC].

## 4. Theorem F: NEXP versus wide branching programs

**Theorem F.** Assume [EFC, Cor. (wide BPs)]. Then for every ε > 0:
- (i) NEXP has no layered deterministic BPs of width n^{1−ε} and polynomial length;
- (ii) NEXP has no layered parity BPs of width n^{1/2−ε} and polynomial length.

This improves the width n^δ, δ < 1/2, that [LTBP] reached through gate treewidth, and it holds at the corrected class NEXP. [LTBP] remarked that BPs are "not obviously closed under AC⁰ on top" and therefore do not feed [MW]. The direct route needs much less, namely the three closure properties below.

**BP closure lemma.** Let B, B₁, B₂, B₃ be layered BPs of width ≤ w and length ≤ λ, and let h = O(1).
1. *(Restriction.)* Fixing variables keeps width and length.
2. *(Junta substitution.)* Suppose each variable y_s of B is replaced by a function g_s of at most h new variables. A BP of width ≤ 2^h w and length ≤ (h+1)λ computes the result: each node is replaced by its own depth-h decision tree, and the leaves with value β carry the node's β-edges and its unconditional edges. In the parity case exactly one leaf is reached, so path counts are preserved.
3. *(Boolean combination.)* Negation costs width +1:
   - deterministic: swap the accepting set;
   - parity: add a chain of fresh nodes with unconditional edges from the start node to a new accepting node, which adds exactly one path.

   For parity BPs, AND is sequential composition, with unconditional edges from the accepting nodes of B₁ to the start of B₂. Path counts multiply, and odd·odd = odd. OR follows by De Morgan.

   For deterministic BPs, OR is sequential composition: rejecting nodes continue into the next program, and accepting nodes ride a width-1 chain to the end.

   Finally, XOR with an O(1)-junta s: first run a depth-h decision tree for s, then enter a copy of B or of ¬B laid out in parallel. This doubles the width.

**Proof of Theorem F.** Repeat Section 3 with "layered BP of width m^{1−ε}" (respectively m^{1/2−ε}) in place of 𝒞_α. The class is contained in P/poly, so Step 1 is unchanged and yields W, a BP on m ≤ 2ℓ′ inputs.

The violated-clause test is ¬⋁_{t≤3}(W_x(q_t(r)) ⊕ s_t(r)), where the q_t and s_t are O(1)-juntas of r. By the closure lemma it is a layered BP of the same type on ℓ′ variables, of length poly(ℓ′) and width

≤ 3·2·2^{O(1)}·(2ℓ′)^{1−ε} + O(1) ≤ ℓ′^{1−ε/2}

(respectively ℓ′^{1/2−ε/2}). [EFC] counts it in time 2^{ℓ′ − ℓ′^{1−o(1)}} = o(2^N), which contradicts [Žák] as before. ∎

Width-5 BPs of polynomial length compute NC¹ (Barrington), so Theorem F(i) implies NEXP ⊄ NC¹. That is weaker than the NE ⊄ NC¹ which [EFC] derives for formulas via [Wil], but the class in Theorem F(i) is far larger: it is not known to be inside NC¹.

## 5. Obstructions

1. **No padding to NE.** Normally NEXP ⊄ 𝒞 transfers to NE ⊄ 𝒞 by padding. Here it does not: padding an instance of length n to length n^k leaves circuits whose budget, treewidth α log(n^k) = αk log n or width n^{k(1−ε)}, is measured in the padded length. Both exceed the original-length budget. The classes are not closed under this change of length, which is Gap 2 again. So Theorems E′ and F are stated for NEXP only.
2. **No NQP version by this route.** The direct route needs the witness function to have class circuits at input length Θ(log T). For T = 2^{polylog N}, [IKW]'s "NEXP = EXP" step has no NQP analogue. [MW]'s replacement, the Easy Witness Lemma for NQP plus EVAL-GATE, reintroduces Gap 3. An NQP lower bound would need #SAT for circuits with ℓ free variables, gate treewidth ℓ^{Ω(1)} and size 2^{ℓ^{Ω(1)}}, which no theorem of [EFC] provides.
3. **Fixed-polynomial size is vacuous.** [EFC]'s small-cut and planar theorems count circuits of size ≤ n^{2−o(1)} (treewidth) or n^{3/2−o(1)} (planar). They would give NEXP ⊄ SIZE-type classes of fixed polynomial size, but NEXP ⊄ SIZE[n^k] is already known unconditionally: [IKW] combined with Kannan's Σ₂P ⊄ SIZE[n^k] ⊆ EXP. So those theorems add nothing here.

## Open questions

1. Can the [EFC] treewidth counter be extended to treewidth ℓ^{δ} and size 2^{ℓ^{δ}}? That would recover an NQP version.
2. Can Theorem F(ii) reach nondeterministic BPs? The violated-clause test needs the negation of a witness BP. Nondeterministic BPs are not known to be closed under negation at small width. *Answered (conditionally on [EFC]) by Theorem G of JetComplexity_MonotoneDirectRoute_20261225, which avoids negation with a second, complementary witness.*
3. Does Theorem E′ hold for treewidth (1 − o(1)) log n, or for treewidth log n?

## Credits

The counting theorems are those of the AI-generated manuscript [EFC], jet-complexity/ai-complexity-notes paper 02, and the gate-treewidth model is theirs. The algorithm-to-lower-bound method is due to Williams. The easy-witness and NEXP = EXP collapse is due to Impagliazzo, Kabanets and Wigderson. The local reduction is due to Jahanjou, Miles and Viola. The typicality notion and Theorems 1.1–1.2 are due to Murray and Williams. The audit, the closure lemmas and Theorems E′ and F, in the form stated here, are written for this package.

Authored by AI; not verified by humans.
