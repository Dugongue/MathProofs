# Exact targets for algorithmic TC⁰ lower bounds, and what they become in the Diophantine box picture

Informal mathematics. Every statement carries one of the labels KNOWN (with citation), PROVED (written proof here, not independently audited), CONDITIONAL, OPEN.

The programme under examination: encode a TC⁰ circuit parsimoniously as an integer polynomial system in a box, estimate the number of box points by a Hardy–Littlewood main term (singular series × singular integral), and control the error by a rank dichotomy, aiming for a deterministic CAPP algorithm in time 2ⁿ/n^{ω(1)} and hence a circuit lower bound. This document pins down (1) exactly which algorithm would suffice, (2) how far the best known TC⁰ algorithms are from it, (3) what the target becomes once translated into lattice-point counting, and (4) where the standard barriers sit.

---

## 0. Notation

- LT_d: depth-d circuits of linear threshold gates with arbitrary integer weights. \widehat{LT}_d: the same with polynomially bounded weights (equivalently, up to polynomial size, MAJORITY gates). TC⁰_d means LT_d of polynomial size; TC⁰ = ∪_d TC⁰_d. THR∘THR = LT_2, MAJ∘MAJ = \widehat{LT}_2. Size means number of wires.
- A(C) = #{x ∈ {0,1}ⁿ : C(x) = 1}, p(C) = 2^{−n}A(C).
- **CAPP with error δ**: output p(C) ± δ.
- **Gap-UNSAT with gap δ**: output YES if A(C) = 0, NO if A(C) ≥ δ2ⁿ.
- **Quantified derandomization with B(n) exceptions**: decide whether C accepts all but B(n) inputs or rejects all but B(n) inputs.
- **Non-trivial** (following Chen–Williams): for every constant c, the algorithm runs in time 2ⁿ/n^{ω(1)} on n-input circuits of size n^c.
- **Nondeterministic algorithm for a promise problem** (Murray–Williams; Chen–Williams Remark 7): every path outputs the correct answer or "don't know", and some path outputs the correct answer.

Randomised algorithms are useless here. CAPP with any constant error has a trivial randomised algorithm (sample O(1/δ²) inputs), so every theorem below needs a deterministic or a nondeterministic algorithm.

---

## 1. The engine: exact statements

### 1.1 The theorems (KNOWN)

**E1 (Chen–Williams, CCC 2019, Theorem 5).** There is an absolute constant δ > 0 such that, for every circuit class 𝒞 closed under negation of the output and under variable projections, if one of the following holds:
- there is a non-trivial Gap-UNSAT algorithm with gap δ for poly(n)-size AND₃∘𝒞 circuits, or
- there is a non-trivial CAPP algorithm with error δ for poly(n)-size OR₂∘𝒞, ⊕₂∘𝒞 or AND₂∘𝒞 circuits,

then NEXP ⊄ 𝒞. In the second case 𝒞 need not be closed under negation, and the algorithms may be nondeterministic in the sense of §0.

The constant δ comes out of a PCP of proximity and is not specified. In particular the frequently quoted "±1/10" is not the statement. The statement is "±δ for a fixed small absolute δ". An estimator with error 1/10 suffices only if 1/10 ≤ δ, and nothing guarantees that.

**E2 (Ben-Sasson–Viola, ICALP 2014, as restated by Chen–Williams).** A non-trivial Gap-UNSAT algorithm for OR_{poly(n)}∘AND₃∘𝒞, or a non-trivial SAT algorithm for AND₃∘𝒞, implies NEXP ⊄ 𝒞. E1 strictly strengthens this, because it removes the unbounded OR.

**E3 (Murray–Williams, STOC 2018, Theorems 1.1 and 1.2).** Call 𝒞 *typical* if it is evaluatable and closed under negation and under conjunctions of 𝒞-circuits on the same inputs. Let ε ∈ (0,1).
- If Gap-𝒞-UNSAT on n-input, 2^{εn}-size circuits is in nondeterministic O(2^{(1−ε)n}) time, then there is c ≥ 1 such that for all k, NTIME[n^{ck⁴/ε}] does not have n^k-size 𝒞-circuits.
- **(NQP)** If Gap-𝒞-UNSAT on n-input, 2^{n^ε}-size circuits is in nondeterministic O(2^{n−n^ε}) time, then for all k there is c ≥ 1 such that NTIME[2^{log^{ck⁴/ε} n}] does not have 2^{log^k n}-size 𝒞-circuits.

The gap in their Gap-UNSAT is 1/4 (NO means at least 2ⁿ/4 satisfying assignments). The NQP version needs a large saving 2^{n^ε}, not n^{ω(1)}, and it needs it on circuits of subexponential size 2^{n^ε}.

