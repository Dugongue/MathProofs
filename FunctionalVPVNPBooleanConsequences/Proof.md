# What a functional VP ≠ VNP bound on the Boolean cube would buy

Status: written proof, not independently audited. Informal mathematics only.

## 0. Setting and the hypothesis under study

Fix a field F. For m ≥ 3 let HC_m ∈ F[x_{ij} : i ≠ j ∈ [m]] be the directed Hamiltonian-cycle polynomial

  HC_m = Σ_{σ an m-cycle} ∏_{i} x_{i,σ(i)},

in n = m(m−1) variables. At a 0/1 point a (the adjacency matrix of a digraph G without loops), HC_m(a) is the number #DHC(G) of directed Hamiltonian cycles of G, read in F.

An arithmetic circuit C over F (gates +, ×, arbitrary constants of F, no restriction on degree, depth or cancellation) **functionally computes** HC_m if C(a) = HC_m(a) for every a ∈ {0,1}ⁿ (Forbes–Kumar–Saptharishi 2016, Def. 1.2). Write L_F^fun(HC_m) for the least size of such a circuit and L_F(HC_m) for the least size of a circuit computing HC_m as a formal polynomial. Trivially L_F^fun ≤ L_F.

The Hexagon preprint (arXiv-style identifier 2611.00954v1, AI-written, with a Lean formalisation; not checked by any human) states, for every field F of characteristic p ∈ {0} ∪ primes:

  (Hex) there is m₀ = m₀(p) such that L_F(HC_m) > m^{c₀ (log₂ m)^{1/3}} for all m ≥ m₀, with c₀ = 1/1600².

Here m₀ is ineffective (it depends on which case of a flat/contracting dichotomy holds, and in the contracting case on an existential integer). (Hex) is a statement about **formal** computation. This package asks what the **functional** analogue would give:

  (Hex^fun_F) there is m₀ such that L_F^fun(HC_m) > s(m) := m^{c₀ (log₂ m)^{1/3}} = 2^{c₀ (log₂ m)^{4/3}} for all m ≥ m₀.

Nothing below claims (Hex^fun_F). Every consequence is stated as an implication from it, and the open Boolean conclusions are marked as such.

## 1. Functional complexity over F_p is Boolean circuit complexity

**Proposition 1.1 (folklore; PROVED).** Let p be a prime and f : {0,1}ⁿ → F_p. Let B(f) be the least size of a Boolean circuit over the full binary basis that outputs the ⌈log₂ p⌉-bit binary code of f(a). Then

  L_{F_p}^fun(f) ≤ 7·B(f) + O(log p)  and  B(f) ≤ O(log² p)·L_{F_p}^fun(f).

For p = 2: L_{F_2}^fun(f)/7 ≤ B(f) ≤ 4·L_{F_2}^fun(f).

*Proof.* (≤, Boolean to arithmetic.) Replace each binary gate g(x, y) by its multilinear polynomial α + βx + γy + δxy over F_p, at most 7 arithmetic gates. On 0/1 inputs every wire carries 0 or 1, so the arithmetic circuit reproduces the Boolean values exactly. Recombine the output bits as Σ_j 2^j b_j ∈ F_p. (≥, arithmetic to Boolean.) Carry each wire value of F_p as ⌈log₂ p⌉ bits; addition and multiplication mod p cost O(log² p) Boolean gates each. For p = 2, × is AND and + is XOR (4 gates in {AND, OR, NOT}). ∎

So over a fixed prime field, (Hex^fun_{F_p}) is **literally** a Boolean circuit lower bound, up to a constant factor, for the function a ↦ #DHC(a) mod p. It is subject to every barrier that applies to Boolean circuit lower bounds.

**Proposition 1.2 (PROVED).** Let F have characteristic 0. If a Boolean circuit of size S computes the binary expansion of #DHC(G) (at most ⌈log₂ m!⌉ + 1 bits), then L_F^fun(HC_m) ≤ 7S + O(m log m).

*Proof.* As above, and output Σ_j 2^j b_j, which equals the integer #DHC(G) in F. ∎

The converse fails in general: an arithmetic circuit over Q can manipulate numbers with 2^S bits, so L_Q^fun can be far below Boolean complexity. A functional lower bound over Q is therefore at least as strong as the Boolean one it implies.

## 2. Consequences of the hypothetical functional bound

**Theorem 2.1 (CONDITIONAL on (Hex^fun_{F_2}); PROVED implication).** Assume (Hex^fun_{F_2}). Let ⊕DHC be the language of digraphs with an odd number of directed Hamiltonian cycles. Then:

