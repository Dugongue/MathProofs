# Regular-uniform evasiveness below 1.3·10^16, Turán sensitivity for n ≤ 8, and log-rank for bounded VC dimension

## Headline

The Krawtchouk nonvanishing statement (Q1) is proved for every odd u except possibly those u all of whose prime factors are Wieferich primes p ≡ 1 (mod 4) other than 1093. No such prime is known, and any such u exceeds 6.7·10^15. Hence every nontrivial monotone regular-uniform graph property on n vertices is evasive for every n outside that set: n odd, n ≡ 0 (mod 4), and every n ≡ 2 (mod 4) with n < 1.3·10^16. Separately, the log-rank conjecture holds for 0/1 matrices of VC dimension ≤ d with D ≤ 16(d+1)(log₂ r + 8)² (Q5). Turán's sensitivity conjecture for graph properties is verified for every n ≤ 8 by a complete search (Q3).

## Results

| # | What we got | Status |
|---|---|---|
| Q1 | For a prime p dividing u, S_p(k) ≠ 0 for every 1 ≤ k ≤ u−1 unless p ≡ 1 (mod 4), p is a Wieferich prime (2^{p−1} ≡ 1 mod p²) and p divides k. For u = 1093^a the remaining case is closed modulo 1093². So Item 8 holds, even with I = any prime factor p of u that is not a Wieferich prime ≡ 1 mod 4. The only possible exceptions are u whose prime factors are all Wieferich primes ≡ 1 (mod 4), with at least one of them other than 1093. | PROVED outside that exceptional set. For all u: CONDITIONAL on there being no Wieferich prime ≡ 1 (mod 4) other than 1093 |
| Q2 | The odd orbit weights of any transitive group with a normal p-subgroup and cyclic quotient on n = 2u points come only from the "antipodal" block pairs of the P-orbit system, and they sum to the block size p^b, which divides u. For p = 2 (normal 2-subgroup) the criterion always gives S = 0 when r_0 is even. By Q1 the residual pairs (n, k) that these groups would have to settle lie inside the Wieferich exceptional set. | PARTIAL (structure theorem and the p = 2 obstruction are PROVED; the literal question is moot for all n < 1.3·10^16 and OPEN beyond) |
| Q3 | Every nonconstant graph property on n ≤ 8 vertices has sensitivity ≥ n−1. This is a complete finite search over isomorphism classes, with unit propagation. For n = 9, 254 of the 255 cases are closed. | PROVED for n ≤ 8 (computer-assisted); PARTIAL for n = 9; OPEN in general |
| Q4 | The factor k in D ≤ 30k(log₂ r + 3)² can be replaced by the VC dimension of the rows, which is < k and can be 1 when k = r. The rank hypothesis in the cross-removal lemma cannot be dropped for any k ≥ 3: there are induced-3-matching-free and induced-4-matching-free bipartite graphs with no homogeneous pair of relative size above N^{−1/6} and N^{−1/4}, respectively. For k ≤ 2 a homogeneous pair of relative size 1/2 × 1/2 always exists. | PARTIAL (all statements PROVED; whether D = O(log² r + k) holds remains OPEN, and a polylog(k) version is equivalent to log-rank) |
| Q5 | For a 0/1 matrix of rank r ≥ 2 whose row family has VC dimension ≤ d: D(M) ≤ 16(d+1)(log₂ r + 8)². The same holds for sign matrices with r replaced by r + 2. | PROVED |

---

## Q1 Krawtchouk nonvanishing, completing regular-uniform evasiveness

**Source.** The repository note UniversalEngineOnFourProofAtlasProblems/EvasivenessOfRegularUniformProperties.md ("the evasiveness note"), Item 8 and Open question 1. We use its Lemma 2, Theorem 4, Theorem 4(i) and Theorem 4(iii) as stated there. We checked those proofs and found no error.

**Setting.** u ≥ 3 is odd, n = 2u, 1 ≤ k ≤ u−1. For an odd I with 3 ≤ I ≤ u put c = (I−1)/2 and

  S_I(k) = [x^{2k−1}] (1−x)^{I−1}(1−x²)^{u−1−c} = [x^{2k−1}] (1−x)^{u−1+c}(1+x)^{u−1−c}.

Item 8 asks: for every (u, k), is S_I(k) ≠ 0 for some prime power I dividing u? By Theorem 4 of the note, a yes answer for (u, k) makes every nontrivial monotone regular-uniform property on 2u vertices with threshold r_0 = 2k evasive.

Notation: m = u−1, M = u(u−1), t = u − 2k. Then t is odd and |t| ≤ u−2.

### Step 1. A three-term recurrence in c. PROVED.

Let y_c = K_j(m+c; 2m) := [x^j](1−x)^{m+c}(1+x)^{m−c} with j = 2k−1, so that S_I(k) = y_c.

