# Evasiveness of regular-uniform monotone graph properties

**Status of the ProofAtlas problem (Evasiveness Conjecture for Graph Properties, rank 362):** the problem remains open. We prove the conjecture for a new class of properties, the *regular-uniform* ones, for every n that is odd or divisible by 4, and for every n ≡ 2 (mod 4) under an arithmetic condition. That condition holds whenever 3 | n, 5 | n or n/2 is prime. With computer assistance it also holds for every n ≤ 300002.

A monotone graph property is *regular-uniform* if, for each r, it holds either for all r-regular graphs on n vertices or for none. Examples: every property determined by the degree sequence (maximum degree ≥ d, minimum degree ≥ d, at least t vertices of degree ≥ d, and so on), "the d-core is nonempty" (degeneracy ≥ d), "maximum average degree ≥ t", "the adjacency spectral radius is ≥ t", and "at least m edges".

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1 | A regular-uniform increasing property has a well-defined regular threshold r_0, with 1 ≤ r_0 ≤ n-1 when it is nontrivial. | PROVED | 1-factorisation of K_{2m}; Walecki decomposition of K_{2m+1} |
| 2 | Signed-count criterion: if Γ ≤ S_n is transitive, has a normal subgroup of prime-power order with cyclic quotient, and h is nonevasive and regular-uniform, then S_Γ(r_0) := [x^{r_0-1}] Π_O (1-x^{w_O})/(1-x) = 0, where O runs over the Γ-orbits on edges and w_O is the degree of the orbit graph. | PROVED | Kahn–Saks–Sturtevant / Oliver (Miller, Thms 2.1 and 4.11) |
| 3 | Every nontrivial monotone regular-uniform property on n vertices is evasive if (a) n is odd, (b) n is even and r_0 is odd, or (c) n ≡ 0 (mod 4). | PROVED | 1, 2 |
| 4 | For n = 2u with u odd and r_0 = 2k even, the property is evasive whenever S_I(k) ≠ 0 for some prime power I dividing u, where S_I(k) = [x^{2k-1}](1-x)^{I-1}(1-x^2)^{(2u-1-I)/2}. This happens in each of the following cases: (i) 3 \| u; (ii) 5 \| u; (iii) u is prime; (iv) the mod-p criterion (M_p) holds for some prime p \| u; (v) the mod-4 criterion (M_4) holds. | PROVED | 2; Lucas' theorem |
| 5 | For every n ≤ 300002, every nontrivial monotone regular-uniform property on n vertices is evasive. | PROVED (computer-assisted for the finitely many pairs (n, r_0) not settled by 3 and 4) | 3, 4; program `certify.cpp` |
| 6 | Corollary: the example properties listed above are evasive for all n covered by 3–5. Each threshold is taken at any real level for which the property is nontrivial. | PROVED (given 3–5) | 1 |
| 7 | Obstruction: for n even and r_0 even, S_Γ(r_0) = 0 for every transitive Γ whose only odd orbit weight is a single weight 1. This covers the cyclic group Z_n. For n ≡ 2 (mod 4), every regular group with a normal p-subgroup and cyclic quotient has exactly p^a weight-1 orbits for some p^a, and its other weights all equal 2. So item 4 already uses every regular group of this kind. | PROVED | Schur–Zassenhaus |
| 8 | For all odd u and 1 ≤ k ≤ u-1 there is a prime power I \| u with S_I(k) ≠ 0. Equivalently, item 3 holds for every n. | OPEN (true for u ≤ 150001 by item 5) | — |

---

## 0. Definitions and the tool

**Decision trees.** A graph property on the vertex set [n] = {1, ..., n} is a function h: {graphs on [n]} → {0,1} that is invariant under relabelling the vertices. The N = C(n,2) possible edges are the variables. A deterministic decision tree queries one edge at a time and may choose its next query from the answers so far. D(h) is the least worst-case number of queries over all trees that compute h. The property h is *evasive* if D(h) = N. It is *monotone increasing* if G ⊆ G' implies h(G) ≤ h(G'), and *nontrivial* if it is not constant. In the language of the Universal Engine (repository folder UniversalEngineDiscovery, Section 1), the worlds are the graphs and the questions are the edges, each at price 1. V(S) is the optimal tree price, and evasiveness says that the exact optimum equals the price of scanning every question.

