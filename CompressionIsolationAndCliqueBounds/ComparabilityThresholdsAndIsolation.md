# Comparability, unknown-concept reductions and witness isolation

Sources borrowed from (all written by GPT-6 under the direction of Max Kanat-Alexander, posted December 2026, unreviewed):

- [KA-C] "Logarithmic Membership Comparability of SAT Implies P = NP", https://mkanat.github.io/axioms/complexity/comparability/one_wrong_answer_sheet.html
- [KA-I] "Faster SAT Circuits from Witness Isolation", https://mkanat.github.io/axioms/complexity/ (index page; the paper is linked from there)

Index of the complexity papers: https://mkanat.github.io/axioms/complexity/ . Lean sources: https://github.com/mkanat/axioms .

Conventions. SAT is the set of satisfiable formulas in a fixed binary 3-CNF encoding. We use the standard padding property: there is a polynomial-time map pad(φ, n), defined for n at least |φ| plus a constant, producing an equisatisfiable formula of length exactly n (for example by appending tautological clauses on fresh variables and ignored filler). For a circuit C(y, w) with marked inputs y in {0,1}^L, put R_C = {y : there is w with C(y, w) = 1}.

The one external theorem used repeatedly is the following. I checked its proof line by line (see Section 7).

**Theorem K (= [KA-C], Theorem 2).** The *unique-projection listing task* is: given C(y, w), print a finite list of strings y that must contain y\* whenever R_C = {y\*}; if |R_C| is not 1, any list is allowed. If a deterministic algorithm solves this task in time T(l) on inputs of length at most l, then circuit-SAT search runs in deterministic time poly(N + T(p(N))) for a fixed polynomial p. In particular, polynomial-time listing implies P = NP.

---

## Result 1. Eliminating one threshold pattern at polynomial arity already gives P = NP

For m at least 1 and k in {1, ..., m}, let τ_k^m = 0^{k-1} 1^{m-k+1} be the k-th *threshold pattern*.

**Definition.** A language A is *sequentially comparable at arity M(n)* if a deterministic polynomial-time algorithm E does the following. Given strings x_1, ..., x_m, all of the same length n, with m ≥ M(n), it outputs an index k in {1, ..., m} such that (A(x_1), ..., A(x_m)) ≠ τ_k^m.

**Theorem 1.** Let M be any polynomial. SAT is sequentially comparable at arity M(n) if and only if P = NP. More generally, if SAT is sequentially comparable at arity M(n) by an algorithm running in time 2^{O((log n)^d)} with M(n) ≤ 2^{O((log n)^d)}, then circuit-SAT search runs in time 2^{O((log N)^d)}.

The excluded object is one of only m+1 monotone patterns, not one of 2^t arbitrary vectors as in membership comparability. Also, m may be any polynomial, whereas [KA-C] needs arity O(log n).

*Proof.* (⇐) Decide every φ_i, and output any k for which τ_k^m differs from the true vector. Such a k exists because m ≥ 2 once M(n) ≥ 2.

(⇒) We solve the listing task of Theorem K in polynomial time. Let C(y, w) have length l and L marked bits. For each j ≤ L and each j-bit string x, let Φ_{j,x} be the 3-CNF formula, obtained by the Tseitin encoding, expressing

  there exist y, w with C(y, w) = 1 and y_1 ... y_j ≤_lex x.

The comparison is a circuit of size O(j) with x hardwired, so the length of Φ_{j,x} is at most a(l) for a fixed polynomial a, **independent of any candidate list**. Pad every such formula to length exactly n_l := a(l), and put M_0 = max(M(n_l), 2).

Algorithm. Start with X_0 = {empty string}. For j = 1, ..., L:
1. Let X' be the set of strings x0 and x1 for x in X_{j-1}.
2. While |X'| ≥ M_0: list X' in lexicographic order as x_1 < ... < x_m, form the formulas Φ_i := pad(Φ_{j,x_i}, n_l), run E on (Φ_1, ..., Φ_m) and delete the string x_k it names.
3. Put X_j := X'.

Print X_L.

