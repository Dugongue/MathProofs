# The parameterised and fine-grained landscape of word equations after "Word equation is in XP"

Status: Informal, for review.

## Summary

Kumabe and Uezato (hexagon:2612.03778) prove that a word equation U = V of length n with k distinct variables can be solved deterministically in time n^{k^{O(k)}}. So Word Equation is in XP for the parameter k. The source paper states that its proof of Theorem 1 was generated and simplified by an AI system (GPT-6.3 Astra). This note places that result in the parameterised and fine-grained landscape. (i) We give a self-contained FPT reduction showing that the problem is W[1]-hard already when one side is a constant binary word, even for the larger parameter |U|. So the problem is not FPT unless FPT = W[1]. Fernau, Schmid and Villanger proved W[1]-hardness in k over five letters. (ii) The reduction is economical: k = O(|E(H)|) from partitioned subgraph isomorphism. This gives the strongest fine-grained lower bound we can state honestly once ETH is known to be false. That bound is conditional on a named subgraph-isomorphism hypothesis, not on ETH. (iii) Every step of the Kumabe–Uezato algorithm can be carried out in nondeterministic logarithmic space. So for each fixed k the problem lies in NL = UL ⊆ AC¹. More precisely it lies in NSPACE(k^{O(k)} log n), so it is not P-complete unless P = NL. For SLP-compressed inputs it is in nondeterministic linear space. (iv) We map the other natural parameters: alphabet size, occurrences per variable, solution length, constant-block length, and the constant side, with compressed inputs and counting included. The results are FPT, XP, W[1]-hard or para-NP-hard, as the table shows.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Word Equation with V ∈ {0,1}* (one side constant, binary) is W[1]-hard parameterised by \|U\|. Hence it is W[1]-hard parameterised by k and by the number of variable occurrences, under FPT many-one reductions from k-Clique, with \|U\| = O(k²) | PROVED (self-contained; W[1]-hardness in k over five letters is due to Fernau–Schmid–Villanger) |
| 2 | Fine-grained transfer: an f(k)·n^{o(k/log k)} algorithm, even for the one-side-constant binary case, would give the same bound for Partitioned Subgraph Isomorphism with k = \|E(H)\|. An f(k)·n^{o(√k)} algorithm would give an f(k)·N^{o(k)} algorithm for k-Clique | PROVED (as reductions; the lower bounds are conditional on the named hypotheses, not on ETH) |
| 3 | For every fixed k, Word Equation ∈ NL = UL ⊆ AC¹. Uniformly it lies in NSPACE(k^{O(k)} log n), i.e. in XNL. Hence it is not P-complete under logspace reductions unless P = NL | PROVED MODULO Theorem 1 of hexagon:2612.03778 (its algorithm and lemmas), Reingold, Hoza |
| 4 | SLP-compressed equations of size s with k variables: in NSPACE(k^{O(k)} s), linear nondeterministic space for fixed k. NP-hard even over a unary alphabet with one side constant. Unary compressed is NP-complete and FPT in k. Compressed one-side-constant is NP-complete | PROVED MODULO Theorem 1 (first claim), Lueker, Lenstra–Kannan, polynomial-time compressed equality |
| 5 | One side constant: time n^{O(k)}, space O(k log n) (so in XL and in L for fixed k), membership in W[P], counting in FL for fixed k. With 1 this makes the problem XP-tight in the class sense (W[1]-hard and n^{O(k)}) | PROVED |
| 6 | Unary alphabet: Word Equation ∈ NL (= UL) for unbounded k. Binary: NP-hard and W[1]-hard in k | PROVED |
| 7 | Para-NP-hardness: NP-hard with one side constant, binary alphabet, every variable occurring exactly 3 times and every solution having all values of length ≤ 1. Also NP-hard two-sided with all constant blocks of length ≤ 3. Counting solutions is #P-complete already for quadratic one-side-constant binary equations | PROVED (the decision hardness is folklore-style; we do not claim priority) |
| 8 | FPT for k + ℓ, where ℓ bounds the length of every variable value (ℓ in unary): time (ℓ+1)^k·poly(n, ℓ) | PROVED (from length-prescribed solving) |
| 9 | Not para-NP-hard in k unless P = NP. Quasi-polynomial time for k ≤ c·log log n / log log log n, so not NP-hard in that range unless NP ⊆ QP. Sublinear nondeterministic space for k ≤ c·log n / log log n | PROVED MODULO Theorem 1 |
| 10 | If every satisfiable equation with k variables has a solution with all values of length ≤ n^{f(k)}, then Word Equation ∈ W[P]. The problem would then sit between W[1] and W[P] | PROVED (conditional theorem; the hypothesis is open) |
| 11 | Remaining gap: upper exponent k^{O(k)} (general) and O(k) (one side constant), against conditional lower exponent Ω(k/log k) | OPEN |

