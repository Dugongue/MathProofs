# Three-term progression tensors: the minimum slice rank is |2G| in characteristic 2 and whenever the odd part is cyclic

## Headline

For every finite abelian group G and every field F of characteristic 2, and for every field F whenever the odd part of G is cyclic, the least slice rank of a three-term progression tensor on G with nonzero diagonal is exactly |2G|. Mack Grenfell ("Five orders for progression tensors", Hexagon 2612.03422) proved this minimum only for cyclic G (his Corollary 12) and for |G| invertible in F (remark after his Corollary 16), so the first open cases were noncyclic 2-groups such as (Z/4)^2 in characteristic 2; these are now settled, with a three-term analogue of his length-four order certificates for 2-groups (his Theorem 6) as the new ingredient.

## Results

| # | Statement | Source question | Status |
|---|-----------|-----------------|--------|
| 1 | Every finite abelian 2-group carries "separating orders" for the relabelled three-term support (explicit lexicographic construction); no nontrivial group of odd order does. | Three-term analogue of Grenfell's Theorem 6 (length-four certificates on 2-groups) and Corollary 9 | PROVED |
| 2 | If the odd part of G is cyclic, then over every field the minimum slice rank of a three-term progression tensor on G with nonzero diagonal is \|2G\|. | Hexagon 2612.03422, Corollary 12 (cyclic G only) | PROVED |
| 3 | If char F = 2, the same minimum is \|2G\| for every finite abelian G (more generally for G = H x Q with Q a 2-group and \|H\| odd and invertible in F). | Hexagon 2612.03422, remark after Corollary 16 (\|G\| invertible only) | PROVED |
| 4 | Summary: the minimum equals \|2G\| whenever char F is 0 or 2, or does not divide \|G\|, or the odd part of G is cyclic. The only remaining case is char F = l odd, l dividing \|G\|, odd part noncyclic; there the value \|2G\| is known to fail for G = (Z/l)^n with n large. | Grenfell's three-term discussion, Hexagon 2612.03422 | PROVED (from 1–3 and known results) |
| 5 | Does some Z/p with prime p >= 13 carry a deterministic certificate of length four? | Hexagon 2612.03422, end of the section "Where orders stop" | OPEN (not settled here) |

### Conventions

Throughout, G is a finite abelian group written additively and F is a field. For finite sets X_0, X_1, X_2, a function T : X_0 x X_1 x X_2 -> F is a tensor. Its **slice rank** sr(T) is the least r such that T is a sum of r functions, each of the form f(x_i) g(x_j, x_k) with {i, j, k} = {0, 1, 2}. Three standard facts are used without further comment.

- (R1) Restricting each X_i to a subset does not increase slice rank (restrict every slice).
- (R2) Relabelling each X_i by a bijection does not change slice rank.
- (R3) Extending the field does not increase slice rank (the same decomposition still works), and leaves the support unchanged.

A **three-term progression** is a triple (x, x+d, x+2d) with x, d in G, including d = 0 and steps of order two. Equivalently (x_0, x_1, x_2) is a progression iff x_0 + x_2 = 2x_1. A **three-term progression tensor** is a tensor T on G^3 vanishing off progressions; its **diagonal is nonzero** if T(a, a, a) != 0 for all a in G. Write

  mu_3(G, F) = min sr(T) over all three-term progression tensors T on G with nonzero diagonal.

Write G[2] = {g : 2g = 0} and 2G = {2g : g in G}; doubling induces a bijection G/G[2] -> 2G. A **transversal** of G[2] is a set R containing exactly one element of each coset of G[2]; then a -> -2a is a bijection R -> 2G.

**Known upper bound** (Grenfell, Hexagon 2612.03422, Corollary 12). The tensor
  P(x_0, x_1, x_2) = sum over t in 2G of 1[2x_1 = t] * 1[x_0 + x_2 = t]
is a progression tensor with all diagonal entries 1, and it is a sum of |2G| slices in direction 1. Hence mu_3(G, F) <= |2G| for every G and F. All results below are lower bounds matching this.

**Known lower bounds** (same paper): mu_3(G, F) = |2G| when G is cyclic (Corollary 12, via Theorem 11), and when |G| is invertible in F (remark after Corollary 16, via Theorem 15). For G = (Z/l)^n with l an odd prime and char F = l, the indicator of x_0 - 2x_1 + x_2 = 0 has slice rank exponentially smaller than l^n = |2G| (Croot–Lev–Pach / Ellenberg–Gijswijt polynomial method in Tao's slice-rank form, as recalled in Grenfell's section "Orders and rank"), so mu_3((Z/l)^n, F) < |2G| for n large.