**Lemma 1.1.** For 1 ≤ c ≤ m−1, (m−c) y_{c+1} − 2t y_c + (m+c) y_{c−1} = 0. Moreover y_0 = 0 and y_1 = −2(−1)^{k−1} C(u−2, k−1) ≠ 0.

*Proof.* Write N = 2m and K_j(a) = [x^j]F_a with F_a = (1−x)^a(1+x)^{N−a}, for 0 ≤ a, j ≤ N.
(i) Recurrence in the degree. (1−x²)F_a' = [−a(1+x) + (N−a)(1−x)]F_a = [(N−2a) − Nx]F_a. Comparing coefficients of x^j gives (j+1)K_{j+1}(a) − (j−1)K_{j−1}(a) = (N−2a)K_j(a) − N K_{j−1}(a), that is, (j+1)K_{j+1}(a) − (N−2a)K_j(a) + (N−j+1)K_{j−1}(a) = 0.
(ii) Duality. For a fixed a-set A ⊆ [N], K_j(a) = Σ_{S⊆[N], |S|=j} (−1)^{|S∩A|}, because choosing i elements of S inside A and j−i outside gives Σ_i (−1)^i C(a,i)C(N−a,j−i). Summing over all A with |A| = a gives C(N,a)K_j(a) = Σ_{|A|=a, |S|=j} (−1)^{|S∩A|}, which is symmetric in (a, j). So C(N,a)K_j(a) = C(N,j)K_a(j).
(iii) Recurrence in a. Apply (i) with the roles exchanged, (a+1)K_{a+1}(j) − (N−2j)K_a(j) + (N−a+1)K_{a−1}(j) = 0, and substitute K_b(j) = C(N,b)K_j(b)/C(N,j). Dividing by C(N,a)/C(N,j) and using (a+1)C(N,a+1)/C(N,a) = N−a and (N−a+1)C(N,a−1)/C(N,a) = a gives (N−a)K_j(a+1) − (N−2j)K_j(a) + aK_j(a−1) = 0 for 1 ≤ a ≤ N−1. Taking a = m + c and N − 2j = 2(m − j) = 2t gives the lemma.

y_0 = K_j(m; 2m) = 0 because K_j(N−a) = (−1)^j K_j(a) and j is odd. The value y_1 is the coefficient computed in Theorem 4(i) of the evasiveness note (the case I = 3); that computation is an identity valid for every odd u, whether or not 3 divides u. It is nonzero because 0 ≤ k−1 ≤ u−2. ∎

(The recurrence was also checked numerically; see the end of Step 1.)

**Definition.** T_0 = 0, T_1 = 1, T_{i+1} = 2t·T_i − (M − i(i−1))·T_{i−1}. Each T_c is a polynomial in t and M with integer coefficients, of degree c−1 in t, and T_c(−t) = (−1)^{c−1}T_c(t).

**Proposition 1.2.** For 1 ≤ c ≤ m−1, y_c = y_1·T_c / Π_{i=1}^{c−1}(m−i). In particular, for odd I with 3 ≤ I ≤ u,

  S_I(k) = 0  ⟺  T_{(I−1)/2}(u−2k) = 0.

*Proof.* Induction on c, using Lemma 1.1 and (m+c)(m−c+1) = M − c(c−1). The product is nonzero since c−1 < m. And y_1 ≠ 0. ∎

Check: the program `kraw_good.cpp check 301` compares the zero pattern of S_I(k), evaluated directly, with that of T_c(u−2k), modulo two primes, for all odd u ≤ 301, all odd I ≤ u and all k. It made 4,545,100 comparisons with no mismatch. The only zeros are the four listed in the note, at I = 9.

Immediate consequences, by hand:
- c = 2 (I = 5): T_2 = 2t ≠ 0. This recovers Theorem 4(ii).
- c = 3 (I = 7): T_3 = 4t² − M + 2 = 0 means 16t² = (2u−1)² − 9, so (2u−1−4t)(2u−1+4t) = 9. The only solution with t ≥ 1 is u = 3, and 7 does not divide 3. **So I = 7 settles every k whenever 7 | u.** This is new.
- c = 4 (I = 9): T_4 = 2t(4t² − 2M + 8) vanishes exactly on the Pell-type curve (2u−1)² − 8t² = 17. That curve contains the four zeros above. Since 9 | u implies 3 | u, this is harmless.

### Step 2. Reduction modulo a prime divisor. PROVED.

Let p be a prime dividing u and take I = p, c = (p−1)/2. Since p | u, M ≡ 0 (mod p). So T_c(t; M) ≡ Q(t) := T_c(t; 0) (mod p).