**E4 (Chen–Lyu–Williams, FOCS 2020, Theorems 1.1 and 1.2).** There are universal constants ε ∈ (0,1) and K ≥ 1 such that the following holds. Let 𝒞 be closed under projections and negations, and let s(n) be time-constructible with n ≤ s(n) ≤ 2^{εn}. If Gap-UNSAT (gap 1/3) on AND∘OR∘𝒞 circuits of size s(n)^K can be solved deterministically in 2ⁿ/n^{ω(1)} time, then E^NP contains functions without 𝒞-circuits of size s(n)/2 for every sufficiently large n (an almost-everywhere lower bound). If CAPP of 2^{n^ε}-size AND₄∘𝒞 circuits is in deterministic 2^{n−n^ε} time, then some L ∈ E^NP cannot be (1/2 + 2^{−n^δ})-approximated by 𝒞-circuits of size 2^{n^δ} for every large n.

**E5 (Chen–Williams 2019, Theorem 1, Corollary 2, Theorem 3).** Non-trivial SAT for poly-size THR∘MAJ exists iff it exists for poly-size THR∘THR. Non-trivial δ-CAPP for THR∘MAJ gives non-trivial (δ + 1/n)-CAPP for THR∘THR. Non-trivial 1/poly(n)-CAPP for MAJ∘MAJ gives the same for THR∘THR. More generally THR∘\widehat{LT}_{d−1} versus LT_d. **Consequence:** NEXP ⊄ THR∘THR follows from a non-trivial δ-CAPP (or SAT) for poly-size THR∘MAJ, or from a non-trivial 1/poly(n)-CAPP for poly-size MAJ∘MAJ.

**E6 (Tell 2018; Chen–Tell, STOC 2019, Theorem 4 and Corollary 5).** Fix any constant 1 < c < φ = (1+√5)/2, for example c = 1.61. Suppose that for every sufficiently large d there is a deterministic algorithm that solves quantified derandomization for depth-d TC⁰ circuits with n^{1+c^{−d}} wires and B(n) = 2^{n^{1−c^{−d}}} exceptional inputs, in time 2^{n^{o(1)}}. Then there is a deterministic standard derandomization of all of TC⁰ in time 2^{n^{o(1)}}, and hence NEXP ⊄ TC⁰. Tell's earlier bootstrapping needed n^{1+30/d} wires and B = 2^{n^{1−exp(−d)}}.

### 1.2 Closure properties of TC⁰ (PROVED, elementary)

- *Negation:* ¬[w·t ≥ θ] = [(−w)·t ≥ 1 − θ] for integer data. So LT_d is closed under output negation at the same depth and size.
- *Projections:* fixing an input to a constant moves a term into θ. Identifying or negating inputs merges or negates weights. Depth and size do not grow.
- *Conjunction:* AND₂∘LT_d ⊆ LT_{d+1}, and similarly OR₂ and ⊕₂ (⊕₂ is a threshold function of two LT_d outputs and one AND, so depth at most d + 2). In general depth goes up by 1 or 2. So "typical" in the Murray–Williams sense holds for TC⁰ = ∪_d TC⁰_d but not for TC⁰_d at fixed d.
- **Consequence.** To get a lower bound against TC⁰_d one needs the algorithm on depth d + 1 (E1 with AND₂ or OR₂), or on depth d + O(1) (E3, E4). For NEXP ⊄ TC⁰, an algorithm for every constant depth suffices.

### 1.3 Only the non-uniform question is open (PROVED, folklore)

DLOGTIME-uniform TC⁰ ⊆ L. By the time hierarchy theorem L ⊆ P ⊊ QP ⊆ NQP, and L ⊊ PSPACE ⊆ NEXP. So NQP ⊄ uniform-TC⁰ and NEXP ⊄ uniform-TC⁰ are already known. P-uniform TC⁰ ⊆ P ⊊ EXP ⊆ NEXP as well. The programme is about non-uniform TC⁰ only, and E1–E6 all give non-uniform lower bounds from uniform deterministic algorithms.

### 1.4 Exact target specification (quotable)

Each of the following would suffice. All are OPEN.

- **T-NEXP (fixed depth).** For a fixed d and every c: a deterministic algorithm, or a nondeterministic one in the sense of §0, that, given C = AND₂(C₁, C₂) (or OR₂, ⊕₂) with C₁, C₂ ∈ LT_d of size n^c on n inputs, outputs p(C) ± δ in time 2ⁿ/n^{ω(1)}. Here δ is the absolute constant of E1. Conclusion: NEXP ⊄ TC⁰_d. The class actually analysed is inside LT_{d+1} (LT_{d+2} for ⊕₂).
- **T-NEXP (depth 2).** Non-trivial δ-CAPP for poly-size THR∘MAJ, or non-trivial 1/poly(n)-CAPP for poly-size MAJ∘MAJ. Conclusion: NEXP ⊄ THR∘THR (E1 + E5).
- **T-NQP.** For every constant depth: Gap-UNSAT (gap 1/4) on n-input TC⁰ circuits of size 2^{n^ε}, nondeterministic time 2^{n−n^ε}. Conclusion: NQP ⊄ TC⁰ (E3).
- **T-AE.** Deterministic Gap-UNSAT for AND∘OR∘TC⁰_d of size s^K in 2ⁿ/n^{ω(1)} time. Conclusion: E^NP ⊄ i.o.-TC⁰_d at size s/2 (E4).
- **T-BOOT (weakest known sufficient task).** For some c < φ and every large d: deterministic quantified derandomization of depth-d TC⁰ with n^{1+c^{−d}} wires and B = 2^{n^{1−c^{−d}}}, in time 2^{n^{o(1)}}. Conclusion: NEXP ⊄ TC⁰ (E6).