Invariant. If R_C = {y\*}, then the j-bit prefix of y\* belongs to X_j. Suppose this holds for j−1. Then x\* := prefix_j(y\*) lies in X' after step 1. In step 2 write x\* = x_{k\*}. A pair (y, w) with C(y, w) = 1 has y = y\*, so Φ_i is satisfiable if and only if x\* ≤_lex x_i, that is, if and only if i ≥ k\*. The true answer vector is therefore τ_{k\*}^m. E must name some k ≠ k\*, so x\* survives.

Running time. Each round deletes a string. |X'| ≤ 2(M_0 − 1) at the start of a level, so there are at most M_0 rounds per level and L·M_0 rounds in all. Each round costs poly(l, M_0) plus one call of E on input length at most 2M_0·n_l. All of this is polynomial in l, and it remains polynomial without the promise. Theorem K then gives P = NP. For the quasipolynomial version the same count gives T(l) = 2^{O((log l)^d)}, and Theorem K's bound poly(N + T(p(N))) stays of that form. ∎

*Remarks.* (i) The design point taken from [KA-C] §3 is that no question may describe the candidate list. A lexicographic comparison with one candidate is short, so the arity can be any polynomial. (ii) One-hot questions "prefix = x_i" also have bounded length and give the analogous theorem for "exclude one unit vector".

**Status:** proved (relies on Theorem K, which was checked).
**Credit:** [KA-C] Theorem 2 (census and affine-selector search) and the §3 deletion loop. The notion of sequential comparability and the lexicographic design are new here.

---

## Result 2. One unknown concept per length: threshold dimension is what matters

Let Ω_n be a set of strings (feature encodings) and 𝒞_n a family of subsets of Ω_n. The *threshold dimension* Tdim(𝒞_n) is the largest m for which there exist u_1, ..., u_m in Ω_n and c_1, ..., c_m in 𝒞_n with u_j ∈ c_k ⇔ j ≥ k for all j and k. Threshold consistency for 𝒞 is the following problem: given (u_1, ..., u_m, k), decide whether some c ∈ 𝒞_n satisfies u_j ∈ c ⇔ j ≥ k for all j.

**Theorem 2.** Suppose:
(a) a polynomial-time f maps formulas of length n into Ω_n, and for each n there is a c_n ∈ 𝒞_n with φ ∈ SAT ⇔ f(φ) ∈ c_n for every φ of length n. Neither c_n nor any description of it is given to the algorithm.
(b) Tdim(𝒞_n) ≤ M(n) − 1 for a polynomial M.
(c) Threshold consistency for 𝒞 is decidable in polynomial time.

Then P = NP.

*Proof.* We build the algorithm E of Theorem 1 at arity M. Given equal-length formulas φ_1, ..., φ_m with m ≥ M(n), compute u_j = f(φ_j) and test k = 1, ..., m for threshold consistency. By (b) some k is inconsistent; output it. If the true vector is τ_{k\*}^m, then c_n witnesses consistency of k\*, so the output differs from k\*. Theorem 1 finishes the proof. ∎

**Corollary 2.1 (Littlestone dimension).** In Theorem 2, hypothesis (b) may be replaced by: the Littlestone dimension of 𝒞_n is at most c·log n.

*Proof.* Suppose all thresholds k = 1, ..., m are realized on u_1, ..., u_m, and let 2^h ≤ m. Binary search on k gives a complete mistake tree of depth h. At a node whose surviving set of thresholds is an interval I with |I| ≥ 2, query u_s for the midpoint s of I. "Yes" leaves {k ∈ I : k ≤ s} and "no" leaves {k ∈ I : k > s}; both are nonempty, and every leaf path is realized by its surviving threshold concept. So Ldim ≥ ⌊log₂ m⌋, hence Tdim < 2^{Ldim+1} ≤ 2n^c. ∎

*Remark (why halfspaces are different).* Halfspaces in ℝ² already have infinite threshold dimension: on points (1, j) on a line, every threshold is realized. So Theorem 2 cannot reproduce [KA-C] Theorem 7 (one unknown real linear threshold), and Kanat's Walsh-column argument there is genuinely needed. Theorem 2 covers the complementary world of closure-type concepts, treated next.

**Status:** proved.
**Credit:** [KA-C] (deletion and listing framework). Littlestone and threshold dimension come from learning theory; the inequality Ldim ≥ ⌊log Tdim⌋ is classical (Shelah, Hodges) and is proved inline here.

---