**Lemma 2.1.** Q(τ) ≢ 0 (mod p) for every τ ≢ 0 (mod p).

*Proof.* Apply everything above to u = p. Then M = p(p−1) ≡ 0, so T_c(t; p(p−1)) ≡ Q(t) (mod p). By Theorem 4(iii) of the evasiveness note, S_p(k) ≢ 0 (mod p) for u = p and every 1 ≤ k ≤ p−1. By Proposition 1.2, S_p(k) = y_1·T_c(p−2k)/Π_{i=1}^{c−1}(p−1−i). Here y_1 = −2(−1)^{k−1}C(p−2, k−1) is an integer, and the product is an integer. So T_c(p−2k) ≢ 0 (mod p), that is, Q(−2k) ≢ 0 (mod p). As k runs over 1, …, p−1, −2k runs over all nonzero residues mod p. ∎

**Lemma 2.2 (the residue τ = 0).** (a) If c is odd, that is p ≡ 3 (mod 4), then T_c(t; M) ≡ (c−1)! ≢ 0 (mod p) whenever p | t and p | M.
(b) If c is even, that is p ≡ 1 (mod 4), write T_c = t·U_c(t, M) with U_c an integer polynomial. Then U_c(0, 0) = 2(c−1)!·O_p, where O_p = Σ_{j odd, 1 ≤ j ≤ c−1} 1/j. And O_p ≡ −q_p/2 (mod p), where q_p = (2^{p−1} − 1)/p is the Fermat quotient.

*Proof.* At t = 0, M = 0 the recurrence reads T_{i+1} = i(i−1)T_{i−1}. So T_{2r}(0;0) = 0 and T_{2r+1}(0;0) = Π_{i=1}^{r}(2i)(2i−1) = (2r)!. For c odd, T_c is even in t, so T_c(t;M) ≡ T_c(0;0) = (c−1)! (mod p) when t ≡ M ≡ 0. This is a unit because c−1 < p, which gives (a).

For (b), differentiate the recurrence in t and set t = 0, M = 0: T'_{i+1}(0) = 2T_i(0) + i(i−1)T'_{i−1}(0). With a_r = T'_{2r}(0) this gives a_1 = 2 and a_{r+1} = 2(2r)! + (2r+1)(2r)a_r. Dividing by (2r+1)! gives b_{r+1} = b_r + 2/(2r+1) with b_r = a_r/(2r−1)! and b_1 = 2. Hence a_r = 2(2r−1)!·Σ_{i<r} 1/(2i+1). With 2r = c this is the stated U_c(0,0) = T'_c(0;0). For the congruence, the odd j ≤ c−1 are exactly the odd j ≤ (p−1)/2, since (p−1)/2 = c is even. So O_p = H_{(p−1)/2} − ½H_{(p−1)/4}, where H_x = Σ_{i≤x} 1/i. By E. Lehmer (Ann. of Math. 39 (1938) 350–360), H_{(p−1)/2} ≡ −2q_p and H_{⌊p/4⌋} ≡ −3q_p (mod p). Hence O_p ≡ −2q_p + (3/2)q_p = −q_p/2. ∎

(`wief.cpp` confirms O_p ≡ −q_p/2 (mod p) for all 8,977 primes p ≡ 1 mod 4 below 2·10^5. The only one with O_p ≡ 0 is p = 1093.)

**Theorem 2.3.** Let u be odd, p a prime dividing u, and 1 ≤ k ≤ u−1. Then S_p(k) ≠ 0 unless p ≡ 1 (mod 4), 2^{p−1} ≡ 1 (mod p²), and p | k.

*Proof.* By Proposition 1.2 we need T_c(t) ≠ 0 with t = u−2k ≡ −2k (mod p). If p ∤ k, then T_c(t) ≡ Q(t) ≢ 0 by Lemma 2.1. If p | k, then p | t and p | M. If p ≡ 3 (mod 4), Lemma 2.2(a) gives T_c ≢ 0. If p ≡ 1 (mod 4), then T_c(t) = t·U_c(t, M) with t ≠ 0 (t is odd), and U_c(t, M) ≡ U_c(0, 0) ≡ −(c−1)!·q_p (mod p). This is nonzero unless p is a Wieferich prime. ∎

**Corollary 2.4 (u = 1093^a).** Let p = 1093 and u = p^a with a ≥ 2. Then S_p(k) ≠ 0 for every k.

*Proof.* If p ∤ k, use Theorem 2.3. If p | k, then p | t, so t² ≡ 0 and M = u(u−1) ≡ 0 (mod p²). Hence U_c(t, M) ≡ U_c(0, 0) = 2(c−1)!·O_p (mod p²). `wief.cpp` computes O_{1093} ≡ 393·1093 (mod 1093²), so v_p(O_p) = 1 and U_c(t, M) ≢ 0 (mod p²). The case a = 1 (u prime) is Theorem 4(iii) of the note. ∎

