# Optimal codes for structures up to symmetry: tensors, algebras, matrix tuples, graphs

Sources crossed, both by Max Kanat-Alexander with GPT-6 ("Astra"), 2026-12-17, posted at https://mkanat.github.io/axioms/complexity/ :

- [AG] *Optimal Graph Codes from 28 to 100 Million Vertices* (page `adaptive_graphs.html`).
- [CS] *How Many Bits Can CLIQUE Forget?* (page `clique_savings.html`).

Our side: tensor isomorphism and GL x GL x GL orbit theory, matrix-space and bilinear-map structure, and the approximate-colouring hardness as cited.

Conventions. log means log2. A finite group G acts on a finite set X with |X| = 2^M. U is the number of orbits, and L = 2^M/|G| is the "names" lower bound, so U ≥ L. Put δ = U/L − 1. A **message code** sends P messages, and each message must survive any group element, so P ≤ U. A **storage code** maps X into [C] so that the decoder returns an element of the right orbit, so C ≥ U. The **whole-bit limits** are the largest message length ⌊log U⌋ and the smallest storage length ⌈log U⌉. Running time plays no part in these limits unless stated.

---

## Result 1. The whole-bit formula for an arbitrary group, with the power-of-two case

**Statement.** Let a finite group G act on X with |X| = 2^M. Assume some non-identity element fixes a point, which holds for any action by coordinate permutations or linear maps because the zero string is fixed. Put b_G = ⌊log L⌋. Then:

(i) ⌊log U⌋ ≥ b_G, and ⌈log U⌉ ≥ b_G + 1.

(ii) The whole-bit limits are exactly (b_G, b_G + 1) if and only if log(1+δ) < 1 − θ, where θ = log L − b_G ∈ [0,1).

(iii) If |G| is not a power of two, then b_G = M − ⌊log|G|⌋ − 1. This is the formula of [AG] Theorem 1. If |G| = 2^s, then b_G = M − s, which is one more than the formula of [AG] gives.

**Proof.** By Burnside, U = (1/|G|) Σ_g |Fix g| = L + (1/|G|) Σ_{g≠1} |Fix g| > L.

(i) Since U > L ≥ 2^{b_G}, we get ⌊log U⌋ ≥ b_G. If L is not a power of two, then L > 2^{b_G}. If L = 2^{b_G}, then U > L. Either way U > 2^{b_G}, so ⌈log U⌉ ≥ b_G + 1.

(ii) By (i), the limits equal (b_G, b_G+1) exactly when U < 2^{b_G+1}. That is, L(1+δ) < 2^{b_G+1}, which is log(1+δ) < 1 − θ.

(iii) If |G| = 2^s, then log L = M − s is an integer. Otherwise ⌊M − log|G|⌋ = M − ⌈log|G|⌉ = M − ⌊log|G|⌋ − 1. ∎

**Examples, computed exactly.**
- Digraphs on 2 vertices: G = S_2, U = 3. The limits are (1, 2) = (b_G, b_G+1), while the [AG]-shaped formula gives 0.
- 2x2 binary matrices up to row and column permutations: |G| = 4, U = 7. The limits are (2, 3) = (b_G, b_G+1), while the [AG]-shaped formula gives 1.

**Status:** proved.
**Credit:** generalises the counting paragraph of [AG] §1.

---

## Result 2. Unlabelled graphs: the true whole-bit limits for every n ≤ 10^6

**Statement.** Let g_n be the number of unlabelled graphs on n vertices. Let M = C(n,2) and b = M − ⌊log n!⌋ − 1.

(a) For every 10 ≤ n ≤ 1,000,000 the whole-bit limits are exactly b message bits and b+1 storage bits. This holds information-theoretically.

(b) For every n ≤ 9 the limits differ from (b, b+1):

