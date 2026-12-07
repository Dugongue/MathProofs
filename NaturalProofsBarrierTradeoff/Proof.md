# Proofs

Over C. log = log₂. A circuit has fan-in two and free constants. b(f) is the least size of a circuit over C((ε)) computing f + εg with g ∈ C[[ε]][x]. Projections never increase b.

## 0. Definitions

- C[x]_{≤d}: polynomials in x = (x_1,…,x_n) of total degree ≤ d, identified with C^N by coefficients, N = N(n,d) = C(n+d, d). Multilinear variant: N = 2^n.
- W(n,d,M): the Zariski closure of {f ∈ C[x]_{≤d} : f = perm_M(A), A ∈ (C ∪ {x_1,…,x_n})^{M×M}}. W^{ml}(n,M) is the multilinear analogue.
- An equation of X ⊂ C^N is a nonzero polynomial vanishing on X (equivalently, on its closure).
- (H_s): b(HC_m) ≥ s(m) for all m ≥ m₀. (H) is the case s(m) = 2^{c(log m)^{4/3}} (hexagon 2611.00954).

**Lemma A** (Bürgisser; Lemma A of UnconditionalNaturalProofsBarrier). Let Q(x,z) ≠ 0 with b(Q) ≤ s, and let h ∈ C[x] have degree m ≥ 2 with Q(x,h) = 0. Then b(h) ≤ C₀·s·m² log m, with C₀ absolute. There is no dependence on deg Q.