**Theorem 2.5 (Item 8 outside the Wieferich set).** Call an odd u *exceptional* if every prime factor of u is a Wieferich prime ≡ 1 (mod 4) and some prime factor is different from 1093. For every odd u that is not exceptional and every 1 ≤ k ≤ u−1 there is a prime I | u with S_I(k) ≠ 0. One may take I to be any prime factor of u other than the Wieferich primes ≡ 1 (mod 4).

*Proof.* If u has a prime factor p that is not a Wieferich prime ≡ 1 (mod 4), use Theorem 2.3 with I = p. Otherwise u = 1093^a, which is handled by Corollary 2.4. ∎

**Corollary 2.6 (evasiveness).** Every nontrivial monotone regular-uniform graph property on n vertices is evasive, unless n = 2u with u exceptional. This covers in particular every n < 2·6.7·10^15. The only known Wieferich primes are 1093 and 3511, and there are no others below 6.7·10^15 (F. G. Dorais and D. Klyve, "A Wieferich prime search up to 6.7×10^15", J. Integer Sequences 14 (2011), Article 11.9.2). Since 3511 ≡ 3 (mod 4), no exceptional u is known, and an exceptional u has a prime factor above 6.7·10^15. For all n the statement is CONDITIONAL on: there is no Wieferich prime p ≡ 1 (mod 4) other than 1093.

*Proof.* Theorem 3 of the note covers n odd, n ≡ 0 (mod 4), and n ≡ 2 (mod 4) with r_0 odd. Theorem 4 of the note together with Theorem 2.5 covers n ≡ 2 (mod 4) with r_0 even. ∎

**Remark (stronger form of Item 8).** The note's stronger version, with I the smallest prime factor of u, also holds whenever that prime is not a Wieferich prime ≡ 1 (mod 4), by Theorem 2.3.

**What remains.** An exceptional u (if one exists) with p | k for every prime p | u, and exact vanishing of all T_{(p−1)/2}(u−2k). In that case one would continue the p-adic expansion of U_c(t, M) modulo p², where M ≡ −u (mod p²) when p ∥ u.

---

## Q2 Non-regular transitive Oliver groups for n ≡ 2 (mod 4)

**Source.** The evasiveness note, Open question 2 and Proposition 7. We use the same signed-count criterion (its Lemma 2): for a transitive Γ ≤ S_n with a normal subgroup P of prime-power order and Γ/P cyclic, a nonevasive regular-uniform h has S_Γ(r_0) = [x^{r_0−1}] Π_O (1−x^{w_O})/(1−x) = 0. Here O runs over the edge orbits and w_O is the degree of the orbit graph.

Throughout, n = 2u with u odd and r_0 = 2k even.

**Proposition 2.1 (normal 2-subgroups give nothing).** Let Γ be transitive on [2u] with a normal 2-subgroup P and Γ/P cyclic. Then S_Γ(2k) = 0 for all k.

*Proof.* The P-orbits form a Γ-invariant partition into blocks of equal size, a power of 2 dividing 2u, so of size 1 or 2. If the size is 1, then P = 1 and Γ is cyclic and transitive, hence the regular Z_{2u}. That case is Proposition 7(a) of the note. Otherwise there are u blocks of size 2. Let K be the kernel of the action on blocks. Then K ⊇ P, K ≤ (Z_2)^u (each element of K acts on each block by 1 or by the swap), and Γ/K is a quotient of Γ/P, so it is cyclic and transitive on u blocks, hence regular of order u. The u within-block edges form one orbit of weight 1.

Now take two blocks i ≠ j. A rotation of the blocks that maps {i, j} to itself is trivial, because u is odd. So the setwise stabiliser of the pair is K. K acts on the four edges between blocks i and j through its projection W_{ij} ≤ (Z_2)² to the two coordinates, with orbits the cosets of W_{ij}. K is a nonzero subspace (Γ is transitive, so some element swaps a block), and it is invariant under the cyclic block rotation. So its projection to each single coordinate is onto, and |W_{ij}| ∈ {2, 4}. A Γ-orbit O of cross edges meets each of the u block pairs of its distance class in exactly |W| edges. So it has u|W| edges, and its degree is 2u|W|/(2u) = |W| ∈ {2, 4}. Hence Π_O(1−x^{w_O})/(1−x) = Π_{cross}(1−x^{w_O}) is a polynomial in x², and its coefficient at the odd exponent 2k−1 vanishes. ∎

