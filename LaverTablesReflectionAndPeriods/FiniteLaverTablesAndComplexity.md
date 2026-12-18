# Finite Laver tables: period sums, tensor rank and proof length

Source preprint: Roger Hu (AI-generated, unreviewed), *Classical Laver tables and the Wholeness Axiom*, https://github.com/Rogerhu12/math-preprints (directory `laver-tables/`, English version). Highlighted by Elliot Glazer, 2026-12-17. The repository contains TeX and PDF only; there are no Lean files, despite the announcement.

## Conventions

A_n is the classical Laver table on {1, ..., N}, N = 2^n, where N plays the role of 0; a*1 = a+1 (mod N) and a*(b*c) = (a*b)*(a*c). Write L_a for the row (left translation) b ↦ a*b, p_a = p_a^{(n)} for its least period, m_a = log2 p_a, p_n = p_1^{(n)} for the first-row period, q(k) = min{n ≥ 1 : p_n ≥ 2^k}, LT = ∀k ∃n p_n ≥ 2^k, σ(k) = "∃n p_n ≥ 2^k" (a Σ⁰₁ sentence, as in Hu's encoding: the witness includes the table). For a ∈ A_n, z(a) is the number of zero bits among positions 0, ..., n−1 of a mod N. J_a(t) = v_n(a * 2^t), the 2-adic valuation truncated at n (so J_a(t) = n iff a*2^t = N). S_n = Σ_{a ∈ A_n} p_a is the row-period sum. S denotes one of Hu's theories W⁻ = ZF + WA₀, W⁺ = ZFC + WA₀, T_H = ZFC + {∃ n-huge : n ≥ 1}, or Hu's intermediate theory TE = ZF + {E(m) : m ∈ ℕ} (E(m): an elementary e : V_λ → V_μ whose critical orbit has m+1 points below λ). Hu's growth theorem and its corollary for programs are stated for all seven theories on his list, which includes TE.

### Standard facts used (Laver, Drápal, Dehornoy; proofs in Hu's §"Cyclic powers and the action of a row")

- (F1) In a row a ≠ N, the values increase strictly from a+1 up to N over one period, and then repeat. The period is a power of two, at most N/2 when a ≠ N. The row N is the identity.
- (F2) Reduction mod 2^{n−1} is a homomorphism A_n → A_{n−1}. Going up one level, a row's period stays the same or doubles.
- (F3) If J_a(t) = h < n then J_a(t+1) > h. Proof: at level h, a*2^t ≡ 0, so the projected period divides 2^t. By (F2), at level h+1 it divides 2^{t+1}.

I checked each of these by machine for n ≤ 18: exhaustive left distributivity for n ≤ 7, the homomorphism on every entry for n ≤ 12, and the period law for every row for n ≤ 18. Nothing failed.

---

## Result 1. Speed-up of proofs of the Laver instances σ(k) (assuming Hu's Theorem B and LT)

**Statement.** Assume LT is true, and assume Hu's Theorem B in the form of his Corollary "growth:program": every program that S proves total has, for all large k, a halting computation of code c with g(k) < c < q(k) − 1. Let ℓ_T(k) be the length of the shortest T-proof of σ(k̄).

(a) Let T be any r.e. theory containing PA (through Hu's interpretation ι) with S ⊢ RFN_{Σ⁰₁}(T), in the uniform sense. Then for every function g that S proves total, ℓ_T(k) > g(k) for all sufficiently large k.

(b) (a) applies to T = PA, ZF and ZFC for each S on Hu's list. With S = TE it also applies to T = ZF + E(m) for each fixed m.

(c) In contrast, ℓ_{TE}(k) ≤ C·k² for an absolute constant C. More precisely, ℓ_{ZF+E(k+1)}(k) ≤ C·k².

(d) Two-sided control for PA: q(k) ≤ G_PA(ℓ_PA(k)), where G_PA is S-provably total, and ℓ_PA(k) ≤ 2^{2^{O(q(k))}}.

**Proof.**

(a) Let G_T(ℓ) be the maximum, over all T-proofs of length ≤ ℓ whose conclusion is an (ι-translated) Σ⁰₁ sentence ∃w θ(w) with θ bounded, of the least witness w. The maximum is over finitely many proofs.

G_T is computed by an obvious deterministic program: enumerate the proofs, and for each one search for its least witness. S proves this program total. Uniform RFN_{Σ⁰₁}(T) gives the truth of each conclusion, hence a witness, and induction on ℓ (finite collection) bounds the finitely many least witnesses. G_T is nondecreasing.

For g S-provably total, the composite program G_T ∘ g is S-provably total. Hu's Corollary therefore gives k₀ such that G_T(g(k)) < q(k) − 1 for all k ≥ k₀.

Suppose some k ≥ k₀ has ℓ_T(k) ≤ g(k). Take a T-proof of σ(k̄) of length ≤ g(k), and let w be the least witness of σ(k). The witness codes a level n with p_n ≥ 2^k, together with the table, and w ≥ n. Hence q(k) ≤ n ≤ w ≤ G_T(ℓ_T(k)) ≤ G_T(g(k)) < q(k) − 1. This is a contradiction.

(b) For S = W^±: Hu's lemmas in §"Reading a period from a critical orbit" give, inside S, a critical point κ and a rank V_δ (δ a point of the critical orbit) with V_δ ⊨ ZF. Then L_δ = L^{V_δ} ⊨ ZFC. For T_H, ZFC + ∃ 1-huge proves that an inaccessible κ exists, and V_κ ⊨ ZFC.

The formalized soundness theorem for set models (a single theorem of ZF) makes every T-theorem true in that model. A Σ⁰₁ arithmetic sentence true in a transitive model containing ω is true. This gives S ⊢ RFN_{Σ⁰₁}(T) for T ∈ {PA, ZF, ZFC}.

For ZF + E(m) and S = TE: from E(m+3, κ) with orbit u₀ < ... < u_{m+3}, Hu's Lemma "upper:layers" gives V_{u_{m+3}} ⊨ ZF and elementarity of e restricted to V_{u_{m+1}} → V_{u_{m+2}}. This restriction has rank < u_{m+3}, so it lies in V_{u_{m+3}}. It witnesses E(m) there, with λ' = u_{m+1}, μ' = u_{m+2} and the orbit u₀, ..., u_m < λ'. Elementarity is expressed by satisfaction for set structures, which is absolute to a limit rank containing the structures. So ZF + E(m+3) proves the existence of a transitive model of ZF + E(m), and hence RFN_{Σ⁰₁}(ZF + E(m)).

(c) Hu's Proposition "upper:zf" supplies one fixed ZF-proof of ∀k ∈ ω (E(k+1) → σ̂(k)). We instantiate it at the numeral k̄, which is a formula of size O(k), and verify the successor numeral in O(k) lines. We then append the axiom E(k̄+1), which has size O(k). Counting variable indices, the length is O(k²).

(d) The first inequality is (a)'s inequality q(k) ≤ G_PA(ℓ_PA(k)). For the second, PA proves the true bounded instance θ(k̄, w̄) for the explicit witness. Here w encodes A_{q(k)}, so w < (2^n + 1)^{4^n} with n = q(k). Verifying a true bounded sentence costs a number of lines polynomial in w and the bound. So ℓ_PA(k) ≤ 2^{2^{O(q(k))}}.

**Status.** Proved, conditional on Hu's Theorem B (in its program form) and on LT. Part (c) uses Hu's Proposition "upper:zf", which I read and found plausible; it is the classical Laver argument localized to a finite orbit. Part (b) for ZF + E(m) uses Hu's Lemma "upper:layers". LT itself holds if ZFC + I3 is Σ⁰₁-sound, by Laver's theorem.

**Interpretation.** On the instances σ(k), adding orbit length to the axioms gives a speed-up beyond every S-provably total function. ZF + E(k+1) proves σ(k) in O(k²) symbols. Every fixed ZF + E(m), and also PA, ZF and ZFC, needs proofs longer than any TE-provably total function of k. This is a Gödel–Parikh-type speed-up with a natural combinatorial family of sentences.

**Credit.** Hu (Theorem B / Corollary "growth:program"; Proposition "upper:zf"; Lemma "upper:layers"). Witness-bounding from Σ⁰₁-reflection is classical (Kreisel). The proof-length framing is new here.

---

## Result 2. Running time of any algorithm for q, and the growth of p_n (assuming Hu's Theorem B and LT)

**Statement.** Assume Hu's Theorem B and LT.

(a) For every algorithm P that computes q, and every S-provably total h, the running time satisfies t_P(k) > h(k) for all large k. The trivial algorithm runs in time O(3^{q(k)} · poly), by Result 3. So q's time complexity and q itself are equal up to a single exponential.

(b) For every S-provably total, nondecreasing, unbounded g, and all sufficiently large n: log₂ p_n ≤ max{k : g(k) ≤ n − 3}. In particular p_n eventually falls below 2^{α(n)} for the inverse-Ackermann α, and below 2^{g⁻¹(n)} for every ZFC + n-huge-provably total g.

(c) The relation {(n, k) : p_n ≥ 2^k} is decidable in time O(3^n · poly(n)), so its graph is elementary. Its witness function q is not S-provably total, but it is total under LT.

**Proof.**

(a) Suppose t_P(k) ≤ h(k) for infinitely many k. P writes q(k) in binary within t_P(k) steps, so q(k) < 2^{t_P(k)+1} ≤ 2^{h(k)+1} infinitely often. But k ↦ 2^{h(k)+1} is S-provably total. Hu's Corollary gives q(k) > 2^{h(k)+1} for all large k, which is a contradiction.

(b) Choose k₀ with g(k) < q(k) − 2 for all k ≥ k₀ (Hu's Corollary). If p_n ≥ 2^k with k ≥ k₀, then q(k) ≤ n, so g(k) ≤ n − 3. For n large, p_n ≥ 2^{k₀}, because LT holds.

(c) By Result 3 and the identity p_n ≥ 2^k ⟺ 1 * 2^{k−1} ≠ N (k ≥ 1). This identity holds because row 1 is strictly increasing to N over its period, which is a power of two.

**Status.** Proved, conditional on Hu's Theorem B and LT. Part (c) is unconditional.

**Consistency check with Dougherty.** Dougherty's finite lower bound gives q(5) ≥ A(9, A(8, A(8, 254))) roughly. Hu's claims j_*(t) = q(t+1) − 1 and j_*(0) = 1 give j_*(0..3) = 1, 2, 4, 8, which agrees with my computed values q(1..4) = 2, 3, 5, 9. I checked that p_n = 16 for 9 ≤ n ≤ 21 (Dougherty computed this through n = 48). I found no tension between Theorem B and the known finite data.

**Credit.** Hu (Theorem B). The Dougherty bounds are classical.

---

## Result 3. The row-period sum S_n: bounds and an O(3^n) algorithm for A_n and p_n

**Lemma 3.1 (upper half is a shifted copy).** Let n ≥ 1 and H = 2^{n−1}. For H ≤ a ≤ N − 1 and every b, a *_n b = H + (a' *_{n−1} b̄). Here a' = a − H (read as H, the identity of A_{n−1}, when a = H), b̄ ≡ b mod H, and *_{n−1} takes values in {1, ..., H}. In particular p_a^{(n)} = p_{a'}^{(n−1)}.

*Proof.* Use descending induction on a, and within a row, induction on b.

For b = 1: a*1 = a+1 = H + (a'+1), and a' *_{n−1} 1 = a'+1. When a = H, H *_{n−1} 1 = 1.

For the step, use a*(b+1) = (a*b)*(a+1) and put c = a*b = H + (a' * b̄).

- If c = N (that is, a' * b̄ = H), then a*(b+1) = N*(a+1) = a+1 = H + (H *_{n−1} (a'+1)) = H + ((a' * b̄) * (a'+1)) = H + (a' * (b̄+1)).
- Otherwise c ∈ (a, N) by (F1), so H ≤ c < N. The induction hypothesis for row c, with c' = a' * b̄ and a+1 ≡ a'+1 (mod H), gives c * (a+1) = H + ((a' * b̄) * (a'+1)) = H + (a' * (b̄+1)).

In both cases the last step is the row recursion in A_{n−1}. ∎

**Lemma 3.2 (zero-bit lemma).** For every a ∈ A_n and t < m_a, J_a(t) < n is a zero bit of a, and J_a(0) < J_a(1) < ... < J_a(m_a − 1). Hence p_a ≤ 2^{z(a)}.

*Proof.* Let t < m_a, so a*2^t ≠ N, and put j = J_a(t) < n. Project to level j+1. The projected row ā = a mod 2^{j+1} takes the value 2^j at column 2^t.

- If ā is the identity of A_{j+1}, then a ≡ 0 (mod 2^{j+1}), so bit j of a is 0.
- Otherwise (F1) gives 2^j > ā, so bit j of ā, which is bit j of a, is 0.

Strict increase is (F3). So the m_a values J_a(0), ..., J_a(m_a − 1) are distinct zero bits of a. (This lemma is implicit in Hu's §"Intervals and insertion of low bits"; the bound p_a ≤ 2^{z(a)} is stated here explicitly.) ∎

**Theorem 3.3.** (n/2 + 1) · 2^n ≤ S_n ≤ 3^n for all n ≥ 0. Equality S_n = 3^n holds exactly for n ≤ 3. The exact values are:

| n | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 10 | 12 | 14 | 16 | 18 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S_n | 3 | 9 | 27 | 73 | 203 | 513 | 2937 | 15965 | 79485 | 387229 | 1795877 | 8303421 |

For n = 18, S_n / (n·2^n) ≈ 1.76.

*Proof.*

- *Upper bound.* By Lemma 3.2, S_n ≤ Σ_{x ∈ {0,1}^n} 2^{z(x)} = Σ_z C(n, z) 2^z = 3^n. Alternatively, S_n ≤ 3 S_{n−1}: Lemma 3.1 accounts for S_{n−1} from the upper rows, and (F2) at most doubles the lower rows.
- *Lower bound.* Split A_n into the upper rows [H, N−1] and the lower rows [1, H−1] ∪ {N}. By Lemma 3.1 the upper rows contribute exactly S_{n−1}. Reduction mod H maps the lower rows bijectively onto the rows of A_{n−1}, and by (F2) their periods do not decrease. The identity row doubles, from H to N. So S_n ≥ 2 S_{n−1} + 2^{n−1}. With S₀ = 1, this gives S_n ≥ (n/2 + 1) 2^n by induction, since (n/2 + 1) 2^n = 2((n−1)/2 + 1) 2^{n−1} + 2^{n−1}. ∎

**Corollary 3.4 (algorithm).** A_n can be computed in compressed form, storing each row over one period, using exactly S_n table look-ups and S_n words of memory. Rows are computed in the order a = N−1 down to 1 by a*(b+1) = (a*b)*(a+1), where row a*b > a is already stored and the column a+1 is read mod p_{a*b}. Each row stops at its first return to N. Hence p_n, and the predicate p_n ≥ 2^k, are computable in time O(3^n) = O(N^{log₂ 3}) = O(N^{1.585}) word operations, compared with N² for the full table.

Any method that uses the row recursion must touch every row. Computing row a uses row a*1 = a+1, so row 1 depends on all rows 2, ..., N−1; I confirmed by machine that the dependency closure is all of them. Improving on S_n would need structural shortcuts, as in Dougherty's computations.

**Corollary 3.5.** Exactly one row has period 1 (a = N−1). Exactly n rows have period 2, namely a = N − 1 − 2^j. All other rows have period ≥ 4.

*Proof.* z(a) = 0 iff a = N−1, and a*1 = N iff a = N−1. If z(a) = 1, then p_a ≤ 2 by Lemma 3.2 and p_a ≥ 2 since a ≠ N−1. If z(a) ≥ 2, then p_a ≥ 4 by Hu's Corollary that J_a(1) is the second zero bit (Corollary "secondbit", which I verified for all rows for n ≤ 18). ∎

**Status.** Proved. Corollary 3.5 uses Hu's Corollary "secondbit" (a PA-level finite statement, checked for n ≤ 18).

**Open.** Is S_n = Θ(n · 2^n)? The data suggests S_n / (n 2^n) → c ≈ 1.8–2, which would make the period-sum algorithm quasi-linear in N. The proportion of rows with period 2^m appears to converge as n → ∞: about 53% have period 4, 10% period 8 and 30% period 16 at n = 18.

**Credit.** Hu (§2: the zero-bit observation and the Corollary on the second zero bit). Laver, Drápal and Dehornoy (F1–F3 and the upper-half structure). The bounds on S_n and the complexity statement are new here.

---

## Result 4. Tensor rank of the Laver operation

Let T_n = Σ_{a,b} e_a ⊗ e_b ⊗ e_{a*b} ∈ ℂ^N ⊗ ℂ^N ⊗ ℂ^N be the structure tensor of A_n.

**Theorem 4.1.**
(i) All three flattenings of T_n have rank N.
(ii) R(T_n) ≤ S_n ≤ 3^n = N^{log₂ 3}, over any field.
(iii) For n ≥ 2, the border rank over ℂ satisfies R̲(T_n) ≥ 9N/8.

**Lemma 4.2 (row N/4).** For n ≥ 2 and 1 ≤ x ≤ N/4, (N/4) * x = N/4 + x. The period of row N/4 is N/2.

*Proof.* The case n = 2 is direct: 1*1 = 2. For n ≥ 3, induct on x. The case x = 1 is the first-column rule.

Suppose (N/4) * x = c := N/4 + x with x < N/4, so c ∈ [N/4 + 1, N/2 − 1]. By Lemma 3.1 at level n−1, the row c of A_{n−1} is the shifted copy of row c − N/4 of A_{n−2}. That row is not the identity, so its period is ≤ 2^{n−3}. By (F2), p_c^{(n)} ≤ 2^{n−2} = N/4, so p_c divides N/4. Since a+1 = N/4 + 1 ≡ 1 (mod p_c), c * (N/4 + 1) = c * 1 = c + 1. The row recursion then gives (N/4) * (x+1) = c * (N/4 + 1) = c + 1.

At x = N/4 the value is N/2 ≠ N, so the period exceeds N/4. By (F1) it is at most N/2, so it equals N/2. ∎

*Proof of 4.1.*

(i) Flattening by the first factor: row a contains the entry (b, c) = (1, a+1), and no other row does, so the N rows are independent. Flattening by the third factor: each c equals (c−1)*1, and the coordinate (c−1, 1) is unique to c. Flattening by the second factor: the coordinate (a, c) = (N, b) is unique to b, since N*b = b.

(ii) The slice M_a = Σ_b e_b ⊗ e_{a*b} is the 0/1 matrix of the function L_a. Its rank is |im L_a| = p_a by (F1). Hence R(T_n) ≤ Σ_a rank M_a = S_n, and Theorem 3.3 bounds S_n.

(iii) M_N = I. Strassen's commutator bound (Strassen 1983, "Rank and optimal computation of generic tensors") gives R̲(T) ≥ N + ½ rank[M_a, M_b] for any a, b. M_a M_b is the matrix of L_b ∘ L_a, so the commutator is F_f − F_g, the difference of two function matrices. Its rank is the number of vertices minus the number of components of the graph with edges {f(x), g(x)} over the x where f(x) ≠ g(x).

Take a = N/2 and b = N/4. By Lemma 3.1, L_{N/2}(x) is the unique element of (N/2, N] congruent to x mod N/2. Row N/4 has period N/2, so L_{N/4} ∘ L_{N/2} = L_{N/4}. Moreover L_{N/2} ∘ L_{N/4} differs from L_{N/4} exactly at the x with L_{N/4}(x) ≤ N/2. By Lemma 4.2 and (F1), those values are c ∈ (N/4, N/2], each giving the edge {c, c + N/2}. These edges are N/4 disjoint ones, so the rank is N/4 and R̲ ≥ N + N/8. ∎

A machine search over all row pairs for n ≤ 9 found that the maximum commutator rank is exactly N/4. Pairs of rows therefore cannot improve the 9N/8 bound; general linear combinations of slices might.

I also checked Hu's composition identity L_a ∘ L_b = L_{a*(b+1)−1}, used in his §2, for every a and b with n ≤ 9.

**Status.** Proved. The gap N^{1.125} ≲ R ≤ N^{1.585} (or ≈ 1.8 n N, if the S_n conjecture holds) is open.

**Credit.** Hu (§2: left translations compose as left translations). Strassen (the commutator bound). The new setting is algebraic complexity (structure tensors) rather than set theory. There is no connection to our VP ≠ VNP results beyond the shared method.

---

## Result 5. Machine verification of the preprint's finite lemmas (no errors found)

**Statement.** I checked the following finite claims of Hu's preprint exhaustively at small levels. All hold.

- Lemma "Translations": both bounds and the formula J_{2^t−1}(i) = t+i, for every admissible (a, t, d) at every level l ≤ 13.
- Lemma "Low-bit insertion": the full block formula and π(K) = Dr, for every admissible (N, t, K) with l ≤ 13. There are 22,518 cases at l = 13.
- Corollary "second zero bit" and its inequality block (add): every case for l ≤ 13. The statement "J_a(0) and J_a(1) are the first and second zero bits" holds for every row for n ≤ 18.
- Lemma "square scaling": J_{2^N−2}(i) = Ni for N = 2 (l = 5, ..., 13) and N = 4 (l = 17, ..., 21). The N = 4 values are J_14 = (0, 4, 8, 12, 16).
- §2: the period law, the homomorphism and the composition identity, as above. j_*(0) = 1 "by A₁, A₂" is correct (q(1) = 2).

**Status.** Verified at small levels. This is evidence, not proof, for the general lemmas. The arithmetic of these lemmas is sound wherever it can be tested, and no reportable error was found. The set-theoretic parts (Theorems A and B) cannot be tested this way.

---

## Result 6. Remarks that settle two suggested directions negatively

(a) *Query complexity of the period is vacuous.* A_n is the unique LD-system of size 2^n generated by 1 with a*1 = a+1 (Hu's Lemma "table"). Any table oracle for fixed n therefore computes a constant. Given oracle access to the operation, p_n is found with ⌈log₂(n+1)⌉ queries, by binary search on the monotone predicate t ↦ [1 * 2^t = N]. No nontrivial lower-bound problem exists without an artificial family of oracles.

(b) *Recent complexity results do not interact.* {(1^n, 1^k) : p_n ≥ 2^k} is a tally language in DTIME(3^n). Hence ETH/SETH-type statements, NL = UL and VP ≠ VNP give it neither upper nor lower bounds. The independence phenomenon lives entirely in the growth of q, not in its time complexity per level.

**Status.** Proved (trivial). Recorded to close those avenues.

---

## Ranking

1. **Result 1**: proof-length speed-up on σ(k). ZF + E(k+1) proves σ(k) in O(k²), while PA, ZF, ZFC and every fixed ZF + E(m) need lengths beyond every TE-provably total function. Conditional on Hu's Theorem B and LT.
2. **Result 3**: (n/2 + 1) 2^n ≤ S_n ≤ 3^n, the zero-bit bound p_a ≤ 2^{z(a)}, and an O(N^{1.585}) algorithm for A_n and p_n. Unconditional.
3. **Result 4**: tensor rank, 9N/8 ≤ R̲(T_n) ≤ R(T_n) ≤ S_n ≤ N^{1.585}, with full flattening rank and an explicit row-N/4 formula. Unconditional.
4. **Result 2**: algorithms for q are slower than every S-provably total bound, and log₂ p_n is eventually below the inverse of every S-provably total function. Conditional on Theorem B and LT.
5. **Result 5**: machine verification of the preprint's finite lemmas. No errors found.
6. **Result 6**: negative remarks closing the query-complexity and complexity-class directions.

## Open questions

- Is S_n = Θ(n 2^n)? Equivalently, is the average row period of A_n linear in n? A proof would make A_n computable in quasi-linear time in N.
- What is the tensor rank of T_n? Is it N^{1+o(1)}? Do Koszul flattenings, or commutators of linear combinations of slices, beat 9N/8?
- Does W⁻ or T_H prove σ(k) in poly(k)? This would make Result 1(c) hold for the three headline theories, not just TE. It depends on the length blow-up of Hu's proof transformations, which he shows are primitive recursive but does not bound.
- Do the limiting row-period proportions exist, and are they rational?

