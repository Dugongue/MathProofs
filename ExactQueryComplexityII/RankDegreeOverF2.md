# The F_2-degree and the F_2-polynomial of rank predicates

All matrices and vectors are over F_2. For an m x n matrix A, RANK_{<=r}(A) = [rank A <= r], with the mn entries as input bits; deg_2 f is the degree of the algebraic normal form (ANF) of f over F_2. The coefficient of the monomial x_S (S a set of positions) in the ANF of f is Σ_{T ⊆ S} f(1_T) mod 2 (Möbius formula). For S a set of positions in an m x n matrix, S_k ⊆ [m] is the set of rows of S in column k and U_k = [m] \ S_k.

The companion package ExactQueryComplexity (file MatricesOverF2, item 9) proves:
(a) the coefficient of x_S in RANK_{<=r} is the parity of the number of r-dimensional subspaces V ⊆ F_2^m with V ∩ F_2^{S_k} = 0 for every column k (equivalently, the projection of V onto the coordinates U_k is injective);
(b) deg_2 RANK_{<=r} <= min(n(m-r), m(n-r)) = max(m,n)(min(m,n) - r);
(c) the matching lower bound in some cases. The missing step was: for m <= n and 2 <= r <= m-2, find r-subsets U_1, ..., U_m of [m] for which the number of r-dimensional V with all Plücker coordinates p_{U_k}(V) nonzero is odd.

Item 1 below supplies that step for every (r, m), with the m cyclic windows.

## Results table

| # | Statement | Status |
|---|---|---|
| 1 | Flag-chain parity lemma: in the flag variety of F_2^r, for any word of elementary moves, the number of move-chains starting at a flag X and ending at a flag opposite to a fixed flag Z is ≡ [X opposite Z] (mod 2) | PROVED |
| 2 | For 1 <= r <= m, the number T(r,m) of r-dimensional V ⊆ F_2^m whose m cyclic-window Plücker coordinates are all nonzero equals the number of chains of (m-r)(r-1) elementary moves of pattern (1,2,...,r-1)^{m-r} from the standard flag to flags opposite the opposite standard flag; hence T(r,m) is odd | PROVED |
| 3 | deg_2 RANK_{<=r} = max(m,n)(min(m,n) - r) for all m, n >= 1 and 0 <= r < min(m,n) | PROVED |
| 4 | Every function of the rank: for g : {0,...,μ} -> F_2 (μ = min(m,n)), deg_2 g(rank A) = max(m,n)(μ - k*) where k* = min{k : g(k) ≠ g(k+1)} (and 0 if g is constant). In particular deg_2 [rank = 0] = mn and deg_2 [rank = k] = max(m,n)(μ - k + 1) for 1 <= k <= μ | PROVED |
| 5 | Every ANF coefficient as a configuration count: coef(x_S) ≡ |GL_r(F_2)|^{-1} · #{(v_1,...,v_m) ∈ (F_2^r)^m spanning, with {v_i : i ∈ U_k} spanning F_2^r for every column k} | PROVED |
| 6 | Row-deletion reduction: if the column sets R_i = {k : i ∈ S_k} satisfy R_i ⊆ R_j ≠ ∅ for rows i ≠ j, then coef(x_S) for (m, n, r) equals coef(x_{S minus row i}) for (m-1, n, r). Consequence: if x_S has top degree n(m-r) (m <= n) and occurs, then R_i ⊄ R_j for all rows i ≠ j with R_i ≠ [n] | PROVED |
| 7 | Rank at most 2, top degree: for 3 <= m <= n, a monomial x_S of degree n(m-2) occurs in RANK_{<=2} iff the graph G on [m] with edge set {U_k} has no isolated vertex, is connected, and P_G(3)/6 is odd (P_G the chromatic polynomial). For n = m: iff G is a Hamiltonian cycle; there are m!(m-1)!/2 such monomials | PROVED |
| 8 | A nonempty family of fewer than m r-subsets of [m] (1 <= r <= m-1) never has an odd count (corollary of the companion upper bound) | PROVED |
| 9 | Symmetric matrices (input: upper triangle with diagonal, N = n(n+1)/2): N - r(r+1)/2 >= deg_2 [rank <= r]; lower bound ceil(n/2)(floor(n/2) - floor(r/2)) for floor(r/2) < floor(n/2). Conjecture: with c = n - r, deg_2 = (c+1)n/2 for c odd and c(n+1)/2 for c even | PARTIAL (exact value OPEN; conjecture fits all 20 cases n <= 6) |
| 10 | Alternating matrices (input: strict upper triangle, n(n-1)/2 bits; r even): C(n,2) - C(r+1,2) >= deg_2 [rank <= r] >= ceil(n/2)(floor(n/2) - r/2). Conjecture: deg_2 = (n - r - 1)·n/2, attained by (n-r-1)-regular graphs | PARTIAL (exact value OPEN; conjecture fits all 12 cases n <= 7) |