| n | b | msg = ⌊log g_n⌋ | storage = ⌈log g_n⌉ |
|---|---|---|---|
| 1 | 0 | 0 | 0 |
| 2 | 0 | 1 | 1 |
| 3 | 0 | 2 | 2 |
| 4 | 1 | 3 | 4 |
| 5 | 3 | 5 | 6 |
| 6 | 5 | 7 | 8 |
| 7 | 8 | 10 | 11 |
| 8 | 12 | 13 | 14 |
| 9 | 17 | 18 | 19 |

(c) For every n ≥ 3, the limits equal (b, b+1) if and only if frac(log n!) > log(1 + δ_n). Here n(n−1)2^{1−n} ≤ δ_n ≤ y²/(1−y), with y = n·2^{−(n−2)/4} and n ≥ 25. So a statement like [AG] Theorem 1 for *all* n would need control of frac(log n!) at scale n²2^{−n}, and no such result is known.

Consequences:
- The [AG] cutoff at 28 is an artefact of that paper's method. The phenomenon starts at n = 10.
- For 10 ≤ n ≤ 27 the optimum is (b, b+1), attained trivially at each fixed n.
- Part (a) confirms the counting content of [AG] Theorem 1 independently up to 10^6, without using the [AG] codes.

**Proof.**

(c) Let σ ∈ S_n move m points, and let c(σ) be the number of its cycles on pairs.
- An unordered pair fixed by σ either has both points fixed or is swapped by σ. So at least C(n,2) − C(n−m,2) − m/2 = m(2n−m−2)/2 pairs are moved.
- Every moved pair lies in a cycle of length at least 2, so M − c(σ) ≥ m(2n−m−2)/4 ≥ m(n−2)/4.
- At most n^m permutations move exactly m points.

Hence δ_n = Σ_{σ≠1} 2^{c(σ)−M} ≤ Σ_{m≥2} y^m = y²/(1−y).

For the lower bound, a transposition fixes 2^{M−(n−2)} graphs, and there are C(n,2) transpositions, which gives δ_n ≥ n(n−1)2^{1−n}.

By Result 1(ii), with 1 − θ = frac(log n!) for n ≥ 3 (n! is not a power of two), the limits are (b, b+1) if and only if log(1+δ_n) < frac(log n!).

(a), n ≤ 45: g_n is computed exactly by the cycle index, n!·g_n = Σ_{λ⊢n} (n!/z_λ) 2^{c(λ)}, with c(λ) = Σ_i ⌊λ_i/2⌋ + Σ_{i<j} gcd(λ_i, λ_j). The comparison 2^b ≤ g_n < 2^{b+1} is done in exact integers. The computation reproduces the known values g_4 = 11, g_5 = 34, g_6 = 156 and g_10 = 12005168. It gives (b, b+1) for 10 ≤ n ≤ 70 and the table in (b) for n ≤ 9.

(a), 46 ≤ n ≤ 10^6: y < 1/2, so δ_n < 2y² = 2n²2^{−(n−2)/2}. Let k = ⌊log n!⌋. An exact integer check shows that n! − 2^k ≥ 2^e, where e = k − ⌊(n−2)/2⌋ + 1 + ⌈2 log n⌉. Equivalently, the second-highest set bit of n! lies at position ≥ e. The smallest slack is 7 bit positions, at n = 47. Hence n!/2^k − 1 ≥ 2n²2^{−(n−2)/2} > δ_n. The condition in (c) is n!/2^k > 1 + δ_n, so (c) gives (b, b+1). ∎

**Status:** proved, computer-assisted with exact integer arithmetic.
**Credit:** [AG] for the problem and the (b, b+1) formula. Pólya and Harary–Palmer for the cycle index.

---

## Result 3. Other structures with S_n symmetry: exceptional sets in computed ranges

**Statement.** These were computed by exact cycle-index counts. They list the sizes n where the whole-bit limits differ from (b_G, b_G+1) of Result 1.