## Conventions

A word equation is U = V with U, V ∈ (Σ ∪ X)*. A solution is a morphism h fixing Σ with h(U) = h(V); empty values are allowed. n = |U| + |V| and k = |X|. "One side constant" means V ∈ Σ*; this is pattern matching with variables. The ETH status: by the deterministic #k-SAT algorithm in time 2^{O(n log log n / √log n)} (OpenAI, October 2026), the Exponential Time Hypothesis is false. Every lower bound of the form "no n^{o(k)} algorithm unless ETH fails" is therefore void as stated. Below we state each fine-grained bound as a reduction from a named problem, and name the hypothesis under which it becomes a lower bound. The ETH-false algorithm does not refute these hypotheses. Encoding a k-Clique or subgraph-isomorphism instance into CNF either uses clauses of width Θ(log N) or introduces Θ(N²) auxiliary variables, and in both cases the #k-SAT algorithm gives nothing below N^{Θ(k)}. Nor does it speed up word equations themselves. No reduction from word equations to SAT with a comparable number of variables is known; word equations are not even known to be in NP.

---

## 1. W[1]-hardness with one side constant, binary alphabet, parameter |U|

### 1.1 A binary encoding lemma

**Lemma 1.1 (binary encoding).** Let Σ = {σ₁, …, σ_s}. Put e(σ_i) := 0^i 11 and extend e to Σ* as a morphism. Given a pattern α ∈ (Σ ∪ X)* and w ∈ Σ*, let α' be obtained by replacing each constant σ_i by 0^i 11 and each variable occurrence x by x 11. Then α' = e(w) has a solution, empty values allowed, if and only if α = w has a solution with all values nonempty. Moreover |α'| ≤ (s+2)|α| and the variables are the same.

*Proof.* In e(w) every 1 belongs to a terminator 11, every code starts with 0, and there is no factor 111. Call a position a boundary if it is 0, |e(w)|, or just after a terminator.

Soundness. Let g solve α' = e(w). We show by induction on the symbols of α that the matched prefix of e(w) ends at a boundary. Suppose position p is a boundary and the next symbol is a constant σ_i. Then 0^i 11 must match at p. The code e(τ) = 0^j 11 starting at p forces i = j, so τ = σ_i and we arrive at the next boundary. Suppose instead the next symbol is a variable x, with g(x) occupying [p, q) and 11 occupying [q, q+2). Since 11 sits at q, q must be the first 1 of a terminator: if it were the second, position q+1 would start a code (a 0) or be the end. Hence q+2 is a boundary. Now q > p, because a boundary p < |e(w)| carries a 0, and p = |e(w)| leaves no room for 11. So g(x)·11 = e(τ₁⋯τ_m) for a unique nonempty τ₁⋯τ_m. Put h(x) := τ₁⋯τ_m. This is well defined because the string g(x) is the same at every occurrence. Then h solves α = w with nonempty values. Completeness: if h solves α = w with nonempty values, let g(x) be e(h(x)) with its final 11 removed. □

### 1.2 The reduction

**Theorem 1.** There is an FPT many-one reduction from k-Clique (graph G on N vertices) to Word Equation over {0,1} with V constant. It produces |U| = O(k²), with 2k + C(k,2) + 1 variables, and output size poly(N). Consequently Word Equation is W[1]-hard parameterised by |U|, by the number of occurrences, and by k, even over a binary alphabet with one side constant. It is not FPT unless FPT = W[1].

