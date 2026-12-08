# Wire-count lower bounds for E^NP from Boolean tensor contraction

Status: written proof, not independently audited.

## 0. Hypotheses and sources

- **[ETH-D1]** Theorem D.1 of OpenAI, "The Exponential Time Hypothesis is False" (17/25 October 2026), Boolean tensor contraction. It reads: fix positive constants C, A, b. Let s ≥ 2 and let 𝓛 be the total description length of a bipartite tensor network with at most Cs edges (each edge carries one bit), maximum degree at most ⌈s^{9/10}⌉, and a number of vertices bounded by a fixed polynomial in s. Let the entries lie in (ℤ/2^{P₀}ℤ)[V]/(V^ℓ) with 1 ≤ P₀, ℓ ≤ Cs, and let each entry be computable from the description in time (s+𝓛)^b·2^{A s^{9/10}}. Then the contraction is computable deterministically in (s+𝓛)^{O(1)}·2^{O(s/√log s)} bit operations. The case ℓ = 1 is permitted.
- **[ETH-1.4]** Corollary 1.4 of the same paper, proved in its Appendix C.1: there are L ∈ E^NP and c > 0 such that, for infinitely many n, L restricted to {0,1}ⁿ needs more than c·n·√log n non-input gates of fan-in at most two. The proof combines Williams's witness-circuit argument [Wil13, Thm 6.1], the local reduction of Jahanjou–Miles–Viola [JMV13] and Žák's nondeterministic time hierarchy, with H ∈ NTIME(2ⁿ) \ NTIME(2^{n/2}).
- KNOWN results used: [Wil13] R. Williams, *Improving exhaustive search implies superpolynomial lower bounds*, SIAM J. Comput. 2013, Thm 6.1. [JMV13] Jahanjou, Miles, Viola, *Local reductions*, Thm 1 and §6. [Žák83] Žák's hierarchy. [CLW20] Chen, Lyu, Williams, ECCC TR20-150, Thm 1.1. [MW18] Murray, Williams, STOC 2018. [LY22] J. Li, T. Yang, *3.1n − o(n) circuit lower bounds for explicit functions*, STOC 2022, Thm 1.1. [WW26] M. Wu, M. Wang, arXiv 2611.02560, Thms 1 and 2.

Every statement below is marked PROVED, KNOWN, CONDITIONAL or KILLED. "Conditional on D.1" means conditional on [ETH-D1] alone; the KNOWN results above are used freely.

## 1. The threshold for B2 circuits (KNOWN; the seed is corrected)

**1.1 (KNOWN, [ETH-1.4]).** The exact superlinear bound that the paper's counting theorem gives for fan-in-two circuits is c·n·√log n, infinitely often, for some L ∈ E^NP.

**1.2 (PROVED, bookkeeping).** A size-s B2 circuit becomes, by Tseitin, a 3-CNF with V = n + s variables and at most 4s + 1 clauses. Its density is therefore at most 5, and the fixed-density bound of Theorem 1.1 applies. That bound is 2^{O(V/√log V)} with no log log factor. Consequently:

- s ≤ εn√log n gives time 2^{O(ε) n}. For small ε this is 2^{n/2}, a saving far beyond n^{ω(1)}.
- s = ω(n√log n) gives the bound 2^{ω(n)}, so nothing is gained.

The threshold is therefore Θ(n√log n), with a constant set by the unstated O-constant. The brief's seed "s ≤ n(log n)^{1/2−o(1)}" undercounts: it carries the log log loss of the arbitrary-density bound, which does not apply at density ≤ 5.

**1.3 (PROVED, size bookkeeping in [ETH-1.4]).** Take s_n = ⌊η n √log₂ n⌋ with η < 1/(12A). The test circuit has q = n + O(log n) inputs and at most 3s_n + O(n) gates. Its Tseitin CNF has U_n = 3s_n + Bn variables and at most 5U_n clauses. The test then runs in 2^{(3Aη+o(1))n} ≤ 2^{n/2}. Translating to the input length m = dn of W gives the constant c < η/(d√log 2). Every step was checked against the PDF (pp. 51–52). The argument needs no closure property of the circuit class beyond this: the test circuit is the decoder (O(n) B2 gates), plus three copies of the guessed circuit, plus a constant-size clause check.