## Result 3. Algebraic one-unknown reductions: subspaces, varieties, zero tests, parity, in every characteristic

Fix a field K of characteristic p (p = 0 or a prime). Let the features f(φ) ∈ ℤ^{D(n)} be computed in polynomial time, with D a polynomial. Integers are read in K through the prime field P ⊆ K. Nothing about the unknowns below is given to the algorithm.

**Theorem 3.** Each of the following implies P = NP.

(a) *Subspace membership.* There are K-subspaces V_n ⊆ K^{D(n)} with φ ∈ SAT ⇔ f(φ) ∈ V_n, or with φ ∈ SAT ⇔ f(φ) ∉ V_n.

(b) *Varieties of bounded degree.* For a fixed d there are sets 𝒫_n of polynomials of degree at most d in K[z_1, ..., z_{D(n)}] with φ ∈ SAT ⇔ f(φ) ∈ Z(𝒫_n), or with φ ∈ SAT ⇔ f(φ) ∉ Z(𝒫_n).

(c) *Zero and nonzero tests.* For a fixed d there are single polynomials P_n of degree at most d with φ ∈ SAT ⇔ P_n(f(φ)) = 0, or with φ ∈ SAT ⇔ P_n(f(φ)) ≠ 0. For d = 1 this is "f(φ) lies on, or off, an unknown hyperplane".

(d) *Finite fields, any value set.* K = F_q is fixed, and there are polynomials P_n of degree at most d and sets S_n ⊆ F_q with φ ∈ SAT ⇔ P_n(f(φ)) ∈ S_n.

(e) *Parity reductions.* SAT(φ) = P_n(f(φ)) over F_2 for unknown F_2-polynomials P_n of degree at most d. In particular, SAT cannot be the parity of an unknown subset of polynomial-time computable bits unless P = NP.

**Lemma 3.1 (threshold dimension of subspaces).** For u_1, ..., u_m ∈ K^D:
- the number of k ∈ {1..m} for which some subspace V has u_j ∈ V ⇔ j ≥ k is at most D + 1;
- the number of k for which some V has u_j ∈ V ⇔ j < k is at most D.

Both bounds are attained.

*Proof.* Put W_k = span{u_j : j ≥ k}, a decreasing chain with W_{m+1} = 0.

A subspace V realizes the first pattern for k if and only if no u_j with j < k lies in W_k. For the forward direction, V ⊇ W_k excludes those u_j. For the converse, take V = W_k. In particular, if k ≥ 2 is realizable then u_{k−1} ∉ W_k, so dim W_{k−1} > dim W_k. At most D strict drops occur, and k = 1 adds one more.

Dually, let P_k = span{u_j : j < k}, an increasing chain with P_1 = 0. Pattern two is realizable for k if and only if no u_j with j ≥ k lies in P_k. Then u_k ∉ P_k and dim P_{k+1} > dim P_k, which happens at most D times.

Attainment: take u_j = e_j for j ≤ D. The bounds were also confirmed by exhaustive search over F_2^3 and 2×10^5 random F_2 instances (see Files). ∎

**Lemma 3.2 (rank is field-independent).** For vectors with entries in P, membership of u in span_K{v_i} is equivalent to membership in span_P{v_i}. Hence it can be decided in polynomial time: by exact rational elimination when p = 0, and modulo p when p > 0.

*Proof.* u ∈ span_K{v_i} holds exactly when rank[v_1..v_r] = rank[v_1..v_r, u]. Rank is the size of the largest nonvanishing minor, and minors of a P-matrix are the same in P and in K. ∎

*Proof of Theorem 3.*
- **(a)** Apply Theorem 2 with 𝒞_n = {V and its complement : V a subspace}. By Lemma 3.1, Tdim ≤ D + 1 (respectively D). The consistency criteria in Lemma 3.1 are rank tests, polynomial by Lemma 3.2. The characteristic p is one fixed constant of the algorithm, which is harmless since the conclusion P = NP is existential.
- **(b)** Let ν be the Veronese map sending u to all monomials of degree at most d in u. It has N = C(D+d, d) ≤ (D+1)^d coordinates, which are integers of polynomial size. Then u ∈ Z(𝒫) ⇔ ν(u) ∈ V := {z : ⟨coef(P), z⟩ = 0 for all P ∈ 𝒫}, and V is a subspace. Apply (a) to the features ν(f(φ)).
- **(c)** This is (b) with 𝒫_n = {P_n}.
- **(d)** P ∈ S ⇔ ∏_{s∈S}(P − s) = 0, a polynomial of degree at most dq. Apply (c).
- **(e)** SAT(φ) = 1 ⇔ P_n(f(φ)) + 1 = 0. Apply (c). ∎

