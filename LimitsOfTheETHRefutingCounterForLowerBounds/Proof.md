# Limits of the ETH-refuting counter as a source of circuit lower bounds

Status: written proof, not independently audited. Informal mathematics only.

## 0. The asset and the engine

**Asset.** OpenAI, "The Exponential Time Hypothesis is False" (17/25 October 2026). This project treats its statements as established. We use:

- **Theorem 1.1.** For fixed k ≥ 2, exact #k-SAT on n variables and m clauses in (n+m)^{O_k(1)} 2^{O_k(n log log n/√log n)} bit operations, polynomial space; 2^{O_{k,D}(n/√log n)} when m ≤ Dn.
- **Theorem D.1 (Boolean tensor contraction).** Take a bipartite tensor network with at most Cs edges (one bit per edge), poly(s) vertices, and maximum vertex degree at most ⌈s^{9/10}⌉. Its entries lie in (ℤ/2^{P₀})[V]/(V^ℓ) with P₀, ℓ ≤ Cs. Each entry, for every vertex and every **Boolean** choice of its ports, can be computed from the description in time (s+𝓛)^b 2^{A s^{9/10}}. Then the contraction is computed deterministically in (s+𝓛)^{O(1)} 2^{O(s/√log s)} bit operations and polynomial space.
- **Corollary 1.4 (proof in App. C.1).** Some L ∈ E^NP has C_L(n) > c n√log n for infinitely many n. Here C_L counts gates of fan-in at most two. The proof combines Žák's hierarchy, the local reduction of Jahanjou–Miles–Viola, and Williams' witness-circuit argument (Wil13, Thm 6.1) with the fixed-density bound of Theorem 1.1.

D.1 is the most general counting statement in the paper. The polynomial-system counter (Thm 2.2) and the clause counter (App. D.2) both go through it. In D.1 the cost is charged per **edge**. Gate type is free up to degree s^{9/10}.

Throughout, *nontrivial* means time 2^n/n^{ω(1)} on circuits with n inputs. A *wire-faithful encoding* of a circuit class is a count-preserving map to D.1 networks whose number of edges is at least the number of wires of the circuit. Every encoding in the paper, and every one we know, has this property.

## 1. The size ceiling and the engine theorems it kills

**Proposition 1.1 (PROVED from the stated bound).** Let A₀ be the implied constant in D.1's exponent. The D.1 guarantee is at most 2^{n−ω(log n)} only if s ≤ (1+o(1)) A₀^{−1} n√log n. Above K n√log n with K > A₀^{−1}, the guarantee exceeds 2^n.

*Proof.* We need A₀ s/√log s ≤ n − ω(log n). Since s ≥ n, log s = (1+o(1)) log n whenever s = n^{1+o(1)}, and the inequality rearranges to the claim. If s ≥ n^{1+ε}, the left side is already larger than n. ∎

**Corollary 1.2 (verdicts, black-box).** Each line takes the engine as stated and uses a wire-faithful encoding.

| Engine theorem | Requirement | D.1 delivers | Verdict |
|---|---|---|---|
| Williams 2013 Thm 6.1 template with the JMV local reduction (E^NP, i.o.) | SAT in time below 2^{n/2} for circuits with n+O(log n) inputs and 3s+O(n) gates | yes, for s ≤ η n√log n | survives; this is Cor 1.4, KNOWN (in the asset) |
| Chen–Williams CCC 2019 Thm 5 (NEXP ⊄ 𝒞) | δ-CAPP or Gap-UNSAT, nontrivial for **every** polynomial size n^c | only total wires ≤ C n√log n | KILLED for every 𝒞 whose size-n^{1+ε} members have n^{1+ε} wires (general circuits, THR∘THR, ACC⁰, TC⁰) |
| Murray–Williams 2018 (NQP ⊄ 𝒞) | Gap-UNSAT on 2^{n^ε}-size circuits in time 2^{n−n^ε} | guarantee 2^{Ω(2^{n^ε}/n^{ε/2})} | KILLED for every class |
| Chen–Lyu–Williams 2020 (a.e. E^NP) | Gap-UNSAT for AND∘OR∘𝒞 of size s^K, nontrivial (Thm 1.1); or 2^{n−n^ε} CAPP (Thm 1.2) | ceiling n√log n; no 2^{n−n^ε} saving at any superlinear size | KILLED for K > 1 and for the CAPP form; OPEN only if K = 1 (also found independently in the superlinear-circuits study of this run) |
| Chen–Tell (weakest sufficient task for TC⁰) | quantified derandomization of n^{1+c^{−d}}-wire TC⁰_d in time 2^{n^{o(1)}} | 2^{Θ(W/√log W)}, which is trivial at W = n^{1+c^{−d}} | KILLED |
| NEXP or NQP ⊄ SIZE(c n√log n) via easy-witness lemmas (IKW, MW) | SAT on witness circuits of size poly(s) | ceiling n√log n | KILLED as a route |