| structure | group | range checked | exceptional n |
|---|---|---|---|
| digraphs (no loops), M = n(n−1) | S_n | 1–40 | 1, 3 |
| tournaments, M = C(n,2) | S_n | 1–45 | 1, 2, 3, 4 |
| 3-uniform hypergraphs, M = C(n,3) | S_n | 1–22 | 1–6 |
| n x n binary matrices up to row and column permutations, M = n² | S_n x S_n | 1–18 | 1, 3, 4, 5, 7 |

The counts reproduce known values: 16 digraphs on 3 vertices, 4 and 12 tournaments on 4 and 5 vertices, 2136 3-graphs on 6 vertices, and 7 classes of 2x2 matrices.

The bipartite family is not monotone: it satisfies the formula at n = 6 and fails at n = 7. There frac(log (7!)²) = 0.598 while log(U/L) = 0.602.

For every one of these families, the large-n behaviour reduces, as in Result 2(c), to a Diophantine condition on frac(log |G_n|). For S_n-type groups that fractional part is erratic.

**Status:** computed exactly. No large-n tail is claimed for these families.
**Credit:** [AG] (question); classical cycle-index counting.

---

## Result 4. A whole-bit theorem for GL-type symmetry

This is where GL-symmetry differs from permutation symmetry. Here log|G_n| has a *convergent* fractional part, so the whole-bit limits become closed forms for **all** large n, with no Diophantine proviso.

**Notation.**
- γ_n = |GL_n(F_2)| = 2^{n²} φ_n, where φ_n = Π_{i≤n}(1−2^{−i}).
- c_n = −log φ_n. This increases to c = 1.791916824…
- For A ∈ GL_n(F_2), d(A) = n − max_{λ∈F̄_2} dim ker(A − λ), the distance of A from the scalars.

**Lemma 4.1 (flag lemma).** Let A ∈ GL(X) and Y ∈ GL(W) over a field F. Then dim Fix(A⊗Y) ≤ dim W · (dim X − d(A)).

*Proof.*
- Dimensions of fixed spaces do not change under field extension, so assume F is algebraically closed.
- Take a basis w_1, …, w_N of W in which Y is upper triangular with diagonal μ_1, …, μ_N, all nonzero.
- The subspaces X⊗span(w_1..w_j) are (A⊗Y)-stable. On the j-th quotient, which is isomorphic to X, the map A⊗Y acts as μ_j A.
- If T stabilises S ≤ V, then dim ker(T−1) ≤ dim ker(T−1)|_S + dim ker(T−1)|_{V/S}.
- Summing over the flag gives dim Fix ≤ Σ_j dim ker(μ_j A − 1) ≤ N·max_λ dim ker(A−λ). ∎

**Lemma 4.2.** If d(A) < n/2, then A = I + R with rank R = d(A). Moreover, for n ≥ 3, d(A) ≤ 1 if and only if A is the identity or a transvection. There are exactly (2^n−1)(2^{n−1}−1) transvections.

*Proof.*
- Some eigenvalue λ has geometric multiplicity n − d > n/2.
- Frobenius preserves geometric multiplicities. A second eigenvalue σ(λ) ≠ λ would push the total above n, so λ ∈ F_2^× = {1}.
- For d = 1, write R = vw^T, which is unique over F_2. Then I + vw^T is invertible exactly when w^T v = 0. ∎

**Lemma 4.3.** Let N_n(r) be the number of n x n matrices of rank r. Then N_n(r) = Π_{i<r}(2^n−2^i)²/(2^r−2^i) ≤ 2^{2nr−r²}/φ_∞, with φ_∞ = 0.288788….

Let S_n(D) = #{A : d(A) ≤ D}. For D < n/2,

S_n(D) ≤ 1 + (2^n−1)(2^{n−1}−1) + Σ_{2≤r≤D} N_n(r) ≤ K_n 2^{2nD−D²}, with K_n = 1/(φ_∞(1−2^{−n})).

For every D, S_n(D) ≤ γ_n < 2^{n²}.

*Proof.* The denominator equals 2^{r²}φ_r ≥ 2^{r²}φ_∞. Consecutive terms 2^{2nr−r²} differ by a factor of at least 2^n when 2r ≤ n, which gives the geometric sum. ∎