---

## 1. The flag-chain parity lemma

**Definitions.** A (complete) flag in F_2^r is a chain X = (X_1 ⊂ X_2 ⊂ ... ⊂ X_{r-1}) of subspaces with dim X_a = a; set X_0 = 0 and X_r = F_2^r. Flags X and Z are *opposite* if X_a ∩ Z_{r-a} = 0 for a = 1, ..., r-1. For j ∈ {1, ..., r-1}, the *j-line* of X is the set of flags agreeing with X except possibly in the j-th space; it consists of the flags obtained by replacing X_j by one of the three j-dimensional W with X_{j-1} ⊂ W ⊂ X_{j+1} (the three lines of the plane X_{j+1}/X_{j-1}). An *elementary j-move* from X goes to one of the two flags of the j-line of X other than X. E is the standard flag (E_a = <e_1, ..., e_a>) and E^- the opposite standard flag (E^-_b = <e_r, ..., e_{r-b+1}>); E and E^- are opposite.

**Lemma 1.1.** For flags X, Z and any j, the number of flags on the j-line of X that are opposite to Z is 0 or 2.

*Proof.* The conditions Y_a ∩ Z_{r-a} = 0 for a ≠ j are the same for every Y on the line; if one fails, the number is 0. Otherwise X_{j-1} ∩ Z_{r-j+1} = 0 and X_{j+1} ∩ Z_{r-j-1} = 0. Put M = X_{j+1} ∩ Z_{r-j}. By dimensions dim M >= (j+1) + (r-j) - r = 1, and M ∩ Z_{r-j-1} = X_{j+1} ∩ Z_{r-j-1} = 0 with Z_{r-j-1} a hyperplane of Z_{r-j}, so dim M = 1. Also M ∩ X_{j-1} ⊆ Z_{r-j+1} ∩ X_{j-1} = 0, so M maps to a line of the plane X_{j+1}/X_{j-1}. For W on the line, W ⊆ X_{j+1} gives W ∩ Z_{r-j} = W ∩ M, which is 0 iff M ⊄ W. Exactly one of the three W contains M (namely X_{j-1} + M). So exactly 2 of the 3 flags are opposite to Z. ∎

**Theorem 1 (PROVED).** Fix a flag Z and a word (j_1, ..., j_L) in {1, ..., r-1}. For a flag X let c(X) be the number of sequences X = Y_0, Y_1, ..., Y_L in which Y_t is obtained from Y_{t-1} by an elementary j_t-move, and Y_L is opposite to Z. Then c(X) ≡ [X opposite Z] (mod 2).

*Proof.* Induction on L; L = 0 is the definition. For L >= 1, c(X) = Σ_Y c'(Y) over the two flags Y ≠ X on the j_1-line of X, where c' is the count for the word (j_2, ..., j_L). By induction c'(Y) ≡ [Y opp Z], so c(X) ≡ (number of flags on the line opposite Z) - [X opp Z] ≡ [X opp Z] by Lemma 1.1. ∎

(Remark: this is a hands-on form of the fact that the Hecke algebra of GL_r(F_2) on flags reduces mod 2 to the 0-Hecke algebra, T_s^2 = T_s + 2. Over F_q the same proof gives c(X) ≡ (-1)^L [X opp Z] mod q.)

## 2. The cyclic windows give an odd count

**Definitions.** For 1 <= r <= m, the cyclic windows of [m] = Z/m are W_i = {i, i+1, ..., i+r-1} (mod m), i = 1, ..., m. Let T(r,m) be the number of r-dimensional V ⊆ F_2^m with p_{W_i}(V) ≠ 0 for every i (the F_2-points of the top open positroid variety of Gr(r,m)).