### The reduction (used by Results 1–3)

**Lemma 0 (reduction).** Let R be a transversal of G[2], and let T be a three-term progression tensor on G with nonzero diagonal. Define T' on R x 2G x R by
  T'(x, z, y) = T(x, w, y), where w is the unique element of R with -2w = z.
Then (i) sr(T') <= sr(T); (ii) T'(x, z, y) != 0 implies x + y + z = 0; (iii) T'(a, -2a, a) = T(a, a, a) != 0 for every a in R.

*Proof.* T' is obtained from T by restricting positions 0 and 2 to R and position 1 to R, and then relabelling position 1 by the bijection w -> -2w from R onto 2G; (i) follows from (R1) and (R2). If T'(x, z, y) != 0 then (x, w, y) is a progression, so x + y = 2w = -z, which is (ii). (iii) is immediate. ∎

The set M = {(a, -2a, a) : a in R} is called the **matching**. Its three coordinate projections are bijections onto R, 2G and R respectively; in particular |M| = |R| = |2G|.

---

### Result 1. Separating orders on 2-groups

**Definition.** Let Q be a finite abelian group and R_Q a transversal of Q[2]. A triple of total orders (<=_0 on R_Q, <=_1 on 2Q, <=_2 on R_Q) is **separating** if for every a in R_Q the only triple (x, z, y) in R_Q x 2Q x R_Q with
  x + y + z = 0,  x >=_0 a,  z >=_1 -2a,  y >=_2 a
is (x, z, y) = (a, -2a, a).

**Proposition 1.** (a) Every finite abelian 2-group Q carries separating orders, for a suitable transversal R_Q. (b) No nontrivial finite abelian group of odd order carries separating orders.

*Proof of (a).* *Cyclic case* Q = Z/2^k, k >= 1. Take R_Q = {0, 1, ..., 2^(k-1) - 1} (integer representatives); since Q[2] = {0, 2^(k-1)}, this is a transversal. Let <=_0 and <=_2 both be the natural order of these integers. Every z in 2Q is congruent to -s for exactly one even integer s = s(z) in {0, 2, ..., 2^k - 2}; put z <=_1 z' iff s(z) >= s(z'). Now let a in R_Q and let (x, z, y) satisfy the four conditions. Since z is even and x + y = -z mod 2^k, the integer x + y is even, and 0 <= x + y <= 2^k - 2, so s(z) = x + y. Also s(-2a) = 2a. The condition z >=_1 -2a says s(z) <= s(-2a), that is x + y <= 2a. Together with x >= a and y >= a this forces x = y = a, hence z = -2a. (For k = 1 everything is trivial: R_Q = {0}, 2Q = {0}.)