**Corollary 3.3 (determinantal reductions; cross with our exact F_2-degrees).** Fix r. Suppose there are affine maps A_n : K^{D(n)} → K^{a×b} with φ ∈ SAT ⇔ rank A_n(f(φ)) ≤ r, or with φ ∈ SAT ⇔ rank A_n(f(φ)) > r. Then P = NP.

*Proof.* rank ≤ r is the common zero set of the (r+1)-minors, which are polynomials of degree r+1 in f. Apply Theorem 3(b). ∎

*Why the zero-set route is needed here.* Our exact result deg₂[rank ≤ r] = max(a, b)(min(a, b) − r) (our package ExactQueryComplexity) shows that writing the indicator of rank ≤ r as an F_2-polynomial in the matrix entries needs that degree. Route (e) would therefore need Veronese dimension about D^{max(a,b)(min(a,b)−r)}, which is superpolynomial as soon as min(a, b) − r is unbounded. The zero-set route costs only D^{r+1}. For unbounded r, in particular singularity det A_n(f(φ)) = 0, the method says nothing: see the open questions.

*Remark (characteristic 0 via Kanat's threshold theorem).* When p = 0, (a) also follows from [KA-C] Theorem 7. All unknowns generate a countable field, which embeds in ℂ. Then f ∈ V ⇔ Σ_i |⟨w_i, f⟩|² = 0 for a basis w_i of V^⊥, and the left side is a real quadratic form in the real features. With finitely many formulas per length, this is a strict linear threshold in the D² features f_a f_b. That route fails in positive characteristic, where there is no order. The proof above is uniform in p and much shorter.

**Status:** proved.
**Credit:** [KA-C] Theorem 2 and §6 (the "one unknown per length" question of Buhrman–Fortnow–Hitchcock–Loff, which [KA-C] cites). Ours: deg₂[rank ≤ r] from our package ExactQueryComplexity. Classical: Veronese embedding, rank over subfields.

---

## Result 4. The tag-hybrid method of [KA-I] has an exact threshold of 2/(d+1)

Setting of [KA-I] §§2–3. Tags t ∈ {0,1}^d. For a prefix u of length k ∈ [1, d], the *final table* (k, u) has solution set {(t, w(t)) : t ∈ R_u}, where R_u is the set of tags extending u. A pruning procedure outputs a filter F, and it succeeds on the table if exactly one t ∈ R_u passes F at (t, w(t)). For T ⊆ {0,1}^d let a_k (respectively e_k) be the fraction of k-bit prefixes with at least one (respectively exactly one) extension in T.

**Theorem 4.**
(a) For every T, Σ_{k=1}^d e_k ≤ 2 − 2^{1−d}, with equality at T = {0^d, 1^d}. This is the sharp form of [KA-I] Lemma 3, which states the bound 2.
(b) With weights λ_k = 1/(d+1) for k < d and λ_d = 2/(d+1), every T satisfies Σ_k λ_k e_k ≤ 2a_1/(d+1) ≤ 2/(d+1), and this is sharp.
(c) *Hybrid lemma at the exact threshold.* Suppose a procedure succeeds with probability at least 2/(d+1) + ε on every final table. Then for every distribution on (yes, no) source pairs there is a single experiment f, in the sense of [KA-I] §3.2, with Pr[f(N) = 1] − Pr[f(Y) = 1] ≥ ε/m, where m is the number of source positions. [KA-I] Lemma 4 assumes success above 3/d.
(d) *Matching oblivious procedure.* For every R there is a procedure that ignores the sources and outputs an affine filter, using d + ⌈log₂(d+1)⌉ + R random bits, with success at least 2/(d+1) − 2^{−R} on every final table. When d+1 is a power of two the success is exactly 2/(d+1). For such a procedure every experiment has advantage exactly 0.
(e) *Dead zone.* For every choice of b in [KA-I] the input count is n = d + bq ≥ d + 1. So a success guarantee p(n) ≤ 2/n never exceeds 2/(d+1) on the final tables, and the tag hybrid extracts nothing from it. Combined with Result 5, any guarantee between (log₂ e + o(1))/n and 2/n lies in a window that oblivious pruning cannot reach on all inputs, yet the method of [KA-I] cannot use.

*Proof.* Basic inequality, as in [KA-I]: an extendible k-prefix with exactly one extension has exactly one extendible child, so A_{k+1} ≤ 2A_k − E_k for the counts. Dividing by 2^{k+1} gives e_k ≤ 2a_k − 2a_{k+1} for 1 ≤ k < d, and e_d ≤ a_d.

(a) Summing, Σ_{k=1}^{d} e_k ≤ 2a_1 − 2a_d + e_d ≤ 2a_1 − a_d. If |T| ≥ 2, then a_d ≥ 2^{1−d} and the bound is ≤ 2 − 2^{1−d}. If |T| = 1, then e_k = 2^{−k} and the sum is 1 − 2^{−d}, which is smaller. For T = {0^d, 1^d}, e_k = 2^{1−k} and the sum is 2 − 2^{1−d}.

(b) Σ_k λ_k e_k ≤ (1/(d+1))[Σ_{k<d}(2a_k − 2a_{k+1}) + 2a_d] = 2a_1/(d+1). Sharpness follows from (d), or directly from T = {0^d, 1^d}, which gives (1/(d+1))(2 − 2^{2−d}) + 2·2^{1−d}/(d+1) = 2/(d+1).

(c) Run [KA-I]'s proof of Lemma 4 verbatim, with k drawn from λ instead of uniformly. Fix the tape and the all-yes table, and let T be the set of tags whose completions pass. Then Pr_{k,u}[exactly one tag of R_u passes] = Σ λ_k e_k(T) ≤ 2/(d+1) by (b). After the m single-position replacements the same test is the success event on table (k, u), so its probability is at least 2/(d+1) + ε. Hence the m expected changes sum to at least ε, and one of them is at least ε/m. The rest of the argument (fix everything except that position; nonlive positions do not affect supplied completions) is unchanged. [KA-I] Lemma 5 then runs with K = 2m/ε.

(d) Choose j ∈ {1, ..., d} with Pr[j = 1] = π_1 = 2/(d+1) and Pr[j] = π_j = 1/(d+1) for j ≥ 2. Using ⌈log₂(d+1)⌉ + R bits this can be done within total variation 2^{−R}, and exactly when d+1 is a power of two. Then choose c ∈ {0,1}^{d−j} uniformly and output the affine filter F(t, w) = [t_{j+1..d} = c].

On table (k, u):
- if j ≤ k, the passing tags in R_u are those with t_{1..k} = u and t_{j+1..d} = c. That is one tag if c agrees with u on positions j+1..k, which has probability 2^{j−k}, and no tag otherwise;
- if j > k, at least 2^{j−k} ≥ 2 tags pass.

So the success is s_k = Σ_{j≤k} π_j 2^{j−k}. Then s_1 = π_1 = 2/(d+1) and s_k = s_{k−1}/2 + 1/(d+1) = 2/(d+1) by induction. This was also checked exactly for d ≤ 10 (see Files). The output does not depend on the sources, so every experiment has the same distribution on N and on Y.

(e) For q, b ≥ 1 we have n ≥ d + 1, so p(n) ≤ 2/n ≤ 2/(d+1), and (d) applies. ∎

*Consequences.*
1. Every use of "3/d" in [KA-I] may be replaced by "(2+η)/(d+1)" for any fixed η > 0. For example, §5.1 then needs only C > (2+η)·3/c in place of C > 9/c.
2. No argument that sees only the final tables can work at or below 2/(d+1).

**Status:** proved; finite parts machine-checked.
**Credit:** [KA-I] Lemmas 3–5 and §2. The weighted extremal inequality, the matching oblivious filter and the dead-zone observation are new here.

---

## Result 5. The optimal success of input-oblivious isolation is (1 + o(1))/ln N

An *oblivious isolator* on a universe of size N (= 2^n assignments) is a probability distribution μ on subsets F of the universe, chosen without looking at the input. Valiant–Vazirani hashing is of this kind. Put

  V(N) = sup_μ min_{S ≠ ∅} μ(|F ∩ S| = 1).

**Theorem 5.** For N ≥ 3,

  (1 − 1/ln N) / (ln N + ln ln N) ≤ V(N) ≤ 1 / (ln N − 1/e).

In particular V(2^n) = (log₂ e + o(1))/n, about 1.4427/n.

Hence no input-oblivious pruning procedure, of any size, reaches success (log₂ e + ε)/n on all satisfiable inputs for large n. [KA-I] Theorem 2 requires ω(1/n) from a polynomial-size procedure, which must therefore read its input. On the structured prefix-subcube targets of Result 4 the oblivious value is larger: exactly 2/(d+1) for levels 1..d, and 2/(n+2) for levels 0..n by the same computation.

*Proof.*

Upper bound. The adversary draws y with ln(1/y) uniform on [0, ln N] (density 1/(y ln N) on [1/N, 1]) and puts each element into S independently with probability y.

For a fixed F with |F| = f ≥ 1:

  Pr_S[|F ∩ S| = 1] = E_y[f y (1−y)^{f−1}] = (1/ln N)∫_{1/N}^1 f(1−y)^{f−1} dy = (1/ln N)(1 − 1/N)^f ≤ 1/ln N.

For f = 0 the probability is 0. Also

  Pr[S = ∅] = (1/ln N)∫_{1/N}^1 (1−y)^N y^{−1} dy ≤ (1/ln N)∫_1^N e^{−v} v^{−1} dv ≤ 1/(e ln N).

The payoff at S = ∅ is 0, so for every μ,

  min_{S≠∅} μ(|F∩S| = 1) ≤ E_{S | S≠∅} E_F[...] ≤ (1/ln N) / (1 − 1/(e ln N)) = 1/(ln N − 1/e).

Lower bound. The isolator draws y with density 1/(yZ) on [a, 1], where Z = ln(1/a), and includes each element independently with probability y. For |S| = s ≥ 1:

  μ(|F∩S| = 1) = (1/Z)∫_a^1 s(1−y)^{s−1} dy = (1−a)^s/Z ≥ (1 − Na)/Z.

Take a = 1/(N ln N). ∎

**Status:** proved.
**Credit:** [KA-I] (the question of how far beyond Θ(1/n) isolation can go, and the black-box limitations it cites from Dell–Kabanets–van Melkebeek–Watanabe). The exact constant is, to our knowledge, new. Classical: Valiant–Vazirani.

---

## Result 6. Where ETH-false already gives the conclusion of [KA-I] Theorem 2

**Proposition 6.** Deterministic, uniform satisfiability for circuits with q inputs and s gates runs in time s^{O(1)} 2^{o(q)} whenever s ≤ q·g(q) with g(q) = o(√log q / log log q).

So [KA-I] Theorem 2 has content only for circuits with s ≥ Ω(q√log q / log log q) gates. In that regime the implication is new, and it remains conditional.

*Proof.* The Tseitin encoding gives a 3-CNF with q + s variables and O(s) clauses that is equisatisfiable with the circuit. The ETH-false algorithm (deterministic #3-SAT in (n+m)^{O(1)} 2^{O(n log log n/√log n)}) runs in time s^{O(1)} 2^{O((q+s) log log(q+s)/√log(q+s))}. For s ≤ q·g(q) the exponent is O(q(1 + g(q)) log log q/√log q) = o(q). ∎

**Status:** proved (minor).
**Credit:** [KA-I] Theorem 2 and its remark on 3-SAT. Cited result: ETH is false (OpenAI, 2026-10-25, deterministic #k-SAT in 2^{O_k(n log log n / √log n)}).

---

## Result 7. Audit of the source theorems used

I re-derived the following steps of [KA-C] and [KA-I] and found **no error**:

- [KA-C]
  - Lemma 3 (greedy column choice; collision charging).
  - Corollary 4 (needs K > (b−1)², which holds when K ≥ b²).
  - Corollary 5 (average image size (b+1)/2 forces rank h, and a value hit by more than Q/2 sets).
  - §3 (every call deletes at least one string; the true vector is H·prefix(y\*)).
  - §4.1–4.3. The census level satisfies r ≤ j ≤ k and B ≤ |A_j| < 2B; the restriction count is at most k² ≤ N² ≤ 2^{r−1}; the selector arithmetic (k − r) + (r − 1) = k − 1 holds; satisfiability is preserved.
  - Corollary 6, the (2)⇒(3)⇒list part, including the Sauer–Shelah count.
  - Theorem 7. The deletion potential 2^b Δ^{2D}; the identity Δ_i = Δ(1 − ℓ_i); the stopping state ℓ_i ∈ {1} ∪ [0, 1/(2D)]; the residual h_s − P h_s being sign-consistent and orthogonal to col(U); the count 2D + 2D²(D+t) < 8(D+2)³ ≤ m.
- [KA-I]
  - Lemma 3.
  - Lemma 4 (hybrid sum, and the independence of supplied completions from the open source).
  - Lemma 5 (mean factor M − U(p₊ − p₋) + p₋ < M − 1; a pair with no-score at most yes-score has weight at least M^j).
  - §4.2 (Valiant–Vazirani with Toeplitz hashing; (13/16)^{6(s+1)} < 2^{−s}).
  - The affine structure of the final tables when b = d.
  - §5.1–5.2 (parameter arithmetic).

Imprecisions, none affecting correctness:
1. [KA-I] Lemma 3's constant 2 can be replaced by 2 − 2^{1−d}, and Lemma 4's threshold 3/d by (2+η)/(d+1). The latter is optimal for the method (Result 4).
2. [KA-C] §6 writes (Δ/Δ_i)^{2D} > (1 + 1/(2D))^{2D}. The ratio actually exceeds 2D/(2D−1), so the bound is valid but slightly loose.
3. In [KA-I] the oblivious and hashing steps use non-dyadic probabilities. A procedure with uniform random bits realizes them only up to 2^{−R}, which only matters at exact thresholds (Result 4(d)).

Not audited: [KA-I] Theorem 8 (oracle constructions) and §6 (intermediate rates).

**Status:** audit complete for the parts listed.

---

## Ranking

1. **Result 3** (subspace, variety, zero-test, parity and determinantal reductions imply P = NP, in every characteristic). This is the broadest new statement. It extends Kanat's one-unknown-threshold theorem to the algebraic world, including char p, where his method does not apply, and it crosses with our deg₂[rank ≤ r].
2. **Result 1** (sequential comparability at any polynomial arity is equivalent to P = NP). It identifies the minimal elimination structure that Kanat's Theorem 2 needs.
3. **Result 4** (exact threshold 2/(d+1) of the tag hybrid, the matching oblivious affine filter, and the dead zone). This is a sharp limitation of the [KA-I] method.
4. **Result 5** (optimal oblivious isolation is (1 + o(1))/ln N, about 1.4427/n).
5. **Result 2** (threshold dimension and Littlestone dimension criterion). This is the general frame behind Results 1 and 3.
6. **Result 7** (audit: no errors found in the checked parts).
7. **Result 6** (the ETH-false regime of [KA-I] Theorem 2; minor).

## Open questions

1. **Zero sets of unbounded degree.** Does SAT(φ) ⇔ det A_n(f(φ)) = 0 imply P = NP? The degree grows, so Theorem 3 does not apply, and our exact deg₂ for singularity shows the parity route fails too.
2. **Intersections of two halfspaces.** Is SAT ≤ (intersection of two unknown halfspaces) enough for P = NP? Theorem 2 fails (infinite threshold dimension), and Kanat's Walsh residual argument is for one halfspace.
3. **The dead zone.** Does success c/n for some c ∈ (log₂ e, 2] on all satisfiable inputs imply any circuit upper bound? Result 4 shows the tag hybrid cannot help, and Result 5 shows the guarantee is not achievable obliviously.
4. **Logspace analogue.** If REACH is sequentially comparable by a logspace algorithm, is L = NL? NL = UL (Hoza) makes the unique-projection promise natural for paths. The obstacle is that the listing algorithm stores polynomially many candidates.
5. **Membership comparability at arity n^ε.** Sequential comparability needs only polynomial arity (Result 1). Is O(n^ε)-membership comparability of SAT also equivalent to P = NP?
6. **Oblivious isolation for affine targets.** What is the exact optimum? Prefix subcubes give 2/(d+1); the value for all affine subspaces is between Θ(1/n) and that.