**1.4 (comparison).** Li–Yang [LY22] prove 3.1n − o(n) for affine dispersers, which are in P, over B2, at every length. Bound 1.1 exceeds 3.1m only once √log m > 3.1/c, and the constant c is not explicit. So 1.1 is asymptotically superlinear but holds only infinitely often and only for E^NP. Neither bound implies the other in the strict sense, since P ⊆ E^NP but 1.1 is i.o. and holds for one specific language.

## 2. The engine charges per wire, not per gate type

**Model G_m.** A G_m-circuit on m inputs has gates of the following kinds:

- (i) arbitrary Boolean functions of fan-in ≤ m^{0.8}, given by truth tables;
- (ii) threshold gates [Σ wᵢxᵢ ≥ θ] of any fan-in, with integer weights of bit length ≤ m^{0.8};
- (iii) symmetric gates h(Σxᵢ) of any fan-in.

This model contains B2, AND/OR/XOR/MOD/MAJ of any fan-in, and every THR gate of fan-in ≤ m^{0.79}, because those can be given weights of O(f log f) bits [Muroga]. Its **wire count** W is the sum of all fan-ins, with each read of an input or gate output counting once.

**Lemma 2.1 (PROVED: threshold/symmetric gates as tensor sub-networks).** Let g be a THR gate with f inputs and weights of bit length β. Put t = β + ⌈log₂ f⌉ + 2.

- If f ≤ 4t, g is one vertex of degree ≤ f + 1.
- If f > 4t, split the inputs into v₀ = ⌈f/4t⌉ blocks of at most 4t inputs. Each block vertex outputs t edges carrying the block's weighted sum in two's complement. Then repeatedly group vertices in eights. Each group vertex receives ≤ 8t edges and outputs its t-bit sum. The root receives the last group and outputs the bit [sum ≥ θ].

*Proof.* Every assignment to the input edges extends to exactly one assignment of the internal edges that makes all vertex tensors equal to 1. Each tensor is the indicator that its outputs equal the sum of its inputs, and t bits hold every partial sum, since |partial sum| < f·2^β ≤ 2^{t−1}. So the sub-network's contraction, as a function of the input and output edges, is the indicator of g.

Edges: the v₀ first-level outputs plus all higher levels number at most t(v₀ + v₁ + …) with v_{j+1} = ⌈v_j/8⌉. That is at most 3t·v₀ ≤ 3t(f/4t + 1) ≤ 3f/4 + 3t < 3f/2. The total, inputs included, is below 3f. Maximum degree ≤ 9t. Entries are computable in polynomial time. A symmetric gate is the case wᵢ = 1, with the root reading h from a table of f + 1 bits. ∎

**Lemma 2.2 (PROVED: circuit to network).** Let C be a G_m-circuit with W wires. Build a network as follows:

- one vertex per input variable;
- one vertex per type-(i) gate;
- one sub-network (Lemma 2.1) per type-(ii)/(iii) gate of large fan-in;
- equality trees of degree 3 for fan-out;
- a unary tensor (0, 1) pinning the output;
- one binary equality vertex subdividing every edge, which makes the graph bipartite.

The resulting network has at most 12W + O(1) edges, maximum degree ≤ max(m^{0.8} + 1, 9m^{0.8} + O(log m)), and polynomially many vertices. Its contraction over ℤ/2^{m+1}ℤ is the number of satisfying inputs; inputs that occur nowhere are handled by the factor 2^u, exactly as in the paper's D.2. *Proof:* as in the paper's proof of the fixed-density bound (p. 54). Each satisfying input extends uniquely to all internal edges, and every other assignment contributes 0. ∎