A *valid sequence* is (v_1, ..., v_m) ∈ (F_2^r)^m such that every cyclic window (v_i, ..., v_{i+r-1}) (indices mod m) is a basis of F_2^r. For a valid sequence define the forward flags F_i = (<v_i> ⊂ <v_i, v_{i+1}> ⊂ ... ⊂ <v_i, ..., v_{i+r-2}>) and the backward flags G_i = (<v_i> ⊂ <v_{i-1}, v_i> ⊂ ... ⊂ <v_{i-r+2}, ..., v_i>), indices mod m.

Say a flag X' *follows* X if X'_a ⊂ X_{a+1} and X'_a ≠ X_a for a = 1, ..., r-1. Then X' follows X iff X' is reached from X by elementary moves with pattern (1, 2, ..., r-1), and the intermediate flags (X'_1, ..., X'_a, X_{a+1}, ..., X_{r-1}) are determined by X and X' (each is a flag because X'_a ⊂ X_{a+1}; each move changes exactly the a-th space).

**Lemma 2.1.** If X' follows X, then X_1 ⊄ X'_{r-1}, and X_a = X_1 ⊕ X'_{a-1} for 1 <= a <= r.

*Proof.* First, X'_a ∩ X_a = X'_{a-1}: it contains X'_{a-1} (as X'_{a-1} ⊂ X_a and X'_{a-1} ⊂ X'_a) and has dimension <= a-1 because X'_a ≠ X_a. Suppose X_1 ⊂ X'_t with t minimal; t >= 1 and t = 1 is excluded by X'_1 ≠ X_1. For t >= 2, X_1 ⊂ X_t ∩ X'_t = X'_{t-1}, contradicting minimality. So X_1 ⊄ X'_{a-1} for all a, and X_1 + X'_{a-1} ⊆ X_a has dimension a. ∎

**Lemma 2.2 (slice).** GL_r(F_2) acts freely on valid sequences (g v_i), and the orbits are in bijection with the V counted by T(r,m) (V = row space of the r x m matrix with columns v_i; p_{W_i}(V) ≠ 0 iff the window i is a basis). Every orbit contains exactly one valid sequence with F_1 = E and G_m = E^-.

*Proof.* Freeness: g fixing a basis is the identity. Row spaces: two r x m matrices of rank r have the same row space iff they differ by left multiplication by GL_r. For the slice: (F_1)_a ∩ (G_m)_{r-a} = <v_1..v_a> ∩ <v_{m-r+a+1}..v_m> = 0 because v_{m-r+a+1}, ..., v_m, v_1, ..., v_a is a cyclic window; so (F_1, G_m) is a pair of opposite flags. Over F_2 a pair of opposite flags (F, G) is the same thing as an ordered basis (b_1, ..., b_r), with b_a the nonzero vector of the line F_a ∩ G_{r-a+1}; GL_r(F_2) acts simply transitively on ordered bases, and (E, E^-) corresponds to (e_1, ..., e_r). The map (sequence) -> (F_1, G_m) is equivariant, so each orbit meets the fibre over (E, E^-) exactly once. ∎

**Lemma 2.3 (bijection).** Let k = m - r + 1. Valid sequences with F_1 = E and G_m = E^- are in bijection with sequences of flags E = F_1, F_2, ..., F_k in which F_{i+1} follows F_i and F_k is opposite E^-.

*Proof.* Forward: for a valid sequence, F_{i+1} follows F_i: (F_{i+1})_a = <v_{i+1}..v_{i+a}> ⊂ <v_i..v_{i+a}> = (F_i)_{a+1}, and (F_{i+1})_a ≠ (F_i)_a since v_i ∉ <v_{i+1}..v_{i+a}> (window independence). F_k and G_m are the forward and backward flags of the window (v_k, ..., v_m) (k + r - 1 = m), so they are opposite.
Backward: given the flag chain, let v_i span (F_i)_1 for i < k, and let v_{k-1+a} (a = 1..r) span the line (F_k)_a ∩ (E^-)_{r-a+1}. As in Lemma 2.2, v_k, ..., v_m is a basis with (F_k)_a = <v_k..v_{k+a-1}> and (E^-)_b = <v_m, ..., v_{m-b+1}>. Lemma 2.1 and downward induction on i give (F_i)_a = <v_i, ..., v_{i+a-1}> for i <= k and all a <= r (the indices stay <= m), and (F_i)_r = F_2^r says the windows W_1, ..., W_k are bases. The remaining windows are v_{m-b+1}, ..., v_m, v_1, ..., v_{r-b} (1 <= b <= r-1); they span (E^-)_b and E_{r-b} = (F_1)_{r-b}, which meet in 0, so they are bases too. The forward flag at 1 is F_1 = E and the backward flag at m is E^-. The two constructions are inverse: the forward flags of the constructed sequence are the F_i (shown), and conversely the lines (F_i)_1 and (F_k)_a ∩ (G_m)_{r-a+1} of a valid sequence are <v_i> and <v_{k+a-1}>. ∎