Required speeds, side by side:
| target | saving over 2ⁿ | circuit size | promise | conclusion |
|---|---|---|---|---|
| T-NEXP | n^{ω(1)} | poly | additive δ | NEXP ⊄ TC⁰_d |
| T-NQP | 2^{n^ε} | 2^{n^ε} | gap 1/4, one-sided | NQP ⊄ TC⁰ |
| T-AE | n^{ω(1)} | s^K | gap 1/3 | E^NP ⊄ i.o.-TC⁰ |
| T-BOOT | 2^{n − n^{o(1)}} | n^{1+c^{−d}} wires | count ≤ B or ≥ 2ⁿ − B | NEXP ⊄ TC⁰ |

---

## 2. Best known TC⁰ circuit-analysis algorithms, and the gap (KNOWN)

| class | best known algorithm | needed (from §1.4) | gap |
|---|---|---|---|
| depth-d LT, n^{1+c^{−d}} wires | Quantified derandomization for c > 30, B = 2^{n^{1−δ}} with δ = (d/30)(30/c)^d, time n^{polyloglog n} (Tell 2018, Thm 5.1, as stated by Chen–Tell). Tell's abstract states n^{1+exp(−d)} wires and B = 2^{n^{1−1/5d}} | c < 1.61 with B = 2^{n^{1−c^{−d}}}, time 2^{n^{o(1)}} (T-BOOT) | the constant c, from 30 down to 1.61 |
| depth-d LT, n^{1+δ} wires, δ = 2^{−O(d)} | PRG with seed O(n^{1−δ}) and error 2^{−n^δ} (Hatami–Hoza–Tal–Tell 2021), hence deterministic CAPP in 2^{O(n^{1−δ})} | poly size (T-NEXP), or c < φ (T-BOOT) | the wire exponent. HHTT describe their PRG as matching the best known lower bounds |
| depth-d LT, slightly superlinear wires | SAT beating brute force (Chen–Santhanam–Srinivasan 2016); the matching lower bounds are n^{1+c^{−d}} wires with c = 1+√2 (Impagliazzo–Paturi–Saks 1997) | poly size | polynomial versus barely superlinear |
| depth 2, SYM/THR gates | #SAT in time 2^{n − Ω((n/(√m·polylog n))^a)} for m gates, non-trivial for m = O(n²/log^b n) (Tamaki 2016) | every poly size, THR∘MAJ, δ-CAPP (T-NEXP depth 2) | n^{2−o(1)} gates versus n^c for every c |
| ⊕₂∘(THR∘THR) | estimating the acceptance probability of an XOR of two n^{2.5−ε}-size THR∘THR circuits in time 2^{n−n^{Ω(ε)}} (Chen–Tal–Wang, ECCC TR26-039, 2026; error parameter not stated in the abstract) | every poly size (T-NEXP depth 2) | n^{2.5−ε} versus n^c for every c |
| AC⁰[m]∘LTF∘LTF | deterministic SAT in 2^{n−n^ε} with subquadratically many bottom LTFs and subexponentially many other gates (Alman–Chan–Williams 2016) | THR on top, poly-many LTFs | top gate and bottom count |
| ACC⁰∘THR | SAT / #SAT in 2^{n−n^ε} (Williams 2014). This gives NQP ⊄ ACC⁰∘THR (Murray–Williams 2018), and almost-everywhere strong average-case E^NP bounds against 2^{n^ε}-size ACC⁰∘THR (Chen–Lyu–Williams 2020) | (frontier already crossed) | — |
| THR∘THR lower bounds | E^NP lacks n^{2.5−ε}-size THR∘THR (Chen–Tal–Wang 2026, via the algorithm above). Previously n^{2−o(1)} (Tamaki; Alman–Chan–Williams; as cited by Chen–Williams) | NEXP ⊄ poly-size THR∘THR | OPEN |

Summary. The strongest class with threshold gates for which the algorithmic method has produced a lower bound is ACC⁰∘THR (one threshold layer). Every known algorithm for two or more threshold layers is stopped at near-linear wires (any depth) or at n^{2.5−ε} gates (depth 2). By E6 the whole gap for TC⁰ reduces to one constant in the exponent of the wire count, and by E5 the depth-2 gap reduces to CAPP for MAJ∘MAJ with poly(n) gates.