*Why only the SAT template survives.* The JMV reduction adds O(log n) inputs and a decoder of O(n) gates of fan-in two, so the test circuit stays at 3s+O(n). The Gap and CAPP frameworks go through PCPs of proximity. For every short PCP we know (Ben-Sasson–Sudan, Dinur), the verifier runs in time polynomial in the index length n, which gives test circuits of size n^{O(1)}. That is far above the ceiling. This kill is CONDITIONAL on the PCP state of the art: a PCPP whose query-and-decision circuits have size O(n·(log n)^{1/2−ε}) would reopen the question.

*Weakest step.* Wire-faithfulness. An encoding that compresses a class into networks with far fewer edges than wires is not excluded. It would itself be a new circuit-compression result, and we mark it OPEN.

## 2. Where the clause width k and the linear summaries really enter

**Proposition 2.1 (PROVED from App. D.2).** Let a CNF of any widths have n variables and total length L = Σ_e |e|. Its satisfying assignments are counted in 2^{O((n+L)/√log(n+L))}.

*Proof.* Build the D.2 network: one vertex per clause carrying its satisfaction table, and one equality tree per variable. A clause of width w > s^{9/10} is replaced by a binary OR-tree with fresh internal edges (O(w) edges, unique extension). There are O(n+L) edges and maximum degree at most s^{9/10}, and entries are computable in polynomial time. Apply D.1 with P₀ = n+1 and ℓ = 1, as in D.2. ∎

**Corollary 2.2.**
- (a) For width k and m ≤ Dn clauses, the D.2 route is nontrivial if and only if kD ≤ c√log n. A growing k is allowed exactly within this budget.
- (b) Bounded width is used **essentially** in only one place: counting-preserving sparsification (Lemma 6.3, App. A). Its leaf density B = O_k((σ^{−1} log(2/σ))^{k−1}) is what turns m = n^{1+δ} clauses into linear total length.
- (c) For unbounded width with superlinear m, total length exceeds n√log n and the engine gives nothing beyond the known CNF-SAT bounds 2^{n(1−1/O(log(m/n)))} (Calabro–Impagliazzo–Paturi).

**Proposition 2.3 (seed REFUTED: linear summaries do not need bounded clauses).** In the Taylor-plus-design routine (Prop. 3.4 with Lemma 4.7), the scope size w of a factor enters only through the balance condition 2(b+w)D² ≤ M. Three things are actually needed:

- bounded incidence b, through the tail requirement Pr[W ∉ 𝓘] ≤ τ/(rb) with W ~ Bin(Q,(r−1)/(2r));
- product degree d = O(n) in the incidence variables (3.2);
- polynomial-time factor evaluation.

*Proof.* Read off Lemma 4.7. Its hypotheses are 2(b+w)D² ≤ M, 2Qr² ≤ n, and the tail bound. The only other place w appears is the construction time poly(n, M, |𝓕|, D, Q, r, b, w). The cost exponent (3.16) contains no w. ∎

So the obstruction for wide constraints is degree, not width. A threshold gate of fan-in f has degree f as a real multilinear polynomial, so one factor per gate makes d ≥ total fan-in. (The threshold study of this run proves the sharper form.)

