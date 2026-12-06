# The one-value pairing problem over other coefficient rings

Throughout, R is a commutative ring, B : R^m × R^n → R is a fixed R-bilinear map, and PAIR_R(B) is the problem: given a finite bipartite graph with an R-label c_ij on each edge, decide whether there are vectors u_i ∈ R^m, v_j ∈ R^n with B(u_i, v_j) = c_ij on every edge. Over Z this is the problem of `OneValueIntegralPairings/Scalar.md`, whose Theorem 1 gives P / NP-complete / computably enumerable complete at rational rank ≤1 / 2 / ≥3. Encodings: residues modulo N in binary; integers and elements of fixed number rings by binary coordinates in a fixed integral basis; polynomials over a finite field by their dense coefficient lists. Reductions are polynomial-time many-one (Karp) unless stated otherwise. Invertible changes of basis over R on either side preserve feasibility in both directions, so B may be replaced by any matrix equivalent to it over R.

A vertex is *active* if it is incident to a nonzero label. Over a domain, inactive vertices may be set to zero and a zero label between two active vertices of a rank-one problem rejects; these standard reductions are used without comment.

---

## Result A. Finite cyclic rings: a P / NP-complete dichotomy

**Theorem A.** Let N ≥ 2 and let B be a fixed matrix over Z/N. For each prime power p^k exactly dividing N let r_p be the number of nonzero entries of the Smith normal form of B over Z/p^k. Then PAIR_{Z/N}(B) is in P if r_p ≤ 1 for every p, and NP-complete otherwise. Hardness holds with a fixed finite set of labels. In particular, over a finite prime field F_p (and by the same proof over any finite field F_q) PAIR is in P at rank ≤ 1 and NP-complete at every rank ≥ 2.

So over finite cyclic rings the computably enumerable phase disappears and rank two and rank three coincide.

**Extends.** `OneValueIntegralPairings/Scalar.md`, Theorem 1 (ring Z) and Theorem 2 (the residue analysis modulo q, which is the case Z/4, form diag(1,2), signed units, of the exceptional case below). The rank-two projective-line palette over finite rings for the plain dot product and {0,1} labels is in `RankTwoCompletionFallout/coloring/ChromaticCompletion.md`; the rank-one algorithm, the non-unimodular Smith forms and the exceptional 2-adic case are not treated there.

### A.0 Reductions

NP membership is immediate: a witness is a list of residue vectors. By the Chinese remainder theorem Z/N ≅ ∏ Z/p^k; vectors, labels and the bilinear map decompose coordinatewise, and an instance is feasible iff each of its p-components is feasible. Conversely an instance for the p-component embeds into Z/N by choosing labels ≡ 0 modulo N/p^k (the other components are then solved by zero vectors). So it suffices to treat R = Z/p^K.