**Finite-field polynomial-system solvers (relevant to §3).** Lokshtanov–Paturi–Tamaki–Williams–Yu (SODA 2017, Theorem 1.2): deterministic counting of the solutions of m equations of degree ≤ k in N variables over F_q, q = p^e, in time q^{N(1 − 1/(300 k q^{6/7e}))} m^{O(k)}. Theorem 1.1 is a randomised decision algorithm, for example O*(2^{0.8765N}) for quadratics over F₂. Woods gave proofs of infeasibility of length O*(q^{N/2}) for quadratic systems (as cited there). All of these are exponential in the number N of variables of the system.

---

## 3. The target in the Diophantine box picture

### 3.1 The standard parsimonious encoding (PROVED)

Let C be a threshold circuit with n inputs and G gates. Gate g has inputs t_{g,1}, …, t_{g,m} (each an input x_i or an earlier gate output y_h), integer weights w_{g,i} and an integer threshold θ_g, and computes y_g = [S_g ≥ 0] with S_g = Σ_i w_{g,i} t_{g,i} − θ_g. Put W_g = Σ_i |w_{g,i}| + |θ_g| (so |S_g| ≤ W_g), L_g = ⌈log₂(W_g + 1)⌉, and U_g = Σ_{j<L_g} 2^j u_{g,j}.

Σ_C consists of the equations
 E_g : S_g + 1 + U_g − y_g − 2y_g U_g = 0 (one for each gate g),  E_out : y_out − 1 = 0,
in the N = n + G + Σ_g L_g variables (x, y, u). The box is 𝔅 = {0,1}^N.

**Proposition 3.1.** #(Σ_C(Z) ∩ 𝔅) = A(C). The bijection x ↦ (x, y(x), u(x)) is computable in polynomial time both ways. Σ_C has R = G + 1 equations of degree ≤ 2, coefficients of absolute value ≤ max(W_g, 2^{L_g+1}), and Σ_g (m_g + 2L_g) + O(G) monomials, so the system size is linear in the wire count up to the bit-length factors L_g. If Booleanness is enforced by equations instead (adding v² − v = 0 for each of the N variables), then Σ_C(C) = Σ_C(Z) is a finite set of exactly A(C) points.

*Proof.* Fix x ∈ {0,1}ⁿ and proceed in topological order. If y_g = 1, E_g reads S_g = U_g, which has a solution with U_g ∈ [0, 2^{L_g} − 1] iff S_g ≥ 0. If y_g = 0, E_g reads U_g = −S_g − 1, which has a solution in range iff S_g ≤ −1. The ranges suffice because |S_g| ≤ W_g ≤ 2^{L_g} − 1. Binary digits are unique. Hence each x has exactly one extension, y_g takes the correct value, and E_out keeps exactly the accepted x. With equations v² = v, every complex solution has 0/1 coordinates, so the same argument applies over C. ∎

For AND₂/OR₂/⊕₂ wrappers, encode the top gate the same way. N, R and the size grow by O(1) gates.

### 3.2 Precision dictionary (PROVED)

Let E be the output of an estimator on Σ_C.

(a) *Additive is the right currency.* CAPP_δ is exactly |E − A(C)| ≤ δ2ⁿ. This is an absolute error on a count that lies in [0, 2ⁿ] and does not depend on any box parameter.

(b) *Relative error is strictly too strong.* Suppose |E − A| ≤ ρA for all circuits of the class, for some ρ < 1. Then E = 0 iff A = 0, so the estimator decides SAT for the class exactly. Hence a "main term with relative error o(1)", valid uniformly, would be a SAT algorithm, which is strictly more than E1 asks. It does suffice for CAPP, because ρA ≤ ρ2ⁿ.

(c) *In box units.* The box has 2^N points with N ≥ n + G. The required accuracy as a fraction of the box is δ2^{n−N} ≤ δ2^{−G}. So relative to any "volume × density" heuristic, the precision needed is exponentially fine in the number of gates.

(d) *Gap-UNSAT is one-sided and certificate-shaped.* A nondeterministic Gap-UNSAT algorithm (gap δ′) with running time T exists iff (i) for every C with A(C) = 0 there is a certificate verifiable in time T, and (ii) no C with A(C) ≥ δ′2ⁿ has an accepted certificate. The NO side is free: guess x and check C(x) = 1. So T-NQP and the Gap-UNSAT half of E1 ask, in Diophantine language, for **short certificates that a box contains no point of Σ_C**, of size 2^{n−n^ε} (T-NQP) or 2ⁿ/n^{ω(1)} (E1). This is the proof-complexity form of the target.

(e) *Quantified form.* In T-BOOT the promise is that #(Σ_C ∩ 𝔅) is either ≤ 2^{n^{1−c^{−d}}} or ≥ 2ⁿ − 2^{n^{1−c^{−d}}}. Only the majority value has to be found. This is the weakest form any estimator could be asked to meet.