**Theorem 2 (PROVED).** For 1 <= r <= m, T(r,m) equals the number of chains of elementary moves of pattern (1, 2, ..., r-1) repeated m - r times, starting at E and ending at a flag opposite E^-. Hence T(r,m) is odd.

*Proof.* Lemmas 2.2 and 2.3 and the remark that "follows" is exactly the pattern (1, ..., r-1) of elementary moves give the equality. By Theorem 1 with X = E, Z = E^-, the count is ≡ [E opp E^-] = 1. ∎

(Known: for gcd(r,m) = 1 the oddness also follows from the Galashin–Lam point count of the top positroid variety. The proof above is uniform in (r,m).)

*Checks.* r = 2: flags are the 3 points of P^1(F_2); the count is the number of walks of length m-2 on the triangle from <e_1> not ending at <e_2>, which is (2^{m-1} + (-1)^m)/3, the known value of T(2,m) (3-colourings of the m-cycle divided by 6). A direct enumeration of subspaces and an independent enumeration of valid sequences agree with the chain count for every computed case (see the data section); for example T(3,9) = 1597 and T(3,12) = 100157.

## 3. The F_2-degree of RANK_{<=r}

**Theorem 3 (PROVED).** For all m, n >= 1 and 0 <= r < min(m,n): deg_2 RANK_{<=r} = max(m,n)·(min(m,n) - r).

*Proof.* The upper bound is the companion result (b). For the lower bound, by symmetry under transposition let m <= n. For r = 0 the function is Π(1 + x_ij), of degree mn. For 1 <= r <= m-1, take S with S_k = [m] \ W_{k mod m} for k = 1, ..., n (W the cyclic windows of size r). Every column has m - r entries, so |S| = n(m-r). Since n >= m, the set {U_k} is exactly the set of all m windows, and by the companion result (a) the coefficient of x_S is T(r,m) mod 2 = 1 (Theorem 2). ∎

## 4. Every function of the rank

**Theorem 4 (PROVED).** Let μ = min(m,n), M = max(m,n), g : {0, ..., μ} -> F_2, and k* = min{k : g(k) ≠ g(k+1)}. Then deg_2 g(rank A) = M(μ - k*) (and g(rank A) is constant if no such k exists).

*Proof.* Over F_2, g(ρ) = g(μ) + Σ_{k=0}^{μ-1} (g(k) + g(k+1))·[ρ <= k], because for a given ρ the sum telescopes to g(ρ) + g(μ). By Theorem 3 the summand [rank <= k] has degree exactly M(μ - k), and these degrees strictly decrease in k. So the top-degree monomials of the k*-th summand cannot be cancelled by the others. ∎

**Corollary.** deg_2 [rank A = 0] = mn; deg_2 [rank A = k] = M(μ - k + 1) for 1 <= k <= μ (here k* = k - 1); deg_2 [rank A is even] = Mμ = mn (k* = 0); deg_2 [rank A >= k] = M(μ - k + 1) for k >= 1.

## 5. Every ANF coefficient as a configuration count

**Theorem 5 (PROVED).** For a set S of positions with columns S_k and U_k = [m] \ S_k, the coefficient of x_S in RANK_{<=r} (0 <= r < m) is the parity of
|GL_r(F_2)|^{-1} · #{(v_1, ..., v_m) ∈ (F_2^r)^m : v_1, ..., v_m span F_2^r, and {v_i : i ∈ U_k} spans F_2^r for every k}.

*Proof.* Write V as the row space of an r x m matrix of rank r with columns v_i; the matrices with row space V form one free GL_r-orbit. The projection of V onto the coordinates U_k is injective iff the columns indexed by U_k have rank r. Apply the companion result (a). ∎