**Theorem 4.4.** Fix s ≥ 1. For each n, let G_n = GL_n(F_2)^s act linearly on V_n = F_2^{M_n}. Suppose there is κ_n such that, for every g = (g_1..g_s) ≠ 1,

codim Fix(g) ≥ κ_n · max_i d(g_i).

Then:

δ_n ≤ Δ_n := Σ_{D=1}^{n} 2^{−κ_n D} S_n(D)^s.

If κ_n ≥ (2s+1)n, then Δ_n ≤ K_n^s 2^{−n}/(1−2^{−n}) + n 2^{−n²/2}, which tends to 0. Consequently, if s·c is not an integer, then for all sufficiently large n the whole-bit limits are

  messages M_n − s n² + ⌊s c⌋,  storage M_n − s n² + ⌊s c⌋ + 1.

In general, at a given n the limits are (M_n − sn² + ⌊s c_n⌋, +1) whenever log(1+Δ_n) < 1 − frac(s c_n).

*Proof.*
- The hypothesis makes the action faithful: g ≠ 1 forces some d(g_i) ≥ 1, since over F_2 only I is scalar. So L = 2^{M_n}/γ_n^s.
- By Burnside, δ_n = Σ_{g≠1} 2^{−codim Fix g}.
- Group the elements by D = max_i d(g_i). There are at most S_n(D)^s of them, each contributing at most 2^{−κ_n D}.
- For D < n/2, Lemma 4.3 gives a term of at most K_n^s 2^{s(2nD−D²)−κ_n D} ≤ K_n^s 2^{−nD}.
- For D ≥ n/2, a term is at most 2^{sn²−κ_n n/2} ≤ 2^{−n²/2}.
- log L = M_n − s n² + s c_n. Since c_n ↑ c and sc ∉ Z, eventually ⌊s c_n⌋ = ⌊s c⌋ and frac(s c_n) → frac(s c) < 1.
- Result 1(ii) finishes the proof. ∎

**Status:** proved.
**Credit:** the counting frame and the whole-bit question are from [AG]. The flag lemma and the GL-orbit setting come from our tensor-isomorphism and bilinear-map work.

---

## Result 5. Exact whole-bit limits for tensors, algebras and matrix tuples over F_2

**Theorem 5.** Over F_2:

**(T) 3-tensors.** Take n x n x n binary tensors, which are the same as bilinear maps F_2^n x F_2^n → F_2^n, up to GL_n x GL_n x GL_n. For **every n ≥ 4** the whole-bit limits are

  messages n³ − 3n² + 5, storage n³ − 3n² + 6.

For n = 1, 2, 3 they are (1,1), (3,3) and (6,7). The orbit counts are U = 2, 8 and 116, so the formula fails for these n.

**(A) Algebras.** Take n-dimensional algebras over F_2 with an arbitrary bilinear product, up to isomorphism. For every n ≥ 2 the limits are n³ − n² + 1 and n³ − n² + 2.

**(C) Matrix tuples.** Take K-tuples of n x n matrices up to simultaneous conjugation, with K ≥ 3. For every n ≥ 2 the limits are (K−1)n² + 1 and (K−1)n² + 2.

For pairs (K = 2) the same formula holds for 2 ≤ n ≤ 5 by exact count; whether it holds for all n is left open.

**(LR) Left-right action.** Take K-tuples under X_i ↦ A X_i B^{-1}, with K ≥ 5. For all sufficiently large n the limits are (K−2)n² + 3 and (K−2)n² + 4.

**Proof.**

*Hypotheses of Theorem 4.4.* In each case the bound on fixed spaces comes from Lemma 4.1:
- **(T):** Fix(A⊗B⊗C) has dimension ≤ n²(n − d(A)), and symmetrically in B and C. So κ = n² and s = 3.
- **(A):** the action is A^{−T}⊗A^{−T}⊗A. Put A as the first factor; this gives κ = n², s = 1.
- **(C):** Fix = C(A)^K, and dim C(A) = dim Fix(A⊗A^{−T}) ≤ n(n − d(A)). So κ = Kn, s = 1.
- **(LR):** the action is (A⊗B^{−T})^{⊕K}, so κ = Kn and s = 2.