## 3. Threshold and symmetric gates: what is new and what is already implied

**Proposition 3.1 (PROVED, conditional only on D.1).** Consider circuits of any depth over the basis {all fan-in-2 gates, all symmetric gates, threshold gates with β-bit integer weights, arbitrary gates of fan-in at most n^{0.8}}, with W wires and n inputs. Satisfiability is counted in 2^{O(n^{0.8})}·2^{O((W+n)/√log(W+n))}, for β ≤ n^{0.8}.

*Proof.*
1. **Network.** Each gate g is a vertex with tensor [out = g(in)]. Each value (input or gate output) with fan-out φ becomes an equality tree with O(φ) edges. The output value gets a unary vertex [1]. Every edge is then subdivided by a binary equality tensor to make the network bipartite. The edge count is O(W+n), since every gate has an input wire. Edge values are forced by x, so the contraction is the number of x with C(x) = 1, multiplied by 2^u for u unused inputs.
2. **High-fan-in gates.** A gate of fan-in f > s^{9/10} that is symmetric, or threshold with β-bit weights, is split into blocks of about √f inputs. Each block vertex outputs its partial count or partial weighted sum in binary on O(β + log f) edges. A root vertex applies the gate to the sum of these. Block and root degrees are O(√f(β + log f)) ≤ s^{9/10}. Fewer than W/s^{9/10} gates need this, so the extra edges total o(W+n).
3. **Arbitrary gates.** A gate of fan-in at most n^{0.8} ≤ s^{9/10} is a single vertex given by its truth table. The description length 𝓛 ≤ W·2^{n^{0.8}} enters only the (s+𝓛)^{O(1)} factor. ∎

**Corollary 3.2 (CONDITIONAL on D.1 plus the App. C.1 template).** Some W ∈ E^NP needs more than c n√log n wires, for infinitely many n, in the circuit model of Prop. 3.1. This was obtained independently in the superlinear-circuits study of this run, with a sharper partial-sum gadget.

*Proof.* Repeat App. C.1 verbatim with the guessed circuit taken from this model. A guess has at most W·2^{n^{0.8}} bits, so guessing it costs 2^{O(n^{0.8})} nondeterministic time. The test circuit has 3W + O(n) wires. By Prop. 3.1 its satisfiability is decided in time below 2^{n/2} once W ≤ η n√log n. ∎

**Proposition 3.3 (adversarial, PROVED).** Part of Cor. 3.2 is already implied, up to the constant c, by the asset's Cor 1.4. Namely, the restriction of Cor. 3.2 to the basis {fan-in 2, symmetric, threshold with O(1)-bit weights} is implied.

*Proof.*
- A symmetric gate of fan-in f is g(Σx_i). The count Σx_i has a fan-in-2 circuit of O(f) gates (full-adder tree), and g is a function of ⌈log₂(f+1)⌉ bits, so it has a circuit of O(f/log f) gates.
- A threshold gate with β-bit weights is the comparison of Σ w_i x_i with θ, an addition of f numbers of β bits each, so it has O(fβ) gates.

A circuit in the restricted model with W wires therefore has a fan-in-2 circuit of O(W) gates, and Cor 1.4 transfers with a smaller constant. ∎

So the genuinely new content of Cor. 3.2 is in two kinds of gate: threshold gates with ω(1)-bit weights (fan-in-2 simulation O(fβ)) and arbitrary gates of fan-in ω(log n). We did not find it in the literature. Wu–Wang (arXiv 2611.02560) prove gate-count E^NP bounds in two bases: unbounded fan-in AND/OR with binary XOR, and a binary base with a linear budget of XOR and symmetric gates. Their abstract mentions neither threshold weights nor wire counts.

