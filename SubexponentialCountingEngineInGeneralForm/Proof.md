# The subexponential counting engine of "The Exponential Time Hypothesis is False", in general form

Source paper: OpenAI, *The Exponential Time Hypothesis is False* (17 Oct 2026, revised 25 Oct 2026), cited below as [ETH]. Section, lemma and equation numbers refer to that paper. The paper's results are used as hypotheses and named each time. Informal mathematics throughout; nothing here has been machine-checked.

Notation. λ = ⌈log₂ n⌉, ν = ⌈log₂ λ⌉. "Poly" means polynomial in the input description. All counts are exact.

---

## 0. Summary of statements

| # | Statement | Status |
|---|---|---|
| 1 | General sum-product engine (Prop. 3.4 + Lemma 4.7): parameter dependence on n, scope w, incidence b, product degree d | KNOWN ([ETH] Prop. 3.4, Lemmas 4.7–4.8); explicit d-dependence written out here |
| 2 | Tensor engine (Thm. D.1) and its #CSP form: any constraints, total length L, time 2^{O(L/√log L)} | KNOWN in substance ([ETH] Thm. D.1 and §D.2; k-CNF form in the counting theorem cited by Wu–Wang) |
| 3 | Counting systems of F₂ equations with m ≤ Bn equations, degree ≤ k, scope ≤ w: effective size s = O(kn·log(Bw+2)) | PROVED from [ETH] Lemmas 6.1, 6.2, D.2 and Thm. D.1 (bookkeeping only); this parametrised form not found in the literature |
| 4 | Where k, m and √log n enter | exposition, with exact references |
| 5 | Method limit for §§2–5: every instantiation of the routine as specified costs ≥ 2^{Ω(min(n, d(log log n)^{3/2}/√log n))}; the paper attains d(log log n)²/√log n | PROVED for the routine as specified (assumption A stated) |
| 6 | Method limit for App. D: on networks with a constant fraction of crossing edges, the root call of the contraction recursion enumerates ≥ 2^{Ω(s/√log s)} mode tuples, so Thm. D.1 is tight for its own algorithm | PROVED for the algorithm as specified (assumption B stated) |
| 7 | Comparison with Lokshtanov–Paturi–Tamaki–Williams–Yu, Björklund–Kaski–Williams, Dinur | exposition; regimes stated exactly |
| 8 | Interface rule: the engine beats 2ⁿ only if the effective size is ≤ c₀·n√log n | consequence of 1–3, 6 |

Weakest step: Statements 5 and 6 are limits on the paper's algorithms as written (they use the paper's own accounting of measurement rows and of Hermite precision). They are not lower bounds for the counting problems.

---

## 1. The general sum-product engine (§§3–4)

**Setting ([ETH] §3.1).** There are n Boolean variables and a family F of factors. Factor f reads a scope I_f ⊆ [n] and is a polynomial Φ_f with coefficients in a commutative Q-algebra A. The target is

  Z = Σ_{x∈{0,1}ⁿ} Π_f Φ_f(x_{I_f}).

Give every incidence (f, v) its own indeterminate Y_{f,v}, and let d be the total degree of Π_f Φ_f((Y_{f,v})) (equation (3.2)). Put w = max|I_f|, let b be the largest number of scopes containing one variable, and let M = Σ|I_f|, with n ≤ M ≤ bn after adding constant-one factors.

**Theorem 1 (KNOWN: [ETH] Prop. 3.4 + Lemma 4.7).** Fix integers r ≥ 2 and 1 ≤ R < Q, a real 0 < τ ≤ 1/2, and put D = r^{2Q}. Suppose that 2(b+w)D² ≤ M, that 2Qr² ≤ n, and that some interval I of R consecutive integers in {0,…,Q} has Pr[Bin(Q,(r−1)/(2r)) ∉ I] ≤ τ/(rb). Then Z is computed by examining at most

  2Qr · C_q · (2D+1)^{2τn} · 2^{2n/r},  q = ⌊dR/Q⌋,  C_q = Σ_{s≤min(q,n)} 2^s·binom(n,s),

Boolean vectors, with polynomially many A-operations per vector and polynomial space. Here log C_q ≤ q·log(Q/R) + 2nR/Q, from (3.15) with η = R/Q.