*Constants.*
- c = 1.791916…, so 3c = 5.3757…, c ∈ (1,2) and 2c = 3.5838…. These give the offsets +5, +1 and +3.
- 3c_n ≥ 5 exactly when n ≥ 4, since c_4 = 1.70079. Also 1 ≤ c_n < 2 for all n ≥ 1, and 2c_n ≥ 3 for n ≥ 3.
- The remaining condition is Δ_n < 2^{⌈s c_n⌉ − s c_n} − 1. Its right side is at least 0.54 for (T), at least 0.155 for (A) and (C), and at least 0.33 for (LR).

*(T), n ≥ 8.* By Lemma 4.3 with K_n³ ≤ 42.1, the terms with D < n/2 are at most 42.1·2^{−D(n²−6n+3D)} ≤ 42.1·2^{−19D}. The terms with D ≥ n/2 total at most n·2^{3n²−n³/2} ≤ n2^{−n²}. So Δ_n < 10^{−4}.

*(T), n = 6, 7.* We evaluate Δ_n with the exact value of S_n(1) and exact N_n(r), and use S_n(D) ≤ γ_n for D ≥ n/2. This gives Δ_6 ≤ 0.1373, with the three main terms below. It also gives Δ_7 ≤ 9.2·10^{−4}.
- D=1: 1954³/2^{36} = 0.1086.
- D=2: (1954 + 2,542,806)³/2^{72} = 0.0035.
- D=3: γ_6³/2^{108} = 0.0252.

*(T), n = 4, 5.* The orbit count is computed exactly by Burnside over conjugacy classes of GL_n(F_2):
- Classes are found by complete enumeration of the group. There are 14 classes for n = 4 and 27 for n = 5. A class is identified by the ranks of p(A)^k over irreducible p, which form a complete similarity invariant.
- For each triple of classes, dim ker(A⊗B⊗C − I) is computed over F_2.
- Every class-weighted sum is divisible by γ_n³, which checks the class sizes.
- Result: U_4 = 2,295,780 ∈ [2^{21}, 2^{22}) and U_5 = 42,545,269,434,401,036 ∈ [2^{55}, 2^{56}). These match 64 − 48 + 5 = 21 and 125 − 75 + 5 = 55.

*(A).*
- For n ≥ 5, Δ_n ≤ K_n Σ_D 2^{−D(n²−2n+D)} + n2^{n²−n³/2} < 10^{−4}.
- For n = 2, 3, 4, the bound gives Δ_n ≤ 0.398, 0.044 and 0.0016. The exact counts are U = 52, 801,168 and 915,017,470,109,856, and at n = 5 U = 4,253,801,829,832,359,509,764,613,420,672. All of these agree with n³ − n² + 1.

*(C), K ≥ 3.*
- For n ≥ 5, Δ_n ≤ K_n 2^{−(K−2)n−1}/(1−2^{−n}) + n2^{−n²/2} ≤ 0.06.
- For n = 2, 3, 4 the bound gives at most 0.095, 0.044 and 0.027.
- Exact counts for K = 3: 736, 803,456, 13,967,947,264 and 3,778,240,101,730,304 for n = 2 to 5. All match.

*(LR).* Here Δ_n ≤ K_n² Σ_D 2^{−(K−4)nD} + n 2^{−(K/2−2)n²}, which tends to 0 when K ≥ 5. Theorem 4.4 applies. ∎

**Remark (contrast with Results 2 and 3).**
- For S_n-symmetry, frac(log|G_n|) = frac(log n!) wanders, so exactness at each n is a Diophantine question.
- For GL_n(F_2)-symmetry it converges, so the whole-bit limits are explicit polynomials in n for all large n.
- The same holds over F_{2^e}, after quotienting by the scalar kernel. Over F_q with q odd, the term M_n log q brings back an erratic fractional part.