**Proposition 3.4 (KNOWN, bounded depth is dominated).** For depth-d threshold circuits, parity needs n^{1+c^{−d}} wires (Impagliazzo–Paturi–Saks 1997, in the form quoted by Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam). That bound exceeds c n√log n whenever c^d ≤ c′ log n / log log n, and it holds for a function in P. Depth 2: Kane–Williams prove Ω(n^{1.5}) gates and Ω(n^{2.5}) wires for THR∘THR on a function in P. Cor. 3.2 therefore says something new only at depth Ω(log log n).

**Proposition 3.5 (KNOWN, algorithms dominated).**
- AND∘THR (0-1 integer programs) with cn constraints of any fan-in is solvable in 2^{(1−poly(1/c))n} (Impagliazzo–Lovett–Paturi–Schneider 2014). The engine reaches total wires ≤ C n√log n only.
- Depth-d threshold circuits with n^{1+ε_d} wires have SAT algorithms with 2^{n^{Ω(1)}} savings (Chen–Santhanam–Srinivasan 2016).
- ACC⁰∘THR at subexponential size is handled by Williams 2014.

The engine gives no new algorithm in any of these regimes.

## 4. Barriers

**4.1 Natural proofs (KNOWN, re-checked).** The chain diagonalises against one function W defined from an E^NP machine. It uses no large property, so the Razborov–Rudich argument does not apply. Nor does the counter yield a constructive property. Deciding whether a truth table of length N = 2^n has wire complexity at most c n√log n would require ruling out 2^{Θ(n√log n·log n)} circuits, which is far more than poly(N) time. Nothing in the chain reintroduces naturalness.

**4.2 Relativisation (PROVED here, plus KNOWN).**
- (a) D.1's hypothesis asks for entries only at Boolean port values. Its proof, with Taylor data and Hermite recovery inside the ring, uses the tensors only through those entries; a vertex of degree δ is fully determined by its 2^δ Boolean entries. So the counting step holds verbatim when tensors of degree at most s^{9/10} are given by an oracle, at one query per entry.
- (b) Take a circuit consisting of one oracle gate of fan-in n. An adversary answering 0 forces any satisfiability algorithm to make 2^n queries before it can reject. So no counter of this kind extends past the degree cap. The cap is exactly where relativisation fails.
- (c) The generic implications from algorithms to lower bounds are not known to relativise. Vyas–Williams (ITCS 2023) construct an oracle relative to which CAPP ∈ P yet EXP^NP has polynomial-size circuits. In our chain the non-relativising step is the hierarchy-plus-local-reduction step, not the counter.

**4.3 Algebrisation.** We did not analyse it. It is OPEN here.

**4.4 Locality (the magnification link).**
- By 4.2(a) and Prop. 3.1, every lower bound the chain proves holds against circuits with **arbitrary** gates of fan-in up to n^{0.8}. The chain is therefore *localising* in the sense of Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam (CHOPRS).
- CHOPRS Thm 2 (B1^O) places MCSP[2^{n^{1/3}},2^{n^{2/3}}] in Formula-O-XOR[N^{1.01}] with oracle fan-in N^ε.
- The superlinear-circuits study of this run shows that search-MCSP^A[s] has circuits with O(N(s log s)²) wires whose non-binary gates have fan-in polylog N.
- Hence no strengthening of the chain that keeps D.1 as its only circuit-analysis step can certify these magnification hypotheses, whatever its time bound.

At the present ceiling the binding obstruction is still size: N√log N wires against thresholds of N·(log N)^{≥2} (MMW) or N^{1+ε} (OPS, CJW). The second gap is the class: the chain's hard function lies in E^NP, not NP.

## 5. Strongest surviving variant

- **Survives:** Corollary 3.2. Some E^NP function needs more than c n√log n wires, infinitely often, in circuits of any depth with threshold gates of β-bit weights (β ≤ n^{0.8}) and arbitrary gates of fan-in n^{0.8}. It is CONDITIONAL on Theorem D.1 of the asset and on the App. C.1 template. Its fan-in-2, symmetric and O(1)-weight part is already implied by the asset's Cor 1.4 (Prop. 3.3).
- **Killed:** every NEXP, NQP, a.e. and THR∘THR target in the programme. The engine reaches only total wires O(n√log n).