### 3.3 Top-degree blindness (PROVED)

**Theorem 3.3.** In Σ_C (with or without the Booleanness equations):

1. The forms of top degree are {−2 y_g U_g}_g, together with y_out and, if present, {v²}. They depend only on G and (L_g)_g, not on the wiring, the weights or the thresholds. Every invariant of the top-degree forms is therefore a function of (G, (L_g)) alone. This includes Birch's singular variety V*, the Schmidt h-invariant (strength) of the top-degree system, and Birch's singular integral 𝔍 (built from the leading forms and the box).
2. The top-degree quadratic system has strength exactly 1 for every circuit. The combination Σ c_g y_g U_g is a quadratic form of rank 2·#{g : c_g ≠ 0} in disjoint variables, so the minimum over nonzero c is attained by a single gate, giving rank 2 and strength 1.
3. *Homogenised system.* Let E_g^h be the homogenisation with a new variable z₀. For two circuits C, C′ with the same G and (L_g), E′_g^h − E_g^h = z₀·ℓ_g for a linear form ℓ_g. Hence for every coefficient vector c, Σ c_g E′_g^h and Σ c_g E_g^h differ by z₀·(Σ c_g ℓ_g), which has strength ≤ 1. So the strength of the homogenised system of C′ lies within ±1 of that of C. This holds whatever the changes of weights, thresholds and wiring, at any number of gates. Also every single E_g^h = z₀·(…) − 2y_gU_g has strength ≤ 2, so the homogenised strength is ≤ 2 for every circuit.

*Proof.* Every term of E_g other than −2y_gU_g has degree ≤ 1, and the weights, thresholds and wiring enter only through S_g, which is affine. This gives 1. Item 2 was shown inline. For 3: homogenisation multiplies each degree-1 term by z₀ and each degree-0 term by z₀². So any change in S_g changes E_g^h by z₀·(linear form). Strength is subadditive and z₀·ℓ has strength ≤ 1. ∎

**Corollary 3.3′ (threshold-shift pairs).** Let C be any threshold circuit, and let C⁺ and C⁻ be obtained by replacing the output gate's threshold by −σ and by σ + 1 respectively, where σ = Σ_i |w_{out,i}|, and using for both the same slack length L_out = ⌈log₂(2σ + 2)⌉. Then A(C⁺) = 2ⁿ and A(C⁻) = 0, while Σ_{C⁺} and Σ_{C⁻} have identical top-degree forms and homogenised strengths within ±1. Any dichotomy by rank, strength or singular locus of the leading forms therefore puts a circuit accepting everything and a circuit accepting nothing in the same branch. Whatever estimator is used in that branch must distinguish them from the lower-degree data alone.

### 3.4 The Birch-normalised main term on a threshold-shift pair (PROVED)

Take the one-gate circuit C_θ(x) = [Σ_i x_i ≥ θ]. In Σ_{C_θ}, E_out forces y = 1 and E_g becomes Σ x_i − θ − U = 0. For every prime p and every k, the solutions mod p^k are: x and u_{1}, …, u_{L−1} free, u₀ determined (coefficient −1), y = 1. So #{mod p^k solutions} = p^{k(N−R)} and σ_p = 1 for all p, including p = 2. Hence 𝔖 = 1 for every θ. The leading forms are −2yU and y, independent of θ, so 𝔍 is independent of θ as well.

**Proposition 3.4.** For θ = 0 (A = 2ⁿ) and θ = n + 1 (A = 0), with the same L, the Birch-normalised main term 𝔖·𝔍·P^{N−D} is literally the same. In particular no estimator of the form "singular series × leading-form singular integral" solves CAPP with any error < 1/2, even for depth-1 circuits.

The only θ-sensitive term of Hardy–Littlewood type is the **finite-scale real density** σ_∞(F, 𝔅) = lim_{ε→0} (2ε)^{−1} vol{ξ ∈ [0,1]^N : |F(ξ)| < ε}, which uses the full polynomial and not only its leading form. For θ = n + 1 it vanishes, because Σ ξ_i ≤ n < θ + U. Birch-type asymptotics discard exactly this term as P → ∞. So in the box-enforced encoding the circuit-dependent information sits in finite-scale and lower-order data, the regime the circle method treats as negligible. (The behaviour of σ_p for general circuits in this encoding is not settled here. For the equation-enforced encoding, see §3.5(ii).)

### 3.5 No asymptotic regime for parsimonious encodings (PROVED, given Birch's theorem)

Let F = (F₁, …, F_R) ∈ Z[z₁, …, z_N] with all degrees equal to d ≥ 2 and D = Rd. Let N_F(P) be the number of z ∈ Z^N ∩ P𝔅 with F(z) = 0. **Birch (1962):** if N − dim V*_sing > R(R+1)(d−1)2^{d−1}, then N_F(P) = 𝔖𝔍P^{N−D} + O(P^{N−D−η}) for some η > 0.