**Theorem 2.3 (CONDITIONAL on D.1).** #SAT for G_m-circuits with W ≥ m wires is computable deterministically in 2^{O(m^{0.8})}·2^{O(W/√log W)} time.

*Proof.* Apply Lemma 2.2 and then [ETH-D1] with s = W, C = 12, ℓ = 1 and P₀ = m + 1 ≤ Cs. Degree ≤ 10m^{0.8} ≤ s^{9/10} for large m. The description length 𝓛 ≤ W·(2^{m^{0.8}} + m^{0.8}·log W) enters only through (s+𝓛)^{O(1)} = 2^{O(m^{0.8})}. Entries are table lookups or sum checks, computable in time poly(𝓛). ∎

So gate type is free, up to degree m^{0.8}. Only wires cost. For W ≤ εm√log m the time is 2^{O(ε)m}.

## 3. The lower bound

**Theorem 3.1 (CONDITIONAL on D.1; otherwise uses KNOWN [Wil13, JMV13, Žák83]).** There are L ∈ E^NP and c > 0 such that, for infinitely many m, no G_m-circuit with at most c·m·√log m wires computes L on {0,1}^m.

*Proof.* Follow the proof of [ETH-1.4] word for word, with the same H, local reduction, decoder and witness language W (bit i of the lexicographically first satisfying assignment of φ_n). Replace "a circuit with at most s_n gates" by "a G_{dn}-circuit with at most s_n wires", where s_n = ⌊η n √log₂ n⌋.

1. **Guess.** The circuit description has at most s_n·(2^{(dn)^{0.8}} + O((dn)^{0.8} + log s_n)) bits, so it can be guessed and written in time 2^{O(n^{0.8})} ≤ 2^{n/4}.
2. **Test.** The test circuit consists of the decoder (O(n) B2 gates), three copies of the guessed circuit fed by the three variable labels, and a constant-size clause check. It is a G-circuit on q = n + O(log n) inputs with at most 3s_n + B′n wires. Its fan-in bound (dn)^{0.8} stays below the D.1 degree limit, because the network has ≥ q edges and d is fixed.
3. **Count.** By Theorem 2.3 the test counts its satisfying index assignments in 2^{O(n^{0.8})}·2^{A′(3s_n + B′n)/√log n} = 2^{(3A′η+o(1))n}. This is ≤ 2^{n/2} once η < 1/(6A′). Accept iff the count is 0.
4. **Conclude.** If C_W^{G,wires}(dn) ≤ s_n for all large n, then H ∈ NTIME(2^{n/2}), which contradicts the hierarchy. With m = dn this gives c < η/(d√log 2), as in 1.3. ∎

**Corollary 3.2 (CONDITIONAL on D.1).** Infinitely often, the same language needs more than c·m·√log m wires in each of the following:

- threshold circuits of unbounded depth with weights of bit length ≤ m^{0.8}, which includes all MAJ circuits;
- circuits over B2 ∪ SYM;
- circuits whose gates are arbitrary Boolean functions of fan-in ≤ m^{0.8}.

**Comparison with prior art.** [ETH-1.4] is the B2 special case, since a B2 circuit with s gates has ≤ 2s wires. [WW26] Theorem 1 counts *gates* over unbounded-fan-in AND/OR plus binary XOR, at m√log m / log log m. [WW26] Theorem 2 counts gates over B2 plus a linear budget of XOR/symmetric gates, at m√log m. Neither covers threshold gates, arbitrary gates of polynomial fan-in, or an unlimited number of symmetric gates, and both measure gates rather than wires. Theorem 3.1 is not implied by them and does not imply them. It was not found in the literature. The proof is a direct application of D.1 and is intentionally elementary: no interpolation and no extension rings, only Boolean partial-sum edges.