For |U_k| = r the condition says {v_i : i ∈ U_k} is a basis, so the coefficient is the parity of the number of F_2-representations of a rank-r "matroid with prescribed bases", up to GL_r. For r = m-1 it recovers the companion formula 1 + DEP = Σ over tuples of pairwise disjoint nonempty supports (TensorsAndLines, item 9), in its transposed form.

## 6. Row deletion

**Theorem 6 (PROVED).** Let R_i = {k : i ∈ S_k}. If i ≠ j, R_i ⊆ R_j and R_j ≠ ∅, then coef(x_S) for m x n matrices and rank <= r equals coef(x_{S'}) for (m-1) x n matrices and rank <= r, where S' is S with row i deleted.

*Proof.* Let τ be the linear involution v -> v + v_i e_j of F_2^m. If i ∈ S_k then j ∈ S_k, so τ maps F_2^{S_k} to itself; hence V ∩ F_2^{S_k} = 0 iff τV ∩ F_2^{S_k} = 0, and τ permutes the counted set. The count is therefore ≡ the number of fixed V. τV = V iff v_i e_j ∈ V for all v ∈ V, i.e. V ⊆ {x_i = 0} or e_j ∈ V. The second is excluded, because e_j ∈ F_2^{S_k} for some k (as R_j ≠ ∅). The fixed V are the r-subspaces of F_2^{[m]\{i}} with V ∩ F_2^{S_k \ {i}} = 0 for all k, which are counted by coef(x_{S'}). ∎

**Corollary 6.1 (PROVED).** Let m <= n, 1 <= r <= m-1, and let x_S occur in RANK_{<=r} with |S| = n(m-r). Then R_i ⊄ R_j for all rows i ≠ j with R_i ≠ [n].

*Proof.* If R_i ⊆ R_j with R_i ≠ [n], first suppose R_j ≠ ∅. Theorem 6 gives coef(x_S) = coef(x_{S'}) with |S'| = n(m-r) - |R_i| > n(m-1-r). That exceeds the degree bound for (m-1) x n (which is n(m-1-r) when r < m-1, and 0 when r = m-1 since the function is then constant). So the coefficient is 0. If R_j = ∅ then R_i = ∅, and since S ≠ ∅ some row l has R_l ≠ ∅ ⊇ R_i; apply the first case to (i, l). ∎

For the cyclic windows, R_i is a cyclic interval of length m - r of the columns (n = m), and these are pairwise incomparable, as required.

## 7. Rank at most two: all top-degree monomials

**Theorem 7 (PROVED).** Let 3 <= m <= n and r = 2. A monomial x_S with |S| = n(m-2) (so |U_k| = 2 for every column) occurs in RANK_{<=2} iff the graph G on [m] with edge set {U_k : k ∈ [n]} has no isolated vertex, is connected, and P_G(3)/6 is odd, where P_G is the chromatic polynomial. If n = m, this holds iff G is a Hamiltonian cycle; so the top-degree part of RANK_{<=2} on m x m matrices is the sum of x_S over the m!(m-1)!/2 sets S whose column complements are the edges of a Hamiltonian cycle, each used once.

*Proof.* By Theorem 5 the coefficient is the parity of #Φ/6, where Φ is the set of maps φ : [m] -> F_2^2 with φ(a), φ(b) linearly independent for each edge ab and with spanning image.
Isolated vertex i: φ(i) is unconstrained (G has an edge, so spanning holds anyway), and #Φ = 4·#Φ', where Φ' is the analogous set on [m] \ {i}. GL_2 acts freely on Φ', so #Φ/6 = 4·#Φ'/6 is even.
No isolated vertex: each φ(a) is nonzero, and edges force distinct values, so Φ is the set of proper colourings by the 3 nonzero vectors (spanning is automatic), and #Φ/6 = P_G(3)/6. If G has two or more components (each with an edge), P_G(3) is the product of the components' values, each divisible by 3·2. So 36 divides P_G(3) and the quotient is even. This proves the criterion.
Square case: G is connected and spanning with at most m edges, so it is a tree or unicyclic. For a tree P_G(3)/6 = 2^{m-2}, which is even. For a unicyclic graph with cycle length l, P_G(3) = ((2^l + 2(-1)^l))·2^{m-l}, so P_G(3)/6 = 2^{m-l}·(2^{l-1} + (-1)^l)/3, where the last factor is an odd integer. It is odd iff l = m. A Hamiltonian cycle has m distinct edges, which forces the n = m columns to use each edge exactly once: (number of Hamiltonian cycles) x m! = m!(m-1)!/2 monomials. ∎

The same argument shows that for r = 2 every nonempty odd family has at least m pairs (a spanning connected graph with fewer than m edges is a tree). Item 8 gives this in general.

## 8. Odd families have at least m members

**Corollary 8 (PROVED).** Let 1 <= r <= m-1 and let F be a nonempty set of fewer than m r-subsets of [m]. Then #{V ∈ Gr(r,m)(F_2) : p_U(V) ≠ 0 for all U ∈ F} is even.

*Proof.* Let n = |F| < m and consider m x n matrices with column complements U_k the members of F. The coefficient of x_S, |S| = n(m-r), is the count mod 2 (companion result (a)). By the companion upper bound, deg_2 RANK_{<=r} <= m(n-r) (or the function is constant if r >= n). In both cases this is < n(m-r), because n(m-r) - m(n-r) = r(m-n) > 0. ∎

## 9. Symmetric matrices

SYMRANK_{<=r}: input is the upper triangle with diagonal of a symmetric n x n matrix, N = n(n+1)/2, value [rank A <= r]. Put c = n - r.

**Theorem 9 (PARTIAL).** (i) deg_2 SYMRANK_{<=r} <= N - r(r+1)/2. (ii) If floor(r/2) < floor(n/2), then deg_2 SYMRANK_{<=r} >= ceil(n/2)·(floor(n/2) - floor(r/2)). (iii) deg_2 SYMRANK_{<=n-1} = n (companion package).

*Proof.* (i) The companion Lemma 9 argument applies verbatim: [rank A <= r] = Σ_K [AK = 0] over the c-dimensional K, because the number of such K inside ker A is a Gaussian binomial, odd when rank A <= r and 0 otherwise. Each {A symmetric : AK = 0} is a subspace isomorphic to the symmetric forms on F_2^n / K, of dimension r(r+1)/2. Its indicator is a product of N - r(r+1)/2 affine-linear factors. (ii) Set to 0 every input outside the block positions (i, j), i <= a < j, with a = floor(n/2), b = ceil(n/2). Then A = [[0, B], [B^T, 0]] with B an arbitrary a x b matrix and rank A = 2 rank B. So the restriction is [rank B <= floor(r/2)], of degree b(a - floor(r/2)) by Theorem 3, and setting variables to 0 cannot raise the degree. ∎

Missing step for an exact value: matching lower and upper bounds. The enumeration (data section) fits the conjecture deg_2 = (c+1)n/2 for odd c and c(n+1)/2 for even c in all 20 cases with n <= 6. For odd c the top monomials seen consist of all n diagonal positions plus a (c-1)-regular graph; for n = 5, c = 3 they are exactly the 12 Hamiltonian cycles plus the diagonal.

## 10. Alternating matrices

ALTRANK_{<=r}: input is the strict upper triangle (a graph on [n]), N = n(n-1)/2, r even, value [rank A <= r]. Put c = n - r.

**Theorem 10 (PARTIAL).** (i) deg_2 ALTRANK_{<=r} <= C(n,2) - C(r+1,2). (ii) deg_2 ALTRANK_{<=r} >= ceil(n/2)·(floor(n/2) - r/2) when r/2 < floor(n/2). (iii) For n even and r = n-2 the value is n/2 (companion package: 1 + Pfaffian).

*Proof.* (i) The radical of an alternating form has dimension d ≡ n (mod 2), and c ≡ n (mod 2). So the number of (c-1)-dimensional subspaces of the radical, the Gaussian binomial [d choose c-1]_2, is odd iff d >= c - 1, iff d >= c, iff rank A <= r. Hence [rank A <= r] = Σ_{K', dim c-1} [AK' = 0]. Each summand is the indicator of a subspace isomorphic to the alternating forms on F_2^n/K', of dimension C(r+1,2). (ii) As in Theorem 9(ii): alternating block matrices [[0,B],[B^T,0]] have rank 2 rank B. ∎

Missing step: the exact value. The enumeration fits deg_2 = (c-1)n/2 in all 12 cases with n <= 7. The top monomials seen are (c-1)-regular graphs. They are: perfect matchings (c = 2, n = 6, all 15); for n = 7, c = 3, exactly the 360 Hamiltonian cycles; for n = 7, c = 5, the 360 complements of Hamiltonian cycles; for n = 6, c = 4, 60 of the 70 cubic graphs (the 10 missing ones are the labelled copies of K_{3,3}).

---

## Enumeration-only data

All values below come from exhaustive computation (C++). None is used in any proof.

T(r,m) (top-cell count over F_2), three independent methods agree (subspace enumeration, valid-sequence enumeration divided by |GL_r|, flag-chain count):
- r = 2, m = 2..10: 1, 1, 3, 5, 11, 21, 43, 85, 171.
- r = 3, m = 3..12: 1, 1, 5, 29, 93, 381, 1597, 6205, 24893, 100157.
- r = 4, m = 4..10: 1, 1, 11, 93, 979, 6477, 52595.
All odd; duality T(r,m) = T(m-r,m) is visible (T(4,7) = T(3,7) = 93, T(4,6) = T(2,6) = 11).

deg_2 RANK_{<=r} and deg_2 [rank = k] by Möbius transform on 3x3, 3x4, 4x4, 4x5, 3x6, 4x6 (all r, k): every value agrees with Theorems 3 and 4. The companion package already has 5x5 (r = 2, 3).

Odd families of exactly m r-subsets (counted over all of them, then up to relabelling of [m]):
- (m,r) = (4,2): 3 families, one class (Hamiltonian 4-cycles), count 3.
- (5,2): 12 families, one class, count 5.
- (6,2): 60 families, one class, count 11.
- (7,2): 360 families (the Hamiltonian cycles).
- (6,3): 240 families in two classes. One is the cyclic windows {124, 234, 034, 015, 125, 035} up to relabelling, with count 29. The other is {024, 134, 234, 015, 125, 035}, with count 9.
No nonempty odd family with fewer than m members exists in these cases (as Corollary 8 requires). No family of size m has count exactly 1 for 2 <= r <= m-2 in these cases.

Symmetric deg_2 [rank <= r], rows n = 2..6, columns r = 0..n-1:
- n=2: 3, 2
- n=3: 6, 4, 3
- n=4: 10, 8, 5, 4
- n=5: 15, 12, 10, 6, 5
- n=6: 21, 18, 14, 12, 7, 6

Symmetric deg_2 [rank = k], k = 0..n: n=4: 10, 10, 8, 5, 4; n=5: 15, 15, 12, 10, 6, 5; n=6: 21, 21, 18, 14, 12, 7, 6. These fit the analogue of Theorem 4: deg [rank = k] = deg [rank <= k-1].

Alternating deg_2 [rank <= r], r = 0, 2, 4, ...:
- n=4: 6, 2
- n=5: 10, 5
- n=6: 15, 9, 3
- n=7: 21, 14, 7

## Open questions

1. Symmetric matrices over F_2: is deg_2 [rank A <= n - c] equal to (c+1)n/2 for odd c and c(n+1)/2 for even c, for all n and 1 <= c <= n? Is deg_2 g(rank A) determined by the least k with g(k) ≠ g(k+1), as for general matrices? The data says yes for n <= 6.
2. Alternating matrices over F_2: is deg_2 [rank A <= n - c] = (c-1)n/2 for all n and c ≡ n (mod 2), 2 <= c <= n? A natural extremal monomial is the circulant graph on Z/n with connection set {±1, ..., ±(c-1)/2} (c odd) or {±1, ..., ±(c-2)/2, n/2} (c even). Does it always have odd count?
3. Characterise all top-degree monomials of RANK_{<=r} for 3 <= r <= m-3: equivalently, all families of m r-subsets with an odd number of F_2-representations. Already for (m, r) = (6, 3) there is a second class besides the cyclic windows. Is every odd family of size m a "positroid-like" family satisfying the antichain condition of Corollary 6.1 and some further exchange condition?
4. Over F_q, Theorem 1 gives chain counts ≡ (-1)^L [X opp Z] (mod q). Does the corresponding statement for the top positroid variety (the number of F_q-points divided by (q-1)^{m-1} is ≡ ±1 mod q) also follow from an elementary slice argument with the torus included?