A decreasing property h has the same D as the increasing property G ↦ h(K_n − G), and that property is regular-uniform whenever h is (complementation maps r-regular graphs to (n-1-r)-regular ones). So below we only treat increasing properties. A nontrivial increasing h has h(empty) = 0 and h(K_n) = 1.

**Regular-uniform.** h is regular-uniform if for every r, h takes the same value on all r-regular graphs on [n].

**The complex.** For increasing h, Δ_h is the simplicial complex on the edge set of K_n whose faces are the edge sets E with h(E) = 0. Given a group Γ ≤ S_n acting on edges, Δ_h[Γ] is the complex whose vertices are the Γ-orbits on edges. A set T of orbits is a face when h(∪T) = 0.

**Known inputs.**
- (K1) [Miller, *Evasiveness of graph properties and topological fixed-point theorems*, arXiv 1306.0110, Theorem 2.1, after Kahn–Saks–Sturtevant, Combinatorica 4 (1984)] If an increasing h is not evasive and Δ_h is nonempty, then Δ_h is collapsible.
- (K2) [same, Theorem 4.11, after Oliver, Comment. Math. Helv. 50 (1975)] Let Δ be collapsible and let Γ act on it. Suppose Γ has a normal subgroup P of prime-power order (order 1 allowed) with Γ/P cyclic. Then χ(Δ[Γ]) = 1.

## 1. The regular threshold. PROVED.

**Lemma 1.** Let h be increasing and regular-uniform on [n], and let R be the set of r for which r-regular graphs on [n] exist: R = {0, ..., n-1} for n even, and the even numbers in [0, n-1] for n odd. If h(r-regular) = 1 for some r ∈ R, then h(r'-regular) = 1 for every r' ∈ R with r' ≥ r. Hence there is r_0 such that, for r ∈ R, h(r-regular) = 1 exactly when r ≥ r_0. If h is nontrivial, then 1 ≤ r_0 ≤ n-1, and r_0 is even when n is odd. (Take r_0 to be the least element of R at which h is 1.)

*Proof.* For n even, K_n is the edge-disjoint union of n-1 perfect matchings F_1, ..., F_{n-1} (a 1-factorisation). G_r = F_1 ∪ ... ∪ F_r is r-regular and G_r ⊆ G_{r'}. For n odd, K_n is the edge-disjoint union of (n-1)/2 Hamiltonian cycles (Walecki). The union of the first r/2 of them is r-regular, and these unions are nested. In both cases h(G_r) = 1 implies h(G_{r'}) = 1 by monotonicity, and uniformity transfers this to every r'-regular graph. Nontriviality gives h(K_n) = 1 with K_n (n-1)-regular, and h(empty) = 0 with the empty graph 0-regular. ∎

## 2. The signed-count criterion. PROVED.

**Lemma 2.** Let h be a nontrivial increasing regular-uniform property with threshold r_0. Let Γ ≤ S_n be transitive on [n] and have a normal subgroup P of prime-power order with Γ/P cyclic. For each Γ-orbit O on edges, let w_O be the degree of the graph ([n], O). That graph is Γ-invariant, so it is regular. Define

  S_Γ(r_0) = Σ_{T} (-1)^{|T|}, summed over sets T of edge-orbits with Σ_{O∈T} w_O ≤ r_0 - 1,
       = [x^{r_0-1}] Π_O (1 - x^{w_O}) / (1 - x).

If h is not evasive, then S_Γ(r_0) = 0.

*Proof.* Δ_h contains the empty face, so it is nonempty. By (K1) it is collapsible, and by (K2) χ(Δ_h[Γ]) = 1. The graph ∪T is Γ-invariant. Since Γ is transitive, every vertex has the same degree in it, namely Σ_{O∈T} w_O, because each orbit graph is regular. By Lemma 1, T is a face of Δ_h[Γ] exactly when Σ_{O∈T} w_O ≤ r_0 - 1. Then χ(Δ_h[Γ]) = Σ_{T face, T≠∅} (-1)^{|T|-1} = 1 - S_Γ(r_0), so S_Γ(r_0) = 0. The generating-function form holds because the coefficient of x^s in Π_O(1 - x^{w_O}) is the signed number of T of total weight s, and dividing by 1 - x takes partial sums. ∎