**Proposition 3.5.**
(i) Birch's hypothesis implies N > D.
(ii) If F contains the Booleanness equations v² − v for all N variables, then R ≥ N and N > D fails, so F is never in Birch's range. The same holds for any version requiring N > D.
(iii) If F is in Birch's range and N_F(P) is bounded in P, then 𝔖𝔍 = 0. The main term is then identically zero, whatever the value of the bounded count.
(iv) With Booleanness enforced by the box {0,1}^N, the parsimonious identity holds only at the single scale P = 1, and dilating the box destroys it. An O-term with an unspecified F-dependent constant says nothing at a fixed scale. What would be needed is an explicit inequality |N_F(𝔅) − M(F, 𝔅)| ≤ δ2ⁿ at that one scale, uniformly over the family {Σ_C}.

*Proof.* (i) R(R+1)(d−1)2^{d−1} ≥ 2R(d−1)2^{d−1} ≥ Rd for d ≥ 2, and N > N − dim V*_sing. (ii) Immediate from (i). (iii) The asymptotic with N − D > 0 forces 𝔖𝔍 = lim N_F(P)/P^{N−D} = 0. (iv) Definitions. ∎

Weakest point: the brief's systems have mixed degrees and inhomogeneous equations. (i)–(iii) extend verbatim to any theorem of the shape "N_F(P) = 𝔖𝔍P^{N−D} + o(P^{N−D}) under a hypothesis implying N > D", which covers Schmidt, Browning–Heath-Brown and Cook–Magyar as far as checked here. This was not rechecked theorem by theorem.

### 3.6 Finite-field point counting is measured in N, not n (PROVED, arithmetic from §2)

For Σ_C with Booleanness equations, the F_p-point count equals A(C) once p exceeds twice the largest absolute value any E_g takes on 0/1 points (this is O(max_g 2^{L_g})). Over smaller p, in particular p = 2, integer comparisons are lost. The best known deterministic counting algorithm (LPTWY Theorem 1.2) then costs at least p^{N(1 − 1/(300·2·p^{6/7}))} ≥ 3^{0.998N} > 2^{1.58N} ≥ 2^{1.58n}, which is worse than enumerating the inputs. Woods-type infeasibility certificates of size p^{N/2} ≥ 3^{N/2} beat 2ⁿ only if N < 2n/log₂3 ≈ 1.26n, that is, if G + Σ L_g < 0.26n (circuits with fewer gates than inputs). **Any finite-field method has to exploit the fact that all but n of the N coordinates are functionally determined**, and no known solver does.

### 3.7 What an estimator in this picture must be (summary)

- It is evaluated at one fixed scale, with an additive error δ2ⁿ on a count ≤ 2ⁿ inside a box of 2^N ≥ 2^{n+G} points (§3.2). Asymptotic O-terms are irrelevant unless all constants are explicit (§3.5(iv)).
- Its circuit-dependent input cannot come from the leading forms (Theorem 3.3), and not from the Birch-normalised 𝔖𝔍 either (Proposition 3.4). With equation-enforced Booleanness there is no asymptotic regime at all (§3.5(ii)). It has to come from lower-order or finite-scale data. In the standard encoding that means the real density of the full system in the unit box and the full local densities, the very quantities that circle-method error analysis treats as negligible.
- Since a correct estimator is a CAPP algorithm by definition, "main term only" is not a cheaper quantity: if the main term is accurate to δ2ⁿ, then computing it is CAPP.

---

## 4. Barriers

### 4.1 Relativisation (KNOWN + PROVED)

**KNOWN.** There are oracles A with NEXP^A ⊆ ACC^A, and even NEXP^Ã ⊆ ACC^A in the algebrisation sense. Williams (J. ACM 2014, §1) records this from S. Aaronson. Since ACC^A ⊆ TC⁰^A (same oracle-gate model; MOD_m gates are in TC⁰), any proof of NEXP ⊄ TC⁰ is non-relativising and non-algebrising. There is also an oracle relative to which NEXP ⊆ i.o.-NP (cited by Chen–Lyu–Williams).

**Proposition 4.1 (PROVED, standard).** There is an oracle A such that no deterministic algorithm with A-queries solves CAPP_δ (δ < 1/2) in time 2ⁿ/n^{ω(1)} for the depth-1 TC⁰^A circuits "a single A-gate on n inputs".
*Proof.* Diagonalise over algorithms. Given an algorithm and a fresh length n, answer its queries with 0. After q < (1 − 2δ)2ⁿ queries, both A_n ≡ 0 and A_n = 1 off the queried points are consistent with what it saw, and their densities differ by > 2δ, so its output is wrong for one of them. Fix that choice and move to a larger length. ∎