**Status:** proved. The cases n ≤ 7 are computer-assisted with exact integers, apart from the floating-point evaluation of Δ_6 and Δ_7, which have wide margins.
**Credit:** [AG] for the whole-bit framing and the counting identity P ≤ U ≤ C, U ≥ L. Ours: the GL³ orbit and tensor-isomorphism setting.

---

## Result 6. Barrier: efficient whole-bit-optimal codes for tensors would canonise a constant fraction of tensors

**Theorem 6.** Let a group G act on X with |X| = 2^M. Let b = ⌊log L⌋, θ = log L − b, and δ = U/L − 1.

(i) Let (f, g) be a storage code with C ≤ 2^{b+1} indices. Then κ = g∘f satisfies κ(x) ∈ G·x for every x. In addition, κ is constant on G·x for at least a 2 − 2^{1−θ} fraction of all x ∈ X.

(ii) Let (e, d) be a message code with 2^b messages. Then κ' = e∘d is constant on orbits and maps each orbit to one of its own members, for at least a 2^{−θ} − 2δ fraction of all x.

(iii) For n x n x n tensors over F_2 (n ≥ 4), θ_n = 3c_n − 5 rises from 0.1024 (n=4) to 0.3757…. So for n = 4 the fractions in (i) and (ii) are at least 0.137 and 0.89, and as n → ∞ they tend to **0.4587** and **0.7708**. For algebras the limits are 0.8449 and 0.5774.

Consequently, polynomial-time storage codes of the optimal length n³ − 3n² + 6 for 3-tensors would give:
- a polynomial-time map κ with κ(T) ≅ T for every T, which is a canonical form on at least 45.8% of all tensors (asymptotically);
- an isomorphism test whose "isomorphic" answers are always right, and which is correct on every pair whose first tensor lies in that set.

Efficient message codes within O(1) bits of the optimum would likewise give uncertified canonical forms on a constant fraction of tensors.

**Proof.**

(i)
- Each orbit receives at least one index, and distinct orbits receive disjoint index sets, because g(i) determines the orbit.
- So at most C − U orbits receive two or more indices. These orbits contain at most (C−U)|G| ≤ (2^{b+1} − L)|G| points.
- Dividing by |X| = L|G| gives at most 2^{1−θ} − 1. On every other orbit f is constant, so κ is constant there.

(ii)
- U − L = (1/|G|) Σ_x (|Stab x| − 1) = Σ_O (1 − 1/|Stab_O|) ≥ (1/2)·#{orbits that are not free}. So at most 2δL orbits are not free.
- At least 2^b − 2δL of the message orbits are free, each with |G| points.
- On those orbits, d is constant and equal to m, so κ' = e(m), which lies in the orbit.

(iii) Combine (i) and (ii) with Result 5 and δ_n → 0, using 2 − 2^{1−0.37575} = 0.4587 and 2^{−0.37575} = 0.7708. ∎

**Meaning.**
- For graphs the analogous conclusion is harmless, because Babai, Erdős and Selkow (1980) already canonise almost all graphs in linear time. That fits with [AG] existing.
- For 3-tensors over F_2 we know of no polynomial-time algorithm that canonises a constant fraction of tensors. The average-case algorithms we know of, for the related isometry problem of alternating matrix spaces (Li and Qiao, 2017; Brooksbank, Li, Qiao and Wilson, 2020), run in time q^{O(n)}.
- So an [AG]-type theorem for tensors (efficient and whole-bit optimal) would already solve an open average-case tensor-isomorphism problem.
- The bound in (i) is vacuous for storage length b + 2. The last bit is exactly where the canonical-form power sits.

**Status:** proved, unconditional implication.
**Credit:** [AG] (message and storage codes, "no isomorphism procedure needed" remark in §8). Ours: the tensor-isomorphism and GL³-orbit programme. Babai, Erdős and Selkow for graphs.