**Regular groups.** If Γ acts regularly (on itself by left translation), the edge {g, gs} lies in the orbit determined by the unordered pair {s, s^{-1}} (s ≠ 1). Its weight is 1 if s is an involution and 2 otherwise. A group of order n with I involutions therefore has I orbits of weight 1 and J = (n-1-I)/2 orbits of weight 2, so

  S_Γ(r_0) = [x^{r_0-1}] (1-x)^{I-1} (1-x^2)^J.   (★)

## 3. Theorem A: n odd, r_0 odd, or 4 | n. PROVED.

**Theorem 3.** Let h be a nontrivial monotone regular-uniform property on n vertices with threshold r_0. Then h is evasive in each of these cases:
(a) n is odd;
(b) n is even and r_0 is odd;
(c) n ≡ 0 (mod 4).

*Proof.* We may assume h is increasing. In each case we name a regular group Γ satisfying the hypothesis of Lemma 2 and show S_Γ(r_0) ≠ 0.

(a) Take Γ = Z_n, with P = 1 and Γ/P cyclic. It has I = 0 and m = (n-1)/2 weights equal to 2. By Lemma 1, r_0 = 2K with 1 ≤ K ≤ m. By (★), S = [x^{2K-1}](1-x^2)^m/(1-x) = Σ_{j=0}^{K-1} (-1)^j C(m,j) = (-1)^{K-1} C(m-1, K-1) ≠ 0, using the standard identity Σ_{j≤R}(-1)^j C(m,j) = (-1)^R C(m-1,R).

(b) Take Γ = Z_n. It has I = 1 (the element n/2) and m = n/2 - 1 weights equal to 2. Write r_0 = 2k+1. Since r_0 ≤ n-1, we have k ≤ m. By (★), S = [x^{2k}](1-x^2)^m = (-1)^k C(m,k); equivalently, counting faces directly, S = Σ_{j ≤ k} (-1)^j C(m,j) − Σ_{j ≤ k-1} (-1)^j C(m,j) = (-1)^k C(m,k) ≠ 0. Here the two sums count faces without and with the weight-1 orbit.

(c) Take Γ = Z_2 × Z_{n/2}. Let P be its Sylow 2-subgroup; Γ/P is cyclic of odd order. Since n/2 is even, Γ has exactly I = 3 involutions, namely (1,0), (0,n/4) and (1,n/4), and J = (n-4)/2. If r_0 is odd, use (b). If r_0 = 2k, then r_0 ≤ n-2, so k-1 ≤ J. By (★), S = [x^{2k-1}](1-2x+x^2)(1-x^2)^J = -2 [x^{2k-2}](1-x^2)^J = -2(-1)^{k-1} C(J, k-1) ≠ 0.

In every case Lemma 2 shows h is evasive. ∎

## 4. Theorem B: n ≡ 2 (mod 4), r_0 even. PROVED under stated conditions.

Write n = 2u with u odd and r_0 = 2k, so 1 ≤ k ≤ u-1 because r_0 ≤ n-2. For a prime power I = p^a dividing u, let u' = u/I and Γ_I = Z_{u'} × D_I, where D_I is the dihedral group of order 2I. Γ_I acts regularly on itself, a set of n elements.

**Lemma 4.0.** Γ_I satisfies the hypothesis of Lemma 2. It has exactly I involutions, so by (★)

  S_I(k) := S_{Γ_I}(2k) = [x^{2k-1}] (1-x)^{I-1} (1-x^2)^J, where J = (2u-1-I)/2 = u-1-c and c = (I-1)/2.