*Proof.* Work first over Σ₅ = {0, 1, %, #, $} and give each vertex v a nonempty code c(v) ∈ {0,1}^+, with distinct codes.

Text. Let C := c(v₁) % c(v₂) % ⋯ % c(v_N) %. The vertex region is R_V := % C^{2k+1}. Let D be the concatenation of the records # c(u) $ c(v) # over all ordered pairs (u, v) with uv ∈ E(G). The edge region is R_E := D^{2P+1}, where P = C(k,2). Put T := R_V R_E. Note that R_V contains no #, R_E contains no %, and %% does not occur in R_V.

Pattern. Use clique variables x₁, …, x_k and filler variables z₀, z₁, …. Let U be

z₀ %x₁% z₁ %x₂% z₂ ⋯ %x_k% z_k · #x_{i₁}$x_{j₁}# z_{k+1} ⋯ #x_{i_P}$x_{j_P}# z_{k+P},

where (i₁, j₁), …, (i_P, j_P) list the pairs i < j. So |U| = O(k²), and there are k + (k + P + 1) variables.

Soundness. Let h solve U = T, empty values allowed. A piece %x_i% matches a factor that starts and ends with %. Such a factor lies in R_V, since every % is there. So h(x_i) contains no #. It is nonempty, because %% does not occur. A piece #x_i$x_j# matches a factor beginning with #, which lies in R_E because every # is there. So h(x_i) contains no %. Hence h(x_i) is %-free and lies between two %'s of R_V, so h(x_i) = c(v) for exactly one vertex v =: φ(i). In the edge piece, h(x_i) is nonempty with first symbol in {0,1}, so the leading # is the opening # of a record # c(a) $ c(b) #. Codes contain neither $ nor #, so h(x_i) = c(a) and h(x_j) = c(b). Hence φ(i)φ(j) ∈ E(G) for all i < j. In particular the φ(i) are pairwise distinct, because G has no loops. So {φ(i)} is a k-clique.

Completeness. Given a clique v₁', …, v_k', set h(x_i) := c(v_i'). Match the i-th vertex piece inside copy 2i of C, and the t-th edge piece inside copy 2t of D. Both orientations of every edge are recorded. The fillers absorb what lies between. Because pieces sit in alternate copies, every filler contains a whole copy of C or D, so every value is nonempty.

Binary. Apply Lemma 1.1 with s = 5. Since the solution above has nonempty values, Lemma 1.1 yields an equivalent instance over {0,1}. Its pattern side has length ≤ 7|U| = O(k²), its variables are the same, and its constant side is e(T). □

Remarks. (a) Fernau, Schmid and Villanger (Theory Comput. Syst. 59, 2016, Theorem 1 and Proposition 1, as quoted in hexagon:2612.03778) proved W[1]-hardness for one side constant, parameterised by k, over five letters. Theorem 1 gives a self-contained proof for the binary alphabet and the larger parameter |U|. It works regardless of the erasing or non-erasing convention, since Lemma 1.1 handles both. We do not claim priority for the reduction technique, which is standard. (b) Since general Word Equation contains the one-side-constant case, Theorem 1 combined with Theorem 1 of hexagon:2612.03778 places Word Equation in XP and makes it W[1]-hard. It has no FPT algorithm, and hence no kernel of any size, unless FPT = W[1].

## 2. Fine-grained transfer without ETH

**Theorem 2.** (a) Partitioned Subgraph Isomorphism (PSI) has as input a pattern graph H without isolated vertices and a host graph G whose vertex set is partitioned into classes V_u, u ∈ V(H). PSI reduces in polynomial time to one-side-constant Word Equation over {0,1} with k = 2|V(H)| + |E(H)| + 1 ≤ 5|E(H)| + 1 variables. (b) Consequently, if one-side-constant binary Word Equation had an f(k)·n^{o(k/log k)} algorithm, then PSI would have an f'(|E(H)|)·N^{o(|E(H)|/log|E(H)|)} algorithm. Likewise an f(k)·n^{o(√k)} algorithm would give an f'(k)·N^{o(k)} algorithm for k-Clique.

*Proof.* (a) Repeat the construction of Theorem 1 with private separators. Use letters %_u for u ∈ V(H) and #_{uw} for uw ∈ E(H), plus $, 0 and 1. The vertex region consists of one block %_u c(v₁) %_u ⋯ %_u per class u, listing V_u, with a spare copy between consecutive pieces. The edge region consists of one block per uw ∈ E(H), listing the records #_{uw} c(a) $ c(b) #_{uw} with a ∈ V_u, b ∈ V_w and ab ∈ E(G). The pattern has the pieces %_u x_u %_u and #_{uw} x_u $ x_w #_{uw}, separated by fillers. The argument of Theorem 1 goes through verbatim. A piece can match only inside the block carrying its private separator, so h(x_u) is the code of some vertex in V_u, and each edge piece certifies an edge of G between the right classes. The variables are the |V(H)| vertex variables and |V(H)| + |E(H)| + 1 fillers. The alphabet now has O(|E(H)|) letters, and Lemma 1.1 makes it binary at a polynomial cost in length, with no change in k. (b) is immediate from (a) and Theorem 1, with k = Θ(|E(H)|) and k = Θ(k_clique²) respectively. □

Status of the hypotheses. Marx (Theory of Computing 2010) showed that PSI has no f(k)·N^{o(k/log k)} algorithm unless ETH fails. Chen et al. showed the analogous statement for k-Clique with N^{o(k)}. ETH is false, so these derivations no longer support the hypotheses. The hypotheses themselves ("PSI has no f(k)·N^{o(k/log k)} algorithm", "Clique has no f(k)·N^{o(k)} algorithm") remain open and unrefuted. Theorem 2 is the strongest lower-bound statement for Word Equation we can make. Unconditionally, only "not FPT unless FPT = W[1]" (Theorem 1) survives, and that statement does not depend on ETH.

The gap. Upper exponents are k^{O(k)} for the general problem (hexagon:2612.03778) and O(k) for one side constant (§5). The lower exponent is Ω(k/log k) under the PSI hypothesis, and it is attained by one-side-constant instances. All known hardness lives in the one-side-constant case, where n^{O(k)} is already the truth up to the log factor. Whether genuinely two-sided equations are harder than n^{O(k)} is open (Question 2).

## 3. Space: fixed-k word equations are in NL

**Theorem 3.** For every k, Word Equation restricted to k variables lies in NL. Uniformly it lies in NSPACE(k^{O(k)}·log n). Consequently, for fixed k:
- it lies in UL, because NL = UL (Hoza, ECCC TR26-323, 2026, with Reinhardt–Allender);
- it lies in AC¹ ⊆ NC², so it is efficiently parallelisable;
- it lies in DSPACE(log² n) (Savitch);
- it is not P-complete under logspace reductions unless P = NL.

*Proof (modulo Theorem 1 of hexagon:2612.03778).* The algorithm Solve of hexagon:2612.03778 (§8) is purely existential: it accepts if and only if some finite sequence of choices leads to an accepting leaf test. Its structure is as follows. Solve(E) accepts iff Short(E, T_start) accepts, or some vertex reachable from an initial vertex in the graph of §7 has an equation F with Short(F, T_core) accepting. Short(E, T) accepts iff, for some nonempty I ⊆ X and some lengths ≤ t_{|I|} on I, either I = X and the lengths pass length-prescribed solving (Lemma 2), or some record of Lemma 13 passes the test of Lemma 14 and Solve(F) accepts on the record's equation F. It suffices to show that every primitive test is in deterministic logspace and every object has an O(log n)-bit name for fixed k. A nondeterministic logspace machine then guesses the sequence of choices and the reachability path vertex by vertex. It never needs to complement a nondeterministic computation.

1. *Numbers.* By (21)–(23) of hexagon:2612.03778, all thresholds t_i, T_start, T_core and lengths are ≤ n^{k^{O(k)}}. So each needs k^{O(k)} log n bits, and there are k^{O(k)} of them per level.
2. *Lemma 2 (prescribed lengths) is in L.* The vertices are the constants and the pairs (X, i), and the edges join equal positions of the two expanded sides. Which vertex sits at a given position is computable in L by prefix sums. The system is unsatisfiable iff some two constant vertices with distinct letters are connected. Undirected connectivity is in L (Reingold 2008), so the test is in L. The same holds for systems, and hence for certificate tests (Lemma 3).
3. *Lemma 11 is in L for fixed k.* It enumerates ordered q-tuples of rows, q = 2(k + 3), which needs O(q log n) bits. Its tests are q×q determinants over Z[z] of degree ≤ qB, with B ≤ poly(n), and coefficients ≤ n². Each coefficient of a determinant is a sum over q! permutations and n^{O(q)} index tuples of products of q integers of O(log n) bits. Such iterated sums of fixed-length products are computable in L. The conditions "coefficient zero" and "ord g ≥ ord h" compare these numbers.
4. *Lemma 13 (records) is in L given the choices.* A record is named by k^{O(k)} integers, each with (n + b)^{O(1)} k^{O(k)} possibilities, so by k^{O(k)} log n bits. Every validity condition (a total preorder, an equivalence relation on tokens, at most K intervals per gap) is a check over polynomially many tuples, using item 3. Each symbol of the record's equation F is computable in L. A token's letter is the index of the first occurrence in its equivalence class, found by testing earlier tokens.
5. *Lemma 14 and the edge test of §7.2.* These guess O(S + kK) integers in ranges of polynomial size and then run one length-prescribed test (Lemma 3), which is in L by item 2.
6. *Reachability.* The graph has n^{k^{O(k)}} vertices, each named by O(k^{O(k)} log n) bits, and edge existence is an NL predicate. Directed reachability is guessed vertex by vertex, storing only the current vertex.
7. *Recursion.* The recursion depth is at most k, and each recursive input has length at most a_k(a_k(m)) = k^{O(k)} m (Lemmas 16 and 18). The machine stores the chain of choices, k levels of k^{O(k)} log n bits each. It reads a symbol of the depth-j equation by recomputing through the chain, a composition of j logspace transducers. This adds O(log n) space per level.

The total space is k^{O(k)}·log n, nondeterministic. The corollaries are standard: NL ⊆ AC¹ (Borodin), NL ⊆ DSPACE(log² n), and P-hardness under logspace reductions would put P in NL. □

Caveat. The proof is an implementation audit of the published algorithm. It inherits any gap in the correctness lemmas of hexagon:2612.03778, which is AI-generated. We checked that every step we use is a finite existential choice plus a test of the kind listed above. We did not re-verify Lemmas 6–10 and 15–17.

**Corollary 3.1 (compressed inputs).** Suppose U and V are given as straight-line programs of total size s, so the expanded length is ≤ 2^s. Then the problem with k variables is in NSPACE(k^{O(k)}·s), which is linear nondeterministic space for fixed k, and hence in DSPACE(k^{O(k)} s²).

*Proof.* Run the machine of Theorem 3 with log n ≤ s. Each input symbol is read by descending the SLP from the root, keeping the current nonterminal and an offset, in O(s) space. □

Uncompressed, Jeż proved membership in nondeterministic space linear in the input bit length for unbounded k. Theorem 3 improves this to O(log n) space for fixed k. Corollary 3.1 gives linear space in the compressed size s for fixed k. We do not claim that PSPACE membership for compressed inputs is new.

## 4. Compressed equations: hardness and the unary case

**Theorem 4.** (a) Compressed Word Equation is NP-hard over a unary alphabet {a}, even with V constant. (b) Unary compressed Word Equation is NP-complete and FPT parameterised by k, in time k^{O(k)} poly(s). (c) Compressed one-side-constant Word Equation (U and V as SLPs) is NP-complete for every alphabet.

*Proof.* Over {a}, a solution exists iff the linear equation Σ_X c_X ℓ_X = d has a solution ℓ ∈ N^X. Here c_X := |U|_X − |V|_X and d := |V|_a − |U|_a. These numbers are computed from the SLPs in polynomial time, by a dynamic programme over nonterminals with numbers of O(s) bits. Conversely, an SLP of size O(log c) generates X^c by repeated squaring. So every instance (c, d) of the problem "is d a nonnegative integer combination of c₁, …, c_k?" arises from U = X₁^{c₁}⋯X_k^{c_k}, V = a^d with SLP size O(Σ log c_i + log d). That problem, with positive c_i and binary encoding, is NP-complete (Lueker 1975). This gives (a). For (b), membership in NP: if both signs occur among the c_X, the nonnegative combinations form the group gcd(c)·Z. (If c_p > 0 > c_q, then −c_p = (|c_q| − 1)c_p + c_p c_q is a nonnegative combination, and similarly −c_q.) So the test is a gcd test. If all c_X ≥ 0, a solution has every ℓ_X ≤ d and can be guessed. FPT: integer programming feasibility in dimension k is solvable in k^{O(k)} poly(s) time (Lenstra 1983; Kannan 1987). (c) NP-hardness follows from (a). For membership, guess ℓ_X ≤ |V| in binary. Compute from the SLP of U the position of the first occurrence of each X in h(U), extract an SLP for the corresponding factor of V, and substitute it for X in the SLP of U. Then test equality with V. Equality of SLP-compressed words is decidable in polynomial time (Plandowski 1994; see also Jeż's fully compressed pattern matching). □

## 5. One side constant

**Theorem 5.** Let V ∈ Σ* and U have k variables, all occurring.
(a) Solvability is decidable in time n^{O(k)} and space O(k log n). So the problem lies in XL, and in L for each fixed k.
(b) It lies in W[P].
(c) For fixed k, the number of solutions is computable in FL.
(d) With Theorem 1, the problem is XP-tight in the class sense: it is solvable in n^{O(k)} and W[1]-hard in k.

*Proof.* Every value has length ≤ |V|. Enumerate the length vectors in {0, …, |V|}^k with O(k log n) bits. For each, the value of X is the factor of V at the offset of the first occurrence of X. Equality of h(U) and V is then checked position by position with logspace arithmetic. (b) A nondeterministic machine guesses k⌈log(n+1)⌉ bits and verifies in polynomial time, which is the W[P] form. (c) Each length vector determines at most one solution, so the count is the number of accepted vectors, a logspace-countable quantity for fixed k. □

The one-side-constant problem is the source of every known hardness result. Theorem 5 shows it is "only" n^{O(k)}. So the question raised by the k^{O(k)} exponent of hexagon:2612.03778 concerns genuinely two-sided equations.

## 6. Alphabet size

**Theorem 6.** (a) If |Σ| = 1, Word Equation is in NL (= UL) for unbounded k. (b) If |Σ| ≥ 2, it is NP-hard and W[1]-hard in k (Theorem 1).

*Proof of (a).* With Σ = {a} the equation is Σ c_X ℓ_X = d with |c_X|, |d| ≤ n, all computable in L. If all c_X = 0, test d = 0. If both signs occur, test gcd(c) | d (see the proof of Theorem 4). The gcd of numbers of O(log n) bits is computable in L by iterated Euclid with two registers. If all c_X ≥ 0, not all zero, test d ≥ 0 and the reachability of d from 0 in the graph on {0, …, d} with edges j → j + c_X. That is an NL problem. The all-nonpositive case is symmetric. □

So over one letter the parameter k is irrelevant, and from two letters on it is the only known source of tractability.

## 7. Para-NP-hardness for other parameters

**Theorem 7.** (a) Word Equation is NP-hard even when V is constant, Σ = {a, #}, every variable occurs exactly 3 times, and every solution has all values of length ≤ 1. (b) It is NP-hard even when all constant blocks on both sides have length ≤ 3, over a binary alphabet. (c) Counting solutions is #P-complete even for one-side-constant binary equations in which every variable occurs exactly twice (quadratic equations).

*Proof.* (a) Reduce from Exact Cover by 3-Sets: universe {1, …, 3q}, sets S₁, …, S_r, and every element in some set (otherwise output a fixed unsolvable instance). Take one variable y_j per set. Let G_i be the concatenation of the y_j with i ∈ S_j, and put U := G₁ # G₂ # ⋯ # G_{3q} and V := a (# a)^{3q−1}. Each y_j occurs once in each of three gaps. The # counts of the two sides agree only if no value contains #, so every value lies in a*. Then gap i contributes the sum of the lengths of its y_j, and this sum must be 1. So the values are in {ε, a}, and the y_j with value a form an exact cover. Conversely, an exact cover gives a solution. The correspondence is a bijection.
(b) Replace V by w₁ # w₂ # ⋯ # w_{3q} with fresh variables, and add the equations w_i = a. Combine the system into one equation by balanced nesting of the classical identity: U₁ a U₂ U₁ # U₂ = V₁ a V₂ V₁ # V₂ holds iff U₁ = V₁ and U₂ = V₂. (Lengths force |U₁U₂| = |V₁V₂|. Splitting the common word at its midpoint gives U₁ a U₂ = V₁ a V₂ and U₁ # U₂ = V₁ # V₂. If |U₁| < |V₁|, write V₁ = U₁ a t. Then U₂ = t a V₂, and the second equation compares # with a at position |U₁|, a contradiction.) Nesting multiplies the size by O(number of equations) and creates interior blocks of the form end(U₁)·letter·start(U₂). Every piece starts and ends with a variable or with a block of length ≤ 1, so blocks have length ≤ 3.
(c) In the construction of (a), use a graph instead of a 3-uniform hypergraph: one variable y_e per edge, a gap per vertex, and V := a(# a)^{|V(G)|−1}. Solutions are in bijection with perfect matchings, which are #P-complete to count even in bipartite graphs (Valiant 1979). Membership in #P holds because values have length ≤ |V|. □

Consequences for parameters. The number of occurrences per variable is para-NP-hard (at 3, and at 2 by the NP-hardness of quadratic equations, Diekert–Robson). So are alphabet size (at 2), solution length (at 1) and maximum constant-block length (at 3). So the parameters "solution length" and "constant-block length" give FPT results only together with k (Theorem 8; Question 4).

## 8. FPT for k plus solution length

**Theorem 8.** Deciding whether U = V has a solution with |h(X)| ≤ ℓ for all X, with ℓ in unary, takes time (ℓ+1)^k·poly(n, ℓ).

*Proof.* Enumerate the length vectors and apply length-prescribed solving (Lemma 2 of hexagon:2612.03778, after Plandowski–Rytter). Its cost is polynomial in n and in the sum of the expanded lengths, which is ≤ nℓ. □

With Theorem 7(a), the parameter ℓ alone is para-NP-hard, and k alone is W[1]-hard. Their combination is FPT.

## 9. Structural corollaries of the XP bound

**Theorem 9.** (a) Word Equation is not para-NP-hard in k unless P = NP. (b) For k ≤ c·log log n / log log log n, with c small enough, the time n^{k^{O(k)}} is 2^{(log n)^{O(1)}}. So the restriction to this range is in QP and is not NP-hard unless NP ⊆ QP. (c) For k ≤ c·log n / log log n, Theorem 3 gives nondeterministic space k^{O(k)} log n = o(n).

*Proof.* (a) For each fixed k the problem is in P. (b) k^{Ck} ≤ (log n)^{O(1)} iff Ck log k = O(log log n), which holds in the stated range. (c) Similarly. □

## 10. A conditional route to W[P]

**Theorem 10.** Suppose there is a computable f such that every satisfiable equation with k variables has a solution with all values of length ≤ n^{f(k)}. Then Word Equation ∈ W[P], and its parameterised complexity lies between W[1] and W[P].

*Proof.* Guess the k lengths, k·f(k)·⌈log(n+1)⌉ bits in all. Then decide the existence of a solution with these lengths in time polynomial in n and in the bit length of the lengths, by Plandowski–Rytter (ICALP 1998, Theorem 3). That algorithm works with lengths given in binary. □

This is the fixed-parameter analogue of the classical route to NP: singly exponential minimal solutions would imply NP membership. Theorem 1 of hexagon:2612.03778 does not supply the hypothesis. Its straight-line program output can encode words of length exponential in its size, and the composed morphisms along a path of the graph of §7 can double lengths at each step. The question is how long minimal solutions can be for fixed k.

---

## Relation to earlier entries in this collection

- *WordEquationConstraintThresholds* (companion crossover with the same source). Its threshold table lists "no constraints: XP for every k". To that row add: W[1]-hard (Theorem 1), in NL for fixed k (Theorem 3), and n^{O(k)} with one side constant (Theorem 5).
- *DefectOrderLaw / ComplexityPhaseDiagrams.* One-side-constant word equations are a further XP-tight family: n^{O(k)} and W[1]-hard. They sit outside the algebraic families listed there. The general problem is the first family we know of in which the XP exponent (k^{O(k)}) and the W[1]-hardness are separated by an exponential gap. Whether it is XP-tight is Question 2.
- *ETH-false engine mining.* No change. The #k-SAT algorithm gives no speed-up for word equations or for the source problems of Theorem 2 (see Conventions).
- *BilinearReadOutIgnitionLaw, Clifford gluing, ExistentialTransmissionTheorem.* No change. Those entries concern constrained or group variants. The unconstrained fixed-k problem is now in NL.

## Open questions

1. Is Word Equation in W[P], or even in W[1]? By Theorem 10, it suffices that minimal solutions for fixed k have length n^{f(k)}. Is the one-side-constant case in W[1]?
2. Is there an n^{poly(k)} or n^{O(k)} algorithm for two-sided equations? Is there any lower bound for two-sided equations beyond the one-side-constant bound n^{Ω(k/log k)} of Theorem 2, which is conditional on the PSI hypothesis?
3. For fixed k, is Word Equation in L? Is it NL-hard for some fixed k? Is the one-variable case in L?
4. Is Word Equation FPT for the combined parameter k + (maximum constant-block length)? The local repetition bound of hexagon:2612.03778 is stated relative to constant-block lengths, which suggests this parameter.
5. Compressed inputs over a binary alphabet with fixed k: is the problem in P, or NP-hard for some fixed k (para-NP-hard)? The unary case is FPT (Theorem 4).
6. Counting: is counting solutions of bounded total length #W[1]-hard in k? For fixed k, is counting solutions with total length ≤ T, with T in binary, polynomial? It is in the unary-alphabet case, by Barvinok's algorithm.
7. With one side constant, is the problem FPT in |V| alone?

## Credits

- S. Kumabe and Y. Uezato, *Word equation is in XP*, hexagon:2612.03778 (Theorem 1 and its algorithm, Lemmas 2, 11, 13–18). The source paper states that GPT-6.3 Astra generated and simplified the proof of Theorem 1 and wrote the manuscript. Theorems 3 and 9 and Corollary 3.1 depend on its correctness.
- H. Fernau, M. L. Schmid, Y. Villanger, *On the parameterised complexity of string morphism problems*, Theory Comput. Syst. 59 (2016): W[1]-hardness with one side constant, parameter k.
- D. Marx, *Can you beat treewidth?*, Theory of Computing 6 (2010): PSI lower bound under ETH. J. Chen et al.: the clique lower bound under ETH.
- O. Reingold, *Undirected connectivity in log-space*, JACM 2008. W. Hoza, *NL = UL*, ECCC TR26-323 (2026). K. Reinhardt and E. Allender (2000). A. Borodin (1977). W. Savitch (1970).
- W. Plandowski and W. Rytter, ICALP 1998 (length-prescribed solving with binary lengths). W. Plandowski, compressed equality (1994). A. Jeż, recompression and nondeterministic linear space (JCSS 2022).
- G. S. Lueker (1975), NP-completeness of the integer knapsack equation. H. W. Lenstra (1983) and R. Kannan (1987), integer programming in fixed dimension. L. G. Valiant (1979), #P-completeness of the permanent / perfect matchings. V. Diekert and J. M. Robson, quadratic word equations.
- ETH status: the deterministic #k-SAT algorithm in time 2^{O(n log log n/√log n)} (OpenAI, October 2026) refutes ETH. It is cited here only to explain which lower bounds survive.