---

## Result 7. Compressing colourability and other properties that force a large independent set

**Theorem 7.** Let t = t(v) be computable in time polynomial in v, with 3√v ≤ t ≤ v. Let Π be any isomorphism-invariant graph property with Π ⊆ {G : α(G) ≥ t(v)}, or with Π ⊆ {G : ω(G) ≥ t(v)}. Then there is a deterministic polynomial-time compressor for Π, together with a fixed target language, that uses at most

  b(v) − max( t²/256, 0.2837 t² − 2.49 v − O(t log v) ) bits,

where b(v) = C(v,2) − log v!. The decoder recovers either an explicit NO answer or a graph isomorphic to the input.

Corollaries:
- (a) k-COLOURABILITY for k ≤ √v/3.
- (b) H-COLOURING for every loopless graph H on h vertices with h ≤ √v/3. This is NP-complete for non-bipartite H (Hell and Nešetřil).
- (c) Clique cover by ≤ k cliques.

Each of these compresses to b(v) − Ω(v²/k²) bits. For every fixed k ≥ 3, k-colourability compresses deterministically to

  (1 − 0.5675/k² + o(1))·C(v,2) bits. For 3-colourability this is ≤ 0.937·C(v,2).

**Proof.**
- Apply the compressor of [CS] Theorem 1 to the complement Ḡ at threshold t; in the clique case, apply it to G.
- If it outputs the explicit NO branch, the spectral test has certified ω(Ḡ) < t. Then α(G) < t, so G ∉ Π.
- Otherwise the decoder recovers a graph H ≅ Ḡ, so H̄ ≅ G and membership in Π is determined. Let the target language be the set of strings whose decoded graph lies in the complement of Π.
- The length bound t²/256 is [CS] Theorem 1.
- For the second bound, take the bits from [CS]'s own proof, display (2), together with Lemmas 4 and 5 there.
  - The mean gain in nats is at least (0.887T)²/4 − 58T, with T = t − O(log v).
  - The mean cost of the direction is below 2.482n bits.
  - Rounding, headers and the anchor sort cost O(log² v).
  - Taking the best of the sixteen shifts, the saving in bits is at least (0.887²/(4 ln 2))T² − O(T) − 2.482v − O(log² v) ≥ 0.2837t² − 2.49v − O(t log v).
- Hence for t = ⌈v/k⌉ the saving is at least 0.2837v²/k² − O(v), against C(v,2) ~ v²/2.
- The conditions on α hold in each case: a k-colourable graph has α ≥ v/k, an H-colourable graph has α ≥ v/h, and a clique cover by k cliques gives ω ≥ v/k. ∎

**Remarks.**
- Typical graphs have edge density 1/2 ≤ 1 − 1/k, so a Turán-type density bound gives no compression. The saving above is genuinely spectral.
- Approximate-colouring hardness results (Bulatov–Guruswami-type graph-PCSP hardness, recent preprints) make these promise and decision problems NP-hard. So a one-bit compression would imply P = NP, and the Θ(v²) saving here is non-trivial.
- No matching lower bound is claimed. The [CS] collision method would need a reduction from CLIQUE_t to k-COL that adds only O(t²/v) vertices, and we do not have one.

**Status:** proved. This is a corollary with a sharpened constant.
**Credit:** [CS] Theorem 1 and its proof. Hell and Nešetřil; recent approximate-colouring hardness preprints.

---

## Result 8. Audit of the source claims used here

Every numerical claim of [AG] and [CS] that Results 1–7 rely on was rechecked in exact or high-precision arithmetic. **No error was found.**

- **[AG] table.** b = 280, 1100, 4425, 150563, 451238 and 490970 at n = 28, 52, 100, 557, 959 and 1000.
- **[AG] budget at n = 28.**
  - q_1 = 24568.
  - (S − Mq_1)/S = 0.965404 > 0.9654, and 2^{280}/L = 0.962058 < 0.9621.
  - The integer inequality 2^M(S − Mq_1) ≥ 2^b S n! holds.