**Proposition 2.2 (where odd weights come from, p odd).** Let Γ be transitive on [2u] with a normal p-subgroup P (p odd, P ≠ 1) and Γ/P cyclic. Let the P-orbits (blocks) have size p^b. Then p^b | u, there are 2v = 2u/p^b blocks (v odd), and Γ permutes them as the regular cyclic group of order 2v. Call blocks B_i and B_{i+v} antipodal. Then:
(a) Every edge orbit inside blocks has even weight.
(b) Every edge orbit between blocks B_i and B_{i+δ} with δ ≢ 0, v has even weight.
(c) The weights of the antipodal orbits sum to p^b.
Hence S_Γ(x)(1−x) = A(x)·E(x²), where A(x) = Π_{antipodal O}(1 − x^{w_O}) with Σ w_O = p^b, and E is a product of factors (1 − y^{w/2}).

*Proof.* The block count is 2u/p^b, which is even, and its half v is odd. The cyclic group Γ/(kernel on blocks) is transitive, hence regular. (a) Γ maps blocks to blocks, so an orbit with one edge inside a block has all its edges inside blocks. Its graph is w-regular, because Γ is transitive. Restricted to one block, it is a w-regular graph on p^b vertices, an odd number, so w is even. (b) Let x ∈ B_0. Its O-neighbours lie in B_δ and B_{−δ}. The rotation by −δ carries the O-edges between B_0 and B_δ onto those between B_{−δ} and B_0. Count edges between B_0 and B_δ from both sides: every vertex of B_0 has a neighbours in B_δ, and every vertex of B_δ has a' neighbours in B_0, with p^b·a = p^b·a'. So x has a neighbours in each of B_δ and B_{−δ}, and w = 2a. (c) Each vertex of B_0 is joined to all p^b vertices of B_v, and these edges are partitioned among the antipodal orbits. ∎

For the regular groups Z_{u/I} × D_I of the note, p^b = I and all antipodal weights equal 1, which gives the factor (1−x)^{I}. Proposition 2.2 says that any transitive Oliver group changes only (i) the partition of the block size p^b into antipodal weights and (ii) the even factor E. Odd weights ≥ 3 occur exactly when a point stabiliser has a self-paired orbit of odd size ≥ 3 on the antipodal block. One example is P = Z_p acting on Z_p × Z_{2u'} with g(x, z) = (λx, z+1), where λ^{u'} has order 2d with d odd. Then the antipodal weights are 1 and (p−1)/d copies of d. We do not claim that these groups settle any further case.

**Status of the question.** By Theorem 2.5 above, the regular groups already settle every pair (n, k) except those with u exceptional. So "can non-regular groups settle the residual pairs?" has empty content below n = 1.3·10^16. Above that bound it reduces to the exceptional Wieferich set. PARTIAL. Propositions 2.1 and 2.2 are PROVED. Whether a non-regular group handles an exceptional u (should one exist) is OPEN.

---

## Q3 Turán's sensitivity conjecture for graph properties

**Statement.** A graph property is a Boolean function f on the C(n,2) edge indicators of graphs on [n] that is invariant under vertex relabelling. s(f) = max_G #{edges e : f(G ⊕ e) ≠ f(G)}. Conjecture (Turán 1984): every nonconstant graph property has s(f) ≥ n−1. This is tight, for example for "has an isolated vertex".

**Theorem 3.1.** For every n ≤ 8, every nonconstant graph property on n vertices has s(f) ≥ n−1. PROVED (computer-assisted finite search).

*Method.* Replacing f by 1−f leaves s unchanged, so we may assume f(empty graph) = 0. Let X be an isomorphism class with f = 1 and the fewest edges, say m. Every class with fewer than m edges has f = 0. Removing any edge of X gives such a class, so s ≥ m, and we may assume m ≤ n−2. For each candidate X, the program assigns colours to isomorphism classes under the constraint "at every class G, the number of edges e whose flip changes the colour is ≤ n−2". It uses exact canonical forms (individualisation–refinement), flip multiplicities between classes, unit propagation (a class is forced to the colour of a neighbour when the opposite colour would exceed the budget at either end), and depth-first branching. A branch is closed only when some class has a violated budget. So "no branch open" is a proof.

*Runs.* `turan_sens.cpp` (all classes built in advance, n ≤ 8) and `turan_lazy.cpp` (classes built on demand) give the same results:

| n | classes | candidate X | search nodes (lazy) | result |
|---|---|---|---|---|
| 4 | 11 | 3 | 0 | s ≥ 3 |
| 5 | 34 | 7 | 0 | s ≥ 4 |
| 6 | 156 | 17 | 0 | s ≥ 5 |
| 7 | 1,044 | 39 | 3 | s ≥ 6 |
| 8 | 12,346 | 99 | 39 | s ≥ 7 |