(a) for every n = m(m−1) with m ≥ m₀, every Boolean circuit (full binary basis) deciding ⊕DHC on n-bit inputs has size > s(m)/7 ≥ 2^{c₁ (log₂ n)^{4/3}}/7, with c₁ = c₀·2^{−4/3}. This is an **almost-everywhere** bound: it holds at every large admissible input length, and extends to all large n by padding;
(b) ⊕P ⊄ P/poly, and in fact ⊕P ⊄ SIZE(2^{c₁(log n)^{4/3}}/7);
(c) PP ⊄ P/poly, PSPACE ⊄ P/poly and EXP ⊄ P/poly;
(d) uniformly: P ≠ ⊕P, ⊕L ≠ ⊕P, NC ≠ ⊕P, P ≠ PP and P ≠ PSPACE;
(e) BPP ⊆ DTIME(exp(2^{O((log n)^{3/4})})) ⊆ ∩_{ε>0} DTIME(2^{n^ε}), at every large input length (not only infinitely often).

*Proof.* (a) Proposition 1.1 with p = 2, since ⊕DHC(a) = HC_m(a) in F_2. For the exponent: n < m², so log₂ m > (log₂ n)/2 and c₀(log₂ m)^{4/3} > c₀ 2^{−4/3}(log₂ n)^{4/3}. Padding: for m(m−1) < n' < (m+1)m, answer on the first m(m−1) bits.

(b) ⊕DHC ∈ ⊕P: a nondeterministic machine guesses a cyclic order of the vertices and accepts if it is a Hamiltonian cycle of G; each cycle is guessed by exactly m accepting paths (one per starting vertex) when the guess is a sequence, so normalise by fixing the first vertex to be vertex 1. Only **membership** in ⊕P is used, not completeness. The size function 2^{c₁(log n)^{4/3}} eventually exceeds every polynomial.

(c) ⊕P ⊆ P^{PP} ⊆ PSPACE ⊆ EXP, and P^{PP} ⊆ P/poly if PP ⊆ P/poly (replace each oracle query by the circuit).

(d) P, ⊕L, NC and BPP are contained in P/poly; and P = PSPACE would put ⊕P in P ⊆ P/poly.

(e) This is the standard hardness-to-randomness chain, used here only as a known implication (Nisan–Wigderson 1994; Babai–Fortnow–Nisan–Wigderson 1993; Impagliazzo–Wigderson 1997; Sudan–Trevisan–Vadhan 2001). The function ⊕DHC on ℓ bits is computable in time 2^{O(√ℓ log ℓ)} and has worst-case circuit complexity H(ℓ) ≥ 2^{c₁(log ℓ)^{4/3}}/7 at every large ℓ. Worst-case-to-average-case amplification by a locally list-decodable code computable in time 2^{O(ℓ)} keeps the hardness at H(O(ℓ))^{Ω(1)} on O(ℓ)-bit inputs. The Nisan–Wigderson generator built from an ℓ-bit function of average hardness H fools circuits of size H^{Ω(1)} with seed length O(ℓ²). To fool circuits of size t = n^k we need 2^{c(log ℓ)^{4/3}} ≥ t^{C}, i.e. log ℓ = O((log t)^{3/4}), so the seed has length 2^{O((log n)^{3/4})}, and enumerating all seeds costs exp(2^{O((log n)^{3/4})}) time. Since the hardness holds at every large length, so does the simulation. ∎

**Theorem 2.2 (CONDITIONAL on (Hex^fun_{F_p}), p odd prime; PROVED implication).** Then Mod_pP ⊄ P/poly, with the same size function, and (c), (d), (e) of Theorem 2.1 hold.