*Products.* Suppose Q = Q' x Q'' where Q' and Q'' carry separating orders for transversals R' and R''. Then R' x R'' is a transversal of Q[2] = Q'[2] x Q''[2], and 2Q = 2Q' x 2Q''. Order each position lexicographically: compare the Q'-components in the order of Q', and if they are equal compare the Q''-components in the order of Q''. Suppose (x, z, y) satisfies the four conditions for a = (a', a''). Lexicographic x >= a implies x' >=' a' in the first component, and likewise for z and y; the Q'-components satisfy x' + y' + z' = 0 because the equation holds componentwise. By the separating property of Q', (x', z', y') = (a', -2a', a'). The first components being equal, the lexicographic inequalities now say x'' >= a'', z'' >= -2a'', y'' >= a'' in the orders of Q'', and the separating property of Q'' gives (x'', z'', y'') = (a'', -2a'', a''). Since every finite abelian 2-group is a product of cyclic 2-groups, induction on the number of factors proves (a).

*Proof of (b).* Let |Q| be odd, Q nontrivial, and let p be a prime dividing |Q|. Then Q[2] = 0, R_Q = Q, 2Q = Q. Restricting all three orders to a subgroup P of order p keeps the separating property (all four conditions are inherited, and the equation stays inside P because -2a is in P for a in P). So assume Q = Z/p. For a in Z/p let U_0 = {x - a : x >=_0 a}, U_1 = {z + 2a : z >=_1 -2a}, U_2 = {y - a : y >=_2 a}; each contains 0, and the separating property says that (0, 0, 0) is the only solution of u_0 + u_1 + u_2 = 0 in U_0 x U_1 x U_2. By the Cauchy–Davenport theorem, |U_0 + U_2| >= min(p, |U_0| + |U_2| - 1), and U_0 + U_2 meets -U_1 only in 0, so |U_0 + U_2| + |U_1| <= p + 1. If |U_0| + |U_2| - 1 <= p this gives |U_0| + |U_1| + |U_2| <= p + 2. Otherwise U_0 + U_2 = Z/p, so |U_1| = 1, U_1 = {0}, and uniqueness of the trivial solution says U_0 ∩ (-U_2) = {0}, whence |U_0| + |U_2| <= p + 1 and again |U_0| + |U_1| + |U_2| <= p + 2. Hence (|U_0| - 1) + (|U_1| - 1) + (|U_2| - 1) <= p - 1 for every a. In each fixed order, the number of elements above a, summed over all a, is p(p - 1)/2, and a -> -2a is a bijection, so summing over a gives 3p(p - 1)/2 <= p(p - 1), which is false. ∎

Part (b) is the three-term counterpart of Grenfell's Corollary 9 and explains why the odd part of G needs a different tool (windows or characters) below.

**Corollary 1 (2-groups).** For every finite abelian 2-group Q and every field F, mu_3(Q, F) = |2Q|.

*Proof.* Let T be a three-term progression tensor on Q with nonzero diagonal and T' the tensor of Lemma 0, for the transversal R_Q of Proposition 1(a). Order the three positions by the separating orders. If a support point (x, z, y) of T' is coordinatewise at least (a, -2a, a), then x + y + z = 0 by Lemma 0(ii), so it equals (a, -2a, a). Thus every point of the matching M is maximal in the support of T' for the product order, and the points of M differ in every coordinate. Grenfell's Lemma 3 (the Tao–Sawin pivot lemma; Hexagon 2612.03422) gives sr(T') >= |M| = |2Q|, and Lemma 0(i) gives sr(T) >= |2Q|. The upper bound is the known one. ∎

---

### Result 2. Groups whose odd part is cyclic, over every field

**Theorem 2.** Let G be a finite abelian group whose Sylow p-subgroups are cyclic for every odd prime p, and let F be any field. Then mu_3(G, F) = |2G|.

Write G = C x Q with C the odd part (cyclic of odd order N, identified with Z/N) and Q the Sylow 2-subgroup. Then G[2] = Q[2], 2G = C x 2Q (as 2C = C), and with R_Q and the separating orders of Proposition 1(a) the set R = C x R_Q is a transversal of G[2]. Apply Lemma 0 with this R: T' lives on X_0 = C x R_Q, X_1 = C x 2Q, X_2 = C x R_Q. Write Y_0 = R_Q, Y_1 = 2Q, Y_2 = R_Q, so X_i = C x Y_i. The support of T' lies in {x_0 + x_1 + x_2 = 0} (positions 0, 1, 2 = x, z, y), which splits into the C-equation and the Q-equation.

We need two lemmas.

**Lemma 2.1 (windows; Grenfell, Hexagon 2612.03422, Theorem 11 and its proof).** Let N >= 1 and let K_0, K_1, K_2 be subspaces of F^(Z/N). For h in Z/N and 0 <= L <= N - 1 put W(h, L) = {h, h+1, ..., h+L}. Let m_i(h) be the number of L in {0, ..., N-1} for which evaluation at h, as a functional on K_i, is not a linear combination of evaluations at the points of W(h, L) \ {h}. Then:
 (a) sum over h of m_i(h) = N dim K_i;
 (b) if S is a tensor on (Z/N)^3 supported on {x_0 + x_1 + x_2 = b} and S lies in the span of all f(x_i) g(x_j, x_k) with f in K_i (i = 0, 1, 2), then m_0(z_0) + m_1(z_1) + m_2(z_2) >= N for every z in the support of S.

*Proof.* Let rho(A) be the dimension of K_i restricted to A. The set of L counted in m_i(h) is an initial segment, and L is counted iff rho(W(h, L)) - rho(W(h+1, L-1)) = 1 (with W(., -1) empty), the difference being 0 otherwise. Summing over h turns the second term into sum over h of rho(W(h, L-1)); summing over L = 0, ..., N-1 telescopes to sum over h of rho(Z/N) = N dim K_i, proving (a). For (b), suppose m_0(z_0) + m_1(z_1) + m_2(z_2) <= N - 1. Then each m_i(z_i) <= N - 1, and at L = m_i(z_i) the evaluation at z_i is a combination of the evaluations at W(z_i, L) \ {z_i} on K_i; hence there is a vector v_i supported in W(z_i, m_i(z_i)) with v_i(z_i) = 1 and sum over w of v_i(w) f(w) = 0 for all f in K_i. Pairing S with v_0 ⊗ v_1 ⊗ v_2 kills every term f(x_i) g(...) with f in K_i, so the pairing is 0. A support point in the product of the three windows has x_i = z_i + j_i with 0 <= j_i <= m_i(z_i); the equation gives j_0 + j_1 + j_2 ≡ 0 mod N with 0 <= j_0 + j_1 + j_2 <= N - 1, so all j_i = 0. Hence the pairing equals S(z) v_0(z_0) v_1(z_1) v_2(z_2) = S(z) != 0, a contradiction. ∎

**Lemma 2.2 (projection to a fibre; Grenfell's lifting step in the proof of Theorem 13, after Karingula–Lovett).** Fix a slice decomposition of T' and let V_i be the span of its one-variable factors in direction i (functions on X_i). For S ⊆ Y_i let rho_i(S) be the dimension of V_i restricted to C x S, and for c in S let K_i(c, S) be the space of restrictions of V_i to C x S that vanish off C x {c}, viewed as functions on C. Then dim K_i(c, S) = rho_i(S) - rho_i(S \ {c}). Moreover, let m = (m_0, m_1, m_2) be a matching point with Q-parts c_i, and let U_i = {y in Y_i : y >=_i c_i} be the suffixes of the separating orders. Then the restriction S_m of T' to the product of the fibres C x {c_i}, viewed as a tensor on C^3, is supported on the C-equation x_0 + x_1 + x_2 = 0, is nonzero at the C-part of m, and lies in the span of the f(x_i) g(...) with f in K_i(c_i, U_i).

*Proof.* Restriction from C x S to C x (S \ {c}) is a surjection of the restricted spaces whose kernel is exactly the space defining K_i(c, S); this gives the dimension formula. Next restrict T' and its decomposition to the box B = product of the C x U_i. By the separating property, every support point of T' in B has Q-part (c_0, c_1, c_2): its Q-components satisfy the Q-equation and lie in the suffixes. So T'|_B is supported on the product of the fibres C x {c_i}, where it equals S_m. Let W_i = V_i|_{C x U_i}, let K_i = K_i(c_i, U_i) (a subspace of the functions supported on the fibre C x {c_i}), and let W_i' be a complement of K_i in W_i. Then W_i' meets the space Fib_i of functions supported on C x {c_i} only in 0, since W_i ∩ Fib_i = K_i. Choose a projection pi_i of F^(C x U_i) onto Fib_i that is the identity on Fib_i and kills W_i'. Then pi_i(W_i) = K_i. Applying pi_0 ⊗ pi_1 ⊗ pi_2 fixes T'|_B (it is supported on the product of the fibres) and maps each slice f ⊗ g of the restricted decomposition, f in W_i in direction i, to pi_i(f) ⊗ (...) with pi_i(f) in K_i. Finally S_m is nonzero at the C-part of m because T'(m) != 0 (Lemma 0(iii)). ∎

*Proof of Theorem 2.* Fix a slice decomposition of T' with sr(T') slices, and the spaces V_i, so dim V_0 + dim V_1 + dim V_2 <= sr(T'). For each position i and each c in Y_i let U_i(c) be the suffix of c in the i-th separating order, and define costs on X_i by
  b_i(h, c) = m_i^{(c)}(h) / N,
where m_i^{(c)} is the function of Lemma 2.1 computed for the space K_i(c, U_i(c)). By Lemma 2.1(a), the sum over h of b_i(h, c) equals dim K_i(c, U_i(c)) = rho_i(U_i(c)) - rho_i(U_i(c) \ {c}). Listing Y_i in increasing order c_1 < ... < c_n, we have U_i(c_j) \ {c_j} = U_i(c_{j+1}) (empty for j = n), so the sum over all (h, c) in X_i telescopes to rho_i(Y_i) = dim V_i.

Let m be a matching point with C-part (h_0, h_1, h_2) and Q-part (c_0, c_1, c_2). By Lemma 2.2, the tensor S_m satisfies the hypotheses of Lemma 2.1(b) with K_i = K_i(c_i, U_i(c_i)), and (h_0, h_1, h_2) is in its support. Hence b_0(h_0, c_0) + b_1(h_1, c_1) + b_2(h_2, c_2) >= 1.

The projections of M to each position are injective (they are bijections onto R, C x 2Q and R). Summing over m in M therefore gives
  |M| <= sum over i and over all labels of b_i = dim V_0 + dim V_1 + dim V_2 <= sr(T') <= sr(T).
As |M| = |2G|, this is the lower bound; the upper bound is the known one. ∎

Theorem 2 contains Grenfell's cyclic case and adds every G = C x Q with C cyclic of odd order and Q an arbitrary finite abelian 2-group, in every characteristic, e.g. (Z/4)^2 or Z/3 x (Z/4)^2 in characteristic 2 or 3.

---

### Result 3. Characteristic two, every group

**Theorem 3.** Let G = H x Q with Q a finite abelian 2-group and H of odd order with |H| invertible in F. Then mu_3(G, F) = |2G|. In particular mu_3(G, F) = |2G| for every finite abelian group G when char F = 2.

The odd part H may now be noncyclic, so windows are unavailable; they are replaced by characters of H through Derksen-type optimal flags, as in Grenfell's proof of his Theorem 15. Only the matching points are covered, which is why deterministic separating orders suffice although no random certificate of length three exists.

By (R3) we may assume F algebraically closed. Then H has |H| distinct characters chi : H -> F^x, they separate points, and (1/|H|) sum over chi of chi(h' - h) = 1[h' = h]. Take R = H x R_Q (a transversal of G[2] = Q[2]) and T' from Lemma 0, on X_i = H x Y_i with Y_0 = Y_2 = R_Q and Y_1 = 2Q (note 2G = H x 2Q).

**Weighted bases and flags.** A *weighted basis* is a choice, in each position i, of a basis B_i of F^(X_i) and weights w : B_i -> [0, 1]. It is *feasible* if every product basis element e_0 ⊗ e_1 ⊗ e_2 at which T' has a nonzero coefficient satisfies w(e_0) + w(e_1) + w(e_2) >= 1. Its *cost* is the sum of all weights. Let lambda be the minimum cost (it exists: there are finitely many support patterns, and for each the feasible weights form a compact polytope).

**Lemma 3.1.** (a) lambda <= sr(T'). (b) With F_i(t) = span{e in B_i : w(e) >= t}, feasibility is equivalent to T' lying in the sum, over t_0 + t_1 + t_2 >= 1, of F_0(t_0) ⊗ F_1(t_1) ⊗ F_2(t_2); hence any basis adapted to the same weighted flags (each F_i(t) spanned by the basis vectors it contains, weighted by the largest t with the vector in F_i(t)) is feasible with the same cost. (c) Among feasible weighted bases of cost lambda, those minimizing the sum of squared weights all induce the same weighted flags F_i(t). (d) If g_0, g_1, g_2 are invertible linear maps with (g_0 ⊗ g_1 ⊗ g_2) T' = c T' for a scalar c != 0, then g_i F_i(t) = F_i(t) for these optimal flags.

*Proof.* (a) Take a minimum slice decomposition, V_i the spans of its direction-i factors, B_i a basis extending a basis of V_i, weight 1 on the V_i-basis and 0 on the rest. Each slice expands into product basis elements whose i-th factor lies in the V_i-basis, so every nonzero coefficient has weight at least 1; the cost is the sum of dim V_i <= sr(T'). (b) If feasible, T' is the sum of its nonzero coefficients times product basis elements, each lying in F_0(w(e_0)) ⊗ F_1(w(e_1)) ⊗ F_2(w(e_2)). Conversely, each space F_0(t_0) ⊗ F_1(t_1) ⊗ F_2(t_2) is spanned by products of adapted basis vectors with weights at least t_i, so a sum of such terms has nonzero coefficients only at products of weight at least 1. The cost of an adapted basis is the sum over i of the integral from 0 to 1 of dim F_i(t) dt, which depends only on the flags. (c) Two chains of subspaces of a finite-dimensional space admit a common adapted basis: given chains A_1 ⊂ ... ⊂ A_s and B_1 ⊂ ... ⊂ B_r, in each quotient A_j / A_(j-1) choose a basis adapted to the chain of images of A_j ∩ B_k and lift each basis vector into A_j ∩ B_k for the least such k; induction on j shows that every A_j ∩ B_k is spanned by the lifts it contains. Given two optimal weighted bases, express both weightings on a common adapted basis; both are feasible there by (b), the feasibility constraints for a fixed basis are linear, so the average weighting is feasible with the same cost and strictly smaller sum of squares unless the weightings coincide. Hence the weightings, and so the flags, coincide. (d) Applying the g_i to an optimal weighted basis gives a feasible weighted basis for c T', hence for T', with the same two costs; by (c) its flags g_i F_i(t) equal F_i(t). ∎

*Proof of Theorem 3.* For a character chi of H let g^chi multiply a function on X_i = H x Y_i by chi(h) at (h, y). On the support of T', the H-components satisfy h_0 + h_1 + h_2 = 0, so (g^chi ⊗ g^chi ⊗ g^chi) T' = T'. By Lemma 3.1(d) each optimal F_i(t) is invariant under every g^chi, hence under the operators P_h = (1/|H|) sum over chi of chi(h)^(-1) g^chi, which are the projections onto the functions supported on the fibre {h} x Y_i. Therefore F_i(t) is the direct sum over h of F_i^h(t) = F_i(t) ∩ Fun({h} x Y_i).

Fix a position i and a fibre h. Identify Fun({h} x Y_i) with F^(Y_i). List Y_i in the separating order, c_1 <_i ... <_i c_n, and let E_j be the functions supported on {c_1, ..., c_j}. Choose a basis of F^(Y_i) adapted both to the chain of the F_i^h(t) and to the chain E_1 ⊂ ... ⊂ E_n (Lemma 3.1(c)). Exactly one basis vector lies in E_j \ E_(j-1); label it v^h_(c_j). It is supported on {c_1, ..., c_j} and nonzero at c_j, so the matrix (v^h_(c_j)(c_k)) is triangular with nonzero diagonal, and the dual functional phi^h_(c) extracting the coefficient of v^h_(c) is supported on the suffix U_i(c) = {y : y >=_i c} and nonzero at c. Give v^h_(c) the weight W_i(h, c) = max{t : v^h_(c) in F_i^h(t)}. The union over h of these bases is a basis of F^(X_i) adapted to the optimal flags F_i(t), so by Lemma 3.1(b) this weighted basis is feasible, and its cost, the sum of all W_i(h, c), is lambda <= sr(T') <= sr(T).

Let m be a matching point, with coordinates (h_i, c_i) in position i. The coefficient of T' at v^(h_0)_(c_0) ⊗ v^(h_1)_(c_1) ⊗ v^(h_2)_(c_2) is the pairing of T' with the three dual functionals, extended by zero off their fibres. A support point of T' contributes only if its i-th coordinate lies in {h_i} x U_i(c_i) for each i; its Q-part then satisfies the Q-equation inside the suffix box, so by the separating property it equals (c_0, c_1, c_2), and its H-part is (h_0, h_1, h_2). Hence the pairing equals T'(m) times the three nonzero diagonal values of the functionals, which is nonzero. By feasibility, W_0(h_0, c_0) + W_1(h_1, c_1) + W_2(h_2, c_2) >= 1.

As in the proof of Theorem 2, the coordinates of distinct matching points are distinct in each position, so |2G| = |M| <= sum of all weights = lambda <= sr(T). With the known upper bound this proves the theorem. When char F = 2, take H to be the odd part of G, whose order is odd and hence invertible. ∎

---

### Result 4. Where the value |2G| is now known

**Corollary 4.** mu_3(G, F) = |2G| in each of the following cases: (i) char F does not divide |G| (Grenfell); (ii) char F = 2 (Theorem 3); (iii) the odd part of G is cyclic, F arbitrary (Theorem 2). In particular this holds for every G over every field of characteristic 0 or 2. If char F = l is an odd prime, the only groups not covered are those with l dividing |G| and noncyclic odd part. For G = (Z/l)^n with n large the value |2G| fails (known; see Conventions).

*Proof.* Combine Grenfell's results with Theorems 2 and 3. ∎

So for three terms, Grenfell's sharp minimum extends from cyclic groups to all groups except possibly in odd characteristic l with noncyclic odd part. There the cap-set phenomenon can make the minimum exponentially smaller than |2G|, and Proposition 1(b) shows that order arguments alone cannot handle the odd part.

### Result 5. Length-four certificates on Z/p (OPEN)

Grenfell (Hexagon 2612.03422, after his Proposition 10) leaves open whether some Z/p with p >= 13 carries a deterministic certificate of length four. This question is not settled here. Two partial observations that were checked by hand:

- At the bottom element a of the first order of such a certificate, the other three suffix sets (translated by -a) form a box U_1 x U_2 x U_3 with sizes summing to p + 2 in which y_1 + y_3 = 2y_2 has only the trivial solution. This follows from Grenfell's Corollary 9 equality, the sum of the numbers of elements above a equalling 2p - 2. By the Cauchy–Davenport and Vosper theorems, whenever |U_1|, |U_3| >= 2 and |U_1| + |U_3| <= p - 1, the sets are forced to be U_1 = delta{0, ..., r-1}, U_3 = delta{0, ..., s-1} and U_2 = -(delta/2){0, ..., p-r-s+1} for some delta != 0. This rigidity holds only at the four bottom elements and did not lead to a contradiction for general orders.
- If all four orders are affine (y -> <u_i y + v_i>), the same rigidity at the bottoms of the first and last orders gives u-ratios that are inconsistent for p >= 5 in the generic case. The degenerate size cases were not completed, so this is not claimed.

## What is new relative to the sources

1. Separating orders for the relabelled three-term support on every finite abelian 2-group (Proposition 1(a)), and their nonexistence on odd-order groups (1(b)). These are new; Grenfell's Theorem 6 has length-four certificates on 2-groups but nothing for three terms.
2. mu_3(G, F) = |2G| for all G with cyclic odd part over every field (Theorem 2). Previously known only for cyclic G (Grenfell, Corollary 12).
3. mu_3(G, F) = |2G| for all G in characteristic 2 (Theorem 3). Previously known only for |G| invertible (Grenfell, remark after Corollary 16).
4. The resulting map of where |2G| is the three-term minimum (Corollary 4).
5. Nothing new on the length-four certificate question.

## Enumeration-only data

All programs are C++ (`g++ -O2 -std=c++17`), each run under two minutes, and are kept beside this report.

- `lexcert.cpp`: exact check of the separating property of the orders in Proposition 1(a). It covers every a and every (x, y) above a, with z = -(x+y), for Q = Z/8, Z/4 x Z/4, Z/2 x Z/8, Z/4 x Z/2 x Z/4, Z/8 x Z/4 x Z/4, Z/16 x Z/8 and Z/2 x Z/2 x Z/4. The check found zero violations in every case; the largest case has |R| = 32 and 2912 triples checked. Control `lexcert_neg.cpp` reverses the middle order and finds violations: 12 on Z/8 and 6 on Z/4 x Z/4.
- `cert4.cpp`: exhaustive search for deterministic length-four certificates on Z/p (orders filled from the top with Grenfell's pruning plus his Corollary 9 count). It finds one on Z/2 (control) and none on Z/3 (10 nodes), Z/5 (196 nodes) and Z/7 (5053 nodes). This agrees with Grenfell's Propositions 7 and 10. On Z/11 the search did not finish in 100 seconds (more than 4.1 million nodes); Grenfell's own search for Z/11 uses an extra pruning rule.

## Open questions

1. Let l be an odd prime and G a finite abelian group with l dividing |G| and noncyclic odd part, for example G = Z/l x (Z/q)^2 with q != l an odd prime, or G = (Z/3)^2. Over a field of characteristic l, is mu_3(G, F) = |2G|? The smallest test case is (Z/3)^2 in characteristic 3. Proposition 1(b) rules out order certificates there. Theorem 2 handles a cyclic l-part with an invertible cyclic complement. The difficulty is to combine the window costs on a cyclic l-part with the character splitting on a noncyclic invertible part. A naive level-by-level average of window costs over weighted flags does not give a cover.
2. For which (G, F) with char F = l odd does mu_3(G, F) < |2G| hold? It does for (Z/l)^n with n large. Is the l-rank of G the only obstruction, that is, does a large elementary abelian l-subgroup always force mu_3 < |2G|?
3. Grenfell's question (Hexagon 2612.03422): does any Z/p with p >= 13 carry a deterministic certificate of length four? Here it is unresolved beyond the bottom-element rigidity described under Result 5.