**Why the algorithmic method escapes.** The hypothesis in E1–E6 is white-box: the algorithm reads the gates. Relative to oracle gates the hypothesis is false (Prop. 4.1), so the implication "algorithm ⇒ lower bound" is never used in a relativised world where its conclusion fails. The Diophantine estimator is white-box too, since it reads the coefficients of Σ_C, and an oracle gate has no polynomial encoding. So it does not reintroduce the relativisation barrier.

### 4.2 Algebrisation (KNOWN + OPEN)

**KNOWN.** Aaronson–Wigderson (2009): proving NEXP ⊄ P/poly requires non-algebrising techniques. By the oracle in 4.1, the same holds for NEXP ⊄ TC⁰.

**Remark (not a theorem).** Circle-method major-arc data are values of complete exponential sums Σ_{z mod q} e(aF(z)/q), that is, evaluations of the polynomial over Z/q. Algebrisation oracles provide exactly such low-degree extensions. For example, the multilinear extension of a Boolean oracle function evaluated at (1/2, …, 1/2) over F_p (p odd) gives its count mod p, so CAPP for a *single* oracle gate becomes easy with algebraic access over several primes. An estimator that used only "local densities of the encoding", which are computable from such evaluations, would look algebrising in spirit. The step that must be non-algebrising is the use of the actual gate structure, for example of products of several gates. Whether the white-box CAPP hypothesis for AND₂∘(oracle gates) fails relative to algebraic oracles was not settled here. It is plausible via the communication-complexity transfer of Aaronson–Wigderson applied to gap-disjointness. OPEN as stated.

### 4.3 Natural proofs (KNOWN + CONDITIONAL)

**KNOWN.** Razborov–Rudich: a property of truth tables that is constructive (decidable in poly(2ⁿ) time), large (holds for a 2^{−O(n)} fraction of functions) and useful against 𝒞 yields a distinguisher against pseudorandom functions in 𝒞. TC⁰ contains PRFs under DDH or factoring hardness (Naor–Reingold; Krause–Lucks). Williams (STOC 2013 / SICOMP 2016) shows that for typical 𝒞, NEXP ⊄ 𝒞 iff there is a polynomial-time algorithm distinguishing some function from all 𝒞-computable ones, i.e. a constructive useful property **with no largeness requirement**. Williams' ACC paper explains the escape: the lower bound comes by contradiction with the nondeterministic time hierarchy, through the completeness of Succinct-3SAT, and no large property is produced.

**Does the circle-method estimator reintroduce the barrier?** A CAPP algorithm is a statement about circuits, and the main term is computed from the syntax of Σ_C (coefficients and local data). Neither is a property of truth tables, so nothing large is produced and the barrier does not apply.

**Proposition 4.3 (CONDITIONAL on the Razborov–Rudich hypothesis for TC⁰: a TC⁰-computable PRF family that no 2^{O(n)}-time test on truth tables of length 2ⁿ distinguishes from random with advantage 2^{−O(n)}; for example Naor–Reingold under exponential hardness of DDH or factoring, suitably padded).** Let Φ be any statistic of truth tables computable in poly(2ⁿ) time. If |Φ(f) − 1/2| ≤ 1/10 for every TC⁰-computable f, then |Φ(f) − 1/2| ≤ 1/10 + o(1) for all but a fraction of random f that is smaller than every 2^{−O(n)}.
*Proof.* Otherwise the test "|Φ(f) − 1/2| > 1/10 + o(1)" is constructive, large and useful, and breaks the PRF by Razborov–Rudich. ∎

**Consequence for the programme.** A correctness proof of the shape "every TC⁰ function is main-term-accurate, in a sense that a random function is not" is impossible under the assumption. Correctness has to be a statement about circuits, for example "for every circuit C, |A(C) − M(Σ_C)| ≤ δ2ⁿ", with M computed from the syntax. A rank dichotomy on encodings is syntactic and is safe. Existence is not in tension with cryptography either. Impagliazzo–Wigderson (1997): if E requires 2^{Ω(n)}-size circuits, then CAPP for all poly-size circuits is in P. So no standard cryptographic assumption rules out the estimator; only the proof techniques are constrained.

### 4.4 Locality (KNOWN)

Chen–Hirahara–Oliveira–Pich–Rajgopal–Santhanam (ITCS 2020) show that magnification statements of the Chen–Tell type typically hold relative to oracle circuits with small fan-in oracle gates. Known random-restriction lower-bound techniques extend to such circuits, so they cannot reach the magnified bounds. T-BOOT is a magnification-type target, so a proof of it must be non-local. A white-box algebraic estimator is not obviously local, but this was not checked.

---

## 5. Status of every statement