*Proof.* The language {G : #DHC(G) ≢ j (mod p)} is in Mod_pP for each j (add p − j dummy accepting paths). If Mod_pP ⊆ P/poly, the p − 1 tests with j = 1, …, p−1 determine the residue with p − 1 polynomial-size circuits, so B(#DHC mod p) is polynomial, contradicting Proposition 1.1. ∎

**Theorem 2.3 (CONDITIONAL on (Hex^fun_Q); PROVED implication).** Then PP ⊄ P/poly (equivalently, #P ⊄ FP/poly).

*Proof.* #DHC ∈ #P is computable bit by bit in FP^{PP}; if PP ⊆ P/poly this gives Boolean circuits of polynomial size, and Proposition 1.2 gives polynomial functional circuits over Q. ∎

**Remark 2.4 (which completeness is used).** None of 2.1–2.3 needs ⊕P-, Mod_pP- or #P-completeness of the cycle count; membership suffices. Completeness matters only for the reverse direction (which known hypotheses imply (Hex^fun)): for instance, NP ⊄ P/poly implies ⊕P ⊄ P/poly by Valiant–Vazirani plus Adleman, and hence, given that ⊕DHC is ⊕P-hard under polynomial-time many-one reductions, implies that ⊕DHC needs superpolynomial circuits. So (Hex^fun_{F_2}) at a superpolynomial rate is **implied by** NP ⊄ P/poly and does not imply it by any known argument (§4).

## 3. Size, ineffectivity and the exchange rate

**Proposition 3.1 (PROVED).** The ineffective m₀ does not affect any conclusion of §2. Each conclusion is an asymptotic statement (Π₂ in form: for every polynomial q there is a length beyond which no q-size circuit works), and the existence of some m₀ suffices. The hypothesis even gives the stronger almost-everywhere form, which is what upgrades the derandomisation in 2.1(e) from "infinitely often" to "at every large length".

What ineffectivity does cost: no explicit input length is known at which the hypothetical bound beats anything. Even granting an explicit m₀, the rate is useless at physical sizes:

**Proposition 3.2 (PROVED arithmetic).** s(m)/7 > 3.1·m(m−1) forces c₀(log₂ m)^{4/3} > 2 log₂ m + log₂ 21.7, hence (log₂ m)^{1/3} > 2/c₀ = 5.12·10⁶, i.e. log₂ m > 1.34·10²⁰. So a functional bound at the Hexagon rate would beat the best known general-circuit lower bound for an explicit function, 3.1n − o(n) (Li–Yang, STOC 2022; 2026 preprints reportedly improve the constant, not checked here), only for n > 2^{2.6·10²⁰}. For the flat case alone the formal m₀ is explicit, 2^{15,901,400} for HC, but which case holds is unknown.

**Comparison with what is known (KNOWN, cited).**
- General circuits: PP ⊄ SIZE(n^k) for each fixed k (Vinodchandran 2005), with a non-relativising proof. No superpolynomial lower bound is known for any function in PP, Mod_pP or ⊕P.
- ⊕P ⊄ SIZE(n²) is open. Fortnow–Santhanam (ECCC TR06-157, Theorem 17 and the remark after it) note that relative to the Beigel–Buhrman–Fortnow oracle, ⊕P = P and NP = EXP, and that ⊕P ⊆ SIZE(n²) relative to some oracle. So the conclusion of Theorem 2.1(b) is false relative to an oracle, and any proof of it must be non-relativising. Aaronson–Wigderson (2008) give the corresponding algebrisation statement.
- Restricted classes: the permanent is not in DLOGTIME-uniform ACC⁰ (Allender–Gore 1994) and not in uniform TC⁰ (Allender 1999). Non-uniform: ⊕DHC ∉ AC⁰[2] with exponential size (Razborov–Smolensky composed with a projection; see the companion package on constant depth). Superpolynomial ACC⁰ lower bounds are known for NEXP (Williams), NQP (Murray–Williams 2018) and almost everywhere for E^NP (Chen–Lyu–Williams 2020), but not for any function in EXP, hence not for ⊕P, Mod_pP or PP.

## 4. Decision versus counting: exactly where NP sits

Let U_m ⊂ {0,1}ⁿ be the set of digraphs with at most one directed Hamiltonian cycle. On U_m, HC_m(a) ∈ {0,1} equals the indicator of Hamiltonicity, in every field.

**Theorem 4.1 (PROVED, from known results).** Fix a prime p. The following are equivalent:
(i) NP ⊄ P/poly;
(ii) there is no polynomial q such that for every m some arithmetic circuit over F_p of size ≤ q(m) agrees with HC_m on U_m.
Moreover, for every field F (any characteristic), (ii) with F_p replaced by F implies (i).

*Proof.* (ii, any F) ⇒ (i). If NP ⊆ P/poly, Hamiltonicity of digraphs has polynomial Boolean circuits; arithmetise them as in Proposition 1.1 (valid in every field on 0/1 inputs). The resulting circuit outputs [G Hamiltonian], which equals HC_m on U_m.

(i) ⇒ (ii) over F_p. Suppose such circuits C_m exist. By Proposition 1.1 they give polynomial Boolean circuits B_m that compute #DHC on U_m. Take a CNF φ on k variables. Valiant–Vazirani (1986) gives a random polynomial-time map φ ↦ φ' such that φ' is unsatisfiable when φ is, and has exactly one satisfying assignment with probability ≥ 1/(8k) when φ is satisfiable. Compose with a parsimonious polynomial-time reduction ρ from SAT to directed Hamiltonicity: such reductions exist (ASP-completeness of directed Hamiltonicity, reported by Demaine et al., arXiv 2002.03887, for planar 3-regular digraphs, and by Seta 2002 for the undirected planar case; the exact gadget statements were not checked here). Pad ρ(φ') to a fixed vertex count m(k) by splitting one vertex into a directed path, which preserves the cycle count bijectively. Then ρ(φ') ∈ U_{m(k)}, and B_{m(k)}(ρ(φ')) = 1 exactly when φ' has its unique satisfying assignment. Repeating O(k²) times gives a one-sided-error randomised polynomial circuit for SAT, and Adleman's argument fixes the randomness, so NP ⊆ P/poly. ∎

**Corollary 4.2 (PROVED).** The whole gap between the counting conclusion of §2 and NP ⊄ P/poly is the passage from the full cube {0,1}ⁿ to the subset U_m. A functional lower-bound method yields NP ⊄ P/poly if and only if it applies to circuits that are only required to be correct on U_m. Valiant–Vazirani closes the gap in one direction only: it moves NP-hardness **down** to the promise set U_m, and gives no way to move a counting lower bound on the full cube **up** to NP.

**Remark 4.3 (why the formal method cannot see U_m; PROVED).** Every polynomial P with P ≡ [Hamiltonian] on U_m is a valid target, for example the arithmetisation of any Boolean circuit for Hamiltonicity. These polynomials have no common formal structure with HC_m beyond agreement on U_m. A method whose lower-bound functional depends on the polynomial in F[x] (for instance on its block-multilinear part) is therefore blind to U_m.

**Proposition 4.4 (support version over Q; PROVED, with an open question).** Call a circuit over Q a *support circuit* for HC_m if, for a ∈ {0,1}ⁿ, C(a) ≠ 0 exactly when HC_m(a) ≠ 0. A Boolean circuit of size S for Hamiltonicity gives a support circuit of size 7S, so a superpolynomial lower bound for support circuits over Q would imply NP ⊄ P/poly. For every weighting c : {m-cycles} → Q_{>0}, the polynomial P_c = Σ_σ c_σ ∏ x_{i,σ(i)} has the same support on the cube as HC_m (a sum of non-negative terms vanishes only when every term does). So support-circuit complexity is at most min_c L_Q(P_c), and a support lower bound would have to be a formal lower bound for every positive reweighting simultaneously. The Hexagon theorem covers only HC_m and families with its grid-completeness property, not arbitrary positive reweightings. OPEN: is min_c L_Q(P_c) superpolynomial (as a formal statement, independently of Boolean questions)?

## 5. The quasi-polynomial rate and transfers that cost quasi-polynomial size

**Proposition 5.1 (PROVED; kills one route).** Forbes–Kumar–Saptharishi (Lemma 3.2/3.3) show that over a field of characteristic 0, or of characteristic ≥ exp(ω(poly log n)), every ACC⁰ function agrees on the cube with a Σ∧ΣΠ^{[poly log n]} circuit of size exp(poly log n), via the Yao / Beigel–Tarui SYM∘AND form. So a functional lower bound **exceeding every exp((log n)^C)** for that model implies f ∉ ACC⁰. The Hexagon rate is 2^{Θ((log n)^{4/3})}, and the contracting-case rate 2^{O((log n)²/log log n)} is also quasi-polynomial. So even a functional analogue of (Hex) for Σ∧ΣΠ circuits at the same rate gives, through this lemma, only f ∉ {ACC⁰ functions whose Beigel–Tarui form has size 2^{o((log n)^{4/3})}}, which is not a standard class. Any route whose Boolean-to-arithmetic simulation has quasi-polynomial cost with exponent ≥ 4/3 is out of reach at the Hexagon rate. Routes whose simulation costs polynomially (general circuits, formulas, constant depth over a fixed prime field; companion package) need only a superpolynomial rate, so for those the rate is not the obstacle.

## 6. Weakest step

The weakest cited step is the parsimonious SAT → directed-Hamiltonicity reduction in Theorem 4.1, (i) ⇒ (ii): it is taken from the ASP-completeness literature without rechecking the gadgets. If it failed, the equivalence would still hold with HC_m replaced by any polynomial in VNP whose 0/1 evaluations are a parsimonious #P-complete count (for example the clause-sum polynomial of 3-SAT). The derandomisation item 2.1(e) relies on the cited hardness-to-randomness chain with standard parameters, which were not re-derived here.