*Proof.* The rotation subgroup R = Z_{u'} × C_I is abelian and normal of index 2. Its Sylow p-subgroup P is characteristic in R, so P is normal in Γ_I. R/P is cyclic of odd order, isomorphic to the p'-part of Z_{u'}, and a reflection t acts trivially on it, because t centralises Z_{u'} and inverts C_I ≤ P. Hence Γ_I/P ≅ (R/P) × Z_2 is cyclic. An element (z, g) is an involution exactly when 2z = 0 in Z_{u'} and g is an involution of D_I. Since u' and I are odd, this means z = 0 and g is one of the I reflections. ∎

**Theorem 4.** h is evasive if S_I(k) ≠ 0 for some prime power I | u. In particular h is evasive in each of the following cases.

(i) **3 | u.** Take I = 3, so c = 1 and J = u-2. By the computation in 3(c), S_3(k) = -2(-1)^{k-1}C(u-2, k-1), which is nonzero because k-1 ≤ u-2.

(ii) **5 | u.** Take I = 5, so J = u-3. The odd part of (1-x)^4 is -4x - 4x^3 = -4x(1+x^2), so S_5(k) = -4(-1)^{k-1}[C(J,k-1) − C(J,k-2)]. For 1 ≤ k ≤ u-1 this vanishes only if C(J,k-1) = C(J,k-2) ≠ 0, which forces (k-1)+(k-2) = J. That is impossible, because J = u-3 is even. (If k-1 > J, then k = u-1 and C(J,k-2) = C(J,J) = 1, so S ≠ 0.)

(iii) **u = p prime.** Take I = p, so J = c = (p-1)/2. Since C(p-1,i)(-1)^i ≡ 1 (mod p), we have (1-x)^{p-1} ≡ (1-x^p)/(1-x) (mod p). Hence S_p(k) ≡ [x^e] (1-x^p) F(x) (mod p), where e = 2k-1 ≤ 2p-3 and F(x) = (1+x)(1-x^2)^{c-1}. F has degree p-2 and [x^{2i}]F = [x^{2i+1}]F = (-1)^i C(c-1, i) for 0 ≤ i ≤ c-1. These are nonzero mod p, because c-1 < p. If e ≤ p-2, then S ≡ F_e ≢ 0. The case e = p-1 is impossible, since e is odd. If p ≤ e ≤ 2p-3, then S ≡ -F_{e-p} with 0 ≤ e-p ≤ p-3, so S ≢ 0. So S_p(k) ≢ 0 (mod p), and hence S_p(k) ≠ 0.

(iv) **Criterion (M_p).** Let p be a prime dividing u, take I = p and u_1 = u/p, and write e = 2k-1 = pQ + s with 0 ≤ s ≤ p-1. Then

  S_p(k) ≡ ± C(u_1 - 1, ⌊Q/2⌋) · F_s (mod p),

with F as in (iii) and F_{p-1} = 0. Hence S_p(k) ≢ 0 (mod p) whenever s ≠ p-1 and C(u_1-1, ⌊Q/2⌋) ≢ 0 (mod p). By Lucas' theorem, the second condition means each base-p digit of ⌊Q/2⌋ is at most the corresponding digit of u_1 - 1.

*Proof of the congruence.* J = pu_1 - 1 - c = p(u_1 - 1) + c, because p-1-c = c. Mod p, (1-x^2)^J ≡ (1-x^{2p})^{u_1-1}(1-x^2)^c and (1-x)^{p-1} ≡ (1-x^p)/(1-x). So S_p(k) ≡ [x^e] G(x^p)F(x), where G(z) = (1-z)(1-z^2)^{u_1-1}. F is supported on degrees 0..p-2, so only the term z^Q of G contributes, and it contributes only if s ≤ p-2. Finally [z^Q]G = ±C(u_1-1, ⌊Q/2⌋). ∎ (This is (iii) when u_1 = 1.)

(v) **Criterion (M_4).** For any prime power I = 2c+1 dividing u,

  S_I(k) ≡ 2c · C(u-2, k-1) (mod 4).

So S_I(k) ≠ 0 whenever I ≡ 3 (mod 4) and C(u-2, k-1) is odd, that is, when the binary digits of k-1 are dominated by those of u-2.

*Proof.* (1-x)^{2c} = (1 - 2x + x^2)^c ≡ (1+x^2)^c - 2cx(1+x^2)^{c-1} (mod 4), so its odd part is ≡ -2cx(1+x^2)^{c-1}. Hence S_I(k) ≡ -2c[x^{2k-2}](1+x^2)^{c-1}(1-x^2)^J (mod 4). Only the bracket mod 2 matters, and that is [y^{k-1}](1+y)^{c-1+J} = C(u-2, k-1) mod 2, since c-1+J = u-2. ∎

*Proof of Theorem 4.* Apply Lemma 2 with Γ_I, which is allowed by Lemma 4.0. ∎

## 5. Theorem C: all n ≤ 300002. PROVED (computer-assisted for a finite set of cases).

**Theorem 5.** Every nontrivial monotone regular-uniform property on n ≤ 300002 vertices is evasive.

*Proof.* By Theorem 3, only n = 2u with u odd and r_0 = 2k even remain, for 3 ≤ u ≤ 150001 and 1 ≤ k ≤ u-1 (n = 2 is trivial). By Theorem 4 it suffices to find, for each such pair (u, k), a prime power I | u with S_I(k) ≠ 0. The program `certify.cpp` (beside this report) goes through all 5,625,075,000 pairs. 5,524,007,712 of them fall under criteria (i)–(v), which are proved by hand above. For each of the remaining 101,067,288 pairs it evaluates S_I(k) modulo the prime 1,000,000,007 for the prime powers I | u in turn, and it finds a nonzero residue every time. An integer with a nonzero residue modulo a prime is nonzero. The run reports 0 uncertified pairs and takes about 50 seconds. This is a computer-assisted proof of the finite statement only. ∎

## 6. Corollary: examples. PROVED (given 3–5).

Each property below is monotone increasing and regular-uniform, so it is evasive for every n covered by Theorems 3–5 and every level at which it is nontrivial:
1. **Degree-sequence properties**, h(G) = φ(sorted degree sequence). All r-regular graphs have the same degree sequence. This includes max degree ≥ d, min degree ≥ d, at least t vertices of degree ≥ d, and the sum of the j largest degrees ≥ s.
2. **Degeneracy ≥ d**, that is, a nonempty d-core: some subgraph has minimum degree ≥ d. An r-regular graph has degeneracy exactly r, since the graph itself has minimum degree r and every subgraph has minimum degree ≤ r. This property is not determined by the degree sequence.
3. **Maximum average degree ≥ t**, where mad(G) = max over subgraphs H of 2e(H)/v(H). For an r-regular graph mad = r. Monotonicity holds because subgraphs of G are subgraphs of G' ⊇ G.
4. **Spectral radius ≥ t**: ρ(A(G)) ≥ t. It is monotone because A ≤ A' entrywise implies ρ(A) ≤ ρ(A') for nonnegative matrices (Perron–Frobenius), and ρ = r for r-regular graphs.

For each, r_0 is the least r ∈ R at or above the level. Some special cases were already known by other means: max degree ≥ 2 is containment of the path P_3, and degeneracy ≥ 2 is "contains a cycle". The class-level statement and items 3 and 4 are not in the sources we checked.

## 7. Obstruction: what Z_n and the other regular groups cannot do. PROVED.

**Proposition 7.** (a) Let n be even and r_0 even, and let Γ be any transitive group on [n] whose orbit weights consist of a single 1 with all the others even. Then S_Γ(r_0) = 0 for every regular-uniform h. In particular this holds for Γ = Z_n, so in this case the fixed-point criterion with Z_n (or with any dihedral D_n, which has the same edge-orbits) carries no information about such h.
(b) Let n = 2u with u odd, and let Γ act regularly on [n] with a normal p-subgroup P and Γ/P cyclic. Then the number of involutions of Γ is a power of p, and the weights are I = p^b ones and (n-1-I)/2 twos. So, among regular groups, the family Γ_I of Section 4 realises every generating function that is available, and only the involution count I matters.

*Proof.* (a) Π_O(1-x^{w_O})/(1-x) = Π_{O: w_O even}(1-x^{w_O}) is a polynomial in x^2, so its coefficient at the odd exponent r_0-1 is 0. For Z_n with n even, the weights are 2 (for d < n/2) and 1 (for d = n/2). D_n has the same edge-orbits, because a reflection maps the distance-d class to itself.
(b) A Sylow 2-subgroup has order 2, say ⟨t⟩, so the involutions are the conjugates of t. Since Γ/P is abelian, every conjugate of t lies in the coset tP, so it lies in the group P⟨t⟩. In P⟨t⟩ the subgroups of order 2 are complements to the normal Hall subgroup P, so by the Schur–Zassenhaus theorem they are all conjugate under P. Hence the conjugacy class of t is its P-class, which has size |P : C_P(t)|, a power of p. The weights follow from (★). ∎

Proposition 7 explains why Theorem 3 cannot be completed for n ≡ 2 (mod 4) with the cyclic group, and why an arithmetic statement such as item 8 is exactly what remains for regular groups. Non-regular transitive groups give other weight multisets and are not covered by this proposition.

## Enumeration-only data

These are checks, not theorems.
- `orbits.cpp`: for every n ≤ 70 the program builds the permutation groups Z_n, Z_2 × Z_{n/2} and Z_{u/I} × D_I explicitly, computes their edge-orbits and weights, and evaluates S_Γ(r_0) exactly. The weight multisets agree with (★); for example, for n = 30 they are {1, 2^14}, {1^3, 2^13} and {1^5, 2^12}. Every realisable r_0 has some group with S ≠ 0, and Z_n gives S = 0 in all 595 pairs with n even and r_0 even, as Proposition 7(a) predicts.
- `checkcrit.cpp`: the congruences (M_p) for primes p ≤ 97 and (M_4) were compared with direct evaluation of S_I(k) mod p and mod 4 for all odd u ≤ 1001: 847,442 comparisons, no mismatch.
- `dtree6.cpp`: exact minimax over all 3^15 partial assignments for n = 6. D = 15 for min degree ≥ 2, 3, 4; max degree ≥ 2, 4; degeneracy ≥ 3, 4; mad ≥ 3, 4. (n = 6 is in any case covered by Theorem 4(i) and by Kahn–Saks–Sturtevant's n = 6 theorem.)
- `scan3.cpp`: for u ≤ 1500, I = the smallest prime factor of u alone already gives S_I(k) ≠ 0 for all k.
- `scan4.cpp`: among all odd I ∈ [3, u] with u ≤ 301 (not only divisors), S_I(k) = 0 occurs only for (u, I, k) = (19, 9, 3), (19, 9, 16), (67, 9, 10), (67, 9, 57). In none of these does I divide u.

## Open questions

1. (Item 8) For every odd u and 1 ≤ k ≤ u-1, is there a prime power I | u with [x^{2k-1}](1-x)^{I-1}(1-x^2)^{(2u-1-I)/2} ≠ 0? A stronger version, with I the smallest prime factor of u, holds for u ≤ 1500. These coefficients are binary Krawtchouk values K_{2k-1}(u-1+c; 2u-2), so the question is about integral zeros of Krawtchouk polynomials near the centre. A yes answer makes Theorem 3 hold for every n.
2. Can non-regular transitive Oliver groups, which allow odd weights ≥ 3, settle the remaining pairs uniformly?
3. Can the method extend from regular-uniform properties to properties whose value on vertex-transitive graphs depends only on the degree? Lemma 2 needs only uniformity on the Γ-invariant graphs of the chosen Γ, so every statement above already holds for properties uniform on the Cayley graphs of the groups used.

## Relation to earlier work

The tool is the fixed-point method of Kahn, Saks and Sturtevant (Combinatorica 1984), which proves the conjecture for prime-power n and n = 6, together with Oliver's theorem. The exposition and theorem numbers we cite are from Miller (arXiv 1306.0110). Yao proved the bipartite case. The best general lower bound we found is D(h) ≥ (1/3 − o(1))n² (Scheidweiler and Triesch, SIAM J. Discrete Math. 27 (2013) 257–265), which improves 8n²/25 (Korneffel and Triesch, Combinatorica 2010) and n²/4 − o(n²) (Kahn–Saks–Sturtevant). The case n = 10 is open (Engström; Angel–Borja). Earlier applications use groups whose only invariant graphs are trivial, or block groups for containment properties. That includes the subgraph-containment results of Chakrabarti, Khot and Shi, and the arrays, digraphs and coloured graphs in the repository folder ExactQueryComplexityIII. Here we instead fix the class of properties so that the quotient complex is a weight-threshold complex, and evasiveness becomes nonvanishing of a single signed subset count. This is the subset-counting witness of UniversalEngineDiscovery, applied after quotienting by a symmetry group as in UniversalEngineTransport. The approach covers every n except part of the residue class 2 mod 4, with no restriction to prime powers. We did not find the regular-uniform class, or its evasiveness, in the literature we checked. The class includes natural properties (degeneracy, maximum average degree, spectral radius) that are not subgraph-containment properties.