**Lemma V** (standard). There is an absolute C_V such that the polynomial F_{n,d,m} of §1 is a projection of perm_M for every M ≥ (n + t + d + m)^{C_V}.
*Reason.* The coefficient of x^e y^μ is 0 or 1 and is computable in time polynomial in n + t + d. Valiant's criterion (in Bürgisser's form for polynomially bounded degree) puts the family in VNP. VNP-completeness of the permanent in characteristic 0 makes it a projection of perm_{M'} with M' polynomial in n + t + d + m. Padding with an identity block reaches any larger M. Kumar–Ramya–Saptharishi–Tengse (arXiv 2012.07056, §3) give an explicit construction for the analogous family. C_V is not computed here.

## 1. The construction

Take m ≥ 2, a prime q ∈ [m², 2m²], and t = m²q. The seed variables are y_{j,β}, with j ∈ [m²] ⊂ F_q and β ∈ F_q. Let κ = ⌈log N / log q⌉ − 1, and assume log N < m². Rank the monomials x^e of degree ≤ d (or the multilinear monomials) as r(e) ∈ [0,N). Let p_e ∈ F_q[z] be the polynomial of degree ≤ κ whose coefficients are the base-q digits of r(e). Put

 S_e = {(j, p_e(j)) : j ∈ [m²]}, G_e(y) = HC_m(y_{S_e}), F(y,x) = Σ_e x^e G_e(y).

Distinct S_e meet in at most κ points.

## 2. Theorem A (trade-off)

*Assume (H_s). Let S ≥ 4N². Suppose m ≥ max(m₀,2) satisfies log N < m² and s(m) > 2C₀·S·m² log m. Then (i) every nonzero P in N variables with b(P) ≤ S has P∘G ≠ 0, and (ii) every equation of W(n,d,M), for M ≥ (n + 2m⁴ + d + m)^{C_V}, has b > S, of any degree.*

*Proof.* (i) Suppose P∘G = 0. Put P_i = P(G_1,…,G_i, z_{i+1},…,z_N). Then P_0 ≠ 0 and P_N = 0, so there is an i with P_{i−1} ≠ 0 = P_i. Fix the later z's, and the seed variables outside S_i, to constants keeping P_{i−1} ≠ 0. This gives Q(x,z) ≠ 0 with Q(x, HC_m(x)) = 0. Each earlier G_k is now multilinear in ≤ κ variables, so its size is ≤ 2^{2κ+1}. Since 2^{2κ} ≤ N^{2/log q} ≤ N^{1/log m} ≤ N, we get b(Q) ≤ S + 2N² ≤ 2S. Lemma A gives b(HC_m) ≤ 2C₀·S·m² log m < s(m), a contradiction.

(ii) For every y ∈ C^t, F(y,·) has degree ≤ d and, by Lemma V, is a projection of perm_M. So G(y) ∈ W. An equation P of W therefore satisfies P∘G = 0, and by (i) b(P) > S. ∎

## 3. Corollaries

**Corollary B.** Let s(m) = 2^{c(log m)^γ} with γ > 1.
(a) If 1/γ < a < α < 1, every equation of W^{ml}(n, ⌈2^{n^α}⌉) has b > 2^{(c/2)n^{aγ}}.
(b) For every k there is K such that every equation of W^{ml}(n, 2^{K n^{1/γ}}) has b > N^k.

*Proof.* (a) Put m = ⌈2^{n^a}⌉ and S = 2^{(c/2)n^{aγ}}. Then S ≥ 4N² because aγ > 1. Also s(m) ≥ 2^{c n^{aγ}} > 2C₀·S·m² log m for large n. Finally (n + 2m⁴ + n + m)^{C_V} = 2^{O(n^a)} ≤ 2^{n^α} for large n.
(b) Put m = ⌈2^{K' n^{1/γ}}⌉ with cK'^γ > k + 1. Then s(m) ≥ 2^{cK'^γ n}, which beats 2^{kn + O(n^{1/γ})}. Take K = 5C_V·K'. ∎

With γ = 4/3, (a) is Theorem 3 of UnconditionalNaturalProofsBarrier and (b) is its "sharper seed".

**Corollary C (low-degree VNP).** *Assume (H). There are absolute n₁ and δ = c/13 such that the following holds. Let n ≥ n₁, k ≥ 3, and d ≥ 1 with kd ≤ δ(log n)^{1/3}. Then every equation of W(n, d, (4n)^{C_V}) has b > N^k. If moreover d ≥ 2C_V + 1, this variety is proper, of dimension ≤ (4n)^{2C_V}.*

*Proof.* Put m = ⌈n^{1/4}⌉. Then t ≤ 2m⁴, and n + t + d + m ≤ 4n for large n. Also log N ≤ d(log n + 1) < m². Since 4^{4/3} < 6.35, we have log s(m) ≥ c(log n)^{4/3}/6.35. On the other side,

 log(2C₀·N^k·m² log m) ≤ kd(log n + 1) + (log n)/2 + O(1) ≤ (c/13)(log n)^{4/3} + O((log n)^{1/3} + log n).

This is below c(log n)^{4/3}/6.35 for all n ≥ n₁, with n₁ independent of k and d. Also S = N^k ≥ 4N². Theorem A applies.

Dimension: W is the closure of a finite union of images of C^{M²}, so dim W ≤ M² = (4n)^{2C_V}. And N ≥ (n/d)^d > (4n)^{2C_V} for d ≥ 2C_V + 1 and n large. ∎

*Family form.* Let d(n) → ∞ with d(n) = o((log n)^{1/3}). Then for every k and all large n, every equation of the degree-d slice of VNP (projections of perm_{(4n)^{C_V}}) has b > N^k. Equivalently b ≥ N^{δ(log n)^{1/3}/d}, which is superpolynomial in N. The statement holds for all large n, because (H) holds for all large m.

*Why B and C are one theorem.* In both, the permanent size is M = 2^{Θ((log N)^{3/4})}. Corollary B fixes n = log N, which makes M superpolynomial in n. Corollary C takes n ≥ 2^{(log N)^{3/4}}, which makes M polynomial in n.

## 4. Optimality and limits of the route

**Proposition D.** *Let F(y,x) have x-degree ≤ d and be a projection, in all its variables, of perm_M. Then every coefficient G_e(y) = coeff_{x^e}F satisfies b(G_e) ≤ N(b(perm_M) + 2).*

*Proof.* The set {a ∈ Z^n_{≥0} : a_1 + … + a_n ≤ d} has N points and is unisolvent for C[x]_{≤d}. (In the multilinear case use {0,1}^n.) So G_e(y) = Σ_j c_{e,j} F(y, a_j), and each F(y, a_j) is a projection of perm_M. ∎

*Consequence.* Theorem A obtains "every equation has b > S" from a coordinate h = G_e with b(h) ≥ S (Lemma A only lowers the complexity). By Proposition D, any proof along this route certifies b(perm_M) ≥ S/N − 2.

- Multilinear, S = N^k, M = 2^{n^α}: b(perm_M) ≥ 2^{(k−1)(log M)^{1/α}} − 2. For α < 3/4 the exponent 1/α exceeds 4/3, the exponent of (H). (H) transfers from HC to perm only with the same exponent.
- Low degree with d ≫ (log n)^{1/3} would certify b(perm_{n^{O(1)}}) ≥ n^{(k−1)d}, again beyond (H).
- Permanent size poly(n) in the multilinear setting needs b(perm_M) ≥ 2^{Ω(M^{1/C})}. This is precisely the exponential hypothesis of the earlier conditional theorem.

The design and seed arrangement play no role in this bound. So with the present lower bound, Corollaries B and C are optimal for this route up to constants.

This is a statement about the route. It does not say that the barrier implies a lower bound. That converse is open: it would need efficient equations for small-circuit classes with complex constants.

**Proposition E.** *Let G(y) = coeff_x C(y,x), where C is a circuit of size σ and the seed y enters as its constants. Then every coordinate of G has b ≤ N(σ + 2).*

Same proof. So when σ = poly(n) = polylog N (VP-succinct generators), no coordinate is hard enough for Lemma A to certify a barrier beyond S ≈ Nσ. Reaching the full conjecture, no poly(N) equations for VP, needs VP-succinct hitting sets for VP (the Forbes–Shpilka–Volk / Grochow–Kumar–Saks–Saraf equivalence) that do not come from a single hard coordinate.

Chatterjee–Tengse (arXiv 2309.07612) show, under GRH, that such hitting sets imply VP ≠ VNP or a strong uniform TC⁰ lower bound. Given (H), the first alternative already holds, so their theorem no longer obstructs the conjecture.

## 5. Consistency with the unconditional positive results

Chatterjee–Kumar–Ramya–Saptharishi–Tengse (arXiv 2004.14147, Theorems 1.6 and 1.8) give small equations Q_N vanishing on the coefficient vectors of VP and VNP polynomials with coefficients in {−1,0,1}, and even up to about N. There is no contradiction with Theorem A, for three reasons.

1. Q_N vanishes on a finite set of points. An equation of W must vanish on a Zariski-dense set: all G(y) with y complex.
2. Directly: b(Q_N) is small, so Q_N∘G ≠ 0 by Theorem A, and by Schwartz–Zippel Q_N(G(y)) ≠ 0 for most y ∈ {1,…,Δ²}^t. At such y every coordinate of G(y) is at least (m−1)!/2 ≫ N, because each Hamiltonian cycle contributes at least 1. So these points lie outside the coefficient range of Q_N. At Boolean seeds Q_N∘G may vanish, since a nonzero polynomial can vanish on a cube.
3. Over finite fields, with constants from the field, VP and VNP have efficient equations (their Theorems 1.7 and 1.9). The present results are over C only: Lemma A needs characteristic 0, and the argument needs an infinite field.

Their conditional Theorem 1.13 is the same method under an exponential hypothesis. Its parameters shrink to ours exactly as Proposition D predicts.

## 6. The win-win of UnconditionalNaturalProofsBarrier

Theorem 4 there says: for every closed V, either (Barrier) every equation of V of degree ≤ S has b > S, or (Explicit) γ ⊄ V. The failure of Barrier means exactly that V has an equation P with deg P ≤ S and b(P) ≤ S. Then Theorem 1 there gives P∘γ ≠ 0. So Theorem 4 is Theorem 1 restated, together with Schwartz–Zippel and a cyclotomic evaluation.

**Decided cases.**
- V ⊇ G(A^t), for example W or the slices in Corollary C: Barrier holds and Explicit fails.
- V with known small equations (border rank r ≲ 2n via Koszul–Young flattenings; rigidity via minors): Explicit holds, but gives nothing beyond those equations.

**Undecided cases.** For border rank r between 2n and n²/3, Barrier would be a natural-proofs barrier for tensor border rank. Explicit would give a tensor over a cyclotomic field of degree 2^{n^{o(1)}} with border rank > r, which is new for r ≥ 3n. Both questions are open. Whether the two branches can hold at once for a single V is also open: no example has been verified.

## 7. Routes that fail

- Using the Hamiltonian-cycle bound to reach α > 1/2. It is already the input, and it gives 3/4.
- Using the complete-network polynomial inside the proof of (H) instead of HC_m. Its stronger bound is proved only in one case of a dichotomy, and even granting it, the optimum gives the same 3/4.
- Better designs or seed arrangements. Excluded by Proposition D.
- Finite fields. The barrier is false there (§5, point 3).

## 8. Weakest steps

1. (H). It is not independently refereed, and its threshold is unknown and astronomically large. All thresholds here inherit this.
2. The absolute constant C_V in Lemma V is asserted, not computed.
3. Lemma A is taken from UnconditionalNaturalProofsBarrier (Bürgisser's theorem).
4. Proposition D bounds a route, not the barrier itself.