Controls. With budget n−1 instead of n−2, the search finds properties of sensitivity exactly n−1 for n = 3, …, 6 (the complete solver). For n = 5, 6 it re-verifies the property found by brute force over all 2^{C(n,2)} graphs (maximum sensitivity 4 and 5, respectively). The class counts 11, 34, 156, 1,044, 12,346 match the known numbers of graphs on 4–8 vertices.

The best general bounds we know are s(f) ≥ ⌊n/2⌋ for large n (Karpas, arXiv 1609.05320) and a claimed ⌈(2n−10)/3⌉ for n ≥ 1952 (unrefereed). These say nothing for n ≤ 8 beyond ⌊n/2⌋. We found no published exhaustive check. The conjecture remains OPEN in general.

**n = 9 (PARTIAL).** There are 255 candidate classes X (graphs on 9 vertices with 1 to 7 edges). The lazy search closes 254 of them, numbers 0–220 and 222–254 in its enumeration order, in runs of under five minutes each. Candidate 221, which has 7 edges, did not close within five minutes under either branching order. So Turán's conjecture for n = 9 is reduced to that single case, which is still OPEN here.

---

## Q4 Is the factor k needed in log-rank without signed identities?

**Source.** The repository note UniversalEngineOnFourProofAtlasProblems/LogRankWithoutSignedIdentitySubmatrices.md ("the log-rank note"). We use its Lemma 1 (cleanup), Lemma 2 (cross-removal), Lemma 3b and Lemma 3c (Nisan–Wigderson recursion in hereditary form), and its notation μ_1 (largest k such that I_k is a submatrix). We checked these proofs and found no error.

**Statement.** On the class μ_1 < k, is D = O(log² r + k), or O(polylog(r)·log k)? (The note proves D ≤ 30k(log₂ r + 3)².)

**Result 4.1 (k can be replaced by the VC dimension).** If the rows of M form a set family of VC dimension ≤ d, then D(M) ≤ 16(d+1)(log₂ r + 8)². This is the theorem of Q5 below. Since a shattered set of size d contains I_d, we have VC ≤ μ_1 − 1 < k, so this strengthens the note's Theorem 4 up to constants. The improvement can be large: the identity matrix I_r has μ_1 = r but VC dimension 1. PROVED.

**Result 4.2 (the rank hypothesis in the cross-removal lemma is necessary for every k ≥ 3).** This answers the note's Open question 2: no for k ≥ 3, yes for k ≤ 2.

(a) k ≤ 2. If μ_1(M) < 2, the rows of M are nested (two incomparable rows a, a' with private columns b, b' would form I_2). Order the rows by inclusion and let A_top be the upper half of the rows, so |A_top| ≥ ⌈|A|/2⌉. Let R be the median row (the least row of A_top). If |R| ≥ |B|/2, then A_top × R is all-ones. Otherwise the lower half of the rows (at least ⌈|A|/2⌉ of them, all ⊆ R) is all-zero on B \ R, which has ≥ |B|/2 columns. So there is a homogeneous pair of relative size ≥ 1/2 × 1/2. PROVED.

(b) k ≥ 4. Let q be a prime power and let Z be the point–line incidence matrix of the projective plane PG(2, q), with N = q² + q + 1 rows and columns. Put G = J − Z. Then:
- μ_1(G) ≤ 3. An induced 4-matching in G gives rows a_1..a_4 and columns b_1..b_4 with Z(a_i, b_j) = 1 for all i ≠ j. Then a_1, a_3 both lie on b_2 and on b_4, so two points lie on two lines, which is impossible.
- G has no all-zero rectangle with both sides ≥ 2. Such a rectangle would be an all-ones 2×2 rectangle in Z, that is, two points on two common lines.
- Every all-ones rectangle S × T of G (a set S of points and a set T of lines with no incidences) satisfies |S||T| ≤ N²q/(q+1)². The incidence matrix satisfies ZZ^T = qI + J, so its singular values are q+1 (once) and √q. The expander mixing lemma for the bipartite incidence graph gives |e(S,T) − (q+1)|S||T|/N| ≤ √q·√(|S||T|). With e(S,T) = 0 this gives √(|S||T|) ≤ N√q/(q+1).
So min(|S|, |T|) ≤ N√q/(q+1) < N^{3/4}. Every homogeneous pair of G has a side of relative size < N^{−1/4}. And rk G ≤ N + 1, while rk G ≥ rk Z − 1 = N − 1 (ZZ^T is nonsingular). So for the class μ_1 < 4, the δ in Lemma 2 must satisfy δ ≤ (r+1)^{−1/4}·(1+o(1)). The same holds for every k ≥ 4. PROVED.