For context: for constant-depth threshold circuits, known wire lower bounds are n^{1+c^{−d}} (Impagliazzo–Paturi–Saks 1997). For unbounded depth, no superlinear wire lower bound for a function in E^NP was found in the literature. Corollary 3.2 supplies one, conditional on D.1.

## 4. What the method cannot reach (PROVED limits, KILLED variants)

**4.1 (PROVED: exactness of the exponent 1/2 for this method).** Suppose some counter has the D.1 bound 2^{K s/√log s} for networks with s edges. The witness-circuit argument needs the test, which has ≥ 3s_n edges, to run in time 2^{q}/q^{ω(1)} ≤ 2^{n+O(log n)}. That forces 3Ks_n/√log s_n ≤ n + O(log n), that is, s_n ≤ (1/3K + o(1))·n·√log n. So no choice of hierarchy gap, decoder or padding pushes this route past O(m√log m).

More generally, a counter with time 2^{O(s/g(s))} gives exactly O(m·g(m)) and nothing more. Here g(s) = √log s, as in D.1. A lower bound m(log m)^{c} with c > 1/2 needs a counter with g(s) ≥ (log s)^{c}.

**4.2 (KILLED: NQP / NEXP versions).**

- Murray–Williams [MW18] need Gap-UNSAT in 2^{n−n^ε} on circuits of size 2^{n^ε}. At that size D.1 gives 2^{2^{n^ε}/n^{ε/2}}, which is far above 2ⁿ.
- NEXP versions need the easy-witness lemma (Impagliazzo–Kabanets–Wigderson; Murray–Williams). That lemma multiplies the witness-circuit size polynomially, which destroys any n√log n threshold.

**4.3 (KILLED as stated: almost-everywhere version).** [CLW20] Thm 1.1 reads: if Gap-UNSAT on AND∘OR∘𝒞 circuits of size s(n)^K is solvable in 2ⁿ/n^{ω(1)}, then E^NP has no 𝒞-circuits of size s(n)/2 for all large n. Here K ≥ 1 is a universal constant whose value is not stated, and n ≤ s(n) ≤ 2^{εn}.

- Our counter handles size ≤ c′n√log n only.
- If K > 1, then s(n)^K ≥ n^K exceeds that for every admissible s.
- The route stays OPEN only if the construction gives K = 1 with constant control, which [CLW20] does not claim.

So [ETH-1.4] and Theorem 3.1 remain infinitely-often statements. [CLW20] notes that even Σ₂TIME[2ⁿ] ⊄ i.o.-SIZE(O(n)) is open.

**4.4 (KNOWN better: formulas).** De Morgan formula lower bounds n^{3−o(1)} (Håstad; Tal) and #SAT algorithms for formulas of size n^{3−ε} (Tal; Chen–Kabanets–Kolokolova–Shaltiel–Zuckerman, at smaller exponents) are far beyond m√log m. Through Lemma 2.2 the engine sees a formula with L leaves as about L edges, so it adds nothing for formulas.

**4.5 (multiplicative complexity).** A circuit with μ AND gates and dense XOR layers costs wires proportional to its XOR fan-ins in Lemma 2.2. Wu–Wang's affine-character interface [WW26] removes this cost at 2^{rank} per affine subsystem (KNOWN). Direct branching on the AND gates (3 branches per gate, followed by Gaussian elimination) costs 3^μ·poly. In the witness-circuit test this gives 3^{3μ + μ_dec}, where μ_dec is the AND count of the JMV decoder: O(n) with a constant that is not specified. The route is nontrivial only if μ_dec < n/log₂3, which we could not verify. Status: OPEN.

## 5. Weakest steps

1. Theorem D.1 itself. It is a named theorem of the paper, used as a hypothesis, and was not re-derived.
2. Lemma 2.2 applies D.1 with entries of description length 2^{m^{0.8}}. D.1 permits this, since entries need time only (s+𝓛)^b·2^{As^{9/10}}, but the paper uses D.1 only with bounded tables.
3. The constants c, η and A′ are not explicit.