- **[AG] implied counting content of Theorem 1.** 2^b ≤ g_n < 2^{b+1} is confirmed independently for 28 ≤ n ≤ 10^6 (Result 2).
- **[AG] cutoff.** The cutoff 28 is a property of the [AG] bounds, not of the problem. The formula is exact from n = 10.
- **[CS] Lemma 4.**
  - The identity 128D(w) + D(129βx − w) = 16512β²D(x) + 129D(z) holds.
  - The constant is 1 − (129/64)(43/512)/(3/2) = 0.887146.
  - The rounding moments give Σe² = 43/32 + (r²−r)/16.
- **[CS] Lemma 5.** The inequality ln(1 + 3y/(3+y²)) ≥ y − y²/2 holds on a grid of step 10^{−4} over [−60, 60]; the minimum difference is 0, attained at y = 0.
- **[CS] §2.5.** The alphabet weight sums are at most 3.1019 < 25/8 for all sixteen shifts. Also log(25/8) = 1.6439 ≤ 33/20, and the mean cost coefficient is 2.48106 < 2.482.
- **[CS] Theorem 1 arithmetic.**
  - 0.887²/4 − 0.7·2.482/9 = 0.003648 ≥ 1/300. The margin is thin, about 9%, but valid.
  - 1/(300 ln 2) = 0.00481 > 1/256.

**Status:** verified.
**Credit:** [AG], [CS].

---

## Ranking (most substantial first)

1. **Result 5 / Theorem 4.4.** Closed-form whole-bit limits for tensors (n³−3n²+5 / +6, all n ≥ 4), algebras, and matrix tuples. These are unconditional for all n, unlike graphs.
2. **Result 6.** Efficient whole-bit-optimal codes for tensors would canonise a constant fraction (about 45.9% or 77.1%) of tensors, an open average-case tensor-isomorphism problem. The last storage bit carries the canonical-form power.
3. **Result 2.** The true graph whole-bit limits are (b, b+1) for every 10 ≤ n ≤ 10^6 and fail for every n ≤ 9. For general n this reduces to a Diophantine condition on frac(log n!). This also gives an independent confirmation of [AG]'s counting content.
4. **Result 7.** k-colourability and H-colouring compress deterministically to (1 − 0.5675/k² + o(1))·C(v,2) bits.
5. **Result 1.** The unified formula b_G = ⌊log L⌋, including the correction when |G| is a power of two.
6. **Result 3.** Exceptional sets for digraphs, tournaments, 3-graphs, and bipartite matrices. The bipartite family is non-monotone at n = 7.
7. **Result 8.** Source audit: clean.

## Open questions

1. **Efficient codes for tensors.** Are there polynomial-time codes for 3-tensors up to GL³ within O(n) bits of n³ − 3n² + 5? Result 6 says that reaching the exact optimum is at least as hard as average-case canonisation of a constant fraction of tensors.
2. **Pairs of matrices.** Do pairs of n x n matrices under simultaneous conjugation have limits n² + 1 and n² + 2 for every n ≥ 2? This needs a centraliser count sharper than Lemma 4.1 when d(A) ≥ n/2. It is verified for n ≤ 5.
3. **Graphs beyond 10^6.** Is frac(log n!) > n²2^{1−n}(1+o(1)) for all n ≥ 10? Equivalently, is n = 10 the last exception for graphs? Heuristically the expected number of further exceptions is about Σ n²2^{−n}, which is negligible. No proof is known.
4. **Lower bounds for colourability.** Is there a lower bound in the style of [CS] for k-colourability (savings O(v²/k²) beyond names) under NP ⊄ coNP? This would need a vertex-efficient reduction from CLIQUE_t.
5. **Hypergraph CLIQUE.** For 3-uniform hypergraph CLIQUE, the spectral step of [CS] fails: random flattenings have norm about n, and tensor norms are NP-hard. Is any saving beyond log n! possible in polynomial time?