(c) k = 3. Use instead the incidence matrix Z of a generalized quadrangle GQ(q, q) (for example the symplectic quadrangle W(q)): N = (q+1)(q²+1) points and lines, q+1 lines per point, no triangles in the collinearity graph. An induced 3-matching in G = J − Z needs Z(a_i, b_j) = 1 for all i ≠ j, a 6-cycle a_1 b_2 a_3 b_1 a_2 b_3 in the incidence graph. The incidence graph of a generalized quadrangle has girth 8, so there is none, and μ_1(G) ≤ 2. All-zero rectangles of G have a side ≤ 1, because the incidence graph has no 4-cycle. The incidence matrix has ZZ^T = (q+1)I + A, where A is the collinearity matrix with eigenvalues 2q (once), q−1 and −q−1. So the nontrivial singular values of Z are √(2q) and 0. The mixing lemma gives min side ≤ N√(2q)/(q+1) = O(N^{5/6}). So δ = O(r^{−1/6}) on the class μ_1 < 3. PROVED. (Inputs: the eigenvalues of a GQ(s,t) collinearity graph, e.g. Brouwer–Haemers, *Spectra of Graphs*, §9.6. The parameters of W(q) are standard.)

**Discussion of the question itself.** D = O(polylog(r)·log k) on μ_1 < k would imply the log-rank conjecture (take k = r + 2). So that form is as hard as log-rank. The form O(log² r + k) is weaker than log-rank, because it gives nothing for k > polylog r. It would follow from a cross-removal bound δ ≥ 2^{−O(k)}·r^{−O(1)}. Result 4.2 shows that δ must decay polynomially in r for every fixed k ≥ 3, so rank-free versions are ruled out. It does not separate r^{−O(1)} from r^{−Θ(k)}. Whether the k in D ≤ O(k log² r) can be made additive is OPEN. PARTIAL.

---

## Q5 Log-rank for bounded VC dimension

**Definitions.** M : A × B → {0,1}, rank r over ℝ. Each row a defines the set N(a) = {b : M(a,b) = 1} ⊆ B. The VC dimension of M (rows) is the largest d such that some D ⊆ B with |D| = d is shattered: every subset of D equals N(a) ∩ D for some a. The class 𝒱_d of matrices with VC dimension ≤ d is closed under submatrices. D(M) is deterministic communication complexity, as in the log-rank note.

**Input (KNOWN).** Haussler's packing lemma (D. Haussler, "Sphere packing numbers for subsets of the Boolean n-cube with bounded Vapnik–Chervonenkis dimension", J. Combin. Theory Ser. A 69 (1995) 217–232, Theorem 1). If F ⊆ {0,1}^m has VC dimension ≤ d and any two members of F are at Hamming distance > εm, then |F| ≤ e(d+1)(2e/ε)^d.

**Lemma 5.1 (rectangle).** Let M ∈ 𝒱_d have rank ≤ s, s ≥ 1, with A and B nonempty. Then M has a monochromatic rectangle A' × B' with |A'| ≥ |A|/(2K_s) and |B'| ≥ |B|/4, where K_s = e(d+1)(16es)^d.

*Proof.* Put ε = 1/(8s). Choose a maximal set C of rows (as vectors in {0,1}^B) with pairwise distances > ε|B|. The distinct rows form a family of VC dimension ≤ d, so |C| ≤ K_s by Haussler. By maximality, every row is within distance ε|B| of some member of C. Assign each row to such a centre. Some centre c has a cluster A_1 with |A_1| ≥ |A|/K_s. Let β be the majority value of c and B_1 = {b : c(b) = β}, so |B_1| ≥ |B|/2. Each row of A_1 differs from c in at most ε|B| ≤ 2ε|B_1| positions. So M[A_1, B_1] has at most 2ε|A_1||B_1| = |A_1||B_1|/(4s) entries different from β. Its rank is ≤ s. By Lemma 1 of the log-rank note (with the roles of 0 and 1 chosen according to β), M[A_1, B_1] contains a β-monochromatic rectangle with sides ≥ |A_1|/2 and ≥ |B_1|/2. ∎

**Theorem 5.2.** Every M ∈ 𝒱_d with rank r ≥ 2 has D(M) ≤ 16(d+1)(log₂ r + 8)². For a sign matrix f whose 0/1 encoding has VC dimension ≤ d, D(f) ≤ 16(d+1)(log₂(r+2) + 8)².

*Proof.* Apply Lemma 3c of the log-rank note to the hereditary class 𝒱_d with δ(s) = 1/(2K_s), which is nonincreasing in s. Write ℓ = log₂ r. For s ≤ r,

  log₂(2 + 2s·ln 4/δ(s)²) ≤ log₂(14 s K_s²) ≤ 4 + log₂ s + 2log₂(e(d+1)) + 2d(log₂ s + log₂(16e)) ≤ (2d+1)(ℓ + 6) + 2d + 7.