Over Z/p^K choose the Smith form diag(p^{a_1}, …, p^{a_r}) with a_1 ≤ … ≤ a_r < K (lift B to Z, take the integral Smith form, reduce; unit factors are absorbed into the basis change). If r = 0 the problem is trivial. Every label must be divisible by p^{a_1} (else reject), and dividing the equation Σ p^{a_i} x_i y_i ≡ c by p^{a_1} gives the equivalent problem over Z/p^{K'}, K' = K − a_1, for diag(1, p^{b_2}, …, p^{b_r}) with b_i = a_i − a_1 (only residues of the coordinates modulo p^{K'} matter). Write K for K' below.

### A.1 Rank one is in P

Here the equation is x_i y_j ≡ c_ij (mod p^K). Write each value as x = p^{v} u with v ∈ {0,…,K} (v = K for x = 0) and u ∈ G = (Z/p^K)^*; the unit u matters only modulo p^{K−v}. For a label c ≠ 0 write c = p^e u_c with e < K. Then

* xy = c holds iff v_x + v_y = e and u_x u_y ≡ u_c (mod p^{K−e});
* xy = 0 holds iff v_x + v_y ≥ K.

(The first: xy = p^{v_x+v_y} u_x u_y, and two elements p^{e}w, p^{e'}w' with units w,w' and e,e' < K are equal iff e = e' and w ≡ w' mod p^{K−e}.) Note that K − e ≤ K − v_x, so the unit condition depends only on residues that x determines; and any choice of u ∈ G yields a legitimate value p^v u.

Algorithm. Set inactive vertices to 0; they satisfy every incident (zero) label. In each component A of the graph of nonzero labels choose a left root and propagate valuations: left vertices get v = α_x + t_A, right vertices v = β_y − t_A, with integers α, β; reject if a cycle is inconsistent. The admissible values of t_A form an integer interval I_A (all valuations in the component nonnegative; upper bounds e < K are then automatic). The unit constraints u_x u_y ∈ u_c H_{K−e}, where H_j is the kernel of G → (Z/p^j)^*, do not involve t_A. They form a system of coset equations in the fixed finite abelian group G, decidable in polynomial time (it is a system of linear equations over a fixed finite abelian group; equivalently a CSP with the Maltsev polymorphism x y^{-1} z). A zero label inside a component imposes α_x + β_y ≥ K, independent of t_A. A zero label between active vertices x ∈ A (left) and y ∈ C (right) imposes t_A − t_C ≥ K − α_x − β_y. The remaining problem is a system of difference constraints t_A − t_C ≥ w over integer intervals, solvable in polynomial time (shortest paths; or: start each t_A at max I_A and repeatedly lower a violated variable to the largest admissible value, rejecting if an interval empties; each variable takes at most 2K+1 values, and the iterate always dominates every solution). The conditions listed are necessary and, by the two displayed equivalences, sufficient. □

### A.2 Two nonzero Smith entries: NP-hardness

Assume r ≥ 2 after normalisation, pairing P(x,y) = Σ_i p^{b_i} x_i y_i over Z/p^K with b_1 = 0. Let s = #{i : b_i = 0}.

**Case s ≥ 2 (projective palette).** Given a graph G, introduce a row L_i for each vertex, a fresh column with label 1 at L_i (pendant), and for each oriented edge i → j one fresh column with label 1 at L_i and 0 at L_j. Modulo p the pairing is the dot product on the first s coordinates. In a solution let ℓ_i ∈ F_p^s be the reduction of the first s coordinates of L_i. The pendant gives ℓ_i ≠ 0. On an edge column ω, ℓ_i·ω = 1 and ℓ_j·ω = 0, so ℓ_i is not a multiple of ℓ_j. Thus i ↦ [ℓ_i] ∈ P^{s−1}(F_p) is a proper colouring. Conversely, given a proper colouring with points of P^{s−1}(F_p), give each colour a representative in {0,…,p−1}^s and put L_i = (rep, 0, …, 0). A pendant column is rep_j^{-1} e_j for a unit coordinate j. For an edge, the two representatives are independent modulo p, so some 2×2 minor is a unit and the two equations with right side (1,0) are solvable exactly on those two coordinates. Hence feasibility is (p^s−1)/(p−1)-colourability, and (p^s−1)/(p−1) ≥ p+1 ≥ 3.

**Case s = 1 (normalised palette).** Let 1 ≤ b_2 ≤ … ≤ b_r < K. Use one shared column E with label 1 at every row L_i, and for each oriented edge i → j a fresh column with label p^{K−1} at L_i and 0 at L_j.

*Normalisation.* In a solution, x_1(L_i)E_1 ≡ 1 mod p, so E_1 is a unit. Let C be the block matrix with first column E, C = [[E_1, 0],[E', I]] (E' the remaining coordinates of E), and A^T = [[E_1^{-1}, 0],[−D'E'E_1^{-1}, I]] with D' = diag(p^{b_2},…,p^{b_r}). A direct multiplication shows A^T D = D C^{-1}, hence A^T D C = D with D = diag(1, D'); both A and C are invertible. Replacing every row u by A^{-1}u and every column v by C^{-1}v preserves all pairings and sends E to e_1. So we may assume E = e_1, whence x_1(L_i) = 1 for all i.

*Edge analysis.* With x_1 = 1, an edge column y must satisfy y_1 + S_i = p^{K−1}, y_1 + S_j = 0, where S = Σ_{m≥2} p^{b_m} x_m y_m. Since y_1 is free, this is solvable iff Σ_{m≥2} p^{b_m}(x_m(i) − x_m(j)) y_m = p^{K−1} is solvable, i.e. iff p^{K−1} lies in the ideal generated by the p^{b_m}(x_m(i)−x_m(j)), i.e. iff for some m ≥ 2, x_m(i) ≢ x_m(j) (mod p^{K−b_m}). Put κ(i) = (x_m(i) mod p^{K−b_m})_{m≥2}, an element of a set of size Q = ∏_{m≥2} p^{K−b_m}. Edges are satisfiable iff κ is a proper colouring. Conversely a proper colouring with this palette gives rows (1, lifts of κ), E = e_1, and solvable edge columns. So feasibility is Q-colourability. Q ≥ 3 unless p = 2, r = 2, b_2 = K − 1.

**Exceptional case (Klein palette).** p = 2, r = 2, pairing x_1y_1 + 2^{K−1}x_2y_2 over Z/2^K, K ≥ 2. Put z = 1 + 2^{K−1}, an element of order 2 in G = (Z/2^K)^*. For each oriented edge i → j use one fresh column with label z at L_i and 1 at L_j. Every active vertex has odd first coordinate, and for odd x_1y_1, x_1y_1 + 2^{K−1}x_2y_2 = x_1y_1 z^{be}, where b ≡ x_2, e ≡ y_2 mod 2. The two equations of an edge column (y_1 odd, e ∈ F_2 free) give x_1(i)/x_1(j) · z^{(b_i−b_j)e} = z. Hence the pair (x_1(i)/x_1(j), b_i + b_j) ∈ G × F_2 must lie in V∖{1}, where V = ⟨z⟩ × F_2 is a Klein four-group: if b_i = b_j the ratio is z; if b_i ≠ b_j it is z (e = 0) or 1 (e = 1). Conversely, any values with this property are realised (choose e as indicated, y_1 = x_1(j)^{-1} z^{−b_j e}, y_2 = e, x_2 = b). So feasibility is the existence of φ : V(G) → G × F_2 with φ(i)φ(j)^{-1} ∈ V∖{1} on every edge. On a connected component all values lie in one coset of V and adjacent values differ, so this is 4-colourability (V∖{1} is closed under inverses, and colours may be taken in V). For K = 2 this is the signed-unit case q = 2 of `OneValueIntegralPairings/Scalar.md`.

In every case with two nonzero Smith entries we get exact k-colourability for a fixed k ≥ 3, which is NP-complete (Garey–Johnson–Stockmeyer). The labels used are {0, 1, p^{K−1}, z}, rescaled by p^{a_1}. □

**Status.** PROVED (self-audited).

**Self-audit.** Smallest cases checked by hand: Z/2 with the dot product on (Z/2)^2 gives 3-colourability (P^1(F_2)); Z/4 with diag(1,2) gives 4-colourability, matching `Scalar.md`; Z/8 with diag(1,4): z = 5, V = {1,5}×F_2, 4-colourability; Z/8 with diag(1,2): s = 1, b_2 = 1, Q = 2^{2} = 4 ≥ 3, normalised palette. Rank one over Z/4: x y = 2 forces one unit and one element 2·unit (valuations 0+1), x y = 0 between actives forces both valuations 1, consistent with the difference constraints.

**Why new.** Searched the repository for finite-ring and residue-ring versions (`RankTwoCompletionFallout`, `RankTwoAndRingUniversality`, `ManinAIFrontiers/completion`, the base package). The palette for plain dot products over finite rings is known (`ChromaticCompletion.md`); the complete Smith-form dichotomy, the rank-one polynomial algorithm over Z/p^K, and the exceptional Klein case were not found.

**Weakest step.** The CRT decomposition requires the reader to accept Smith normal form over Z/p^K of an arbitrary matrix over Z/N; this is standard (lift, integral Smith form, reduce).

---

## Result B. A palette lemma: rank two is NP-hard over every principal ideal domain with a finite residue field

**Theorem B.** Let R be a principal ideal domain and B a rank-two form over R with Smith entries d, dq. Suppose R has a prime f not dividing q whose residue field R/f is finite of size Q. Then PAIR_R(B) is NP-hard, already for instances with labels in the fixed set {0, dqH} (H a fixed element defined below): such instances are feasible exactly when a graph is (Q+1)-colourable.

Instances: R = Z[1/m] for every m ≥ 1 (any prime not dividing mq); every number ring that is a PID, real or imaginary; F_q[t] (any irreducible not dividing q); Z_p when p ∤ q. For Z this reproves the rank-two hardness of `Scalar.md` with the alphabet {0, dqH}.

**Proof.** Divide by d and use the normal form of `Scalar.md`: the pairing is det(z, w) with rows z ∈ L_q = R ⊕ qR and columns w ∈ R^2 unrestricted. Choose Q+1 vectors W_0, …, W_Q ∈ R^2 reducing to the Q+1 distinct points of P^1(R/f) (for example (1,0) and (a,1) over lifts a of residues), and put H = ∏_{a<b} det(W_a, W_b), not divisible by f. Put λ = qH.

Given a graph, use a column W_i for every vertex, one fresh row with label λ at W_i (pendant) for every vertex, and for every oriented edge i → j one fresh row with label λ at W_i and 0 at W_j.

*Colouring ⇒ feasible.* Let W_i be the representative of the colour of i. Pendant row: qH·u with det(u, W_i) = 1 (W_i is primitive); it lies in qR^2 ⊂ L_q. Edge row: z = μ W_j with μ = qH/det(W_j, W_i) ∈ qR, so z ∈ L_q, det(z, W_j) = 0, det(z, W_i) = qH.

*Feasible ⇒ colouring.* Reduce modulo f; q and H are units there. The pendant gives W_i ≢ 0. On an edge row, det(z, W_i) ≢ 0 and det(z, W_j) = 0; if W_i were proportional to W_j modulo f the first would vanish. So the classes [W_i] ∈ P^1(R/f) form a proper colouring with Q+1 colours.

Q+1 ≥ 3, so (Q+1)-colourability is NP-complete. □

**Status.** PROVED (self-audited). This is the method of `RankTwoCompletionFallout/coloring/ChromaticCompletion.md` adapted to arbitrary Smith ratio q and to rings with infinite unit groups; the label qH is what makes the construction compatible with the row lattice L_q.

**Weakest step.** None of substance; the only care needed is that the edge row must be a multiple of q, which the factor q in λ provides.

**Remark (Z[1/m] explicitly).** With ℓ the least prime not dividing m and q = 1, the points ∞, 0, 1, …, ℓ−1 have pairwise determinants in {±1, …, ±(ℓ−1)}, all units of Z[1/m]; so H is a unit, the labels can be {0,1}, and the instance is exactly (ℓ+1)-colourability.

---

## Result C. Polynomial rings: rank two has polynomial-degree witnesses, by a retraction of Nagao's amalgam

**Theorem C.** Let k be a field, R = k[t], and B a fixed rank-two form over R. If an instance of PAIR_R(B) is feasible, it has a solution all of whose coordinates have degree at most

  Δ = n_0 + 9 deg q + |V| (2 deg q + 5 n_0),

where after dividing by the first Smith entry d the labels have degree ≤ n_0, dq is the second Smith entry and |V| is the number of vertices. Consequently:

1. **k finite.** PAIR_{F_q[t]}(B) is NP-complete for every rank-two B (membership by guessing coordinates of degree ≤ Δ; hardness by Theorem B).
2. **k arbitrary.** PAIR_{k[t]}(B) reduces in polynomial time to the solvability over k of a system of quadratic equations whose constants are the coefficients of the labels and of B. If the Smith ratio q is a unit, the converse reduction holds too: after a fixed basis change B becomes d·det, and for labels in k an instance of det is feasible over k[t] iff it is feasible over k (map t ↦ 0 one way, inclusion the other). Since rank-two completion over a field k is polynomially equivalent to the existential ring theory of k (`RankTwoAndRingUniversality/RankTwoCompletion.md`), rank two over k[t] has exactly the complexity of rank two over k. For example, over Q[t] it is equivalent to Hilbert's tenth problem over Q.

Together with Result D (rank ≥ 3) and the rank-one algorithm below, F_q[t] has exactly the integer trichotomy P / NP-complete / c.e.-complete, with a group-theoretic upper bound that is much more elementary than the compressed exponent equations used over Z.

### C.1 Rank zero and one

Rank zero is trivial. At rank one divide by the Smith entry, then propagate x_i = α_i θ, y_j = β_j/θ with α, β ∈ k(t) along spanning trees of the nonzero components, checking all edges. Since R is a PID, every admissible θ is a multiple of L = lcm of the reduced denominators of the α_i, and if some multiple makes all β_j/θ polynomial then L does. This is the argument of `Scalar.md` with Z replaced by k[t]; polynomial gcd arithmetic is polynomial time over finite fields and over Q.

### C.2 Normal form and transfers

Divide by d; the pairing is det(z, w) with rows z ∈ L_q = R ⊕ qR and columns w ∈ R^2 (`Scalar.md`). Write T^s = [[1,s],[0,1]], P = {T^s : s ∈ R} (the stabiliser of e_1 in SL_2(R)), D_u = diag(u, u^{-1}).

Fix a solution. Set inactive vertices to zero. Every active vector is z_v = b_v g_v e_1 with b_v its content (a gcd of its coordinates) and g_v ∈ SL_2(R) (a primitive vector (x,y) with ux + vy = 1 is the first column of [[x,−v],[y,u]]). b_v divides every incident label, so deg b_v ≤ n_0. For an edge e = (i,j) between active vertices put h_e = g_i^{-1} g_j. Since det(g_i e_1, g_j e_1) = det(e_1, h_e e_1) = (h_e)_{21}:

* a label c ≠ 0 means (h_e)_{21} = k_e := c/(b_i b_j), deg k_e ≤ n_0;
* a label 0 means (h_e)_{21} = 0, so h_e = D_u T^{s} with u ∈ k^* (the diagonal entries are units of R).

For c ≠ 0 let a_e = (h_e)_{11} mod k_e (deg a_e < deg k_e, or a_e = 0 if k_e ∈ k^*), coprime to k_e, and choose A_e ∈ SL_2(R) with first column (a_e, k_e) and all entries of degree ≤ n_0 (Bezout). Then h_e = T^{s_e} A_e T^{t_e} for some s_e, t_e ∈ R: left multiplication by T^{−s_e}, s_e = ((h_e)_{11} − a_e)/k_e, makes the first column (a_e, k_e), and A_e^{-1}T^{−s_e}h_e fixes e_1, so lies in P. For c = 0 put A_e = D_u.

**Lemma C.2 (bounded constants).** Write B_W = {[[a,b],[0,a^{-1}]] : a ∈ k^*, b ∈ W} for a k-subspace W of R, and G_W = ⟨SL_2(k), B_W⟩. Every M ∈ SL_2(R) with entries of degree ≤ n lies in G_W whenever W ⊇ k[t]_{≤2n}.

*Proof.* Run the Euclidean algorithm on the first column of M by left multiplication with [[1,−c],[0,1]] ∈ B_W, with w[[1,c],[0,1]]w^{-1} = [[1,0],[−c,1]] (w = [[0,−1],[1,0]] ∈ SL_2(k)) and with w itself for swaps. The quotients c have total degree ≤ n, so the accumulated product E has entries of degree ≤ n and EM = [[u, b'],[0,u^{-1}]] with u ∈ k^* and deg b' ≤ 2n. Hence M = E^{-1}[[u,b'],[0,u^{-1}]] ∈ G_W. □

### C.3 The retraction

**Nagao's theorem** (H. Nagao, *On GL(2, K[x])*, J. Inst. Polytech. Osaka City Univ. 10 (1959); J.-P. Serre, *Trees*, Ch. II §1.6, Theorem 6): for every field k, SL_2(k[t]) = SL_2(k) *_{B(k)} B(k[t]), where B(·) denotes upper triangular matrices of determinant one.

Let m = 2n_0 and W = k[t]_{<deg q} ⊕ q·k[t]_{≤m} (if q is a unit, W = k[t]_{≤m}). Define π : R → W by π(r + qS) = r + q τ_m(S), where r is the remainder of division by q and τ_m truncates to degree ≤ m. Then π is k-linear, π|_W = id, k ⊆ W, π(s) ≡ s (mod q). W contains k[t]_{≤ deg q + m} ⊇ k[t]_{≤2n_0}.

Define π̃ : B(R) → B(R), [[a,b],[0,a^{-1}]] ↦ [[a,π(b)],[0,a^{-1}]]. It is a homomorphism: the product has upper-right entry ab' + a'^{-1}b with a, a' ∈ k, and π is k-linear. It is the identity on B(k). By the universal property of the amalgam, id on SL_2(k) and π̃ on B(R) define a homomorphism ρ : SL_2(R) → SL_2(R) whose restriction to G_W is the identity (it fixes the generators). In particular ρ(A_e) = A_e by Lemma C.2, ρ(T^s) = T^{π(s)} and ρ(D_u T^s) = D_u T^{π(s)}.

### C.4 The new solution

Put h'_e = ρ(h_e) = T^{π(s_e)} A_e T^{π(t_e)} (or D_u T^{π(s)}). Upper unitriangular factors on either side do not change the (2,1) entry, so (h'_e)_{21} = (h_e)_{21}. Each h'_e ≡ h_e (mod q) entrywise. For any closed walk in the active graph the product of the h_e^{±1} is I (it telescopes), so the product of the h'_e^{±1} is ρ(I) = I.

In each component fix a root r and a matrix g'_r ∈ SL_2(R) with g'_r ≡ g_r (mod q) and degree ≤ 9 deg q (if q is a unit, g'_r = I). Such a lift exists: R/q is artinian, hence a finite product of local rings, so for the unimodular first column (ā, c̄) of ḡ_r some x̄ makes ā + x̄c̄ a unit (componentwise: x̄ = 0 if ā is a unit, else x̄ = (1−ā)c̄^{-1}); then ḡ_r is a product of at most nine elementary matrices (one shear to make the corner a unit, one lower and one upper shear, and the six-shear Whitehead factorisation of diag(ū, ū^{-1})), and lifting each shear entry to degree < deg q gives g'_r.

Define g'_v = g'_r · (product of h'^{±1} along the tree path from r to v). By the cycle identity, g'^{-1}_i g'_j = h'_e on every edge, tree or not. Put z'_v = b_v g'_v e_1. Then det(z'_i, z'_j) = b_i b_j (h'_e)_{21} equals the prescribed label on every edge. Since g'_v ≡ g_v (mod q), the row condition b_v (g'_v)_{21} ≡ 0 (mod q) still holds, so every row lies in L_q. Inactive vertices stay zero. Degrees: deg h'_e ≤ 2(deg q + m) + n_0 = 2 deg q + 5n_0, paths have fewer than |V| edges, so deg z'_v ≤ n_0 + 9 deg q + |V|(2 deg q + 5n_0) = Δ. □

### C.5 The consequences

(1) For k = F_q: guess all coordinates of degree ≤ Δ and check every edge; Δ is polynomial in the dense input length. Hardness is Theorem B with any irreducible f ∤ q.

(2) For arbitrary k: introduce unknown coefficients for all coordinates of degree ≤ Δ; each edge equation becomes a list of quadratic equations in these unknowns, one per coefficient of t. For the converse with q a unit, a fixed basis change over k[t] turns B into d·det, so PAIR_{k[t]}(B) with labels d·c is equivalent to PAIR_{k[t]}(det) with labels c. Given an instance of PAIR_k(det) (labels c ∈ k), use the same instance over k[t]: a solution over k is one over k[t], and evaluation at t = 0, a ring retraction k[t] → k fixing the labels and the form det, maps a solution over k[t] to one over k. With `RankTwoAndRingUniversality/RankTwoCompletion.md` this gives the stated equivalences; over Q the constants are rational and are expressed by polynomial-size circuits in 0 and 1.

**Status.** PROVED (self-audited).

**Self-audit.** (i) The retraction really is a homomorphism only because π is k-linear and the diagonal entries of B(R) are constants; both hold. (ii) A possible false step is "ρ fixes A_e": A_e has entries of degree ≤ n_0 and Lemma C.2 places it in G_{k[t]≤2n_0} ⊆ G_W. (iii) The congruence for the row lattice is preserved because the root lift agrees with g_r modulo q and all transfers agree modulo q; left multiplication by a matrix not congruent to I would break it, which is why the root is lifted rather than set to I. (iv) Smallest test: F_2[t], q = 1, the 3-cycle colouring gadget of Theorem B: Δ is a small constant and solutions with constant coordinates exist, as the palette proof shows.

**Why new.** The repository has no occurrence of Nagao's theorem or of polynomial-ring coefficients for these problems; the web search for rank-two completion over F_q[t] found nothing. Over Z the upper bound needs virtually special groups and compressed exponent equations; over k[t] a direct degree bound holds.

**Weakest step.** The lift g'_r with degree O(deg q) via stable range one of R/q; it is only needed when q is not a unit.

---

## Result D. Rank three over principal ideal domains with universal Diophantine sets

**Theorem D.** Let R be a computable principal ideal domain in which every computably enumerable subset of R^s is Diophantine over R (polynomials with coefficients in R). Then for every fixed form B of rank r ≥ 3 over R, PAIR_R(B) is computably enumerable complete. This applies to:

* R = Z[1/m] for every m ≥ 1, since Z is Diophantine over Z[1/m] for finite sets of inverted primes (single prime: Kim and Roush; finite S: Shlapentokh's theory of Diophantine classes, see Eisenträger–Everest, *Descent on elliptic curves and Hilbert's tenth problem*, Proc. AMS 2009, and Cerda-Romero–Martínez-Ranero), combined with the Davis–Putnam–Robinson–Matiyasevich theorem;
* R = F_q[t] (Demeyer, *Recursively enumerable sets of polynomials over a finite field are Diophantine*, Invent. Math. 170 (2007));
* R = O[t] for any recursive subring O of a number field, in particular Q[t] (Denef, *The Diophantine problem for polynomial rings and fields of rational functions*, Trans. AMS 242 (1978); Demeyer, *Diophantine sets of polynomials over number fields*, Proc. AMS 138 (2010)).

**Proof.** This is the proof of the rank-three part of `Scalar.md` with Z replaced by R; we list the points where properties of Z were used.

*Frame lemma.* Pinning the Smith frame gives A^T D C = D, so (as in `TwoOutputs.md`) hA^{-k} is integral over R for all k, whence h^r det(A)^{-k} ∈ R for all k. If det A were a nonunit δ, then h^r ∈ ∩_k δ^k R = 0 by the Krull intersection theorem in the noetherian domain R, a contradiction. So A, C ∈ GL(R), and frame normalisation, pinning of fixed test vectors and suppression of coordinates beyond the third work verbatim.

*Constants.* A polynomial system with coefficients in R is replaced by an integer-coefficient system plus equations ξ_k = γ for constants γ ∈ R. In Shitov's matrix 𝓑(F) (Y. Shitov, *How hard is the tensor rank?*, Definition 10 and Lemma 11) the variable ξ_k is the third coordinate of the column labelled (1,0,x_k); one extra observation against the pinned third frame row, with label d_3 γ, imposes ξ_k = γ.

*Forward direction.* If ξ ∈ R^s solves the system, Shitov's canonical factors 𝓤(ξ) have entries in R (integer polynomials in ξ), and the scaled rows h D_3^{-1}𝓤(ξ)_i are integral because d_i | h = d_3 for i ≤ 3 in the PID R.

*Reverse direction.* Lemma 11 of Shitov is over the fraction field; it identifies a rational solution ξ, and each ξ_k is a coordinate of an R-valued column vertex, hence lies in R.

So integer-coefficient solvability over R (with constants) reduces to PAIR_R(B); by hypothesis this problem is c.e.-complete, and enumeration of assignments gives the upper bound. □

**Status.** PROVED, relying on the cited Diophantine-definability theorems, which were not read in full here (abstracts and survey statements only).

**Weakest step.** The citation that Z is Diophantine over Z[S^{-1}] for every finite S (as opposed to undecidability of H10 alone). If only undecidability is used, the conclusion for Z[1/m] weakens to "undecidable" rather than "c.e.-complete".

---

## Result E. Rank one over a ring of integers with class number greater than one

Let K be a quadratic field, O its ring of integers, and B(x,y) = xy on O × O (labels in O, binary coordinates).

**Definition.** DIVCLASS_K: given a nonzero integral ideal M (by generators) and a class C ∈ Cl(K), decide whether M has an integral divisor D with [D] = C.

**Theorem E.** (1) PAIR_O(xy) and DIVCLASS_K are polynomial-time equivalent: DIVCLASS_K reduces many-one to PAIR_O(xy), and PAIR_O(xy) reduces to DIVCLASS_K by a conjunctive truth-table reduction. (2) If h_K = 1, both are in P; if h_K > 1, both lie in NP ∩ coNP and reduce deterministically to integer factorisation. (3) For K = Q(√−5), O = Z[√−5]: PAIR_O(xy) is polynomial-time equivalent (many-one one way, conjunctive truth-table the other) to the set

  S = { n ≥ 1 : n is even or has a prime factor ≡ 3 or 7 (mod 20) }.

The explicit instance

  [[2n, n(1+√−5)], [n(1+√−5), n(−2+√−5)]]

(complete bipartite 2×2) is feasible iff n ∈ S. In particular a polynomial-time algorithm for rank one over Z[√−5] would decide, for squarefree n all of whose prime factors split in Q(√−5), whether n is a sum of two squares; no such algorithm is known.

So the rank-one phase, which is P over Z and over every PID, becomes over a non-principal ring a factoring-type problem: in NP ∩ coNP, below factoring, and not known to be in P.

**Extends.** `OneValueIntegralPairings/Pencils.md`: quadratic-field pencils reduce to factoring (Theorem 2) and are in P for fractional ideals over a PID; it notes that for a nonprincipal maximal order the criterion is an interval containing a principal ideal, but gives no lower bound.

**Proof of (1), PAIR ⇒ DIVCLASS.** On a component of the nonzero graph, propagate x_i = s_i θ, y_j = t_j/θ (s_root = 1, s_i t_j = c_ij), checking all edges. Integrality means θ ∈ A := ∩_i s_i^{-1}O and θ^{-1} t_j ∈ O for all j, i.e. (θ) ⊆ A and (θ) ⊇ I := Σ_j t_j O. Every fractional ideal P with I ⊆ P ⊆ A is P = AD with D = A^{-1}P integral and D ⊇ A^{-1}I =: M, i.e. D | M. So the component is feasible iff I ⊆ A and M has a divisor in the class [A]^{-1}. Fractional ideal arithmetic (sums, intersections, inverses, products, containment) is rational lattice arithmetic of rank two, polynomial time; the class of a fractional ideal in the fixed field is computable in polynomial time (`Pencils.md`, ray class computation with modulus 1). Accept iff every component passes.

**DIVCLASS ⇒ PAIR.** Fix an ideal 𝔞 = (α_1, α_2) in class C. Given M, compute generators β_1, β_2 of 𝔞^{-1}M. Use rows x_1, x_2, columns y_1, y_2 and labels c_{aj} = α_a β_j ∈ 𝔞𝔞^{-1}M = M ⊆ O (all nonzero, consistent of rank one). Every solution is x_a = α_a θ, y_j = β_j/θ, and integrality is (θ) ⊆ ((α_1)+(α_2))^{-1} = 𝔞^{-1} and (θ) ⊇ 𝔞^{-1}M, i.e. (θ) = 𝔞^{-1}D with D | M and [D] = [𝔞] = C.

**Proof of (2).** h_K = 1: every class is trivial and D = O works whenever I ⊆ A. h_K > 1: `Pencils.md`, Theorem 2 (factoring reduction, NP ∩ coNP) applies to the pencil formed by the two rational coordinates of xy.

**Proof of (3).** Cl(Q(√−5)) ≅ Z/2. The prime ideals: (2) = 𝔭_2^2 with 𝔭_2 = (2, 1+√−5) nonprincipal; (√−5) principal; an odd prime p ≠ 5 is inert (principal prime (p)) unless p ≡ 1, 3, 7, 9 mod 20, when it splits as 𝔭𝔭̄; the split prime 𝔭 is principal iff p = a² + 5b², iff p ≡ 1, 9 (mod 20), and nonprincipal iff p ≡ 3, 7 (mod 20) (D. A. Cox, *Primes of the form x² + ny²*, the case n = 5). Since h = 2, a divisor of M has class C iff it has an odd number of nonprincipal prime factors with multiplicity; so M has a divisor in C iff M has a nonprincipal prime factor. A nonprincipal prime above p divides M only if p | N(M); conversely, if p | N(M) with p = 2 or p ≡ 3, 7 mod 20, some prime above p divides M, and every prime above such p is nonprincipal ([𝔭̄] = [𝔭]^{-1} = [𝔭]). So DIVCLASS(M, C) ⇔ N(M) ∈ S, and DIVCLASS(M, 1) is always true. For the displayed instance take 𝔞 = 𝔭_2, α = (2, 1+√−5), M = (n): 𝔭_2^{-1} = 𝔭_2/2 gives β = (n, n(1+√−5)/2), and the four labels α_a β_j are the displayed ones (check: 2·n(1+√−5)/2 = n(1+√−5), (1+√−5)·n(1+√−5)/2 = n(−2+√−5)). N((n)) = n² ∈ S iff n ∈ S. Finally, for squarefree n with all prime factors ≡ 1, 3, 7, 9 mod 20: n ∉ S iff all prime factors are ≡ 1, 9 mod 20, i.e. ≡ 1 mod 4, iff n is a sum of two squares. □

**Status.** PROVED (self-audited). The hardness of S itself is not claimed; it is open, as is the complexity of deciding sums of two squares.

**Self-audit.** n = 1: S ∌ 1 and the instance asks for (θ) = 𝔭_2^{-1}, nonprincipal: infeasible. Correct. n = 3: 3 ≡ 3 mod 20, (3) = 𝔭_3𝔭̄_3 with 𝔭_3 = (3, 1+√−5) nonprincipal; D = 𝔭_3 gives (θ) = 𝔭_2^{-1}𝔭_3, principal since both factors are in the nontrivial class (indeed 𝔭_2𝔭_3 = (1+√−5)); so feasible, as 3 ∈ S. n = 29 (≡ 9 mod 20, 29 = 3² + 5·2²): infeasible, 29 ∉ S. n = 2: feasible with D = 𝔭_2, θ = 1, x = (2, 1+√−5), y = (2, 1+√−5). Correct.

**Why new.** Searched the repository for nonprincipal rings in this problem family (only `Pencils.md` and `Gaussian.md` mention nonprincipal contents, neither with lower bounds) and for factoring-type rank-one phases (`RankTwoCompletionFallout/arithmetic/LocalFactorization.md` is a rank-two factoring reduction over Z). The equivalence of the rank-one phase with a class-divisor problem was not found.

**Weakest step.** No new hardness is proved: the result transfers the rank-one phase to a natural number-theoretic problem whose status is open. A factoring lower bound was attempted and not obtained: with K fixed, every query reveals only the classes of prime factors in a fixed finite group, and no way was found to extract a factor from such answers.

---

## Result F. The local–global principle by rank

Call an instance over a domain O locally feasible if it is feasible over the completion O_𝔭 for every nonzero prime 𝔭.

**Theorem F.** (1) Let K be a number field. Every locally feasible instance of rank-one PAIR_{O_K}(xy) is feasible if and only if h_K = 1. (2) Over Z the principle fails at every rank r ≥ 2.

**Proof.** (1) Over each O_𝔭 the tree parametrisation and the cycle checks are the same identities in K, and integrality at 𝔭 asks for v_𝔭(θ) in the interval [max_i −v_𝔭(s_i), min_j v_𝔭(t_j)], nonempty iff I_𝔭 ⊆ A_𝔭. So local feasibility everywhere is equivalent to I ⊆ A on every component, while global feasibility asks for a principal ideal between I and A (Result E). If h_K = 1, (θ) = A works. If h_K > 1, the instance of Result E with M = O has I = A = 𝔞^{-1} nonprincipal: locally feasible, globally infeasible (for Z[√−5] it is the displayed instance with n = 1).

(2) At rank two, `RankTwoCompletionFallout/arithmetic/LocalFactorization.md` gives fixed-mask instances of the dot product on Z^2 with no integral solution, with rational solutions whose denominators are coprime (so solutions over Z_(ℓ) for every prime ℓ, hence over every Z_ℓ). For rank r ≥ 3 with Smith entries d_1, …, d_r, pin the frame, force the coordinates beyond the first two to vanish by zero tests against the frame, and scale the rank-two instance by d_1 with the second Smith ratio absorbed as in `Scalar.md`; local solutions extend by zeros. (For a rank-two form with ratio q ≠ 1 the same instances are used with the row lattice L_q; the coprime-denominator witnesses of the cited file are for q = 1, so for general q this step is stated for q = 1 only.) □

**Status.** (1) PROVED. (2) PROVED for forms whose first two Smith entries are equal (in particular the dot product at every width); for other ratios it is a SKETCH.

**Why new.** (1): not found in the repository. (2) is a restatement of a known example.

---

## Result G. p-adic integers: the undecidable phase disappears

**Theorem G.** Let p be a prime and B a fixed integral form of rational rank r, viewed over Z_p, with integer labels in binary. Then PAIR_{Z_p}(B) is decidable for every r, in P for r ≤ 1, and NP-hard for every r ≥ 2.

**Proof.** Decidability: feasibility is an existential sentence over Z_p whose integer constants are written by polynomial-size circuits in 1; the complete theory of Q_p is decidable (Ax–Kochen; Ershov) and Z_p is first-order definable in Q_p. Rank one: Z_p is a PID with a single prime; the rank-one criterion is an interval condition on v_p(θ), computable in polynomial time. Rank ≥ 2: take the Smith form over Z_p, divide by p^{a_1}, and repeat Result A.2 over Z_p. If two Smith entries are units, the projective palette over F_p applies verbatim. Otherwise normalise the shared column E to e_1 as in A.2 (the matrices there are over Z_p) and use edge labels p^{b_2+2} and 0. An edge is satisfiable iff for some m ≥ 2, b_m + v_p(x_m(i) − x_m(j)) ≤ b_2 + 2; colours are κ(i) = (x_m(i) mod p^{b_2+2−b_m})_{m ≥ 2, b_m ≤ b_2+2}, a palette of size at least p² ≥ 4, and the converse construction is as in A.2. □

**Status.** PROVED (decidability cites Ax–Kochen–Ershov).

**Weakest step.** None beyond the cited decidability theorem. No upper complexity bound is claimed for r ≥ 2; whether rank two and rank three differ over Z_p is open.

---

## The ring × rank table

Ranks are counts of nonzero Smith entries over R (rational rank for subrings of Q-algebras). "≡ X" means polynomial-time equivalent to X.

| Ring R | rank 1 | rank 2 | rank ≥ 3 | Source |
|---|---|---|---|---|
| Z | P | NP-complete | c.e.-complete | `Scalar.md` |
| Z/N | P iff every p-component has rank ≤ 1, NP-complete otherwise | NP-complete | NP-complete | Result A |
| F_q | P | NP-complete | NP-complete | Result A; palette known (`ChromaticCompletion.md`) |
| F_q[t] | P | NP-complete | c.e.-complete | Results C, B, D |
| k[t], k any field | P (k = Q or finite) | ≤ quadratic systems over k; ≡ rank two over k when q is a unit | undecidable; c.e.-complete for k = Q | Results C, D |
| Q[t] | P | ≡ H10(Q) (q a unit) | c.e.-complete | Results C, D |
| fields Q, R, C | P | ≡ existential theory of the field (H10(Q), ∃R, Nullstellensatz) | same | KNOWN: `RankTwoAndRingUniversality`, Shitov |
| Z_p | P | decidable, NP-hard | decidable, NP-hard | Result G |
| Q_p | P | ≡ existential theory of Q_p, decidable | same | KNOWN (field theorem) |
| Z[1/m] | P | NP-hard; decidability OPEN | c.e.-complete | Results B, D |
| real quadratic PID (e.g. Z[√2]) | P (`Pencils.md`) | NP-hard (Result B); decidability OPEN | c.e.-complete (Koymans–Pagano, `HighRank.md`) | |
| imaginary quadratic, h = 1 | P | NP-complete if norm-Euclidean (`RankTwoCompletionFallout/algebra/ImaginaryQuadraticCompletion.md`); decidable and NP-hard in general (`Gaussian.md`) | c.e.-complete | KNOWN |
| quadratic O_K, h > 1 | ≡ DIVCLASS_K: NP ∩ coNP, ≤ factoring, P-membership OPEN | imaginary: decidable, NP-hard (`Gaussian.md`); real: OPEN | c.e.-complete | Result E |

Local–global: holds at rank one exactly when h_K = 1; fails over Z at rank ≥ 2 (Result F).

Phase changes along the ring axis: the c.e.-complete phase disappears over finite rings and over Z_p; the NP phase disappears over Q (rank two already ≡ H10(Q)); the P phase is lost at rank one when the class number exceeds one (it becomes a class-divisor problem); and over F_q[t] all three phases survive with an elementary group-theoretic proof of the middle one.

Open cells: rank two over Z[1/m], over real quadratic rings and over Z_p (upper bounds); P-membership of DIVCLASS_K; rank two over k[t] for infinite k when the Smith ratio q is not a unit (only the upper bound is proved).