| # | statement | status |
|---|---|---|
| E1–E6 | engine theorems as stated | KNOWN (cited) |
| 1.2 | closure of TC⁰ under negation and projection; conjunction costs 1–2 layers | PROVED |
| 1.3 | NEXP, NQP ⊄ uniform TC⁰ already | PROVED (folklore) |
| 1.4 | exact target specification T-NEXP, T-NQP, T-AE, T-BOOT | KNOWN consequences, targets OPEN |
| §2 | gap table | KNOWN |
| 3.1 | parsimonious encoding Σ_C with stated parameters | PROVED |
| 3.2 | additive currency; relative error ⇒ SAT; Gap-UNSAT = emptiness certificates | PROVED |
| 3.3 | top-degree forms depend only on (G, L); top strength 1; homogenised strength ≤ 2 and ±1-Lipschitz under all circuit changes | PROVED |
| 3.3′ | threshold-shift pairs A = 2ⁿ vs A = 0 with identical leading data | PROVED |
| 3.4 | Birch-normalised 𝔖𝔍 identical on a depth-1 pair with A = 2ⁿ vs 0 | PROVED |
| 3.5 | Birch range ⇒ N > D; Booleanness by equations never in range; bounded count ⇒ 𝔖𝔍 = 0 | PROVED (given Birch) |
| 3.6 | known F_p counting/certificates cost more than 2ⁿ on Σ_C | PROVED (from LPTWY bounds) |
| 4.1 | white-box CAPP hypothesis fails relative to an oracle | PROVED (standard) |
| 4.2 | does the white-box CAPP hypothesis fail relative to algebraic oracles for AND₂ of oracle gates? | OPEN |
| 4.3 | truth-table statistics cannot separate TC⁰ from random | CONDITIONAL (TC⁰ PRF) |

**Weakest steps.**
1. The constants and parameters in E1–E6 are transcribed from the papers' introductions and abstracts, not re-derived. In particular, the constant δ of E1 is unspecified in the source, and Tell's algorithm parameters differ between Tell's abstract and Chen–Tell's restatement (both are given).
2. §3.5 is proved for Birch's equal-degree theorem. The extension to inhomogeneous or mixed-degree versions is asserted from the shape of those theorems, not rechecked.
3. Proposition 3.4 is computed for depth-1 circuits only. The value of 𝔖 for general circuits in the box-enforced encoding is not determined.

## References

- L. Chen, R. Williams, Stronger connections between circuit analysis and circuit lower bounds, via PCPs of proximity, CCC 2019.
- E. Ben-Sasson, E. Viola, Short PCPs with projection queries, ICALP 2014.
- C. Murray, R. Williams, Circuit lower bounds for nondeterministic quasi-polytime: an easy witness lemma for NP and NQP, STOC 2018.
- L. Chen, X. Lyu, R. Williams, Almost-everywhere circuit lower bounds from non-trivial derandomization, FOCS 2020.
- R. Tell, Quantified derandomization of linear threshold circuits, STOC 2018.
- L. Chen, R. Tell, Bootstrapping results for threshold circuits "just beyond" known lower bounds, STOC 2019.
- P. Hatami, W. Hoza, A. Tal, R. Tell, Fooling constant-depth threshold circuits, FOCS 2021.
- R. Chen, R. Santhanam, S. Srinivasan, Average-case lower bounds and satisfiability algorithms for small threshold circuits, CCC 2016 / ToC 2018.
- R. Impagliazzo, R. Paturi, M. Saks, Size–depth tradeoffs for threshold circuits, SICOMP 1997.
- D. Kane, R. Williams, Super-linear gate and super-quadratic wire lower bounds for depth-two and depth-three threshold circuits, STOC 2016.
- L. Chen, A. Tal, Y. Wang, Super-quadratic lower bounds for depth-2 linear threshold circuits, ECCC TR26-039, 2026.
- S. Tamaki, A satisfiability algorithm for depth two circuits with a sub-quadratic number of symmetric and threshold gates, ECCC TR16-100.
- J. Alman, T. M. Chan, R. Williams, Polynomial representations of threshold functions and algorithmic applications, FOCS 2016.
- R. Williams, Non-uniform ACC circuit lower bounds, J. ACM 2014; New algorithms and lower bounds for circuits with linear threshold gates, STOC 2014; Natural proofs versus derandomization, STOC 2013 / SICOMP 2016.
- D. Lokshtanov, R. Paturi, S. Tamaki, R. Williams, H. Yu, Beating brute force for systems of polynomial equations over finite fields, SODA 2017.
- B. J. Birch, Forms in many variables, Proc. Roy. Soc. A 1962.
- S. Aaronson, A. Wigderson, Algebrization: a new barrier in complexity theory, ACM TOCT 2009.
- A. Razborov, S. Rudich, Natural proofs, JCSS 1997. M. Naor, O. Reingold, Number-theoretic constructions of efficient pseudo-random functions, J. ACM 2004.
- R. Impagliazzo, A. Wigderson, P = BPP if E requires exponential circuits, STOC 1997.
- L. Chen, S. Hirahara, I. C. Oliveira, J. Pich, N. Rajgopal, R. Santhanam, Beyond natural proofs: hardness magnification and locality, ITCS 2020.