Here we used log₂(16e) < 5.45 and log₂(e(d+1)) ≤ d + 1.45. There are at most ℓ + 2 terms, so

  log₂ L(M) ≤ 6 + (ℓ+2)[(2d+1)(ℓ+6) + 2d + 7] ≤ (2d+7)[(ℓ+2)(ℓ+7) + 1] ≤ (2d+7)(ℓ+8)² ≤ 4.5(d+1)(ℓ+8)².

By Lemma 3b, D ≤ 2⌈log_{3/2} L⌉ ≤ 3.42·log₂ L + 2 ≤ 16(d+1)(ℓ+8)². For sign matrices, the two 0/1 encodings are complements of each other, so they have the same VC dimension, and their ranks are ≤ r + 2. ∎

**Remarks.** (1) The VC dimension of the columns works equally well (transpose). (2) A d-shattered set contains both I_d and J_d − I_d. So the VC dimension of a sign matrix is at most μ(f), the parameter of the note's Corollary 5. Theorem 5.2 therefore sharpens that corollary: a counterexample family to log-rank must have VC dimension ≥ (log r)^{C'−2}/C, not only large signed identities. (3) A web search on 2026-12-26 found no statement of this theorem. The argument combines two classical inputs (Haussler packing, and the almost-monochromatic-to-monochromatic cleanup in the spirit of Gavinsky–Lovett), so it may be folklore. We claim the explicit statement and its proof here.

---

## What is new relative to the sources

- Q1: the reduction S_I(k) = 0 ⟺ T_{(I−1)/2}(u−2k) = 0. The mod-p lemma that turns Theorem 4(iii) into a statement for every u divisible by p. The exact Wieferich obstruction (via Lehmer's congruences). Item 8 for all non-exceptional u. Evasiveness of regular-uniform properties for every n ≡ 2 (mod 4) below 1.3·10^16 (previously ≤ 300,002).
- Q1: I = 7 settles every k unconditionally (a Diophantine equation with only u = 3).
- Q2: normal 2-subgroups never help (Proposition 2.1). Odd weights come only from antipodal block pairs and sum to the block size (Proposition 2.2).
- Q3: Turán's sensitivity conjecture verified for every n ≤ 8.
- Q4: the factor k can be replaced by the VC dimension. The rank dependence in the cross-removal lemma is unavoidable for every k ≥ 3, with explicit algebraic constructions. The note's Open question 2 is answered (no for k ≥ 3, yes for k ≤ 2).
- Q5: log-rank with exponent 2 for every fixed VC dimension, D ≤ 16(d+1)(log₂ r + 8)².

## Enumeration-only data

- `kraw_good.cpp good 2000`: among the 302 odd primes below 2000, Q(t) = T_{(p−1)/2}(t; 0) has a zero mod p only for p = 1093, and only at t ≡ 0. This is consistent with Theorem 2.3.
- `kraw_good.cpp qp 400`: T_p(t; 0) ≡ t^{p−1} − 1 (mod p) for all 77 odd primes below 400, and the transfer-matrix argument gives T_{ap+s} ≡ (2t·T_p)^a T_s (mod p) when M ≡ 0. So prime powers I with (I−1)/2 ≥ p carry no information modulo p. (Not used in any proof.)
- `wief.cpp 200000`: O_p ≡ −q_p/2 (mod p) for all p ≡ 1 (mod 4) below 2·10^5. O_p ≡ 0 (mod p) only for p = 1093, and O_{1093} ≡ 393·1093 (mod 1093²). The last value is used in Corollary 2.4.

Programs (C++17, `g++ -O2 -std=c++17`): `kraw_good.cpp`, `wief.cpp`, `turan_sens.cpp`, `turan_lazy.cpp`. Each run takes under five minutes.

## Questions that remain open

1. (Q1) Does Item 8 hold for exceptional u? Concretely: if every prime factor p of u is a Wieferich prime ≡ 1 (mod 4) and p | k for all of them, can T_{(p−1)/2}(u−2k; u(u−1)) vanish for every p | u? Unconditionally, is there a Wieferich prime ≡ 1 (mod 4) other than 1093?
2. (Q2) For exceptional u, does some transitive Oliver group whose antipodal weights are not all 1 give S_Γ(2k) ≠ 0?
3. (Q3) Turán's conjecture for n = 9 (one remaining candidate case), for n ≥ 10, and in general.
4. (Q4) On the class μ_1 < k (or VC dimension < k), is D = O(log² r + k)? Equivalently, can the cross-removal (or packing) loss be made 2^{−O(k)}·r^{−O(1)}?
5. (Q4) For fixed k ≥ 3, what is the true exponent α_k with δ = r^{−α_k + o(1)} in the cross-removal lemma? Known: α_3 ≥ 1/6, α_k ≥ 1/4 for k ≥ 4, and α_k ≤ k−1.