**Corollary 1 (paper's parameters, Lemma 4.8).** If b, w ≤ λ^β, then

  time = poly · 2^{O_β((n + d)·ν²/√λ)} = poly · 2^{O_β((n+d)(log log n)²/√log n)}.

The n-part comes from 2n/r and from τ·log(2D+1) = O(1/r) with r = ⌊√λ/ν²⌋. The d-part comes from the Taylor term: d·(R/Q)·log(2Q/R) with R/Q = O_β(ν/√λ). The paper only states the case d = O(n). The formula above is that case with d kept, which (3.16) and the text after it allow ("one keeps the actual value q = ⌊dR/Q⌋").

**Unbounded incidence ([ETH] §5.5).** Branch on the variables lying in more than ⌈M/n⌉·⌈√λ⌉ scopes. There are at most n/√λ of them, so this costs a factor 2^{n/√λ}. It works whenever M ≤ n·λ^{O(1)}.

**What the engine needs.**
- The factors may be arbitrary polynomials over any commutative Q-algebra.
- The **product degree d** must be O(n) for the √log n saving, and o(n√log n/(log log n)²) for any subexponential bound.
- Scopes and incidences must be at most polylogarithmic after branching.
- Each factor must be evaluable in polynomial time over A[z]/(z^J).

---

## 2. The tensor engine (App. D): degree disappears

**Theorem 2 (KNOWN: [ETH] Thm. D.1).** Take a bipartite Boolean tensor network with at most Cs edges (wires), poly(s) vertices and maximum degree at most ⌈s^{9/10}⌉. Its entries lie in (Z/2^{P₀}Z)[V]/(V^ℓ) with P₀, ℓ ≤ Cs, and each entry can be computed in time (s+𝓛)^b·2^{A·s^{9/10}}. Then the contraction Σ_{wire bits} Π_v T_v is computed deterministically in (s+𝓛)^{O(1)}·2^{O(s/√log s)} time and polynomial space.

**Corollary 2 (#CSP by total length; KNOWN in substance).** Let C₁,…,C_m be arbitrary Boolean constraints on n variables. Each is given by a predicate evaluable in polynomial time, with arity a_i. Put L = n + Σ a_i. Then

  #{x : all C_i(x) = 1}

is computable in poly·2^{O(L/√log L)}. More generally, Σ_x V^{#{i : C_i(x) = 0}} mod V^ℓ is computable for ℓ ≤ CL. This gives the full distribution of the number of violated constraints. So any single symmetric gate, or a threshold gate whose top weights sum to O(L), placed on top of local constraints, costs nothing extra.

*Proof.* Use the clause network of [ETH] §D.2 verbatim. Constraint C_i becomes a vertex with one port per variable in its scope, carrying its 0/1 table, or the table with 1 replaced by V^{[C_i fails]} for the weighted version. A variable with t ports becomes an equality tree with t−2 trivalent equality vertices. Subdividing every edge by a binary equality tensor makes the network bipartite. There are O(L) edges and poly(L) vertices, and the maximum degree is max(3, max a_i).

Constraints of arity above L^{9/10} number at most L^{1/10}. Write each one as 1 − (1 − C_i) and expand. This gives 2^{L^{1/10}} networks, each with signed weights and a set of forced assignments. Apply Theorem 2 to each, with P₀ = n+1. The residue modulo 2^{n+1} determines the count, since the count is at most 2ⁿ. ∎

Polynomial degree plays no role here. An F₂ equation with any number of monomials is a single tensor of arity |scope|. The only resource is the **total incidence L**.

**Prior art.** For k-CNF this is the "clause term" 2^{C·kM/√log M} of the deterministic counting theorem quoted as Theorem 3 in Wu–Wang (arXiv 2611.02560), and it is the [ETH] §D.2 fixed-density proof. Wu–Wang (their Theorem 4) also use an extension-ring form of Thm. D.1. The statement for arbitrary constraints is an immediate rewording, so it is not claimed as new.

---

## 3. Systems of F₂ equations: m, k, w kept as parameters

**Theorem 3 (PROVED from [ETH]).** Let P₁,…,P_m be polynomials over F₂ in n variables, with m ≤ Bn. Each P_i has degree ≤ k and scope (the union of its monomials' variables) of size ≤ w. Assume B, w ≤ 2^{o(√log n)} and k = O(1), or more generally k·log(Bw+2) ≤ c√log n. Then the number N of common zeros in {0,1}ⁿ is computable deterministically in

  poly · 2^{n/√λ} · exp(O(B³ λ^{O(1)})) · 2^{O(s/√log s)},  s = O(k·n·log(Bw + 2) + n).

*Proof.*
1. **Parity compression ([ETH] §6, applied to a general violation vector).** Lemmas 6.1 and 6.2 use only the Boolean violation vector v(x) ∈ {0,1}^m and the fact that x is "good" iff v(x) = 0. Take v_i(x) = P_i(x) ∈ F₂ in place of clause-violation bits.
   - Lemma 6.1 gives a matrix A^{(0)} with ≤ 3n rows of weight ≤ D₀ = O(B²μ³), μ = ⌊log₂ m⌋+1. Every nonzero v ∈ ker A^{(0)} has |supp v| ≥ m/P, with P = O(B²μ²). Its construction takes exp(poly(B, log m)) time: the search over local codes is over 2^{c_G d_G} matrices with c_G d_G = O(d_G²/B) = O(B³μ⁶).
   - Lemma 6.2 appends 3n rows of list length P, chosen greedily. Each greedy step uses (2m)^P common-zero counts, and afterwards the only common zeros are the good x.
   - Each row h defines the equation Σ_{i: h_i = 1} P_i(x) = 0 over F₂. Its degree is ≤ k and its scope is ≤ max(D₀,P)·w.
   - The proofs of 6.1 and 6.2 go through word for word: rejection of a fixed bad x by a random row needs only v(x) ≠ 0 with large support.
2. **Counting each candidate system (Lemma D.2, parameters kept).** Every queried system has a ≤ 6n equations of degree ≤ k with scopes ≤ w' := max(D₀,P)·w. Branch on the variables lying in more than ⌈N₀/n⌉⌈√λ⌉ scopes; this costs a factor ≤ 2^{n/√λ}. The proof of Lemma D.2 forms the truncated Beigel–Tarui product (Lemma 5.1, Lemma 5.2) with precision ℓ = n+1. Every retained incidence monomial then has degree ≤ K = k(a + 2n) ≤ 8kn (equation (D.1)). The monomial-indexing network has M ≤ J² + K·log₂(e(N+K)/K) wires (equation (D.3)), where J = ⌈n^{1/4}⌉ and N ≤ a·w' ≤ 6n·w'. Hence M = O(kn·log(w'/k + 2)) = O(kn·log(Bw+2) + kn·log log n).
3. The degree constraint of Thm. D.1 needs n^{3/4}·λ^{O(1)}·(N/n) ≤ s^{9/10}, and the entry-evaluation constraint needs 2^{w'} ≤ 2^{s^{9/10}}. Both hold under the stated size assumptions. Thm. D.1 then gives 2^{O(s/√log s)} per count.
4. The total number of counts is 3n(2m)^P + 1 = exp(O(B²λ³)) per run. ∎

Consequences:
- The bound is **subexponential iff k·log(Bw) = o(√log n)**.
- It beats 2ⁿ by a factor 2^{Ω(n)} iff k·log(Bw) ≤ c√log n.
- The general-density bound of Thm. 1.1, n·log log n/√log n, is the case B, w = λ^{O(1)}: the log log n is exactly log(w'/k).

---

## 4. Where k, m and √log n enter

**(a) Clause width k.** k enters in four places, and Thm. D.1 itself contains no k.
1. Sparsification (Lemma 6.3, App. A): leaf occurrence bound B = O_k((σ⁻¹ log(2/σ))^{k−1}). This is the only exponential dependence on k.
2. The degree of a clause-violation polynomial is ≤ k. It enters the product degree linearly, through d = k(m_test + 2(ℓ−1)) in (5.5) and K in (D.1).
3. A clause has ≤ 2^k monomials, so a test's scope is ≤ 2^k·max(D₀,P) (Lemma 6.2).
4. In the fixed-density route (§D.2), a clause tensor of arity k gives O(n + km) wires.

So for m = O(n) the dependence on k is only through the wire count. Corollary 2 gives poly·2^{O(L/√log L)} for CNFs of any width with total length L.

**(b) Clause count m.**
- At fixed density m ≤ Dn: through s = O(n + km), linearly.
- At arbitrary density, the route is: sparsify to density λ^{O(1)} (2^{n/√λ} leaves), then parity-compress to ≤ 6n tests (§6), then index monomials (Lemma D.2). After this, m survives only as log(w'/k) = O(log log n) in the wire count.
- The loss over the fixed-density bound is therefore exactly the factor log log n in Theorem 1.1. It comes from the monomial-indexing cost K·log(N/K) in (D.3).

**(c) The √log n saving.**
- *§§2–5.* Replacement forms are built from M₀ = V₀·f(W₀) on the label array [r]^{2Q}, with f of degree R−1 interpolating (−1)^j on a window of the binomial Bin(Q, p). Capturing all but a small fraction of the mass needs R ≳ √(Q·log(1/ε)), by the standard deviation and tail of the binomial. The array has D = r^{2Q} ≤ n^{O(1)} coordinates, so Q = O(log n). The Taylor term needs q = dR/Q = d·O(√(log log n / log n)) coefficients. The saving ratio is Q/R ≲ √Q ≲ √log n.
- *App. D.* At valuation level i, the number of retained mode monomials is exp(O(√(M p_t/D))) = exp(O(M/√u)) (equation (D.15)). This is a partition-type count. The number u of retained 2-adic levels is at most a ≤ log₂ L, and packets have L ≤ s^{1/1000} slots, so u ≤ log s.

In both frameworks the saving equals the square root of the logarithm of a polynomially bounded interpolation grid. Statements 5 and 6 below show that each framework, as specified, cannot do better.

---

## 5. Method limit for the interpolation routine of §§2–5

**Lemma 5.1.** Let f ∈ Q[z] have degree ≤ R−1 and let S_f = {j ∈ {0,…,Q} : f(j) = (−1)^j}. If f is not constant, then |S_f| ≤ 2R−2. If f is constant, S_f is contained in the even integers or in the odd integers.

*Proof.* f − 1 vanishes on the even points of S_f. If there are at least R of them, then f ≡ 1. Likewise f + 1 vanishes on the odd points of S_f, and at least R of them force f ≡ −1. ∎

**Assumption A (the routine as specified).** Replacement forms are built as in §4: labels in [r]^{2Q}, D = r^{2Q}, M₀ = V₀·f(W₀) for some polynomial f of degree ≤ R−1, measurement matrix C^B satisfying M₀ξ = ξ on ker C^B, and h copies of the label array. The counting is Prop. 3.4, whose Lemma 3.2 enumerates every tuple in {−D,…,D}^c with c = Σ_g c_{t,g} = r·h·rows(C^B).

**Theorem 5 (PROVED for the routine as specified).** Under Assumption A, suppose the total cost is at most 2ⁿ and the product degree is d ≥ n. Then the cost is at least

  2^{Ω(min(n, d·(log log n)^{3/2}/√log n))}.

For d = Θ(n) the paper's parameters give 2^{O(n(log log n)²/√log n)}. The routine as specified is therefore optimal up to a factor √(log log n) in the exponent.

*Proof.*
1. **Rows.** In the eigenbasis ψ of Lemma 4.1, M₀ is diagonal with eigenvalue (−1)^j f(j). This equals 1 iff j ∈ S_f. Hence rank(I − M₀) = εD, where ε = Pr[W ∉ S_f] and W ~ Bin(Q, p) with p = (r−1)/(2r) ∈ [1/4, 1/2). The condition M₀ξ = ξ on ker C^B says that the row space of C^B contains that of I − M₀, so C^B has ≥ εD rows. The M incidences need distinct positions in [h]×[D], so hD ≥ M ≥ n. Therefore c ≥ r·ε·max(D, n).
2. **Cost of measurements.** The routine examines ≥ (2D+1)^c tuples. Cost ≤ 2ⁿ forces c·log₂(2D+1) ≤ n. This gives (i) ε ≤ 1/(2rQ·log₂ r) and (ii) D ≤ n/(rε).
3. **f is not constant.** Pr[W even] ≥ 1/2 and Pr[W odd] = (1 − (1−2p)^Q)/2 ≥ 1/4. So a constant f has ε ≥ 1/4, which contradicts (i). By Lemma 5.1, |S_f| ≤ 2R−2.
4. **Anticoncentration.** The binomial pmf is unimodal, so a set of 2R−2 integers carries at most the mass of a window of 2R−2 consecutive integers. The complement of such a window contains {W ≤ mode − R} or {W ≥ mode + R}. Assume R + 1 ≤ Q/4; otherwise R/Q ≥ 1/5, see step 6. The reverse Chernoff bound (Ash, *Information Theory*, Lemma 4.7.2) together with KL(a‖p) ≤ (a−p)²/(p(1−p)) and p(1−p) ≥ 3/16 gives

  ε ≥ (8Q)^{−1/2}·exp(−6(R+1)²/Q).

5. **Two cases from (ii).** Write D = r^{2Q}. Then (ii) and step 4 give 2Q·ln r ≤ ln n + ½ln(8Q) + 6(R+1)²/Q.
   - Case A: 6(R+1)²/Q ≥ ½Q·ln r. Then R + 1 ≥ Q·√(ln 2/12), so R/Q = Ω(1).
   - Case B: otherwise 1.5·Q·ln r ≤ ln n + ½ln(8Q), so Q ≤ 1.1·log₂ n for large n.
   In Case B, combine (i) with step 4: 6(R+1)²/Q ≥ ln(2rQ·log₂ r) − ½ln(8Q) ≥ ½ln Q − O(1). So R ≥ Ω(√(Q·ln Q)), and Q/R = O(√(Q/ln Q)) = O(√(log n/ log log n)).
6. **Taylor cost.** The routine enumerates all C_q pairs with q = ⌊dR/Q⌋.
   - In Case A (and when Q = O(1)), q = Ω(d) ≥ Ω(n), and C_q ≥ binom(n, min(q, n/2)) = 2^{Ω(n)}.
   - In Case B, q ≥ Ω(d·√(log log n/log n)). If q ≤ n/2, then C_q ≥ (n/q)^q, and since d ≥ n, log₂ C_q ≥ q·log₂(n/q) = Ω(d·(log log n)^{3/2}/√log n). If q > n/2, then C_q ≥ 2^{Ω(n)}. ∎

*Weak point.* Step 2(ii) uses the paper's accounting of rows: zero rows are kept and enumerated, and the factor r is included. A rank-aware implementation would enumerate only the distinct measurement values actually realised. It could escape (ii) only by taking Q ≫ log n, which makes the auxiliary dimension D superpolynomial. Whether its realised measurements stay few is not settled here. The Taylor-side bound (step 6) does not depend on this accounting.

---

## 6. Method limit for the contraction recursion of App. D

**Assumption B (the algorithm as specified).** This is the recursion of §D.4. At an active call with M edges, packet size L = 2^a and retained levels u ≤ a, the algorithm enumerates every exponent tuple β with Σ_Z w_Z β_Z < p_t over the mode variables of level i = v₂(t), using the precision p_t = p + 8hD_t + 8M(a+1) of Lemma D.5 with h = ⌈3M/u⌉ and D_t = L/2^i. Call the network κ-crossing at the root if at least κM edges join row and column vertices whose symbols differ in coordinate 0. Bipartite expanders, such as clause networks of random 3-CNFs above constant density, are κ-crossing for every balanced labeling, with κ an absolute constant.

**Theorem 6 (PROVED for the algorithm as specified).** On a κ-crossing network with s edges, the root call enumerates at least 2^{M·√(6κ/u)} ≥ 2^{Ω(√κ·s/√log s)} tuples. So the running time 2^{O(s/√log s)} of Thm. D.1 is tight for its own algorithm, up to the constant in the exponent.

*Proof.*
1. **Many mode variables of each weight.** Take t odd, so i = 0 and D_t = L, with q_t = hu > 0. Each crossing packet (one whose unordered pair of symbols differs in coordinate 0, Lemma D.3(2)) is split into 2 tiles, and every tile containing a real column carries one mode variable of each weight b+1 < p_t. A packet holds at most L edges, so the κM crossing edges lie in at least κM/L = κM/D_t crossing packets, each with at least one tile containing a real column. So every weight j < p_t has at least m₀ := κM/D_t mode variables.
2. **Counting tuples.** Allow exponents in {0, 1} on all variables of weight ≤ J, where J = ⌊√(p_t/m₀)⌋. Every such tuple has total weight ≤ m₀·J(J+1)/2 < p_t once J ≥ 2, so all 2^{m₀J} of them are enumerated. Now m₀J ≥ √(m₀p_t)/2, and p_t ≥ 8hD_t ≥ 24MD_t/u. Hence m₀·p_t ≥ 24κM²/u, and the count is ≥ 2^{√(m₀p_t)/2} ≥ 2^{M√(6κ/u)}.
3. **Bounding u.** Packets have 2L ports at a vertex of degree ≤ Δ = ⌈s^{9/10}⌉, so u ≤ a ≤ log₂ L ≤ log₂ s. At the root, M = Θ(s). ∎

So the √log s is the square root of the number of 2-adic levels of an interpolation grid of polynomial size. Beating it inside this framework would need a grid of superpolynomial size, which packets with real ports cannot carry.

---

## 7. Comparison with earlier polynomial-system solvers over F₂

| | degree | number of equations | sparsity | output | time |
|---|---|---|---|---|---|
| Lokshtanov–Paturi–Tamaki–Williams–Yu (SODA 2017) | d | any poly | any | decide (randomised); count (deterministic) | 2^{(1−1/(5d))n} decide; deterministic counting with savings 2^{n/O(d)} |
| Björklund–Kaski–Williams (ICALP 2019) | d | any poly | any | find / parity count | 2^{(1−1/(2.7d))n}; 2^{0.804n} for d = 2 |
| Dinur (SODA 2021) | d | any poly | any | find | 2^{(1−1/(2d))n}; 2^{0.6943n} for d = 2 |
| [ETH] Thm. 2.2 | k = O(1) | ≤ cn | ≤ (log n)^c monomials | exact count, deterministic | 2^{O(n(log log n)²/√log n)} (2^{O(n log log n/√log n)} by Lemma D.2) |
| Theorem 3 here | k | ≤ Bn | scope ≤ w | exact count, deterministic | 2^{O(s/√log s)}, s = O(kn·log(Bw+2)) |

Where the new engine is stronger:
- The saving is n(1 − o(1)) in the exponent, instead of n/O(d).
- It counts exactly and deterministically.
- This holds whenever k·log(Bw) = o(√log n): constant degree, near-linear number of equations, equations of scope 2^{o(√log n)}.

Where it is weaker:
- Dense equations (w = Θ(n)): s ≥ n log n, so the bound is trivial.
- m ≥ n^{1+ε}: log B ≥ ε log n.
- Degree k ≥ c√log n.

In each of these cases the polynomial-method solvers still save 2^{n/O(d)}, which is nontrivial up to d = o(n/log n). The two techniques are complementary. The new engine is a sparse, low-degree tool, and in that regime it is much stronger.

---

## 8. Interface rule for applications

Combine Theorems 1–3 with Theorem 6. Every known way of feeding a problem on n variables into the engine produces an *effective size* s ≥ n:
- s = n + d for Theorem 1;
- s = the total incidence L for Corollary 2;
- s = kn·log(Bw) for Theorem 3.

The cost is then 2^{Θ(s/√log s)}. Hence:

- **Nontrivial (2^{(1−δ)n})** iff s ≤ c₀·n√log n, where c₀ depends on the unstated constant of Thm. D.1. Dias–Lima (arXiv 2611.00517) extract the constants: the certified bound beats 2ⁿ only when log₂(n+m) > 10⁹.
- **Subexponential** iff s = o(n√log n).
- **Threshold gates.** A gate of fan-in n is one tensor of arity n, which forces s ≥ n^{10/9}. A partial-sum chain costs Θ(n log n) wires. The unit-separated interpolation of Wu–Wang charges log₂(W+1) branching bits per gate with weight range W. So only O(n/log n) threshold gates fit. Impagliazzo–Lovett–Paturi–Schneider (arXiv 1401.5512) already solve conjunctions of cn threshold constraints in 2^{(1−poly(1/c))n}. For AND∘THR the engine is therefore weaker than known results. One symmetric gate, or a threshold gate with top weights summing to O(s), placed on top of local constraints is free (V-adic weight, Corollary 2).

---

## References

- OpenAI, *The Exponential Time Hypothesis is False*, 17/25 Oct 2026.
- D. Lokshtanov, R. Paturi, S. Tamaki, R. Williams, H. Yu, *Beating brute force for systems of polynomial equations over finite fields*, SODA 2017.
- A. Björklund, P. Kaski, R. Williams, *Solving systems of polynomial equations over GF(2) by a parity-counting self-reduction*, ICALP 2019.
- I. Dinur, *Improved algorithms for solving polynomial systems over GF(2) by multiple parity-counting*, SODA 2021.
- M. Wu, M. Wang, *Circuit lower bounds for extended gate bases from subexponential counting*, arXiv 2611.02560.
- F. Dias, Y. Lima, *Limits and constants of OpenAI's claimed ETH refutation*, arXiv 2611.00517.
- R. Impagliazzo, S. Lovett, R. Paturi, S. Schneider, *0-1 integer linear programming with a linear number of constraints*, arXiv 1401.5512.
- R. Beigel, J. Tarui, *On ACC*, 1994 (modulus-amplifying polynomials).
- R. Ash, *Information Theory*, 1965, Lemma 4.7.2 (reverse Chernoff bound).
